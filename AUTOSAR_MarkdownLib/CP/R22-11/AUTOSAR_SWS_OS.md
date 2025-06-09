**Document Title** Specification of Operating

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 34

System

**Document Change History**

• Several minor issues and

updates)

keywords

handling.

editorial changes

configuration

communication

editorial changes

1 of 335 Document ID 34: AUTOSAR\_SWS\_OS

requirements • Removal of

clarifications (IOC error codes, applicability of multi-core, ARTI

• Additional memory allocation

• Added further uptraces to SRS

StartNonAutosarCore API

• Further updates to ARTI sections • API changes and clarifications (SetScheduleTableAsync, GetNumberOfActivatedCores) • New configuration options for placement of callouts.

• Update of RES\_SCHEDULER

• Minor correction / clarification /

• Updates to ARTI description and

• Ioc: correction regarding N:M

• Minor correction / clarification /

• Various updates for ARTI

multi-core

editorial changes

Final to published

• Some type improvements for

• Minor correction / clarification /

• Changed Document Status from

• Editorial changes / clarifications

• minor corrections / clarifications /

• Minor updates/clarification of

• Allow calls to ControlIdle from all

• Add support for AsilQmProtection • Minor updates/clarification of

• Changed multiplicity of attributes in IocSender/ReceiverProperties • Minor updates/clarification of

• Minor updates/clarification of

descriptions • Editorial changes

descriptions • Editorial changes

descriptions • Editorial changes

descriptions • Editorial changes

2 of 335 Document ID 34: AUTOSAR\_SWS\_OS

cores

editorial changes; For details please refer to the ChangeDocumentation

• Added new API for peripheral access • Added new API for interrupt handling

• New asynchronous services • ARTI support (DRAFT)

• Enhanced memory mapping for IOC

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

E\_OS\_NESTING\_DEADLOCK

• Clarification on

descriptions • Editorial changes

documentation

clarifications

OS Architecture"

declarations")

rewording

(Chapter8)

Administration • Legal Disclaimer revised

3 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• Update of table 2

• Corrected multiplicity of ECUC\_Os\_00393

• Minor updates/clarification of

• Removed chapter(s) on change

• Add support for ECU degradation

description to a formal format • Several minor changes and

• Included Multi-Core support from former "Specification of Multi-Core

• Clarification in 7.8.1 (meaning of "do nothing") and 7.1.2.1 ("OSEK

• Extension of services (Chapter 12)

• Minor changes as typos and

• States in OS- Applications • Active termination of other OS-Applications in possible

• Legal disclaimer revised • Chapter 10.4 revised

• Changes in OS configuration:

from OsAppModeContainer • added optional references from

• removed "OsAppModeId" Parameter

OsAppModeContainer to OsAlarm, OsTask and OsScheduleTable

• Added "OsScheduleTableDuration"

parameter to configuration

specification chapter

• Changed service interface

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

• Changed methods for timing

• Moved configuration from OIL to

protection

extended

Template.

partly

Administration • Initial Release

4 of 335 Document ID 34: AUTOSAR\_SWS\_OS

AUTOSAR XML

• Added support for

• Added API to start a

further explanations • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

• Clarrified description for synchronization and ScheduleTables

• Document meta information

• Small layout adaptations made

SoftwareFreeRunningTimer (SWFRT) incl. 2 new APIs

ScheduleTable synchron

• Document structure adapted to common Release 2.0 SWS

• Major changes in chapter 10 • Structure of document changed

• Other changes see chapter 14

• Misc. Corrections, Clarification and

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-14-0) 15

[2 Acronyms and Abbreviations](#page-15-0) 16

[3 Related documentation](#page-20-0) 21

[4 Constraints and assumptions](#page-21-0) 22

[5 Dependencies to other modules](#page-26-0) 27

[6 Requirements Tracing](#page-27-0) 28

[7 Functional specification](#page-40-0) 41

[7.1 Core OS](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.1 Background & Rationale](#page-40-2) . . . . . . . . . . . . . . . . . . . . 41 [7.1.2 Requirements](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.2.1 Restrictions on OSEK OS](#page-41-0) . . . . . . . . . . . . . . . 42 [7.1.2.2 Undefined Behaviour in OSEK OS](#page-41-1) . . . . . . . . . . 42 [7.1.2.3 Extensions to OSEK OS](#page-42-0) . . . . . . . . . . . . . . . . 43

[7.2 Software Free Running Timer](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 7.3 [ScheduleTable](#page-43-0)s . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

6 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[7.3.1 Background & Rationale](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44 [7.3.2 Requirements](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.2.1 Structure of a](#page-44-1) ScheduleTable . . . . . . . . . . . . 45 [7.3.2.2 Constraints on Expiry Points](#page-44-2) . . . . . . . . . . . . . . 45

[5.1 File structure](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1.1 Code file structure](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1.2 Header file structure](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1.3 ARTI File Structure](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . 27

[2.1 Glossary of Terms](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-20-1) . . . . . . . . . . . . 21 [3.2 Related specification](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Existing Standards](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2 Terminology](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3 Interaction with the RTE](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.4 Operating System Abstraction Layer \(OSAL\)](#page-22-0) . . . . . . . . . . . . . . . 23 [4.5 Multi-Core Hardware assumptions](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [4.5.1 CPU Core features](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . 23 [4.5.2 Memory features](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.5.3 Multi-Core Limitations](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [4.6 Limitations](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.6.1 Hardware](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.6.2 Programming Language](#page-24-2) . . . . . . . . . . . . . . . . . . . . . 25 [4.6.3 Miscellaneous](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.7 Applicability to car domains](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26

**Contents**

[7.3.2.3 Processing](#page-45-0) ScheduleTables . . . . . . . . . . . . 46 [7.3.2.4 Repeated](#page-46-0) ScheduleTable Processing . . . . . . . 47 [7.3.2.5 Controlling](#page-47-0) ScheduleTable Processing . . . . . . 48

[7.7.5.1 Background & Rationale](#page-78-3) . . . . . . . . . . . . . . . . 79 [7.7.5.2 Requirements](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80

[7.8 Protection Error Handling](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.8.1 Background & Rationale](#page-79-2) . . . . . . . . . . . . . . . . . . . . 80 [7.8.2 Requirements](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.9 Operating System for Multi-Core](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [7.9.1 Background & Rationale](#page-82-1) . . . . . . . . . . . . . . . . . . . . 83 [7.9.1.1 Requirements](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [7.9.2 Scheduling](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [7.9.2.1 Requirements](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [7.9.3 Locatable entities \(LE\)](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . 85

7 of 335 Document ID 34: AUTOSAR\_SWS\_OS

7.4 [ScheduleTable](#page-49-0) Synchronization . . . . . . . . . . . . . . . . . . . . 50

[7.5 Stack Monitoring Facilities](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.5.1 Background & Rationale](#page-58-1) . . . . . . . . . . . . . . . . . . . . 59 [7.5.2 Requirements](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.6 OS-Application](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.6.1 Background & Rationale](#page-59-1) . . . . . . . . . . . . . . . . . . . . 60 [7.6.2 Requirements](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.7 Protection Facilities](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.7.1 Memory Protection](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.7.1.1 Background & Rationale](#page-63-2) . . . . . . . . . . . . . . . . 64 [7.7.1.2 Requirements](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.2 Timing Protection](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.7.2.1 Background & Rationale](#page-65-1) . . . . . . . . . . . . . . . . 66 [7.7.2.2 Requirements](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [7.7.2.3 Implementation Notes](#page-70-0) . . . . . . . . . . . . . . . . . 71 [7.7.3 Service Protection](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.7.3.1 Background & Rationale](#page-71-1) . . . . . . . . . . . . . . . . 72 [7.7.3.2 Invalid Object Parameter or Out of Range Value](#page-72-0) . . . 73 [7.7.3.3 Service Calls Made from Wrong Context](#page-72-1) . . . . . . . 73 [7.7.3.4 Services with Undefined Behaviour](#page-74-0) . . . . . . . . . . 75 [7.7.3.5 Service Restrictions for Non-Trusted OS-Applications](#page-75-0) 76 [7.7.3.6 Service Calls on Objects in Different OS-Applications](#page-76-0) 77 [7.7.4 Protecting the Hardware used by the OS](#page-77-0) . . . . . . . . . . . 78 [7.7.4.1 Background & Rationale](#page-77-1) . . . . . . . . . . . . . . . . 78 [7.7.4.2 Requirements](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [7.7.4.3 Implementation Notes](#page-78-1) . . . . . . . . . . . . . . . . . 79 [7.7.5 Providing](#page-78-2) Trustedfunctions . . . . . . . . . . . . . . . . 79

[7.4.1 Background & Rationale](#page-49-1) . . . . . . . . . . . . . . . . . . . . 50 [7.4.2 Requirements](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.4.2.1 Implicit Synchronization](#page-51-1) . . . . . . . . . . . . . . . . 52 [7.4.2.2 Explicit Synchronization](#page-52-0) . . . . . . . . . . . . . . . . 53 [7.4.2.3 Performing Synchronization](#page-56-0) . . . . . . . . . . . . . . 57

[7.9.3.1 Requirements](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . 85 [7.9.4 Multi-Core start-up concept](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [7.9.4.1 Requirements](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [7.9.5 Cores under control of the AUTOSAR OS](#page-88-0) . . . . . . . . . . . 89 [7.9.5.1 Requirements](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [7.9.6 Multi-Core shutdown concept](#page-88-2) . . . . . . . . . . . . . . . . . . 89 [7.9.6.1 Synchronized shutdown concept](#page-88-3) . . . . . . . . . . . 89 [7.9.6.2 Individual shutdown concept](#page-89-0) . . . . . . . . . . . . . . 90 [7.9.6.3 Shutdown in case of fatal internal errors](#page-90-0) . . . . . . . 91 [7.9.7 OS service functionality \(overview\)](#page-90-1) . . . . . . . . . . . . . . . 91 [7.9.8 GetTaskID](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.9.9 Interrupt disabling](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.9.9.1 Requirements](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . 93 7.9.10 Task [activation](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . 94

[7.9.10.1 Requirements](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 7.9.11 Task [Chaining](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 94

[7.9.11.1 Requirements](#page-93-3) . . . . . . . . . . . . . . . . . . . . . . 94 7.9.12 Event [setting](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[7.9.12.1 Requirements](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . 95 [7.9.13 Activating additional cores](#page-94-2) . . . . . . . . . . . . . . . . . . . 95 [7.9.14 Start of the OS](#page-94-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [7.9.14.1 Requirements](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 7.9.15 Task [termination](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . 96

[7.9.15.1 Requirements](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . 96 [7.9.16 Termination of OS-Applications](#page-96-0) . . . . . . . . . . . . . . . . . 97 [7.9.16.1 Requirements](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . 97 [7.9.17 Shutdown of the OS](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . 97 [7.9.17.1 Requirements](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . 97 [7.9.18 Waiting for](#page-97-0) Events . . . . . . . . . . . . . . . . . . . . . . . 98

[7.9.18.1 Requirements](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . 98 [7.9.19 Calling trusted functions](#page-97-2) . . . . . . . . . . . . . . . . . . . . . 98 [7.9.19.1 Requirements](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.20 Invoking reschedule](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.20.1 Requirements](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . 99 7.9.21 [Resource](#page-98-3) handling . . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.22 The CoreID](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [7.9.22.1 Requirements](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . 100 7.9.23 Counter[s, background & rationale](#page-99-2) . . . . . . . . . . . . . . 100 [7.9.24 Multi-Core restrictions on](#page-100-0) Counters . . . . . . . . . . . . . . 101

[7.9.24.1 Requirements](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . 101 [7.9.25 Synchronization of](#page-101-0) Counters . . . . . . . . . . . . . . . . . 102 7.9.26 [Alarm](#page-102-0)s . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

[7.9.26.1 Requirements](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . 103 7.9.27 [ScheduleTable](#page-103-0)s . . . . . . . . . . . . . . . . . . . . . . . . 104

[7.9.27.1 Requirements](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . 104 [7.9.28 The spinlock mechanism](#page-103-2) . . . . . . . . . . . . . . . . . . . . 104

8 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[7.9.28.1 Requirements](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107 [7.9.29 Offline checks](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [7.9.29.1 Requirements](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . 108 [7.9.30 Auto start Objects](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.9.30.1 Requirements](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . 109

[without notification](#page-115-1) . . . . . . . . . . . . . . . . . . . 116

[ceiver notification by RTE](#page-117-0) . . . . . . . . . . . . . . . 118

[7.10 Inter-OS-Application Communicator \(IOC\)](#page-108-2) . . . . . . . . . . . . . . . . 109 [7.10.1 Background & Rationale](#page-108-3) . . . . . . . . . . . . . . . . . . . . 109 [7.10.2 IOC - General purpose](#page-111-0) . . . . . . . . . . . . . . . . . . . . . 112 [7.10.3 IOC functionality](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . 112 [7.10.3.1 Communication](#page-111-2) . . . . . . . . . . . . . . . . . . . . . 112 [7.10.3.2 Notification](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . 113 [7.10.4 IOC interface](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [7.10.5 IOC internal structure](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [7.10.6 IOC configuration and generation](#page-114-0) . . . . . . . . . . . . . . . 115 [7.10.7 IOC integration examples](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [7.10.7.1 Example 1 - 1:1 sender/receiver communication](#page-115-1)

[7.10.7.2 Example 2 - N:1 client/server communication with re-](#page-117-0)

[7.10.8 Future extensions](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . 119 [7.11 System Scalability](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [7.11.1 Background & Rationale](#page-118-2) . . . . . . . . . . . . . . . . . . . . 119 [7.11.2 Requirements](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [7.12 Hook Functions](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [7.12.1 Background & Rationale](#page-120-1) . . . . . . . . . . . . . . . . . . . . 121 [7.12.2 Requirements](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [7.13 Hardware peripheral access](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . 122 [7.13.1 Background & Rationale](#page-121-1) . . . . . . . . . . . . . . . . . . . . 122 [7.13.2 Requirements](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.14 Interrupt source API](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.14.1 Background & Rationale](#page-122-2) . . . . . . . . . . . . . . . . . . . . 123 [7.14.2 Requirements](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [7.15 Error classification](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [7.16 ARTI Debug Information](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [7.16.1 OS ARTI Objects](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . 126 [7.17 ARTI Hook Macros](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [7.17.1 Class AR\\_CP\\_OS\\_APPLICATION](#page-127-0) . . . . . . . . . . . . . . . 128 [7.17.2 Class AR\\_CP\\_OS\\_TASK](#page-128-0) . . . . . . . . . . . . . . . . . . . . 129 [7.17.3 Class AR\\_CP\\_OS\\_CAT2ISR](#page-130-0) . . . . . . . . . . . . . . . . . . 131 [7.17.4 Class AR\\_CP\\_OS\\_SERVICECALLS](#page-132-0) . . . . . . . . . . . . . . 133 [7.17.5 Class AR\\_CP\\_OS\\_SPINLOCK](#page-135-0) . . . . . . . . . . . . . . . . . 136 [7.17.6 Class AR\\_CP\\_OS\\_HOOK](#page-136-0) . . . . . . . . . . . . . . . . . . . 137

[8 API specification](#page-137-0) 138

9 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[8.1 Constants](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.1.1 Error codes of type](#page-137-2) StatusType . . . . . . . . . . . . . . . 138

[8.2 Macros](#page-137-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.3 Type definitions](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 8.3.1 ApplicationType [\(for OS-Applications\)](#page-138-1) . . . . . . . . . . 139 8.3.2 [ApplicationStateType](#page-138-2) . . . . . . . . . . . . . . . . . . . 139 8.3.3 [ApplicationStateRefType](#page-139-0) . . . . . . . . . . . . . . . . . 140 8.3.4 [TrustedFunctionIndexType](#page-139-1) . . . . . . . . . . . . . . . . 140 8.3.5 [TrustedFunctionParameterRefType](#page-139-2) . . . . . . . . . . 140 8.3.6 [AccessType](#page-139-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 8.3.7 [ObjectAccessType](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . 141 8.3.8 [ObjectTypeType](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . 141 8.3.9 [MemoryStartAddressType](#page-141-0) . . . . . . . . . . . . . . . . . 142 8.3.10 [MemorySizeType](#page-141-1) . . . . . . . . . . . . . . . . . . . . . . . . 142 8.3.11 [ISRType](#page-141-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 8.3.12 [ScheduleTableType](#page-142-0) . . . . . . . . . . . . . . . . . . . . . 143 8.3.13 [ScheduleTableStatusType](#page-142-1) . . . . . . . . . . . . . . . . . 143 8.3.14 [ScheduleTableStatusRefType](#page-142-2) . . . . . . . . . . . . . . 143 8.3.15 [ProtectionReturnType](#page-143-0) . . . . . . . . . . . . . . . . . . . 144 8.3.16 [RestartType](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 144 8.3.17 [PhysicalTimeType](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . 145 8.3.18 [CoreIdType](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 8.3.19 [SpinlockIdType](#page-144-2) . . . . . . . . . . . . . . . . . . . . . . . . 145 8.3.20 [TryToGetSpinlockType](#page-145-0) . . . . . . . . . . . . . . . . . . . 146 8.3.21 [IdleModeType](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . 146 8.3.22 [AreaIdType](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 146

[8.4 Function definitions](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 8.4.1 [GetApplicationID](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . 147 8.4.2 [GetCurrentApplicationID](#page-146-2) . . . . . . . . . . . . . . . . . 147 8.4.3 [GetISRID](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 8.4.4 [CallTrustedFunction](#page-148-0) . . . . . . . . . . . . . . . . . . . . 149 8.4.5 [CheckISRMemoryAccess](#page-150-0) . . . . . . . . . . . . . . . . . . . 151 8.4.6 [CheckTaskMemoryAccess](#page-150-1) . . . . . . . . . . . . . . . . . . 151 8.4.7 [CheckObjectAccess](#page-151-0) . . . . . . . . . . . . . . . . . . . . . 152 8.4.8 [CheckObjectOwnership](#page-152-0) . . . . . . . . . . . . . . . . . . . 153 8.4.9 [StartScheduleTableRel](#page-153-0) . . . . . . . . . . . . . . . . . . 154 8.4.10 [StartScheduleTableAbs](#page-154-0) . . . . . . . . . . . . . . . . . . 155 8.4.11 [StopScheduleTable](#page-155-0) . . . . . . . . . . . . . . . . . . . . . 156 8.4.12 [NextScheduleTable](#page-156-0) . . . . . . . . . . . . . . . . . . . . . 157 8.4.13 [StartScheduleTableSynchron](#page-157-0) . . . . . . . . . . . . . . 158 8.4.14 [SyncScheduleTable](#page-158-0) . . . . . . . . . . . . . . . . . . . . . 159 8.4.15 [SetScheduleTableAsync](#page-160-0) . . . . . . . . . . . . . . . . . . 161 8.4.16 [GetScheduleTableStatus](#page-161-0) . . . . . . . . . . . . . . . . . 162 8.4.17 [IncrementCounter](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . 163 8.4.18 [GetCounterValue](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . 164 8.4.19 [GetElapsedValue](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . 164 8.4.20 [TerminateApplication](#page-164-0) . . . . . . . . . . . . . . . . . . . 165 8.4.21 [AllowAccess](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 167

10 of 335 Document ID 34: AUTOSAR\_SWS\_OS

8.4.22 [GetApplicationState](#page-167-0) . . . . . . . . . . . . . . . . . . . . 168 8.4.23 [GetNumberOfActivatedCores](#page-168-0) . . . . . . . . . . . . . . . 169 8.4.24 [GetCoreID](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 8.4.25 [StartCore](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 8.4.26 [GetSpinlock](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 170 8.4.27 [ReleaseSpinlock](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . 172 8.4.28 [TryToGetSpinlock](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . 173 8.4.29 [ShutdownAllCores](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . 174 8.4.30 [ControlIdle](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 175

8.4.31 ReadPeripheral8, [ReadPeripheral16](#page-174-1), ReadPeriph-

8.4.32 WritePeripheral8, [WritePeripheral16](#page-176-0), WritePe-

8.4.33 ModifyPeripheral8, [ModifyPeripheral16](#page-178-0), Modi-

[8.5 IOC](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [8.5.1 Imported types](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [8.5.2 Type definitions](#page-183-2) . . . . . . . . . . . . . . . . . . . . . . . . . 184 [8.5.3 Constants](#page-183-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [8.5.4 Function definitions](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . 185 8.5.4.1 [IocInit](#page-184-1) (DRAFT) . . . . . . . . . . . . . . . . . . . 185 8.5.4.2 IocSend/[IocWrite](#page-185-0) . . . . . . . . . . . . . . . . . . 186 8.5.4.3 IocSendGroup/[IocWriteGroup](#page-188-0) . . . . . . . . . . 189 8.5.4.4 [IocReceive](#page-191-0)/IocRead . . . . . . . . . . . . . . . . 192 8.5.4.5 [IocReceiveGroup](#page-193-0)/IocReadGroup . . . . . . . . . 194 8.5.4.6 [IocEmptyQueue](#page-196-0) . . . . . . . . . . . . . . . . . . . . 197

[8.6 Expected Interfaces](#page-196-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [8.6.1 Mandatory Interfaces](#page-196-2) . . . . . . . . . . . . . . . . . . . . . . 197 [8.6.2 Optional Interfaces](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . 198 [8.6.2.1 ReceiverPullCB](#page-197-1) . . . . . . . . . . . . . . . . . . . . . 198

[8.7 Hook functions](#page-197-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198 8.7.1 [ProtectionHook](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . 199 [8.7.2 Application specific](#page-199-0) StartupHook . . . . . . . . . . . . . . . 200 [8.7.3 Application specific](#page-199-1) ErrorHook . . . . . . . . . . . . . . . . 200 [8.7.4 Application specific](#page-200-0) ShutdownHook . . . . . . . . . . . . . . 201

[8.8 Service Interfaces](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [8.8.1 Port interface of Os](#page-200-2) . . . . . . . . . . . . . . . . . . . . . . . 201 [8.8.2 Client-Server-Interfaces](#page-201-0) . . . . . . . . . . . . . . . . . . . . . 202 [8.8.2.1 Os\\_Service](#page-201-1) . . . . . . . . . . . . . . . . . . . . . . . 202 [8.8.2.2 Implementation Data Types](#page-202-0) . . . . . . . . . . . . . . 203

[9 Sequence diagrams](#page-203-0) 204

11 of 335 Document ID 34: AUTOSAR\_SWS\_OS

8.4.34 [EnableInterruptSource](#page-180-0) . . . . . . . . . . . . . . . . . . 181 8.4.35 [DisableInterruptSource](#page-181-0) . . . . . . . . . . . . . . . . . 182 8.4.36 [ClearPendingInterrupt](#page-181-1) . . . . . . . . . . . . . . . . . . 182 8.4.37 [ActivateTaskAsyn](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . 183 8.4.38 [SetEventAsyn](#page-182-1) . . . . . . . . . . . . . . . . . . . . . . . . . 183

[eral32](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175

[ripheral32](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 177

[fyPeripheral32](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . 179

[9.1 Sequence chart for calling trusted functions](#page-203-1) . . . . . . . . . . . . . . . 204 [9.2 Sequence chart for usage of](#page-204-0) ErrorHook . . . . . . . . . . . . . . . . 205 [9.3 Sequence chart for](#page-205-0) ProtectionHook . . . . . . . . . . . . . . . . . . 206 [9.4 Sequence chart for](#page-206-0) StartupHook . . . . . . . . . . . . . . . . . . . . 207 [9.5 Sequence chart for](#page-206-1) ShutdownHook . . . . . . . . . . . . . . . . . . . 207 [9.6 Sequence diagrams of Sender Receiver communication over the IOC](#page-207-0) . 208 [9.6.1 Last-is-best communication](#page-207-1) . . . . . . . . . . . . . . . . . . . 208 [9.6.2 Queued communication without pull callback](#page-208-0) . . . . . . . . . 209 [9.6.3 Queued communication with pull callback](#page-209-0) . . . . . . . . . . . 210

[10 Configuration specification](#page-211-0) 212

12 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[10.1 How to read this chapter](#page-211-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 212 [10.1.1 Rules for paramters](#page-211-2) . . . . . . . . . . . . . . . . . . . . . . . 212 [10.2 Containers and configuration parameters](#page-211-3) . . . . . . . . . . . . . . . . . 212 [10.2.1 Os](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [10.2.2 OsAlarmSetEvent](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . . 215 [10.2.3 OsAlarm](#page-214-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 215 [10.2.4 OsAlarmAction](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 217 [10.2.5 OsAlarmActivateTask](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . 218 [10.2.6 OsAlarmAutostart](#page-217-1) . . . . . . . . . . . . . . . . . . . . . . . . 218 [10.2.7 OsAlarmCallback](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . . . 220 [10.2.8 OsAlarmIncrementCounter](#page-219-1) . . . . . . . . . . . . . . . . . . . 220 [10.2.9 OsApplication](#page-220-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 221 [10.2.10 OsApplicationHooks](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . 227 [10.2.11 OsApplicationTrustedFunction](#page-228-0) . . . . . . . . . . . . . . . . . 229 [10.2.12 OsAppMode](#page-229-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 230 [10.2.13 OsCounter](#page-229-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 230 [10.2.14 OsEvent](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [10.2.15 OsDriver](#page-233-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [10.2.16 OsHooks](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235 [10.2.17 OsIsr](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 238 [10.2.18 OsIsrResourceLock](#page-241-0) . . . . . . . . . . . . . . . . . . . . . . . 242 [10.2.19 OsIsrTimingProtection](#page-241-1) . . . . . . . . . . . . . . . . . . . . . . 242 [10.2.20 OsOS](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 245 [10.2.21 OsPeripheralArea](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . . . 248 [10.2.22 OsResource](#page-249-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 250 [10.2.23 OsScheduleTable](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . . . 251 [10.2.24 OsScheduleTableAutostart](#page-253-0) . . . . . . . . . . . . . . . . . . . 254 [10.2.25 OsScheduleTableEventSetting](#page-255-0) . . . . . . . . . . . . . . . . . 256 [10.2.26 OsScheduleTableExpiryPoint](#page-256-0) . . . . . . . . . . . . . . . . . . 257 [10.2.27 OsScheduleTableTaskActivation](#page-256-1) . . . . . . . . . . . . . . . . 257 [10.2.28 OsScheduleTblAdjustableExpPoint](#page-257-0) . . . . . . . . . . . . . . . 258 [10.2.29 OsScheduleTableSync](#page-258-0) . . . . . . . . . . . . . . . . . . . . . 259 [10.2.30 OsSpinlock](#page-259-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [10.2.31 OsTask](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 261 [10.2.32 OsTaskAutostart](#page-265-0) . . . . . . . . . . . . . . . . . . . . . . . . . 266

[10.2.33 OsTaskResourceLock](#page-265-1) . . . . . . . . . . . . . . . . . . . . . . 266 [10.2.34 OsTaskTimingProtection](#page-266-0) . . . . . . . . . . . . . . . . . . . . 267 [10.2.35 OsTimeConstant](#page-268-0) . . . . . . . . . . . . . . . . . . . . . . . . . 269 [10.3 Containers and configuration parameter extensions of the IOC](#page-269-0) . . . . . 270 [10.3.1 OsIoc](#page-270-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 271 [10.3.2 OsIocCommunication](#page-270-1) . . . . . . . . . . . . . . . . . . . . . . 271 [10.3.3 OsIocSenderProperties](#page-271-0) . . . . . . . . . . . . . . . . . . . . . 272 [10.3.4 OsIocReceiverProperties](#page-273-0) . . . . . . . . . . . . . . . . . . . . 274 [10.3.5 OsIocDataProperties](#page-275-0) . . . . . . . . . . . . . . . . . . . . . . 276 [10.4 Containers and configuration parameters for ARTI](#page-277-0) . . . . . . . . . . . 278 [10.4.1 ArtiHardware](#page-277-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 278 [10.4.2 ArtiHardwareCoreClass](#page-278-0) . . . . . . . . . . . . . . . . . . . . . 279 [10.4.3 ArtiHardwareCoreInstance](#page-281-0) . . . . . . . . . . . . . . . . . . . 282 [10.4.4 ArtiOs](#page-285-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 286 [10.4.5 ArtiOsAlarmClass](#page-287-0) . . . . . . . . . . . . . . . . . . . . . . . . 288 [10.4.6 ArtiOsAlarmInstance](#page-288-0) . . . . . . . . . . . . . . . . . . . . . . 289 [10.4.7 ArtiOsClass](#page-291-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 292 [10.4.8 ArtiOsContextClass](#page-292-0) . . . . . . . . . . . . . . . . . . . . . . . 293 [10.4.9 ArtiOsContextInstance](#page-293-0) . . . . . . . . . . . . . . . . . . . . . 294 [10.4.10 ArtiOsInstance](#page-295-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 296 [10.4.11 ArtiOsIsrClass](#page-298-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 299 [10.4.12 ArtiOsIsrInstance](#page-299-0) . . . . . . . . . . . . . . . . . . . . . . . . 300 [10.4.13 ArtiOsMessageContainerClass](#page-301-0) . . . . . . . . . . . . . . . . . 302 [10.4.14 ArtiOsMessageContainerInstance](#page-302-0) . . . . . . . . . . . . . . . 303 [10.4.15 ArtiOsResourceClass](#page-305-0) . . . . . . . . . . . . . . . . . . . . . . 306 [10.4.16 ArtiOsResourceInstance](#page-306-0) . . . . . . . . . . . . . . . . . . . . 307 [10.4.17 ArtiOsStackClass](#page-309-0) . . . . . . . . . . . . . . . . . . . . . . . . 310 [10.4.18 ArtiOsStackInstance](#page-310-0) . . . . . . . . . . . . . . . . . . . . . . . 311 [10.4.19 ArtiOsTaskClass](#page-312-0) . . . . . . . . . . . . . . . . . . . . . . . . . 313 [10.4.20 ArtiOsTaskInstance](#page-315-0) . . . . . . . . . . . . . . . . . . . . . . . 316 [10.5 Published Information](#page-319-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 320

[11 Generation of the OS](#page-320-0) 321

[12 Application Notes](#page-323-0) 324

13 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[12.1 Hooks](#page-323-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 324 [12.2 Providing Trusted Functions](#page-323-2) . . . . . . . . . . . . . . . . . . . . . . . . 324 [12.3 Software Components and OS-Applications](#page-325-0) . . . . . . . . . . . . . . . 326 [12.4 Global Time Synchronization](#page-325-1) . . . . . . . . . . . . . . . . . . . . . . . 326 [12.5 Working with FlexRay](#page-325-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 326 [12.6 Migration from OIL to XML](#page-327-0) . . . . . . . . . . . . . . . . . . . . . . . . . 328 [12.7 Debug support](#page-327-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 328 [12.8 Integration hints for peripheral protection](#page-328-0) . . . . . . . . . . . . . . . . . 329 [12.9 Termination of OS-Applications](#page-329-0) . . . . . . . . . . . . . . . . . . . . . . 330

[11.1 Read in configuration](#page-320-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 321 [11.2 Consistency check](#page-320-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 321 [11.3 Generating operating system](#page-322-0) . . . . . . . . . . . . . . . . . . . . . . . 323

[13 AUTOSAR Service implemented by the OS](#page-331-0) 332

[14 Outlook on Memory Protection Configuration](#page-333-0) 334

[A Not applicable requirements](#page-334-0) 335

14 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[14.1 Configuration Approach](#page-333-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 334

[13.1 Scope of this Chapter](#page-331-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 332 [13.1.1 Package](#page-331-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 332 [13.2 Overview](#page-331-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 332 [13.3 Specification of the Ports and Port Interfaces](#page-331-4) . . . . . . . . . . . . . . 332

<span id="page-14-0"></span>**1 Introduction and functional overview**

AUTOSAR OS, here are the basic features of the OS

• provides a priority-based scheduling policy

• is amenable to reasoning of real-time performance

This document describes extensions to, and restrictions of [\[2\]](#page-20-4).

• provides protective functions (memory, timing etc.) at run-time

• is hostable on low-end controllers and without external resources

• is configured and scaled statically

document.

This document describes the essential requirements on the AUTOSAR Operating Sys-

In general, operating systems can be split up in different groups according to their characteristics, e.g. statically configured vs. dynamically managed. To classify the

This feature set defines the type of OS commonly used in the current generation of automotive ECUs, except for Telematic/Infotainment systems. It is assumed that Telematic/Infotainment systems will continue to use proprietary OSs under the AUTOSAR framework (e.g. Windows CE, VxWorks, QNX, etc.). In the case where AUTOSAR components are needed to run on these proprietary OSs, the interfaces defined in this document should be provided as an Operating System Abstraction Layer (OSAL).

This document uses the industry standard [\[2\]](#page-20-4) (ISO 17356-3) as the basis for the AUTOSAR OS. The reader should be familiar with this standard before reading this

15 of 335 Document ID 34: AUTOSAR\_SWS\_OS

tem to satisfy the top-level requirements presented in the AUTOSAR SRS [\[1\]](#page-20-3).

<span id="page-15-0"></span>**2 Acronyms and Abbreviations**

API Application Programming Interface

BSWMD Basic Software Module Description

IOC Inter OS-Application communicator

OIL OSEK Implementation Language

ISR Interrupt Service Routine

ARTI AUTOSAR Run-time interface

ECC Extended Conformance Class ECU Electronic Control Unit

Abbreviation Description

AR AUTOSAR

BSW Basic Software

CDD Complex Driver COM Communication

HW Hardware ID Identifier

MC Multi-Core

MCU Microcontroller Unit ME Mutual exclusion MPU Memory Protection Unit NMI Non maskable interrupt

OS Operating System

SC Single-Core

SW Software

Cardinality The number of items in a set.

<span id="page-15-1"></span>**2.1 Glossary of Terms**

Term Definition

RTE Run-Time Environment RTOS Real Time Operating System

SWC Software Component SWFRT Software FreeRunningTimer

SLA Software Layered Architecture

The glossary below includes acronyms and abbreviations relevant to the AUTOSAR

Operating System module that are not included in the [\[3,](#page-20-5) AUTOSAR glossary].

LE A locatable entity is a distinct piece of software that has the same effect regardless of which core it is located.

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

Access Right An indication that an object (e.g. Task, ISR, hook function) of an OS-Application has the permission

5

16 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Counter An operating system object that registers a count in ticks. There are two types of counters:

of access or manipulation with respect to memory, OS services or (set of) OS objects.

4

Deadline The time at which a Task/Category 2 ISR must reach a certain point during its execution defined by system design relative to the stimulus that triggered activation. See figure [2.1](#page-19-0)

"in software".

Delay The number of ticks between two adjacent expiry points on a ScheduleTable.

= (Duration-X.Offset)+Y.Offset

Duration The number of ticks from a notional zero at which a ScheduleTable wraps.

the integrator).

Initial Offset The smallest expiry point offset on a ScheduleTable. This can be zero.

Category 2 interrupts disabled/suspended . Interrupt Source Enable The switch which enables a specific interrupt source in the hardware.

Y.Offset-X.Offset

ScheduleTable.

making OS service calls. Execution Budget Maximum permitted execution time for a Task/ISR.

> sets Events. Initial Expiry Point

Final Expiry Point

hook functions Applicationspecific

represents a new arrival.

See figure [2.1](#page-19-0)

Expiry Point

Hook Function

A pair of expiry points X and Y are said to be adjacent when:

For example: X.Delay is the delay from X to the next expiry point. Deviation The minimum number of ticks between the current position on an explicitly synchronized

Execution Time **Tasks:** The net time a Task spends in the RUNNING state without entering the SUSPENDED or

maintained by the peripheral "in hardware".

A Counter that is advanced by hardware (e.g. timer). The count value is

• There is no expiry point Z such that X.Offset < Z.Offset < Y.Offset. In this case the Delay =

• X and Y are the Final Expiry Point and the Initial Expiry Point respectively. In this case Delay

When used in the text, Delay is a relative number of ticks measured from a specified expiry point.

WAITING state excluding all preemptions due to ISRs which preempt the Task. An extended Task executing the [WaitEvent](#page-20-6) API call to wait on an Event which is already set notionally enters the WAITING state. For multiple activated basic Tasks the net time is per activation of a Task. **ISRs:** The net time from the first to the last instruction of the user provided Category 2 interrupt handler excluding all preemptions due to higher priority ISRs executing in preference.

Execution time includes the time spent in the error, pretask and posttask hooks and the time spent

The offset on a ScheduleTable, measured from zero, at which the OS activates Tasks and/or

A Hook function is implemented by the user and invoked by the operating system in the case of certain incidents. In order to react to these on system or application level, there are two kinds of

Hook functions within the scope of an individual OS-Application.

System-specific Hook functions within the scope of the complete system (in general provided by

Activation of a Task always represents a new arrival. This applies in the case of multiple activations,

**Extended Tasks:** The time between successively entering the READY state from the SUSPENDED or WAITING states. Setting an Event for a Task in the WAITING state represents a new arrival if the Task is waiting on the Event. Waiting for an Event in the RUNNING state which is already set

The expiry point with the smallest offset

The expiry point with the largest offset

Interarrival Time **Basic Tasks:** The time between successively entering the READY state from the SUSPENDED state.

**ISRs:** The time between successive occurrences of an interrupt.

Interrupt Lock Time The time for which a Task/ISR executes with Category 1 interrupts disabled/suspended and/or

5

17 of 335 Document ID 34: AUTOSAR\_SWS\_OS

even if an existing instance of the Task is in the RUNNING or READY state.

ScheduleTable and the value of the synchronization count modulo the duration of the

A Counter which is incremented by making the [IncrementCounter](#page-162-1) API call (see [\[SWS\\_Os\\_00399\]](#page-162-2)). The count value is maintained by the operating system

Term Definition

Hardware Counter

Software Counter

4

specific, e.g. it can contain the start addresses of the interrupt service routines. Final Delay The difference between the Final Expiry Point offset and the duration on a ScheduleTable in ticks.

(software) interrupt service routines. The real content of the Interrupt Vector Table is very hardware

This value defines the delay from the Final Expiry Point to the logical end of the ScheduleTable

The operating system frees all system objects, e.g. forcibly terminates Tasks, disables interrupts, etc., which are associated to the OS-Application. OS-Application and internal variables are

This is distinct from a Memory Management Unit (MMU) that provides a mapping between virtual

Privileged In general, in "privileged mode" unrestricted access is available to memory as

Trusted An OS-Application that may be executed in privileged mode and may have

Non-trusted An OS-Application that is executed in non-privileged mode has restricted access

Illegal service A protection error that violates the service protection, e.g. unauthorized call to

An OS-Application can be restarted after self-termination or being forcibly terminated because of a

can be grouped together to customize the operating system to the needs of the application. There are 4 defined groups of features which are named scalability classes. For details see Chapter [7.11](#page-118-1)

protection error. When an OS-Application is restarted, the OS activates the configured

applications can provide trusted functions.

to the API and hardware resources. OS object Object that belongs to a single OS-Application: Task, ISR, Alarm, Event, ScheduleTable, Resource, Trustedfunction, Counter, application-specific hook.

Timing fault A protection error that violates the timing protection.

Resource Lock Time The time an OSEK Resource is held by a Task/ISR (excluding the preemptions of the Task/ISR

Response Time The time between a Task/ISR being made ready to execute and generating a specified response.

Scalability Class The features of the OS (e.g. Memory Protection or Timing Protection), described by this document,

5

18 of 335 Document ID 34: AUTOSAR\_SWS\_OS

division by zero, illegal instruction etc.

unrestricted access to the API and hardware resources. Only trusted

A protection error caused by access to an address in a manner for which no

Interrupt Vector Table Conceptually, the interrupt vector table contains the mapping from hardware interrupt requests to

Forced Termination The OS terminates the Task/Category 2 ISR and does "unlock" it's held resources. For details see

linker and, consequently, definitions are stored "linker-specific" in the linker file.

Linker File File containing linking settings for the linker. The syntax of the linker file depends on the specific

Memory Protection Unit A Memory Protection Unit (MPU) enables memory partitioning with individual protection attributes.

Note that some devices may realize the functionality of an MPU in an MMU.

well as the underlying hardware.

Non-privileged In "non-privileged mode" access is restricted. Modulus The number of ticks required to complete a full wrap of an OSEK Counter. This is equal to [OsCounterMaxAllowedValue](#page-229-2) +1 ticks of the Counter.

for single-shot and "nexted" ScheduleTables.

potentially left in an undefined state.

Lock Budget Maximum permitted Interrupt Lock Time or Resource Lock Time.

A collection of OS objects

OS Service OS services are the API of the operating system.

by higher prior Tasks/ISRs).

[OsRestartTask](#page-224-0).

Memory access violation

Hardware exception

[\[SWS\\_Os\\_00108\]](#page-81-1) and [\[SWS\\_Os\\_00109\]](#page-82-2).

Master core A master core is a core from which the AUTOSAR system is bootstrapped.

addresses and physical memory locations at runtime.

Describes the permissions available on a processor.

Systematic error in the software of an OS-Application.

OS service.

The time includes all preemptions. See figure [2.1](#page-19-0)

access right exists.

Term Definition

Forced OS-Application

Termination

Mode

OS-Application

Protection Error

Restart an OS-Application

4

From the linker perspective, two different sides can be distinguished: Input section memory section in an input object file of the linker.

Output section memory section in an output object file of the linker. Set (of OS objects) This document uses the term set, indicating a collection of the same type of OS objects, in the strict

- a set contains zero or more OS objects (this means a set can be empty)

Spinlock A spinlock is a locking mechanism where the Task waits in a loop (*spins*) repeatedly checking for a

Spinlock variable A spinlock variable is a shared variable used by a spinlock to indicate whether a spinlock is free or

changing of the variable typically requires an atomic operation.

Start symbol Tags the start of a memory section

End symbol Tags the end of a memory section

that is smaller than or equal to a precision threshold.

Event(s).

The longest possible execution time.

Part of an object file in which instructions or data are combined to form a unit (contiguous address space in memory allocated for data or code). A section in an object file (object file format) has a

- the OS objects in the set are unique (this means there cannot be duplicate OS objects in the set)

As the Task remains active but is not doing anything useful, a spinlock is a busy waiting mechanism

The value indicates whether the lock is free or not. In Multi-Core systems the comparison and

Address label that can be imported/used by software modules and resolved by the linker. The precise syntax of the labels is linker-specific. Here, these address labels are used to identify the

Synchronization with a synchronization Counter is achieved, if the expiry points of the ScheduleTable are processed within an absolute deviation from the synchronization Counter

Extended Task A Task which can block by itself and wait for (OS) Event(s).

Trustedfunction A service provided by a trusted OS-Application that can be used by other OS-Applications (trusted

Write access Storing a value in a register or memory location. All memory accesses that have the consequence

19 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The "Synchronization Counter", distinct from an OS Counter object, is an external Counter, external to the OS, against which expiry points of a ScheduleTable are synchronized

A Task is the object which executes (user) code and which is managed by the OS. E.g. the OS switches between different Tasks (*schedules*). There are 2 types of Tasks; for more details see [\[2\]](#page-20-4). Basic Task A Task which cannot block by itself. This means that it cannot wait for (OS)

of writing (e.g. reads that have the side effect of writing to a memory location) are treated as write

ScheduleTable Encapsulation of a statically defined set of expiry points.

mathematical sense, i.e.:

shared variable to become a certain value.

start and end of memory sections.

name and a size.

occupied.

Time Frame The minimum inter-arrival time for a Task/ISR.

or non-trusted).

accesses.

Term Definition

Section

Symbol

Synchronization of ScheduleTables with a synchronization Counter

Synchronization Counter

Worst case execution time (WCET)

Task

<span id="page-19-0"></span>**Figure 2.1: Definition of Timing Terminology**

20 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-20-0"></span>**3 Related documentation**

<span id="page-20-3"></span>[1] Requirements on Operating System

AUTOSAR\_SRS\_OS

AUTOSAR\_TR\_Glossary

<span id="page-20-8"></span>[5] Virtual Functional Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-20-48"></span>[10] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-20-49"></span>[11] Software Component Template

<span id="page-20-50"></span>[12] Specification of Memory Mapping

<span id="page-20-2"></span>**3.2 Related specification**

<span id="page-20-43"></span><span id="page-20-42"></span><span id="page-20-41"></span><span id="page-20-40"></span><span id="page-20-39"></span><span id="page-20-37"></span><span id="page-20-36"></span><span id="page-20-35"></span><span id="page-20-34"></span><span id="page-20-33"></span><span id="page-20-32"></span><span id="page-20-31"></span><span id="page-20-29"></span><span id="page-20-28"></span><span id="page-20-25"></span><span id="page-20-24"></span><span id="page-20-23"></span><span id="page-20-22"></span><span id="page-20-21"></span><span id="page-20-20"></span><span id="page-20-19"></span><span id="page-20-18"></span><span id="page-20-17"></span><span id="page-20-16"></span><span id="page-20-15"></span><span id="page-20-14"></span><span id="page-20-13"></span><span id="page-20-12"></span><span id="page-20-11"></span><span id="page-20-6"></span>.

AUTOSAR\_SWS\_MemoryMapping

<span id="page-20-10"></span>[7] Requirements on Free Running Timer AUTOSAR\_SRS\_FreeRunningTimer

<span id="page-20-5"></span>[3] Glossary

<span id="page-20-1"></span>**3.1 Input documents & related standards and norms**

tions – Part 3: OSEK/VDX Operating System (OS)

<span id="page-20-7"></span>[4] General Specification of Basic Software Modules

<span id="page-20-9"></span>[6] General Requirements on Basic Software Modules

<span id="page-20-47"></span>[9] Specification of AUTOSAR Run-Time Interface AUTOSAR\_SWS\_ClassicPlatformARTI

AUTOSAR\_TPS\_SoftwareComponentTemplate

General], which is also valid for AUTOSAR Operating System.

<span id="page-20-45"></span><span id="page-20-44"></span><span id="page-20-38"></span><span id="page-20-30"></span><span id="page-20-27"></span><span id="page-20-26"></span>All OSEK OS related types, defines and functions can be found in [\[2\]](#page-20-4)

required specification for AUTOSAR Operating System.

tions – Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-20-4"></span>[2] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

<span id="page-20-46"></span>[8] ISO 17356-6: Road vehicles – Open interface for embedded automotive applica-

AUTOSAR provides a *General Specification on Basic Software Modules* [\[4,](#page-20-7) SWS BSW

Thus, the specification [\[4,](#page-20-7) SWS BSW General] shall be considered as additional and

21 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-21-0"></span>**4 Constraints and assumptions**

some classes of fault propagation in a safety-case.

• **NOT** : negation of a single term e.g. NOT Weekend

The expression NOT X AND Y means (NOT X) AND (Y)

• **OR** : disjunction of two terms e.g. Monday OR Tuesday

• **AND** : conjunction of two terms e.g. Weekend AND Saturday

This document makes the following assumptions about the referenced related stan-

• [\[2\]](#page-20-4) provides a sufficiently flexible scheduling policy to schedule AUTOSAR sys-

• [\[2\]](#page-20-4) is a mature specification and implementations are used in millions of ECUs

• [\[2\]](#page-20-4) does not provide enough support for isolating multi-source software compo-

• [\[2\]](#page-20-4) does not provide enough runtime support for demonstrating the absence of

The specification uses the following operators when requirements specify multiple

A requirement comprising multiple terms is evaluated left to right. The precedence

Where operators of the same precedence are used in the same sentence, commas are

The configuration of an AUTOSAR system [\[5\]](#page-20-8) maps the *runnables* of a *software component* to (one or more) Tasks that are scheduled by the operating system. All runnables in a Task share the same protection boundary. In AUTOSAR, a software component

22 of 335 Document ID 34: AUTOSAR\_SWS\_OS

used to disambiguate. The expression X AND Y, OR Z means (X AND Y) OR Z.

<span id="page-21-1"></span>**4.1 Existing Standards**

dards and norms:

tems.

worldwide.

<span id="page-21-2"></span>**4.2 Terminology**

• Highest Precedence **NOT**

• Lowest Precedence **AND OR**

<span id="page-21-3"></span>**4.3 Interaction with the RTE**

terms:

rules are:

nents at runtime.

must not include an interrupt handler. A software component is therefore implemented

Runnables get access to hardware-sourced data through the AUTOSAR RTE. The RTE provides the runtime interface between runnables and the basic software modules. The basic software modules also comprise a number of Tasks and ISRs that are scheduled

It is assumed that the software component templates and the description of the basic software modules provide sufficient information about the required runtime behavior to

Systems that do not use the OS defined in AUTOSAR can provide a platform for the execution of AUTOSAR software components using an Operating System Abstraction

microprocessors. There is considerable variation in the features offered by these architectures. Therefore this section attempts to capture a common set of architectural

Hardware assumptions shall remain assumptions and shall not become official

2. The HW offers a method that can be used by the SW to identify a core.

3. The hardware supports atomic read and atomic write operations for a fixed word

4. The hardware supports some atomic Test-And-Set functionality or similar functionalities that can be used to build a critical section shared between cores. Ad-

<span id="page-22-3"></span>In this context "architecture" encompasses: the connections between cores and memory, and to

23 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Layer. The interface to the OSAL is exactly that defined for the AUTOSAR OS.

There are currently several existing and suggested HW-architectures[1](#page-22-3)

as runnables executing within the body of a Task, or set of Tasks, only.

be able to specify the attributes of Tasks required to configure the OS.

<span id="page-22-0"></span>**4.4 Operating System Abstraction Layer (OSAL)**

<span id="page-22-1"></span>**4.5 Multi-Core Hardware assumptions**

1. More than one core on the same piece of silicon.

length depending on the hardware.

ditional atomic operations may exist.

features required for Multi-Core.

AUTOSAR requirements.

<span id="page-22-2"></span>**4.5.1 CPU Core features**

peripherals and how interrupts work.

1

by the operating system.

AUTOSAR CP R22-11

for Multi-Core

5. The cores may have the same instruction set; at least a common basic instruction set is available on all cores. Core specific add-ons may exist, but they are not

6. The cores have the same data representation. For example, the same size of

7. If per-core caches exist, AUTOSAR requires support for RAM - cache coherency in HW or in SW. In software means that the cache-controller can be programmed by the SW in a way that it invalidates cache lines or excludes certain memory

8. In case of an exception (such as an illegal memory reference or divide by zero)

• Shared RAM is available to all cores; at least all cores can share a substantial

• Flash shall be shared between all cores at least. However, performance can be improved if Flash/RAM can be partitioned so that there are separate pathways

• A single address space is assumed, at least in the shared parts of the memory

• The AUTOSAR Multi-Core architecture shall be capable to run on systems that do and do not support memory protection. If memory protection exists, all cores

• In AUTOSAR R4.0, it is not supported to activate additional cores under control

• The AUTOSAR OS Resource algorithm is not supported across cores. Resources can be used locally, between Tasks that are bound to the same core

24 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• The scheduling algorithm does not assign Tasks dynamically to cores.

but not between Tasks/ISRs which are bound to different cores.

are covered by a hardware-based memory protection.

of AUTOSAR after the Operating System was started.

9. For notification purposes, it is possible to trigger an interrupt/trap on any core.

the exception occurs on the core that introduced the exception.

considered.

regions from caching.

<span id="page-23-0"></span>**4.5.2 Memory features**

part of the memory.

from cores to Flash.

<span id="page-23-1"></span>**4.5.3 Multi-Core Limitations**

address space.

integer, same byte and bit order, etc.

The core AUTOSAR operating system assumes free access to hardware resources, which are managed by the OS itself. This includes, but is not limited to, the following

Specific (extended) features of the core operating system extend the requirements on hardware resource. The following list outlines the features that have requirements on the hardware. Systems that do not use these OS features do not have these hardware

• Memory Protection: A hardware memory protection unit is required. All memory accesses that have the consequence of writing (e.g. reads that have the side

• Time Protection: Timer Hardware for monitoring execution times and arrival rates.

• *Privileged* and *non-privileged* modes on the MCU: to protect the OS against internal corruption caused by writes to OS controlled registers. This mode must not allow OS-Applications to circumvent protection (e.g. write registers which govern memory protection, write to processor status word etc.). The privileged mode must be under full control of the protected OS which uses the mode internally and to transfer control back and forth from a non-trusted OS-Application to a trusted OS-Application. The microprocessor must support a controlled means

effect of writing to a memory location) shall be treated as writes.

• Local/Global Time Synchronization: A global time source is needed.

In general hardware failures in the processor are not detected by the operating system. In the event of hardware failure, correct operation of the OS cannot be guaranteed.

The resources managed by a specific OS implementation have to be defined within the

The API of the operating system is defined as C function calls or macros. If other

25 of 335 Document ID 34: AUTOSAR\_SWS\_OS

which moves a processor into this privileged mode.

languages are used, they must adapt to the C interface.

appropriate configuration file of the OS.

<span id="page-24-2"></span>**4.6.2 Programming Language**

<span id="page-24-0"></span>**4.6 Limitations**

• interrupt control registers

• processor status words

• stack pointer(s)

<span id="page-24-1"></span>**4.6.1 Hardware**

hardware:

requirements.

The operating system does not provide services for dynamic memory management.

The operating system has the same design constraints regarding size and scalability under which [\[2\]](#page-20-4) was designed. The immediate domain of applicability is therefore currently body, chassis and power train ECUs. However, there is no reason that the

26 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OS cannot be used to implement ECUs for infotainment applications.

<span id="page-25-0"></span>**4.6.3 Miscellaneous**

<span id="page-25-1"></span>**4.7 Applicability to car domains**

<span id="page-26-0"></span>**5 Dependencies to other modules**

ters.

interrupt is required.

<span id="page-26-1"></span>**5.1 File structure**

<span id="page-26-2"></span>**5.1.1 Code file structure**

<span id="page-26-3"></span>**5.1.2 Header file structure**

<span id="page-26-4"></span>**5.1.3 ARTI File Structure**

file, too.

quirements in the [\[6,](#page-20-9) General SRS].

all other header files, which they require.

expanded to empty macros (*nothing*).

[ScheduleTable](#page-158-1) service.

generated by the IOC to transmit data.

There are no forced dependencies on other modules, however:

• It is assumed that the operating system may use timer units directly to drive coun-

• If the user needs to drive scheduling directly from global time, then a global time

• If the user needs to synchronize the processing of a ScheduleTable to a global time, the operating system needs to be told the global time using the [Sync-](#page-158-1)

• The IOC described in this document provides communication between OS-Applications. The IOC generation is based on configuration information which is generated by the RTE generator. On the other hand the RTE uses functions

The code file structure of the Operating System module is not fixed, besides the re-

The IOC generator generates an additional header file Ioc.h. Users of the Ioc.h shall include the Ioc.h file. If an implementation of the IOC requires additional header files, it is free to include them. The header files are self-contained, that means they will include

To support ARTI based debugging and tracing, all source files of the OS module with ARTI hook macros shall include an "Os\_Arti.h" file. This file (along with the corresponding Arti.h and Arti.c file) will be provided by the ARTI hook implementer, i.e. the tracing tool. When building the final executable, the linker will pull in the compiled Arti.c

The usage of the ARTI hook macros is configurable. If the OS is configured to not use ARTI, the inclusion of "Os\_Arti.h" may be omitted, and the ARTI hooks macros may be

27 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[\[SWS\\_Os\\_00836\]](#page-125-2) [\[SWS\\_Os\\_00837\]](#page-125-3)

[\[SWS\\_Os\\_00839\]](#page-127-1) [\[SWS\\_Os\\_00841\]](#page-130-1) [\[SWS\\_Os\\_00842\]](#page-132-1) [\[SWS\\_Os\\_00844\]](#page-132-2) [\[SWS\\_Os\\_00846\]](#page-135-1) [\[SWS\\_Os\\_00857\]](#page-136-1)

[\[SWS\\_Os\\_00856\]](#page-136-2) [\[SWS\\_Os\\_00857\]](#page-136-1)

[\[SWS\\_Os\\_00838\]](#page-127-2)

[\[SWS\\_Os\\_00840\]](#page-128-1)

[\[SWS\\_Os\\_00849\]](#page-130-2)

[\[SWS\\_Os\\_00843\]](#page-132-3)

[\[SWS\\_Os\\_00845\]](#page-135-2)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

<span id="page-27-0"></span>**6 Requirements Tracing**

<span id="page-27-1"></span>**[RS\_ARTIFO\_-**

<span id="page-27-3"></span>**[RS\_ARTIFO\_-**

**00014]**

**00015]**

this requirement is not fulfilled by this document.

intrusion

format

<span id="page-27-2"></span>**[RS\_Arti\_00029]** AUTOSAR shall support

<span id="page-27-4"></span>**[RS\_Arti\_00030]** AUTOSAR shall support

<span id="page-27-5"></span>**[RS\_Arti\_00031]** AUTOSAR shall support

<span id="page-27-6"></span>**[RS\_Arti\_00032]** AUTOSAR shall support

<span id="page-27-7"></span>**[RS\_Arti\_00033]** AUTOSAR shall support

<span id="page-27-8"></span>**[RS\_Arti\_00034]** AUTOSAR shall support

<span id="page-27-13"></span>**[SRS\_BSW\_00003]** All software modules shall

service calls

spinlock states

protection hooks

information

dependent.

<span id="page-27-9"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-27-11"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-27-12"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-27-14"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-27-10"></span>**[SRS\_BSW\_00006]** The source code of software

**Requirement Description Satisfied by**

ARTI Hooks shall follow a fixed

recording timing events of tasks

recording timing events of

recording timing events of category 2 interrupt states

recording timing events of

recording timing events of

recording timing events of

provide version and identification

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

28 of 335 Document ID 34: AUTOSAR\_SWS\_OS

common standard.

modules above the µC

application states

ARTI Hooks shall be implemented with minimal

The following tables reference the requirements specified in [\[6,](#page-20-9) SRS BSW General], [\[7,](#page-20-10) SRS FreeRunningTimer] and [\[1,](#page-20-3) SRS OS] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

**Requirement Description Satisfied by**

shall provide a hardware

by a function defined in a common API in the Basis-SW

shall provide information about their dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall only import the necessary information

<span id="page-28-4"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-28-10"></span><span id="page-28-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

> separate the interrupt frame definition from the service

Module file shall provide version numbers in the header file

29 of 335 Document ID 34: AUTOSAR\_SWS\_OS

platform independent

Modules shall only export information needed by other

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

<span id="page-28-2"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-28-3"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-28-1"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-28-0"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-28-14"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-28-8"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-28-9"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

convention

the C file

keyword

<span id="page-28-7"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-28-15"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-28-13"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-28-11"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-28-5"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-28-12"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_00001\]](#page-40-4)

[\[SWS\\_Os\\_00001\]](#page-40-4) [\[SWS\\_Os\\_00713\]](#page-173-1)

**Requirement Description Satisfied by**

AUTOSAR Basic Software Modules shall be enumerated according specific rules

routines and functions that are running in interrupt context shall

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

strictly separate error and status

shall be specified if it is called from interrupt context or not

provide an XML file that contains

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

<span id="page-29-8"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

<span id="page-29-14"></span>**[SRS\_BSW\_00321]** The version numbers of

<span id="page-29-5"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-29-11"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-29-12"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-29-16"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-29-15"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-29-0"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-29-3"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-29-4"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-29-6"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-29-17"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-29-2"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-29-1"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-29-7"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

<span id="page-29-10"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

code, even mixed

physical time unit

link-time configuration

pre-compile configuration

Modules shall allow the enabling/disabling of detection and reporting of development

instances of BSW drivers shall

30 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-29-13"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-29-9"></span>**[SRS\_BSW\_00335]** Status values naming

be kept short

[\[SWS\\_Os\\_00815\]](#page-322-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

**Requirement Description Satisfied by**

specific methods to map objects

a standard return type shall be

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software

Module shall be named according the defined

provide a readable module vendor identification

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module

implemented by AUTOSAR Basic Software Modules shall be

<span id="page-30-0"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler

<span id="page-30-8"></span>**[SRS\_BSW\_00357]** For success/failure of an API call

defined

void

API

<span id="page-30-7"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

<span id="page-30-12"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-30-3"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-30-9"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

boolean type

XML description file.

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

<span id="page-30-5"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

configuration and conditions for

group configuration parameters that are defined for the same

unique within the module

<span id="page-30-15"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

<span id="page-30-18"></span><span id="page-30-17"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

31 of 335 Document ID 34: AUTOSAR\_SWS\_OS

least in the description

detecting an error

<span id="page-30-10"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-30-13"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-30-1"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-30-2"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-30-6"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-30-14"></span>**[SRS\_BSW\_00388]** Containers shall be used to

object

<span id="page-30-16"></span>**[SRS\_BSW\_00390]** Parameter content shall be

<span id="page-30-4"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-30-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

**Requirement Description Satisfied by**

specifications shall list all configuration parameter

for changing values and

be loaded after the code

instances of configuration parameters shall be available

configuration sets

module is called

Dem configuration

existence of the API

defined values

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

Modules shall apply a naming rule for enabling/disabling the

instances of BSW modules shall

32 of 335 Document ID 34: AUTOSAR\_SWS\_OS

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different

specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

multiplicities for each parameter/

in a separate segment and shall

<span id="page-31-9"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-31-10"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-31-11"></span>**[SRS\_BSW\_00396]** The Basic Software Module

container

<span id="page-31-12"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-31-8"></span>**[SRS\_BSW\_00401]** Documentation of multiple

<span id="page-31-13"></span>**[SRS\_BSW\_00403]** The Basic Software Module

<span id="page-31-0"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-31-1"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-31-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-31-3"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-31-4"></span>**[SRS\_BSW\_00409]** All production code error ID

<span id="page-31-6"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-31-7"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-31-5"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

parameters

dependencies

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

**Requirement Description Satisfied by**

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

configuration parameter is implemented as const it should be placed into a separate c-file

information is done within the

interfaces shall be describable with the means of the SW-C

template shall provide means to model the defined trigger conditions of schedulable

main processing functions for read/receive and write/transmit

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

<span id="page-32-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-32-10"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-32-3"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-32-2"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-32-1"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

<span id="page-32-11"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-32-12"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

<span id="page-32-4"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-32-7"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-32-9"></span>**[SRS\_BSW\_00440]** The callback function invocation

API

<span id="page-32-6"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-32-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

modules

<span id="page-32-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by

macro and function

requirements from other

Autosar Application Software shall return a Std\_ReturnType

<span id="page-32-15"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

33 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-32-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time

<span id="page-32-5"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

single parameter

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_91025\]](#page-124-1)

[\[SWS\\_Os\\_00589\]](#page-92-3)

**Requirement Description Satisfied by**

order to harmonize BSW

parameter of category DATA\_ REFERENCE shall be available.

software components shall be invoked by the Basis SW

concurrently execute a service offered by a BSW module in

different partitions

generic module

production errors

production errors

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

production errors and extended

detection of production errors the ability to heal from previously detected production errors

production errors with the same

<span id="page-33-15"></span><span id="page-33-14"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1) **[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

production error detection

<span id="page-33-2"></span>**[SRS\_BSW\_00453]** BSW Modules shall be

harmonized

<span id="page-33-3"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-33-4"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in

Modules

<span id="page-33-5"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-33-6"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-33-7"></span>**[SRS\_BSW\_00461]** Modules called by generic

<span id="page-33-8"></span>**[SRS\_BSW\_00462]** All Standardized Autosar

<span id="page-33-9"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-33-11"></span>**[SRS\_BSW\_00470]** Execution frequency of

<span id="page-33-13"></span>**[SRS\_BSW\_00472]** Avoid detection of two

<span id="page-33-10"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-33-12"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on

root cause.

from external devices

selection errors shall follow a

shall follow a naming rule

buffer alignments internally

enum types shall be passed as a

34 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-33-16"></span>**[SRS\_BSW\_00479]** Interfaces for handling request

<span id="page-33-1"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

naming rule

<span id="page-33-18"></span>**[SRS\_BSW\_00482]** Get version information function

<span id="page-33-20"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and

value.

<span id="page-33-19"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle

<span id="page-33-17"></span>**[SRS\_BSW\_00481]** Invalid configuration set

<span id="page-33-0"></span>**[SRS\_BSW\_00459]** It shall be possible to

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_00374\]](#page-42-2)

[\[SWS\\_Os\\_00370\]](#page-322-2)

[\[SWS\\_Os\\_00384\]](#page-43-2)

[\[SWS\\_Os\\_00384\]](#page-43-2)

[\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

[\[SWS\\_Os\\_00377\]](#page-163-4)

[\[SWS\\_Os\\_00382\]](#page-164-1)

[\[SWS\\_Os\\_00393\]](#page-322-3)

[\[SWS\\_Os\\_00001\]](#page-40-4)

[\[SWS\\_Os\\_00002\]](#page-45-1) [\[SWS\\_Os\\_00007\]](#page-45-2)

[\[SWS\\_Os\\_00383\]](#page-163-2) [\[SWS\\_Os\\_00392\]](#page-163-3)

**Requirement Description Satisfied by**

type shall be passed as a reference to a constant structure

shall follow a naming rule

shall be passed as a reference to the constant array base type

<span id="page-34-13"></span>**[SRS\_BSW\_00490]** List possible security events [\[SWS\\_Os\\_NA\\_00767\]](#page-334-1)

initialization shall be performed by the module providing the SWFRT functionality (OS) if the

information shall be provided for

Consecutive read out values will increase - unless the defined range of the SWFRT was

achieve an atomic read the of

functionality to calculate the ticks elapsed between a previously stored value (passed as a parameter) and the current timer

"user" dependent API (function / macro) to convert ticks to time.

is backward compatible to the

provide statically configurable schedule tables based on time tables as an optional service

35 of 335 Document ID 34: AUTOSAR\_SWS\_OS

GPT Timer is not used .

which HW Timer is used

different users.

<span id="page-34-2"></span>**[SRS\_Frt\_00030]** The read - out value shall start with Zero

<span id="page-34-3"></span>**[SRS\_Frt\_00031]** The SWFRT shall increment i.e.

exceeded

software interaction.

the timer's value.

<span id="page-34-16"></span>**[SRS\_Frt\_00032]** Wrap around shall work without

<span id="page-34-6"></span>**[SRS\_Frt\_00033]** There shall be a function to

<span id="page-34-7"></span>**[SRS\_Frt\_00034]** The module shall provide

value.

<span id="page-34-0"></span>**[SRS\_Os\_00097]** The OS shall provide an API that

API of OSEK OS

<span id="page-34-9"></span>**[SRS\_Frt\_00047]** The SWFRT shall provide a

<span id="page-34-4"></span>**[SRS\_Os\_00098]** The Operating System shall

<span id="page-34-10"></span>**[SRS\_BSW\_00485]** Input parameters of structure

<span id="page-34-11"></span>**[SRS\_BSW\_00486]** Input parameters of array type

<span id="page-34-12"></span>**[SRS\_BSW\_00487]** Errors for module initialization

<span id="page-34-14"></span>**[SRS\_BSW\_00492]** Reporting of security events

<span id="page-34-1"></span>**[SRS\_Frt\_00020]** The configuration and

<span id="page-34-8"></span>**[SRS\_Frt\_00022]** It shall be possible to state

<span id="page-34-5"></span>**[SRS\_Frt\_00025]** Access methods to time

<span id="page-34-15"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with

during startup

a pointer datatype

[\[SWS\\_Os\\_00191\]](#page-156-1)

[\[SWS\\_Os\\_00026\]](#page-64-1)

[\[SWS\\_Os\\_00056\]](#page-77-2)

[\[SWS\\_Os\\_00227\]](#page-161-1)

[\[SWS\\_Os\\_91018\]](#page-179-1)

[\[SWS\\_Os\\_00196\]](#page-64-8)

[\[SWS\\_Os\\_00081\]](#page-65-2)

[\[SWS\\_Os\\_00474\]](#page-70-6)

[\[SWS\\_Os\\_00093\]](#page-75-2)

[\[SWS\\_Os\\_00056\]](#page-77-2)

[\[SWS\\_Os\\_00013\]](#page-51-2) [\[SWS\\_Os\\_00199\]](#page-158-2) [\[SWS\\_Os\\_00201\]](#page-157-1) [\[SWS\\_Os\\_00206\]](#page-56-1)

[\[SWS\\_Os\\_00067\]](#page-58-3) [\[SWS\\_Os\\_00068\]](#page-58-4)

[\[SWS\\_Os\\_00195\]](#page-64-2) [\[SWS\\_Os\\_00207\]](#page-64-3) [\[SWS\\_Os\\_00208\]](#page-64-4) [\[SWS\\_Os\\_00795\]](#page-64-5) [\[SWS\\_Os\\_00806\]](#page-122-3) [\[SWS\\_Os\\_00807\]](#page-122-4) [\[SWS\\_Os\\_91010\]](#page-176-1) [\[SWS\\_Os\\_91011\]](#page-177-0) [\[SWS\\_Os\\_91012\]](#page-177-1) [\[SWS\\_Os\\_91013\]](#page-174-2) [\[SWS\\_Os\\_91014\]](#page-176-2) [\[SWS\\_Os\\_91015\]](#page-175-0) [\[SWS\\_Os\\_91016\]](#page-178-1) [\[SWS\\_Os\\_91017\]](#page-179-0)

[\[SWS\\_Os\\_00086\]](#page-64-6) [\[SWS\\_Os\\_00087\]](#page-64-7)

[\[SWS\\_Os\\_00028\]](#page-69-1) [\[SWS\\_Os\\_00033\]](#page-70-1) [\[SWS\\_Os\\_00037\]](#page-70-2) [\[SWS\\_Os\\_00048\]](#page-70-3) [\[SWS\\_Os\\_00064\]](#page-69-2) [\[SWS\\_Os\\_00089\]](#page-69-3) [\[SWS\\_Os\\_00465\]](#page-69-4) [\[SWS\\_Os\\_00469\]](#page-69-5) [\[SWS\\_Os\\_00470\]](#page-70-4) [\[SWS\\_Os\\_00471\]](#page-70-5) [\[SWS\\_Os\\_00472\]](#page-69-6) [\[SWS\\_Os\\_00473\]](#page-69-7)

[\[SWS\\_Os\\_00051\]](#page-72-2) [\[SWS\\_Os\\_00052\]](#page-74-1) [\[SWS\\_Os\\_00069\]](#page-74-2) [\[SWS\\_Os\\_00070\]](#page-74-3) [\[SWS\\_Os\\_00088\]](#page-74-4) [\[SWS\\_Os\\_00092\]](#page-75-1)

**Requirement Description Satisfied by**

provide a mechanism which allows switching between different schedule tables

protect the memory sections of an OS-Application against read

which allow for fault isolation and fault recovery capabilities

provide the ability to synchronize the processing of schedule tables with a global system time

able to monitor stack usage and check for a stack overflow on a per executable object basis

prevent an OS-Application from modifying the memory of other

accesses by all other OS-Applications

<span id="page-35-10"></span>**[SRS\_Os\_00099]** The Operating System shall

<span id="page-35-3"></span>**[SRS\_Os\_11000]** The OS may offer support to

<span id="page-35-8"></span>**[SRS\_Os\_11001]** The OS shall provide partitions

<span id="page-35-0"></span>**[SRS\_Os\_11002]** The operating system shall

base

<span id="page-35-2"></span>**[SRS\_Os\_11005]** The operating system shall

OS-Applications

tasks and ISRs within an OS-Application to exchange

OS-Applications to execute

fault in any OS-Application to

prevent the corruption of the OS by any call of a system service

36 of 335 Document ID 34: AUTOSAR\_SWS\_OS

prevent an OS-Application modifying OS objects that are

not owned by that OS-Application

<span id="page-35-4"></span>**[SRS\_Os\_11006]** The operating system shall allow

<span id="page-35-5"></span>**[SRS\_Os\_11007]** The operating system shall allow

<span id="page-35-6"></span>**[SRS\_Os\_11008]** The OS shall not allow a timing

<span id="page-35-7"></span>**[SRS\_Os\_11009]** The operating system shall

<span id="page-35-9"></span>**[SRS\_Os\_11010]** The operating system shall

propagate

shared code

data

<span id="page-35-1"></span>**[SRS\_Os\_11003]** The operating system shall be

[\[SWS\\_Os\\_00096\]](#page-78-4) [\[SWS\\_Os\\_00245\]](#page-78-5) [\[SWS\\_Os\\_00808\]](#page-123-2) [\[SWS\\_Os\\_00809\]](#page-123-3) [\[SWS\\_Os\\_00810\]](#page-123-4) [\[SWS\\_Os\\_00811\]](#page-123-5) [\[SWS\\_Os\\_00812\]](#page-123-6) [\[SWS\\_Os\\_00813\]](#page-123-7) [\[SWS\\_Os\\_00814\]](#page-123-8) [\[SWS\\_Os\\_91019\]](#page-181-2) [\[SWS\\_Os\\_91020\]](#page-180-1) [\[SWS\\_Os\\_91021\]](#page-181-3)

[\[SWS\\_Os\\_00240\]](#page-119-1) [\[SWS\\_Os\\_00241\]](#page-119-2)

[\[SWS\\_Os\\_00033\]](#page-70-1) [\[SWS\\_Os\\_00037\]](#page-70-2) [\[SWS\\_Os\\_00044\]](#page-65-3) [\[SWS\\_Os\\_00051\]](#page-72-2) [\[SWS\\_Os\\_00056\]](#page-77-2) [\[SWS\\_Os\\_00064\]](#page-69-2) [\[SWS\\_Os\\_00068\]](#page-58-4) [\[SWS\\_Os\\_00070\]](#page-74-3) [\[SWS\\_Os\\_00088\]](#page-74-4) [\[SWS\\_Os\\_00093\]](#page-75-2) [\[SWS\\_Os\\_00210\]](#page-70-7) [\[SWS\\_Os\\_00246\]](#page-121-2)

[\[SWS\\_Os\\_00033\]](#page-70-1) [\[SWS\\_Os\\_00037\]](#page-70-2) [\[SWS\\_Os\\_00106\]](#page-81-2) [\[SWS\\_Os\\_00107\]](#page-81-3) [\[SWS\\_Os\\_00108\]](#page-81-1) [\[SWS\\_Os\\_00109\]](#page-82-2) [\[SWS\\_Os\\_00110\]](#page-82-3) [\[SWS\\_Os\\_00243\]](#page-81-4)

[\[SWS\\_Os\\_00240\]](#page-119-1) [\[SWS\\_Os\\_00241\]](#page-119-2)

[\[SWS\\_Os\\_00258\]](#page-164-2) [\[SWS\\_Os\\_00447\]](#page-62-0)

[\[SWS\\_Os\\_00258\]](#page-164-2) [\[SWS\\_Os\\_00287\]](#page-165-0) [\[SWS\\_Os\\_00503\]](#page-62-1) [\[SWS\\_Os\\_00555\]](#page-81-6)

[\[SWS\\_Os\\_00836\]](#page-125-2) [\[SWS\\_Os\\_00837\]](#page-125-3)

[\[SWS\\_Os\\_00568\]](#page-84-3) [\[SWS\\_Os\\_00569\]](#page-84-4) [\[SWS\\_Os\\_00579\]](#page-87-1) [\[SWS\\_Os\\_00583\]](#page-88-4) [\[SWS\\_Os\\_00596\]](#page-93-4) [\[SWS\\_Os\\_00600\]](#page-93-5) [\[SWS\\_Os\\_00606\]](#page-95-3) [\[SWS\\_Os\\_00616\]](#page-96-4) [\[SWS\\_Os\\_00627\]](#page-99-3) [\[SWS\\_Os\\_00628\]](#page-99-4) [\[SWS\\_Os\\_00672\]](#page-168-2) [\[SWS\\_Os\\_00673\]](#page-168-3) [\[SWS\\_Os\\_00674\]](#page-168-4) [\[SWS\\_Os\\_00675\]](#page-168-5)

[\[SWS\\_Os\\_00244\]](#page-81-5)

[\[SWS\\_Os\\_00299\]](#page-42-3)

[\[SWS\\_Os\\_00336\]](#page-322-4)

[\[SWS\\_Os\\_00286\]](#page-162-3)

[\[SWS\\_Os\\_00301\]](#page-42-4)

[\[SWS\\_Os\\_00858\]](#page-124-2)

[\[SWS\\_Os\\_00829\]](#page-124-3)

**Requirement Description Satisfied by**

against OS-Applications attempting to modify control registers directly which are managed by the OS

for its protection features

notifying the occurrence of a protection error at runtime

OS shall provide an action for recovery on OS-, OS-Application

configurable by a generation tool

tool shall create the interrupt

interface to tick a software

hardware counter.

OS-Application

be restarted

<span id="page-36-10"></span>**[SRS\_Os\_12001]** The OS shall create an ARTI

<span id="page-36-12"></span>**[SRS\_Os\_12002]** The OS code shall incorporate ARTI hooks

<span id="page-36-7"></span>**[SRS\_Os\_80001]** The OS shall be able to manage

Cores

<span id="page-36-11"></span>**[SRS\_Os\_12003]** ARTI module description file

mechanism to terminate

mechanism by which a

module description file

terminated OS-Application can

shall support all ORTI containers

37 of 335 Document ID 34: AUTOSAR\_SWS\_OS

multiple closely coupled CPU

mechanism to cascade multiple software counters from a single

<span id="page-36-6"></span>**[SRS\_Os\_11011]** The OS shall protect itself

<span id="page-36-8"></span>**[SRS\_Os\_11012]** The OS shall provide scalability

<span id="page-36-5"></span>**[SRS\_Os\_11014]** In case of a protection error, the

<span id="page-36-9"></span>**[SRS\_Os\_11016]** The OS implementation shall

<span id="page-36-0"></span>**[SRS\_Os\_11018]** The OS shall provide interrupt

<span id="page-36-14"></span>**[SRS\_Os\_11019]** The AUTOSAR OS generation

vector table

<span id="page-36-13"></span>**[SRS\_Os\_11020]** The OS shall provide a standard

counter

<span id="page-36-1"></span>**[SRS\_Os\_11021]** The OS shall provide a

<span id="page-36-3"></span>**[SRS\_Os\_11022]** The OS shall provide a

<span id="page-36-4"></span>**[SRS\_Os\_11023]** The OS shall provide a

mask functions

and task/ISR-level

offer scalability which is

<span id="page-36-2"></span>**[SRS\_Os\_11013]** The OS shall be capable of

[\[SWS\\_Os\\_00570\]](#page-84-5) [\[SWS\\_Os\\_00571\]](#page-85-1)

[\[SWS\\_Os\\_00570\]](#page-84-5) [\[SWS\\_Os\\_00571\]](#page-85-1) [\[SWS\\_Os\\_00572\]](#page-85-3) [\[SWS\\_Os\\_00573\]](#page-85-2) [\[SWS\\_Os\\_00667\]](#page-107-2) [\[SWS\\_Os\\_00826\]](#page-138-3)

[\[SWS\\_Os\\_00572\]](#page-85-3) [\[SWS\\_Os\\_00574\]](#page-87-2) [\[SWS\\_Os\\_00575\]](#page-87-3) [\[SWS\\_Os\\_00576\]](#page-87-4) [\[SWS\\_Os\\_00577\]](#page-87-5) [\[SWS\\_Os\\_00578\]](#page-87-6) [\[SWS\\_Os\\_00579\]](#page-87-1) [\[SWS\\_Os\\_00580\]](#page-87-7) [\[SWS\\_Os\\_00581\]](#page-87-8) [\[SWS\\_Os\\_00582\]](#page-87-9) [\[SWS\\_Os\\_00607\]](#page-95-4) [\[SWS\\_Os\\_00608\]](#page-95-5) [\[SWS\\_Os\\_00609\]](#page-95-6) [\[SWS\\_Os\\_00610\]](#page-95-7) [\[SWS\\_Os\\_00625\]](#page-99-5) [\[SWS\\_Os\\_00668\]](#page-108-4) [\[SWS\\_Os\\_00669\]](#page-108-5) [\[SWS\\_Os\\_00670\]](#page-108-6) [\[SWS\\_Os\\_00676\]](#page-169-2) [\[SWS\\_Os\\_00677\]](#page-169-3) [\[SWS\\_Os\\_00678\]](#page-169-4) [\[SWS\\_Os\\_00679\]](#page-169-5)

[\[SWS\\_Os\\_00586\]](#page-89-1) [\[SWS\\_Os\\_00587\]](#page-89-2) [\[SWS\\_Os\\_00588\]](#page-89-3) [\[SWS\\_Os\\_00616\]](#page-96-4) [\[SWS\\_Os\\_00617\]](#page-97-3) [\[SWS\\_Os\\_00621\]](#page-97-4) [\[SWS\\_Os\\_00713\]](#page-173-1) [\[SWS\\_Os\\_00714\]](#page-173-2) [\[SWS\\_Os\\_00715\]](#page-173-3) [\[SWS\\_Os\\_00716\]](#page-173-4)

[\[SWS\\_Os\\_00567\]](#page-83-2) [\[SWS\\_Os\\_00582\]](#page-87-9)

[\[SWS\\_Os\\_00583\]](#page-88-4) [\[SWS\\_Os\\_00825\]](#page-144-3)

[\[SWS\\_Os\\_00569\]](#page-84-4) [\[SWS\\_Os\\_00589\]](#page-92-3) [\[SWS\\_Os\\_00590\]](#page-92-4) [\[SWS\\_Os\\_00591\]](#page-92-5) [\[SWS\\_Os\\_00592\]](#page-92-6) [\[SWS\\_Os\\_00593\]](#page-92-7) [\[SWS\\_Os\\_00594\]](#page-92-8) [\[SWS\\_Os\\_00595\]](#page-93-6) [\[SWS\\_Os\\_00607\]](#page-95-4) [\[SWS\\_Os\\_00618\]](#page-97-5) [\[SWS\\_Os\\_00619\]](#page-97-6) [\[SWS\\_Os\\_00623\]](#page-98-4) [\[SWS\\_Os\\_00629\]](#page-100-2) [\[SWS\\_Os\\_00630\]](#page-100-3) [\[SWS\\_Os\\_00631\]](#page-100-4) [\[SWS\\_Os\\_00635\]](#page-102-2) [\[SWS\\_Os\\_00636\]](#page-102-3) [\[SWS\\_Os\\_00637\]](#page-102-4) [\[SWS\\_Os\\_00638\]](#page-102-5) [\[SWS\\_Os\\_00639\]](#page-102-6) [\[SWS\\_Os\\_00640\]](#page-103-3) [\[SWS\\_Os\\_00643\]](#page-103-4) [\[SWS\\_Os\\_00645\]](#page-103-5) [\[SWS\\_Os\\_00646\]](#page-103-6) [\[SWS\\_Os\\_00647\]](#page-103-7) [\[SWS\\_Os\\_00663\]](#page-107-3) [\[SWS\\_Os\\_00664\]](#page-107-4) [\[SWS\\_Os\\_00665\]](#page-107-5)

[\[SWS\\_Os\\_00596\]](#page-93-4) [\[SWS\\_Os\\_00598\]](#page-93-7) [\[SWS\\_Os\\_00599\]](#page-93-8) [\[SWS\\_Os\\_00600\]](#page-93-5) [\[SWS\\_Os\\_00816\]](#page-93-9) [\[SWS\\_Os\\_00818\]](#page-182-2) [\[SWS\\_Os\\_00819\]](#page-183-4) [\[SWS\\_Os\\_91022\]](#page-182-3)

[\[SWS\\_Os\\_00602\]](#page-94-4) [\[SWS\\_Os\\_00604\]](#page-94-5) [\[SWS\\_Os\\_00605\]](#page-94-6) [\[SWS\\_Os\\_00817\]](#page-94-7)

[\[SWS\\_Os\\_91023\]](#page-182-4)

[\[SWS\\_Os\\_00573\]](#page-85-2)

[\[SWS\\_Os\\_00681\]](#page-169-6)

**Requirement Description Satisfied by**

provide the same degree of predictability as the single core

TASKS and OsISRs shall be assigned statically to cores

system shall be synchronized

<span id="page-37-2"></span>**[SRS\_Os\_80003]** The multi core extension shall

<span id="page-37-3"></span>**[SRS\_Os\_80005]** OsApplications and as a result

<span id="page-37-4"></span>**[SRS\_Os\_80006]** Initialization/Start-up of the

<span id="page-37-6"></span>**[SRS\_Os\_80007]** Shutdown procedure shall be

<span id="page-37-0"></span>**[SRS\_Os\_80008]** It shall be a common OS

cores

<span id="page-37-5"></span>**[SRS\_Os\_80011]** The number of cores that the

<span id="page-37-1"></span>**[SRS\_Os\_80013]** The behaviour of services shall

systems

<span id="page-37-7"></span>**[SRS\_Os\_80015]** The MC extensions shall provide

<span id="page-37-8"></span>**[SRS\_Os\_80016]** Event mechanism shall work

across cores

on different cores

triggered by any core

be configurable offline

be identical to single core

a mechanism to activate tasks

38 of 335 Document ID 34: AUTOSAR\_SWS\_OS

configuration across multiple

operating system manages shall

[\[SWS\\_Os\\_00632\]](#page-102-7) [\[SWS\\_Os\\_00633\]](#page-102-8) [\[SWS\\_Os\\_00634\]](#page-102-9) [\[SWS\\_Os\\_00641\]](#page-103-8) [\[SWS\\_Os\\_00642\]](#page-103-9) [\[SWS\\_Os\\_00644\]](#page-103-10) [\[SWS\\_Os\\_00648\]](#page-106-1) [\[SWS\\_Os\\_00649\]](#page-106-2) [\[SWS\\_Os\\_00650\]](#page-106-3) [\[SWS\\_Os\\_00652\]](#page-106-4) [\[SWS\\_Os\\_00653\]](#page-106-5) [\[SWS\\_Os\\_00654\]](#page-106-6) [\[SWS\\_Os\\_00655\]](#page-106-7) [\[SWS\\_Os\\_00656\]](#page-106-8) [\[SWS\\_Os\\_00657\]](#page-106-9) [\[SWS\\_Os\\_00658\]](#page-106-10) [\[SWS\\_Os\\_00659\]](#page-106-11) [\[SWS\\_Os\\_00660\]](#page-106-12)

[\[SWS\\_Os\\_00611\]](#page-95-8) [\[SWS\\_Os\\_00671\]](#page-109-0) [\[SWS\\_Os\\_00718\]](#page-185-1) [\[SWS\\_Os\\_00719\]](#page-186-0) [\[SWS\\_Os\\_00720\]](#page-186-1) [\[SWS\\_Os\\_00721\]](#page-186-2) [\[SWS\\_Os\\_00722\]](#page-187-0) [\[SWS\\_Os\\_00723\]](#page-187-1) [\[SWS\\_Os\\_00724\]](#page-187-2) [\[SWS\\_Os\\_00725\]](#page-187-3) [\[SWS\\_Os\\_00726\]](#page-187-4) [\[SWS\\_Os\\_00727\]](#page-187-5) [\[SWS\\_Os\\_00728\]](#page-188-1) [\[SWS\\_Os\\_00729\]](#page-189-0) [\[SWS\\_Os\\_00730\]](#page-189-1) [\[SWS\\_Os\\_00731\]](#page-190-0) [\[SWS\\_Os\\_00732\]](#page-190-1) [\[SWS\\_Os\\_00733\]](#page-190-2) [\[SWS\\_Os\\_00734\]](#page-190-3) [\[SWS\\_Os\\_00735\]](#page-190-4) [\[SWS\\_Os\\_00736\]](#page-190-5) [\[SWS\\_Os\\_00737\]](#page-191-1) [\[SWS\\_Os\\_00738\]](#page-191-2) [\[SWS\\_Os\\_00739\]](#page-192-0) [\[SWS\\_Os\\_00740\]](#page-192-1) [\[SWS\\_Os\\_00741\]](#page-192-2) [\[SWS\\_Os\\_00742\]](#page-193-1) [\[SWS\\_Os\\_00743\]](#page-193-2) [\[SWS\\_Os\\_00744\]](#page-193-3) [\[SWS\\_Os\\_00745\]](#page-193-4) [\[SWS\\_Os\\_00746\]](#page-193-5) [\[SWS\\_Os\\_00747\]](#page-195-0) [\[SWS\\_Os\\_00748\]](#page-195-1) [\[SWS\\_Os\\_00749\]](#page-195-2) [\[SWS\\_Os\\_00750\]](#page-195-3) [\[SWS\\_Os\\_00751\]](#page-195-4) [\[SWS\\_Os\\_00752\]](#page-195-5) [\[SWS\\_Os\\_00753\]](#page-195-6) [\[SWS\\_Os\\_00754\]](#page-196-3) [\[SWS\\_Os\\_00755\]](#page-196-4) [\[SWS\\_Os\\_00756\]](#page-196-5) [\[SWS\\_Os\\_00757\]](#page-197-3) [\[SWS\\_Os\\_00758\]](#page-197-4) [\[SWS\\_Os\\_00759\]](#page-197-5) [\[SWS\\_Os\\_00760\]](#page-197-6) [\[SWS\\_Os\\_00761\]](#page-197-7) [\[SWS\\_Os\\_00803\]](#page-193-6) [\[SWS\\_Os\\_00805\]](#page-184-2) [\[SWS\\_Os\\_00827\]](#page-183-5) [\[SWS\\_Os\\_00828\]](#page-183-6) [\[SWS\\_Os\\_00830\]](#page-95-9) [\[SWS\\_Os\\_00831\]](#page-109-1) [\[SWS\\_Os\\_00832\]](#page-110-0) [\[SWS\\_Os\\_00833\]](#page-110-1) [\[SWS\\_Os\\_00834\]](#page-110-2) [\[SWS\\_Os\\_00835\]](#page-110-3)

[\[SWS\\_Os\\_00612\]](#page-95-10) [\[SWS\\_Os\\_00613\]](#page-96-5) [\[SWS\\_Os\\_00614\]](#page-96-6) [\[SWS\\_Os\\_00615\]](#page-96-7) [\[SWS\\_Os\\_00620\]](#page-97-7) [\[SWS\\_Os\\_00622\]](#page-97-8) [\[SWS\\_Os\\_00624\]](#page-98-5) [\[SWS\\_Os\\_00648\]](#page-106-1) [\[SWS\\_Os\\_00649\]](#page-106-2) [\[SWS\\_Os\\_00650\]](#page-106-3) [\[SWS\\_Os\\_00651\]](#page-106-13) [\[SWS\\_Os\\_00652\]](#page-106-4) [\[SWS\\_Os\\_00653\]](#page-106-5) [\[SWS\\_Os\\_00654\]](#page-106-6) [\[SWS\\_Os\\_00655\]](#page-106-7) [\[SWS\\_Os\\_00656\]](#page-106-8) [\[SWS\\_Os\\_00657\]](#page-106-9) [\[SWS\\_Os\\_00658\]](#page-106-10) [\[SWS\\_Os\\_00659\]](#page-106-11) [\[SWS\\_Os\\_00660\]](#page-106-12) [\[SWS\\_Os\\_00661\]](#page-107-6) [\[SWS\\_Os\\_00662\]](#page-107-7) [\[SWS\\_Os\\_00666\]](#page-107-8) [\[SWS\\_Os\\_00686\]](#page-169-7)

[\[SWS\\_Os\\_00661\]](#page-107-6)

**Requirement Description Satisfied by**

on more than one core shall be

<span id="page-38-2"></span>**[SRS\_Os\_80018]** A method to synchronize tasks

provided

<span id="page-38-0"></span>**[SRS\_Os\_80020]** A data exchange mechanism

<span id="page-38-1"></span>**[SRS\_Os\_80021]** The MC extension of the

AUTOSAR environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks

39 of 335 Document ID 34: AUTOSAR\_SWS\_OS

shall be provided

[\[SWS\\_Os\\_00687\]](#page-170-0) [\[SWS\\_Os\\_00688\]](#page-170-1) [\[SWS\\_Os\\_00689\]](#page-170-2) [\[SWS\\_Os\\_00690\]](#page-170-3) [\[SWS\\_Os\\_00691\]](#page-170-4) [\[SWS\\_Os\\_00692\]](#page-170-5) [\[SWS\\_Os\\_00693\]](#page-170-6) [\[SWS\\_Os\\_00694\]](#page-170-7) [\[SWS\\_Os\\_00695\]](#page-171-1) [\[SWS\\_Os\\_00696\]](#page-171-2) [\[SWS\\_Os\\_00697\]](#page-171-3) [\[SWS\\_Os\\_00698\]](#page-171-4) [\[SWS\\_Os\\_00699\]](#page-171-5) [\[SWS\\_Os\\_00700\]](#page-171-6) [\[SWS\\_Os\\_00701\]](#page-171-7) [\[SWS\\_Os\\_00703\]](#page-172-1) [\[SWS\\_Os\\_00704\]](#page-172-2) [\[SWS\\_Os\\_00705\]](#page-172-3) [\[SWS\\_Os\\_00706\]](#page-172-4) [\[SWS\\_Os\\_00707\]](#page-172-5) [\[SWS\\_Os\\_00708\]](#page-172-6) [\[SWS\\_Os\\_00709\]](#page-172-7) [\[SWS\\_Os\\_00710\]](#page-173-5) [\[SWS\\_Os\\_00711\]](#page-173-6) [\[SWS\\_Os\\_00712\]](#page-173-7) [\[SWS\\_Os\\_00792\]](#page-145-3)

[\[SWS\\_Os\\_00770\]](#page-174-4) [\[SWS\\_Os\\_00771\]](#page-174-5)

[\[SWS\\_Os\\_00801\]](#page-98-6)

[\[SWS\\_Os\\_00769\]](#page-174-3)

[\[SWS\\_Os\\_00802\]](#page-174-6)

**Requirement Description Satisfied by**

scheduled on a specific core, the

operation which can be selected at runtime, in case no task is going to be scheduled on a

40 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OS shall execute a user selectable operation

<span id="page-39-0"></span>**[SRS\_Os\_80022]** In case no task is going to be

specific core

<span id="page-39-1"></span>**[SRS\_Os\_80023]** The OS shall execute an

<span id="page-40-0"></span>**7 Functional specification**

The OSEK/VDX Operating System [\[2\]](#page-20-4) is widely used in the automotive industry and has been proven in use in all classes of ECUs found in modern vehicles. The concepts that OSEK OS has introduced are widely understood and the automotive industry has

OSEK OS is an event-triggered operating system. This provides high flexibility in the design and maintenance of AUTOSAR based systems. Event triggering gives freedom for the selection of the events to drive scheduling at runtime, for example angular

For these reasons the core functionality of the AUTOSAR OS shall be based upon the OSEK OS. In particular OSEK OS provides the following features to support concepts

many years of collective experience in engineering OSEK OS based systems.

rotation, local time source, global time source, error occurrence etc.

<span id="page-40-2"></span>**7.1.1 Background & Rationale**

• fixed priority-based scheduling

• facilities for handling interrupts

specification [\[2\]](#page-20-4) for details.

<span id="page-40-3"></span>**7.1.2 Requirements**

*[SRS\\_BSW\\_00345\)](#page-29-1)*

• only interrupts with higher priority than Tasks

• some protection against incorrect use of OS services

• a startup interface through [StartOS](#page-20-11) and the [StartupHook](#page-20-12)

existing OSEK OS features or extend existing OSEK OS features.

• a shutdown interface through [ShutdownOS](#page-20-13) and the [ShutdownHook](#page-20-14)

OSEK OS provides many features in addition to these. Readers should consult the

Basing AUTOSAR OS on OSEK OS means that legacy applications will be backward compatible - i.e. applications written for OSEK OS will run on AUTOSAR OS. However, some of the features introduced by AUTOSAR OS require restrictions on the use of

<span id="page-40-4"></span>**[SWS\_Os\_00001]** dThe Operating System module shall provide an API that is backward compatible with the OSEK OS API [\[2\]](#page-20-4).c*[\(SRS\\_Os\\_00097,](#page-34-0) [SRS\\_BSW\\_00336,](#page-29-0)*

41 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-40-1"></span>**7.1 Core OS**

in AUTOSAR:

<span id="page-41-0"></span>**7.1.2.1 Restrictions on OSEK OS**

in Scalability Class 1.c*()*

AUTOSAR ECUs.

internal communication.

SAGESONLY is undefined.

specific aspects:

It is too inefficient to achieve timing and memory protection for alarm callbacks. They

<span id="page-41-2"></span>**[SWS\_Os\_00242]** dThe Operating System module shall only allow Alarm Callbacks

OSEK OS is required to provide functionality to handle inter-task (internal) communication according to the OSEK COM specification when internal communication only is required in the system. In AUTOSAR, internal communication is provided by the AUTOSAR RTE or by AUTOSAR COM at least one of which will be present for all

AUTOSAR OS, when used in an AUTOSAR system, therefore does not need to support

An OSEK OS must implement internal communication if the symbol LOCALMES-SAGESONLY is defined. AUTOSAR OS can deprecate the need to implement OSEK COM functionality and maintain compatibility with OSEK suite of specifications by ensuring that AUTOSAR OS always exists in an environment where LOCALMES-

OSEK OS has one special Resource called RES\_SCHEDULER. This Resource has 2

1. It is always present in the system, even if it is not configured. This means that the

2. It has always the highest Task priority. This means a Task which allocates this

Since special cases are always hard to handle (e.g. in this case with respect to timing protection) AUTOSAR OS handles RES\_SCHEDULER as any other Resource. This

Note that on multi-core systems the scheduling happens per core. Chapter [7.9.21](#page-98-3)

In OSEK OS users must declare Operating System objects with specific macros (e.g. DeclareTask(), . . . ) An AUTOSAR OS implementation shall not depend on such declarations and shall (for backwards compatibility) supply macros without functionality.

There are a number of cases where the behaviour of OSEK OS is undefined. These cases represent a barrier to portability. AUTOSAR OS tightens the OSEK OS specifi-

42 of 335 Document ID 34: AUTOSAR\_SWS\_OS

contains more information regarding handling of Resources in such systems.

RES\_SCHEDULER is always known by the OS.

Resource cannot be preempted by other Tasks.

means that the RES\_SCHEDULER is not automatically created.

<span id="page-41-1"></span>**7.1.2.2 Undefined Behaviour in OSEK OS**

cation by defining the required behaviour.

are therefore not allowed in specific scalability classes ([\[SWS\\_Os\\_00242\]](#page-41-2))

**[SWS\_Os\_00304]** dIf in a call to [SetRelAlarm](#page-20-15) the parameter "increment" is set to

**[SWS\_Os\_00424]** dThe first call to [StartOS](#page-20-11) (for starting the Operating System) shall

**[SWS\_Os\_00425]** dIf [ShutdownOS](#page-20-13) is called and [ShutdownHook](#page-20-14) returns then the Op-

<span id="page-42-3"></span>**[SWS\_Os\_00299]** dThe Operating System module shall provide the services [Dis](#page-20-16)[ableAllInterrupts](#page-20-16), [EnableAllInterrupts](#page-20-17), [SuspendAllInterrupts](#page-20-18), [Re](#page-20-19)[sumeAllInterrupts](#page-20-19) prior to calling [StartOS](#page-20-11) and after calling [ShutdownOS](#page-20-13).c

It is assumed that the static variables of the functions mentioned in [\[SWS\\_Os\\_00299\]](#page-42-3)

<span id="page-42-4"></span>**[SWS\_Os\_00301]** dThe Operating System module shall provide the ability to increment a software Counter as an alternative action on alarm expiry.c*[\(SRS\\_Os\\_11021\)](#page-36-1)*

The Operating System module provides API service [IncrementCounter](#page-162-1) (see

<span id="page-42-5"></span>**[SWS\_Os\_00476]** dThe Operating System module shall allow to automatically start

[\[SWS\\_Os\\_00476\]](#page-42-5) is an extension to OSEK OS which allows this only for relative

**[SWS\_Os\_00566]** dThe Operating System API shall check in extended mode all pointer arguments for a NULL pointer and return E\_OS\_PARAM\_POINTER in extended

Due to the fact that the number of timers is often very limited, some functionality and configuration is added to extend the reuse of timers. E.g. this allows timer measure-

<span id="page-42-2"></span>**[SWS\_Os\_00374]** dThe Operating System module shall handle all the initialization and configuration of timers used directly by the Operating System module and not handled

The Operating System module provides API service [GetCounterValue](#page-163-5) (see [\[SWS\\_Os\\_00383\]](#page-163-2)) to read the current count value of a Counter (returning either the

43 of 335 Document ID 34: AUTOSAR\_SWS\_OS

preconfigured absolute alarms during the start of the Operating System.c*()*

zero, the service shall return E\_OS\_VALUE in standard and extended status .c*()*

erating System module shall disable all interrupts and enter an endless loop.c*()*

not return.c*()*

*[\(SRS\\_Os\\_11018\)](#page-36-0)*

are initialized.

alarms.

<span id="page-42-0"></span>**7.1.2.3 Extensions to OSEK OS**

[\[SWS\\_Os\\_00399\]](#page-162-2)) to increment a software Counter.

status if such an argument is NULL.c*()*

by the GPT driver.c*[\(SRS\\_Frt\\_00020\)](#page-34-1)*

<span id="page-42-1"></span>**7.2 Software Free Running Timer**

ments. For more details see also [\[7\]](#page-20-10) (SWFRT).

hardware timer ticks if Counter is driven by hardware or the software ticks when user

The Operating System module provides API service [GetElapsedValue](#page-163-6) (see [\[SWS\\_Os\\_00392\]](#page-163-3)) to get the number of ticks between the current tick value and a

<span id="page-43-2"></span>**[SWS\_Os\_00384]** dThe Operating System module shall adjust the read out values of hardware timers (which drive counters) in such that the lowest value is zero and consecutive reads return an increasing count value until the timer wraps at its modulus.c

It is possible to implement a statically defined Task activation mechanism using an OSEK Counter and a series of auto started alarms. In the simple case, this can be achieved by specifying that the Alarms are not modified once started. Run-time modifications can only be made if relative synchronization between alarms can be guaranteed. This typically means modifying the alarms while associated Counter tick

ScheduleTables address the synchronization issue by providing an encapsulation of

Each ScheduleTable has a duration in ticks. The duration is measured from zero

At runtime, the Operating System module will iterate over the ScheduleTable, processing each expiry point in turn. The iteration is driven by an OSEK Counter. It therefore follows that the properties of the Counter have an impact on what is possi-

44 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• one or more actions that must occur when it is processed where an action is the

a statically defined set of expiry points. Each expiry point defines:

• An offset in ticks from the start of the ScheduleTable

activation of a Task or the setting of an event.

and defines the modulus of the ScheduleTable.

ble to configure on the ScheduleTable.

drives Counter).

previously read tick value.

*[\(SRS\\_Frt\\_00030,](#page-34-2) [SRS\\_Frt\\_00031\)](#page-34-3)*

<span id="page-43-0"></span>**7.3 ScheduleTables**

interrupts are disabled.

<span id="page-43-1"></span>**7.3.1 Background & Rationale**

<span id="page-44-0"></span>**7.3.2 Requirements**

activate.c*()*

ScheduleTable.c*()*

<span id="page-44-2"></span>**7.3.2.2 Constraints on Expiry Points**

set.c*()*

action.

event.c*()*

offset.c*()*

a unique offset.

<span id="page-44-1"></span>**7.3.2.1 Structure of a ScheduleTable**

**Figure 7.1: Anatomy of a ScheduleTable**

**[SWS\_Os\_00402]** dAn expiry point shall contain a (possibly empty) set of Tasks to

**[SWS\_Os\_00403]** dAn expiry point shall contain a (possibly empty) set of Events to

**[SWS\_Os\_00404]** dAn expiry point shall contain an offset in ticks from the start of the

There is no use case for an empty expiry point, so each one must define at least one

**[SWS\_Os\_00407]** dAn expiry point shall activate at least one Task OR set at least one

The OS needs to know the order in which expiry points are processed. It is therefore necessary to ensure that the expiry points on a ScheduleTable can be totally ordered. This is guaranteed by forcing each expiry point on a ScheduleTable to have

**[SWS\_Os\_00442]** dEach expiry point on a given ScheduleTable shall have a unique

45 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00401]** dA ScheduleTable shall have at least one expiry point.c*()*

Iteration over expiry points on a ScheduleTable is driven by an OSEK Counter. The characteristics of the Counter - [OsCounterMinCycle](#page-230-0) and [OsCounterMaxAl-](#page-229-2)

**[SWS\_Os\_00443]** dThe Initial Offset shall be zero OR in the range [OsCounterMin-](#page-230-0)

Similarly, constraints apply to the delays between of adjacent expiry points and the

**[SWS\_Os\_00408]** dThe delay between adjacent expiry points shall be in the range [Os-](#page-230-0)[CounterMinCycle](#page-230-0) .. [OsCounterMaxAllowedValue](#page-229-2) of the underlying Counter.c

<span id="page-45-1"></span>**[SWS\_Os\_00002]** dThe Operating System module shall process each expiry point on a ScheduleTable from the Initial Expiry Point to the Final Expiry Point in order of

<span id="page-45-2"></span>**[SWS\_Os\_00007]** dThe Operating System module shall permit multiple Sched-

**[SWS\_Os\_00409]** dA ScheduleTable of the Operating System module shall be

**[SWS\_Os\_00410]** dThe Operating System module shall be able to process at least

**[SWS\_Os\_00411]** dThe Operating System module shall make use of ticks so that one

It is possible to activate a Task and set (one or more unique) Events for the same Task at the same expiry point. The ordering of Task activations and event settings performed from the expiry point could lead to different implementations exhibiting different behaviour (for example, activating a suspended Task and then setting and event on the Task would succeed but if the ordering was reversed then the event setting would fail). To prevent such non-determinism, it is necessary to enforce a strict ordering of

**[SWS\_Os\_00412]** dIf an expiry point contains actions to activate a Task and to set one or several Event(s) of the same Task, then the Operating System module shall process this Task activation before the related Event(s) are set. No further assumptions

A ScheduleTable always has a defined state and the following figure illustrates the different states (for a non-synchronized ScheduleTable) and the transitions between

46 of 335 Document ID 34: AUTOSAR\_SWS\_OS

tick on the Counter corresponds to one tick on the ScheduleTable.c*()*

about the order for the processing of expiry points can be made.c*()*

[Cycle](#page-230-0) .. [OsCounterMaxAllowedValue](#page-229-2) of the underlying Counter.c*()*

[lowedValue](#page-229-2) - place constraints on expiry point offsets.

uleTables to be processed concurrently.c*[\(SRS\\_Os\\_00098\)](#page-34-4)*

one ScheduleTable per Counter at any given time.c*()*

delay to the logical end of the ScheduleTable.

<span id="page-45-0"></span>**7.3.2.3 Processing ScheduleTables**

increasing offset.c*[\(SRS\\_Os\\_00098\)](#page-34-4)*

driven by exactly one Counter.c*()*

actions on the expiry point.

them.

*()*

**Figure 7.2: States of a ScheduleTable**

If a ScheduleTable is not active - this means that is not processed by the Operating System - the state is SCHEDULETABLE\_STOPPED. After starting a ScheduleTables enters the SCHEDULETABLE\_RUNNING state where the OS processes the expiry points. If the service to switch a ScheduleTable is called a ScheduleTable enters the SCHEDULETABLE\_NEXT state and waits until the "current" ScheduleTable

A ScheduleTable may or may not repeat after the final expiry point is processed.

1. single-shot - the ScheduleTable processes each expiry point in sequence and then stops at the end. This is useful for triggering a phased sequence of actions

2. repeating - the ScheduleTable processes each expiry point in turn, after processing the final expiry point, it loops back to the initial expire point. This is useful for building applications that perform repeated processing or system which need

A repeating ScheduleTable means that each expiry point is repeated at a period

**[SWS\_Os\_00413]** dThe ScheduleTable shall be configurable as either single-shot

47 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-46-0"></span>**7.3.2.4 Repeated ScheduleTable Processing**

to synchronize processing to a driver source.

This allows two types of behaviour:

in response to some trigger

equal to the ScheduleTable duration.

or repeating.c*()*

ends.

**[SWS\_Os\_00009]** dIf the ScheduleTable is single-shot, the Operating System module shall stop the processing of the ScheduleTable Final Delay ticks after the Final

**[SWS\_Os\_00427]** dIf the ScheduleTable is single-shot, the Operating System module shall allow a Final Delay between 0 .. [OsCounterMaxAllowedValue](#page-229-2) of the un-

**[SWS\_Os\_00444]** dFor periodic ScheduleTables the value of Final Delay shall be in the range [OsCounterMinCycle](#page-230-0) .. [OsCounterMaxAllowedValue](#page-229-2) of the underlying

**[SWS\_Os\_00194]** dAfter processing the Final Expiry Point, and if the ScheduleTable is repeating, the Operating System shall process the next Initial Expiry Point, after Final

The application is responsible for starting and stopping the processing of a Sched-

The Operating System module provides the service [StartScheduleTableAbs](#page-154-1) (see [\[SWS\\_Os\\_00358\]](#page-154-2)) to start the processing of a ScheduleTable at an absolute value "Start" on the underlying Counter. (The Initial Expiry Point has to be processed when

The Operating System module provides the service [StartScheduleTableRel](#page-153-1) (see [\[SWS\\_Os\\_00347\]](#page-153-2)) to start the processing of a ScheduleTable at "Offset" relative to the "Now" value on the underlying Counter (The Initial Expiry Point shall be processed

The figure below illustrates the two different methods for a ScheduleTable driven by a Counter with a modulus of 65536 (i.e. an [OsCounterMaxAllowedValue](#page-229-2) =

48 of 335 Document ID 34: AUTOSAR\_SWS\_OS

when the value of the underlying Counter equals Now + Offset + InitialOffset).

Expiry Point is processed.c*()*

Delay plus Initial Offset ticks have elapsed.c*()*

<span id="page-47-0"></span>**7.3.2.5 Controlling ScheduleTable Processing**

the value of the underlying Counter equals Start + InitialOffset).

derlying Counter.c*()*

Counter.c*()*

uleTable.

65535).

**Figure 7.3: Starting a ScheduleTable at an Absolute and a Relative Count**

The Operating System module provides the service [StopScheduleTable](#page-155-1) (see [\[SWS\\_Os\\_00006\]](#page-155-2)) to cancel the processing of a ScheduleTable immediately at any

**[SWS\_Os\_00428]** dIf ScheduleTable processing has been cancelled before reaching the Final Expiry Point and is subsequently restarted then [\[SWS\\_Os\\_00358\]](#page-154-2)/ [\[SWS\\_Os\\_00347\]](#page-153-2) means that the re-start occurs from the start of the Sched-

The Operating System module provides the service [NextScheduleTable](#page-156-2) (see [\[SWS\\_Os\\_00191\]](#page-156-1)) to switch the processing from one ScheduleTable to another

**[SWS\_Os\_00414]** dWhen a ScheduleTable switch is requested, the OS shall continue to process expiry points on the current ScheduleTable. After the Final Expiry Point there will be a delay equivalent to Final Delay ticks before processing the switched-to ScheduleTable. The initial expiry point will be processed after initial

49 of 335 Document ID 34: AUTOSAR\_SWS\_OS

point while the ScheduleTable is running.

uleTable.c*()*

offset.c*()*

ScheduleTable.

The Operating System module provides the service [GetScheduleTableStatus](#page-161-2) (see

ScheduleTables can be configured (see chapter 10) to start automatically during start of the Operating System module (like Tasks and Alarms in OSEK OS). OSEK OS defines a specific order: Autostart of Tasks is performed before autostart of alarms.

**[SWS\_Os\_00510]** dThe Operating System module shall perform the autostart of

The absolute time at which the Initial Expiry Point on a ScheduleTable is processed is under user control. However, if the ScheduleTable repeats then it is not guaranteed that the absolute count value at which the initial expiry point was first processed is the same count value at which it is subsequently processed. This is because the

In many cases it may be important that ScheduleTable expiry points are processed at specific absolute values of the underlying Counter. This is called synchronization.

• Synchronization of expiry points to degrees of angular rotation for motor manage-

• Synchronizing the computation to a global (network) time base. Note that in AUTOSAR, the Operating System does not provide a global (network) time

2. other AUTOSAR modules, most notably FlexRay, provide this independently

3. if the Operating System is required to synchronize to multiple global (network) time sources (for example when building a gateway between two timetriggered networks) the Operating System cannot be the source of a unique

• implicit synchronization - the Counter driving the ScheduleTable is the Counter with which synchronization is required. This is typically how synchronization with time-triggered networking technologies (e.g. FlexRay, TTP) is achieved - the underlying hardware manages network time synchronization and

50 of 335 Document ID 34: AUTOSAR\_SWS\_OS

duration of the ScheduleTable need not be equal to the Counter modulus.

1. a global time may not be needed in many cases

AUTOSAR OS provides support for synchronization in two ways:

ScheduleTables during startup after the autostart of Tasks and Alarms.c*()*

[\[SWS\\_Os\\_00227\]](#page-161-1)) to query the state of a ScheduleTable.

AUTOSAR OS extends this with ScheduleTables.

<span id="page-49-0"></span>**7.4 ScheduleTable Synchronization**

<span id="page-49-1"></span>**7.4.1 Background & Rationale**

Typical use-cases include:

source because

global time.

to the Operating System

ment

simply presents time as an output/compare timer interface to the Operating System. The following figure shows the possible states for ScheduleTables with

**Figure 7.4: States of an implicit synchronized ScheduleTable**

51 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• explicit synchronization - the ScheduleTable is driven by an Operating System Counter which is not the Counter with which synchronization is required. The Operating System provides additional functionality to keep ScheduleTable processing driven by the Operating System Counter synchronized with the synchronization Counter. This is typically how synchronization with periodically broadcast global times works. The next figure shows the states of such Sched-

implicit synchronization.

uleTables.

**Figure 7.5: States of an explicit synchronized ScheduleTable (not all conditions for**

<span id="page-51-2"></span>**[SWS\_Os\_00013]** dThe Operating System module shall provide the ability to synchronize the processing of ScheduleTable to known Counter values.c*[\(SRS\\_Os\\_11002\)](#page-35-0)*

The Operating System module does not need to provide any additional support for implicit synchronization of ScheduleTables. However, it is necessary to constrain configuration and runtime control of the ScheduleTable so that ticks on the configured ScheduleTable can be aligned with ticks on the Counter. This requires the range of the ScheduleTable to be identical to the range of the Counter (the equality of tick resolution of each is guaranteed by the requirements on the ScheduleTable /

**[SWS\_Os\_00429]** dA ScheduleTable of the Operating System module that is implicitly synchronized shall have a Duration equal to [OsCounterMaxAllowedValue](#page-229-2) +

52 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**transitions are shown in the picture)**

<span id="page-51-1"></span>**7.4.2.1 Implicit Synchronization**

1 of its associated OSEK OS Counter.c*()*

<span id="page-51-0"></span>**7.4.2 Requirements**

Counter interaction):

To synchronize the processing of the ScheduleTable it must be started at a known counter value. The implication of this is that a ScheduleTable requiring implicit synchronization must only be started at an absolute counter value and cannot be started

**[SWS\_Os\_00430]** dThe Operating System module shall prevent a ScheduleTable

When the ScheduleTable is started at an absolute counter value each expiry point will be processed when the counter equals the value specified in the service call plus expiry point's offset. The common use-case is to ensure that the offsets specified in the ScheduleTable configuration correspond to absolute values of the underlying Counter. This is achieved trivially using [StartScheduleTableAbs](#page-154-1)(Tbl,0) as shown

**Figure 7.6: Example for implicit synchronized ScheduleTable**

An explicitly synchronized ScheduleTable requires additional support from the Operating System module. The ScheduleTable is driven by an Operating System module's Counter as normal (termed the "drive Counter") but processing needs to be synchronized with a different Counter (termed the "synchronization Counter") which

The following constraints must be enforced between the ScheduleTable, the Oper-

53 of 335 Document ID 34: AUTOSAR\_SWS\_OS

that is implicitly synchronized from being started at a relative count value.c*()*

at a relative count value.

<span id="page-52-0"></span>**7.4.2.2 Explicit Synchronization**

Constraint1:

is not an Operating System module's Counter object.

ating System module's Counter and the synchronization Counter:

below.

**[SWS\_Os\_00431]** dA ScheduleTable that is explicitly synchronized shall have a du-

**[SWS\_Os\_00462]** dA ScheduleTable that is explicitly synchronized shall have a du-

**[SWS\_Os\_00463]** dThe synchronization Counter shall have the same resolution as the drive Counter associated with the ScheduleTable. This means that a tick on the ScheduleTable has the same duration as a tick on the synchronization Counter.c*()*

Note that it is in the responsibility of the Operating System module user to verify that

The function of explicit synchronization is for the Operating System module to keep processing each expiry point at absolute value of the synchronization Counter equal to the expiry point's offset. This means that explicit synchronization always assumes that the notional zero of the ScheduleTable has to be synchronized with absolute

To achieve this, the Operating System module must be told the value of the synchronization Counter by the user. As the modulus of the synchronization Counter and the ScheduleTable are identical, the Operating System module can use this information to calculate drift. The Operating System module then automatically adjusts the delay between specially configured expiry points, retarding them or advancing them as

There are two options for starting an explicitly synchronized ScheduleTable:

1. Asynchronous start: Start the ScheduleTable at an arbitrary value of the syn-

2. Synchronous start: Start the ScheduleTable at absolute value zero of the synchronization Counter only after a synchronization count has been provided. This

Asynchronous start is provided by the existing absolute and relative ScheduleTable start services. Both of these services set the point at which the initial expiry point is processed with respect to the driver Counter not the synchronization Counter. This allows the ScheduleTable to start running before the value of the synchronization

Synchronous start requires an additional service that starts the ScheduleTable only after the Operating System module is told the value of the synchronization Counter.

54 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ration no greater than modulus of the drive Counter.c*()*

Constraints 2 and 3 are satisfied by their system.

value zero on the synchronization Counter.

appropriate, to ensure that synchronization is maintained.

may mean waiting for first synchronization indefinitely.

ration equal to the modulus of the synchronization Counter.c*()*

Constraint2:

Constraint3:

**7.4.2.2.1 Startup**

Counter is known.

chronization Counter.

The Operating System module provides the service [StartScheduleTableSyn](#page-157-2)[chron](#page-157-2) (see [\[SWS\\_Os\\_00201\]](#page-157-1)) to start an explicitly synchronized ScheduleTable synchronously. The Initial Expiry Point will be processed after (Duration - Value) + Initial Offset ticks of the driver Counter have elapsed where Value is the absolute value

**[SWS\_Os\_00435]** dIf an explicitly synchronized ScheduleTable was started synchronously, then the Operating System module shall guarantee that it has state "wait-

The Operating System module must be told the value of the synchronization Counter. Since the ScheduleTable duration is equal to the modulus of the synchronization Counter, the Operating System module can use this to determine the drift between the current count value on the ScheduleTable time and the synchronization count

The Operating System module provides the service [SyncScheduleTable](#page-158-1) (see [\[SWS\\_Os\\_00199\]](#page-158-2)) to provide the ScheduleTable with a synchronization count and

A ScheduleTable defaults to denying adjustment at all expiry points. Adjustment is allowed only when explicitly configured. The range of adjustment that the Operating System module can make at an adjustable expiry point is controlled by specifying:

• [OsScheduleTableMaxShorten](#page-257-1) : the maximum value that can be subtracted

• [OsScheduleTableMaxLengthen](#page-257-2): the maximum value that can be added to the

The following figure illustrates the behaviour depending on [OsScheduleTable-](#page-257-1)

55 of 335 Document ID 34: AUTOSAR\_SWS\_OS

and decide whether (or not) any action to achieve synchronization is required.

of the synchronization Counter provided to the ScheduleTable.

**7.4.2.2.2 Providing a Synchronization Count**

**7.4.2.2.3 Specifying Synchronization Bounds**

[MaxShorten](#page-257-1) and [OsScheduleTableMaxLengthen](#page-257-2):

start synchronization.

from the expiry offset

expiry point offset

ing" when the call of service [StartScheduleTableSynchron](#page-157-2) returns.c*()*

**Figure 7.7: Adjustment of Expiry Points**

**[SWS\_Os\_00415]** dAn expiry point shall permit the configuration of an [OsSched](#page-257-1)[uleTableMaxShorten](#page-257-1) that defines the maximum number of ticks that can be sub-

56 of 335 Document ID 34: AUTOSAR\_SWS\_OS

tracted from expiry point offset.c*()*

**[SWS\_Os\_00416]** dAn expiry point shall permit the configuration of an [OsSched](#page-257-2)[uleTableMaxLengthen](#page-257-2) that defines the maximum number of ticks that can be added

When performing synchronization it is important that the expiry points on the ScheduleTable are processed according to the total ordering defined by their offsets. This means that the range of permitted values for [OsScheduleTableMaxShorten](#page-257-1) and [OsScheduleTableMaxLengthen](#page-257-2) must ensure that the next expiry point is not retarded into the past or advanced beyond more than one iteration of the Sched-

**[SWS\_Os\_00436]** dThe value of (Offset - [OsScheduleTableMaxShorten](#page-257-1) ) of an expiry point shall be greater than (Offset + [OsCounterMinCycle](#page-230-0)) of the pervious

**[SWS\_Os\_00559]** dThe value of [OsScheduleTableMaxLengthen](#page-257-2) shall be smaller

**[SWS\_Os\_00437]** dThe value of ([OsScheduleTableMaxLengthen](#page-257-2) + delay\_from\_ previous\_EP) of an expiry point shall be less than the [OsCounterMaxAllowedValue](#page-229-2)

Explicitly synchronized ScheduleTables allow the tolerance of some drift between the ScheduleTable value and the synchronization counter value. This tolerance can be zero, indicating that the ScheduleTable is not considered synchronized unless

**[SWS\_Os\_00438]** dA ScheduleTable shall define a precision bound with a value in

The Operating System module uses the synchronization count to support (re- )synchronization of a ScheduleTable at each expiry point by calculating an adjustment to the delay to the next expiry point. This provides faster re-synchronization of

<span id="page-56-1"></span>**[SWS\_Os\_00206]** dWhen a new synchronization count is provided, the Operating System module shall calculate the current deviation between the explicitly synchronized

It is meaningless to try and synchronize an explicitly synchronized ScheduleTable

**[SWS\_Os\_00417]** dThe Operating System module shall start to synchronize an explicitly synchronized ScheduleTable after a synchronization count is provided AND shall

57 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the ScheduleTable than doing the action on the final expiry point.

scheduled table and the synchronization count.c*[\(SRS\\_Os\\_11002\)](#page-35-0)*

to expiry point offset.c*()*

uleTable.

expiry point.c*()*

than the duration of the ScheduleTable.c*()*

of the underlying Counter.c*()*

the values are identical.

the range 0 to duration.c*()*

<span id="page-56-0"></span>**7.4.2.3 Performing Synchronization**

before a synchronization count is provided.

continue to adjust expiry points until synchronized.c*()*

**[SWS\_Os\_00418]** dThe Operating System module shall set the state of an explicitly synchronized ScheduleTable to "running and synchronous" if the deviation is less than or equal to the configured [OsScheduleTblExplicitPrecision](#page-258-1) threshold.c*()*

**[SWS\_Os\_00419]** dThe Operating System module shall set the state of an explicitly synchronized ScheduleTable to "running" if the deviation is greater than the config-

**[SWS\_Os\_00420]** dIF the deviation is non-zero AND the next expiry point is adjustable AND the table is behind the sync Counter (TableTicksAheadOfSyncCounter <= TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay -

**[SWS\_Os\_00421]** dIF the deviation is non-zero AND the next expiry point is adjustable AND the table is ahead of the sync Counter (TableTicksAheadOfSyncCounter > TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay +

Figure [7.8](#page-57-0) shows explicit synchronization of a ScheduleTable. It assumes the fol-

<span id="page-57-0"></span>**Figure 7.8: Explicit ScheduleTable Synchronization**

The Operating System module provides the service [SetScheduleTableAsync](#page-160-1) (see [\[SWS\\_Os\\_00422\]](#page-160-2)) to cancel synchronization being performed at adjustable expiry

58 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ured [OsScheduleTblExplicitPrecision](#page-258-1) threshold.c*()*

min(MaxShorten, Deviation) ticks from the current expiry.c*()*

min(MaxLengthen, Deviation) ticks from the current expiry.c*()*

• EP1-3 have [OsScheduleTableMaxLengthen](#page-257-2)=2

• EP1-3 have [OsScheduleTableMaxShorten](#page-257-1) =1

lowing:

points on a ScheduleTable.

The Operating System module provides the service [GetScheduleTableStatus](#page-161-2) (see [\[SWS\\_Os\\_00227\]](#page-161-1)) to query the state of a ScheduleTable also with respect to syn-

On processors that do not provide any memory protection hardware it may still be necessary to provide a "best effort with available resources" scheme for detectable classes of memory faults. Stack monitoring will identify where a Task or ISR has exceeded a specified stack usage at context switch time. This may mean that there is considerable time between the system being in error and that fault being detected. Similarly, the error may have been cleared at the point the fault is notified (the stack

It is not usually sufficient to simply monitor the entire stack space for the system because it is not necessarily the Task/ISR that was executing that used more than stack

Significant debugging time can be saved by letting the Operating System correctly

Note that for systems using an MPU and scalability class 3 or 4 a stack overflow may cause a memory exception before the stack monitoring is able to detect the fault.

<span id="page-58-3"></span>**[SWS\_Os\_00067]** dThe Operating System module shall provide a stack monitoring which detects possible stack faults of Task(s)/Category 2 ISR(s).c*[\(SRS\\_Os\\_11003\)](#page-35-1)*

<span id="page-58-4"></span>**[SWS\_Os\_00068]** dIf a stack fault is detected by stack monitoring AND no [Protec](#page-198-1)[tionHook](#page-198-1) is configured, the Operating System module shall call the [ShutdownOS](#page-20-13)

**[SWS\_Os\_00396]** dIf a stack fault is detected by stack monitoring AND a [Protec](#page-198-1)[tionHook](#page-198-1) is configured the Operating System module shall call the [Protection-](#page-198-1)

59 of 335 Document ID 34: AUTOSAR\_SWS\_OS

service with the status E\_OS\_STACKFAULT.c*[\(SRS\\_Os\\_11003,](#page-35-1) [SRS\\_Os\\_11013\)](#page-36-2)*

space than required - it could be a lower priority object that was pre-empted.

may be less than the specified size when the context switch occurs).

chronization.

<span id="page-58-0"></span>**7.5 Stack Monitoring Facilities**

identify the Task/Category 2 ISR in error.

[Hook](#page-198-1) with the status E\_OS\_STACKFAULT.c*()*

<span id="page-58-2"></span>**7.5.2 Requirements**

<span id="page-58-1"></span>**7.5.1 Background & Rationale**

<span id="page-59-0"></span>**7.6 OS-Application**

parameters to API services.

option.

tems)

There are two classes of OS-Application:

ported by the processor.

It is assumed that the Operating System module itself is trusted.

the call of the hook routine defines the running OS-Application.

<span id="page-59-1"></span>**7.6.1 Background & Rationale**

An AUTOSAR OS must be capable of supporting a collection of Operating System objects (Tasks, ISRs, Alarms, ScheduleTables, Counters) that form a cohesive

The Operating System module is responsible for scheduling the available processing resource between the OS-Applications that share the processor. If OS-Application(s) are used, all Tasks, ISRs, Counters, Alarms and ScheduleTables must belong to an OS-Application. All objects which belong to the same OS-Application have access to each other. The right to access objects from other OS-Applications may be granted during configuration. An Event is accessible if the Task for which the event can be set is accessible. Access means that these Operating System objects are allowed as

1. **Trusted** OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory, the Operating System module's API, and need not have their timing behaviour enforced at runtime. They are allowed to run in privileged mode when supported by the processor. The Operating System module assumes that trusted OS-Applications (and trusted functions) do not cause a memory related protection fault. If such a fault happens the system stability is likely gone and a shutdown may be the only

2. **Non-Trusted** OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in privileged mode when sup-

There are services offered by the AUTOSAR OS which give the caller information about the access rights and the membership of objects. These services are intended to be used in case of an inter-OS-Application call for checking access rights and arguments.

Note that Resource objects do not belong to any OS-Application, but access to them must be explicitly granted. (The same principle applies to spinlocks in Multi-Core sys-

The running OS-Application is defined as the OS-Application to which the currently running Task or ISR belongs. In case of a hook routine the Task or ISR which caused

60 of 335 Document ID 34: AUTOSAR\_SWS\_OS

functional unit. This collection of objects is termed an OS-Application.

**Figure 7.9: UML-model of OS-Application**

OS-Applications have a state which defines the scope of accessibility of its Operating System objects from other OS-Applications. Each OS-Application is always in one of

• Active and accessible (APPLICATION\_ACCESSIBLE): Operating System objects may be accessed from other OS-Applications. This is the default state at startup.

• Currently in restart phase (APPLICATION\_RESTARTING). Operating System objects cannot be accessed from other OS-Applications. State is valid until the

• Terminated and not accessible (APPLICATION\_TERMINATED): Operating System objects cannot be accessed from other OS-Applications. State will not

61 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the following states:

change.

OS-Application calls [AllowAccess](#page-166-1).

The following figure shows the states and the possible transitions:

<span id="page-61-1"></span>**Figure 7.10: States of OS-Applications**

**[SWS\_Os\_00445]** dThe Operating System module shall support OS-Applications which are a configurable selection of Trusted Functions, Tasks, ISRs, Alarms,

**[SWS\_Os\_00446]** dThe Operating System module shall support the notion of trusted

**[SWS\_Os\_00464]** dTrusted OS-Applications may offer services ("trusted services") to

The Operating System module provides the services [GetApplicationID](#page-146-3) and [GetCurrentApplicationID](#page-146-4) (see [\[SWS\\_Os\\_00016\]](#page-146-5)) to determine the configured resp. currently executing OS-Application (a unique identifier shall be allocated to each

The Operating System module provides the service [CheckObjectOwnership](#page-152-1) (see [\[SWS\\_Os\\_00017\]](#page-152-2)) to determine to which OS-Application a given Task, ISR,

The Operating System module provides the service [CheckObjectAccess](#page-151-1) (see [\[SWS\\_Os\\_00256\]](#page-151-2)) to determine which OS-Applications are allowed to use the IDs of

62 of 335 Document ID 34: AUTOSAR\_SWS\_OS

a Task, Resource, Counter, Alarm or ScheduleTable in API calls.

ScheduleTables, Counters, hooks (for startup, error and shutdown).c*()*

<span id="page-61-0"></span>**7.6.2 Requirements**

application).

and non-trusted OS-Applications.c*()*

other (even non-trusted) OS-Applications.c*()*

Counter, Alarm or ScheduleTable belongs.

The Operating System module provides the service [TerminateApplication](#page-164-3) (see [\[SWS\\_Os\\_00258\]](#page-164-2)) to terminate the OS-Application to which the calling Task/Category 2 ISR/application specific error hook belongs. (This is an OS-Application level variant

The Operating System provides the service [TerminateApplication](#page-164-3) (see [\[SWS\\_Os\\_00258\]](#page-164-2)) to terminate another OS-Application AND calls to this service shall

<span id="page-62-0"></span>**[SWS\_Os\_00447]** dIf the Operating System module terminates an OS-Application,

**[SWS\_Os\_00448]** dThe Operating System module shall prevent access of OS-Applications, trusted or non-trusted, to objects not belonging to this OS-Application,

The Operating System provides the service [GetApplicationState](#page-167-1) (see

**[SWS\_Os\_00500]** dThe Operating System module shall set the state of all OS-Applications after the call of [StartOS](#page-20-11) and before any [StartupHook](#page-20-12) is called to AP-

The Operating System module provides the service [AllowAccess](#page-166-1) (see [\[SWS\\_Os\\_00501\]](#page-166-2)) to set the own state of an OS-Application from APPLICA-

**[SWS\_Os\_00502]** dIf an OS-Application is terminated (e.g. through a service call or via protection hook) and no restart is requested, then the Operating System module

<span id="page-62-1"></span>**[SWS\_Os\_00503]** dIf an OS-Application is terminated (e.g. through a service call or via protection hook) and a restart is requested, then the Operating System module shall set the state of this OS-Application to APPLICATION\_RESTARTING.c*[\(SRS\\_Os\\_-](#page-36-4)*

**[SWS\_Os\_00504]** dThe Operating System module shall deny access to Operating System objects from other OS-Applications to an OS-Application which is not in state

<span id="page-62-2"></span>**[SWS\_Os\_00509]** dIf a service call is made on an Operating System object that is owned by another OS-Application without state APPLICATION\_ACCESSIBLE, then the

63 of 335 Document ID 34: AUTOSAR\_SWS\_OS

shall set the state of this OS-Application to APPLICATION\_TERMINATED.c*()*

except access rights for such objects are explicitly granted by configuration.c*()*

[\[SWS\\_Os\\_00499\]](#page-167-2)) to request the current state of an OS-Application.

• terminate all running, ready and waiting Tasks/ISRs of the OS-Application AND

be ignored if the caller does not belong to a trusted OS-Application.

• disable all interrupts of the OS-Application AND

• stop all active alarms of the OS-Applications AND

• stop all ScheduleTables of the OS-Application.

TION\_RESTARTING to APPLICATION\_ACCESSIBLE.

Operating System module shall return E\_OS\_ACCESS.c*()*

of the [TerminateTask](#page-20-20) service)

then it shall:

c*[\(SRS\\_Os\\_11022\)](#page-36-3)*

*[11023\)](#page-36-4)*

PLICATION\_ACCESSIBLE.c*()*

APPLICATION\_ACCESSIBLE.c*()*

An example for [\[SWS\\_Os\\_00509\]](#page-62-2) is a call to [ActivateTask](#page-20-21) for a Task in an OS-

Protection is only possible for Operating System managed objects. This means that:

1 ISR must belong to a trusted OS-Application.

the same Task/Category 2 ISR.

• It is not possible to provide protection during runtime of Category 1 ISRs, because the operating system is not aware of any Category 1 ISRs being invoked. Therefore, if any protection is required, Category 1 ISRs have to be avoided. If Category 1 interrupts AND OS-Applications are used together then all Category

• It is not possible to provide protection between functions called from the body of

Memory protection will only be possible on processors that provide hardware support

The memory protection scheme is based on the (data, code and stack) sections of the

**Stack**: An OS-Application comprises a number of Tasks and ISRs. The stack for these objects, by definition, belongs only to the owner object and there is therefore no need to share stack data between objects, even if those objects belong to the same

Memory protection for the stacks of Tasks and ISRs is useful mainly for two reasons:

or ISR than can be achieved with stack monitoring

to satisfy some safety constraints.

ISRs belonging to that OS-Application.

1. Provide a more immediate detection of stack overflow and underflow for the Task

2. Provide protection between constituent parts of and OS-Application, for example

**Data**: OS-Applications can have private data sections and Tasks/ISRs can have private data sections. OS-Application's private data sections are shared by all Tasks/

**Code**: Code sections are either private to an OS-Application or can be shared between all OS-Applications (to use shared libraries). In the case where code protection is not used, executing incorrect code will eventually result in a memory, timing or service

64 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Application that is restarting.

<span id="page-63-0"></span>**7.7 Protection Facilities**

<span id="page-63-1"></span>**7.7.1 Memory Protection**

for memory protection.

executable program.

OS-Application.

violation.

<span id="page-63-2"></span>**7.7.1.1 Background & Rationale**

**[SWS\_Os\_00198]** dThe Operating System module shall prevent write access to its

<span id="page-64-5"></span>**[SWS\_Os\_00795]** dThe OS shall offer the possibility to restrict write access of trusted OS-Applications in the same way as it is done for non-trusted OS-Applications.c*[\(SRS\\_-](#page-35-2)*

<span id="page-64-1"></span>**[SWS\_Os\_00026]** dThe Operating System module may prevent read access to an OS-Application's data section attempted by other non-trusted OS-Applications.c*[\(SRS\\_-](#page-35-3)*

<span id="page-64-6"></span>**[SWS\_Os\_00086]** dThe Operating System module shall permit an OS-Application read and write access to that OS-Application's own private data sections.c*[\(SRS\\_Os\\_11006\)](#page-35-4)*

<span id="page-64-3"></span>**[SWS\_Os\_00207]** dThe Operating System module shall prevent write access to the OS-Application's private data sections from other non-trusted OS-Applications.c*[\(SRS\\_-](#page-35-2)*

<span id="page-64-8"></span>**[SWS\_Os\_00196]** dThe Operating System module shall permit a Task/Category 2 ISR read and write access to that Task's/Category 2 ISR's own private stack.c*[\(SRS\\_-](#page-35-4)*

<span id="page-64-4"></span>**[SWS\_Os\_00208]** dThe Operating System module may prevent write access to the private stack of Tasks/Category 2 ISRs of a non-trusted application from all other

**[SWS\_Os\_00355]** dThe Operating System module shall prevent write access to all private stacks of Tasks/Category 2 ISRs of an OS-Application from other non-trusted

<span id="page-64-7"></span>**[SWS\_Os\_00087]** dThe Operating System module shall permit a Task/Category 2 ISR read and write access to that Task's/Category 2 ISR's own private data sections.c

<span id="page-64-2"></span>**[SWS\_Os\_00195]** dThe Operating System module may prevent write access to the private data sections of a Task/Category 2 ISR of a non-trusted application from all

**[SWS\_Os\_00356]** dThe Operating System module shall prevent write access to all private data sections of a Task/Category 2 ISR of an OS-Application from other non-

65 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Tasks/ISRs in the same OS-Application.c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

other Tasks/ISRs in the same OS-Application.c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

This can be configured with the [OsTrustedApplicationWithProtection](#page-221-0).

own data sections and its own stack from non-trusted OS-Applications.c*()*

<span id="page-64-0"></span>**7.7.1.2 Requirements**

**Data Sections and Stack**

**Private data of an OS-Application**

*[Os\\_11005\)](#page-35-2)*

*[Os\\_11000\)](#page-35-3)*

*[Os\\_11005\)](#page-35-2)*

*[Os\\_11006\)](#page-35-4)*

OS-Applications.c*()*

*[\(SRS\\_Os\\_11006\)](#page-35-4)*

**Private data of a Task/ISR**

trusted OS-Applications.c*()*

**Private Stack of Task/ISR**

**[SWS\_Os\_00027]** dThe Operating System module may provide an OS-Application the ability to protect its code sections against executing by non-trusted OS-Applications.c*()*

<span id="page-65-2"></span>**[SWS\_Os\_00081]** dThe Operating System module shall provide the ability to provide shared library code in sections that are executable by all OS-Applications.c*[\(SRS\\_Os\\_-](#page-35-5)*

**[SWS\_Os\_00209]** dIf [OsTrustedApplicationWithProtection](#page-221-0) == FALSE then the Operating System module shall permit trusted OS-Applications read and write ac-

**[SWS\_Os\_00083]** dThe Operating System module shall allow non-trusted OS-Applications to write to their assigned peripherals only (incl. reads that have the side

<span id="page-65-3"></span>**[SWS\_Os\_00044]** dIf a memory access violation is detected, the Operating System module shall call the [ProtectionHook](#page-198-1) with status code

A timing fault in a real-time system occurs when a Task or interrupt misses its deadline

AUTOSAR OS does not offer deadline monitoring for timing protection. Deadline monitoring is insufficient to correctly identify the Task/ISR causing a timing fault in an AUTOSAR system. When a deadline is violated this may be due to a timing fault introduced by an unrelated Task/ISR that interferes/blocks for too long. The fault in this case lies with the unrelated Task/ISR and this will propagate through the system until a Task/ISR misses its deadline. The Task/ISR that misses a deadline is therefore not necessarily the Task/ISR that has failed at runtime, it is simply the earliest point that

If action is taken based on a missed deadline identified with deadline monitoring this would potentially use false evidence of error to terminate a correct OS-Application in favor of allowing an incorrect OS-Application to continue running. The problem is best

66 of 335 Document ID 34: AUTOSAR\_SWS\_OS

illustrated by example. Consider a system with the following configuration:

**Code Sections**

*[11007\)](#page-35-5)*

**Peripherals**

cess to peripherals.c*()*

**Memory Access Violation**

<span id="page-65-0"></span>**7.7.2 Timing Protection**

a timing fault is detected.

at runtime.

<span id="page-65-1"></span>**7.7.2.1 Background & Rationale**

effect of writing to a memory location).c*()*

E\_OS\_PROTECTION\_MEMORY.c*[\(SRS\\_Os\\_11013\)](#page-36-2)*

TaskID Priority Execution Time Deadline

A High 1 5 B Medium 3 10 C Low 5 15

(=Period)

Assuming that all Tasks are ready to run at time zero, the following execution trace

**Figure 7.11: Example execution trace**

Now consider the case when Tasks A and B behave incorrectly. The figure below shows both Task A and Task B executing for longer than specified and Task B arriving 2 ticks earlier than specified. Both Tasks A and B meet their deadlines. Task C however, behaves correctly but it fails to meet its deadline because of the incorrect execution of Tasks A and B. This is fault propagation - a fault in an unrelated part of

67 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the system is causing a correctly functioning part of the system to fail.

would be expected and all Tasks would meet their respective deadlines.

**Figure 7.12: Insufficiency of Deadline Monitoring**

Whether a Task or ISR meets its deadline in a fixed priority preemptive operating

• the blocking time that Task/ISRs suffers from lower priority Tasks/ISRs locking

For safe and accurate timing protection it is necessary for the operating system to control these factors at runtime to ensure that Tasks/ISRs can meet their respective

AUTOSAR OS prevents timing errors from (1) by using *execution time protection* to guarantee a statically configured upper bound, called the Execution Budget, on the

AUTOSAR OS prevents timing errors from (2) by using *locking time protection* to guarantee a statically configured upper bound, called the Lock Budget, on the time that:

68 of 335 Document ID 34: AUTOSAR\_SWS\_OS

system like AUTOSAR OS is determined by the following factors:

• the execution time of Task/ISRs in the system

• the interarrival rate of Task/ISRs in the system

• Resources are held by Tasks/Category 2 ISRs

• OS interrupts are suspended by Tasks/Category 2 ISRs

• ALL interrupts are suspended/disabled by Tasks/Category 2 ISRs

shared resources or disabling interrupts

deadlines.

execution time of:

• Category 2 ISRs

• Tasks

AUTOSAR OS prevents timing errors from (3) by using *inter-arrival time protection* to guarantee a statically configured lower bound, called the Time Frame, on the time

**–** Activation (the transition from the SUSPENDED to the READY state)

• A Category 2 ISR arriving. An arrival occurs when the Category 2 ISR is recog-

Inter-arrival time protection for basic Tasks controls the time between successive activations, irrespective of whether activations are queued or not. In the case of queued activations, activating a basic Task which is in the READY or RUNNING state is a new activation because it represents the activation of a new instance of the Task. Interarrival time protection therefore interacts with queued activation to control the rate at

Inter-arrival time protection for extended Tasks controls the time between successive activations and releases. When a Task is in the WAITING state and multiple Events are set with a single call to [SetEvent](#page-20-22) this represents a single release. When a Task waits for one or more Events which are already set this represents a notional Wait/

The following figure shows how execution time protection and inter-arrival time protec-

**Figure 7.13: Time protection interaction with the task state transition model**

69 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Release/Start transition and therefore is considered as a new release.

tion interact with the task state transition model for AUTOSAR OS.

**–** Release (the transition from the WAITING to the READY state)

• A Task being permitted to transition into the READY state due to:

between:

nized by the OS

which the queue is filled.

1. Inter-arrival time enforcement on Category 2 ISRs can be used to protect an ECU from a "babbling idiot" source of interrupts (e.g. a CAN controller taking an

2. Timing protection only applies to Tasks or Category 2 ISRs. There is no protection for Category 1 ISRs. If timing protection error occurs during a category 1 ISR, consistency of the Operating System module cannot be guaranteed. There-

interrupt each time a frame is received from another ECU on the network).

fore we discourage timing protection in systems with category 1 interrupts.

3. Timing protection does not apply before the Operating System module is started.

4. In the case of trusted OS-Applications it is essential that all timing information is correct, otherwise the system may fail at run-time. For a non-trusted OS-Application, timing protection can be used to enforce timing boundaries between

<span id="page-69-1"></span>**[SWS\_Os\_00028]** dIn a non-trusted OS-Application, the Operating System module shall apply timing protection to every Task/Category 2 ISR of this non-trusted OS-

<span id="page-69-3"></span>**[SWS\_Os\_00089]** dIn a trusted OS-Application, the Operating System module shall provide the ability to apply timing protection to Tasks/Category 2 ISRs of this OS-

**[SWS\_Os\_00397]** dIf no OS-Application is configured, the Operating System module

<span id="page-69-2"></span>**[SWS\_Os\_00064]** dIf a Task's [OsTaskExecutionBudget](#page-267-0) is reached then the Operating System module shall call the [ProtectionHook](#page-198-1) with

<span id="page-69-7"></span>**[SWS\_Os\_00473]** dThe Operating System module shall reset a Task's [OsTaskEx](#page-267-0)[ecutionBudget](#page-267-0) on a transition to the SUSPENDED or WAITING states.c*[\(SRS\\_Os\\_-](#page-35-6)*

<span id="page-69-4"></span>**[SWS\_Os\_00465]** dThe Operating System module shall limit the inter-arrival time of

<span id="page-69-5"></span>**[SWS\_Os\_00469]** dThe Operating System module shall start an [OsTaskTimeFrame](#page-268-1)

<span id="page-69-6"></span>**[SWS\_Os\_00472]** dThe Operating System module shall start an [OsTaskTimeFrame](#page-268-1)

70 of 335 Document ID 34: AUTOSAR\_SWS\_OS

shall be able to apply timing protection to Tasks/Category 2 ISRs.c*()*

E\_OS\_PROTECTION\_TIME.c*[\(SRS\\_Os\\_11008,](#page-35-6) [SRS\\_Os\\_11013\)](#page-36-2)*

Tasks to one per [OsTaskTimeFrame](#page-268-1).c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

when a Task is activated successfully.c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

when a Task is released successfully.c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

Notes:

executable objects.

Application.c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

Application.c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

**Timing Protection: Tasks**

*[11008\)](#page-35-6)*

<span id="page-69-0"></span>**7.7.2.2 Requirements**

<span id="page-70-8"></span>**[SWS\_Os\_00466]** dIf an attempt is made to activate a Task before the end of an [Os-](#page-268-1)[TaskTimeFrame](#page-268-1) then the Operating System module shall not perform the activation

<span id="page-70-9"></span>**[SWS\_Os\_00467]** dIf an attempt is made to release a Task before the end of an [OsTaskTimeFrame](#page-268-1) then the Operating System module shall not perform the release AND shall call the [ProtectionHook](#page-198-1) with E\_OS\_PROTECTION\_ARRIVAL AND the

<span id="page-70-7"></span>**[SWS\_Os\_00210]** dIf a Category 2 ISR's [OsIsrExecutionBudget](#page-242-0) is reached then the Operating System module shall call the [ProtectionHook](#page-198-1) with

<span id="page-70-6"></span>**[SWS\_Os\_00474]** dThe Operating System module shall reset an ISR's [OsIsrExecu](#page-242-0)[tionBudget](#page-242-0) when the ISR returns control to the OS or terminates.c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

<span id="page-70-4"></span>**[SWS\_Os\_00470]** dThe Operating System module shall limit the inter-arrival time of

<span id="page-70-5"></span>**[SWS\_Os\_00471]** dThe Operating System module shall measure the start of an [Os-](#page-243-0)[IsrTimeFrame](#page-243-0) from the point at which it recognizes the interrupt (i.e. in the Operating

<span id="page-70-3"></span>**[SWS\_Os\_00048]** dIf Category 2 interrupt occurs before the end of the [OsIsrTime-](#page-243-0)[Frame](#page-243-0) then the Operating System module shall not execute the user provided ISR AND shall call the [ProtectionHook](#page-198-1) with E\_OS\_PROTECTION\_ARRIVAL.c*[\(SRS\\_-](#page-35-6)*

<span id="page-70-1"></span>**[SWS\_Os\_00033]** dIf a Task/Category 2 ISR holds an OSEK Resource and exceeds the [OsTaskResourceLockBudget](#page-265-2) (or [OsIsrResourceLockBud](#page-241-2)[get](#page-241-2)) , the Operating System module shall call the [ProtectionHook](#page-198-1) with E\_OS\_PROTECTION\_LOCKED.c*[\(SRS\\_Os\\_11008,](#page-35-6) [SRS\\_Os\\_11013,](#page-36-2) [SRS\\_Os\\_11014\)](#page-36-5)*

<span id="page-70-2"></span>**[SWS\_Os\_00037]** dIf a Task/Category 2 ISR disables interrupts (via Suspend/Disable|All/OS|Interrupts()) and exceeds the configured [OsIsrAllInterruptLock-](#page-242-1)[Budget](#page-242-1) (or [OsIsrOsInterruptLockBudget](#page-243-1) or [OsTaskAllInterruptLockBud](#page-266-1)[get](#page-266-1) or [OsTaskOsInterruptLockBudget](#page-267-1)) the Operating System module shall call the [ProtectionHook](#page-198-1) with E\_OS\_PROTECTION\_LOCKED.c*[\(SRS\\_Os\\_11008,](#page-35-6) [SRS\\_-](#page-36-2)*

Execution time enforcement requires hardware support, e.g. a timing enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this

71 of 335 Document ID 34: AUTOSAR\_SWS\_OS

interrupt has to be high enough to "interrupt" the supervised Tasks or ISRs.

Category 2 ISRs to one per [OsIsrTimeFrame](#page-243-0).c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

**Timing Protection: Resource Locking and Interrupt Disabling**

AND shall call the [ProtectionHook](#page-198-1) with E\_OS\_PROTECTION\_ARRIVAL.c*()*

event shall be set.c*()*

*[Os\\_11008\)](#page-35-6)*

*[Os\\_11013,](#page-36-2) [SRS\\_Os\\_11014\)](#page-36-5)*

<span id="page-70-0"></span>**7.7.2.3 Implementation Notes**

**Timing Protection: ISRs**

E\_OS\_PROTECTION\_TIME.c*[\(SRS\\_Os\\_11013\)](#page-36-2)*

System interrupt wrapper).c*[\(SRS\\_Os\\_11008\)](#page-35-6)*

Depending on the real hardware support this could mean that [DisableAllInter](#page-20-16)[rupts](#page-20-16) and [SuspendAllInterrupts](#page-20-18) disable not all interrupts (e.g. all interrupts except of the interrupt used for timing protection) or that the usage of Category 1 ISRs - which bypass the Operating System (and also the timing protection) - is limited some-

The implementation has to document such implementation specific behaviour (e.g. the

As OS-Applications can interact with the Operating System module through services, it is essential that the service calls will not corrupt the Operating System module itself.

There are a number of cases to consider with Service Protection: An OS-Application

3. or fails to make an API call that results in the OSEK OS being left in an undefined

4. that impacts on the behaviour of every other OS-Application in the system, e.g.

5. to manipulate Operating System objects that belong to another OS-Application (to which it does not have the necessary permissions), e.g. an OS-Application

The OSEK OS already provides some service protection through the status codes returned from service calls and this will provide the basis for service protection. This means that service protection will only apply for the extended status of OSEK OS.

However, OSEK OS does not cover all the cases outlined above. The following sections describe - besides the mandatory extended status - the additional protection require-

72 of 335 Document ID 34: AUTOSAR\_SWS\_OS

2. in the wrong context, e.g. calling [ActivateTask](#page-20-21) in the [StartupHook](#page-20-12).

state, e.g. it terminates without a [ReleaseResource](#page-20-23) call

tries to execute [ActivateTask](#page-20-21) on a Task it does not own.

Service Protection guards against such corruption at runtime.

1. with an invalid handle or out of range value.

ments to be applied in each of these cases.

how.

limitations when timing protection is used).

<span id="page-71-0"></span>**7.7.3 Service Protection**

makes an API call

[ShutdownOS](#page-20-13)

<span id="page-71-1"></span>**7.7.3.1 Background & Rationale**

<span id="page-72-0"></span>**7.7.3.2 Invalid Object Parameter or Out of Range Value**

an alarm cycle time less than [OsCounterMinCycle](#page-230-0)).

<span id="page-72-1"></span>**7.7.3.3 Service Calls Made from Wrong Context**

Task

Cat1 ISR

GetTaskState OK OK OK OK OK

The current OSEK OS service calls already return E\_OS\_ID on invalid objects (i.e. objects not defined in the OIL file) and E\_OS\_VALUE for out of range values (e.g. setting

<span id="page-72-2"></span>**[SWS\_Os\_00051]** dIf an invalid address (address is not writable by this OS-Application) is passed as an out-parameter to an Operating System service, the Operating System module shall return the status code E\_OS\_ILLEGAL\_ADDRESS.c*[\(SRS\\_-](#page-35-7)*

The current OSEK OS defines the valid calling context for service calls (see [\[2\]](#page-20-4)), however protects against only a small set of these invalid calls, e.g. calling [Terminate-](#page-20-20)

ErrorHook

GetTaskID OK OK OK OK OK OK

DisableAllInterrupts OK OK OK OK OK OK OK OK OK OK EnableAllInterrupts OK OK OK OK OK OK OK OK OK OK SuspendAllInterrupts OK OK OK OK OK OK OK OK OK OK ResumeAllInterrupts OK OK OK OK OK OK OK OK OK OK SuspendOSInterrupts OK OK OK OK OK OK OK OK OK OK ResumeOSInterrupts OK OK OK OK OK OK OK OK OK OK

5

73 of 335 Document ID 34: AUTOSAR\_SWS\_OS

PreTaskHook

PostTaskHook

StartupHook

ShutdownHook

Alarm

Callback

ProtectionHook

Cat2 ISR

**7.7.3.2.1 Background & Rationale**

**7.7.3.2.2 Requirements**

*[Os\\_11009,](#page-35-7) [SRS\\_Os\\_11013\)](#page-36-2)*

[Task](#page-20-20) from a Category 2 ISR.

<span id="page-72-3"></span>Service

<span id="page-72-4"></span>**7.7.3.3.1 Background & Rationale**

ActivateTask OK OK ActivateTaskAsyn OK OK TerminateTask OK C ChainTask OK C Schedule OK C

GetResource OK OK ReleaseResource OK OK SetEvent OK OK SetEventAsyn OK OK

4

GetApplicationID OK OK OK OK OK OK OK OK GetISRID OK OK OK OK

CheckISRMemoryAccess OK OK OK OK CheckTaskMemoryAccess OK OK OK OK CheckObjectAccess OK OK OK OK CheckObjectOwnership OK OK OK OK

GetApplicationState OK OK OK OK OK OK OK OK

GetCurrentApplicationID OK OK OK OK OK OK OK OK

**Table 7.1: Allowed Calling Context for OS Service Calls**

74 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ClearEvent OK C

WaitEvent OK C

SetRelAlarm OK OK SetAbsAlarm OK OK CancelAlarm OK OK

CallTrustedFunction OK OK

StartScheduleTableRel OK OK StartScheduleTableAbs OK OK StopScheduleTable OK OK NextScheduleTable OK OK StartScheduleTableSynchron OK OK SyncScheduleTable OK OK GetScheduleTableStatus OK OK SetScheduleTableAsync OK OK IncrementCounter OK OK GetCounterValue OK OK GetElapsedValue OK OK

TerminateApplication OK OK OK[1](#page-73-0)

AllowAccess OK OK

ControlIdle OK OK

ReadPeripheral8 OK OK ReadPeripheral16 OK OK ReadPeripheral32 OK OK WritePeripheral8 OK OK WritePeripheral16 OK OK WritePeripheral32 OK OK ModifyPeripheral8 OK OK ModifyPeripheral16 OK OK ModifyPeripheral32 OK OK DisableInterruptSource OK OK EnableInterruptSource OK OK ClearPendingInterrupt OK OK

<span id="page-73-0"></span><sup>1</sup>Only in case of self termination.

StartOS

GetEvent OK OK OK OK OK

GetAlarmBase OK OK OK OK OK GetAlarm OK OK OK OK OK

GetActiveApplicationMode OK OK OK OK OK OK OK

ShutdownOS OK OK OK OK

In the table above "C" indicates that validity is only "Checked in Extended status by

<span id="page-74-4"></span>**[SWS\_Os\_00088]** dIf an OS-Application makes a service call from the wrong context AND is currently not inside a Category 1 ISR the Operating System module shall not perform the requested action (the service call shall have no effect) and return E\_OS\_CALLEVEL or the "invalid value" of the service.c*[\(SRS\\_Os\\_11009,](#page-35-7) [SRS\\_Os\\_-](#page-36-2)*

There are a number of situations where the behaviour of OSEK OS is undefined in extended status. This is unacceptable when protection is required as it would allow the Operating System module to be corrupted through its own service calls. The implementation of service protection for the Operating System module must therefore describe and implement a behaviour that does not jeopardize the integrity of the system or of

<span id="page-74-1"></span>**[SWS\_Os\_00052]** dIf a Task returns from its entry function without making a [Termi](#page-20-20)[nateTask](#page-20-20) or [ChainTask](#page-20-24) call, the Operating System module shall terminate the Task

<span id="page-74-2"></span>**[SWS\_Os\_00069]** dIf a Task returns from its entry function without making a [Termi](#page-20-20)[nateTask](#page-20-20) or [ChainTask](#page-20-24) call AND the error hook is configured, the Operating System module shall call the [ErrorHook](#page-20-25) (this is done regardless of whether the Task causes other errors, e.g. E\_OS\_RESOURCE) with status E\_OS\_MISSINGEND before the Task

<span id="page-74-3"></span>**[SWS\_Os\_00070]** dIf a Task returns from the entry function without making a [Termi](#page-20-20)[nateTask](#page-20-20) or [ChainTask](#page-20-24) call and still holds OSEK Resources, the Operating System

**[SWS\_Os\_00239]** dIf a Task returns from the entry function without making a [Termi](#page-20-20)[nateTask](#page-20-20) or [ChainTask](#page-20-24) call and interrupts are still disabled, the Operating System

75 of 335 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_CALLEVEL" .

*[11013\)](#page-36-2)*

**7.7.3.3.2 Requirements**

<span id="page-74-0"></span>**7.7.3.4 Services with Undefined Behaviour**

any OS-Application which did not cause the specific error.

Tasks ends without calling a [TerminateTask](#page-20-20) or [ChainTask](#page-20-24)

(and call the [OsPostTaskHook](#page-234-1) if configured).c*[\(SRS\\_Os\\_11009\)](#page-35-7)*

module shall release them.c*[\(SRS\\_Os\\_11009,](#page-35-7) [SRS\\_Os\\_11013\)](#page-36-2)*

leaves the RUNNING state.c*[\(SRS\\_Os\\_11009\)](#page-35-7)*

**7.7.3.4.1 Background & Rationale**

**7.7.3.4.2 Requirements**

module shall enable them.c*()*

Category 2 ISR ends with locked interrupts or allocated resources

the status E\_OS\_RESOURCE (see [12], section 13.1).c*()*

[PostTaskHook](#page-20-29) called during [ShutdownOS](#page-20-13)

[terrupts](#page-20-27) without a corresponding disable

[SuspendOSInterrupts](#page-20-26) called

**7.7.3.5.1 Background & Rationale**

shown in the figure below.

*[SRS\\_Os\\_11013\)](#page-36-2)*

shall not call the hook if [ShutdownOS](#page-20-13) is called.c*()*

**[SWS\_Os\_00368]** dIf a Category 2 ISR calls [DisableAllInterrupts](#page-20-16) / [Sus](#page-20-18)[pendAllInterrupts](#page-20-18) / [SuspendOSInterrupts](#page-20-26) and ends (returns) without calling the corresponding [EnableAllInterrupts](#page-20-17) / [ResumeAllInterrupts](#page-20-19) / [Re](#page-20-27)[sumeOSInterrupts](#page-20-27), the Operating System module shall perform the missing service and shall call the [ErrorHook](#page-20-25) (if configured) with the status E\_OS\_DISABLEDINT.c*()*

**[SWS\_Os\_00369]** dIf a Category 2 ISR calls [GetResource](#page-20-28) and ends (returns) without calling the corresponding [ReleaseResource](#page-20-23), the Operating System module shall perform the [ReleaseResource](#page-20-23) call and shall call the [ErrorHook](#page-20-25) (if configured) with

**[SWS\_Os\_00071]** dIf the [PostTaskHook](#page-20-29) is configured, the Operating System module

Tasks/ISRs calls [EnableAllInterrupts](#page-20-17)/[ResumeAllInterrupts](#page-20-19)/[ResumeOSIn-](#page-20-27)

<span id="page-75-1"></span>**[SWS\_Os\_00092]** dIf [EnableAllInterrupts](#page-20-17) / [ResumeAllInterrupts](#page-20-19) / [Re](#page-20-27)[sumeOSInterrupts](#page-20-27) are called and no corresponding [DisableAllInterrupts](#page-20-16) / [SuspendAllInterrupts](#page-20-18) / [SuspendOSInterrupts](#page-20-26) was done before, the Operating System module shall not perform this Operating System service.c*[\(SRS\\_Os\\_11009\)](#page-35-7)*

Tasks/ISRs calling OS services when DisableAllInterupts/[SuspendAllInterrupts](#page-20-18)[/](#page-20-26)

<span id="page-75-2"></span>**[SWS\_Os\_00093]** dIf interrupts are disabled/suspended by a Task/ISR/Hook and the Task/ISR/Hook calls any Operating System service (excluding the interrupt services) then the Operating System module shall ignore the service AND shall return E\_OS\_DISABLEDINT if the service returns a [StatusType](#page-20-30) value.c*[\(SRS\\_Os\\_11009,](#page-35-7)*

The Operating System service calls available are restricted according to the calling context (see [7.7.3.3\)](#page-72-1). In a protected system, additional constraints need to be placed to prevent non-trusted OS-Applications executing API calls that can have a global effect on the system. Each level of restriction is a proper subset of the previous level as

76 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-75-0"></span>**7.7.3.5 Service Restrictions for Non-Trusted OS-Applications**

**Figure 7.14: API Restrictions**

**[SWS\_Os\_00054]** dThe Operating System module shall ignore calls to [ShutdownOS](#page-20-13)

Section [7.7.3.2](#page-72-0) stated that E\_OS\_ID is returned by OSEK OS service calls when the object is invalid. Under the protection scheme a service call can be invalid because

77 of 335 Document ID 34: AUTOSAR\_SWS\_OS

that correspond exactly with trusted and non-trusted OS-Applications.

<span id="page-76-0"></span>**7.7.3.6 Service Calls on Objects in Different OS-Applications**

There are two defined integrity levels:

from non-trusted OS-Applications.c*()*

1. Trusted

2. Non-Trusted

**7.7.3.5.2 Requirements**

**7.7.3.6.1 Background**

the caller does not have valid permissions for the object (a new meaning for multi-OS-

This is a similar case to an object not being accessible in OSEK OS (for example, when a Task tries to get a Resource which exists in the system but has not been configured

<span id="page-77-2"></span>**[SWS\_Os\_00056]** dIf an OS-object identifier is the parameter of an Operating System module's system service, and no sufficient access rights have been assigned to this OS-object at configuration time (parameter Os[...]AccessingApplication, e.g. [OsTaskAccessingApplication](#page-262-0)) to the calling Task/Category 2 ISR, the Operating System module's system service shall return E\_OS\_ACCESS.c*[\(SRS\\_Os\\_11001,](#page-35-8)*

<span id="page-77-3"></span>**[SWS\_Os\_00449]** d[CheckTaskMemoryAccess](#page-150-2) and [CheckISRMemoryAccess](#page-150-3) check the memory access. Memory access checking is possible for all OS-Applications

<span id="page-77-4"></span>**[SWS\_Os\_00450]** d[CheckObjectAccess](#page-151-1) checks the access rights for Operating System objects. Checking object access is possible for all OS-Applications and from

Where a processor supports privileged and non-privileged mode it is usually the case that certain registers, and the instructions to modify those registers, are inaccessible

On such hardware, executing the Operating System module in privileged mode and Tasks/ISRs in non-privileged mode protects the registers fundamental to Operating System module operation from inadvertent corruption by the objects executing in nonprivileged mode. The Operating System module's services will need to execute in privileged mode as they will need to modify the registers that are protected outside this

The Operating System module can use the control registers of the MPU, timer unit(s), interrupt controller, etc. and therefore it is necessary to protect those registers against

78 of 335 Document ID 34: AUTOSAR\_SWS\_OS

and from all OS-Applications and does not need granted rights.c*()*

[\[SWS\\_Os\\_00449\]](#page-77-3) is an exception to [\[SWS\\_Os\\_00056\]](#page-77-2).

all OS-Applications and does not need granted rights.c*()*

[\[SWS\\_Os\\_00450\]](#page-77-4) is an exception to [\[SWS\\_Os\\_00056\]](#page-77-2).

<span id="page-77-0"></span>**7.7.4 Protecting the Hardware used by the OS**

<span id="page-77-1"></span>**7.7.4.1 Background & Rationale**

outside the privileged mode.

non-trusted OS-Applications.

mode.

Application systems).

as used by the Task).

**7.7.3.6.2 Requirements**

*[SRS\\_Os\\_11010,](#page-35-9) [SRS\\_Os\\_11013\)](#page-36-2)*

**[SWS\_Os\_00058]** dIf supported by hardware, the Operating System module shall ex-

<span id="page-78-4"></span>**[SWS\_Os\_00096]** dAs far as supported by hardware, the Operating System module shall not allow non-trusted OS-Applications to access control registers managed by the

<span id="page-78-5"></span>**[SWS\_Os\_00245]** dIf an instruction exception occurs (e.g. division by zero) the Operating System module shall call the protection hook with

When the Operating System module is running non-trusted OS-Applications, the Operating System module's treatment of interrupt entry and hook routines must be carefully

Interrupt handling: Where the MCU supports different modes (as discussed in this section) ISRs will require the Operating System module to do extra work in the ISR() wrapper. ISRs will typically be entered in privileged mode. If the handler is part of a non-trusted OS-Application then the ISR() wrapper must make sure that a switch to

An OS-Application can invoke a Trustedfunction provided by (another) trusted OS-Application. That can require a switch from non-privileged to privileged mode. This is

• Each trusted OS-Application may export services which are callable from other

• During configuration these trusted services must be configured to be called from

• The call from the non-trusted OS-Application to the trusted service is using a mechanism (e.g. trap/software interrupt) provided by the Operating System. The service is passed as an identifier that is used to determine, in the trusted envi-

• The Operating System offers services to check if a memory region is write/read/ execute accessible from an OS-Application. It also returns information if the

79 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ecute non-trusted OS-Applications in non-privileged mode.c*()*

Operating System module.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

<span id="page-78-1"></span>**7.7.4.3 Implementation Notes**

managed.

E\_OS\_PROTECTION\_EXCEPTION.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

non-privileged mode occurs before the handler executes.

<span id="page-78-2"></span>**7.7.5 Providing Trustedfunctions**

<span id="page-78-3"></span>**7.7.5.1 Background & Rationale**

typically achieved by these operations:

a non-trusted OS-Application.

ronment, if the service can be called.

memory region is part of the stack space.

OS-Applications.

<span id="page-78-0"></span>**7.7.4.2 Requirements**

The Operating System software specification does not provide support for *non-trusted*

**[SWS\_Os\_00451]** dThe Operating System module shall allow exporting services from

The Operating System module provides the service [CallTrustedFunction](#page-148-1) (see [\[SWS\\_Os\\_00097\]](#page-148-2)) to call a trusted function from a (trusted or non-trusted) OS-

**[SWS\_Os\_00100]** dIf [CallTrustedFunction](#page-148-1) is called and the called trusted function is not configured the Operating System module shall call the [ErrorHook](#page-20-25) with

The Operating System module provides the services [CheckISRMemoryAccess](#page-150-3) and [CheckTaskMemoryAccess](#page-150-2) (see [\[SWS\\_Os\\_00512\]](#page-150-4) and [\[SWS\\_Os\\_00513\]](#page-150-5)) for OS-Applications to check if a memory region is write/read/execute accessible from a Task/ Category 2 ISR and also return information if the memory region is part of the stack

The Operating System can detect protection errors based on statically configured information on what the constituent parts of an OS-Application can do at runtime. See

Unlike monitoring, protection facilities will trap the erroneous state at the point the error occurs, resulting in the shortest possible time between transition into an erroneous state and detection of the fault. The different kinds of protection errors are described in the glossary. If a protection error occurs before the Operating System module is started the behaviour is not defined. If a protection error happens during shutdown, e.g. in the application-specific shutdown hook, an endless loop between the shutdown

In the case of a protection error, the Operating System module calls a user provided [ProtectionHook](#page-198-1) for the notification of protection errors at runtime. The [Protec](#page-198-1)[tionHook](#page-198-1) runs in the context of the Operating System module and must therefore be

The Operating System module itself needs only to detect an error and provide the ability to act. The [ProtectionHook](#page-198-1) can select one out of four options the Operating

80 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*services*.

Application.

space.

section [7.7.](#page-63-0)

trusted code.

<span id="page-79-0"></span>**7.7.5.2 Requirements**

trusted OS-Applications.c*()*

E\_OS\_SERVICEID.c*()*

<span id="page-79-1"></span>**7.8 Protection Error Handling**

service and the protection hook may occur.

<span id="page-79-2"></span>**7.8.1 Background & Rationale**

System module provides, which will be performed after returning from the [Protec](#page-198-1)[tionHook](#page-198-1), depending on the return value of the [ProtectionHook](#page-198-1). The options are:

Requirements [\[SWS\\_Os\\_00243\]](#page-81-4) and [\[SWS\\_Os\\_00244\]](#page-81-5) define the order of the default reaction if no faulty Task/Category 2 ISR or OS-Application can be found, e.g. in the system specific hook routines. Also OS-Applications are only mandatory in Scalability Classes 3 and 4, therefore in other Scalability Classes OS-Applications need not be

Note that forcibly terminating interrupts is handled differently in "forcibly terminate the faulty ISR" and "forcibly terminate the OS-Application". If a faulty ISR is forcibly terminated, the current invocation of the ISR is terminated. A subsequent invocation is allowed. If the OS-Application is forcibly terminated, then the interrupt source is also

The meaning of "do nothing" (PRO\_IGNORE) means that the error reaction is ignored. The PRO\_IGNORE is only allowed in specific situations (currently: arrival rate errors). After the error is detected (e.g. as specified in [\[SWS\\_Os\\_00466\]](#page-70-8) or [\[SWS\\_Os\\_00467\]](#page-70-9)) the protection hook is called. If the hook returns with PRO\_IGNORE the OS does continue its normal operation. If a service call was the root cause of the violation (e.g. an [ActivateTask](#page-20-21)) and protection hook returns PRO\_IGNORE the service call shall continue its operation (e.g. to activate a Task) and return E\_OK (if successful and

Example 1: A Task calls [ActivateTask](#page-20-21)(B) and causes an arrival rate violation. The activation is not performed ([\[SWS\\_Os\\_00466\]](#page-70-8)) and protection hook is called. When returning PRO\_IGNORE the OS continues and the [ActivateTask](#page-20-21) service activates B

Example 2: A Task A calls [SetEvent](#page-20-22) for Task B (which currently waits for the event). The OS detects ([\[SWS\\_Os\\_00467\]](#page-70-9)) an arrival rate violation and performs a call of the protection hook. When the call returns with PRO\_IGNORE, the [SetEvent](#page-20-22) service continues and sets the event. Task B changes to READY state and a rescheduling

81 of 335 Document ID 34: AUTOSAR\_SWS\_OS

might happen. The [SetEvent](#page-20-22) service call will return E\_OK to Task A.

2. forcibly terminate the faulty Task/Category 2 ISR

• without restart of the OS-Application

• with restart of the OS-Application

4. shutdown the Operating System module.

disabled, preventing subsequent interrupts.

Notes regarding the return value PRO\_IGNORE

3. forcibly terminate all Tasks and ISRs in the faulty OS-Application

1. do nothing

defined.

possible).

and returns E\_OK.

**[SWS\_Os\_00211]** dThe Operating System module shall execute the [Protection-](#page-198-1)

<span id="page-81-3"></span>**[SWS\_Os\_00107]** dIf no [ProtectionHook](#page-198-1) is configured and a protection error oc-

<span id="page-81-2"></span>**[SWS\_Os\_00106]** dIf the [ProtectionHook](#page-198-1) returns PRO\_IGNORE and was called with E\_OS\_PROTECTION\_ARRIVAL the Operating System module shall return control to

**[SWS\_Os\_00553]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATETASKISR the Operating System module shall forcibly terminate the faulty Task/Category 2 ISR.c*()*

**[SWS\_Os\_00554]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATEAPPL the Oper-

<span id="page-81-6"></span>**[SWS\_Os\_00555]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATEAPPL\_RESTART the Operating System module shall forcibly terminate the faulty OS-Application and afterwards restart the OS-Application.c

**[SWS\_Os\_00556]** dIf the [ProtectionHook](#page-198-1) returns PRO\_SHUTDOWN the Operating

<span id="page-81-8"></span>**[SWS\_Os\_00506]** dIf the [ProtectionHook](#page-198-1) is called with E\_OS\_PROTECTION\_ARRIVAL the only valid return values are PRO\_IGNORE or

<span id="page-81-9"></span>**[SWS\_Os\_00475]** dIf the [ProtectionHook](#page-198-1) returns PRO\_IGNORE and the [Protec](#page-198-1)[tionHook](#page-198-1) was not called with E\_OS\_PROTECTION\_ARRIVAL then the Operating Sys-

<span id="page-81-4"></span>**[SWS\_Os\_00243]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATETASKISR and no Task or ISR can be associated with the error, the running OS-Application is forcibly terminated by the Operating System module. If even no OS-Application can be as-

<span id="page-81-5"></span>**[SWS\_Os\_00244]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATEAPPL or PRO\_TERMINATEAPPL\_RESTART and no OS-Application can be assigned, [Shut-](#page-20-13)

**[SWS\_Os\_00557]** dIf the [ProtectionHook](#page-198-1) returns PRO\_TERMINATEAPPL\_RESTART and no [OsRestartTask](#page-224-0) was configured for

<span id="page-81-1"></span>**[SWS\_Os\_00108]** dIf the Operating System module forcibly terminates a Task, [i](#page-20-17)t terminates the Task, releases all allocated OSEK resources and calls

<span id="page-81-7"></span><sup>2</sup>The reason for this case is that the Task which is supervised is not necessary active (and can not

82 of 335 Document ID 34: AUTOSAR\_SWS\_OS

be e.g. terminated) and it can be that the caller of the activation is the real problem.

. Returning other values will result in a call to [ShutdownOS](#page-20-13).c*()*

ating System module shall forcibly terminate the faulty OS-Application.c*()*

curs, the Operating System module shall call [ShutdownOS](#page-20-13).c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

[Hook](#page-198-1) with the same permissions as the Operating System module.c*()*

<span id="page-81-0"></span>**7.8.2 Requirements**

*[\(SRS\\_Os\\_11023\)](#page-36-4)*

PRO\_SHUTDOWN[2](#page-81-7)

the user application.c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

System module shall call the [ShutdownOS](#page-20-13).c*()*

tem module shall call [ShutdownOS](#page-20-13).c*()*

[downOS](#page-20-13) is called.c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

signed, [ShutdownOS](#page-20-13) is called.c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

the faulty OS-Application, [ShutdownOS](#page-20-13) is called.c*()*

[EnableAllInterrupts](#page-20-17)/ [ResumeOSInterrupts](#page-20-27) / [ResumeAllInterrupts](#page-20-19) if the Task called [DisableAllInterrupts](#page-20-16) / [SuspendOSInterrupts](#page-20-26) / [Sus](#page-20-18)[pendAllInterrupts](#page-20-18) before without the corresponding [EnableAllInterrupts](#page-20-17)/

<span id="page-82-2"></span>**[SWS\_Os\_00109]** dIf the Operating System module forcibly terminates an interrupt service routine, it clears the interrupt request, aborts the interrupt service routine (The interrupt source stays in the current state.) and releases all OSEK resources the interrupt service routine has allocated and calls [EnableAllInterrupts](#page-20-17) / [ResumeOSIn](#page-20-27)[terrupts](#page-20-27) / [ResumeAllInterrupts](#page-20-19) if the interrupt called [DisableAllInter](#page-20-16)[rupts](#page-20-16) / [SuspendOSInterrupts](#page-20-26) / [SuspendAllInterrupts](#page-20-18) before without the corresponding [EnableAllInterrupts](#page-20-17)/ [ResumeOSInterrupts](#page-20-27) / [ResumeAllInter-](#page-20-19)

<span id="page-82-3"></span>**[SWS\_Os\_00110]** dIf the Operating System module shall forcibly terminate an OS-

• disable interrupt sources of Category 2 ISRs belonging to the OS-Application

**[SWS\_Os\_00111]** dWhen the Operating System module restarts an OS-Application, it

This chapter specifies some extensions that allow to use an AUTOSAR system on Multi-Core micro-processors. It describes the main philosophy as well as additional extensions to the existing OS functionality regarding Multi-Core. The following chapter contains a specification of a new mechanism within the OS called IOC (Inter OS-Application Communicator) that supports the communication between OS-Applications

The existing AUTOSAR-OS is based on the OSEK/VDX Operating System which is widely used in the automotive industry. The AUTOSAR Multi-Core OS is derived from

83 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• forcibly terminate all Tasks/ISRs of the OS-Application AND

• cancel all alarms of the OS-Application AND

shall activate the configured [OsRestartTask](#page-224-0).c*()*

<span id="page-82-0"></span>**7.9 Operating System for Multi-Core**

located on the same or on different cores

<span id="page-82-1"></span>**7.9.1 Background & Rationale**

the existing AUTOSAR OS.

• stop ScheduleTables of the OS-Application AND

[ResumeOSInterrupts](#page-20-27) / [ResumeAllInterrupts](#page-20-19) call.c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

[rupts](#page-20-19) call.c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

Application, it: shall

c*[\(SRS\\_Os\\_11014\)](#page-36-5)*

The Multi-Core OS in AUTOSAR is not a virtual ECU concept, instead it shall be understood as an OS that shares the same configuration and most of the code but operates

To reduce the memory footprint all cores should use the same code base. Sometimes it can be beneficial to spend some more ROM/Flash, e.g. to use a local ROM, and

<span id="page-83-2"></span>**[SWS\_Os\_00567]** dThe generated part of the OS is derived from a single configuration that contains the relevant information for all cores. This implies, that IDs (e.g. TaskID, ResourceID, . . . ) are unique across cores. Every ID shall refer exactly to one entity independent from the core on which the entity is accessed. This applies also to objects

The priority of the Tasks drives the scheduling. Since multiple cores run truly parallel,

**Figure 7.15: Priorities are assigned to Tasks. The cores schedule independently from each other. The Tasks T2, T3 and T5 are executed in true parallelism. Tasks with the same priority on the same core will be executed in order of activation; Tasks with the same priority on different cores may not be executed in the order of activation, since the**

84 of 335 Document ID 34: AUTOSAR\_SWS\_OS

on different data structures for each core.

<span id="page-83-0"></span>**7.9.1.1 Requirements**

<span id="page-83-1"></span>**7.9.2 Scheduling**

"double" parts of the code to get faster ROM/Flash access.

that cannot be shared between cores.c*[\(SRS\\_Os\\_80008\)](#page-37-0)*

several Tasks can execute at the same time.

**cores schedule independent from each other.**

The OS can be entered on each core in parallel. This optimizes scalability towards multiple cores. The cores schedule independently. This implies that the schedule on

Tasks and ISRs cannot dynamically change cores by means of the scheduling algo-

<span id="page-84-3"></span>**[SWS\_Os\_00568]** dImplementations shall be able to independently execute a Task or

<span id="page-84-4"></span>**[SWS\_Os\_00569]** dThe scheduling strategy as defined in AUTOSAR OS shall apply for each individual core in a Multi-Core system, for the Tasks and ISR assigned to the

A locatable entity is an entity that has to be located entirely on one core. The assignment of LEs to cores is defined at configuration time ([OsApplicationCoreRef](#page-223-0)).

In this release of the AUTOSAR standard OS-Applications shall be the LEs. Because every Task has to run on some core, the usage of OS-Applications becomes obligatory in AUTOSAR R4.0 for Multi-Core systems. BSW modules are not allowed to ignore OS-Applications, even if they do not use any protection mechanisms. This is independent

As is stated in the AUTOSAR Specification of the Operating System, if OS-Applications are used, all Tasks, ISR etc. must belong to an OS-Application. This implies, that no

On single-core systems OS-Applications are available only for SC3 and SC4 because the mechanism is used to support memory protection and implies the usage of extended mode. In Multi-core systems OS-Applications are always available independent

<span id="page-84-5"></span>**[SWS\_Os\_00570]** dAll Tasks that are assigned to the same OS-Application shall exe-

<span id="page-84-6"></span><sup>3</sup>This also applies to Tasks with the same priority, bound to different cores. It also means that nonpreemptive Tasks cannot be preempted on the core they are running, but Tasks on other cores can run

85 of 335 Document ID 34: AUTOSAR\_SWS\_OS

AUTOSAR software exists outside of an OS-Application in Multi-Core systems.

of memory protection and on SC1 standard mode shall be possible.

cute on the same core.c*[\(SRS\\_Os\\_80003,](#page-37-2) [SRS\\_Os\\_80005\)](#page-37-3)*

one core does not consider the scheduling on the other cores[3](#page-84-6)

rithm.

<span id="page-84-0"></span>**7.9.2.1 Requirements**

core.c*[\(SRS\\_Os\\_80001,](#page-36-7) [SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-84-1"></span>**7.9.3 Locatable entities (LE)**

from the SC class.

<span id="page-84-2"></span>**7.9.3.1 Requirements**

in parallel.

one core may run in parallel with a high priority Task on another core.

an ISR on each started AUTOSAR OS core in parallel.c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

AUTOSAR CP R22-11

. A low priority Task on

<span id="page-85-1"></span>**[SWS\_Os\_00571]** dAll ISRs that are assigned to the same OS-Application shall exe-

<span id="page-85-3"></span>**[SWS\_Os\_00572]** dISR balancing (if supported by the HW) shall be switched off at

<span id="page-85-4"></span>**[SWS\_Os\_00764]** dThe OS module shall support OS-Applications in case of Multi-

<span id="page-85-2"></span>**[SWS\_Os\_00573]** dThe binding of OS-Applications to cores shall be configured within

A new configuration item: [OsApplicationCoreRef](#page-223-0) within the OS-Application container shall be used to define the core to which the OS-Application is bound. The OS generator will map the configuration parameter "CORE" to a certain core, so that all OS-Applications with the same configuration parameter reside on the same core.

The way cores are started depends heavily on the hardware. Typically the hardware only starts one core, referred as the master core, while the other cores (slaves) remain

In contrast to such a master-slave system other boot concepts with cores that start independently from each other are conceivable. However it is possible to emulate

The AUTOSAR Multi-Core OS specification requires a system with master-slave startup behavior, either supported directly by the hardware or emulated in software. The master core is defined to be the core that requires no software activation, whereas a

In Multi-Core configurations, each slave core that is used by AUTOSAR must be activated before [StartOS](#page-20-11) is entered on the core. Depending on the hardware, it may be possible to only activate a subset of the available cores from the master. The slave cores might activate additional cores before calling [StartOS](#page-20-11). All cores that belong to the AUTOSAR system have to be activated by the designated AUTOSAR API function.

If a core is activated it executes some HW and compiler specific operations, before the "main" function is called. In case the same "main" function is executed on each core,

86 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the cores have to be differentiated by their specific core Id within the function.

Additionally, the [StartOS](#page-20-11) function has to be called on all these cores.

**[SWS\_Os\_00763]** dIn an SC1 system standard mode shall be possible.c*()*

the OS-Application container.c*[\(SRS\\_Os\\_80003,](#page-37-2) [SRS\\_Os\\_80005\)](#page-37-3)*

cute on the same core.c*[\(SRS\\_Os\\_80003,](#page-37-2) [SRS\\_Os\\_80005\)](#page-37-3)*

boot time by the OS.c*[\(SRS\\_Os\\_80005,](#page-37-3) [SRS\\_Os\\_80006\)](#page-37-4)*

Core also for SC1 and SC2.c*()*

<span id="page-85-0"></span>**7.9.4 Multi-Core start-up concept**

in halt state until they are activated by the software.

master-slave behavior on such systems by software.

slave core requires activation by software.

Example:

<sup>2</sup> {

4

<sup>1</sup> void main ()

<sup>3</sup> StatusType rv;

<sup>5</sup> /\* ... \*/

<sup>11</sup> /\* ... \*/

<sup>17</sup> case OS\_CORE\_ID\_0: <sup>18</sup> /\* ... \*/

<sup>21</sup> StartOS(DONOTCARE);

<sup>26</sup> StartOS(DONOTCARE);

integrator to avoid such behavior.

<sup>15</sup> break;

<sup>22</sup> break;

<sup>24</sup> otherwise:

<sup>7</sup> switch (GetCoreID())

<sup>10</sup> case OS\_CORE\_ID\_MASTER:

<sup>13</sup> StartCore(OS\_CORE\_ID\_0, &rv); <sup>14</sup> StartOS(OSDEFAULTAPPMODE);

<sup>20</sup> StartCore(OS\_CORE\_ID\_1, &rv);

[StartOS](#page-20-11) synchronizes all cores twice. The first synchronization point is located before the [StartupHook](#page-20-12)s are executed, the second after the OS-Application specific [Star](#page-20-12)[tupHook](#page-20-12)s have finished and before the scheduler is started. The exact point where the second synchronization occurs depends on the implementation, but it shall be before the scheduling is started. This release of the AUTOSAR specification does not support timeouts during the synchronization phase. Cores that are activated with [StartCore](#page-169-8) but do not call [StartOS](#page-20-11) may cause the system to hang. It is in the responsibility of the

As shown in figure [7.16,](#page-87-10) the [StartupHook](#page-20-12) is called on every core right after the first synchronization. However, there is only one [StartupHook](#page-20-12) in the system. If, for example, core-individual functionality must be executed during [StartupHook](#page-20-12) the [GetCor](#page-168-6)[eID](#page-168-6) function can be used to discriminate the individual cores. After the global [Star](#page-20-12)[tupHook](#page-20-12) has finished each core performs the [StartupHook](#page-20-12)s of its OS-Applications . Since OS-Applications are bound to cores the OS-Application specific [StartupHook](#page-20-12)s are executed only on the core to which the corresponding OS-Application is bound.

87 of 335 Document ID 34: AUTOSAR\_SWS\_OS

6

12

16

19

23

25

27

<sup>28</sup> } <sup>29</sup> }

<sup>8</sup> { 9

<span id="page-87-10"></span>**Figure 7.16: This figure shows an example of an initialization process with 4 cores**

<span id="page-87-2"></span>**[SWS\_Os\_00574]** dThe master core shall be able to activate cores.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-87-3"></span>**[SWS\_Os\_00575]** dAny slave core shall be able to activate cores.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-87-4"></span>**[SWS\_Os\_00576]** dIt shall be allowed to use only a subset of the cores available on a

<span id="page-87-5"></span>**[SWS\_Os\_00577]** dThe cores shall boot in master-slave mode. If this is not supported by the hardware, it shall be that the cores boot in parallel and emulate the behavior of

<span id="page-87-6"></span>**[SWS\_Os\_00578]** dIn case of an emulation a slave core (CoreS), which is controlled by the AUTOSAR OS (AUTOSAR core), shall not enter the main function before another core has activated the slave core by means of [StartCore](#page-169-8)(CoreS).c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-87-1"></span>**[SWS\_Os\_00579]** dAll cores that belong to the AUTOSAR system shall be synchronized within the [StartOS](#page-20-11) function before the scheduling is started and after the global

<span id="page-87-7"></span>**[SWS\_Os\_00580]** dAll cores that belong to the AUTOSAR system shall be synchronized within the [StartOS](#page-20-11) before the global [StartupHook](#page-20-12) is called.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-87-8"></span>**[SWS\_Os\_00581]** dThe global [StartupHook](#page-20-12) shall be called on all cores immediately

<span id="page-87-9"></span>**[SWS\_Os\_00582]** dThe OS-Application-specific [StartupHook](#page-20-12)s shall be called after the global [StartupHook](#page-20-12) but only on the cores to which the OS-Application is bound.c

88 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-87-0"></span>**7.9.4.1 Requirements**

µC for the AUTOSAR system.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

[StartupHook](#page-20-12) is called.c*[\(SRS\\_Os\\_80001,](#page-36-7) [SRS\\_Os\\_80006\)](#page-37-4)*

after the first synchronization point.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

*[\(SRS\\_Os\\_80006,](#page-37-4) [SRS\\_Os\\_80008\)](#page-37-0)*

a master-slave system.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-88-0"></span>**7.9.5 Cores under control of the AUTOSAR OS**

the [OsOS](#page-244-1) section of the configuration.

<sup>1</sup> StartusType rv1, rv2;

<sup>5</sup> EnterPanicMode(); <sup>6</sup> StartOS(OSDEFAULTAPPMODE);

<span id="page-88-1"></span>**7.9.5.1 Requirements**

shall be configured offline.

API function [ShutdownOS](#page-20-13).

*[\(SRS\\_Os\\_80001,](#page-36-7) [SRS\\_Os\\_80011\)](#page-37-5)*

<span id="page-88-2"></span>**7.9.6 Multi-Core shutdown concept**

<span id="page-88-3"></span>**7.9.6.1 Synchronized shutdown concept**

<sup>2</sup> StartCore(OS\_CORE\_ID\_1, &rv1); <sup>3</sup> StartCore(OS\_CORE\_ID\_2, &rv2); <sup>4</sup> if (rv1 != E\_OK) || (rv2 != E\_OK)

AUTOSAR OS API service [StartCore](#page-169-8).

For example:

The AUTOSAR OS controls several cores as stated above. It need not control all cores of a µC, however. The maximum number of controlled cores shall be configured within

The AUTOSAR OS API provides a [StartCore](#page-169-8) function to start the cores under its control. The [StartCore](#page-169-8) function takes a scalar value parameter of type [CoreIdType](#page-144-4), specifying the core that shall be started. [StartCore](#page-169-8) can be called more than once on the master core and also on slave cores. Each core can only be started once, however.

The [StartOS](#page-20-11) function shall be called on all cores that have been activated by [Start-](#page-169-8)[Core](#page-169-8). It is not allowed to call [StartCore](#page-169-8) from a core that has already called [StartOS](#page-20-11).

Cores that belong to the AUTOSAR system shall be started by the designated

<span id="page-88-4"></span>**[SWS\_Os\_00583]** dThe number of cores that can be controlled by the AUTOSAR OS

A new configuration item ([OsNumberOfCores](#page-244-2)) within the [OsOS](#page-244-1) container is used to specify the maximum number of cores that are controlled by the AUTOSAR OS. If no value for [OsNumberOfCores](#page-244-2) has been specified the number of cores shall be one.c

AUTOSAR supports two shutdown concepts, the synchronized shutdown and the individual shutdown concept. While the synchronized shutdown is triggered by the new API function [ShutdownAllCores](#page-173-8), the individual shutdown is invoked by the existing

If a Task with the proper rights calls [ShutdownAllCores](#page-173-8), a signal is sent to all other cores to induce the shutdown procedure. Once the shutdown procedure has started

89 of 335 Document ID 34: AUTOSAR\_SWS\_OS

on a core, interrupts and Tasks are not further processed, and no scheduling will take place, therefore it makes no sense to activate any Task, however no error will be generated. It is in the responsibility of the application developer/system integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling [ShutdownAllCores](#page-173-8) (e.g. by means of the ECU state

During the shutdown procedure every core executes its OS-Application specific [Shut](#page-20-14)[downHook](#page-20-14) functions, followed by a synchronization point. After all cores have reached the synchronization point the global [ShutdownHook](#page-20-14) function is executed by all cores

**Figure 7.17: Example of a shutdown procedure**

<span id="page-89-1"></span>**[SWS\_Os\_00586]** dDuring the shutdown, the OS-Application specific [ShutdownHook](#page-20-14) shall be called on the core on which the corresponding OS-Application is bound.c

<span id="page-89-2"></span>**[SWS\_Os\_00587]** dBefore calling the global [ShutdownHook](#page-20-14), all cores shall be syn-

<span id="page-89-3"></span>**[SWS\_Os\_00588]** dThe global [ShutdownHook](#page-20-14) shall be called on all cores.c*[\(SRS\\_-](#page-37-6)*

If a Task calls [ShutdownOS](#page-20-13) the OS will be shut down on the core on which [Shut](#page-20-13)[downOS](#page-20-13) has been called. Every core shall be able to invoke [ShutdownOS](#page-20-13) . Similar to [StartOS](#page-20-11) this function will shutdown the individual core. To shutdown the whole ECU

Individual shutdown is not supported in AUTOSAR R4.x (AUTOSAR mode manage-

90 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[ShutdownOS](#page-20-13) has to be called on every core. The function will not return.

manager).

in parallel.

*[\(SRS\\_Os\\_80007\)](#page-37-6)*

ment will not use it).

*[Os\\_80007\)](#page-37-6)*

chronized.c*[\(SRS\\_Os\\_80007\)](#page-37-6)*

<span id="page-89-0"></span>**7.9.6.2 Individual shutdown concept**

<span id="page-90-0"></span>**7.9.6.3 Shutdown in case of fatal internal errors**

<span id="page-90-1"></span>**7.9.7 OS service functionality (overview)**

Multi-Core functionality.

CheckISRMemoryAccess Unchanged CheckObjectAccess Unchanged CheckObjectOwnership Unchanged CheckTASKMemoryAccess Unchanged ClearEvent Unchanged

GetActiveApplicationMode Unchanged

GetApplicationID Unchanged

GetEvent Unchanged

changed.

be shut down.c*()*

In multicore systems it can happen that a fatal internal OS error is detected only on

**[SWS\_Os\_00762]** dIn cases where the OS detects a fatal internal error all cores shall

Within this chapter we describe which existing single core AUTOSAR OS functionality has been extended. The following table gives an overview of all standard OS API

• **Extended**: The function that has been extended substantially to support special

• **Adapted**: the function required some minor changes but basically remains un-

functions. The column "Multi-Core support" contains one of the following values:

• **Unchanged**: the behavior of the function has not changed.

• **New**: the function is a new AUTOSAR OS API-function.

ActivateTask Extended Cross core use shall be supported. AllowAccess Unchanged Works only on the same core.

CallTrustedFunction Adapted Function must be bound to the same core. CancelAlarm Extended Cross core use shall be supported. ChainTask Extended Cross core use shall be supported.

ControlIdle Unchanged Is allowed to be called from any core. DisableAllInterrupts Unchanged Works only on the same core. EnableAllInterrupts Unchanged Works only on the same core.

GetAlarm Extended Cross core use shall be supported. GetAlarmBase Extended Cross core use shall be supported.

GetApplicationState Extended Cross core use shall be supported.

5

91 of 335 Document ID 34: AUTOSAR\_SWS\_OS

GetCoreID New ID of the current core. GetCounterValue Adapted Cross core is not allowed. GetElapsedValue Adapted Cross core is not allowed.

Service Multi-Core support Annotation

one core. In such cases a local shutdown of that core does not make sense.

4

GetNumberOfActivatedCores New Number of cores running the AUTOSAR OS.

Service Multi-Core support Annotation

GetResource Adapted Nestable with spinlocks.

GetSpinlock New Occupy a spinlock.

GetScheduleTableStatus Extended Cross core use shall be supported.

GetTaskID Unchanged Works only on the same core. GetTaskState Extended Cross core use shall be supported.

IncrementCounter Adapted Cross core is not allowed.

ReleaseResource Adapted Nestable with spinlocks. ReleaseSpinlock New Release a spinlock.

ShutdownAllCores New Synchronized shutdown. ShutdownOS Extended Support for MC systems StartCore New Start additional core StartOS Extended Support for MC systems

StartScheduleTableAbs Extended Cross core use shall be supported. StartScheduleTableRel Extended Cross core use shall be supported.

StopScheduleTable Extended Cross core use shall be supported. SuspendAllInterrupts Unchanged Works only on the same core SuspendOSInterrupts Unchanged Works only on the same core

TerminateTask Adapted Check for unreleased spinlocks TryToGetSpinlock New Try to occupy a spinlock WaitEvent Adapted Check for unreleased spinlocks

ISR

Ok Ok

TerminateApplication Extended Check for unreleased spinlocks. Cross core use shall be

**Table 7.2: Gives an overview of changes to the OS Service Calles**

Cat2 ISR

supported.

Error Hook

[GetCoreID](#page-168-6) Ok Ok Ok Ok Ok Ok Ok Ok Ok Ok

5

92 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Pre Task Hook

Post Task Hook

Startup Hook

Shutdown Hook Alarm Callback

[Pro](#page-198-1)[tec](#page-198-1)[tion-](#page-198-1)[Hook](#page-198-1)

ResumeAllInterrupts Unchanged Works only on the same core. ResumeOSInterrupts Unchanged Works only on the same core. Schedule Adapted Check for unreleased spinlocks SetAbsAlarm Extended Cross core use shall be supported SetEvent Extended Cross core use shall be supported. SetRelAlarm Extended Cross core use shall be supported

GetISRID Unchanged

NextScheduleTable Unchanged

SetScheduleTableAsync Unchanged

StartScheduleTableSynchron Unchanged

SyncScheduleTable Unchanged

Service Task Cat1

[GetSpinlock](#page-169-9) Ok Ok

[GetNumberOfActivated-](#page-168-7)

[Cores](#page-168-7)

[StartCore](#page-169-8)

4

**Table 7.3: Allowed Calling Context for OS Service Calls**

<span id="page-92-3"></span>**[SWS\_Os\_00589]** dAll functions that are not allowed to operate cross core shall return E\_OS\_CORE in extended status if called with parameters that require a cross core

[GetTaskID](#page-20-31) can be called both from Task and Category 2 ISR level. When called from an interrupt routine, on Single-Core systems, [GetTaskID](#page-20-31) returns either the interrupted

Note: All types of interrupts can only be disabled on the local core. This implies that the interrupt flags on other cores remain in their current state. Scheduling continues

<span id="page-92-4"></span>**[SWS\_Os\_00590]** dThe OS service [DisableAllInterrupts](#page-20-16) shall only affect the

<span id="page-92-5"></span>**[SWS\_Os\_00591]** dThe OS service [EnableAllInterrupts](#page-20-17) shall only affect the

<span id="page-92-6"></span>**[SWS\_Os\_00592]** dThe OS service [SuspendAllInterrupts](#page-20-18) shall only affect the

<span id="page-92-7"></span>**[SWS\_Os\_00593]** dThe OS service [ResumeAllInterrupts](#page-20-19) shall only affect the

<span id="page-92-8"></span>**[SWS\_Os\_00594]** dThe OS service [SuspendOSInterrupts](#page-20-26) shall only affect the

93 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[ReleaseSpinlock](#page-171-8) Ok Ok [TryToGetSpinlock](#page-172-8) Ok Ok

operation.c*[\(SRS\\_Os\\_80013,](#page-37-1) [SRS\\_BSW\\_00459\)](#page-33-0)*

Ok Ok

[ShutdownAllCores](#page-173-8) Ok Ok Ok Ok

Task or indicates that no Task is running. On Multi-Core systems it

on the other cores. Running ISRs on other cores continue executing.

• indicates that no Task is running on the core or,

• returns the ID of the interrupted Task on the core.

[GetNumberOfActivated-](#page-168-7)

<span id="page-92-0"></span>**7.9.8 GetTaskID**

<span id="page-92-1"></span>**7.9.9 Interrupt disabling**

<span id="page-92-2"></span>**7.9.9.1 Requirements**

core on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

core on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

core on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

core on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

core on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

[Cores](#page-168-7)

<span id="page-93-6"></span>**[SWS\_Os\_00595]** dThe OS service [ResumeOSInterrupts](#page-20-27) shall only affect the core

Task activation shall be extended to work across cores. This document will not specify any implementation details. This functions timing behavior can be slower when working across cores. If a Task has to be activated on another core, a scheduling decision is

<span id="page-93-4"></span>**[SWS\_Os\_00596]** dIt shall be possible to activate a Task that is part of an OS-Application located on another core, as long as the assigned access rights allow it.c

<span id="page-93-7"></span>**[SWS\_Os\_00598]** dThe call of [ActivateTask](#page-20-21) across cores shall behave synchronously, i.e. a call returns after the Task has been activated or an error has been detected. It shall not be possible to continue execution on the calling core before

<span id="page-93-8"></span>**[SWS\_Os\_00599]** dIn case of an error when calling [ActivateTask](#page-20-21) across cores, the error handler shall be called on the core on which [ActivateTask](#page-20-21) was originally

<span id="page-93-9"></span>**[SWS\_Os\_00816]** dThe operating system shall provide an asynchronous version of [ActivateTask](#page-20-21) which does not return errors to the caller, but only calls the (global) error hook (if configured). The function name shall be [ActivateTaskAsyn](#page-182-5).c*[\(SRS\\_-](#page-37-7)*

Task chaining shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If a Task has to be activated on another core, a scheduling decision is necessary on that core. If the core has not been activated, an error is generated.

<span id="page-93-5"></span>**[SWS\_Os\_00600]** dIt shall be possible to chain a Task that is part of an OS-Application located on another core, as long as the assigned access rights allow it.c*[\(SRS\\_Os\\_-](#page-36-7)*

94 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[ActivateTask](#page-20-21) is accomplished on the remote core.c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

necessary on that core. If the core has not been started an error is generated.

on which it is called.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-93-0"></span>**7.9.10 Task activation**

<span id="page-93-1"></span>**7.9.10.1 Requirements**

called.c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

<span id="page-93-2"></span>**7.9.11 Task Chaining**

<span id="page-93-3"></span>**7.9.11.1 Requirements**

*[80001,](#page-36-7) [SRS\\_Os\\_80015\)](#page-37-7)*

*[Os\\_80015\)](#page-37-7)*

*[\(SRS\\_Os\\_80001,](#page-36-7) [SRS\\_Os\\_80015\)](#page-37-7)*

[SetEvent](#page-20-22) shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working

<span id="page-94-4"></span>**[SWS\_Os\_00602]** dIt shall be possible to set an Event that is part of an OS-Application located on another core, as long as the assigned access rights allow it.c

<span id="page-94-5"></span>**[SWS\_Os\_00604]** dThe call of [SetEvent](#page-20-22) across cores shall behave synchronously, i.e. a call returns after the Event has been set or an error has been detected. It shall not be possible to continue execution on the calling core before [SetEvent](#page-20-22) is

<span id="page-94-6"></span>**[SWS\_Os\_00605]** dIn case of an error when calling [SetEvent](#page-20-22) across cores, the error handler shall be called on the core on which [SetEvent](#page-20-22) was originally called.c*[\(SRS\\_-](#page-37-8)*

<span id="page-94-7"></span>**[SWS\_Os\_00817]** dThe operating system shall provide an asynchronous version of [SetEvent](#page-20-22) which does not return errors to the caller, but only calls the (global) error hook (if configured). The function name shall be [SetEventAsyn](#page-182-6).c*[\(SRS\\_Os\\_80016\)](#page-37-8)*

The mechanism by which additional cores can be activated as described in section

It is necessary to extend the functionality of [StartOS](#page-20-11). This is because [StartOS](#page-20-11) is

Operating System through the call parameter of StartOS(AppMode).The application mode defines which of the configured (startup) objects (Tasks, Alarms, Sched-

On a Multi-Core system all cores shall run in the same application mode. If [StartOS](#page-20-11) is called with the Appmode DONOTCARE, the AppMode of the other cores is used. At

<span id="page-94-8"></span><sup>4</sup>This is the application mode of the Operating System and shall not be confused by other application

95 of 335 Document ID 34: AUTOSAR\_SWS\_OS

called once on each core. The user provides the so called application mode [4](#page-94-8)

least one core has to define an AppMode other than DONOTCARE.

across cores. If the core has not been activated, an error is generated.

accomplished on the remote core.c*[\(SRS\\_Os\\_80016\)](#page-37-8)*

<span id="page-94-2"></span>**7.9.13 Activating additional cores**

uleTables) the OS automatically starts.

modes defined in the AUTOSAR mode management.

<span id="page-94-3"></span>**7.9.14 Start of the OS**

<span id="page-94-0"></span>**7.9.12 Event setting**

<span id="page-94-1"></span>**7.9.12.1 Requirements**

*[\(SRS\\_Os\\_80016\)](#page-37-8)*

*[Os\\_80016\)](#page-37-8)*

[7.9.5](#page-88-0)

AUTOSAR CP R22-11

to the

If the application mode is the same on all cores, [StartOS](#page-20-11) will proceed its task. More

<span id="page-95-3"></span>**[SWS\_Os\_00606]** dThe AUTOSAR specification does not support the activation of AUTOSAR cores after calling [StartOS](#page-20-11) on that core. If [StartCore](#page-169-8) is called after [StartOS](#page-20-11) it shall return with E\_OS\_ACCESS in extended status.c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

<span id="page-95-4"></span>**[SWS\_Os\_00607]** d[StartOS](#page-20-11) shall start the OS on the core on which it is called.c

<span id="page-95-5"></span>**[SWS\_Os\_00608]** dIf more than one core calls [StartOS](#page-20-11) with an AppMode other than DONOTCARE, the AppModes shall be the same. [StartOS](#page-20-11) shall check this at the first synchronization point. In case of violation, [StartOS](#page-20-11) shall not start the scheduling, shall not call any [StartupHook](#page-20-12)s, and shall enter an endless loop on every core.c

<span id="page-95-6"></span>**[SWS\_Os\_00609]** dIf [StartOS](#page-20-11) is called with the AppMode DONOTCARE the application mode of the other core(s) (differing from DONOTCARE) shall be used.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-95-7"></span>**[SWS\_Os\_00610]** dAt least one core shall define an AppMode other than DONOT-

<span id="page-95-8"></span>**[SWS\_Os\_00611]** dIf the IOC is configured, [StartOS](#page-20-11) shall initialize the data structures

<span id="page-95-9"></span>**[SWS\_Os\_00830] DRAFT** dIf the IOC is configured and the OS Generator is invoked in "Default mode", [StartOS](#page-20-11) shall invoke the [IocInit](#page-184-3) (See [\[SWS\\_Os\\_00835\]](#page-110-3)) to ini-

The termination of Tasks requires an additional check: It is not allowed to terminate a Task while a spinlock is occupied. If [TerminateTask](#page-20-20) / [ChainTask](#page-20-24) is called with an

If [TerminateTask](#page-20-20) (or [ChainTask](#page-20-24)) is called while the calling Task holds a spinlock,

<span id="page-95-10"></span>**[SWS\_Os\_00612]** dIn extended status [TerminateTask](#page-20-20) / [ChainTask](#page-20-24) shall return with an error (E\_OS\_SPINLOCK), which can be evaluated in the application.c*[\(SRS\\_-](#page-38-1)*

96 of 335 Document ID 34: AUTOSAR\_SWS\_OS

details can be found in chapter [7.9.4.](#page-85-0)

*[\(SRS\\_Os\\_80006,](#page-37-4) [SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-95-0"></span>**7.9.14.1 Requirements**

*[\(SRS\\_Os\\_80006\)](#page-37-4)*

CARE.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

of the IOC.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-95-1"></span>**7.9.15 Task termination**

<span id="page-95-2"></span>**7.9.15.1 Requirements**

*[Os\\_80021\)](#page-38-1)*

occupied spinlock an error is returned.

the behavior is undefined in standard status.

tialize the data structures of the IOC.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-96-5"></span>**[SWS\_Os\_00613]** dSpinlocks occupied by Tasks that are terminated in response to a protection hook shall be automatically released. This applies also to the case in which

Similar to Tasks an OS-Application cannot be terminated while any of its Tasks occupy a spinlock. In such cases, the lock is automatically released. To avoid an avalanche of

It might be possible that [TerminateApplication](#page-164-3)(A) is called in parallel from different cores. The implementation has to support such a call pattern by executing the first arriving call of [TerminateApplication](#page-164-3)(A)and ignoring any subsequent calls until

<span id="page-96-6"></span>**[SWS\_Os\_00614]** d[TerminateApplication](#page-164-3) shall check if any of the Tasks in the OS-Application have occupied a spinlock. If so, the spinlocks shall be released.c

<span id="page-96-7"></span>**[SWS\_Os\_00615]** dIf [TerminateApplication](#page-164-3)(A) is called in parallel from different cores, the [OsApplication](#page-220-1) A is terminated by the first call, any subsequent calls will return with E\_OK in standard and extended status without doing anything, until the

Every core shall be able to invoke shutdown by using the [ShutdownOS](#page-20-13) function. By

If the user wants to shutdown all cores (more or less in parallel) [ShutdownAllCores](#page-173-8)

The OS service [ShutdownOS](#page-20-13) is not used by the AUTOSAR mode management in AUTOSAR R4.0. The function is offered for users that run the OS on cores without

<span id="page-96-4"></span>**[SWS\_Os\_00616]** d[ShutdownOS](#page-20-13) shall be callable from each core running an

97 of 335 Document ID 34: AUTOSAR\_SWS\_OS

calling [ShutdownOS](#page-20-13) only the calling core will enter the shutdown procedure.

shall be used. [ShutdownOS](#page-20-13) and [ShutdownAllCores](#page-173-8) will not return.

an OS-Application is terminated.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

error handling, no calls to the [ErrorHook](#page-20-25) are made.

<span id="page-96-0"></span>**7.9.16 Termination of OS-Applications**

termination is completed.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

the termination is completed.

<span id="page-96-1"></span>**7.9.16.1 Requirements**

<span id="page-96-2"></span>**7.9.17 Shutdown of the OS**

RTE and without mode management.

AUTOSAR OS.c*[\(SRS\\_Os\\_80001,](#page-36-7) [SRS\\_Os\\_80007\)](#page-37-6)*

<span id="page-96-3"></span>**7.9.17.1 Requirements**

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-97-3"></span>**[SWS\_Os\_00617]** d[ShutdownOS](#page-20-13) shall shutdown the core on which it was called.c

<span id="page-97-5"></span>**[SWS\_Os\_00618]** dThe OS shall not start Tasks of an OS-Application once the shut-

<span id="page-97-6"></span>**[SWS\_Os\_00619]** dThe AUTOSAR OS function [ShutdownOS](#page-20-13) shall be callable in par-

<span id="page-97-7"></span>**[SWS\_Os\_00620]** d[ShutdownOS](#page-20-13) shall release all spinlocks which are occupied by the

<span id="page-97-4"></span>**[SWS\_Os\_00621]** d[ShutdownAllCores](#page-173-8) shall be callable from each core running an

The Event waiting mechanism must be adapted to the new Multi-Core spinlock func-

A Task might be de-scheduled when calling [WaitEvent](#page-20-6), in which case it would not be able to release the spinlock. [WaitEvent](#page-20-6) must therefore check if the calling Task holds a spinlock. As with Resources, spinlocks cannot be occupied by Tasks in wait

<span id="page-97-8"></span>**[SWS\_Os\_00622]** dThe AUTOSAR Operating System [WaitEvent](#page-20-6) API service shall check if it has been called while the calling Task has occupied a spinlock. In extended status an error E\_OS\_SPINLOCK shall be returned and the Task shall not enter the

Functions can be declared as trusted as part of an OS-Application. They can then only be executed through the [CallTrustedFunction](#page-148-1) API function. Assuming that the access rights are configured accordingly, a Task from OS-Application A can call a

On a Multi-Core system, these trusted function calls from one OS-Application to an-

98 of 335 Document ID 34: AUTOSAR\_SWS\_OS

down procedure has been entered on a particular core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

*[\(SRS\\_Os\\_80007\)](#page-37-6)*

allel on multiple cores.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

calling core.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-97-0"></span>**7.9.18 Waiting for Events**

<span id="page-97-1"></span>**7.9.18.1 Requirements**

wait state.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-97-2"></span>**7.9.19 Calling trusted functions**

trusted function from OS-Application B.

other are limited to the same core.

tionality:

state.

AUTOSAR OS.c*[\(SRS\\_Os\\_80007\)](#page-37-6)*

<span id="page-98-4"></span>**[SWS\_Os\_00623]** dThe OS API function [CallTrustedFunction](#page-148-1) shall return E\_OS\_ACCESS in extended status if the target trusted function is part of an OS-

The [Schedule](#page-20-32) API service must be adapted to the new Multi-Core spinlock function-

<span id="page-98-5"></span>**[SWS\_Os\_00624]** dThe AUTOSAR Operating System [Schedule](#page-20-32) API service shall check if it has been called while the calling Task has occupied a spinlock. In extended status an error E\_OS\_SPINLOCK shall be returned and the scheduler shall not

The [GetResource](#page-20-28) function allows mutual exclusion between Tasks on the same core. The OS generator shall check offline that the Tasks are not on different cores.(see

The priority ceiling protocol (used by [GetResource](#page-20-28)) temporarily changes the priority of a Task. Such an approach fails on Multi-Core systems as the priorities are local to each core. Therefore the ceiling protocol is not sufficient to protect a critical section

<span id="page-98-6"></span>**[SWS\_Os\_00801]** dIf Spinlocks and Resources are locked by a Task/ISR they have to be unlocked in strict LIFO order. [ReleaseResource](#page-20-23) shall return E\_OS\_NOFUNC if the unlock order is violated. No other functionality shall be performed.c*[\(SRS\\_Os\\_-](#page-38-1)*

**[SWS\_Os\_00851]** dIf [OsUseResScheduler](#page-246-0) is TRUE, the OS generation tool shall

**[SWS\_Os\_00852]** dIt shall be possible for tasks running on different cores to occupy

**[SWS\_Os\_00853]** dThe ceiling priority of each instance of RES\_SCHEDULER shall prevent the execution of any other task on the core on which it is occupied but shall have

99 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[7.9.29\)](#page-107-0) and the [GetResource](#page-20-28) function will check this requirement online.

create a virtual instance of RES\_SCHEDULER for each configured core.c*()*

their own instance of RES\_SCHEDULER at the same time.c*()*

no effect on the scheduling on any other core.c*()*

A Task shall not actively force a de-scheduling while it occupies spinlocks.

<span id="page-98-0"></span>**7.9.19.1 Requirements**

<span id="page-98-1"></span>**7.9.20 Invoking reschedule**

<span id="page-98-2"></span>**7.9.20.1 Requirements**

be called.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-98-3"></span>**7.9.21 Resource handling**

against access from different cores.

*[80021\)](#page-38-1)*

Application on another core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

ality in the same manner as [WaitEvent](#page-20-6).

**[SWS\_Os\_00854]** dIf [OsUseResScheduler](#page-246-0) is FALSE AND the configuration contains a resource called RES\_SCHEDULER, the configured resource shall behave the same as

**[SWS\_Os\_00855]** dIt shall be possible to configure a LINKED resource that links to RES\_SCHEDULER. In a multi-core configuration with [OsUseResScheduler](#page-246-0)=TRUE, the linkage shall be to the instance of RES\_SCHEDULER on the core to which the

Every HW assigns a unique physical Id to a core. The physical core Id is the only way to distinguish between cores. The physical core Ids of a µC are not necessarily

The SW requires a mechanism to identify a core, e.g. to use core specific variables. Because the physical core Id usually cannot be used as a direct array index for core specific variables, a logical CoreID is necessary to map physical core Ids to array indexes. In the SW it is not necessary to know the physical core Id, the logical CoreID

The mapping of OS-Applications and other SW objects to cores is specified in the configuration files. All such mappings shall be HW independent and therefore shall not

The function [GetCoreID](#page-168-6) internally maps the physical core Id to the logical CoreID. The mapping is implementation specific. [GetCoreID](#page-168-6) can be either a C function or a

<span id="page-99-5"></span>**[SWS\_Os\_00625]** dThe AUTOSAR Operating System API function [GetCoreID](#page-168-6) shall

<span id="page-99-3"></span>**[SWS\_Os\_00627]** dAn implementation shall define a set of constants OS\_CORE\_ID\_ <No> of the type [CoreIdType](#page-144-4) with <No> a value from 0 to [OsNumberOfCores](#page-244-2)-1.c

<span id="page-99-4"></span>**[SWS\_Os\_00628]** dAn implementation shall offer a constant OS\_CORE\_ID\_MASTER of

A Counter is represented by a counter value, measured in "ticks", and some counter

100 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the type [CoreIdType](#page-144-4) that refers to the master core.c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

any other configured resource.c*()*

LINKED resource is assigned.c*()*

consecutive and do not necessarily start with zero.

be based on the physical core Id but on the logical CoreID.

be callable before [StartOS](#page-20-11).c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-99-2"></span>**7.9.23 Counters, background & rationale**

<span id="page-99-0"></span>**7.9.22 The CoreID**

is sufficient.

macro.

<span id="page-99-1"></span>**7.9.22.1 Requirements**

*[\(SRS\\_Os\\_80001\)](#page-36-7)*

specific constants.

Similarly to Single-Core situation, each operating system (on each core) offers at least one Counter that is derived from a timer. Therefore, it is possible to define several Counters which belong to different OS-Applications and either resides on the same

**Figure 7.18: Examples of allowed configurations for Counters, Alarms, Schedule-tables**

The AUTOSAR OS can only increment Counters on the core on which it resides. A Counter which is assigned to an OS-Application X cannot be incremented by an

<span id="page-100-2"></span>**[SWS\_Os\_00629]** dA Counter belonging to an OS-Application shall be incremented by the core on which the OS-Application resides. The Counter shall not be incre-

<span id="page-100-3"></span>**[SWS\_Os\_00630]** dIt shall not be allowed to drive a ScheduleTable from a

<span id="page-100-4"></span>**[SWS\_Os\_00631]** dIt shall not be allowed to drive an Alarm from a Counter, which

101 of 335 Document ID 34: AUTOSAR\_SWS\_OS

or different cores.

**and ISRs**

<span id="page-100-1"></span>**7.9.24.1 Requirements**

<span id="page-100-0"></span>**7.9.24 Multi-Core restrictions on Counters**

mented by other cores.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

is assigned to a different core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

OS-Application Y if X and Y are assigned to different cores.

Counter, which is assigned to a different core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

There are two different reasons for these restrictions:

sion becomes necessary.

**tables and Call-backs**

<span id="page-101-0"></span>**7.9.25 Synchronization of Counters**

• Race conditions can occur when cross-core modification of Counter is allowed

• The core which is incrementing the Counter has to check if Alarms which are based on the Counter have expired. Handling of expired Alarms is more complex when different cores manipulate the same Alarms, because mutual exclu-

**Figure 7.19: Example of disallowed configurations for Counters, Alarms, Schedule-**

Counters are used to drive Alarms and ScheduleTables. To synchronize Alarms and ScheduleTables that reside on different cores, the corresponding Counters have to be synchronized. For example, if the hardware supports this, it is possible

102 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(one core waits for a Counter to be modified by another core).

that corresponding free running hardware counters on different cores use the same timer (same counter value maintained by the peripheral) and therefor provide the same timebase on different cores. Software Counters can then get advanced by alarms attached to these core local corresponding hardware counters, e.g. to drive synchronized ScheduleTables on different cores. The quality of the synchronicity depends on the

The Alarm mechanism of the AUTOSAR Operating System provides services to activate Tasks, set Events, increment Counters, or call an Alarm call-back ([OsAlarm-](#page-219-2)

As stated above, Alarms can only be bound to a Counter which resides on the same core. Tasks can be activated and Events can be set with an Alarm action regardless of the core to which the Task is bound. The access rights defined by OS-Applications have to be respected, however. Additionally it shall be allowed to manipulate Alarms when they are bound to other cores. The API-services [SetRelAlarm](#page-20-15), [SetAbsAlarm](#page-20-33), and [CancelAlarm](#page-20-34) can be used to manipulate parameters of Alarms on other cores.

<span id="page-102-7"></span>**[SWS\_Os\_00632]** dIf an Alarm expires, it shall be allowed to activate a Task on a

<span id="page-102-8"></span>**[SWS\_Os\_00633]** dIf an Alarm expires, it shall be allowed to set an Event on a

<span id="page-102-9"></span>**[SWS\_Os\_00634]** dThe AUTOSAR Operating System shall process an Alarm on the

<span id="page-102-2"></span>**[SWS\_Os\_00635]** dAlarm callbacks shall be executed on the core to which the Alarm is bound. This is only applicable to SC1 systems, because otherwise Alarm Callback

<span id="page-102-3"></span>**[SWS\_Os\_00636]** d[SetRelAlarm](#page-20-15) shall also work on an Alarm that is bound to an-

<span id="page-102-4"></span>**[SWS\_Os\_00637]** d[SetAbsAlarm](#page-20-33) shall also work on an Alarm that is bound to an-

<span id="page-102-5"></span>**[SWS\_Os\_00638]** d[CancelAlarm](#page-20-34) shall also work on an Alarm that is bound to an-

<span id="page-102-6"></span>**[SWS\_Os\_00639]** d[GetAlarmBase](#page-20-35) shall also work on an Alarm that is bound to

103 of 335 Document ID 34: AUTOSAR\_SWS\_OS

core on which its corresponding OS-Application resides.c*[\(SRS\\_Os\\_80018\)](#page-38-2)*

are not allowed ([\[SWS\\_Os\\_00242\]](#page-41-2)).c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

hardware architecture and on the system configuration. .

<span id="page-102-0"></span>**7.9.26 Alarms**

[CallbackName](#page-219-2)).

<span id="page-102-1"></span>**7.9.26.1 Requirements**

different core.c*[\(SRS\\_Os\\_80018\)](#page-38-2)*

different core.c*[\(SRS\\_Os\\_80018\)](#page-38-2)*

other core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

other core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

other core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

another core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-103-3"></span>**[SWS\_Os\_00640]** d[GetAlarm](#page-20-36) shall also work on an Alarm that is bound to another

Similarly to Alarms, ScheduleTables can be used to activate Tasks and set Events. As with Alarms, a ScheduleTable can only be bound to a Counter which

To simplify system startup, it should be possible to start ScheduleTables on other cores. The system designer is responsible for the correct handling of Sched-

<span id="page-103-8"></span>**[SWS\_Os\_00641]** dA ScheduleTable shall be able to activate a Task bound on a core other than the one upon which the ScheduleTables resides.c*[\(SRS\\_Os\\_80018\)](#page-38-2)*

<span id="page-103-9"></span>**[SWS\_Os\_00642]** dA ScheduleTable shall be able to set an Event on a core other

<span id="page-103-4"></span>**[SWS\_Os\_00643]** dThe AUTOSAR Operating System shall process a ScheduleTable on the core on which its corresponding OS-Application resides.c*[\(SRS\\_-](#page-37-1)*

<span id="page-103-10"></span>**[SWS\_Os\_00644]** dThe API call [StartScheduleTableAbs](#page-154-1) shall be able to start ScheduleTables of OS-Applications residing on other cores.c*[\(SRS\\_Os\\_80018\)](#page-38-2)*

<span id="page-103-5"></span>**[SWS\_Os\_00645]** dThe API call [StartScheduleTableRel](#page-153-1) shall be able to start ScheduleTables of OS-Applications residing on other cores.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-103-6"></span>**[SWS\_Os\_00646]** dThe API call [StopScheduleTable](#page-155-1) shall be able to stop Sched-

<span id="page-103-7"></span>**[SWS\_Os\_00647]** dThe API service [GetScheduleTableStatus](#page-161-2) shall be able to get the status of a ScheduleTable that is part of an OS-Application residing on a different

With the Multi-Core concept, a new mechanism is needed to support mutual exclusion for Tasks on different cores. This new mechanism shall not be used between Tasks on the same core because it makes no sense. In such cases the AUTOSAR Operating

104 of 335 Document ID 34: AUTOSAR\_SWS\_OS

than the one upon which the ScheduleTables residesc*[\(SRS\\_Os\\_80018\)](#page-38-2)*

uleTables of OS-Applications residing on other cores.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

uleTables. For example, ScheduleTables can be controlled from one core.

core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

<span id="page-103-0"></span>**7.9.27 ScheduleTables**

resides on the same core.

<span id="page-103-1"></span>**7.9.27.1 Requirements**

core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

System returns an error.

<span id="page-103-2"></span>**7.9.28 The spinlock mechanism**

*[Os\\_80013\)](#page-37-1)*

A *SpinlockType*, which is similar to OSEK's [ResourceType](#page-20-37), shall be used. Spinlocks

A spinlock is a busy waiting mechanism that polls a (lock) variable until it becomes available. Typically, this requires an atomic *test and set* functionality, the details of

Once a lock variable is occupied by a Task/Category 2 ISR, other Tasks/Category 2 ISRs on other cores shall be unable to occupy the lock variable. The spinlock mechanism will not de-schedule these other Tasks while they poll the lock variable. However it might happen that a Task/ISR with a higher priority becomes ready while the lock variable is being polled. In such cases the spinning Task will be interfered. This is

<span id="page-104-0"></span>**Figure 7.20: A deadlock situation caused by interference, the high priority Task spins indefinitely because the low priority Task has occupied the spinlock. In such cases the**

A user can protect a Task against such a situation by, for example, rapping the spinlock with [SuspendAllInterrupts](#page-20-18), so that it cannot be interfered by other Tasks. The

A second deadlock situation can be created by nested spinlocks calls, as illustrated in

105 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OS can do this automatically for the caller - see [OsSpinlockLockMethod](#page-259-1).

are configured offline.

illustrated in figure [7.20.](#page-104-0)

figure [7.21.](#page-105-0)

which are implementation specific.

**second [GetSpinlock](#page-169-9) call will return with an error.**

<span id="page-105-0"></span>**Figure 7.21: This figure shows a typical deadlock caused by two spinlocks taken in**

To avoid deadlocks it is not allowed to nest different spinlocks. Optionally if spinlocks shall be nested, a unique order has to be defined. Spinlocks can only be taken in this order whereas it is allowed to skip individual spinlocks. Cycles are not allowed within

<span id="page-105-1"></span>**Figure 7.22: Usage of spinlocks**

This figure [7.22](#page-105-1) shows an example in which two Tasks have access to a set of spinlocks S1 – S6. It is allowed to occupy the spinlocks in the predefined order and it is allowed to skip spinlocks. If multiple spinlocks are occupied at the same time, locking

The spinlock mechanism is not deadlock free by itself. The order in which spinlocks from Tasks/ISRs are requested has to be mentioned in the configuration description.

Note: AUTOSAR does not prescribe which algorithms are used to implement spinlocks. Since users may want to analyze the timing behavior (e.g. lock times) an implementa-

106 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**different order by Tasks on two different cores**

the defined order. This is illustrated in figure [7.22.](#page-105-1)

and unlocking has to occur in strict LIFO order

tion shall document the real behavior.

If a Task occupies a spinlock, scheduling shall be restricted.

<span id="page-106-1"></span>**[SWS\_Os\_00648]** dThe AUTOSAR Operating System shall provide a spinlock mecha-

<span id="page-106-2"></span>**[SWS\_Os\_00649]** dThe AUTOSAR Operating System shall provide a [GetSpinlock](#page-169-9) function which occupies a spinlock. If the spinlock is already occupied, [GetSpinlock](#page-169-9) shall keep on trying to occupy the spinlock until it succeeds.c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_-](#page-38-1)*

<span id="page-106-3"></span>**[SWS\_Os\_00650]** d[GetSpinlock](#page-169-9) shall be callable from Task level.c*[\(SRS\\_Os\\_-](#page-38-2)*

<span id="page-106-13"></span>**[SWS\_Os\_00651]** d[GetSpinlock](#page-169-9) shall be callable from Category 2 ISR level.c

<span id="page-106-4"></span>**[SWS\_Os\_00652]** dThe AUTOSAR Operating System shall provide a [TryToGet-](#page-172-8)[Spinlock](#page-172-8) function which occupies a spinlock. If the spinlock is already occupied by a Task, [TryToGetSpinlock](#page-172-8) shall return.c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-106-5"></span>**[SWS\_Os\_00653]** d[TryToGetSpinlock](#page-172-8) shall be callable from Task level.c*[\(SRS\\_-](#page-38-2)*

<span id="page-106-6"></span>**[SWS\_Os\_00654]** d[TryToGetSpinlock](#page-172-8) shall be callable from Category 2 ISR level.c

<span id="page-106-7"></span>**[SWS\_Os\_00655]** dThe AUTOSAR Operating System shall provide a [ReleaseSpin](#page-171-8)[lock](#page-171-8) function which releases an occupied spinlock. If the spinlock is not occupied an

<span id="page-106-8"></span>**[SWS\_Os\_00656]** d[ReleaseSpinlock](#page-171-8) shall be callable from Task level.c*[\(SRS\\_Os\\_-](#page-38-2)*

<span id="page-106-9"></span>**[SWS\_Os\_00657]** d[ReleaseSpinlock](#page-171-8) shall be callable from Category 2 ISR level.c

<span id="page-106-10"></span>**[SWS\_Os\_00658]** dThe AUTOSAR Operating System shall generate an error if a Task tries to occupy a spinlock that is assigned to a Task/Category 2 ISR on the same core

<span id="page-106-11"></span>**[SWS\_Os\_00659]** dThe AUTOSAR Operating System shall generate an error if an Category 2 ISR tries to occupy a spinlock that is assigned to a Task/Category 2 ISR

<span id="page-106-12"></span>**[SWS\_Os\_00660]** dA unique order in which multiple spinlocks can be occupied by a Task/Category 2 ISR on one core should be configurable in the AUTOSAR Operating System. This might be realized by the configuration item ([OsSpinlockSucces](#page-259-2)[sor{](#page-259-2)NEXT\_SPINLOCK}) where NEXT\_SPINLOCK refers to the consecutive spinlock.

107 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The behavior of [GetSpinlock](#page-169-9) is undefined if called from a category 1 ISR

nism that works across cores.c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-106-0"></span>**7.9.28.1 Requirements**

*[80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

*[Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

*[80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

error shall be returned.c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

(including itself).c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

on the same core.c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

(See [OsSpinlockSuccessor](#page-259-2))c*[\(SRS\\_Os\\_80018,](#page-38-2) [SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[Os\\_80021\)](#page-38-1)*

<span id="page-107-6"></span>**[SWS\_Os\_00661]** dThe AUTOSAR Operating System shall generate an error if a Task/Category 2 ISR on a core, where the same or a different Task/ISR already holds a spinlock, tries to seize another spinlock that has not been configured as a direct or indirect successor of the latest acquired spinlock (by means of the [OsSpinlockSuc](#page-259-2)[cessor](#page-259-2) configuration parameter) or if no successor is configured.c*[\(SRS\\_Os\\_80018,](#page-38-2)*

AUTOSAR Resources cannot be shared between Tasks/ISRs on different cores. The OS generator has to check if a user tries to assign a Resource to Tasks on different

Counters cannot be accessed from OS-Applications on different cores. The OS gen-

The linked list of spinlocks must be free of cycles to allow correct nesting of spinlocks

The OS generator tool must check that an OS-Application does not get assigned to a non-existing core. Additional checks at configuration time, e.g. by an AUTOSAR

<span id="page-107-7"></span>**[SWS\_Os\_00662]** dThe OS generator tool shall return with an error if it detects a Resource referred to by any Tasks or ISRs assigned to different cores.c*[\(SRS\\_Os\\_-](#page-38-1)*

<span id="page-107-3"></span>**[SWS\_Os\_00663]** dThe OS generator tool shall return with an error if an Alarm is

<span id="page-107-4"></span>**[SWS\_Os\_00664]** dThe OS generator tool shall return with an error if a Counter on a

<span id="page-107-5"></span>**[SWS\_Os\_00665]** dThe OS generator tool shall return with an error if a Sched-

<span id="page-107-8"></span>**[SWS\_Os\_00666]** dThe OS generator tool shall return with an error if the linked list of

<span id="page-107-2"></span>**[SWS\_Os\_00667]** dThe OS generator tool shall check the assignment of [OsAppli](#page-220-1)[cation](#page-220-1)s (including the Tasks assigned to the [OsApplication](#page-220-1)) to cores and return

108 of 335 Document ID 34: AUTOSAR\_SWS\_OS

different core shall be incremented as an Alarm action.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

uleTable is assigned to a Counter on a different core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

an error in case any of these cores does not exist.c*[\(SRS\\_Os\\_80005\)](#page-37-3)*

*[SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-107-0"></span>**7.9.29 Offline checks**

in order to prevent deadlocks.

<span id="page-107-1"></span>**7.9.29.1 Requirements**

*[80021\)](#page-38-1)*

description editor are recommended.

cores and stop the generation process with an error.

erator has to reject configurations that violate this rule.

assigned to a Counter on a different core.c*[\(SRS\\_Os\\_80013\)](#page-37-1)*

spinlocks is not free of cycles.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

Before scheduling starts the AUTOSAR Operating System[5](#page-108-7) activates all auto-start objects that are configured. This mechanism shall work similar on a Multi-Core system. Before scheduling starts, the Multi-Core OS shall activate all configured auto-start objects on the respective core. Due to the fact that OS-Applications are defined as the locatable entity no further configuration container is required. Auto-start objects are

<span id="page-108-4"></span>**[SWS\_Os\_00668]** dThe AUTOSAR Operating System shall automatically activate all auto-start Tasks configured for the current AppMode, with respect to the core, before

<span id="page-108-5"></span>**[SWS\_Os\_00669]** dThe AUTOSAR Operating System shall automatically activate all auto-start Alarms configured for the current AppMode, with respect to the core, before

<span id="page-108-6"></span>**[SWS\_Os\_00670]** dThe AUTOSAR Operating System shall automatically activate all auto-start ScheduleTables configured for the current AppMode, with respect to the

The "IOC" is responsible for the communication between OS-Applications and in particular for the communication crossing core or memory protection boundaries. Its internal

109 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-108-0"></span>**7.9.30 Auto start Objects**

<span id="page-108-1"></span>**7.9.30.1 Requirements**

already configured as part of an OS-Application.

the initial start of the scheduling.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

the initial start of the scheduling.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

IOC stands for Inter OS-Application Communicator.

functionality is closely connected to the Operating System.

<span id="page-108-3"></span>**7.10.1 Background & Rationale**

<span id="page-108-7"></span><sup>5</sup>StartOs

core, before the initial start of the scheduling.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-108-2"></span>**7.10 Inter-OS-Application Communicator (IOC)**

**Figure 7.23: IOC overall view**

There are use cases where 1 to N IOC code instances needs to be generated on top of the OS code which is used by multiple different Software Clusters. As those Software Clusters use different IOC configurations, as a consequence the OS code shall not

To ensure compatibility between IOC and OS code, there is still a dependency in that it is necessary to use the same OS configuration for the generation of the different IOC code Instances. Furthermore, the OS and IOC code should be generated from an OS

<span id="page-109-0"></span>**[SWS\_Os\_00671]** dThe IOC implementation shall be part of the Operating System

• Inter ECU communication: Already available via well-defined interfaces to the

**IOC mode**: This is the mode where the OS generator is invoked with a configuration

**OS mode**: This is the mode where the OS generator is invoked with a configuration

**Default mode**: This is the current behavior where the IOC code is generated along

<span id="page-109-1"></span>**[SWS\_Os\_00831] DRAFT** dThe OS Generator shall provide configuration parameters allowing IOC communication code ("IOC mode") to be generated separately from OS

110 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• Intra OS-Application communication: Always handled within the RTE

include any code depending on a specific IOC configuration.

The IOC is a third type of communication, in addition to

Generator coming from the same vendor.

communication stack (COM)

parameter to generate the IOC code only.

parameter to generate the OS code only.

code (("OS mode").c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

with OS code.

[\[SWS\\_Os\\_00831\]](#page-109-1) means that the OS Generator shall be able to produce only OS code

<span id="page-110-0"></span>**[SWS\_Os\_00832] DRAFT** dThe Operating System in the Host Software Cluster shall be able to handle multiple IOC code Instances related to different Software Clusters.c

<span id="page-110-1"></span>**[SWS\_Os\_00833] DRAFT** dWhen the OS generator is invoked in "OS mode" it shall only generate the OS code. Thereby the OS code shall not include any code that depends on a specific IOC configuration, because different Clusters will use different

Please note that it is mandatory to use the same OS configuration for the generation of the different IOC instances to ensure compatibility between the IOC and OS code.

<span id="page-110-2"></span>**[SWS\_Os\_00834] DRAFT** dWhen the OS generator is invoked in "IOC mode" it shall only generate the IOC code. Thereby the name of the C module containing the generated IOC code shall be Ioc.c and the name of the header file containing the generated

Requirements [\[SWS\\_Os\\_00833\]](#page-110-1) and [\[SWS\\_Os\\_00834\]](#page-110-2) ensure that OS and IOC can be generated independently from each other but linked together while building the ECU

<span id="page-110-3"></span>**[SWS\_Os\_00835] DRAFT** dIf the IOC is configured, there shall be a function [IocInit](#page-184-3) responsible for the initialization of the data structures of the IOC.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

Memory protection boundaries are a characteristic of OS-Applications and special communication mechanisms are needed to cross them. Multi-Core systems may also

All AUTOSAR software, both BSW and software components, must belong to an OS-Application (see [7.9.3\)](#page-84-1), but not necessarily to the same one. It is expected that the BSW will be trusted code, but it shall be defined as one or more OS-Applications.

The IOC provides communication services between OS-Applications and in particular over core boundaries in Multi-Core systems. Because the cross-core communication is always an inter-OS-Application communication, the two mechanisms are combined. An inter OS-Application communication may not necessarily require a cross core com-

Communication between OS-Applications is expected to be more frequent than inter ECU communication. This would be the case when existing; closely related Software Components and their runnable entities are distributed to two or more cores to increase system performance. Meeting timing constraints is expected to become more difficult, when runnables which have been designed to run on a single core are distributed over

In systems with only one core, the IOC can be omitted completely, if just one OS-Application is available, or if no OS-Application uses memory protection mechanisms.

111 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The IOC does not provide standardized support for measurement of IOC channels.

need additional measures to make communication between cores safe.

IOC configurations with the same OS code.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

or only IOC code in a single invocation.

IOC APIs shall be Ioc.h.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*[\(SRS\\_Os\\_80020\)](#page-38-0)*

instance /Machine. ()

munication, however.

several cores.

<span id="page-111-0"></span>**7.10.2 IOC - General purpose**

Cluster.

side.

tion.

<span id="page-111-1"></span>**7.10.3 IOC functionality**

<span id="page-111-2"></span>**7.10.3.1 Communication**

The IOC provides communication services which can be accessed by clients which need to communicate across OS-Application boundaries on the same ECU or Software

The RTE uses IOC services to communicate across such boundaries. All communication must be routed through the RTE on sender (or client) and on receiver (or server)

Direct access to IOC services by clients other than the RTE is currently not supported, but possible, if the client (e.g. a CDD) provides a hand written or generated IOC Configuration Description as specified and specific callback functions if necessary. Only

To keep the RTE as hardware independent as possible, all inter OS-Application and inter core communication mechanisms and implementation variants are encapsulated in the IOC. The IOC internal functionality is dependent on hardware architecture prop-

The IOC has to guarantee data consistency in inter OS-Application and inter core

• In queued communication the sequential order of communication operations shall remain unchanged. In the N:1 communication case, the order of the messages

• The content of all data sent in one communication operation shall remain unchanged, i.e. each communication operation shall be treated as atomic opera-

• The lock mechanism (interrupt locks; spinlocks; lock free implementation; ...) which is used by the IOC to guarantee the data consistency is not standardized.

The IOC provides sender-receiver (signal passing) communication only. The RTE (or adapted BSW modules in a future release of this specification) translates Client-Server

The IOC allows the transfer of one data item per atomic communication operation. A data item can either be a value for atomic basic data types or a reference for complex data structures. The data structure must be implemented as a single memory block, however. This way the data item can be transmitted in one piece. The IOC does not need to know the internal data structure. The basic memory address and length (which

112 of 335 Document ID 34: AUTOSAR\_SWS\_OS

invocations and response transmissions into Sender-Receiver communication.

1:1, N:1 and N:M (unqueued only) communication are supported by the IOC.

sender/receiver communication is supported however by the IOC.

(Multi-Core systems) communication, this means in particular:

from the different sources is a property of the implementation.

erties, in particular on the memory architecture.

can be calculated from the type of the data item) is sufficient. The IOC does, e.g., not

Transferring more than one data item in one operation is also supported for 1:1 communication only. In this case several types and memory addresses have to be used by the IOC function. The advantage compared to sequential IOC calls is that mechanisms to open memory protection boundaries and to notify the receiver have to be executed just once. Additionally, all data items are guaranteed to be consistent, because they

The IOC provides both, unqueued (Last-is-Best, data semantics) or queued (First-In-First-Out, event semantics) communication operations. If present, the IOC internal

Each atomic communication operation gets specified individually by its own description block in a Configuration Description with regard to sender, receiver, data type(s),

The IOC optionally notifies the receiver as soon as the transferred data is available for access on the receiver side, by calling a configured callback function which gets

A possible implementation is to trigger an interrupt (Category 2 ISR) mechanism to invoke the callback function from the ISR on receiver side, or to use a microcontroller supplied trap. The callback function shall be efficient and compact, because it is called

In certain cases, it might not be necessary to trigger an ISR to notify the receiver. The IOC generator can then select the appropriate IOC internal notification method based on the hardware architecture and other constraints. This might be more efficient than

The notification might be handled completely by the client of the IOC, e.g. when the RTE calls the IOC send function, and then notifies the receiver side RTE that new data are available from the IOC. In this case, the IOC is not affected at all by the details of

In case such alternative solutions prove to be more efficient, the IOC internal notifica-

The interface between RTE and IOC shall be similar to the interface between Software Components and the RTE, i.e. by generating specific interfaces for each communica-

113 of 335 Document ID 34: AUTOSAR\_SWS\_OS

an ISR for communication between OS-Applications on the same core.

tion might get removed in future AUTOSAR releases.

tion operation instead of providing a generic API.

support a conversion of endianness between cores.

are transferred in one atomic operation.

provided by the user of the communication.

queue has a configurable length.

notification, and queuing.

<span id="page-112-0"></span>**7.10.3.2 Notification**

from within the ISR.

the notification mechanism.

<span id="page-112-1"></span>**7.10.4 IOC interface**

This supports optimization methods (like function inlining or replacing function calls by macros) much better than standardized interfaces. Most of the optimization can be performed offline at code generation time instead of consuming valuable real-time

There is a unique set of IOC service APIs (at least to send and receive data) for each data communication specified in the IOC Configuration Description. Each service API gets generated and can be identified by a unique Id for each data communication. In

The same IOC service API and hence the same 1:1 communication can get used by more than one runnable inside the same SWC both on sender and on receiver side. However, the IOC functions are not reentrant, because otherwise e.g. spinlock errors could occur in case the IOC uses spinlocks in Multi-Core systems. The same IOC API must therefore only be called sequentially. This is no problem, if all runnable entities are scheduled within the same Task, otherwise the caller is responsible to guarantee that the same IOC API is not called again before it returns from a different invocation.

Software Components may access the IOC only via RTE. Only the RTE decides which communication services to use to support the communication needs of Software Com-

Direct access to IOC services by BSW modules is not supported, but allowed for CDDs and other modules, if unavoidable. The clients have to provides a hand written or generated IOC Configuration Description as specified. In case of notification of the receiver, a specific callback function has to be specified and provided by the client.

The IOC may enter the privileged mode to cross the protection boundaries between OS-Applications. The IOC therefore has to be part of the OS. Note that functionality that is placed in the kernel context might be non-interruptible by Tasks or Category 2

The IOC send service writes data into a buffer located in a memory area which is shared with the receiving communication partners (This is one possible implementation example using shared memory). Depending on the hardware architecture and other constraints, different implementation options might be available within the IOC. These

The IOC ensures data consistency, i.e. there is a protection against concurrent access to the same data from all senders and the receiver for protection against inconsistent

114 of 335 Document ID 34: AUTOSAR\_SWS\_OS

behavior and data corruption. The implementation can be hardware dependent.

Only sender/receiver communication is supported however by the IOC.

This section gives some hints on possible IOC implementation options.

ISR. The functionality can be interrupted by Cat1 ISRs, however.

options shall be transparent to the client (RTE), however.

case of N:1 communication, each sender must use its own API.

resources.

ponents.

<span id="page-113-0"></span>**7.10.5 IOC internal structure**

In systems with shared memory, there can be a specific communication buffer for each data item in a memory section which is shared between the sending and receiving

If an IOC communication with event semantics (queued) is configured the length of the

Data element specific interfaces between RTE and IOC require extensive code generation. Instead of generating the IOC together with the RTE, a sequential code generation process is used, to separate generic RTE code generation and hardware dependent IOC code generation as much as possible. The following steps shall be performed:

• Step 1: Specify all information about the allocation of Software Components to

• Step 2: Generate the RTE. The RTE generator creates data element specific IOC services calls and the corresponding IOC Configuration Description blocks (XML

• Step 3: Generate the IOC code, according to the IOC Configuration Description (Step 2) while considering the hardware description files. Additionally, generate a header file (Ioc.h) for inclusion in RTE.c to provide definitions, function prototypes

Each atomic communication has to be specified in the IOC Configuration Description in a standardized XML format. There is one description block per communication op-

For each inter-OS-Application communication, the RTE generator creates one or more calls to an IOC function to send or receive data, and adds a corresponding description

There are possibly multiple sources which contribute to the IOC configuration (e.g., RTE, CDD). The main input will come from the RTE generator. Other sources for the

115 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• Name of callback function on receiver side in case of notification.

• Whether communication is queued or unqueued (last is best)

• In case of queued communication: Length of the queue

OS-Applications and cores in the ECU Configuration Description file.

format) to specify the communication relations for each data element.

OS-Applications.

queue shall be defined.

and macros.

• Unique identifier

• Sender properties

• Receiver properties

For details see chapter [10.3](#page-269-0)

block to the IOC Configuration Description.

• Data type(s)

eration specifying:

<span id="page-114-0"></span>**7.10.6 IOC configuration and generation**

IOC Configuration Description (not supported in this specification revision) might be BSW module configuration tools or non-AUTOSAR components, which are allowed to

In ECUs or Software Clusters with only one OS-Application, the IOC Configuration

**[SWS\_Os\_00824]** dAll the data allocated by the OS for the IOC communication shall

where <IE> is the shortName of the sending [OsApplication](#page-220-1) configured in [Os-](#page-272-0)[IocSendingOsApplicationRef](#page-272-0) of the respective [OsIocCommunication](#page-270-2) channel, and <sadm> is the shortName of the referred swAddrMethod, if configured in [OsMemoryMappingCodeLocationRef](#page-276-0) of the respective [OsIocDataProperties](#page-275-1) within the [OsIocCommunication](#page-270-2) channel. If the [OsMemoryMappingCodeLoca](#page-276-0)[tionRef](#page-276-0) is not defined the OS is permitted to select an appropriate swAddrMethod.c

This section describes two typical use cases that show how the IOC can support communication between OS-Applications. In both examples the OS-Applications are lo-

<span id="page-115-1"></span>**7.10.7.1 Example 1 - 1:1 sender/receiver communication without notification**

One Software Component sends data items in *event* semantics (queued) to another Software Component located on a different core. A runnable entity on the receiver side is invoked periodically (e.g. by an Alarm) and receives the data via RTE (see figure

Because the communication crosses core boundaries, the RTE invokes the IOC to

116 of 335 Document ID 34: AUTOSAR\_SWS\_OS

be wrapped with the memory allocation keywords mechanism

<sup>1</sup> #define OS\_<IE>\_START\_SEC\_<sadm>

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_<sadm>

use BSW services.

3

5

*()*

[7.24\)](#page-116-0).

Description can be omitted.

<sup>4</sup> <IOC buffers>

<sup>2</sup> #include "Os\_MemMap.h"

<sup>7</sup> #include "Os\_MemMap.h"

<span id="page-115-0"></span>**7.10.7 IOC integration examples**

transfer the data from core 0 to core 1.

Rte\_Send\_<port>\_<item> (..., <data>)

On the sending side, the

IocSend\_<Id> (<data>)

call is mapped to an

cated on different cores of a Multi-Core system.

<span id="page-116-0"></span>**Figure 7.24: IOC without notification**

In this example, the [IocSend](#page-185-2) service writes the data into a buffer, located in a shared

call to read data from the IOC internal queue. An additional queue within the RTE is

The IOC generator generates all the send and receive functions. The functions might

117 of 335 Document ID 34: AUTOSAR\_SWS\_OS

On the receiving side, the receiving runnable gets invoked periodically. The

This kind of port to port communication without notification is suitable for:

memory area which can get read by the receiver via the IOC.

Rte\_Receive\_<port>\_<item> (..., <data>)

call is mapped to an

IocReceive\_<Id> (<data>)

not necessary for 1:1 communication.

• Sender/receiver communication

• 1:1 communication.

• Queued or unqueued communication

be defined as macros for optimization purposes.

call.

<span id="page-117-0"></span>**7.10.7.2 Example 2 - N:1 client/server communication with receiver notification**

One Software Component invokes a service operation that is provided by another Software Component located on a different core. A runnable entity on the receiver side is

The RTE realizes the service on client side by mapping the client/server call to a sender/receiver communication. Because the communication crosses core bound-

call to transmit the parameters over the IOC to the core hosting the server runnable.

<span id="page-117-1"></span>**Figure 7.25: IOC with notification by RTE**

After writing the data into the IOC internal queue buffer, the Rte\_Call function uses an OS call to notify the receiver by activating the server Task on the receiving core. This Task is provided by the RTE. This Task body is responsible for reading the data from the IOC buffer by calling [IocReceive](#page-191-3) function and for forwarding the data to the server runnable. Depending on the return value of the IOC function, the [IocReceive](#page-191-3)

118 of 335 Document ID 34: AUTOSAR\_SWS\_OS

aries, the RTE uses the IOC to transfer the data from Core 0 to Core 1.

**by RTE**

On the sending side, the

IocSend\_<Id> (<data>)

call is mapped to a

activated to calculate the result (see figure [7.25\)](#page-117-1).

Rte\_Call\_<port>\_<op> (..., <data>)

and server runnable calls might be repeated several times to empty the IOC internal

The result of the service on Core 1 is transferred back to the client on Core 0 in a

• Client/server communication. In this case the RTE has to provide services to map the server call into 1:1 sender/receiver communication for the server call and another sender/receiver communication to return the result to the client

• 1:1 communication, if the receiver does not poll for data periodically (In this case,

Some features are not supported by the first release of this specification, but might get

• In the future, the IOC will handle direct and efficient communication among BSW modules or between BSW modules and Software Components (via the RTE) located in different OS applications. Additional support of direct access from

• Other notification options (like activation of a specified Task on receiver side)

In order to customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to

> Scalability Class 3

> > 5

119 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Scalability Class 4 Hardware requirements

Scalability Class 2

similar way. The communication path of the result is not displayed in figure [7.25.](#page-117-1)

• Sender/receiver communication with notification

BSW modules to IOC services will be added.

might be added later to the IOC.

scribed in Section Scalability Class 1

<span id="page-118-1"></span>**7.11 System Scalability**

the following scalability classes

<span id="page-118-3"></span>Feature De-

<span id="page-118-2"></span>**7.11.1 Background & Rationale**

the solution in example 1 might have been more suitable)

• Queued or unqueued communication

This kind of port to port communication with notification by the RTE is suitable for:

queued buffer (if specified).

• N:1 communication.

<span id="page-118-0"></span>**7.10.8 Future extensions**

added in a later release:

4

[7.1](#page-40-1) Yes Yes Yes Yes

Yes Yes Yes Yes

Timing Protection [7.7.2](#page-65-0) Yes Yes Timer(s) with high priority interrupt

[7.4](#page-49-0) Yes Yes Global time source

[7](#page-119-4) Yes Yes

[7.7.5](#page-78-2) Yes Yes (Non-)privileged Modes

**Table 7.4: Scalability classes**

2 8 2 8

0 0 2 2

8 8 8 8

<span id="page-119-1"></span>**[SWS\_Os\_00240]** dIf an implementation of a lower scalability class supports features of higher classes then the interfaces for the features must comply with this Operating

<span id="page-119-2"></span>**[SWS\_Os\_00241]** dThe Operating System module shall support the features according to the configured scalability class. (See table [7.4\)](#page-118-3)c*[\(SRS\\_Os\\_11012,](#page-36-8) [SRS\\_Os\\_-](#page-36-9)*

**[SWS\_Os\_00327]** dThe Operating System module shall always use extended status

120 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Scalability Class 2

**Table 7.5: Minimum requirements of scalability classes**

System software specification.c*[\(SRS\\_Os\\_11012,](#page-36-8) [SRS\\_Os\\_11016\)](#page-36-9)*

Yes Yes MPU

Scalability Class 3

Scalability Class 4

Counter Interface [8.4.17](#page-162-0) Yes Yes Yes Yes

ScheduleTables [7.3](#page-43-0) Yes Yes Yes Yes Stack Monitoring [7.5](#page-58-0) Yes Yes Yes Yes [ProtectionHook](#page-198-1) [7.8](#page-79-1) Yes Yes Yes

?

Service Protection [7.7.3](#page-71-0) Yes Yes

Class 1

[6](#page-119-3) ?

[8.4.19](#page-163-1)

[7.7.4](#page-77-0)

[7.12](#page-120-0)

Feature Scalability

OSEK OS (all conformance classes)

Global

Support

[tion](#page-148-1)

Time/Synchronization

[CallTrustedFunc-](#page-148-1)

Minimum number of ScheduleTables supported

Minimum number of OS-Applications supported

Minimum number of software Counters supported

<span id="page-119-0"></span>**7.11.2 Requirements**

in Scalability Class 3 and 4.c*()*

<span id="page-119-4"></span><span id="page-119-3"></span><sup>6</sup>see [\[SWS\\_Os\\_00764\]](#page-85-4) <sup>7</sup>see [\[SWS\\_Os\\_00764\]](#page-85-4)

*[11016\)](#page-36-9)*

SWFRT Interface [8.4.18,](#page-163-0)

Memory Protection [7.7.1,](#page-63-1)

OS-Applications [7.6](#page-59-0)[,](#page-120-0)

<span id="page-120-0"></span>**7.12 Hook Functions**

ECU integrator.

<span id="page-120-2"></span>**7.12.2 Requirements**

**StartupHook**

**ShutdownHook**

**ErrorHook**

on shutdown of the OS.c*()*

<span id="page-120-1"></span>**7.12.1 Background & Rationale**

Hook routines as defined in OSEK OS run at the level of the Operating System module and therefore can only belong to the trusted environment. Furthermore, these hook routines are global to the system (system-specific) and will probably be supplied by the

In AUTOSAR however, each OS-Application may have the need to execute application specific code e.g. initialize some hardware in its own additional (application-specific) startup hook. These are called application specific hook routines. In general the application specific hooks have the same properties as the hook routines described in the

**[SWS\_Os\_00439]** dThe Operating System module shall provide the OSEK error macros (OSError...()) to all configured error hooks AND there shall be two (like

**[SWS\_Os\_00060]** dIf an application-specific startup hook is configured for an OS-Application <App>, the Operating System module shall call StartupHook\_<App> on

**[SWS\_Os\_00226]** dThe Operating System module shall execute an application-

<span id="page-120-3"></span>**[SWS\_Os\_00236]** dIf both a system-specific and one (or more) application specific startup hook(s) are configured, the Operating System module shall call the system-

**[SWS\_Os\_00112]** dIf an application-specific shutdown hook is configured for an OS-Application <App>, the Operating System module shall call ShutdownHook\_<App>

**[SWS\_Os\_00225]** dThe Operating System module shall execute an applicationspecific shutdown hook with the access rights of the associated OS-Application.c*()*

<span id="page-120-4"></span>**[SWS\_Os\_00237]** dIf both a system-specific and one (or more) application specific shutdown hook(s) are configured, the Operating System module shall call the system-

121 of 335 Document ID 34: AUTOSAR\_SWS\_OS

specific shutdown hook after the application-specific shutdown hook(s).c*()*

specific startup hook with the access rights of the associated OS-Application.c*()*

specific startup hook before the application-specific startup hook(s).c*()*

in OIL) global configuration parameters to switch these macros on or off.c*()*

OSEK OS specification. Differences are described below.

startup of the Operating System module.c*()*

<span id="page-121-2"></span>**[SWS\_Os\_00246]** dWhen an error occurs AND an application-specific error hook is configured for the faulty OS-Application <App>, the Operating System module shall call that application-specific error hook ErrorHook\_<App> after the system specific

**[SWS\_Os\_00085]** dThe Operating System module shall execute an application-

**[SWS\_Os\_00367]** dOperating System module's services which do not return a [Sta](#page-20-30)[tusType](#page-20-30) - except [ActivateTaskAsyn](#page-182-5) and [SetEventAsyn](#page-182-6) - shall not raise the error

On some MCU architectures, there are memory mapped hardware registers (peripheral area), which are only accessible in specific modes (e.g. in privileged mode). As long as a Tasks/ISRs is running with full hardware access they can directly access these registers. If memory protection is used by the Operating System, Task/ISRs of nontrusted Os-Applications cannot access such registers directly because this would be

To allow access to such registers even from non-trusted applications the Operating

In order to control the access to the registers the access has to be configured for each [OsApplication](#page-220-1). By this the Os can check during run-time if a caller has sufficient

122 of 335 Document ID 34: AUTOSAR\_SWS\_OS

specific error hook with the access rights of the associated OS-Application.c*()*

error hook is called (if configured).c*[\(SRS\\_Os\\_11013\)](#page-36-2)*

<span id="page-121-0"></span>**7.13 Hardware peripheral access**

recognized as a memory violation by the Operating System.

Systems offers the following APIs to read, write and modify registers:

<span id="page-121-1"></span>**7.13.1 Background & Rationale**

• [ReadPeripheral8](#page-174-7)

• [ReadPeripheral16](#page-175-1)

• [ReadPeripheral32](#page-176-3)

• [WritePeripheral8](#page-176-4)

• [WritePeripheral16](#page-177-2)

• [WritePeripheral32](#page-177-3)

• [ModifyPeripheral8](#page-178-2)

• [ModifyPeripheral16](#page-179-2)

• [ModifyPeripheral32](#page-179-3)

rights.

hook(s).c*()*

<span id="page-122-0"></span>**7.13.2 Requirements**

<span id="page-122-3"></span>**[SWS\_Os\_00806]** dCheck access to peripheral registers

PeripheralX, WritePeripheralX and ModifyPeripheralX if :

<span id="page-122-4"></span>**[SWS\_Os\_00807]** dError handling of peripheral access API

[PeripheralAreaEndAddress](#page-248-1)

• parameter Area is valid

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

*[\(SRS\\_Os\\_11005\)](#page-35-2)*

[cessingApplication](#page-248-2)).

<span id="page-122-1"></span>**7.14 Interrupt source API**

<span id="page-122-2"></span>**7.14.1 Background & Rationale**

registers of category 2 ISRs.

for two different purposes:

source gets enabled again.

new requests should be considered.

The Operating System shall only execute access to peripheral registers via APIs Read

• parameter Address is in range of [OsPeripheralAreaStartAddress](#page-248-0) and [Os-](#page-248-1)

• the caller is configured to have sufficient rights ([OsPeripheralAreaAc-](#page-248-2)

If the Operating System detects an error (see [[\[SWS\\_Os\\_00806\]](#page-122-3)]) while executing a ReadPeripheralX, WritePeripheralX and ModifyPeripheralX the OS shall return the appropriate [StatusType](#page-20-30) and call the [ErrorHook](#page-20-25). Otherwise E\_OK shall be returned.c

The Operating System needs to guarantee the scheduling, wherefore it needs to be the only component which accesses the interrupt controller. Therefore it provides to other BSW/CDD components the interfaces [DisableInterruptSource](#page-181-4), [EnableInter](#page-180-2)[ruptSource](#page-180-2) and [ClearPendingInterrupt](#page-181-5) to give access to the interrupt control

The pair of [DisableInterruptSource](#page-181-4)/[EnableInterruptSource](#page-180-2) may be used

1. A specific interrupt should be masked for a short time (potentially to avoid data consistency problems). A masked request shall be served afterwards, once the interrupt

2. Interrupt requests of a specific source should be ignored for a specific time (potentially a longer time e.g. while the CAN driver sleeps). After enabling the source, only

123 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-123-2"></span>**[SWS\_Os\_00808]** dThe Operating System shall provide for each category 2 interrupt source ([OsIsrCategory](#page-237-1) == CATEGORY\_2) the APIs [DisableInterruptSource](#page-181-4), [EnableInterruptSource](#page-180-2) and [ClearPendingInterrupt](#page-181-5).c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

[DisableInterruptSource](#page-181-4)/[EnableInterruptSource](#page-180-2) does not support nested

The Operating System shall return E\_OS\_NOFUNC (in EXTENDED status) in case [Dis](#page-181-4)[ableInterruptSource](#page-181-4) is called for an interrupt source which is already disabled or [EnableInterruptSource](#page-180-2) is called for an interrupt source which is already enabled.c

If the Operating System detects an error while executing a [DisableInterrupt-](#page-181-4)[Source](#page-181-4), [EnableInterruptSource](#page-180-2) and [ClearPendingInterrupt](#page-181-5) the OS shall return the appropriate [StatusType](#page-20-30) and call the [ErrorHook](#page-20-25). Otherwise E\_OK shall

<span id="page-123-5"></span>**[SWS\_Os\_00811]** dA call of [EnableInterruptSource](#page-180-2) shall enable the requested interrupt source by modifying the interrupt controller registers. Additionally it shall clear

<span id="page-123-6"></span>**[SWS\_Os\_00812]** dA call of [DisableInterruptSource](#page-181-4) shall disable the requested

<span id="page-123-7"></span>**[SWS\_Os\_00813]** dA call of [ClearPendingInterrupt](#page-181-5) shall clear the interrupt pending flag by modifying the respective interrupt controller registers.c*[\(SRS\\_Os\\_-](#page-36-6)*

<span id="page-123-8"></span>**[SWS\_Os\_00814]** dClearing of pending interrupts shall be restricted to clearing the

Note: This does not necessarily guarantee that the interrupt request is cleared successfully, i.e. the ISR may still be serviced afterwards. (This may happen due to racing conditions or as the request needs to be cleared in the requesting hardware unit also.)

AUTOSAR BSW modules normally report their errors to Det (development errors) or Dem (production errors). The OS handles errors differently (see also [\[2\]](#page-20-4)) and does not report its errors to Dem/Det. If a reporting of errors to Dem/Det is needed the user can

The following table contains all error codes which might be reported from the OS (be-

124 of 335 Document ID 34: AUTOSAR\_SWS\_OS

interrupt source by modifying the interrupt controller registers.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

<span id="page-123-3"></span>**[SWS\_Os\_00809]** dNested calls of interrupt source control API

<span id="page-123-4"></span>**[SWS\_Os\_00810]** dError handling of interrupt source control API

<span id="page-123-0"></span>**7.14.2 Requirements**

calls.

*[11011\)](#page-36-6)*

*[\(SRS\\_Os\\_11011\)](#page-36-6)*

be returned.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

<span id="page-123-1"></span>**7.15 Error classification**

sides those already defined in [\[2\]](#page-20-4))

perform these actions in the [ErrorHook](#page-20-25).

the interrupt pending flag.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

pending flag in the interrupt controller.c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

E\_OS\_ILLEGAL\_ADDRESS Assigned by

E\_OS\_STACKFAULT Assigned by

E\_OS\_MISSINGEND Assigned by

E\_OS\_PROTECTION\_TIME Assigned by

E\_OS\_DISABLEDINT Assigned by

E\_OS\_PROTECTION\_ARRIVAL Assigned by

*Type of error Related error code Error value*

A memory access violation occurred E\_OS\_PROTECTION\_MEMORY Assigned by

Core is not available E\_OS\_CORE Assigned by

Potential deadlock due to wrong nesting E\_OS\_NESTING\_DEADLOCK Assigned by

A Task/Category 2 ISR blocks for too long E\_OS\_PROTECTION\_LOCKED Assigned by

De-scheduling with occupied spinlock E\_OS\_SPINLOCK Assigned by

A null pointer was given as argument E\_OS\_PARAM\_POINTER Assigned by

Service cannot be called. E\_OS\_SERVICEID Assigned by

A trap occurred E\_OS\_PROTECTION\_EXCEPTION Assigned by

Deadlock situation due to interference E\_OS\_INTERFERENCE\_DEADLOCK Assigned by

<span id="page-124-2"></span>**[SWS\_Os\_00858]** dThe OS shall create an ARTI module description file.c*[\(SRS\\_Os\\_-](#page-36-10)*

<span id="page-124-3"></span>**[SWS\_Os\_00829]** dARTI module description file shall support all ORTI containers.c

The ARTI Debug Information intends to enable the attached tool to evaluate and display information about the operating system, its state, its performance, the different Task

Additionally the ARTI Debug Information contains dynamic information as a set of attributes that are represented by formulas to access corresponding dynamic values. Formulas for dynamic data access are comprised of constants, operations, and symbolic names within the target file. To obtain internal values of the required OS objects,

125 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-124-1"></span>**[SWS\_Os\_91025]** d

service.

OS

ChainTask() call.

time budget

*[12001\)](#page-36-10)*

disable/enable pair.

timeframe has expired

*[\(SRS\\_Os\\_12003\)](#page-36-11)*

c*[\(SRS\\_BSW\\_00480\)](#page-33-1)*

An invalid address is given as a parameter to a

A stack fault detected via stack monitoring by the

Tasks terminates without a TerminateTask() or

A Task or Category 2 ISR exceeds its execution

A service of the OS is called inside an interrupt

<span id="page-124-0"></span>**7.16 ARTI Debug Information**

states, the different operating system objects etc.

the debug tool can then evaluate the given formula.

A Task/Category 2 ISR arrives before its

AUTOSAR CP R22-11

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

implementation

It describes a set of attributes for system objects and a method for interpreting the data obtained. The types defined in the section are specified to allow the debugger to determine the target memory access method as well as the best way of displaying the retrieved data. In most cases the information that the user will require to see is a textual description of an attribute rather than the actual value read from the variable.

An example of this is as follows; when a user requests the current state of a Task he will expect to see something like RUNNING, WAITING, READY or SUSPENDED, instead of the actual numeric value that is used by the OS to represent this information internally. For this reason a mapping is specified, which allows a kernel manufacturer to

These objects are declared in Arti containers with definitions named "\*Class". The instances of these objects are placed in the same Arti container with definitions named

<span id="page-125-2"></span>**[SWS\_Os\_00836]** dThe OS shall incorporate special macros that can be used by an ARTI trace tool to insert tracing functionality of any kind.c*[\(RS\\_ARTIFO\\_00014,](#page-27-1) [SRS\\_-](#page-36-12)*

<span id="page-125-3"></span>**[SWS\_Os\_00837]** dThe hooks for an AUTOSAR CP OS shall follow the general structure of ARTI macros: ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter);c

Some of the parameters are using literal text (Token) rather than a symbolic identifier. This allows a macro definition concatenating these parameters to more specific macros. Passing and evaluating all parameters at run-time would be very costly especially by means of run-time consumption. Here is a possible implementation of the

126 of 335 Document ID 34: AUTOSAR\_SWS\_OS

describe how an internal OS value must be mapped to a descriptive value.

<span id="page-125-0"></span>**7.16.1 OS ARTI Objects**

• ArtiOs

• ArtiHwCore

• ArtiOsAlarm

• ArtiOsIsr

• ArtiOsContext

• ArtiOsResource

• ArtiOsStack

• ArtiOsTask

"\*Instance".

*[Os\\_12002\)](#page-36-12)*

• ArtiOsMessageContainer

<span id="page-125-1"></span>**7.17 ARTI Hook Macros**

*[\(RS\\_ARTIFO\\_00014,](#page-27-1) [SRS\\_Os\\_12002\)](#page-36-12)*

generic ARTI\_TRACE macro as it could be defined by a ARTI trace tool vendor to match

<sup>2</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_eventName ## \_ ## \_instanceName ## \_ ## \_contextName ( (instanceParameter), (eventParameter) )

Such an implementation will generate one hook for all the possible combinations of \_className, \_eventName and \_contextName and pass only parameters instance\_id

• \_contextName Token, literal text, name of the context. One of the following:

**–** SPRVSR indicating that the called hook may disable interrupts

**–** USER indicating the called hook cannot disable interrupts

**–** AR\_CP\_OS\_APPLICATION starts and stops the application

**–** AR\_CP\_OS\_CAT2ISR dispatches Category 2 interrupts

**–** AR\_CP\_OS\_PROTECTIONHOOK calls [ProtectionHook](#page-198-1)

• \_instanceName Short name of the OS instance as defined in the ARXML.

might be equal to the index of the physical core, but doesn't have to be.

• instanceParameter Index [uint32] 0..4294967295 of the CPU core as seen by the OS (<Core Index>). Should always start with 0 and count up consecutively. This

• \_eventName Token, literal text, name of the event as defined for a particular class.

• eventParameter A [uint32] 0..4294967295 value as an argument to an event.

127 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Therefore all ARTI macros for an AUTOSAR OS do compile the following template: <sup>1</sup> ARTI\_TRACE(\_contextName, <AR OS Class Name>, <OS Short Name>, <Core

<sup>1</sup> ARTI\_TRACE( NOSUSP, AR\_CP\_OS\_TASK, OS1, (uint32)GetCoreID(),

**–** AR\_CP\_OS\_SERVICECALLS calls service routines

**–** NOSUSP indicating that the hook gets called in a context where interrupts

• \_className Token, literal text, name of the class of macros. Predefined classes

<sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) \

The parameters' meanings are described in the following.

**–** AR\_CP\_OS\_TASK schedules Tasks

**–** AR\_CP\_OS\_SPINLOCK calls spinlocks

Index>, <Event Name>, <Event Parameter>)

OsTask\_Activation, (uint32)GetTaskID() );

the interface of his trace tool:

and event\_value at run-time.

are disabled

for an AUTOSAR OS are:

Example of hook call in OS:

Example of preprocessed output:

*[\(RS\\_Arti\\_00029\)](#page-27-2)*

States used by ARTI:

Transitions used by ARTI:

pile the following template:

c*[\(RS\\_ARTIFO\\_00015\)](#page-27-3)*

plication is running on.

<span id="page-127-0"></span>**7.17.1 Class AR\_CP\_OS\_APPLICATION**

in chapter Background & Rationale [7.6.1](#page-59-1) for details.

Accessible APPLICATION\_ACCESSIBLE Restarting APPLICATION\_RESTARTING Terminated APPLICATION\_TERMINATED

Name Transition Event Name Start Initial -> Accessible OsApplication\_Start Restart Accessible -> Restarting OsApplication\_Restart [AllowAccess](#page-166-1) Restarting -> Accessible OsApplication\_[AllowAccess](#page-166-1) Terminate Accessible -> Terminated OsApplication\_Terminate

ID>, <Event Name>, <Application ID>)

The <Event Name> should follow the transition table above.

The <Application ID> shall be a numeric identifier of the OS Application.

ARTI OS Initial -

<sup>1</sup> ARTI\_TRACE\_NOSUSP\_AR\_CP\_OS\_TASK\_OS1\_OsTask\_Activation( (uint32)

<span id="page-127-2"></span>**[SWS\_Os\_00838]** dThe OS shall create events of class AR\_CP\_OS\_APPLICATION to allow tracing of OS applications [as defined for the AUTOSAR Classic Platform]c

The states used by ARTI are based on the states of OS-Applications, see figure [7.10](#page-61-1)

<span id="page-127-1"></span>**[SWS\_Os\_00839]** dARTI macros of the class AR\_CP\_OS\_APPLICATION shall com-

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_APPLICATION, <OS Short Name>, <Core

The <Core ID> for any event shall represent the core id where the corresponding ap-

128 of 335 Document ID 34: AUTOSAR\_SWS\_OS

GetCoreID(), (uint32)GetTaskID() );

<span id="page-128-0"></span>**7.17.2 Class AR\_CP\_OS\_TASK**

state machine is to be preferred.

tracing of Tasks.c*[\(RS\\_Arti\\_00030\)](#page-27-4)*

Transitions used by ARTI:

AR\_CP\_OS\_TASK

ARTI needs to trace all Task states and all state transitions within the OS. For some timing parameters (e.g. the "runtime" of a Task, which goes from started to terminated), the simple "ready" state of the OS is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to the pure OS state diagram, AR\_CP\_OS\_TASK refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class "AR\_CP\_OSARTI\_TASK". If possible, the second

<span id="page-128-1"></span>**[SWS\_Os\_00840]** dThe OS shall create events of class AR\_CP\_OS\_TASK to allow

**Figure 7.26: ARTI Task states**

129 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Name Transition Event Name Activate Suspended -> Ready OsTask\_Activate Start Ready -> Running OsTask\_Start Preempt Running -> Ready OsTask\_Preempt Wait Running -> Waiting OsTask\_Wait Release Waiting -> Ready OsTask\_Release Terminate Running -> Suspended OsTask\_Terminate

The following state diagram shows the states and transitions as defined by the OS:

The class AR\_CP\_OSARTI\_TASK contains events allowing the tracing of OS Tasks

**Figure 7.27: ARTI enhanced Task states**

130 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The following states diagram shows the state machine as used by ARTI:

AR\_CP\_OSARTI\_TASK

States used by ARTI:

Transitions used by ARTI:

ARTI OS

Suspended SUSPENDED Activated READY Running RUNNING Preempted READY Waiting WAITING Released READY

with an enhanced state model.

Name Transition Event Name Activate Suspended -> Activated OsTask\_Activate Start Activated -> Running OsTask\_Start Preempt Running -> Preempted OsTask\_Preempt Resume Preempted -> Running OsTask\_Resume Wait Running -> Waiting OsTask\_Wait Release Waiting -> Released OsTask\_Release Continue Released -> Running OsTask\_Continue Terminate Running -> Suspended OsTask\_Terminate

ARTI\_TASK shall compile the following templates:

Event Name>, <Task ID>)

<span id="page-130-0"></span>**7.17.3 Class AR\_CP\_OS\_CAT2ISR**

c*[\(RS\\_ARTIFO\\_00015\)](#page-27-3)*

tine).c*[\(RS\\_Arti\\_00031\)](#page-27-5)*

to be preferred.

AR\_CP\_OS\_CAT2ISR

is scheduled on.

<Event Name>, <Task ID>)

The <Event Name> should follow the transition table above.

The <Task ID> shall be a numeric identifier of the OS Task.

interrupts as defined for the AUTOSAR Classic Platform.

<span id="page-130-1"></span>**[SWS\_Os\_00841]** dARTI macros of the classes AR\_CP\_OS\_TASK and AR\_CP\_OS-

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_TASK, <OS Short Name>, <Core ID>, <

The <Core ID> for any event shall represent the core id where the corresponding Task

<span id="page-130-2"></span>**[SWS\_Os\_00849]** dThe OS shall create events to trace all states of Cat2Isrs and all state transitions within the OS ("Cat2Isr" refers to a category 2 interrupt service rou-

For some timing parameters (e.g. the interrupt pending time), the simple Category 2 interrupt start/stop of the OS is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to the OS, AR\_CP\_OS\_CAT2ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class "AR\_CP\_OSARTI\_CAT2ISR". If possible, the second state machine is

The class AR\_CP\_OS\_CAT2ISR contains events allowing the tracing of Category 2

131 of 335 Document ID 34: AUTOSAR\_SWS\_OS

The following state diagram shows the states and transitions as defined by the OS:

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_TASK, <OS Short Name>, <Core ID>,

**Figure 7.28: ARTI category 2 ISR states**

The class AR\_CP\_OSARTI\_CAT2ISR contains events allowing the tracing of Category

**Figure 7.29: ARTI enhanced category 2 ISR states**

132 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Name Transition Event Name Start Inactive -> Running OsCat2Isr\_Start Stop Running -> Inactive OsCat2Isr\_Stop

The following state diagram shows the state machine as used by ARTI:

Transitions used by ARTI:

AR\_CP\_OSARTI\_CAT2ISR

States used by ARTI:

2 interrupts with an enhanced state model.

ARTI OS Inactive Inactive Activated Inactive Running Running Preempted Running

Name Transition Event Name Activate Inactive-> Activated OsCat2Isr\_Activate Start Activated -> Running OsCat2Isr\_Start Preempt Running -> Preempted OsCat2Isr\_Preempt Resume Preempted -> Running OsCat2Isr\_Resume Stop Running -> Inactive OsCat2Isr\_Stop

OSARTI\_CAT2ISR shall compile the following template:

>, <Event Name>, <Cat2Isr Index>)

Index>, <Event Name>, <Cat2Isr Index>)

The <Event Name> should follow the transition table above.

<span id="page-132-1"></span>**[SWS\_Os\_00842]** dARTI macros of the classes AR\_CP\_OS\_CAT2ISR and AR\_CP\_

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_CAT2ISR, <OS Short Name>, <Core Index

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_CAT2ISR, <OS Short Name>, <Core

The <Core Index> for any event shall represent the core index where the corresponding

<span id="page-132-3"></span>**[SWS\_Os\_00843]** dThe OS shall create events of class AR\_CP\_OS\_SERVICECALLS when entering and exiting the service call from an application context.c*[\(RS\\_Arti\\_-](#page-27-6)*

These hooks shall only be called, if the service call is called from an application context.

The events apply only to the entries and exits of the service calls, not to the objects

<span id="page-132-2"></span>**[SWS\_Os\_00844]** dARTI macros of the class AR\_CP\_OS\_SERVICECALLS shall

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SERVICECALLS, <OS Short Name>, <Core

133 of 335 Document ID 34: AUTOSAR\_SWS\_OS

It shall not be called, if the service call is used within the OS context.

Index>, <eventName>, <eventParameter>)

The <Cat2Isr Index> shall be a numeric identifier of the Category 2 interrupt.

Transitions used by ARTI:

c*[\(RS\\_ARTIFO\\_00015\)](#page-27-3)*

*[00032\)](#page-27-6)*

Category 2 interrupt is scheduled on.

<span id="page-132-0"></span>**7.17.4 Class AR\_CP\_OS\_SERVICECALLS**

(and their states) handled by the service call.

compile the following template:

c*[\(RS\\_ARTIFO\\_00015\)](#page-27-3)*

The <Core Index> for any event in the following table shall represent the core id where

The <eventName> is a string literal composed of a prefix "OsServiceCall", the service call name and "\_Start" or "\_Return" for the entry or exit of the service call. E.g. when [ActivateTask](#page-20-21) is called, the event names on entry and exit are OsServiceCall[\\_](#page-20-21)

The <eventParamter> is an uint32 representation of either one of the function parameters or the return value. It depends on the service call and is listed in the following

[ActivateTask](#page-20-21) OSEK TaskID ([StatusType](#page-20-30)) returnValue [TerminateTask](#page-20-20) OSEK TaskID ([StatusType](#page-20-30)) returnValue [ChainTask](#page-20-24) OSEK TaskID ([StatusType](#page-20-30)) returnValue [Schedule](#page-20-32) OSEK 0 ([StatusType](#page-20-30)) returnValue [GetTaskID](#page-20-31) OSEK 0 ([TaskType](#page-20-38)) \*TaskID [GetTaskState](#page-20-39) OSEK TaskID ([TaskStateType](#page-20-40)) \*State

[GetResource](#page-20-28) OSEK ResID ([StatusType](#page-20-30)) returnValue [ReleaseResource](#page-20-23) OSEK ResID ([StatusType](#page-20-30)) returnValue [SetEvent](#page-20-22) OSEK TaskID ([StatusType](#page-20-30)) returnValue [ClearEvent](#page-20-41) OSEK Mask ([StatusType](#page-20-30)) returnValue [GetEvent](#page-20-42) OSEK TaskID ([EventMaskType](#page-20-43)) \* Event [WaitEvent](#page-20-6) OSEK Mask ([StatusType](#page-20-30)) returnValue [GetAlarmBase](#page-20-35) OSEK AlarmID (AlarmBaseRefType) Info

[GetAlarm](#page-20-36) OSEK AlarmID ([TickType](#page-20-44)) \*Tick

[StartOS](#page-20-11) OSEK Mode not applicable [ShutdownOS](#page-20-13) OSEK Error not applicable

[SetRelAlarm](#page-20-15) OSEK AlarmID ([StatusType](#page-20-30)) returnValue [SetAbsAlarm](#page-20-33) OSEK AlarmID ([StatusType](#page-20-30)) returnValue [CancelAlarm](#page-20-34) OSEK AlarmID ([StatusType](#page-20-30)) returnValue

[GetApplicationID](#page-146-3) AUTOSAR 0 ([ApplicationType](#page-138-4)) return

5

134 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[GetISRID](#page-147-1) AUTOSAR 0 ([ISRType](#page-141-3)) returnValue [CallTrustedFunction](#page-148-1) AUTOSAR FunctionIndex ([StatusType](#page-20-30)) returnValue [CheckISRMemoryAccess](#page-150-3) AUTOSAR ISRID ([AccessType](#page-139-4)) returnValue [CheckTaskMemoryAccess](#page-150-2) AUTOSAR TaskID ([AccessType](#page-139-4)) returnValue [CheckObjectAccess](#page-151-1) AUTOSAR ApplID (Object[AccessType](#page-139-4)) return

OSEK 0 ([AppModeType](#page-137-4)) returnValue

AUTOSAR 0 ([ApplicationType](#page-138-4)) return

Value

Value

Value

[ActivateTask](#page-20-21)\_Start rsp. OsServiceCall\_[ActivateTask](#page-20-21)\_Return.

OS Service Call From eventParameter on Start on Return

[EnableAllInterrupts](#page-20-17) OSEK 0 0 [DisableAllInterrupts](#page-20-16) OSEK 0 0 [ResumeAllInterrupts](#page-20-19) OSEK 0 0 [SuspendAllInterrupts](#page-20-18) OSEK 0 0 [ResumeOSInterrupts](#page-20-27) OSEK 0 0 [SuspendOSInterrupts](#page-20-26) OSEK 0 0

the corresponding service call is called.

table:

[GetActiveApplication-](#page-20-45)

[GetCurrentApplica-](#page-146-4)

[Mode](#page-20-45)

[tionID](#page-146-4)

Value

4

[CheckObjectOwnership](#page-152-1) AUTOSAR [ObjectTypeType](#page-140-2) ([ApplicationType](#page-138-4)) return

[StartScheduleTableRel](#page-153-1) AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue [StartScheduleTableAbs](#page-154-1) AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue [StopScheduleTable](#page-155-1) AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue [NextScheduleTable](#page-156-2) AUTOSAR ScheduleTableID\_To ([StatusType](#page-20-30)) returnValue

[SyncScheduleTable](#page-158-1) AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue [SetScheduleTableAsync](#page-160-1) AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue

[IncrementCounter](#page-162-1) AUTOSAR CounterID ([StatusType](#page-20-30)) returnValue [GetCounterValue](#page-163-5) AUTOSAR CounterID ([TickType](#page-20-44)) \*Value

[GetElapsedValue](#page-163-6) AUTOSAR CounterID ([TickType](#page-20-44)) \*ElapsedValue [TerminateApplication](#page-164-3) AUTOSAR Application ([StatusType](#page-20-30)) returnValue [AllowAccess](#page-166-1) AUTOSAR 0 ([StatusType](#page-20-30)) returnValue

[GetCoreID](#page-168-6) AUTOSAR 0 ([CoreIdType](#page-144-4)) returnValue [StartCore](#page-169-8) AUTOSAR CoreID ([StatusType](#page-20-30)) \*Status [GetSpinlock](#page-169-9) AUTOSAR SpinlockId ([StatusType](#page-20-30)) returnValue [ReleaseSpinlock](#page-171-8) AUTOSAR SpinlockId ([StatusType](#page-20-30)) returnValue

[ControlIdle](#page-174-8) AUTOSAR IdleMode ([StatusType](#page-20-30)) returnValue [ReadPeripheral8](#page-174-7) AUTOSAR Address (uint8) \*ReadValue [ReadPeripheral16](#page-175-1) AUTOSAR Address (uint16) \*ReadValue [ReadPeripheral32](#page-176-3) AUTOSAR Address (uint32) \*ReadValue [WritePeripheral8](#page-176-4) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [WritePeripheral16](#page-177-2) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [WritePeripheral32](#page-177-3) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [ModifyPeripheral8](#page-178-2) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [ModifyPeripheral16](#page-179-2) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [ModifyPeripheral32](#page-179-3) AUTOSAR Address ([StatusType](#page-20-30)) returnValue [EnableInterruptSource](#page-180-2) AUTOSAR ISRID ([StatusType](#page-20-30)) returnValue

[ClearPendingInterrupt](#page-181-5) AUTOSAR ISRID ([StatusType](#page-20-30)) returnValue

135 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[GetApplicationState](#page-167-1) AUTOSAR Application (

[TryToGetSpinlock](#page-172-8) AUTOSAR SpinlockId [\(](#page-145-4)

[ShutdownAllCores](#page-173-8) AUTOSAR Error 0

[ActivateTaskAsyn](#page-182-5) AUTOSAR id 0 [SetEventAsyn](#page-182-6) AUTOSAR id 0

AUTOSAR ScheduleTableID ([StatusType](#page-20-30)) returnValue

AUTOSAR ScheduleTableID ([ScheduleTableSta-](#page-142-3)

AUTOSAR 0 (uint32) returnValue

AUTOSAR ISRID ([StatusType](#page-20-30)) returnValue

OS Service Call From eventParameter on Start on Return

[StartScheduleTa](#page-157-2)[bleSynchron](#page-157-2)

[GetScheduleTableSta-](#page-161-2)

[GetNumberOfActivated-](#page-168-7)

[DisableInterrupt-](#page-181-4)

[Source](#page-181-4)

[tus](#page-161-2)

[Cores](#page-168-7)

AUTOSAR CP R22-11

[tusType](#page-142-3)) \*Schedule

[ApplicationStateType](#page-138-5))

[TryToGetSpinlockType](#page-145-4))

Status

\*Value

\*Success

If the eventParameter of a returning service call is not of type StatusType, and if the service call does not return E\_OK, the hook shall be called with a non-valid value as eventParameter, to give the hook consuming tool the possibility to detect the failure of

<span id="page-135-2"></span>**[SWS\_Os\_00845]** dThe OS shall create events of class AR\_CP\_OS\_SPINLOCK to allow tracing of OS spinlocks and all state transistions within the OS.c*[\(RS\\_Arti\\_00033\)](#page-27-7)*

These macros mark an event of an actual state change, not the OS service call. (E.g. getting a spinlock may happen later than requesting it; a request to release may not

**Figure 7.30: ARTI spin lock states**

<span id="page-135-1"></span>**[SWS\_Os\_00846]** dARTI macros of the class AR\_CP\_OS\_SPINLOCK shall compile

The <Core Index> for any event in the following table shall represent the core id where

136 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SPINLOCK, <OS Short Name>, <Core

Index>, <\_eventName>, <eventParameter>)

The following events are part of the class AR\_CP\_OS\_SPINLOCK:

Event description State transition \_eventName eventParameter Locking Spinlock Released -> Locked OsSpinlock\_Locked SpinlockId Releasing Spinlock Locked -> Released OsSpinlock\_Released SpinlockId

the call.

<span id="page-135-0"></span>**7.17.5 Class AR\_CP\_OS\_SPINLOCK**

cause a release if it is already released.)

the following template:

c*[\(RS\\_ARTIFO\\_00015\)](#page-27-3)*

the corresponding service call is called.

<span id="page-136-0"></span>**7.17.6 Class AR\_CP\_OS\_HOOK**

c*[\(RS\\_Arti\\_00034,](#page-27-8) [RS\\_ARTIFO\\_00015\)](#page-27-3)*

following template:

tering and exiting the hook function.c*[\(RS\\_Arti\\_00034\)](#page-27-8)*

<eventName>, <eventParameter>)

which the corresponding hook function is executed.

of the return value of the [ProtectionHook](#page-198-1).

<span id="page-136-2"></span>**[SWS\_Os\_00856]** dThe OS shall create events of class AR\_CP\_OS\_HOOK when en-

<span id="page-136-1"></span>**[SWS\_Os\_00857]** dARTI macros of the class AR\_CP\_OS\_HOOK shall compile the

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_HOOK, <OS Short Name>, <Core Index>,

The <Core Index> for any event in the following table shall represent the core id on

The <eventName> is a string literal composed of the prefix OsHook, the hook function name and \_Start or \_Return for the entry or exit of the hook function. E.g. when the [ErrorHook](#page-20-25) is called, the event names on entry and exit are Os-

The <eventParamter> is an uint32 representation of either the function parameter or the return value. It depends on the hook function and is listed in the following table:

OS hook function Origin eventParameter on Start eventParameter on Return

The ARTI hook which indicates the exit of the [ProtectionHook](#page-198-1) (e.g. eventName is OsHook\_ProtectionHook\_Return) shall be invoked after the OS has checked the ReturnValue of the [ProtectionHook](#page-198-1) (based on the requirements described in chapter 7.8.2., for example [\[SWS\\_Os\\_00506\]](#page-81-8) or [\[SWS\\_Os\\_00475\]](#page-81-9)). The eventParameter of this ARTI hook shall reflect the action which is taken by the OS as a result

137 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Hook\_ErrorHook\_Start respectively OsHook\_ErrorHook\_Return.

ErrorHook OSEK Error 0 ErrorHook\_<App> AUTOSAR Error 0 PostTaskHook OSEK 0 0 PreTaskHook OSEK 0 0

StartupHook OSEK 0 0 StartupHook\_<App> AUTOSAR 0 0 ShutdownHook OSEK Error 0 ShurtdownHook\_<App> AUTOSAR Fatalerror 0

ProtectionHook AUTOSAR Fatalerror ReturnValue

<span id="page-137-0"></span>**8 API specification**

ScheduleTables is supported.

<span id="page-137-2"></span>**8.1.1 Error codes of type [StatusType](#page-20-30)**

The following constants are available in a multi-core environment.

*Range* 1..65535 – –

*Range* DONOTCARE – – *Description* AppMode of the core shall be inherited from another core.

<span id="page-137-1"></span>**8.1 Constants**

**[SWS\_Os\_91007]** d

*Available via* Os.h

**[SWS\_Os\_91002]** d

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-137-3"></span>**8.2 Macros**

c*()*

c*()*

<span id="page-137-4"></span>*Name* AppModeType *Kind* Enumeration

*Name* TotalNumberOfCores

*Description* The total number of cores

Additional constants are in section [7.15](#page-123-1) and [\[2\]](#page-20-4).

OSMEMORY\_IS\_READABLE(<AccessType>)

OSMEMORY\_IS\_WRITEABLE(<AccessType>)

OSMEMORY\_IS\_EXECUTABLE(<AccessType>)

OSMEMORY\_IS\_STACKSPACE(<AccessType>)

138 of 335 Document ID 34: AUTOSAR\_SWS\_OS

This chapter contains the APIs offered by the operating system. Note that not all services are available in all scalability classes, and that the behavior of some services is extended for specific scalability classes. For example, API to relatively start a ScheduleTable has an additional check if the ScheduleTable allows implicit synchronization. This check is only performed in SC2 and SC4 where synchronization of

These macros return a value not equal to zero if the memory is readable / writable / executable or stack space. The argument of the macros must be of type [Ac](#page-139-4)[cessType](#page-139-4). Typically the return value of the service [CheckTaskMemoryAccess](#page-150-2) (or

<span id="page-138-3"></span>**[SWS\_Os\_00826]** dThe range of valid OS-Applications described by [Application-](#page-138-4)[Type](#page-138-4) shall be zero-based and consecutive. The Value of INVALID\_OSAPPLICATION

Note: The OS may use other representations internally for a performance optimal im-

139 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-138-5"></span>– –

– –

– –

shall lie outside the range of valid OS-Application IDs.c*[\(SRS\\_Os\\_80005\)](#page-37-3)*

[CheckISRMemoryAccess](#page-150-3)) is used as argument for these macros.

*Range* INVALID\_OSAPPLICATION – –

<span id="page-138-1"></span>**8.3.1 [ApplicationType](#page-138-4) (for OS-Applications)**

*Description* This data type identifies the OS-Application.

<span id="page-138-0"></span>**8.3 Type definitions**

<span id="page-138-4"></span>*Name* ApplicationType

<span id="page-138-2"></span>**8.3.2 [ApplicationStateType](#page-138-5)**

*Name* ApplicationStateType

APPLICATION\_ ACCESSIBLE

APPLICATION\_ RESTARTING

APPLICATION\_ TERMINATED

*Description* This data type identifies the state of an OS-Application.

**[SWS\_Os\_00772]** d

*Kind* Type *Derived from* uint32

*Available via* Os.h

c*()*

plementation.

*Range*

c*()*

**[SWS\_Os\_00773]** d

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-139-0"></span>**8.3.3 [ApplicationStateRefType](#page-139-5)**

<span id="page-139-5"></span>*Name* ApplicationStateRefType

<span id="page-139-1"></span>**8.3.4 [TrustedFunctionIndexType](#page-139-6)**

<span id="page-139-6"></span>*Name* TrustedFunctionIndexType

*Description* This data type identifies a trusted function.

<span id="page-139-2"></span>**8.3.5 [TrustedFunctionParameterRefType](#page-139-7)**

<span id="page-139-7"></span>*Name* TrustedFunctionParameterRefType

*Description* This data type points to location where a ApplicationStateType can be stored.

*Description* This data type points to a structure which holds the arguments for a call to a trusted function.

<span id="page-139-4"></span>5

140 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00774]** d

*Kind* Type *Derived from* pointer

*Available via* Os.h

**[SWS\_Os\_00775]** d

*Kind* Type *Derived from* scalar

*Available via* Os.h

**[SWS\_Os\_00776]** d

*Kind* Type *Derived from* pointer

*Available via* Os.h

<span id="page-139-3"></span>**8.3.6 [AccessType](#page-139-4)**

**[SWS\_Os\_00777]** d

*Name* AccessType *Kind* Type *Derived from* integral

c*()*

c*()*

c*()*

4

*Description* This type holds information how a specific memory region can be accessed.

*Range* ACCESS – –

*Description* This data type identifies if an OS-Application has access to an object.

<span id="page-140-3"></span>NO\_ACCESS – –

<span id="page-140-2"></span>OBJECT\_TASK – – OBJECT\_ISR – – OBJECT\_ALARM – – OBJECT\_RESOURCE – – OBJECT\_COUNTER – –

141 of 335 Document ID 34: AUTOSAR\_SWS\_OS

– –

*Available via* Os.h

**[SWS\_Os\_00778]** d

*Kind* Type

*Available via* Os.h

<span id="page-140-1"></span>**8.3.8 [ObjectTypeType](#page-140-2)**

*Name* ObjectTypeType

*Derived from* implementation\_specific

OBJECT\_ SCHEDULETABLE

*Description* This data type identifies an object.

**[SWS\_Os\_00779]** d

*Kind* Type

*Available via* Os.h

<span id="page-140-0"></span>**8.3.7 [ObjectAccessType](#page-140-3)**

*Name* ObjectAccessType

*Derived from* implementation\_specific

c*()*

c*()*

*Range*

c*()*

<span id="page-141-0"></span>**8.3.9 [MemoryStartAddressType](#page-141-4)**

<span id="page-141-4"></span>*Name* MemoryStartAddressType

*Description* This data type is a pointer which is able to point to any location in the MCU address space.

**[SWS\_Os\_00780]** d

*Kind* Pointer *Type* void\*

*Available via* Os.h

<span id="page-141-1"></span>**8.3.10 [MemorySizeType](#page-141-5)**

<span id="page-141-5"></span>*Name* MemorySizeType

*Derived from* implementation\_specific

*Description* This data type holds the size (in bytes) of a memory region.

*Range* INVALID\_ISR – – *Description* This data type identifies an interrupt service routine (ISR).

142 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00781]** d

*Kind* Type

*Available via* Os.h

<span id="page-141-2"></span>**8.3.11 [ISRType](#page-141-3)**

**[SWS\_Os\_00782]** d

<span id="page-141-3"></span>*Name* ISRType *Kind* Type

*Available via* Os.h

*Derived from* implementation\_specific

c*()*

c*()*

c*()*

<span id="page-142-0"></span>**8.3.12 [ScheduleTableType](#page-142-4)**

<span id="page-142-4"></span>*Name* ScheduleTableType

*Derived from* implementation\_specific

<span id="page-142-1"></span>**8.3.13 [ScheduleTableStatusType](#page-142-3)**

*Name* ScheduleTableStatusType

*Derived from* implementation\_specific

SCHEDULETABLE\_ STOPPED

SCHEDULETABLE\_

SCHEDULETABLE\_

SCHEDULETABLE\_ RUNNING\_AND\_ SYNCHRONOUS

RUNNING\_AND\_SYNCHRONOUS)

WAITING

RUNNING

<span id="page-142-2"></span>**8.3.14 [ScheduleTableStatusRefType](#page-142-5)**

*Name* ScheduleTableStatusRefType

*Type* [ScheduleTableStatusType\\*](#page-142-3)

<span id="page-142-3"></span>– –

– –

– –

– –

schedule table is not started (SCHEDULETABLE\_STOPPED) o The schedule table will be started after the end of currently running schedule table (schedule table was used in NextScheduleTable() service) (SCHEDULETABLE\_NEXT) o The schedule table uses explicit synchronization, has been started and is waiting for the global time. (SCHEDULETABLE\_WAITING) o The schedule table is running, but is currently not synchronous to a global time source (SCHEDULETABLE\_RUNNING) o The schedule table is running and is synchronous to a global time source (SCHEDULETABLE\_

SCHEDULETABLE\_NEXT – –

*Description* This type describes the status of a schedule. The status can be one of the following: o The

<span id="page-142-5"></span>5

143 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This data type identifies a schedule table.

**[SWS\_Os\_00783]** d

*Kind* Type

*Available via* Os.h

**[SWS\_Os\_00784]** d

*Kind* Type

*Available via* Os.h

**[SWS\_Os\_00785]** d

*Kind* Pointer

c*()*

*Range*

c*()*

4

<span id="page-143-2"></span>PRO\_IGNORE – – PRO\_TERMINATETASKISR – – PRO\_TERMINATEAPPL – –

PRO\_SHUTDOWN – – *Description* This data type identifies a value which controls further actions of the OS on return from the

NO\_RESTART – – *Description* This data type defines the use of a Restart Task after terminating an OS-Application.

144 of 335 Document ID 34: AUTOSAR\_SWS\_OS

– –

*Description* This data type points to a variable of the data type ScheduleTableStatusType.

*Available via* Os.h

**[SWS\_Os\_00787]** d

*Kind* Type

*Available via* Os.h

<span id="page-143-1"></span>**8.3.16 [RestartType](#page-143-3)**

*Available via* Os.h

<span id="page-143-3"></span>*Name* RestartType *Kind* Type

*Derived from* implementation\_specific

**[SWS\_Os\_00788]** d

<span id="page-143-0"></span>**8.3.15 [ProtectionReturnType](#page-143-2)**

*Name* ProtectionReturnType

*Derived from* implementation\_specific

PRO\_TERMINATEAPPL\_

*Range* RESTART – –

RESTART

protection hook.

c*()*

*Range*

c*()*

c*()*

<span id="page-144-0"></span>**8.3.17 [PhysicalTimeType](#page-144-5)**

*Name* PhysicalTimeType

*Derived from* implementation\_specific

<span id="page-144-5"></span>TICKS2<Unit>\_<Counter>().

OS\_CORE\_ID\_0..OS\_ CORE\_ID\_65533

logical CoreID

zero-based and consecutive.c*[\(SRS\\_Os\\_80011\)](#page-37-5)*

*Description* This data type is used for values returned by the conversion macro (see SWS\_Os\_00393) OS\_

*Description* CoreIdType is a scalar that allows identifying a single core. The CoreIdType shall represent the

<span id="page-144-3"></span>**[SWS\_Os\_00825]** dThe range of valid Core-IDs described by [CoreIdType](#page-144-4) shall be

*Description* SpinlockIdType identifies a spinlock instance and is used by the API functions: GetSpinlock,

145 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ReleaseSpinlock and TryToGetSpinlock.

<span id="page-144-6"></span>1..65535 – 0x01, 0x02, ...: identifies a

INVALID\_SPINLOCK 0 represents an invalid spinlock

<span id="page-144-4"></span>OS\_CORE\_ID\_MASTER – refers to the master core, may be

**[SWS\_Os\_00789]** d

*Kind* Type

*Available via* Os.h

<span id="page-144-1"></span>**8.3.18 [CoreIdType](#page-144-4)**

**[SWS\_Os\_00790]** d

*Name* CoreIdType *Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-144-2"></span>**8.3.19 [SpinlockIdType](#page-144-6)**

*Name* SpinlockIdType

**[SWS\_Os\_00791]** d

*Kind* Type *Derived from* scalar

*Available via* Os.h

c*()*

*Range*

c*()*

*Range*

c*()*

AUTOSAR CP R22-11

an alias for OS\_CORE\_ID\_<x>

– refers to logical core 0, core 1 etc.

spinlock instance

instance

<span id="page-145-4"></span>– Unable to occupy the spinlock

<span id="page-145-0"></span>**8.3.20 [TryToGetSpinlockType](#page-145-4)**

*Name* TryToGetSpinlockType

TRYTOGETSPINLOCK\_

TRYTOGETSPINLOCK\_

*Description* This data type identifies the idle mode behavior.

*Range* – Spinlock successfully occupied

*Range* IDLE\_NO\_HALT – the core does not perform any

*Range* 0..65534 – identifies a peripheral area *Description* AreaIdType identifies a peripheral area and is used by the API functions: ReadPeripheralX, Write

146 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-145-6"></span>PeripheralX and ModifyPeripheralX

*Description* The TryToGetSpinlockType indicates if the spinlock has been occupied or not.

SUCCESS

NOSUCCESS

*Kind* Enumeration

*Available via* Os.h

<span id="page-145-1"></span>**8.3.21 [IdleModeType](#page-145-5)**

<span id="page-145-5"></span>*Name* IdleModeType

**[SWS\_Os\_00793]** d

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-145-2"></span>**8.3.22 [AreaIdType](#page-145-6)**

**[SWS\_Os\_91000]** d

*Name* AreaIdType *Kind* Type *Derived from* scalar

*Available via* Os.h

c*()*

c*()*

c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-145-3"></span>**[SWS\_Os\_00792]** d

AUTOSAR CP R22-11

specific actions during idle time

<span id="page-146-0"></span>**8.4 Function definitions**

<span id="page-146-1"></span>**8.4.1 [GetApplicationID](#page-146-3)**

*Service Name* GetApplicationID

*Syntax* [ApplicationType](#page-138-4) GetApplicationID ( void )

which the executing Task/ISR/hook was configured.c*()*

*Syntax* [ApplicationType](#page-138-4) GetCurrentApplicationID (

void )

Classes 3 and 4 and in multi-core systems.c*()*

<span id="page-146-2"></span>**8.4.2 [GetCurrentApplicationID](#page-146-4)**

*Service Name* GetCurrentApplicationID

*Return value* [ApplicationType](#page-138-4) <identifier of running OS-Application> or

*Description* This service determines the OS-Application (a unique identifier has to be allocated to each application) where the caller originally belongs to (was configured to).

**[SWS\_Os\_00261]** d[GetApplicationID](#page-146-3) shall return the application identifier to

**[SWS\_Os\_00262]** dIf no OS-Application is running, [GetApplicationID](#page-146-3) shall return

**[SWS\_Os\_00514]** dAvailability of [GetApplicationID](#page-146-3): Available in Scalability

<span id="page-146-4"></span>5

147 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-146-3"></span>INVALID\_OSAPPLICATION

<span id="page-146-5"></span>**[SWS\_Os\_00016]** d

*Service ID [hex]* 0x00

*Available via* Os.h

INVALID\_OSAPPLICATION.c*()*

**[SWS\_Os\_00797]** d

*Service ID [hex]* 0x27

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

for details.

The availability of the following services is defined in table [7.4.](#page-118-3) The use of these services may be restricted depending on the context they are called from. See table [7.1](#page-72-3)

4

*Return value* [ApplicationType](#page-138-4) <identifier of the OS-Application> or INVALID\_OSAPPLICATION

**[SWS\_Os\_00798]** d[GetCurrentApplicationID](#page-146-4) shall return the application identi-

**[SWS\_Os\_00799]** dIf no OS-Application is running, [GetCurrentApplicationID](#page-146-4)

**[SWS\_Os\_00800]** dAvailability of [GetCurrentApplicationID](#page-146-4): Available in Scala-

INVALID\_ISR

**[SWS\_Os\_00263]** dIf called from category 2 ISR (or Hook routines called inside a category 2 ISR), [GetISRID](#page-147-1) shall return the identifier of the currently executing ISR.c

**[SWS\_Os\_00264]** dIf its caller is not a category 2 ISR (or Hook routines called inside

148 of 335 Document ID 34: AUTOSAR\_SWS\_OS

executing. Note that if the caller is not within a CallTrustedFunction() call the value is equal to

*Description* This service determines the OS-Application where the caller of the service is currently

the result of GetApplicationID().

fier in which the current Task/ISR/hook is executed.c*()*

shall return INVALID\_OSAPPLICATION.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

bility Classes 3 and 4.c*()*

<span id="page-147-0"></span>**8.4.3 [GetISRID](#page-147-1)**

**[SWS\_Os\_00511]** d

*Service Name* GetISRID

*Service ID [hex]* 0x01

*Available via* Os.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* [ISRType](#page-141-3) GetISRID (

<span id="page-147-1"></span>void )

*Return value* [ISRType](#page-141-3) <Identifier of running ISR> or

a category 2 ISR), [GetISRID](#page-147-1) shall return INVALID\_ISR.c*()*

*Description* This service returns the identifier of the currently executing ISR.

c*()*

**[SWS\_Os\_00515]** dAvailability of [GetISRID](#page-147-1): Available in all Scalability Classes.c*()*

<span id="page-148-1"></span>[TrustedFunctionIndexType](#page-139-6) FunctionIndex, [TrustedFunctionParameterRefType](#page-139-7) FunctionParams

*Description* A (trusted or non-trusted) OS-Application uses this service to call a trusted function

**[SWS\_Os\_00265]** dIf <FunctionIndex> is a defined function index, [CallTrusted-](#page-148-1)[Function](#page-148-1) shall call the function <FunctionIndex> out of a list of implementation specific trusted functions with the protection settings of the OS-Application which provides

• The called trusted function must conform to the following C prototype: void TRUSTED\_<name\_of\_the\_trusted\_service>( TrustedFunctionIndex Type,TrustedFunctionParameterRefType); (The arguments are the

• Normally, a user will not directly call this service, but it will be part of some stan-

• It is the duty of the called trusted function to check rights of passed parameters,

• It should be noted that the [CallTrustedFunction](#page-148-1) does not disable timing protection for the Task which called the service. This may lead to timing faults (calls of the [ProtectionHook](#page-198-1)) even inside of a trusted OS-Application. It is therefore recommended to use [CallTrustedFunction](#page-148-1) only for stateless functions (e.g.

149 of 335 Document ID 34: AUTOSAR\_SWS\_OS

FunctionParams Pointer to the parameters for the function - specified by the

NULL pointer has to be passed.

FunctionIndex - to be called. If no parameters are provided, a

E\_OS\_SERVICEID: No function defined for this index

<span id="page-148-0"></span>**8.4.4 [CallTrustedFunction](#page-148-1)**

*Service Name* CallTrustedFunction

*Syntax* [StatusType](#page-20-30) CallTrustedFunction (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

*Parameters (in)* FunctionIndex Index of the function to be called.

the trusted function AND shall return E\_OK after completion.c*()*

same as the arguments of [CallTrustedFunction](#page-148-1)).

especially if parameters are interpreted as out parameters.

functions which do not write or do not have internal states)

**[SWS\_Os\_00312]** dCaveats of [CallTrustedFunction](#page-148-1):

dard interface, e.g. a standard I/O interface.

)

<span id="page-148-2"></span>**[SWS\_Os\_00097]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Os\_00266]** dWhen [CallTrustedFunction](#page-148-1) calls the function <FunctionIndex>, that function shall be executed with the same processor mode, memory protection boundaries and the service protection limitations of the OS-Application to which it belongs. The notion of "current application" shall remain that of the calling Task or

Reaction to timing protection can be defined to terminate the OS-Application. If a Task is inside [CallTrustedFunction](#page-148-1) and Task rescheduling takes place within the same OS-Application, the newly running higher priority Task may cause timing protection and terminate the OS-Application, thus indirectly aborting the trusted function. To avoid this, the scheduling of other Tasks which belong to the same OS-Application as the caller needs to be restricted, as well as the availability of interrupts of the same OS-

**[SWS\_Os\_00565]** dWhen [CallTrustedFunction](#page-148-1) is called and the caller of [Call-](#page-148-1)[TrustedFunction](#page-148-1) is supervised with timing protection, the Operating System shall delay any timing protection errors until the [CallTrustedFunction](#page-148-1) returns to a [OsApplication](#page-220-1) with [OsTrustedApplicationDelayTimingViolationCall](#page-220-2) ==

**[SWS\_Os\_00564]** dIf such a violation is detected inside a nested call sequence of [CallTrustedFunction](#page-148-1) of a Task, the delay shall last until the return of [Call-](#page-148-1)[TrustedFunction](#page-148-1) to an [OsApplication](#page-220-1) with [OsTrustedApplicationDelay-](#page-220-2)

**[SWS\_Os\_00563]** dThe OperatingSystem shall not schedule any other Tasks which belong to the same OS-Application as the non-trusted caller of the service. It shall be done by priority ceiling. Also interrupts of Category 2 which belong to the same

**[SWS\_Os\_00364]** dIf [CallTrustedFunction](#page-148-1) calls the trusted function from a Category 2 ISR context, that function shall continue to run on the same interrupt priority and be allowed to call all system services defined for Category 2 ISR.c*()* See also table

**[SWS\_Os\_00365]** dIf [CallTrustedFunction](#page-148-1) calls the trusted function from a Task context, that function shall continue to run on the same priority and be allowed to call

**[SWS\_Os\_00292]** dIf the function index <FunctionIndex> in a call of [CallTrusted-](#page-148-1)[Function](#page-148-1) is undefined, [CallTrustedFunction](#page-148-1) shall return E\_OS\_SERVICEID.c

**[SWS\_Os\_00516]** dAvailability of [CallTrustedFunction](#page-148-1): Available in Scalability

150 of 335 Document ID 34: AUTOSAR\_SWS\_OS

all system services defined for Tasks.c*()* See also table in chapter [7.7.3.3.1.](#page-72-4)

OS-Application shall be disabled during the execution of the service.c*()*

c*()*

Category 2 ISR.c*()*

Application.

FALSE.c*()*

in chapter [7.7.3.3.](#page-72-1)

Classes 3 and 4.c*()*

*()*

[TimingViolationCall](#page-220-2) == FALSE.c*()*

<span id="page-150-0"></span>**8.4.5 [CheckISRMemoryAccess](#page-150-3)**

*Service Name* CheckISRMemoryAccess

)

*Syntax* [AccessType](#page-139-4) CheckISRMemoryAccess ( [ISRType](#page-141-3) ISRID,

<span id="page-150-3"></span>[MemoryStartAddressType](#page-141-4) Address,

ISRID ISR reference Address Start of memory area

Size Size of memory area

*Return value* [AccessType](#page-139-4) Value which contains the access rights to the memory area. *Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00267]** dIf the ISR reference <ISRID> in a call of [CheckISRMemoryAc](#page-150-3)[cess](#page-150-3) is valid, [CheckISRMemoryAccess](#page-150-3) shall return the access rights of the ISR on

**[SWS\_Os\_00313]** dIf an access right (e.g. "read") is not valid for the whole memory area specified in a call of [CheckISRMemoryAccess](#page-150-3), [CheckISRMemoryAccess](#page-150-3) shall

**[SWS\_Os\_00268]** dIf the ISR reference <ISRID> is not valid, [CheckISRMemoryAc-](#page-150-3)

**[SWS\_Os\_00517]** dAvailability of [CheckISRMemoryAccess](#page-150-3): Available in Scalability

<span id="page-150-2"></span>5

151 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[MemorySizeType](#page-141-5) Size

<span id="page-150-4"></span>**[SWS\_Os\_00512]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

the specified memory area.c*()*

yield no access regarding this right.c*()*

[cess](#page-150-3) shall yield no access rights.c*()*

<span id="page-150-1"></span>**8.4.6 [CheckTaskMemoryAccess](#page-150-2)**

*Service Name* CheckTaskMemoryAccess

)

*Syntax* [AccessType](#page-139-4) CheckTaskMemoryAccess (

[TaskType](#page-20-38) TaskID,

[MemorySizeType](#page-141-5) Size

[MemoryStartAddressType](#page-141-4) Address,

Classes 3 and 4.c*()*

<span id="page-150-5"></span>**[SWS\_Os\_00513]** d

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

TaskID Task reference Address Start of memory area

Size Size of memory area

*Return value* [AccessType](#page-139-4) Value which contains the access rights to the memory area. *Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00269]** dIf the Task reference <TaskID> in a call of [CheckTaskMemo](#page-150-2)[ryAccess](#page-150-2) is valid, [CheckTaskMemoryAccess](#page-150-2) shall return the access rights of the

**[SWS\_Os\_00314]** dIf an access right (e.g. "read") is not valid for the whole memory area specified in a call of [CheckTaskMemoryAccess](#page-150-2), [CheckTaskMemoryAccess](#page-150-2)

**[SWS\_Os\_00270]** dIf the Task reference <TaskID> in a call of [CheckTaskMemory-](#page-150-2)

**[SWS\_Os\_00518]** dAvailability of [CheckTaskMemoryAccess](#page-150-2): Available in Scalability

[Access](#page-150-2) is not valid, [CheckTaskMemoryAccess](#page-150-2) shall yield no access rights.c*()*

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

Classes 3 and 4c*()*

<span id="page-151-2"></span>**[SWS\_Os\_00256]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-151-0"></span>**8.4.7 [CheckObjectAccess](#page-151-1)**

*Service Name* CheckObjectAccess

*Syntax* [ObjectAccessType](#page-140-3) CheckObjectAccess (

void ...

)

<span id="page-151-1"></span>[ApplicationType](#page-138-4) ApplID, [ObjectTypeType](#page-140-2) ObjectType,

ApplID OS-Application identifier ObjectType Type of the following parameter

... The object to be examined

5

152 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Task on the specified memory area.c*()*

shall yield no access regarding this right.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

*Description* This service determines if the OS-Applications, given by ApplID, is allowed to use the IDs of a Task, Resource, Counter, Alarm or Schedule Table in API calls.

**[SWS\_Os\_00271]** dIf the OS-Application <ApplID> in a call of [CheckObjectAccess](#page-151-1) has access to the queried object, [CheckObjectAccess](#page-151-1) shall return ACCESS.c*()*

**[SWS\_Os\_00272]** dIf the OS-Application <ApplID> in a call of [CheckObjectAccess](#page-151-1) has no access to the queried object, [CheckObjectAccess](#page-151-1) shall return NO\_ACCESS.c

**[SWS\_Os\_00423]** dIf in a call of [CheckObjectAccess](#page-151-1) the object to be examined is not a valid object OR <ApplID> is invalid OR <ObjectType> is invalid THEN [CheckOb-](#page-151-1)

**[SWS\_Os\_00519]** dAvailability of [CheckObjectAccess](#page-151-1): Available in Scalability

NO\_ACCESS otherwise

*Return value* [ObjectAccessType](#page-140-3) ACCESS if the ApplID has access to the object

*Available via* Os.h

Classes 3 and 4.c*()*

<span id="page-152-2"></span>**[SWS\_Os\_00017]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

[jectAccess](#page-151-1) shall return NO\_ACCESS.c*()*

<span id="page-152-0"></span>**8.4.8 [CheckObjectOwnership](#page-152-1)**

*Service Name* CheckObjectOwnership

)

Application to which the object belongs.c*()*

*Syntax* [ApplicationType](#page-138-4) CheckObjectOwnership (

void ...

<span id="page-152-1"></span>[ObjectTypeType](#page-140-2) ObjectType,

... The object to be examined

*Description* This service determines to which OS-Application a given Task, ISR, Counter, Alarm or

*Return value* [ApplicationType](#page-138-4) <OS-Application>: the OS-Application to which the object Object

**[SWS\_Os\_00273]** dIf the object <ObjectType> specified in a call of [CheckObjec](#page-152-1)[tOwnership](#page-152-1) exists, [CheckObjectOwnership](#page-152-1) shall return the identifier of the OS-

153 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Type belongs or

INVALID\_OSAPPLICATION if the object does not exists

*Parameters (in)* ObjectType Type of the following parameter

Schedule Table belongs

c*()*

*()*

**[SWS\_Os\_00274]** dIf in a call of [CheckObjectOwnership](#page-152-1) the specified object <ObjectType> is invalid OR the argument of the type (the ". . .") is invalid OR the object does not belong to any OS-Application, [CheckObjectOwnership](#page-152-1) shall return INVALID\_

**[SWS\_Os\_00520]** dAvailability of [CheckObjectOwnership](#page-152-1): Available in Scalability

<span id="page-153-1"></span>[ScheduleTableType](#page-142-4) ScheduleTableID,

valid.

*Description* This service starts the processing of a schedule table at "Offset" relative to the "Now" value on

**[SWS\_Os\_00275]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-153-1) is not valid, [StartScheduleTableRel](#page-153-1) shall return

**[SWS\_Os\_00452]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-153-1) is implicitely synchronized ([OsScheduleTblSync-](#page-258-2)

**[SWS\_Os\_00332]** dIf <Offset> in a call of [StartScheduleTableRel](#page-153-1) is zero

**[SWS\_Os\_00276]** dIf the offset <Offset>) is greater than [OsCounterMaxAllowed-](#page-229-2)[Value](#page-229-2) of the underlying Counter minus the Initial Offset, [StartScheduleTableRel](#page-153-1)

154 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[Strategy](#page-258-2) = IMPLICIT), [StartScheduleTableRel](#page-153-1) shall return E\_OS\_ID.c*()*

Offset Number of ticks on the counter before the the schedule table processing is started

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_VALUE (only in EXTENDED status): Offset is greater than (OsCounterMaxAllowedValue - InitialOffset) or is equal to 0. E\_OS\_STATE: Schedule table was already started.

OSAPPLICATION.c*()*

<span id="page-153-2"></span>**[SWS\_Os\_00347]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

shall return E\_OS\_VALUE.c*()*

c*()*

E\_OS\_ID.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

Classes 3 and 4 and in multi-core systems.c*()*

*Syntax* [StatusType](#page-20-30) StartScheduleTableRel (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

the underlying counter.

[StartScheduleTableRel](#page-153-1) shall return E\_OS\_VALUE.c*()*

[TickType](#page-20-44) Offset

*Parameters (in)* ScheduleTableID Schedule table to be started

<span id="page-153-0"></span>**8.4.9 [StartScheduleTableRel](#page-153-1)**

*Service Name* StartScheduleTableRel

)

**[SWS\_Os\_00277]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-153-1) is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00278]** dIf the input parameters of [StartScheduleTableRel](#page-153-1) are valid and the state of ScheduleTable <ScheduleTableID> is SCHEDULETABLE\_STOPPED, then [StartScheduleTableRel](#page-153-1) shall start the processing of a ScheduleTable <ScheduleTableID>. The Initial Expiry Point shall be processed after <Offset> + Initial Offset ticks have elapsed on the underlying Counter. The state of <ScheduleTable ID> is set to SCHEDULETABLE\_RUNNING before the service returns to the caller.c*()*

**[SWS\_Os\_00521]** dAvailability of [StartScheduleTableRel](#page-153-1): Available in all Scala-

<span id="page-154-1"></span>[ScheduleTableType](#page-142-4) ScheduleTableID,

*Description* This service starts the processing of a schedule table at an absolute value "Start" on the

**[SWS\_Os\_00348]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableAbs](#page-154-1) is not valid, [StartScheduleTableAbs](#page-154-1) shall return

**[SWS\_Os\_00349]** dIf the <Start> in a call of [StartScheduleTableAbs](#page-154-1) is greater than the [OsCounterMaxAllowedValue](#page-229-2) of the underlying Counter, [StartSched-](#page-154-1)

155 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Start Absolute counter tick value at which the schedule table is started

than OsCounterMaxAllowedValue

E\_OS\_STATE: Schedule table was already started

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid E\_OS\_VALUE (only in EXTENDED status): "Start" is greater

[StartScheduleTableRel](#page-153-1) shall return E\_OS\_STATE.c*()*

bility Classes.c*()*

<span id="page-154-2"></span>**[SWS\_Os\_00358]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*()*

E\_OS\_ID.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-154-0"></span>**8.4.10 [StartScheduleTableAbs](#page-154-1)**

*Service Name* StartScheduleTableAbs

)

*Syntax* [StatusType](#page-20-30) StartScheduleTableAbs (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

underlying counter.

[uleTableAbs](#page-154-1) shall return E\_OS\_VALUE.c*()*

[TickType](#page-20-44) Start

*Parameters (in)* ScheduleTableID Schedule table to be started

**[SWS\_Os\_00350]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableAbs](#page-154-1) is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00351]** dIf the input parameters of [StartScheduleTableAbs](#page-154-1) are valid and <ScheduleTableID> is in the state SCHEDULETABLE\_STOPPED, [StartSched](#page-154-1)[uleTableAbs](#page-154-1) shall start the processing of ScheduleTable <ScheduleTableID> when the underlying Counter next equals <Start> and shall set the state of <Schedule

- SCHEDULETABLE\_RUNNING (for a non-synchronized / Explicitly synchronized

- SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (for implicitly synchronized

before returning to the user. (The Initial Expiry Point will be processed when the un-

**[SWS\_Os\_00522]** dAvailability of [StartScheduleTableAbs](#page-154-1): Available in all Scala-

<span id="page-155-1"></span>[ScheduleTableType](#page-142-4) ScheduleTableID

valid.

**[SWS\_Os\_00279]** dIf the ScheduleTable identifier <ScheduleTableID> in a call of [StopScheduleTable](#page-155-1) is not valid, [StopScheduleTable](#page-155-1) shall return E\_OS\_ID.c*()*

156 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This service cancels the processing of a schedule table immediately at any point while the

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not

E\_OS\_NOFUNC: Schedule table was already stopped

[StartScheduleTableAbs](#page-154-1) shall return E\_OS\_STATE.c*()*

derlying Counter next equals <Start>+Initial Offset).c*()*

TableID> to

ScheduleTable) OR

ScheduleTable)

bility Classes.c*()*

<span id="page-155-2"></span>**[SWS\_Os\_00006]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-155-0"></span>**8.4.11 [StopScheduleTable](#page-155-1)**

*Service Name* StopScheduleTable

*Syntax* [StatusType](#page-20-30) StopScheduleTable (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

*Parameters (in)* ScheduleTableID Schedule table to be stopped

schedule table is running.

)

**[SWS\_Os\_00280]** dIf the ScheduleTable with identifier <ScheduleTableID> is in state SCHEDULETABLE\_STOPPED when calling [StopScheduleTable](#page-155-1), [StopSched-](#page-155-1)

**[SWS\_Os\_00281]** dIf the input parameters of [StopScheduleTable](#page-155-1) are valid, [StopScheduleTable](#page-155-1)shall set the state of <ScheduleTableID> to SCHED-ULETABLE\_STOPPED and (stop the ScheduleTable <ScheduleTableID> from pro-

**[SWS\_Os\_00523]** dAvailability of [StopScheduleTable](#page-155-1): Available in all Scalability

<span id="page-156-2"></span>[ScheduleTableType](#page-142-4) ScheduleTableID\_From, [ScheduleTableType](#page-142-4) ScheduleTableID\_To

ScheduleTableID\_To Schedule table that provides its series of expiry points

ScheduleTableID\_To

not valid

**[SWS\_Os\_00282]** dIf the input parameter <ScheduleTableID\_From> or <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-156-2) is not valid, [NextScheduleTable](#page-156-2) shall

**[SWS\_Os\_00330]** dIf in a call of [NextScheduleTable](#page-156-2) ScheduleTable <Schedule TableID\_To> is driven by different Counter than ScheduleTable <ScheduleTable

**[SWS\_Os\_00283]** dIf the ScheduleTable <ScheduleTableID\_From> in a call of [NextScheduleTable](#page-156-2) is in state SCHEDULETABLE\_STOPPED OR in state SCHED-ULETABLE\_NEXT, [NextScheduleTable](#page-156-2) shall leave the state of <ScheduleTable\_

157 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ID\_From> then [NextScheduleTable](#page-156-2) shall return an error E\_OS\_ID.c*()*

From> and <ScheduleTable\_To> unchanged and return E\_OS\_NOFUNC.c*()*

*Description* This service switches the processing from one schedule table to another schedule table.

E\_OS\_ID (only in EXTENDED status): ScheduleTableID\_From or

E\_OS\_NOFUNC: ScheduleTableID\_From not started E\_OS\_STATE: ScheduleTableID\_To is started or next

*Parameters (in)* ScheduleTableID\_From Currently processed schedule table

[uleTable](#page-155-1) shall return E\_OS\_NOFUNC.c*()*

<span id="page-156-0"></span>**8.4.12 [NextScheduleTable](#page-156-2)**

*Service Name* NextScheduleTable

*Syntax* [StatusType](#page-20-30) NextScheduleTable (

*Return value* [StatusType](#page-20-30) E\_OK: No error

)

<span id="page-156-1"></span>**[SWS\_Os\_00191]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_00099\)](#page-35-10)*

return E\_OS\_ID.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

Classes.c*()*

cessing any further expiry points and) shall return E\_OK.c*()*

**[SWS\_Os\_00309]** dIf the ScheduleTable <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-156-2) is not in state SCHEDULETABLE\_STOPPED, [NextSched](#page-156-2)[uleTable](#page-156-2) shall leave the state of <ScheduleTable\_From> and <ScheduleTable\_To>

**[SWS\_Os\_00484]** dIf [OsScheduleTblSyncStrategy](#page-258-2) of <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-156-2) is not equal to the [OsScheduleTblSyncStrategy](#page-258-2) of <ScheduleTableID\_From> then [NextScheduleTable](#page-156-2) shall return E\_OS\_ID.c*()*

**[SWS\_Os\_00284]** dIf the input parameters of [NextScheduleTable](#page-156-2) are valid then [NextScheduleTable](#page-156-2) shall start the processing of ScheduleTable <ScheduleTableID\_To> <ScheduleTableID\_From>.FinalDelay ticks after the Final Expiry Point on <ScheduleTableID\_From> is processed and shall return E\_OK. [NextScheduleTable](#page-156-2) shall process the Initial Expiry Point on <ScheduleTableID\_To> at <ScheduleTableID\_ From>.Final Delay + <ScheduleTable\_To>.Initial Offset ticks after the Final Expiry Point

**[SWS\_Os\_00324]** dIf the input parameters of [NextScheduleTable](#page-156-2) are valid AND the <ScheduleTableID\_From> already has a "next" ScheduleTable then [NextSched](#page-156-2)[uleTable](#page-156-2)shall replace the previous "next" ScheduleTable with <ScheduleTableID\_To> and shall change the old "next" ScheduleTable state to SCHED-

**[SWS\_Os\_00505]** dIf [OsScheduleTblSyncStrategy](#page-258-2) of the ScheduleTables <ScheduleTableID\_From> and <ScheduleTableID\_To> in a call of [NextSched](#page-156-2)[uleTable](#page-156-2) is EXPLICIT and the Operating System module already synchronizes <ScheduleTableID\_From>, [NextScheduleTable](#page-156-2) shall continue synchonization after

**[SWS\_Os\_00453]** dIf the <ScheduleTableID\_From> in a call of [NextScheduleTable](#page-156-2) is stopped, [NextScheduleTable](#page-156-2) shall not start the "next" ScheduleTable and

**[SWS\_Os\_00524]** dAvailability of [NextScheduleTable](#page-156-2): Available in all Scalability

unchanged and return E\_OS\_STATE.c*()*

on <ScheduleTableID\_From> is processed .c*()*

the start of processing <ScheduleTableID\_To>.c*()*

change its state to SCHEDULETABLE\_STOPPED.c*()*

<span id="page-157-0"></span>**8.4.13 [StartScheduleTableSynchron](#page-157-2)**

*Service Name* StartScheduleTableSynchron

)

*Syntax* [StatusType](#page-20-30) StartScheduleTableSynchron (

[ScheduleTableType](#page-142-4) ScheduleTableID

<span id="page-157-2"></span>5

158 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ULETABLE\_STOPPED.c*()*

Classes.c*()*

<span id="page-157-1"></span>**[SWS\_Os\_00201]** d

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid

E\_OS\_STATE: Schedule table was already started

4

**[SWS\_Os\_00387]** dIf in a call of [StartScheduleTableSynchron](#page-157-2) the ScheduleTable <ScheduleTableID> is not valid OR the ScheduleTable <ScheduleTable ID> is not explicitly synchronized ([OsScheduleTblSyncStrategy](#page-258-2) != EXPLICIT)

**[SWS\_Os\_00388]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableSynchron](#page-157-2) is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00389]** dIf <ScheduleTableID> in a call of [StartScheduleTableSyn](#page-157-2)[chron](#page-157-2) is valid, [StartScheduleTableSynchron](#page-157-2) shall set the state of <Schedule TableID> to SCHEDULETABLE\_WAITING and start the processing of ScheduleTable <ScheduleTableID> after the synchronization count of the ScheduleTable is set via [SyncScheduleTable](#page-158-1). The Initial Expiry Point shall be processed when (Duration-SyncValue)+InitialOffset ticks have elapsed on the synchronization Counter where:

• SyncValue is the <Value> parameter passed to the [SyncScheduleTable](#page-158-1)

**[SWS\_Os\_00525]** dAvailability of [StartScheduleTableSynchron](#page-157-2): Available in

*Parameters (in)* ScheduleTableID Schedule table to be started

[StartScheduleTableSynchron](#page-157-2) shall return E\_OS\_ID.c*()*

[StartScheduleTableSynchron](#page-157-2) shall return E\_OS\_STATE.c*()*

• Duration is <ScheduleTableID>.[OsScheduleTableDuration](#page-251-0)

• InitialOffset is the shortest expiry point offset in <ScheduleTableID>

<span id="page-158-1"></span>[ScheduleTableType](#page-142-4) ScheduleTableID,

5

159 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This service starts an explicitly synchronized schedule table synchronously.

*Return value* [StatusType](#page-20-30) E\_OK: No Error

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11002\)](#page-35-0)*

c*()*

Scalability Classes 2 and 4.c*()*

<span id="page-158-0"></span>**8.4.14 [SyncScheduleTable](#page-158-1)**

*Service Name* SyncScheduleTable

*Syntax* [StatusType](#page-20-30) SyncScheduleTable (

)

[TickType](#page-20-44) Value

<span id="page-158-2"></span>**[SWS\_Os\_00199]** d

*Service ID [hex]* 0x0c

E\_OS\_ID (only in EXTENDED status): The ScheduleTableID was

table can not be synchronized (OsScheduleTblSyncStrategy not

E\_OS\_VALUE (only in EXETENDED status): The <Value> is out

E\_OS\_STATE: The state of schedule table <ScheduleTableID> is

4

set or

of range

equal to

*Description* This service provides the schedule table with a synchronization count and start synchronization.

**[SWS\_Os\_00454]** dIf the <ScheduleTableID> in a call of [SyncScheduleTable](#page-158-1) is not valid OR ScheduleTable can not be explicitely synchronized ([OsScheduleT](#page-258-2)[blSyncStrategy](#page-258-2) is not equal to EXPLICIT) [SyncScheduleTable](#page-158-1) shall return

**[SWS\_Os\_00455]** dIf the <Value> in a call of [SyncScheduleTable](#page-158-1) is greater or equal than the [OsScheduleTableDuration](#page-251-0), [SyncScheduleTable](#page-158-1) shall return

**[SWS\_Os\_00456]** dIf the state of the ScheduleTable <ScheduleTableID> in a call of [SyncScheduleTable](#page-158-1) is equal to SCHEDULETABLE\_STOPPED or SCHED-

**[SWS\_Os\_00457]** dIf the parameters in a call of [SyncScheduleTable](#page-158-1) are valid, [SyncScheduleTable](#page-158-1) shall provide the Operating System module with the current synchronization count for the given ScheduleTable. (It is used to synchronize the

**[SWS\_Os\_00526]** dAvailability of [SyncScheduleTable](#page-158-1): Available in Scalability

160 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ULETABLE\_NEXT [SyncScheduleTable](#page-158-1) shall return E\_OS\_STATE.c*()*

processing of the ScheduleTable to the synchronization Counter.)c*()*

Value The current value of the synchronization counter

not valid or schedule

OsScheduleTblSyncStrategy = IMPLICIT)

SCHEDULETABLE\_STOPPED

*Parameters (in)* ScheduleTableID Schedule table to be synchronized

*Return value* [StatusType](#page-20-30) E\_OK: No errors

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11002\)](#page-35-0)*

E\_OS\_ID.c*()*

E\_OS\_VALUE.c*()*

Classes 2 and 4.c*()*

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

<span id="page-160-0"></span>**8.4.15 [SetScheduleTableAsync](#page-160-1)**

*Service Name* SetScheduleTableAsync

[SyncScheduleTable](#page-158-1) call is made.c*()*

)

*Syntax* [StatusType](#page-20-30) SetScheduleTableAsync (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

*Description* This service stops synchronization of a schedule table.

<span id="page-160-1"></span>[ScheduleTableType](#page-142-4) ScheduleTableID

*Parameters (in)* ScheduleTableID Schedule table for which status is requested

**[SWS\_Os\_00362]** dIf [SetScheduleTableAsync](#page-160-1) is called for a running ScheduleTable, the Operating System module shall stop further synchronization until a

**[SWS\_Os\_00323]** dIf [SetScheduleTableAsync](#page-160-1) is called for a running ScheduleTable the Operating System module shall continue to process expiry points on

**[SWS\_Os\_00458]** dIf [OsScheduleTblSyncStrategy](#page-258-2) of <ScheduleTableID> in a call of [SetScheduleTableAsync](#page-160-1) is not equal to EXPLICIT OR if <ScheduleTable

**[SWS\_Os\_00483]** dIf the current state of the <ScheduleTableID> in a call of [SetScheduleTableAsync](#page-160-1) equals to SCHEDULETABLE\_STOPPED, SCHED-ULETABLE\_NEXT or SCHEDULETABLE\_WAITING then [SetScheduleTableAsync](#page-160-1)

**[SWS\_Os\_00300]** dIf the current state of <ScheduleTableID> in a call of [SetSched](#page-160-1)[uleTableAsync](#page-160-1) equals SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (or SCHEDULETABLE\_RUNNING) then [SetScheduleTableAsync](#page-160-1) shall set (or keep in case of SCHEDULETABLE\_RUNNING) the status of <ScheduleTableID> to SCHED-

**[SWS\_Os\_00527]** dAvailability of [SetScheduleTableAsync](#page-160-1): Available in Scalability

161 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ID> is invalid then [SetScheduleTableAsync](#page-160-1) shall return E\_OS\_ID.c*()*

<span id="page-160-2"></span>**[SWS\_Os\_00422]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

the ScheduleTable.c*()*

shall return E\_OS\_STATE.c*()*

ULETABLE\_RUNNING.c*()*

Classes 2 and 4.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

<span id="page-161-0"></span>**8.4.16 [GetScheduleTableStatus](#page-161-2)**

*Service Name* GetScheduleTableStatus

)

*Syntax* [StatusType](#page-20-30) GetScheduleTableStatus (

*Return value* [StatusType](#page-20-30) E\_OK: No Error

<span id="page-161-2"></span>[ScheduleTableType](#page-142-4) ScheduleTableID, [ScheduleTableStatusRefType](#page-142-5) ScheduleStatus

*Parameters (in)* ScheduleTableID Schedule table for which status is requested

*Description* This service queries the state of a schedule table (also with respect to synchronization).

**[SWS\_Os\_00289]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-161-2) is NOT started, [GetScheduleTableStatus](#page-161-2) shall pass back SCHEDULETABLE\_STOPPED via the reference parameter <ScheduleStatus>

**[SWS\_Os\_00353]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-161-2) was used in a [NextScheduleTable](#page-156-2) call AND waits for the end of the current ScheduleTable, [GetScheduleTableStatus](#page-161-2) shall return SCHEDULETABLE\_NEXT via the reference parameter <ScheduleStatus> AND shall re-

**[SWS\_Os\_00354]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-161-2) is configured with explicit synchronization AND <ScheduleTableID> was started with [StartScheduleTableSynchron](#page-157-2)AND no synchronization count was provided to the Operating System, [GetScheduleTableStatus](#page-161-2) shall return SCHEDULETABLE\_WAITING via the reference parameter <ScheduleStatus>

**[SWS\_Os\_00290]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-161-2) is started AND synchronous, [GetScheduleTa](#page-161-2)[bleStatus](#page-161-2) shall pass back SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS via the

**[SWS\_Os\_00291]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-161-2) is started AND NOT synchronous (deviation is not within the precision interval OR the ScheduleTable has been set asynchronous), [GetScheduleTableStatus](#page-161-2) shall pass back SCHEDULETABLE\_RUNNING via the ref-

162 of 335 Document ID 34: AUTOSAR\_SWS\_OS

reference parameter <ScheduleStatus> AND shall return E\_OK.c*()*

erence parameter ScheduleStatus AND shall return E\_OK.c*()*

*Parameters (out)* ScheduleStatus Reference to ScheduleTableStatusType

<span id="page-161-1"></span>**[SWS\_Os\_00227]** d

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* Os.h

AND shall return E\_OK.c*()*

AND shall return E\_OK.c*()*

c*[\(SRS\\_Os\\_11002\)](#page-35-0)*

turn E\_OK.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID (only in EXTENDED status): The CounterID was not valid or counter is implemented in hardware and can not be

incremented by software

**[SWS\_Os\_00285]** dIf the input parameter <CounterID> in a call of [Increment-](#page-162-1)[Counter](#page-162-1) is not valid OR the Counter is a hardware Counter, [IncrementCounter](#page-162-1)

<span id="page-162-3"></span>**[SWS\_Os\_00286]** dIf the input parameter of [IncrementCounter](#page-162-1) is valid, [Incre](#page-162-1)[mentCounter](#page-162-1) shall increment the Counter <CounterID> by one (if any alarm connected to this Counter expires, the given action, e.g. Task activation, is done) and

**[SWS\_Os\_00321]** dIf in a call of [IncrementCounter](#page-162-1) an error happens during the execution of an alarm action, e.g. E\_OS\_LIMIT caused by a Task activation, [Incre](#page-162-1)[mentCounter](#page-162-1) shall call the error hook(s), but the [IncrementCounter](#page-162-1) service itself

**[SWS\_Os\_00529]** dCaveats of [IncrementCounter](#page-162-1): If called from a Task,

**[SWS\_Os\_00530]** dAvailability of [IncrementCounter](#page-162-1): Available in all Scalability

163 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00293]** dIf the identifier <ScheduleTableID> in a call of [GetScheduleTa](#page-161-2)[bleStatus](#page-161-2) is NOT valid, [GetScheduleTableStatus](#page-161-2) shall return E\_OS\_ID.c*()*

**[SWS\_Os\_00528]** dAvailability of [GetScheduleTableStatus](#page-161-2): Available in all Scal-

ability Classes.c*()*

<span id="page-162-2"></span>**[SWS\_Os\_00399]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

shall return E\_OS\_ID.c*()*

shall return E\_OK.c*()*

Classes.c*()*

shall return E\_OK.c*[\(SRS\\_Os\\_11020\)](#page-36-13)*

rescheduling may take place.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-162-0"></span>**8.4.17 [IncrementCounter](#page-162-1)**

*Service Name* IncrementCounter

*Syntax* [StatusType](#page-20-30) IncrementCounter (

)

<span id="page-162-1"></span>[CounterType](#page-202-1) CounterID

*Parameters (in)* CounterID The Counter to be incremented

*Return value* [StatusType](#page-20-30) E\_OK: No errors

*Description* This service increments a software counter.

E\_OS\_ID (only in EXTENDED status): The <CounterID> was not

<span id="page-163-0"></span>**8.4.18 [GetCounterValue](#page-163-5)**

*Service Name* GetCounterValue

*Syntax* [StatusType](#page-20-30) GetCounterValue (

*Return value* [StatusType](#page-20-30) E\_OK: No errors

via <Value> and return E\_OK.c*[\(SRS\\_Frt\\_00033\)](#page-34-6)*

SOFTWARE the current "software" tick value is returned.c*()*

)

<span id="page-163-5"></span>[CounterType](#page-202-1) CounterID, TickRefType Value

*Parameters (in)* CounterID The Counter which tick value should be read

*Parameters (out)* Value Contains the current tick value of the counter

[Value](#page-163-5) is not valid, [GetCounterValue](#page-163-5) shall return E\_OS\_ID.c*()*

valid *Description* This service reads the current count value of a counter (returning either the hardware timer

**[SWS\_Os\_00376]** dIf the input parameter <CounterID> in a call of [GetCounter-](#page-163-5)

<span id="page-163-4"></span>**[SWS\_Os\_00377]** dIf the input parameter <CounterID> in a call of [GetCounter-](#page-163-5)[Value](#page-163-5) is valid, [GetCounterValue](#page-163-5) shall return the current tick value of the Counter

**[SWS\_Os\_00531]** dCaveats of [GetCounterValue](#page-163-5): Note that for counters of [Os-](#page-230-1)[CounterType](#page-230-1) = HARDWARE the real timer value (the - possibly adjusted - hardware value, see [\[SWS\\_Os\\_00384\]](#page-43-2)) is returned, whereas for counters of [OsCounterType](#page-230-1) =

**[SWS\_Os\_00532]** dAvailability of [GetCounterValue](#page-163-5): Available in all Scalability

5

164 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ticks if counter is driven by hardware or the software ticks when user drives counter).

<span id="page-163-2"></span>**[SWS\_Os\_00383]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* Os.h

c*[\(SRS\\_Frt\\_00025\)](#page-34-5)*

Classes.c*()*

<span id="page-163-1"></span>**8.4.19 [GetElapsedValue](#page-163-6)**

*Service Name* GetElapsedValue

*Syntax* [StatusType](#page-20-30) GetElapsedValue (

)

<span id="page-163-6"></span>[CounterType](#page-202-1) CounterID, TickRefType Value, TickRefType ElapsedValue

<span id="page-163-3"></span>**[SWS\_Os\_00392]** d

*Service ID [hex]* 0x11

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID (only in EXTENDED status): The CounterID was not

E\_OS\_VALUE (only in EXTENDED status): The given Value was

4

*Parameters (inout)* Value in: the previously read tick value of the counter out: the current

valid

not valid *Description* This service gets the number of ticks between the current tick value and a previously read tick

**[SWS\_Os\_00381]** dIf the input parameter <CounterID> in a call of [GetElapsed-](#page-163-6)

**[SWS\_Os\_00391]** dIf the <Value> in a call of [GetElapsedValue](#page-163-6) is larger than the max allowed value of the <CounterID>, [GetElapsedValue](#page-163-6) shall return

<span id="page-164-1"></span>**[SWS\_Os\_00382]** dIf the input parameters in a call of [GetElapsedValue](#page-163-6) are valid, [GetElapsedValue](#page-163-6) shall return the number of elapsed ticks since the given <Value>

**[SWS\_Os\_00460]** d[GetElapsedValue](#page-163-6) shall return the current tick value of the

**[SWS\_Os\_00533]** dCaveats of [GetElapsedValue](#page-163-6):If the timer already passed the <Value> value a second (or multiple) time, the result returned is wrong. The reason is

**[SWS\_Os\_00534]** dAvailability of [GetElapsedValue](#page-163-6): Available in all Scalability

5

165 of 335 Document ID 34: AUTOSAR\_SWS\_OS

tick value of the counter

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os.h

c*[\(SRS\\_Frt\\_00025\)](#page-34-5)*

E\_OS\_VALUE.c*()*

Classes.c*()*

<span id="page-164-2"></span>**[SWS\_Os\_00258]** d

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Parameters (in)* CounterID The Counter to be read

*Return value* [StatusType](#page-20-30) E\_OK: No errors

value.

Counter in the <Value> parameter.c*()*

<span id="page-164-0"></span>**8.4.20 [TerminateApplication](#page-164-3)**

*Service Name* TerminateApplication

)

*Parameters (out)* ElapsedValue The difference to the previous read value

[Value](#page-163-6) is not valid [GetElapsedValue](#page-163-6) shall return E\_OS\_ID.c*()*

value via <ElapsedValue> and shall return E\_OK.c*[\(SRS\\_Frt\\_00034\)](#page-34-7)*

that the service can not detect such a relative overflow.c*()*

*Syntax* [StatusType](#page-20-30) TerminateApplication (

<span id="page-164-3"></span>[ApplicationType](#page-138-4) Application, [RestartType](#page-143-3) RestartOption

4

status)

*Description* This service terminates the OS-Application to which the calling Task/Category 2 ISR/application

**[SWS\_Os\_00493]** dIf the input parameter <Application> in a call of [TerminateAp-](#page-164-3)

**[SWS\_Os\_00459]** dIf the <RestartOption> in a call of [TerminateApplication](#page-164-3) is

**[SWS\_Os\_00494]** dIf the input parameter <Application> in a call of [TerminateAp](#page-164-3)[plication](#page-164-3) is valid AND the caller belongs to a non-trusted OS-Application AND the caller does not belong to <Application> [TerminateApplication](#page-164-3) shall return

**[SWS\_Os\_00507]** dIf the state of <Application> in a call of [TerminateAp](#page-164-3)[plication](#page-164-3) is APPLICATION\_TERMINATED [TerminateApplication](#page-164-3) shall return

**[SWS\_Os\_00508]** dIf the state of <Application> in a call of [TerminateApplication](#page-164-3) is APPLICATION\_RESTARTING and the caller does not belong to the <Application>

**[SWS\_Os\_00548]** dIf the state of <Application> in a call of [TerminateApplication](#page-164-3) is APPLICATION\_RESTARTING AND the caller does belong to the <Application> AND the <RestartOption> is equal RESTART then [TerminateApplication](#page-164-3) shall return

<span id="page-165-0"></span>**[SWS\_Os\_00287]** dIf the parameters in a call of [TerminateApplication](#page-164-3) are valid and the above criteria are met [TerminateApplication](#page-164-3) shall terminate <Application> (i.e. to kill all Tasks, disable the interrupt sources of those ISRs which belong to the OS-Application and free all other OS resources associated with the application) AND shall activate the configured [OsRestartTask](#page-224-0) of <Application> if <RestartOption> equals RESTART. If no [OsRestartTask](#page-224-0) is configured, no restart shall happen.

166 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[plication](#page-164-3) is not valid [TerminateApplication](#page-164-3) shall return E\_OS\_ID.c*()*

Application The identifier of the OS-Application to be terminated. If the caller

RestartOption Either RESTART for doing a restart of the OS-Application or NO\_

RESTART (only in EXTENDED status)

terminating <Application>

<Application> (only in EXTENDED status)

belongs to <Application> the call results in a self termination.

E\_OS\_ID: <Application> was not valid (only in EXTENDED

E\_OS\_STATE: The state of <Application> does not allow

E\_OS\_VALUE: <RestartOption> was neither RESTART nor NO\_

E\_OS\_ACCESS: The caller does not have the right to terminate

RESTART if OS-Application shall not be restarted.

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

E\_OS\_ACCESS.c*()*

E\_OS\_STATE.c*()*

E\_OS\_STATE.c*()*

c*[\(SRS\\_Os\\_11022,](#page-36-3) [SRS\\_Os\\_11023\)](#page-36-4)*

*Return value* [StatusType](#page-20-30) E\_OK: No errors

specific error hook belongs.

invalid, [TerminateApplication](#page-164-3) shall return E\_OS\_VALUE.c*()*

then [TerminateApplication](#page-164-3) shall return E\_OS\_STATE.c*()*

*Parameters (in)*

If the <Application> is restarted, its state is set to APPLICATION\_RESTARTING otherwise to APPLICATION\_TERMINATED. If the caller belongs to <Application> [Termi](#page-164-3)[nateApplication](#page-164-3) shall not return, otherwise it shall return E\_OK.c*[\(SRS\\_Os\\_11023\)](#page-36-4)*

• If no applications are configured the implementation shall make sure that this

• Tasks and interrupts that are owned by a trusted application can terminate any OS-Application. Tasks and interrupts that are owned by a non-trusted application

Note: Although trusted OS-Application can be forcibly terminated by Tasks/Interrupts of other trusted OS-Applications it is not recommended. This may have further impacts, e.g. to users who are currently part of such an OS-Application via a [CallTrusted-](#page-148-1)

**[SWS\_Os\_00536]** dAvailability of [TerminateApplication](#page-164-3): Available in Scalability

state *Description* This service sets the own state of an OS-Application from APPLICATION\_RESTARTING to

**[SWS\_Os\_00497]** dIf the state of the OS-Application of the caller of [AllowAccess](#page-166-1) is

167 of 335 Document ID 34: AUTOSAR\_SWS\_OS

not APPLICATION\_RESTARTING [AllowAccess](#page-166-1) shall return E\_OS\_STATE.c*()*

E\_OS\_STATE:The OS-Application of the caller is in the wrong

**[SWS\_Os\_00535]** dCaveats of [TerminateApplication](#page-164-3):

can only terminate their owning OS-Application.

service is not available.

c*()*

[Function](#page-148-1) call.

Classes 3 and 4.c*()*

<span id="page-166-0"></span>**8.4.21 [AllowAccess](#page-166-1)**

<span id="page-166-1"></span>*Service Name* AllowAccess

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x13

*Available via* Os.h

c*()*

*Syntax* [StatusType](#page-20-30) AllowAccess ( void )

*Return value* [StatusType](#page-20-30) E\_OK: No errors

APPLICATION\_ACCESSIBLE.

<span id="page-166-2"></span>**[SWS\_Os\_00501]** d

E\_OS\_ID: <Application> is not valid (only in EXTENDED status)

**[SWS\_Os\_00498]** dIf the state of the OS-Application of the caller of [AllowAc](#page-166-1)[cess](#page-166-1) is APPLICATION\_RESTARTING, [AllowAccess](#page-166-1) shall set the state to APPLICA-TION\_ACCESSIBLE and allow other OS-Applications to access the configured objects

**[SWS\_Os\_00547]** dAvailability of [AllowAccess](#page-166-1): Available in Scalability Classes 3

of the callers OS-Application.c*()*

<span id="page-167-0"></span>**8.4.22 [GetApplicationState](#page-167-1)**

*Service Name* GetApplicationState

*Syntax* [StatusType](#page-20-30) GetApplicationState (

*Return value* [StatusType](#page-20-30) E\_OK: No errors

valid [GetApplicationState](#page-167-1) shall return E\_OS\_ID.c*()*

)

<span id="page-167-1"></span>[ApplicationType](#page-138-4) Application, [ApplicationStateRefType](#page-139-5) Value

*Parameters (out)* Value The current state of the application

*Description* This service returns the current state of an OS-Application.

*Parameters (in)* Application The OS-Application from which the state is requested

**[SWS\_Os\_00495]** dIf the <Application> in a call of [GetApplicationState](#page-167-1) is not

**[SWS\_Os\_00496]** dIf the parameters in a call of [GetApplicationState](#page-167-1) are valid, [GetApplicationState](#page-167-1) shall return the state of OS-Application <Application> in

**[SWS\_Os\_00537]** dAvailability of [GetApplicationState](#page-167-1): Available in Scalability

168 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-167-2"></span>**[SWS\_Os\_00499]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* Os.h

c*()*

<Value>.c*()*

Classes 3 and 4.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

and 4.c*()*

<span id="page-168-0"></span>**8.4.23 [GetNumberOfActivatedCores](#page-168-7)**

*Service Name* GetNumberOfActivatedCores

<span id="page-168-7"></span>macro.

*Syntax* uint32 GetNumberOfActivatedCores ( void )

*Return value* uint32 Number of cores running the AUTOSAR OS (see below) *Description* The function returns the number of cores running the AUTOSAR OS. This function might be a

c*[\(SRS\\_Os\\_80001\)](#page-36-7)* The function [GetNumberOfActivatedCores](#page-168-7) shall be callable from within a Task and an Category 2 ISR. Otherwise the behavior is unspecified.

<span id="page-168-3"></span>**[SWS\_Os\_00673]** dThe return value of [GetNumberOfActivatedCores](#page-168-7) shall be less

or equal to the configured value of [OsNumberOfCores](#page-244-2).c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

*Return value* [CoreIdType](#page-144-4) The return value is the unique ID of the core.

<span id="page-168-5"></span>**[SWS\_Os\_00675]** dThe function [GetCoreID](#page-168-6) shall return the unique logical CoreID of the core on which the function is called. The mapping of physical cores to logical Core

169 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-168-2"></span>**[SWS\_Os\_00672]** d

*Service ID [hex]* 0x15

*Available via* Os.h

<span id="page-168-1"></span>**8.4.24 [GetCoreID](#page-168-6)**

<span id="page-168-4"></span>**[SWS\_Os\_00674]** d

*Service Name* GetCoreID

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x16

*Available via* Os.h

c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

*Syntax* [CoreIdType](#page-144-4) GetCoreID (

<span id="page-168-6"></span>void )

*Description* The function returns a unique core identifier.

IDs is implementation specific.c*[\(SRS\\_Os\\_80001\)](#page-36-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

E\_OS\_ID: Core ID is invalid. E\_OS\_ACCESS: The function was called after starting the OS. E\_OS\_STATE: The Core is already

Return value of the function in standard status E\_OK: No Error

<span id="page-169-0"></span>**8.4.25 [StartCore](#page-169-8)**

<span id="page-169-2"></span>**[SWS\_Os\_00676]** d

*Service Name* StartCore

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Return value* None

*Available via* Os.h

returned.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-169-1"></span>**8.4.26 [GetSpinlock](#page-169-9)**

<span id="page-169-7"></span>**[SWS\_Os\_00686]** d

[StartCore](#page-169-8).c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

*Service Name* GetSpinlock

*Service ID [hex]* 0x19

*Syntax* [StatusType](#page-20-30) GetSpinlock (

)

c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void StartCore (

)

*Parameters (in)* CoreID Core identifier

the core.

the control of the AUTOSAR OS.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

E\_OS\_ACCESS and the core shall not be started.c*[\(SRS\\_Os\\_80006\)](#page-37-4)*

<span id="page-169-9"></span>[SpinlockIdType](#page-144-6) SpinlockId

<span id="page-169-8"></span>[CoreIdType](#page-144-4) CoreID, [StatusType\\*](#page-20-30) Status

*Parameters (out)* Status Return value of the function in extended status: E\_OK: No Error

*Description* It is not supported to call this function after StartOS(). The function starts the core specified by

<span id="page-169-3"></span>**[SWS\_Os\_00677]** dThe function [StartCore](#page-169-8) shall start one core that shall run under

<span id="page-169-4"></span>**[SWS\_Os\_00678]** dCalls to the [StartCore](#page-169-8) function after [StartOS](#page-20-11) shall return with

<span id="page-169-5"></span>**[SWS\_Os\_00679]** dIf the parameter CoreIDs refers to a core that was already started by the function [StartCore](#page-169-8) the related core is ignored and E\_OS\_STATE shall be

<span id="page-169-6"></span>**[SWS\_Os\_00681]** dThere is no call to the [ErrorHook](#page-20-25) if an error occurs during

5

170 of 335 Document ID 34: AUTOSAR\_SWS\_OS

activated.

the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this function StartOS shall be called on

E\_OS\_ID - In extended status: The SpinlockId is invalid E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a TASK on the same core. This would cause a

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while a TASK on the same core is holding a different spinlock in a way that may cause a deadlock. E\_OS\_ACCESS - In extended status: The spinlock cannot be

4

*Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

deadlock.

accessed.

successfully taken or an error has occurred. The spinlock mechanism is an active polling

*Description* GetSpinlock tries to occupy a spin-lock variable. If the function returns, either the lock is

mechanism. The function does not cause a de-scheduling.

<span id="page-170-0"></span>**[SWS\_Os\_00687]** dThe function [GetSpinlock](#page-169-9) shall occupy a spinlock. If the spinlock is already occupied the function shall busy wait until the spinlock becomes available.c

<span id="page-170-1"></span>**[SWS\_Os\_00688]** dThe function [GetSpinlock](#page-169-9) shall return E\_OK if no error was detected. The spinlock is now occupied by the calling Task/Category 2 ISR on the calling

<span id="page-170-2"></span>**[SWS\_Os\_00689]** dThe function [GetSpinlock](#page-169-9) shall return E\_OS\_ID if the parameter

<span id="page-170-3"></span>**[SWS\_Os\_00690]** dThe function [GetSpinlock](#page-169-9) shall return E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter Spinlock ID is already occupied by a Task/Category 2 ISR on the same core.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-170-4"></span>**[SWS\_Os\_00691]** dThe function [GetSpinlock](#page-169-9) shall return E\_OS\_NESTING\_DEADLOCK if the sequence by which multiple spinlocks are occupied at the same time on one core do not comply with the configured order.c

<span id="page-170-5"></span>**[SWS\_Os\_00692]** dThe function [GetSpinlock](#page-169-9) shall return E\_OS\_ACCESS if the accessing OS-Application was not listed in the configuration ([OsSpinlock](#page-259-3)).c*[\(SRS\\_Os\\_-](#page-38-1)*

<span id="page-170-6"></span>**[SWS\_Os\_00693]** dIt shall be allowed to call the function [GetSpinlock](#page-169-9) while inter-

<span id="page-170-7"></span>**[SWS\_Os\_00694]** dIt shall be allowed to call the function [GetSpinlock](#page-169-9) while a Re-

171 of 335 Document ID 34: AUTOSAR\_SWS\_OS

SpinlockID refers to a spinlock that does not exist.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*Return value* [StatusType](#page-20-30) E\_OK - In standard and extended status : No Error

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

rupts are disabled.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

source is occupied.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[80021\)](#page-38-1)*

core.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

E\_OS\_ID - In extended status: The SpinlockId is invalid. E\_OS\_STATE - In extended status: The Spinlock is not occupied

E\_OS\_ACCESS - In extended status: The Spinlock cannot be

E\_OS\_NOFUNC - In extended status: Attempt to release a spinlock while another spinlock (or resource) has to be released

<span id="page-171-0"></span>**8.4.27 [ReleaseSpinlock](#page-171-8)**

*Service Name* ReleaseSpinlock

*Syntax* [StatusType](#page-20-30) ReleaseSpinlock (

)

<span id="page-171-8"></span>[SpinlockIdType](#page-144-6) SpinlockId

*Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

by the TASK

TASK all spinlock variables that have been occupied with GetSpinlock() shall be released.

accessed.

before. *Description* ReleaseSpinlock releases a spinlock variable that was occupied before. Before terminating a

<span id="page-171-2"></span>**[SWS\_Os\_00696]** dThe function [ReleaseSpinlock](#page-171-8) shall release a spinlock that has been occupied by the same (calling) Task. If the related [GetSpinlock](#page-169-9) call used configured locks ([OsSpinlockLockMethod](#page-259-1)) the function shall also perform the undo

<span id="page-171-3"></span>**[SWS\_Os\_00697]** dThe function [ReleaseSpinlock](#page-171-8) shall return E\_OK if no error was detected. The spinlock is now free and can be occupied by the same or other Tasks.c

<span id="page-171-4"></span>**[SWS\_Os\_00698]** dThe function [ReleaseSpinlock](#page-171-8) shall return E\_OS\_ID if the pa-

<span id="page-171-5"></span>**[SWS\_Os\_00699]** dThe function [ReleaseSpinlock](#page-171-8) shall return E\_OS\_STATE if the parameter SpinlockID refers to a spinlock that is not occupied by the calling Task.c

<span id="page-171-6"></span>**[SWS\_Os\_00700]** dThe function [ReleaseSpinlock](#page-171-8) shall return E\_OS\_ACCESS if the Task has no access to the spinlock referred by the parameter SpinlockIDc*[\(SRS\\_Os\\_-](#page-38-1)*

<span id="page-171-7"></span>**[SWS\_Os\_00701]** dThe function [ReleaseSpinlock](#page-171-8) shall return E\_OS\_NOFUNC if the Task tries to release a spinlock while another spinlock (or Resource) has to be re-

172 of 335 Document ID 34: AUTOSAR\_SWS\_OS

leased before. No functionality shall be performed.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

rameter SpinlockID refers to a spinlock that does not exist.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

Before calling WaitEVENT all Spinlocks shall be released.

*Return value* [StatusType](#page-20-30) E\_OK - In standard and extended status: No Error

<span id="page-171-1"></span>**[SWS\_Os\_00695]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

of the used lock.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[80021\)](#page-38-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID - In extended status: The SpinlockId is invalid. E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a TASK on the same core. This would cause a

E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy a spinlock while holding a different spinlock in a way

E\_OS\_ACCESS - In extended status: The spinlock cannot be

<span id="page-172-0"></span>**8.4.28 [TryToGetSpinlock](#page-172-8)**

*Service Name* TryToGetSpinlock

*Syntax* [StatusType](#page-20-30) TryToGetSpinlock (

)

<span id="page-172-8"></span>[SpinlockIdType](#page-144-6) SpinlockId, [TryToGetSpinlockType\\*](#page-145-4) Success

*Parameters (out)* Success Returns if the lock has been occupied or not *Return value* [StatusType](#page-20-30) E\_OK - In standard and extended status: No Error

"Success" and returns with E\_OK.

OUT parameter "Success" shall be undefined.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

deadlock.

accessed.

<span id="page-172-2"></span>**[SWS\_Os\_00704]** dThe function [TryToGetSpinlock](#page-172-8) shall atomically test the availability of the spinlock and if available occupy it. The result of success is returned.c

<span id="page-172-3"></span>**[SWS\_Os\_00705]** dThe function [TryToGetSpinlock](#page-172-8) shall set the OUT parameter "Success" to TRYTOGETSPINLOCK\_SUCCESS if the spinlock was successfully occupied, and TRYTOGETSPINLOCK\_NOSUCCESS if not. In both cases E\_OK shall be re-

<span id="page-172-4"></span>**[SWS\_Os\_00706]** dIf the function [TryToGetSpinlock](#page-172-8) does not return E\_OK, the

<span id="page-172-5"></span>**[SWS\_Os\_00707]** dThe function [TryToGetSpinlock](#page-172-8) shall return E\_OS\_ID if the pa-

<span id="page-172-6"></span>**[SWS\_Os\_00708]** dThe function [TryToGetSpinlock](#page-172-8) shall return E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter Spinlock

<span id="page-172-7"></span>**[SWS\_Os\_00709]** dThe function [TryToGetSpinlock](#page-172-8) shall return E\_OS\_NESTING\_DEADLOCK if a Task tries to occupy a spinlock while holding a

173 of 335 Document ID 34: AUTOSAR\_SWS\_OS

rameter SpinlockID refers to a spinlock that does not exist.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

ID is already occupied by a Task on the same core.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

different spinlock in a way that may cause a deadlock.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*Description* TryToGetSpinlock has the same functionality as GetSpinlock with the difference that if the

that may cause a deadlock.

spinlock is already occupied by a TASK on a different core the function sets the OUT parameter

<span id="page-172-1"></span>**[SWS\_Os\_00703]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None

*Available via* Os.h

turned.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*[\(SRS\\_Os\\_80021\)](#page-38-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-173-5"></span>**[SWS\_Os\_00710]** dThe function [TryToGetSpinlock](#page-172-8) shall return E\_OS\_ACCESS if the Task has no access to the spinlock referred by the parameter SpinlockIDc*[\(SRS\\_-](#page-38-1)*

<span id="page-173-6"></span>**[SWS\_Os\_00711]** dIt shall be allowed to call the function [TryToGetSpinlock](#page-172-8) while

<span id="page-173-7"></span>**[SWS\_Os\_00712]** dIt shall be allowed to call the function [TryToGetSpinlock](#page-172-8) while

*Parameters (in)* Error <Error> needs to be a valid error code supported by the

*Description* After this service the OS on all AUTOSAR cores is shut down. Allowed at TASK level and ISR

<span id="page-173-2"></span>**[SWS\_Os\_00714]** dA synchronized shutdown shall be triggered by the API function

<span id="page-173-4"></span>**[SWS\_Os\_00716]** dIf [ShutdownAllCores](#page-173-8) is called from non trusted code the call

174 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-173-3"></span>**[SWS\_Os\_00715]** d[ShutdownAllCores](#page-173-8) shall not return.c*[\(SRS\\_Os\\_80007\)](#page-37-6)*

AUTOSAR OS.

level and also internally by the OS. The function will never return. The function will force other

*[Os\\_80021\)](#page-38-1)*

interrupts are disabled.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

a Resource is occupied.c*[\(SRS\\_Os\\_80021\)](#page-38-1)*

<span id="page-173-0"></span>**8.4.29 [ShutdownAllCores](#page-173-8)**

*Service Name* ShutdownAllCores

*Syntax* void ShutdownAllCores (

)

<span id="page-173-8"></span>[StatusType](#page-20-30) Error

cores into a shutdown.

<span id="page-173-1"></span>**[SWS\_Os\_00713]** d

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

c*[\(SRS\\_Os\\_80007,](#page-37-6) [SRS\\_BSW\\_00336\)](#page-29-0)*

[ShutdownAllCores](#page-173-8).c*[\(SRS\\_Os\\_80007\)](#page-37-6)*

shall be ignored.c*[\(SRS\\_Os\\_80007\)](#page-37-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-174-0"></span>**8.4.30 [ControlIdle](#page-174-8)**

*Service Name* ControlIdle

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_80022\)](#page-39-0)*

<span id="page-174-2"></span>**[SWS\_Os\_91013]** d

*Service ID [hex]* 0x28

*Sync/Async* Synchronous

*Service Name* ReadPeripheral8

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* [StatusType](#page-20-30) ControlIdle (

)

*Return value* [StatusType](#page-20-30) E\_OK: No Error

IDLE\_NO\_HALT.

tected and the parameters are validc*[\(SRS\\_Os\\_80023\)](#page-39-1)*

that core enters the idle mode.c*[\(SRS\\_Os\\_80023\)](#page-39-1)*

*Syntax* [StatusType](#page-20-30) ReadPeripheral8 (

)

<span id="page-174-7"></span>[AreaIdType](#page-145-6) Area, const uint8\* Address, uint8\* ReadValue

<span id="page-174-8"></span>[CoreIdType](#page-144-4) CoreID, [IdleModeType](#page-145-5) IdleMode

*Parameters (in)* CoreID selects the core which idle mode is set

IdleMode the mode which shall be performed during idle time

the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is

idleMode *Description* This API allows the caller to select the idle mode action which is performed during idle time of

<span id="page-174-4"></span>**[SWS\_Os\_00770]** dThe function [ControlIdle](#page-174-8) shall return E\_OK if no error was de-

<span id="page-174-5"></span>**[SWS\_Os\_00771]** dThe function [ControlIdle](#page-174-8) shall return E\_OS\_ID if the parameter CoreID or IdleMode is invalid (e.g. refered core does not exist; idle mode is not known).

<span id="page-174-6"></span>**[SWS\_Os\_00802]** dIf the core (given by CoreID) is already in another idle mode (different to the given IdleMode) the new IdleMode shall become effective the next time

5

175 of 335 Document ID 34: AUTOSAR\_SWS\_OS

In single core systems the check of CoreID shall be omitted.c*[\(SRS\\_Os\\_80023\)](#page-39-1)*

<span id="page-174-1"></span>**8.4.31 [ReadPeripheral8](#page-174-7), [ReadPeripheral16](#page-175-1), [ReadPeripheral32](#page-176-3)**

E\_OS\_ID (only EXTENDED status): Invalid core and/or invalid

<span id="page-174-3"></span>**[SWS\_Os\_00769]** d

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

(EXTENDED status)

(EXTENDED status)

the given

*Parameters (in)* Area hardware peripheral area reference

*Return value* [StatusType](#page-20-30) E\_OK No error

Address memory address

*Description* This service returns the content of a given memory location (<Address>).

*Parameters (out)* ReadValue content of the given memory location (<Address>)

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* Os.h

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ReadPeripheral16

*Syntax* [StatusType](#page-20-30) ReadPeripheral16 (

*Return value* [StatusType](#page-20-30) E\_OK No error

)

<span id="page-175-1"></span>[AreaIdType](#page-145-6) Area, const uint16\* Address, uint16\* ReadValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service returns the content of a given memory location (<Address>).

*Parameters (out)* ReadValue content of the given memory location (<Address>)

(EXTENDED status)

(EXTENDED status)

the given

176 of 335 Document ID 34: AUTOSAR\_SWS\_OS

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-175-0"></span>**[SWS\_Os\_91015]** d

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

<span id="page-176-2"></span>**[SWS\_Os\_91014]** d

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-176-1"></span>**[SWS\_Os\_91010]** d

*Service ID [hex]* 0x2b

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* WritePeripheral8

*Syntax* [StatusType](#page-20-30) WritePeripheral8 (

)

<span id="page-176-4"></span>[AreaIdType](#page-145-6) Area, uint8\* Address, uint8 WriteValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

5

177 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Parameters (out)* WriteValue value to be written at the memory address

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ReadPeripheral32

*Syntax* [StatusType](#page-20-30) ReadPeripheral32 (

*Return value* [StatusType](#page-20-30) E\_OK No error

)

<span id="page-176-3"></span>[AreaIdType](#page-145-6) Area, const uint32\* Address, uint32\* ReadValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service returns the content of a given memory location (<Address>).

<span id="page-176-0"></span>**8.4.32 [WritePeripheral8](#page-176-4), [WritePeripheral16](#page-177-2), [WritePeripheral32](#page-177-3)**

*Parameters (out)* ReadValue content of the given memory location (<Address>)

(EXTENDED status)

(EXTENDED status)

the given

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

(EXTENDED status)

(EXTENDED status)

the given

5

178 of 335 Document ID 34: AUTOSAR\_SWS\_OS

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

the given

*Description* This service writes the <value> to a given memory location (<memory address>).

(EXTENDED status)

(EXTENDED status)

*Return value* [StatusType](#page-20-30) E\_OK No error

*Available via* Os.h

*Service ID [hex]* 0x2c

*Parameters (inout)* None

*Available via* Os.h

*Service ID [hex]* 0x2d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* WritePeripheral32

*Syntax* [StatusType](#page-20-30) WritePeripheral32 (

)

<span id="page-177-3"></span>[AreaIdType](#page-145-6) Area, uint32\* Address, uint32 WriteValue

*Parameters (in)* Area hardware peripheral area reference

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-177-0"></span>**[SWS\_Os\_91011]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* WritePeripheral16

*Syntax* [StatusType](#page-20-30) WritePeripheral16 (

*Return value* [StatusType](#page-20-30) E\_OK No error

)

<span id="page-177-2"></span>[AreaIdType](#page-145-6) Area, uint16\* Address, uint16 WriteValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service writes the <value> to a given memory location (<memory address>).

*Parameters (out)* WriteValue value to be written at the memory address

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-177-1"></span>**[SWS\_Os\_91012]** d

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

(EXTENDED status)

(EXTENDED status)

the given

<span id="page-178-0"></span>**8.4.33 [ModifyPeripheral8](#page-178-2), [ModifyPeripheral16](#page-179-2), [ModifyPeripheral32](#page-179-3)**

Area hardware peripheral area reference

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

(EXTENDED status)

(EXTENDED status)

the given

179 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

Address memory address

*Return value* [StatusType](#page-20-30) E\_OK No error

*Parameters (out)* WriteValue content of the given memory location (<Address>)

*Description* This service writes the <value> to a given memory location (<memory address>).

*Parameters (inout)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-178-1"></span>**[SWS\_Os\_91016]** d

*Service ID [hex]* 0x2e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ModifyPeripheral8

*Syntax* [StatusType](#page-20-30) ModifyPeripheral8 (

*Return value* [StatusType](#page-20-30) E\_OK No error

)

<span id="page-178-2"></span>[AreaIdType](#page-145-6) Area, uint8\* Address, uint8 Clearmask, uint8 Setmask

<span id="page-179-1"></span>**[SWS\_Os\_91018]** d

*Service ID [hex]* 0x35

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Service ID [hex]* 0x2f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ModifyPeripheral32

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-179-0"></span>**[SWS\_Os\_91017]** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ModifyPeripheral16

*Syntax* [StatusType](#page-20-30) ModifyPeripheral16 (

*Return value* [StatusType](#page-20-30) E\_OK No error

*Syntax* [StatusType](#page-20-30) ModifyPeripheral32 (

)

<span id="page-179-3"></span>[AreaIdType](#page-145-6) Area, uint32\* Address, uint32 Clearmask, uint32 Setmask

)

<span id="page-179-2"></span>[AreaIdType](#page-145-6) Area, uint16\* Address, uint16 Clearmask, uint16 Setmask

Area hardware peripheral area reference

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

(EXTENDED status)

(EXTENDED status)

the given

Area hardware peripheral area reference

5

180 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

Address memory address

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

the given

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

(EXTENDED status)

(EXTENDED status)

ClearPending Defines whether the pending flag shall be cleared (TRUE) or not

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

ISR passed in ISRID (Service Protection)

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling application is not the owner of the

(FALSE).

*Description* Enables the interrupt source by modifying the interrupt controller registers. Additionally it may

181 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(EXTENDED status)

(EXTENDED status)

*Return value* [StatusType](#page-20-30) E\_OK No error

*Available via* Os.h

<span id="page-180-0"></span>**8.4.34 [EnableInterruptSource](#page-180-2)**

*Service Name* EnableInterruptSource

<span id="page-180-2"></span>)

*Syntax* [StatusType](#page-20-30) EnableInterruptSource ( [ISRType](#page-141-3) ISRID, boolean ClearPending

*Return value* [StatusType](#page-20-30) E\_OK No error.

*Parameters (in)* ISRID The ID of a category 2 ISR.

clear the interrupt pending flag

c*[\(SRS\\_Os\\_11005\)](#page-35-2)*

<span id="page-180-1"></span>**[SWS\_Os\_91020]** d

*Service ID [hex]* 0x31

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

ISR passed in ISRID (Service Protection)

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling application is not the owner of the

(EXTENDED status)

(EXTENDED status)

ISR passed in ISRID (Service Protection)

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling application is not the owner of the

(EXTENDED status)

(EXTENDED status)

<span id="page-181-0"></span>**8.4.35 [DisableInterruptSource](#page-181-4)**

*Service Name* DisableInterruptSource

<span id="page-181-4"></span>)

*Syntax* [StatusType](#page-20-30) DisableInterruptSource ( [ISRType](#page-141-3) ISRID

*Return value* [StatusType](#page-20-30) E\_OK No error.

*Parameters (in)* ISRID The ID of a category 2 ISR.

*Description* Disables the interrupt source by modifying the interrupt controller registers.

<span id="page-181-2"></span>**[SWS\_Os\_91019]** d

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

<span id="page-181-1"></span>**8.4.36 [ClearPendingInterrupt](#page-181-5)**

*Service Name* ClearPendingInterrupt

<span id="page-181-5"></span>)

*Syntax* [StatusType](#page-20-30) ClearPendingInterrupt ( [ISRType](#page-141-3) ISRID

*Return value* [StatusType](#page-20-30) E\_OK No error.

*Parameters (in)* ISRID The ID of a category 2 ISR.

*Description* Clears the interrupt pending flag by modifying the interrupt controller registers.

182 of 335 Document ID 34: AUTOSAR\_SWS\_OS

c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

<span id="page-181-3"></span>**[SWS\_Os\_91021]** d

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c*[\(SRS\\_Os\\_11011\)](#page-36-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-182-0"></span>**8.4.37 [ActivateTaskAsyn](#page-182-5)**

*Service Name* ActivateTaskAsyn

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ActivateTaskAsyn (

)

support OS-Applications.c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

calls to error hooks are dropped and no reporting is done.

<span id="page-182-6"></span>[TaskType](#page-20-38) id, [EventMaskType](#page-20-43) m

*Parameters (in)* id The id of the task to be activated

m Mask of the events to be set

*Description* Asynchronous version of the SetEvent() function. Intended to be used for cross core event

183 of 335 Document ID 34: AUTOSAR\_SWS\_OS

setting. Possible errors are not returned to the caller, but may be reported via error hooks.

<span id="page-182-5"></span>[TaskType](#page-20-38) id

*Parameters (in)* id The id of the task to be activated

*Description* Asynchronous version of the ActivateTask() function. Intended to be used for cross core task

<span id="page-182-2"></span>**[SWS\_Os\_00818]** dAvailability of [ActivateTaskAsyn](#page-182-5): Available in systems which

Note: If during the Task activation an error occurs, and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

activation. Possible errors are not returned to the caller, but may be reported via error hooks.

<span id="page-182-3"></span>**[SWS\_Os\_91022]** d

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

<span id="page-182-1"></span>**8.4.38 [SetEventAsyn](#page-182-6)**

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

*Service Name* SetEventAsyn

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void SetEventAsyn (

)

<span id="page-182-4"></span>**[SWS\_Os\_91023]** d

c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

<span id="page-183-4"></span>**[SWS\_Os\_00819]** dAvailability of [SetEventAsyn](#page-182-6): Available in systems which support

Note: If during the event setting an error occurs and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

<span id="page-183-5"></span>**[SWS\_Os\_00827]** dIf an ImplementationDataType is defined with the typeEmitter empty or set to RTE and is used for IOC communication, the IOC shall include Rte\_

<span id="page-183-6"></span>**[SWS\_Os\_00828]** dIf an ImplementationDataType is defined with the typeEmitter != RTE and does end with ".h" and is used for IOC communication, the IOC shall

Name Communication Type Errorname / Value Annotation IOC\_E\_OK All, SND/RCV Std\_ReturnType RTE\_E\_OK / 0 No error occurred IOC\_E\_LENGTH Queued SND Std\_ReturnType RTE\_E\_LIMIT / 130 In case of "event"

5

184 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OS-Applications.c*[\(SRS\\_Os\\_80015\)](#page-37-7)*

<span id="page-183-0"></span>**8.5 IOC**

c*()*

None

<span id="page-183-1"></span>**8.5.1 Imported types**

**[SWS\_Os\_91029]** d

Type.hc*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-183-2"></span>**8.5.2 Type definitions**

<span id="page-183-3"></span>**8.5.3 Constants**

calls to error hooks are dropped and no reporting is done.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

include specified header file.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

In this chapter all types included from the following modules are listed:

AUTOSAR CP R22-11

(queued) semantic, the internal buffer within the IOC communication service is too small for the requested transmission size.

Std\_ReturnType RTE\_E\_LIMIT / 130 In case of "event"

RTE\_E\_LOST\_DATA /

4

Std\_ReturnType Overlayed Error

Std\_ReturnType RTE\_E\_NO\_DATA /

<span id="page-184-2"></span>**[SWS\_Os\_00805] :** dThe optional length parameter of the API shall be generated if the VariableDataPrototype is of type dynamic and no size indicator is used in the according

5

185 of 335 Document ID 34: AUTOSAR\_SWS\_OS

64

131

IOC\_E\_LIMIT Queued

IOC\_E\_LOST\_DATA Queued

IOC\_E\_NO\_DATA Queued

<span id="page-184-0"></span>**8.5.4 Function definitions**

<span id="page-184-1"></span>**8.5.4.1 [IocInit](#page-184-3) (DRAFT)**

**[SWS\_Os\_91026]**{DRAFT} d

*Service Name* IocInit (draft) *Syntax* void IocInit (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x35

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

SND

RCV

RCV

ApplicationArrayDataType.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-184-3"></span>void )

AUTOSAR CP R22-11

(queued) semantic, the internal buffer within the IOC communication service is full (Case: Receiver slower than sender). This error produces additionally an Overlayed Error on the receiver side at the next data reception.

In case of "event" (queued) semantic, this Overlayed Error indicates that the IOC service refuses an [IocSend](#page-185-2) request due to internal buffer overflow.

In case of "event" (queued) semantic, no data is available for reception.

4

The [IocWrite](#page-186-3) API call is generated for "data" (unqueued) semantics and the [Ioc-](#page-185-2)

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

\*pStr\_Value);

communication service.

unidirectional 1:1 or N:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1 communication, it shall

numberOfBytesIN (optional) number of bytes to be send

reception.

*Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

186 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

(if called from different runnable entities that belong to the same sender), but different functions

IN Data value to be sent over a communication identified by the <Ioc

elements and by reference for all other types.

Id>. The parameter will be passed by value for primitive data

Example: Std\_ReturnType IocSend\_RTE\_25 (const uint32 UI\_ Value); Std\_ReturnType IocSend\_RTE\_42 (const TASKParams3

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_ LOST\_DATA Overlayed Error on the receiver side at the next data

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

internal buffer or is equal zero, so no data is send.

*Description* This service initializes the data structures of the IOC. **Tags:** atp.Status=draft

[Send](#page-185-2) API call is generated for "event" (queued) semantics.

*Syntax* Std\_ReturnType IocSend\_<IocId>[\_<SenderId>] (

[uint16 numberOfBytesIN]

<Data> IN,

can be called in parallel.

different cores.

<span id="page-185-2"></span>be omitted.

*Service Name* IocSend\_<IocId>[\_<SenderId>]

)

*Available via* Ioc.h

<span id="page-185-0"></span>**8.5.4.2 [IocSend](#page-185-2)/[IocWrite](#page-186-3)**

<span id="page-185-1"></span>**[SWS\_Os\_00718]** d

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*Parameters (in)*

*Sync/Async* Asynchronous

c*()*

**[SWS\_Os\_91003]** d

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

<span id="page-186-3"></span>c*()*

**General:**

medium.

*[80020\)](#page-38-0)*

*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* IocWrite\_<IocId>[\_<SenderId>]

)

*Syntax* Std\_ReturnType IocWrite\_<IocId>[\_<SenderId>] (

[uint16 numberOfBytesIN]

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

\*pStr\_Value);

communication service.

unidirectional 1:1 or N:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1 communication, it shall

<numberOfBytesIN> specifies the size of the data to be transmitted (in bytes).

numberOfBytesIN (optional) number of bytes to be send

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

*Description* Performs an "explicit" sender-receiver transmission of data elements with "data" semantic for a

<span id="page-186-0"></span>**[SWS\_Os\_00719]** d[IocSend](#page-185-2)/[IocWrite](#page-186-3) is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return from execution.c

<span id="page-186-1"></span>**[SWS\_Os\_00720]** dThe [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall not return until the data given in parameter have been completely physically sent over the communication

For example in case of communication over shared RAM, an [IocSend](#page-185-2)/[IocWrite](#page-186-3) shall return when all data have been copied in the target shared RAM.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-186-2"></span>**[SWS\_Os\_00721]** dIn case of "event" (queued) semantic, the [IocSend](#page-185-2) function shall guarantee the order of delivery. In case of senders from different cores, the order in which messages are received will be determined by the implementation.c*[\(SRS\\_Os\\_-](#page-38-0)*

187 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(if called from different runnable entities that belong to the same sender), but different functions

IN Data value to be sent over a communication identified by the <Ioc

elements and by reference for all other types.

Id>. The parameter will be passed by value for primitive data

Example: Std\_ReturnType IocWrite\_RTE\_25 (const uint32 UI\_ Value); Std\_ReturnType IocWrite\_RTE\_42 (const TASKParams3

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

internal buffer or is equal zero, so no data is send.

<Data> IN,

can be called in parallel.

different cores.

be omitted.

<span id="page-187-0"></span>**[SWS\_Os\_00722]** dThe [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall support mechanism to

The [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall solve the crossing of the protection boundaries of OS-Applications. It has to be generated in case of intra-core and inter-core commu-

**[SWS\_Os\_00820]** dThe [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall be wrapped with the mem-

where <IE> is the shortName of the sending [OsApplication](#page-220-1) configured in [OsIoc-](#page-272-0)[SendingOsApplicationRef](#page-272-0) of the respective [OsIocCommunication](#page-270-2) channel.c*()*

<span id="page-187-1"></span>**[SWS\_Os\_00723]** dThe IN <Data> parameter of the [IocSend](#page-185-2)/[IocWrite](#page-186-3) function

by value for primitive data types, as an pointer to the array base type for arrays and by

<span id="page-187-2"></span>**[SWS\_Os\_00724]** dFor data passed as an pointer to the array base type or by reference, the [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall guarantee upon return that the parameter

<span id="page-187-3"></span>**[SWS\_Os\_00725]** dThe [IocSend](#page-185-2)/[IocWrite](#page-186-3) function shall return IOC\_E\_OK if the

<span id="page-187-4"></span>**[SWS\_Os\_00726]** dIn case of "event" semantic the [IocSend](#page-185-2) function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer became full (Case: Receiver is

If this error occurs the IOC internal buffer could not be filled with the parameter. In that case this error shall produce an IOC\_E\_LOST\_DATAOverlayed Error on the receiver

<span id="page-187-5"></span>**[SWS\_Os\_00727]** dIn case of "event" semantic the IOC shall configure its internal transmission buffer size with the value of the attribute [OsIocBufferLength](#page-270-3).c*[\(SRS\\_-](#page-38-0)*

188 of 335 Document ID 34: AUTOSAR\_SWS\_OS

data was passed successfully to the communication service.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

slower than sender or/and configured internal IOC buffer size is too small).

side at the next data reception (s. SWS\_Os\_00745).c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

guarantee data-Integrity during transmission.

nication.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

3

5

**Parameters:**

shall be passed

**Returned values:**

**Internal structures:**

*[Os\\_80020\)](#page-38-0)*

ory allocation keywords mechanism

<sup>2</sup> #include "Os\_MemMap.h"

<sup>7</sup> #include "Os\_MemMap.h"

<sup>4</sup> <IocSend, IocWrite>

<sup>1</sup> #define OS\_<IE>\_START\_SEC\_CODE

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_CODE

reference for all other types.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

is safe for re-use.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-188-0"></span>**8.5.4.3 [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2)**

*Service Name* IocSendGroup\_<IocId>

<span id="page-188-1"></span>**[SWS\_Os\_00728]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*Parameters (in)*

*Sync/Async* Asynchronous

The [IocWriteGroup](#page-189-2) API call is generated for "data" (unqueued) semantics and the

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

(if called from different runnable entities that belong to the same sender), but different functions

communication identified by the <IocId>. The parameters will be passed by value for simple data elements and by reference for all

Std\_ReturnType IocSendGroup\_RTE\_G1 (const uint32 UI\_ Value1, const uint16 Value2, const uint8 Value3, const uint16

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_ LOST\_DATA Overlayed Error on the receiver side at the next data

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is

IN1 List of parameters with data values to be sent over a

numberOfBytesIN1 (optional) number of bytes for parameter IN1 to be send.

communication service.

unidirectional 1:1 communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to be transmitted

This API involves a group of data elements which values are specified in parameter.

other types. Example:

Value4);

–

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

reception.

send. *Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

189 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[IocSendGroup](#page-188-2) API call is generated for "event" (queued) semantics.

[uint16 numberOfBytesIN1],

[uint16 numberOfBytesIN2],

*Syntax* Std\_ReturnType IocSendGroup\_<IocId> ( <Data1> IN1,

<Data2> IN2,

can be called in parallel.

IN2 – numberOfBytesIN2 –

... )

cores.

data elements.

<span id="page-188-2"></span>(in bytes) for parameter <IN<x>>.

**[SWS\_Os\_91004]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

execution.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-189-2"></span>c*()*

**General:**

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* IocWriteGroup\_<IocId>

*Syntax* Std\_ReturnType IocWriteGroup\_<IocId> ( <Data1> IN1,

<Data2> IN2,

can be called in parallel.

IN2 – numberOfBytesIN2 –

... )

cores.

data elements.

(in bytes) for parameter <IN<x>>.

[uint16 numberOfBytesIN1],

[uint16 numberOfBytesIN2],

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

(if called from different runnable entities that belong to the same sender), but different functions

communication identified by the <IocId>. The parameters will be passed by value for simple data elements and by reference for all

Std\_ReturnType IocWriteGroup\_RTE\_G1 (const uint32 UI\_ Value1, const uint16 Value2, const uint8 Value3, const uint16

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is

IN1 List of parameters with data values to be sent over a

numberOfBytesIN1 (optional) number of bytes for parameter IN1 to be send.

communication service.

This API involves a group of data elements which values are specified in parameter.

unidirectional 1:1 communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to be transmitted

other types. Example:

Value4);

–

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

send. *Description* Performs an "explicit" sender-receiver transmission of data elements with "data" semantic for a

<span id="page-189-0"></span>**[SWS\_Os\_00729]** d[IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) is asynchronous in that way it shall not have to wait for the reception of the data on the receiving side to return from

<span id="page-189-1"></span>**[SWS\_Os\_00730]** dThe [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall not return until the data given in parameter have been completely physically sent over the com[m](#page-188-2)unication medium. For example in case of communication over shared RAM, an

190 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) shall return when all data have been copied in the

<span id="page-190-0"></span>**[SWS\_Os\_00731]** dIn case of "event" semantic, the [IocSendGroup](#page-188-2) function shall

<span id="page-190-1"></span>**[SWS\_Os\_00732]** dThe [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall support

The [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall solve the crossing of the protection boundaries of OS-Applications. It has to be generated in case of intra-core and

**[SWS\_Os\_00821]** dThe [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall be wrapped

where <IE> is the shortName of the sending [OsApplication](#page-220-1) configured in [OsIoc-](#page-272-0)[SendingOsApplicationRef](#page-272-0) of the respective [OsIocCommunication](#page-270-2) channel.c*()*

<span id="page-190-2"></span>**[SWS\_Os\_00733]** dThe IN <DataN> parameters of the [IocSendGroup](#page-188-2)/[IocWrite-](#page-189-2)[Group](#page-189-2) function shall be passed by values for primitive data types, as pointer to the array base type for arrays and by references for all other types.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-190-3"></span>**[SWS\_Os\_00734]** dFor data passed as an pointer to the array base type or by reference, the [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall guarantee upon return that

<span id="page-190-4"></span>**[SWS\_Os\_00735]** dThe [IocSendGroup](#page-188-2)/[IocWriteGroup](#page-189-2) function shall return IOC\_ E\_OK if the data was passed successfully to the communication service.c*[\(SRS\\_Os\\_-](#page-38-0)*

<span id="page-190-5"></span>**[SWS\_Os\_00736]** dIn case of "event" semantic the [IocSendGroup](#page-188-2) function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer got full (Case: Receiver is

If this error occurs the IOC Internal buffer could not be filled with the parameter. In that case this error produces an IOC\_E\_LOST\_DATAOverlayed Error on the receiver side

191 of 335 Document ID 34: AUTOSAR\_SWS\_OS

slower than sender or/and configured internal IOC buffer size is too small).

target shared RAM.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

guarantee the order of delivery.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

inter-core communication.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<sup>1</sup> #define OS\_<IE>\_START\_SEC\_CODE

<sup>4</sup> <IocSendGroup, IocWriteGroup>

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_CODE

<sup>2</sup> #include "Os\_MemMap.h"

<sup>7</sup> #include "Os\_MemMap.h"

3

5

**Parameters:**

**Returned values:**

**Internal structures:**

*[80020\)](#page-38-0)*

with the memory allocation keywords mechanism

the parameter is safe for re-use.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

at the next data reception.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

mechanisms to guarantee data-Integrity during transmission.

<span id="page-191-1"></span>**[SWS\_Os\_00737]** dIn case of "event" semantic the IOC shall configure its internal transmission buffer size with the value of the attribute [OsIocBufferLength](#page-270-3).c*[\(SRS\\_-](#page-38-0)*

The [IocRead](#page-192-3) API call is generated for "data" and the [IocReceive](#page-191-3) API call is gener-

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

*Parameters (out)* OUT Data reference to be filled with the received data element.

*Description* Performs an "explicit" sender-receiver reception of data elements with "event" semantic for a

5

192 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

(if called from different runnable entities that belong to the same receiver), but different

numberOfBytesOUT (optional) data reference to be filled with the length of the received data element in bytes.

returned in parameter.

unidirectional communication between OS-Applications located on the same or on different

<span id="page-191-3"></span><IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication.

IOC\_E\_NO\_DATA: No data is available for reception.

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data

*[Os\\_80020\)](#page-38-0)*

ated for "events".

<span id="page-191-2"></span>**[SWS\_Os\_00738]** d

*Service ID [hex]* 0x22

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

*Service ID [hex]* 0x23

*Sync/Async* Synchronous

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

**[SWS\_Os\_91005]** d

*Sync/Async* Synchronous

<span id="page-191-0"></span>**8.5.4.4 [IocReceive](#page-191-3)/[IocRead](#page-192-3)**

*Service Name* IocReceive\_<IocId>

)

cores..

*Service Name* IocRead\_<IocId>[\_<ReceiverId>]

)

*Syntax* Std\_ReturnType IocReceive\_<IocId> ( <Data> OUT,

[uint16\* numberOfBytesOUT]

functions can be called in parallel.

*Syntax* Std\_ReturnType IocRead\_<IocId>[\_<ReceiverId>] (

[uint16\* numberOfBytesOUT]

<Data> OUT,

4 *Reentrancy* Non Reentrant This function is generated individually for each receiver. The individual function

*Parameters (out)* OUT Data reference to be filled with the received data element.

*Description* Performs an "explicit" sender-receiver reception of data elements with "data" semantic for a

<span id="page-192-0"></span>**[SWS\_Os\_00739]** dA successful call to the [IocReceive](#page-191-3)/[IocRead](#page-192-3) function indicates

The [IocReceive](#page-191-3)/[IocRead](#page-192-3) function has to be generated in case of intra-core and

**[SWS\_Os\_00822]** dThe [IocReceive](#page-191-3)/[IocRead](#page-192-3) function shall be wrapped with the

where <IE> is the shortName of the reading [OsApplication](#page-220-1) configured in [OsIocRe](#page-274-0)[ceivingOsApplicationRef](#page-274-0) of the respective [OsIocCommunication](#page-270-2) channel.c*()*

<span id="page-192-1"></span>**[SWS\_Os\_00740]** dIf the [OsIocReceiverPullCB](#page-274-1) attribute is defined with a callback function name, the IOC shall call this function on the receiving core for each data

<span id="page-192-2"></span>**[SWS\_Os\_00741]** dIn case of "data" semantic the [IocRead](#page-192-3) function shall always be able to deliver the last available datum. In case of senders from different cores, the precision of the order might be limited by the hardware and implementation.c*[\(SRS\\_-](#page-38-0)*

193 of 335 Document ID 34: AUTOSAR\_SWS\_OS

that data has been received successfully in the OUT <Data> given in parameter.

different functions can be called in parallel.

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

<span id="page-192-3"></span>c*()*

**General:**

3

5

**Parameters:**

*[Os\\_80020\)](#page-38-0)*

cores.

inter-core communication.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

memory allocation keywords mechanism <sup>1</sup> #define OS\_<IE>\_START\_SEC\_CODE

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_CODE

<sup>2</sup> #include "Os\_MemMap.h"

<sup>4</sup> <IocReceive, IocRead>

<sup>7</sup> #include "Os\_MemMap.h"

transmission.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

N:M it shall be omitted.

is not reentrant (if called from different runnable entities that belong to the same receiver), but

numberOfBytesOUT (optional) data reference to be filled with the length of the received data element in bytes.

unidirectional communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <ReceiverId> is used only in N:M communication. Together with <IocId>, it uniquely identifies the receiver. It is separated from <IocId> with an underscore. If communication is different from

<span id="page-193-1"></span>**[SWS\_Os\_00742]** dThe [IocReceive](#page-191-3)/[IocRead](#page-192-3) function shall guarantee upon returning from execution that the reference given in parameter is safe for use.c*[\(SRS\\_Os\\_-](#page-38-0)*

<span id="page-193-6"></span>**[SWS\_Os\_00803]** dThe OUT <Data> parameter of the [IocReceive](#page-191-3)/[IocRead](#page-192-3) function shall be passed as an pointer to the array base type for arrays and by reference

<span id="page-193-2"></span>**[SWS\_Os\_00743]** dThe [IocReceive](#page-191-3)/[IocRead](#page-192-3) function shall return IOC\_E\_OK if the data was received successfully in the OUT <Data> parameter.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<span id="page-193-3"></span>**[SWS\_Os\_00744]** dIn case of "event" semantic and if no data is available the function

<span id="page-193-4"></span>**[SWS\_Os\_00745]** dIn case of "event" semantic an IOC\_E\_LOST\_DATAOverlayed Error shall be returned by the [IocReceive](#page-191-3) function if the IOC communication service refused an [IocSend](#page-185-2) request from sender due to an internal buffer overflow. There is

The [IocReadGroup](#page-194-1) API call is generated for "data" and the [IocReceiveGroup](#page-194-0) API

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

5

194 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(if called from different runnable entities that belong to the same receiver), but different

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the

received data element (OUT1) in bytes.

elements. The specified order of the parameter shall match to the

specified order in the corresponding send function.

[IocReceive](#page-191-3) shall return IOC\_E\_NO\_DATA.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

no error in the data returned in parameter.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*Syntax* Std\_ReturnType IocReceiveGroup\_<IocId> ( <Data1> OUT1,

<Data2> OUT2,

... )

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

functions can be called in parallel.

OUT2 –

numberOfBytesOUT2 –

<span id="page-193-0"></span>**8.5.4.5 [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1)**

*Service Name* IocReceiveGroup\_<IocId>

call is generated for "events".

*Service ID [hex]* 0x24

*Parameters (in)* None *Parameters (inout)* None

*Parameters (out)*

*Sync/Async* Synchronous

<span id="page-193-5"></span>**[SWS\_Os\_00746]** d

*[80020\)](#page-38-0)*

**Returned values:**

for all other types.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

IOC\_E\_NO\_DATA: No data is available for reception.

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data

4 –

*Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

returned in parameter.

This API involves a group of data elements which values are specified in parameter.

unidirectional 1:1 communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

cores.

*Service Name* IocReadGroup\_<IocId>

*Available via* Ioc.h

*Service ID [hex]* 0x25

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

<span id="page-194-1"></span>c*()*

**General:**

*Parameters (out)*

*Sync/Async* Synchronous

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

**[SWS\_Os\_91006]** d

<span id="page-194-0"></span>data elements.

*Syntax* Std\_ReturnType IocReadGroup\_<IocId> ( <Data1> OUT1,

<Data2> OUT2,

... )

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

functions can be called in parallel.

OUT2 – numberOfBytesOUT2 –

different cores.

data elements.

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

–

*Description* Performs an "explicit" sender-receiver transmission of data elements with a "data" semantic for

195 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(if called from different runnable entities that belong to the same receiver), but different

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the

a unidirectional 1:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

This API involves a group of data elements which values are specified in parameter.

received data element (OUT1) in bytes.

elements. The specified order of the parameter shall match to the

specified order in the corresponding send function.

<span id="page-195-0"></span>**[SWS\_Os\_00747]** dA successful call to the [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1) func-

The [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1) function has to be generated in case of intra-

**[SWS\_Os\_00823]** dThe [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1) function shall be

where <IE> is the shortName of the reading [OsApplication](#page-220-1) configured in [OsIocRe](#page-274-0)[ceivingOsApplicationRef](#page-274-0) of the respective [OsIocCommunication](#page-270-2) n channel.c

<span id="page-195-1"></span>**[SWS\_Os\_00748]** dIf the [OsIocReceiverPullCB](#page-274-1) attribute is defined with a callback function name, the IOC shall call this function on the receiving core for each data

<span id="page-195-2"></span>**[SWS\_Os\_00749]** dIn case of "data" semantic the [IocReadGroup](#page-194-1) function shall al-

<span id="page-195-3"></span>**[SWS\_Os\_00750]** dThe [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1) function shall guarantee upon returning from execution that the references given in parameters are safe for

**[SWS\_Os\_00804]** dThe OUT <DataN> parameters of the [IocReceiveGroup](#page-194-0)/ [IocReadGroup](#page-194-1) function shall be passed as pointer to the array base type for arrays

<span id="page-195-4"></span>**[SWS\_Os\_00751]** dThe [IocReceiveGroup](#page-194-0)/[IocReadGroup](#page-194-1) function shall return IOC\_E\_OK if the data was received successfully in the list of references given in pa-

<span id="page-195-5"></span>**[SWS\_Os\_00752]** dIn case of "event" semantic and if no data is available the function

<span id="page-195-6"></span>**[SWS\_Os\_00753]** dIn case of "event" semantic an IOC\_E\_LOST\_DATAOverlayed Error shall be returned by the [IocReceiveGroup](#page-194-0) function if the IOC communication service refused an [IocSendGroup](#page-188-2) request from sender due to an internal buffer over-

196 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[IocReceiveGroup](#page-194-0) shall return IOC\_E\_NO\_DATA.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

flow. There is no error in the data returned in parameter.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

ways be able to deliver the last available datum.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

tion indicates that data has been received successfully in the given parameters.

core and inter-core communication.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

<sup>1</sup> #define OS\_<IE>\_START\_SEC\_CODE

<sup>4</sup> <IocReceiveGroup, IocReadGroup>

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_CODE

<sup>2</sup> #include "Os\_MemMap.h"

<sup>7</sup> #include "Os\_MemMap.h"

transmission.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

and by references for all other types.c*()*

3

5

*()*

**Parameters:**

use.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

**Returned values:**

rameter.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

wrapped with the memory allocation keywords mechanism

<span id="page-196-0"></span>**8.5.4.6 [IocEmptyQueue](#page-196-6)**

*Service ID [hex]* 0x26

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-196-6"></span>*Available via* Ioc.h

from the associated data queue.

<span id="page-196-1"></span>**8.6 Expected Interfaces**

<span id="page-196-2"></span>**8.6.1 Mandatory Interfaces**

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

**General:**

*Sync/Async* Synchronous *Reentrancy* Non reentrant

*Service Name* IocEmptyQueue\_<IocId>

*Syntax* Std\_ReturnType IocEmptyQueue\_<IocId> (

*Return value* Std\_ReturnType IOC\_E\_OK: Content of the queue was successfully deleted *Description* In case of queued communication identified by the <IocId> in the function name, the content of the IOC internal communication queue shall be deleted.

<span id="page-196-4"></span>**[SWS\_Os\_00755]** dThe function [IocEmptyQueue](#page-196-6)\_<IocId> shall be present for all IOC

<span id="page-196-5"></span>**[SWS\_Os\_00756]** dThe function [IocEmptyQueue](#page-196-6)\_<IocId> shall delete all contents

The [IocEmptyQueue](#page-196-6) should be generated in a more efficient way than an iterative

197 of 335 Document ID 34: AUTOSAR\_SWS\_OS

void )

elements with queued semantics.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

call to an [IocReceive](#page-191-3) function.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

There are no mandatory interfaces for the IOC.

In this chapter all interfaces required from other modules are listed.

<span id="page-196-3"></span>**[SWS\_Os\_00754]** d

<span id="page-197-0"></span>**8.6.2 Optional Interfaces**

<span id="page-197-1"></span>**8.6.2.1 ReceiverPullCB**

*Service Name* <ReceiverPullCB>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

tribute.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

user:

IOC-ISR.

<span id="page-197-2"></span>**8.7 Hook functions**

*Syntax* void <ReceiverPullCB> ( void )

called on data reception."

Example: Rte\_IocReceiveCB\_<IocId>c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

and unqueued communication semantic.c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

extensions from [7.12](#page-120-0) may be called by the OS.

access rights of the receiving [OsApplication](#page-220-1).c*[\(SRS\\_Os\\_80020\)](#page-38-0)*

*Description* This callback function can be configured for the receiver of a communication. If configured, IOC

<span id="page-197-4"></span>**[SWS\_Os\_00758]** dThe <ReceiverPullCB> function name shall be defined within a configuration file for each IOC communication in the [OsIocReceiverPullCB](#page-274-1) at-

<span id="page-197-5"></span>**[SWS\_Os\_00759]** dThe name of the callback shall be unique over the micro controller. For this purpose the following example can be considered as orientation for the IOC

<span id="page-197-6"></span>**[SWS\_Os\_00760]** dThe <ReceiverPullCB> function on the receiver side is using the

Note: This means that such a callback cannot be reused by another [OsApplication](#page-220-1).

<span id="page-197-7"></span>**[SWS\_Os\_00761]** dThis notification mechanism shall be supported for both queued

The owner of the <ReceiverPullCB> function shall pay attention that the execution time of the function shall not last too long. It shall be possible to call this function from an

Hook functions are called by the operating system if specific conditions are met. They are provided by the user. Besides the ProtectionHook below, the hooks from [\[8\]](#page-20-46) and/or

198 of 335 Document ID 34: AUTOSAR\_SWS\_OS

calls this callback on the receiving core for each data reception. <ReceiverPullCB> is the callback function name configured by the receiver in the OsIocReceiverPullCB attribute to be

<span id="page-197-3"></span>**[SWS\_Os\_00757]** d

<span id="page-198-0"></span>**8.7.1 [ProtectionHook](#page-198-1)**

*Service Name* ProtectionHook

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os\_Externals.h

with restart) OR

• do nothing

(see [7.8.2\)](#page-81-0)

2, 3 and 4.c*()*

• shutdown the system OR

c*()*

*Parameters (inout)* None *Parameters (out)* None

)

*Syntax* [ProtectionReturnType](#page-143-2) ProtectionHook (

*Return value* [ProtectionReturnType](#page-143-2) PRO\_IGNORE

<span id="page-198-1"></span>[StatusType](#page-20-30) Fatalerror

*Parameters (in)* Fatalerror The error which caused the call to the protection hook

PRO\_TERMINATETASKISR PRO\_TERMINATEAPPL

PRO\_SHUTDOWN

protection hook.

*Description* The protection hook is always called if a serious error occurs. E.g. exceeding the worst case execution time or violating against the memory protection.

• forcibly terminate the Task/Category 2 ISR which causes the problem OR

• forcibly terminate the OS-Application the Task/Category 2 ISR belong (optional

**[SWS\_Os\_00308]** dIf [ProtectionHook](#page-198-1) returns an invalid value, the Operating Sys-

**[SWS\_Os\_00542]** dAvailability of [ProtectionHook](#page-198-1): Available in Scalability Classes

199 of 335 Document ID 34: AUTOSAR\_SWS\_OS

tem module shall take the same action as if no protection hook is configured.c*()*

Depending on the return value the Operating System module will either:

PRO\_TERMINATEAPPL\_RESTART

The return value defines the action the OS shall take after the

**[SWS\_Os\_00538]** d

<span id="page-199-0"></span>**8.7.2 Application specific [StartupHook](#page-20-12)**

*Syntax* void StartupHook\_<App> ( void )

*Description* The application specific startup hook is called during the start of the OS (after the user has

The application specific [StartupHook](#page-20-12) is always called after the standard [Star](#page-20-12)[tupHook](#page-20-12) (see [\[SWS\\_Os\\_00236\]](#page-120-3)). If more than one OS-Application is configured which use startup hooks, the order of calls to the startup hooks of the different OS-

**[SWS\_Os\_00543]** dAvailability of StartupHook\_<App>: Available in Scalability

started the OS via StartOS()).

*Service Name* StartupHook\_<App>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os\_Externals.h

Applications is not defined.

<span id="page-199-1"></span>**8.7.3 Application specific [ErrorHook](#page-20-25)**

*Syntax* void ErrorHook\_<App> (

)

[StatusType](#page-20-30) Error

*Parameters (in)* Error The error which caused the call to the error hook

to the OS-Application causes an error.

application specific error hook is called (see [\[SWS\\_Os\\_00246\]](#page-121-2)).

*Description* The application specific error hook is called whenever a Task or Category 2 ISR which belongs

If the general [ErrorHook](#page-20-25) is configured, the general [ErrorHook](#page-20-25) is called before the

200 of 335 Document ID 34: AUTOSAR\_SWS\_OS

*Service Name* ErrorHook\_<App>

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

Classes 3 and 4.c*()*

**[SWS\_Os\_00540]** d

c*()*

c*()*

**[SWS\_Os\_00539]** d

**[SWS\_Os\_00544]** dAvailability of ErrorHook\_<App>: Available in Scalability Classes

*Parameters (in)* Fatalerror The error which caused the action to shut down the operating system.

*Description* The application specific shutdown hook is called whenever the system starts the shut down of

If the general [ShutdownHook](#page-20-14) is configured, the general [ShutdownHook](#page-20-14) is called after all application specific shutdown hook(s) are called (see [\[SWS\\_Os\\_00237\]](#page-120-4)). If more OS-Applications with an application specific shutdown hook exist the order of calls to

**[SWS\_Os\_00545]** dAvailability of ShutdownHook\_<App>: Available in Scalability

201 of 335 Document ID 34: AUTOSAR\_SWS\_OS

3 and 4.c*()*

c*()*

**[SWS\_Os\_00541]** d

<span id="page-200-0"></span>**8.7.4 Application specific [ShutdownHook](#page-20-14)**

*Syntax* void ShutdownHook\_<App> (

itself.

these application specific shutdown hooks is not defined.

*Kind* ProvidedPort *Interface* [OsService\\_{Counter}](#page-201-2)

)

[StatusType](#page-20-30) Fatalerror

*Service Name* ShutdownHook\_<App>

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

Classes 3 and 4.c*()*

**[SWS\_Os\_91027]** d

*Description* –

*Variation* –

c*()*

<span id="page-200-1"></span>**8.8 Service Interfaces**

<span id="page-200-2"></span>**8.8.1 Port interface of Os**

*Name* OsService

*Port Defined Type* [CounterType](#page-202-1)

*Argument Value(s) Value* {ecuc(Os/OsCounter)}

<span id="page-201-0"></span>**8.8.2 Client-Server-Interfaces**

*Name* OsService\_{Counter}

*Operation* GetCounterValue

Value

*Direction* OUT

*Variation* –

[E\\_OS\\_ID](#page-201-4)

value.

Value

*Variation* ({ecuc(Os/OsCounter/OsSecondsPerTick)} != NULL)

<span id="page-201-2"></span>Counter = {ecuc(Os/OsCounter.SHORT-NAME)}

<span id="page-201-4"></span>1 E\_OS\_ACCESS – 3 E\_OS\_ID – 7 E\_OS\_STATE –

<span id="page-201-5"></span>8 E\_OS\_VALUE –

*Type* [TimeInMicrosecondsType](#page-202-2)

*Type* [TimeInMicrosecondsType](#page-202-2)

*Type* [TimeInMicrosecondsType](#page-202-2)

*Direction* INOUT

*Variation* – ElapsedValue

*Direction* OUT

*Variation* –

[E\\_OS\\_ID](#page-201-4) [E\\_OS\\_VALUE](#page-201-5)

<span id="page-201-3"></span>0 E\_OK Operation successful

*Comment* This service reads the current count value of a counter (returning either the hardware timer

*Comment* Contains the current tick value of the counter

*Comment* This service gets the number of ticks between the current tick value and a previously read tick

*Comment* in: the previously read tick value of the counter out: the current tick value of the counter

*Comment* The difference to the previous read value

202 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ticks if counter is driven by hardware or the software ticks when user drives counter).

<span id="page-201-1"></span>**8.8.2.1 Os\_Service**

**[SWS\_Os\_00560]** d

*Possible Errors*

*Parameters*

*Parameters*

c*()*

*Comment* – *IsService* true

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-201-3)

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-201-3)

*Operation* GetElapsedValue

<span id="page-202-0"></span>**8.8.2.2 Implementation Data Types**

<span id="page-202-2"></span>*Name* TimeInMicrosecondsType

**[SWS\_Os\_00794]** d

**[SWS\_Os\_00786]** d

*Variation* –

c*()*

c*()*

*Kind* Type *Derived from* uint64 *Description* – *Variation* –

*Available via* Rte\_Os\_Type.h

<span id="page-202-1"></span>*Name* CounterType *Kind* Type *Derived from* uint32

*Available via* Rte\_Os\_Type.h

*Description* This data type identifies a counter.

203 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-203-0"></span>**9 Sequence diagrams**

<span id="page-203-1"></span>**9.1 Sequence chart for calling trusted functions**

**Figure 9.1: System Call sequence chart**

The above sequence describes a call to the [CallTrustedFunction](#page-148-1) service. It starts with a user who calls a service which requires itself a call to a trusted function. The service then packs the argument for the trusted function into a structure and calls [CallTrustedFunction](#page-148-1) with the ID and the pointer as arguments. Afterwards the OS checks if the access to the requested service is valid. If no access is granted E\_OS\_SERVICEID is returned. Otherwise the trusted service itself is called and the

204 of 335 Document ID 34: AUTOSAR\_SWS\_OS

function checks the arguments for access right, etc.

<span id="page-204-0"></span>**9.2 Sequence chart for usage of [ErrorHook](#page-20-25)**

**Figure 9.2: Error Hook sequence chart**

The above sequence chart shows the sequence of error hook calls in case a service does not return with E\_OK. Note that in this case the general error hook and the OS-

205 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Application specific error hook are called.

<span id="page-205-0"></span>**9.3 Sequence chart for [ProtectionHook](#page-198-1)**

**Figure 9.3: [ProtectionHook](#page-198-1) sequence chart**

The sequence shows the flow of control if a protection error occurs. Depending on the return values of the ProtectionHook, either the faulty Task/ISR is forcibly terminated or the OS-Application is forcibly terminated or the system is shut down. If the action is to terminate the faulty OS-Application an option is to start afterwards the restart Task,

206 of 335 Document ID 34: AUTOSAR\_SWS\_OS

which can do a cleanup, etc.

<span id="page-206-0"></span>**9.4 Sequence chart for [StartupHook](#page-20-12)**

cal to the defined behaviour of OSEK OS.

<span id="page-206-1"></span>**9.5 Sequence chart for [ShutdownHook](#page-20-14)**

**Figure 9.4: [StartupHook](#page-20-12) sequence chart**

The above sequence shows the flow of control during the startup of the OS. Like in OSEK OS the user calls the [StartOS](#page-20-11) service to start the OS. During the startup the startup hooks are called in the above order. The rest of the startup sequence is identi-

The next sequence shows the behaviour in case of a shut down. The flow is the same as in OSEK OS with the exception that the shut down hooks of the OS-Applications are called before the general [ShutdownHook](#page-20-14) is called. Note that the specific shutdown

207 of 335 Document ID 34: AUTOSAR\_SWS\_OS

hooks of the application are not allowed to block, they must return to the caller.

**Figure 9.5: [ShutdownHook](#page-20-14) sequence chart**

<span id="page-207-0"></span>**9.6 Sequence diagrams of Sender Receiver communication over**

The [9.6](#page-208-1) shows a sequence of successful and failure cases in the interaction between

208 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the IOC and the RTE in case of last-is-best communication ("data" semantic).

**the IOC**

<span id="page-207-1"></span>**9.6.1 Last-is-best communication**

<span id="page-208-1"></span>**Figure 9.6: IOC - Last-is-best communication**

The figure [9.7](#page-209-1) shows the interaction between IOC and RTE with a focus on the con-

The defined communication has no callback functionality for data reception, has an internal buffer size of 2 data elements, no waitpoints are defined and the implicated

209 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-208-0"></span>**9.6.2 Queued communication without pull callback**

gestion control for a queued communication.

OS-Applications are located on different cores.

<span id="page-209-1"></span>**Figure 9.7: IOC - Queued communication without callback**

The figure [9.8](#page-210-0) shows the interaction between IOC and RTE in case of a queued communication with an activated callback functionality. The RTE might handle notification internally and might therefore not provide any callback functions, but a similar scenario will occur in case of communication between CDDs on different cores. The receiving

The defined communication has no waitpoints and describes a communication impli-

210 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-209-0"></span>**9.6.3 Queued communication with pull callback**

CDD will provide the callback function in this case.

cating two OS-Applications located on different cores.

<span id="page-210-0"></span>**Figure 9.8: IOC Queued Communication with callback**

211 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-211-0"></span>**10 Configuration specification**

<span id="page-211-1"></span>**10.1 How to read this chapter**

<span id="page-211-2"></span>**10.1.1 Rules for paramters**

rounding of specific parameters:

chapters [7](#page-40-0) and [8.](#page-137-0)

• Timeframes are "round down"

in the namefield of configuration parameters.

and Ioc.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-211-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-211-3) specifies the structure (containers) and the parameters of the module Os.

Chapter [10.4](#page-277-0) specifies the structure (containers) and the ARTI parameters for the Os

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-20-7).

Some configuration parameters are configured as floating point values and sometimes these values must be rounded in order to be used. The following rules define the

The following chapters summarize all configuration parameters and their containers. Background information about the detailed meaning of the parameters can be found in

For better readability OIL names of the 2.1 OS specification are given in curly braces

212 of 335 Document ID 34: AUTOSAR\_SWS\_OS

intend to leave Chapter [10.1](#page-211-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-269-0) specifies the structure (containers) and the parameters of the Ioc.

Chapter [10.5](#page-319-0) specifies published information of the module Os.

• Execution times (for the timing protection) are "round down"

<span id="page-211-3"></span>**10.2 Containers and configuration parameters**

<span id="page-212-1"></span>specific task. It is possible to start alarms automatically at system start-up depending on the application mode.

In a CPU, at least one AppMode object has to be defined.

An OsAppMode called OSDEFAULTAPPMODE must always be

OS objects (tasks, interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of objects is termed an

All objects which belong to the same OS-Application have access to each other. Access means to allow to use these

Access by other applications can be granted separately.

Adopted from the ISO 17356-6 specification.

Per CPU exactly one OS object has to be defined.

peripheral area. The container short name can be used to

access by tasks and ISRs to a shared resource, e.g. the scheduler, any program sequence, memory or any hardware

by TASKs/ISR2s on different cores to a shared resource.

providing an encapsulation of a statically defined set of alarms

for an ISO 17356-3 application mode.

there for ISO 17356 compatibility.

objects within API services.

ISO 17356 application.

that cannot be modified at runtime.

access this area.

[source: ISO 17356-6]

OS-Application.

No standard attributes are defined for AppMode.

<span id="page-212-0"></span>**10.2.1 Os**

**Included Containers**

**SWS Item [ECUC\_Os\_00396]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Os (Operating System) module.

[OsAlarm](#page-214-2) 0..\* An OsAlarm may be used to asynchronously inform or activate a

[OsAppMode](#page-229-3) 1..\* OsAppMode is the object used to define ISO 17356-3 properties

[OsApplication](#page-220-1) 0..\* An AUTOSAR OS must be capable of supporting a collection of

[OsCounter](#page-229-4) 0..\* Configuration information for the counters that belong to the Os Application.

[OsIoc](#page-270-4) 0..1 Configuration of the IOC (Inter OS Application Communicator). [OsIsr](#page-237-2) 0..\* The OsIsr container represents an ISO 17356 interrupt service routine. [OsOS](#page-244-1) 1 OS is the object used to define ISO 17356-3 properties for an

[OsEvent](#page-233-2) 0..\* Representation of OS events in the configuration context.

[OsPeripheralArea](#page-247-1) 0..65534 Container to structure the configuration parameters of one

[OsResource](#page-249-1) 0..\* An OsResource object is used to co-ordinate the concurrent

area. [OsScheduleTable](#page-250-1) 0..\* An OsScheduleTable addresses the synchronization issue by

[OsSpinlock](#page-259-3) 0..\* An OsSpinlock object is used to co-ordinate concurrent access

213 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[OsTask](#page-260-1) 0..\* This container represents an ISO 17356 task.

**Module Name** Os

**Post-Build Variant Support** false

+destination

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsEventMask: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0

> OsIoc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

OsPeripheralAreaId: EcucIntegerParamDef symbolicNameValue = true OsPeripheralAreaStartAddress: EcucIntegerParamDef

OsPeripheralAreaEndAddress: EcucIntegerParamDef

OsPeripheralAreaAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

min = 0

min = 0

+reference

+parameter

+parameter

+parameter

+container

Os: EcucModuleDef upperMultiplicity = 1

lowerMultiplicity = 0 OsApplication:

OsOS: EcucParamConfContainerDef

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \*

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+container

+container

+container

+container

+container

+container

+container

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsPeripheralArea: EcucParamConfContainerDef upperMultiplicity = 65534 lowerMultiplicity = 0

**Figure 10.1: Os configuration overview**

214 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+container

lowerMultiplicity = 0 OsResource:

+container

+container

+parameter

+container

+container

<span id="page-214-0"></span>**10.2.2 OsAlarmSetEvent**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-214-1"></span>**10.2.3 OsAlarm**

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00003]**

mode.

**Container Name** OsAlarm **Parent Container** [Os](#page-212-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00018] Parameter Name** OsAlarmSetEventTaskRef **Parent Container** [OsAlarmSetEvent](#page-214-3)

**Type** Reference to [OsTask](#page-260-1)

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00016] Container Name** OsAlarmSetEvent **Parent Container** [OsAlarmAction](#page-216-1)

**SWS Item [ECUC\_Os\_00017] Parameter Name** OsAlarmSetEventRef **Parent Container** [OsAlarmSetEvent](#page-214-3)

**Type** Reference to [OsEvent](#page-233-2)

**Description** This container specifies the parameters to set an event

**Description** Reference to the event that will be set by that alarm action

**Description** Reference to the task that will be activated by that event

<span id="page-214-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** An OsAlarm may be used to asynchronously inform or activate a specific task. It is

215 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-214-2"></span>possible to start alarms automatically at system start-up depending on the application

**SWS Item [ECUC\_Os\_00004]**

**SWS Item [ECUC\_Os\_00005] Parameter Name** OsAlarmCounterRef

**Type** Reference to [OsCounter](#page-229-4)

**Description** Reference to the assigned counter for that alarm

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [OsAlarm](#page-214-2)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsAlarm](#page-214-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Parameter Name** OsAlarmAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Description** Reference to applications which have an access to this object.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsAlarmAutostart](#page-217-2) 0..1 If present this container defines if an alarm is started

[OsAlarmAction](#page-216-1) 1 This container defines which type of notification is used when the alarm expires.

mode.

216 of 335 Document ID 34: AUTOSAR\_SWS\_OS

automatically at system start-up depending on the application

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+literal

+literal

OsAlarmActivateTaskRef: EcucReferenceDef

+destination +reference

ABSOLUTE: EcucEnumerationLiteralDef

RELATIVE: EcucEnumerationLiteralDef

OsAlarmSetEventTaskRef: EcucReferenceDef

OsAlarmCallbackName: EcucFunctionNameDef

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

lowerMultiplicity = 0 upperMultiplicity = 1

> OsAlarmIncrementCounterRef: EcucReferenceDef

OsAlarmSetEventRef: EcucReferenceDef

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

OsAlarmAction: EcucChoiceContainerDef

OsAlarmCounterRef: EcucReferenceDef

**Container Name Multiplicity Scope / Dependency**

+reference

**SWS Item [ECUC\_Os\_00006] Choice Container Name** OsAlarmAction **Parent Container** [OsAlarm](#page-214-2)

<span id="page-216-0"></span>**10.2.4 OsAlarmAction**

**Container Choices**

+reference

+subContainer

OsAlarmAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmAlarmTime: EcucIntegerParamDef min = 0

OsAlarmAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsAlarmCycleTime: EcucIntegerParamDef min = 0

OsAlarmAutostartType: EcucEnumerationParamDef

OsAlarmActivateTask: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmSetEvent: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmCallback: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+choice

+choice

+choice

+choice

+parameter

+parameter

+reference

OsAlarmIncrementCounter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination

**Figure 10.2: OsAlarm configuration overview**

**Description** This container defines which type of notification is used when the alarm expires.

[OsAlarmActivateTask](#page-217-3) 0..1 This container specifies the parameters to activate a task. [OsAlarmCallback](#page-219-3) 0..1 This container specifies the parameters to call a callback OS

[OsAlarmSetEvent](#page-214-3) 0..1 This container specifies the parameters to set an event

[OsAlarmIncrementCounter](#page-219-4) 0..1 This container specifies the parameters to increment a counter.

217 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-216-1"></span>alarm action.

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+reference

+reference

+parameter

AUTOSAR CP R22-11

Ecu

+destination

+destination

E

+destination

+destination

E

<span id="page-217-0"></span>**10.2.5 OsAlarmActivateTask**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

<span id="page-217-1"></span>**10.2.6 OsAlarmAutostart**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00009] Container Name** OsAlarmAutostart

**SWS Item [ECUC\_Os\_00010] Parameter Name** OsAlarmAlarmTime **Parent Container** [OsAlarmAutostart](#page-217-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [OsAlarm](#page-214-2)

**SWS Item [ECUC\_Os\_00007] Container Name** OsAlarmActivateTask **Parent Container** [OsAlarmAction](#page-216-1)

**SWS Item [ECUC\_Os\_00008] Parameter Name** OsAlarmActivateTaskRef **Parent Container** [OsAlarmActivateTask](#page-217-3)

**Type** Reference to [OsTask](#page-260-1)

**Description** This container specifies the parameters to activate a task.

**Description** Reference to the task that will be activated by that alarm action

<span id="page-217-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If present this container defines if an alarm is started automatically at system start-up

**Description** The relative or absolute tick value when the alarm expires for the first time. Note that

**Link time** –

**Post-build time** –

218 of 335 Document ID 34: AUTOSAR\_SWS\_OS

for an alarm which is RELATIVE the value must be at bigger than 0.

**Pre-compile time** X All Variants

<span id="page-217-2"></span>depending on the application mode.

ABSOLUTE The alarm is started on startup via SetAbs Alarm().

RELATIVE The alarm is started on startup via SetRel Alarm().

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Cycle time of a cyclic alarm in ticks. If the value is 0 than the alarm is not cyclic.

**Link time** –

**Post-build time** –

**Description** Reference to the application modes for which the AUTOSTART shall be performed

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

219 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**SWS Item [ECUC\_Os\_00011] Parameter Name** OsAlarmAutostartType **Parent Container** [OsAlarmAutostart](#page-217-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Os\_00013] Parameter Name** OsAlarmAppModeRef **Parent Container** [OsAlarmAutostart](#page-217-2)

**Type** Reference to [OsAppMode](#page-229-3)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00012] Parameter Name** OsAlarmCycleTime **Parent Container** [OsAlarmAutostart](#page-217-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Range**

**Description** This specifies the type of autostart for the alarm..

<span id="page-219-0"></span>**10.2.7 OsAlarmCallback**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00409]**

**Parent Container** [OsAlarmCallback](#page-219-3)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-219-1"></span>**10.2.8 OsAlarmIncrementCounter**

**Parent Container** [OsAlarmAction](#page-216-1)

**SWS Item [ECUC\_Os\_00302] Container Name** OsAlarmIncrementCounter

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Value Configuration Class**

<span id="page-219-3"></span>**SWS Item [ECUC\_Os\_00014] Container Name** OsAlarmCallback **Parent Container** [OsAlarmAction](#page-216-1)

**SWS Item [ECUC\_Os\_00087] Parameter Name** OsAlarmCallbackName **Parent Container** [OsAlarmCallback](#page-219-3)

**Type** EcucFunctionNameDef

**Description** This container specifies the parameters to call a callback OS alarm action.

**Description** Name of the function that is called when this alarm callback is triggered.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-219-4"></span>**Post-build time** –

**Description** This container specifies the parameters to increment a counter.

220 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to the memory mapping containing details about the section where the code

**Pre-compile time** X All Variants

<span id="page-219-2"></span>**Pre-compile time** X All Variants

**SWS Item [ECUC\_Os\_00015]**

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-220-0"></span>**10.2.9 OsApplication**

**Configuration Parameters**

**Value Configuration Class**

**Parent Container** [Os](#page-212-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00114] Container Name** OsApplication

**SWS Item [ECUC\_Os\_00115]**

**Type** EcucBooleanParamDef

**Parameter Name** OsTrusted **Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00395]**

**Parent Container** [OsApplication](#page-220-1)

**Parameter Name** OsTrustedApplicationDelayTimingViolationCall

**Parameter Name** OsAlarmIncrementCounterRef **Parent Container** [OsAlarmIncrementCounter](#page-219-4)

**Type** Reference to [OsCounter](#page-229-4)

**Description** Reference to the counter that will be incremented by that alarm action

**Link time** –

**Post-build time** –

**Description** An AUTOSAR OS must be capable of supporting a collection of OS objects (tasks,

objects is termed an OS-Application.

**Description** Parameter to specify if an OS-Application is trusted or not.

<span id="page-220-1"></span>interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of

All objects which belong to the same OS-Application have access to each other.

true: OS-Application is trusted false: OS-Application is not trusted (default)

Access means to allow to use these objects within API services.

Access by other applications can be granted separately.

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-220-2"></span>5

221 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

4 **Description** Parameter to specify if a timing violation which occurs within an trusted OS-Application

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Parameter to specify if a trusted OS-Application is executed with memory protection or

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00231] Parameter Name** OsAppAlarmRef **Parent Container** [OsApplication](#page-220-1)

**Type** Reference to [OsAlarm](#page-214-2)

**SWS Item [ECUC\_Os\_00394]**

**Type** EcucBooleanParamDef

**Parameter Name** OsTrustedApplicationWithProtection

<span id="page-221-0"></span>not.

**Value Configuration Class**

**Type** EcucBooleanParamDef

is raised immediately of if it is delayed until the current task returns to the calling OS-Application (return of CallTrustedFunction) true: violation / call to ProtectionHook() is delayed false: timing violation cause an immediate call to the ProtectionHook().

true: OS-Application runs within a protected environment. This means that write

access is limited. false: OS-Application has full write access (default)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

222 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Specifies the OsAlarms that belong to the OsApplication.

**SWS Item [ECUC\_Os\_00234] Parameter Name** OsAppCounterRef **Parent Container** [OsApplication](#page-220-1)

**Type** Reference to [OsCounter](#page-229-4)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**SWS Item [ECUC\_Os\_00392] Parameter Name** OsAppEcucPartitionRef

**Type** Reference to EcucPartition

**SWS Item [ECUC\_Os\_00221] Parameter Name** OsAppIsrRef **Parent Container** [OsApplication](#page-220-1)

**Type** Reference to [OsIsr](#page-237-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** References the OsCounters that belong to the OsApplication.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Denotes which "EcucPartition" is implemented by this "OSApplication".

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

223 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** references which OsIsrs belong to the OsApplication

**SWS Item [ECUC\_Os\_00393] Parameter Name** OsApplicationCoreRef

**Type** Reference to EcucCoreDefinition

**Description** Reference to the Core Definition in the Ecuc Module where the CoreId is defined. This

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References the OsScheduleTables that belong to the OsApplication.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

224 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** references which OsTasks belong to the OsApplication

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-223-0"></span>reference is used to describe to which Core the OsApplication is bound.

**Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00116] Parameter Name** OsAppTaskRef **Parent Container** [OsApplication](#page-220-1)

**Type** Reference to [OsTask](#page-260-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00230] Parameter Name** OsAppScheduleTableRef

**Type** Reference to [OsScheduleTable](#page-250-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

**Description** Optionally one task of an OS-Application may be defined as Restart Task.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsApplicationHooks](#page-226-1) 1 Container to structure the OS-Application-specific hooks [OsApplicationTrustedFunction](#page-228-1) 0..\* Container to structure the configuration parameters of trusted functions

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

225 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-224-0"></span>Multiplicity = 1: Restart Task is activated by the Operating System if the protection hook

Multiplicity = 0: No task is automatically started after a protection error happened.

**Scope / Dependency** scope: ECU

**Parent Container** [OsApplication](#page-220-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00120] Parameter Name** OsRestartTask **Parent Container** [OsApplication](#page-220-1)

**Type** Reference to [OsTask](#page-260-1)

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00402]**

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

requests it.

**Container Name Multiplicity Scope / Dependency**

**Type** Foreign reference to SW-ADDR-METHOD

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsApplicationTrustedFunction: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTrustedApplicationWithProtection: EcucBooleanParamDef defaultValue = false

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+destination

+destination

+destination

+destination

OsAppScheduleTableRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppTaskRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+reference

+reference

+reference

+parameter

+parameter

+reference

+reference

+subContainer

+reference

OsAppIsrRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsRestartTask: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsAppAlarmRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination +reference

OsTrusted: EcucBooleanParamDef defaultValue = false

OsTrustedApplicationDelayTimingViolationCall: EcucBooleanParamDef

+destination

+parameter

+reference

+reference

+subContainer

OsAppCounterRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsApplicationHooks: EcucParamConfContainerDef

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

**Figure 10.3: OsApplication configuration overview**

226 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

OsApplicationCoreRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true

OsApplication: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-226-0"></span>**10.2.10 OsApplicationHooks**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00124] Parameter Name** OsAppStartupHook **Parent Container** [OsApplicationHooks](#page-226-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00125] Parameter Name** OsAppShutdownHook **Parent Container** [OsApplicationHooks](#page-226-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00020] Container Name** OsApplicationHooks **Parent Container** [OsApplication](#page-220-1)

**SWS Item [ECUC\_Os\_00213] Parameter Name** OsAppErrorHook **Parent Container** [OsApplicationHooks](#page-226-1)

**Type** EcucBooleanParamDef

**Description** Select the OS-Application error hook.

**Description** Container to structure the OS-Application-specific hooks

<span id="page-226-1"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Description** Select the OS-Application specific shutdown hook for the OS-Application.

true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Description** Select the OS-Application specific startup hook for the OS-Application.

true: Hook is called false: Hook is not called

5

227 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-227-0"></span>4

dependency: Required for scalability class 3 and 4.

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

OsApplicationHooks: EcucParamConfContainerDef

**Pre-compile time** X All Variants

+parameter

+reference

+reference

+parameter

+parameter

OsAppStartupHook: EcucBooleanParamDef

OsAppShutdownHook: EcucBooleanParamDef

OsAppErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

**Figure 10.4: OsApplicationHooks configuration overview**

228 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+ sectionType: MemorySectionType [0..1]

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

ARElement AtpBlueprint AtpBlueprintable

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**SWS Item [ECUC\_Os\_00402]**

**Parent Container** [OsApplicationHooks](#page-226-1)

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

+subContainer

**Pre-compile time** X All Variants

<span id="page-228-0"></span>**10.2.11 OsApplicationTrustedFunction**

**SWS Item [ECUC\_Os\_00021]**

**SWS Item [ECUC\_Os\_00254] Parameter Name** OsTrustedFunctionName **Parent Container** [OsApplicationTrustedFunction](#page-228-1)

**Type** EcucFunctionNameDef

**Parent Container** [OsApplication](#page-220-1)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Os\_00408]**

**Parameter Name** OsMemoryMappingCodeLocationRef **Parent Container** [OsApplicationTrustedFunction](#page-228-1)

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Value Configuration Class**

**Container Name** OsApplicationTrustedFunction

**Description** Container to structure the configuration parameters of trusted functions

**Description** Trusted function (as part of a trusted OS-Application) available to other

**Link time** –

**Post-build time** –

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

229 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

<span id="page-228-1"></span>OS-Applications. This also supersedes the ISO 17356-6 attribute TRUSTED in APPLICATION because the optionality of this parameter is describing that already.

dependency: Required for scalability class 3 and 4 and in trusted OS-Applications.

**Pre-compile time** X All Variants

ARElement AtpBlueprint AtpBlueprintable

OsTrustedFunctionName: EcucFunctionNameDef

+ option: Identifier [0..\*]

**Figure 10.5: OsApplicationTrustedFunction configuration overview**

**Description** OsAppMode is the object used to define ISO 17356-3 properties for an ISO 17356-3

No standard attributes are defined for AppMode.

**Description** Configuration information for the counters that belong to the OsApplication.

<span id="page-229-2"></span>5

230 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Maximum possible allowed value of the system counter in ticks.

In a CPU, at least one AppMode object has to be defined.

An OsAppMode called OSDEFAULTAPPMODE must always be there for ISO 17356

<span id="page-229-3"></span>application mode.

[source: ISO 17356-6]

<span id="page-229-4"></span>compatibility.

+parameter

+ sectionType: MemorySectionType [0..1]

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

OsApplicationTrustedFunction: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

**SWS Item [ECUC\_Os\_00022] Container Name** OsAppMode

**SWS Item [ECUC\_Os\_00026]**

**SWS Item [ECUC\_Os\_00027]**

**Type** EcucIntegerParamDef

**Parameter Name** OsCounterMaxAllowedValue

**Container Name** OsCounter **Parent Container** [Os](#page-212-1)

**Parent Container** [OsCounter](#page-229-4)

**Multiplicity** 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-229-0"></span>**10.2.12 OsAppMode**

**Configuration Parameters**

**No Included Containers**

<span id="page-229-1"></span>**10.2.13 OsCounter**

**Configuration Parameters**

**Parent Container** [Os](#page-212-1)

+reference

4

**Link time** –

**Post-build time** –

**Description** The MINCYCLE attribute specifies the minimum allowed number of counter ticks for a

**Pre-compile time** X All Variants

counterspecific unit. The interpretation is implementation-specific.

**Pre-compile time** X All Variants

HARDWARE This counter is driven by some hardware e.g. a

SOFTWARE The counter is driven by some software which

hardware timer unit.

calls the IncrementCounter service.

<span id="page-230-0"></span>cyclic alarm linked to the counter.

**Link time** –

**Post-build time** –

**Description** The TICKSPERBASE attribute specifies the number of ticks required to reach a

**Link time** –

<span id="page-230-1"></span>**Post-build time** –

5

231 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** This parameter contains the natural type or unit of the counter.

**Pre-compile time** X All Variants

**Range** 1 .. 18446744073709551615

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsCounter](#page-229-4)

**Scope / Dependency** scope: local

**Parent Container** [OsCounter](#page-229-4)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00255] Parameter Name** OsCounterType **Parent Container** [OsCounter](#page-229-4)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00029] Parameter Name** OsCounterTicksPerBase

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00028] Parameter Name** OsCounterMinCycle

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

232 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to applications which have an access to this object.

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsCounter](#page-229-4)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00031]**

**Parameter Name** OsCounterAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00030] Parameter Name** OsSecondsPerTick **Parent Container** [OsCounter](#page-229-4)

**Type** EcucFloatParamDef

**Description** Time of one counter tick in seconds.

**Value Configuration Class**

counter. This configuration is only valid if the counter has Os

If the container does not exist (multiplicity=0) the timer is managed by the OS internally (OSINTERNAL).

If the container exists the OS can use the GPT interface to manage the timer. The user have to supply the GPT channel. If the counter is driven by some other (external to the OS) source (like a TPU for example) this must be described as a vendor

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to the nearest

CounterType set to HARDWARE.

compare time values with timer tick values.

specific extension.

fitting tick value.

SOFTWARE: EcucEnumerationLiteralDef

> OsGptChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

OsTimeValue: EcucFloatParamDef min = 0 max = INF

+destination

**Figure 10.6: OsCounter configuration overview**

233 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+parameter

+subContainer +parameter

+literal

+literal

+reference

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

HARDWARE: EcucEnumerationLiteralDef

**Included Containers**

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

[OsDriver](#page-233-3) 0..1 This Container contains the information who will drive the

[OsTimeConstant](#page-268-2) 0..\* Allows the user to define constants which can be e.g. used to

OsCounterMinCycle: EcucIntegerParamDef

OsCounterMaxAllowedValue: EcucIntegerParamDef

OsCounterTicksPerBase: EcucIntegerParamDef

OsDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsSecondsPerTick: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

+parameter

+reference

OsCounterAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTimeConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

min = 1

min = 1 max = 4294967295 OsCounterType: EcucEnumerationParamDef AUTOSAR CP R22-11

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> GptChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

<span id="page-233-0"></span>**10.2.14 OsEvent**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00033]**

**SWS Item [ECUC\_Os\_00034] Parameter Name** OsEventMask **Parent Container** [OsEvent](#page-233-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Representation of OS events in the configuration context. Adopted from the ISO

**Description** If event mask would be set to AUTO in OIL, this parameter should be omitted here.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This Container contains the information who will drive the counter. This configuration is

234 of 335 Document ID 34: AUTOSAR\_SWS\_OS

(OSINTERNAL).

have to supply the GPT channel.

<span id="page-233-3"></span>only valid if the counter has OsCounterType set to HARDWARE.

example) this must be described as a vendor specific extension.

If the container does not exist (multiplicity=0) the timer is managed by the OS internally

If the container exists the OS can use the GPT interface to manage the timer. The user

If the counter is driven by some other (external to the OS) source (like a TPU for

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-233-2"></span>17356-6 specification.

**Container Name** OsEvent **Parent Container** [Os](#page-212-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00371]**

**Container Name** OsDriver **Parent Container** [OsCounter](#page-229-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-233-1"></span>**10.2.15 OsDriver**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00032] Parameter Name** OsGptChannelRef

**Description** Reference to the GPT channel.

**Type** Symbolic name reference to GptChannelConfiguration

**Description** Container to structure all hooks belonging to the OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-234-2"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

<span id="page-234-1"></span>5

235 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

**Parent Container** [OsDriver](#page-233-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00035]**

**SWS Item [ECUC\_Os\_00036] Parameter Name** OsErrorHook **Parent Container** [OsHooks](#page-234-2)

**Type** EcucBooleanParamDef

**Description** Error hook as defined by ISO 17356

**Container Name** OsHooks **Parent Container** [OsOS](#page-244-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-234-0"></span>**10.2.16 OsHooks**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00037] Parameter Name** OsPostTaskHook **Parent Container** [OsHooks](#page-234-2)

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2,3 and 4

5

236 of 335 Document ID 34: AUTOSAR\_SWS\_OS

true: Protection hook is called on protection error false: Protection hook is not called

true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

<span id="page-235-0"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Description** Switch to enable/disable the call to the (user supplied) protection hook.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Post-task hook as defined by ISO 17356

**Description** Pre-task hook as defined by ISO 17356

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsHooks](#page-234-2)

**Scope / Dependency** scope: ECU

**Parent Container** [OsHooks](#page-234-2)

**SWS Item [ECUC\_Os\_00039] Parameter Name** OsShutdownHook

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00214] Parameter Name** OsProtectionHook

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00038] Parameter Name** OsPreTaskHook **Parent Container** [OsHooks](#page-234-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

237 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to the memory mapping containing details about the section where the code

**Pre-compile time** X All Variants

**Description** Shutdown hook as defined by ISO 17356

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsHooks](#page-234-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Os\_00402]**

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00040] Parameter Name** OsStartupHook **Parent Container** [OsHooks](#page-234-2)

**Type** EcucBooleanParamDef

**Description** Startup hook as defined by ISO 17356

**Value Configuration Class**

OsOS: EcucParamConfContainerDef

<span id="page-237-0"></span>**10.2.17 OsIsr**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00041]**

**SWS Item [ECUC\_Os\_00042] Parameter Name** OsIsrCategory

**Type** EcucEnumerationParamDef

**Description** This attribute specifies the category of this ISR.

**Range** CATEGORY\_1 Interrupt is of category 1

<span id="page-237-1"></span>CATEGORY\_2 Interrupt is of category 2

5

238 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Container Name** OsIsr **Parent Container** [Os](#page-212-1)

**Parent Container** [OsIsr](#page-237-2)

**Multiplicity** 1

OsHooks:

+subContainer

EcucParamConfContainerDef OsStartupHook:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

EcucBooleanParamDef

OsShutdownHook: EcucBooleanParamDef

OsPreTaskHook: EcucBooleanParamDef

OsPostTaskHook: EcucBooleanParamDef

OsProtectionHook: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

OsErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

<span id="page-237-2"></span>**Figure 10.7: OsHooks configuration overview**

**Description** The OsIsr container represents an ISO 17356 interrupt service routine.

+ sectionType: MemorySectionType [0..1]

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

4

**Link time** –

**Post-build time** –

**Description** This parameter specifies the period in seconds of this ISR in case of a cyclically

triggered interrupt.

a unknown period value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

239 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** This reference defines the resources accessed by this ISR.

If this parameter is not given the interrupt can be activated sporadicly or cyclically with

This value is information, e.g. for time base calculations in the RTE in case Timing Events are mapped onto this OsIsr. Be aware, that this parameter is not supposed to be relevant for the OS! It's the responsibility of the integrator to ensure the activation of the ISR according the configured period. This information is given as part of the OS configuration to support configuration work flows using a fixed set of OsIsrs.

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsIsr](#page-237-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00043] Parameter Name** OsIsrResourceRef

**Type** Reference to [OsResource](#page-249-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00403] Parameter Name** OsIsrPeriod **Parent Container** [OsIsr](#page-237-2)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00402]**

**Parent Container** [OsIsr](#page-237-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Included Containers**

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

[OsIsrTimingProtection](#page-241-3) 0..1 This container contains all parameters which are related to

240 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

timing protection

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not

supervised regarding timing violations.

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+reference

+parameter

+parameter

OsIsrResourceLock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CATEGORY\_2: EcucEnumerationLiteralDef

CATEGORY\_1: EcucEnumerationLiteralDef

> OsIsrTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsIsrAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

> ARElement AtpBlueprint AtpBlueprintable

OsIsrExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsrCategory: EcucEnumerationParamDef +literal

+literal

+parameter

+reference

+subContainer

OsIsrResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsrTimingProtection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

+parameter

+parameter

+parameter

+subContainer

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

**Figure 10.8: OsIsr configuration overview**

241 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

+parameter

+reference

+ sectionType: MemorySectionType [0..1]

OsIsrPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

OsIsrResourceLockResourceRef: EcucReferenceDef

+destination

OsIsrResourceLockBudget: EcucFloatParamDef

OsIsrOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

min = 0 max = INF

<span id="page-241-0"></span>**10.2.18 OsIsrResourceLock**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-241-1"></span>**10.2.19 OsIsrTimingProtection**

**Parent Container** [OsIsr](#page-237-2)

**SWS Item [ECUC\_Os\_00326] Container Name** OsIsrTimingProtection

**SWS Item [ECUC\_Os\_00390]**

**Parent Container** [OsIsrResourceLock](#page-241-4)

**Type** Reference to [OsResource](#page-249-1)

**Parameter Name** OsIsrResourceLockResourceRef

**SWS Item [ECUC\_Os\_00388] Container Name** OsIsrResourceLock **Parent Container** [OsIsrTimingProtection](#page-241-3)

**SWS Item [ECUC\_Os\_00389] Parameter Name** OsIsrResourceLockBudget **Parent Container** [OsIsrResourceLock](#page-241-4)

**Type** EcucFloatParamDef

**Description** This container contains a list of times the interrupt uses resources.

<span id="page-241-4"></span><span id="page-241-2"></span>resource (in seconds).

**Description** Reference to the resource the locking time is depending on

**Description** This parameter contains the maximum time the interrupt is allowed to hold the given

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-241-3"></span>5

242 of 335 Document ID 34: AUTOSAR\_SWS\_OS

dependency: Required for scalability class 2 and 4

<span id="page-242-1"></span>4

If the container exists, the timing protection is used for this interrupt. If the container

does not exist, the interrupt is not supervised regarding timing violations.

interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in seconds).

**Description** This container contains all parameters which are related to timing protection

**Description** This parameter contains the maximum time for which the ISR is allowed to lock all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The parameter contains the maximum allowed execution time of the interrupt (in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

243 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-242-0"></span>dependency: Required for scalability class 2 and 4

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00229]**

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00222] Parameter Name** OsIsrExecutionBudget **Parent Container** [OsIsrTimingProtection](#page-241-3)

**Type** EcucFloatParamDef

**Parameter Name** OsIsrAllInterruptLockBudget **Parent Container** [OsIsrTimingProtection](#page-241-3)

**SWS Item [ECUC\_Os\_00387]**

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00223] Parameter Name** OsIsrTimeFrame **Parent Container** [OsIsrTimingProtection](#page-241-3)

**Type** EcucFloatParamDef

**Parameter Name** OsIsrOsInterruptLockBudget **Parent Container** [OsIsrTimingProtection](#page-241-3)

**Description** This parameter contains the maximum time for which the ISR is allowed to lock all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-243-1"></span>Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-243-0"></span>dependency: Required for scalability class 2 and 4

**Description** This parameter contains the minimum inter-arrival time between successive interrupts

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

resources.

244 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsIsrResourceLock](#page-241-4) 0..\* This container contains a list of times the interrupt uses

(in seconds).

**Container Name Multiplicity Scope / Dependency**

<span id="page-244-0"></span>**10.2.20 OsOS**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00044]**

**SWS Item [ECUC\_Os\_01019] Parameter Name** OsNumberOfCores

**Type** EcucIntegerParamDef

**Description** OS is the object used to define ISO 17356-3 properties for an ISO 17356 application. Per CPU exactly one OS object has to be defined.

<span id="page-244-2"></span><span id="page-244-1"></span>The OS uses the value internally. It depends on the ECU HW.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-244-3"></span>customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to the scalability

If the scalability class is omitted this translates to the OIL AUTO mechanism.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A scalability class for each System Object "OS" has to be selected. In order to

SC1 – SC2 – SC3 –

SC4 –

**Link time** –

**Post-build time** –

245 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

**Description** Maximum number of cores that are controlled by the OS.

**Container Name** OsOS **Parent Container** [Os](#page-212-1)

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Os\_00259] Parameter Name** OsScalabilityClass

**Type** EcucEnumerationParamDef

classes.

**SWS Item [ECUC\_Os\_00307] Parameter Name** OsStackMonitoring

**Type** EcucBooleanParamDef

**Description** Select stack monitoring of Tasks/Category 2 ISRs

true: Stacks are monitored false: Stacks are not monitored

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The Status attribute specifies whether a system with standard or extended status has

STANDARD –

**Link time** –

**Post-build time** –

**Description** The OsUseArti attribute defines whether the OS uses and calls ARTI hooks. This

**Link time** –

**Post-build time** –

5

246 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-245-0"></span>to be used. Automatic assignment is not supported for this attribute.

includes also the generation of related ARTI artifacts by the generator.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsStatus **Parent Container** [OsOS](#page-244-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsUseArti **Parent Container** [OsOS](#page-244-1)

**Scope / Dependency** scope: local

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 1

**SWS Item [ECUC\_Os\_00047] Parameter Name** OsUseGetServiceId

**Description** As defined by ISO 17356

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00406]**

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00046]**

**Type** EcucEnumerationParamDef

**Range** EXTENDED –

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsHooks](#page-234-2) 1 Container to structure all hooks belonging to the OS

247 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-246-0"></span>used within the application.

**Description** The OsUseResScheduler attribute defines whether the resource RES\_SCHEDULER is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsOS](#page-244-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Os\_00049] Parameter Name** OsUseResScheduler

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00048] Parameter Name** OsUseParameterAccess

**Description** As defined by ISO 17356

**Type** EcucBooleanParamDef

**Value Configuration Class**

STANDARD: EcucEnumerationLiteralDef

EXTENDED: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

SC1: EcucEnumerationLiteralDef

SC2: EcucEnumerationLiteralDef

SC3: EcucEnumerationLiteralDef

SC4: EcucEnumerationLiteralDef

OsUseResScheduler: EcucBooleanParamDef defaultValue = true

OsUseArti: EcucBooleanParamDef

+parameter

+parameter

+parameter

OsUseParameterAccess: EcucBooleanParamDef

OsOS:

+container

<span id="page-247-0"></span>**10.2.21 OsPeripheralArea**

**Parent Container** [Os](#page-212-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00397] Container Name** OsPeripheralArea

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucParamConfContainerDef OsStatus:

+parameter

EcucEnumerationParamDef

OsScalabilityClass: EcucEnumerationParamDef lowerMultiplicity = 0

OsStackMonitoring: EcucBooleanParamDef

OsUseGetServiceId: EcucBooleanParamDef

+parameter

+parameter

+parameter

+subContainer

+parameter

OsHooks: EcucParamConfContainerDef

OsNumberOfCores: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.9: OsOs configuration overview**

**Description** Container to structure the configuration parameters of one peripheral area. The

**Link time** –

**Post-build time** –

248 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-247-1"></span>container short name can be used to access this area.

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Os\_00400]**

**Parent Container** [OsPeripheralArea](#page-247-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00401]**

**Parent Container** [OsPeripheralArea](#page-247-1)

**Type** Reference to [OsApplication](#page-220-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00398] Parameter Name** OsPeripheralAreaId **Parent Container** [OsPeripheralArea](#page-247-1) **Description** Id of peripheral area.

**Range** 0 .. 18446744073709551615

**Parameter Name** OsPeripheralAreaStartAddress

**Description** First valid address of a peripheral area.

**Parameter Name** OsPeripheralAreaAccessingApplication

**Description** Reference to application which have access to this object.

**SWS Item [ECUC\_Os\_00399]**

**Parent Container** [OsPeripheralArea](#page-247-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Parameter Name** OsPeripheralAreaEndAddress

**Description** Last valid address of a peripheral area.

<span id="page-248-1"></span>**Pre-compile time** X All Variants

<span id="page-248-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-248-2"></span>5

249 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

4

**Description** An OsResource object is used to co-ordinate the concurrent access by tasks and ISRs

hardware area.

**Description** This specifies the type of the resource.

**Type** EcucEnumerationParamDef

<span id="page-249-1"></span>to a shared resource, e.g. the scheduler, any program sequence, memory or any

INTERNAL The resource is an internal resource. LINKED The resource is a linked resource (a second

STANDARD The resource is a standard resource.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

250 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to applications which have an access to this object.

name for a existing resource).

**Post-Build Variant Value** false **Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00252] Container Name** OsResource

**SWS Item [ECUC\_Os\_00050] Parameter Name** OsResourceProperty

**Parent Container** [OsResource](#page-249-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsResource](#page-249-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00051]**

**Parameter Name** OsResourceAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Value Configuration Class**

**No Included Containers**

<span id="page-249-0"></span>**10.2.22 OsResource**

**Configuration Parameters**

**Range**

**Parent Container** [Os](#page-212-1)

4

**Description** The link to the resource. Must be valid if OsResourceProperty is LINKED. If Os

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

OsResourceProperty: EcucEnumerationParamDef

OsResourceAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 10.10: OsResource configuration overview**

<span id="page-250-1"></span>5

251 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OsResourceLinkedResourceRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+destination

+parameter

+reference

STANDARD: EcucEnumerationLiteralDef

> OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LINKED: EcucEnumerationLiteralDef

INTERNAL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

ResourceProperty is not LINKED the value is ignored.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [OsResource](#page-249-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-250-0"></span>**10.2.23 OsScheduleTable**

**Parent Container** [Os](#page-212-1)

**SWS Item [ECUC\_Os\_00141] Container Name** OsScheduleTable

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Os\_00052]**

**Parameter Name** OsResourceLinkedResourceRef

**Type** Reference to [OsResource](#page-249-1)

<span id="page-251-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

encapsulation of a statically defined set of alarms that cannot be modified at runtime.

false: the schedule table processing stops when the final expiry point is processed.

**Description** An OsScheduleTable addresses the synchronization issue by providing an

**Description** This parameter defines the modulus of the schedule table (in ticks).

**Link time** –

**Post-build time** –

**Description** true: first expiry point on the schedule table shall be processed at final expiry point delay ticks after the final expiry point is processed.

**Link time** –

**Post-build time** –

**Description** This parameter contains a reference to the counter which drives the schedule table.

**Link time** –

**Post-build time** –

252 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00145]**

**Parent Container** [OsScheduleTable](#page-250-1)

**Parameter Name** OsScheduleTableCounterRef

**Type** Reference to [OsCounter](#page-229-4)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00144] Parameter Name** OsScheduleTableRepeating

**Parent Container** [OsScheduleTable](#page-250-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00053] Parameter Name** OsScheduleTableDuration **Parent Container** [OsScheduleTable](#page-250-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**SWS Item [ECUC\_Os\_00054]**

**Parent Container** [OsScheduleTable](#page-250-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** OsSchTblAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to applications which have an access to this object.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

tables during runtime.

and/or sets events

schedule table.

on startup of the Operating System. The options to start a schedule table correspond to the API calls to start schedule

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsScheduleTableAutostart](#page-253-1) 0..1 This container specifies if and how the schedule table is started

[OsScheduleTableExpiryPoint](#page-256-2) 1..\* The point on a Schedule Table at which the OS activates tasks

[OsScheduleTableSync](#page-258-3) 0..1 This container specifies the synchronization parameters of the

253 of 335 Document ID 34: AUTOSAR\_SWS\_OS

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTableRepeating: EcucBooleanParamDef

+parameter

+reference

+subContainer

OsScheduleTableCounterRef: EcucReferenceDef

OsScheduleTableExpiryPoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> OsScheduleTableSync: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsScheduleTableAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+subContainer

+subContainer

<span id="page-253-0"></span>**10.2.24 OsScheduleTableAutostart**

**SWS Item [ECUC\_Os\_00335] Container Name** OsScheduleTableAutostart

**Parent Container** [OsScheduleTable](#page-250-1)

**Configuration Parameters**

OsScheduleTableDuration: EcucIntegerParamDef

AUTOSAR CP R22-11

OsEvent: EcucParamConfCo upperMultiplic lowerMultiplici

OsScheduleTableSe

+destination

OsScheduleTableMaxSh EcucIntegerParamD min = 0

> EcucIntegerParam min = 0

> > +referenc

OsAppMo EcucParamConfC upperMultipli lowerMultipli

OsScheduleTableAutosta EcucEnumerationPara

> NONE: EcucEnumerationL

IMPLICIT: EcucEnumerationL

EXPLICIT: EcucEnumerationL

+literal

+literal

+literal

+destination

EcucReferenc OsScheduleTableEventSetting:

+reference

+parameter

+parameter

+parameter

upperMultiplicity = 1 OsScheduleTableMaxLe

EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblAdjustableExpPoint: EcucParamConfContainerDef lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+subContainer

+parameter

+subContainer

OsScheduleTableTaskActivation: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblExpPointOffset: EcucIntegerParamDef min = 0

> OsScheduleTableAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsScheduleTblSyncStrategy: EcucEnumerationParamDef defaultValue = NONE

OsScheduleTblExplicitPrecision: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0

<span id="page-253-1"></span>Operating System. The options to start a schedule table correspond to the API calls to

+parameter

**Figure 10.11: OsScheduleTable configuration overview**

**Description** This container specifies if and how the schedule table is started on startup of the

254 of 335 Document ID 34: AUTOSAR\_SWS\_OS

start schedule tables during runtime.

+parameter

+reference

+parameter

OsScheduleTableStartValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ABSOLUTE The schedule table is started during startup with

RELATIVE The schedule table is started during startup with

SYNCHRON The schedule table is started during startup with

Relative offset in ticks when the schedule table starts. Only used if the OsSchedule

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Absolute autostart tick value when the schedule table starts. Only used if the Os ScheduleTableAutostartType is ABSOLUTE.

TableAutostartType is RELATIVE.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference in which application modes the schedule table should be started during

5

255 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the StartScheduleTableAbs() service.

the StartScheduleTableRel() service.

the StartScheduleTableSynchron() service.

**SWS Item [ECUC\_Os\_00056]**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Os\_00058]**

**Parameter Name** OsScheduleTableAppModeRef **Parent Container** [OsScheduleTableAutostart](#page-253-1)

**Type** Reference to [OsAppMode](#page-229-3)

startup

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00057]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** OsScheduleTableStartValue **Parent Container** [OsScheduleTableAutostart](#page-253-1)

**Value Configuration Class**

**Range**

**Parameter Name** OsScheduleTableAutostartType **Parent Container** [OsScheduleTableAutostart](#page-253-1)

**Type** EcucEnumerationParamDef

**Description** This specifies the type of the autostart for the schedule table.

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-255-1"></span>**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

<span id="page-255-0"></span>**10.2.25 OsScheduleTableEventSetting**

**SWS Item [ECUC\_Os\_00059]**

**SWS Item [ECUC\_Os\_00060]**

**Type** Reference to [OsEvent](#page-233-2)

**Container Name** OsScheduleTableEventSetting **Parent Container** [OsScheduleTableExpiryPoint](#page-256-2)

**Parameter Name** OsScheduleTableSetEventRef **Parent Container** [OsScheduleTableEventSetting](#page-255-1)

**Description** Event that is triggered by that schedule table.

**Description** Reference to event that will be set by action

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Description** – **Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00061]**

**Type** Reference to [OsTask](#page-260-1)

**Parameter Name** OsScheduleTableSetEventTaskRef **Parent Container** [OsScheduleTableEventSetting](#page-255-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

256 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-256-0"></span>**10.2.26 OsScheduleTableExpiryPoint**

**SWS Item [ECUC\_Os\_00143]**

**Parent Container** [OsScheduleTable](#page-250-1)

**SWS Item [ECUC\_Os\_00062]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Container Name** OsScheduleTableExpiryPoint

**Parameter Name** OsScheduleTblExpPointOffset **Parent Container** [OsScheduleTableExpiryPoint](#page-256-2)

**Container Name Multiplicity Scope / Dependency**

[OsScheduleTblAdjustableExpPoint](#page-257-3) 0..1 Adjustable expiry point

<span id="page-256-1"></span>**10.2.27 OsScheduleTableTaskActivation**

**Container Name** OsScheduleTableTaskActivation **Parent Container** [OsScheduleTableExpiryPoint](#page-256-2)

**Parameter Name** OsScheduleTableActivateTaskRef **Parent Container** [OsScheduleTableTaskActivation](#page-256-3)

**Description** Task that is triggered by that schedule table.

**Description** Reference to task that will be activated by action

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-256-3"></span>5

257 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**SWS Item [ECUC\_Os\_00066]**

**SWS Item [ECUC\_Os\_00067]**

**Type** Reference to [OsTask](#page-260-1)

**Description** The point on a Schedule Table at which the OS activates tasks and/or sets events

**Description** The offset from zero (in ticks) at which the expiry point is to be processed.

**Link time** –

**Post-build time** –

[OsScheduleTableEventSetting](#page-255-1) 0..\* Event that is triggered by that schedule table. [OsScheduleTableTaskActivation](#page-256-3) 0..\* Task that is triggered by that schedule table.

<span id="page-256-2"></span>**Pre-compile time** X All Variants

<span id="page-257-3"></span>4

**Description** The maximum positive adjustment that can be made to the expiry point offset (in ticks).

**Link time** –

<span id="page-257-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

258 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** The maximum negative adjustment that can be made to the expiry point offset (in ticks).

**Pre-compile time** X All Variants

<span id="page-257-2"></span>**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-257-0"></span>**10.2.28 OsScheduleTblAdjustableExpPoint**

**Container Name** OsScheduleTblAdjustableExpPoint **Parent Container** [OsScheduleTableExpiryPoint](#page-256-2) **Description** Adjustable expiry point

**Parameter Name** OsScheduleTableMaxLengthen **Parent Container** [OsScheduleTblAdjustableExpPoint](#page-257-3)

**SWS Item [ECUC\_Os\_00068]**

**SWS Item [ECUC\_Os\_00069]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00070]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** OsScheduleTableMaxShorten **Parent Container** [OsScheduleTblAdjustableExpPoint](#page-257-3)

**Value Configuration Class**

<span id="page-258-0"></span>**10.2.29 OsScheduleTableSync**

**Configuration Parameters**

<span id="page-258-3"></span>**SWS Item [ECUC\_Os\_00063] Container Name** OsScheduleTableSync **Parent Container** [OsScheduleTable](#page-250-1)

**SWS Item [ECUC\_Os\_00064]**

**Parent Container** [OsScheduleTableSync](#page-258-3)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** [NONE](#page-258-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Range**

**SWS Item [ECUC\_Os\_00065]**

**Parameter Name** OsScheduleTblSyncStrategy **Parent Container** [OsScheduleTableSync](#page-258-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsScheduleTblExplicitPrecision

**Description** This container specifies the synchronization parameters of the schedule table.

<span id="page-258-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** AUTOSAR OS provides support for synchronization in two ways: explicit and implicit.

EXPLICIT The schedule table is driven by an OS counter

object. IMPLICIT The counter driving the schedule table is the

<span id="page-258-4"></span>NONE No support for synchronisation.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

259 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-258-2"></span>but processing needs to be synchronized with a different counter which is not an OS counter

counter with which synchronisation is required.

**Description** This configuration is only valid if the explicit synchronization is used.

<span id="page-259-0"></span>**10.2.30 OsSpinlock**

**Configuration Parameters**

**SWS Item [ECUC\_Os\_00258]**

**SWS Item [ECUC\_Os\_01038] Parameter Name** OsSpinlockLockMethod

**Type** EcucEnumerationParamDef

**Default value** [LOCK\\_NOTHING](#page-259-4)

**Scope / Dependency** scope: local

**Parent Container** [OsSpinlock](#page-259-3)

**Scope / Dependency** scope: local

**Parent Container** [OsSpinlock](#page-259-3)

**SWS Item [ECUC\_Os\_01022] Parameter Name** OsSpinlockSuccessor

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_01021]**

**Parameter Name** OsSpinlockAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [OsSpinlock](#page-259-3)

**Multiplicity** 1

**Range**

**Description** An OsSpinlock object is used to co-ordinate concurrent access by TASKs/ISR2s on different cores to a shared resource.

**Description** Lock method which is used when a spinlock is taken. Note that it is possible that a user

LOCK\_ALL\_INTERRUPTS – LOCK\_CAT2\_INTERRUPTS – LOCK\_NOTHING –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-259-2"></span>5

260 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-259-4"></span>LOCK\_WITH\_RES\_ SCHEDULER

**Description** Reference to OsApplications that have an access to this object.

<span id="page-259-3"></span><span id="page-259-1"></span>(e.g. a Task) might hold more than one spinlock. In this case the last lock taken is forced to use at least a lock methode which locks as strong as the current one.

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name** OsSpinlock

**Parent Container** [Os](#page-212-1)

4

the order of the linked list. It is allowed to skip a spinlock. If no linked list is specified, spinlocks cannot be nested.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

OsSpinlockAccessingApplication: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* OsSpinlockSuccessor: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

OsSpinlockLockMethod: EcucEnumerationParamDef defaultValue = LOCK\_NOTHING

<span id="page-260-1"></span>**Figure 10.12: OsSpinlock configuration overview**

261 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+parameter

+reference

+reference

+destination

To check whether a spinlock can be occupied (in a nested way) without any danger of deadlock, a linked list of spinlocks can be defined. A spinlock can only be occupied in

> OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+literal

+literal

+literal

+literal

LOCK\_ALL\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_CAT2\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_WITH\_RES\_SCHEDULER: EcucEnumerationLiteralDef

LOCK\_NOTHING: EcucEnumerationLiteralDef

**Description** Reference to OsApplications that have an access to this object.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_Os\_00073]**

**Description** This container represents an ISO 17356 task.

**Container Name** OsTask **Parent Container** [Os](#page-212-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-260-0"></span>**10.2.31 OsTask**

**Configuration Parameters**

**Type** Reference to [OsSpinlock](#page-259-3)

**SWS Item [ECUC\_Os\_00074] Parameter Name** OsTaskActivation

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** This attribute defines the maximum number of queued activation requests for the task.

task. Note that the value must be a natural number starting at 1.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter specifies the period in seconds of this task in case of a cyclically

activated task.

unknown period value.

A value equal to "1" means that at any time only a single activation is permitted for this

If this parameter is not given the task can be activated sporadicly or cyclically with a

This value is information, e.g. for time base calculations in the RTE in case Timing Events are mapped onto this OsTask.Be aware, that this parameter is not supposed to be relevant for the OS! This information is given as part of the OS configuration to

understood as a relative value, i.e. the values show only the relative ordering of the

ISO 17356-3 defines the lowest priority as zero (0); larger values correspond to higher

support configuration work flows using a fixed set of OsTasks.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The priority of a task is defined by the value of this attribute. This value has to be

5

262 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**SWS Item [ECUC\_Os\_00075] Parameter Name** OsTaskPriority **Parent Container** [OsTask](#page-260-1)

tasks.

priorities.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00404] Parameter Name** OsTaskPeriod **Parent Container** [OsTask](#page-260-1)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** The OsTaskSchedule attribute defines the preemptability of the task.

**Range** FULL Task is preemptable.

**Pre-compile time** X All Variants

NON Task is not preemptable.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-262-0"></span>**Post-build time** –

**Link time** –

5

263 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to applications which have an access to this object.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Reference to the memory mapping containing details about the section where the code

**Pre-compile time** X All Variants

If this attribute is set to NON, no internal resources may be assigned to this task.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Os\_00077]**

**Parameter Name** OsTaskAccessingApplication

**Type** Reference to [OsApplication](#page-220-1)

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00402]**

**Parameter Name** OsMemoryMappingCodeLocationRef

is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00076] Parameter Name** OsTaskSchedule

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

application modes.

protection of the task.

the system start-up procedure or not for some specific

modes in which the task is auto-started.

If the task shall be activated during the system start-up, this container is present and holds the references to the application

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference defines the list of events the extended task may react on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsTaskAutostart](#page-265-3) 0..1 This container determines whether the task is activated during

[OsTaskTimingProtection](#page-266-2) 0..1 This container contains all parameters regarding timing

264 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** This reference defines a list of resources accessed by this task.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Os\_00079] Parameter Name** OsTaskResourceRef

**Type** Reference to [OsResource](#page-249-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Os\_00078] Parameter Name** OsTaskEventRef

**Type** Reference to [OsEvent](#page-233-2)

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

AUTOSAR CP R22-11

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsTaskResourceLockResourceRef: EcucReferenceDef

OsTaskResourceLockBudget: EcucFloatParamDef

OsTaskAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

min = 0 max = INF

> OsTaskTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskResourceLock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> OsTaskExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+reference

**Figure 10.13: OsTask configuration overview**

265 of 335 Document ID 34: AUTOSAR\_SWS\_OS

+parameter

+parameter

+subContainer

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter

+parameter

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

+reference

OsTaskPriority: EcucIntegerParamDef

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+parameter

+reference

NON: EcucEnumerationLiteralDef FULL: EcucEnumerationLiteralDef

> min = 0 max = 4294967295

+literal

+literal

+parameter

+destination

+reference

OsTaskAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsTaskResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference +destination

OsTaskTimingProtection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsTaskAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

> > OsTaskPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+subContainer

OsTaskEventRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskActivation: EcucIntegerParamDef

OsTaskSchedule: EcucEnumerationParamDef

> min = 1 max = 4294967295

+reference

+subContainer

+parameter

+parameter

<span id="page-265-0"></span>**10.2.32 OsTaskAutostart**

**Configuration Parameters**

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-265-1"></span>**10.2.33 OsTaskResourceLock**

**SWS Item [ECUC\_Os\_00082] Container Name** OsTaskResourceLock **Parent Container** [OsTaskTimingProtection](#page-266-2)

**SWS Item [ECUC\_Os\_00083]**

**Type** EcucFloatParamDef

**Parameter Name** OsTaskResourceLockBudget **Parent Container** [OsTaskResourceLock](#page-265-4)

seconds)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range** [0 .. INF]

**SWS Item [ECUC\_Os\_00080] Container Name** OsTaskAutostart

**SWS Item [ECUC\_Os\_00081] Parameter Name** OsTaskAppModeRef **Parent Container** [OsTaskAutostart](#page-265-3)

**Type** Reference to [OsAppMode](#page-229-3)

**Description** This container determines whether the task is activated during the system start-up procedure or not for some specific application modes.

**Description** Reference to application modes in which that task is activated on startup of the OS

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains the worst case time between getting and releasing a given

**Description** This parameter contains the maximum time the task is allowed to lock the resource (in

<span id="page-265-2"></span>5

266 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-265-4"></span>resource (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-265-3"></span>If the task shall be activated during the system start-up, this container is present and holds the references to the application modes in which the task is auto-started.

4

dependency: Required for scalability class 2 and 4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains all parameters regarding timing protection of the task.

**Description** This parameter contains the maximum time for which the task is allowed to lock all

**Link time** –

**Post-build time** –

5

267 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

<span id="page-266-2"></span><span id="page-266-1"></span>interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-266-0"></span>**10.2.34 OsTaskTimingProtection**

**Parent Container** [OsTask](#page-260-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Os\_00325] Container Name** OsTaskTimingProtection

**SWS Item [ECUC\_Os\_00085]**

**Type** EcucFloatParamDef

**Parameter Name** OsTaskAllInterruptLockBudget **Parent Container** [OsTaskTimingProtection](#page-266-2)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00084]**

**Parent Container** [OsTaskResourceLock](#page-265-4)

**Type** Reference to [OsResource](#page-249-1)

**Parameter Name** OsTaskResourceLockResourceRef

**Description** Reference to the resource used by the task

**Value Configuration Class**

4

<span id="page-267-0"></span>dependency: Required for scalability class 2 and 4

**Description** This parameter contains the maximum allowed execution time of the task (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

268 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-267-1"></span>dependency: Required for scalability class 2 and 4

**Description** This parameter contains the maximum time for which the task is allowed to lock all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Os\_00086]**

**Type** EcucFloatParamDef

**Parameter Name** OsTaskOsInterruptLockBudget **Parent Container** [OsTaskTimingProtection](#page-266-2)

**SWS Item [ECUC\_Os\_00185] Parameter Name** OsTaskExecutionBudget **Parent Container** [OsTaskTimingProtection](#page-266-2)

**Type** EcucFloatParamDef

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Os\_00391] Parameter Name** OsTaskTimeFrame **Parent Container** [OsTaskTimingProtection](#page-266-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-268-0"></span>**10.2.35 OsTimeConstant**

**Configuration Parameters**

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_Os\_00386] Container Name** OsTimeConstant **Parent Container** [OsCounter](#page-229-4)

**SWS Item [ECUC\_Os\_00002] Parameter Name** OsTimeValue **Parent Container** [OsTimeConstant](#page-268-2)

**Type** EcucFloatParamDef

**Description** The minimum inter-arrival time between activations and/or releases of a task (in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only available in scalability class 2 and 4

[OsTaskResourceLock](#page-265-4) 0..\* This container contains the worst case time between getting and

**Description** Allows the user to define constants which can be e.g. used to compare time values with

5

269 of 335 Document ID 34: AUTOSAR\_SWS\_OS

releasing a given resource (in seconds).

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to

<span id="page-268-1"></span>seconds).

**Container Name Multiplicity Scope / Dependency**

<span id="page-268-2"></span>timer tick values.

the nearest fitting tick value.

**Description** This parameter contains the value of the constant in seconds.

4

<span id="page-269-0"></span>**10.3 Containers and configuration parameter extensions of the**

This section describes the content of the IOC Configuration Description that is needed

OsIocSendingOsApplicationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

OsIocSenderId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

OsIocReceivingOsApplicationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+destination

OsIocReceiverPullCB: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DO\_NOT\_CARE: EcucEnumerationLiteralDef

+destination

OsApplication: EcucParamConfContainerDef upperMultiplicity = \*

+literal

FUNCTION: EcucEnumerationLiteralDef

> OsIocReceiverId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

MACRO: EcucEnumerationLiteralDef

+reference

+literal

+literal

+parameter

OsIocDataTypeRef: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.14: OsIoc configuration overview**

270 of 335 Document ID 34: AUTOSAR\_SWS\_OS

lowerMultiplicity = 0 OsIocBufferLength:

+parameter

+container

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

OsIocInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 OsIocDataPropertyIndex: EcucIntegerParamDef max = 255 upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+reference

+parameter

+parameter

EcucIntegerParamDef max = 4294967295 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+subContainer

+subContainer

OsIocReceiverProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OsIocSenderProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OsIocFunctionImplementationKind: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DO\_NOT\_CARE

+parameter

+parameter

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**IOC**

**Scope / Dependency** scope: ECU

for the generation of the IOC API.

OsIoc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

OsIocCommunication: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+container

OsIocDataProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Pre-compile time** X All Variants

<span id="page-270-4"></span>communication between software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N

mapping to 1:1). Example:

• <NameSpace>\_UniqueID

<span id="page-270-2"></span>software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N mapping to 1:1). Example:

This configuration information shall allow the optimization of the needed memory for

communications requiring buffers within the RTE and within the IOC.

<span id="page-270-0"></span>**10.3.1 OsIoc**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Os\_01000]**

**Description** Configuration of the IOC (Inter OS Application Communicator).

[OsIocCommunication](#page-270-2) 0..\* Representation of a 1:1 or N:1 or N:M (unqueued only)

**Description** Representation of a 1:1 or N:1 or N:M (unqueued only) communication between

<span id="page-270-3"></span>• <NameSpace>\_UniqueID

**Description** This attribute defines the size of the IOC internal queue to be allocated for a queued

5

271 of 335 Document ID 34: AUTOSAR\_SWS\_OS

communication.

**Container Name Multiplicity Scope / Dependency**

**Container Name** OsIoc **Parent Container** [Os](#page-212-1)

<span id="page-270-1"></span>**10.3.2 OsIocCommunication**

**Parent Container** [OsIoc](#page-270-4)

**Configuration Parameters**

**SWS Item [ECUC\_Os\_01003] Container Name** OsIocCommunication

**SWS Item [ECUC\_Os\_01001] Parameter Name** OsIocBufferLength **Parent Container** [OsIocCommunication](#page-270-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[OsIocDataProperties](#page-275-1) 1..\* Data properties of the data to be transferred on the IOC

**Description** Representation of sender properties for one communication. For each OsIoc

**Description** This parameter is used to select whether this communication is implemented as a

<span id="page-271-2"></span>5

272 of 335 Document ID 34: AUTOSAR\_SWS\_OS

macro or as a function.

[OsIocReceiverProperties](#page-273-1) 1..\* Representation of receiver properties for one communication.

[OsIocSenderProperties](#page-271-1) 1..\* Representation of sender properties for one communication. For

Ref = 1.

Communication.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

communication channel.

within an OsIocCommunication.

For each OsIocCommunication one (1:1) or many receivers (N:M) have to be defined. This container should be instantiated

each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M

This container should be instantiated within an OsIoc

<span id="page-271-1"></span>Communication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M communication) is only allowed for Multiplicity of OsIocDataTypeRef =

DO\_NOT\_CARE It is not defined whether a macro or a function is used. FUNCTION Communication is implemented as a function

MACRO Communication is implemented as a macro

This container should be instantiated within an OsIocCommunication.

communication) is only allowed for Multiplicity of OsIocDataType

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-271-0"></span>**10.3.3 OsIocSenderProperties**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_Os\_01015] Container Name** OsIocSenderProperties **Parent Container** [OsIocCommunication](#page-270-2)

**SWS Item [ECUC\_Os\_01036]**

**Multiplicity** 0..1

**Parent Container** [OsIocSenderProperties](#page-271-1)

**Type** EcucEnumerationParamDef

1.

**Parameter Name** OsIocFunctionImplementationKind

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Representation of a sender in a N:1 or N:M communication to distinguish between

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This attribute is a reference to the sending OS-Application instance defined in the

<span id="page-272-0"></span>configuration file of the OS.

the code generation like:

be realized

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

273 of 335 Document ID 34: AUTOSAR\_SWS\_OS

This parameter does not exist in 1:1 communication.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This information shall allows the generator to get additional information necessary for

• Interrupt details in case of cross core notification to realize over IRQs

which protection boundaries have to be crossed.

• The protection properties of the communicating OS-Applications to find out

• The core identifiers to find out if an intra or an inter core communication has to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** [DO\\_NOT\\_CARE](#page-271-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_Os\_01014]**

**Parent Container** [OsIocSenderProperties](#page-271-1)

**Type** Reference to [OsApplication](#page-220-1)

**Parameter Name** OsIocSendingOsApplicationRef

**SWS Item [ECUC\_Os\_01016] Parameter Name** OsIocSenderId **Parent Container** [OsIocSenderProperties](#page-271-1)

**Type** EcucIntegerParamDef

senders.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Post-build time** –

**Description** Representation of receiver properties for one communication. For each OsIoc

**Description** This parameter is used to select whether this communication is implemented as a

macro or as a function.

should be instantiated within an OsIocCommunication.

<span id="page-273-1"></span>Communication one (1:1) or many receivers (N:M) have to be defined. This container

<span id="page-273-2"></span>DO\_NOT\_CARE It is not defined whether a macro or a function is used. FUNCTION Communication is implemented as a function

MACRO Communication is implemented as a macro

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Representation of a receiver in a N:M communication to distinguish between receivers.

5

274 of 335 Document ID 34: AUTOSAR\_SWS\_OS

This parameter does not exist in 1:1 or N:1 communication.

**Scope / Dependency** scope: local

<span id="page-273-0"></span>**10.3.4 OsIocReceiverProperties**

**SWS Item [ECUC\_Os\_01017] Container Name** OsIocReceiverProperties **Parent Container** [OsIocCommunication](#page-270-2)

**SWS Item [ECUC\_Os\_01037]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [OsIocReceiverProperties](#page-273-1)

**Type** EcucEnumerationParamDef

**Default value** [DO\\_NOT\\_CARE](#page-273-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 255

**SWS Item [ECUC\_Os\_00407] Parameter Name** OsIocReceiverId **Parent Container** [OsIocReceiverProperties](#page-273-1)

**Type** EcucIntegerParamDef

**Parameter Name** OsIocFunctionImplementationKind

**No Included Containers**

**Configuration Parameters**

**Range**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-274-1"></span>**Post-build time** –

**Description** This attribute defines the name of a callback function that the IOC shall call on the receiving core for each data reception.

function on the receiving core.

Example: void RTE\_ReceiverPullCB\_RTE25 (void).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-274-0"></span>5

275 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

module, followed with a callback name and followed by the IocId.

In case of non existence of this attribute no ReceiverPullCB notification shall be applied by the IOC. The name of the function shall begin with the name of the receiving

If this attribute does not exist, it means that no ReceiverPullCB shall be called (No notification from IOC is required). If this attribute exists the IOC shall call the callback

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_01012]**

**Parent Container** [OsIocReceiverProperties](#page-273-1)

**Parameter Name** OsIocReceivingOsApplicationRef

**Value Configuration Class**

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_Os\_01010] Parameter Name** OsIocReceiverPullCB **Parent Container** [OsIocReceiverProperties](#page-273-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** This attribute is a reference to the receiving OsApplication instance defined in the

which protections have to be crossed

**Pre-compile time** X All Variants

This information allows for the generator to get additional information necessary for the

• The protection properties of the communicating OsApplications to find out

• Interrupt details in case of cross core notification to realize over IRQs

• The core identifiers to find out if an intra or an inter core communication has to

configuration file of the OS.

be realized

**Link time** –

<span id="page-275-1"></span>**Post-build time** –

**Description** Data properties of the data to be transferred on the IOC communication channel.

**Description** This parameter is used to define in which order the data is send, e.g. whether IocSend Group(A,B) or IocSendGroup(B,A) shall be used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

276 of 335 Document ID 34: AUTOSAR\_SWS\_OS

code generation like:

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

<span id="page-275-0"></span>**10.3.5 OsIocDataProperties**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_01023] Container Name** OsIocDataProperties **Parent Container** [OsIocCommunication](#page-270-2)

**SWS Item [ECUC\_Os\_01035] Parameter Name** OsIocDataPropertyIndex **Parent Container** [OsIocDataProperties](#page-275-1)

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**Type** Reference to [OsApplication](#page-220-1)

**SWS Item [ECUC\_Os\_01024] Parameter Name** OsIocInitValue **Parent Container** [OsIocDataProperties](#page-275-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Os\_00405]**

**Parent Container** [OsIocDataProperties](#page-275-1)

**Parameter Name** OsMemoryMappingCodeLocationRef

**Type** Foreign reference to SW-ADDR-METHOD

**SWS Item [ECUC\_Os\_01005] Parameter Name** OsIocDataTypeRef **Parent Container** [OsIocDataProperties](#page-275-1)

**Value Configuration Class**

**Description** Initial Value for the data to be transferred on the IOC communication channel.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is the type of the data to be transferred on the IOC communication channel. This

Group function (Xxx= CHOICE [Send, Receive, Write, Read]).

**Pre-compile time** X All Variants

operations within the Ioc module.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

<span id="page-276-0"></span>buffer is placed.

**Multiplicity Configuration Class Pre-compile time** X All Variants

for multiplicity of OsIocDataTypeRef = 1

**Link time** –

**Post-build time** –

**Link time** –

5

277 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Reference to the memory mapping containing details about the section where the IOC

attribute is necessary to generate the parameter type of the Ioc functions. Additionally this information should be used to compute the data size for necessary data copy

If more than one attribute is defined, the IOC generator should generate an IocXxx

N:1 or N:M communication (Multiplicity of OsIocSenderProperties > 1) is only allowed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

This section describes the structure (containers) and the parameters of ARTI objects related to the OS configuration. ARTI objects are defined by the MOD\_ARTI model.

For a detailed description of the referenced ARTI parameters, please see chapter 10

**Description** The ArtiHardware container contains ARTI extensions to the EcucHardware module.

[ArtiHardwareCoreClass](#page-278-1) 0..1 Contains the layout of an ARTI "Core" object, extending the Ecuc

[ArtiHardwareCoreInstance](#page-281-1) 0..\* Description: Represents an instance of an ARTI "Core" object,

CoreDefinition.

**Link time** –

<span id="page-277-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

multiplicity 1..\*), else optional.

extending the EcucCoreDefinition. When using ARTI for debugging or hardware based tracing, this is mandatory (i.e.

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-277-0"></span>**10.4 Containers and configuration parameters for ARTI**

of [\[9\]](#page-20-47). Also refer to application note [12.7](#page-327-1) of this document.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**No Included Containers**

<span id="page-277-1"></span>**10.4.1 ArtiHardware**

**Parent Container** Arti

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**<CONTAINERS>**

**<...>**

**<ECUC-CONTAINER-VALUE>**

**SWS Item [ECUC\_Arti\_00061] Container Name** ArtiHardware

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**ArtiCoreClass**</SHORT-NAME>**

**<SHORT-NAME>**Vendor1ArtiHardware**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>** /AUTOSAR/Arti/ArtiHardware**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreClass**</DEFINITION-REF>**

278 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Scope / Dependency** scope: ECU

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**<...>**

**<...>**

**</CONTAINERS>**

**<SHORT-NAME>**ArtiCore0**</SHORT-NAME>**

**<SHORT-NAME>**ArtiCore1**</SHORT-NAME>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**SWS Item [ECUC\_Arti\_00062] Container Name** ArtiHardwareCoreClass

**SWS Item [ECUC\_Arti\_00054]**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Parameter Name** ArtiHardwareCoreClassCurrentApplicationRef

parameter.

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiHardware](#page-277-2)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-278-0"></span>**10.4.2 ArtiHardwareCoreClass**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

**Description** Contains the layout of an ARTI "Core" object, extending the EcucCoreDefinition.

**Link time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentApplicationInstance

**Link time** –

**Link time** –

279 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-278-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Arti\_00056]**

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_Arti\_00066]**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Parameter Name** ArtiHardwareCoreClassLastErrorRef

parameter.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00064]**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00058]**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Value Configuration Class**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Parameter Name** ArtiHardwareCoreClassCurrentIsrRef

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiHardwareCoreClassCurrentTaskRef

**Type** Reference to ArtiObjectClassParameter

parameter.

**Parameter Name** ArtiHardwareCoreClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

parameter.

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentIsrInstance

**Link time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentTaskInstance

**Link time** –

**Description** Refers to an ArtiGenericComponentClass that extends the core description.

**Link time** –

**Link time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiLastErrorInstance

5

280 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Link time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiHwCoreInstanceRunning

tasks there is a single variable per task.

**Link time** –

**Link time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

TaskPriority parameter. This attribute specifies how to evaluate the current priority of the task referred by RUNNINGTASK. The current priority can be different from the static task priority as a result of priority ceiling protocol. This attribute differs from Arti CurrentTask->ArtiOsTaskClassPriority as here is a single variable while in multiple

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiHardwareCoreClassRunningTaskPriorityRef

**Type** Reference to ArtiObjectClassParameter

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiCoreClass**</SHORT-NAME>**

ArtiHardware/ArtiHardwareCoreClass/

ArtiHardware/ArtiHardwareCoreClass/

ArtiHardware/ArtiHardwareCoreClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

281 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ArtiHardwareCoreClassCurrentTaskRef**</DEFINITION-REF>**

ArtiHardwareCoreClassCurrentApplicationRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**</VALUE-REF>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**SWS Item [ECUC\_Arti\_00094]**

**Parent Container** [ArtiHardwareCoreClass](#page-278-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</VALUE-REF>**

**Description** Description: Represents an instance of an ARTI "Core" object, extending the EcucCore

mandatory (i.e. multiplicity 1..\*), else optional.

**Description** This parameter represents the "CoreID" as given by the OS, returned by GetCoreID().

**Link time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current application" that is running on this core.

282 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Link time** –

**Link time** –

<span id="page-281-1"></span>Definition. When using ARTI for debugging or hardware based tracing, this is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-281-0"></span>**10.4.3 ArtiHardwareCoreInstance**

**Parent Container** [ArtiHardware](#page-277-2)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00055]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Parameter Name** ArtiHardwareCoreInstanceCurrentApplicationRef

**Type** Reference to ArtiObjectInstanceParameter

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00063] Container Name** ArtiHardwareCoreInstance

**SWS Item [ECUC\_Arti\_00091]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** ArtiHardwareCoreInstanceCoreId **Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**SWS Item [ECUC\_Arti\_00057]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00065]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00060]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Type** Reference to EcucCoreDefinition

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00059]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Parameter Name** ArtiHardwareCoreInstanceCurrentIsrRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceCurrentTaskRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceEcucCoreRef

**Description** Refers to the EcucCoreDefinition of this core.

**Parameter Name** ArtiHardwareCoreInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Description** Refers to an ArtiGenericComponentInstance that extends a core.

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ISR" that is running on this core.

**Link time** –

**Link time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

task" that is running on this core.

**Link time** –

**Link time** –

5

283 of 335 Document ID 34: AUTOSAR\_SWS\_OS

4

**Link time** –

**Link time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "last

error" that happened on this core.

**Link time** –

**Link time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "running

task priority" that is on this core.

**Link time** –

**Link time** –

5

284 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00096]**

**Parameter Name** ArtiHardwareCoreInstanceValidRef **Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00095]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00067]**

**Parent Container** [ArtiHardwareCoreInstance](#page-281-1)

**Parameter Name** ArtiHardwareCoreInstanceLastErrorRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceRunningTaskPriorityRef

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiHardwareCoreInstanceEcucCoreRef**</DEFINITION-REF>**

/Vendor1/Vendor1EcucEcuC/Hardware/Core0**</VALUE-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</VALUE-REF>**

285 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ArtiHardwareInstanceCurrentTaskRef**</DEFINITION-REF>**

ArtiHardwareCoreInstanceCurrentApplicationRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiCore0**</SHORT-NAME>**

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**</VALUE-REF>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**Type** Reference to ArtiObjectInstanceParameter

of this ArtiHwCoreInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-285-0"></span>**10.4.4 ArtiOs**

**SWS Item [ECUC\_Arti\_00071]**

**SWS Item [ECUC\_Arti\_00178]**

**Parameter Name** ArtiOsGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Container Name Multiplicity Scope / Dependency**

**Description** The ArtiOs container contains ARTI extensions to the EcucDefs/Os module.

**Post-build time** –

**Post-build time** –

**Post-build time** –

[ArtiOsAlarmInstance](#page-288-1) 0..\* Represents an instance of an ArtiOsAlarm object, extending the

[ArtiOsClass](#page-291-1) 0..1 Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

[ArtiOsInstance](#page-295-1) 0..1 Represents an instance of an ARTI "Os" object, extending the

[ArtiOsMessageContainerClass](#page-301-1) 0..1 Contains the layout of an ARTI "OsMessageContainer" object.

[ArtiOsMessageContainerInstance](#page-302-1) 0..\* Represents an instance of an "ArtiMessageContainer" object. [ArtiOsResourceClass](#page-305-1) 0..1 Contains the layout of an ArtiOsResource object. The ArtiOs

5

286 of 335 Document ID 34: AUTOSAR\_SWS\_OS

[ArtiOsResourceInstance](#page-306-1) 0..\* Represents an instance of an ArtiOsResource object.

EcuC OsOS. [ArtiOsIsrClass](#page-298-1) 0..1 Contains the layout of an ARTI "OsIsr" object, extending the Ecu C OsIsr. [ArtiOsIsrInstance](#page-299-1) 0..\* Represents an instance of an ARTI "OsIsr" object, extending the EcuC OsIsr.

The "OsMessageContainer" object represents an existing

Resource object represents an OSEK resource.

combination of OSEK messages.

EcuC OsTaskAlarm.

[ArtiOsAlarmClass](#page-287-1) 0..1 Contains the layout of an ArtiOsAlarm object.

[ArtiOsContextClass](#page-292-1) 0..1 Contains the layout of an ARTI "OsContext" object. [ArtiOsContextInstance](#page-293-1) 0..\* Represents an instance of an "ArtiContext" object.

**Description** Refers to an ArtiGenericComponentClass that relates to the OS.

<span id="page-285-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Container Name** ArtiOs **Parent Container** Arti

**Post-Build Variant Multiplicity** true

**Parent Container** [ArtiOs](#page-285-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

object defines the memory area of any stack in the system.

4

[ArtiOsStackClass](#page-309-1) 0..1 Contains the layout of an ArtiOsStack object. The ArtiOsStack

[ArtiOsTaskClass](#page-312-1) 0..1 Contains the layout of an ARTI "OsTask" object, extending the

[ArtiOsTaskInstance](#page-315-1) 0..\* Represents an instance of an ARTI "OsTask" object, extending

EcuC OsTask.

the EcuC OsTask.

[ArtiOsStackInstance](#page-310-1) 0..\* Represents an instance of an ArtiOsStack object.

**Container Name Multiplicity Scope / Dependency**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Vendor1ArtiOs**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>** /AUTOSAR/Arti/ArtiOs**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiOsClass\_Conf**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOsTaskClass\_Conf**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/Arti/ArtiOs/ArtiOsClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/Arti/ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/Arti/ArtiOs/ArtiOsTaskClass**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/Arti/ArtiOs/ArtiOsTaskInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/Arti/ArtiOs/ArtiOsTaskInstance**</DEFINITION-REF>**

**<SHORT-NAME>**ArtiOsTaskInstance\_TaskHighPriority**</SHORT-NAME>**

**<SHORT-NAME>**ArtiOsTaskInstance\_TaskLowPriority**</SHORT-NAME>**

287 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Included Containers**

**<CONTAINERS>**

**<...>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-287-0"></span>**10.4.5 ArtiOsAlarmClass**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Arti\_00111] Parameter Name** ArtiOsAlarmClassStateRef **Parent Container** [ArtiOsAlarmClass](#page-287-1)

**Type** Reference to ArtiObjectClassParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00108] Container Name** ArtiOsAlarmClass

**SWS Item [ECUC\_Arti\_00110]**

**Parent Container** [ArtiOsAlarmClass](#page-287-1)

**Description** Contains the layout of an ArtiOsAlarm object.

**Parameter Name** ArtiOsAlarmClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

<span id="page-287-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Ref in ArtiOsAlarmInstances. This attribute specifies if an alarm is "RUNNING" or "STOPPED". The refered ArtiObjectClassParameter does include the mapping from

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsAlarmClass.

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsAlarmState

**Post-build time** –

**Post-build time** –

288 of 335 Document ID 34: AUTOSAR\_SWS\_OS

integer to human readable "RUNNING" or "STOPPED".

<span id="page-288-0"></span>**10.4.6 ArtiOsAlarmInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00113]**

**Type** EcucStringParamDef

**Parameter Name** ArtiOsAlarmInstanceCounter **Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00109] Container Name** ArtiOsAlarmInstance

**SWS Item [ECUC\_Arti\_00112] Parameter Name** ArtiOsAlarmInstanceAction **Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Type** EcucStringParamDef

**Description** Represents an instance of an ArtiOsAlarm object, extending the EcuC OsTaskAlarm.

**Description** This attribute provides a string with a description of the action when the alarm expires,

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** This attribute provides a string containing the name of the counter used by this alarm.

**Post-build time** –

**Post-build time** –

289 of 335 Document ID 34: AUTOSAR\_SWS\_OS

e.g. "ActivateTask TaskA".

<span id="page-288-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_Arti\_00156]**

**Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00115]**

**Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Type** Reference to [OsAlarm](#page-214-2)

**Parameter Name** ArtiOsAlarmInstanceEcuCRef

**Description** Refers to an EcuC OsAlarm that is beeing extended.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00114]**

**Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Parameter Name** ArtiOsAlarmInstanceCycleTimeRef

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsAlarmInstanceAlarmTimeRef

**Type** Reference to ArtiObjectInstanceParameter

**Description** This attribute specifies how to evaluate the time until the alarm expires next. The time

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

"cycle time" is 0 for non-cyclic alarms. The time should be represendet in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

should be represented in seconds.

**Post-build time** –

**Post-build time** –

**Description** This attribute specifies how to evaluate the cycle time for cyclic alarms. The value of

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

290 of 335 Document ID 34: AUTOSAR\_SWS\_OS

4

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsAlarmInstance.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

5

291 of 335 Document ID 34: AUTOSAR\_SWS\_OS

the ArtiOsAlarmClass.

**Type** Reference to ArtiObjectInstanceParameter

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "state" of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this alarm. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type

of any size. Its possible values are 0 (invalid) and non zero (object is valid).

this alarm. The result then is mapped with the typemap of the ArtiOsAlarmStateRef of

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Arti\_00118]**

**Parameter Name** ArtiOsAlarmInstanceValidRef **Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00117]**

**Parameter Name** ArtiOsAlarmInstanceStateRef **Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00116]**

**Parent Container** [ArtiOsAlarmInstance](#page-288-1)

**Parameter Name** ArtiOsAlarmInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

4

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiOsAppModeInstance

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the OS description.

**Post-build time** –

5

292 of 335 Document ID 34: AUTOSAR\_SWS\_OS

parameter.

**Type** Reference to ArtiObjectClassParameter

**Value Configuration Class**

**No Included Containers**

<span id="page-291-0"></span>**10.4.7 ArtiOsClass**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00074]**

**SWS Item [ECUC\_Arti\_00072] Parameter Name** ArtiOsClassAppModeRef

**Parent Container** [ArtiOsClass](#page-291-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsClass](#page-291-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Arti\_00076]**

**Parameter Name** ArtiOsClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Container Name** ArtiOsClass **Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-291-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiOsInstanceServiceTrace

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsClass/ArtiOsClassAppModeRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiObjectClassParameter\_ArtiOs\_OsAppMode**</VALUE-REF>**

**Description** Contains the layout of an ARTI "OsContext" object.

<span id="page-292-1"></span>5

293 of 335 Document ID 34: AUTOSAR\_SWS\_OS

memory location.

**Type** Reference to ArtiObjectClassParameter

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsClass](#page-291-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiOsClass\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsClass**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-292-0"></span>**10.4.8 ArtiOsContextClass**

**Parent Container** [ArtiOs](#page-285-1)

**SWS Item [ECUC\_Arti\_00119] Container Name** ArtiOsContextClass

**SWS Item [ECUC\_Arti\_00097] Parameter Name** ArtiOsClassServiceTraceRef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

parameter. This attribute indicates the entry or exit of a service routine and the ID of this service routine. The value of this attribute must be evaluated from one single

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsContextClass.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

5

294 of 335 Document ID 34: AUTOSAR\_SWS\_OS

"address" of this context.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-293-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-293-0"></span>**10.4.9 ArtiOsContextInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00120] Container Name** ArtiOsContextInstance

**SWS Item [ECUC\_Arti\_00122]**

**Parent Container** [ArtiOsContextInstance](#page-293-1)

**Parameter Name** ArtiOsContextInstanceAddressRef

**Type** Reference to ArtiObjectInstanceParameter

**Description** Represents an instance of an "ArtiContext" object.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Arti\_00121]**

**Parent Container** [ArtiOsContextClass](#page-292-1)

**Parameter Name** ArtiOsContextClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Post-build time** –

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsContext.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

295 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "size" of

**Parameter Name** ArtiOsContextInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00125]**

**Parameter Name** ArtiOsContextInstanceValidRef **Parent Container** [ArtiOsContextInstance](#page-293-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00124]**

**Parameter Name** ArtiOsContextInstanceSizeRef **Parent Container** [ArtiOsContextInstance](#page-293-1)

this context.

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00123]**

**Parent Container** [ArtiOsContextInstance](#page-293-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**Description** Represents an instance of an ARTI "Os" object, extending the EcuC OsOS.

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

296 of 335 Document ID 34: AUTOSAR\_SWS\_OS

"application mode" of this OS.

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00080] Container Name** ArtiOsInstance **Parent Container** [ArtiOs](#page-285-1)

**SWS Item [ECUC\_Arti\_00073] Parameter Name** ArtiOsInstanceAppModeRef

**Parent Container** [ArtiOsInstance](#page-295-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-295-0"></span>**10.4.10 ArtiOsInstance**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Type** Reference to ArtiObjectInstanceParameter

of this context. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type

of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-295-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

297 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to an ArtiGenericComponentInstance that extends the OS.

**SWS Item [ECUC\_Arti\_00075] Parameter Name** ArtiOsInstanceEcucRef **Parent Container** [ArtiOsInstance](#page-295-1)

**Type** Reference to [OsOS](#page-244-1)

**SWS Item [ECUC\_Arti\_00078]**

**Parameter Name** ArtiOsInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsInstance](#page-295-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsInstance](#page-295-1)

**SWS Item [ECUC\_Arti\_00098]**

**Parameter Name** ArtiOsInstanceServiceTraceRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00079] Parameter Name** ArtiOsInstanceHookRef **Parent Container** [ArtiOsInstance](#page-295-1)

**Type** Reference to ArtiHook

**Description** Refers to a hook defined in the OS.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Refers to the EcucDefs/Os/OsOS of this OS.

4

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

ArtiObjectInstanceParameter\_OsAppMode**</VALUE-REF>**

ArtiOs/ArtiOsInstance/ArtiOsInstanceAppModeRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

298 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this ArtiOsInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to a hook defined in the OS.

**Type** Reference to ArtiObjectInstanceParameter

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

Vendor1Os**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**SWS Item [ECUC\_Arti\_00099] Parameter Name** ArtiOsInstanceValidRef **Parent Container** [ArtiOsInstance](#page-295-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**Description** Contains the layout of an ARTI "OsIsr" object, extending the EcuC OsIsr.

**Post-build time** –

**Description** Refers to an optional ArtiGenericComponentClass that extends the OsIsr with

**Post-build time** –

**Post-build time** –

299 of 335 Document ID 34: AUTOSAR\_SWS\_OS

additional parameters.

<span id="page-298-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

**SWS Item [ECUC\_Arti\_00081] Container Name** ArtiOsIsrClass **Parent Container** [ArtiOs](#page-285-1)

**SWS Item [ECUC\_Arti\_00084]**

**Parent Container** [ArtiOsIsrClass](#page-298-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** ArtiOsIsrClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-298-0"></span>**10.4.11 ArtiOsIsrClass**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-299-0"></span>**10.4.12 ArtiOsIsrInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00083] Parameter Name** ArtiOsIsrInstanceFunction **Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Type** EcucFunctionNameDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00086] Container Name** ArtiOsIsrInstance

**SWS Item [ECUC\_Arti\_00174] Parameter Name** ArtiOsIsrInstanceCategory

**Type** EcucEnumerationParamDef

**Range** CATEGORY\_1 –

**Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Description** Represents an instance of an ARTI "OsIsr" object, extending the EcuC OsIsr.

**Post-build time** –

**Description** Specifies category of this ISR. If omitted the instance is related to a CATEGORY\_2.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

CATEGORY\_2 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

300 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** This parameter represents the C function name of the ISR routine.

<span id="page-299-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_Arti\_00093] Parameter Name** ArtiOsIsrInstanceId **Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00085]**

**Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsIsrInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00082] Parameter Name** ArtiOsIsrInstanceEcucRef **Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Type** Reference to [OsIsr](#page-237-2)

**Description** Refers to the EcucDefs/Os/OsIsr of this ISR.

**Value Configuration Class**

**Description** This parameter represents the "ISRID" as given by the OS, returned by GetISRID().

**Post-build time** –

**Link time** –

**Post-build time** –

**Post-build time** –

**Description** Refers to an optional ArtiGenericComponentInstance that extends this OsIsr with

**Post-build time** –

**Post-build time** –

301 of 335 Document ID 34: AUTOSAR\_SWS\_OS

additional parameters.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_Arti\_00157] Parameter Name** ArtiOsIsrInstanceValidRef **Parent Container** [ArtiOsIsrInstance](#page-299-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-301-0"></span>**10.4.13 ArtiOsMessageContainerClass**

**SWS Item [ECUC\_Arti\_00126]**

**SWS Item [ECUC\_Arti\_00128]**

**Parent Container** [ArtiOsMessageContainerClass](#page-301-1)

Class.

**Type** Reference to ArtiGenericComponentClass

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** ArtiOsMessageContainerClass

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ARTI "OsMessageContainer" object. The "OsMessage

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsMessageContainer

**Post-build time** –

5

302 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Parameter Name** ArtiOsMessageContainerClassGenericComponentClassRef

of this ArtiOsIsrInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-301-1"></span>Container" object represents an existing combination of OSEK messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

<span id="page-302-0"></span>**10.4.14 ArtiOsMessageContainerInstance**

**Container Name** ArtiOsMessageContainerInstance

**Description** Represents an instance of an "ArtiMessageContainer" object.

**Post-build time** –

**Description** This attribute provides the name of the message as defined in OIL file.

**Post-build time** –

**Post-build time** –

5

303 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**SWS Item [ECUC\_Arti\_00127]**

**SWS Item [ECUC\_Arti\_00129]**

**Type** EcucStringParamDef

**Parameter Name** ArtiOsMessageContainerInstanceMsgName

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_Arti\_00130]**

**Type** EcucStringParamDef

**Parameter Name** ArtiOsMessageContainerInstanceMsgType

**Description** This attribute provides the type of the message.

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-302-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

message is in the queue the value is zero.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

304 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsMessageContainer

**Parameter Name** ArtiOsMessageContainerInstanceGenericComponentInstanceRef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

"firstelement" of this "ArtiOsMessageContainer". This attribute provides the formula for evaluation of address of first valid message. This message will be received next. If no

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00132]**

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

Instance.

**Type** Reference to ArtiGenericComponentInstance

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00131]**

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsMessageContainerInstanceFirstElementRef

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00133]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Arti\_00135]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00134]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsMessageContainerInstanceQueueSizeRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsMessageContainerInstanceValidRef

**Type** Reference to ArtiObjectInstanceParameter

(object is valid).

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Parent Container** [ArtiOsMessageContainerInstance](#page-302-1)

**Parameter Name** ArtiOsMessageContainerInstanceQueueCountRef

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

5

305 of 335 Document ID 34: AUTOSAR\_SWS\_OS

valid messages in the queue and "1" for unqueued messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

"queuesize" of this "ArtiOsMessageContainer". This attribute provides the size of the

queue for queued messages and "1" for unqueued messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this ArtiOsMessageContainerInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero

"queuecount" of this "ArtiOsMessageContainer". This attribute provides the number of

4

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ArtiOsResource object. The ArtiOsResource object represents an OSEK resource.

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsResourceClass.

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsResource

5

306 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Instance or ArtiOsIsrInstance.

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

<span id="page-305-0"></span>**10.4.15 ArtiOsResourceClass**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_Arti\_00139]**

**Parent Container** [ArtiOsResourceClass](#page-305-1)

**Parameter Name** ArtiOsResourceClassLockerRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00136] Container Name** ArtiOsResourceClass

**SWS Item [ECUC\_Arti\_00138]**

**Parent Container** [ArtiOsResourceClass](#page-305-1)

**Parameter Name** ArtiOsResourceClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-305-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

LockerRef in ArtiOsResourceInstances. This attribute indicates the locking ArtiOsTask

4

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsResource

**Post-build time** –

**Post-build time** –

**Post-build time** –

307 of 335 Document ID 34: AUTOSAR\_SWS\_OS

from integer to human readable "LOCKED" or "UNLOCKED".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-306-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

StateRef in ArtiOsResourceInstances. This attribute represents the state of a resource ("LOCKED"/"UNLOCKED"). The ArtiObjectClassParameter does include the mapping

**Type** Reference to ArtiObjectClassParameter

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-306-0"></span>**10.4.16 ArtiOsResourceInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00137] Container Name** ArtiOsResourceInstance

**Description** Represents an instance of an ArtiOsResource object.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Arti\_00140]**

**Parameter Name** ArtiOsResourceClassStateRef **Parent Container** [ArtiOsResourceClass](#page-305-1)

**Type** Reference to ArtiObjectClassParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00141]**

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Arti\_00143]**

**Parent Container** [ArtiOsResourceInstance](#page-306-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00142]**

**Parent Container** [ArtiOsResourceInstance](#page-306-1)

**Type** Reference to [OsResource](#page-249-1)

**Parameter Name** ArtiOsResourceInstanceEcuCRef

**Description** Refers to an EcuC OsResource that is beeing extended.

**Parameter Name** ArtiOsResourceInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Value Configuration Class**

**Parameter Name** ArtiOsResourceInstancePriority **Parent Container** [ArtiOsResourceInstance](#page-306-1)

RESOURCE.

**Description** This attribute has two components that state: that the RESOURCE is used by TASKs

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

308 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsResourceInstance.

only or by TASKs and ISRs, and the priority that will be used when locking the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "locker"

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

5

309 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "state" of

of this ArtiOsResource.

this ArtiOsResource.

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Arti\_00146]**

**Parameter Name** ArtiOsResourceInstanceValidRef **Parent Container** [ArtiOsResourceInstance](#page-306-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00144]**

**Parameter Name** ArtiOsResourceInstanceStateRef **Parent Container** [ArtiOsResourceInstance](#page-306-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00145]**

**Parent Container** [ArtiOsResourceInstance](#page-306-1)

**Parameter Name** ArtiOsResourceInstanceLockerRef

**Type** Reference to ArtiObjectInstanceParameter

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this ArtiOsResourceInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

4

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ArtiOsStack object. The ArtiOsStack object defines the memory area of any stack in the system.

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsStackClass.

**Post-build time** –

**Post-build time** –

310 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-309-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00147] Container Name** ArtiOsStackClass

**SWS Item [ECUC\_Arti\_00149]**

**Parent Container** [ArtiOsStackClass](#page-309-1)

**Parameter Name** ArtiOsStackClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

<span id="page-309-0"></span>**10.4.17 ArtiOsStackClass**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-310-0"></span>**10.4.18 ArtiOsStackInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00151]**

**Parent Container** [ArtiOsStackInstance](#page-310-1)

**Parameter Name** ArtiOsStackInstanceBaseAddressRef

**Type** Reference to ArtiObjectInstanceParameter

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00148] Container Name** ArtiOsStackInstance

**SWS Item [ECUC\_Arti\_00150]**

**Parent Container** [ArtiOsStackInstance](#page-310-1)

**Type** EcucStringParamDef

**Parameter Name** ArtiOsStackInstanceDirection

**Description** Represents an instance of an ArtiOsStack object.

**Post-build time** –

**Description** This attribute specifies the direction of stack growth and may have either "UP" or

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

311 of 335 Document ID 34: AUTOSAR\_SWS\_OS

memory area, regardless of the stack direction.

means growing from higher addresses to lower addresses.

<span id="page-310-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

"DOWN" as its value. UP means growing from lower to higher addresses. DOWN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

"baseaddress" of this ArtiOsStack. This attribute specifies the lowest address of stack

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_Arti\_00152]**

**Parent Container** [ArtiOsStackInstance](#page-310-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Arti\_00154] Parameter Name** ArtiOsStackInstanceSizeRef **Parent Container** [ArtiOsStackInstance](#page-310-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00153]**

**Parent Container** [ArtiOsStackInstance](#page-310-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsStackInstanceFillPatternRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsStackInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsStackInstance.

**Post-build time** –

**Post-build time** –

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

allocated for stack.

**Type** Reference to ArtiObjectInstanceParameter

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "size" of

5

312 of 335 Document ID 34: AUTOSAR\_SWS\_OS

"fillpattern" of this ArtiOsStack. If the operating system fills the stack during

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

this ArtiOsStack. This attribute represents the size (in bytes) of the memory area

**Link time** X VARIANT-LINK-TIME

initialisation, this attribute specifies with which pattern the stack area is initialised. This allows the debugger to evaluate the maximum stack usage. For "stackdirection" "DOWN" the pattern starts at "baseaddress". For "stackdirection" "UP" the pattern starts at "baseaddress" + "size". If no pattern is used, this attribute must be omitted.

4

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this ArtiOsStackInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-312-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Contains the layout of an ARTI "OsTask" object, extending the EcuC OsTask.

**Post-build time** –

5

313 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to an ArtiGenericComponentClass that extends the OsTask.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00087] Container Name** ArtiOsTaskClass

**SWS Item [ECUC\_Arti\_00077]**

**Parent Container** [ArtiOsTaskClass](#page-312-1)

**Multiplicity** 0..1

**Parameter Name** ArtiOsTaskClassClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-312-0"></span>**10.4.19 ArtiOsTaskClass**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00155]**

**Parameter Name** ArtiOsStackInstanceValidRef **Parent Container** [ArtiOsStackInstance](#page-310-1)

**Type** Reference to ArtiObjectInstanceParameter

4

**Post-build time** –

**Post-build time** –

**Description** ArtiOsTaskContextRef in ArtiOsTaskInstances. This attribute contains a reference to the context object that the task is currently using.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

314 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentTaskStateInstance parameter including the task state mapping.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00100] Parameter Name** ArtiOsTaskClassContextRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsTaskClass](#page-312-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00068]**

**Parent Container** [ArtiOsTaskClass](#page-312-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00101] Parameter Name** ArtiOsTaskClassPriorityRef

**Parent Container** [ArtiOsTaskClass](#page-312-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsTaskClassCurrentTaskStateRef

**Type** Reference to ArtiObjectClassParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsTaskPriority

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

315 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiOsTaskClassGenericComponentRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_Vendor1Task**</VALUE-REF>**

task is currently using.

**Type** Reference to ArtiObjectClassParameter

**<SHORT-NAME>**ArtiOsTaskClass\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsTaskClass**</DEFINITION-REF>**

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsTaskStackRef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00102] Parameter Name** ArtiOsTaskClassStackRef

**Parent Container** [ArtiOsTaskClass](#page-312-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

ArtiOs/ArtiOsTaskClass/

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to ArtiObjectClassParameter

Ref in ArtiOsTaskInstances. This attribute represents the current priority of the TASK object. The current priority can be different from the static task priority as a result of priority ceiling protocol. The priority displayed is the priority as defined in the OsTask.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

in ArtiOsTaskInstances. This attribute contains a reference to the stack object that the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-315-0"></span>**10.4.20 ArtiOsTaskInstance**

**Parent Container** [ArtiOs](#page-285-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Arti\_00104]**

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Parameter Name** ArtiOsTaskInstanceContextRef

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00092] Parameter Name** ArtiOsTaskInstanceId **Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

TaskID().

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Arti\_00090] Container Name** ArtiOsTaskInstance

**SWS Item [ECUC\_Arti\_00089] Parameter Name** ArtiOsTaskInstanceFunction **Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Type** EcucFunctionNameDef

**Description** Represents an instance of an ARTI "OsTask" object, extending the EcuC OsTask.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** This parameter represents the "TaskID" as given by the OSEK OS, returned by Get

**Post-build time** –

5

316 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** This parameter represents the C function name of the task body.

<span id="page-315-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4 **Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the ArtiOs

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

activations" of this task. This attribute specifies the number of current activations for the

Context of this ArtiOsTask.

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

317 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstanceCurrentActivationsRef

task.

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstanceCurrentTaskStateRef

**Type** Reference to ArtiObjectInstanceParameter

state" of this task.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00069]**

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00105]**

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00088] Parameter Name** ArtiOsTaskInstanceEcucRef **Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Type** Reference to [OsTask](#page-260-1)

**SWS Item [ECUC\_Arti\_00070]**

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Parameter Name** ArtiOsTaskInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Arti\_00106]**

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Parameter Name** ArtiOsTaskInstancePriorityRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Description** Refers to an ArtiGenericComponentInstance that extends the OsTask.

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the OsTask.

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "task

**Post-build time** –

**Post-build time** –

318 of 335 Document ID 34: AUTOSAR\_SWS\_OS

priority" of this task.

**Type** Reference to ArtiObjectInstanceParameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_Arti\_00107] Parameter Name** ArtiOsTaskInstanceStackRef

**Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

ArtiOs/ArtiOsTaskInstance**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

ArtiOs/ArtiOsTaskInstance/

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**SWS Item [ECUC\_Arti\_00103] Parameter Name** ArtiOsTaskInstanceValidRef **Parent Container** [ArtiOsTaskInstance](#page-315-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the ArtiOs

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**<SHORT-NAME>**ArtiOsTaskInstance\_TaskHighPriority**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiGenericComponentInstance\_TaskHighPriority**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiOsTaskInstanceGenericComponentRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

319 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

of this ArtiOsTaskInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Stack of this ArtiOsTask.

**Type** Reference to ArtiObjectInstanceParameter

**Type** Reference to ArtiObjectInstanceParameter

ArtiOs/ArtiOsTaskInstance/

TaskHighPriority**</VALUE-REF> </ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-319-0"></span>**10.5 Published Information**

ArtiOsTaskInstanceEcucRef**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-20-7).

320 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-320-0"></span>**11 Generation of the OS**

<span id="page-320-1"></span>**11.1 Read in configuration**

<span id="page-320-2"></span>**11.2 Consistency check**

that the generation is not performed.

issue an error.c*()*

formation of a selectable configuration file.c*()*

consistency check of the current configuration.c*()*

1 interrupts, the consistency check shall issue a warning.c*()*

**Figure 11.1: Generation activities**

**[SWS\_Os\_00172]** dThe generator shall provide the user the ability of reading the in-

The conistency check can issue warnings or errors. Warnings mean that the generation is completed successfully, only indicating a not advisable configuration. Errors mean

**[SWS\_Os\_00173]** dThe generator shall provide the user the ability of performing a

**[SWS\_Os\_00050]** dIf service protection is required and [OsStatus](#page-245-0) is not equal to EX-TENDED (all the associated error handling is provided), the consistency check shall

**[SWS\_Os\_00045]** dIf timing protection is configured together with OSEK OS Category

321 of 335 Document ID 34: AUTOSAR\_SWS\_OS

**[SWS\_Os\_00562]** dIf timing protection is configured together with [OsPreTaskHook](#page-235-0) or

**[SWS\_Os\_00320]** dIf configured attributes do not match the configured scalability class (e.g. defining an execution time budget in Tasks or Category 2 ISRs and se-

**[SWS\_Os\_00311]** dIf [OsScalabilityClass](#page-244-3) is SC3 or SC4, or system is Multi-Core, AND a Task OR Category 2 ISR OR Counters OR Alarms OR ScheduleTables does not belong to exactly one OS-Application the consistency check shall issue an

**[SWS\_Os\_00361]** dIf [OsScalabilityClass](#page-244-3) is SC3 or SC4, or system is Multi-Core, AND a Category 1 ISR does not belong to exactly one trusted OS-Application the

**[SWS\_Os\_00177]** dIf [OsScalabilityClass](#page-244-3) is SC3 or SC4, or system is Multi-Core, AND an interrupt source that is used by the OS is assigned to an OS-Application, the

**[SWS\_Os\_00303]** dIf [OsAlarmIncrementCounter](#page-219-4) is configured as action on alarm expiry AND the alarm is driven directly or indirectly (a cyclic chain of alarm actions with [OsAlarmIncrementCounter](#page-219-4)) by that Counter, the consistency check shall issue a

**[SWS\_Os\_00328]** dIf [OsStatus](#page-245-0) is STANDARD and [OsScalabilityClass](#page-244-3) is SC3

**[SWS\_Os\_00343]** dIf [OsScalabilityClass](#page-244-3) is SC3 or SC4, or system is Multi-Core, AND a Task is referenced within a ScheduleTable object AND the OS-Application of the ScheduleTable has no access to the Task, the consistency check shall issue

**[SWS\_Os\_00344]** dIf [OsScalabilityClass](#page-244-3) is SC3 or SC4, or system is Multi-Core, AND a Task is referenced within an alarm object AND the OS-Application of the alarm

**[SWS\_Os\_00440]** dIf a ScheduleTable has [OsScheduleTblSyncStrategy](#page-258-2) = IM-PLICIT and the [OsCounterMaxAllowedValue](#page-229-2)+1 of the associated Counter is not equal to the duration of the ScheduleTable then the consitency check shall issue an

**[SWS\_Os\_00461]** dIf [OsScalabilityClass](#page-244-3) is SC2, SC3 or SC4 AND Alarm Call-

**[SWS\_Os\_00850]** dIf [OsUseResScheduler](#page-246-0) is TRUE AND the configuration contains a resource called RES\_SCHEDULER, the generation tool shall ignore the configured

322 of 335 Document ID 34: AUTOSAR\_SWS\_OS

has no access to the Task, the consistency check shall issue an error.c*()*

backs are configured the conistency check shall isuue an error.c*()*

[OsPostTaskHook](#page-234-1) the consistency check shall issue a warning.c*()*

error.c*()*

warning.c*()*

an error.c*()*

error.c*()*

RES\_SCHEDULER.c*()*

consistency check shall issue an errorc*()*

consistency check shall issue an error.c*()*

or SC4 the consistency check shall issue an error.c*()*

lected scalability class is 1) the consistency check shall issue a warning.c*()*

<span id="page-322-0"></span>**11.3 Generating operating system**

taining the interrupt vector table.c*[\(SRS\\_Os\\_11019\)](#page-36-14)*

Keywords macros.

3

5

<sup>1</sup> #define OS\_START\_SEC\_<sadm> <sup>2</sup> #include "Os\_MemMap.h"

<sup>6</sup> #define OS\_STOP\_SEC\_<sadm> <sup>7</sup> #include "Os\_MemMap.h"

[ryMappingCodeLocationRef](#page-227-0)).c*[\(SRS\\_BSW\\_00351\)](#page-30-0)*

**[SWS\_Os\_00179]** dIf the consistency check of the read-in configuration file has not run free of errors, the generator shall not generate/configure the operating system.c*()*

<span id="page-322-4"></span>**[SWS\_Os\_00336]** dThe generator shall generate a relocatable memory section con-

<span id="page-322-2"></span>**[SWS\_Os\_00370]** dThe generator shall print out information about timers used inter-

<span id="page-322-3"></span>**[SWS\_Os\_00393]** dThe generator shall create conversation macros to convert counter ticks (given as argument) into real time. The format of the macro is OS\_TICKS2 <Unit>\_<Counter>(ticks) whereas <Unit> is one of NS (nanoseconds), US (microseconds), MS (milliseconds) or SEC (seconds) and <Counter> is the name of the

<span id="page-322-1"></span>**[SWS\_Os\_00815]** dThe OS code shall wrap each declaration of Task, ISR, trusted functions, alarm callbacks and hook functions with the Memory Mapping Allocation

where <sadm> is the shortName of the SwAddrMethod if configured (e.g. in [OsMemo-](#page-227-0)

323 of 335 Document ID 34: AUTOSAR\_SWS\_OS

nally by the OS during generation (e.g. on console, list file).c*[\(SRS\\_Frt\\_00022\)](#page-34-8)*

<sup>4</sup> < Task, ISR, trusted functions or hook functions declaration>

Counter; E.g. OS\_TICKS2MS\_MyCounter())c*[\(SRS\\_Frt\\_00047\)](#page-34-9)*

<span id="page-323-0"></span>**12 Application Notes**

ing or endless loops are not acceptable).

<span id="page-323-2"></span>**12.2 Providing Trusted Functions**

In OSEK OS, PreTask & PostTask Hooks run at the level of the OS with unrestricted access rights and therefore must be trusted. It is strongly recommended that these hook routines are only used during debugging and are not used in a final product.

When an OS-Application is killed the shutdown and startup hooks of the OS-Application are not called. Cleanup of OS-Application specific data can be done in the restart

All application-specific hook functions (startup, shutdown and error) must return (block-

Address checking shall be done before data is accessed. Special care must be taken if parameters passed by reference point to the stack space of a Task or interrupt, because this address space might no longer belong to the Task or interrupt when the

The following code fragment shows an example how a trusted function is called and

<sup>3</sup> /\* This service is called by the user and uses a trusted function \*/

<sup>6</sup> /\* store parameters in a structure (parameter1 and parameter2) \*/

<sup>12</sup> if(CallTrustedFunction(SYSTEM\_SERVICE\_INDEX, &local\_struct) != E\_OK

<sup>1</sup> struct parameter\_struct {type1 name1, type2 name2, StatusType

<sup>4</sup> StatusType system\_service( type1 parameter1, type2 parameter2)

<sup>10</sup> /\* call CallTrustedFunction with appropriate index and

<sup>17</sup> /\* The CallTrustedFunction() service switches to the privileged

<sup>21</sup> /\* check for legal service index and return error if necessary \*/

324 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<sup>19</sup> StatusType CallTrustedFunction( TrustedFunctionIndexType ix,

<sup>18</sup> \* mode. Note that the example is only a fragment! \*/

TrustedFunctionParameterRefType ref)

<span id="page-323-1"></span>**12.1 Hooks**

address is used.

2

<sup>5</sup> {

<sup>15</sup> } 16

<sup>20</sup> {

how the checks should be done.

return\_value};

<sup>11</sup> \* pointer to structure \*/

<sup>22</sup> if(ix > MAX\_SYSTEM\_SERVICE) <sup>23</sup> return(E\_OS\_SERVICEID);

)

<sup>7</sup> struct parameter\_struct local\_struct; <sup>8</sup> local\_struct.name1 = parameter1; <sup>9</sup> local\_struct.name2 = parameter2;

<sup>13</sup> return(FUNCTION\_DOES\_NOT\_EXIST); <sup>14</sup> return(local\_struct.return\_value);

Task.

/\* some implementation specific magic happens: the processor is

/\* some implementation specific magic happens: the processor is

/\* indirectly call target function based on the index \*/

void TRUSTED\_system\_service\_part2 (TrustedFunctionIndexType a,

/\* get parameters out of the structure (parameter1 and

/\* example is for parameter1 being an address and parameter2

else if(OSMEMORY\_IS\_WRITEABLE(CheckTaskMemoryAccess(task,parameter1

local\_struct.return\_value = system\_service\_part3(parameter1,

Note: Since the service of [CallTrustedFunction](#page-148-1) is very generic, it is needed to define a stub-interface which does the packing and unpacking of the arguments (as the example show). Depending on the implementation the stub interface may be (partly)

325 of 335 Document ID 34: AUTOSAR\_SWS\_OS

/\* example only for system\_service called from tasks \*/

 /\* system\_service\_part3() is now the function as it \* would be if directly called in a non-protected

\* set to privileged mode \*/

(\*(system-service\_list[ix]))(ix, ref);

/\* This part of the system service is called by

parameter\_struct \*local\_struct)

 if (GetTaskID(&task) != E\_OK) task = INVALID\_TASK;

 parameter1 = local\_struct.name1; parameter2 = local\_struct.name2;

if(GetISRID()!=INVALID\_ISR)

,parameter2)))

parameter2);

\* environment \*/

/\* error handling \*/

generated by the generation tool.

/\* check the parameters if necessary \*/

/\* error: not callable from ISR \*/

local\_struct.return\_value = E\_OS\_ACCESS;

local\_struct.return\_value = E\_OS\_ACCESS;

\* set to non-privileged mode \*/

\* CallTrustedFunction() \*/

 TaskRefType task; type1 parameter1; type2 parameter2;

\* parameter2) \*/

\* being a size \*/

{

{

}

{

 } else {

 } }

return(E\_OK);

<span id="page-325-0"></span>**12.3 Software Components and OS-Applications**

configuration process must ensure that this is the case.

• Are not protected from each other at runtime

• Share the same protection boundary

and those Tasks protected accordingly.

that all runnables in a Task:

A simple rule can suffice:

tection to the application:

tion into the same Task."

component into the same Task."

Trusted OS-Applications can be permitted access to IO space. As software components can not be allowed direct access to the hardware, software components can not be trusted OS-Applications because this would violate this protection feature. The

The AUTOSAR Virtual Function Bus (VFB) specification places no restrictions on how runnables from software components are mapped to OS Tasks. However, the protection mechanisms in AUTOSAR OS apply only to OS managed objects. This means

If runnables need to be protected they must therefore be allocated to different Tasks

"When allocating runnables to Tasks, only allocate runnables from the same software

If multiple software components from the same application are to reside on the same processor, then, assuming protection is required between applications (or parts thereof) on the same processor, this rule could be modified to relax the scope of pro-

"When allocating runnables to Tasks, only allocate runnables from the same applica-

If an OS-Application is killed and the restart Task is activated it can not assume that the startup of the OS-Application has finished. Maybe the fault happened in the application

The OS currently assumes that the global time synchronization is done by the user (unless implicit synchronization is used). This allows maximum flexibility regarding the time source. For synchronization with e.g. FlexRay some glue code may be necessary

ScheduleTables in the AUTOSAR OS may be synchronized with a global (network)

326 of 335 Document ID 34: AUTOSAR\_SWS\_OS

startup hook and no Task of the application was started so far.

which transfer the information from the time source to the OS.

<span id="page-325-1"></span>**12.4 Global Time Synchronization**

time provided by FlexRay in essentially two ways:

<span id="page-325-2"></span>**12.5 Working with FlexRay**

• Using the FlexRay interface's services for controlling timer interrupts related to global time to provide a "hardware" counter tick source to drive the processing of

• Using the FlexRay interface's service for accessing the current global time and passing this into the OS through the [SyncScheduleTable](#page-158-1) OS service call

In FlexRay time is presented as a tuple of a Cycle and a MacrotickOffset within the

In AUTOSAR OS a ScheduleTable is associated with an underlying Counter that has a notion of ticks. It is therefore possible to synchronize with either the Cycle or the tuple of Cycle/MacrotickOffset to give the resolution of synchronization required by the

If Cycle only resolution is required then an OS Counter object should be configured to have a [OsCounterMaxAllowedValue](#page-229-2) equal to the maximum number of Cycles. If Cycle/MacrotickOffset is required then an OS Counter object should be configured with a [OsCounterMaxAllowedValue](#page-229-2) of the maximum number of Cycles multiplied by the MacrotickOffset. This provides the OS with a time base against which a Sched-

Synchronization between the OS and an external global time source is provided by telling the OS the global time through the [SyncScheduleTable](#page-158-1) service call. This call takes a scalar parameter of [TickType](#page-20-44) so to interface this to FlexRay's representation of time a small conversion needs to be done. The following example assumes a Cycle

<sup>5</sup> SyncScheduleTable(Tbl, ((OSTIME(Cycle) <<16)+(OSTIME(Macrotick))));

Telling the ScheduleTable that GlobalTime can be done when the application detects that the FlexRay controller has lost synchronization with the network (by polling the controller sync status). The following code indicates how this can be used to force an associated ScheduleTable into the SCHEDULETABLE\_RUNNING state from the SCHED-

<sup>3</sup> if (FrIf\_GetSyncState(Controller, &CurrentSyncStatus) == E\_OK) {

327 of 335 Document ID 34: AUTOSAR\_SWS\_OS

of 255 with 65535 Macroticks per Cycle. [TickType](#page-20-44) is at least 24-bits wide.

<sup>3</sup> FrIf\_GetGlobalTime(Controller, &Cycle, &Macrotick);

a ScheduleTable (implicit synchronization)

cycle. Cycle is an 8-bit value and MacrotickOffset is a 16-bit value.

This section looks at the second option only.

uleTable can be synchronized.

<sup>1</sup> #define OSTIME(x) (TickType)(x);

ULETABLE\_RUNNING\_AND\_SYNCHRONOUS state. <sup>1</sup> Fr\_SyncStateType CurrentSyncStatus;

<sup>5</sup> if (CurrentSyncStatus == FR\_ASYNC ) { <sup>6</sup> SetScheduleTableAsync(Table);

application.

2

4

2

4

8 <sup>9</sup> }

<sup>7</sup> }

Of course, other actions are possible here, like stopping the ScheduleTable, as best

This version of the AUTOSAR OS specification does not directly support the configuration via OIL. The support for OIL was dropped in favour of XML because XML is the standard configuration language in AUTOSAR and is essential if configuration data has to be imported / exported from / to other AUTOSAR modules or between different

Since OIL and XML are both ASCII formats a tool vendor may offer a possibility to import (old) OIL files and to store them as (AUTOSAR OS) XML files. Currently all

Note that for showing conformance to the OSEK OS specification, each OSEK OS vendor must support OIL. This means that practically each AUTOSAR OS vendor will offer some sort of import of OIL configurations - at least to show the OSEK OS conformance.

For the AUTOSAR OS the following information may be useful for users and should be

• General information about how to retrieve the current (active) Task or ISR and

• For ISRs: Information about the name of interrupts, their mapping to the ISR

• For Tasks: Information about the name of the Task, its identifier, the task state, the possible priorities, the event mask (if its an extended Task), the OS-

• For Resources: Information about the name of the Resource, its mapping to the identifier, its priority and the current owner (the Task/ISR which currently

• For Alarms: Information about the name of the Alarm, its mapping to the identifier, the Counter to whom it belong, the action which is executed on expiry and the current state (running or stopped). In running state the next expiry in ticks

• For Counters: Information about the name of the Counter, its mapping to the

328 of 335 Document ID 34: AUTOSAR\_SWS\_OS

Application to whom the Task belongs (if existant) and the used stack.

known vendors support at least the import of existing OIL configurations.

considert for debug support (and may be published, e.g. in the BSWMD):

identifier, the associated hardware and the used stack(s).

and the possible cycle time shall be also published.

identifier, its associated alarms and the current counter value.

their (current) priority and (current) stack.

fits user requirements.

tools during development.

<span id="page-327-1"></span>**12.7 Debug support**

holds the Resource)

<span id="page-327-0"></span>**12.6 Migration from OIL to XML**

• For SchduleTables: Information about the name of the ScheduleTable, its mapping to the identifier, its current state and the next expiry point (if the table is

• For OS-Applications: Information about the name of the OS-Application, its mapping to the identifier, its current state and the memory sections assigned to it (if

User documentation should contain information about the implemeted debug features.

Peripheral protection requires configuration on the core level usually conditioned by a supervisor access. For this reason the task of the peripheral protection is assigned to

When using the memory protection unit, it is reasonable if two or more protected region descriptors are available for peripheral protection mechanism. The region descriptors shall be programmed to allow access to those peripherals the current OS-Application shall work with. The defined regions shall cover all memory mapped configuration registers for the periphiherals to be protected. The advantage of using the MPU is that the configuration is the same as for memory protection. One of the disadvantages of this method is that it could be impossilbe to cover all peripheral control registers with available MPU region descriptors. The number of such descriptors is typically low.

Beware that using this method may have implication to the linker file of the project

Second method is using a dedicated register protection schema. This method shall allow to precisely select peripherals for every OS Application. However the number of peripherals may make the register protection implementation rather bulky. Therefore it is advisable to reduce the number of protected peripherals to a reasonable value.

For both methods the configuration shall be placed into custom OS Application properties. The configuration shall be active when a Task (or ISR) of a particular OS

329 of 335 Document ID 34: AUTOSAR\_SWS\_OS

ARTI implements mechanisms to retrieve the described information (see [\[9\]](#page-20-47)).

<span id="page-328-0"></span>**12.8 Integration hints for peripheral protection**

- using dedicated peripheral protection units of the target MCU.

Peripheral protection may be implemented in two ways

running).

the OS module.

- using MPU

software configuration.

Application is running.

memory protection is used).

<span id="page-329-0"></span>**12.9 Termination of OS-Applications**

pending on its state at the termination.

restart.

a correct behavior.

needed.

details.

ory, I/O access.

Inconsistencies may occur when an [OsApplication](#page-220-1) is terminated and restarted, de-

[plication](#page-220-1) can occur after the restart of [OsApplication](#page-220-1).

[plication](#page-220-1) can occur after restart, and cause data inconsistency.

• A notification from an asynchronous job started before the termination of [OsAp-](#page-220-1)

• An asynchronous memory read or write started before the termination of [OsAp-](#page-220-1)

• A requested mode or state to another [OsApplication](#page-220-1) (e.g. from a SW-C to A BSW) can lead to unsynchronized state machines after an [OsApplication](#page-220-1)

Therefore some measures shall be taken to avoid these inconsistencies and guaranty

Integration code shall stop all signals and signalgroups during its [OsApplication](#page-220-1) restart. This ensures that no late asynchronous notification will occur after the [OsAp](#page-220-1)[plication](#page-220-1) restart. These signals and signalgroups can be then safely restarted if

A SW-C shall cancel jobs on all its memory blocks with a call to NvM\_CancelJobs during the restart of its [OsApplication](#page-220-1). As the job might have already been started, the call to NvM\_CancelJobs can return an error; in that case, the [OsApplication](#page-220-1) shall wait until end of the job to continue. After all jobs are ensured to be cancelled, then all memory blocks shall be reset to their initial value, in order to avoid inconsistency of

Any SW-C having responsible for requesting mode or state to BSW mode managers shall always request a default mode upon a restart of its [OsApplication](#page-220-1). Thus the BSW mode manager would not be stuck into a mode previously requested by the [OsApplication](#page-220-1) before its termination. To support this task, note that RTE offers mechanisms to handle partition stop and restart wrt. mode machines. For mode managers an "error mode" to be set by RTE can be identified. For mode user partition the behaviour can also be selected. Furthermore an interaction to BswM to trigger an action list in case of partition restart can be initiated. Refer to RTE specification for

As a global hint, in any non-trusted [OsApplication](#page-220-1), which could be terminated, there

• Cancel all jobs which can result in an asynchronous notification or shared mem-

• Reset any mode or state residing in another [OsApplication](#page-220-1) and controlled by

330 of 335 Document ID 34: AUTOSAR\_SWS\_OS

data which might have been written before the cancellation.

shall always be a restart Task which does the following actions:

• Reset all shared memory with a default value.

this given [OsApplication](#page-220-1) to a default value.

Please note that some of these actions need to be performed even if an OS-Application is merely terminated and not restarted. For example, it may still be necessary to stop all signals and signal groups used by the [OsApplication](#page-220-1). Otherwise, it may happen

Consequently, in such a case it is necessary to activate the restart Task to perform the necessary cleanup even if the OS-Application is only terminated and not restarted. Calling [TerminateApplication](#page-164-3)(<ownappid>,NO\_RESTART) in the restart Task will

331 of 335 Document ID 34: AUTOSAR\_SWS\_OS

finally set the OS-Application to APPLICATION\_TERMINATED.

that a bus never goes to sleep.

<span id="page-331-0"></span>**13 AUTOSAR Service implemented by the OS**

This chapter is an addition to the specification of the Operating System. Whereas the other parts of the specification define the behavior and the C-interfaces of the OS module, this chapter formally specifies the corresponding AUTOSAR Service in terms of the SWC Template. The interfaces described here will be visible on the VFB and are used by the RTE generator to create the glue code between the application software

The AUTOSAR Operating System is normally not used directly by SWCs. Even the other BSW modules which are below the RTE are using the BSW Scheduler to have access to OS services. The BSW Scheduler of course uses the OS to implement its

Nevertheless there is one case where it makes sense to allow SWCs access to ser-

Since the number of timers in an ECU is limited it make sense to share these units across several SWCs. The functionality of the timer services of the OS which are

• A service which calculates the time difference between the current timer value

• Both services will return real time values instead of ticks. This limits the access to the services to those counters which are counting time. Other counters e.g.

332 of 335 Document ID 34: AUTOSAR\_SWS\_OS

• A service to get the current value of a - hardware or software - Counter

<span id="page-331-1"></span>**13.1 Scope of this Chapter**

The following definitions are interpreted to be in

and a given (previouls read) timer value

counting errors or angles are not accessible.

The detailed port interface can be found in chapter [8.8.](#page-200-1)

<span id="page-331-4"></span>**13.3 Specification of the Ports and Port Interfaces**

ARPackage AUTOSAR/Services/Os

(SWC) and the OS.

<span id="page-331-2"></span>**13.1.1 Package**

<span id="page-331-3"></span>**13.2 Overview**

vices of the OS:

• Timer services

offered to the SWCs are:

features, e.g. critical sections.

The notation of possible error codes resulting from server calls follows the approach in the meta-model. It is a matter of the RTE specification [\[10\]](#page-20-48), how those error codes will

333 of 335 Document ID 34: AUTOSAR\_SWS\_OS

be passed via the actual API.

<span id="page-333-0"></span>**14 Outlook on Memory Protection Configuration**

ration might work.

<span id="page-333-1"></span>**14.1 Configuration Approach**

of *Specification of Memory Mapping* [[\[12\]](#page-20-50)], Version 1.0.1).

the specification mentioned above.

section (Task/ISR or OS-Application) in separate files.

data, and one segment for code.

As stated before, memory protection configuration is not standardized yet. Nevertheless it seems helpful to contribute a recommendation in this chapter, how the configu-

Both, SW-Components and BSW modules, map code and variables to dedicated, disjoined memory sections (see meta-class *ObjectFileSection* in chapter 7.3 of *Software Component Template* [[\[11\]](#page-20-49)], Version 2.0.1, and *module specific sections* in chapter 8.2

This essential precondition (avoid an inseparable conglomeration of variables in the default section) can be used to support configuration of memory protection domains:

number of output sections for data in a file (to be used in the linker file).

• The generator can save for each OS-Application a (processor-specific) maximum

• The generator can uniquely identify the address spaces of the data output sections with symbols using the naming convention (see *memory allocation keywords* \_STOP\_SEC\_VAR and \_START\_SEC\_VAR for start and stop symbols) in

The input data sections in the object files of an OS-Application can then be assigned to the output sections (with potential tool support). Usually, this is one segment for global

To archieve portability, the user shall group all variables belonging to a private data

334 of 335 Document ID 34: AUTOSAR\_SWS\_OS

<span id="page-334-0"></span>**A Not applicable requirements**

<span id="page-334-1"></span>**[SWS\_Os\_NA\_00767]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-29-2) [SRS\\_BSW\\_00404,](#page-31-0) [SRS\\_BSW\\_00405,](#page-31-1) [SRS\\_BSW\\_00170,](#page-28-0) [SRS\\_BSW\\_00419,](#page-32-0) [SRS\\_BSW\\_00383,](#page-30-1) [SRS\\_BSW\\_00384,](#page-30-2) [SRS\\_BSW\\_00375,](#page-30-3) [SRS\\_-](#page-31-2) [BSW\\_00406,](#page-31-2) [SRS\\_BSW\\_00168,](#page-28-1) [SRS\\_BSW\\_00407,](#page-31-3) [SRS\\_BSW\\_00423,](#page-32-1) [SRS\\_-](#page-29-3) [BSW\\_00337,](#page-29-3) [SRS\\_BSW\\_00369,](#page-30-4) [SRS\\_BSW\\_00339,](#page-29-4) [SRS\\_BSW\\_00422,](#page-32-2) [SRS\\_-](#page-32-3) [BSW\\_00417,](#page-32-3) [SRS\\_BSW\\_00409,](#page-31-4) [SRS\\_BSW\\_00385,](#page-30-5) [SRS\\_BSW\\_00386,](#page-30-6) [SRS\\_-](#page-32-4) [BSW\\_00437,](#page-32-4) [SRS\\_BSW\\_00161,](#page-28-2) [SRS\\_BSW\\_00162,](#page-28-3) [SRS\\_BSW\\_00415,](#page-32-5) [SRS\\_-](#page-29-5) [BSW\\_00325,](#page-29-5) [SRS\\_BSW\\_00342,](#page-29-6) [SRS\\_BSW\\_00007,](#page-27-9) [SRS\\_BSW\\_00413,](#page-31-5) [SRS\\_-](#page-29-7) [BSW\\_00347,](#page-29-7) [SRS\\_BSW\\_00441,](#page-32-6) [SRS\\_BSW\\_00305,](#page-28-4) [SRS\\_BSW\\_00307,](#page-28-5) [SRS\\_-](#page-28-6) [BSW\\_00310,](#page-28-6) [SRS\\_BSW\\_00373,](#page-30-7) [SRS\\_BSW\\_00327,](#page-29-8) [SRS\\_BSW\\_00335,](#page-29-9) [SRS\\_-](#page-29-10) [BSW\\_00350,](#page-29-10) [SRS\\_BSW\\_00410,](#page-31-6) [SRS\\_BSW\\_00411,](#page-31-7) [SRS\\_BSW\\_00314,](#page-28-7) [SRS\\_-](#page-28-8) [BSW\\_00301,](#page-28-8) [SRS\\_BSW\\_00302,](#page-28-9) [SRS\\_BSW\\_00328,](#page-29-11) [SRS\\_BSW\\_00312,](#page-28-10) [SRS\\_-](#page-27-10) [BSW\\_00006,](#page-27-10) [SRS\\_BSW\\_00439,](#page-32-7) [SRS\\_BSW\\_00357,](#page-30-8) [SRS\\_BSW\\_00377,](#page-30-9) [SRS\\_-](#page-30-10) [BSW\\_00378,](#page-30-10) [SRS\\_BSW\\_00306,](#page-28-11) [SRS\\_BSW\\_00308,](#page-28-12) [SRS\\_BSW\\_00309,](#page-28-13) [SRS\\_-](#page-30-11) [BSW\\_00358,](#page-30-11) [SRS\\_BSW\\_00414,](#page-32-8) [SRS\\_BSW\\_00440,](#page-32-9) [SRS\\_BSW\\_00330,](#page-29-12) [SRS\\_-](#page-27-11) [BSW\\_00009,](#page-27-11) [SRS\\_BSW\\_00401,](#page-31-8) [SRS\\_BSW\\_00172,](#page-28-14) [SRS\\_BSW\\_00010,](#page-27-12) [SRS\\_-](#page-29-13) [BSW\\_00333,](#page-29-13) [SRS\\_BSW\\_00374,](#page-30-12) [SRS\\_BSW\\_00379,](#page-30-13) [SRS\\_BSW\\_00003,](#page-27-13) [SRS\\_-](#page-28-15) [BSW\\_00318,](#page-28-15) [SRS\\_BSW\\_00321,](#page-29-14) [SRS\\_BSW\\_00334,](#page-29-15) [SRS\\_BSW\\_00005,](#page-27-14) [SRS\\_-](#page-29-16) [BSW\\_00331,](#page-29-16) [SRS\\_BSW\\_00343,](#page-29-17) [SRS\\_BSW\\_00388,](#page-30-14) [SRS\\_BSW\\_00389,](#page-30-15) [SRS\\_-](#page-30-16) [BSW\\_00390,](#page-30-16) [SRS\\_BSW\\_00392,](#page-30-17) [SRS\\_BSW\\_00393,](#page-30-18) [SRS\\_BSW\\_00394,](#page-31-9) [SRS\\_-](#page-31-10) [BSW\\_00395,](#page-31-10) [SRS\\_BSW\\_00396,](#page-31-11) [SRS\\_BSW\\_00399,](#page-31-12) [SRS\\_BSW\\_00403,](#page-31-13) [SRS\\_-](#page-32-10) [BSW\\_00416,](#page-32-10) [SRS\\_BSW\\_00425,](#page-32-11) [SRS\\_BSW\\_00432,](#page-32-12) [SRS\\_BSW\\_00448,](#page-32-13) [SRS\\_-](#page-32-14) [BSW\\_00449,](#page-32-14) [SRS\\_BSW\\_00452,](#page-32-15) [SRS\\_BSW\\_00453,](#page-33-2) [SRS\\_BSW\\_00454,](#page-33-3) [SRS\\_-](#page-33-4) [BSW\\_00456,](#page-33-4) [SRS\\_BSW\\_00457,](#page-33-5) [SRS\\_BSW\\_00458,](#page-33-6) [SRS\\_BSW\\_00461,](#page-33-7) [SRS\\_-](#page-33-8) [BSW\\_00462,](#page-33-8) [SRS\\_BSW\\_00466,](#page-33-9) [SRS\\_BSW\\_00469,](#page-33-10) [SRS\\_BSW\\_00470,](#page-33-11) [SRS\\_-](#page-33-12) [BSW\\_00471,](#page-33-12) [SRS\\_BSW\\_00472,](#page-33-13) [SRS\\_BSW\\_00473,](#page-33-14) [SRS\\_BSW\\_00478,](#page-33-15) [SRS\\_-](#page-33-16) [BSW\\_00479,](#page-33-16) [SRS\\_BSW\\_00481,](#page-33-17) [SRS\\_BSW\\_00482,](#page-33-18) [SRS\\_BSW\\_00483,](#page-33-19) [SRS\\_-](#page-33-20) [BSW\\_00484,](#page-33-20) [SRS\\_BSW\\_00485,](#page-34-10) [SRS\\_BSW\\_00486,](#page-34-11) [SRS\\_BSW\\_00487,](#page-34-12) [SRS\\_-](#page-34-13)*

*[BSW\\_00490,](#page-34-13) [SRS\\_BSW\\_00492,](#page-34-14) [SRS\\_BSW\\_00494,](#page-34-15) [SRS\\_Frt\\_00032\)](#page-34-16)*

335 of 335 Document ID 34: AUTOSAR\_SWS\_OS