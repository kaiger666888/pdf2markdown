• Clarification on PRO\_IGNORE, new PRO\_PREVENT\_ARRIVAL\_RATE

CallTrustedFunction, added new

• Minor correction / clarification / editorial

• Clarification of

column to table 7.1

OS-Application

changes

assignment

changes

5

1 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• Remove option to restart a

• Renaming of restart symbols

configuration change in

• Memory mapping update

• Added new API isOsStarted,

OS-Application/EcuPartition/Core

• Minor correction / clarification / editorial

<span id="page-0-0"></span>**Document Title** Specification of Operating

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 34

System

**Document Change History**

• Several minor issues and clarifications (IOC error codes, applicability of

• Additional memory allocation keywords

• Removal of StartNonAutosarCore

• New configuration options for placement

• Update of RES\_SCHEDULER handling.

• Minor correction / clarification / editorial

• Minor correction / clarification / editorial

• Enhanced memory mapping for IOC

• Some type improvements for multi-core

• Minor correction / clarification / editorial

• Changed Document Status from Final to

• Updates to ARTI description and

• Ioc: correction regarding N:M

• Various updates for ARTI

• New asynchronous services

• Editorial changes / clarifications

• ARTI support (DRAFT)

• Further updates to ARTI sections

• API changes and clarifications (SetScheduleTableAsync, GetNumberOfActivatedCores)

multi-core, ARTI updates)

• Added further uptraces to SRS

requirements

of callouts.

changes

changes

changes

published

5

2 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

configuration

communication

API

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added new API for peripheral access

• Added new API for interrupt handling

• Allow calls to ControlIdle from all cores

• Minor updates/clarification of

• Minor updates/clarification of

• Minor updates/clarification of

• Minor updates/clarification of

E\_OS\_NESTING\_DEADLOCK

• Add support for AsilQmProtection

• Changed multiplicity of attributes in IocSender/ReceiverProperties

descriptions

descriptions

descriptions

descriptions

• Editorial changes

• Update of table 2

descriptions

• Editorial changes

documentation

5

3 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• Corrected multiplicity of ECUC\_Os\_00393

• Minor updates/clarification of

• Removed chapter(s) on change

• Clarification on

• Editorial changes

• Editorial changes

• Editorial changes

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Add support for ECU degradation

"Specification of Multi-Core OS

• Clarification in 7.8.1 (meaning of "do nothing") and 7.1.2.1 ("OSEK

• Minor changes as typos and rewording

OS-Applications in possible (Chapter8)

• Extension of services (Chapter 12)

• States in OS- Applications

• Active termination of other

• Legal disclaimer revised

• Changes in OS configuration:

from OsAppModeContainer

• Legal Disclaimer revised

chapter

AUTOSAR XML

and ScheduleTables

• added optional references from OsAppModeContainer to OsAlarm, OsTask and OsScheduleTable

• Added "OsScheduleTableDuration"

• Moved configuration from OIL to

parameter to configuration specification

• Changed methods for timing protection

• Clarrified description for synchronization

• Document meta information extended

• Small layout adaptations made

• removed "OsAppModeId" Parameter

• Chapter 10.4 revised

a formal format

Architecture"

declarations")

• Changed service interface description to

• Several minor changes and clarifications

• Included Multi-Core support from former

4

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

5

4 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

SoftwareFreeRunningTimer (SWFRT)

• Added API to start a ScheduleTable

• Misc. Corrections, Clarification and

4

• Added support for

incl. 2 new APIs

further explanations

• Release Notes added

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• Major changes in chapter 10

• Other changes see chapter 14

• Document structure adapted to common

• Structure of document changed partly

synchron

Administration

Administration

Administration • Initial Release

5 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-15-0) 16

[2 Acronyms and Abbreviations](#page-16-0) 17

[3 Related documentation](#page-21-0) 22

[4 Constraints and assumptions](#page-22-0) 23

[5 Dependencies to other modules](#page-27-0) 28

[6 Requirements Tracing](#page-29-0) 30

[7 Functional specification](#page-35-0) 36

[7.1 Core OS](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.1 Background & Rationale](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36 [7.1.2 Requirements](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.2.1 Restrictions on OSEK OS](#page-36-0) . . . . . . . . . . . . . . . 37 [7.1.2.2 Undefined Behaviour in OSEK OS](#page-36-1) . . . . . . . . . . 37 [7.1.2.3 Extensions to OSEK OS](#page-37-0) . . . . . . . . . . . . . . . . 38

[7.2 Software Free Running Timer](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 7.3 [ScheduleTable](#page-38-1)s . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

7 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[7.3.1 Background & Rationale](#page-38-2) . . . . . . . . . . . . . . . . . . . . 39 [7.3.2 Requirements](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.3.2.1 Structure of a](#page-39-1) ScheduleTable . . . . . . . . . . . . 40 [7.3.2.2 Constraints on Expiry Points](#page-39-2) . . . . . . . . . . . . . . 40

[5.1 File structure](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.1.1 Code file structure](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.1.2 Header file structure](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . 28 [5.1.3 ARTI File Structure](#page-27-4) . . . . . . . . . . . . . . . . . . . . . . . 28

[2.1 Glossary of Terms](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-21-1) . . . . . . . . . . . . 22 [3.2 Related specification](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[4.1 Existing Standards](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2 Terminology](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3 Interaction with the RTE](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.4 Operating System Abstraction Layer \(OSAL\)](#page-23-0) . . . . . . . . . . . . . . . 24 [4.5 Multi-Core Hardware assumptions](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [4.5.1 CPU Core features](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24 [4.5.2 Memory features](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.5.3 Multi-Core Limitations](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [4.6 Limitations](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.6.1 Hardware](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.6.2 Programming Language](#page-25-2) . . . . . . . . . . . . . . . . . . . . . 26 [4.6.3 Miscellaneous](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.7 Applicability to car domains](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27

**Contents**

[7.3.2.3 Processing](#page-40-0) ScheduleTables . . . . . . . . . . . . 41 [7.3.2.4 Repeated](#page-42-0) ScheduleTable Processing . . . . . . . 43 [7.3.2.5 Controlling](#page-43-0) ScheduleTable Processing . . . . . . 44

[7.7.5.1 Background & Rationale](#page-78-2) . . . . . . . . . . . . . . . . 79 [7.7.5.2 Requirements](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80

[7.8 Protection Error Handling](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.8.1 Background & Rationale](#page-80-1) . . . . . . . . . . . . . . . . . . . . 81 [7.8.2 Requirements](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [7.9 Operating System for Multi-Core](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [7.9.1 Background & Rationale](#page-84-1) . . . . . . . . . . . . . . . . . . . . 85 [7.9.1.1 Requirements](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [7.9.2 Scheduling](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.9.2.1 Requirements](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . 87 [7.9.3 Locatable entities \(LE\)](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . 87

8 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

7.4 [ScheduleTable](#page-45-0) Synchronization . . . . . . . . . . . . . . . . . . . . 46

[7.5 Stack Monitoring Facilities](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.5.1 Background & Rationale](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [7.5.2 Requirements](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.6 OS-Application](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.6.1 Background & Rationale](#page-55-2) . . . . . . . . . . . . . . . . . . . . 56 [7.6.2 Requirements](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.7 Protection Facilities](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.7.1 Memory Protection](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [7.7.1.1 Background & Rationale](#page-60-1) . . . . . . . . . . . . . . . . 61 [7.7.1.2 Requirements](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . 61 [7.7.2 Timing Protection](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.7.2.1 Background & Rationale](#page-63-1) . . . . . . . . . . . . . . . . 64 [7.7.2.2 Requirements](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [7.7.2.3 Implementation Notes](#page-69-0) . . . . . . . . . . . . . . . . . 70 [7.7.3 Service Protection](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.7.3.1 Background & Rationale](#page-70-1) . . . . . . . . . . . . . . . . 71 [7.7.3.2 Invalid Object Parameter or Out of Range Value](#page-70-2) . . . 71 [7.7.3.3 Service Calls Made from Wrong Context](#page-71-0) . . . . . . . 72 [7.7.3.4 Services with Undefined Behaviour](#page-73-0) . . . . . . . . . . 74 [7.7.3.5 Service Restrictions for Non-Trusted OS-Applications](#page-75-0) 76 [7.7.3.6 Service Calls on Objects in Different OS-Applications](#page-76-0) 77 [7.7.4 Protecting the Hardware used by the OS](#page-77-0) . . . . . . . . . . . 78 [7.7.4.1 Background & Rationale](#page-77-1) . . . . . . . . . . . . . . . . 78 [7.7.4.2 Requirements](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . 78 [7.7.4.3 Implementation Notes](#page-78-0) . . . . . . . . . . . . . . . . . 79 [7.7.5 Providing](#page-78-1) Trustedfunctions . . . . . . . . . . . . . . . . 79

[7.4.1 Background & Rationale](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [7.4.2 Requirements](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.4.2.1 Implicit Synchronization](#page-47-1) . . . . . . . . . . . . . . . . 48 [7.4.2.2 Explicit Synchronization](#page-48-0) . . . . . . . . . . . . . . . . 49 [7.4.2.3 Performing Synchronization](#page-52-0) . . . . . . . . . . . . . . 53

[7.9.3.1 Requirements](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [7.9.4 Multi-Core start-up concept](#page-87-1) . . . . . . . . . . . . . . . . . . . 88 [7.9.4.1 Requirements](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [7.9.5 Cores under control of the AUTOSAR OS](#page-91-0) . . . . . . . . . . . 92 [7.9.5.1 Requirements](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . 92 [7.9.6 Multi-Core shutdown concept](#page-91-2) . . . . . . . . . . . . . . . . . . 92 [7.9.6.1 Synchronized shutdown concept](#page-92-0) . . . . . . . . . . . 93 [7.9.6.2 Individual shutdown concept](#page-93-0) . . . . . . . . . . . . . . 94 [7.9.6.3 Shutdown in case of fatal internal errors](#page-93-1) . . . . . . . 94 [7.9.7 OS service functionality \(overview\)](#page-93-2) . . . . . . . . . . . . . . . 94 [7.9.8 GetTaskID](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.9.9 Interrupt disabling](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.9.9.1 Requirements](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . 97 7.9.10 Task [activation](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . 97

[7.9.10.1 Requirements](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . 98 7.9.11 Task [Chaining](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 98

[7.9.11.1 Requirements](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . 99 7.9.12 Event [setting](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[7.9.12.1 Requirements](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . 99 [7.9.13 Activating additional cores](#page-99-0) . . . . . . . . . . . . . . . . . . . 100 [7.9.14 Start of the OS](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [7.9.14.1 Requirements](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . 100 7.9.15 Task [termination](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101

[7.9.15.1 Requirements](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . 101 [7.9.16 Termination of OS-Applications](#page-101-0) . . . . . . . . . . . . . . . . . 102 [7.9.16.1 Requirements](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . 102 [7.9.17 Shutdown of the OS](#page-101-2) . . . . . . . . . . . . . . . . . . . . . . . 102 [7.9.17.1 Requirements](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . 103 [7.9.18 Waiting for](#page-102-1) Events . . . . . . . . . . . . . . . . . . . . . . . 103

[7.9.18.1 Requirements](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . 104 [7.9.19 Calling trusted functions](#page-103-1) . . . . . . . . . . . . . . . . . . . . . 104 [7.9.19.1 Requirements](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . 104 [7.9.20 Invoking reschedule](#page-103-3) . . . . . . . . . . . . . . . . . . . . . . . 104 [7.9.20.1 Requirements](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . 105 7.9.21 [Resource](#page-104-1) handling . . . . . . . . . . . . . . . . . . . . . . . 105 [7.9.22 The CoreID](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [7.9.22.1 Requirements](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 7.9.23 Counter[s, background & rationale](#page-106-0) . . . . . . . . . . . . . . 107 [7.9.24 Multi-Core restrictions on](#page-106-1) Counters . . . . . . . . . . . . . . 107

[7.9.24.1 Requirements](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [7.9.25 Synchronization of](#page-108-0) Counters . . . . . . . . . . . . . . . . . 109 7.9.26 [Alarm](#page-109-0)s . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[7.9.26.1 Requirements](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . 110 7.9.27 [ScheduleTable](#page-110-0)s . . . . . . . . . . . . . . . . . . . . . . . . 111

[7.9.27.1 Requirements](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . 111 [7.9.28 The spinlock mechanism](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112

9 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[7.9.28.1 Requirements](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [7.9.29 Offline checks](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [7.9.29.1 Requirements](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . 117 [7.9.30 Auto start Objects](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . 117 [7.9.30.1 Requirements](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . 118

[without notification](#page-125-1) . . . . . . . . . . . . . . . . . . . 126

[ceiver notification by RTE](#page-127-0) . . . . . . . . . . . . . . . 128

[7.10 Inter-OS-Application Communicator \(IOC\)](#page-117-1) . . . . . . . . . . . . . . . . 118 [7.10.1 Background & Rationale](#page-117-2) . . . . . . . . . . . . . . . . . . . . 118 [7.10.2 IOC - General purpose](#page-120-0) . . . . . . . . . . . . . . . . . . . . . 121 [7.10.3 IOC functionality](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . 122 [7.10.3.1 Communication](#page-121-1) . . . . . . . . . . . . . . . . . . . . . 122 [7.10.3.2 Notification](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . 123 [7.10.4 IOC interface](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.10.5 IOC internal structure](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . 124 [7.10.6 IOC configuration and generation](#page-123-1) . . . . . . . . . . . . . . . 124 [7.10.7 IOC integration examples](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [7.10.7.1 Example 1 - 1:1 sender/receiver communication](#page-125-1)

[7.10.7.2 Example 2 - N:1 client/server communication with re-](#page-127-0)

[7.10.8 Future extensions](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . 129 [7.11 System Scalability](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [7.11.1 Background & Rationale](#page-128-2) . . . . . . . . . . . . . . . . . . . . 129 [7.11.2 Requirements](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [7.12 Hook Functions](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [7.12.1 Background & Rationale](#page-130-1) . . . . . . . . . . . . . . . . . . . . 131 [7.12.2 Requirements](#page-130-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [7.13 Hardware peripheral access](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . 132 [7.13.1 Background & Rationale](#page-131-1) . . . . . . . . . . . . . . . . . . . . 132 [7.13.2 Requirements](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [7.14 Interrupt source API](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [7.14.1 Background & Rationale](#page-133-1) . . . . . . . . . . . . . . . . . . . . 134 [7.14.2 Requirements](#page-133-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [7.15 Error classification](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [7.16 ARTI Debug Information](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [7.16.1 OS ARTI Objects](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . 137 [7.17 ARTI Hook Macros](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [7.17.1 Class AR\\_CP\\_OS\\_APPLICATION](#page-138-0) . . . . . . . . . . . . . . . 139 [7.17.2 Class AR\\_CP\\_OS\\_TASK](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [7.17.3 Class AR\\_CP\\_OS\\_CAT2ISR](#page-142-0) . . . . . . . . . . . . . . . . . . 143 [7.17.4 Class AR\\_CP\\_OS\\_SERVICECALLS](#page-145-0) . . . . . . . . . . . . . . 146 [7.17.5 Class AR\\_CP\\_OS\\_SPINLOCK](#page-148-0) . . . . . . . . . . . . . . . . . 149 [7.17.6 Class AR\\_CP\\_OS\\_HOOK](#page-149-0) . . . . . . . . . . . . . . . . . . . 150

[8 API specification](#page-150-0) 151

10 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[8.1 Constants](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.1.1 Error codes of type](#page-150-2) StatusType . . . . . . . . . . . . . . . 151

[8.2 Macros](#page-150-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.3 Type definitions](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 8.3.1 ApplicationType [\(for OS-Applications\)](#page-151-1) . . . . . . . . . . 152 8.3.2 [ApplicationStateType](#page-152-0) . . . . . . . . . . . . . . . . . . . 153 8.3.3 [ApplicationStateRefType](#page-152-1) . . . . . . . . . . . . . . . . . 153 8.3.4 [TrustedFunctionIndexType](#page-152-2) . . . . . . . . . . . . . . . . 153 8.3.5 [TrustedFunctionParameterRefType](#page-153-0) . . . . . . . . . . 154 8.3.6 [AccessType](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 8.3.7 [ObjectAccessType](#page-153-2) . . . . . . . . . . . . . . . . . . . . . . 154 8.3.8 [ObjectTypeType](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . 155 8.3.9 [MemoryStartAddressType](#page-154-1) . . . . . . . . . . . . . . . . . 155 8.3.10 [MemorySizeType](#page-154-2) . . . . . . . . . . . . . . . . . . . . . . . . 155 8.3.11 [ISRType](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 8.3.12 [ScheduleTableType](#page-155-1) . . . . . . . . . . . . . . . . . . . . . 156 8.3.13 [ScheduleTableStatusType](#page-155-2) . . . . . . . . . . . . . . . . . 156 8.3.14 [ScheduleTableStatusRefType](#page-156-0) . . . . . . . . . . . . . . 157 8.3.15 [ProtectionReturnType](#page-156-1) . . . . . . . . . . . . . . . . . . . 157 8.3.16 [RestartType](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 158 8.3.17 [PhysicalTimeType](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . 158 8.3.18 [CoreIdType](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 8.3.19 [SpinlockIdType](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . 159 8.3.20 [TryToGetSpinlockType](#page-159-0) . . . . . . . . . . . . . . . . . . . 160 8.3.21 [IdleModeType](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . . . 160 8.3.22 [AreaIdType](#page-159-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 160

[8.4 Function definitions](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 8.4.1 [GetApplicationID](#page-160-1) . . . . . . . . . . . . . . . . . . . . . . 161 8.4.2 [GetCurrentApplicationID](#page-161-0) . . . . . . . . . . . . . . . . . 162 8.4.3 [GetISRID](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 8.4.4 [CallTrustedFunction](#page-162-1) . . . . . . . . . . . . . . . . . . . . 163 8.4.5 [CheckISRMemoryAccess](#page-165-0) . . . . . . . . . . . . . . . . . . . 166 8.4.6 [CheckTaskMemoryAccess](#page-166-0) . . . . . . . . . . . . . . . . . . 167 8.4.7 [CheckObjectAccess](#page-167-0) . . . . . . . . . . . . . . . . . . . . . 168 8.4.8 [CheckObjectOwnership](#page-168-0) . . . . . . . . . . . . . . . . . . . 169 8.4.9 [StartScheduleTableRel](#page-169-0) . . . . . . . . . . . . . . . . . . 170 8.4.10 [StartScheduleTableAbs](#page-170-0) . . . . . . . . . . . . . . . . . . 171 8.4.11 [StopScheduleTable](#page-171-0) . . . . . . . . . . . . . . . . . . . . . 172 8.4.12 [NextScheduleTable](#page-172-0) . . . . . . . . . . . . . . . . . . . . . 173 8.4.13 [StartScheduleTableSynchron](#page-174-0) . . . . . . . . . . . . . . 175 8.4.14 [SyncScheduleTable](#page-175-0) . . . . . . . . . . . . . . . . . . . . . 176 8.4.15 [SetScheduleTableAsync](#page-176-0) . . . . . . . . . . . . . . . . . . 177 8.4.16 [GetScheduleTableStatus](#page-177-0) . . . . . . . . . . . . . . . . . 178 8.4.17 [IncrementCounter](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . 180 8.4.18 [GetCounterValue](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . 181 8.4.19 [GetElapsedValue](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . 182 8.4.20 [TerminateApplication](#page-182-0) . . . . . . . . . . . . . . . . . . . 183 8.4.21 [GetApplicationState](#page-183-0) . . . . . . . . . . . . . . . . . . . . 184

11 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

8.4.22 [GetNumberOfActivatedCores](#page-184-0) . . . . . . . . . . . . . . . 185 8.4.23 [GetCoreID](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 8.4.24 [StartCore](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 8.4.25 [GetSpinlock](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 188 8.4.26 [ReleaseSpinlock](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . 189 8.4.27 [TryToGetSpinlock](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . 191 8.4.28 [ShutdownAllCores](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . 193 8.4.29 [ControlIdle](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 194

8.4.30 ReadPeripheral8, [ReadPeripheral16](#page-194-0), ReadPeriph-

8.4.31 WritePeripheral8, [WritePeripheral16](#page-196-0), WritePe-

8.4.32 ModifyPeripheral8, [ModifyPeripheral16](#page-198-0), Modi-

[8.5 IOC](#page-204-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [8.5.1 Imported types](#page-204-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [8.5.2 Type definitions](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . 206 [8.5.3 Constants](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [8.5.4 Function definitions](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . 207 8.5.4.1 [IocInit](#page-206-1) (DRAFT) . . . . . . . . . . . . . . . . . . . 207 8.5.4.2 IocSend/[IocWrite](#page-207-0) . . . . . . . . . . . . . . . . . . 208 8.5.4.3 IocSendGroup/[IocWriteGroup](#page-210-0) . . . . . . . . . . 211 8.5.4.4 [IocReceive](#page-214-0)/IocRead . . . . . . . . . . . . . . . . 215 8.5.4.5 [IocReceiveGroup](#page-217-0)/IocReadGroup . . . . . . . . . 218 8.5.4.6 [IocEmptyQueue](#page-221-0) . . . . . . . . . . . . . . . . . . . . 222

[8.6 Expected Interfaces](#page-221-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [8.6.1 Mandatory Interfaces](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . 223 [8.6.2 Optional Interfaces](#page-222-1) . . . . . . . . . . . . . . . . . . . . . . . . 223 [8.6.2.1 ReceiverPullCB](#page-222-2) . . . . . . . . . . . . . . . . . . . . . 223

[8.7 Hook functions](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 224 8.7.1 [ProtectionHook](#page-223-1) . . . . . . . . . . . . . . . . . . . . . . . . 224 [8.7.2 Application specific](#page-224-0) StartupHook . . . . . . . . . . . . . . . 225 [8.7.3 Application specific](#page-225-0) ErrorHook . . . . . . . . . . . . . . . . 226 [8.7.4 Application specific](#page-225-1) ShutdownHook . . . . . . . . . . . . . . 226

[8.8 Service Interfaces](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 227 [8.8.1 Port interface of Os](#page-226-1) . . . . . . . . . . . . . . . . . . . . . . . 227 [8.8.2 Client-Server-Interfaces](#page-226-2) . . . . . . . . . . . . . . . . . . . . . 227 [8.8.2.1 Os\\_Service](#page-226-3) . . . . . . . . . . . . . . . . . . . . . . . 227 [8.8.2.2 Implementation Data Types](#page-228-0) . . . . . . . . . . . . . . 229

[9 Sequence diagrams](#page-229-0) 230

12 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

8.4.33 [EnableInterruptSource](#page-200-0) . . . . . . . . . . . . . . . . . . 201 8.4.34 [DisableInterruptSource](#page-200-1) . . . . . . . . . . . . . . . . . 201 8.4.35 [ClearPendingInterrupt](#page-201-0) . . . . . . . . . . . . . . . . . . 202 8.4.36 [ActivateTaskAsyn](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . 203 8.4.37 [SetEventAsyn](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . . . 204 8.4.38 [isOsStarted](#page-204-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 205

[eral32](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 195

[ripheral32](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 197

[fyPeripheral32](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . 199

[9.1 Sequence chart for calling trusted functions](#page-229-1) . . . . . . . . . . . . . . . 230 [9.2 Sequence chart for usage of](#page-230-0) ErrorHook . . . . . . . . . . . . . . . . 231 [9.3 Sequence chart for](#page-231-0) ProtectionHook . . . . . . . . . . . . . . . . . . 232 [9.4 Sequence chart for](#page-232-0) StartupHook . . . . . . . . . . . . . . . . . . . . 233 [9.5 Sequence chart for](#page-232-1) ShutdownHook . . . . . . . . . . . . . . . . . . . 233 [9.6 Sequence diagrams of Sender Receiver communication over the IOC](#page-233-0) . 234 [9.6.1 Last-is-best communication](#page-233-1) . . . . . . . . . . . . . . . . . . . 234 [9.6.2 Queued communication without pull callback](#page-234-0) . . . . . . . . . 235 [9.6.3 Queued communication with pull callback](#page-235-0) . . . . . . . . . . . 236

[10 Configuration specification](#page-237-0) 238

13 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[10.1 How to read this chapter](#page-237-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 238 [10.1.1 Rules for paramters](#page-237-2) . . . . . . . . . . . . . . . . . . . . . . . 238 [10.2 Containers and configuration parameters](#page-237-3) . . . . . . . . . . . . . . . . . 238 [10.2.1 Os](#page-238-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 239 [10.2.2 OsAlarmSetEvent](#page-240-0) . . . . . . . . . . . . . . . . . . . . . . . . 241 [10.2.3 OsAlarm](#page-242-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243 [10.2.4 OsAlarmAction](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 245 [10.2.5 OsAlarmActivateTask](#page-244-1) . . . . . . . . . . . . . . . . . . . . . . 245 [10.2.6 OsAlarmAutostart](#page-245-0) . . . . . . . . . . . . . . . . . . . . . . . . 246 [10.2.7 OsAlarmCallback](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . . . 248 [10.2.8 OsAlarmIncrementCounter](#page-248-0) . . . . . . . . . . . . . . . . . . . 249 [10.2.9 OsApplication](#page-249-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 250 [10.2.10 OsApplicationHooks](#page-256-0) . . . . . . . . . . . . . . . . . . . . . . . 257 [10.2.11 OsApplicationTrustedFunction](#page-258-0) . . . . . . . . . . . . . . . . . 259 [10.2.12 OsAppMode](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 261 [10.2.13 OsCounter](#page-260-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 261 [10.2.14 OsEvent](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 265 [10.2.15 OsDriver](#page-265-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 266 [10.2.16 OsHooks](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 267 [10.2.17 OsIsr](#page-270-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 271 [10.2.18 OsIsrResourceLock](#page-272-0) . . . . . . . . . . . . . . . . . . . . . . . 273 [10.2.19 OsIsrTimingProtection](#page-274-0) . . . . . . . . . . . . . . . . . . . . . . 275 [10.2.20 OsOS](#page-276-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 277 [10.2.21 OsPeripheralArea](#page-281-0) . . . . . . . . . . . . . . . . . . . . . . . . 282 [10.2.22 OsResource](#page-283-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 284 [10.2.23 OsScheduleTable](#page-286-0) . . . . . . . . . . . . . . . . . . . . . . . . 287 [10.2.24 OsScheduleTableAutostart](#page-290-0) . . . . . . . . . . . . . . . . . . . 291 [10.2.25 OsScheduleTableEventSetting](#page-292-0) . . . . . . . . . . . . . . . . . 293 [10.2.26 OsScheduleTableExpiryPoint](#page-293-0) . . . . . . . . . . . . . . . . . . 294 [10.2.27 OsScheduleTableTaskActivation](#page-294-0) . . . . . . . . . . . . . . . . 295 [10.2.28 OsScheduleTblAdjustableExpPoint](#page-295-0) . . . . . . . . . . . . . . . 296 [10.2.29 OsScheduleTableSync](#page-296-0) . . . . . . . . . . . . . . . . . . . . . 297 [10.2.30 OsSpinlock](#page-297-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 298 [10.2.31 OsTask](#page-300-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 301 [10.2.32 OsTaskAutostart](#page-304-0) . . . . . . . . . . . . . . . . . . . . . . . . . 305

[10.2.33 OsTaskResourceLock](#page-305-0) . . . . . . . . . . . . . . . . . . . . . . 306 [10.2.34 OsTaskTimingProtection](#page-307-0) . . . . . . . . . . . . . . . . . . . . 308 [10.2.35 OsTimeConstant](#page-309-0) . . . . . . . . . . . . . . . . . . . . . . . . . 310 [10.3 Containers and configuration parameter extensions of the IOC](#page-310-0) . . . . . 311 [10.3.1 OsIoc](#page-311-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 312 [10.3.2 OsIocCommunication](#page-312-0) . . . . . . . . . . . . . . . . . . . . . . 313 [10.3.3 OsIocSenderProperties](#page-313-0) . . . . . . . . . . . . . . . . . . . . . 314 [10.3.4 OsIocReceiverProperties](#page-315-0) . . . . . . . . . . . . . . . . . . . . 316 [10.3.5 OsIocDataProperties](#page-317-0) . . . . . . . . . . . . . . . . . . . . . . 318 [10.4 Containers and configuration parameters for ARTI](#page-320-0) . . . . . . . . . . . 321 [10.4.1 ArtiHardware](#page-320-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 321 [10.4.2 ArtiHardwareCoreClass](#page-321-0) . . . . . . . . . . . . . . . . . . . . . 322 [10.4.3 ArtiHardwareCoreInstance](#page-325-0) . . . . . . . . . . . . . . . . . . . 326 [10.4.4 ArtiOs](#page-330-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 331 [10.4.5 ArtiOsAlarmClass](#page-332-0) . . . . . . . . . . . . . . . . . . . . . . . . 333 [10.4.6 ArtiOsAlarmInstance](#page-334-0) . . . . . . . . . . . . . . . . . . . . . . 335 [10.4.7 ArtiOsClass](#page-338-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 339 [10.4.8 ArtiOsContextClass](#page-341-0) . . . . . . . . . . . . . . . . . . . . . . . 342 [10.4.9 ArtiOsContextInstance](#page-342-0) . . . . . . . . . . . . . . . . . . . . . 343 [10.4.10 ArtiOsInstance](#page-344-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 345 [10.4.11 ArtiOsIsrClass](#page-348-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 349 [10.4.12 ArtiOsIsrInstance](#page-349-0) . . . . . . . . . . . . . . . . . . . . . . . . 350 [10.4.13 ArtiOsMessageContainerClass](#page-353-0) . . . . . . . . . . . . . . . . . 354 [10.4.14 ArtiOsMessageContainerInstance](#page-354-0) . . . . . . . . . . . . . . . 355 [10.4.15 ArtiOsResourceClass](#page-358-0) . . . . . . . . . . . . . . . . . . . . . . 359 [10.4.16 ArtiOsResourceInstance](#page-360-0) . . . . . . . . . . . . . . . . . . . . 361 [10.4.17 ArtiOsScheduleTableClass](#page-363-0) . . . . . . . . . . . . . . . . . . . 364 [10.4.18 ArtiOsScheduleTableInstance](#page-365-0) . . . . . . . . . . . . . . . . . 366 [10.4.19 ArtiOsSpinlockClass](#page-370-0) . . . . . . . . . . . . . . . . . . . . . . . 371 [10.4.20 ArtiOsSpinlockInstance](#page-371-0) . . . . . . . . . . . . . . . . . . . . . 372 [10.4.21 ArtiOsStackClass](#page-375-0) . . . . . . . . . . . . . . . . . . . . . . . . 376 [10.4.22 ArtiOsStackInstance](#page-376-0) . . . . . . . . . . . . . . . . . . . . . . . 377 [10.4.23 ArtiOsTaskClass](#page-380-0) . . . . . . . . . . . . . . . . . . . . . . . . . 381 [10.4.24 ArtiOsTaskInstance](#page-383-0) . . . . . . . . . . . . . . . . . . . . . . . 384 [10.5 Published Information](#page-389-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 390

[11 Generation of the OS](#page-390-0) 391

[12 Application Notes](#page-394-0) 395

14 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[12.1 Hooks](#page-394-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 395 [12.2 Providing Trusted Functions](#page-394-2) . . . . . . . . . . . . . . . . . . . . . . . . 395 [12.3 Software Components and OS-Applications](#page-396-0) . . . . . . . . . . . . . . . 397 [12.4 Global Time Synchronization](#page-396-1) . . . . . . . . . . . . . . . . . . . . . . . 397 [12.5 Working with FlexRay](#page-396-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 397

[11.1 Read in configuration](#page-390-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 391 [11.2 Consistency check](#page-390-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 391 [11.3 Generating operating system](#page-392-0) . . . . . . . . . . . . . . . . . . . . . . . 393

[12.6 Migration from OIL to XML](#page-398-0) . . . . . . . . . . . . . . . . . . . . . . . . . 399 [12.7 Debug support](#page-398-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 399 [12.8 Integration hints for peripheral protection](#page-399-0) . . . . . . . . . . . . . . . . . 400 [12.9 Termination of OS-Applications](#page-399-1) . . . . . . . . . . . . . . . . . . . . . . 400

[13 AUTOSAR Service implemented by the OS](#page-401-0) 402

[14 Outlook on Memory Protection Configuration](#page-403-0) 404

[A Not applicable requirements](#page-404-0) 405

[B History of Constraints and Specification Items](#page-405-0) 406

15 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[14.1 Configuration Approach](#page-403-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 404

[B.1 Differences between R23-11 and R24-11](#page-405-1) . . . . . . . . . . . . . . . . 406 [B.1.1 Added Specification Items in R24-11](#page-405-2) . . . . . . . . . . . . . . 406 [B.1.2 Changed Specification Items in R24-11](#page-405-3) . . . . . . . . . . . . 406 [B.1.3 Deleted Specification Items in R24-11](#page-405-4) . . . . . . . . . . . . . 406 [B.1.4 Added Constraints in R24-11](#page-405-5) . . . . . . . . . . . . . . . . . . 406 [B.1.5 Changed Constraints in R24-11](#page-405-6) . . . . . . . . . . . . . . . . 406 [B.1.6 Deleted Constraints in R24-11](#page-406-0) . . . . . . . . . . . . . . . . . 407 [B.2 Differences between R22-11 and R23-11](#page-406-1) . . . . . . . . . . . . . . . . 407 [B.2.1 Added Specification Items in R23-11](#page-406-2) . . . . . . . . . . . . . . 407 [B.2.2 Changed Specification Items in R23-11](#page-406-3) . . . . . . . . . . . . 407 [B.2.3 Deleted Specification Items in R23-11](#page-406-4) . . . . . . . . . . . . . 407 [B.2.4 Added Constraints in R23-11](#page-406-5) . . . . . . . . . . . . . . . . . . 407 [B.2.5 Changed Constraints in R23-11](#page-406-6) . . . . . . . . . . . . . . . . 407 [B.2.6 Deleted Constraints in R23-11](#page-406-7) . . . . . . . . . . . . . . . . . 407

[13.1 Scope of this Chapter](#page-401-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 402 [13.1.1 Package](#page-401-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 402 [13.2 Overview](#page-401-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 402 [13.3 Specification of the Ports and Port Interfaces](#page-401-4) . . . . . . . . . . . . . . 402

<span id="page-15-0"></span>**1 Introduction and functional overview**

AUTOSAR OS, here are the basic features of the OS

• provides a priority-based scheduling policy

• is amenable to reasoning of real-time performance

This document describes extensions to, and restrictions of [\[2\]](#page-21-4).

• provides protective functions (memory, timing etc.) at run-time

• is hostable on low-end controllers and without external resources

• is configured and scaled statically

document.

This document describes the essential requirements on the AUTOSAR Operating Sys-

In general, operating systems can be split up in different groups according to their characteristics, e.g. statically configured vs. dynamically managed. To classify the

This feature set defines the type of OS commonly used in the current generation of automotive ECUs, except for Telematic/Infotainment systems. It is assumed that Telematic/Infotainment systems will continue to use proprietary OSs under the AUTOSAR framework (e.g. Windows CE, VxWorks, QNX, etc.). In the case where AUTOSAR components are needed to run on these proprietary OSs, the interfaces defined in this document should be provided as an Operating System Abstraction Layer (OSAL).

This document uses the industry standard [\[2\]](#page-21-4) (ISO 17356-3) as the basis for the AUTOSAR OS. The reader should be familiar with this standard before reading this

16 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tem to satisfy the top-level requirements presented in the AUTOSAR SRS [\[1\]](#page-21-3).

<span id="page-16-0"></span>**2 Acronyms and Abbreviations**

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

<span id="page-16-1"></span>**2.1 Glossary of Terms**

Term Definition

RTE Run-Time Environment RTOS Real Time Operating System

SWC Software Component SWFRT Software FreeRunningTimer

SLA Software Layered Architecture

The glossary below includes acronyms and abbreviations relevant to the AUTOSAR

Operating System module that are not included in the [\[3,](#page-21-5) AUTOSAR glossary].

LE A locatable entity is a distinct piece of software that has the same effect regardless of which core it is located.

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

Access Right An indication that an object (e.g. Task, ISR, hook function) of an OS-Application has the permission

5

17 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Counter An operating system object that registers a count in ticks. There are two types of counters:

of access or manipulation with respect to memory, OS services or (set of) OS objects.

4

Deadline The time at which a Task/Category 2 ISR must reach a certain point during its execution defined by system design relative to the stimulus that triggered activation. See figure [2.1](#page-20-0)

"in software".

Delay The number of ticks between two adjacent expiry points on a ScheduleTable.

Duration The number of ticks from a notional zero at which a ScheduleTable wraps.

the integrator).

Initial Offset The smallest expiry point offset on a ScheduleTable. This can be zero.

Category 2 interrupts disabled/suspended . Interrupt Source Enable The switch which enables a specific interrupt source in the hardware.

A pair of expiry points X and Y are said to be adjacent when:

For example: X.Delay is the delay from X to the next expiry point. Deviation The minimum number of ticks between the current position on an explicitly synchronized Schedule

Execution Time **Tasks:** The net time a Task spends in the RUNNING state without entering the SUSPENDED or

maintained by the peripheral "in hardware".

• There is no expiry point Z such that X.Offset < Z.Offset < Y.Offset. In this case the Delay =

• X and Y are the Final Expiry Point and the Initial Expiry Point respectively. In this case Delay =

When used in the text, Delay is a relative number of ticks measured from a specified expiry point.

Table and the value of the synchronization count modulo the duration of the ScheduleTable.

WAITING state excluding all preemptions due to ISRs which preempt the Task. An extended Task executing the [WaitEvent](#page-21-6) API call to wait on an Event which is already set notionally enters the WAITING state. For multiple activated basic Tasks the net time is per activation of a Task. **ISRs:** The net time from the first to the last instruction of the user provided Category 2 interrupt handler excluding all preemptions due to higher priority ISRs executing in preference.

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

18 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

even if an existing instance of the Task is in the RUNNING or READY state.

A Counter that is advanced by hardware (e.g. timer). The count value is

A Counter which is incremented by making the [IncrementCounter](#page-179-1) API call (see [\[SWS\\_Os\\_00399\]](#page-179-2)). The count value is maintained by the operating system

Term Definition

Hardware Counter

Software Counter

Y.Offset-X.Offset

making OS service calls. Execution Budget Maximum permitted execution time for a Task/ISR.

> sets Events. Initial Expiry Point

Final Expiry Point

hook functions Applicationspecific

represents a new arrival.

See figure [2.1](#page-20-0)

Expiry Point

Hook Function

(Duration-X.Offset)+Y.Offset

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

can be grouped together to customize the operating system to the needs of the application. There are 4 defined groups of features which are named scalability classes. For details see Chapter [7.11](#page-128-1)

applications can provide trusted functions.

to the API and hardware resources. OS object Object that belongs to a single OS-Application: Task, ISR, Alarm, Event, ScheduleTable, Resource, Trustedfunction, Counter, application-specific hook.

Timing fault A protection error that violates the timing protection.

Resource Lock Time The time an OSEK Resource is held by a Task/ISR (excluding the preemptions of the Task/ISR

Response Time The time between a Task/ISR being made ready to execute and generating a specified response.

Scalability Class The features of the OS (e.g. Memory Protection or Timing Protection), described by this document,

5

19 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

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

Non-privileged In "non-privileged mode" access is restricted. Modulus The number of ticks required to complete a full wrap of an OSEK Counter. This is equal to [OsCounterMaxAllowedValue](#page-261-0) +1 ticks of the Counter.

for single-shot and "nexted" ScheduleTables.

potentially left in an undefined state.

Lock Budget Maximum permitted Interrupt Lock Time or Resource Lock Time.

A collection of OS objects

OS Service OS services are the API of the operating system.

by higher prior Tasks/ISRs).

ScheduleTable Encapsulation of a statically defined set of expiry points.

Memory access violation

Hardware exception

[\[SWS\\_Os\\_00108\]](#page-83-0) and [\[SWS\\_Os\\_00109\]](#page-83-1).

Master core A master core is a core from which the AUTOSAR system is bootstrapped.

addresses and physical memory locations at runtime.

Describes the permissions available on a processor.

Systematic error in the software of an OS-Application.

OS service.

The time includes all preemptions. See figure [2.1](#page-20-0)

access right exists.

Term Definition

Forced OS-Application

Termination

Mode

OS-Application

Protection Error

4

From the linker perspective, two different sides can be distinguished: Input section memory section in an input object file of the linker.

Output section memory section in an output object file of the linker. Set (of OS objects) This document uses the term set, indicating a collection of the same type of OS objects, in the strict

- a set contains zero or more OS objects (this means a set can be empty)

Spinlock A spinlock is a locking mechanism where the Task waits in a loop (*spins*) repeatedly checking for a

Spinlock variable A spinlock variable is a shared variable used by a spinlock to indicate whether a spinlock is free or

changing of the variable typically requires an atomic operation.

Start symbol Tags the start of a memory section

End symbol Tags the end of a memory section

Event(s).

Part of an object file in which instructions or data are combined to form a unit (contiguous address space in memory allocated for data or code). A section in an object file (object file format) has a

- the OS objects in the set are unique (this means there cannot be duplicate OS objects in the set)

As the Task remains active but is not doing anything useful, a spinlock is a busy waiting mechanism

The value indicates whether the lock is free or not. In Multi-Core systems the comparison and

Address label that can be imported/used by software modules and resolved by the linker. The precise syntax of the labels is linker-specific. Here, these address labels are used to identify the

Synchronization with a synchronization Counter is achieved, if the expiry points of the Schedule Table are processed within an absolute deviation from the synchronization Counter that is smaller

The "Synchronization Counter", distinct from an OS Counter object, is an external Counter, external to the OS, against which expiry points of a ScheduleTable are synchronized

A Task is the object which executes (user) code and which is managed by the OS. E.g. the OS switches between different Tasks (*schedules*). There are 2 types of Tasks; for more details see [\[2\]](#page-21-4). Basic Task A Task which cannot block by itself. This means that it cannot wait for (OS)

of writing (e.g. reads that have the side effect of writing to a memory location) are treated as write

Extended Task A Task which can block by itself and wait for (OS) Event(s).

Trustedfunction A service provided by a trusted OS-Application that can be used by other OS-Applications (trusted

Write access Storing a value in a register or memory location. All memory accesses that have the consequence

20 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Term Definition

Section

Symbol

Synchronization of ScheduleTables with a synchronization Counter

Synchronization Counter

Worst case execution time (WCET)

Task

name and a size.

occupied.

mathematical sense, i.e.:

shared variable to become a certain value.

start and end of memory sections.

than or equal to a precision threshold.

The longest possible execution time.

Time Frame The minimum inter-arrival time for a Task/ISR.

or non-trusted).

accesses.

<span id="page-20-0"></span>**Figure 2.1: Definition of Timing Terminology**

21 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-21-0"></span>**3 Related documentation**

<span id="page-21-3"></span>[1] Requirements on Operating System

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_EXP\_VFB

AUTOSAR\_CP\_SWS\_ARTI

<span id="page-21-47"></span>[9] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-21-48"></span>[10] Software Component Template

<span id="page-21-49"></span>[11] Specification of Memory Mapping

<span id="page-21-2"></span>**3.2 Related specification**

<span id="page-21-42"></span><span id="page-21-41"></span><span id="page-21-40"></span><span id="page-21-39"></span><span id="page-21-38"></span><span id="page-21-36"></span><span id="page-21-35"></span><span id="page-21-34"></span><span id="page-21-33"></span><span id="page-21-32"></span><span id="page-21-31"></span><span id="page-21-30"></span><span id="page-21-28"></span><span id="page-21-27"></span><span id="page-21-24"></span><span id="page-21-23"></span><span id="page-21-22"></span><span id="page-21-21"></span><span id="page-21-20"></span><span id="page-21-19"></span><span id="page-21-18"></span><span id="page-21-17"></span><span id="page-21-16"></span><span id="page-21-15"></span><span id="page-21-14"></span><span id="page-21-13"></span><span id="page-21-12"></span><span id="page-21-11"></span><span id="page-21-10"></span><span id="page-21-6"></span>.

AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_OS

<span id="page-21-8"></span>[5] Virtual Functional Bus

<span id="page-21-5"></span>[3] Glossary

<span id="page-21-1"></span>**3.1 Input documents & related standards and norms**

tions – Part 3: OSEK/VDX Operating System (OS)

<span id="page-21-7"></span>[4] General Specification of Basic Software Modules

<span id="page-21-9"></span>[6] General Requirements on Basic Software Modules

<span id="page-21-46"></span>[8] Specification of AUTOSAR Run-Time Interface

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

General], which is also valid for AUTOSAR Operating System.

<span id="page-21-44"></span><span id="page-21-43"></span><span id="page-21-37"></span><span id="page-21-29"></span><span id="page-21-26"></span><span id="page-21-25"></span>All OSEK OS related types, defines and functions can be found in [\[2\]](#page-21-4)

required specification for AUTOSAR Operating System.

tions – Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-21-4"></span>[2] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

<span id="page-21-45"></span>[7] ISO 17356-6: Road vehicles – Open interface for embedded automotive applica-

AUTOSAR provides a *General Specification on Basic Software Modules* [\[4,](#page-21-7) SWS BSW

Thus, the specification [\[4,](#page-21-7) SWS BSW General] shall be considered as additional and

22 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-22-0"></span>**4 Constraints and assumptions**

some classes of fault propagation in a safety-case.

• **NOT** : negation of a single term e.g. NOT Weekend

The expression NOT X AND Y means (NOT X) AND (Y)

• **OR** : disjunction of two terms e.g. Monday OR Tuesday

• **AND** : conjunction of two terms e.g. Weekend AND Saturday

This document makes the following assumptions about the referenced related stan-

• [\[2\]](#page-21-4) provides a sufficiently flexible scheduling policy to schedule AUTOSAR sys-

• [\[2\]](#page-21-4) is a mature specification and implementations are used in millions of ECUs

• [\[2\]](#page-21-4) does not provide enough support for isolating multi-source software compo-

• [\[2\]](#page-21-4) does not provide enough runtime support for demonstrating the absence of

The specification uses the following operators when requirements specify multiple

A requirement comprising multiple terms is evaluated left to right. The precedence

Where operators of the same precedence are used in the same sentence, commas are

The configuration of an AUTOSAR system [\[5\]](#page-21-8) maps the *runnables* of a *software component* to (one or more) Tasks that are scheduled by the operating system. All runnables in a Task share the same protection boundary. In AUTOSAR, a software component

23 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

used to disambiguate. The expression X AND Y, OR Z means (X AND Y) OR Z.

<span id="page-22-1"></span>**4.1 Existing Standards**

dards and norms:

tems.

worldwide.

<span id="page-22-2"></span>**4.2 Terminology**

• Highest Precedence **NOT**

• Lowest Precedence **AND OR**

<span id="page-22-3"></span>**4.3 Interaction with the RTE**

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

<span id="page-23-3"></span>In this context "architecture" encompasses: the connections between cores and memory, and to

24 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Layer. The interface to the OSAL is exactly that defined for the AUTOSAR OS.

There are currently several existing and suggested HW-architectures[1](#page-23-3)

as runnables executing within the body of a Task, or set of Tasks, only.

be able to specify the attributes of Tasks required to configure the OS.

<span id="page-23-0"></span>**4.4 Operating System Abstraction Layer (OSAL)**

<span id="page-23-1"></span>**4.5 Multi-Core Hardware assumptions**

1. More than one core on the same piece of silicon.

length depending on the hardware.

ditional atomic operations may exist.

features required for Multi-Core.

AUTOSAR requirements.

<span id="page-23-2"></span>**4.5.1 CPU Core features**

peripherals and how interrupts work.

1

by the operating system.

AUTOSAR CP R24-11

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

25 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• The scheduling algorithm does not assign Tasks dynamically to cores.

but not between Tasks/ISRs which are bound to different cores.

are covered by a hardware-based memory protection.

of AUTOSAR after the Operating System was started.

9. For notification purposes, it is possible to trigger an interrupt/trap on any core.

the exception occurs on the core that introduced the exception.

considered.

regions from caching.

<span id="page-24-0"></span>**4.5.2 Memory features**

part of the memory.

from cores to Flash.

<span id="page-24-1"></span>**4.5.3 Multi-Core Limitations**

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

26 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

which moves a processor into this privileged mode.

languages are used, they must adapt to the C interface.

appropriate configuration file of the OS.

<span id="page-25-2"></span>**4.6.2 Programming Language**

<span id="page-25-0"></span>**4.6 Limitations**

• interrupt control registers

• processor status words

• stack pointer(s)

<span id="page-25-1"></span>**4.6.1 Hardware**

hardware:

requirements.

The operating system does not provide services for dynamic memory management.

The operating system has the same design constraints regarding size and scalability under which [\[2\]](#page-21-4) was designed. The immediate domain of applicability is therefore currently body, chassis and power train ECUs. However, there is no reason that the

27 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

OS cannot be used to implement ECUs for infotainment applications.

<span id="page-26-0"></span>**4.6.3 Miscellaneous**

<span id="page-26-1"></span>**4.7 Applicability to car domains**

<span id="page-27-0"></span>**5 Dependencies to other modules**

ters.

interrupt is required.

<span id="page-27-1"></span>**5.1 File structure**

<span id="page-27-2"></span>**5.1.1 Code file structure**

<span id="page-27-3"></span>**5.1.2 Header file structure**

<span id="page-27-4"></span>**5.1.3 ARTI File Structure**

file, too.

quirements in the [\[6,](#page-21-9) General SRS].

all other header files, which they require.

[ScheduleTable](#page-175-1) service.

generated by the IOC to transmit data.

virtual module EcuC if OS-Applications are used.

• It is assumed that the operating system may use timer units directly to drive coun-

• If the user needs to drive scheduling directly from global time, then a global time

• If the user needs to synchronize the processing of a ScheduleTable to a global time, the operating system needs to be told the global time using the [Sync-](#page-175-1)

• The IOC described in this document provides communication between OS-Applications. The IOC generation is based on configuration information which is generated by the RTE generator. On the other hand the RTE uses functions

• The Operating System depends on the definition of partitions and cores in the

The code file structure of the Operating System module is not fixed, besides the re-

The IOC generator generates an additional header file Ioc.h. Users of the Ioc.h shall include the Ioc.h file. If an implementation of the IOC requires additional header files, it is free to include them. The header files are self-contained, that means they will include

To support ARTI based debugging and tracing, all source files of the OS module with ARTI hook macros shall include an "Os\_Arti.h" file. This file (along with the corresponding Arti.h and Arti.c file) will be provided by the ARTI hook implementer, i.e. the tracing tool. When building the final executable, the linker will pull in the compiled Arti.c

28 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The usage of the ARTI hook macros is configurable. If the OS is configured to not use ARTI, the inclusion of "Os\_Arti.h" may be omitted, and the ARTI hooks macros may be

29 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

expanded to empty macros (*nothing*).

[\[SWS\\_Os\\_00836\]](#page-137-1) [\[SWS\\_Os\\_00837\]](#page-137-2)

[\[SWS\\_Os\\_00839\]](#page-139-1) [\[SWS\\_Os\\_00841\]](#page-142-1) [\[SWS\\_Os\\_00842\]](#page-144-0) [\[SWS\\_Os\\_00844\]](#page-145-1) [\[SWS\\_Os\\_00846\]](#page-148-1) [\[SWS\\_Os\\_00857\]](#page-149-1)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00859\]](#page-320-2)

[\[SWS\\_Os\\_00838\]](#page-138-1)

[\[SWS\\_Os\\_00840\]](#page-140-0)

[\[SWS\\_Os\\_00849\]](#page-142-2)

<span id="page-29-0"></span>**6 Requirements Tracing**

<span id="page-29-1"></span>**[RS\_ARTIFO\_00014]** ARTI Hooks shall be implemented

<span id="page-29-6"></span>**[RS\_Arti\_00001]** The ARTI template shall support core

<span id="page-29-7"></span>**[RS\_Arti\_00002]** The ARTI template shall support a

<span id="page-29-8"></span>**[RS\_Arti\_00003]** The ARTI template shall support a

<span id="page-29-18"></span>**[RS\_Arti\_00004]** The ARTI template shall support a

<span id="page-29-9"></span>**[RS\_Arti\_00005]** The ARTI template shall support OS

<span id="page-29-10"></span>**[RS\_Arti\_00007]** The ARTI template shall support task

<span id="page-29-19"></span>**[RS\_Arti\_00009]** The ARTI description shall include a

<span id="page-29-11"></span>**[RS\_Arti\_00011]** The ARTI description for a core class

<span id="page-29-12"></span>**[RS\_Arti\_00012]** The ARTI description shall include

ECU.

value

<span id="page-29-14"></span>**[RS\_Arti\_00016]** The ARTI description shall include an

<span id="page-29-15"></span>**[RS\_Arti\_00018]** The ARTI description shall include an

ECU.

<span id="page-29-16"></span>**[RS\_Arti\_00022]** The ARTI description shall include a

<span id="page-29-17"></span>**[RS\_Arti\_00023]** The ARTI description shall include

ECU.

<span id="page-29-2"></span>**[RS\_Arti\_00029]** AUTOSAR shall support recording

<span id="page-29-4"></span>**[RS\_Arti\_00030]** AUTOSAR shall support recording

<span id="page-29-5"></span>**[RS\_Arti\_00031]** AUTOSAR shall support recording

states

OS class definition.

task class definition.

timing events of tasks

<span id="page-29-13"></span>**[RS\_Arti\_00014]** The ARTI description for a core

<span id="page-29-3"></span>**[RS\_ARTIFO\_00015]** ARTI Hooks shall follow a fixed format

**Requirement Description Satisfied by**

with minimal intrusion

specific ARTI additions

parameter for the current application

parameter for the current task

parameter for the last error

specific ARTI additions

specific ARTI additions

core class definition.

parameter value

shall include a "current task" reference to the interpret the

instance definitions for all cores of the

instance shall include a "current task" reference to evaluate the parameter

instance definition for the OS of the

instance definitions for all tasks of the

timing events of application states

timing events of category 2 interrupt

5

30 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

by this document.

The following tables reference the requirements specified in [\[6,](#page-21-9) SRS BSW General] and [\[1,](#page-21-3) SRS OS] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled

4

[\[SWS\\_Os\\_00843\]](#page-145-2)

[\[SWS\\_Os\\_00845\]](#page-148-2)

[\[SWS\\_Os\\_00001\]](#page-35-4)

[\[SWS\\_Os\\_00815\]](#page-392-1)

[\[SWS\\_Os\\_00589\]](#page-95-2)

[\[SWS\\_Os\\_91025\]](#page-135-1)

[\[SWS\\_Os\\_00001\]](#page-35-4)

[\[SWS\\_Os\\_00191\]](#page-172-1)

[\[SWS\\_Os\\_00026\]](#page-61-0)

[\[SWS\\_Os\\_00056\]](#page-76-1)

[\[SWS\\_Os\\_00227\]](#page-177-1)

[\[SWS\\_Os\\_91018\]](#page-198-2)

[\[SWS\\_Os\\_00196\]](#page-61-5)

[\[SWS\\_Os\\_00081\]](#page-62-2)

[\[SWS\\_Os\\_00856\]](#page-149-2) [\[SWS\\_Os\\_00857\]](#page-149-1)

[\[SWS\\_Os\\_00001\]](#page-35-4) [\[SWS\\_Os\\_00713\]](#page-192-1)

[\[SWS\\_Os\\_00002\]](#page-40-1) [\[SWS\\_Os\\_00007\]](#page-40-2)

[\[SWS\\_Os\\_00013\]](#page-47-2) [\[SWS\\_Os\\_00199\]](#page-175-2) [\[SWS\\_Os\\_00201\]](#page-174-1) [\[SWS\\_Os\\_00206\]](#page-53-0)

[\[SWS\\_Os\\_00067\]](#page-55-3) [\[SWS\\_Os\\_00068\]](#page-55-4)

[\[SWS\\_Os\\_00195\]](#page-62-0) [\[SWS\\_Os\\_00207\]](#page-61-1) [\[SWS\\_Os\\_00208\]](#page-61-2) [\[SWS\\_Os\\_00795\]](#page-61-3) [\[SWS\\_Os\\_00806\]](#page-132-1) [\[SWS\\_Os\\_00807\]](#page-133-3) [\[SWS\\_Os\\_91010\]](#page-196-1) [\[SWS\\_Os\\_91011\]](#page-197-0) [\[SWS\\_Os\\_91012\]](#page-196-2) [\[SWS\\_Os\\_91013\]](#page-194-1) [\[SWS\\_Os\\_91014\]](#page-195-0) [\[SWS\\_Os\\_91015\]](#page-194-2) [\[SWS\\_Os\\_91016\]](#page-198-1) [\[SWS\\_Os\\_91017\]](#page-199-0)

[\[SWS\\_Os\\_00086\]](#page-61-4) [\[SWS\\_Os\\_00087\]](#page-62-1)

**Requirement Description Satisfied by**

timing events of service calls

timing events of spinlock states

timing events of protection hooks

execute a service offered by a BSW module in different partitions

backward compatible to the API of

statically configurable schedule tables based on time tables as an

mechanism which allows switching between different schedule tables

allow for fault isolation capabilities

monitor stack usage and check for a stack overflow on a per executable

an OS-Application from modifying the memory of other OS-Applications

the ability to synchronize the processing of schedule tables with a

global system time base

tasks and ISRs within an OS-Application to exchange data

OS-Applications to execute shared

5

31 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

the memory sections of an OS-Application against read accesses by all other OS-Applications

pre-compile configuration

methods to map objects

<span id="page-30-13"></span>**[RS\_Arti\_00032]** AUTOSAR shall support recording

<span id="page-30-14"></span>**[RS\_Arti\_00033]** AUTOSAR shall support recording

<span id="page-30-15"></span>**[RS\_Arti\_00034]** AUTOSAR shall support recording

<span id="page-30-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-30-17"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific

<span id="page-30-11"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-30-12"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-30-0"></span>**[SRS\_Os\_00097]** The OS shall provide an API that is

OSEK OS

optional service

<span id="page-30-3"></span>**[SRS\_Os\_00098]** The Operating System shall provide

<span id="page-30-16"></span>**[SRS\_Os\_00099]** The Operating System shall provide a

<span id="page-30-7"></span>**[SRS\_Os\_11000]** The OS may offer support to protect

<span id="page-30-10"></span>**[SRS\_Os\_11001]** The OS shall provide partitions which

<span id="page-30-4"></span>**[SRS\_Os\_11002]** The operating system shall provide

<span id="page-30-5"></span>**[SRS\_Os\_11003]** The operating system shall be able to

object basis

<span id="page-30-6"></span>**[SRS\_Os\_11005]** The operating system shall prevent

<span id="page-30-8"></span>**[SRS\_Os\_11006]** The operating system shall allow

<span id="page-30-9"></span>**[SRS\_Os\_11007]** The operating system shall allow

code

<span id="page-30-2"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

[\[SWS\\_Os\\_00028\]](#page-67-1) [\[SWS\\_Os\\_00033\]](#page-69-1) [\[SWS\\_Os\\_00037\]](#page-69-2) [\[SWS\\_Os\\_00048\]](#page-69-3) [\[SWS\\_Os\\_00064\]](#page-67-2) [\[SWS\\_Os\\_00089\]](#page-67-3) [\[SWS\\_Os\\_00465\]](#page-67-4) [\[SWS\\_Os\\_00469\]](#page-67-5) [\[SWS\\_Os\\_00470\]](#page-68-0) [\[SWS\\_Os\\_00471\]](#page-68-1) [\[SWS\\_Os\\_00472\]](#page-68-2) [\[SWS\\_Os\\_00473\]](#page-67-6) [\[SWS\\_Os\\_00474\]](#page-68-3) [\[SWS\\_Os\\_00863\]](#page-82-1)

[\[SWS\\_Os\\_00051\]](#page-71-1) [\[SWS\\_Os\\_00052\]](#page-73-1) [\[SWS\\_Os\\_00069\]](#page-73-2) [\[SWS\\_Os\\_00070\]](#page-74-0) [\[SWS\\_Os\\_00088\]](#page-73-3) [\[SWS\\_Os\\_00092\]](#page-74-1)

[\[SWS\\_Os\\_00096\]](#page-77-3) [\[SWS\\_Os\\_00245\]](#page-77-4) [\[SWS\\_Os\\_00808\]](#page-133-4) [\[SWS\\_Os\\_00809\]](#page-134-0) [\[SWS\\_Os\\_00810\]](#page-134-1) [\[SWS\\_Os\\_00811\]](#page-134-2) [\[SWS\\_Os\\_00812\]](#page-134-3) [\[SWS\\_Os\\_00813\]](#page-134-4) [\[SWS\\_Os\\_00814\]](#page-134-5) [\[SWS\\_Os\\_91019\]](#page-200-2) [\[SWS\\_Os\\_91020\]](#page-200-3) [\[SWS\\_Os\\_91021\]](#page-201-1)

[\[SWS\\_Os\\_00240\]](#page-129-1) [\[SWS\\_Os\\_00241\]](#page-129-2)

[\[SWS\\_Os\\_00033\]](#page-69-1) [\[SWS\\_Os\\_00037\]](#page-69-2) [\[SWS\\_Os\\_00044\]](#page-63-2) [\[SWS\\_Os\\_00051\]](#page-71-1) [\[SWS\\_Os\\_00056\]](#page-76-1) [\[SWS\\_Os\\_00064\]](#page-67-2) [\[SWS\\_Os\\_00068\]](#page-55-4) [\[SWS\\_Os\\_00070\]](#page-74-0) [\[SWS\\_Os\\_00088\]](#page-73-3) [\[SWS\\_Os\\_00093\]](#page-75-1) [\[SWS\\_Os\\_00210\]](#page-68-4) [\[SWS\\_Os\\_00246\]](#page-131-2)

[\[SWS\\_Os\\_00033\]](#page-69-1) [\[SWS\\_Os\\_00037\]](#page-69-2) [\[SWS\\_Os\\_00106\]](#page-82-2) [\[SWS\\_Os\\_00107\]](#page-82-3) [\[SWS\\_Os\\_00108\]](#page-83-0) [\[SWS\\_Os\\_00109\]](#page-83-1) [\[SWS\\_Os\\_00110\]](#page-83-2) [\[SWS\\_Os\\_00243\]](#page-83-3) [\[SWS\\_Os\\_00244\]](#page-83-4) [\[SWS\\_Os\\_00863\]](#page-82-1)

[\[SWS\\_Os\\_00240\]](#page-129-1) [\[SWS\\_Os\\_00241\]](#page-129-2)

[\[SWS\\_Os\\_00258\]](#page-182-1) [\[SWS\\_Os\\_00447\]](#page-59-1)

[\[SWS\\_Os\\_00836\]](#page-137-1) [\[SWS\\_Os\\_00837\]](#page-137-2)

[\[SWS\\_Os\\_00093\]](#page-75-1)

[\[SWS\\_Os\\_00056\]](#page-76-1)

[\[SWS\\_Os\\_00860\]](#page-84-2)

[\[SWS\\_Os\\_00299\]](#page-37-1)

[\[SWS\\_Os\\_00336\]](#page-392-2)

[\[SWS\\_Os\\_00286\]](#page-179-3)

[\[SWS\\_Os\\_00301\]](#page-37-2)

[\[SWS\\_Os\\_00858\]](#page-136-2)

[\[SWS\\_Os\\_00829\]](#page-136-3)

5

32 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

4

**Requirement Description Satisfied by**

Prevention of Propagation

the corruption of the OS by any call of

an OS-Application modifying OS objects that are not owned by that

OS-Applications attempting to modify control registers directly which are

the occurrence of a protection error at

shall provide an error reaction on OS-, OS-Application and task/

scalability which is configurable by a

shall create the interrupt vector table

interface to tick a software counter

cascade multiple software counters from a single hardware counter.

terminate OS-Application

support all ORTI containers

<span id="page-31-4"></span>**[SRS\_Os\_11008]** Timing Fault Detection and

<span id="page-31-6"></span>**[SRS\_Os\_11009]** The operating system shall prevent

<span id="page-31-7"></span>**[SRS\_Os\_11010]** The operating system shall prevent

<span id="page-31-8"></span>**[SRS\_Os\_11011]** The OS shall protect itself against

<span id="page-31-9"></span>**[SRS\_Os\_11012]** The OS shall provide scalability for its protection features

<span id="page-31-2"></span>**[SRS\_Os\_11013]** The OS shall be capable of notifying

runtime

<span id="page-31-5"></span>**[SRS\_Os\_11014]** In case of a protection error, the OS

ISR-level

generation tool

<span id="page-31-10"></span>**[SRS\_Os\_11016]** The OS implementation shall offer

<span id="page-31-0"></span>**[SRS\_Os\_11018]** The OS shall provide interrupt mask functions

<span id="page-31-15"></span>**[SRS\_Os\_11019]** The AUTOSAR OS generation tool

<span id="page-31-14"></span>**[SRS\_Os\_11020]** The OS shall provide a standard

<span id="page-31-1"></span>**[SRS\_Os\_11021]** The OS shall provide a mechanism to

<span id="page-31-3"></span>**[SRS\_Os\_11022]** The OS shall provide a mechanism to

<span id="page-31-11"></span>**[SRS\_Os\_12001]** The OS shall create an ARTI module description file

<span id="page-31-13"></span>**[SRS\_Os\_12002]** The OS code shall incorporate ARTI hooks

<span id="page-31-12"></span>**[SRS\_Os\_12003]** ARTI module description file shall

a system service

OS-Application

managed by the OS

[\[SWS\\_Os\\_00568\]](#page-86-2) [\[SWS\\_Os\\_00569\]](#page-86-3) [\[SWS\\_Os\\_00579\]](#page-90-0) [\[SWS\\_Os\\_00583\]](#page-91-3) [\[SWS\\_Os\\_00596\]](#page-97-2) [\[SWS\\_Os\\_00600\]](#page-98-3) [\[SWS\\_Os\\_00606\]](#page-99-3) [\[SWS\\_Os\\_00616\]](#page-102-2) [\[SWS\\_Os\\_00627\]](#page-105-2) [\[SWS\\_Os\\_00628\]](#page-105-3) [\[SWS\\_Os\\_00672\]](#page-184-1) [\[SWS\\_Os\\_00673\]](#page-184-2) [\[SWS\\_Os\\_00674\]](#page-185-2) [\[SWS\\_Os\\_00675\]](#page-185-3)

[\[SWS\\_Os\\_00570\]](#page-87-2) [\[SWS\\_Os\\_00571\]](#page-87-3)

[\[SWS\\_Os\\_00570\]](#page-87-2) [\[SWS\\_Os\\_00571\]](#page-87-3) [\[SWS\\_Os\\_00572\]](#page-87-5) [\[SWS\\_Os\\_00573\]](#page-87-4) [\[SWS\\_Os\\_00667\]](#page-116-2) [\[SWS\\_Os\\_00826\]](#page-151-2) [\[SWS\\_Os\\_CONSTR\\_00001\]](#page-151-3) [\[SWS\\_Os\\_CONSTR\\_00002\]](#page-151-4)

[\[SWS\\_Os\\_00572\]](#page-87-5) [\[SWS\\_Os\\_00574\]](#page-89-1) [\[SWS\\_Os\\_00575\]](#page-89-2) [\[SWS\\_Os\\_00576\]](#page-90-1) [\[SWS\\_Os\\_00577\]](#page-90-2) [\[SWS\\_Os\\_00578\]](#page-90-3) [\[SWS\\_Os\\_00579\]](#page-90-0) [\[SWS\\_Os\\_00580\]](#page-90-4) [\[SWS\\_Os\\_00581\]](#page-90-5) [\[SWS\\_Os\\_00582\]](#page-90-6) [\[SWS\\_Os\\_00607\]](#page-99-4) [\[SWS\\_Os\\_00608\]](#page-99-5) [\[SWS\\_Os\\_00609\]](#page-100-2) [\[SWS\\_Os\\_00610\]](#page-100-3) [\[SWS\\_Os\\_00625\]](#page-105-4) [\[SWS\\_Os\\_00668\]](#page-117-3) [\[SWS\\_Os\\_00669\]](#page-117-4) [\[SWS\\_Os\\_00670\]](#page-117-5) [\[SWS\\_Os\\_00676\]](#page-185-4) [\[SWS\\_Os\\_00677\]](#page-186-0) [\[SWS\\_Os\\_00678\]](#page-186-1) [\[SWS\\_Os\\_00679\]](#page-186-2)

[\[SWS\\_Os\\_00586\]](#page-92-1) [\[SWS\\_Os\\_00587\]](#page-92-2) [\[SWS\\_Os\\_00588\]](#page-92-3) [\[SWS\\_Os\\_00616\]](#page-102-2) [\[SWS\\_Os\\_00617\]](#page-102-3) [\[SWS\\_Os\\_00621\]](#page-102-4) [\[SWS\\_Os\\_00713\]](#page-192-1) [\[SWS\\_Os\\_00714\]](#page-192-2) [\[SWS\\_Os\\_00715\]](#page-192-3) [\[SWS\\_Os\\_00716\]](#page-192-4)

[\[SWS\\_Os\\_00567\]](#page-85-2) [\[SWS\\_Os\\_00582\]](#page-90-6)

[\[SWS\\_Os\\_00583\]](#page-91-3) [\[SWS\\_Os\\_00825\]](#page-158-2)

[\[SWS\\_Os\\_00569\]](#page-86-3) [\[SWS\\_Os\\_00589\]](#page-95-2) [\[SWS\\_Os\\_00590\]](#page-96-2) [\[SWS\\_Os\\_00591\]](#page-96-3) [\[SWS\\_Os\\_00592\]](#page-96-4) [\[SWS\\_Os\\_00593\]](#page-96-5) [\[SWS\\_Os\\_00594\]](#page-96-6) [\[SWS\\_Os\\_00595\]](#page-96-7) [\[SWS\\_Os\\_00607\]](#page-99-4) [\[SWS\\_Os\\_00618\]](#page-102-5) [\[SWS\\_Os\\_00619\]](#page-102-6) [\[SWS\\_Os\\_00623\]](#page-103-4) [\[SWS\\_Os\\_00629\]](#page-107-1) [\[SWS\\_Os\\_00630\]](#page-107-2) [\[SWS\\_Os\\_00631\]](#page-107-3) [\[SWS\\_Os\\_00635\]](#page-109-2) [\[SWS\\_Os\\_00636\]](#page-109-3) [\[SWS\\_Os\\_00637\]](#page-110-2) [\[SWS\\_Os\\_00638\]](#page-110-3) [\[SWS\\_Os\\_00639\]](#page-110-4) [\[SWS\\_Os\\_00640\]](#page-110-5) [\[SWS\\_Os\\_00643\]](#page-111-1) [\[SWS\\_Os\\_00645\]](#page-111-2) [\[SWS\\_Os\\_00646\]](#page-111-3) [\[SWS\\_Os\\_00647\]](#page-111-4) [\[SWS\\_Os\\_00663\]](#page-116-3) [\[SWS\\_Os\\_00664\]](#page-116-4) [\[SWS\\_Os\\_00665\]](#page-116-5)

[\[SWS\\_Os\\_00596\]](#page-97-2) [\[SWS\\_Os\\_00598\]](#page-97-3) [\[SWS\\_Os\\_00599\]](#page-97-4) [\[SWS\\_Os\\_00600\]](#page-98-3) [\[SWS\\_Os\\_00816\]](#page-97-5) [\[SWS\\_Os\\_00818\]](#page-202-1) [\[SWS\\_Os\\_00819\]](#page-203-1) [\[SWS\\_Os\\_91022\]](#page-202-2)

[\[SWS\\_Os\\_00602\]](#page-98-4) [\[SWS\\_Os\\_00604\]](#page-98-5) [\[SWS\\_Os\\_00605\]](#page-98-6) [\[SWS\\_Os\\_00817\]](#page-98-7)

[\[SWS\\_Os\\_91023\]](#page-203-2)

5

33 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[\[SWS\\_Os\\_00573\]](#page-87-4)

[\[SWS\\_Os\\_00681\]](#page-186-3)

4

**Requirement Description Satisfied by**

multiple closely coupled CPU Cores

the same degree of predictability as

TASKS and OsISRs shall be assigned statically to cores

shall be synchronized

triggered by any core

configurable offline

configuration across multiple cores

operating system manages shall be

identical to single core systems

mechanism to activate tasks on

<span id="page-32-1"></span>**[SRS\_Os\_80001]** The OS shall be able to manage

<span id="page-32-3"></span>**[SRS\_Os\_80003]** The multi core extension shall provide

<span id="page-32-4"></span>**[SRS\_Os\_80005]** OsApplications and as a result

<span id="page-32-5"></span>**[SRS\_Os\_80006]** Initialization/Start-up of the system

<span id="page-32-7"></span>**[SRS\_Os\_80007]** Shutdown procedure shall be

<span id="page-32-0"></span>**[SRS\_Os\_80008]** It shall be a common OS

<span id="page-32-6"></span>**[SRS\_Os\_80011]** The number of cores that the

<span id="page-32-2"></span>**[SRS\_Os\_80013]** The behaviour of services shall be

<span id="page-32-8"></span>**[SRS\_Os\_80015]** The MC extensions shall provide a

<span id="page-32-9"></span>**[SRS\_Os\_80016]** Event mechanism shall work across cores

different cores

the single core

[\[SWS\\_Os\\_00632\]](#page-109-4) [\[SWS\\_Os\\_00633\]](#page-109-5) [\[SWS\\_Os\\_00634\]](#page-109-6) [\[SWS\\_Os\\_00641\]](#page-110-6) [\[SWS\\_Os\\_00642\]](#page-110-7) [\[SWS\\_Os\\_00644\]](#page-111-5) [\[SWS\\_Os\\_00648\]](#page-113-1) [\[SWS\\_Os\\_00649\]](#page-113-2) [\[SWS\\_Os\\_00650\]](#page-113-3) [\[SWS\\_Os\\_00652\]](#page-114-0) [\[SWS\\_Os\\_00653\]](#page-114-1) [\[SWS\\_Os\\_00654\]](#page-114-2) [\[SWS\\_Os\\_00655\]](#page-114-3) [\[SWS\\_Os\\_00656\]](#page-114-4) [\[SWS\\_Os\\_00657\]](#page-114-5) [\[SWS\\_Os\\_00658\]](#page-114-6) [\[SWS\\_Os\\_00659\]](#page-115-1) [\[SWS\\_Os\\_00660\]](#page-115-2)

[\[SWS\\_Os\\_00611\]](#page-100-4) [\[SWS\\_Os\\_00671\]](#page-118-0) [\[SWS\\_Os\\_00718\]](#page-207-1) [\[SWS\\_Os\\_00719\]](#page-208-0) [\[SWS\\_Os\\_00720\]](#page-208-1) [\[SWS\\_Os\\_00721\]](#page-209-0) [\[SWS\\_Os\\_00722\]](#page-209-1) [\[SWS\\_Os\\_00723\]](#page-209-2) [\[SWS\\_Os\\_00724\]](#page-210-1) [\[SWS\\_Os\\_00725\]](#page-210-2) [\[SWS\\_Os\\_00726\]](#page-210-3) [\[SWS\\_Os\\_00727\]](#page-210-4) [\[SWS\\_Os\\_00728\]](#page-211-0) [\[SWS\\_Os\\_00729\]](#page-212-0) [\[SWS\\_Os\\_00730\]](#page-213-0) [\[SWS\\_Os\\_00731\]](#page-213-1) [\[SWS\\_Os\\_00732\]](#page-213-2) [\[SWS\\_Os\\_00733\]](#page-213-3) [\[SWS\\_Os\\_00734\]](#page-213-4) [\[SWS\\_Os\\_00735\]](#page-213-5) [\[SWS\\_Os\\_00736\]](#page-214-1) [\[SWS\\_Os\\_00737\]](#page-214-2) [\[SWS\\_Os\\_00738\]](#page-214-3) [\[SWS\\_Os\\_00739\]](#page-216-0) [\[SWS\\_Os\\_00740\]](#page-216-1) [\[SWS\\_Os\\_00741\]](#page-216-2) [\[SWS\\_Os\\_00742\]](#page-216-3) [\[SWS\\_Os\\_00743\]](#page-217-1) [\[SWS\\_Os\\_00744\]](#page-217-2) [\[SWS\\_Os\\_00745\]](#page-217-3) [\[SWS\\_Os\\_00746\]](#page-218-0) [\[SWS\\_Os\\_00747\]](#page-219-0) [\[SWS\\_Os\\_00748\]](#page-220-0) [\[SWS\\_Os\\_00749\]](#page-220-1) [\[SWS\\_Os\\_00750\]](#page-220-2) [\[SWS\\_Os\\_00751\]](#page-220-3) [\[SWS\\_Os\\_00752\]](#page-220-4) [\[SWS\\_Os\\_00753\]](#page-220-5) [\[SWS\\_Os\\_00754\]](#page-221-2) [\[SWS\\_Os\\_00755\]](#page-221-3) [\[SWS\\_Os\\_00756\]](#page-221-4) [\[SWS\\_Os\\_00757\]](#page-222-3) [\[SWS\\_Os\\_00758\]](#page-222-4) [\[SWS\\_Os\\_00759\]](#page-222-5) [\[SWS\\_Os\\_00760\]](#page-223-2) [\[SWS\\_Os\\_00761\]](#page-223-3) [\[SWS\\_Os\\_00803\]](#page-217-4) [\[SWS\\_Os\\_00805\]](#page-206-2) [\[SWS\\_Os\\_00827\]](#page-205-2) [\[SWS\\_Os\\_00828\]](#page-205-3) [\[SWS\\_Os\\_00830\]](#page-100-5) [\[SWS\\_Os\\_00831\]](#page-119-0) [\[SWS\\_Os\\_00832\]](#page-119-1) [\[SWS\\_Os\\_00833\]](#page-119-2) [\[SWS\\_Os\\_00834\]](#page-119-3) [\[SWS\\_Os\\_00835\]](#page-119-4)

[\[SWS\\_Os\\_00612\]](#page-100-6) [\[SWS\\_Os\\_00613\]](#page-101-3) [\[SWS\\_Os\\_00614\]](#page-101-4) [\[SWS\\_Os\\_00615\]](#page-101-5) [\[SWS\\_Os\\_00620\]](#page-102-7) [\[SWS\\_Os\\_00622\]](#page-103-5) [\[SWS\\_Os\\_00624\]](#page-104-2) [\[SWS\\_Os\\_00648\]](#page-113-1) [\[SWS\\_Os\\_00649\]](#page-113-2) [\[SWS\\_Os\\_00650\]](#page-113-3) [\[SWS\\_Os\\_00651\]](#page-114-7) [\[SWS\\_Os\\_00652\]](#page-114-0) [\[SWS\\_Os\\_00653\]](#page-114-1) [\[SWS\\_Os\\_00654\]](#page-114-2) [\[SWS\\_Os\\_00655\]](#page-114-3) [\[SWS\\_Os\\_00656\]](#page-114-4) [\[SWS\\_Os\\_00657\]](#page-114-5) [\[SWS\\_Os\\_00658\]](#page-114-6) [\[SWS\\_Os\\_00659\]](#page-115-1) [\[SWS\\_Os\\_00660\]](#page-115-2) [\[SWS\\_Os\\_00661\]](#page-115-3) [\[SWS\\_Os\\_00662\]](#page-116-6) [\[SWS\\_Os\\_00666\]](#page-116-7) [\[SWS\\_Os\\_00686\]](#page-187-1) [\[SWS\\_Os\\_00687\]](#page-187-2) [\[SWS\\_Os\\_00688\]](#page-187-3) [\[SWS\\_Os\\_00689\]](#page-187-4) [\[SWS\\_Os\\_00690\]](#page-188-1) [\[SWS\\_Os\\_00691\]](#page-188-2) [\[SWS\\_Os\\_00692\]](#page-188-3) [\[SWS\\_Os\\_00693\]](#page-188-4) [\[SWS\\_Os\\_00694\]](#page-188-5) [\[SWS\\_Os\\_00695\]](#page-188-6) [\[SWS\\_Os\\_00696\]](#page-189-0) [\[SWS\\_Os\\_00697\]](#page-189-1) [\[SWS\\_Os\\_00698\]](#page-189-2) [\[SWS\\_Os\\_00699\]](#page-189-3) [\[SWS\\_Os\\_00700\]](#page-189-4) [\[SWS\\_Os\\_00701\]](#page-190-1) [\[SWS\\_Os\\_00703\]](#page-190-2) [\[SWS\\_Os\\_00704\]](#page-190-3) [\[SWS\\_Os\\_00705\]](#page-191-0) [\[SWS\\_Os\\_00706\]](#page-191-1) [\[SWS\\_Os\\_00707\]](#page-191-2)

5

[\[SWS\\_Os\\_00661\]](#page-115-3)

4

**Requirement Description Satisfied by**

more than one core shall be provided

<span id="page-33-2"></span>**[SRS\_Os\_80018]** A method to synchronize tasks on

<span id="page-33-0"></span>**[SRS\_Os\_80020]** A data exchange mechanism shall be provided

<span id="page-33-1"></span>**[SRS\_Os\_80021]** The MC extension of the AUTOSAR

environment shall support a mutual exclusion mechanism between cores that shall not cause deadlocks

5

34 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

4

[\[SWS\\_Os\\_00708\]](#page-191-3) [\[SWS\\_Os\\_00709\]](#page-191-4) [\[SWS\\_Os\\_00710\]](#page-191-5) [\[SWS\\_Os\\_00711\]](#page-191-6) [\[SWS\\_Os\\_00712\]](#page-192-5) [\[SWS\\_Os\\_00792\]](#page-159-3)

[\[SWS\\_Os\\_00770\]](#page-193-2) [\[SWS\\_Os\\_00771\]](#page-193-3)

[\[SWS\\_Os\\_00801\]](#page-104-3)

[\[SWS\\_Os\\_00769\]](#page-193-1)

[\[SWS\\_Os\\_00802\]](#page-193-4)

4

**Table 6.1: Requirements Tracing**

35 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Requirement Description Satisfied by**

scheduled on a specific core, the OS shall execute a user selectable

which can be selected at runtime, in case no task is going to be scheduled

<span id="page-34-0"></span>**[SRS\_Os\_80022]** In case no task is going to be

operation

on a specific core

<span id="page-34-1"></span>**[SRS\_Os\_80023]** The OS shall execute an operation

<span id="page-35-0"></span>**7 Functional specification**

The OSEK/VDX Operating System [\[2\]](#page-21-4) is widely used in the automotive industry and has been proven in use in all classes of ECUs found in modern vehicles. The concepts that OSEK OS has introduced are widely understood and the automotive industry has

OSEK OS is an event-triggered operating system. This provides high flexibility in the design and maintenance of AUTOSAR based systems. Event triggering gives freedom for the selection of the events to drive scheduling at runtime, for example angular

For these reasons the core functionality of the AUTOSAR OS shall be based upon the OSEK OS. In particular OSEK OS provides the following features to support concepts

many years of collective experience in engineering OSEK OS based systems.

rotation, local time source, global time source, error occurrence etc.

<span id="page-35-2"></span>**7.1.1 Background & Rationale**

• fixed priority-based scheduling

• facilities for handling interrupts

specification [\[2\]](#page-21-4) for details.

<span id="page-35-3"></span>**7.1.2 Requirements**

the OSEK OS API [\[2\]](#page-21-4).c

<span id="page-35-4"></span>**[SWS\_Os\_00001]**

• only interrupts with higher priority than Tasks

• some protection against incorrect use of OS services

• a startup interface through [StartOS](#page-21-10) and the [StartupHook](#page-21-11)

existing OSEK OS features or extend existing OSEK OS features.

*Upstream requirements:* [SRS\\_Os\\_00097,](#page-30-0) [SRS\\_BSW\\_00336,](#page-30-1) [SRS\\_BSW\\_00345](#page-30-2)

• a shutdown interface through [ShutdownOS](#page-21-12) and the [ShutdownHook](#page-21-13)

OSEK OS provides many features in addition to these. Readers should consult the

Basing AUTOSAR OS on OSEK OS means that legacy applications will be backward compatible - i.e. applications written for OSEK OS will run on AUTOSAR OS. However, some of the features introduced by AUTOSAR OS require restrictions on the use of

dThe Operating System module shall provide an API that is backward compatible with

36 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-35-1"></span>**7.1 Core OS**

in AUTOSAR:

<span id="page-36-0"></span>**7.1.2.1 Restrictions on OSEK OS**

in Scalability Class 1.c

AUTOSAR ECUs.

internal communication.

SAGESONLY is undefined.

specific aspects:

It is too inefficient to achieve timing and memory protection for alarm callbacks. They

<span id="page-36-2"></span>**[SWS\_Os\_00242]** dThe Operating System module shall only allow Alarm Callbacks

OSEK OS is required to provide functionality to handle inter-task (internal) communication according to the OSEK COM specification when internal communication only is required in the system. In AUTOSAR, internal communication is provided by the AUTOSAR RTE or by AUTOSAR COM at least one of which will be present for all

AUTOSAR OS, when used in an AUTOSAR system, therefore does not need to support

An OSEK OS must implement internal communication if the symbol LOCALMES-SAGESONLY is defined. AUTOSAR OS can deprecate the need to implement OSEK COM functionality and maintain compatibility with OSEK suite of specifications by ensuring that AUTOSAR OS always exists in an environment where LOCALMES-

OSEK OS has one special Resource called RES\_SCHEDULER. This Resource has 2

1. It is always present in the system, even if it is not configured. This means that the

2. It has always the highest Task priority. This means a Task which allocates this

Since special cases are always hard to handle (e.g. in this case with respect to timing protection) AUTOSAR OS handles RES\_SCHEDULER as any other Resource. This

Note that on multi-core systems the scheduling happens per core. Chapter [7.9.21](#page-104-1)

In OSEK OS users must declare Operating System objects with specific macros (e.g. DeclareTask(), . . . ) An AUTOSAR OS implementation shall not depend on such declarations and shall (for backwards compatibility) supply macros without functionality.

There are a number of cases where the behaviour of OSEK OS is undefined. These cases represent a barrier to portability. AUTOSAR OS tightens the OSEK OS specifi-

37 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

contains more information regarding handling of Resources in such systems.

RES\_SCHEDULER is always known by the OS.

Resource cannot be preempted by other Tasks.

means that the RES\_SCHEDULER is not automatically created.

<span id="page-36-1"></span>**7.1.2.2 Undefined Behaviour in OSEK OS**

cation by defining the required behaviour.

are therefore not allowed in specific scalability classes ([\[SWS\\_Os\\_00242\]](#page-36-2))

**[SWS\_Os\_00304]** dIf in a call to [SetRelAlarm](#page-21-14) the parameter "increment" is set to

**[SWS\_Os\_00424]** dThe first call to [StartOS](#page-21-10) (for starting the Operating System) shall

**[SWS\_Os\_00425]** dIf [ShutdownOS](#page-21-12) is called and [ShutdownHook](#page-21-13) returns then the Op-

dThe Operating System module shall provide the services [DisableAllInter](#page-21-15)[rupts](#page-21-15), [EnableAllInterrupts](#page-21-16), [SuspendAllInterrupts](#page-21-17), [ResumeAllInter-](#page-21-18)

It is assumed that the static variables of the functions mentioned in [\[SWS\\_Os\\_00299\]](#page-37-1)

dThe Operating System module shall provide the ability to increment a software

The Operating System module provides API service [IncrementCounter](#page-179-1) (see

<span id="page-37-3"></span>**[SWS\_Os\_00476]** dThe Operating System module shall allow to automatically start

[\[SWS\\_Os\\_00476\]](#page-37-3) is an extension to OSEK OS which allows this only for relative

<span id="page-37-4"></span>**[SWS\_Os\_00566]** dThe Operating System API shall check in extended mode all pointer arguments for a NULL\_PTR and return E\_OS\_ILLEGAL\_ADDRESS in this case unless NULL\_PTR is explicitly allowed as a valid pointer address value in the API pa-

38 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

preconfigured absolute alarms during the start of the Operating System.c

[rupts](#page-21-18) prior to calling [StartOS](#page-21-10) and after calling [ShutdownOS](#page-21-12).c

zero, the service shall return E\_OS\_VALUE in standard and extended status .c

erating System module shall disable all interrupts and enter an endless loop.c

not return.c

<span id="page-37-1"></span>**[SWS\_Os\_00299]**

are initialized.

alarms.

rameter specification.c

<span id="page-37-2"></span>**[SWS\_Os\_00301]**

<span id="page-37-0"></span>**7.1.2.3 Extensions to OSEK OS**

*Upstream requirements:* [SRS\\_Os\\_11018](#page-31-0)

*Upstream requirements:* [SRS\\_Os\\_11021](#page-31-1)

Counter as an alternative action on alarm expiry.c

[\[SWS\\_Os\\_00399\]](#page-179-2)) to increment a software Counter.

<span id="page-38-0"></span>**7.2 Software Free Running Timer**

ments.

by the GPT driver.c

drives Counter).

previously read tick value.

<span id="page-38-1"></span>**7.3 ScheduleTables**

interrupts are disabled.

<span id="page-38-2"></span>**7.3.1 Background & Rationale**

Due to the fact that the number of timers is often very limited, some functionality and configuration is added to extend the reuse of timers. E.g. this allows timer measure-

**[SWS\_Os\_00374]** dThe Operating System module shall handle all the initialization and configuration of timers used directly by the Operating System module and not handled

The Operating System module provides API service [GetCounterValue](#page-180-1) (see [\[SWS\\_Os\\_00383\]](#page-180-2)) to read the current count value of a Counter (returning either the hardware timer ticks if Counter is driven by hardware or the software ticks when user

The Operating System module provides API service [GetElapsedValue](#page-181-1) (see [\[SWS\\_Os\\_00392\]](#page-181-2)) to get the number of ticks between the current tick value and a

<span id="page-38-3"></span>**[SWS\_Os\_00384]** dThe Operating System module shall adjust the read out values of hardware timers (which drive counters) in such that the lowest value is zero and consecutive reads return an increasing count value until the timer wraps at its modulus.c

It is possible to implement a statically defined Task activation mechanism using an OSEK Counter and a series of auto started alarms. In the simple case, this can be achieved by specifying that the Alarms are not modified once started. Run-time modifications can only be made if relative synchronization between alarms can be guaranteed. This typically means modifying the alarms while associated Counter tick

ScheduleTables address the synchronization issue by providing an encapsulation of

Each ScheduleTable has a duration in ticks. The duration is measured from zero

39 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• one or more actions that must occur when it is processed where an action is the

a statically defined set of expiry points. Each expiry point defines:

• An offset in ticks from the start of the ScheduleTable

activation of a Task or the setting of an event.

and defines the modulus of the ScheduleTable.

At runtime, the Operating System module will iterate over the ScheduleTable, processing each expiry point in turn. The iteration is driven by an OSEK Counter. It therefore follows that the properties of the Counter have an impact on what is possi-

**Figure 7.1: Anatomy of a ScheduleTable**

**[SWS\_Os\_00402]** dAn expiry point shall contain a (possibly empty) set of Tasks to

**[SWS\_Os\_00403]** dAn expiry point shall contain a (possibly empty) set of Events to

**[SWS\_Os\_00404]** dAn expiry point shall contain an offset in ticks from the start of the

There is no use case for an empty expiry point, so each one must define at least one

40 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**[SWS\_Os\_00401]** dA ScheduleTable shall have at least one expiry point.c

ble to configure on the ScheduleTable.

<span id="page-39-1"></span>**7.3.2.1 Structure of a ScheduleTable**

<span id="page-39-0"></span>**7.3.2 Requirements**

activate.c

ScheduleTable.c

<span id="page-39-2"></span>**7.3.2.2 Constraints on Expiry Points**

set.c

action.

**[SWS\_Os\_00407]** dAn expiry point shall activate at least one Task OR set at least

The OS needs to know the order in which expiry points are processed. It is therefore necessary to ensure that the expiry points on a ScheduleTable can be totally ordered. This is guaranteed by forcing each expiry point on a ScheduleTable to have

**[SWS\_Os\_00442]** dEach expiry point on a given ScheduleTable shall have a unique

Iteration over expiry points on a ScheduleTable is driven by an OSEK Counter. The characteristics of the Counter - [OsCounterMinCycle](#page-262-0) and [OsCounterMaxAl-](#page-261-0)

**[SWS\_Os\_00443]** dThe Initial Offset shall be zero OR in the range [OsCounterMin-](#page-262-0)

Similarly, constraints apply to the delays between of adjacent expiry points and the

**[SWS\_Os\_00408]** dThe delay between adjacent expiry points shall be in the range [Os-](#page-262-0)[CounterMinCycle](#page-262-0) .. [OsCounterMaxAllowedValue](#page-261-0) of the underlying Counter.c

dThe Operating System module shall process each expiry point on a ScheduleTable from the Initial Expiry Point to the Final Expiry Point in order of increasing offset.c

dThe Operating System module shall permit multiple ScheduleTables to be pro-

**[SWS\_Os\_00409]** dA ScheduleTable of the Operating System module shall be

41 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[Cycle](#page-262-0) .. [OsCounterMaxAllowedValue](#page-261-0) of the underlying Counter.c

[lowedValue](#page-261-0) - place constraints on expiry point offsets.

delay to the logical end of the ScheduleTable.

<span id="page-40-0"></span>**7.3.2.3 Processing ScheduleTables**

*Upstream requirements:* [SRS\\_Os\\_00098](#page-30-3)

*Upstream requirements:* [SRS\\_Os\\_00098](#page-30-3)

driven by exactly one Counter.c

<span id="page-40-1"></span>**[SWS\_Os\_00002]**

<span id="page-40-2"></span>**[SWS\_Os\_00007]**

cessed concurrently.c

one event.c

a unique offset.

offset.c

**[SWS\_Os\_00410]** dThe Operating System module shall be able to process at least

**[SWS\_Os\_00411]** dThe Operating System module shall make use of ticks so that one

It is possible to activate a Task and set (one or more unique) Events for the same Task at the same expiry point. The ordering of Task activations and event settings performed from the expiry point could lead to different implementations exhibiting different behaviour (for example, activating a suspended Task and then setting and event on the Task would succeed but if the ordering was reversed then the event setting would fail). To prevent such non-determinism, it is necessary to enforce a strict ordering of

**[SWS\_Os\_00412]** dIf an expiry point contains actions to activate a Task and to set one or several Event(s) of the same Task, then the Operating System module shall process this Task activation before the related Event(s) are set. No further assumptions

A ScheduleTable always has a defined state and the following figure illustrates the different states (for a non-synchronized ScheduleTable) and the transitions between

**Figure 7.2: States of a ScheduleTable**

If a ScheduleTable is not active - this means that is not processed by the Operating System - the state is SCHEDULETABLE\_STOPPED. After starting a ScheduleTables enters the SCHEDULETABLE\_RUNNING state where the OS processes the expiry

42 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tick on the Counter corresponds to one tick on the ScheduleTable.c

about the order for the processing of expiry points can be made.c

one ScheduleTable per Counter at any given time.c

actions on the expiry point.

them.

points. If the service to switch a ScheduleTable is called a ScheduleTable enters the SCHEDULETABLE\_NEXT state and waits until the "current" ScheduleTable ends.

A ScheduleTable may or may not repeat after the final expiry point is processed.

1. single-shot - the ScheduleTable processes each expiry point in sequence and then stops at the end. This is useful for triggering a phased sequence of actions

2. repeating - the ScheduleTable processes each expiry point in turn, after processing the final expiry point, it loops back to the initial expire point. This is useful for building applications that perform repeated processing or system which need

A repeating ScheduleTable means that each expiry point is repeated at a period

**[SWS\_Os\_00413]** dThe ScheduleTable shall be configurable as either single-shot

**[SWS\_Os\_00009]** dIf the ScheduleTable is single-shot, the Operating System module shall stop the processing of the ScheduleTable Final Delay ticks after the Final

**[SWS\_Os\_00427]** dIf the ScheduleTable is single-shot, the Operating System module shall allow a Final Delay between 0 .. [OsCounterMaxAllowedValue](#page-261-0) of the un-

**[SWS\_Os\_00444]** dFor periodic ScheduleTables the value of Final Delay shall be in the range [OsCounterMinCycle](#page-262-0) .. [OsCounterMaxAllowedValue](#page-261-0) of the underlying

**[SWS\_Os\_00194]** dAfter processing the Final Expiry Point, and if the ScheduleTable is repeating, the Operating System shall process the next Initial Expiry Point, after

43 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-42-0"></span>**7.3.2.4 Repeated ScheduleTable Processing**

to synchronize processing to a driver source.

Final Delay plus Initial Offset ticks have elapsed.c

This allows two types of behaviour:

in response to some trigger

equal to the ScheduleTable duration.

or repeating.c

Expiry Point is processed.c

derlying Counter.c

Counter.c

<span id="page-43-0"></span>**7.3.2.5 Controlling ScheduleTable Processing**

the value of the underlying Counter equals Start + InitialOffset).

Table.

65535).

The application is responsible for starting and stopping the processing of a Schedule

The Operating System module provides the service [StartScheduleTableAbs](#page-170-1) (see [\[SWS\\_Os\\_00358\]](#page-170-2)) to start the processing of a ScheduleTable at an absolute value "Start" on the underlying Counter. (The Initial Expiry Point has to be processed when

The Operating System module provides the service [StartScheduleTableRel](#page-169-1) (see [\[SWS\\_Os\\_00347\]](#page-169-2)) to start the processing of a ScheduleTable at "Offset" relative to the "Now" value on the underlying Counter (The Initial Expiry Point shall be processed

The figure below illustrates the two different methods for a ScheduleTable driven by a Counter with a modulus of 65536 (i.e. an [OsCounterMaxAllowedValue](#page-261-0) =

44 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

when the value of the underlying Counter equals Now + Offset + InitialOffset).

**Figure 7.3: Starting a ScheduleTable at an Absolute and a Relative Count**

The Operating System module provides the service [StopScheduleTable](#page-171-1) (see [\[SWS\\_Os\\_00006\]](#page-171-2)) to cancel the processing of a ScheduleTable immediately at any

**[SWS\_Os\_00428]** dIf ScheduleTable processing has been cancelled before reaching the Final Expiry Point and is subsequently restarted then [\[SWS\\_Os\\_00358\]](#page-170-2)/ [\[SWS\\_Os\\_00347\]](#page-169-2) means that the re-start occurs from the start of the ScheduleTa-

The Operating System module provides the service [NextScheduleTable](#page-172-2) (see [\[SWS\\_Os\\_00191\]](#page-172-1)) to switch the processing from one ScheduleTable to another

45 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

point while the ScheduleTable is running.

ble.c

ScheduleTable.

**[SWS\_Os\_00414]** dWhen a ScheduleTable switch is requested, the OS shall continue to process expiry points on the current ScheduleTable. After the Final Expiry Point there will be a delay equivalent to Final Delay ticks before processing the switched-to ScheduleTable. The initial expiry point will be processed after initial

The Operating System module provides the service [GetScheduleTableStatus](#page-177-2) (see

ScheduleTables can be configured (see chapter 10) to start automatically during start of the Operating System module (like Tasks and Alarms in OSEK OS). OSEK OS defines a specific order: Autostart of Tasks is performed before autostart of alarms.

**[SWS\_Os\_00510]** dThe Operating System module shall perform the autostart of

The absolute time at which the Initial Expiry Point on a ScheduleTable is processed is under user control. However, if the ScheduleTable repeats then it is not guaranteed that the absolute count value at which the initial expiry point was first processed is the same count value at which it is subsequently processed. This is because the

In many cases it may be important that ScheduleTable expiry points are processed at specific absolute values of the underlying Counter. This is called synchronization.

• Synchronization of expiry points to degrees of angular rotation for motor manage-

• Synchronizing the computation to a global (network) time base. Note that in AUTOSAR, the Operating System does not provide a global (network) time

2. other AUTOSAR modules, most notably FlexRay, provide this independently

46 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

duration of the ScheduleTable need not be equal to the Counter modulus.

1. a global time may not be needed in many cases

ScheduleTables during startup after the autostart of Tasks and Alarms.c

[\[SWS\\_Os\\_00227\]](#page-177-1)) to query the state of a ScheduleTable.

AUTOSAR OS extends this with ScheduleTables.

<span id="page-45-0"></span>**7.4 ScheduleTable Synchronization**

<span id="page-45-1"></span>**7.4.1 Background & Rationale**

Typical use-cases include:

source because

to the Operating System

ment

offset.c

3. if the Operating System is required to synchronize to multiple global (network) time sources (for example when building a gateway between two timetriggered networks) the Operating System cannot be the source of a unique

• implicit synchronization - the Counter driving the ScheduleTable is the Counter with which synchronization is required. This is typically how synchronization with time-triggered networking technologies (e.g. FlexRay, TTP) is achieved - the underlying hardware manages network time synchronization and simply presents time as an output/compare timer interface to the Operating System. The following figure shows the possible states for ScheduleTables with

**Figure 7.4: States of an implicit synchronized ScheduleTable**

47 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• explicit synchronization - the ScheduleTable is driven by an Operating System Counter which is not the Counter with which synchronization is required. The Operating System provides additional functionality to keep ScheduleTable processing driven by the Operating System Counter synchronized with the synchronization Counter. This is typically how synchronization with periodically broadcast global times works. The next figure shows the states of such Sched-

AUTOSAR OS provides support for synchronization in two ways:

global time.

implicit synchronization.

uleTables.

**Figure 7.5: States of an explicit synchronized ScheduleTable (not all conditions for**

dThe Operating System module shall provide the ability to synchronize the processing

The Operating System module does not need to provide any additional support for implicit synchronization of ScheduleTables. However, it is necessary to constrain configuration and runtime control of the ScheduleTable so that ticks on the configured ScheduleTable can be aligned with ticks on the Counter. This requires the range of the ScheduleTable to be identical to the range of the Counter (the equality of tick resolution of each is guaranteed by the requirements on the ScheduleTable /

48 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**transitions are shown in the picture)**

*Upstream requirements:* [SRS\\_Os\\_11002](#page-30-4)

<span id="page-47-1"></span>**7.4.2.1 Implicit Synchronization**

of ScheduleTable to known Counter values.c

<span id="page-47-0"></span>**7.4.2 Requirements**

<span id="page-47-2"></span>**[SWS\_Os\_00013]**

Counter interaction):

**[SWS\_Os\_00429]** dA ScheduleTable of the Operating System module that is implicitly synchronized shall have a Duration equal to [OsCounterMaxAllowedValue](#page-261-0) +

To synchronize the processing of the ScheduleTable it must be started at a known counter value. The implication of this is that a ScheduleTable requiring implicit synchronization must only be started at an absolute counter value and cannot be started

**[SWS\_Os\_00430]** dThe Operating System module shall prevent a ScheduleTable

When the ScheduleTable is started at an absolute counter value each expiry point will be processed when the counter equals the value specified in the service call plus expiry point's offset. The common use-case is to ensure that the offsets specified in the ScheduleTable configuration correspond to absolute values of the underlying Counter. This is achieved trivially using [StartScheduleTableAbs](#page-170-1)(Tbl,0) as shown

**Figure 7.6: Example for implicit synchronized ScheduleTable**

An explicitly synchronized ScheduleTable requires additional support from the Operating System module. The ScheduleTable is driven by an Operating System module's Counter as normal (termed the "drive Counter") but processing needs to be synchronized with a different Counter (termed the "synchronization Counter") which

The following constraints must be enforced between the ScheduleTable, the Oper-

49 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

that is implicitly synchronized from being started at a relative count value.c

1 of its associated OSEK OS Counter.c

at a relative count value.

<span id="page-48-0"></span>**7.4.2.2 Explicit Synchronization**

Constraint1:

is not an Operating System module's Counter object.

ating System module's Counter and the synchronization Counter:

below.

**[SWS\_Os\_00431]** dA ScheduleTable that is explicitly synchronized shall have a du-

**[SWS\_Os\_00462]** dA ScheduleTable that is explicitly synchronized shall have a du-

**[SWS\_Os\_00463]** dThe synchronization Counter shall have the same resolution as the drive Counter associated with the ScheduleTable. This means that a tick on the ScheduleTable has the same duration as a tick on the synchronization Counter.c

Note that it is in the responsibility of the Operating System module user to verify that

The function of explicit synchronization is for the Operating System module to keep processing each expiry point at absolute value of the synchronization Counter equal to the expiry point's offset. This means that explicit synchronization always assumes that the notional zero of the ScheduleTable has to be synchronized with absolute

To achieve this, the Operating System module must be told the value of the synchronization Counter by the user. As the modulus of the synchronization Counter and the ScheduleTable are identical, the Operating System module can use this information to calculate drift. The Operating System module then automatically adjusts the delay between specially configured expiry points, retarding them or advancing them as

There are two options for starting an explicitly synchronized ScheduleTable:

1. Asynchronous start: Start the ScheduleTable at an arbitrary value of the syn-

2. Synchronous start: Start the ScheduleTable at absolute value zero of the synchronization Counter only after a synchronization count has been provided. This

Asynchronous start is provided by the existing absolute and relative ScheduleTable start services. Both of these services set the point at which the initial expiry point is processed with respect to the driver Counter not the synchronization Counter. This

50 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ration no greater than modulus of the drive Counter.c

Constraints 2 and 3 are satisfied by their system.

value zero on the synchronization Counter.

appropriate, to ensure that synchronization is maintained.

may mean waiting for first synchronization indefinitely.

ration equal to the modulus of the synchronization Counter.c

Constraint2:

Constraint3:

**7.4.2.2.1 Startup**

chronization Counter.

allows the ScheduleTable to start running before the value of the synchronization

Synchronous start requires an additional service that starts the ScheduleTable only after the Operating System module is told the value of the synchronization Counter.

The Operating System module provides the service [StartScheduleTableSyn](#page-174-2)[chron](#page-174-2) (see [\[SWS\\_Os\\_00201\]](#page-174-1)) to start an explicitly synchronized ScheduleTable synchronously. The Initial Expiry Point will be processed after (Duration - Value) + Initial Offset ticks of the driver Counter have elapsed where Value is the absolute value

**[SWS\_Os\_00435]** dIf an explicitly synchronized ScheduleTable was started synchronously, then the Operating System module shall guarantee that it has state "wait-

The Operating System module must be told the value of the synchronization Counter. Since the ScheduleTable duration is equal to the modulus of the synchronization Counter, the Operating System module can use this to determine the drift between the current count value on the ScheduleTable time and the synchronization count

The Operating System module provides the service [SyncScheduleTable](#page-175-1) (see [\[SWS\\_Os\\_00199\]](#page-175-2)) to provide the ScheduleTable with a synchronization count and

A ScheduleTable defaults to denying adjustment at all expiry points. Adjustment is allowed only when explicitly configured. The range of adjustment that the Operating System module can make at an adjustable expiry point is controlled by specifying:

• [OsScheduleTableMaxShorten](#page-295-1) : the maximum value that can be subtracted

• [OsScheduleTableMaxLengthen](#page-295-2): the maximum value that can be added to the

The following figure illustrates the behaviour depending on [OsScheduleTable-](#page-295-1)

51 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

and decide whether (or not) any action to achieve synchronization is required.

of the synchronization Counter provided to the ScheduleTable.

**7.4.2.2.2 Providing a Synchronization Count**

**7.4.2.2.3 Specifying Synchronization Bounds**

[MaxShorten](#page-295-1) and [OsScheduleTableMaxLengthen](#page-295-2):

ing" when the call of service [StartScheduleTableSynchron](#page-174-2) returns.c

Counter is known.

start synchronization.

from the expiry offset

expiry point offset

**Figure 7.7: Adjustment of Expiry Points**

**[SWS\_Os\_00415]** dAn expiry point shall permit the configuration of an [OsSched](#page-295-1)[uleTableMaxShorten](#page-295-1) that defines the maximum number of ticks that can be sub-

52 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tracted from expiry point offset.c

**[SWS\_Os\_00416]** dAn expiry point shall permit the configuration of an [OsSched](#page-295-2)[uleTableMaxLengthen](#page-295-2) that defines the maximum number of ticks that can be added

When performing synchronization it is important that the expiry points on the ScheduleTable are processed according to the total ordering defined by their offsets. This means that the range of permitted values for [OsScheduleTableMaxShorten](#page-295-1) and [OsScheduleTableMaxLengthen](#page-295-2) must ensure that the next expiry point is not retarded into the past or advanced beyond more than one iteration of the Schedule

**[SWS\_Os\_00436]** dThe value of (Offset - [OsScheduleTableMaxShorten](#page-295-1) ) of an expiry point shall be greater than (Offset + [OsCounterMinCycle](#page-262-0)) of the pervious

**[SWS\_Os\_00559]** dThe value of [OsScheduleTableMaxLengthen](#page-295-2) shall be smaller

**[SWS\_Os\_00437]** dThe value of ([OsScheduleTableMaxLengthen](#page-295-2) + delay\_from\_ previous\_EP) of an expiry point shall be less than the [OsCounterMaxAllowedValue](#page-261-0)

Explicitly synchronized ScheduleTables allow the tolerance of some drift between the ScheduleTable value and the synchronization counter value. This tolerance can be zero, indicating that the ScheduleTable is not considered synchronized unless

**[SWS\_Os\_00438]** dA ScheduleTable shall define a precision bound with a value in

The Operating System module uses the synchronization count to support (re- )synchronization of a ScheduleTable at each expiry point by calculating an adjustment to the delay to the next expiry point. This provides faster re-synchronization of

53 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

the ScheduleTable than doing the action on the final expiry point.

to expiry point offset.c

Table.

expiry point.c

than the duration of the ScheduleTable.c

of the underlying Counter.c

the values are identical.

the range 0 to duration.c

<span id="page-52-0"></span>**7.4.2.3 Performing Synchronization**

<span id="page-53-0"></span>**[SWS\_Os\_00206]**

lowing:

the synchronization count.c

*Upstream requirements:* [SRS\\_Os\\_11002](#page-30-4)

before a synchronization count is provided.

shall continue to adjust expiry points until synchronized.c

ured [OsScheduleTblExplicitPrecision](#page-296-1) threshold.c

min(MaxShorten, Deviation) ticks from the current expiry.c

min(MaxLengthen, Deviation) ticks from the current expiry.c

• EP1-3 have [OsScheduleTableMaxLengthen](#page-295-2)=2

• EP1-3 have [OsScheduleTableMaxShorten](#page-295-1) =1

dWhen a new synchronization count is provided, the Operating System module shall calculate the current deviation between the explicitly synchronized scheduled table and

It is meaningless to try and synchronize an explicitly synchronized ScheduleTable

**[SWS\_Os\_00417]** dThe Operating System module shall start to synchronize an explicitly synchronized ScheduleTable after a synchronization count is provided AND

**[SWS\_Os\_00418]** dThe Operating System module shall set the state of an explicitly synchronized ScheduleTable to "running and synchronous" if the deviation is less than or equal to the configured [OsScheduleTblExplicitPrecision](#page-296-1) threshold.c

**[SWS\_Os\_00419]** dThe Operating System module shall set the state of an explicitly synchronized ScheduleTable to "running" if the deviation is greater than the config-

**[SWS\_Os\_00420]** dIF the deviation is non-zero AND the next expiry point is adjustable AND the table is behind the sync Counter (TableTicksAheadOfSyncCounter <= TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay -

**[SWS\_Os\_00421]** dIF the deviation is non-zero AND the next expiry point is adjustable AND the table is ahead of the sync Counter (TableTicksAheadOfSyncCounter > TableTicksBehindOfSyncCounter) THEN the OS shall set the next EP to expire delay +

Figure [7.8](#page-54-2) shows explicit synchronization of a ScheduleTable. It assumes the fol-

54 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-54-2"></span>**Figure 7.8: Explicit ScheduleTable Synchronization**

The Operating System module provides the service [SetScheduleTableAsync](#page-176-1) (see [\[SWS\\_Os\\_00422\]](#page-176-2)) to cancel synchronization being performed at adjustable expiry

The Operating System module provides the service [GetScheduleTableStatus](#page-177-2) (see [\[SWS\\_Os\\_00227\]](#page-177-1)) to query the state of a ScheduleTable also with respect to syn-

On processors that do not provide any memory protection hardware it may still be necessary to provide a "best effort with available resources" scheme for detectable classes of memory faults. Stack monitoring will identify where a Task or ISR has exceeded a specified stack usage at context switch time. This may mean that there is considerable time between the system being in error and that fault being detected. Similarly, the error may have been cleared at the point the fault is notified (the stack

It is not usually sufficient to simply monitor the entire stack space for the system because it is not necessarily the Task/ISR that was executing that used more than stack

Significant debugging time can be saved by letting the Operating System correctly

55 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

space than required - it could be a lower priority object that was pre-empted.

may be less than the specified size when the context switch occurs).

points on a ScheduleTable.

<span id="page-54-0"></span>**7.5 Stack Monitoring Facilities**

identify the Task/Category 2 ISR in error.

<span id="page-54-1"></span>**7.5.1 Background & Rationale**

chronization.

Note that for systems using an MPU and scalability class 3 or 4 a stack overflow may cause a memory exception before the stack monitoring is able to detect the fault.

dThe Operating System module shall provide a stack monitoring which detects possible

dIf a stack fault is detected by stack monitoring AND no [ProtectionHook](#page-223-4) is configured, the Operating System module shall call the [ShutdownOS](#page-21-12) service with the status

**[SWS\_Os\_00396]** dIf a stack fault is detected by stack monitoring AND a [Protec](#page-223-4)[tionHook](#page-223-4) is configured the Operating System module shall call the [Protection-](#page-223-4)

An AUTOSAR OS must be capable of supporting a collection of Operating System objects (Tasks, ISRs, Alarms, ScheduleTables, Counters) that form a cohesive

The Operating System module is responsible for scheduling the available processing resource between the OS-Applications that share the processor. If OS-Application(s) are used, all Tasks, ISRs, Counters, Alarms and ScheduleTables must belong to an OS-Application. All objects which belong to the same OS-Application have access to each other. The right to access objects from other OS-Applications may be granted during configuration. An Event is accessible if the Task for which the event can be set is accessible. Access means that these Operating System objects are allowed as

56 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

functional unit. This collection of objects is termed an OS-Application.

<span id="page-55-0"></span>**7.5.2 Requirements**

*Upstream requirements:* [SRS\\_Os\\_11003](#page-30-5)

stack faults of Task(s)/Category 2 ISR(s).c

[Hook](#page-223-4) with the status E\_OS\_STACKFAULT.c

*Upstream requirements:* [SRS\\_Os\\_11003,](#page-30-5) [SRS\\_Os\\_11013](#page-31-2)

<span id="page-55-3"></span>**[SWS\_Os\_00067]**

<span id="page-55-4"></span>**[SWS\_Os\_00068]**

E\_OS\_STACKFAULT.c

<span id="page-55-1"></span>**7.6 OS-Application**

parameters to API services.

There are two classes of OS-Application:

<span id="page-55-2"></span>**7.6.1 Background & Rationale**

1. **Trusted** OS-Applications are allowed to run with monitoring or protection features disabled at runtime. They may have unrestricted access to memory, the Operating System module's API, and need not have their timing behaviour enforced at runtime. They are allowed to run in privileged mode when supported by the processor. The Operating System module assumes that trusted OS-Applications (and trusted functions) do not cause a memory related protection fault. If such a fault happens the system stability is likely gone and a shutdown may be the only

2. **Non-Trusted** OS-Applications are not allowed to run with monitoring or protection features disabled at runtime. They have restricted access to memory, restricted access to the Operating System module's API and have their timing behaviour enforced at runtime. They are not allowed to run in privileged mode when sup-

There are services offered by the AUTOSAR OS which give the caller information about the access rights and the membership of objects. These services are intended to be used in case of an inter-OS-Application call for checking access rights and arguments.

Note that Resource objects do not belong to any OS-Application, but access to them must be explicitly granted. (The same principle applies to spinlocks in Multi-Core sys-

The running OS-Application is defined as the OS-Application to which the currently running Task or ISR belongs. In case of a hook routine the Task or ISR which caused

57 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

option.

tems)

ported by the processor.

It is assumed that the Operating System module itself is trusted.

the call of the hook routine defines the running OS-Application.

**Figure 7.9: UML-model of OS-Application**

OS-Applications have a state which defines the scope of accessibility of its Operating System objects from other OS-Applications. Each OS-Application is always in one of

• Active and accessible (APPLICATION\_ACCESSIBLE): Operating System objects may be accessed from other OS-Applications. This is the default state at startup.

• Terminated and not accessible (APPLICATION\_TERMINATED): Operating System objects cannot be accessed from other OS-Applications. State will not

58 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The following figure shows the states and the possible transitions:

the following states:

change.

<span id="page-58-1"></span>**Figure 7.10: States of OS-Applications**

**[SWS\_Os\_00445]** dThe Operating System module shall support OS-Applications which are a configurable selection of Trusted Functions, Tasks, ISRs, Alarms,

**[SWS\_Os\_00446]** dThe Operating System module shall support the notion of trusted

**[SWS\_Os\_00464]** dTrusted OS-Applications may offer services ("trusted services") to

The Operating System module provides the services [GetApplicationID](#page-160-2) and [GetCurrentApplicationID](#page-161-1) (see [\[SWS\\_Os\\_00016\]](#page-160-3)) to determine the configured resp. currently executing OS-Application (a unique identifier shall be allocated to each

The Operating System module provides the service [CheckObjectOwnership](#page-168-1) (see [\[SWS\\_Os\\_00017\]](#page-168-2)) to determine to which OS-Application a given Task, ISR,

The Operating System module provides the service [CheckObjectAccess](#page-167-1) (see [\[SWS\\_Os\\_00256\]](#page-167-2)) to determine which OS-Applications are allowed to use the IDs of

The Operating System module provides the service [TerminateApplication](#page-182-2) (see [\[SWS\\_Os\\_00258\]](#page-182-1)) to terminate the OS-Application to which the calling Task/Category 2 ISR/application specific error hook belongs. (This is an OS-Application level variant

The Operating System provides the service [TerminateApplication](#page-182-2) (see [\[SWS\\_Os\\_00258\]](#page-182-1)) to terminate another OS-Application AND calls to this service shall

59 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

a Task, Resource, Counter, Alarm or ScheduleTable in API calls.

be ignored if the caller does not belong to a trusted OS-Application.

ScheduleTables, Counters, hooks (for startup, error and shutdown).c

<span id="page-58-0"></span>**7.6.2 Requirements**

application).

and non-trusted OS-Applications.c

other (even non-trusted) OS-Applications.c

Counter, Alarm or ScheduleTable belongs.

of the [TerminateTask](#page-21-19) service)

<span id="page-59-1"></span>**[SWS\_Os\_00447]**

c

*Upstream requirements:* [SRS\\_Os\\_11022](#page-31-3)

PLICATION\_ACCESSIBLE.c

APPLICATION\_ACCESSIBLE.c

Application that already terminated.

<span id="page-59-0"></span>**7.7 Protection Facilities**

Application to APPLICATION\_TERMINATED.c

Operating System module shall return E\_OS\_ACCESS.c

• disable all interrupts of the OS-Application AND

• stop all active alarms of the OS-Applications AND

• stop all ScheduleTables of the OS-Application.

dIf the Operating System module terminates an OS-Application, then it shall:

• terminate all running, ready and waiting Tasks/ISRs of the OS-Application AND

**[SWS\_Os\_00448]** dThe Operating System module shall prevent access of OS-Applications, trusted or non-trusted, to objects not belonging to this OS-Application,

The Operating System provides the service [GetApplicationState](#page-183-1) (see

**[SWS\_Os\_00500]** dThe Operating System module shall set the state of all OS-Applications after the call of [StartOS](#page-21-10) and before any [StartupHook](#page-21-11) is called to AP-

<span id="page-59-3"></span>**[SWS\_Os\_00502]** dIf an OS-Application is terminated (e.g. through a service call or via protection hook) then the Operating System module shall set the state of this OS-

**[SWS\_Os\_00504]** dThe Operating System module shall deny access to Operating System objects from other OS-Applications to an OS-Application which is not in state

<span id="page-59-2"></span>**[SWS\_Os\_00509]** dIf a service call is made on an Operating System object that is owned by another OS-Application without state APPLICATION\_ACCESSIBLE, then the

An example for [\[SWS\\_Os\\_00509\]](#page-59-2) is a call to [ActivateTask](#page-21-20) for a Task in an OS-

Protection is only possible for Operating System managed objects. This means that:

60 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

except access rights for such objects are explicitly granted by configuration.c

[\[SWS\\_Os\\_00499\]](#page-183-2)) to request the current state of an OS-Application.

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

**[SWS\_Os\_00198]** dThe Operating System module shall prevent write access to its

61 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

own data sections and its own stack from non-trusted OS-Applications.c

1 ISR must belong to a trusted OS-Application.

the same Task/Category 2 ISR.

<span id="page-60-0"></span>**7.7.1 Memory Protection**

for memory protection.

executable program.

OS-Application.

violation.

<span id="page-60-2"></span>**7.7.1.2 Requirements**

**Data Sections and Stack**

<span id="page-60-1"></span>**7.7.1.1 Background & Rationale**

<span id="page-61-3"></span>**[SWS\_Os\_00795]**

<span id="page-61-0"></span>**[SWS\_Os\_00026]**

<span id="page-61-4"></span>**[SWS\_Os\_00086]**

<span id="page-61-1"></span>**[SWS\_Os\_00207]**

<span id="page-61-5"></span>**[SWS\_Os\_00196]**

<span id="page-61-2"></span>**[SWS\_Os\_00208]**

OS-Application.c

OS-Applications.c

**Private Stack of Task/ISR**

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

**Private data of an OS-Application**

*Upstream requirements:* [SRS\\_Os\\_11000](#page-30-7)

*Upstream requirements:* [SRS\\_Os\\_11006](#page-30-8)

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Upstream requirements:* [SRS\\_Os\\_11006](#page-30-8)

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

the same way as it is done for non-trusted OS-Applications.c

section attempted by other non-trusted OS-Applications.c

to that OS-Application's own private data sections.c

vate data sections from other non-trusted OS-Applications.c

access to that Task's/Category 2 ISR's own private stack.c

dThe OS shall offer the possibility to restrict write access of trusted OS-Applications in

dThe Operating System module may prevent read access to an OS-Application's data

dThe Operating System module shall permit an OS-Application read and write access

dThe Operating System module shall prevent write access to the OS-Application's pri-

dThe Operating System module shall permit a Task/Category 2 ISR read and write

dThe Operating System module may prevent write access to the private stack of Tasks/ Category 2 ISRs of a non-trusted application from all other Tasks/ISRs in the same

**[SWS\_Os\_00355]** dThe Operating System module shall prevent write access to all private stacks of Tasks/Category 2 ISRs of an OS-Application from other non-trusted

62 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

This can be configured with the [OsTrustedApplicationWithProtection](#page-251-0).

**Private data of a Task/ISR**

*Upstream requirements:* [SRS\\_Os\\_11006](#page-30-8)

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Upstream requirements:* [SRS\\_Os\\_11007](#page-30-9)

effect of writing to a memory location).c

in sections that are executable by all OS-Applications.c

dThe Operating System module shall permit a Task/Category 2 ISR read and write

dThe Operating System module may prevent write access to the private data sections of a Task/Category 2 ISR of a non-trusted application from all other Tasks/ISRs in

**[SWS\_Os\_00356]** dThe Operating System module shall prevent write access to all private data sections of a Task/Category 2 ISR of an OS-Application from other non-

**[SWS\_Os\_00027]** dThe Operating System module may provide an OS-Application the ability to protect its code sections against executing by non-trusted OS-Applications.c

dThe Operating System module shall provide the ability to provide shared library code

**[SWS\_Os\_00209]** dIf [OsTrustedApplicationWithProtection](#page-251-0) == FALSE then the Operating System module shall permit trusted OS-Applications read and write ac-

**[SWS\_Os\_00083]** dThe Operating System module shall allow non-trusted OS-Applications to write to their assigned peripherals only (incl. reads that have the side

63 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

access to that Task's/Category 2 ISR's own private data sections.c

<span id="page-62-1"></span>**[SWS\_Os\_00087]**

<span id="page-62-0"></span>**[SWS\_Os\_00195]**

the same OS-Application.c

trusted OS-Applications.c

**Code Sections**

<span id="page-62-2"></span>**[SWS\_Os\_00081]**

**Peripherals**

cess to peripherals.c

**Memory Access Violation**

<span id="page-63-2"></span>**[SWS\_Os\_00044]**

<span id="page-63-0"></span>**7.7.2 Timing Protection**

a timing fault is detected.

at runtime.

<span id="page-63-1"></span>**7.7.2.1 Background & Rationale**

*Upstream requirements:* [SRS\\_Os\\_11013](#page-31-2)

dIf a memory access violation is detected, the Operating System module shall call the

A timing fault in a real-time system occurs when a Task or interrupt misses its deadline

AUTOSAR OS does not offer deadline monitoring for timing protection. Deadline monitoring is insufficient to correctly identify the Task/ISR causing a timing fault in an AUTOSAR system. When a deadline is violated this may be due to a timing fault introduced by an unrelated Task/ISR that interferes/blocks for too long. The fault in this case lies with the unrelated Task/ISR and this will propagate through the system until a Task/ISR misses its deadline. The Task/ISR that misses a deadline is therefore not necessarily the Task/ISR that has failed at runtime, it is simply the earliest point that

If action is taken based on a missed deadline identified with deadline monitoring this would potentially use false evidence of error to terminate a correct OS-Application in favor of allowing an incorrect OS-Application to continue running. The problem is best

(=Period)

Assuming that all Tasks are ready to run at time zero, the following execution trace

64 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

illustrated by example. Consider a system with the following configuration:

would be expected and all Tasks would meet their respective deadlines.

TaskID Priority Execution Time Deadline

A High 1 5 B Medium 3 10 C Low 5 15

[ProtectionHook](#page-223-4) with status code E\_OS\_PROTECTION\_MEMORY.c

**Figure 7.11: Example execution trace**

Now consider the case when Tasks A and B behave incorrectly. The figure below shows both Task A and Task B executing for longer than specified and Task B arriving 2 ticks earlier than specified. Both Tasks A and B meet their deadlines. Task C however, behaves correctly but it fails to meet its deadline because of the incorrect execution of Tasks A and B. This is fault propagation - a fault in an unrelated part of

**Figure 7.12: Insufficiency of Deadline Monitoring**

Whether a Task or ISR meets its deadline in a fixed priority preemptive operating

65 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

system like AUTOSAR OS is determined by the following factors:

the system is causing a correctly functioning part of the system to fail.

• the execution time of Task/ISRs in the system

• the interarrival rate of Task/ISRs in the system

• Resources are held by Tasks/Category 2 ISRs

• OS interrupts are suspended by Tasks/Category 2 ISRs

• ALL interrupts are suspended/disabled by Tasks/Category 2 ISRs

• A Task being permitted to transition into the READY state due to:

shared resources or disabling interrupts

deadlines.

execution time of:

• Category 2 ISRs

nized by the OS

which the queue is filled.

• Tasks

between:

• the blocking time that Task/ISRs suffers from lower priority Tasks/ISRs locking

For safe and accurate timing protection it is necessary for the operating system to control these factors at runtime to ensure that Tasks/ISRs can meet their respective

AUTOSAR OS prevents timing errors from (1) by using *execution time protection* to guarantee a statically configured upper bound, called the Execution Budget, on the

AUTOSAR OS prevents timing errors from (2) by using *locking time protection* to guarantee a statically configured upper bound, called the Lock Budget, on the time that:

AUTOSAR OS prevents timing errors from (3) by using *inter-arrival time protection* to guarantee a statically configured lower bound, called the Time Frame, on the time

**–** Activation (the transition from the SUSPENDED to the READY state)

• A Category 2 ISR arriving. An arrival occurs when the Category 2 ISR is recog-

Inter-arrival time protection for basic Tasks controls the time between successive activations, irrespective of whether activations are queued or not. In the case of queued activations, activating a basic Task which is in the READY or RUNNING state is a new activation because it represents the activation of a new instance of the Task. Interarrival time protection therefore interacts with queued activation to control the rate at

Inter-arrival time protection for extended Tasks controls the time between successive activations and releases. When a Task is in the WAITING state and multiple Events are set with a single call to [SetEvent](#page-21-21) this represents a single release. When a Task waits for one or more Events which are already set this represents a notional Wait/

66 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Release/Start transition and therefore is considered as a new release.

**–** Release (the transition from the WAITING to the READY state)

The following figure shows how execution time protection and inter-arrival time protec-

**Figure 7.13: Time protection interaction with the task state transition model**

1. Inter-arrival time enforcement on Category 2 ISRs can be used to protect an ECU from a "babbling idiot" source of interrupts (e.g. a CAN controller taking an

2. Timing protection only applies to Tasks or Category 2 ISRs. There is no protection for Category 1 ISRs. If timing protection error occurs during a category 1 ISR, consistency of the Operating System module cannot be guaranteed. There-

interrupt each time a frame is received from another ECU on the network).

fore we discourage timing protection in systems with category 1 interrupts.

3. Timing protection does not apply before the Operating System module is started.

4. In the case of trusted OS-Applications it is essential that all timing information is correct, otherwise the system may fail at run-time. For a non-trusted OS-Application, timing protection can be used to enforce timing boundaries between

67 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Notes:

executable objects.

tion interact with the task state transition model for AUTOSAR OS.

<span id="page-67-0"></span>**7.7.2.2 Requirements**

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

dIn a non-trusted OS-Application, the Operating System module shall apply timing pro-

dIn a trusted OS-Application, the Operating System module shall provide the ability to

**[SWS\_Os\_00397]** dIf no OS-Application is configured, the Operating System module

dIf a Task's [OsTaskExecutionBudget](#page-308-0) is reached then the Operating System mod-

dThe Operating System module shall reset a Task's [OsTaskExecutionBudget](#page-308-0) on a

dThe Operating System module shall limit the inter-arrival time of Tasks to one per

dThe Operating System module shall start an [OsTaskTimeFrame](#page-309-1) when a Task is

68 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tection to every Task/Category 2 ISR of this non-trusted OS-Application.c

apply timing protection to Tasks/Category 2 ISRs of this OS-Application.c

shall be able to apply timing protection to Tasks/Category 2 ISRs.c

ule shall call the [ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_TIME.c

*Upstream requirements:* [SRS\\_Os\\_11008,](#page-31-4) [SRS\\_Os\\_11013](#page-31-2)

transition to the SUSPENDED or WAITING states.c

<span id="page-67-1"></span>**[SWS\_Os\_00028]**

<span id="page-67-3"></span>**[SWS\_Os\_00089]**

**Timing Protection: Tasks**

<span id="page-67-2"></span>**[SWS\_Os\_00064]**

<span id="page-67-6"></span>**[SWS\_Os\_00473]**

<span id="page-67-4"></span>**[SWS\_Os\_00465]**

[OsTaskTimeFrame](#page-309-1).c

activated successfully.c

<span id="page-67-5"></span>**[SWS\_Os\_00469]**

<span id="page-68-2"></span>**[SWS\_Os\_00472]**

released successfully.c

**Timing Protection: ISRs**

*Upstream requirements:* [SRS\\_Os\\_11013](#page-31-2)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

one per [OsIsrTimeFrame](#page-276-1).c

the ISR returns control to the OS or terminates.c

<span id="page-68-4"></span>**[SWS\_Os\_00210]**

<span id="page-68-3"></span>**[SWS\_Os\_00474]**

<span id="page-68-0"></span>**[SWS\_Os\_00470]**

<span id="page-68-1"></span>**[SWS\_Os\_00471]**

wrapper).c

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

dThe Operating System module shall start an [OsTaskTimeFrame](#page-309-1) when a Task is

<span id="page-68-5"></span>**[SWS\_Os\_00466]** dIf an attempt is made to activate a Task before the end of an [Os-](#page-309-1)[TaskTimeFrame](#page-309-1) then the Operating System module shall not perform the activation

<span id="page-68-6"></span>**[SWS\_Os\_00467]** dIf an attempt is made to release a Task before the end of an [OsTaskTimeFrame](#page-309-1) then the Operating System module shall not perform the release

dIf a Category 2 ISR's [OsIsrExecutionBudget](#page-275-0) is reached then the Operating Sys-

dThe Operating System module shall reset an ISR's [OsIsrExecutionBudget](#page-275-0) when

dThe Operating System module shall limit the inter-arrival time of Category 2 ISRs to

dThe Operating System module shall measure the start of an [OsIsrTimeFrame](#page-276-1) from the point at which it recognizes the interrupt (i.e. in the Operating System interrupt

69 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tem module shall call the [ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_TIME.c

AND shall call the [ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_ARRIVAL.c

AND shall call the [ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_ARRIVAL.c

<span id="page-69-3"></span>**[SWS\_Os\_00048]**

<span id="page-69-1"></span>**[SWS\_Os\_00033]**

<span id="page-69-2"></span>**[SWS\_Os\_00037]**

how.

<span id="page-69-0"></span>**7.7.2.3 Implementation Notes**

limitations when timing protection is used).

*Upstream requirements:* [SRS\\_Os\\_11008](#page-31-4)

[ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_ARRIVAL.c

**Timing Protection: Resource Locking and Interrupt Disabling**

*Upstream requirements:* [SRS\\_Os\\_11008,](#page-31-4) [SRS\\_Os\\_11013,](#page-31-2) [SRS\\_Os\\_11014](#page-31-5)

*Upstream requirements:* [SRS\\_Os\\_11008,](#page-31-4) [SRS\\_Os\\_11013,](#page-31-2) [SRS\\_Os\\_11014](#page-31-5)

[ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_LOCKED.c

dIf Category 2 interrupt occurs before the end of the [OsIsrTimeFrame](#page-276-1) then the Operating System module shall not execute the user provided ISR AND shall call the

dIf a Task/Category 2 ISR holds an OSEK Resource and exceeds the [OsTaskRe](#page-306-0)[sourceLockBudget](#page-306-0) (or [OsIsrResourceLockBudget](#page-273-0)) , the Operating System

dIf a Task/Category 2 ISR disables interrupts (via Suspend/Disable|All/ OS|Interrupts()) and exceeds the configured [OsIsrAllInterruptLockBudget](#page-274-1) (or [OsIsrOsInterruptLockBudget](#page-275-1) or [OsTaskAllInterruptLockBudget](#page-307-1) or [OsTaskOsInterruptLockBudget](#page-308-1)) the Operating System module shall call the

Execution time enforcement requires hardware support, e.g. a timing enforcement interrupt. If an interrupt is used to implement the time enforcement, the priority of this

Depending on the real hardware support this could mean that [DisableAllInter](#page-21-15)[rupts](#page-21-15) and [SuspendAllInterrupts](#page-21-17) disable not all interrupts (e.g. all interrupts except of the interrupt used for timing protection) or that the usage of Category 1 ISRs - which bypass the Operating System (and also the timing protection) - is limited some-

The implementation has to document such implementation specific behaviour (e.g. the

70 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

interrupt has to be high enough to "interrupt" the supervised Tasks or ISRs.

module shall call the [ProtectionHook](#page-223-4) with E\_OS\_PROTECTION\_LOCKED.c

<span id="page-70-0"></span>**7.7.3 Service Protection**

makes an API call

[ShutdownOS](#page-21-12)

<span id="page-70-1"></span>**7.7.3.1 Background & Rationale**

As OS-Applications can interact with the Operating System module through services, it is essential that the service calls will not corrupt the Operating System module itself.

There are a number of cases to consider with Service Protection: An OS-Application

3. or fails to make an API call that results in the OSEK OS being left in an undefined

4. that impacts on the behaviour of every other OS-Application in the system, e.g.

5. to manipulate Operating System objects that belong to another OS-Application (to which it does not have the necessary permissions), e.g. an OS-Application

The OSEK OS already provides some service protection through the status codes returned from service calls and this will provide the basis for service protection. This means that service protection will only apply for the extended status of OSEK OS.

However, OSEK OS does not cover all the cases outlined above. The following sections describe - besides the mandatory extended status - the additional protection require-

The current OSEK OS service calls already return E\_OS\_ID on invalid objects (i.e. objects not defined in the OIL file) and E\_OS\_VALUE for out of range values (e.g. setting

71 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

2. in the wrong context, e.g. calling [ActivateTask](#page-21-20) in the [StartupHook](#page-21-11).

state, e.g. it terminates without a [ReleaseResource](#page-21-22) call

tries to execute [ActivateTask](#page-21-20) on a Task it does not own.

Service Protection guards against such corruption at runtime.

1. with an invalid handle or out of range value.

ments to be applied in each of these cases.

**7.7.3.2.1 Background & Rationale**

<span id="page-70-2"></span>**7.7.3.2 Invalid Object Parameter or Out of Range Value**

an alarm cycle time less than [OsCounterMinCycle](#page-262-0)).

**7.7.3.2.2 Requirements**

*Upstream requirements:* [SRS\\_Os\\_11009,](#page-31-6) [SRS\\_Os\\_11013](#page-31-2)

return the status code E\_OS\_ILLEGAL\_ADDRESS.c

<span id="page-71-0"></span>**7.7.3.3 Service Calls Made from Wrong Context**

Task

Cat1 ISR

**7.7.3.3.1 Background & Rationale**

TerminateTask OK C ChainTask OK C Schedule OK C

ClearEvent OK C

WaitEvent OK C

[Task](#page-21-19) from a Category 2 ISR.

Service

dIf an invalid address (address is not writable by this OS-Application) is passed as an out-parameter to an Operating System service, the Operating System module shall

The current OSEK OS defines the valid calling context for service calls (see [\[2\]](#page-21-4)), however protects against only a small set of these invalid calls, e.g. calling [Terminate-](#page-21-19)

ErrorHook

ActivateTask OK OK OK ActivateTaskAsyn OK OK OK

GetTaskID OK OK OK OK OK OK GetTaskState OK OK OK OK OK DisableAllInterrupts OK OK OK OK OK OK OK OK OK OK EnableAllInterrupts OK OK OK OK OK OK OK OK OK OK SuspendAllInterrupts OK OK OK OK OK OK OK OK OK OK ResumeAllInterrupts OK OK OK OK OK OK OK OK OK OK SuspendOSInterrupts OK OK OK OK OK OK OK OK OK OK ResumeOSInterrupts OK OK OK OK OK OK OK OK OK OK GetResource OK OK OK ReleaseResource OK OK OK SetEvent OK OK OK SetEventAsyn OK OK OK

GetEvent OK OK OK OK OK

GetAlarmBase OK OK OK OK OK GetAlarm OK OK OK OK OK 5

72 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Pre/PostTaskHook

StartupHook

ShutdownHook

Alarm

Callback

ProtectionHook

inside trusted function

Cat2 ISR

<span id="page-71-1"></span>**[SWS\_Os\_00051]**

4 SetRelAlarm OK OK OK SetAbsAlarm OK OK OK CancelAlarm OK OK OK GetActiveApplicationMode OK OK OK OK OK OK OK

ShutdownOS OK OK OK OK OK GetApplicationID OK OK OK OK OK OK OK OK GetISRID OK OK OK OK OK CallTrustedFunction OK OK OK CheckISRMemoryAccess OK OK OK OK OK CheckTaskMemoryAccess OK OK OK OK OK CheckObjectAccess OK OK OK OK OK CheckObjectOwnership OK OK OK OK OK StartScheduleTableRel OK OK OK StartScheduleTableAbs OK OK OK StopScheduleTable OK OK OK NextScheduleTable OK OK OK StartScheduleTableSynchron OK OK OK SyncScheduleTable OK OK OK GetScheduleTableStatus OK OK OK SetScheduleTableAsync OK OK OK IncrementCounter OK OK OK GetCounterValue OK OK OK GetElapsedValue OK OK OK

GetApplicationState OK OK OK OK OK OK OK OK ControlIdle OK OK OK GetCurrentApplicationID OK OK OK OK OK OK OK OK ReadPeripheral8 OK OK OK ReadPeripheral16 OK OK OK ReadPeripheral32 OK OK OK WritePeripheral8 OK OK OK WritePeripheral16 OK OK OK WritePeripheral32 OK OK OK ModifyPeripheral8 OK OK OK ModifyPeripheral16 OK OK OK ModifyPeripheral32 OK OK OK DisableInterruptSource OK OK OK EnableInterruptSource OK OK OK

isOsStarted OK OK OK OK OK OK OK OK OK OK **Table 7.1: Allowed Calling Context for OS Service Calls**

In the table above "C" indicates that validity is only "Checked in Extended status by

73 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

TerminateApplication OK OK OK[1](#page-72-0)

ClearPendingInterrupt OK OK

E\_OS\_CALLEVEL" .

<span id="page-72-0"></span><sup>1</sup>Only in case of self termination.

StartOS

**7.7.3.3.2 Requirements**

*Upstream requirements:* [SRS\\_Os\\_11009,](#page-31-6) [SRS\\_Os\\_11013](#page-31-2)

<span id="page-73-0"></span>**7.7.3.4 Services with Undefined Behaviour**

any OS-Application which did not cause the specific error.

Tasks ends without calling a [TerminateTask](#page-21-19) or [ChainTask](#page-21-23)

**7.7.3.4.1 Background & Rationale**

dIf an OS-Application makes a service call from the wrong context AND is currently not inside a Category 1 ISR the Operating System module shall not perform the requested action (the service call shall have no effect) and return E\_OS\_CALLEVEL or the "invalid

There are a number of situations where the behaviour of OSEK OS is undefined in extended status. This is unacceptable when protection is required as it would allow the Operating System module to be corrupted through its own service calls. The implementation of service protection for the Operating System module must therefore describe and implement a behaviour that does not jeopardize the integrity of the system or of

dIf a Task returns from its entry function without making a [TerminateTask](#page-21-19) or [ChainTask](#page-21-23) call, the Operating System module shall terminate the Task (and call

dIf a Task returns from its entry function without making a [TerminateTask](#page-21-19) or [Chain-](#page-21-23)[Task](#page-21-23) call AND the error hook is configured, the Operating System module shall call the [ErrorHook](#page-21-24) (this is done regardless of whether the Task causes other errors, e.g. E\_OS\_RESOURCE) with status E\_OS\_MISSINGEND before the Task leaves the RUN-

74 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-73-3"></span>**[SWS\_Os\_00088]**

value" of the service.c

**7.7.3.4.2 Requirements**

*Upstream requirements:* [SRS\\_Os\\_11009](#page-31-6)

the [OsPostTaskHook](#page-267-0) if configured).c

*Upstream requirements:* [SRS\\_Os\\_11009](#page-31-6)

<span id="page-73-1"></span>**[SWS\_Os\_00052]**

<span id="page-73-2"></span>**[SWS\_Os\_00069]**

NING state.c

<span id="page-74-0"></span>**[SWS\_Os\_00070]**

release them.c

module shall enable them.c

*Upstream requirements:* [SRS\\_Os\\_11009,](#page-31-6) [SRS\\_Os\\_11013](#page-31-2)

the status E\_OS\_RESOURCE (see [12], section 13.1).c

[PostTaskHook](#page-21-28) called during [ShutdownOS](#page-21-12)

[terrupts](#page-21-26) without a corresponding disable

*Upstream requirements:* [SRS\\_Os\\_11009](#page-31-6)

[SuspendOSInterrupts](#page-21-25) called

<span id="page-74-1"></span>**[SWS\_Os\_00092]**

shall not call the hook if [ShutdownOS](#page-21-12) is called.c

shall not perform this Operating System service.c

Category 2 ISR ends with locked interrupts or allocated resources

dIf a Task returns from the entry function without making a [TerminateTask](#page-21-19) or [ChainTask](#page-21-23) call and still holds OSEK Resources, the Operating System module shall

**[SWS\_Os\_00239]** dIf a Task returns from the entry function without making a [Termi](#page-21-19)[nateTask](#page-21-19) or [ChainTask](#page-21-23) call and interrupts are still disabled, the Operating System

**[SWS\_Os\_00368]** dIf a Category 2 ISR calls [DisableAllInterrupts](#page-21-15) / [Sus](#page-21-17)[pendAllInterrupts](#page-21-17) / [SuspendOSInterrupts](#page-21-25) and ends (returns) without calling the corresponding [EnableAllInterrupts](#page-21-16) / [ResumeAllInterrupts](#page-21-18) / [Re](#page-21-26)[sumeOSInterrupts](#page-21-26), the Operating System module shall perform the missing service and shall call the [ErrorHook](#page-21-24) (if configured) with the status E\_OS\_DISABLEDINT.c

**[SWS\_Os\_00369]** dIf a Category 2 ISR calls [GetResource](#page-21-27) and ends (returns) without calling the corresponding [ReleaseResource](#page-21-22), the Operating System module shall perform the [ReleaseResource](#page-21-22) call and shall call the [ErrorHook](#page-21-24) (if configured) with

**[SWS\_Os\_00071]** dIf the [PostTaskHook](#page-21-28) is configured, the Operating System module

Tasks/ISRs calls [EnableAllInterrupts](#page-21-16)/[ResumeAllInterrupts](#page-21-18)/[ResumeOSIn-](#page-21-26)

dIf [EnableAllInterrupts](#page-21-16) / [ResumeAllInterrupts](#page-21-18) / [ResumeOSInterrupts](#page-21-26) are called and no corresponding [DisableAllInterrupts](#page-21-15) / [SuspendAllInter](#page-21-17)[rupts](#page-21-17) / [SuspendOSInterrupts](#page-21-25) was done before, the Operating System module

Tasks/ISRs calling OS services when DisableAllInterupts/[SuspendAllInterrupts](#page-21-17)[/](#page-21-25)

75 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-75-1"></span>**[SWS\_Os\_00093]**

*Upstream requirements:* [SRS\\_Os\\_11009,](#page-31-6) [SRS\\_Os\\_11013](#page-31-2)

<span id="page-75-0"></span>**7.7.3.5 Service Restrictions for Non-Trusted OS-Applications**

the service returns a [StatusType](#page-21-29) value.c

**7.7.3.5.1 Background & Rationale**

There are two defined integrity levels:

shown in the figure below.

dIf interrupts are disabled/suspended by a Task/ISR/Hook and the Task/ISR/Hook calls any Operating System service (excluding the interrupt services) then the Operating System module shall ignore the service AND shall return E\_OS\_DISABLEDINT if

The Operating System service calls available are restricted according to the calling context (see [7.7.3.3\)](#page-71-0). In a protected system, additional constraints need to be placed to prevent non-trusted OS-Applications executing API calls that can have a global effect on the system. Each level of restriction is a proper subset of the previous level as

**Figure 7.14: API Restrictions**

76 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

1. Trusted

2. Non-Trusted

**7.7.3.5.2 Requirements**

**7.7.3.6.1 Background**

Application systems).

as used by the Task).

<span id="page-76-1"></span>**[SWS\_Os\_00056]**

**7.7.3.6.2 Requirements**

service shall return E\_OS\_ACCESS.c

from non-trusted OS-Applications.c

that correspond exactly with trusted and non-trusted OS-Applications.

<span id="page-76-0"></span>**7.7.3.6 Service Calls on Objects in Different OS-Applications**

*Upstream requirements:* [SRS\\_Os\\_11001,](#page-30-10) [SRS\\_Os\\_11010,](#page-31-7) [SRS\\_Os\\_11013](#page-31-2)

and from all OS-Applications and does not need granted rights.c

[\[SWS\\_Os\\_00449\]](#page-76-2) is an exception to [\[SWS\\_Os\\_00056\]](#page-76-1).

**[SWS\_Os\_00054]** dThe Operating System module shall ignore calls to [ShutdownOS](#page-21-12)

Section [7.7.3.2](#page-70-2) stated that E\_OS\_ID is returned by OSEK OS service calls when the object is invalid. Under the protection scheme a service call can be invalid because the caller does not have valid permissions for the object (a new meaning for multi-OS-

This is a similar case to an object not being accessible in OSEK OS (for example, when a Task tries to get a Resource which exists in the system but has not been configured

dIf an OS-object identifier is the parameter of an Operating System module's system service, and no sufficient access rights have been assigned to this OS-object at configuration time (parameter Os[...]AccessingApplication, e.g. [OsTaskAccessingAppli](#page-302-0)[cation](#page-302-0)) to the calling Task/Category 2 ISR, the Operating System module's system

<span id="page-76-2"></span>**[SWS\_Os\_00449]** d[CheckTaskMemoryAccess](#page-166-1) and [CheckISRMemoryAccess](#page-165-1) check the memory access. Memory access checking is possible for all OS-Applications

77 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-77-5"></span>**[SWS\_Os\_00450]** d[CheckObjectAccess](#page-167-1) checks the access rights for Operating System objects. Checking object access is possible for all OS-Applications and from

Where a processor supports privileged and non-privileged mode it is usually the case that certain registers, and the instructions to modify those registers, are inaccessible

On such hardware, executing the Operating System module in privileged mode and Tasks/ISRs in non-privileged mode protects the registers fundamental to Operating System module operation from inadvertent corruption by the objects executing in nonprivileged mode. The Operating System module's services will need to execute in privileged mode as they will need to modify the registers that are protected outside this

The Operating System module can use the control registers of the MPU, timer unit(s), interrupt controller, etc. and therefore it is necessary to protect those registers against

**[SWS\_Os\_00058]** dIf supported by hardware, the Operating System module shall ex-

dAs far as supported by hardware, the Operating System module shall not allow nontrusted OS-Applications to access control registers managed by the Operating System

dIf an instruction exception occurs (e.g. division by zero) the Operating System module

78 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

shall call the protection hook with E\_OS\_PROTECTION\_EXCEPTION.c

ecute non-trusted OS-Applications in non-privileged mode.c

all OS-Applications and does not need granted rights.c

[\[SWS\\_Os\\_00450\]](#page-77-5) is an exception to [\[SWS\\_Os\\_00056\]](#page-76-1).

<span id="page-77-0"></span>**7.7.4 Protecting the Hardware used by the OS**

<span id="page-77-1"></span>**7.7.4.1 Background & Rationale**

outside the privileged mode.

non-trusted OS-Applications.

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

<span id="page-77-2"></span>**7.7.4.2 Requirements**

<span id="page-77-3"></span>**[SWS\_Os\_00096]**

<span id="page-77-4"></span>**[SWS\_Os\_00245]**

module.c

mode.

<span id="page-78-0"></span>**7.7.4.3 Implementation Notes**

managed.

When the Operating System module is running non-trusted OS-Applications, the Operating System module's treatment of interrupt entry and hook routines must be carefully

Interrupt handling: Where the MCU supports different modes (as discussed in this section) ISRs will require the Operating System module to do extra work in the ISR() wrapper. ISRs will typically be entered in privileged mode. If the handler is part of a non-trusted OS-Application then the ISR() wrapper must make sure that a switch to

An OS-Application can invoke a Trustedfunction provided by (another) trusted OS-Application. That can require a switch from non-privileged to privileged mode. This is

• Each trusted OS-Application may export services which are callable from other

• During configuration these trusted services must be configured to be called from

• The call from the non-trusted OS-Application to the trusted service is using a mechanism (e.g. trap/software interrupt) provided by the Operating System. The service is passed as an identifier that is used to determine, in the trusted envi-

• The Operating System offers services to check if a memory region is write/read/ execute accessible from an OS-Application. It also returns information if the

The Operating System software specification does not provide support for *non-trusted*

**Please note:** During the execution of a trusted function a protection violation or the self-termination of the calling OS-Application can be fatal. In such cases the fault reaction (e.g. restart or terminate OS-Application) impacts also the ongoing trusted function call. It is assumed that the code of the trusted function itself is free of such direct violations, but there are some cases where a violation nevertheless may occur.

• **(A) Timing violation inside the trusted function:** It might happen that during the execution of a trusted function a timing violation happens. E.g. the configured execution budget of the caller is exhausted inside the trusted function. In such

79 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

non-privileged mode occurs before the handler executes.

<span id="page-78-1"></span>**7.7.5 Providing Trustedfunctions**

<span id="page-78-2"></span>**7.7.5.1 Background & Rationale**

typically achieved by these operations:

a non-trusted OS-Application.

ronment, if the service can be called.

memory region is part of the stack space.

OS-Applications.

*services*.

These are:

cases the violation can be delayed until the function returns to the non-trusted

• **(B) Parallel violations within the OS-Application which called the trusted function:** It might happen that a Task which executes the trusted function is preempted by another Task (or Category 2 ISR) of the same OS-Application. Then this other Task (or Category 2 ISR) is causing a violation, e.g. via a memory

• **(C) Self termination of the OS-Application:** Each application can perform a self-termination, e.g. initated by another Task of the same OS-Application. In case of an ongoing trusted function call of the OS-Application this may also im-

• **(D) Foreign termination of the OS-Application:** Each trusted OS-Application can request a termination of another OS-Application. If the to be terminated OS-Application is currently executing a trusted function it may have also impact on this trusted OS-Application. It is assumed that a (trusted) OS-Application never

terminates another OS-Application with an on-going trusted function call.

Situations like (B) or (C) can be solved by avoiding preemptions in the OS-Application when a trusted function is ongoing. This can be reached by using locks which are preventing the scheduling (on the same core). The disadvantage of this approach is that it impacts the overall timing (i.e. also of other OS-Applications which use the same core). So a violation caused by another entity is avoided, but maybe at the cost of a timing violation which then may also require a restart or reset. On the other hand a careful design could solve the issue without locking, e.g. by only perfoming calls to trusted function from tasks with the highest priority of the OS-Application. Therefore the OS offers a (global) switch (see [OsLockTrustedFunctionCall](#page-277-0)) to allow adaption

For [OsLockTrustedFunctionCall](#page-277-0) == TRUE the OS will lock parallel activities of the

For [OsLockTrustedFunctionCall](#page-277-0) == FALSE no locks are perfomed by the OS and

**[SWS\_Os\_00451]** dThe Operating System module shall allow exporting services from

The Operating System module provides the service [CallTrustedFunction](#page-162-2) (see [\[SWS\\_Os\\_00097\]](#page-162-3)) to call a trusted function from a (trusted or non-trusted) OS-

80 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

pact the (trusted) OS-Application which offers the trusted function.

caller (see also [\[SWS\\_Os\\_00565\]](#page-164-0).

fault or a timing violation.

of the required behaviour.

<span id="page-79-0"></span>**7.7.5.2 Requirements**

trusted OS-Applications.c

Application.

OS-Application to avoid situations like (B) or (C).

parallel activities may happen in the OS-Application.

**[SWS\_Os\_00100]** dIf [CallTrustedFunction](#page-162-2) is called and the called trusted function is not configured the Operating System module shall call the [ErrorHook](#page-21-24) with

The Operating System module provides the services [CheckISRMemoryAccess](#page-165-1) and [CheckTaskMemoryAccess](#page-166-1) (see [\[SWS\\_Os\\_00512\]](#page-165-2) and [\[SWS\\_Os\\_00513\]](#page-166-2)) for OS-Applications to check if a memory region is write/read/execute accessible from a Task/ Category 2 ISR and also return information if the memory region is part of the stack

The Operating System can detect protection errors based on statically configured information on what the constituent parts of an OS-Application can do at runtime. See

Unlike monitoring, protection facilities will trap the erroneous state at the point the error occurs, resulting in the shortest possible time between transition into an erroneous state and detection of the fault. The different kinds of protection errors are described in the glossary. If a protection error occurs before the Operating System module is started the behaviour is not defined. If a protection error happens during shutdown, e.g. in the application-specific shutdown hook, an endless loop between the shutdown

In the case of a protection error, the Operating System module calls a user provided [ProtectionHook](#page-223-4) for the notification of protection errors at runtime. The [Protec](#page-223-4)[tionHook](#page-223-4) runs in the context of the Operating System module and must therefore be

The Operating System module itself needs only to detect an error and provide the ability to act. The [ProtectionHook](#page-223-4) can select the right action, which will be performed after returning from the [ProtectionHook](#page-223-4), depending on the return value of the [Pro-](#page-223-4)

2. for arrival rate errors: do not perform the requested action (task activation / ISR

81 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_SERVICEID.c

<span id="page-80-0"></span>**7.8 Protection Error Handling**

service and the protection hook may occur.

[tectionHook](#page-223-4). The options are:

2 call / event setting)

3. forcibly terminate the faulty Task/Category 2 ISR

5. shutdown the Operating System module.

4. forcibly terminate all Tasks and ISRs in the faulty OS-Application

<span id="page-80-1"></span>**7.8.1 Background & Rationale**

space.

section [7.7.](#page-59-0)

trusted code.

1. do nothing

Requirements [\[SWS\\_Os\\_00243\]](#page-83-3) and [\[SWS\\_Os\\_00244\]](#page-83-4) define the order of the default reaction if no faulty Task/Category 2 ISR or OS-Application can be found, e.g. in the system specific hook routines. Also OS-Applications are only mandatory in Scalability Classes 3 and 4, therefore in other Scalability Classes OS-Applications need not be

Note that forcibly terminating interrupts is handled differently in "forcibly terminate the faulty ISR" and "forcibly terminate the OS-Application". If a faulty ISR is forcibly terminated, the current invocation of the ISR is terminated. A subsequent invocation is allowed. If the OS-Application is forcibly terminated, then the interrupt source is also

The meaning of "do nothing" (PRO\_IGNORE) means that the error reaction is ignored. The PRO\_IGNORE is only allowed in specific situations (currently: arrival rate errors). After the error is detected (e.g. as specified in [\[SWS\\_Os\\_00466\]](#page-68-5) or [\[SWS\\_Os\\_00467\]](#page-68-6)) the protection hook is called. If the hook returns with PRO\_IGNORE the OS does continue its normal operation. If a service call was the root cause of the violation (e.g. an [ActivateTask](#page-21-20)) and protection hook returns PRO\_IGNORE the service call shall continue its operation (e.g. to activate a Task) and return E\_OK (if successful and

Example 1: A Task calls [ActivateTask](#page-21-20)(B) and causes an arrival rate violation. The activation is not performed ([\[SWS\\_Os\\_00466\]](#page-68-5)) and protection hook is called. When returning PRO\_IGNORE the OS continues and the [ActivateTask](#page-21-20) service activates B

Example 2: A Task A calls [SetEvent](#page-21-21) for Task B (which currently waits for the event). The OS detects ([\[SWS\\_Os\\_00467\]](#page-68-6)) an arrival rate violation and performs a call of the protection hook. When the call returns with PRO\_IGNORE, the [SetEvent](#page-21-21) service continues and sets the event. Task B changes to READY state and a rescheduling

Example 1 : A Task calls [ActivateTask](#page-21-20)(B) and causes an arrival rate violation. The activation is not performed ([\[SWS\\_Os\\_00466\]](#page-68-5)) and protection hook is called. When returning PRO\_PREVENT\_ARRIVAL\_RATE the OS will not perform the task activation (it prevents the arrival rate error). The [ActivateTask](#page-21-20) service will return in such cases

Example 2: A Task A calls [SetEvent](#page-21-21) for Task B (which currently waits for the event). The OS detects ([\[SWS\\_Os\\_00467\]](#page-68-6)) an arrival rate violation and performs a call of the protection hook. When the call returns with PRO\_PREVENT\_ARRIVAL\_RATE, the event setting will not be performed and the [SetEvent](#page-21-21) service call will return E\_OK. Also here

82 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

might happen. The [SetEvent](#page-21-21) service call will return E\_OK to Task A.

**Notes regarding the return value PRO\_PREVENT\_ARRIVAL\_RATE:**

The PRO\_PREVENT\_ARRIVAL\_RATE is used to prevent arrival rate errors.

defined.

possible).

and returns E\_OK.

E\_OK, so no error hooks are called.

no additional error hooks will be called.

disabled, preventing subsequent interrupts.

**Notes regarding the return value PRO\_IGNORE:**

**[SWS\_Os\_00211]** dThe Operating System module shall execute the [Protection-](#page-223-4)

dIf no [ProtectionHook](#page-223-4) is configured and a protection error occurs, the Operating

dIf the [ProtectionHook](#page-223-4) returns PRO\_IGNORE and was called with E\_OS\_PROTECTION\_ARRIVAL the Operating System module shall perfom the

dIf the [ProtectionHook](#page-223-4) returns PRO\_PREVENT\_ARRIVAL\_RATE and was called with E\_OS\_PROTECTION\_ARRIVAL the Operating System module shall not perform the

**[SWS\_Os\_00553]** dIf the [ProtectionHook](#page-223-4) returns PRO\_TERMINATETASKISR the Operating System module shall forcibly terminate the faulty Task/Category 2 ISR.c

**[SWS\_Os\_00554]** dIf the [ProtectionHook](#page-223-4) returns PRO\_TERMINATEAPPL the Op-

**[SWS\_Os\_00556]** dIf the [ProtectionHook](#page-223-4) returns PRO\_SHUTDOWN the Operating

<span id="page-82-5"></span>**[SWS\_Os\_00506]** dIf the [ProtectionHook](#page-223-4) is called with E\_OS\_PROTECTION\_ARRIVAL the only valid return values are PRO\_IGNORE or

<span id="page-82-4"></span><sup>2</sup>The reason for this case is that the Task which is supervised is not necessary active (and can not

83 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

be e.g. terminated) and it can be that the caller of the activation is the real problem.

. Returning other values will result in a call to [ShutdownOS](#page-21-12).c

erating System module shall forcibly terminate the faulty OS-Application.c

[Hook](#page-223-4) with the same permissions as the Operating System module.c

<span id="page-82-0"></span>**7.8.2 Requirements**

<span id="page-82-3"></span>**[SWS\_Os\_00107]**

<span id="page-82-2"></span>**[SWS\_Os\_00106]**

requested action.c

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

System module shall call [ShutdownOS](#page-21-12).c

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

<span id="page-82-1"></span>**[SWS\_Os\_00863] Prevent arrival rate errors**

action which caused the arrival rate error.c

System module shall call the [ShutdownOS](#page-21-12).c

PRO\_PREVENT\_ARRIVAL\_RATE or

PRO\_SHUTDOWN[2](#page-82-4)

*Upstream requirements:* [SRS\\_Os\\_11014,](#page-31-5) [SRS\\_Os\\_11008](#page-31-4)

<span id="page-83-5"></span>**[SWS\_Os\_00475]** dIf the [ProtectionHook](#page-223-4) returns PRO\_IGNORE and the [Protec](#page-223-4)[tionHook](#page-223-4) was not called with E\_OS\_PROTECTION\_ARRIVAL then the Operating Sys-

dIf the [ProtectionHook](#page-223-4) returns PRO\_TERMINATETASKISR and no Task or ISR can be associated with the error, the running OS-Application is forcibly terminated by the Operating System module. If even no OS-Application can be assigned, [ShutdownOS](#page-21-12)

dIf the [ProtectionHook](#page-223-4) returns PRO\_TERMINATEAPPL and no OS-Application can

dIf the Operating System module forcibly terminates a Task, it terminates the Task, releases all allocated OSEK resources and calls [EnableAllInter](#page-21-16)[rupts](#page-21-16)/ [ResumeOSInterrupts](#page-21-26) / [ResumeAllInterrupts](#page-21-18) if the Task called [Dis](#page-21-15)[ableAllInterrupts](#page-21-15) / [SuspendOSInterrupts](#page-21-25) / [SuspendAllInterrupts](#page-21-17) before without the corresponding [EnableAllInterrupts](#page-21-16)/ [ResumeOSInterrupts](#page-21-26) /

dIf the Operating System module forcibly terminates an interrupt service routine, it clears the interrupt request, aborts the interrupt service routine (The interrupt source stays in the current state.) and releases all OSEK resources the interrupt service routine has allocated and calls [EnableAllInterrupts](#page-21-16) / [ResumeOSInterrupts](#page-21-26) / [ResumeAllInterrupts](#page-21-18) if the interrupt called [DisableAllInterrupts](#page-21-15) / [Sus](#page-21-25)[pendOSInterrupts](#page-21-25) / [SuspendAllInterrupts](#page-21-17) before without the corresponding [EnableAllInterrupts](#page-21-16)/ [ResumeOSInterrupts](#page-21-26) / [ResumeAllInterrupts](#page-21-18) call.c

dIf the Operating System module shall forcibly terminate an OS-Application, it: shall

84 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• forcibly terminate all Tasks/ISRs of the OS-Application AND

• cancel all alarms of the OS-Application AND

tem module shall call [ShutdownOS](#page-21-12).c

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

be assigned, [ShutdownOS](#page-21-12) is called.c

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

[ResumeAllInterrupts](#page-21-18) call.c

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

*Upstream requirements:* [SRS\\_Os\\_11014](#page-31-5)

<span id="page-83-3"></span>**[SWS\_Os\_00243]**

<span id="page-83-4"></span>**[SWS\_Os\_00244]**

<span id="page-83-0"></span>**[SWS\_Os\_00108]**

<span id="page-83-1"></span>**[SWS\_Os\_00109]**

<span id="page-83-2"></span>**[SWS\_Os\_00110]**

is called.c

• stop ScheduleTables of the OS-Application AND

c

<span id="page-84-2"></span>**[SWS\_Os\_00860]**

down of the OS.c

*Upstream requirements:* [SRS\\_Os\\_11013](#page-31-2)

<span id="page-84-0"></span>**7.9 Operating System for Multi-Core**

located on the same or on different cores

on different data structures for each core.

"double" parts of the code to get faster ROM/Flash access.

<span id="page-84-1"></span>**7.9.1 Background & Rationale**

the existing AUTOSAR OS.

• disable interrupt sources of Category 2 ISRs belonging to the OS-Application

dIf the call to the [ProtectionHook](#page-223-4) is caused by a trusted function which causes a E\_OS\_PROTECTION\_EXCEPTION or E\_OS\_PROTECTION\_MEMORY, the only valid return value shall be PRO\_SHUTDOWN. Returning other values shall also result in a shut-

This chapter specifies some extensions that allow to use an AUTOSAR system on Multi-Core micro-processors. It describes the main philosophy as well as additional extensions to the existing OS functionality regarding Multi-Core. The following chapter contains a specification of a new mechanism within the OS called IOC (Inter OS-Application Communicator) that supports the communication between OS-Applications

The existing AUTOSAR-OS is based on the OSEK/VDX Operating System which is widely used in the automotive industry. The AUTOSAR Multi-Core OS is derived from

The Multi-Core OS in AUTOSAR is not a virtual ECU concept, instead it shall be understood as an OS that shares the same configuration and most of the code but operates

To reduce the memory footprint all cores should use the same code base. Sometimes it can be beneficial to spend some more ROM/Flash, e.g. to use a local ROM, and

85 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-85-0"></span>**7.9.1.1 Requirements**

be shared between cores.c

<span id="page-85-1"></span>**7.9.2 Scheduling**

*Upstream requirements:* [SRS\\_Os\\_80008](#page-32-0)

several Tasks can execute at the same time.

**cores schedule independent from each other.**

dThe generated part of the OS is derived from a single configuration that contains the relevant information for all cores. This implies, that IDs (e.g. TaskID, ResourceID, . . . ) are unique across cores. Every ID shall refer exactly to one entity independent from the core on which the entity is accessed. This applies also to objects that cannot

The priority of the Tasks drives the scheduling. Since multiple cores run truly parallel,

**Figure 7.15: Priorities are assigned to Tasks. The cores schedule independently from each other. The Tasks T2, T3 and T5 are executed in true parallelism. Tasks with the same priority on the same core will be executed in order of activation; Tasks with the same priority on different cores may not be executed in the order of activation, since the**

The OS can be entered on each core in parallel. This optimizes scalability towards multiple cores. The cores schedule independently. This implies that the schedule on

86 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-85-2"></span>**[SWS\_Os\_00567]**

one core does not consider the scheduling on the other cores[3](#page-86-4)

rithm.

<span id="page-86-0"></span>**7.9.2.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

started AUTOSAR OS core in parallel.c

<span id="page-86-1"></span>**7.9.3 Locatable entities (LE)**

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80013](#page-32-2)

<span id="page-86-2"></span>**[SWS\_Os\_00568]**

<span id="page-86-3"></span>**[SWS\_Os\_00569]**

from the SC class.

in parallel.

one core may run in parallel with a high priority Task on another core.

Tasks and ISRs cannot dynamically change cores by means of the scheduling algo-

dImplementations shall be able to independently execute a Task or an ISR on each

dThe scheduling strategy as defined in AUTOSAR OS shall apply for each individual

A locatable entity is an entity that has to be located entirely on one core. The assignment of LEs to cores is defined at configuration time ([OsAppEcucPartitionRef](#page-252-0)).

In this release of the AUTOSAR standard OS-Applications shall be the LEs. Because every Task has to run on some core, the usage of OS-Applications becomes obligatory in AUTOSAR R4.0 for Multi-Core systems. BSW modules are not allowed to ignore OS-Applications, even if they do not use any protection mechanisms. This is independent

As is stated in the AUTOSAR Specification of the Operating System, if OS-Applications are used, all Tasks, ISR etc. must belong to an OS-Application. This implies, that no

On single-core systems OS-Applications are available only for SC3 and SC4 because the mechanism is used to support memory protection and implies the usage of extended mode. In Multi-core systems OS-Applications are always available independent

<span id="page-86-4"></span><sup>3</sup>This also applies to Tasks with the same priority, bound to different cores. It also means that nonpreemptive Tasks cannot be preempted on the core they are running, but Tasks on other cores can run

87 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

AUTOSAR software exists outside of an OS-Application in Multi-Core systems.

of memory protection and on SC1 standard mode shall be possible.

core in a Multi-Core system, for the Tasks and ISR assigned to the core.c

AUTOSAR CP R24-11

. A low priority Task on

<span id="page-87-0"></span>**7.9.3.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80003,](#page-32-3) [SRS\\_Os\\_80005](#page-32-4)

*Upstream requirements:* [SRS\\_Os\\_80003,](#page-32-3) [SRS\\_Os\\_80005](#page-32-4)

*Upstream requirements:* [SRS\\_Os\\_80005,](#page-32-4) [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80003,](#page-32-3) [SRS\\_Os\\_80005](#page-32-4)

dAll Tasks that are assigned to the same OS-Application shall execute on the same

dAll ISRs that are assigned to the same OS-Application shall execute on the same

dISR balancing (if supported by the HW) shall be switched off at boot time by the OS.c

<span id="page-87-6"></span>**[SWS\_Os\_00764]** dThe OS module shall support OS-Applications in case of Multi-

dThe binding of OS-Applications to cores shall be derived from the referenced Ecuc-

The configuration item [OsAppEcucPartitionRef](#page-252-0) within the OS-Application container shall be used to define the core to which the EcucPartition and hence the OS-Application is bound. The OS generator will map the configuration parameter "CORE" to a certain core, so that all OS-Applications with the same configuration parameter

The way cores are started depends heavily on the hardware. Typically the hardware only starts one core, referred as the master core, while the other cores (slaves) remain

88 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**[SWS\_Os\_00763]** dIn an SC1 system standard mode shall be possible.c

<span id="page-87-2"></span>**[SWS\_Os\_00570]**

<span id="page-87-3"></span>**[SWS\_Os\_00571]**

<span id="page-87-5"></span>**[SWS\_Os\_00572]**

<span id="page-87-4"></span>**[SWS\_Os\_00573]**

reside on the same core.

<span id="page-87-1"></span>**7.9.4 Multi-Core start-up concept**

in halt state until they are activated by the software.

Partition.c

Core also for SC1 and SC2.c

core.c

core.c

In contrast to such a master-slave system other boot concepts with cores that start independently from each other are conceivable. However it is possible to emulate

The AUTOSAR Multi-Core OS specification requires a system with master-slave startup behavior, either supported directly by the hardware or emulated in software. The master core is defined to be the core that requires no software activation, whereas a

In Multi-Core configurations, each slave core that is used by AUTOSAR must be activated before [StartOS](#page-21-10) is entered on the core. Depending on the hardware, it may be possible to only activate a subset of the available cores from the master. The slave cores might activate additional cores before calling [StartOS](#page-21-10). All cores that belong to the AUTOSAR system have to be activated by the designated AUTOSAR API function.

If a core is activated it executes some HW and compiler specific operations, before the "main" function is called. In case the same "main" function is executed on each core,

89 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

the cores have to be differentiated by their specific core Id within the function.

Additionally, the [StartOS](#page-21-10) function has to be called on all these cores.

master-slave behavior on such systems by software.

slave core requires activation by software.

Example:

<sup>2</sup> {

4

6

12

16

19

23

25

27

<sup>28</sup> } <sup>29</sup> }

<sup>8</sup> { 9

<sup>1</sup> void main ()

<sup>5</sup> /\* ... \*/

<sup>3</sup> StatusType rv;

<sup>11</sup> /\* ... \*/

<sup>17</sup> case OS\_CORE\_ID\_0: <sup>18</sup> /\* ... \*/

<sup>21</sup> StartOS(DONOTCARE);

<sup>26</sup> StartOS(DONOTCARE);

<sup>15</sup> break;

<sup>22</sup> break;

<sup>24</sup> otherwise:

<sup>7</sup> switch (GetCoreID())

<sup>10</sup> case OS\_CORE\_ID\_MASTER:

<sup>13</sup> StartCore(OS\_CORE\_ID\_0, &rv); <sup>14</sup> StartOS(OSDEFAULTAPPMODE);

<sup>20</sup> StartCore(OS\_CORE\_ID\_1, &rv);

[StartOS](#page-21-10) synchronizes all cores twice. The first synchronization point is located before the [StartupHook](#page-21-11)s are executed, the second after the OS-Application specific [Star](#page-21-11)[tupHook](#page-21-11)s have finished and before the scheduler is started. The exact point where the second synchronization occurs depends on the implementation, but it shall be before the scheduling is started. This release of the AUTOSAR specification does not support timeouts during the synchronization phase. Cores that are activated with [StartCore](#page-185-5) but do not call [StartOS](#page-21-10) may cause the system to hang. It is in the responsibility of the

As shown in figure [7.16,](#page-89-3) the [StartupHook](#page-21-11) is called on every core right after the first synchronization. However, there is only one [StartupHook](#page-21-11) in the system. If, for example, core-individual functionality must be executed during [StartupHook](#page-21-11) the [GetCor](#page-185-6)[eID](#page-185-6) function can be used to discriminate the individual cores. After the global [Star](#page-21-11)[tupHook](#page-21-11) has finished each core performs the [StartupHook](#page-21-11)s of its OS-Applications . Since OS-Applications are bound to cores the OS-Application specific [StartupHook](#page-21-11)s are executed only on the core to which the corresponding OS-Application is bound.

<span id="page-89-3"></span>**Figure 7.16: This figure shows an example of an initialization process with 4 cores**

90 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

integrator to avoid such behavior.

<span id="page-89-0"></span>**7.9.4.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

dThe master core shall be able to activate cores.c

dAny slave core shall be able to activate cores.c

<span id="page-89-1"></span>**[SWS\_Os\_00574]**

<span id="page-89-2"></span>**[SWS\_Os\_00575]**

<span id="page-90-1"></span>**[SWS\_Os\_00576]**

AUTOSAR system.c

<span id="page-90-2"></span>**[SWS\_Os\_00577]**

<span id="page-90-3"></span>**[SWS\_Os\_00578]**

<span id="page-90-0"></span>**[SWS\_Os\_00579]**

<span id="page-90-4"></span>**[SWS\_Os\_00580]**

<span id="page-90-5"></span>**[SWS\_Os\_00581]**

chronization point.c

<span id="page-90-6"></span>**[SWS\_Os\_00582]**

called.c

system.c

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

[tOS](#page-21-10) before the global [StartupHook](#page-21-11) is called.c

*Upstream requirements:* [SRS\\_Os\\_80006,](#page-32-5) [SRS\\_Os\\_80008](#page-32-0)

the slave core by means of [StartCore](#page-185-5)(CoreS).c

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80006](#page-32-5)

dIt shall be allowed to use only a subset of the cores available on a µC for the

dThe cores shall boot in master-slave mode. If this is not supported by the hardware, it shall be that the cores boot in parallel and emulate the behavior of a master-slave

dIn case of an emulation a slave core (CoreS), which is controlled by the AUTOSAR OS (AUTOSAR core), shall not enter the main function before another core has activated

dAll cores that belong to the AUTOSAR system shall be synchronized within the [Star](#page-21-10)[tOS](#page-21-10) function before the scheduling is started and after the global [StartupHook](#page-21-11) is

dAll cores that belong to the AUTOSAR system shall be synchronized within the [Star-](#page-21-10)

dThe global [StartupHook](#page-21-11) shall be called on all cores immediately after the first syn-

dThe OS-Application-specific [StartupHook](#page-21-11)s shall be called after the global [Star-](#page-21-11)

91 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[tupHook](#page-21-11) but only on the cores to which the OS-Application is bound.c

<span id="page-91-0"></span>**7.9.5 Cores under control of the AUTOSAR OS**

the [OsOS](#page-276-2) section of the configuration.

<sup>1</sup> StartusType rv1, rv2;

<sup>5</sup> EnterPanicMode(); <sup>6</sup> StartOS(OSDEFAULTAPPMODE);

<span id="page-91-1"></span>**7.9.5.1 Requirements**

<span id="page-91-3"></span>**[SWS\_Os\_00583]**

offline.

<sup>2</sup> StartCore(OS\_CORE\_ID\_1, &rv1); <sup>3</sup> StartCore(OS\_CORE\_ID\_2, &rv2); <sup>4</sup> if (rv1 != E\_OK) || (rv2 != E\_OK)

AUTOSAR OS API service [StartCore](#page-185-5).

<span id="page-91-2"></span>**7.9.6 Multi-Core shutdown concept**

API function [ShutdownOS](#page-21-12).

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80011](#page-32-6)

For example:

The AUTOSAR OS controls several cores as stated above. It need not control all cores of a µC, however. The maximum number of controlled cores shall be configured within

The AUTOSAR OS API provides a [StartCore](#page-185-5) function to start the cores under its control. The [StartCore](#page-185-5) function takes a scalar value parameter of type [CoreIdType](#page-158-3), specifying the core that shall be started. [StartCore](#page-185-5) can be called more than once on the master core and also on slave cores. Each core can only be started once, however.

The [StartOS](#page-21-10) function shall be called on all cores that have been activated by [Start-](#page-185-5)[Core](#page-185-5). It is not allowed to call [StartCore](#page-185-5) from a core that has already called [StartOS](#page-21-10).

Cores that belong to the AUTOSAR system shall be started by the designated

dThe number of cores that can be controlled by the AUTOSAR OS shall be configured

A new configuration item ([OsNumberOfCores](#page-277-1)) within the [OsOS](#page-276-2) container is used to specify the maximum number of cores that are controlled by the AUTOSAR OS. If no value for [OsNumberOfCores](#page-277-1) has been specified the number of cores shall be one.c

AUTOSAR supports two shutdown concepts, the synchronized shutdown and the individual shutdown concept. While the synchronized shutdown is triggered by the new API function [ShutdownAllCores](#page-192-6), the individual shutdown is invoked by the existing

92 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-92-0"></span>**7.9.6.1 Synchronized shutdown concept**

manager).

in parallel.

<span id="page-92-1"></span>**[SWS\_Os\_00586]**

<span id="page-92-2"></span>**[SWS\_Os\_00587]**

<span id="page-92-3"></span>**[SWS\_Os\_00588]**

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

If a Task with the proper rights calls [ShutdownAllCores](#page-192-6), a signal is sent to all other cores to induce the shutdown procedure. Once the shutdown procedure has started on a core, interrupts and Tasks are not further processed, and no scheduling will take place, therefore it makes no sense to activate any Task, however no error will be generated. It is in the responsibility of the application developer/system integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling [ShutdownAllCores](#page-192-6) (e.g. by means of the ECU state

During the shutdown procedure every core executes its OS-Application specific [Shut](#page-21-13)[downHook](#page-21-13) functions, followed by a synchronization point. After all cores have reached the synchronization point the global [ShutdownHook](#page-21-13) function is executed by all cores

**Figure 7.17: Example of a shutdown procedure**

dDuring the shutdown, the OS-Application specific [ShutdownHook](#page-21-13) shall be called on

93 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

dBefore calling the global [ShutdownHook](#page-21-13), all cores shall be synchronized.c

the core on which the corresponding OS-Application is bound.c

dThe global [ShutdownHook](#page-21-13) shall be called on all cores.c

<span id="page-93-0"></span>**7.9.6.2 Individual shutdown concept**

<span id="page-93-1"></span>**7.9.6.3 Shutdown in case of fatal internal errors**

<span id="page-93-2"></span>**7.9.7 OS service functionality (overview)**

Multi-Core functionality.

CheckISRMemoryAccess Unchanged CheckObjectAccess Unchanged CheckObjectOwnership Unchanged CheckTASKMemoryAccess Unchanged ClearEvent Unchanged

changed.

ment will not use it).

be shut down.c

If a Task calls [ShutdownOS](#page-21-12) the OS will be shut down on the core on which [Shut](#page-21-12)[downOS](#page-21-12) has been called. Every core shall be able to invoke [ShutdownOS](#page-21-12) . Similar to [StartOS](#page-21-10) this function will shutdown the individual core. To shutdown the whole ECU

Individual shutdown is not supported in AUTOSAR R4.x (AUTOSAR mode manage-

In multicore systems it can happen that a fatal internal OS error is detected only on

**[SWS\_Os\_00762]** dIn cases where the OS detects a fatal internal error all cores shall

Within this chapter we describe which existing single core AUTOSAR OS functionality has been extended. The following table gives an overview of all standard OS API

• **Extended**: The function that has been extended substantially to support special

• **Adapted**: the function required some minor changes but basically remains un-

functions. The column "Multi-Core support" contains one of the following values:

5

94 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• **Unchanged**: the behavior of the function has not changed.

• **New**: the function is a new AUTOSAR OS API-function.

ActivateTask Extended Cross core use shall be supported. CallTrustedFunction Adapted Function must be bound to the same core. CancelAlarm Extended Cross core use shall be supported. ChainTask Extended Cross core use shall be supported.

Service Multi-Core support Annotation

one core. In such cases a local shutdown of that core does not make sense.

[ShutdownOS](#page-21-12) has to be called on every core. The function will not return.

4

ControlIdle Unchanged Is allowed to be called from any core. DisableAllInterrupts Unchanged Works only on the same core. EnableAllInterrupts Unchanged Works only on the same core.

GetAlarm Extended Cross core use shall be supported. GetAlarmBase Extended Cross core use shall be supported.

GetApplicationState Extended Cross core use shall be supported.

GetScheduleTableStatus Extended Cross core use shall be supported.

GetTaskID Unchanged Works only on the same core. GetTaskState Extended Cross core use shall be supported.

IncrementCounter Adapted Cross core is not allowed.

ReleaseResource Adapted Nestable with spinlocks. ReleaseSpinlock New Release a spinlock.

ShutdownAllCores New Synchronized shutdown. ShutdownOS Extended Support for MC systems StartCore New Start additional core StartOS Extended Support for MC systems

StartScheduleTableAbs Extended Cross core use shall be supported. StartScheduleTableRel Extended Cross core use shall be supported.

StopScheduleTable Extended Cross core use shall be supported. SuspendAllInterrupts Unchanged Works only on the same core SuspendOSInterrupts Unchanged Works only on the same core

TerminateTask Adapted Check for unreleased spinlocks TryToGetSpinlock New Try to occupy a spinlock

TerminateApplication Extended Check for unreleased spinlocks. Cross core use shall be

5

95 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

supported.

ResumeAllInterrupts Unchanged Works only on the same core. ResumeOSInterrupts Unchanged Works only on the same core. Schedule Adapted Check for unreleased spinlocks SetAbsAlarm Extended Cross core use shall be supported SetEvent Extended Cross core use shall be supported. SetRelAlarm Extended Cross core use shall be supported

GetNumberOfActivatedCores New Number of cores running the AUTOSAR OS.

GetCoreID New ID of the current core. GetCounterValue Adapted Cross core is not allowed. GetElapsedValue Adapted Cross core is not allowed.

GetResource Adapted Nestable with spinlocks.

GetSpinlock New Occupy a spinlock.

Service Multi-Core support Annotation

GetActiveApplicationMode Unchanged

GetApplicationID Unchanged

GetEvent Unchanged GetISRID Unchanged

NextScheduleTable Unchanged

SetScheduleTableAsync Unchanged

StartScheduleTableSynchron Unchanged

SyncScheduleTable Unchanged

4

isOsStarted Adapted In case of multi-core it returns just the value for the core

Cat2 ISR

**Table 7.2: Gives an overview of changes to the OS Service Calles**

which called the service

Pre/- Post-TaskHook

Ok Ok Ok

Ok Ok Ok

Startup Hook

Shutdown Hook

Alarm Callback

[Pro](#page-223-4)[tec](#page-223-4)[tion-](#page-223-4)[Hook](#page-223-4)

inside trusted function

Error Hook

[GetCoreID](#page-185-6) Ok Ok Ok Ok Ok Ok Ok Ok Ok Ok

[GetSpinlock](#page-187-5) Ok Ok Ok [ReleaseSpinlock](#page-188-7) Ok Ok Ok [TryToGetSpinlock](#page-190-4) Ok Ok Ok

[ShutdownAllCores](#page-192-6) Ok Ok Ok Ok Ok **Table 7.3: Allowed Calling Context for OS Service Calls**

dAll functions that are not allowed to operate cross core shall return E\_OS\_CORE in

[GetTaskID](#page-21-30) can be called both from Task and Category 2 ISR level. When called from an interrupt routine, on Single-Core systems, [GetTaskID](#page-21-30) returns either the interrupted

Note: All types of interrupts can only be disabled on the local core. This implies that the interrupt flags on other cores remain in their current state. Scheduling continues

96 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

extended status if called with parameters that require a cross core operation.c

Task or indicates that no Task is running. On Multi-Core systems it

on the other cores. Running ISRs on other cores continue executing.

• indicates that no Task is running on the core or,

• returns the ID of the interrupted Task on the core.

Service Multi-Core support Annotation

Service Task Cat1

[GetNumberOfActivated-](#page-184-3)

[GetNumberOfActivated-](#page-184-3)

<span id="page-95-2"></span>**[SWS\_Os\_00589]**

<span id="page-95-0"></span>**7.9.8 GetTaskID**

<span id="page-95-1"></span>**7.9.9 Interrupt disabling**

[Cores](#page-184-3)

[Cores](#page-184-3)

[StartCore](#page-185-5)

WaitEvent Adapted Check for unreleased spinlocks

ISR

*Upstream requirements:* [SRS\\_Os\\_80013,](#page-32-2) [SRS\\_BSW\\_00459](#page-30-11)

<span id="page-96-0"></span>**7.9.9.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

dThe OS service [DisableAllInterrupts](#page-21-15) shall only affect the core on which it is

dThe OS service [EnableAllInterrupts](#page-21-16) shall only affect the core on which it is

dThe OS service [SuspendAllInterrupts](#page-21-17) shall only affect the core on which it is

dThe OS service [ResumeAllInterrupts](#page-21-18) shall only affect the core on which it is

dThe OS service [SuspendOSInterrupts](#page-21-25) shall only affect the core on which it is

dThe OS service [ResumeOSInterrupts](#page-21-26) shall only affect the core on which it is

Task activation shall be extended to work across cores. This document will not specify any implementation details. This functions timing behavior can be slower when working across cores. If a Task has to be activated on another core, a scheduling decision is

97 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

necessary on that core. If the core has not been started an error is generated.

<span id="page-96-2"></span>**[SWS\_Os\_00590]**

<span id="page-96-3"></span>**[SWS\_Os\_00591]**

<span id="page-96-4"></span>**[SWS\_Os\_00592]**

<span id="page-96-5"></span>**[SWS\_Os\_00593]**

<span id="page-96-6"></span>**[SWS\_Os\_00594]**

<span id="page-96-7"></span>**[SWS\_Os\_00595]**

<span id="page-96-1"></span>**7.9.10 Task activation**

called.c

called.c

called.c

called.c

called.c

called.c

<span id="page-97-0"></span>**7.9.10.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80015](#page-32-8)

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

plished on the remote core.c

another core, as long as the assigned access rights allow it.c

dIt shall be possible to activate a Task that is part of an OS-Application located on

dThe call of [ActivateTask](#page-21-20) across cores shall behave synchronously, i.e. a call returns after the Task has been activated or an error has been detected. It shall not be possible to continue execution on the calling core before [ActivateTask](#page-21-20) is accom-

dIn case of an error when calling [ActivateTask](#page-21-20) across cores, the error handler shall

dThe operating system shall provide an asynchronous version of [ActivateTask](#page-21-20) which does not return errors to the caller, but only calls the (global) error hook (if

Task chaining shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working across cores. If a Task has to be activated on another core, a scheduling decision is necessary on that core. If the core has not been activated, an error is generated.

98 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

be called on the core on which [ActivateTask](#page-21-20) was originally called.c

configured). The function name shall be [ActivateTaskAsyn](#page-202-3).c

<span id="page-97-2"></span>**[SWS\_Os\_00596]**

<span id="page-97-3"></span>**[SWS\_Os\_00598]**

<span id="page-97-4"></span>**[SWS\_Os\_00599]**

<span id="page-97-5"></span>**[SWS\_Os\_00816]**

<span id="page-97-1"></span>**7.9.11 Task Chaining**

<span id="page-98-0"></span>**7.9.11.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80015](#page-32-8)

other core, as long as the assigned access rights allow it.c

other core, as long as the assigned access rights allow it.c

called on the core on which [SetEvent](#page-21-21) was originally called.c

dIt shall be possible to chain a Task that is part of an OS-Application located on an-

[SetEvent](#page-21-21) shall be extended to work across cores. This document will not specify any implementation details. This function's timing behavior can be slower when working

dIt shall be possible to set an Event that is part of an OS-Application located on an-

dThe call of [SetEvent](#page-21-21) across cores shall behave synchronously, i.e. a call returns after the Event has been set or an error has been detected. It shall not be possible to continue execution on the calling core before [SetEvent](#page-21-21) is accomplished on the

dIn case of an error when calling [SetEvent](#page-21-21) across cores, the error handler shall be

dThe operating system shall provide an asynchronous version of [SetEvent](#page-21-21) which does not return errors to the caller, but only calls the (global) error hook (if configured).

99 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

across cores. If the core has not been activated, an error is generated.

<span id="page-98-3"></span>**[SWS\_Os\_00600]**

<span id="page-98-1"></span>**7.9.12 Event setting**

<span id="page-98-2"></span>**7.9.12.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80016](#page-32-9)

*Upstream requirements:* [SRS\\_Os\\_80016](#page-32-9)

*Upstream requirements:* [SRS\\_Os\\_80016](#page-32-9)

*Upstream requirements:* [SRS\\_Os\\_80016](#page-32-9)

The function name shall be [SetEventAsyn](#page-203-3).c

<span id="page-98-4"></span>**[SWS\_Os\_00602]**

<span id="page-98-5"></span>**[SWS\_Os\_00604]**

remote core.c

<span id="page-98-6"></span>**[SWS\_Os\_00605]**

<span id="page-98-7"></span>**[SWS\_Os\_00817]**

<span id="page-99-0"></span>**7.9.13 Activating additional cores**

Tables) the OS automatically starts.

details can be found in chapter [7.9.4.](#page-87-1)

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

E\_OS\_ACCESS in extended status.c

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

modes defined in the AUTOSAR mode management.

*Upstream requirements:* [SRS\\_Os\\_80006,](#page-32-5) [SRS\\_Os\\_80013](#page-32-2)

d[StartOS](#page-21-10) shall start the OS on the core on which it is called.c

[StartupHook](#page-21-11)s, and shall enter an endless loop on every core.c

<span id="page-99-2"></span>**7.9.14.1 Requirements**

<span id="page-99-3"></span>**[SWS\_Os\_00606]**

<span id="page-99-4"></span>**[SWS\_Os\_00607]**

<span id="page-99-5"></span>**[SWS\_Os\_00608]**

<span id="page-99-1"></span>**7.9.14 Start of the OS**

[7.9.5](#page-91-0)

The mechanism by which additional cores can be activated as described in section

It is necessary to extend the functionality of [StartOS](#page-21-10). This is because [StartOS](#page-21-10) is

Operating System through the call parameter of StartOS(AppMode).The application mode defines which of the configured (startup) objects (Tasks, Alarms, Schedule

On a Multi-Core system all cores shall run in the same application mode. If [StartOS](#page-21-10) is called with the Appmode DONOTCARE, the AppMode of the other cores is used. At

If the application mode is the same on all cores, [StartOS](#page-21-10) will proceed its task. More

dThe AUTOSAR specification does not support the activation of AUTOSAR cores after calling [StartOS](#page-21-10) on that core. If [StartCore](#page-185-5) is called after [StartOS](#page-21-10) it shall return with

dIf more than one core calls [StartOS](#page-21-10) with an AppMode other than DONOTCARE, the AppModes shall be the same. [StartOS](#page-21-10) shall check this at the first synchronization point. In case of violation, [StartOS](#page-21-10) shall not start the scheduling, shall not call any

<span id="page-99-6"></span><sup>4</sup>This is the application mode of the Operating System and shall not be confused by other application

100 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

called once on each core. The user provides the so called application mode [4](#page-99-6)

least one core has to define an AppMode other than DONOTCARE.

AUTOSAR CP R24-11

to the

<span id="page-100-2"></span>**[SWS\_Os\_00609]**

<span id="page-100-3"></span>**[SWS\_Os\_00610]**

<span id="page-100-4"></span>**[SWS\_Os\_00611]**

the IOC.c

<span id="page-100-5"></span>**[SWS\_Os\_00830] DRAFT**

<span id="page-100-0"></span>**7.9.15 Task termination**

<span id="page-100-1"></span>**7.9.15.1 Requirements**

<span id="page-100-6"></span>**[SWS\_Os\_00612]**

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

occupied spinlock an error is returned.

the behavior is undefined in standard status.

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

core(s) (differing from DONOTCARE) shall be used.c

dIf [StartOS](#page-21-10) is called with the AppMode DONOTCARE the application mode of the other

dIf the IOC is configured, [StartOS](#page-21-10) shall initialize the data structures of the IOC.c

dIf the IOC is configured and the OS Generator is invoked in "Default mode", [StartOS](#page-21-10) shall invoke the [IocInit](#page-206-3) (See [\[SWS\\_Os\\_00835\]](#page-119-4)) to initialize the data structures of

The termination of Tasks requires an additional check: It is not allowed to terminate a Task while a spinlock is occupied. If [TerminateTask](#page-21-19) / [ChainTask](#page-21-23) is called with an

If [TerminateTask](#page-21-19) (or [ChainTask](#page-21-23)) is called while the calling Task holds a spinlock,

dIn extended status [TerminateTask](#page-21-19) / [ChainTask](#page-21-23) shall return with an error (

101 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_SPINLOCK), which can be evaluated in the application.c

dAt least one core shall define an AppMode other than DONOTCARE.c

<span id="page-101-3"></span>**[SWS\_Os\_00613]**

Application is terminated.c

the termination is completed.

<span id="page-101-1"></span>**7.9.16.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-101-2"></span>**7.9.17 Shutdown of the OS**

<span id="page-101-4"></span>**[SWS\_Os\_00614]**

<span id="page-101-5"></span>**[SWS\_Os\_00615]**

pleted.c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-101-0"></span>**7.9.16 Termination of OS-Applications**

error handling, no calls to the [ErrorHook](#page-21-24) are made.

occupied a spinlock. If so, the spinlocks shall be released.c

dSpinlocks occupied by Tasks that are terminated in response to a protection hook shall be automatically released. This applies also to the case in which an OS-

Similar to Tasks an OS-Application cannot be terminated while any of its Tasks occupy a spinlock. In such cases, the lock is automatically released. To avoid an avalanche of

It might be possible that [TerminateApplication](#page-182-2)(A) is called in parallel from different cores. The implementation has to support such a call pattern by executing the first arriving call of [TerminateApplication](#page-182-2)(A)and ignoring any subsequent calls until

d[TerminateApplication](#page-182-2) shall check if any of the Tasks in the OS-Application have

dIf [TerminateApplication](#page-182-2)(A) is called in parallel from different cores, the [OsAp](#page-249-1)[plication](#page-249-1) A is terminated by the first call, any subsequent calls will return with E\_OK in standard and extended status without doing anything, until the termination is com-

Every core shall be able to invoke shutdown by using the [ShutdownOS](#page-21-12) function. By

If the user wants to shutdown all cores (more or less in parallel) [ShutdownAllCores](#page-192-6)

102 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

calling [ShutdownOS](#page-21-12) only the calling core will enter the shutdown procedure.

shall be used. [ShutdownOS](#page-21-12) and [ShutdownAllCores](#page-192-6) will not return.

The OS service [ShutdownOS](#page-21-12) is not used by the AUTOSAR mode management in AUTOSAR R4.0. The function is offered for users that run the OS on cores without

d[ShutdownOS](#page-21-12) shall be callable from each core running an AUTOSAR OS.c

dThe OS shall not start Tasks of an OS-Application once the shutdown procedure has

dThe AUTOSAR OS function [ShutdownOS](#page-21-12) shall be callable in parallel on multiple

d[ShutdownOS](#page-21-12) shall release all spinlocks which are occupied by the calling core.c

d[ShutdownAllCores](#page-192-6) shall be callable from each core running an AUTOSAR OS.c

The Event waiting mechanism must be adapted to the new Multi-Core spinlock func-

103 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

RTE and without mode management.

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

<span id="page-102-1"></span>**7.9.18 Waiting for Events**

been entered on a particular core.c

*Upstream requirements:* [SRS\\_Os\\_80001,](#page-32-1) [SRS\\_Os\\_80007](#page-32-7)

d[ShutdownOS](#page-21-12) shall shutdown the core on which it was called.c

<span id="page-102-0"></span>**7.9.17.1 Requirements**

<span id="page-102-2"></span>**[SWS\_Os\_00616]**

<span id="page-102-3"></span>**[SWS\_Os\_00617]**

<span id="page-102-5"></span>**[SWS\_Os\_00618]**

<span id="page-102-6"></span>**[SWS\_Os\_00619]**

<span id="page-102-7"></span>**[SWS\_Os\_00620]**

<span id="page-102-4"></span>**[SWS\_Os\_00621]**

cores.c

tionality:

A Task might be de-scheduled when calling [WaitEvent](#page-21-6), in which case it would not be able to release the spinlock. [WaitEvent](#page-21-6) must therefore check if the calling Task holds a spinlock. As with Resources, spinlocks cannot be occupied by Tasks in wait

dThe AUTOSAR Operating System [WaitEvent](#page-21-6) API service shall check if it has been called while the calling Task has occupied a spinlock. In extended status an error

Functions can be declared as trusted as part of an OS-Application. They can then only be executed through the [CallTrustedFunction](#page-162-2) API function. Assuming that the access rights are configured accordingly, a Task from OS-Application A can call a

On a Multi-Core system, these trusted function calls from one OS-Application to an-

dThe OS API function [CallTrustedFunction](#page-162-2) shall return E\_OS\_ACCESS in extended status if the target trusted function is part of an OS-Application on another

The [Schedule](#page-21-31) API service must be adapted to the new Multi-Core spinlock function-

104 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

A Task shall not actively force a de-scheduling while it occupies spinlocks.

E\_OS\_SPINLOCK shall be returned and the Task shall not enter the wait state.c

state.

<span id="page-103-0"></span>**7.9.18.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-103-1"></span>**7.9.19 Calling trusted functions**

trusted function from OS-Application B.

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

ality in the same manner as [WaitEvent](#page-21-6).

<span id="page-103-3"></span>**7.9.20 Invoking reschedule**

other are limited to the same core.

<span id="page-103-2"></span>**7.9.19.1 Requirements**

<span id="page-103-4"></span>**[SWS\_Os\_00623]**

core.c

<span id="page-103-5"></span>**[SWS\_Os\_00622]**

<span id="page-104-0"></span>**7.9.20.1 Requirements**

<span id="page-104-1"></span>**7.9.21 Resource handling**

against access from different cores.

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

violated. No other functionality shall be performed.c

their own instance of RES\_SCHEDULER at the same time.c

no effect on the scheduling on any other core.c

any other configured resource.c

<span id="page-104-3"></span>**[SWS\_Os\_00801]**

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

dThe AUTOSAR Operating System [Schedule](#page-21-31) API service shall check if it has been called while the calling Task has occupied a spinlock. In extended status an error

The [GetResource](#page-21-27) function allows mutual exclusion between Tasks on the same core. The OS generator shall check offline that the Tasks are not on different cores.(see

The priority ceiling protocol (used by [GetResource](#page-21-27)) temporarily changes the priority of a Task. Such an approach fails on Multi-Core systems as the priorities are local to each core. Therefore the ceiling protocol is not sufficient to protect a critical section

dIf Spinlocks and Resources are locked by a Task/ISR they have to be unlocked in strict LIFO order. [ReleaseResource](#page-21-22) shall return E\_OS\_NOFUNC if the unlock order is

**[SWS\_Os\_00851]** dIf [OsUseResScheduler](#page-280-0) is TRUE, the OS generation tool shall

**[SWS\_Os\_00852]** dIt shall be possible for tasks running on different cores to occupy

**[SWS\_Os\_00853]** dThe ceiling priority of each instance of RES\_SCHEDULER shall prevent the execution of any other task on the core on which it is occupied but shall have

**[SWS\_Os\_00854]** dIf [OsUseResScheduler](#page-280-0) is FALSE AND the configuration contains a resource called RES\_SCHEDULER, the configured resource shall behave the same as

105 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

create a virtual instance of RES\_SCHEDULER for each configured core.c

E\_OS\_SPINLOCK shall be returned and the scheduler shall not be called.c

[7.9.29\)](#page-115-0) and the [GetResource](#page-21-27) function will check this requirement online.

<span id="page-104-2"></span>**[SWS\_Os\_00624]**

**[SWS\_Os\_00855]** dIt shall be possible to configure a LINKED resource that links to RES\_SCHEDULER. In a multi-core configuration with [OsUseResScheduler](#page-280-0)=TRUE, the linkage shall be to the instance of RES\_SCHEDULER on the core to which the

Every HW assigns a unique physical Id to a core. The physical core Id is the only way to distinguish between cores. The physical core Ids of a µC are not necessarily

The SW requires a mechanism to identify a core, e.g. to use core specific variables. Because the physical core Id usually cannot be used as a direct array index for core specific variables, a logical CoreID is necessary to map physical core Ids to array indexes. In the SW it is not necessary to know the physical core Id, the logical CoreID

The mapping of OS-Applications and other SW objects to cores is specified in the configuration files. All such mappings shall be HW independent and therefore shall not

The function [GetCoreID](#page-185-6) internally maps the physical core Id to the logical CoreID. The value is defined in the configuration parameter EcucCoreId. [GetCoreID](#page-185-6) can be

dThe AUTOSAR Operating System API function [GetCoreID](#page-185-6) shall be callable before

dAn implementation shall define a set of constants OS\_CORE\_ID\_<No> of the type

dAn implementation shall offer a constant OS\_CORE\_ID\_MASTER of the type [CoreI-](#page-158-3)

106 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[CoreIdType](#page-158-3) with <No> a value from 0 to [OsNumberOfCores](#page-277-1)-1.c

LINKED resource is assigned.c

either a C function or a macro.

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

[dType](#page-158-3) that refers to the master core.c

<span id="page-105-1"></span>**7.9.22.1 Requirements**

<span id="page-105-4"></span>**[SWS\_Os\_00625]**

<span id="page-105-2"></span>**[SWS\_Os\_00627]**

<span id="page-105-3"></span>**[SWS\_Os\_00628]**

[StartOS](#page-21-10).c

consecutive and do not necessarily start with zero.

be based on the physical core Id but on the logical CoreID.

<span id="page-105-0"></span>**7.9.22 The CoreID**

is sufficient.

<span id="page-106-0"></span>**7.9.23 Counters, background & rationale**

<span id="page-106-1"></span>**7.9.24 Multi-Core restrictions on Counters**

OS-Application Y if X and Y are assigned to different cores.

specific constants.

or different cores.

**and ISRs**

A Counter is represented by a counter value, measured in "ticks", and some counter

Similarly to Single-Core situation, each operating system (on each core) offers at least one Counter that is derived from a timer. Therefore, it is possible to define several Counters which belong to different OS-Applications and either resides on the same

**Figure 7.18: Examples of allowed configurations for Counters, Alarms, Schedule-tables**

The AUTOSAR OS can only increment Counters on the core on which it resides. A Counter which is assigned to an OS-Application X cannot be incremented by an

107 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-107-0"></span>**7.9.24.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

sion becomes necessary.

There are two different reasons for these restrictions:

dA Counter belonging to an OS-Application shall be incremented by the core on which the OS-Application resides. The Counter shall not be incremented by other cores.c

dIt shall not be allowed to drive a ScheduleTable from a Counter, which is assigned

dIt shall not be allowed to drive an Alarm from a Counter, which is assigned to a

• Race conditions can occur when cross-core modification of Counter is allowed

• The core which is incrementing the Counter has to check if Alarms which are based on the Counter have expired. Handling of expired Alarms is more complex when different cores manipulate the same Alarms, because mutual exclu-

108 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

(one core waits for a Counter to be modified by another core).

<span id="page-107-1"></span>**[SWS\_Os\_00629]**

<span id="page-107-2"></span>**[SWS\_Os\_00630]**

to a different core.c

<span id="page-107-3"></span>**[SWS\_Os\_00631]**

different core.c

**Figure 7.19: Example of disallowed configurations for Counters, Alarms, Schedule-**

Counters are used to drive Alarms and ScheduleTables. To synchronize Alarms and ScheduleTables that reside on different cores, the corresponding Counters have to be synchronized. For example, if the hardware supports this, it is possible that corresponding free running hardware counters on different cores use the same timer (same counter value maintained by the peripheral) and therefor provide the same timebase on different cores. Software Counters can then get advanced by alarms attached to these core local corresponding hardware counters, e.g. to drive synchronized ScheduleTables on different cores. The quality of the synchronicity depends on the

109 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**tables and Call-backs**

<span id="page-108-0"></span>**7.9.25 Synchronization of Counters**

hardware architecture and on the system configuration. .

The Alarm mechanism of the AUTOSAR Operating System provides services to activate Tasks, set Events, increment Counters, or call an Alarm call-back ([OsAlarm-](#page-247-1)

As stated above, Alarms can only be bound to a Counter which resides on the same core. Tasks can be activated and Events can be set with an Alarm action regardless of the core to which the Task is bound. The access rights defined by OS-Applications have to be respected, however. Additionally it shall be allowed to manipulate Alarms when they are bound to other cores. The API-services [SetRelAlarm](#page-21-14), [SetAbsAlarm](#page-21-32), and [CancelAlarm](#page-21-33) can be used to manipulate parameters of Alarms on other cores.

dIf an Alarm expires, it shall be allowed to activate a Task on a different core.c

dIf an Alarm expires, it shall be allowed to set an Event on a different core.c

dThe AUTOSAR Operating System shall process an Alarm on the core on which its

dAlarm callbacks shall be executed on the core to which the Alarm is bound. This is only applicable to SC1 systems, because otherwise Alarm Callback are not allowed

110 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

d[SetRelAlarm](#page-21-14) shall also work on an Alarm that is bound to another core.c

<span id="page-109-0"></span>**7.9.26 Alarms**

[CallbackName](#page-247-1)).

<span id="page-109-1"></span>**7.9.26.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

corresponding OS-Application resides.c

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

<span id="page-109-4"></span>**[SWS\_Os\_00632]**

<span id="page-109-5"></span>**[SWS\_Os\_00633]**

<span id="page-109-6"></span>**[SWS\_Os\_00634]**

<span id="page-109-2"></span>**[SWS\_Os\_00635]**

([\[SWS\\_Os\\_00242\]](#page-36-2)).c

<span id="page-109-3"></span>**[SWS\_Os\_00636]**

<span id="page-110-2"></span>**[SWS\_Os\_00637]**

<span id="page-110-3"></span>**[SWS\_Os\_00638]**

<span id="page-110-4"></span>**[SWS\_Os\_00639]**

<span id="page-110-5"></span>**[SWS\_Os\_00640]**

<span id="page-110-0"></span>**7.9.27 ScheduleTables**

resides on the same core.

<span id="page-110-1"></span>**7.9.27.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

which the ScheduleTables residesc

one upon which the ScheduleTables resides.c

<span id="page-110-6"></span>**[SWS\_Os\_00641]**

<span id="page-110-7"></span>**[SWS\_Os\_00642]**

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

d[SetAbsAlarm](#page-21-32) shall also work on an Alarm that is bound to another core.c

d[CancelAlarm](#page-21-33) shall also work on an Alarm that is bound to another core.c

d[GetAlarmBase](#page-21-34) shall also work on an Alarm that is bound to another core.c

Similarly to Alarms, ScheduleTables can be used to activate Tasks and set Events. As with Alarms, a ScheduleTable can only be bound to a Counter which

To simplify system startup, it should be possible to start ScheduleTables on other cores. The system designer is responsible for the correct handling of ScheduleTa-

dA ScheduleTable shall be able to activate a Task bound on a core other than the

dA ScheduleTable shall be able to set an Event on a core other than the one upon

111 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

d[GetAlarm](#page-21-35) shall also work on an Alarm that is bound to another core.c

bles. For example, ScheduleTables can be controlled from one core.

<span id="page-111-1"></span>**[SWS\_Os\_00643]**

<span id="page-111-5"></span>**[SWS\_Os\_00644]**

<span id="page-111-2"></span>**[SWS\_Os\_00645]**

<span id="page-111-3"></span>**[SWS\_Os\_00646]**

<span id="page-111-4"></span>**[SWS\_Os\_00647]**

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80018](#page-33-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

Applications residing on other cores.c

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

<span id="page-111-0"></span>**7.9.28 The spinlock mechanism**

which are implementation specific.

System returns an error.

are configured offline.

OS-Applications residing on other cores.c

OS-Applications residing on other cores.c

which its corresponding OS-Application resides.c

dThe AUTOSAR Operating System shall process a ScheduleTable on the core on

dThe API call [StartScheduleTableAbs](#page-170-1) shall be able to start ScheduleTables of

dThe API call [StartScheduleTableRel](#page-169-1) shall be able to start ScheduleTables of

dThe API call [StopScheduleTable](#page-171-1) shall be able to stop ScheduleTables of OS-

dThe API service [GetScheduleTableStatus](#page-177-2) shall be able to get the status of a

With the Multi-Core concept, a new mechanism is needed to support mutual exclusion for Tasks on different cores. This new mechanism shall not be used between Tasks on the same core because it makes no sense. In such cases the AUTOSAR Operating

A *SpinlockType*, which is similar to OSEK's [ResourceType](#page-21-36), shall be used. Spinlocks

A spinlock is a busy waiting mechanism that polls a (lock) variable until it becomes available. Typically, this requires an atomic *test and set* functionality, the details of

112 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ScheduleTable that is part of an OS-Application residing on a different core.c

Once a lock variable is occupied by a Task/Category 2 ISR, other Tasks/Category 2 ISRs on other cores shall be unable to occupy the lock variable. The spinlock mechanism will not de-schedule these other Tasks while they poll the lock variable. However it might happen that a Task/ISR with a higher priority becomes ready while the lock variable is being polled. In such cases the spinning Task will be interfered. This is

<span id="page-112-0"></span>**Figure 7.20: A deadlock situation caused by interference, the high priority Task spins indefinitely because the low priority Task has occupied the spinlock. In such cases the**

A user can protect a Task against such a situation by, for example, rapping the spinlock with [SuspendAllInterrupts](#page-21-17), so that it cannot be interfered by other Tasks. The

A second deadlock situation can be created by nested spinlocks calls, as illustrated in

<span id="page-112-1"></span>**Figure 7.21: This figure shows a typical deadlock caused by two spinlocks taken in**

To avoid deadlocks it is not allowed to nest different spinlocks. Optionally if spinlocks shall be nested, a unique order has to be defined. Spinlocks can only be taken in this order whereas it is allowed to skip individual spinlocks. Cycles are not allowed within

113 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

OS can do this automatically for the caller - see [OsSpinlockLockMethod](#page-298-0).

**second [GetSpinlock](#page-187-5) call will return with an error.**

**different order by Tasks on two different cores**

the defined order. This is illustrated in figure [7.22.](#page-113-4)

illustrated in figure [7.20.](#page-112-0)

figure [7.21.](#page-112-1)

<span id="page-113-4"></span>**Figure 7.22: Usage of spinlocks**

This figure [7.22](#page-113-4) shows an example in which two Tasks have access to a set of spinlocks S1 – S6. It is allowed to occupy the spinlocks in the predefined order and it is allowed to skip spinlocks. If multiple spinlocks are occupied at the same time, locking

The spinlock mechanism is not deadlock free by itself. The order in which spinlocks from Tasks/ISRs are requested has to be mentioned in the configuration description.

Note: AUTOSAR does not prescribe which algorithms are used to implement spinlocks. Since users may want to analyze the timing behavior (e.g. lock times) an implementa-

dThe AUTOSAR Operating System shall provide a spinlock mechanism that works

dThe AUTOSAR Operating System shall provide a [GetSpinlock](#page-187-5) function which occupies a spinlock. If the spinlock is already occupied, [GetSpinlock](#page-187-5) shall keep on

114 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

and unlocking has to occur in strict LIFO order

tion shall document the real behavior.

<span id="page-113-0"></span>**7.9.28.1 Requirements**

<span id="page-113-1"></span>**[SWS\_Os\_00648]**

<span id="page-113-2"></span>**[SWS\_Os\_00649]**

<span id="page-113-3"></span>**[SWS\_Os\_00650]**

across cores.c

If a Task occupies a spinlock, scheduling shall be restricted.

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

d[GetSpinlock](#page-187-5) shall be callable from Task level.c

trying to occupy the spinlock until it succeeds.c

<span id="page-114-7"></span>**[SWS\_Os\_00651]**

<span id="page-114-0"></span>**[SWS\_Os\_00652]**

<span id="page-114-1"></span>**[SWS\_Os\_00653]**

<span id="page-114-2"></span>**[SWS\_Os\_00654]**

<span id="page-114-3"></span>**[SWS\_Os\_00655]**

<span id="page-114-4"></span>**[SWS\_Os\_00656]**

<span id="page-114-5"></span>**[SWS\_Os\_00657]**

<span id="page-114-6"></span>**[SWS\_Os\_00658]**

itself).c

turned.c

[GetSpinlock](#page-190-4) shall return.c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

d[GetSpinlock](#page-187-5) shall be callable from Category 2 ISR level.c

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

d[ReleaseSpinlock](#page-188-7) shall be callable from Category 2 ISR level.c

d[ReleaseSpinlock](#page-188-7) shall be callable from Task level.c

d[TryToGetSpinlock](#page-190-4) shall be callable from Task level.c

d[TryToGetSpinlock](#page-190-4) shall be callable from Category 2 ISR level.c

The behavior of [GetSpinlock](#page-187-5) is undefined if called from a category 1 ISR

dThe AUTOSAR Operating System shall provide a [TryToGetSpinlock](#page-190-4) function which occupies a spinlock. If the spinlock is already occupied by a Task, [TryTo-](#page-190-4)

dThe AUTOSAR Operating System shall provide a [ReleaseSpinlock](#page-188-7) function which releases an occupied spinlock. If the spinlock is not occupied an error shall be re-

dThe AUTOSAR Operating System shall generate an error if a Task tries to occupy a spinlock that is assigned to a Task/Category 2 ISR on the same core (including

115 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-115-1"></span>**[SWS\_Os\_00659]**

<span id="page-115-2"></span>**[SWS\_Os\_00660]**

<span id="page-115-3"></span>**[SWS\_Os\_00661]**

<span id="page-115-0"></span>**7.9.29 Offline checks**

in order to prevent deadlocks.

description editor are recommended.

[cessor](#page-299-0))c

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80018,](#page-33-2) [SRS\\_Os\\_80021](#page-33-1)

cores and stop the generation process with an error.

erator has to reject configurations that violate this rule.

parameter) or if no successor is configured.c

dThe AUTOSAR Operating System shall generate an error if an Category 2 ISR tries to occupy a spinlock that is assigned to a Task/Category 2 ISR on the same core.c

dA unique order in which multiple spinlocks can be occupied by a Task/Category 2 ISR on one core should be configurable in the AUTOSAR Operating System. This might be realized by the configuration item ([OsSpinlockSuccessor{](#page-299-0)NEXT\_SPINLOCK}) where NEXT\_SPINLOCK refers to the consecutive spinlock. (See [OsSpinlockSuc-](#page-299-0)

dThe AUTOSAR Operating System shall generate an error if a Task/Category 2 ISR on a core, where the same or a different Task/ISR already holds a spinlock, tries to seize another spinlock that has not been configured as a direct or indirect successor of the latest acquired spinlock (by means of the [OsSpinlockSuccessor](#page-299-0) configuration

AUTOSAR Resources cannot be shared between Tasks/ISRs on different cores. The OS generator has to check if a user tries to assign a Resource to Tasks on different

Counters cannot be accessed from OS-Applications on different cores. The OS gen-

The linked list of spinlocks must be free of cycles to allow correct nesting of spinlocks

The OS generator tool must check that an OS-Application does not get assigned to a non-existing core. Additional checks at configuration time, e.g. by an AUTOSAR

116 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-116-0"></span>**7.9.29.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

be incremented as an Alarm action.c

*Upstream requirements:* [SRS\\_Os\\_80013](#page-32-2)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80005](#page-32-4)

of these cores does not exist.c

<span id="page-116-1"></span>**7.9.30 Auto start Objects**

a Counter on a different core.c

by any Tasks or ISRs assigned to different cores.c

dThe OS generator tool shall return with an error if it detects a Resource referred to

dThe OS generator tool shall return with an error if an Alarm is assigned to a Counter

dThe OS generator tool shall return with an error if a Counter on a different core shall

dThe OS generator tool shall return with an error if a ScheduleTable is assigned to

dThe OS generator tool shall return with an error if the linked list of spinlocks is not free

dThe OS generator tool shall check the assignment of [OsApplication](#page-249-1)s (including the Tasks assigned to the [OsApplication](#page-249-1)) to cores and return an error in case any

Before scheduling starts the AUTOSAR Operating System[5](#page-116-8) activates all auto-start objects that are configured. This mechanism shall work similar on a Multi-Core system.

117 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-116-6"></span>**[SWS\_Os\_00662]**

<span id="page-116-3"></span>**[SWS\_Os\_00663]**

on a different core.c

<span id="page-116-4"></span>**[SWS\_Os\_00664]**

<span id="page-116-5"></span>**[SWS\_Os\_00665]**

<span id="page-116-7"></span>**[SWS\_Os\_00666]**

<span id="page-116-2"></span>**[SWS\_Os\_00667]**

of cycles.c

<span id="page-116-8"></span><sup>5</sup>StartOs

Before scheduling starts, the Multi-Core OS shall activate all configured auto-start objects on the respective core. Due to the fact that OS-Applications are defined as the locatable entity no further configuration container is required. Auto-start objects are

dThe AUTOSAR Operating System shall automatically activate all auto-start Tasks configured for the current AppMode, with respect to the core, before the initial start of

dThe AUTOSAR Operating System shall automatically activate all auto-start Alarms configured for the current AppMode, with respect to the core, before the initial start of

dThe AUTOSAR Operating System shall automatically activate all auto-start ScheduleTables configured for the current AppMode, with respect to the core, before the

The "IOC" is responsible for the communication between OS-Applications and in particular for the communication crossing core or memory protection boundaries. Its internal

118 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-117-1"></span>**7.10 Inter-OS-Application Communicator (IOC)**

IOC stands for Inter OS-Application Communicator.

functionality is closely connected to the Operating System.

already configured as part of an OS-Application.

<span id="page-117-0"></span>**7.9.30.1 Requirements**

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

initial start of the scheduling.c

<span id="page-117-2"></span>**7.10.1 Background & Rationale**

<span id="page-117-3"></span>**[SWS\_Os\_00668]**

the scheduling.c

<span id="page-117-4"></span>**[SWS\_Os\_00669]**

the scheduling.c

<span id="page-117-5"></span>**[SWS\_Os\_00670]**

**Figure 7.23: IOC overall view**

There are use cases where 1 to N IOC code instances needs to be generated on top of the OS code which is used by multiple different Software Clusters. As those Software Clusters use different IOC configurations, as a consequence the OS code shall not

To ensure compatibility between IOC and OS code, there is still a dependency in that it is necessary to use the same OS configuration for the generation of the different IOC code Instances. Furthermore, the OS and IOC code should be generated from an OS

include any code depending on a specific IOC configuration.

dThe IOC implementation shall be part of the Operating System

• Intra OS-Application communication: Always handled within the RTE

• Inter ECU communication: Already available via well-defined interfaces to the

**IOC mode**: This is the mode where the OS generator is invoked with a configuration

**OS mode**: This is the mode where the OS generator is invoked with a configuration

119 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The IOC is a third type of communication, in addition to

Generator coming from the same vendor.

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

communication stack (COM)

parameter to generate the IOC code only.

parameter to generate the OS code only.

<span id="page-118-0"></span>**[SWS\_Os\_00671]**

c

**Default mode**: This is the current behavior where the IOC code is generated along

dThe OS Generator shall provide configuration parameters allowing IOC communication code ("IOC mode") to be generated separately from OS code (("OS mode").c

[\[SWS\\_Os\\_00831\]](#page-119-0) means that the OS Generator shall be able to produce only OS code

dThe Operating System in the Host Software Cluster shall be able to handle multiple

dWhen the OS generator is invoked in "OS mode" it shall only generate the OS code. Thereby the OS code shall not include any code that depends on a specific IOC configuration, because different Clusters will use different IOC configurations with the same

Please note that it is mandatory to use the same OS configuration for the generation of the different IOC instances to ensure compatibility between the IOC and OS code.

dWhen the OS generator is invoked in "IOC mode" it shall only generate the IOC code. Thereby the name of the C module containing the generated IOC code shall be Ioc.c and the name of the header file containing the generated IOC APIs shall be Ioc.h.c

Requirements [\[SWS\\_Os\\_00833\]](#page-119-2) and [\[SWS\\_Os\\_00834\]](#page-119-3) ensure that OS and IOC can be generated independently from each other but linked together while building the ECU

dIf the IOC is configured, there shall be a function [IocInit](#page-206-3) responsible for the initial-

120 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

with OS code.

<span id="page-119-0"></span>**[SWS\_Os\_00831] DRAFT**

<span id="page-119-1"></span>**[SWS\_Os\_00832] DRAFT**

<span id="page-119-2"></span>**[SWS\_Os\_00833] DRAFT**

<span id="page-119-3"></span>**[SWS\_Os\_00834] DRAFT**

instance /Machine. ()

<span id="page-119-4"></span>**[SWS\_Os\_00835] DRAFT**

OS code.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

or only IOC code in a single invocation.

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

ization of the data structures of the IOC.c

IOC code Instances related to different Software Clusters.c

Memory protection boundaries are a characteristic of OS-Applications and special communication mechanisms are needed to cross them. Multi-Core systems may also

All AUTOSAR software, both BSW and software components, must belong to an OS-Application (see [7.9.3\)](#page-86-1), but not necessarily to the same one. It is expected that the BSW will be trusted code, but it shall be defined as one or more OS-Applications.

The IOC provides communication services between OS-Applications and in particular over core boundaries in Multi-Core systems. Because the cross-core communication is always an inter-OS-Application communication, the two mechanisms are combined. An inter OS-Application communication may not necessarily require a cross core com-

Communication between OS-Applications is expected to be more frequent than inter ECU communication. This would be the case when existing; closely related Software Components and their runnable entities are distributed to two or more cores to increase system performance. Meeting timing constraints is expected to become more difficult, when runnables which have been designed to run on a single core are distributed over

In systems with only one core, the IOC can be omitted completely, if just one OS-Application is available, or if no OS-Application uses memory protection mechanisms.

The IOC provides communication services which can be accessed by clients which need to communicate across OS-Application boundaries on the same ECU or Software

The RTE uses IOC services to communicate across such boundaries. All communication must be routed through the RTE on sender (or client) and on receiver (or server)

Direct access to IOC services by clients other than the RTE is currently not supported, but possible, if the client (e.g. a CDD) provides a hand written or generated IOC Configuration Description as specified and specific callback functions if necessary. Only

To keep the RTE as hardware independent as possible, all inter OS-Application and inter core communication mechanisms and implementation variants are encapsulated in the IOC. The IOC internal functionality is dependent on hardware architecture prop-

The IOC has to guarantee data consistency in inter OS-Application and inter core

121 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

sender/receiver communication is supported however by the IOC.

(Multi-Core systems) communication, this means in particular:

erties, in particular on the memory architecture.

The IOC does not provide standardized support for measurement of IOC channels.

need additional measures to make communication between cores safe.

munication, however.

several cores.

Cluster.

side.

<span id="page-120-0"></span>**7.10.2 IOC - General purpose**

• In queued communication the sequential order of communication operations shall remain unchanged. In the N:1 communication case, the order of the messages

• The content of all data sent in one communication operation shall remain unchanged, i.e. each communication operation shall be treated as atomic opera-

• The lock mechanism (interrupt locks; spinlocks; lock free implementation; ...) which is used by the IOC to guarantee the data consistency is not standardized.

The IOC provides sender-receiver (signal passing) communication only. The RTE (or adapted BSW modules in a future release of this specification) translates Client-Server

The IOC allows the transfer of one data item per atomic communication operation. A data item can either be a value for atomic basic data types or a reference for complex data structures. The data structure must be implemented as a single memory block, however. This way the data item can be transmitted in one piece. The IOC does not need to know the internal data structure. The basic memory address and length (which can be calculated from the type of the data item) is sufficient. The IOC does, e.g., not

Transferring more than one data item in one operation is also supported for 1:1 communication only. In this case several types and memory addresses have to be used by the IOC function. The advantage compared to sequential IOC calls is that mechanisms to open memory protection boundaries and to notify the receiver have to be executed just once. Additionally, all data items are guaranteed to be consistent, because they

The IOC provides both, unqueued (Last-is-Best, data semantics) or queued (First-In-First-Out, event semantics) communication operations. If present, the IOC internal

Each atomic communication operation gets specified individually by its own description block in a Configuration Description with regard to sender, receiver, data type(s),

122 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

invocations and response transmissions into Sender-Receiver communication.

1:1, N:1 and N:M (unqueued only) communication are supported by the IOC.

support a conversion of endianness between cores.

are transferred in one atomic operation.

queue has a configurable length.

notification, and queuing.

from the different sources is a property of the implementation.

tion.

<span id="page-121-0"></span>**7.10.3 IOC functionality**

<span id="page-121-1"></span>**7.10.3.1 Communication**

The IOC optionally notifies the receiver as soon as the transferred data is available for access on the receiver side, by calling a configured callback function which gets

A possible implementation is to trigger an interrupt (Category 2 ISR) mechanism to invoke the callback function from the ISR on receiver side, or to use a microcontroller supplied trap. The callback function shall be efficient and compact, because it is called

In certain cases, it might not be necessary to trigger an ISR to notify the receiver. The IOC generator can then select the appropriate IOC internal notification method based on the hardware architecture and other constraints. This might be more efficient than

The notification might be handled completely by the client of the IOC, e.g. when the RTE calls the IOC send function, and then notifies the receiver side RTE that new data are available from the IOC. In this case, the IOC is not affected at all by the details of

In case such alternative solutions prove to be more efficient, the IOC internal notifica-

The interface between RTE and IOC shall be similar to the interface between Software Components and the RTE, i.e. by generating specific interfaces for each communica-

This supports optimization methods (like function inlining or replacing function calls by macros) much better than standardized interfaces. Most of the optimization can be performed offline at code generation time instead of consuming valuable real-time

There is a unique set of IOC service APIs (at least to send and receive data) for each data communication specified in the IOC Configuration Description. Each service API gets generated and can be identified by a unique Id for each data communication. In

The same IOC service API and hence the same 1:1 communication can get used by more than one runnable inside the same SWC both on sender and on receiver side. However, the IOC functions are not reentrant, because otherwise e.g. spinlock errors could occur in case the IOC uses spinlocks in Multi-Core systems. The same IOC API must therefore only be called sequentially. This is no problem, if all runnable entities are scheduled within the same Task, otherwise the caller is responsible to guarantee that the same IOC API is not called again before it returns from a different invocation.

123 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

an ISR for communication between OS-Applications on the same core.

tion might get removed in future AUTOSAR releases.

tion operation instead of providing a generic API.

case of N:1 communication, each sender must use its own API.

<span id="page-122-0"></span>**7.10.3.2 Notification**

from within the ISR.

the notification mechanism.

<span id="page-122-1"></span>**7.10.4 IOC interface**

resources.

provided by the user of the communication.

Software Components may access the IOC only via RTE. Only the RTE decides which communication services to use to support the communication needs of Software Com-

Direct access to IOC services by BSW modules is not supported, but allowed for CDDs and other modules, if unavoidable. The clients have to provides a hand written or generated IOC Configuration Description as specified. In case of notification of the receiver, a specific callback function has to be specified and provided by the client.

The IOC may enter the privileged mode to cross the protection boundaries between OS-Applications. The IOC therefore has to be part of the OS. Note that functionality that is placed in the kernel context might be non-interruptible by Tasks or Category 2

The IOC send service writes data into a buffer located in a memory area which is shared with the receiving communication partners (This is one possible implementation example using shared memory). Depending on the hardware architecture and other constraints, different implementation options might be available within the IOC. These

The IOC ensures data consistency, i.e. there is a protection against concurrent access to the same data from all senders and the receiver for protection against inconsistent

In systems with shared memory, there can be a specific communication buffer for each data item in a memory section which is shared between the sending and receiving

If an IOC communication with event semantics (queued) is configured the length of the

Data element specific interfaces between RTE and IOC require extensive code generation. Instead of generating the IOC together with the RTE, a sequential code generation process is used, to separate generic RTE code generation and hardware dependent IOC code generation as much as possible. The following steps shall be performed:

• Step 1: Specify all information about the allocation of Software Components to

124 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

OS-Applications and cores in the ECU Configuration Description file.

behavior and data corruption. The implementation can be hardware dependent.

Only sender/receiver communication is supported however by the IOC.

This section gives some hints on possible IOC implementation options.

ISR. The functionality can be interrupted by Cat1 ISRs, however.

options shall be transparent to the client (RTE), however.

ponents.

<span id="page-123-0"></span>**7.10.5 IOC internal structure**

OS-Applications.

queue shall be defined.

<span id="page-123-1"></span>**7.10.6 IOC configuration and generation**

• Step 2: Generate the RTE. The RTE generator creates data element specific IOC services calls and the corresponding IOC Configuration Description blocks (XML

• Step 3: Generate the IOC code, according to the IOC Configuration Description (Step 2) while considering the hardware description files. Additionally, generate a header file (Ioc.h) for inclusion in RTE.c to provide definitions, function prototypes

Each atomic communication has to be specified in the IOC Configuration Description in a standardized XML format. There is one description block per communication op-

For each inter-OS-Application communication, the RTE generator creates one or more calls to an IOC function to send or receive data, and adds a corresponding description

There are possibly multiple sources which contribute to the IOC configuration (e.g., RTE, CDD). The main input will come from the RTE generator. Other sources for the IOC Configuration Description (not supported in this specification revision) might be BSW module configuration tools or non-AUTOSAR components, which are allowed to

In ECUs or Software Clusters with only one OS-Application, the IOC Configuration

**[SWS\_Os\_00824]** dAll the data allocated by the OS for the IOC communication shall

125 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• Name of callback function on receiver side in case of notification.

• Whether communication is queued or unqueued (last is best)

• In case of queued communication: Length of the queue

be wrapped with the memory allocation keywords mechanism

format) to specify the communication relations for each data element.

and macros.

• Unique identifier

• Sender properties

• Receiver properties

For details see chapter [10.3](#page-310-0)

use BSW services.

3

5

Description can be omitted.

<sup>2</sup> #include "Os\_MemMap.h"

<sup>7</sup> #include "Os\_MemMap.h"

<sup>4</sup> <IOC buffers>

block to the IOC Configuration Description.

<sup>1</sup> #define OS\_<IE>\_START\_SEC\_<sadm>

<sup>6</sup> #define OS\_<IE>\_STOP\_SEC\_<sadm>

• Data type(s)

eration specifying:

where <IE> is the shortName of the sending [OsApplication](#page-249-1) configured in [Os-](#page-314-0)[IocSendingOsApplicationRef](#page-314-0) of the respective [OsIocCommunication](#page-312-1) channel, and <sadm> is the shortName of the referred swAddrMethod, if configured in [OsMemoryMappingCodeLocationRef](#page-319-0) of the respective [OsIocDataProperties](#page-318-0) within the [OsIocCommunication](#page-312-1) channel. If the [OsMemoryMappingCodeLoca](#page-319-0)[tionRef](#page-319-0) is not defined the OS is permitted to select an appropriate swAddrMethod.c

This section describes two typical use cases that show how the IOC can support communication between OS-Applications. In both examples the OS-Applications are lo-

<span id="page-125-1"></span>**7.10.7.1 Example 1 - 1:1 sender/receiver communication without notification**

One Software Component sends data items in *event* semantics (queued) to another Software Component located on a different core. A runnable entity on the receiver side is invoked periodically (e.g. by an Alarm) and receives the data via RTE (see figure

Because the communication crosses core boundaries, the RTE invokes the IOC to

126 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-125-0"></span>**7.10.7 IOC integration examples**

transfer the data from core 0 to core 1.

Rte\_Send\_<port>\_<item> (..., <data>)

On the sending side, the

IocSend\_<Id> (<data>)

call is mapped to an

[7.24\)](#page-126-0).

call.

cated on different cores of a Multi-Core system.

<span id="page-126-0"></span>**Figure 7.24: IOC without notification**

In this example, the [IocSend](#page-207-2) service writes the data into a buffer, located in a shared

call to read data from the IOC internal queue. An additional queue within the RTE is

The IOC generator generates all the send and receive functions. The functions might

127 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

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

<span id="page-127-0"></span>**7.10.7.2 Example 2 - N:1 client/server communication with receiver notification**

One Software Component invokes a service operation that is provided by another Software Component located on a different core. A runnable entity on the receiver side is

The RTE realizes the service on client side by mapping the client/server call to a sender/receiver communication. Because the communication crosses core bound-

call to transmit the parameters over the IOC to the core hosting the server runnable.

<span id="page-127-1"></span>**Figure 7.25: IOC with notification by RTE**

After writing the data into the IOC internal queue buffer, the Rte\_Call function uses an OS call to notify the receiver by activating the server Task on the receiving core. This Task is provided by the RTE. This Task body is responsible for reading the data from the IOC buffer by calling [IocReceive](#page-215-0) function and for forwarding the data to the server runnable. Depending on the return value of the IOC function, the [IocReceive](#page-215-0)

128 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

aries, the RTE uses the IOC to transfer the data from Core 0 to Core 1.

**by RTE**

On the sending side, the

IocSend\_<Id> (<data>)

call is mapped to a

activated to calculate the result (see figure [7.25\)](#page-127-1).

Rte\_Call\_<port>\_<op> (..., <data>)

and server runnable calls might be repeated several times to empty the IOC internal

The result of the service on Core 1 is transferred back to the client on Core 0 in a

• Client/server communication. In this case the RTE has to provide services to map the server call into 1:1 sender/receiver communication for the server call and another sender/receiver communication to return the result to the client

• 1:1 communication, if the receiver does not poll for data periodically (In this case,

Some features are not supported by the first release of this specification, but might get

• In the future, the IOC will handle direct and efficient communication among BSW modules or between BSW modules and Software Components (via the RTE) located in different OS applications. Additional support of direct access from

• Other notification options (like activation of a specified Task on receiver side)

In order to customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled accordingly

> Scalability Class 2

5

2 8 2 8

129 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Scalability Class 3

Scalability Class 4

similar way. The communication path of the result is not displayed in figure [7.25.](#page-127-1)

• Sender/receiver communication with notification

BSW modules to IOC services will be added.

might be added later to the IOC.

with scalability classes, see [\[SWS\\_Os\\_00241\]](#page-129-2).

Class 1

<span id="page-128-1"></span>**7.11 System Scalability**

<span id="page-128-2"></span>**7.11.1 Background & Rationale**

Feature Scalability

Minimum number of Schedule

Tables supported

the solution in example 1 might have been more suitable)

• Queued or unqueued communication

This kind of port to port communication with notification by the RTE is suitable for:

queued buffer (if specified).

• N:1 communication.

<span id="page-128-0"></span>**7.10.8 Future extensions**

added in a later release:

4

**Table 7.4: Minimum requirements of scalability classes**

*Upstream requirements:* [SRS\\_Os\\_11012,](#page-31-9) [SRS\\_Os\\_11016](#page-31-10)

*Upstream requirements:* [SRS\\_Os\\_11012,](#page-31-9) [SRS\\_Os\\_11016](#page-31-10)

<span id="page-129-2"></span>**[SWS\_Os\_00241] Scalability classes**

Section

[Counter](#page-179-1)

[Value](#page-180-1), [GetElapsed-](#page-181-1)[Value](#page-181-1)

Chapter 7.7.4

Chapter 7.12

ScheduleTables Chapter 7.3 Yes Yes Yes Yes Stack Monitoring Chapter 7.5 Yes Yes Yes Yes [ProtectionHook](#page-223-4) Chapter 7.8 Yes Yes Yes

Service Protection Chapter 7.7.3 Yes Yes

?

[6](#page-129-3) ?

Feature Described in

Counter Interface [Increment-](#page-179-1)

SWFRT Interface [GetCounter-](#page-180-1)

Memory Protection Chapter 7.7.1,

OS-Applications Chapter 7.6,

<span id="page-129-4"></span><span id="page-129-3"></span><sup>6</sup>see [\[SWS\\_Os\\_00764\]](#page-87-6) <sup>7</sup>see [\[SWS\\_Os\\_00764\]](#page-87-6) 0 0 2 2

8 8 8 8

dIf an implementation of a lower scalability class supports features of higher classes then the interfaces for the features must comply with this Operating System software

> Scalability Class 2

Timing Protection Chapter 7.7.2 Yes Yes Timer(s) with high priority interrupt

5

130 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Chapter 7.4 Yes Yes Global time source

[7](#page-129-4) Yes Yes

Yes Yes Yes Yes

Yes Yes Yes Yes

Scalability Class 3 Scalability Class 4

Yes Yes MPU

Hardware requirements

Scalability Class 1

Chapter 7.1 Yes Yes Yes Yes

Minimum number of OS-Applications supported

Minimum number of software Counters supported

<span id="page-129-0"></span>**7.11.2 Requirements**

<span id="page-129-1"></span>**[SWS\_Os\_00240]**

specification.c

OSEK OS (all conformance classes)

Global

Support

Time/Synchronization

d

4

The Operating System module shall support the features according to this given table.

**[SWS\_Os\_00327]** dThe Operating System module shall always use extended status

Hook routines as defined in OSEK OS run at the level of the Operating System module and therefore can only belong to the trusted environment. Furthermore, these hook routines are global to the system (system-specific) and will probably be supplied by the

In AUTOSAR however, each OS-Application may have the need to execute application specific code e.g. initialize some hardware in its own additional (application-specific) startup hook. These are called application specific hook routines. In general the application specific hooks have the same properties as the hook routines described in the

**[SWS\_Os\_00439]** dThe Operating System module shall provide the OSEK error macros (OSError...()) to all configured error hooks AND there shall be two (like

**[SWS\_Os\_00060]** dIf an application-specific startup hook is configured for an OS-Application <App>, the Operating System module shall call StartupHook\_<App> on

**[SWS\_Os\_00226]** dThe Operating System module shall execute an application-

131 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

specific startup hook with the access rights of the associated OS-Application.c

in OIL) global configuration parameters to switch these macros on or off.c

OSEK OS specification. Differences are described below.

Chapter 7.7.5 Yes Yes (Non-)privileged Modes

[CallTrustedFunc-](#page-162-2)

in Scalability Class 3 and 4.c

<span id="page-130-0"></span>**7.12 Hook Functions**

ECU integrator.

<span id="page-130-2"></span>**7.12.2 Requirements**

startup of the Operating System module.c

**StartupHook**

<span id="page-130-1"></span>**7.12.1 Background & Rationale**

[tion](#page-162-2)

c

<span id="page-131-3"></span>**[SWS\_Os\_00236]** dIf both a system-specific and one (or more) application specific startup hook(s) are configured, the Operating System module shall call the system-

**[SWS\_Os\_00112]** dIf an application-specific shutdown hook is configured for an OS-Application <App>, the Operating System module shall call [ShutdownHook\\_<App>](#page-225-2)

**[SWS\_Os\_00225]** dThe Operating System module shall execute an applicationspecific shutdown hook with the access rights of the associated OS-Application.c

<span id="page-131-4"></span>**[SWS\_Os\_00237]** dIf both a system-specific and one (or more) application specific shutdown hook(s) are configured, the Operating System module shall call the system-

dWhen an error occurs AND an application-specific error hook is configured for the faulty OS-Application <App>, the Operating System module shall call that applicationspecific error hook ErrorHook\_<App> after the system specific error hook is called

**[SWS\_Os\_00085]** dThe Operating System module shall execute an application-

**[SWS\_Os\_00367]** dOperating System module's services which do not return a [Sta](#page-21-29)[tusType](#page-21-29) - except [ActivateTaskAsyn](#page-202-3) and [SetEventAsyn](#page-203-3) - shall not raise the error

On some MCU architectures, there are memory mapped hardware registers (peripheral area), which are only accessible in specific modes (e.g. in privileged mode). As long as a Tasks/ISRs is running with full hardware access they can directly access these

132 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

specific error hook with the access rights of the associated OS-Application.c

specific shutdown hook after the application-specific shutdown hook(s).c

specific startup hook before the application-specific startup hook(s).c

**ShutdownHook**

**ErrorHook**

<span id="page-131-2"></span>**[SWS\_Os\_00246]**

(if configured).c

hook(s).c

*Upstream requirements:* [SRS\\_Os\\_11013](#page-31-2)

<span id="page-131-0"></span>**7.13 Hardware peripheral access**

<span id="page-131-1"></span>**7.13.1 Background & Rationale**

on shutdown of the OS.c

registers. If memory protection is used by the Operating System, Task/ISRs of nontrusted Os-Applications cannot access such registers directly because this would be

To allow access to such registers even from non-trusted applications the Operating

In order to control the access to the registers the access has to be configured for each [OsApplication](#page-249-1). By this the Os can check during run-time if a caller has sufficient

The Operating System shall only execute access to peripheral registers via APIs Read

• parameter Address is in range of [OsPeripheralAreaStartAddress](#page-283-1) and [Os-](#page-282-0)

• the caller is configured to have sufficient rights ([OsPeripheralAreaAc-](#page-283-2)

133 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

recognized as a memory violation by the Operating System.

• [ReadPeripheral8](#page-194-3)

• [ReadPeripheral16](#page-194-4)

• [ReadPeripheral32](#page-195-1)

• [WritePeripheral8](#page-196-3)

• [WritePeripheral16](#page-196-4)

• [WritePeripheral32](#page-197-1)

• [ModifyPeripheral8](#page-198-3)

• [ModifyPeripheral16](#page-198-4)

• [ModifyPeripheral32](#page-199-1)

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6) dCheck access to peripheral registers

[PeripheralAreaEndAddress](#page-282-0)

• parameter Area is valid

[cessingApplication](#page-283-2)).

PeripheralX, WritePeripheralX and ModifyPeripheralX if :

<span id="page-132-0"></span>**7.13.2 Requirements**

<span id="page-132-1"></span>**[SWS\_Os\_00806]**

rights.

c

Systems offers the following APIs to read, write and modify registers:

<span id="page-133-3"></span>**[SWS\_Os\_00807]**

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

<span id="page-133-0"></span>**7.14 Interrupt source API**

<span id="page-133-1"></span>**7.14.1 Background & Rationale**

registers of category 2 ISRs.

for two different purposes:

source gets enabled again.

<span id="page-133-2"></span>**7.14.2 Requirements**

<span id="page-133-4"></span>**[SWS\_Os\_00808]**

calls.

new requests should be considered.

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

[ruptSource](#page-200-5) and [ClearPendingInterrupt](#page-201-2).c

dError handling of peripheral access API

If the Operating System detects an error (see [[\[SWS\\_Os\\_00806\]](#page-132-1)]) while executing a ReadPeripheralX, WritePeripheralX and ModifyPeripheralX the OS shall return the appropriate [StatusType](#page-21-29) and call the [ErrorHook](#page-21-24). Otherwise E\_OK shall be returned.c

The Operating System needs to guarantee the scheduling, wherefore it needs to be the only component which accesses the interrupt controller. Therefore it provides to other BSW/CDD components the interfaces [DisableInterruptSource](#page-200-4), [EnableInter](#page-200-5)[ruptSource](#page-200-5) and [ClearPendingInterrupt](#page-201-2) to give access to the interrupt control

The pair of [DisableInterruptSource](#page-200-4)/[EnableInterruptSource](#page-200-5) may be used

1. A specific interrupt should be masked for a short time (potentially to avoid data consistency problems). A masked request shall be served afterwards, once the interrupt

2. Interrupt requests of a specific source should be ignored for a specific time (potentially a longer time e.g. while the CAN driver sleeps). After enabling the source, only

dThe Operating System shall provide for each category 2 interrupt source ([OsIsr-](#page-270-1)[Category](#page-270-1) == CATEGORY\_2) the APIs [DisableInterruptSource](#page-200-4), [EnableInter-](#page-200-5)

[DisableInterruptSource](#page-200-4)/[EnableInterruptSource](#page-200-5) does not support nested

134 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-134-0"></span>**[SWS\_Os\_00809]**

<span id="page-134-1"></span>**[SWS\_Os\_00810]**

be returned.c

ing flag.c

<span id="page-134-2"></span>**[SWS\_Os\_00811]**

<span id="page-134-3"></span>**[SWS\_Os\_00812]**

<span id="page-134-4"></span>**[SWS\_Os\_00813]**

<span id="page-134-5"></span>**[SWS\_Os\_00814]**

interrupt controller.c

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

modifying the interrupt controller registers.c

ing the respective interrupt controller registers.c

dError handling of interrupt source control API

dNested calls of interrupt source control API

The Operating System shall return E\_OS\_NOFUNC (in EXTENDED status) in case [Dis](#page-200-4)[ableInterruptSource](#page-200-4) is called for an interrupt source which is already disabled or [EnableInterruptSource](#page-200-5) is called for an interrupt source which is already enabled.c

If the Operating System detects an error while executing a [DisableInterrupt-](#page-200-4)[Source](#page-200-4), [EnableInterruptSource](#page-200-5) and [ClearPendingInterrupt](#page-201-2) the OS shall return the appropriate [StatusType](#page-21-29) and call the [ErrorHook](#page-21-24). Otherwise E\_OK shall

dA call of [EnableInterruptSource](#page-200-5) shall enable the requested interrupt source by modifying the interrupt controller registers. Additionally it shall clear the interrupt pend-

dA call of [DisableInterruptSource](#page-200-4) shall disable the requested interrupt source by

dA call of [ClearPendingInterrupt](#page-201-2) shall clear the interrupt pending flag by modify-

dClearing of pending interrupts shall be restricted to clearing the pending flag in the

Note: This does not necessarily guarantee that the interrupt request is cleared successfully, i.e. the ISR may still be serviced afterwards. (This may happen due to racing conditions or as the request needs to be cleared in the requesting hardware unit also.)

135 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-135-0"></span>**7.15 Error classification**

sides those already defined in [\[2\]](#page-21-4))

An invalid address is given as a parameter to a

A stack fault detected via stack monitoring by the

Tasks terminates without a TerminateTask() or

A Task or Category 2 ISR exceeds its execution

A service of the OS is called inside an interrupt

A Task/Category 2 ISR arrives before its

d

service.

OS

ChainTask() call.

time budget

c

disable/enable pair.

timeframe has expired

perform these actions in the [ErrorHook](#page-21-24).

*Upstream requirements:* [SRS\\_BSW\\_00480](#page-30-12)

AUTOSAR BSW modules normally report their errors to Det (development errors) or Dem (production errors). The OS handles errors differently (see also [\[2\]](#page-21-4)) and does not report its errors to Dem/Det. If a reporting of errors to Dem/Det is needed the user can

The following table contains all error codes which might be reported from the OS (be-

*Type of error Related error code Error value*

A memory access violation occurred E\_OS\_PROTECTION\_MEMORY Assigned by

Core is not available E\_OS\_CORE Assigned by

Potential deadlock due to wrong nesting E\_OS\_NESTING\_DEADLOCK Assigned by

A Task/Category 2 ISR blocks for too long E\_OS\_PROTECTION\_LOCKED Assigned by

De-scheduling with occupied spinlock E\_OS\_SPINLOCK Assigned by

Service cannot be called. E\_OS\_SERVICEID Assigned by

A trap occurred E\_OS\_PROTECTION\_EXCEPTION Assigned by

Deadlock situation due to interference E\_OS\_INTERFERENCE\_DEADLOCK Assigned by

136 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_ILLEGAL\_ADDRESS Assigned by

E\_OS\_STACKFAULT Assigned by

E\_OS\_MISSINGEND Assigned by

E\_OS\_PROTECTION\_TIME Assigned by

E\_OS\_DISABLEDINT Assigned by

E\_OS\_PROTECTION\_ARRIVAL Assigned by

<span id="page-135-1"></span>**[SWS\_Os\_91025] Definiton of development errors in module Os**

AUTOSAR CP R24-11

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

<span id="page-136-0"></span>**7.16 ARTI Debug Information**

*Upstream requirements:* [SRS\\_Os\\_12001](#page-31-11)

*Upstream requirements:* [SRS\\_Os\\_12003](#page-31-12)

dThe OS shall create an ARTI module description file.c

states, the different operating system objects etc.

the debug tool can then evaluate the given formula.

dARTI module description file shall support all ORTI containers.c

The ARTI Debug Information intends to enable the attached tool to evaluate and display information about the operating system, its state, its performance, the different Task

Additionally the ARTI Debug Information contains dynamic information as a set of attributes that are represented by formulas to access corresponding dynamic values. Formulas for dynamic data access are comprised of constants, operations, and symbolic names within the target file. To obtain internal values of the required OS objects,

It describes a set of attributes for system objects and a method for interpreting the data obtained. The types defined in the section are specified to allow the debugger to determine the target memory access method as well as the best way of displaying the retrieved data. In most cases the information that the user will require to see is a textual description of an attribute rather than the actual value read from the variable.

An example of this is as follows; when a user requests the current state of a Task he will expect to see something like RUNNING, WAITING, READY or SUSPENDED, instead of the actual numeric value that is used by the OS to represent this information internally. For this reason a mapping is specified, which allows a kernel manufacturer to

137 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

describe how an internal OS value must be mapped to a descriptive value.

<span id="page-136-2"></span>**[SWS\_Os\_00858]**

<span id="page-136-3"></span>**[SWS\_Os\_00829]**

<span id="page-136-1"></span>**7.16.1 OS ARTI Objects**

• ArtiOs

• ArtiHwCore

• ArtiOsAlarm

• ArtiOsIsr

• ArtiOsContext

• ArtiOsResource

• ArtiOsMessageContainer

These objects are declared in Arti containers with definitions named "\*Class". The instances of these objects are placed in the same Arti container with definitions named

dThe OS shall incorporate special macros that can be used by an ARTI trace tool to

dThe hooks for an AUTOSAR CP OS shall follow the general structure of ARTI macros: ARTI\_TRACE(\_contextName, \_className, \_instanceName,

Some of the parameters are using literal text (Token) rather than a symbolic identifier. This allows a macro definition concatenating these parameters to more specific macros. Passing and evaluating all parameters at run-time would be very costly especially by means of run-time consumption. Here is a possible implementation of the generic ARTI\_TRACE macro as it could be defined by a ARTI trace tool vendor to match

<sup>2</sup> ARTI\_TRACE ## \_ ## \_className ## \_ ## \_eventName ## \_ ## \_instanceName ## \_ ## \_contextName ( (instanceParameter), (eventParameter) )

Such an implementation will generate one hook for all the possible combinations of \_className, \_eventName and \_contextName and pass only parameters instance\_id

• \_contextName Token, literal text, name of the context. One of the following:

138 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<sup>1</sup> #define ARTI\_TRACE(\_contextName, \_className, \_instanceName, instanceParameter, \_eventName, eventParameter) \

• ArtiOsScheduleTable

<span id="page-137-0"></span>**7.17 ARTI Hook Macros**

insert tracing functionality of any kind.c

*Upstream requirements:* [RS\\_ARTIFO\\_00014,](#page-29-1) [SRS\\_Os\\_12002](#page-31-13)

*Upstream requirements:* [RS\\_ARTIFO\\_00014,](#page-29-1) [SRS\\_Os\\_12002](#page-31-13)

The parameters' meanings are described in the following.

instanceParameter, \_eventName, eventParameter);c

• ArtiOsSpinlock

• ArtiOsStack

• ArtiOsTask

<span id="page-137-1"></span>**[SWS\_Os\_00836]**

<span id="page-137-2"></span>**[SWS\_Os\_00837]**

the interface of his trace tool:

and event\_value at run-time.

"\*Instance".

**–** NOSUSP indicating that the hook gets called in a context where interrupts

• \_className Token, literal text, name of the class of macros. Predefined classes

**–** SPRVSR indicating that the called hook may disable interrupts

**–** USER indicating the called hook cannot disable interrupts

**–** AR\_CP\_OS\_APPLICATION starts and stops the application

• \_instanceName Short name of the OS instance as defined in the ARXML.

might be equal to the index of the physical core, but doesn't have to be.

• instanceParameter Index [uint32] 0..4294967295 of the CPU core as seen by the OS (<Core Index>). Should always start with 0 and count up consecutively. This

• \_eventName Token, literal text, name of the event as defined for a particular class.

• eventParameter A [uint32] 0..4294967295 value as an argument to an event.

Therefore all ARTI macros for an AUTOSAR OS do compile the following template: <sup>1</sup> ARTI\_TRACE(\_contextName, <AR OS Class Name>, <OS Short Name>, <Core

<sup>1</sup> ARTI\_TRACE( NOSUSP, AR\_CP\_OS\_TASK, OS1, (uint32)GetCoreID(),

<sup>1</sup> ARTI\_TRACE\_NOSUSP\_AR\_CP\_OS\_TASK\_OS1\_OsTask\_Activation( (uint32)

dThe OS shall create events of class AR\_CP\_OS\_APPLICATION to allow tracing of

139 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**–** AR\_CP\_OS\_CAT2ISR dispatches Category 2 interrupts

**–** AR\_CP\_OS\_SERVICECALLS calls service routines

are disabled

for an AUTOSAR OS are:

Example of hook call in OS:

<span id="page-138-1"></span>**[SWS\_Os\_00838]**

Example of preprocessed output:

<span id="page-138-0"></span>**7.17.1 Class AR\_CP\_OS\_APPLICATION**

*Upstream requirements:* [RS\\_Arti\\_00029](#page-29-2)

**–** AR\_CP\_OS\_TASK schedules Tasks

**–** AR\_CP\_OS\_SPINLOCK calls spinlocks

Index>, <Event Name>, <Event Parameter>)

OsTask\_Activation, (uint32)GetTaskID() );

OS applications [as defined for the AUTOSAR Classic Platform]c

GetCoreID(), (uint32)GetTaskID() );

**–** AR\_CP\_OS\_HOOK calls OS hooks

The states used by ARTI are based on the states of OS-Applications, see figure [7.10](#page-58-1)

dARTI macros of the class AR\_CP\_OS\_APPLICATION shall compile the following tem-

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_APPLICATION, <OS Short Name>, <Core

The <Core ID> for any event shall represent the core id where the corresponding ap-

ARTI needs to trace all Task states and all state transitions within the OS. For some timing parameters (e.g. the "runtime" of a Task, which goes from started to terminated), the simple "ready" state of the OS is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to the pure OS state diagram, AR\_CP\_OS\_TASK refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class "AR\_CP\_OSARTI\_TASK". If possible, the second

140 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

in chapter Background & Rationale [7.6.1](#page-55-2) for details.

Accessible APPLICATION\_ACCESSIBLE Terminated APPLICATION\_TERMINATED

Name Transition Event Name Start Initial -> Accessible OsApplication\_Start Terminate Accessible -> Terminated OsApplication\_Terminate

ID>, <Event Name>, <Application ID>)

The <Event Name> should follow the transition table above.

The <Application ID> shall be a numeric identifier of the OS Application.

ARTI OS Initial -

*Upstream requirements:* [RS\\_ARTIFO\\_00015](#page-29-3)

States used by ARTI:

Transitions used by ARTI:

<span id="page-139-1"></span>**[SWS\_Os\_00839]**

plication is running on.

<span id="page-139-0"></span>**7.17.2 Class AR\_CP\_OS\_TASK**

state machine is to be preferred.

plate:

c

AR\_CP\_OS\_TASK

<span id="page-140-0"></span>**[SWS\_Os\_00840]**

Transitions used by ARTI:

AR\_CP\_OSARTI\_TASK

with an enhanced state model.

*Upstream requirements:* [RS\\_Arti\\_00030](#page-29-4)

dThe OS shall create events of class AR\_CP\_OS\_TASK to allow tracing of Tasks.c

The following state diagram shows the states and transitions as defined by the OS:

**Figure 7.26: ARTI Task states**

The class AR\_CP\_OSARTI\_TASK contains events allowing the tracing of OS Tasks

141 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The following states diagram shows the state machine as used by ARTI:

Name Transition Event Name Activate Suspended -> Ready OsTask\_Activate Start Ready -> Running OsTask\_Start Preempt Running -> Ready OsTask\_Preempt Wait Running -> Waiting OsTask\_Wait Release Waiting -> Ready OsTask\_Release Terminate Running -> Suspended OsTask\_Terminate

**Figure 7.27: ARTI enhanced Task states**

5

142 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

States used by ARTI:

Transitions used by ARTI:

ARTI OS

Suspended SUSPENDED Activated READY Running RUNNING Preempted READY Waiting WAITING Released READY

Name Transition Event Name Activate Suspended -> Activated OsTask\_Activate Start Activated -> Running OsTask\_Start Preempt Running -> Preempted OsTask\_Preempt Resume Preempted -> Running OsTask\_Resume Wait Running -> Waiting OsTask\_Wait

4

dARTI macros of the classes AR\_CP\_OS\_TASK and AR\_CP\_OSARTI\_TASK shall

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_TASK, <OS Short Name>, <Core ID>, <

The <Core ID> for any event shall represent the core id where the corresponding Task

dThe OS shall create events to trace all states of Cat2Isrs and all state transitions

For some timing parameters (e.g. the interrupt pending time), the simple Category 2 interrupt start/stop of the OS is not enough. Tools evaluating the timings need to reconstruct a more complex state diagram by calculating the transitions from history. To be compatible to the OS, AR\_CP\_OS\_CAT2ISR refers to this state model, knowing that tools need to postprocess the event flow to get all relevant information. However, if an OS implementation can provide a more detailed state diagram, ARTI allows to define more events that won't need postprocessing and allow earlier synchronization of the trace if it is truncated (limited trace buffers). This state diagram is then handled with the class "AR\_CP\_OSARTI\_CAT2ISR". If possible, the second state machine is

143 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

within the OS ("Cat2Isr" refers to a category 2 interrupt service routine).c

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_TASK, <OS Short Name>, <Core ID>,

Name Transition Event Name Release Waiting -> Released OsTask\_Release Continue Released -> Running OsTask\_Continue Terminate Running -> Suspended OsTask\_Terminate

<span id="page-142-1"></span>**[SWS\_Os\_00841]**

is scheduled on.

<span id="page-142-2"></span>**[SWS\_Os\_00849]**

to be preferred.

AR\_CP\_OS\_CAT2ISR

c

*Upstream requirements:* [RS\\_ARTIFO\\_00015](#page-29-3)

Event Name>, <Task ID>)

<span id="page-142-0"></span>**7.17.3 Class AR\_CP\_OS\_CAT2ISR**

*Upstream requirements:* [RS\\_Arti\\_00031](#page-29-5)

<Event Name>, <Task ID>)

The <Event Name> should follow the transition table above.

The <Task ID> shall be a numeric identifier of the OS Task.

compile the following templates:

The class AR\_CP\_OS\_CAT2ISR contains events allowing the tracing of Category 2

**Figure 7.28: ARTI category 2 ISR states**

The class AR\_CP\_OSARTI\_CAT2ISR contains events allowing the tracing of Category

144 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Name Transition Event Name Start Inactive -> Running OsCat2Isr\_Start Stop Running -> Inactive OsCat2Isr\_Stop

The following state diagram shows the state machine as used by ARTI:

The following state diagram shows the states and transitions as defined by the OS:

interrupts as defined for the AUTOSAR Classic Platform.

Transitions used by ARTI:

AR\_CP\_OSARTI\_CAT2ISR

2 interrupts with an enhanced state model.

**Figure 7.29: ARTI enhanced category 2 ISR states**

dARTI macros of the classes AR\_CP\_OS\_CAT2ISR and AR\_CP\_OSARTI\_CAT2ISR

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_CAT2ISR, <OS Short Name>, <Core Index

<sup>2</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OSARTI\_CAT2ISR, <OS Short Name>, <Core

145 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

States used by ARTI:

Transitions used by ARTI:

<span id="page-144-0"></span>**[SWS\_Os\_00842]**

c

ARTI OS Inactive Inactive Activated Inactive Running Running Preempted Running

*Upstream requirements:* [RS\\_ARTIFO\\_00015](#page-29-3)

>, <Event Name>, <Cat2Isr Index>)

Index>, <Event Name>, <Cat2Isr Index>)

shall compile the following template:

Name Transition Event Name Activate Inactive-> Activated OsCat2Isr\_Activate Start Activated -> Running OsCat2Isr\_Start Preempt Running -> Preempted OsCat2Isr\_Preempt Resume Preempted -> Running OsCat2Isr\_Resume Stop Running -> Inactive OsCat2Isr\_Stop

The <Core Index> for any event shall represent the core index where the corresponding

dThe OS shall create events of class AR\_CP\_OS\_SERVICECALLS when entering and

These hooks shall only be called, if the service call is called from an application context.

The events apply only to the entries and exits of the service calls, not to the objects

dARTI macros of the class AR\_CP\_OS\_SERVICECALLS shall compile the following

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SERVICECALLS, <OS Short Name>, <Core

The <Core Index> for any event in the following table shall represent the core id where

The <eventName> is a string literal composed of a prefix "OsServiceCall", the service call name and "\_Start" or "\_Return" for the entry or exit of the service call. E.g. when [ActivateTask](#page-21-20) is called, the event names on entry and exit are OsServiceCall[\\_](#page-21-20)

The <eventParamter> is an uint32 representation of either one of the function parameters or the return value. It depends on the service call and is listed in the following

146 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

It shall not be called, if the service call is used within the OS context.

Index>, <eventName>, <eventParameter>)

[ActivateTask](#page-21-20)\_Start rsp. OsServiceCall\_[ActivateTask](#page-21-20)\_Return.

The <Cat2Isr Index> shall be a numeric identifier of the Category 2 interrupt.

Category 2 interrupt is scheduled on.

*Upstream requirements:* [RS\\_Arti\\_00032](#page-30-13)

<span id="page-145-2"></span>**[SWS\_Os\_00843]**

<span id="page-145-1"></span>**[SWS\_Os\_00844]**

template:

c

table:

<span id="page-145-0"></span>**7.17.4 Class AR\_CP\_OS\_SERVICECALLS**

exiting the service call from an application context.c

(and their states) handled by the service call.

*Upstream requirements:* [RS\\_ARTIFO\\_00015](#page-29-3)

the corresponding service call is called.

The <Event Name> should follow the transition table above.

OS Service Call From eventParameter on Start on Return

[EnableAllInterrupts](#page-21-16) OSEK 0 0 [DisableAllInterrupts](#page-21-15) OSEK 0 0 [ResumeAllInterrupts](#page-21-18) OSEK 0 0 [SuspendAllInterrupts](#page-21-17) OSEK 0 0 [ResumeOSInterrupts](#page-21-26) OSEK 0 0 [SuspendOSInterrupts](#page-21-25) OSEK 0 0

[ActivateTask](#page-21-20) OSEK TaskID ([StatusType](#page-21-29)) returnValue [TerminateTask](#page-21-19) OSEK TaskID ([StatusType](#page-21-29)) returnValue [ChainTask](#page-21-23) OSEK TaskID ([StatusType](#page-21-29)) returnValue [Schedule](#page-21-31) OSEK 0 ([StatusType](#page-21-29)) returnValue [GetTaskID](#page-21-30) OSEK 0 ([TaskType](#page-21-37)) \*TaskID [GetTaskState](#page-21-38) OSEK TaskID ([TaskStateType](#page-21-39)) \*State

[GetResource](#page-21-27) OSEK ResID ([StatusType](#page-21-29)) returnValue [ReleaseResource](#page-21-22) OSEK ResID ([StatusType](#page-21-29)) returnValue [SetEvent](#page-21-21) OSEK TaskID ([StatusType](#page-21-29)) returnValue [ClearEvent](#page-21-40) OSEK Mask ([StatusType](#page-21-29)) returnValue [GetEvent](#page-21-41) OSEK TaskID ([EventMaskType](#page-21-42)) \* Event [WaitEvent](#page-21-6) OSEK Mask ([StatusType](#page-21-29)) returnValue [GetAlarmBase](#page-21-34) OSEK AlarmID (AlarmBaseRefType) Info

[GetAlarm](#page-21-35) OSEK AlarmID ([TickType](#page-21-43)) \*Tick

[StartOS](#page-21-10) OSEK Mode not applicable [ShutdownOS](#page-21-12) OSEK Error not applicable

[GetActiveApplication-](#page-21-44)

[GetCurrentApplica-](#page-161-1)

[StartScheduleTa](#page-174-2)[bleSynchron](#page-174-2)

[Mode](#page-21-44)

[tionID](#page-161-1)

[SetRelAlarm](#page-21-14) OSEK AlarmID ([StatusType](#page-21-29)) returnValue [SetAbsAlarm](#page-21-32) OSEK AlarmID ([StatusType](#page-21-29)) returnValue [CancelAlarm](#page-21-33) OSEK AlarmID ([StatusType](#page-21-29)) returnValue

[GetApplicationID](#page-160-2) AUTOSAR 0 ([ApplicationType](#page-151-5)) return

[CheckObjectOwnership](#page-168-1) AUTOSAR [ObjectTypeType](#page-154-3) ([ApplicationType](#page-151-5)) return

[StartScheduleTableRel](#page-169-1) AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue [StartScheduleTableAbs](#page-170-1) AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue [StopScheduleTable](#page-171-1) AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue [NextScheduleTable](#page-172-2) AUTOSAR ScheduleTableID\_To ([StatusType](#page-21-29)) returnValue

[SyncScheduleTable](#page-175-1) AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue [SetScheduleTableAsync](#page-176-1) AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue 5

147 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[GetISRID](#page-162-4) AUTOSAR 0 ([ISRType](#page-155-3)) returnValue [CallTrustedFunction](#page-162-2) AUTOSAR FunctionIndex ([StatusType](#page-21-29)) returnValue [CheckISRMemoryAccess](#page-165-1) AUTOSAR ISRID ([AccessType](#page-153-3)) returnValue [CheckTaskMemoryAccess](#page-166-1) AUTOSAR TaskID ([AccessType](#page-153-3)) returnValue [CheckObjectAccess](#page-167-1) AUTOSAR ApplID (Object[AccessType](#page-153-3)) return

OSEK 0 ([AppModeType](#page-150-4)) returnValue

AUTOSAR 0 ([ApplicationType](#page-151-5)) return

AUTOSAR ScheduleTableID ([StatusType](#page-21-29)) returnValue

Value

Value

Value

Value

Status

\*Value

\*Success

4

[IncrementCounter](#page-179-1) AUTOSAR CounterID ([StatusType](#page-21-29)) returnValue [GetCounterValue](#page-180-1) AUTOSAR CounterID ([TickType](#page-21-43)) \*Value

[GetElapsedValue](#page-181-1) AUTOSAR CounterID ([TickType](#page-21-43)) \*ElapsedValue [TerminateApplication](#page-182-2) AUTOSAR Application ([StatusType](#page-21-29)) returnValue

[GetCoreID](#page-185-6) AUTOSAR 0 ([CoreIdType](#page-158-3)) returnValue [StartCore](#page-185-5) AUTOSAR CoreID ([StatusType](#page-21-29)) \*Status [GetSpinlock](#page-187-5) AUTOSAR SpinlockId ([StatusType](#page-21-29)) returnValue [ReleaseSpinlock](#page-188-7) AUTOSAR SpinlockId ([StatusType](#page-21-29)) returnValue

[ControlIdle](#page-193-5) AUTOSAR IdleMode ([StatusType](#page-21-29)) returnValue [ReadPeripheral8](#page-194-3) AUTOSAR Address (uint8) \*ReadValue [ReadPeripheral16](#page-194-4) AUTOSAR Address (uint16) \*ReadValue [ReadPeripheral32](#page-195-1) AUTOSAR Address (uint32) \*ReadValue [WritePeripheral8](#page-196-3) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [WritePeripheral16](#page-196-4) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [WritePeripheral32](#page-197-1) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [ModifyPeripheral8](#page-198-3) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [ModifyPeripheral16](#page-198-4) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [ModifyPeripheral32](#page-199-1) AUTOSAR Address ([StatusType](#page-21-29)) returnValue [EnableInterruptSource](#page-200-5) AUTOSAR ISRID ([StatusType](#page-21-29)) returnValue

[ClearPendingInterrupt](#page-201-2) AUTOSAR ISRID ([StatusType](#page-21-29)) returnValue

If the eventParameter of a returning service call is not of type StatusType, and if the service call does not return E\_OK, the hook shall be called with a non-valid value as eventParameter, to give the hook consuming tool the possibility to detect the failure of

148 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[isOsStarted](#page-204-3) AUTOSAR 0 (boolean) returnValue

AUTOSAR ScheduleTableID ([ScheduleTableSta-](#page-155-4)

AUTOSAR 0 (uint32) returnValue

AUTOSAR ISRID ([StatusType](#page-21-29)) returnValue

OS Service Call From eventParameter on Start on Return

[GetApplicationState](#page-183-1) AUTOSAR Application [\(](#page-152-3)

[TryToGetSpinlock](#page-190-4) AUTOSAR SpinlockId [\(](#page-159-4)

[ShutdownAllCores](#page-192-6) AUTOSAR Error 0

[ActivateTaskAsyn](#page-202-3) AUTOSAR id 0 [SetEventAsyn](#page-203-3) AUTOSAR id 0

[GetScheduleTableSta-](#page-177-2)

[GetNumberOfActivated-](#page-184-3)

[DisableInterrupt-](#page-200-4)

[Source](#page-200-4)

the call.

[tus](#page-177-2)

[Cores](#page-184-3)

AUTOSAR CP R24-11

[tusType](#page-155-4)) \*Schedule

[ApplicationStateType](#page-152-3))

[TryToGetSpinlockType](#page-159-4))

<span id="page-148-0"></span>**7.17.5 Class AR\_CP\_OS\_SPINLOCK**

*Upstream requirements:* [RS\\_Arti\\_00033](#page-30-14)

cause a release if it is already released.)

*Upstream requirements:* [RS\\_ARTIFO\\_00015](#page-29-3)

the corresponding service call is called.

spinlocks and all state transistions within the OS.c

dThe OS shall create events of class AR\_CP\_OS\_SPINLOCK to allow tracing of OS

These macros mark an event of an actual state change, not the OS service call. (E.g. getting a spinlock may happen later than requesting it; a request to release may not

**Figure 7.30: ARTI spin lock states**

dARTI macros of the class AR\_CP\_OS\_SPINLOCK shall compile the following tem-

The <Core Index> for any event in the following table shall represent the core id where

149 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_SPINLOCK, <OS Short Name>, <Core

Index>, <\_eventName>, <eventParameter>)

The following events are part of the class AR\_CP\_OS\_SPINLOCK:

Event description State transition \_eventName eventParameter Locking Spinlock Released -> Locked OsSpinlock\_Locked SpinlockId Releasing Spinlock Locked -> Released OsSpinlock\_Released SpinlockId

<span id="page-148-2"></span>**[SWS\_Os\_00845]**

<span id="page-148-1"></span>**[SWS\_Os\_00846]**

plate:

c

<span id="page-149-0"></span>**7.17.6 Class AR\_CP\_OS\_HOOK**

*Upstream requirements:* [RS\\_Arti\\_00034](#page-30-15)

*Upstream requirements:* [RS\\_Arti\\_00034,](#page-30-15) [RS\\_ARTIFO\\_00015](#page-29-3)

<eventName>, <eventParameter>)

which the corresponding hook function is executed.

of the return value of the [ProtectionHook](#page-223-4).

dThe OS shall create events of class AR\_CP\_OS\_HOOK when entering and exiting

dARTI macros of the class AR\_CP\_OS\_HOOK shall compile the following template:

<sup>1</sup> ARTI\_TRACE(\_contextName, AR\_CP\_OS\_HOOK, <OS Short Name>, <Core Index>,

The <Core Index> for any event in the following table shall represent the core id on

The <eventName> is a string literal composed of the prefix OsHook, the hook function name and \_Start or \_Return for the entry or exit of the hook function. E.g. when the [ErrorHook](#page-21-24) is called, the event names on entry and exit are Os-

The <eventParamter> is an uint32 representation of either the function parameter or the return value. It depends on the hook function and is listed in the following table:

OS hook function Origin eventParameter on Start eventParameter on Return

The ARTI hook which indicates the exit of the [ProtectionHook](#page-223-4) (e.g. eventName is OsHook\_ProtectionHook\_Return) shall be invoked after the OS has checked the ReturnValue of the [ProtectionHook](#page-223-4) (based on the requirements described in chapter 7.8.2., for example [\[SWS\\_Os\\_00506\]](#page-82-5) or [\[SWS\\_Os\\_00475\]](#page-83-5)). The eventParameter of this ARTI hook shall reflect the action which is taken by the OS as a result

150 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Hook\_ErrorHook\_Start respectively OsHook\_ErrorHook\_Return.

ErrorHook OSEK Error 0 ErrorHook\_<App> AUTOSAR Error 0 PostTaskHook OSEK 0 0 PreTaskHook OSEK 0 0

StartupHook OSEK 0 0 StartupHook\_<App> AUTOSAR 0 0 ShutdownHook OSEK Error 0 ShurtdownHook\_<App> AUTOSAR Fatalerror 0

ProtectionHook AUTOSAR Fatalerror ReturnValue

<span id="page-149-2"></span>**[SWS\_Os\_00856]**

the hook function.c

<span id="page-149-1"></span>**[SWS\_Os\_00857]**

c

<span id="page-150-0"></span>**8 API specification**

ScheduleTables is supported.

<span id="page-150-4"></span>*Name* AppModeType *Kind* Enumeration

*Name* TotalNumberOfCores

*Description* The total number of cores

Additional constants are in section [7.15](#page-135-0) and [\[2\]](#page-21-4).

OSMEMORY\_IS\_READABLE(<AccessType>)

OSMEMORY\_IS\_WRITEABLE(<AccessType>)

OSMEMORY\_IS\_EXECUTABLE(<AccessType>)

151 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Available via* Os.h

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-150-3"></span>**8.2 Macros**

c

c

<span id="page-150-2"></span>**8.1.1 Error codes of type [StatusType](#page-21-29)**

The following constants are available in a multi-core environment.

**[SWS\_Os\_91002] Definition of datatype TotalNumberOfCores** d

*Range* 1..65535 – –

**[SWS\_Os\_91007] Definition of datatype AppModeType** d

*Range* DONOTCARE – – *Description* AppMode of the core shall be inherited from another core.

<span id="page-150-1"></span>**8.1 Constants**

This chapter contains the APIs offered by the operating system. Note that not all services are available in all scalability classes, and that the behavior of some services is extended for specific scalability classes. For example, API to relatively start a ScheduleTable has an additional check if the ScheduleTable allows implicit synchronization. This check is only performed in SC2 and SC4 where synchronization of

OSMEMORY\_IS\_STACKSPACE(<AccessType>)

<span id="page-151-1"></span>**8.3.1 [ApplicationType](#page-151-5) (for OS-Applications)**

*Description* This data type identifies the OS-Application.

shall lie outside the range of valid OS-Application IDs.c

dEcucPartitionIds shall be unique, zero based and consecutive.c

*Upstream requirements:* [SRS\\_Os\\_80005](#page-32-4)

<span id="page-151-0"></span>**8.3 Type definitions**

<span id="page-151-5"></span>*Name* ApplicationType

*Kind* Type *Derived from* uint32

*Available via* Os.h

<span id="page-151-2"></span>**[SWS\_Os\_00826]**

plementation.

titionRefs.c

<span id="page-151-3"></span>**[SWS\_Os\_CONSTR\_00001]**

<span id="page-151-4"></span>**[SWS\_Os\_CONSTR\_00002]**

*Upstream requirements:* [SRS\\_Os\\_80005](#page-32-4)

*Upstream requirements:* [SRS\\_Os\\_80005](#page-32-4)

c

These macros return a value not equal to zero if the memory is readable / writable / executable or stack space. The argument of the macros must be of type [Ac](#page-153-3)[cessType](#page-153-3). Typically the return value of the service [CheckTaskMemoryAccess](#page-166-1) (or

dThe range of valid OS-Applications described by [ApplicationType](#page-151-5) shall be zerobased and consecutive. The value shall be defined by the EcucPartitionId of the Ecuc-Partition referenced by the OS-Application. The Value of INVALID\_OSAPPLICATION

Note: The OS may use other representations internally for a performance optimal im-

dThe relationship between OsApplication and EcucPartition is supposed to be unique. This means that an EcucPartition must not be referenced by multiple OsAppEcucPar-

152 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[CheckISRMemoryAccess](#page-165-1)) is used as argument for these macros.

**[SWS\_Os\_00772] Definition of datatype ApplicationType** d

<span id="page-151-6"></span>*Range* INVALID\_OSAPPLICATION – –

<span id="page-152-0"></span>**8.3.2 [ApplicationStateType](#page-152-3)**

*Name* ApplicationStateType

<span id="page-152-1"></span>**8.3.3 [ApplicationStateRefType](#page-152-4)**

<span id="page-152-4"></span>*Name* ApplicationStateRefType

<span id="page-152-2"></span>**8.3.4 [TrustedFunctionIndexType](#page-152-5)**

<span id="page-152-5"></span>*Name* TrustedFunctionIndexType

*Description* This data type identifies a trusted function.

APPLICATION\_ ACCESSIBLE

APPLICATION\_ TERMINATED

*Description* This data type identifies the state of an OS-Application.

*Kind* Type *Derived from* scalar

*Available via* Os.h

*Kind* Type *Derived from* pointer

*Available via* Os.h

*Kind* Type *Derived from* scalar

*Available via* Os.h

c

c

c

<span id="page-152-6"></span>**[SWS\_Os\_00773] Definition of datatype ApplicationStateType** d

*Range* – –

**[SWS\_Os\_00774] Definition of datatype ApplicationStateRefType** d

*Description* This data type points to location where a ApplicationStateType can be stored.

**[SWS\_Os\_00775] Definition of datatype TrustedFunctionIndexType** d

153 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-152-3"></span>– –

<span id="page-153-0"></span>**8.3.5 [TrustedFunctionParameterRefType](#page-153-4)**

**[SWS\_Os\_00777] Definition of datatype AccessType** d

*Description* This type holds information how a specific memory region can be accessed.

**[SWS\_Os\_00778] Definition of datatype ObjectAccessType** d

*Range* ACCESS – –

*Description* This data type identifies if an OS-Application has access to an object.

<span id="page-153-6"></span><span id="page-153-5"></span>NO\_ACCESS – –

154 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-153-4"></span>*Name* TrustedFunctionParameterRefType

*Kind* Type *Derived from* pointer

*Available via* Os.h

<span id="page-153-1"></span>**8.3.6 [AccessType](#page-153-3)**

<span id="page-153-3"></span>*Name* AccessType *Kind* Type *Derived from* integral

<span id="page-153-2"></span>**8.3.7 [ObjectAccessType](#page-153-5)**

*Name* ObjectAccessType

*Derived from* implementation\_specific

*Kind* Type

*Available via* Os.h

*Available via* Os.h

c

c

c

**[SWS\_Os\_00776] Definition of datatype TrustedFunctionParameterRefType** d

*Description* This data type points to a structure which holds the arguments for a call to a trusted function.

<span id="page-154-0"></span>**8.3.8 [ObjectTypeType](#page-154-3)**

*Name* ObjectTypeType

*Derived from* implementation\_specific

OBJECT\_ SCHEDULETABLE

*Description* This data type identifies an object.

<span id="page-154-1"></span>**8.3.9 [MemoryStartAddressType](#page-154-4)**

*Name* MemoryStartAddressType

*Kind* Pointer *Type* void\*

*Available via* Os.h

<span id="page-154-2"></span>**8.3.10 [MemorySizeType](#page-154-5)**

<span id="page-154-5"></span>*Name* MemorySizeType

*Derived from* implementation\_specific

*Kind* Type

*Available via* Os.h

*Kind* Type

*Available via* Os.h

*Range*

c

c

c

**[SWS\_Os\_00779] Definition of datatype ObjectTypeType** d

<span id="page-154-3"></span>OBJECT\_TASK – – OBJECT\_ISR – – OBJECT\_ALARM – – OBJECT\_RESOURCE – – OBJECT\_COUNTER – –

**[SWS\_Os\_00780] Definition of datatype MemoryStartAddressType** d

**[SWS\_Os\_00781] Definition of datatype MemorySizeType** d

*Description* This data type holds the size (in bytes) of a memory region.

*Description* This data type is a pointer which is able to point to any location in the MCU address space.

155 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-154-4"></span>– –

<span id="page-155-0"></span>**8.3.11 [ISRType](#page-155-3)**

<span id="page-155-3"></span>*Name* ISRType *Kind* Type

*Available via* Os.h

c

c

*Derived from* implementation\_specific

<span id="page-155-1"></span>**8.3.12 [ScheduleTableType](#page-155-5)**

<span id="page-155-5"></span>*Name* ScheduleTableType

*Derived from* implementation\_specific

<span id="page-155-2"></span>**8.3.13 [ScheduleTableStatusType](#page-155-4)**

*Name* ScheduleTableStatusType

*Derived from* implementation\_specific

SCHEDULETABLE\_ STOPPED

SCHEDULETABLE\_

SCHEDULETABLE\_

WAITING

RUNNING

*Description* This data type identifies a schedule table.

*Kind* Type

*Available via* Os.h

*Kind* Type

*Range*

**[SWS\_Os\_00782] Definition of datatype ISRType** d

<span id="page-155-6"></span>*Range* INVALID\_ISR – – *Description* This data type identifies an interrupt service routine (ISR).

**[SWS\_Os\_00783] Definition of datatype ScheduleTableType** d

<span id="page-155-7"></span>**[SWS\_Os\_00784] Definition of datatype ScheduleTableStatusType** d

SCHEDULETABLE\_NEXT – –

5

156 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-155-4"></span>– –

– –

– –

4

• The schedule table is not started (SCHEDULETABLE\_STOPPED)

table was used in NextScheduleTable() service) (SCHEDULETABLE\_NEXT)

*Description* This type describes the status of a schedule. The status can be one of the following:

**[SWS\_Os\_00785] Definition of datatype ScheduleTableStatusRefType** d

*Description* This data type points to a variable of the data type ScheduleTableStatusType.

<span id="page-156-8"></span>**[SWS\_Os\_00787] Definition of datatype ProtectionReturnType** d

<span id="page-156-4"></span><span id="page-156-3"></span>PRO\_IGNORE – – PRO\_TERMINATETASKISR – – PRO\_TERMINATEAPPL – – PRO\_SHUTDOWN – –

5

157 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-156-7"></span><span id="page-156-6"></span><span id="page-156-5"></span>– –

time. (SCHEDULETABLE\_WAITING)

<span id="page-156-2"></span>RUNNING\_AND\_SYNCHRONOUS)

(SCHEDULETABLE\_RUNNING)

– –

• The schedule table will be started after the end of currently running schedule table (schedule

• The schedule table uses explicit synchronization, has been started and is waiting for the global

• The schedule table is running and is synchronous to a global time source (SCHEDULETABLE\_

• The schedule table is running, but is currently not synchronous to a global time source

SCHEDULETABLE\_ RUNNING\_AND\_ SYNCHRONOUS

<span id="page-156-0"></span>**8.3.14 [ScheduleTableStatusRefType](#page-156-2)**

*Name* ScheduleTableStatusRefType

*Type* [ScheduleTableStatusType\\*](#page-155-4)

<span id="page-156-1"></span>**8.3.15 [ProtectionReturnType](#page-156-3)**

*Name* ProtectionReturnType

*Derived from* implementation\_specific

PRO\_PREVENT\_ ARRIVAL\_RATE

*Kind* Type

*Range*

*Available via* Os.h

*Kind* Pointer

*Available via* Os.h

c

c

4

– –

*Description* This data type identifies a value which controls further actions of the OS on return from the

*Description* This data type defines the use of a Restart Task after terminating an OS-Application.

*Description* This data type is used for values returned by the conversion macro (see SWS\_Os\_00393) OS\_

158 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**[SWS\_Os\_00789] Definition of datatype PhysicalTimeType** d

<span id="page-157-3"></span>TICKS2<Unit>\_<Counter>().

protection hook.

<span id="page-157-4"></span>**[SWS\_Os\_00788] Definition of datatype RestartType** d

*Available via* Os.h

<span id="page-157-0"></span>**8.3.16 [RestartType](#page-157-2)**

*Name* RestartType *Kind* Type

*Available via* Os.h

<span id="page-157-1"></span>**8.3.17 [PhysicalTimeType](#page-157-3)**

*Name* PhysicalTimeType

*Derived from* implementation\_specific

*Kind* Type

*Available via* Os.h

*Derived from* implementation\_specific *Range* OS\_OSAPPLICATION\_

<span id="page-157-2"></span>RESTART

c

c

c

<span id="page-158-3"></span>OS\_CORE\_ID\_MASTER – refers to the master core, may be

*Description* CoreIdType is a scalar that allows identifying a single core. The CoreIdType shall represent the

dThe range of valid Core-IDs described by [CoreIdType](#page-158-3) shall be zero-based and con-

<span id="page-158-4"></span>1..65535 – 0x01, 0x02, ...: identifies a

*Description* SpinlockIdType identifies a spinlock instance and is used by the API functions: GetSpinlock,

159 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

INVALID\_SPINLOCK 0 represents an invalid spinlock

<span id="page-158-0"></span>**8.3.18 [CoreIdType](#page-158-3)**

*Range*

c

*Name* CoreIdType *Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-158-1"></span>**8.3.19 [SpinlockIdType](#page-158-4)**

*Name* SpinlockIdType

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-158-2"></span>**[SWS\_Os\_00825]**

secutive.c

*Range*

c

**[SWS\_Os\_00790] Definition of datatype CoreIdType** d

OS\_CORE\_ID\_0..OS\_ CORE\_ID\_65533

**[SWS\_Os\_00791] Definition of datatype SpinlockIdType** d

ReleaseSpinlock and TryToGetSpinlock.

logical CoreID

*Upstream requirements:* [SRS\\_Os\\_80011](#page-32-6)

AUTOSAR CP R24-11

an alias for OS\_CORE\_ID\_<x>

– refers to logical core 0, core 1 etc.

spinlock instance

instance

<span id="page-159-4"></span>– Unable to occupy the spinlock

<span id="page-159-0"></span>**8.3.20 [TryToGetSpinlockType](#page-159-4)**

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Name* TryToGetSpinlockType

*Kind* Enumeration

*Available via* Os.h

<span id="page-159-1"></span>**8.3.21 [IdleModeType](#page-159-5)**

<span id="page-159-5"></span>*Name* IdleModeType

*Kind* Type *Derived from* scalar

*Available via* Os.h

<span id="page-159-2"></span>**8.3.22 [AreaIdType](#page-159-6)**

<span id="page-159-6"></span>*Name* AreaIdType *Kind* Type *Derived from* scalar

d

c

c

<span id="page-159-3"></span>**[SWS\_Os\_00792] Definition of datatype TryToGetSpinlockType**

*Range* – Spinlock successfully occupied

*Range* IDLE\_NO\_HALT – the core does not perform any

*Range* 0..65534 – identifies a peripheral area 5

160 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* The TryToGetSpinlockType indicates if the spinlock has been occupied or not.

TRYTOGETSPINLOCK\_

TRYTOGETSPINLOCK\_

**[SWS\_Os\_00793] Definition of datatype IdleModeType** d

*Description* This data type identifies the idle mode behavior.

**[SWS\_Os\_91000] Definition of datatype AreaIdType** d

SUCCESS

NOSUCCESS

AUTOSAR CP R24-11

specific actions during idle time

4 *Description* AreaIdType identifies a peripheral area and is used by the API functions: ReadPeripheralX, Write

The availability of the following services is defined in table [\[SWS\\_Os\\_00241\]](#page-129-2). The use of these services may be restricted depending on the context they are called from. See

PeripheralX and ModifyPeripheralX

<span id="page-160-3"></span>**[SWS\_Os\_00016] Definition of API function GetApplicationID** d

*Return value* [ApplicationType](#page-151-5) <identifier of running OS-Application> or

which the executing Task/Cat2 ISR/hook was configured.c

*Description* This service determines the OS-Application (a unique identifier has to be allocated to each application) where the caller originally belongs to (was configured to).

<span id="page-160-4"></span>**[SWS\_Os\_00261]** d[GetApplicationID](#page-160-2) shall return the application identifier to

This means that the return value of [GetApplicationID](#page-160-2), when called from a category

**[SWS\_Os\_00262]** dIf no OS-Application is running, [GetApplicationID](#page-160-2) shall return

161 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-160-2"></span>[INVALID\\_OSAPPLICATION](#page-151-6)

*Syntax* [ApplicationType](#page-151-5) GetApplicationID ( void )

*Available via* Os.h

table [7.1](#page-0-0) for details.

<span id="page-160-0"></span>**8.4 Function definitions**

<span id="page-160-1"></span>**8.4.1 [GetApplicationID](#page-160-2)**

*Service Name* GetApplicationID

*Service ID [hex]* 0x00

*Available via* Os.h

1 ISR, is undefined.

INVALID\_OSAPPLICATION.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c

**[SWS\_Os\_00514]** dAvailability of [GetApplicationID](#page-160-2): Available in Scalability

*Return value* [ApplicationType](#page-151-5) <identifier of the OS-Application> or [INVALID\\_OSAPPLICATION](#page-151-6)

<span id="page-161-2"></span>**[SWS\_Os\_00798]** d[GetCurrentApplicationID](#page-161-1) shall return the application identi-

This means that the return value of [GetCurrentApplicationID](#page-161-1), when called from

**[SWS\_Os\_00799]** dIf no OS-Application is running, [GetCurrentApplicationID](#page-161-1)

**[SWS\_Os\_00800]** dAvailability of [GetCurrentApplicationID](#page-161-1): Available in Scala-

162 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

executing. Note that if the caller is not within a CallTrustedFunction() call the value is equal to

*Description* This service determines the OS-Application where the caller of the service is currently

**[SWS\_Os\_00797] Definition of API function GetCurrentApplicationID** d

*Syntax* [ApplicationType](#page-151-5) GetCurrentApplicationID (

the result of GetApplicationID().

fier in which the current Task/Cat2 ISR/hook is executed.c

<span id="page-161-1"></span>void )

Classes 3 and 4 and in multi-core systems.c

<span id="page-161-0"></span>**8.4.2 [GetCurrentApplicationID](#page-161-1)**

*Service Name* GetCurrentApplicationID

*Service ID [hex]* 0x27

*Available via* Os.h

a category 1 ISR, is undefined.

bility Classes 3 and 4.c

shall return INVALID\_OSAPPLICATION.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-162-0"></span>**8.4.3 [GetISRID](#page-162-4)**

*Service Name* GetISRID

*Service ID [hex]* 0x01

*Available via* Os.h

<span id="page-162-1"></span>**8.4.4 [CallTrustedFunction](#page-162-2)**

*Service Name* CallTrustedFunction

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) CallTrustedFunction (

)

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* [ISRType](#page-155-3) GetISRID (

<span id="page-162-4"></span>void )

**[SWS\_Os\_00511] Definition of API function GetISRID** d

*Return value* [ISRType](#page-155-3) <Identifier of running ISR> or

a category 2 ISR), [GetISRID](#page-162-4) shall return INVALID\_ISR.c

*Description* This service returns the identifier of the currently executing ISR.

[INVALID\\_ISR](#page-155-6)

**[SWS\_Os\_00263]** dIf called from category 2 ISR (or Hook routines called inside a category 2 ISR), [GetISRID](#page-162-4) shall return the identifier of the currently executing ISR.c

**[SWS\_Os\_00264]** dIf its caller is not a category 2 ISR (or Hook routines called inside

**[SWS\_Os\_00515]** dAvailability of [GetISRID](#page-162-4): Available in all Scalability Classes.c

<span id="page-162-2"></span>[TrustedFunctionIndexType](#page-152-5) FunctionIndex, [TrustedFunctionParameterRefType](#page-153-4) FunctionParams

5

163 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-162-3"></span>**[SWS\_Os\_00097] Definition of API function CallTrustedFunction** d

*Parameters (in)* FunctionIndex Index of the function to be called.

FunctionIndex - to be called. If no parameters are provided, a

E\_OS\_SERVICEID: No function defined for this index

4

**[SWS\_Os\_00265]** dIf <FunctionIndex> is a defined function index, [CallTrusted-](#page-162-2)[Function](#page-162-2) shall call the function <FunctionIndex> out of a list of implementation specific trusted functions with the protection settings of the OS-Application which provides

• The called trusted function must conform to the following C prototype: void TRUSTED\_<name\_of\_the\_trusted\_service>( TrustedFunctionIndex Type,TrustedFunctionParameterRefType); (The arguments are the

• Normally, a user will not directly call this service, but it will be part of some stan-

• It is the duty of the called trusted function to check rights of passed parameters,

• It should be noted that the [CallTrustedFunction](#page-162-2) does not disable timing protection for the Task which called the service. This may lead to timing faults (calls of the [ProtectionHook](#page-223-4)) even inside of a trusted OS-Application. It is therefore recommended to use [CallTrustedFunction](#page-162-2) only for stateless functions (e.g.

**[SWS\_Os\_00266]** dWhen [CallTrustedFunction](#page-162-2) calls the function <FunctionIndex>, that function shall be executed with the same processor mode, memory protection boundaries and the service protection limitations of the OS-Application to which it belongs. The notion of "current application" shall remain that of the calling Task or

Reaction to timing protection can be defined to terminate the OS-Application. If a Task is inside [CallTrustedFunction](#page-162-2) and Task rescheduling takes place within the same OS-Application, the newly running higher priority Task may cause timing protection and terminate the OS-Application, thus indirectly aborting the trusted function. To

164 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* A (trusted or non-trusted) OS-Application uses this service to call a trusted function

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c

c

Category 2 ISR.c

*Return value* [StatusType](#page-21-29) E\_OK: No Error

the trusted function AND shall return E\_OK after completion.c

same as the arguments of [CallTrustedFunction](#page-162-2)).

especially if parameters are interpreted as out parameters.

functions which do not write or do not have internal states)

**[SWS\_Os\_00312]** dCaveats of [CallTrustedFunction](#page-162-2):

dard interface, e.g. a standard I/O interface.

FunctionParams Pointer to the parameters for the function - specified by the

NULL\_PTR has to be passed.

avoid this, the scheduling of other Tasks which belong to the same OS-Application as the caller can be restricted, as well as the availability of interrupts of the same OS-

<span id="page-164-0"></span>**[SWS\_Os\_00565]** dWhen [CallTrustedFunction](#page-162-2) is called and the caller of [Call-](#page-162-2)[TrustedFunction](#page-162-2) is supervised with timing protection, the Operating System shall delay any timing protection errors until the [CallTrustedFunction](#page-162-2) returns to a [OsApplication](#page-249-1) with [OsTrustedApplicationDelayTimingViolationCall](#page-250-0) ==

If [OsLockTrustedFunctionCall](#page-277-0) == TRUE the OperatingSystem shall not schedule any other Tasks which belong to the same OS-Application as the non-trusted caller of the service. Also interrupts of Category 2 which belong to the same OS-Application

The lock/disabling in [\[SWS\\_Os\\_00563\]](#page-164-1) is required to support timing supervision. Since the caller of a trusted function can be any Task or Category 2 ISR the Operating System has to make sure that no other calls can preempt/interrupt the ongoing trusted function.

<span id="page-164-2"></span>**[SWS\_Os\_00364]** dIf [CallTrustedFunction](#page-162-2) calls the trusted function, that function shall continue to run on the same interrupt/task priority and be allowed to call system

**[SWS\_Os\_00292]** dIf the function index <FunctionIndex> in a call of [CallTrusted-](#page-162-2)[Function](#page-162-2) is undefined, [CallTrustedFunction](#page-162-2) shall return E\_OS\_SERVICEID.c

**[SWS\_Os\_00516]** dAvailability of [CallTrustedFunction](#page-162-2): Available in Scalability

165 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

shall be disabled during the execution of the service.c

services defined for inside trusted functions.c

See also table in chapter [7.7.3.3.](#page-71-0)

Classes 3 and 4.c

Application.

FALSE.c

<span id="page-164-1"></span>**[SWS\_Os\_00563]** d

<span id="page-165-0"></span>**8.4.5 [CheckISRMemoryAccess](#page-165-1)**

*Service Name* CheckISRMemoryAccess

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

the specified memory area.c

yield no access regarding this right.c

[cess](#page-165-1) shall yield no access rights.c

Classes 3 and 4.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [AccessType](#page-153-3) CheckISRMemoryAccess ( [ISRType](#page-155-3) ISRID,

<span id="page-165-2"></span>**[SWS\_Os\_00512] Definition of API function CheckISRMemoryAccess** d

<span id="page-165-1"></span>[MemoryStartAddressType](#page-154-4) Address,

ISRID ISR reference Address Start of memory area

Size Size of memory area

*Return value* [AccessType](#page-153-3) Value which contains the access rights to the memory area. *Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00267]** dIf the ISR reference <ISRID> in a call of [CheckISRMemoryAc](#page-165-1)[cess](#page-165-1) is valid, [CheckISRMemoryAccess](#page-165-1) shall return the access rights of the ISR on

**[SWS\_Os\_00313]** dIf an access right (e.g. "read") is not valid for the whole memory area specified in a call of [CheckISRMemoryAccess](#page-165-1), [CheckISRMemoryAccess](#page-165-1) shall

**[SWS\_Os\_00268]** dIf the ISR reference <ISRID> is not valid, [CheckISRMemoryAc-](#page-165-1)

**[SWS\_Os\_00517]** dAvailability of [CheckISRMemoryAccess](#page-165-1): Available in Scalability

166 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[MemorySizeType](#page-154-5) Size

<span id="page-166-0"></span>**8.4.6 [CheckTaskMemoryAccess](#page-166-1)**

*Service Name* CheckTaskMemoryAccess

)

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

Classes 3 and 4c

Task on the specified memory area.c

shall yield no access regarding this right.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [AccessType](#page-153-3) CheckTaskMemoryAccess (

<span id="page-166-1"></span>[TaskType](#page-21-37) TaskID,

[MemorySizeType](#page-154-5) Size

<span id="page-166-2"></span>**[SWS\_Os\_00513] Definition of API function CheckTaskMemoryAccess** d

[MemoryStartAddressType](#page-154-4) Address,

TaskID Task reference Address Start of memory area

Size Size of memory area

*Return value* [AccessType](#page-153-3) Value which contains the access rights to the memory area. *Description* This service checks if a memory region is write/read/execute accessible and also returns information if the memory region is part of the stack space.

**[SWS\_Os\_00269]** dIf the Task reference <TaskID> in a call of [CheckTaskMemo](#page-166-1)[ryAccess](#page-166-1) is valid, [CheckTaskMemoryAccess](#page-166-1) shall return the access rights of the

**[SWS\_Os\_00314]** dIf an access right (e.g. "read") is not valid for the whole memory area specified in a call of [CheckTaskMemoryAccess](#page-166-1), [CheckTaskMemoryAccess](#page-166-1)

**[SWS\_Os\_00270]** dIf the Task reference <TaskID> in a call of [CheckTaskMemory-](#page-166-1)

**[SWS\_Os\_00518]** dAvailability of [CheckTaskMemoryAccess](#page-166-1): Available in Scalability

167 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[Access](#page-166-1) is not valid, [CheckTaskMemoryAccess](#page-166-1) shall yield no access rights.c

<span id="page-167-0"></span>**8.4.7 [CheckObjectAccess](#page-167-1)**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

Classes 3 and 4.c

[jectAccess](#page-167-1) shall return NO\_ACCESS.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CheckObjectAccess

<span id="page-167-2"></span>**[SWS\_Os\_00256] Definition of API function CheckObjectAccess** d

ApplID OS-Application identifier ObjectType Type of the following parameter

... The object to be examined

*Description* This service determines if the OS-Applications, given by ApplID, is allowed to use the IDs of a Task, Resource, Counter, Alarm or Schedule Table in API calls.

**[SWS\_Os\_00271]** dIf the OS-Application <ApplID> in a call of [CheckObjectAccess](#page-167-1)

**[SWS\_Os\_00272]** dIf the OS-Application <ApplID> in a call of [CheckObjectAccess](#page-167-1) has no access to the queried object, [CheckObjectAccess](#page-167-1) shall return NO\_ACCESS.c

**[SWS\_Os\_00423]** dIf in a call of [CheckObjectAccess](#page-167-1) the object to be examined is not a valid object OR <ApplID> is invalid OR <ObjectType> is invalid THEN [CheckOb-](#page-167-1)

**[SWS\_Os\_00519]** dAvailability of [CheckObjectAccess](#page-167-1): Available in Scalability

168 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

has access to the queried object, [CheckObjectAccess](#page-167-1) shall return ACCESS.c

[NO\\_ACCESS](#page-153-6) otherwise

*Return value* [ObjectAccessType](#page-153-5) ACCESS if the ApplID has access to the object

<span id="page-167-1"></span>[ApplicationType](#page-151-5) ApplID, [ObjectTypeType](#page-154-3) ObjectType,

*Syntax* [ObjectAccessType](#page-153-5) CheckObjectAccess (

void ...

)

<span id="page-168-0"></span>**8.4.8 [CheckObjectOwnership](#page-168-1)**

*Service Name* CheckObjectOwnership

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

OSAPPLICATION.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

Application to which the object belongs.c

Classes 3 and 4 and in multi-core systems.c

*Syntax* [ApplicationType](#page-151-5) CheckObjectOwnership (

void ...

<span id="page-168-2"></span>**[SWS\_Os\_00017] Definition of API function CheckObjectOwnership** d

... The object to be examined

*Description* This service determines to which OS-Application a given Task, ISR, Counter, Alarm or

*Return value* [ApplicationType](#page-151-5) <OS-Application>: the OS-Application to which the object Object

**[SWS\_Os\_00273]** dIf the object <ObjectType> specified in a call of [CheckObjec](#page-168-1)[tOwnership](#page-168-1) exists, [CheckObjectOwnership](#page-168-1) shall return the identifier of the OS-

**[SWS\_Os\_00274]** dIf in a call of [CheckObjectOwnership](#page-168-1) the specified object <ObjectType> is invalid OR the argument of the type (the ". . .") is invalid OR the object does not belong to any OS-Application, [CheckObjectOwnership](#page-168-1) shall return INVALID\_

**[SWS\_Os\_00520]** dAvailability of [CheckObjectOwnership](#page-168-1): Available in Scalability

169 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Type belongs or

[INVALID\\_OSAPPLICATION](#page-151-6) if the object does not exists

<span id="page-168-1"></span>[ObjectTypeType](#page-154-3) ObjectType,

*Parameters (in)* ObjectType Type of the following parameter

Schedule Table belongs

<span id="page-169-0"></span>**8.4.9 [StartScheduleTableRel](#page-169-1)**

*Service Name* StartScheduleTableRel

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

shall return E\_OS\_VALUE.c

c

E\_OS\_ID.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [StatusType](#page-21-29) StartScheduleTableRel (

*Return value* [StatusType](#page-21-29) E\_OK: No Error

the underlying counter.

[StartScheduleTableRel](#page-169-1) shall return E\_OS\_VALUE.c

[StartScheduleTableRel](#page-169-1) shall return E\_OS\_STATE.c

[TickType](#page-21-43) Offset

*Parameters (in)* ScheduleTableID Schedule table to be started

<span id="page-169-2"></span>**[SWS\_Os\_00347] Definition of API function StartScheduleTableRel** d

<span id="page-169-1"></span>[ScheduleTableType](#page-155-5) ScheduleTableID,

*Description* This service starts the processing of a schedule table at "Offset" relative to the "Now" value on

**[SWS\_Os\_00275]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-169-1) is not valid, [StartScheduleTableRel](#page-169-1) shall return

**[SWS\_Os\_00452]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-169-1) is implicitely synchronized ([OsScheduleTblSync-](#page-297-1)

**[SWS\_Os\_00332]** dIf <Offset> in a call of [StartScheduleTableRel](#page-169-1) is zero

**[SWS\_Os\_00276]** dIf the offset <Offset>) is greater than [OsCounterMaxAllowed-](#page-261-0)[Value](#page-261-0) of the underlying Counter minus the Initial Offset, [StartScheduleTableRel](#page-169-1)

**[SWS\_Os\_00277]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableRel](#page-169-1) is not in the state SCHEDULETABLE\_STOPPED,

170 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[Strategy](#page-297-1) = IMPLICIT), [StartScheduleTableRel](#page-169-1) shall return E\_OS\_ID.c

Offset Number of ticks on the counter before the the schedule table processing is started

> E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid. E\_OS\_VALUE (only in EXTENDED status): Offset is greater than (OsCounterMaxAllowedValue - InitialOffset) or is equal to 0. E\_OS\_STATE: Schedule table was already started.

**[SWS\_Os\_00278]** dIf the input parameters of [StartScheduleTableRel](#page-169-1) are valid and the state of ScheduleTable <ScheduleTableID> is SCHEDULETABLE\_STOPPED, then [StartScheduleTableRel](#page-169-1) shall start the processing of a ScheduleTable <ScheduleTableID>. The Initial Expiry Point shall be processed after <Offset> + Initial Offset ticks have elapsed on the underlying Counter. The state of <ScheduleTable ID> is set to SCHEDULETABLE\_RUNNING before the service returns to the caller.c

**[SWS\_Os\_00521]** dAvailability of [StartScheduleTableRel](#page-169-1): Available in all Scala-

<span id="page-170-2"></span>**[SWS\_Os\_00358] Definition of API function StartScheduleTableAbs** d

<span id="page-170-1"></span>[ScheduleTableType](#page-155-5) ScheduleTableID,

*Description* This service starts the processing of a schedule table at an absolute value "Start" on the

**[SWS\_Os\_00348]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableAbs](#page-170-1) is not valid, [StartScheduleTableAbs](#page-170-1) shall return

**[SWS\_Os\_00349]** dIf the <Start> in a call of [StartScheduleTableAbs](#page-170-1) is greater than the [OsCounterMaxAllowedValue](#page-261-0) of the underlying Counter, [StartSched-](#page-170-1)

171 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Start Absolute counter tick value at which the schedule table is started

OsCounterMaxAllowedValue

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid E\_OS\_VALUE (only in EXTENDED status): "Start" is greater than

E\_OS\_STATE: Schedule table was already started

bility Classes.c

<span id="page-170-0"></span>**8.4.10 [StartScheduleTableAbs](#page-170-1)**

*Service Name* StartScheduleTableAbs

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c

E\_OS\_ID.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [StatusType](#page-21-29) StartScheduleTableAbs (

*Return value* [StatusType](#page-21-29) E\_OK: No Error

underlying counter.

[uleTableAbs](#page-170-1) shall return E\_OS\_VALUE.c

[TickType](#page-21-43) Start

*Parameters (in)* ScheduleTableID Schedule table to be started

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid.

E\_OS\_NOFUNC: Schedule table was already stopped

**[SWS\_Os\_00350]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableAbs](#page-170-1) is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00351]** dIf the input parameters of [StartScheduleTableAbs](#page-170-1) are valid and <ScheduleTableID> is in the state SCHEDULETABLE\_STOPPED, [StartSched](#page-170-1)[uleTableAbs](#page-170-1) shall start the processing of ScheduleTable <ScheduleTableID> when the underlying Counter next equals <Start> and shall set the state of <Schedule

- SCHEDULETABLE\_RUNNING (for a non-synchronized / Explicitly synchronized

- SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (for implicitly synchronized

before returning to the user. (The Initial Expiry Point will be processed when the un-

**[SWS\_Os\_00522]** dAvailability of [StartScheduleTableAbs](#page-170-1): Available in all Scala-

<span id="page-171-2"></span>**[SWS\_Os\_00006] Definition of API function StopScheduleTable** d

*Parameters (in)* ScheduleTableID Schedule table to be stopped

schedule table is running.

<span id="page-171-1"></span>[ScheduleTableType](#page-155-5) ScheduleTableID

*Description* This service cancels the processing of a schedule table immediately at any point while the

172 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[StartScheduleTableAbs](#page-170-1) shall return E\_OS\_STATE.c

derlying Counter next equals <Start>+Initial Offset).c

TableID> to

ScheduleTable) OR

ScheduleTable)

bility Classes.c

<span id="page-171-0"></span>**8.4.11 [StopScheduleTable](#page-171-1)**

*Service Name* StopScheduleTable

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) StopScheduleTable (

*Return value* [StatusType](#page-21-29) E\_OK: No Error

)

**[SWS\_Os\_00279]** dIf the ScheduleTable identifier <ScheduleTableID> in a call of [StopScheduleTable](#page-171-1) is not valid, [StopScheduleTable](#page-171-1) shall return E\_OS\_ID.c

**[SWS\_Os\_00280]** dIf the ScheduleTable with identifier <ScheduleTableID> is in state SCHEDULETABLE\_STOPPED when calling [StopScheduleTable](#page-171-1), [StopSched-](#page-171-1)

**[SWS\_Os\_00281]** dIf the input parameters of [StopScheduleTable](#page-171-1) are valid, [StopScheduleTable](#page-171-1)shall set the state of <ScheduleTableID> to SCHED-ULETABLE\_STOPPED and (stop the ScheduleTable <ScheduleTableID> from pro-

**[SWS\_Os\_00523]** dAvailability of [StopScheduleTable](#page-171-1): Available in all Scalability

<span id="page-172-2"></span>[ScheduleTableType](#page-155-5) ScheduleTableID\_From, [ScheduleTableType](#page-155-5) ScheduleTableID\_To

ScheduleTableID\_To Schedule table that provides its series of expiry points

ScheduleTableID\_To

not valid

173 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* This service switches the processing from one schedule table to another schedule table.

E\_OS\_ID (only in EXTENDED status): ScheduleTableID\_From or

E\_OS\_NOFUNC: ScheduleTableID\_From not started E\_OS\_STATE: ScheduleTableID\_To is started or next

[uleTable](#page-171-1) shall return E\_OS\_NOFUNC.c

<span id="page-172-0"></span>**8.4.12 [NextScheduleTable](#page-172-2)**

*Upstream requirements:* [SRS\\_Os\\_00099](#page-30-16)

*Service Name* NextScheduleTable

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) NextScheduleTable (

*Return value* [StatusType](#page-21-29) E\_OK: No error

)

Classes.c

d

c

cessing any further expiry points and) shall return E\_OK.c

<span id="page-172-1"></span>**[SWS\_Os\_00191] Definition of API function NextScheduleTable**

*Parameters (in)* ScheduleTableID\_From Currently processed schedule table

**[SWS\_Os\_00282]** dIf the input parameter <ScheduleTableID\_From> or <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-172-2) is not valid, [NextScheduleTable](#page-172-2) shall

**[SWS\_Os\_00330]** dIf in a call of [NextScheduleTable](#page-172-2) ScheduleTable <Schedule TableID\_To> is driven by different Counter than ScheduleTable <ScheduleTable

**[SWS\_Os\_00283]** dIf the ScheduleTable <ScheduleTableID\_From> in a call of [NextScheduleTable](#page-172-2) is in state SCHEDULETABLE\_STOPPED OR in state SCHED-ULETABLE\_NEXT, [NextScheduleTable](#page-172-2) shall leave the state of <ScheduleTable\_

**[SWS\_Os\_00309]** dIf the ScheduleTable <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-172-2) is not in state SCHEDULETABLE\_STOPPED, [NextSched](#page-172-2)[uleTable](#page-172-2) shall leave the state of <ScheduleTable\_From> and <ScheduleTable\_To>

**[SWS\_Os\_00484]** dIf [OsScheduleTblSyncStrategy](#page-297-1) of <ScheduleTableID\_To> in a call of [NextScheduleTable](#page-172-2) is not equal to the [OsScheduleTblSyncStrategy](#page-297-1) of <ScheduleTableID\_From> then [NextScheduleTable](#page-172-2) shall return E\_OS\_ID.c

**[SWS\_Os\_00284]** dIf the input parameters of [NextScheduleTable](#page-172-2) are valid then [NextScheduleTable](#page-172-2) shall start the processing of ScheduleTable <ScheduleTableID\_To> <ScheduleTableID\_From>.FinalDelay ticks after the Final Expiry Point on <ScheduleTableID\_From> is processed and shall return E\_OK. [NextScheduleTable](#page-172-2) shall process the Initial Expiry Point on <ScheduleTableID\_To> at <ScheduleTableID\_ From>.Final Delay + <ScheduleTable\_To>.Initial Offset ticks after the Final Expiry Point

**[SWS\_Os\_00324]** dIf the input parameters of [NextScheduleTable](#page-172-2) are valid AND the <ScheduleTableID\_From> already has a "next" ScheduleTable then [NextScheduleTable](#page-172-2)shall replace the previous "next" ScheduleTable with <ScheduleTableID\_To> and shall change the old "next" ScheduleTable state to

**[SWS\_Os\_00505]** dIf [OsScheduleTblSyncStrategy](#page-297-1) of the ScheduleTables <ScheduleTableID\_From> and <ScheduleTableID\_To> in a call of [NextSched](#page-172-2)[uleTable](#page-172-2) is EXPLICIT and the Operating System module already synchronizes <ScheduleTableID\_From>, [NextScheduleTable](#page-172-2) shall continue synchonization after

174 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ID\_From> then [NextScheduleTable](#page-172-2) shall return an error E\_OS\_ID.c

From> and <ScheduleTable\_To> unchanged and return E\_OS\_NOFUNC.c

return E\_OS\_ID.c

unchanged and return E\_OS\_STATE.c

on <ScheduleTableID\_From> is processed .c

the start of processing <ScheduleTableID\_To>.c

SCHEDULETABLE\_STOPPED.c

E\_OS\_ID (only in EXTENDED status): ScheduleTableID not valid

E\_OS\_STATE: Schedule table was already started

**[SWS\_Os\_00453]** dIf the <ScheduleTableID\_From> in a call of [NextScheduleTable](#page-172-2) is stopped, [NextScheduleTable](#page-172-2) shall not start the "next" ScheduleTable and

**[SWS\_Os\_00524]** dAvailability of [NextScheduleTable](#page-172-2): Available in all Scalability

<span id="page-174-1"></span>**[SWS\_Os\_00201] Definition of API function StartScheduleTableSynchron**

<span id="page-174-2"></span>[ScheduleTableType](#page-155-5) ScheduleTableID

*Description* This service starts an explicitly synchronized schedule table synchronously.

**[SWS\_Os\_00387]** dIf in a call of [StartScheduleTableSynchron](#page-174-2) the Schedule Table <ScheduleTableID> is not valid OR the ScheduleTable <ScheduleTable ID> is not explicitly synchronized ([OsScheduleTblSyncStrategy](#page-297-1) != EXPLICIT)

**[SWS\_Os\_00388]** dIf the ScheduleTable <ScheduleTableID> in a call of [StartScheduleTableSynchron](#page-174-2) is not in the state SCHEDULETABLE\_STOPPED,

**[SWS\_Os\_00389]** dIf <ScheduleTableID> in a call of [StartScheduleTableSyn](#page-174-2)[chron](#page-174-2) is valid, [StartScheduleTableSynchron](#page-174-2) shall set the state of <Schedule TableID> to SCHEDULETABLE\_WAITING and start the processing of ScheduleTable [<](#page-175-1)ScheduleTableID> after the synchronization count of the ScheduleTable is set via

175 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

change its state to SCHEDULETABLE\_STOPPED.c

<span id="page-174-0"></span>**8.4.13 [StartScheduleTableSynchron](#page-174-2)**

*Upstream requirements:* [SRS\\_Os\\_11002](#page-30-4)

*Service Name* StartScheduleTableSynchron

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) StartScheduleTableSynchron (

*Parameters (in)* ScheduleTableID Schedule table to be started

[StartScheduleTableSynchron](#page-174-2) shall return E\_OS\_ID.c

[StartScheduleTableSynchron](#page-174-2) shall return E\_OS\_STATE.c

*Return value* [StatusType](#page-21-29) E\_OK: No Error

Classes.c

d

c

[SyncScheduleTable](#page-175-1). The Initial Expiry Point shall be processed when (Duration-SyncValue)+InitialOffset ticks have elapsed on the synchronization Counter where:

• SyncValue is the <Value> parameter passed to the [SyncScheduleTable](#page-175-1)

**[SWS\_Os\_00525]** dAvailability of [StartScheduleTableSynchron](#page-174-2): Available in

• Duration is <ScheduleTableID>.[OsScheduleTableDuration](#page-286-1)

<span id="page-175-2"></span>**[SWS\_Os\_00199] Definition of API function SyncScheduleTable**

<span id="page-175-1"></span>[ScheduleTableType](#page-155-5) ScheduleTableID,

Value The current value of the synchronization counter

not valid or schedule

SCHEDULETABLE\_STOPPED

OsScheduleTblSyncStrategy = IMPLICIT)

set or

of range

equal to

*Description* This service provides the schedule table with a synchronization count and start synchronization.

176 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_ID (only in EXTENDED status): The ScheduleTableID was

table can not be synchronized (OsScheduleTblSyncStrategy not

E\_OS\_VALUE (only in EXETENDED status): The <Value> is out

E\_OS\_STATE: The state of schedule table <ScheduleTableID> is

c

d

c

Scalability Classes 2 and 4.c

<span id="page-175-0"></span>**8.4.14 [SyncScheduleTable](#page-175-1)**

*Upstream requirements:* [SRS\\_Os\\_11002](#page-30-4)

*Service Name* SyncScheduleTable

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) SyncScheduleTable (

*Return value* [StatusType](#page-21-29) E\_OK: No errors

)

[TickType](#page-21-43) Value

*Parameters (in)* ScheduleTableID Schedule table to be synchronized

• InitialOffset is the shortest expiry point offset in <ScheduleTableID>

**[SWS\_Os\_00454]** dIf the <ScheduleTableID> in a call of [SyncScheduleTable](#page-175-1) is not valid OR ScheduleTable can not be explicitely synchronized ([OsScheduleT](#page-297-1)[blSyncStrategy](#page-297-1) is not equal to EXPLICIT) [SyncScheduleTable](#page-175-1) shall return

**[SWS\_Os\_00455]** dIf the <Value> in a call of [SyncScheduleTable](#page-175-1) is greater or equal than the [OsScheduleTableDuration](#page-286-1), [SyncScheduleTable](#page-175-1) shall return

**[SWS\_Os\_00456]** dIf the state of the ScheduleTable <ScheduleTableID> in a call of [SyncScheduleTable](#page-175-1) is equal to SCHEDULETABLE\_STOPPED or SCHED-

**[SWS\_Os\_00457]** dIf the parameters in a call of [SyncScheduleTable](#page-175-1) are valid, [SyncScheduleTable](#page-175-1) shall provide the Operating System module with the current synchronization count for the given ScheduleTable. (It is used to synchronize the

**[SWS\_Os\_00526]** dAvailability of [SyncScheduleTable](#page-175-1): Available in Scalability

ULETABLE\_NEXT [SyncScheduleTable](#page-175-1) shall return E\_OS\_STATE.c

processing of the ScheduleTable to the synchronization Counter.)c

<span id="page-176-2"></span>**[SWS\_Os\_00422] Definition of API function SetScheduleTableAsync** d

<span id="page-176-1"></span>[ScheduleTableType](#page-155-5) ScheduleTableID

*Parameters (in)* ScheduleTableID Schedule table for which status is requested

177 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

E\_OS\_ID.c

E\_OS\_VALUE.c

Classes 2 and 4.c

<span id="page-176-0"></span>**8.4.15 [SetScheduleTableAsync](#page-176-1)**

*Service Name* SetScheduleTableAsync

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [StatusType](#page-21-29) SetScheduleTableAsync (

*Return value* [StatusType](#page-21-29) E\_OK: No Error

*Description* This service stops synchronization of a schedule table.

**[SWS\_Os\_00362]** dIf [SetScheduleTableAsync](#page-176-1) is called for a running Schedule Table, the Operating System module shall stop further synchronization until a [Sync-](#page-175-1)

**[SWS\_Os\_00323]** dIf [SetScheduleTableAsync](#page-176-1) is called for a running Schedule Table the Operating System module shall continue to process expiry points on the

**[SWS\_Os\_00458]** dIf [OsScheduleTblSyncStrategy](#page-297-1) of <ScheduleTableID> in a call of [SetScheduleTableAsync](#page-176-1) is not equal to EXPLICIT OR if <ScheduleTable

**[SWS\_Os\_00483]** dIf the current state of the <ScheduleTableID> in a call of [SetScheduleTableAsync](#page-176-1) equals to SCHEDULETABLE\_STOPPED, SCHED-ULETABLE\_NEXT or SCHEDULETABLE\_WAITING then [SetScheduleTableAsync](#page-176-1)

**[SWS\_Os\_00300]** dIf the current state of <ScheduleTableID> in a call of [SetSched](#page-176-1)[uleTableAsync](#page-176-1) equals SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS (or SCHEDULETABLE\_RUNNING) then [SetScheduleTableAsync](#page-176-1) shall set (or keep in case of SCHEDULETABLE\_RUNNING) the status of <ScheduleTableID> to SCHED-

**[SWS\_Os\_00527]** dAvailability of [SetScheduleTableAsync](#page-176-1): Available in Scalability

<span id="page-177-1"></span>**[SWS\_Os\_00227] Definition of API function GetScheduleTableStatus**

<span id="page-177-2"></span>[ScheduleTableType](#page-155-5) ScheduleTableID, [ScheduleTableStatusRefType](#page-156-2) ScheduleStatus

*Parameters (in)* ScheduleTableID Schedule table for which status is requested

5

178 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ID> is invalid then [SetScheduleTableAsync](#page-176-1) shall return E\_OS\_ID.c

[ScheduleTable](#page-175-1) call is made.c

ScheduleTable.c

shall return E\_OS\_STATE.c

ULETABLE\_RUNNING.c

<span id="page-177-0"></span>**8.4.16 [GetScheduleTableStatus](#page-177-2)**

*Upstream requirements:* [SRS\\_Os\\_11002](#page-30-4)

*Service Name* GetScheduleTableStatus

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [StatusType](#page-21-29) GetScheduleTableStatus (

Classes 2 and 4.c

d

E\_OS\_ID (only in EXTENDED status): Invalid ScheduleTableID

4

*Description* This service queries the state of a schedule table (also with respect to synchronization).

**[SWS\_Os\_00289]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-177-2) is NOT started, [GetScheduleTableStatus](#page-177-2) shall pass back SCHEDULETABLE\_STOPPED via the reference parameter <ScheduleStatus>

**[SWS\_Os\_00353]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-177-2) was used in a [NextScheduleTable](#page-172-2) call AND waits for the end of the current ScheduleTable, [GetScheduleTableStatus](#page-177-2) shall return SCHEDULETABLE\_NEXT via the reference parameter <ScheduleStatus> AND shall re-

**[SWS\_Os\_00354]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-177-2) is configured with explicit synchronization AND <ScheduleTableID> was started with [StartScheduleTableSynchron](#page-174-2)AND no synchronization count was provided to the Operating System, [GetScheduleTableStatus](#page-177-2) shall return SCHEDULETABLE\_WAITING via the reference parameter <ScheduleStatus>

**[SWS\_Os\_00290]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-177-2) is started AND synchronous, [GetScheduleTa](#page-177-2)[bleStatus](#page-177-2) shall pass back SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS via the

**[SWS\_Os\_00291]** dIf the ScheduleTable <ScheduleTableID> in a call of [GetScheduleTableStatus](#page-177-2) is started AND NOT synchronous (deviation is not within the precision interval OR the ScheduleTable has been set asynchronous), [GetScheduleTableStatus](#page-177-2) shall pass back SCHEDULETABLE\_RUNNING via the ref-

**[SWS\_Os\_00293]** dIf the identifier <ScheduleTableID> in a call of [GetScheduleTa-](#page-177-2)

**[SWS\_Os\_00528]** dAvailability of [GetScheduleTableStatus](#page-177-2): Available in all Scal-

179 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[bleStatus](#page-177-2) is NOT valid, [GetScheduleTableStatus](#page-177-2) shall return E\_OS\_ID.c

reference parameter <ScheduleStatus> AND shall return E\_OK.c

erence parameter ScheduleStatus AND shall return E\_OK.c

*Parameters (out)* ScheduleStatus Reference to ScheduleTableStatusType

*Return value* [StatusType](#page-21-29) E\_OK: No Error

*Parameters (inout)* None

*Available via* Os.h

AND shall return E\_OK.c

AND shall return E\_OK.c

ability Classes.c

turn E\_OK.c

c

E\_OS\_ID (only in EXTENDED status): The CounterID was not valid or counter is implemented in hardware and can not be

incremented by software

**[SWS\_Os\_00285]** dIf the input parameter <CounterID> in a call of [Increment-](#page-179-1)[Counter](#page-179-1) is not valid OR the Counter is a hardware Counter, [IncrementCounter](#page-179-1)

dIf the input parameter of [IncrementCounter](#page-179-1) is valid, [IncrementCounter](#page-179-1) shall increment the Counter <CounterID> by one (if any alarm connected to this Counter

**[SWS\_Os\_00321]** dIf in a call of [IncrementCounter](#page-179-1) an error happens during the execution of an alarm action, e.g. E\_OS\_LIMIT caused by a Task activation, [Incre](#page-179-1)[mentCounter](#page-179-1) shall call the error hook(s), but the [IncrementCounter](#page-179-1) service itself

**[SWS\_Os\_00529]** dCaveats of [IncrementCounter](#page-179-1): If called from a Task,

**[SWS\_Os\_00530]** dAvailability of [IncrementCounter](#page-179-1): Available in all Scalability

180 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

expires, the given action, e.g. Task activation, is done) and shall return E\_OK.c

<span id="page-179-0"></span>**8.4.17 [IncrementCounter](#page-179-1)**

*Service Name* IncrementCounter

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

shall return E\_OS\_ID.c

*Upstream requirements:* [SRS\\_Os\\_11020](#page-31-14)

<span id="page-179-3"></span>**[SWS\_Os\_00286]**

shall return E\_OK.c

Classes.c

rescheduling may take place.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) IncrementCounter (

*Return value* [StatusType](#page-21-29) E\_OK: No errors

*Description* This service increments a software counter.

)

<span id="page-179-2"></span>**[SWS\_Os\_00399] Definition of API function IncrementCounter** d

<span id="page-179-1"></span>[CounterType](#page-228-1) CounterID

*Parameters (in)* CounterID The Counter to be incremented

E\_OS\_ID (only in EXTENDED status): The <CounterID> was not

<span id="page-180-0"></span>**8.4.18 [GetCounterValue](#page-180-1)**

*Service Name* GetCounterValue

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* Os.h

via <Value> and return E\_OK.c

c

Classes.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) GetCounterValue (

*Return value* [StatusType](#page-21-29) E\_OK: No errors

)

<span id="page-180-2"></span>**[SWS\_Os\_00383] Definition of API function GetCounterValue** d

<span id="page-180-1"></span>[CounterType](#page-228-1) CounterID, TickRefType Value

*Parameters (in)* CounterID The Counter which tick value should be read

*Parameters (out)* Value Contains the current tick value of the counter

[Value](#page-180-1) is not valid, [GetCounterValue](#page-180-1) shall return E\_OS\_ID.c

SOFTWARE the current "software" tick value is returned.c

valid *Description* This service reads the current count value of a counter (returning either the hardware timer

**[SWS\_Os\_00376]** dIf the input parameter <CounterID> in a call of [GetCounter-](#page-180-1)

**[SWS\_Os\_00377]** dIf the input parameter <CounterID> in a call of [GetCounter-](#page-180-1)[Value](#page-180-1) is valid, [GetCounterValue](#page-180-1) shall return the current tick value of the Counter

**[SWS\_Os\_00531]** dCaveats of [GetCounterValue](#page-180-1): Note that for counters of [Os-](#page-262-1)[CounterType](#page-262-1) = HARDWARE the real timer value (the - possibly adjusted - hardware value, see [\[SWS\\_Os\\_00384\]](#page-38-3)) is returned, whereas for counters of [OsCounterType](#page-262-1) =

**[SWS\_Os\_00532]** dAvailability of [GetCounterValue](#page-180-1): Available in all Scalability

181 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ticks if counter is driven by hardware or the software ticks when user drives counter).

<span id="page-181-0"></span>**8.4.19 [GetElapsedValue](#page-181-1)**

*Service ID [hex]* 0x11

*Available via* Os.h

E\_OS\_VALUE.c

Classes.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* GetElapsedValue

*Syntax* [StatusType](#page-21-29) GetElapsedValue (

)

<span id="page-181-2"></span>**[SWS\_Os\_00392] Definition of API function GetElapsedValue** d

<span id="page-181-1"></span>[CounterType](#page-228-1) CounterID, TickRefType Value, TickRefType ElapsedValue

*Parameters (out)* ElapsedValue The difference to the previous read value

[Value](#page-181-1) is not valid [GetElapsedValue](#page-181-1) shall return E\_OS\_ID.c

*Parameters (inout)* Value in: the previously read tick value of the counter out: the current

valid

not valid *Description* This service gets the number of ticks between the current tick value and a previously read tick

**[SWS\_Os\_00381]** dIf the input parameter <CounterID> in a call of [GetElapsed-](#page-181-1)

**[SWS\_Os\_00391]** dIf the <Value> in a call of [GetElapsedValue](#page-181-1) is larger than the max allowed value of the <CounterID>, [GetElapsedValue](#page-181-1) shall return

**[SWS\_Os\_00382]** dIf the input parameters in a call of [GetElapsedValue](#page-181-1) are valid, [GetElapsedValue](#page-181-1) shall return the number of elapsed ticks since the given <Value>

**[SWS\_Os\_00460]** d[GetElapsedValue](#page-181-1) shall return the current tick value of the

**[SWS\_Os\_00533]** dCaveats of [GetElapsedValue](#page-181-1):If the timer already passed the <Value> value a second (or multiple) time, the result returned is wrong. The reason is

**[SWS\_Os\_00534]** dAvailability of [GetElapsedValue](#page-181-1): Available in all Scalability

182 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tick value of the counter

E\_OS\_ID (only in EXTENDED status): The CounterID was not

E\_OS\_VALUE (only in EXTENDED status): The given Value was

*Parameters (in)* CounterID The Counter to be read

*Return value* [StatusType](#page-21-29) E\_OK: No errors

value.

value via <ElapsedValue> and shall return E\_OK.c

that the service can not detect such a relative overflow.c

Counter in the <Value> parameter.c

<span id="page-182-0"></span>**8.4.20 [TerminateApplication](#page-182-2)**

*Upstream requirements:* [SRS\\_Os\\_11022](#page-31-3)

*Service Name* TerminateApplication

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

E\_OS\_ACCESS.c

E\_OS\_STATE.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [StatusType](#page-21-29) TerminateApplication (

*Return value* [StatusType](#page-21-29) E\_OK: No errors

specific error hook belongs.

d

c

<span id="page-182-1"></span>**[SWS\_Os\_00258] Definition of API function TerminateApplication**

<span id="page-182-2"></span>[ApplicationType](#page-151-5) Application, [RestartType](#page-157-2) RestartOption

Application The identifier of the OS-Application to be terminated. If the caller

<Application> (only in EXTENDED status)

terminating <Application>

RestartOption Parameter is no longer used and ignored.

status)

*Description* This service terminates the OS-Application to which the calling Task/Category 2 ISR/application

**[SWS\_Os\_00493]** dIf the input parameter <Application> in a call of [TerminateAp-](#page-182-2)

**[SWS\_Os\_00494]** dIf the input parameter <Application> in a call of [TerminateAp](#page-182-2)[plication](#page-182-2) is valid AND the caller belongs to a non-trusted OS-Application AND the caller does not belong to <Application> [TerminateApplication](#page-182-2) shall return

**[SWS\_Os\_00507]** dIf the state of <Application> in a call of [TerminateAp](#page-182-2)[plication](#page-182-2) is APPLICATION\_TERMINATED [TerminateApplication](#page-182-2) shall return

<span id="page-182-3"></span>**[SWS\_Os\_00287]** dIf the parameters in a call of [TerminateApplication](#page-182-2) are valid and the above criteria are met [TerminateApplication](#page-182-2) shall terminate <Application> (i.e. to kill all Tasks, disable the interrupt sources of those ISRs which belong to the OS-Application and free all other OS resources associated with the application).

183 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[plication](#page-182-2) is not valid [TerminateApplication](#page-182-2) shall return E\_OS\_ID.c

belongs to <Application> the call results in a self termination.

E\_OS\_ID: <Application> was not valid (only in EXTENDED

E\_OS\_STATE: The state of <Application> does not allow

E\_OS\_ACCESS: The caller does not have the right to terminate

The <Application> state is set to APPLICATION\_TERMINATED. If the caller belongs to <Application> [TerminateApplication](#page-182-2) shall not return, otherwise it shall return

• If no applications are configured the implementation shall make sure that this

• Tasks and interrupts that are owned by a trusted application can terminate any OS-Application. Tasks and interrupts that are owned by a non-trusted application

Note: Although trusted OS-Application can be forcibly terminated by Tasks/Interrupts of other trusted OS-Applications it is not recommended. This may have further impacts, e.g. to users who are currently part of such an OS-Application via a [CallTrusted-](#page-162-2)

**[SWS\_Os\_00536]** dAvailability of [TerminateApplication](#page-182-2): Available in Scalability

<span id="page-183-2"></span>**[SWS\_Os\_00499] Definition of API function GetApplicationState** d

<span id="page-183-1"></span>[ApplicationType](#page-151-5) Application, [ApplicationStateRefType](#page-152-4) Value

*Parameters (out)* Value The current state of the application

*Description* This service returns the current state of an OS-Application.

*Parameters (in)* Application The OS-Application from which the state is requested

184 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_ID: <Application> is not valid (only in EXTENDED status)

**[SWS\_Os\_00535]** dCaveats of [TerminateApplication](#page-182-2):

can only terminate their owning OS-Application.

service is not available.

<span id="page-183-0"></span>**8.4.21 [GetApplicationState](#page-183-1)**

*Service Name* GetApplicationState

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* Os.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [StatusType](#page-21-29) GetApplicationState (

*Return value* [StatusType](#page-21-29) E\_OK: No errors

)

E\_OK.c

c

[Function](#page-162-2) call.

Classes 3 and 4.c

**[SWS\_Os\_00495]** dIf the <Application> in a call of [GetApplicationState](#page-183-1) is not

**[SWS\_Os\_00496]** dIf the parameters in a call of [GetApplicationState](#page-183-1) are valid, [GetApplicationState](#page-183-1) shall return the state of OS-Application <Application> in

**[SWS\_Os\_00537]** dAvailability of [GetApplicationState](#page-183-1): Available in Scalability

<span id="page-184-1"></span>**[SWS\_Os\_00672] Definition of API function GetNumberOfActivatedCores**

*Return value* uint32 Number of cores running the AUTOSAR OS (see below) *Description* The function returns the number of cores running the AUTOSAR OS. This function might be a

The function [GetNumberOfActivatedCores](#page-184-3) shall be callable from within a Task

dThe return value of [GetNumberOfActivatedCores](#page-184-3) shall be less or equal to the

185 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

valid [GetApplicationState](#page-183-1) shall return E\_OS\_ID.c

<span id="page-184-0"></span>**8.4.22 [GetNumberOfActivatedCores](#page-184-3)**

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

*Service Name* GetNumberOfActivatedCores

<span id="page-184-3"></span>macro.

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

configured value of [OsNumberOfCores](#page-277-1).c

and an Category 2 ISR. Otherwise the behavior is unspecified.

*Service ID [hex]* 0x15

*Available via* Os.h

<span id="page-184-2"></span>**[SWS\_Os\_00673]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* uint32 GetNumberOfActivatedCores ( void )

<Value>.c

d

c

Classes 3 and 4.c

<span id="page-185-0"></span>**8.4.23 [GetCoreID](#page-185-6)**

d

c

d

<span id="page-185-2"></span>**[SWS\_Os\_00674] Definition of API function GetCoreID**

*Return value* [CoreIdType](#page-158-3) The return value is the unique ID of the core.

dThe function [GetCoreID](#page-185-6) shall return the unique logical CoreID of the core on which the function is called. The value is defined in the configuration parameter EcucCoreId.c

5

186 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

*Syntax* [CoreIdType](#page-158-3) GetCoreID (

<span id="page-185-6"></span>void )

*Description* The function returns a unique core identifier.

<span id="page-185-4"></span>**[SWS\_Os\_00676] Definition of API function StartCore**

<span id="page-185-5"></span>[CoreIdType](#page-158-3) CoreID, [StatusType\\*](#page-21-29) Status

*Service Name* GetCoreID

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x16

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80001](#page-32-1)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Syntax* void StartCore (

)

*Parameters (in)* CoreID Core identifier

*Service Name* StartCore

*Service ID [hex]* 0x17

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-185-3"></span>**[SWS\_Os\_00675]**

<span id="page-185-1"></span>**8.4.24 [StartCore](#page-185-5)**

E\_OS\_ID: Core ID is invalid. E\_OS\_ACCESS: The function was called after starting the OS. E\_OS\_STATE: The Core is already

Return value of the function in standard status E\_OK: No Error

4

*Parameters (out)* Status Return value of the function in extended status: E\_OK: No Error

*Description* It is not supported to call this function after StartOS(). The function starts the core specified by

dThe function [StartCore](#page-185-5) shall start one core that shall run under the control of the

dCalls to the [StartCore](#page-185-5) function after [StartOS](#page-21-10) shall return with E\_OS\_ACCESS and

dIf the parameter CoreIDs refers to a core that was already started by the function

187 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[StartCore](#page-185-5) the related core is ignored and E\_OS\_STATE shall be returned.c

dThere is no call to the [ErrorHook](#page-21-24) if an error occurs during [StartCore](#page-185-5).c

activated.

the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this function StartOS shall be called on

*Parameters (inout)* None

*Return value* None

*Available via* Os.h

<span id="page-186-0"></span>**[SWS\_Os\_00677]**

AUTOSAR OS.c

<span id="page-186-1"></span>**[SWS\_Os\_00678]**

<span id="page-186-2"></span>**[SWS\_Os\_00679]**

<span id="page-186-3"></span>**[SWS\_Os\_00681]**

c

the core.

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

*Upstream requirements:* [SRS\\_Os\\_80006](#page-32-5)

the core shall not be started.c

<span id="page-187-0"></span>**8.4.25 [GetSpinlock](#page-187-5)**

d

c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Syntax* [StatusType](#page-21-29) GetSpinlock (

)

*Service Name* GetSpinlock

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

to a spinlock that does not exist.c

<span id="page-187-2"></span>**[SWS\_Os\_00687]**

<span id="page-187-3"></span>**[SWS\_Os\_00688]**

<span id="page-187-4"></span>**[SWS\_Os\_00689]**

<span id="page-187-1"></span>**[SWS\_Os\_00686] Definition of API function GetSpinlock**

<span id="page-187-5"></span>[SpinlockIdType](#page-158-4) SpinlockId

*Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

accessed.

successfully taken or an error has occurred. The spinlock mechanism is an active polling

*Description* GetSpinlock tries to occupy a spin-lock variable. If the function returns, either the lock is

mechanism. The function does not cause a de-scheduling.

dThe function [GetSpinlock](#page-187-5) shall occupy a spinlock. If the spinlock is already occu-

dThe function [GetSpinlock](#page-187-5) shall return E\_OK if no error was detected. The spinlock

dThe function [GetSpinlock](#page-187-5) shall return E\_OS\_ID if the parameter SpinlockID refers

188 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

pied the function shall busy wait until the spinlock becomes available.c

is now occupied by the calling Task/Category 2 ISR on the calling core.c

E\_OS\_ID - In extended status: The SpinlockId is invalid E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a TASK on the same core. This would cause a deadlock. E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while a TASK on the same core is holding a different spinlock in a way that may cause a deadlock. E\_OS\_ACCESS - In extended status: The spinlock cannot be

*Return value* [StatusType](#page-21-29) E\_OK - In standard and extended status : No Error

<span id="page-188-1"></span>**[SWS\_Os\_00690]**

<span id="page-188-2"></span>**[SWS\_Os\_00691]**

<span id="page-188-3"></span>**[SWS\_Os\_00692]**

<span id="page-188-4"></span>**[SWS\_Os\_00693]**

<span id="page-188-5"></span>**[SWS\_Os\_00694]**

d

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Syntax* [StatusType](#page-21-29) ReleaseSpinlock (

)

*Service Name* ReleaseSpinlock

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-188-0"></span>**8.4.26 [ReleaseSpinlock](#page-188-7)**

gory 2 ISR on the same core.c

with the configured order.c

dThe function [GetSpinlock](#page-187-5) shall return E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter SpinlockID is already occupied by a Task/Cate-

dThe function [GetSpinlock](#page-187-5) shall return E\_OS\_NESTING\_DEADLOCK if the sequence by which multiple spinlocks are occupied at the same time on one core do not comply

dThe function [GetSpinlock](#page-187-5) shall return E\_OS\_ACCESS if the accessing OS-

dIt shall be allowed to call the function [GetSpinlock](#page-187-5) while interrupts are disabled.c

dIt shall be allowed to call the function [GetSpinlock](#page-187-5) while a Resource is occupied.c

5

189 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Application was not listed in the configuration ([OsSpinlock](#page-297-2)).c

<span id="page-188-6"></span>**[SWS\_Os\_00695] Definition of API function ReleaseSpinlock**

<span id="page-188-7"></span>[SpinlockIdType](#page-158-4) SpinlockId

E\_OS\_ID - In extended status: The SpinlockId is invalid. E\_OS\_STATE - In extended status: The Spinlock is not occupied

E\_OS\_ACCESS - In extended status: The Spinlock cannot be

E\_OS\_NOFUNC - In extended status: Attempt to release a spinlock while another spinlock (or resource) has to be released before.

4 *Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

by the TASK

TASK all spinlock variables that have been occupied with GetSpinlock() shall be released.

accessed.

*Description* ReleaseSpinlock releases a spinlock variable that was occupied before. Before terminating a

dThe function [ReleaseSpinlock](#page-188-7) shall release a spinlock that has been occupied by the same (calling) Task. If the related [GetSpinlock](#page-187-5) call used configured locks [\(](#page-298-0) [OsSpinlockLockMethod](#page-298-0)) the function shall also perform the undo of the used lock.c

dThe function [ReleaseSpinlock](#page-188-7) shall return E\_OK if no error was detected. The

dThe function [ReleaseSpinlock](#page-188-7) shall return E\_OS\_ID if the parameter SpinlockID

dThe function [ReleaseSpinlock](#page-188-7) shall return E\_OS\_STATE if the parameter Spinlock

dThe function [ReleaseSpinlock](#page-188-7) shall return E\_OS\_ACCESS if the Task has no ac-

190 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

spinlock is now free and can be occupied by the same or other Tasks.c

ID refers to a spinlock that is not occupied by the calling Task.c

cess to the spinlock referred by the parameter SpinlockIDc

Before calling WaitEVENT all Spinlocks shall be released.

*Return value* [StatusType](#page-21-29) E\_OK - In standard and extended status: No Error

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

refers to a spinlock that does not exist.c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-189-0"></span>**[SWS\_Os\_00696]**

<span id="page-189-1"></span>**[SWS\_Os\_00697]**

<span id="page-189-2"></span>**[SWS\_Os\_00698]**

<span id="page-189-3"></span>**[SWS\_Os\_00699]**

<span id="page-189-4"></span>**[SWS\_Os\_00700]**

c

<span id="page-190-1"></span>**[SWS\_Os\_00701]**

d

c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Syntax* [StatusType](#page-21-29) TryToGetSpinlock (

)

*Service Name* TryToGetSpinlock

*Service ID [hex]* 0x1b

*Parameters (inout)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-190-3"></span>**[SWS\_Os\_00704]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

functionality shall be performed.c

<span id="page-190-0"></span>**8.4.27 [TryToGetSpinlock](#page-190-4)**

dThe function [ReleaseSpinlock](#page-188-7) shall return E\_OS\_NOFUNC if the Task tries to release a spinlock while another spinlock (or Resource) has to be released before. No

<span id="page-190-2"></span>**[SWS\_Os\_00703] Definition of API function TryToGetSpinlock**

<span id="page-190-4"></span>[SpinlockIdType](#page-158-4) SpinlockId, [TryToGetSpinlockType\\*](#page-159-4) Success

*Parameters (out)* Success Returns if the lock has been occupied or not *Return value* [StatusType](#page-21-29) E\_OK - In standard and extended status: No Error

"Success" and returns with E\_OK.

and if available occupy it. The result of success is returned.c

*Parameters (in)* SpinlockId The value refers to the spinlock instance that shall be locked.

may cause a deadlock.

spinlock is already occupied by a TASK on a different core the function sets the OUT parameter

accessed.

dThe function [TryToGetSpinlock](#page-190-4) shall atomically test the availability of the spinlock

191 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* TryToGetSpinlock has the same functionality as GetSpinlock with the difference that if the

E\_OS\_ID - In extended status: The SpinlockId is invalid. E\_OS\_INTERFERENCE\_DEADLOCK - In extended status: A TASK tries to occupy the spinlock while the lock is already occupied by a TASK on the same core. This would cause a deadlock. E\_OS\_NESTING\_DEADLOCK - In extended status: A TASK tries to occupy a spinlock while holding a different spinlock in a way that

E\_OS\_ACCESS - In extended status: The spinlock cannot be

<span id="page-191-0"></span>**[SWS\_Os\_00705]**

<span id="page-191-1"></span>**[SWS\_Os\_00706]**

<span id="page-191-2"></span>**[SWS\_Os\_00707]**

<span id="page-191-3"></span>**[SWS\_Os\_00708]**

the same core.c

<span id="page-191-4"></span>**[SWS\_Os\_00709]**

<span id="page-191-5"></span>**[SWS\_Os\_00710]**

<span id="page-191-6"></span>**[SWS\_Os\_00711]**

abled.c

deadlock.c

cess" shall be undefined.c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

refers to a spinlock that does not exist.c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

access to the spinlock referred by the parameter SpinlockIDc

dThe function [TryToGetSpinlock](#page-190-4) shall set the OUT parameter "Success" to TRY-TOGETSPINLOCK\_SUCCESS if the spinlock was successfully occupied, and TRYTO-

dIf the function [TryToGetSpinlock](#page-190-4) does not return E\_OK, the OUT parameter "Suc-

dThe function [TryToGetSpinlock](#page-190-4) shall return E\_OS\_ID if the parameter SpinlockID

dThe function [TryToGetSpinlock](#page-190-4) shall return E\_OS\_INTERFERENCE\_DEADLOCK if the spinlock referred by the parameter SpinlockID is already occupied by a Task on

dThe function [TryToGetSpinlock](#page-190-4) shall return E\_OS\_NESTING\_DEADLOCK if a Task tries to occupy a spinlock while holding a different spinlock in a way that may cause a

dThe function [TryToGetSpinlock](#page-190-4) shall return E\_OS\_ACCESS if the Task has no

dIt shall be allowed to call the function [TryToGetSpinlock](#page-190-4) while interrupts are dis-

192 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

GETSPINLOCK\_NOSUCCESS if not. In both cases E\_OK shall be returned.c

<span id="page-192-5"></span>**[SWS\_Os\_00712]**

occupied.c

d

c

*Upstream requirements:* [SRS\\_Os\\_80021](#page-33-1)

<span id="page-192-0"></span>**8.4.28 [ShutdownAllCores](#page-192-6)**

*Service Name* ShutdownAllCores

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

*Upstream requirements:* [SRS\\_Os\\_80007](#page-32-7)

d[ShutdownAllCores](#page-192-6) shall not return.c

<span id="page-192-2"></span>**[SWS\_Os\_00714]**

<span id="page-192-3"></span>**[SWS\_Os\_00715]**

<span id="page-192-4"></span>**[SWS\_Os\_00716]**

[Cores](#page-192-6).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void ShutdownAllCores (

)

dIt shall be allowed to call the function [TryToGetSpinlock](#page-190-4) while a Resource is

<span id="page-192-1"></span>**[SWS\_Os\_00713] Definition of API function ShutdownAllCores**

*Parameters (in)* Error <Error> needs to be a valid error code supported by the

*Description* After this service the OS on all AUTOSAR cores is shut down. Allowed at TASK level and ISR

dA synchronized shutdown shall be triggered by the API function [ShutdownAll-](#page-192-6)

dIf [ShutdownAllCores](#page-192-6) is called from non trusted code the call shall be ignored.c

193 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

AUTOSAR OS.

level and also internally by the OS. The function will never return. The function will force other

*Upstream requirements:* [SRS\\_Os\\_80007,](#page-32-7) [SRS\\_BSW\\_00336](#page-30-1)

<span id="page-192-6"></span>[StatusType](#page-21-29) Error

cores into a shutdown.

<span id="page-193-0"></span>**8.4.29 [ControlIdle](#page-193-5)**

d

c

*Upstream requirements:* [SRS\\_Os\\_80022](#page-34-0)

*Syntax* [StatusType](#page-21-29) ControlIdle (

)

*Return value* [StatusType](#page-21-29) E\_OK: No Error

IDLE\_NO\_HALT.

*Service Name* ControlIdle

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80023](#page-34-1)

*Upstream requirements:* [SRS\\_Os\\_80023](#page-34-1)

*Upstream requirements:* [SRS\\_Os\\_80023](#page-34-1)

core systems the check of CoreID shall be omitted.c

<span id="page-193-2"></span>**[SWS\_Os\_00770]**

rameters are validc

<span id="page-193-3"></span>**[SWS\_Os\_00771]**

<span id="page-193-4"></span>**[SWS\_Os\_00802]**

mode.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-193-1"></span>**[SWS\_Os\_00769] Definition of API function ControlIdle**

<span id="page-193-5"></span>[CoreIdType](#page-158-3) CoreID, [IdleModeType](#page-159-5) IdleMode

*Parameters (in)* CoreID selects the core which idle mode is set

IdleMode the mode which shall be performed during idle time

the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is

idleMode *Description* This API allows the caller to select the idle mode action which is performed during idle time of

dThe function [ControlIdle](#page-193-5) shall return E\_OK if no error was detected and the pa-

dThe function [ControlIdle](#page-193-5) shall return E\_OS\_ID if the parameter CoreID or Idle Mode is invalid (e.g. refered core does not exist; idle mode is not known). In single

dIf the core (given by CoreID) is already in another idle mode (different to the given Idle Mode) the new IdleMode shall become effective the next time that core enters the idle

194 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

E\_OS\_ID (only EXTENDED status): Invalid core and/or invalid

<span id="page-194-0"></span>**8.4.30 [ReadPeripheral8](#page-194-3), [ReadPeripheral16](#page-194-4), [ReadPeripheral32](#page-195-1)**

<span id="page-194-1"></span>**[SWS\_Os\_91013] Definition of API function ReadPeripheral8**

<span id="page-194-3"></span>[AreaIdType](#page-159-6) Area, const uint8\* Address, uint8\* ReadValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service returns the content of a given memory location (<Address>).

<span id="page-194-2"></span>**[SWS\_Os\_91015] Definition of API function ReadPeripheral16**

<span id="page-194-4"></span>[AreaIdType](#page-159-6) Area, const uint16\* Address, uint16\* ReadValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Parameters (out)* ReadValue content of the given memory location (<Address>)

5

195 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Parameters (out)* ReadValue content of the given memory location (<Address>)

(EXTENDED status)

(EXTENDED status)

the given

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) ReadPeripheral8 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

*Service Name* ReadPeripheral8

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) ReadPeripheral16 (

)

*Service Name* ReadPeripheral16

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

d

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

the given

*Description* This service returns the content of a given memory location (<Address>).

<span id="page-195-0"></span>**[SWS\_Os\_91014] Definition of API function ReadPeripheral32**

<span id="page-195-1"></span>[AreaIdType](#page-159-6) Area, const uint32\* Address, uint32\* ReadValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service returns the content of a given memory location (<Address>).

*Parameters (out)* ReadValue content of the given memory location (<Address>)

(EXTENDED status)

(EXTENDED status)

the given

196 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

(EXTENDED status)

(EXTENDED status)

*Return value* [StatusType](#page-21-29) E\_OK No error

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) ReadPeripheral32 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

*Service Name* ReadPeripheral32

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

c

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

(EXTENDED status)

(EXTENDED status)

the given

<span id="page-196-0"></span>**8.4.31 [WritePeripheral8](#page-196-3), [WritePeripheral16](#page-196-4), [WritePeripheral32](#page-197-1)**

<span id="page-196-1"></span>**[SWS\_Os\_91010] Definition of API function WritePeripheral8**

<span id="page-196-3"></span>[AreaIdType](#page-159-6) Area, uint8\* Address, uint8 WriteValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Description* This service writes the <value> to a given memory location (<memory address>).

<span id="page-196-2"></span>**[SWS\_Os\_91012] Definition of API function WritePeripheral16**

*Parameters (out)* WriteValue value to be written at the memory address

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) WritePeripheral8 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

*Service Name* WritePeripheral8

*Service ID [hex]* 0x2b

*Parameters (inout)* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) WritePeripheral16 (

)

<span id="page-196-4"></span>[AreaIdType](#page-159-6) Area, uint16\* Address, uint16 WriteValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

5

197 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Parameters (out)* WriteValue value to be written at the memory address

*Service Name* WritePeripheral16

*Service ID [hex]* 0x2c

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

d

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

E\_OS\_ACCESS The calling task or ISR is not allowed to access

4

the given

*Description* This service writes the <value> to a given memory location (<memory address>).

<span id="page-197-0"></span>**[SWS\_Os\_91011] Definition of API function WritePeripheral32**

(EXTENDED status)

(EXTENDED status)

*Return value* [StatusType](#page-21-29) E\_OK No error

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) WritePeripheral32 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

<span id="page-197-1"></span>[AreaIdType](#page-159-6) Area, uint32\* Address, uint32 WriteValue

*Parameters (in)* Area hardware peripheral area reference

Address memory address

*Parameters (out)* WriteValue content of the given memory location (<Address>)

*Description* This service writes the <value> to a given memory location (<memory address>).

(EXTENDED status)

(EXTENDED status)

the given

198 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Service Name* WritePeripheral32

*Service ID [hex]* 0x2d

*Parameters (inout)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

c

<span id="page-198-0"></span>**8.4.32 [ModifyPeripheral8](#page-198-3), [ModifyPeripheral16](#page-198-4), [ModifyPeripheral32](#page-199-1)**

Area hardware peripheral area reference

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

(EXTENDED status)

(EXTENDED status)

the given

5

199 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

<span id="page-198-2"></span>**[SWS\_Os\_91018] Definition of API function ModifyPeripheral16**

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

<span id="page-198-1"></span>**[SWS\_Os\_91016] Definition of API function ModifyPeripheral8**

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Syntax* [StatusType](#page-21-29) ModifyPeripheral8 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

<span id="page-198-3"></span>[AreaIdType](#page-159-6) Area, uint8\* Address, uint8 Clearmask, uint8 Setmask

*Service Name* ModifyPeripheral8

*Service ID [hex]* 0x2e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Service ID [hex]* 0x35

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Service Name* ModifyPeripheral16

*Syntax* [StatusType](#page-21-29) ModifyPeripheral16 (

)

<span id="page-198-4"></span>[AreaIdType](#page-159-6) Area, uint16\* Address, uint16 Clearmask, uint16 Setmask

c

d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

4 Area hardware peripheral area reference

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

(EXTENDED status)

(EXTENDED status)

the given

Area hardware peripheral area reference

Clearmask memory address will be modified by an bit-AND

Setmask memory address will be modified by an bit-OR

(EXTENDED status)

(EXTENDED status)

the given

200 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

*Description* This service modifies a given memory location (<memory address>) with the formula: \*<Address> = ((\*<Address> & <clearmask>) | <setmask>)

<span id="page-199-0"></span>**[SWS\_Os\_91017] Definition of API function ModifyPeripheral32**

E\_OS\_ID Area id is out of range (EXTENDED status) E\_OS\_VALUE Address does not belong to given Area

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling task or ISR is not allowed to access

Address memory address

*Return value* [StatusType](#page-21-29) E\_OK No error

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Service ID [hex]* 0x2f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_Os\\_11005](#page-30-6)

*Service Name* ModifyPeripheral32

*Syntax* [StatusType](#page-21-29) ModifyPeripheral32 (

*Return value* [StatusType](#page-21-29) E\_OK No error

)

<span id="page-199-1"></span>[AreaIdType](#page-159-6) Area, uint32\* Address, uint32 Clearmask, uint32 Setmask

c

d

<span id="page-200-0"></span>**8.4.33 [EnableInterruptSource](#page-200-5)**

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Service Name* EnableInterruptSource

*Service ID [hex]* 0x31

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

<span id="page-200-1"></span>**8.4.34 [DisableInterruptSource](#page-200-4)**

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Service Name* DisableInterruptSource

*Service ID [hex]* 0x30

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-200-4"></span>)

*Syntax* [StatusType](#page-21-29) DisableInterruptSource ( [ISRType](#page-155-3) ISRID

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-200-5"></span>)

*Syntax* [StatusType](#page-21-29) EnableInterruptSource ( [ISRType](#page-155-3) ISRID, boolean ClearPending

*Return value* [StatusType](#page-21-29) E\_OK No error.

*Parameters (in)* ISRID The ID of a category 2 ISR.

clear the interrupt pending flag

<span id="page-200-2"></span>**[SWS\_Os\_91019] Definition of API function DisableInterruptSource**

ClearPending Defines whether the pending flag shall be cleared (TRUE) or not

passed in ISRID (Service Protection)

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling application is not the owner of the ISR

(FALSE).

*Description* Enables the interrupt source by modifying the interrupt controller registers. Additionally it may

5

201 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

(EXTENDED status)

(EXTENDED status)

d

c

d

<span id="page-200-3"></span>**[SWS\_Os\_91020] Definition of API function EnableInterruptSource**

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ID ISRID is not a valid category 2 ISR identifier

E\_OS\_CALLEVEL Wrong call context of the API function

E\_OS\_ACCESS The calling application is not the owner of the ISR

(EXTENDED status)

(EXTENDED status)

passed in ISRID (Service Protection)

E\_OS\_ACCESS The calling application is not the owner of the ISR

4

(EXTENDED status)

(EXTENDED status)

passed in ISRID (Service Protection)

*Parameters (in)* ISRID The ID of a category 2 ISR.

*Description* Disables the interrupt source by modifying the interrupt controller registers.

<span id="page-201-1"></span>**[SWS\_Os\_91021] Definition of API function ClearPendingInterrupt**

*Return value* [StatusType](#page-21-29) E\_OK No error.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

<span id="page-201-0"></span>**8.4.35 [ClearPendingInterrupt](#page-201-2)**

*Upstream requirements:* [SRS\\_Os\\_11011](#page-31-8)

*Service Name* ClearPendingInterrupt

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-201-2"></span>)

*Syntax* [StatusType](#page-21-29) ClearPendingInterrupt ( [ISRType](#page-155-3) ISRID

*Return value* [StatusType](#page-21-29) E\_OK No error.

*Parameters (in)* ISRID The ID of a category 2 ISR.

*Description* Clears the interrupt pending flag by modifying the interrupt controller registers.

202 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

c

d

c

<span id="page-202-0"></span>**8.4.36 [ActivateTaskAsyn](#page-202-3)**

d

c

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

*Syntax* void ActivateTaskAsyn (

)

<span id="page-202-3"></span>[TaskType](#page-21-37) id

*Parameters (in)* id The id of the task to be activated

calls to error hooks are dropped and no reporting is done.

*Description* Asynchronous version of the ActivateTask() function. Intended to be used for cross core task

dAvailability of [ActivateTaskAsyn](#page-202-3): Available in systems which support OS-

Note: If during the Task activation an error occurs, and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

203 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

activation. Possible errors are not returned to the caller, but may be reported via error hooks.

*Service Name* ActivateTaskAsyn

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

<span id="page-202-1"></span>**[SWS\_Os\_00818]**

Applications.c

<span id="page-202-2"></span>**[SWS\_Os\_91022] Definition of API function ActivateTaskAsyn**

<span id="page-203-0"></span>**8.4.37 [SetEventAsyn](#page-203-3)**

d

c

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

*Syntax* void SetEventAsyn (

)

*Service Name* SetEventAsyn

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80015](#page-32-8)

<span id="page-203-1"></span>**[SWS\_Os\_00819]**

<span id="page-203-2"></span>**[SWS\_Os\_91023] Definition of API function SetEventAsyn**

<span id="page-203-3"></span>[TaskType](#page-21-37) id, [EventMaskType](#page-21-42) m

*Parameters (in)* id The id of the task to be activated

calls to error hooks are dropped and no reporting is done.

m Mask of the events to be set

*Description* Asynchronous version of the SetEvent() function. Intended to be used for cross core event

dAvailability of [SetEventAsyn](#page-203-3): Available in systems which support OS-Applications.c

Note: If during the event setting an error occurs and the caller is already gone (e.g. callers OS-Application is already terminated, OR callers core is shutting down OR ...)

204 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

setting. Possible errors are not returned to the caller, but may be reported via error hooks.

<span id="page-204-0"></span>**8.4.38 [isOsStarted](#page-204-3)**

*Service Name* isOsStarted (draft)

*Service ID [hex]* 0x36

*Available via* Os.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* boolean isOsStarted (

<span id="page-204-3"></span>void )

**Tags:** atp.Status=draft

correct return value of true is not guaranteed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

*Status:* DRAFT

d

c

c

<span id="page-204-1"></span>**8.5 IOC**

<span id="page-204-2"></span>**8.5.1 Imported types**

<span id="page-204-5"></span>**[SWS\_Os\_91034] Definition of API function isOsStarted**

*Return value* boolean returns true if StartOS() was called otherwise false.

*Description* This API returns a boolean value which indicates if the Os was already started. In case of

The [isOsStarted](#page-204-3) API can be useful for drivers to detect if the Os was already started or not. Note that if called from within category 1 ISRs during startup it my happen that this interrupt just happened while the call to StartOs is processed. In such cases the

205 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

In this chapter all types included from the following modules are listed:

<span id="page-204-4"></span>**[SWS\_Os\_91028] Definition of imported datatypes of module Os** d

multi-core it shall check if StartOs was already called on the core where isOsStarted was called. If the Os was (locally) started it returns true otherwise false. The function is intended to be implemented as macro. The function is by nature also callable before StartOs, but assumes a valid and initialized C environment (e.g. main() was called before the use of isOsStarted)

<span id="page-205-2"></span>**[SWS\_Os\_00827]**

<span id="page-205-3"></span>**[SWS\_Os\_00828]**

<span id="page-205-0"></span>**8.5.2 Type definitions**

IOC\_E\_LIMIT Queued

IOC\_E\_LOST\_DATA Queued

SND

RCV

<span id="page-205-1"></span>**8.5.3 Constants**

file.c

None

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

dIf an ImplementationDataType is defined with the typeEmitter empty or set to

dIf an ImplementationDataType is defined with the typeEmitter != RTE and does end with ".h" and is used for IOC communication, the IOC shall include specified header

Name Communication Type Errorname / Value Annotation IOC\_E\_OK All, SND/RCV Std\_ReturnType RTE\_E\_OK / 0 No error occurred IOC\_E\_LENGTH Queued SND Std\_ReturnType RTE\_E\_LIMIT / 130 In case of "event"

RTE and is used for IOC communication, the IOC shall include Rte\_Type.hc

AUTOSAR CP R24-11

(queued) semantic, the internal buffer within the IOC communication service is too small for the requested transmission size.

(queued) semantic, the internal buffer within the IOC communication service is full (Case: Receiver slower than sender). This error produces additionally an Overlayed Error on the receiver side at the next data reception.

In case of "event" (queued) semantic, this Overlayed Error indicates that the IOC service refuses an [IocSend](#page-207-2) request due to internal buffer overflow.

Std\_ReturnType RTE\_E\_LIMIT / 130 In case of "event"

RTE\_E\_LOST\_DATA /

Std\_ReturnType Overlayed Error

5

206 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

64

4

dThe optional length parameter of the API shall be generated if the VariableDataPrototype is of type dynamic and no size indicator is used in the according Application-

207 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Std\_ReturnType RTE\_E\_NO\_DATA /

131

IOC\_E\_NO\_DATA Queued

<span id="page-206-0"></span>**8.5.4 Function definitions**

<span id="page-206-1"></span>**8.5.4.1 [IocInit](#page-206-3) (DRAFT)**

*Service Name* IocInit (draft) *Syntax* void IocInit (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x37

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ioc.h

<span id="page-206-2"></span>**[SWS\_Os\_00805] :**

ArrayDataType.c

*Status:* DRAFT

d

c

RCV

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<span id="page-206-4"></span>**[SWS\_Os\_91026] Definition of API function IocInit**

<span id="page-206-3"></span>void )

*Description* This service initializes the data structures of the IOC. **Tags:** atp.Status=draft

AUTOSAR CP R24-11

In case of "event" (queued) semantic, no data is available for reception.

<span id="page-207-0"></span>**8.5.4.2 [IocSend](#page-207-2)/[IocWrite](#page-208-2)**

d

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Service Name* IocSend\_<IocId>[\_<SenderId>]

)

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

<span id="page-207-2"></span>c

*Parameters (in)*

*Sync/Async* Asynchronous

The [IocWrite](#page-208-2) API call is generated for "data" (unqueued) semantics and the [Ioc-](#page-207-2)

<span id="page-207-1"></span>**[SWS\_Os\_00718] Definition of API function IocSend\_<IocId>[\_<SenderId>]**

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

\*pStr\_Value);

communication service.

next data reception.

unidirectional 1:1 or N:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1 communication, it shall

numberOfBytesIN (optional) number of bytes to be send

*Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

208 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

(if called from different runnable entities that belong to the same sender), but different functions

IN Data value to be sent over a communication identified by the <Ioc

elements and by reference for all other types.

Id>. The parameter will be passed by value for primitive data

Example: Std\_ReturnType IocSend\_RTE\_25 (const uint32 UI\_ Value); Std\_ReturnType IocSend\_RTE\_42 (const TASKParams3

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_LOST\_DATA Overlayed Error on the receiver side at the

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

internal buffer or is equal zero, so no data is send.

[Send](#page-207-2) API call is generated for "event" (queued) semantics.

*Syntax* Std\_ReturnType IocSend\_<IocId>[\_<SenderId>] (

[uint16 numberOfBytesIN]

<Data> IN,

can be called in parallel.

different cores.

be omitted.

**[SWS\_Os\_91003] Definition of API function IocWrite\_<IocId>[\_<SenderId>]** d

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

\*pStr\_Value);

communication service.

unidirectional 1:1 or N:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <SenderId> is used only in N:1 communication. Together with <IocId>, it uniquely identifies the sender. It is separated from <IocId> with an underscore. In case of 1:1 communication, it shall

<numberOfBytesIN> specifies the size of the data to be transmitted (in bytes).

numberOfBytesIN (optional) number of bytes to be send

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

*Description* Performs an "explicit" sender-receiver transmission of data elements with "data" semantic for a

d[IocSend](#page-207-2)/[IocWrite](#page-208-2) is asynchronous in that way it shall not have to wait for the re-

dThe [IocSend](#page-207-2)/[IocWrite](#page-208-2) function shall not return until the data given in parameter

209 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ception of the data on the receiving side to return from execution.c

have been completely physically sent over the communication medium.

(if called from different runnable entities that belong to the same sender), but different functions

IN Data value to be sent over a communication identified by the <Ioc

elements and by reference for all other types.

Id>. The parameter will be passed by value for primitive data

Example: Std\_ReturnType IocWrite\_RTE\_25 (const uint32 UI\_ Value); Std\_ReturnType IocWrite\_RTE\_42 (const TASKParams3

IOC\_E\_LENGTH: The <numberOfBytesIN> exceeds either the

internal buffer or is equal zero, so no data is send.

*Syntax* Std\_ReturnType IocWrite\_<IocId>[\_<SenderId>] (

[uint16 numberOfBytesIN]

<Data> IN,

can be called in parallel.

different cores.

be omitted.

*Service Name* IocWrite\_<IocId>[\_<SenderId>]

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

c

<span id="page-208-2"></span>**General:**

<span id="page-208-0"></span>**[SWS\_Os\_00719]**

<span id="page-208-1"></span>**[SWS\_Os\_00720]**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Parameters (in)*

*Sync/Async* Asynchronous

For example in case of communication over shared RAM, an [IocSend](#page-207-2)/[IocWrite](#page-208-2) shall

dIn case of "event" (queued) semantic, the [IocSend](#page-207-2) function shall guarantee the order of delivery. In case of senders from different cores, the order in which messages are

dThe [IocSend](#page-207-2)/[IocWrite](#page-208-2) function shall support mechanism to guarantee data-

The [IocSend](#page-207-2)/[IocWrite](#page-208-2) function shall solve the crossing of the protection boundaries of OS-Applications. It has to be generated in case of intra-core and inter-core commu-

<span id="page-209-3"></span>**[SWS\_Os\_00820]** dThe [IocSend](#page-207-2)/[IocWrite](#page-208-2) resp. [IocSendGroup](#page-211-1)/[IocWrite-](#page-212-1)[Group](#page-212-1) function shall be wrapped with the memory allocation keywords mechanism

where <sadm> is the shortName of the SwAddrMethod referenced by the [OsMemo](#page-254-0)[ryMappingCodeLocationRef](#page-254-0) of the sending OsApplication configured in [OsIoc-](#page-314-0)[SendingOsApplicationRef](#page-314-0) of the respective [OsIocCommunication](#page-312-1) channel.

dThe IN <Data> parameter of the [IocSend](#page-207-2)/[IocWrite](#page-208-2) function shall be passed

by value for primitive data types, as an pointer to the array base type for arrays and by

210 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<sup>5</sup> <IocSend, IocSendGroup, IocWrite, IocWriteGroup >

return when all data have been copied in the target shared RAM.c

<span id="page-209-0"></span>**[SWS\_Os\_00721]**

<span id="page-209-1"></span>**[SWS\_Os\_00722]**

nication.c

1

4

6

c

**Parameters:**

<span id="page-209-2"></span>**[SWS\_Os\_00723]**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<sup>2</sup> #define OS\_START\_SEC\_<sadm> <sup>3</sup> #include "Os\_MemMap.h"

<sup>7</sup> #define OS\_STOP\_SEC\_<sadm> <sup>8</sup> #include "Os\_MemMap.h"

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

reference for all other types.c

Integrity during transmission.

received will be determined by the implementation.c

<span id="page-210-1"></span>**[SWS\_Os\_00724]**

**Returned values:**

<span id="page-210-2"></span>**[SWS\_Os\_00725]**

<span id="page-210-3"></span>**[SWS\_Os\_00726]**

**Internal structures:**

<span id="page-210-4"></span>**[SWS\_Os\_00727]**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

cessfully to the communication service.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<span id="page-210-0"></span>**8.5.4.3 [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1)**

and configured internal IOC buffer size is too small).

side at the next data reception (s. SWS\_Os\_00745).c

with the value of the attribute [OsIocBufferLength](#page-313-1).c

dFor data passed as an pointer to the array base type or by reference, the [IocSend](#page-207-2)[/](#page-208-2) [IocWrite](#page-208-2) function shall guarantee upon return that the parameter is safe for re-use.c

dThe [IocSend](#page-207-2)/[IocWrite](#page-208-2) function shall return IOC\_E\_OK if the data was passed suc-

dIn case of "event" semantic the [IocSend](#page-207-2) function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer became full (Case: Receiver is slower than sender or/

If this error occurs the IOC internal buffer could not be filled with the parameter. In that case this error shall produce an IOC\_E\_LOST\_DATAOverlayed Error on the receiver

dIn case of "event" semantic the IOC shall configure its internal transmission buffer size

The [IocWriteGroup](#page-212-1) API call is generated for "data" (unqueued) semantics and the

211 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[IocSendGroup](#page-211-1) API call is generated for "event" (queued) semantics.

<span id="page-211-0"></span>**[SWS\_Os\_00728] Definition of API function IocSendGroup\_<IocId>**

[uint16 numberOfBytesIN1],

[uint16 numberOfBytesIN2],

*Reentrancy* This function is generated individually for each sender. The individual function is not reentrant

(if called from different runnable entities that belong to the same sender), but different functions

communication identified by the <IocId>. The parameters will be passed by value for simple data elements and by reference for all

Std\_ReturnType IocSendGroup\_RTE\_G1 (const uint32 UI\_ Value1, const uint16 Value2, const uint8 Value3, const uint16

IOC\_E\_LIMIT: IOC internal communication buffer is full (Case: Receiver is slower than sender). This error produces an IOC\_E\_LOST\_DATA Overlayed Error on the receiver side at the

IOC\_E\_LENGTH: Al least one of the <numberOfBytesIN<x>> exceeds either the internal buffer or is equal zero, so no data is

IN1 List of parameters with data values to be sent over a

numberOfBytesIN1 (optional) number of bytes for parameter IN1 to be send.

communication service.

next data reception.

This API involves a group of data elements which values are specified in parameter.

unidirectional 1:1 communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

The optional parameter <numberOfBytesIN<x>> specifies the size of the data to be transmitted

other types. Example:

Value4);

–

*Return value* Std\_ReturnType IOC\_E\_OK: The data has been passed successfully to the

send. *Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

212 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Service Name* IocSendGroup\_<IocId>

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

<span id="page-211-1"></span>c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType IocSendGroup\_<IocId> ( <Data1> IN1,

<Data2> IN2,

can be called in parallel.

IN2 – numberOfBytesIN2 –

... )

cores.

data elements.

(in bytes) for parameter <IN<x>>.

d

**[SWS\_Os\_91004] Definition of API function IocWriteGroup\_<IocId>** d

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

d[IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) is asynchronous in that way it shall not have to

213 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

wait for the reception of the data on the receiving side to return from execution.c

*Syntax* Std\_ReturnType IocWriteGroup\_<IocId> ( <Data1> IN1,

<Data2> IN2,

can be called in parallel.

IN2 – numberOfBytesIN2 –

... )

cores.

data elements.

(in bytes) for parameter <IN<x>>.

*Service Name* IocWriteGroup\_<IocId>

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

<span id="page-212-1"></span>c

**General:**

<span id="page-212-0"></span>**[SWS\_Os\_00729]**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Parameters (in)*

*Sync/Async* Asynchronous

<span id="page-213-0"></span>**[SWS\_Os\_00730]**

<span id="page-213-1"></span>**[SWS\_Os\_00731]**

<span id="page-213-2"></span>**[SWS\_Os\_00732]**

**Parameters:**

<span id="page-213-3"></span>**[SWS\_Os\_00733]**

<span id="page-213-4"></span>**[SWS\_Os\_00734]**

safe for re-use.c

**Returned values:**

<span id="page-213-5"></span>**[SWS\_Os\_00735]**

inter-core communication.c

delivery.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

antee data-Integrity during transmission.

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

and by references for all other types.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

was passed successfully to the communication service.c

dThe [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) function shall not return until the data given in parameter have been completely physically sent over the communication medium. For example in case of communication over shared RAM, an [IocSendGroup](#page-211-1)/[IocWrite-](#page-212-1)

dIn case of "event" semantic, the [IocSendGroup](#page-211-1) function shall guarantee the order of

dThe [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) function shall support mechanisms to guar-

The [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) function shall solve the crossing of the protection boundaries of OS-Applications. It has to be generated in case of intra-core and

dThe IN <DataN> parameters of the [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) function shall be passed by values for primitive data types, as pointer to the array base type for arrays

dFor data passed as an pointer to the array base type or by reference, the [IocSend-](#page-211-1)[Group](#page-211-1)/[IocWriteGroup](#page-212-1) function shall guarantee upon return that the parameter is

dThe [IocSendGroup](#page-211-1)/[IocWriteGroup](#page-212-1) function shall return IOC\_E\_OK if the data

214 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[Group](#page-212-1) shall return when all data have been copied in the target shared RAM.c

<span id="page-214-1"></span>**[SWS\_Os\_00736]**

at the next data reception.c

**Internal structures:**

<span id="page-214-2"></span>**[SWS\_Os\_00737]**

ated for "events".

d

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<span id="page-214-0"></span>**8.5.4.4 [IocReceive](#page-215-0)/[IocRead](#page-215-1)**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Service Name* IocReceive\_<IocId>

*Service ID [hex]* 0x22

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous

)

and configured internal IOC buffer size is too small).

with the value of the attribute [OsIocBufferLength](#page-313-1).c

*Syntax* Std\_ReturnType IocReceive\_<IocId> ( <Data> OUT,

dIn case of "event" semantic the [IocSendGroup](#page-211-1) function shall return IOC\_E\_LIMIT if an IOC internal transmission buffer got full (Case: Receiver is slower than sender or/

If this error occurs the IOC Internal buffer could not be filled with the parameter. In that case this error produces an IOC\_E\_LOST\_DATAOverlayed Error on the receiver side

dIn case of "event" semantic the IOC shall configure its internal transmission buffer size

The [IocRead](#page-215-1) API call is generated for "data" and the [IocReceive](#page-215-0) API call is gener-

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

5

215 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Parameters (out)* OUT Data reference to be filled with the received data element.

(if called from different runnable entities that belong to the same receiver), but different

numberOfBytesOUT (optional) data reference to be filled with the length of the received data element in bytes.

<span id="page-214-3"></span>**[SWS\_Os\_00738] Definition of API function IocReceive\_<IocId>**

[uint16\* numberOfBytesOUT]

functions can be called in parallel.

IOC\_E\_NO\_DATA: No data is available for reception.

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data

4

*Description* Performs an "explicit" sender-receiver reception of data elements with "event" semantic for a

**[SWS\_Os\_91005] Definition of API function IocRead\_<IocId>[\_<ReceiverId>]** d

*Reentrancy* Non Reentrant This function is generated individually for each receiver. The individual function

*Parameters (out)* OUT Data reference to be filled with the received data element.

*Description* Performs an "explicit" sender-receiver reception of data elements with "data" semantic for a

216 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

is not reentrant (if called from different runnable entities that belong to the same receiver), but

numberOfBytesOUT (optional) data reference to be filled with the length of the received data element in bytes.

unidirectional communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication. <ReceiverId> is used only in N:M communication. Together with <IocId>, it uniquely identifies the receiver. It is separated from <IocId> with an underscore. If communication is different from

returned in parameter.

unidirectional communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 or N:1 communication.

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

cores..

*Service Name* IocRead\_<IocId>[\_<ReceiverId>]

)

cores.

N:M it shall be omitted.

*Syntax* Std\_ReturnType IocRead\_<IocId>[\_<ReceiverId>] (

[uint16\* numberOfBytesOUT]

different functions can be called in parallel.

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

<Data> OUT,

*Available via* Ioc.h

*Service ID [hex]* 0x23

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

<span id="page-215-1"></span>c

**General:**

*Sync/Async* Synchronous

<span id="page-215-0"></span>c

<span id="page-216-0"></span>**[SWS\_Os\_00739]**

3

5

c

<span id="page-216-1"></span>**[SWS\_Os\_00740]**

**Parameters:**

<span id="page-216-2"></span>**[SWS\_Os\_00741]**

<span id="page-216-3"></span>**[SWS\_Os\_00742]**

inter-core communication.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<sup>1</sup> #define OS\_START\_SEC\_<sadm> <sup>2</sup> #include "Os\_MemMap.h"

<sup>6</sup> #define OS\_STOP\_SEC\_<sadm> <sup>7</sup> #include "Os\_MemMap.h"

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

might be limited by the hardware and implementation.c

that the reference given in parameter is safe for use.c

received successfully in the OUT <Data> given in parameter.

<sup>4</sup> <IocReceive, IocReceiveGroup , IocRead, IocReadGroup>

dA successful call to the [IocReceive](#page-215-0)/[IocRead](#page-215-1) function indicates that data has been

The [IocReceive](#page-215-0)/[IocRead](#page-215-1) function has to be generated in case of intra-core and

<span id="page-216-4"></span>**[SWS\_Os\_00822]** dThe [IocReceive](#page-215-0)/[IocRead](#page-215-1) resp. [IocReceiveGroup](#page-218-1)/[IocRe](#page-219-1)[adGroup](#page-219-1) function shall be wrapped with the memory allocation keywords mechanism

where <sadm> is the shortName of the SwAddrMethod referenced by the [OsMemo](#page-254-0)[ryMappingCodeLocationRef](#page-254-0) of the reading OsApplication configured in [OsIocRe](#page-317-1)[ceivingOsApplicationRef](#page-317-1) of the respective [OsIocCommunication](#page-312-1) channel.c()

dIf the [OsIocReceiverPullCB](#page-316-0) attribute is defined with a callback function name, the

dIn case of "data" semantic the [IocRead](#page-215-1) function shall always be able to deliver the last available datum. In case of senders from different cores, the precision of the order

dThe [IocReceive](#page-215-0)/[IocRead](#page-215-1) function shall guarantee upon returning from execution

217 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

IOC shall call this function on the receiving core for each data transmission.c

<span id="page-217-4"></span>**[SWS\_Os\_00803]**

**Returned values:**

<span id="page-217-1"></span>**[SWS\_Os\_00743]**

<span id="page-217-2"></span>**[SWS\_Os\_00744]**

<span id="page-217-3"></span>**[SWS\_Os\_00745]**

returned in parameter.c

call is generated for "events".

return IOC\_E\_NO\_DATA.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

<span id="page-217-0"></span>**8.5.4.5 [IocReceiveGroup](#page-218-1)/[IocReadGroup](#page-219-1)**

successfully in the OUT <Data> parameter.c

dThe OUT <Data> parameter of the [IocReceive](#page-215-0)/[IocRead](#page-215-1) function shall be passed as an pointer to the array base type for arrays and by reference for all other types.c

dThe [IocReceive](#page-215-0)/[IocRead](#page-215-1) function shall return IOC\_E\_OK if the data was received

dIn case of "event" semantic and if no data is available the function [IocReceive](#page-215-0) shall

dIn case of "event" semantic an IOC\_E\_LOST\_DATAOverlayed Error shall be returned by the [IocReceive](#page-215-0) function if the IOC communication service refused an [IocSend](#page-207-2) request from sender due to an internal buffer overflow. There is no error in the data

The [IocReadGroup](#page-219-1) API call is generated for "data" and the [IocReceiveGroup](#page-218-1) API

218 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-218-0"></span>**[SWS\_Os\_00746] Definition of API function IocReceiveGroup\_<IocId>**

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

functions can be called in parallel.

OUT2 – numberOfBytesOUT2 –

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

–

*Description* Performs an "explicit" sender-receiver transmission of data elements with "event" semantic for a

219 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

(if called from different runnable entities that belong to the same receiver), but different

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the

returned in parameter.

This API involves a group of data elements which values are specified in parameter.

unidirectional 1:1 communication between OS-Applications located on the same or on different

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

received data element (OUT1) in bytes.

elements. The specified order of the parameter shall match to the

IOC\_E\_LOST\_DATA: This Overlayed Error indicates that the IOC communication service refused an IOCSend request from sender due to an internal buffer overflow. There is no error in the data

specified order in the corresponding send function.

IOC\_E\_NO\_DATA: No data is available for reception.

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Service Name* IocReceiveGroup\_<IocId>

*Service ID [hex]* 0x24

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

<span id="page-218-1"></span>c

*Parameters (out)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType IocReceiveGroup\_<IocId> ( <Data1> OUT1,

<Data2> OUT2,

... )

cores.

data elements.

d

**[SWS\_Os\_91006] Definition of API function IocReadGroup\_<IocId>** d

[uint16\* numberOfBytesOUT1],

[uint16\* numberOfBytesOUT2],

functions can be called in parallel.

OUT2 – numberOfBytesOUT2 –

different cores.

data elements.

data has been received successfully in the given parameters.

*Return value* Std\_ReturnType IOC\_E\_OK: Data was received successfully

*Reentrancy* This function is generated individually for each receiver. The individual function is not reentrant

–

*Description* Performs an "explicit" sender-receiver transmission of data elements with a "data" semantic for

dA successful call to the [IocReceiveGroup](#page-218-1)/[IocReadGroup](#page-219-1) function indicates that

The [IocReceiveGroup](#page-218-1)/[IocReadGroup](#page-219-1) function has to be generated in case of intra-

220 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

(if called from different runnable entities that belong to the same receiver), but different

OUT1 List of data references to be filled with the received data

numberOfBytesOUT1 (optional) data reference to be filled with the length of the

a unidirectional 1:1 communication between OS-Applications located on the same or on

<IocId> is a unique identifier that references a unidirectional 1:1 communication involving many

This API involves a group of data elements which values are specified in parameter.

received data element (OUT1) in bytes.

elements. The specified order of the parameter shall match to the

specified order in the corresponding send function.

*Service Name* IocReadGroup\_<IocId>

*Service ID [hex]* 0x25

*Parameters (in)* None *Parameters (inout)* None

*Available via* Ioc.h

<span id="page-219-1"></span>c

**General:**

<span id="page-219-0"></span>**[SWS\_Os\_00747]**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

core and inter-core communication.c

*Parameters (out)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType IocReadGroup\_<IocId> ( <Data1> OUT1,

<Data2> OUT2,

... )

<span id="page-220-0"></span>**[SWS\_Os\_00748]**

**Parameters:**

<span id="page-220-1"></span>**[SWS\_Os\_00749]**

<span id="page-220-2"></span>**[SWS\_Os\_00750]**

**Returned values:**

<span id="page-220-3"></span>**[SWS\_Os\_00751]**

<span id="page-220-4"></span>**[SWS\_Os\_00752]**

<span id="page-220-5"></span>**[SWS\_Os\_00753]**

the last available datum.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

and by references for all other types.c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

in the data returned in parameter.c

shall return IOC\_E\_NO\_DATA.c

dIf the [OsIocReceiverPullCB](#page-316-0) attribute is defined with a callback function name, the

dIn case of "data" semantic the [IocReadGroup](#page-219-1) function shall always be able to deliver

dThe [IocReceiveGroup](#page-218-1)/[IocReadGroup](#page-219-1) function shall guarantee upon returning

**[SWS\_Os\_00804]** dThe OUT <DataN> parameters of the [IocReceiveGroup](#page-218-1)/ [IocReadGroup](#page-219-1) function shall be passed as pointer to the array base type for arrays

dThe [IocReceiveGroup](#page-218-1)/[IocReadGroup](#page-219-1) function shall return IOC\_E\_OK if the data

dIn case of "event" semantic and if no data is available the function [IocReceiveGroup](#page-218-1)

dIn case of "event" semantic an IOC\_E\_LOST\_DATAOverlayed Error shall be returned by the [IocReceiveGroup](#page-218-1) function if the IOC communication service refused an [Ioc-](#page-211-1)[SendGroup](#page-211-1) request from sender due to an internal buffer overflow. There is no error

221 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

from execution that the references given in parameters are safe for use.c

was received successfully in the list of references given in parameter.c

IOC shall call this function on the receiving core for each data transmission.c

<span id="page-221-0"></span>**8.5.4.6 [IocEmptyQueue](#page-221-5)**

*Service ID [hex]* 0x26

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Ioc.h

*Sync/Async* Synchronous *Reentrancy* Non reentrant

d

c

<span id="page-221-5"></span>**General:**

<span id="page-221-3"></span>**[SWS\_Os\_00755]**

queued semantics.c

<span id="page-221-4"></span>**[SWS\_Os\_00756]**

data queue.

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

call to an [IocReceive](#page-215-0) function.c

<span id="page-221-1"></span>**8.6 Expected Interfaces**

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Service Name* IocEmptyQueue\_<IocId>

*Syntax* Std\_ReturnType IocEmptyQueue\_<IocId> (

void )

<span id="page-221-2"></span>**[SWS\_Os\_00754] Definition of API function IocEmptyQueue\_<IocId>**

*Return value* Std\_ReturnType IOC\_E\_OK: Content of the queue was successfully deleted *Description* In case of queued communication identified by the <IocId> in the function name, the content of the IOC internal communication queue shall be deleted.

dThe function [IocEmptyQueue](#page-221-5)\_<IocId> shall be present for all IOC elements with

dThe function [IocEmptyQueue](#page-221-5)\_<IocId> shall delete all contents from the associated

The [IocEmptyQueue](#page-221-5) should be generated in a more efficient way than an iterative

222 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

In this chapter all interfaces required from other modules are listed.

<span id="page-222-0"></span>**8.6.1 Mandatory Interfaces**

<span id="page-222-1"></span>**8.6.2 Optional Interfaces**

<span id="page-222-2"></span>**8.6.2.1 ReceiverPullCB**

d

c

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Syntax* void <ReceiverPullCB> ( void )

called on data reception."

*Service Name* <ReceiverPullCB>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os.h

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

Example: Rte\_IocReceiveCB\_<IocId>c

<span id="page-222-4"></span>**[SWS\_Os\_00758]**

<span id="page-222-5"></span>**[SWS\_Os\_00759]**

There are no mandatory interfaces for the IOC.

<span id="page-222-3"></span>**[SWS\_Os\_00757] Definition of configurable interface <ReceiverPullCB>**

*Description* This callback function can be configured for the receiver of a communication. If configured, IOC

dThe <ReceiverPullCB> function name shall be defined within a configuration file for

dThe name of the callback shall be unique over the micro controller. For this purpose

223 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

each IOC communication in the [OsIocReceiverPullCB](#page-316-0) attribute.c

the following example can be considered as orientation for the IOC user:

calls this callback on the receiving core for each data reception. <ReceiverPullCB> is the callback function name configured by the receiver in the OsIocReceiverPullCB attribute to be

<span id="page-223-2"></span>**[SWS\_Os\_00760]**

<span id="page-223-3"></span>**[SWS\_Os\_00761]**

IOC-ISR.

munication semantic.c

<span id="page-223-0"></span>**8.7 Hook functions**

<span id="page-223-1"></span>**8.7.1 [ProtectionHook](#page-223-4)**

*Service Name* ProtectionHook

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

*Upstream requirements:* [SRS\\_Os\\_80020](#page-33-0)

extensions from [7.12](#page-130-0) may be called by the OS.

*Syntax* [ProtectionReturnType](#page-156-3) ProtectionHook (

*Return value* [ProtectionReturnType](#page-156-3) [PRO\\_IGNORE](#page-156-4)

<span id="page-223-4"></span>[StatusType](#page-21-29) Fatalerror

receiving [OsApplication](#page-249-1).c

dThe <ReceiverPullCB> function on the receiver side is using the access rights of the

Note: This means that such a callback cannot be reused by another [OsApplication](#page-249-1).

dThis notification mechanism shall be supported for both queued and unqueued com-

The owner of the <ReceiverPullCB> function shall pay attention that the execution time of the function shall not last too long. It shall be possible to call this function from an

Hook functions are called by the operating system if specific conditions are met. They are provided by the user. Besides the ProtectionHook below, the hooks from [\[7\]](#page-21-45) and/or

<span id="page-223-5"></span>**[SWS\_Os\_00538] Definition of configurable interface ProtectionHook** d

*Parameters (in)* Fatalerror The error which caused the call to the protection hook

[PRO\\_TERMINATETASKISR](#page-156-5) [PRO\\_TERMINATEAPPL](#page-156-6) [PRO\\_SHUTDOWN](#page-156-7)

protection hook.

5

224 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

The return value defines the action the OS shall take after the

4 *Description* The protection hook is always called if a serious error occurs. E.g. exceeding the worst case execution time or violating against the memory protection.

• forcibly terminate the Task/Category 2 ISR which causes the problem OR

• forcibly terminate the OS-Application the Task/Category 2 ISR belong OR

**[SWS\_Os\_00308]** dIf [ProtectionHook](#page-223-4) returns an invalid value, the Operating Sys-

**[SWS\_Os\_00542]** dAvailability of [ProtectionHook](#page-223-4): Available in Scalability Classes

**[SWS\_Os\_00539] Definition of configurable interface StartupHook\_<App>** d

*Description* The application specific startup hook is called during the start of the OS (after the user has

The application specific [StartupHook](#page-21-11) is always called after the standard [Star](#page-21-11)[tupHook](#page-21-11) (see [\[SWS\\_Os\\_00236\]](#page-131-3)). If more than one OS-Application is configured

225 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

started the OS via StartOS()).

tem module shall take the same action as if no protection hook is configured.c

Depending on the return value the Operating System module will either:

*Available via* Os\_Externals.h

• shutdown the system OR

<span id="page-224-0"></span>**8.7.2 Application specific [StartupHook](#page-21-11)**

*Syntax* void StartupHook\_<App> ( void )

*Service Name* StartupHook\_<App>

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Os\_Externals.h

c

• do nothing

(see [7.8.2\)](#page-82-0)

2, 3 and 4.c

c

which use startup hooks, the order of calls to the startup hooks of the different OS-

**[SWS\_Os\_00543]** dAvailability of StartupHook\_<App>: Available in Scalability

**[SWS\_Os\_00540] Definition of configurable interface ErrorHook\_<App>** d

*Parameters (in)* Error The error which caused the call to the error hook

to the OS-Application causes an error.

application specific error hook is called (see [\[SWS\\_Os\\_00246\]](#page-131-2)).

[StatusType](#page-21-29) Fatalerror

*Description* The application specific error hook is called whenever a Task or Category 2 ISR which belongs

If the general [ErrorHook](#page-21-24) is configured, the general [ErrorHook](#page-21-24) is called before the

**[SWS\_Os\_00544]** dAvailability of ErrorHook\_<App>: Available in Scalability Classes

**[SWS\_Os\_00541] Definition of configurable interface ShutdownHook\_<App>** d

<span id="page-225-2"></span>5

226 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Applications is not defined.

<span id="page-225-0"></span>**8.7.3 Application specific [ErrorHook](#page-21-24)**

*Syntax* void ErrorHook\_<App> (

)

<span id="page-225-1"></span>**8.7.4 Application specific [ShutdownHook](#page-21-13)**

*Syntax* void ShutdownHook\_<App> (

)

*Service Name* ShutdownHook\_<App>

[StatusType](#page-21-29) Error

*Service Name* ErrorHook\_<App>

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

3 and 4.c

Classes 3 and 4.c

4

*Parameters (in)* Fatalerror The error which caused the action to shut down the operating system.

*Description* The application specific shutdown hook is called whenever the system starts the shut down of

If the general [ShutdownHook](#page-21-13) is configured, the general [ShutdownHook](#page-21-13) is called after all application specific shutdown hook(s) are called (see [\[SWS\\_Os\\_00237\]](#page-131-4)). If more OS-Applications with an application specific shutdown hook exist the order of calls to

**[SWS\_Os\_00545]** dAvailability of [ShutdownHook\\_<App>](#page-225-2): Available in Scalability

**[SWS\_Os\_91027] Definition of Port OsService provided by module Os** d

**[SWS\_Os\_00560] Definition of ClientServerInterface OsService\_{Counter}** d

227 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

*Kind* ProvidedPort *Interface* [OsService\\_{Counter}](#page-227-0)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Os\_Externals.h

itself.

these application specific shutdown hooks is not defined.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

Classes 3 and 4.c

<span id="page-226-0"></span>**8.8 Service Interfaces**

<span id="page-226-1"></span>**8.8.1 Port interface of Os**

*Name* OsService

<span id="page-226-2"></span>**8.8.2 Client-Server-Interfaces**

*Port Defined Type* [CounterType](#page-228-1)

*Argument Value(s) Value* {ecuc(Os/OsCounter)}

*Description* –

*Variation* –

<span id="page-226-3"></span>**8.8.2.1 Os\_Service**

c

c

*Name* OsService\_{Counter}

*Operation* GetCounterValue

*Mapped to API* [GetCounterValue](#page-180-1)

*Operation* GetElapsedValue

*Mapped to API* [GetElapsedValue](#page-181-1)

Value

*Direction* OUT

*Variation* –

[E\\_OS\\_ID](#page-227-2)

value.

Value

*Variation* –

*Possible Errors* [E\\_OK](#page-227-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-227-1)

*Parameters*

*Parameters*

c

*Variation* ({ecuc(Os/OsCounter/OsSecondsPerTick)} != NULL)

<span id="page-227-0"></span>Counter = {ecuc(Os/OsCounter.SHORT-NAME)}

<span id="page-227-2"></span>1 E\_OS\_ACCESS – 3 E\_OS\_ID – 7 E\_OS\_STATE –

<span id="page-227-3"></span>8 E\_OS\_VALUE –

*Type* [TimeInMicrosecondsType](#page-228-2)

*Type* [TimeInMicrosecondsType](#page-228-2)

*Type* [TimeInMicrosecondsType](#page-228-2)

*Direction* INOUT

*Variation* – ElapsedValue

*Direction* OUT

*Variation* –

[E\\_OS\\_ID](#page-227-2) [E\\_OS\\_VALUE](#page-227-3)

<span id="page-227-1"></span>0 E\_OK Operation successful

*Comment* This service reads the current count value of a counter (returning either the hardware timer

*Comment* Contains the current tick value of the counter

*Comment* This service gets the number of ticks between the current tick value and a previously read tick

*Comment* in: the previously read tick value of the counter out: the current tick value of the counter

*Comment* The difference to the previous read value

228 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ticks if counter is driven by hardware or the software ticks when user drives counter).

*Comment* – *IsService* true

*Possible Errors*

<span id="page-228-0"></span>**8.8.2.2 Implementation Data Types**

<span id="page-228-2"></span>*Name* TimeInMicrosecondsType

*Kind* Type *Derived from* uint64 *Description* – *Variation* –

*Available via* Rte\_Os\_Type.h

<span id="page-228-1"></span>*Name* CounterType *Kind* Type *Derived from* uint32

*Available via* Rte\_Os\_Type.h

*Variation* –

*Description* This data type identifies a counter.

**Type** d

c

c

**[SWS\_Os\_00794] Definition of ImplementationDataType TimeInMicroseconds**

**[SWS\_Os\_00786] Definition of ImplementationDataType CounterType** d

229 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-229-0"></span>**9 Sequence diagrams**

<span id="page-229-1"></span>**9.1 Sequence chart for calling trusted functions**

**Figure 9.1: System Call sequence chart**

The above sequence describes a call to the [CallTrustedFunction](#page-162-2) service. It starts with a user who calls a service which requires itself a call to a trusted function. The service then packs the argument for the trusted function into a structure and calls [CallTrustedFunction](#page-162-2) with the ID and the pointer as arguments. Afterwards the OS checks if the access to the requested service is valid. If no access is granted E\_OS\_SERVICEID is returned. Otherwise the trusted service itself is called and the

230 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

function checks the arguments for access right, etc.

<span id="page-230-0"></span>**9.2 Sequence chart for usage of [ErrorHook](#page-21-24)**

**Figure 9.2: Error Hook sequence chart**

The above sequence chart shows the sequence of error hook calls in case a service does not return with E\_OK. Note that in this case the general error hook and the OS-

231 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Application specific error hook are called.

<span id="page-231-0"></span>**9.3 Sequence chart for [ProtectionHook](#page-223-4)**

**Figure 9.3: [ProtectionHook](#page-223-4) sequence chart**

The sequence shows the flow of control if a protection error occurs. Depending on the return values of the ProtectionHook, either the faulty Task/ISR is forcibly terminated

232 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

or the OS-Application is forcibly terminated or the system is shut down.

<span id="page-232-0"></span>**9.4 Sequence chart for [StartupHook](#page-21-11)**

cal to the defined behaviour of OSEK OS.

<span id="page-232-1"></span>**9.5 Sequence chart for [ShutdownHook](#page-21-13)**

**Figure 9.4: [StartupHook](#page-21-11) sequence chart**

The above sequence shows the flow of control during the startup of the OS. Like in OSEK OS the user calls the [StartOS](#page-21-10) service to start the OS. During the startup the startup hooks are called in the above order. The rest of the startup sequence is identi-

The next sequence shows the behaviour in case of a shut down. The flow is the same as in OSEK OS with the exception that the shut down hooks of the OS-Applications are called before the general [ShutdownHook](#page-21-13) is called. Note that the specific shutdown

233 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

hooks of the application are not allowed to block, they must return to the caller.

**Figure 9.5: [ShutdownHook](#page-21-13) sequence chart**

<span id="page-233-0"></span>**9.6 Sequence diagrams of Sender Receiver communication over**

The [9.6](#page-234-1) shows a sequence of successful and failure cases in the interaction between

234 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

the IOC and the RTE in case of last-is-best communication ("data" semantic).

**the IOC**

<span id="page-233-1"></span>**9.6.1 Last-is-best communication**

<span id="page-234-1"></span>**Figure 9.6: IOC - Last-is-best communication**

The figure [9.7](#page-235-1) shows the interaction between IOC and RTE with a focus on the con-

The defined communication has no callback functionality for data reception, has an internal buffer size of 2 data elements, no waitpoints are defined and the implicated

235 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-234-0"></span>**9.6.2 Queued communication without pull callback**

gestion control for a queued communication.

OS-Applications are located on different cores.

<span id="page-235-1"></span>**Figure 9.7: IOC - Queued communication without callback**

The figure [9.8](#page-236-0) shows the interaction between IOC and RTE in case of a queued communication with an activated callback functionality. The RTE might handle notification internally and might therefore not provide any callback functions, but a similar scenario will occur in case of communication between CDDs on different cores. The receiving

The defined communication has no waitpoints and describes a communication impli-

236 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-235-0"></span>**9.6.3 Queued communication with pull callback**

CDD will provide the callback function in this case.

cating two OS-Applications located on different cores.

<span id="page-236-0"></span>**Figure 9.8: IOC Queued Communication with callback**

237 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-237-0"></span>**10 Configuration specification**

<span id="page-237-1"></span>**10.1 How to read this chapter**

<span id="page-237-2"></span>**10.1.1 Rules for paramters**

rounding of specific parameters:

chapters [7](#page-35-0) and [8.](#page-150-0)

check shall issue an error.c

• Timeframes are "round down"

in the namefield of configuration parameters.

and Ioc.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-237-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-237-3) specifies the structure (containers) and the parameters of the module Os.

Chapter [10.4](#page-320-0) specifies the structure (containers) and the ARTI parameters for the Os

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-21-7).

Some configuration parameters are configured as floating point values and sometimes these values must be rounded in order to be used. The following rules define the

The following chapters summarize all configuration parameters and their containers. Background information about the detailed meaning of the parameters can be found in

For better readability OIL names of the 2.1 OS specification are given in curly braces

<span id="page-237-4"></span>**[SWS\_Os\_00861]** dThe used EcucPartitionId(s) which are assigned to an OS-Application shall be zero-based and consecutive. If this is not the case the consistency

238 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

intend to leave Chapter [10.1](#page-237-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-310-0) specifies the structure (containers) and the parameters of the Ioc.

Chapter [10.5](#page-389-0) specifies published information of the module Os.

• Execution times (for the timing protection) are "round down"

<span id="page-237-3"></span>**10.2 Containers and configuration parameters**

<span id="page-238-2"></span>**[SWS\_Os\_00862]** dThe used EcucCoreId(s) which are assigned to an OS-Application shall be zero-based and consecutive. If this is not the case the consistency check shall

[OsAlarm](#page-242-1) 0..\* An OsAlarm may be used to asynchronously inform or activate a

[OsAppMode](#page-260-2) 1..\* OsAppMode is the object used to define ISO 17356-3 properties

[OsApplication](#page-249-1) 0..\* An AUTOSAR OS must be capable of supporting a collection of

[OsCounter](#page-260-3) 0..\* Configuration information for the counters that belong to the Os Application.

[OsIoc](#page-311-1) 0..1 Configuration of the IOC (Inter OS Application Communicator). [OsIsr](#page-270-2) 0..\* The OsIsr container represents an ISO 17356 interrupt service routine. [OsOS](#page-276-2) 1 OS is the object used to define ISO 17356-3 properties for an

[OsEvent](#page-264-1) 0..\* Representation of OS events in the configuration context.

[OsPeripheralArea](#page-282-1) 0..65534 Container to structure the configuration parameters of one

5

239 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-238-1"></span>specific task. It is possible to start alarms automatically at system start-up depending on the application mode.

In a CPU, at least one AppMode object has to be defined.

An OsAppMode called OSDEFAULTAPPMODE must always be

OS objects (tasks, interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of objects is termed an

All objects which belong to the same OS-Application have access to each other. Access means to allow to use these

Access by other applications can be granted separately.

Adopted from the ISO 17356-6 specification.

Per CPU exactly one OS object has to be defined.

peripheral area. The container short name can be used to

for an ISO 17356-3 application mode.

there for ISO 17356 compatibility.

objects within API services.

ISO 17356 application.

access this area.

[source: ISO 17356-6]

OS-Application.

No standard attributes are defined for AppMode.

**[ECUC\_Os\_00396] Definition of EcucModuleDef Os** d

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the Os (Operating System) module.

**Module Name** Os

**Post-Build Variant Support** false

issue an error.c

<span id="page-238-0"></span>**10.2.1 Os**

**Included Containers**

access by tasks and ISRs to a shared resource, e.g. the scheduler, any program sequence, memory or any hardware

by TASKs/ISR2s on different cores to a shared resource.

that cannot be modified at runtime.

providing an encapsulation of a statically defined set of alarms

4

area. [OsScheduleTable](#page-286-2) 0..\* An OsScheduleTable addresses the synchronization issue by

[OsSpinlock](#page-297-2) 0..\* An OsSpinlock object is used to co-ordinate concurrent access

240 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[OsTask](#page-300-1) 0..\* This container represents an ISO 17356 task.

[OsResource](#page-284-0) 0..\* An OsResource object is used to co-ordinate the concurrent

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

c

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

+parameter

+parameter

+parameter

+reference

+container

min = 0

Os: EcucModuleDef upperMultiplicity = 1

lowerMultiplicity = 0 OsApplication:

+container

+container

+container

+container

OsOS: EcucParamConfContainerDef

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \*

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

+container

<span id="page-240-0"></span>**10.2.2 OsAlarmSetEvent**

d

OsPeripheralArea: EcucParamConfContainerDef upperMultiplicity = 65534 lowerMultiplicity = 0

**Figure 10.1: Os configuration overview**

**[ECUC\_Os\_00016] Definition of EcucParamConfContainerDef OsAlarmSetEvent**

241 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

lowerMultiplicity = 0 OsResource:

+container

+container

+container

+parameter

+container

<span id="page-241-4"></span>**Container Name** OsAlarmSetEvent **Parent Container** [OsAlarmAction](#page-244-2)

**Parameter Name** OsAlarmSetEventRef **Parent Container** [OsAlarmSetEvent](#page-241-4)

**Type** Reference to [OsEvent](#page-264-1)

**Parameter Name** OsAlarmSetEventTaskRef **Parent Container** [OsAlarmSetEvent](#page-241-4)

**Type** Reference to [OsTask](#page-300-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Description** This container specifies the parameters to set an event

**Parameter Name Multiplicity ECUC ID**

**Description** Reference to the event that will be set by that alarm action

**Description** Reference to the task that will be activated by that event

[OsAlarmSetEventRef](#page-241-0) 1 [\[ECUC\\_Os\\_00017\]](#page-241-1) [OsAlarmSetEventTaskRef](#page-241-2) 1 [\[ECUC\\_Os\\_00018\]](#page-241-3)

<span id="page-241-1"></span>**[ECUC\_Os\_00017] Definition of EcucReferenceDef OsAlarmSetEventRef** d

**Link time** –

**Post-build time** –

<span id="page-241-3"></span>**[ECUC\_Os\_00018] Definition of EcucReferenceDef OsAlarmSetEventTaskRef** d

<span id="page-241-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

242 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-241-0"></span>**Pre-compile time** X All Variants

<span id="page-242-0"></span>**10.2.3 OsAlarm**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**tion** d

**Container Name** OsAlarm **Parent Container** [Os](#page-238-1)

**[ECUC\_Os\_00003] Definition of EcucParamConfContainerDef OsAlarm** d

mode.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsAlarmAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Parent Container** [OsAlarm](#page-242-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name Multiplicity ECUC ID**

[OsAlarmAccessingApplication](#page-242-2) 0..\* [\[ECUC\\_Os\\_00004\]](#page-242-3) [OsAlarmCounterRef](#page-243-0) 1 [\[ECUC\\_Os\\_00005\]](#page-243-1)

**Description** An OsAlarm may be used to asynchronously inform or activate a specific task. It is

[OsAlarmAction](#page-244-2) 1 This container defines which type of notification is used when the alarm expires.

<span id="page-242-2"></span>mode.

<span id="page-242-3"></span>**[ECUC\_Os\_00004] Definition of EcucReferenceDef OsAlarmAccessingApplica-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

243 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[OsAlarmAutostart](#page-245-1) 0..1 If present this container defines if an alarm is started

**Description** Reference to applications which have an access to this object.

<span id="page-242-1"></span>possible to start alarms automatically at system start-up depending on the application

automatically at system start-up depending on the application

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

ABSOLUTE: EcucEnumerationLiteralDef

RELATIVE: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

+destination

+destination

+destination

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-243-1"></span>**[ECUC\_Os\_00005] Definition of EcucReferenceDef OsAlarmCounterRef** d

**Link time** –

**Post-build time** –

OsAlarmAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsAlarmCounterRef: EcucReferenceDef

OsAlarmAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmActivateTask: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmSetEvent: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 OsAlarmCallback: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsAlarmIncrementCounter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+choice

+choice

+choice

+choice

+reference

+subContainer

<span id="page-243-0"></span>**Pre-compile time** X All Variants

+parameter

+parameter

+destination

+parameter

+reference

OsAlarmAlarmTime: EcucIntegerParamDef min = 0 OsAlarmCycleTime: EcucIntegerParamDef min = 0

OsAlarmAutostartType: EcucEnumerationParamDef

OsAlarmActivateTaskRef: EcucReferenceDef

OsAlarmIncrementCounterRef: EcucReferenceDef

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmSetEventTaskRef: EcucReferenceDef

OsAlarmSetEventRef: EcucReferenceDef

OsAlarmCallbackName: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**Figure 10.2: OsAlarm configuration overview**

244 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+reference

+reference

+parameter

+reference

+reference

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

OsAlarmAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

**Parameter Name** OsAlarmCounterRef

**Type** Reference to [OsCounter](#page-260-3)

**Description** Reference to the assigned counter for that alarm

**Parent Container** [OsAlarm](#page-242-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAlarmAction: EcucChoiceContainerDef

+subContainer

<span id="page-244-0"></span>**10.2.4 OsAlarmAction**

**No Included Parameters**

**Container Choices**

c

**Task** d

c

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Choice Container Name** OsAlarmAction **Parent Container** [OsAlarm](#page-242-1)

<span id="page-244-1"></span>**10.2.5 OsAlarmActivateTask**

**Container Name** OsAlarmActivateTask **Parent Container** [OsAlarmAction](#page-244-2)

**Parameter Name** OsAlarmActivateTaskRef **Parent Container** [OsAlarmActivateTask](#page-244-3)

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_Os\_00006] Definition of EcucChoiceContainerDef OsAlarmAction** d

**Description** This container defines which type of notification is used when the alarm expires.

[OsAlarmActivateTask](#page-244-3) 0..1 This container specifies the parameters to activate a task. [OsAlarmCallback](#page-247-2) 0..1 This container specifies the parameters to call a callback OS

[OsAlarmSetEvent](#page-241-4) 0..1 This container specifies the parameters to set an event

[OsAlarmIncrementCounter](#page-248-1) 0..1 This container specifies the parameters to increment a counter.

**[ECUC\_Os\_00007] Definition of EcucParamConfContainerDef OsAlarmActivate**

**Description** This container specifies the parameters to activate a task.

**Parameter Name Multiplicity ECUC ID**

[OsAlarmActivateTaskRef](#page-244-4) 1 [\[ECUC\\_Os\\_00008\]](#page-244-5)

**Description** Reference to the task that will be activated by that alarm action

<span id="page-244-5"></span>**[ECUC\_Os\_00008] Definition of EcucReferenceDef OsAlarmActivateTaskRef** d

<span id="page-244-4"></span>5

245 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-244-3"></span><span id="page-244-2"></span>alarm action.

4

**[ECUC\_Os\_00009] Definition of EcucParamConfContainerDef OsAlarmAutostart**

**Description** If present this container defines if an alarm is started automatically at system start-up

<span id="page-245-1"></span>depending on the application mode.

**Parameter Name Multiplicity ECUC ID**

[OsAlarmAlarmTime](#page-245-2) 1 [\[ECUC\\_Os\\_00010\]](#page-245-3) [OsAlarmAutostartType](#page-246-0) 1 [\[ECUC\\_Os\\_00011\]](#page-246-1) [OsAlarmCycleTime](#page-246-2) 1 [\[ECUC\\_Os\\_00012\]](#page-246-3) [OsAlarmAppModeRef](#page-247-3) 1..\* [\[ECUC\\_Os\\_00013\]](#page-247-4)

<span id="page-245-3"></span>**[ECUC\_Os\_00010] Definition of EcucIntegerParamDef OsAlarmAlarmTime** d

**Description** The relative or absolute tick value when the alarm expires for the first time. Note that

5

246 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-245-2"></span>for an alarm which is RELATIVE the value must be at bigger than 0.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity** 1

<span id="page-245-0"></span>**10.2.6 OsAlarmAutostart**

**Value Configuration Class**

c

d

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** OsAlarmAutostart

**Parameter Name** OsAlarmAlarmTime **Parent Container** [OsAlarmAutostart](#page-245-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parent Container** [OsAlarm](#page-242-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Type** Reference to [OsTask](#page-300-1)

4

<span id="page-246-1"></span>**[ECUC\_Os\_00011] Definition of EcucEnumerationParamDef OsAlarmAutostart**

<span id="page-246-0"></span>ABSOLUTE The alarm is started on startup via SetAbs Alarm().

RELATIVE The alarm is started on startup via SetRel Alarm().

**Pre-compile time** X All Variants

**Link time** –

<span id="page-246-2"></span>**Post-build time** –

<span id="page-246-3"></span>**[ECUC\_Os\_00012] Definition of EcucIntegerParamDef OsAlarmCycleTime** d

**Description** Cycle time of a cyclic alarm in ticks. If the value is 0 than the alarm is not cyclic.

**Link time** –

**Post-build time** –

247 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**Type** d

**Range**

c

c

**Scope / Dependency** scope: local

**Parameter Name** OsAlarmAutostartType **Parent Container** [OsAlarmAutostart](#page-245-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsAlarmCycleTime **Parent Container** [OsAlarmAutostart](#page-245-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Description** This specifies the type of autostart for the alarm..

**Pre-compile time** X All Variants

<span id="page-247-4"></span>**[ECUC\_Os\_00013] Definition of EcucReferenceDef OsAlarmAppModeRef** d

**Description** Reference to the application modes for which the AUTOSTART shall be performed

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-247-2"></span>**Post-build time** –

**[ECUC\_Os\_00014] Definition of EcucParamConfContainerDef OsAlarmCallback**

<span id="page-247-5"></span>**[ECUC\_Os\_00087] Definition of EcucFunctionNameDef OsAlarmCallbackName** d

<span id="page-247-1"></span>5

248 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Name of the function that is called when this alarm callback is triggered.

**Description** This container specifies the parameters to call a callback OS alarm action.

**Parameter Name Multiplicity ECUC ID**

[OsAlarmCallbackName](#page-247-1) 1 [\[ECUC\\_Os\\_00087\]](#page-247-5) [OsMemoryMappingCodeLocationRef](#page-248-2) 0..1 [\[ECUC\\_Os\\_00409\]](#page-248-3)

<span id="page-247-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** OsAlarmAppModeRef **Parent Container** [OsAlarmAutostart](#page-245-1)

**Type** Reference to [OsAppMode](#page-260-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** OsAlarmCallback **Parent Container** [OsAlarmAction](#page-244-2)

**Parameter Name** OsAlarmCallbackName **Parent Container** [OsAlarmCallback](#page-247-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

<span id="page-247-0"></span>**10.2.7 OsAlarmCallback**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Value Configuration Class**

c

d

c

4

**Link time** –

**Post-build time** –

<span id="page-248-3"></span>**[ECUC\_Os\_00409] Definition of EcucForeignReferenceDef OsMemoryMapping**

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

<span id="page-248-1"></span>**Post-build time** –

**[ECUC\_Os\_00302] Definition of EcucParamConfContainerDef OsAlarmIncre-**

249 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** This container specifies the parameters to increment a counter.

**Parameter Name Multiplicity ECUC ID**

[OsAlarmIncrementCounterRef](#page-249-2) 1 [\[ECUC\\_Os\\_00015\]](#page-249-3)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucFunctionNameDef

**Parameter Name** OsMemoryMappingCodeLocationRef

<span id="page-248-2"></span>is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsAlarmCallback](#page-247-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-248-0"></span>**10.2.8 OsAlarmIncrementCounter**

**Parent Container** [OsAlarmAction](#page-244-2)

**Container Name** OsAlarmIncrementCounter

**Value Configuration Class**

**CodeLocationRef** d

**Value Configuration Class**

**mentCounter** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

<span id="page-249-3"></span>**[ECUC\_Os\_00015] Definition of EcucReferenceDef OsAlarmIncrementCounter**

<span id="page-249-2"></span>**Pre-compile time** X All Variants

**Description** Reference to the counter that will be incremented by that alarm action

**Link time** –

**Post-build time** –

<span id="page-249-4"></span>**[ECUC\_Os\_00114] Definition of EcucParamConfContainerDef OsApplication** d

**Description** An AUTOSAR OS must be capable of supporting a collection of OS objects (tasks,

objects is termed an OS-Application.

**Parameter Name Multiplicity ECUC ID**

[OsTrusted](#page-250-1) 1 [\[ECUC\\_Os\\_00115\]](#page-250-2) [OsTrustedApplicationDelayTimingViolationCall](#page-250-0) 1 [\[ECUC\\_Os\\_00395\]](#page-250-3) [OsTrustedApplicationWithProtection](#page-251-0) 1 [\[ECUC\\_Os\\_00394\]](#page-251-1) [OsAppAlarmRef](#page-251-2) 0..\* [\[ECUC\\_Os\\_00231\]](#page-251-3) [OsAppCounterRef](#page-251-4) 0..\* [\[ECUC\\_Os\\_00234\]](#page-251-5) [OsAppEcucPartitionRef](#page-252-0) 1 [\[ECUC\\_Os\\_00392\]](#page-252-1) [OsAppIsrRef](#page-252-2) 0..\* [\[ECUC\\_Os\\_00221\]](#page-252-3) [OsAppScheduleTableRef](#page-253-0) 0..\* [\[ECUC\\_Os\\_00230\]](#page-253-1) [OsAppTaskRef](#page-253-2) 0..\* [\[ECUC\\_Os\\_00116\]](#page-253-3) [OsMemoryMappingCodeLocationRef](#page-254-0) 0..1 [\[ECUC\\_Os\\_00402\]](#page-254-1)

<span id="page-249-1"></span>interrupts, alarms, hooks etc.) that form a cohesive functional unit. This collection of

All objects which belong to the same OS-Application have access to each other.

Access means to allow to use these objects within API services.

Access by other applications can be granted separately.

250 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** OsAlarmIncrementCounterRef **Parent Container** [OsAlarmIncrementCounter](#page-248-1)

**Type** Reference to [OsCounter](#page-260-3)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-249-0"></span>**10.2.9 OsApplication**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** OsApplication

**Parent Container** [Os](#page-238-1)

**Configuration Parameters**

**Included Parameters**

**Ref** d

c

**Included Containers**

**Parameter Name** OsTrusted **Parent Container** [OsApplication](#page-249-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**DelayTimingViolationCall** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [OsApplication](#page-249-1)

**Type** EcucBooleanParamDef

c

c

c

**Container Name Multiplicity Scope / Dependency**

[OsApplicationHooks](#page-256-1) 1 Container to structure the OS-Application-specific hooks [OsApplicationTrustedFunction](#page-258-1) 0..\* Container to structure the configuration parameters of trusted functions

<span id="page-250-1"></span>true: OS-Application is trusted false: OS-Application is not trusted (default)

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-250-3"></span>**[ECUC\_Os\_00395] Definition of EcucBooleanParamDef OsTrustedApplication**

**Description** Parameter to specify if a timing violation which occurs within an trusted OS-Application

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

251 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-250-0"></span>is raised immediately of if it is delayed until the current task returns to the calling OS-Application (return of CallTrustedFunction) true: violation / call to ProtectionHook() is delayed false: timing violation cause an immediate call to the ProtectionHook().

**Link time** –

**Post-build time** –

<span id="page-250-2"></span>**[ECUC\_Os\_00115] Definition of EcucBooleanParamDef OsTrusted** d

**Description** Parameter to specify if an OS-Application is trusted or not.

**Parameter Name** OsTrustedApplicationDelayTimingViolationCall

<span id="page-251-1"></span>**[ECUC\_Os\_00394] Definition of EcucBooleanParamDef OsTrustedApplication**

**Description** Parameter to specify if a trusted OS-Application is executed with memory protection or

true: OS-Application runs within a protected environment. This means that write

access is limited. false: OS-Application has full write access (default)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-251-5"></span>**[ECUC\_Os\_00234] Definition of EcucReferenceDef OsAppCounterRef** d

<span id="page-251-4"></span>5

252 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** References the OsCounters that belong to the OsApplication.

**Link time** –

<span id="page-251-2"></span>**Post-build time** –

<span id="page-251-3"></span>**[ECUC\_Os\_00231] Definition of EcucReferenceDef OsAppAlarmRef** d

**Description** Specifies the OsAlarms that belong to the OsApplication.

**WithProtection** d

**Parameter Name** OsTrustedApplicationWithProtection

<span id="page-251-0"></span>not.

**Parent Container** [OsApplication](#page-249-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppAlarmRef **Parent Container** [OsApplication](#page-249-1)

**Type** Reference to [OsAlarm](#page-242-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppCounterRef **Parent Container** [OsApplication](#page-249-1)

**Type** Reference to [OsCounter](#page-260-3)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-252-0"></span>**Post-build time** –

<span id="page-252-1"></span>**[ECUC\_Os\_00392] Definition of EcucReferenceDef OsAppEcucPartitionRef** d

**Description** Denotes which "EcucPartition" is implemented by this "OSApplication".

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-252-2"></span>**Post-build time** –

<span id="page-252-3"></span>**[ECUC\_Os\_00221] Definition of EcucReferenceDef OsAppIsrRef** d

**Description** references which OsIsrs belong to the OsApplication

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

5

253 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [OsApplication](#page-249-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppIsrRef **Parent Container** [OsApplication](#page-249-1)

**Type** Reference to [OsIsr](#page-270-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-253-0"></span>4

<span id="page-253-1"></span>**[ECUC\_Os\_00230] Definition of EcucReferenceDef OsAppScheduleTableRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

254 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** References the OsScheduleTables that belong to the OsApplication.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-253-2"></span>**Post-build time** –

<span id="page-253-3"></span>**[ECUC\_Os\_00116] Definition of EcucReferenceDef OsAppTaskRef** d

**Description** references which OsTasks belong to the OsApplication

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppScheduleTableRef

**Type** Reference to [OsScheduleTable](#page-286-2)

**Parent Container** [OsApplication](#page-249-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppTaskRef **Parent Container** [OsApplication](#page-249-1)

**Type** Reference to [OsTask](#page-300-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-254-1"></span>**[ECUC\_Os\_00402] Definition of EcucForeignReferenceDef OsMemoryMapping**

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

255 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**CodeLocationRef** d

**Value Configuration Class**

c

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsMemoryMappingCodeLocationRef

<span id="page-254-0"></span>is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Parent Container** [OsApplication,](#page-249-1) [OsApplicationHooks,](#page-256-1) [OsHooks,](#page-266-1) [OsIsr,](#page-270-2) [OsTask](#page-300-1)

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+destination

+destination

+destination

+destination

+subContainer

+destination

+parameter

OsAlarm: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsApplicationTrustedFunction: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTrustedApplicationWithProtection: EcucBooleanParamDef defaultValue = false

+reference

+reference

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppScheduleTableRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppTaskRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppIsrRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference

+reference

+reference

+reference

+reference

+reference

+parameter

+parameter

+subContainer

+reference

OsAppAlarmRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsAppEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

OsTrusted: EcucBooleanParamDef defaultValue = false

OsTrustedApplicationDelayTimingViolationCall: EcucBooleanParamDef

OsAppCounterRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsApplicationHooks: EcucParamConfContainerDef

**Figure 10.3: OsApplication configuration overview**

256 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

defaultValue = true

OsApplication: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-256-0"></span>**10.2.10 OsApplicationHooks**

<span id="page-256-1"></span>**Container Name** OsApplicationHooks **Parent Container** [OsApplication](#page-249-1)

**Parameter Name** OsAppErrorHook **Parent Container** [OsApplicationHooks](#page-256-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppShutdownHook **Parent Container** [OsApplicationHooks](#page-256-1)

**Value Configuration Class**

**Description** Select the OS-Application error hook.

**Hooks** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**[ECUC\_Os\_00020] Definition of EcucParamConfContainerDef OsApplication**

**Description** Container to structure the OS-Application-specific hooks

**Parameter Name Multiplicity ECUC ID**

[OsAppErrorHook](#page-256-2) 1 [\[ECUC\\_Os\\_00213\]](#page-256-3) [OsAppShutdownHook](#page-256-4) 1 [\[ECUC\\_Os\\_00125\]](#page-256-5) [OsAppStartupHook](#page-257-0) 1 [\[ECUC\\_Os\\_00124\]](#page-257-1) [OsMemoryMappingCodeLocationRef](#page-257-2) 0..1 [\[ECUC\\_Os\\_00402\]](#page-254-1)

<span id="page-256-3"></span>**[ECUC\_Os\_00213] Definition of EcucBooleanParamDef OsAppErrorHook** d

<span id="page-256-2"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-256-5"></span>**[ECUC\_Os\_00125] Definition of EcucBooleanParamDef OsAppShutdownHook** d

**Description** Select the OS-Application specific shutdown hook for the OS-Application.

<span id="page-256-4"></span>true: Hook is called false: Hook is not called 5

257 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-257-1"></span>**[ECUC\_Os\_00124] Definition of EcucBooleanParamDef OsAppStartupHook** d

<span id="page-257-0"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Required for scalability class 3 and 4.

<span id="page-257-2"></span>For parameter table [\[ECUC\\_Os\\_00402\]](#page-254-1) [OsMemoryMappingCodeLocationRef,](#page-254-0) see

258 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Select the OS-Application specific startup hook for the OS-Application.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsAppStartupHook **Parent Container** [OsApplicationHooks](#page-256-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

definition below container [OsApplication.](#page-249-1)

**Value Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucBooleanParamDef

OsAppStartupHook: EcucBooleanParamDef

OsAppShutdownHook: EcucBooleanParamDef

OsAppErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

**Figure 10.4: OsApplicationHooks configuration overview**

**[ECUC\_Os\_00021] Definition of EcucParamConfContainerDef OsApplication**

259 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Container to structure the configuration parameters of trusted functions

[OsTrustedFunctionName](#page-259-0) 1 [\[ECUC\\_Os\\_00254\]](#page-259-1) [OsMemoryMappingCodeLocationRef](#page-259-2) 0..1 [\[ECUC\\_Os\\_00408\]](#page-259-3)

**Parameter Name Multiplicity ECUC ID**

+reference

+reference

+parameter

+parameter

+parameter

<span id="page-258-1"></span>+ sectionType: MemorySectionType [0..1]

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsApplicationHooks: EcucParamConfContainerDef

+subContainer

<span id="page-258-0"></span>**10.2.11 OsApplicationTrustedFunction**

**Container Name** OsApplicationTrustedFunction

**Parent Container** [OsApplication](#page-249-1)

**TrustedFunction** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

AUTOSAR CP R24-11

ARElement AtpBlueprint AtpBlueprintable

<span id="page-259-1"></span>**[ECUC\_Os\_00254] Definition of EcucFunctionNameDef OsTrustedFunctionName**

**Pre-compile time** X All Variants

<span id="page-259-0"></span>OS-Applications. This also supersedes the ISO 17356-6 attribute TRUSTED in APPLICATION because the optionality of this parameter is describing that already.

dependency: Required for scalability class 3 and 4 and in trusted OS-Applications.

**Description** Trusted function (as part of a trusted OS-Application) available to other

**Link time** –

**Post-build time** –

<span id="page-259-3"></span>**[ECUC\_Os\_00408] Definition of EcucForeignReferenceDef OsMemoryMapping**

**Description** Reference to the memory mapping containing details about the section where the code

**Link time** –

**Post-build time** –

260 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Parameter Name** OsTrustedFunctionName **Parent Container** [OsApplicationTrustedFunction](#page-258-1)

**Type** EcucFunctionNameDef

**Parameter Name** OsMemoryMappingCodeLocationRef **Parent Container** [OsApplicationTrustedFunction](#page-258-1)

<span id="page-259-2"></span>is placed.

**Type** Foreign reference to SW-ADDR-METHOD

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**CodeLocationRef** d

**Value Configuration Class**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

d

c

c

OsTrustedFunctionName: EcucFunctionNameDef

+ option: Identifier [0..\*]

**Figure 10.5: OsApplicationTrustedFunction configuration overview**

**[ECUC\_Os\_00022] Definition of EcucParamConfContainerDef OsAppMode** d

**Description** OsAppMode is the object used to define ISO 17356-3 properties for an ISO 17356-3

No standard attributes are defined for AppMode.

**[ECUC\_Os\_00026] Definition of EcucParamConfContainerDef OsCounter** d

**Description** Configuration information for the counters that belong to the OsApplication.

261 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

In a CPU, at least one AppMode object has to be defined.

An OsAppMode called OSDEFAULTAPPMODE must always be there for ISO 17356

<span id="page-260-2"></span>application mode.

[source: ISO 17356-6]

compatibility.

+parameter

+ sectionType: MemorySectionType [0..1]

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

OsApplicationTrustedFunction: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** OsAppMode

**Parent Container** [Os](#page-238-1)

<span id="page-260-0"></span>**10.2.12 OsAppMode**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

<span id="page-260-1"></span>**10.2.13 OsCounter**

**Configuration Parameters**

<span id="page-260-3"></span>**Container Name** OsCounter **Parent Container** [Os](#page-238-1)

c

+reference

AUTOSAR CP R24-11

ARElement AtpBlueprint AtpBlueprintable

counter. This configuration is only valid if the counter has Os

If the container does not exist (multiplicity=0) the timer is managed by the OS internally (OSINTERNAL).

If the container exists the OS can use the GPT interface to manage the timer. The user have to supply the GPT channel. If the counter is driven by some other (external to the OS) source (like a TPU for example) this must be described as a vendor

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to the nearest

CounterType set to HARDWARE.

compare time values with timer tick values.

specific extension.

<span id="page-261-0"></span>fitting tick value.

**Included Parameters**

**Included Containers**

c

c

**Value** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsCounterMaxAllowedValue

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Parent Container** [OsCounter](#page-260-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

[OsCounterMaxAllowedValue](#page-261-0) 1 [\[ECUC\\_Os\\_00027\]](#page-261-1) [OsCounterMinCycle](#page-262-0) 1 [\[ECUC\\_Os\\_00028\]](#page-262-2) [OsCounterTicksPerBase](#page-262-3) 1 [\[ECUC\\_Os\\_00029\]](#page-262-4) [OsCounterType](#page-262-1) 1 [\[ECUC\\_Os\\_00255\]](#page-262-5) [OsSecondsPerTick](#page-263-0) 0..1 [\[ECUC\\_Os\\_00030\]](#page-263-1) [OsCounterAccessingApplication](#page-263-2) 0..\* [\[ECUC\\_Os\\_00031\]](#page-263-3)

[OsDriver](#page-265-1) 0..1 This Container contains the information who will drive the

[OsTimeConstant](#page-309-2) 0..\* Allows the user to define constants which can be e.g. used to

<span id="page-261-1"></span>**[ECUC\_Os\_00027] Definition of EcucIntegerParamDef OsCounterMaxAllowed**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

262 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Maximum possible allowed value of the system counter in ticks.

<span id="page-262-2"></span>**[ECUC\_Os\_00028] Definition of EcucIntegerParamDef OsCounterMinCycle** d

**Description** The MINCYCLE attribute specifies the minimum allowed number of counter ticks for a

**Pre-compile time** X All Variants

<span id="page-262-0"></span>cyclic alarm linked to the counter.

**Link time** –

**Post-build time** –

<span id="page-262-4"></span>**[ECUC\_Os\_00029] Definition of EcucIntegerParamDef OsCounterTicksPerBase**

<span id="page-262-3"></span>counterspecific unit. The interpretation is implementation-specific.

**Pre-compile time** X All Variants

<span id="page-262-1"></span>HARDWARE This counter is driven by some hardware e.g. a

SOFTWARE The counter is driven by some software which

hardware timer unit.

calls the IncrementCounter service.

**Description** The TICKSPERBASE attribute specifies the number of ticks required to reach a

**Link time** –

**Post-build time** –

<span id="page-262-5"></span>**[ECUC\_Os\_00255] Definition of EcucEnumerationParamDef OsCounterType** d

5

263 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** This parameter contains the natural type or unit of the counter.

**Parameter Name** OsCounterMinCycle

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Parent Container** [OsCounter](#page-260-3)

**Scope / Dependency** scope: local

**Parent Container** [OsCounter](#page-260-3)

**Scope / Dependency** scope: local

**Parameter Name** OsCounterType **Parent Container** [OsCounter](#page-260-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** OsCounterTicksPerBase

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

d

c

**Range**

4

**Link time** –

<span id="page-263-0"></span>**Post-build time** –

<span id="page-263-1"></span>**[ECUC\_Os\_00030] Definition of EcucFloatParamDef OsSecondsPerTick** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to applications which have an access to this object.

<span id="page-263-3"></span>**[ECUC\_Os\_00031] Definition of EcucReferenceDef OsCounterAccessingAppli-**

<span id="page-263-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

264 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsSecondsPerTick **Parent Container** [OsCounter](#page-260-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [OsCounter](#page-260-3)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsCounterAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Description** Time of one counter tick in seconds.

**Value Configuration Class**

c

c

**cation** d

4

OsCounterMinCycle: EcucIntegerParamDef

OsCounterMaxAllowedValue: EcucIntegerParamDef

OsCounterTicksPerBase: EcucIntegerParamDef

OsDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsSecondsPerTick: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsCounterAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**[ECUC\_Os\_00033] Definition of EcucParamConfContainerDef OsEvent** d

**Description** Representation of OS events in the configuration context. Adopted from the ISO

265 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-264-1"></span>17356-6 specification.

**Figure 10.6: OsCounter configuration overview**

OsTimeConstant: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SOFTWARE: EcucEnumerationLiteralDef

> OsGptChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> > +destination

OsTimeValue: EcucFloatParamDef min = 0 max = INF

+parameter

+destination

+reference

+literal

+literal

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

GptChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

HARDWARE: EcucEnumerationLiteralDef

min = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+reference

+parameter

min = 1

min = 1 max = 4294967295 OsCounterType: EcucEnumerationParamDef

**Scope / Dependency** scope: local

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-264-0"></span>**10.2.14 OsEvent**

**Configuration Parameters**

**Container Name** OsEvent **Parent Container** [Os](#page-238-1)

c

**Included Parameters**

**No Included Containers**

**Parameter Name** OsEventMask **Parent Container** [OsEvent](#page-264-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** OsDriver **Parent Container** [OsCounter](#page-260-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-265-0"></span>**10.2.15 OsDriver**

**Configuration Parameters**

c

c

**Parameter Name Multiplicity ECUC ID**

[OsEventMask](#page-265-2) 0..1 [\[ECUC\\_Os\\_00034\]](#page-265-3)

<span id="page-265-3"></span>**[ECUC\_Os\_00034] Definition of EcucIntegerParamDef OsEventMask** d

**Description** If event mask would be set to AUTO in OIL, this parameter should be omitted here.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Os\_00371] Definition of EcucParamConfContainerDef OsDriver** d

have to supply the GPT channel.

(OSINTERNAL).

**Description** This Container contains the information who will drive the counter. This configuration is

266 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-265-1"></span>only valid if the counter has OsCounterType set to HARDWARE.

example) this must be described as a vendor specific extension.

If the container does not exist (multiplicity=0) the timer is managed by the OS internally

If the container exists the OS can use the GPT interface to manage the timer. The user

If the counter is driven by some other (external to the OS) source (like a TPU for

<span id="page-265-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Included Parameters**

**No Included Containers**

**Parameter Name** OsGptChannelRef

**Description** Reference to the GPT channel.

**Parent Container** [OsDriver](#page-265-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** OsHooks **Parent Container** [OsOS](#page-276-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-266-0"></span>**10.2.16 OsHooks**

**Configuration Parameters**

**Included Parameters**

c

c

**Parameter Name Multiplicity ECUC ID**

**Type** Symbolic name reference to GptChannelConfiguration

[OsGptChannelRef](#page-266-2) 0..1 [\[ECUC\\_Os\\_00032\]](#page-266-3)

<span id="page-266-3"></span>**[ECUC\_Os\_00032] Definition of EcucReferenceDef OsGptChannelRef** d

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-266-1"></span>**Post-build time** –

**[ECUC\_Os\_00035] Definition of EcucParamConfContainerDef OsHooks** d

**Description** Container to structure all hooks belonging to the OS

**Parameter Name Multiplicity ECUC ID**

[OsErrorHook](#page-267-1) 1 [\[ECUC\\_Os\\_00036\]](#page-267-2) [OsPostTaskHook](#page-267-0) 1 [\[ECUC\\_Os\\_00037\]](#page-267-3) [OsPreTaskHook](#page-267-4) 1 [\[ECUC\\_Os\\_00038\]](#page-267-5) [OsProtectionHook](#page-268-0) 0..1 [\[ECUC\\_Os\\_00214\]](#page-268-1) [OsShutdownHook](#page-268-2) 1 [\[ECUC\\_Os\\_00039\]](#page-268-3) [OsStartupHook](#page-269-0) 1 [\[ECUC\\_Os\\_00040\]](#page-269-1) [OsMemoryMappingCodeLocationRef](#page-269-2) 0..1 [\[ECUC\\_Os\\_00402\]](#page-254-1)

267 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-266-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**No Included Containers**

**Parameter Name** OsErrorHook **Parent Container** [OsHooks](#page-266-1)

**Scope / Dependency** scope: local

**Parameter Name** OsPostTaskHook **Parent Container** [OsHooks](#page-266-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsPreTaskHook **Parent Container** [OsHooks](#page-266-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Description** Pre-task hook as defined by ISO 17356

**Value Configuration Class**

**Description** Post-task hook as defined by ISO 17356

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Error hook as defined by ISO 17356

**Type** EcucBooleanParamDef

<span id="page-267-2"></span>**[ECUC\_Os\_00036] Definition of EcucBooleanParamDef OsErrorHook** d

<span id="page-267-1"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

<span id="page-267-3"></span>**[ECUC\_Os\_00037] Definition of EcucBooleanParamDef OsPostTaskHook** d

<span id="page-267-0"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

<span id="page-267-5"></span>**[ECUC\_Os\_00038] Definition of EcucBooleanParamDef OsPreTaskHook** d

<span id="page-267-4"></span>true: Hook is called false: Hook is not called

5

268 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

c

c

c

4

**Link time** –

**Post-build time** –

<span id="page-268-1"></span>**[ECUC\_Os\_00214] Definition of EcucBooleanParamDef OsProtectionHook** d

**Description** Switch to enable/disable the call to the (user supplied) protection hook.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-268-3"></span>**[ECUC\_Os\_00039] Definition of EcucBooleanParamDef OsShutdownHook** d

<span id="page-268-2"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

269 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2,3 and 4

<span id="page-268-0"></span>true: Protection hook is called on protection error false: Protection hook is not called

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsProtectionHook

**Type** EcucBooleanParamDef

**Parent Container** [OsHooks](#page-266-1)

**Scope / Dependency** scope: ECU

**Parameter Name** OsShutdownHook

**Type** EcucBooleanParamDef

**Description** Shutdown hook as defined by ISO 17356

**Parent Container** [OsHooks](#page-266-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-269-1"></span>**[ECUC\_Os\_00040] Definition of EcucBooleanParamDef OsStartupHook** d

<span id="page-269-0"></span>true: Hook is called false: Hook is not called

**Link time** –

**Post-build time** –

OsHooks:

<span id="page-269-2"></span>For parameter table [\[ECUC\\_Os\\_00402\]](#page-254-1) [OsMemoryMappingCodeLocationRef,](#page-254-0) see

EcucParamConfContainerDef OsStartupHook:

EcucBooleanParamDef

OsShutdownHook: EcucBooleanParamDef

OsPreTaskHook: EcucBooleanParamDef

OsPostTaskHook: EcucBooleanParamDef

OsProtectionHook: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

OsErrorHook: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

**Figure 10.7: OsHooks configuration overview**

270 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+ sectionType: MemorySectionType [0..1]

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

ARElement AtpBlueprint AtpBlueprintable

**Pre-compile time** X All Variants

**Parameter Name** OsStartupHook **Parent Container** [OsHooks](#page-266-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

definition below container [OsApplication.](#page-249-1)

+subContainer

**Value Configuration Class**

OsOS: EcucParamConfContainerDef

c

**Description** Startup hook as defined by ISO 17356

<span id="page-270-0"></span>**10.2.17 OsIsr**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

<span id="page-270-2"></span>**Container Name** OsIsr **Parent Container** [Os](#page-238-1)

**Parameter Name** OsIsrCategory

**Type** EcucEnumerationParamDef

**Parent Container** [OsIsr](#page-270-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**[ECUC\_Os\_00041] Definition of EcucParamConfContainerDef OsIsr** d

**Description** The OsIsr container represents an ISO 17356 interrupt service routine.

[OsIsrCategory](#page-270-1) 1 [\[ECUC\\_Os\\_00042\]](#page-270-3) [OsIsrPeriod](#page-271-0) 0..1 [\[ECUC\\_Os\\_00403\]](#page-271-1) [OsIsrResourceRef](#page-271-2) 0..\* [\[ECUC\\_Os\\_00043\]](#page-271-3) [OsMemoryMappingCodeLocationRef](#page-271-4) 0..1 [\[ECUC\\_Os\\_00402\]](#page-254-1)

[OsIsrTimingProtection](#page-274-2) 0..1 This container contains all parameters which are related to

<span id="page-270-3"></span>**[ECUC\_Os\_00042] Definition of EcucEnumerationParamDef OsIsrCategory** d

timing protection

CATEGORY\_2 Interrupt is of category 2

**Pre-compile time** X All Variants

If the container exists, the timing protection is used for this interrupt. If the container does not exist, the interrupt is not

<span id="page-270-1"></span>supervised regarding timing violations.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** This attribute specifies the category of this ISR.

**Range** CATEGORY\_1 Interrupt is of category 1

**Link time** –

**Post-build time** –

271 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-271-1"></span>**[ECUC\_Os\_00403] Definition of EcucFloatParamDef OsIsrPeriod** d

<span id="page-271-0"></span>triggered interrupt.

a unknown period value.

**Description** This parameter specifies the period in seconds of this ISR in case of a cyclically

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-271-2"></span>**Post-build time** –

<span id="page-271-3"></span>**[ECUC\_Os\_00043] Definition of EcucReferenceDef OsIsrResourceRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-271-4"></span>For parameter table [\[ECUC\\_Os\\_00402\]](#page-254-1) [OsMemoryMappingCodeLocationRef,](#page-254-0) see

272 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** This reference defines the resources accessed by this ISR.

If this parameter is not given the interrupt can be activated sporadicly or cyclically with

This value is information, e.g. for time base calculations in the RTE in case Timing Events are mapped onto this OsIsr. Be aware, that this parameter is not supposed to be relevant for the OS! It's the responsibility of the integrator to ensure the activation of the ISR according the configured period. This information is given as part of the OS configuration to support configuration work flows using a fixed set of OsIsrs.

**Parameter Name** OsIsrPeriod **Parent Container** [OsIsr](#page-270-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIsrResourceRef

**Type** Reference to [OsResource](#page-284-0)

**Parent Container** [OsIsr](#page-270-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

definition below container [OsApplication.](#page-249-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucFloatParamDef **Range** [-INF .. INF]

OsIsr: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsIsrCategory: EcucEnumerationParamDef

OsIsrResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter

+subContainer

+reference +destination

OsIsrTimingProtection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

+parameter

+parameter

+parameter

+subContainer

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

**Figure 10.8: OsIsr configuration overview**

**[ECUC\_Os\_00388] Definition of EcucParamConfContainerDef OsIsrResource**

273 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

lowerMultiplicity = 0 upperMultiplicity = 1

+ option: Identifier [0..\*]

<span id="page-272-0"></span>**10.2.18 OsIsrResourceLock**

**Lock** d

+reference

+parameter

+ sectionType: MemorySectionType [0..1]

OsIsrPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+literal

+literal

CATEGORY\_2: EcucEnumerationLiteralDef

CATEGORY\_1: EcucEnumerationLiteralDef

> OsIsrResourceLock: EcucParamConfContainerDef

+destination

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

OsIsrAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

+parameter

ARElement AtpBlueprint AtpBlueprintable

OsIsrExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsIsrTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

AUTOSAR CP R24-11

OsIsrResourceLockResourceRef: EcucReferenceDef

OsIsrResourceLockBudget: EcucFloatParamDef min = 0 max = INF

OsIsrOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

<span id="page-273-4"></span>**Container Name** OsIsrResourceLock **Parent Container** [OsIsrTimingProtection](#page-274-2)

**Parameter Name** OsIsrResourceLockBudget **Parent Container** [OsIsrResourceLock](#page-273-4)

**Type** EcucFloatParamDef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIsrResourceLockResourceRef

**Description** Reference to the resource the locking time is depending on

**Parent Container** [OsIsrResourceLock](#page-273-4)

**Type** Reference to [OsResource](#page-284-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

c

d

c

**Ref** d

**Description** This container contains a list of times the interrupt uses resources.

[OsIsrResourceLockBudget](#page-273-0) 1 [\[ECUC\\_Os\\_00389\]](#page-273-1) [OsIsrResourceLockResourceRef](#page-273-2) 1 [\[ECUC\\_Os\\_00390\]](#page-273-3)

<span id="page-273-1"></span>**[ECUC\_Os\_00389] Definition of EcucFloatParamDef OsIsrResourceLockBudget**

**Description** This parameter contains the maximum time the interrupt is allowed to hold the given

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-273-3"></span>**[ECUC\_Os\_00390] Definition of EcucReferenceDef OsIsrResourceLockResource**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-273-2"></span>5

274 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-273-0"></span>resource (in seconds).

**Parameter Name Multiplicity ECUC ID**

4

dependency: Required for scalability class 2 and 4

**[ECUC\_Os\_00326] Definition of EcucParamConfContainerDef OsIsrTimingPro-**

<span id="page-274-2"></span>If the container exists, the timing protection is used for this interrupt. If the container

does not exist, the interrupt is not supervised regarding timing violations.

**Description** This container contains all parameters which are related to timing protection

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsIsrAllInterruptLockBudget **Parent Container** [OsIsrTimingProtection](#page-274-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false

[OsIsrAllInterruptLockBudget](#page-274-1) 0..1 [\[ECUC\\_Os\\_00229\]](#page-274-3) [OsIsrExecutionBudget](#page-275-0) 0..1 [\[ECUC\\_Os\\_00222\]](#page-275-2) [OsIsrOsInterruptLockBudget](#page-275-1) 0..1 [\[ECUC\\_Os\\_00387\]](#page-275-3) [OsIsrTimeFrame](#page-276-1) 0..1 [\[ECUC\\_Os\\_00223\]](#page-276-3)

[OsIsrResourceLock](#page-273-4) 0..\* This container contains a list of times the interrupt uses

<span id="page-274-1"></span>resources.

<span id="page-274-3"></span>**[ECUC\_Os\_00229] Definition of EcucFloatParamDef OsIsrAllInterruptLockBud-**

**Description** This parameter contains the maximum time for which the ISR is allowed to lock all

5

275 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in seconds).

**Scope / Dependency** scope: ECU

<span id="page-274-0"></span>**10.2.19 OsIsrTimingProtection**

**Parent Container** [OsIsr](#page-270-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**get** d

**Container Name** OsIsrTimingProtection

c

**tection** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-275-2"></span>**[ECUC\_Os\_00222] Definition of EcucFloatParamDef OsIsrExecutionBudget** d

**Description** The parameter contains the maximum allowed execution time of the interrupt (in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-275-3"></span>**[ECUC\_Os\_00387] Definition of EcucFloatParamDef OsIsrOsInterruptLockBud-**

**Description** This parameter contains the maximum time for which the ISR is allowed to lock all

<span id="page-275-1"></span>5

276 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIsrExecutionBudget **Parent Container** [OsIsrTimingProtection](#page-274-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** –

**Parameter Name** OsIsrOsInterruptLockBudget **Parent Container** [OsIsrTimingProtection](#page-274-2)

**Type** EcucFloatParamDef

<span id="page-275-0"></span>seconds).

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**get** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-276-3"></span>**[ECUC\_Os\_00223] Definition of EcucFloatParamDef OsIsrTimeFrame** d

<span id="page-276-1"></span>(in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

**Description** This parameter contains the minimum inter-arrival time between successive interrupts

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-276-2"></span>dependency: Required for scalability class 2 and 4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-276-4"></span>**[ECUC\_Os\_00044] Definition of EcucParamConfContainerDef OsOS** d

**Description** OS is the object used to define ISO 17356-3 properties for an ISO 17356 application. Per CPU exactly one OS object has to be defined.

277 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIsrTimeFrame **Parent Container** [OsIsrTimingProtection](#page-274-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-276-0"></span>**10.2.20 OsOS**

**Configuration Parameters**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** OsOS **Parent Container** [Os](#page-238-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Included Parameters**

**Included Containers**

c

c

**Call** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsLockTrustedFunctionCall

**Type** EcucBooleanParamDef

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsNumberOfCores

**Type** EcucIntegerParamDef

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Range** 1 .. 65535

**Value Configuration Class**

[OsLockTrustedFunctionCall](#page-277-0) 1 [\[ECUC\\_Os\\_00410\]](#page-277-2) [OsNumberOfCores](#page-277-1) 0..1 [\[ECUC\\_Os\\_01019\]](#page-277-3) [OsScalabilityClass](#page-278-0) 0..1 [\[ECUC\\_Os\\_00259\]](#page-278-1) [OsStackMonitoring](#page-278-2) 1 [\[ECUC\\_Os\\_00307\]](#page-278-3) [OsStatus](#page-279-0) 1 [\[ECUC\\_Os\\_00046\]](#page-279-1) [OsUseArti](#page-279-2) 1 [\[ECUC\\_Os\\_00406\]](#page-279-3) [OsUseGetServiceId](#page-279-4) 1 [\[ECUC\\_Os\\_00047\]](#page-279-5) [OsUseParameterAccess](#page-280-1) 1 [\[ECUC\\_Os\\_00048\]](#page-280-2) [OsUseResScheduler](#page-280-0) 1 [\[ECUC\\_Os\\_00049\]](#page-280-3)

[OsHooks](#page-266-1) 1 Container to structure all hooks belonging to the OS

<span id="page-277-2"></span>**[ECUC\_Os\_00410] Definition of EcucBooleanParamDef OsLockTrustedFunction**

**Description** The OsLockTrustedFunctionCall attribute defines whether the OS locks preemption while a trusted function call is ongoing.

**Link time** –

**Post-build time** –

<span id="page-277-3"></span>**[ECUC\_Os\_01019] Definition of EcucIntegerParamDef OsNumberOfCores** d

**Description** Maximum number of cores that are controlled by the OS.

<span id="page-277-0"></span>**Pre-compile time** X All Variants

<span id="page-277-1"></span>The OS uses the value internally. It depends on the ECU HW.

5

278 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-278-1"></span>**[ECUC\_Os\_00259] Definition of EcucEnumerationParamDef OsScalabilityClass**

<span id="page-278-0"></span>customize the operating system to the needs of the user and to take full advantage of the processor features the operating system can be scaled according to the scalability

If the scalability class is omitted this translates to the OIL AUTO mechanism.

**Description** A scalability class for each System Object "OS" has to be selected. In order to

SC1 – SC2 – SC3 –

SC4 –

**Link time** –

**Post-build time** –

<span id="page-278-3"></span>**[ECUC\_Os\_00307] Definition of EcucBooleanParamDef OsStackMonitoring** d

**Pre-compile time** X All Variants

<span id="page-278-2"></span>true: Stacks are monitored false: Stacks are not monitored

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsScalabilityClass

**Type** EcucEnumerationParamDef

classes.

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsStackMonitoring

**Type** EcucBooleanParamDef

**Description** Select stack monitoring of Tasks/Category 2 ISRs

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

279 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

**Range**

c

4

**Post-build time** –

<span id="page-279-1"></span>**[ECUC\_Os\_00046] Definition of EcucEnumerationParamDef OsStatus** d

**Description** The Status attribute specifies whether a system with standard or extended status has

STANDARD –

**Link time** –

**Post-build time** –

**Description** The OsUseArti attribute defines whether the OS uses and calls ARTI hooks. This

**Link time** –

**Post-build time** –

<span id="page-279-5"></span>**[ECUC\_Os\_00047] Definition of EcucBooleanParamDef OsUseGetServiceId** d

<span id="page-279-4"></span>5

280 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-279-2"></span>includes also the generation of related ARTI artifacts by the generator.

**Pre-compile time** X All Variants

<span id="page-279-3"></span>**[ECUC\_Os\_00406] Definition of EcucBooleanParamDef OsUseArti** d

<span id="page-279-0"></span>to be used. Automatic assignment is not supported for this attribute.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: ECU

**Parameter Name** OsStatus **Parent Container** [OsOS](#page-276-2)

**Type** EcucEnumerationParamDef

**Range** EXTENDED –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsUseArti **Parent Container** [OsOS](#page-276-2)

**Scope / Dependency** scope: local

**Parameter Name** OsUseGetServiceId

**Description** As defined by ISO 17356

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 1

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

c

c

c

4

<span id="page-280-2"></span>**[ECUC\_Os\_00048] Definition of EcucBooleanParamDef OsUseParameterAccess**

<span id="page-280-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-280-3"></span>**[ECUC\_Os\_00049] Definition of EcucBooleanParamDef OsUseResScheduler** d

**Description** The OsUseResScheduler attribute defines whether the resource RES\_SCHEDULER is

**Link time** –

**Post-build time** –

281 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

<span id="page-280-0"></span>used within the application.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** OsUseParameterAccess

**Description** As defined by ISO 17356

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsUseResScheduler

**Type** EcucBooleanParamDef

**Parent Container** [OsOS](#page-276-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

d

c

c

STANDARD: EcucEnumerationLiteralDef

EXTENDED: EcucEnumerationLiteralDef

SC1: EcucEnumerationLiteralDef

SC2: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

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

<span id="page-281-0"></span>**10.2.21 OsPeripheralArea**

d

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucParamConfContainerDef OsStatus:

+parameter

+parameter

EcucEnumerationParamDef

OsScalabilityClass: EcucEnumerationParamDef lowerMultiplicity = 0

OsStackMonitoring: EcucBooleanParamDef

OsUseGetServiceId: EcucBooleanParamDef

OsHooks: EcucParamConfContainerDef

OsNumberOfCores: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

OsLockTrustedFunctionCall: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.9: OsOs configuration overview**

**[ECUC\_Os\_00397] Definition of EcucParamConfContainerDef OsPeripheralArea**

282 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+parameter

+parameter

+subContainer

+parameter

+parameter

**Container Name** OsPeripheralArea

**Description** Container to structure the configuration parameters of one peripheral area. The

**Link time** –

**Post-build time** –

<span id="page-282-2"></span>**[ECUC\_Os\_00400] Definition of EcucIntegerParamDef OsPeripheralAreaEndAd-**

<span id="page-282-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-282-4"></span>**[ECUC\_Os\_00398] Definition of EcucIntegerParamDef OsPeripheralAreaId** d

<span id="page-282-3"></span>5

283 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** OsPeripheralAreaEndAddress

**Description** Last valid address of a peripheral area.

**Parent Container** [OsPeripheralArea](#page-282-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** OsPeripheralAreaId **Parent Container** [OsPeripheralArea](#page-282-1) **Description** Id of peripheral area.

**Value Configuration Class**

[OsPeripheralAreaEndAddress](#page-282-0) 1 [\[ECUC\\_Os\\_00400\]](#page-282-2) [OsPeripheralAreaId](#page-282-3) 1 [\[ECUC\\_Os\\_00398\]](#page-282-4) [OsPeripheralAreaStartAddress](#page-283-1) 1 [\[ECUC\\_Os\\_00399\]](#page-283-3) [OsPeripheralAreaAccessingApplication](#page-283-2) 0..\* [\[ECUC\\_Os\\_00401\]](#page-283-4)

<span id="page-282-1"></span>container short name can be used to access this area.

**Pre-compile time** X All Variants

**Parent Container** [Os](#page-238-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**dress** d

<span id="page-283-1"></span>4

<span id="page-283-3"></span>**[ECUC\_Os\_00399] Definition of EcucIntegerParamDef OsPeripheralAreaStartAd-**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-283-2"></span>**Post-build time** –

<span id="page-283-4"></span>**[ECUC\_Os\_00401] Definition of EcucReferenceDef OsPeripheralAreaAccessing**

**[ECUC\_Os\_00252] Definition of EcucParamConfContainerDef OsResource** d

284 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Range** 0 .. 18446744073709551615

**Parameter Name** OsPeripheralAreaStartAddress

**Description** First valid address of a peripheral area.

**Parameter Name** OsPeripheralAreaAccessingApplication

**Description** Reference to application which have access to this object.

**Parent Container** [OsPeripheralArea](#page-282-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Parent Container** [OsPeripheralArea](#page-282-1)

**Type** Reference to [OsApplication](#page-249-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: local

<span id="page-283-0"></span>**10.2.22 OsResource**

**Value Configuration Class**

**Application** d

c

c

c

**dress** d

**Container Name** OsResource

**Parameter Name** OsResourceProperty

**Type** EcucEnumerationParamDef

**Parameter Name** OsResourceAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Description** This specifies the type of the resource.

**Parent Container** [OsResource](#page-284-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsResource](#page-284-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Value Configuration Class**

**Description** An OsResource object is used to co-ordinate the concurrent access by tasks and ISRs

<span id="page-284-2"></span>**[ECUC\_Os\_00050] Definition of EcucEnumerationParamDef OsResourceProp-**

<span id="page-284-1"></span>INTERNAL The resource is an internal resource. LINKED The resource is a linked resource (a second

STANDARD The resource is a standard resource.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Reference to applications which have an access to this object.

<span id="page-284-4"></span>**[ECUC\_Os\_00051] Definition of EcucReferenceDef OsResourceAccessingAppli-**

<span id="page-284-3"></span>5

285 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

name for a existing resource).

hardware area.

**Parameter Name Multiplicity ECUC ID**

[OsResourceProperty](#page-284-1) 1 [\[ECUC\\_Os\\_00050\]](#page-284-2) [OsResourceAccessingApplication](#page-284-3) 0..\* [\[ECUC\\_Os\\_00051\]](#page-284-4) [OsResourceLinkedResourceRef](#page-285-0) 0..1 [\[ECUC\\_Os\\_00052\]](#page-285-1)

<span id="page-284-0"></span>to a shared resource, e.g. the scheduler, any program sequence, memory or any

**Parent Container** [Os](#page-238-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**erty** d

**Range**

c

**cation** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-285-1"></span>**[ECUC\_Os\_00052] Definition of EcucReferenceDef OsResourceLinkedResource**

<span id="page-285-0"></span>ResourceProperty is not LINKED the value is ignored.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The link to the resource. Must be valid if OsResourceProperty is LINKED. If Os

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

OsResourceProperty: EcucEnumerationParamDef

OsResourceAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 10.10: OsResource configuration overview**

286 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

OsResourceLinkedResourceRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

> STANDARD: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LINKED: EcucEnumerationLiteralDef

INTERNAL: EcucEnumerationLiteralDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [OsResource](#page-284-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+parameter

+reference

+reference

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsResourceLinkedResourceRef

**Type** Reference to [OsResource](#page-284-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**[ECUC\_Os\_00141] Definition of EcucParamConfContainerDef OsScheduleTable**

[OsScheduleTableAutostart](#page-290-1) 0..1 This container specifies if and how the schedule table is started

[OsScheduleTableExpiryPoint](#page-293-1) 1..\* The point on a Schedule Table at which the OS activates tasks

[OsScheduleTableSync](#page-296-2) 0..1 This container specifies the synchronization parameters of the

<span id="page-286-3"></span>**[ECUC\_Os\_00053] Definition of EcucIntegerParamDef OsScheduleTableDuration**

**Description** This parameter defines the modulus of the schedule table (in ticks).

**Link time** –

**Post-build time** –

287 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

tables during runtime.

and/or sets events

<span id="page-286-1"></span>schedule table.

**Pre-compile time** X All Variants

<span id="page-286-2"></span>encapsulation of a statically defined set of alarms that cannot be modified at runtime.

on startup of the Operating System. The options to start a schedule table correspond to the API calls to start schedule

**Description** An OsScheduleTable addresses the synchronization issue by providing an

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsScheduleTableDuration **Parent Container** [OsScheduleTable](#page-286-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[OsScheduleTableDuration](#page-286-1) 1 [\[ECUC\\_Os\\_00053\]](#page-286-3) [OsScheduleTableRepeating](#page-287-0) 1 [\[ECUC\\_Os\\_00144\]](#page-287-1) [OsScheduleTableCounterRef](#page-287-2) 1 [\[ECUC\\_Os\\_00145\]](#page-287-3) [OsSchTblAccessingApplication](#page-287-4) 0..\* [\[ECUC\\_Os\\_00054\]](#page-287-5)

<span id="page-286-0"></span>**10.2.23 OsScheduleTable**

**Parent Container** [Os](#page-238-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** OsScheduleTable

d

c

d

c

<span id="page-287-1"></span>**[ECUC\_Os\_00144] Definition of EcucBooleanParamDef OsScheduleTableRe-**

**Description** true: first expiry point on the schedule table shall be processed at final expiry point delay ticks after the final expiry point is processed.

**Link time** –

**Post-build time** –

<span id="page-287-3"></span>**[ECUC\_Os\_00145] Definition of EcucReferenceDef OsScheduleTableCounterRef**

**Description** This parameter contains a reference to the counter which drives the schedule table.

**Link time** –

**Post-build time** –

**Description** Reference to applications which have an access to this object.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-287-4"></span>5

288 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-287-5"></span>**[ECUC\_Os\_00054] Definition of EcucReferenceDef OsSchTblAccessingApplica-**

<span id="page-287-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-287-0"></span>false: the schedule table processing stops when the final expiry point is processed.

**peating** d

c

d

c

**tion** d

**Parameter Name** OsScheduleTableRepeating

**Parent Container** [OsScheduleTable](#page-286-2)

**Type** EcucBooleanParamDef

**Parameter Name** OsScheduleTableCounterRef

**Type** Reference to [OsCounter](#page-260-3)

**Parameter Name** OsSchTblAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Parent Container** [OsScheduleTable](#page-286-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parent Container** [OsScheduleTable](#page-286-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 (from OS)

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from OS)

OsScheduleTableSetEventRef: EcucReferenceDef

OsScheduleTableMaxLengthen: EcucIntegerParamDef

> OsScheduleTableSetEventTaskRef: EcucReferenceDef

+reference

OsScheduleTableMaxShorten: EcucIntegerParamDef

min = 0

+destination

min = 0

+destination

+parameter

+parameter

+reference

+destination

4

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

OsScheduleTableRepeating: EcucBooleanParamDef

OsScheduleTableCounterRef: EcucReferenceDef

OsScheduleTableEventSetting: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblAdjustableExpPoint: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

OsScheduleTableActivateTaskRef: EcucReferenceDef

upperMultiplicity = \* lowerMultiplicity = 0

OsTask: EcucParamConfContainerDef

(from OS)

**Figure 10.11: OsScheduleTable configuration overview (part 1)**

289 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

OsScheduleTableTaskActivation: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsScheduleTblExpPointOffset: EcucIntegerParamDef

min = 0

+reference

+destination

+subContainer

+subContainer

+reference

+parameter

+subContainer

+parameter

**Value Configuration Class**

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

(from OS)

OsScheduleTableExpiryPoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

c

**Scope / Dependency** scope: local

OsScheduleTableAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from OS)

+destination

OsScheduleTableStartValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ABSOLUTE: EcucEnumerationLiteralDef

RELATIVE: EcucEnumerationLiteralDef

SYNCHRON: EcucEnumerationLiteralDef

NONE: EcucEnumerationLiteralDef

+parameter

+parameter

+literal

+literal

+literal

+reference

+literal

+destination

+literal

+literal

OsScheduleTblExplicitPrecision: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0

EXPLICIT: EcucEnumerationLiteralDef

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0 (from OS)

IMPLICIT: EcucEnumerationLiteralDef

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> OsScheduleTableSync: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsScheduleTableAutostartType: EcucEnumerationParamDef

+parameter

+subContainer

OsScheduleTblSyncStrategy: EcucEnumerationParamDef defaultValue = NONE

+parameter

OsSchTblAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

> OsScheduleTableDuration: EcucIntegerParamDef

**Figure 10.12: OsScheduleTable configuration overview (part 2)**

290 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+parameter

+reference

+subContainer

OsScheduleTableAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

(from OS)

<span id="page-290-0"></span>**10.2.24 OsScheduleTableAutostart**

**Container Name** OsScheduleTableAutostart

**Parameter Name** OsScheduleTableAutostartType **Parent Container** [OsScheduleTableAutostart](#page-290-1)

**Type** EcucEnumerationParamDef

**Parent Container** [OsScheduleTable](#page-286-2)

**Autostart** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AutostartType** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Range**

c

**[ECUC\_Os\_00335] Definition of EcucParamConfContainerDef OsScheduleTable**

**Description** This container specifies if and how the schedule table is started on startup of the

<span id="page-290-3"></span>**[ECUC\_Os\_00056] Definition of EcucEnumerationParamDef OsScheduleTable**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

291 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

start schedule tables during runtime.

**Parameter Name Multiplicity ECUC ID**

**Description** This specifies the type of the autostart for the schedule table.

[OsScheduleTableAutostartType](#page-290-2) 1 [\[ECUC\\_Os\\_00056\]](#page-290-3) [OsScheduleTableStartValue](#page-291-0) 0..1 [\[ECUC\\_Os\\_00057\]](#page-291-1) [OsScheduleTableAppModeRef](#page-291-2) 1..\* [\[ECUC\\_Os\\_00058\]](#page-291-3)

<span id="page-290-1"></span>Operating System. The options to start a schedule table correspond to the API calls to

ABSOLUTE The schedule table is started during startup with

RELATIVE The schedule table is started during startup with

SYNCHRON The schedule table is started during startup with

<span id="page-290-2"></span>the StartScheduleTableAbs() service.

the StartScheduleTableRel() service.

the StartScheduleTableSynchron() service.

<span id="page-291-1"></span>**[ECUC\_Os\_00057] Definition of EcucIntegerParamDef OsScheduleTableStart**

**Description** Absolute autostart tick value when the schedule table starts. Only used if the Os ScheduleTableAutostartType is ABSOLUTE.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TableAutostartType is RELATIVE.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-291-3"></span>**[ECUC\_Os\_00058] Definition of EcucReferenceDef OsScheduleTableAppMode**

**Description** Reference in which application modes the schedule table should be started during

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

292 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-291-0"></span>Relative offset in ticks when the schedule table starts. Only used if the OsSchedule

**Value** d

**Parameter Name** OsScheduleTableStartValue **Parent Container** [OsScheduleTableAutostart](#page-290-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsScheduleTableAppModeRef **Parent Container** [OsScheduleTableAutostart](#page-290-1)

**Type** Reference to [OsAppMode](#page-260-2)

<span id="page-291-2"></span>startup

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

<span id="page-292-0"></span>**10.2.25 OsScheduleTableEventSetting**

<span id="page-292-5"></span>**Container Name** OsScheduleTableEventSetting **Parent Container** [OsScheduleTableExpiryPoint](#page-293-1)

**Parameter Name** OsScheduleTableSetEventRef **Parent Container** [OsScheduleTableEventSetting](#page-292-5)

**Parameter Name** OsScheduleTableSetEventTaskRef **Parent Container** [OsScheduleTableEventSetting](#page-292-5)

**Value Configuration Class Pre-compile time** X All Variants

**Type** Reference to [OsTask](#page-300-1)

**Type** Reference to [OsEvent](#page-264-1)

**Description** Reference to event that will be set by action

**Description** Event that is triggered by that schedule table.

**Parameter Name Multiplicity ECUC ID**

[OsScheduleTableSetEventRef](#page-292-1) 1 [\[ECUC\\_Os\\_00060\]](#page-292-2) [OsScheduleTableSetEventTaskRef](#page-292-3) 1 [\[ECUC\\_Os\\_00061\]](#page-292-4)

**EventSetting** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Description** – **Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**TaskRef** d

**Ref** d

**[ECUC\_Os\_00059] Definition of EcucParamConfContainerDef OsScheduleTable**

<span id="page-292-2"></span>**[ECUC\_Os\_00060] Definition of EcucReferenceDef OsScheduleTableSetEvent**

<span id="page-292-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-292-4"></span>**[ECUC\_Os\_00061] Definition of EcucReferenceDef OsScheduleTableSetEvent**

<span id="page-292-3"></span>5

293 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-293-1"></span>4

**[ECUC\_Os\_00143] Definition of EcucParamConfContainerDef OsScheduleTable**

**Description** The point on a Schedule Table at which the OS activates tasks and/or sets events

<span id="page-293-3"></span>**[ECUC\_Os\_00062] Definition of EcucIntegerParamDef OsScheduleTblExpPoint**

**Pre-compile time** X All Variants

**Description** The offset from zero (in ticks) at which the expiry point is to be processed.

**Link time** –

**Post-build time** –

<span id="page-293-2"></span>5

294 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[OsScheduleTblAdjustableExpPoint](#page-295-3) 0..1 Adjustable expiry point

**Parameter Name** OsScheduleTblExpPointOffset **Parent Container** [OsScheduleTableExpiryPoint](#page-293-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

[OsScheduleTblExpPointOffset](#page-293-2) 1 [\[ECUC\\_Os\\_00062\]](#page-293-3)

[OsScheduleTableEventSetting](#page-292-5) 0..\* Event that is triggered by that schedule table. [OsScheduleTableTaskActivation](#page-294-1) 0..\* Task that is triggered by that schedule table.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

<span id="page-293-0"></span>**10.2.26 OsScheduleTableExpiryPoint**

**Container Name** OsScheduleTableExpiryPoint

**Parent Container** [OsScheduleTable](#page-286-2)

c

**ExpiryPoint** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Offset** d

<span id="page-294-1"></span>4

**[ECUC\_Os\_00066] Definition of EcucParamConfContainerDef OsScheduleTable**

<span id="page-294-3"></span>**[ECUC\_Os\_00067] Definition of EcucReferenceDef OsScheduleTableActivate**

<span id="page-294-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

295 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Scope / Dependency**

**TaskActivation** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

**TaskRef** d

<span id="page-294-0"></span>**10.2.27 OsScheduleTableTaskActivation**

**Container Name** OsScheduleTableTaskActivation **Parent Container** [OsScheduleTableExpiryPoint](#page-293-1)

**Parameter Name** OsScheduleTableActivateTaskRef **Parent Container** [OsScheduleTableTaskActivation](#page-294-1)

**Type** Reference to [OsTask](#page-300-1)

**Description** Reference to task that will be activated by action

**Description** Task that is triggered by that schedule table.

**Parameter Name Multiplicity ECUC ID**

[OsScheduleTableActivateTaskRef](#page-294-2) 1 [\[ECUC\\_Os\\_00067\]](#page-294-3)

c

<span id="page-295-0"></span>**10.2.28 OsScheduleTblAdjustableExpPoint**

<span id="page-295-3"></span>**Container Name** OsScheduleTblAdjustableExpPoint **Parent Container** [OsScheduleTableExpiryPoint](#page-293-1) **Description** Adjustable expiry point

**Parameter Name** OsScheduleTableMaxLengthen **Parent Container** [OsScheduleTblAdjustableExpPoint](#page-295-3)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name Multiplicity ECUC ID**

[OsScheduleTableMaxLengthen](#page-295-2) 1 [\[ECUC\\_Os\\_00069\]](#page-295-4) [OsScheduleTableMaxShorten](#page-295-1) 1 [\[ECUC\\_Os\\_00070\]](#page-295-5)

**AdjustableExpPoint** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** OsScheduleTableMaxShorten **Parent Container** [OsScheduleTblAdjustableExpPoint](#page-295-3)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Lengthen** d

c

c

**Shorten** d

**[ECUC\_Os\_00068] Definition of EcucParamConfContainerDef OsScheduleTbl**

<span id="page-295-4"></span>**[ECUC\_Os\_00069] Definition of EcucIntegerParamDef OsScheduleTableMax**

**Description** The maximum positive adjustment that can be made to the expiry point offset (in ticks).

**Link time** –

**Post-build time** –

<span id="page-295-5"></span>**[ECUC\_Os\_00070] Definition of EcucIntegerParamDef OsScheduleTableMax**

**Description** The maximum negative adjustment that can be made to the expiry point offset (in ticks).

<span id="page-295-1"></span>5

296 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-295-2"></span>**Pre-compile time** X All Variants

4

**[ECUC\_Os\_00063] Definition of EcucParamConfContainerDef OsScheduleTable**

<span id="page-296-3"></span>**[ECUC\_Os\_00064] Definition of EcucIntegerParamDef OsScheduleTblExplicit**

**Description** This container specifies the synchronization parameters of the schedule table.

**Parameter Name Multiplicity ECUC ID**

[OsScheduleTblExplicitPrecision](#page-296-1) 0..1 [\[ECUC\\_Os\\_00064\]](#page-296-3) [OsScheduleTblSyncStrategy](#page-297-1) 1 [\[ECUC\\_Os\\_00065\]](#page-297-3)

**Description** This configuration is only valid if the explicit synchronization is used.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-296-1"></span>5

297 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Link time** –

<span id="page-296-2"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Range** 0 .. 18446744073709551615

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-296-0"></span>**10.2.29 OsScheduleTableSync**

**Container Name** OsScheduleTableSync **Parent Container** [OsScheduleTable](#page-286-2)

**Parameter Name** OsScheduleTblExplicitPrecision

**Parent Container** [OsScheduleTableSync](#page-296-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Precision** d

c

**Sync** d

c

<span id="page-297-1"></span>but processing needs to be synchronized with a different counter which is not an OS counter

counter with which synchronisation is required.

4

<span id="page-297-3"></span>**[ECUC\_Os\_00065] Definition of EcucEnumerationParamDef OsScheduleTblSync**

**Description** AUTOSAR OS provides support for synchronization in two ways: explicit and implicit.

EXPLICIT The schedule table is driven by an OS counter

object. IMPLICIT The counter driving the schedule table is the

<span id="page-297-4"></span>NONE No support for synchronisation.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-297-2"></span>**Post-build time** –

**[ECUC\_Os\_00258] Definition of EcucParamConfContainerDef OsSpinlock** d

**Description** An OsSpinlock object is used to co-ordinate concurrent access by TASKs/ISR2s on different cores to a shared resource.

298 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**Strategy** d

**Range**

c

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** [NONE](#page-297-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** OsSpinlock

**Parent Container** [Os](#page-238-1)

**Value Configuration Class**

<span id="page-297-0"></span>**10.2.30 OsSpinlock**

**Configuration Parameters**

**Parameter Name** OsScheduleTblSyncStrategy **Parent Container** [OsScheduleTableSync](#page-296-2)

**Type** EcucEnumerationParamDef

**Included Parameters**

**No Included Containers**

**Parameter Name** OsSpinlockLockMethod

**Type** EcucEnumerationParamDef

**Default value** [LOCK\\_NOTHING](#page-298-4)

**Scope / Dependency** scope: local

**Parent Container** [OsSpinlock](#page-297-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** OsSpinlockAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [OsSpinlock](#page-297-2)

**Multiplicity** 1

c

**Method** d

**Range**

c

**cation** d

**Parameter Name Multiplicity ECUC ID**

[OsSpinlockLockMethod](#page-298-0) 1 [\[ECUC\\_Os\\_01038\]](#page-298-1) [OsSpinlockAccessingApplication](#page-298-2) 1..\* [\[ECUC\\_Os\\_01021\]](#page-298-3) [OsSpinlockSuccessor](#page-299-0) 0..1 [\[ECUC\\_Os\\_01022\]](#page-299-1)

<span id="page-298-1"></span>**[ECUC\_Os\_01038] Definition of EcucEnumerationParamDef OsSpinlockLock**

**Description** Lock method which is used when a spinlock is taken. Note that it is possible that a user

LOCK\_ALL\_INTERRUPTS – LOCK\_CAT2\_INTERRUPTS – LOCK\_NOTHING –

**Link time** –

**Post-build time** –

<span id="page-298-3"></span>**[ECUC\_Os\_01021] Definition of EcucReferenceDef OsSpinlockAccessingAppli-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-298-2"></span>5

299 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-298-4"></span>LOCK\_WITH\_RES\_ SCHEDULER

**Description** Reference to OsApplications that have an access to this object.

<span id="page-298-0"></span>(e.g. a Task) might hold more than one spinlock. In this case the last lock taken is forced to use at least a lock methode which locks as strong as the current one.

–

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

<span id="page-299-1"></span>**[ECUC\_Os\_01022] Definition of EcucReferenceDef OsSpinlockSuccessor** d

**Description** Reference to OsApplications that have an access to this object.

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parent Container** [OsSpinlock](#page-297-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

OsSpinlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsSpinlockSuccessor

**Type** Reference to [OsSpinlock](#page-297-2)

**Pre-compile time** X All Variants

the order of the linked list. It is allowed to skip a spinlock. If no linked list is specified, spinlocks cannot be nested.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+reference

+reference

+parameter

+destination

OsSpinlockAccessingApplication: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* OsSpinlockSuccessor: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

OsSpinlockLockMethod: EcucEnumerationParamDef defaultValue = LOCK\_NOTHING

**Figure 10.13: OsSpinlock configuration overview**

300 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-299-0"></span>To check whether a spinlock can be occupied (in a nested way) without any danger of deadlock, a linked list of spinlocks can be defined. A spinlock can only be occupied in

> OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LOCK\_ALL\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_CAT2\_INTERRUPTS: EcucEnumerationLiteralDef

LOCK\_WITH\_RES\_SCHEDULER: EcucEnumerationLiteralDef

LOCK\_NOTHING: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

+literal

<span id="page-300-0"></span>**10.2.31 OsTask**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-300-1"></span>**Container Name** OsTask **Parent Container** [Os](#page-238-1)

**[ECUC\_Os\_00073] Definition of EcucParamConfContainerDef OsTask** d

**Description** This container represents an ISO 17356 task.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsTaskActivation

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [OsTask](#page-300-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name Multiplicity ECUC ID**

[OsTaskActivation](#page-300-2) 1 [\[ECUC\\_Os\\_00074\]](#page-300-3) [OsTaskPeriod](#page-301-0) 0..1 [\[ECUC\\_Os\\_00404\]](#page-301-1) [OsTaskPriority](#page-301-2) 1 [\[ECUC\\_Os\\_00075\]](#page-301-3) [OsTaskSchedule](#page-302-1) 1 [\[ECUC\\_Os\\_00076\]](#page-302-2) [OsMemoryMappingCodeLocationRef](#page-302-3) 0..1 [\[ECUC\\_Os\\_00402\]](#page-254-1) [OsTaskAccessingApplication](#page-302-0) 0..\* [\[ECUC\\_Os\\_00077\]](#page-302-4) [OsTaskEventRef](#page-303-0) 0..\* [\[ECUC\\_Os\\_00078\]](#page-303-1) [OsTaskResourceRef](#page-303-2) 0..\* [\[ECUC\\_Os\\_00079\]](#page-303-3)

[OsTaskAutostart](#page-305-1) 0..1 This container determines whether the task is activated during

[OsTaskTimingProtection](#page-307-2) 0..1 This container contains all parameters regarding timing

<span id="page-300-3"></span>**[ECUC\_Os\_00074] Definition of EcucIntegerParamDef OsTaskActivation** d

**Link time** –

**Post-build time** –

5

301 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** This attribute defines the maximum number of queued activation requests for the task.

application modes.

protection of the task.

task. Note that the value must be a natural number starting at 1.

**Pre-compile time** X All Variants

the system start-up procedure or not for some specific

modes in which the task is auto-started.

<span id="page-300-2"></span>A value equal to "1" means that at any time only a single activation is permitted for this

If the task shall be activated during the system start-up, this container is present and holds the references to the application

4

<span id="page-301-1"></span>**[ECUC\_Os\_00404] Definition of EcucFloatParamDef OsTaskPeriod** d

<span id="page-301-0"></span>activated task.

unknown period value.

**Description** This parameter specifies the period in seconds of this task in case of a cyclically

If this parameter is not given the task can be activated sporadicly or cyclically with a

This value is information, e.g. for time base calculations in the RTE in case Timing Events are mapped onto this OsTask.Be aware, that this parameter is not supposed to be relevant for the OS! This information is given as part of the OS configuration to

<span id="page-301-2"></span>understood as a relative value, i.e. the values show only the relative ordering of the

ISO 17356-3 defines the lowest priority as zero (0); larger values correspond to higher

support configuration work flows using a fixed set of OsTasks.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-301-3"></span>**[ECUC\_Os\_00075] Definition of EcucIntegerParamDef OsTaskPriority** d

**Description** The priority of a task is defined by the value of this attribute. This value has to be

**Link time** –

5

302 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Scope / Dependency** scope: local

**Parameter Name** OsTaskPeriod **Parent Container** [OsTask](#page-300-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsTaskPriority **Parent Container** [OsTask](#page-300-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

tasks.

priorities.

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Type** EcucFloatParamDef **Range** [-INF .. INF]

c

4

<span id="page-302-2"></span>**[ECUC\_Os\_00076] Definition of EcucEnumerationParamDef OsTaskSchedule** d

<span id="page-302-1"></span>If this attribute is set to NON, no internal resources may be assigned to this task.

NON Task is not preemptable.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-302-3"></span>For parameter table [\[ECUC\\_Os\\_00402\]](#page-254-1) [OsMemoryMappingCodeLocationRef,](#page-254-0) see

<span id="page-302-4"></span>**[ECUC\_Os\_00077] Definition of EcucReferenceDef OsTaskAccessingApplication**

<span id="page-302-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

303 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Reference to applications which have an access to this object.

**Description** The OsTaskSchedule attribute defines the preemptability of the task.

**Range** FULL Task is preemptable.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** OsTaskSchedule

**Type** EcucEnumerationParamDef

**Parent Container** [OsTask](#page-300-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

definition below container [OsApplication.](#page-249-1)

**Parent Container** [OsTask](#page-300-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** OsTaskAccessingApplication

**Type** Reference to [OsApplication](#page-249-1)

**Value Configuration Class**

c

c

d

c

<span id="page-303-1"></span>**[ECUC\_Os\_00078] Definition of EcucReferenceDef OsTaskEventRef** d

**Description** This reference defines the list of events the extended task may react on.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-303-2"></span>**Post-build time** –

<span id="page-303-3"></span>**[ECUC\_Os\_00079] Definition of EcucReferenceDef OsTaskResourceRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

304 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** This reference defines a list of resources accessed by this task.

<span id="page-303-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** OsTaskEventRef

**Type** Reference to [OsEvent](#page-264-1)

**Parent Container** [OsTask](#page-300-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsTaskResourceRef

**Type** Reference to [OsResource](#page-284-0)

**Parent Container** [OsTask](#page-300-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

OsTask: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

AUTOSAR CP R24-11

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

OsTaskResourceLockResourceRef: EcucReferenceDef

OsTaskResourceLockBudget: EcucFloatParamDef

OsTaskAllInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

min = 0 max = INF

+reference

+destination

+parameter

+destination

OsTaskTimeFrame: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskAppModeRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskResourceLock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> OsTaskExecutionBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

OsTaskOsInterruptLockBudget: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = INF

lowerMultiplicity = 0 upperMultiplicity = 1

OsApplication: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+parameter

+parameter

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD

+reference

OsTaskPriority: EcucIntegerParamDef

OsEvent: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

NON: EcucEnumerationLiteralDef FULL: EcucEnumerationLiteralDef

min = 0 max = 4294967295

+literal

+literal

+parameter

+destination

OsTaskAutostart: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

OsTaskResourceRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskTimingProtection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> OsTaskAccessingApplication: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

+reference +destination

+parameter

+reference

**Figure 10.14: OsTask configuration overview**

**[ECUC\_Os\_00080] Definition of EcucParamConfContainerDef OsTaskAutostart** d

305 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

+parameter

+subContainer

+destination

+reference

OsTaskPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-304-0"></span>**10.2.32 OsTaskAutostart**

OsTaskEventRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

OsTaskActivation: EcucIntegerParamDef

OsTaskSchedule: EcucEnumerationParamDef

> min = 1 max = 4294967295

+reference

+parameter

+parameter

+reference

+subContainer

+subContainer

**Container Name** OsTaskAutostart

**Parameter Name** OsTaskAppModeRef **Parent Container** [OsTaskAutostart](#page-305-1)

**Type** Reference to [OsAppMode](#page-260-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-305-0"></span>**10.2.33 OsTaskResourceLock**

**Container Name** OsTaskResourceLock **Parent Container** [OsTaskTimingProtection](#page-307-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Scope / Dependency**

c

**Lock** d

**Description** This container determines whether the task is activated during the system start-up procedure or not for some specific application modes.

**Parameter Name Multiplicity ECUC ID**

[OsTaskAppModeRef](#page-305-2) 1..\* [\[ECUC\\_Os\\_00081\]](#page-305-3)

<span id="page-305-3"></span>**[ECUC\_Os\_00081] Definition of EcucReferenceDef OsTaskAppModeRef** d

**Description** Reference to application modes in which that task is activated on startup of the OS

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Os\_00082] Definition of EcucParamConfContainerDef OsTaskResource**

**Description** This container contains the worst case time between getting and releasing a given

306 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-305-4"></span>resource (in seconds).

<span id="page-305-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-305-1"></span>If the task shall be activated during the system start-up, this container is present and holds the references to the application modes in which the task is auto-started.

**Parent Container** [OsTask](#page-300-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsTaskResourceLockResourceRef

**Description** Reference to the resource used by the task

**Parent Container** [OsTaskResourceLock](#page-305-4)

**Type** Reference to [OsResource](#page-284-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

c

**sourceRef** d

**get** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** OsTaskResourceLockBudget **Parent Container** [OsTaskResourceLock](#page-305-4)

**Type** EcucFloatParamDef

<span id="page-306-0"></span>seconds)

[OsTaskResourceLockBudget](#page-306-0) 1 [\[ECUC\\_Os\\_00083\]](#page-306-1) [OsTaskResourceLockResourceRef](#page-306-2) 1 [\[ECUC\\_Os\\_00084\]](#page-306-3)

<span id="page-306-1"></span>**[ECUC\_Os\_00083] Definition of EcucFloatParamDef OsTaskResourceLockBud-**

**Description** This parameter contains the maximum time the task is allowed to lock the resource (in

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-306-3"></span>**[ECUC\_Os\_00084] Definition of EcucReferenceDef OsTaskResourceLockRe-**

<span id="page-306-2"></span>**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

307 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Link time** –

**Post-build time** –

<span id="page-307-0"></span>**10.2.34 OsTaskTimingProtection**

**Parent Container** [OsTask](#page-300-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Budget** d

**Container Name** OsTaskTimingProtection

**tection** d

**[ECUC\_Os\_00325] Definition of EcucParamConfContainerDef OsTaskTimingPro-**

[OsTaskResourceLock](#page-305-4) 0..\* This container contains the worst case time between getting and

<span id="page-307-3"></span>**[ECUC\_Os\_00085] Definition of EcucFloatParamDef OsTaskAllInterruptLock**

**Description** This parameter contains the maximum time for which the task is allowed to lock all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

308 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-307-2"></span><span id="page-307-1"></span>releasing a given resource (in seconds).

interrupts (via SuspendAllInterrupts() or DisableAllInterrupts()) (in seconds).

**Description** This container contains all parameters regarding timing protection of the task.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** OsTaskAllInterruptLockBudget **Parent Container** [OsTaskTimingProtection](#page-307-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

[OsTaskAllInterruptLockBudget](#page-307-1) 0..1 [\[ECUC\\_Os\\_00085\]](#page-307-3) [OsTaskExecutionBudget](#page-308-0) 0..1 [\[ECUC\\_Os\\_00185\]](#page-308-2) [OsTaskOsInterruptLockBudget](#page-308-1) 0..1 [\[ECUC\\_Os\\_00086\]](#page-308-3) [OsTaskTimeFrame](#page-309-1) 0..1 [\[ECUC\\_Os\\_00391\]](#page-309-3)

<span id="page-308-2"></span>**[ECUC\_Os\_00185] Definition of EcucFloatParamDef OsTaskExecutionBudget** d

**Description** This parameter contains the maximum allowed execution time of the task (in seconds).

<span id="page-308-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

<span id="page-308-3"></span>**[ECUC\_Os\_00086] Definition of EcucFloatParamDef OsTaskOsInterruptLock**

**Description** This parameter contains the maximum time for which the task is allowed to lock all

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-308-1"></span>Category 2 interrupts (via SuspendOSInterrupts()) (in seconds).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required for scalability class 2 and 4

309 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** OsTaskExecutionBudget **Parent Container** [OsTaskTimingProtection](#page-307-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Budget** d

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Type** EcucFloatParamDef

**Parameter Name** OsTaskOsInterruptLockBudget **Parent Container** [OsTaskTimingProtection](#page-307-2)

<span id="page-309-3"></span>**[ECUC\_Os\_00391] Definition of EcucFloatParamDef OsTaskTimeFrame** d

**Description** The minimum inter-arrival time between activations and/or releases of a task (in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only available in scalability class 2 and 4

**[ECUC\_Os\_00386] Definition of EcucParamConfContainerDef OsTimeConstant** d

**Description** Allows the user to define constants which can be e.g. used to compare time values with

310 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

A time value will be converted to a timer tick value during generation and can later on accessed via the OsConstName. The conversation is done by rounding time values to

<span id="page-309-2"></span>timer tick values.

**Parameter Name Multiplicity ECUC ID**

the nearest fitting tick value.

[OsTimeValue](#page-310-1) 1 [\[ECUC\\_Os\\_00002\]](#page-310-2)

**Parameter Name** OsTaskTimeFrame **Parent Container** [OsTaskTimingProtection](#page-307-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** OsTimeConstant **Parent Container** [OsCounter](#page-260-3)

<span id="page-309-0"></span>**10.2.35 OsTimeConstant**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-309-1"></span>seconds).

<span id="page-310-2"></span>**[ECUC\_Os\_00002] Definition of EcucFloatParamDef OsTimeValue** d

**Description** This parameter contains the value of the constant in seconds.

<span id="page-310-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-310-0"></span>**10.3 Containers and configuration parameter extensions of the**

This section describes the content of the IOC Configuration Description that is needed

311 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** OsTimeValue **Parent Container** [OsTimeConstant](#page-309-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**IOC**

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

for the generation of the IOC API.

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

OsIoc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Os: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

+subContainer

OsIocCommunication: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

OsIocDataProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-311-0"></span>**10.3.1 OsIoc**

**Container Name** OsIoc **Parent Container** [Os](#page-238-1)

**Configuration Parameters**

**No Included Parameters**

OsIocDataTypeRef: EcucForeignReferenceDef destinationType = IMPLEMENTATION-DATA-TYPE

OsMemoryMappingCodeLocationRef: EcucForeignReferenceDef destinationType = SW-ADDR-METHOD lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-311-1"></span>**Figure 10.15: OsIoc configuration overview**

312 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

lowerMultiplicity = 0 OsIocBufferLength:

+reference

+container

+literal

+reference

+parameter

+literal

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

OsIocInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 OsIocDataPropertyIndex: EcucIntegerParamDef max = 255 upperMultiplicity = 1 lowerMultiplicity = 0

**[ECUC\_Os\_01000] Definition of EcucParamConfContainerDef OsIoc** d

**Description** Configuration of the IOC (Inter OS Application Communicator).

EcucIntegerParamDef max = 4294967295 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+subContainer

+subContainer

+reference

+parameter

+reference

+parameter

OsIocReceiverProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OsIocSenderProperties: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

OsIocFunctionImplementationKind: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DO\_NOT\_CARE

+parameter

+parameter

communication between software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N

mapping to 1:1). Example: • <NameSpace>\_UniqueID

<span id="page-312-1"></span>software parts located in different OS-Applications that are bound to the same or to different cores. The name shall begin with the name of the sending software service and be followed by a unique identifier delivered by the sending software service. In the case of RTE as user attention shall be paid on the fact that uniqueness for identifier names has to be reached over ports, data elements, object instances and maybe additional identification properties (E.g. Case 1:N mapping to 1:1). Example:

**Included Containers**

<span id="page-312-0"></span>**10.3.2 OsIocCommunication**

**Parent Container** [OsIoc](#page-311-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** OsIocCommunication

c

**tion** d

**Container Name Multiplicity Scope / Dependency**

[OsIocCommunication](#page-312-1) 0..\* Representation of a 1:1 or N:1 or N:M (unqueued only)

**[ECUC\_Os\_01003] Definition of EcucParamConfContainerDef OsIocCommunica-**

**Description** Representation of a 1:1 or N:1 or N:M (unqueued only) communication between

• <NameSpace>\_UniqueID

[OsIocBufferLength](#page-313-1) 0..1 [\[ECUC\\_Os\\_01001\]](#page-313-2)

[OsIocDataProperties](#page-318-0) 1..\* Data properties of the data to be transferred on the IOC

[OsIocReceiverProperties](#page-315-1) 1..\* Representation of receiver properties for one communication.

[OsIocSenderProperties](#page-313-3) 1..\* Representation of sender properties for one communication. For

Ref = 1.

313 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Communication.

communication channel.

within an OsIocCommunication.

For each OsIocCommunication one (1:1) or many receivers (N:M) have to be defined. This container should be instantiated

each OsIocCommunication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M

This container should be instantiated within an OsIoc

communication) is only allowed for Multiplicity of OsIocDataType

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-313-2"></span>**[ECUC\_Os\_01001] Definition of EcucIntegerParamDef OsIocBufferLength** d

**Description** This attribute defines the size of the IOC internal queue to be allocated for a queued

This configuration information shall allow the optimization of the needed memory for

communications requiring buffers within the RTE and within the IOC.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Os\_01015] Definition of EcucParamConfContainerDef OsIocSenderProp-**

314 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-313-3"></span>Communication one (1:1) or many senders (N:1 or N:M) have to be defined. Multiplicity > 1 (N:1 or N:M communication) is only allowed for Multiplicity of OsIocDataTypeRef =

This container should be instantiated within an OsIocCommunication.

**Description** Representation of sender properties for one communication. For each OsIoc

<span id="page-313-1"></span>communication.

**Parameter Name** OsIocBufferLength **Parent Container** [OsIocCommunication](#page-312-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-313-0"></span>**10.3.3 OsIocSenderProperties**

**Container Name** OsIocSenderProperties **Parent Container** [OsIocCommunication](#page-312-1)

1.

**Parameter Name Multiplicity ECUC ID**

[OsIocFunctionImplementationKind](#page-314-1) 0..1 [\[ECUC\\_Os\\_01036\]](#page-315-2) [OsIocSenderId](#page-314-2) 0..1 [\[ECUC\\_Os\\_01016\]](#page-314-3) [OsIocSendingOsApplicationRef](#page-314-0) 1 [\[ECUC\\_Os\\_01014\]](#page-314-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**erties** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-314-1"></span>For parameter table [\[ECUC\\_Os\\_01036\]](#page-315-2) [OsIocFunctionImplementationKind,](#page-315-3) see defi-

<span id="page-314-3"></span>**[ECUC\_Os\_01016] Definition of EcucIntegerParamDef OsIocSenderId** d

**Description** Representation of a sender in a N:1 or N:M communication to distinguish between

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-314-4"></span>**[ECUC\_Os\_01014] Definition of EcucReferenceDef OsIocSendingOsApplication**

**Description** This attribute is a reference to the sending OS-Application instance defined in the

protection boundaries have to be crossed.

**Link time** –

5

315 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

This information shall allows the generator to get additional information necessary for

• The protection properties of the communicating OS-Applications to find out which

• The core identifiers to find out if an intra or an inter core communication has to be

• Interrupt details in case of cross core notification to realize over IRQs

<span id="page-314-0"></span>configuration file of the OS.

the code generation like:

realized

**Value Configuration Class Pre-compile time** X All Variants

This parameter does not exist in 1:1 communication.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

nition below container [OsIocReceiverProperties.](#page-315-1)

<span id="page-314-2"></span>senders.

**Parameter Name** OsIocSenderId **Parent Container** [OsIocSenderProperties](#page-313-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Ref** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIocSendingOsApplicationRef

**Parent Container** [OsIocSenderProperties](#page-313-3)

**Type** Reference to [OsApplication](#page-249-1)

**Multiplicity** 1

**Post-Build Variant Value** false

c

4

**[ECUC\_Os\_01017] Definition of EcucParamConfContainerDef OsIocReceiver**

should be instantiated within an OsIocCommunication.

<span id="page-315-2"></span>**[ECUC\_Os\_01036] Definition of EcucEnumerationParamDef OsIocFunctionIm-**

**Description** This parameter is used to select whether this communication is implemented as a

5

316 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-315-1"></span>Communication one (1:1) or many receivers (N:M) have to be defined. This container

<span id="page-315-4"></span>DO\_NOT\_CARE It is not defined whether a macro or a function is used. FUNCTION Communication is implemented as a function

MACRO Communication is implemented as a macro

**Description** Representation of receiver properties for one communication. For each OsIoc

**Parameter Name Multiplicity ECUC ID**

[OsIocFunctionImplementationKind](#page-315-3) 0..1 [\[ECUC\\_Os\\_01036\]](#page-315-2) [OsIocReceiverId](#page-316-1) 0..1 [\[ECUC\\_Os\\_00407\]](#page-316-2) [OsIocReceiverPullCB](#page-316-0) 0..1 [\[ECUC\\_Os\\_01010\]](#page-316-3) [OsIocReceivingOsApplicationRef](#page-317-1) 1 [\[ECUC\\_Os\\_01012\]](#page-317-2)

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-315-0"></span>**10.3.4 OsIocReceiverProperties**

**Container Name** OsIocReceiverProperties **Parent Container** [OsIocCommunication](#page-312-1)

**Parameter Name** OsIocFunctionImplementationKind

**Type** EcucEnumerationParamDef

**Default value** [DO\\_NOT\\_CARE](#page-315-4)

**Parent Container** [OsIocReceiverProperties,](#page-315-1) [OsIocSenderProperties](#page-313-3)

<span id="page-315-3"></span>macro or as a function.

c

**Properties** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**plementationKind** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

c

**Range**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-316-2"></span>**[ECUC\_Os\_00407] Definition of EcucIntegerParamDef OsIocReceiverId** d

**Description** Representation of a receiver in a N:M communication to distinguish between receivers.

<span id="page-316-1"></span>This parameter does not exist in 1:1 or N:1 communication.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-316-3"></span>**[ECUC\_Os\_01010] Definition of EcucFunctionNameDef OsIocReceiverPullCB** d

**Description** This attribute defines the name of a callback function that the IOC shall call on the receiving core for each data reception.

function on the receiving core.

Example: void RTE\_ReceiverPullCB\_RTE25 (void).

5

317 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-316-0"></span>In case of non existence of this attribute no ReceiverPullCB notification shall be applied by the IOC. The name of the function shall begin with the name of the receiving

If this attribute does not exist, it means that no ReceiverPullCB shall be called (No notification from IOC is required). If this attribute exists the IOC shall call the callback

module, followed with a callback name and followed by the IocId.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsIocReceiverId **Parent Container** [OsIocReceiverProperties](#page-315-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** OsIocReceiverPullCB **Parent Container** [OsIocReceiverProperties](#page-315-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-317-2"></span>**[ECUC\_Os\_01012] Definition of EcucReferenceDef OsIocReceivingOsApplica-**

**Description** This attribute is a reference to the receiving OsApplication instance defined in the

This information allows for the generator to get additional information necessary for the

• The protection properties of the communicating OsApplications to find out which

• The core identifiers to find out if an intra or an inter core communication has to be

• Interrupt details in case of cross core notification to realize over IRQs

**Pre-compile time** X All Variants

<span id="page-317-1"></span>configuration file of the OS.

protections have to be crossed

**Link time** –

**Post-build time** –

**[ECUC\_Os\_01023] Definition of EcucParamConfContainerDef OsIocDataProper-**

318 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

code generation like:

realized

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-317-0"></span>**10.3.5 OsIocDataProperties**

**Scope / Dependency** scope: local

**Parameter Name** OsIocReceivingOsApplicationRef

**Parent Container** [OsIocReceiverProperties](#page-315-1)

**Type** Reference to [OsApplication](#page-249-1)

**Value Configuration Class**

c

c

**ties** d

**tionRef** d

<span id="page-318-0"></span>**Container Name** OsIocDataProperties **Parent Container** [OsIocCommunication](#page-312-1)

**Parameter Name** OsIocDataPropertyIndex **Parent Container** [OsIocDataProperties](#page-318-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** OsIocInitValue **Parent Container** [OsIocDataProperties](#page-318-0)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Description** Data properties of the data to be transferred on the IOC communication channel.

<span id="page-318-2"></span>**[ECUC\_Os\_01035] Definition of EcucIntegerParamDef OsIocDataPropertyIndex**

**Description** This parameter is used to define in which order the data is send, e.g. whether IocSend Group(A,B) or IocSendGroup(B,A) shall be used.

<span id="page-318-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-318-4"></span>**[ECUC\_Os\_01024] Definition of EcucStringParamDef OsIocInitValue** d

**Description** Initial Value for the data to be transferred on the IOC communication channel.

<span id="page-318-3"></span>5

319 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

[OsIocDataPropertyIndex](#page-318-1) 0..1 [\[ECUC\\_Os\\_01035\]](#page-318-2) [OsIocInitValue](#page-318-3) 0..1 [\[ECUC\\_Os\\_01024\]](#page-318-4) [OsIocDataTypeRef](#page-319-1) 1 [\[ECUC\\_Os\\_01005\]](#page-319-2) [OsMemoryMappingCodeLocationRef](#page-319-0) 0..1 [\[ECUC\\_Os\\_00405\]](#page-319-3)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-319-2"></span>**[ECUC\_Os\_01005] Definition of EcucForeignReferenceDef OsIocDataTypeRef** d

**Description** This is the type of the data to be transferred on the IOC communication channel. This

Group function (Xxx= CHOICE [Send, Receive, Write, Read]).

**Pre-compile time** X All Variants

operations within the Ioc module.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Parameter Name** OsMemoryMappingCodeLocationRef

**Type** Foreign reference to SW-ADDR-METHOD

buffer is placed.

**Parent Container** [OsIocDataProperties](#page-318-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

for multiplicity of OsIocDataTypeRef = 1

**Link time** –

**Post-build time** –

<span id="page-319-3"></span>**[ECUC\_Os\_00405] Definition of EcucForeignReferenceDef OsMemoryMapping**

**Description** Reference to the memory mapping containing details about the section where the IOC

<span id="page-319-0"></span>5

320 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-319-1"></span>attribute is necessary to generate the parameter type of the Ioc functions. Additionally this information should be used to compute the data size for necessary data copy

If more than one attribute is defined, the IOC generator should generate an IocXxx

N:1 or N:M communication (Multiplicity of OsIocSenderProperties > 1) is only allowed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** OsIocDataTypeRef **Parent Container** [OsIocDataProperties](#page-318-0)

**Multiplicity** 1

**Value Configuration Class**

**CodeLocationRef** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-320-0"></span>**10.4 Containers and configuration parameters for ARTI**

of [\[8\]](#page-21-46). Also refer to application note [12.7](#page-398-1) of this document.

contain the parameters to configure ARTI objects.c

[00004,](#page-29-18) [RS\\_Arti\\_00009](#page-29-19)

This section describes the structure (containers) and the parameters of ARTI objects related to the OS configuration. ARTI objects are defined by the MOD\_ARTI model.

For a detailed description of the referenced ARTI parameters, please see chapter 10

*Upstream requirements:* [RS\\_Arti\\_00001,](#page-29-6) [RS\\_Arti\\_00002,](#page-29-7) [RS\\_Arti\\_00003,](#page-29-8) [RS\\_Arti\\_00005,](#page-29-9) [RS\\_-](#page-29-10)

dThe configuration items [ArtiHardware](#page-320-3) and [ArtiOs](#page-330-1) and their related subcontainers

**[ECUC\_Arti\_00061] Definition of EcucParamConfContainerDef ArtiHardware** d

**Description** The ArtiHardware container contains ARTI extensions to the EcucHardware module.

321 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Link time** –

<span id="page-320-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

[Arti\\_00007,](#page-29-10) [RS\\_Arti\\_00011,](#page-29-11) [RS\\_Arti\\_00012,](#page-29-12) [RS\\_Arti\\_00014,](#page-29-13) [RS\\_-](#page-29-14) [Arti\\_00016,](#page-29-14) [RS\\_Arti\\_00018,](#page-29-15) [RS\\_Arti\\_00022,](#page-29-16) [RS\\_Arti\\_00023,](#page-29-17) [RS\\_Arti\\_-](#page-29-18)

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-320-2"></span>**[SWS\_Os\_00859]**

<span id="page-320-1"></span>**10.4.1 ArtiHardware**

**Container Name** ArtiHardware

**Parent Container** Arti

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

extending the EcucCoreDefinition. When using ARTI for debugging or hardware based tracing, this is mandatory (i.e.

**Included Containers**

**<CONTAINERS>**

**<...>**

**<...>**

**<...>**

**</CONTAINERS>**

**CoreClass** d

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

c

**Container Name Multiplicity Scope / Dependency**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**ArtiCoreClass**</SHORT-NAME>**

**<SHORT-NAME>**ArtiCore0**</SHORT-NAME>**

**<SHORT-NAME>**ArtiCore1**</SHORT-NAME>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**Container Name** ArtiHardwareCoreClass

**Parent Container** [ArtiHardware](#page-320-3)

**Post-Build Variant Multiplicity** true

<span id="page-321-0"></span>**10.4.2 ArtiHardwareCoreClass**

**<SHORT-NAME>**Vendor1ArtiHardware**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>** /AUTOSAR/Arti/ArtiHardware**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreClass**</DEFINITION-REF>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

/AUTOSAR/Arti/ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

**[ECUC\_Arti\_00062] Definition of EcucParamConfContainerDef ArtiHardware**

**Description** Contains the layout of an ARTI "Core" object, extending the EcucCoreDefinition.

<span id="page-321-1"></span>5

322 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

[ArtiHardwareCoreClass](#page-321-1) 0..1 Contains the layout of an ARTI "Core" object, extending the Ecuc

[ArtiHardwareCoreInstance](#page-325-1) 0..\* Description: Represents an instance of an ARTI "Core" object,

CoreDefinition.

multiplicity 1..\*), else optional.

4

<span id="page-322-1"></span>**[ECUC\_Arti\_00054] Definition of EcucReferenceDef ArtiHardwareCoreClassCur-**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentApplicationInstance

**Link time** –

**Link time** –

<span id="page-322-3"></span>**[ECUC\_Arti\_00056] Definition of EcucReferenceDef ArtiHardwareCoreClassCur-**

<span id="page-322-2"></span>5

323 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentIsrInstance

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiHardwareCoreClassCurrentApplicationRef

<span id="page-322-0"></span>parameter.

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiHardwareCoreClassCurrentIsrRef

parameter.

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

**Multiplicity** 0..1

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

[ArtiHardwareCoreClassCurrentApplicationRef](#page-322-0) 0..1 [\[ECUC\\_Arti\\_00054\]](#page-322-1) [ArtiHardwareCoreClassCurrentIsrRef](#page-322-2) 0..1 [\[ECUC\\_Arti\\_00056\]](#page-322-3) [ArtiHardwareCoreClassCurrentTaskRef](#page-323-0) 1 [\[ECUC\\_Arti\\_00058\]](#page-323-1) [ArtiHardwareCoreClassGenericComponentRef](#page-323-2) 0..1 [\[ECUC\\_Arti\\_00064\]](#page-323-3) [ArtiHardwareCoreClassLastErrorRef](#page-324-0) 0..1 [\[ECUC\\_Arti\\_00066\]](#page-324-1) [ArtiHardwareCoreClassRunningTaskPriorityRef](#page-324-2) 0..1 [\[ECUC\\_Arti\\_00094\]](#page-324-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rentApplicationRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**rentIsrRef** d

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-323-1"></span>**[ECUC\_Arti\_00058] Definition of EcucReferenceDef ArtiHardwareCoreClassCur-**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentTaskInstance

**Link time** –

**Description** Refers to an ArtiGenericComponentClass that extends the core description.

**Link time** –

**Link time** –

324 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-323-3"></span>**[ECUC\_Arti\_00064] Definition of EcucReferenceDef ArtiHardwareCoreClass**

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-323-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiHardwareCoreClassCurrentTaskRef

**Type** Reference to ArtiObjectClassParameter

<span id="page-323-0"></span>parameter.

**Parameter Name** ArtiHardwareCoreClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**GenericComponentRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**rentTaskRef** d

c

c

c

<span id="page-324-1"></span>**[ECUC\_Arti\_00066] Definition of EcucReferenceDef ArtiHardwareCoreClassLast**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-324-2"></span>TaskPriority parameter. This attribute specifies how to evaluate the current priority of the task referred by RUNNINGTASK. The current priority can be different from the static task priority as a result of priority ceiling protocol. This attribute differs from Arti CurrentTask->ArtiOsTaskClassPriority as here is a single variable while in multiple

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiLastErrorInstance

**Link time** –

**Link time** –

<span id="page-324-3"></span>**[ECUC\_Arti\_00094] Definition of EcucReferenceDef ArtiHardwareCoreClassRun-**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiHwCoreInstanceRunning

tasks there is a single variable per task.

**Link time** –

**Link time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

325 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiHardwareCoreClassLastErrorRef

**Type** Reference to ArtiObjectClassParameter

<span id="page-324-0"></span>parameter.

**Parameter Name** ArtiHardwareCoreClassRunningTaskPriorityRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiHardwareCoreClass](#page-321-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**ningTaskPriorityRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiCoreClass**</SHORT-NAME>**

ArtiHardware/ArtiHardwareCoreClass**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

c

c

**ErrorRef** d

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiObjectClassParameter\_ArtiHwCore\_CurrentApplication

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiObjectClassParameter\_ArtiHwCore\_CurrentTask**</VALUE-REF>**

**[ECUC\_Arti\_00063] Definition of EcucParamConfContainerDef ArtiHardware**

**Description** Description: Represents an instance of an ARTI "Core" object, extending the EcucCore

326 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

mandatory (i.e. multiplicity 1..\*), else optional.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[ArtiHardwareCoreInstanceCoreId](#page-326-0) 1 [\[ECUC\\_Arti\\_00091\]](#page-326-1) [ArtiHardwareCoreInstanceCurrentApplicationRef](#page-326-2) 1 [\[ECUC\\_Arti\\_00055\]](#page-326-3) [ArtiHardwareCoreInstanceCurrentIsrRef](#page-326-4) 0..1 [\[ECUC\\_Arti\\_00057\]](#page-326-5) [ArtiHardwareCoreInstanceCurrentTaskRef](#page-327-0) 1 [\[ECUC\\_Arti\\_00059\]](#page-327-1) [ArtiHardwareCoreInstanceEcucCoreRef](#page-327-2) 1 [\[ECUC\\_Arti\\_00060\]](#page-327-3) [ArtiHardwareCoreInstanceGenericComponentRef](#page-328-0) 0..1 [\[ECUC\\_Arti\\_00065\]](#page-328-1) [ArtiHardwareCoreInstanceLastErrorRef](#page-328-2) 0..1 [\[ECUC\\_Arti\\_00067\]](#page-328-3) [ArtiHardwareCoreInstanceRunningTaskPriorityRef](#page-329-0) 0..1 [\[ECUC\\_Arti\\_00095\]](#page-329-1) [ArtiHardwareCoreInstanceValidRef](#page-329-2) 0..1 [\[ECUC\\_Arti\\_00096\]](#page-329-3)

<span id="page-325-1"></span>Definition. When using ARTI for debugging or hardware based tracing, this is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ArtiHardwareCoreClassCurrentTaskRef**</DEFINITION-REF>**

ArtiHardwareCoreClassCurrentApplicationRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiHardware/ArtiHardwareCoreClass/

ArtiHardware/ArtiHardwareCoreClass/

<span id="page-325-0"></span>**10.4.3 ArtiHardwareCoreInstance**

**Parent Container** [ArtiHardware](#page-320-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ArtiHardwareCoreInstance

**</VALUE-REF>**

**CoreInstance** d

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-326-1"></span>**[ECUC\_Arti\_00091] Definition of EcucIntegerParamDef ArtiHardwareCoreIn-**

**Description** This parameter represents the "CoreID" as given by the OS, returned by GetCoreID().

**Link time** –

**Parameter Name** ArtiHardwareCoreInstanceCurrentApplicationRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceCurrentIsrRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

<span id="page-326-3"></span>**[ECUC\_Arti\_00055] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current application" that is running on this core.

<span id="page-326-5"></span>**[ECUC\_Arti\_00057] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

<span id="page-326-4"></span>5

327 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ISR" that is running on this core.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** –

<span id="page-326-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-326-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**stanceCoreId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**CurrentApplicationRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**CurrentIsrRef** d

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

**Parameter Name** ArtiHardwareCoreInstanceCoreId **Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

4

<span id="page-327-1"></span>**[ECUC\_Arti\_00059] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

<span id="page-327-3"></span>**[ECUC\_Arti\_00060] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

<span id="page-327-0"></span>task" that is running on this core.

**Link time** –

**Link time** –

328 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-327-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

**Value Configuration Class**

**CurrentTaskRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**EcucCoreRef** d

c

c

c

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiHardwareCoreInstanceCurrentTaskRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceEcucCoreRef

**Description** Refers to the EcucCoreDefinition of this core.

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**Type** Reference to EcucCoreDefinition

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

<span id="page-328-1"></span>**[ECUC\_Arti\_00065] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

<span id="page-328-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** ArtiHardwareCoreInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Parameter Name** ArtiHardwareCoreInstanceLastErrorRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**Description** Refers to an ArtiGenericComponentInstance that extends a core.

**Link time** –

**Link time** –

<span id="page-328-3"></span>**[ECUC\_Arti\_00067] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "last

<span id="page-328-2"></span>error" that happened on this core.

**Link time** –

**Link time** –

329 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**GenericComponentRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**LastErrorRef** d

c

c

<span id="page-329-1"></span>**[ECUC\_Arti\_00095] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "running

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-329-2"></span>of this ArtiHwCoreInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-329-0"></span>task priority" that is on this core.

**Link time** –

**Link time** –

<span id="page-329-3"></span>**[ECUC\_Arti\_00096] Definition of EcucReferenceDef ArtiHardwareCoreInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

330 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ArtiHardware/ArtiHardwareCoreInstance**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**Parameter Name** ArtiHardwareCoreInstanceRunningTaskPriorityRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiHardwareCoreInstanceValidRef **Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiHardwareCoreInstance](#page-325-1)

**RunningTaskPriorityRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiCore0**</SHORT-NAME>**

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**ValidRef** d

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

ArtiHardware/ArtiHardwareCoreInstance/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**

**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**Container Name** ArtiOs **Parent Container** Arti

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-330-0"></span>**10.4.4 ArtiOs**

ArtiHardwareCoreInstanceCurrentApplicationRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiObjectInstanceParameter\_CurrentApplicationOnCore0

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiHardwareCoreInstanceEcucCoreRef**</DEFINITION-REF>**

/Vendor1/Vendor1EcucEcuC/Hardware/Core0**</VALUE-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/ ArtiObjectInstanceParameter\_CurrentTaskOnCore0**</VALUE-REF>**

<span id="page-330-2"></span>**[ECUC\_Arti\_00071] Definition of EcucParamConfContainerDef ArtiOs** d

**Description** The ArtiOs container contains ARTI extensions to the EcucDefs/Os module.

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[ArtiOsGenericComponentRef](#page-331-0) 0..\* [\[ECUC\\_Arti\\_00178\]](#page-331-1)

[ArtiOsAlarmClass](#page-333-0) 0..1 Contains the layout of an ArtiOsAlarm object.

[ArtiOsContextClass](#page-341-1) 0..1 Contains the layout of an ARTI "OsContext" object.

[ArtiOsAlarmInstance](#page-334-1) 0..\* Represents an instance of an ArtiOsAlarm object, extending the

[ArtiOsClass](#page-339-0) 0..1 Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

5

331 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

EcuC OsTaskAlarm.

<span id="page-330-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

ArtiHardwareInstanceCurrentTaskRef**</DEFINITION-REF>**

The "OsMessageContainer" object represents an existing

object defines the memory area of any stack in the system.

Resource object represents an OSEK resource.

extending the EcuC OsScheduleTable.

combination of OSEK messages.

4

[ArtiOsInstance](#page-344-1) 0..1 Represents an instance of an ARTI "Os" object, extending the

[ArtiOsMessageContainerClass](#page-353-1) 0..1 Contains the layout of an ARTI "OsMessageContainer" object.

[ArtiOsMessageContainerInstance](#page-354-1) 0..\* Represents an instance of an "ArtiMessageContainer" object. [ArtiOsResourceClass](#page-358-1) 0..1 Contains the layout of an ArtiOsResource object. The ArtiOs

[ArtiOsSpinlockInstance](#page-372-0) 0..\* Represents an instance of an ArtiOsSpinlock object, extending

[ArtiOsStackClass](#page-375-1) 0..1 Contains the layout of an ArtiOsStack object. The ArtiOsStack

[ArtiOsTaskClass](#page-380-1) 0..1 Contains the layout of an ARTI "OsTask" object, extending the

[ArtiOsTaskInstance](#page-383-1) 0..\* Represents an instance of an ARTI "OsTask" object, extending

<span id="page-331-1"></span>**[ECUC\_Arti\_00178] Definition of EcucReferenceDef ArtiOsGenericComponent**

EcuC OsTask.

<span id="page-331-0"></span>the EcuC OsTask.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the EcuC OsSpinlock.

[ArtiOsResourceInstance](#page-360-1) 0..\* Represents an instance of an ArtiOsResource object. [ArtiOsScheduleTableClass](#page-364-0) 0..1 Contains the layout of an ArtiOsScheduleTable object. [ArtiOsScheduleTableInstance](#page-365-1) 0..\* Represents an instance of an ArtiOsScheduleTable object,

[ArtiOsSpinlockClass](#page-370-1) 0..1 Contains the layout of an ArtiOsSpinlock object.

[ArtiOsStackInstance](#page-376-1) 0..\* Represents an instance of an ArtiOsStack object.

**Description** Refers to an ArtiGenericComponentClass that relates to the OS.

**Post-build time** –

**Post-build time** –

5

332 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Parent Container** [ArtiOs](#page-330-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

EcuC OsOS. [ArtiOsIsrClass](#page-348-1) 0..1 Contains the layout of an ARTI "OsIsr" object, extending the Ecu C OsIsr. [ArtiOsIsrInstance](#page-349-1) 0..\* Represents an instance of an ARTI "OsIsr" object, extending the EcuC OsIsr.

[ArtiOsContextInstance](#page-342-1) 0..\* Represents an instance of an "ArtiContext" object.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

c

**Ref** d

4

**Scope / Dependency** scope: ECU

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

**[ECUC\_Arti\_00108] Definition of EcucParamConfContainerDef ArtiOsAlarm**

333 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

c

**<CONTAINERS>**

**<...>**

**<...>**

**<...>**

**<...>**

**Class** d

**</CONTAINERS>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

<span id="page-332-0"></span>**10.4.5 ArtiOsAlarmClass**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

<span id="page-333-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-333-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Ref in ArtiOsAlarmInstances. This attribute specifies if an alarm is "RUNNING" or "STOPPED". The refered ArtiObjectClassParameter does include the mapping from

**Post-build time** –

<span id="page-333-2"></span>**[ECUC\_Arti\_00110] Definition of EcucReferenceDef ArtiOsAlarmClassGeneric**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsAlarmClass.

**Post-build time** –

**Post-build time** –

<span id="page-333-4"></span>**[ECUC\_Arti\_00111] Definition of EcucReferenceDef ArtiOsAlarmClassStateRef** d

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsAlarmState

integer to human readable "RUNNING" or "STOPPED".

<span id="page-333-3"></span>5

334 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Container Name** ArtiOsAlarmClass

**Description** Contains the layout of an ArtiOsAlarm object.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsAlarmClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

[ArtiOsAlarmClassGenericComponentClassRef](#page-333-1) 0..1 [\[ECUC\\_Arti\\_00110\]](#page-333-2) [ArtiOsAlarmClassStateRef](#page-333-3) 0..1 [\[ECUC\\_Arti\\_00111\]](#page-333-4)

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Parameter Name** ArtiOsAlarmClassStateRef **Parent Container** [ArtiOsAlarmClass](#page-333-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsAlarmClass](#page-333-0)

c

c

4

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00109] Definition of EcucParamConfContainerDef ArtiOsAlarmIn-**

**Description** Represents an instance of an ArtiOsAlarm object, extending the EcuC OsTaskAlarm.

335 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[ArtiOsAlarmInstanceAction](#page-335-0) 0..1 [\[ECUC\\_Arti\\_00112\]](#page-335-1) [ArtiOsAlarmInstanceCounter](#page-335-2) 0..1 [\[ECUC\\_Arti\\_00113\]](#page-335-3) [ArtiOsAlarmInstanceAlarmTimeRef](#page-336-0) 0..1 [\[ECUC\\_Arti\\_00156\]](#page-336-1) [ArtiOsAlarmInstanceCycleTimeRef](#page-336-2) 0..1 [\[ECUC\\_Arti\\_00114\]](#page-336-3) [ArtiOsAlarmInstanceEcuCRef](#page-337-0) 0..1 [\[ECUC\\_Arti\\_00115\]](#page-337-1) [ArtiOsAlarmInstanceGenericComponentInstanceRef](#page-337-2) 0..1 [\[ECUC\\_Arti\\_00116\]](#page-337-3) [ArtiOsAlarmInstanceStateRef](#page-338-1) 0..1 [\[ECUC\\_Arti\\_00117\]](#page-338-2) [ArtiOsAlarmInstanceValidRef](#page-338-3) 0..1 [\[ECUC\\_Arti\\_00118\]](#page-338-4)

<span id="page-334-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Type** Reference to ArtiObjectClassParameter

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-334-0"></span>**10.4.6 ArtiOsAlarmInstance**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ArtiOsAlarmInstance

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**stance** d

<span id="page-335-1"></span>**[ECUC\_Arti\_00112] Definition of EcucStringParamDef ArtiOsAlarmInstanceAc-**

**Description** This attribute provides a string with a description of the action when the alarm expires,

**Post-build time** –

<span id="page-335-2"></span>**Post-build time** –

<span id="page-335-3"></span>**[ECUC\_Arti\_00113] Definition of EcucStringParamDef ArtiOsAlarmInstance**

**Description** This attribute provides a string containing the name of the counter used by this alarm.

**Post-build time** –

**Post-build time** –

336 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-335-0"></span>e.g. "ActivateTask TaskA".

**tion** d

c

c

**Counter** d

**Parameter Name** ArtiOsAlarmInstanceAction **Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** ArtiOsAlarmInstanceCounter **Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Type** EcucStringParamDef

**Value Configuration Class**

<span id="page-336-1"></span>**[ECUC\_Arti\_00156] Definition of EcucReferenceDef ArtiOsAlarmInstanceAlarm**

**Description** This attribute specifies how to evaluate the time until the alarm expires next. The time

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-336-2"></span>"cycle time" is 0 for non-cyclic alarms. The time should be represendet in seconds.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-336-0"></span>should be represented in seconds.

**Post-build time** –

**Post-build time** –

<span id="page-336-3"></span>**[ECUC\_Arti\_00114] Definition of EcucReferenceDef ArtiOsAlarmInstanceCycle**

**Description** This attribute specifies how to evaluate the cycle time for cyclic alarms. The value of

**Post-build time** –

**Post-build time** –

337 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsAlarmInstanceAlarmTimeRef

**Parameter Name** ArtiOsAlarmInstanceCycleTimeRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**TimeRef** d

**TimeRef** d

<span id="page-337-1"></span>**[ECUC\_Arti\_00115] Definition of EcucReferenceDef ArtiOsAlarmInstanceEcu**

**Post-build time** –

**Post-build time** –

<span id="page-337-3"></span>**[ECUC\_Arti\_00116] Definition of EcucReferenceDef ArtiOsAlarmInstance**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsAlarmInstance.

**Post-build time** –

**Post-build time** –

338 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-337-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-337-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsAlarmInstanceEcuCRef

**Description** Refers to an EcuC OsAlarm that is beeing extended.

**Parameter Name** ArtiOsAlarmInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Type** Reference to [OsAlarm](#page-242-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**GenericComponentInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**CRef** d

c

c

<span id="page-338-2"></span>**[ECUC\_Arti\_00117] Definition of EcucReferenceDef ArtiOsAlarmInstanceState**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "state" of

**Post-build time** –

**Post-build time** –

<span id="page-338-4"></span>**[ECUC\_Arti\_00118] Definition of EcucReferenceDef ArtiOsAlarmInstanceValid**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00074] Definition of EcucParamConfContainerDef ArtiOsClass** d

339 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

the ArtiOsAlarmClass.

**Type** Reference to ArtiObjectInstanceParameter

<span id="page-338-1"></span>this alarm. The result then is mapped with the typemap of the ArtiOsAlarmStateRef of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-338-3"></span>of this alarm. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type

of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsAlarmInstanceStateRef **Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-338-0"></span>**10.4.7 ArtiOsClass**

**Parameter Name** ArtiOsAlarmInstanceValidRef **Parent Container** [ArtiOsAlarmInstance](#page-334-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

c

**Ref** d

**Container Name** ArtiOsClass **Parent Container** [ArtiOs](#page-330-1)

**Parameter Name** ArtiOsClassAppModeRef

<span id="page-339-1"></span>parameter.

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiOsClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Parent Container** [ArtiOsClass](#page-339-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsClass](#page-339-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**nentRef** d

**Description** Contains the layout of an ARTI "Os" object, extending the EcuC OsOS.

**Post-build time** –

<span id="page-339-2"></span>**[ECUC\_Arti\_00072] Definition of EcucReferenceDef ArtiOsClassAppModeRef** d

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiOsAppModeInstance

**Post-build time** –

**Description** Refers to an ArtiGenericComponentClass that extends the OS description.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-339-3"></span>5

340 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-339-4"></span>**[ECUC\_Arti\_00076] Definition of EcucReferenceDef ArtiOsClassGenericCompo-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name Multiplicity ECUC ID**

[ArtiOsClassAppModeRef](#page-339-1) 1 [\[ECUC\\_Arti\\_00072\]](#page-339-2) [ArtiOsClassGenericComponentRef](#page-339-3) 0..1 [\[ECUC\\_Arti\\_00076\]](#page-339-4) [ArtiOsClassServiceTraceRef](#page-340-0) 0..1 [\[ECUC\\_Arti\\_00097\]](#page-340-1)

<span id="page-339-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

4

<span id="page-340-1"></span>**[ECUC\_Arti\_00097] Definition of EcucReferenceDef ArtiOsClassServiceTraceRef**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiOsInstanceServiceTrace

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

341 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsClass/ArtiOsClassAppModeRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

ArtiObjectClassParameter\_ArtiOs\_OsAppMode**</VALUE-REF>**

**Post-build time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsClass](#page-339-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiOsClass\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsClass**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

**Parameter Name** ArtiOsClassServiceTraceRef

memory location.

**Type** Reference to ArtiObjectClassParameter

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-340-0"></span>parameter. This attribute indicates the entry or exit of a service routine and the ID of this service routine. The value of this attribute must be evaluated from one single

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**[ECUC\_Arti\_00119] Definition of EcucParamConfContainerDef ArtiOsContext**

**Post-build time** –

<span id="page-341-3"></span>**[ECUC\_Arti\_00121] Definition of EcucReferenceDef ArtiOsContextClassGeneric**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsContextClass.

**Post-build time** –

**Post-build time** –

342 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-341-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-341-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-341-0"></span>**10.4.8 ArtiOsContextClass**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsContextClass](#page-341-1)

c

c

**Container Name** ArtiOsContextClass

**Description** Contains the layout of an ARTI "OsContext" object.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsContextClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

[ArtiOsContextClassGenericComponentClassRef](#page-341-2) 0..1 [\[ECUC\\_Arti\\_00121\]](#page-341-3)

**Class** d

<span id="page-342-0"></span>**10.4.9 ArtiOsContextInstance**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**dressRef** d

c

c

**Container Name** ArtiOsContextInstance

**Description** Represents an instance of an "ArtiContext" object.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsContextInstanceAddressRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsContextInstance](#page-342-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[ArtiOsContextInstanceAddressRef](#page-342-2) 0..1 [\[ECUC\\_Arti\\_00122\]](#page-342-3) [ArtiOsContextInstanceGenericComponentInstanceRef](#page-343-0) 0..1 [\[ECUC\\_Arti\\_00123\]](#page-343-1) [ArtiOsContextInstanceSizeRef](#page-343-2) 0..1 [\[ECUC\\_Arti\\_00124\]](#page-343-3) [ArtiOsContextInstanceValidRef](#page-344-2) 0..1 [\[ECUC\\_Arti\\_00125\]](#page-344-3)

**stance** d

**[ECUC\_Arti\_00120] Definition of EcucParamConfContainerDef ArtiOsContextIn-**

**Post-build time** –

<span id="page-342-3"></span>**[ECUC\_Arti\_00122] Definition of EcucReferenceDef ArtiOsContextInstanceAd-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

343 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-342-2"></span>"address" of this context.

<span id="page-342-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-343-1"></span>**[ECUC\_Arti\_00123] Definition of EcucReferenceDef ArtiOsContextInstance**

<span id="page-343-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsContext.

**Post-build time** –

**Post-build time** –

<span id="page-343-3"></span>**[ECUC\_Arti\_00124] Definition of EcucReferenceDef ArtiOsContextInstanceSize**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "size" of

**Post-build time** –

**Post-build time** –

344 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsContextInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**GenericComponentInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsContextInstanceSizeRef **Parent Container** [ArtiOsContextInstance](#page-342-1)

<span id="page-343-2"></span>this context.

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**Parent Container** [ArtiOsContextInstance](#page-342-1)

<span id="page-344-3"></span>**[ECUC\_Arti\_00125] Definition of EcucReferenceDef ArtiOsContextInstanceValid**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00080] Definition of EcucParamConfContainerDef ArtiOsInstance** d

**Description** Represents an instance of an ARTI "Os" object, extending the EcuC OsOS.

**Post-build time** –

345 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

[ArtiOsInstanceAppModeRef](#page-345-0) 1 [\[ECUC\\_Arti\\_00073\]](#page-345-1) [ArtiOsInstanceEcucRef](#page-345-2) 1 [\[ECUC\\_Arti\\_00075\]](#page-345-3) [ArtiOsInstanceGenericComponentRef](#page-345-4) 0..1 [\[ECUC\\_Arti\\_00078\]](#page-345-5) [ArtiOsInstanceHookRef](#page-346-0) 0..\* [\[ECUC\\_Arti\\_00079\]](#page-346-1) [ArtiOsInstanceServiceTraceRef](#page-346-2) 0..1 [\[ECUC\\_Arti\\_00098\]](#page-346-3) [ArtiOsInstanceValidRef](#page-347-0) 0..1 [\[ECUC\\_Arti\\_00099\]](#page-347-1)

<span id="page-344-2"></span>of this context. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type

of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-344-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsContextInstanceValidRef **Parent Container** [ArtiOsContextInstance](#page-342-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** ArtiOsInstance **Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity Configuration Class**

<span id="page-344-0"></span>**10.4.10 ArtiOsInstance**

**Value Configuration Class**

**Ref** d

c

<span id="page-345-1"></span>**[ECUC\_Arti\_00073] Definition of EcucReferenceDef ArtiOsInstanceAppModeRef**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-345-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

<span id="page-345-3"></span>**[ECUC\_Arti\_00075] Definition of EcucReferenceDef ArtiOsInstanceEcucRef** d

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the OS.

**Post-build time** –

<span id="page-345-4"></span>5

346 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-345-5"></span>**[ECUC\_Arti\_00078] Definition of EcucReferenceDef ArtiOsInstanceGenericCom-**

<span id="page-345-0"></span>"application mode" of this OS.

**Parameter Name** ArtiOsInstanceAppModeRef

**Type** Reference to ArtiObjectInstanceParameter

**Description** Refers to the EcucDefs/Os/OsOS of this OS.

**Parameter Name** ArtiOsInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Parent Container** [ArtiOsInstance](#page-344-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsInstance](#page-344-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsInstanceEcucRef **Parent Container** [ArtiOsInstance](#page-344-1)

**Type** Reference to [OsOS](#page-276-2)

c

d

c

c

**ponentRef** d

4

<span id="page-346-0"></span>**Post-build time** –

<span id="page-346-1"></span>**[ECUC\_Arti\_00079] Definition of EcucReferenceDef ArtiOsInstanceHookRef** d

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

347 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-346-3"></span>**[ECUC\_Arti\_00098] Definition of EcucReferenceDef ArtiOsInstanceServiceTrace**

**Value Configuration Class**

c

c

c

**Ref** d

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsInstance](#page-344-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsInstanceServiceTraceRef

**Description** Refers to a hook defined in the OS.

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsInstanceHookRef **Parent Container** [ArtiOsInstance](#page-344-1)

**Type** Reference to ArtiHook

**Description** Refers to a hook defined in the OS.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-346-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-347-1"></span>**[ECUC\_Arti\_00099] Definition of EcucReferenceDef ArtiOsInstanceValidRef** d

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceEcucRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/ ArtiOs/ArtiOsInstance/ArtiOsInstanceHookRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

348 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ArtiObjectInstanceParameter\_OsAppMode**</VALUE-REF>**

ArtiOs/ArtiOsInstance/ArtiOsInstanceAppModeRef**</DEFINITION-REF> <VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1Arti/

<span id="page-347-0"></span>of this ArtiOsInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsInstanceValidRef **Parent Container** [ArtiOsInstance](#page-344-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**<SHORT-NAME>**ArtiOsInstance\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsInstance**</DEFINITION-REF>**

ArtiHook\_ArtiOs\_TaskStart**</VALUE-REF>**

ArtiHook\_ArtiOs\_TaskStop**</VALUE-REF>**

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

Vendor1Os**</VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

c

**[ECUC\_Arti\_00081] Definition of EcucParamConfContainerDef ArtiOsIsrClass** d

<span id="page-348-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Contains the layout of an ARTI "OsIsr" object, extending the EcuC OsIsr.

**Post-build time** –

<span id="page-348-3"></span>**[ECUC\_Arti\_00084] Definition of EcucReferenceDef ArtiOsIsrClassGenericCom-**

**Description** Refers to an optional ArtiGenericComponentClass that extends the OsIsr with

**Post-build time** –

**Post-build time** –

349 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-348-2"></span>additional parameters.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsIsrClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Parent Container** [ArtiOsIsrClass](#page-348-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[ArtiOsIsrClassGenericComponentRef](#page-348-2) 0..1 [\[ECUC\\_Arti\\_00084\]](#page-348-3)

<span id="page-348-0"></span>**10.4.11 ArtiOsIsrClass**

**Container Name** ArtiOsIsrClass **Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ponentRef** d

c

c

<span id="page-349-4"></span>**[ECUC\_Arti\_00086] Definition of EcucParamConfContainerDef ArtiOsIsrInstance**

<span id="page-349-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Represents an instance of an ARTI "OsIsr" object, extending the EcuC OsIsr.

**Post-build time** –

<span id="page-349-3"></span>**[ECUC\_Arti\_00174] Definition of EcucEnumerationParamDef ArtiOsIsrInstance**

**Description** Specifies category of this ISR. If omitted the instance is related to a CATEGORY\_2.

**Pre-compile time** X All Variants

<span id="page-349-2"></span>CATEGORY\_2 –

**Link time** –

**Post-build time** –

**Link time** –

5

350 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Value Configuration Class Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[ArtiOsIsrInstanceCategory](#page-349-2) 0..1 [\[ECUC\\_Arti\\_00174\]](#page-349-3) [ArtiOsIsrInstanceFunction](#page-350-0) 0..1 [\[ECUC\\_Arti\\_00083\]](#page-350-1) [ArtiOsIsrInstanceId](#page-350-2) 1 [\[ECUC\\_Arti\\_00093\]](#page-350-3) [ArtiOsIsrInstanceEcucRef](#page-351-0) 0..1 [\[ECUC\\_Arti\\_00082\]](#page-351-1) [ArtiOsIsrInstanceGenericComponentRef](#page-351-2) 0..1 [\[ECUC\\_Arti\\_00085\]](#page-351-3) [ArtiOsIsrInstanceTimingProtectionLastTimeFrameRef](#page-351-4) 0..1 [\[ECUC\\_Arti\\_00211\]](#page-351-5) [ArtiOsIsrInstanceTimingProtectionUsedBudgetRef](#page-352-0) 0..1 [\[ECUC\\_Arti\\_00212\]](#page-352-1) [ArtiOsIsrInstanceValidRef](#page-352-2) 0..1 [\[ECUC\\_Arti\\_00157\]](#page-352-3)

<span id="page-349-0"></span>**10.4.12 ArtiOsIsrInstance**

**Container Name** ArtiOsIsrInstance

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** ArtiOsIsrInstanceCategory

**Type** EcucEnumerationParamDef

**Range** CATEGORY\_1 –

**Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Category** d

c

d

<span id="page-350-0"></span>4

<span id="page-350-1"></span>**[ECUC\_Arti\_00083] Definition of EcucFunctionNameDef ArtiOsIsrInstanceFunc-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

**Description** This parameter represents the C function name of the ISR routine.

**Post-build time** –

<span id="page-350-2"></span>**Post-build time** –

<span id="page-350-3"></span>**[ECUC\_Arti\_00093] Definition of EcucIntegerParamDef ArtiOsIsrInstanceId** d

**Description** This parameter represents the "ISRID" as given by the OS, returned by GetISRID().

**Post-build time** –

351 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsIsrInstanceId **Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsIsrInstanceFunction **Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Type** EcucFunctionNameDef

c

c

c

**tion** d

<span id="page-351-1"></span>**[ECUC\_Arti\_00082] Definition of EcucReferenceDef ArtiOsIsrInstanceEcucRef** d

<span id="page-351-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Link time** –

**Post-build time** –

**Post-build time** –

<span id="page-351-3"></span>**[ECUC\_Arti\_00085] Definition of EcucReferenceDef ArtiOsIsrInstanceGeneric**

**Description** Refers to an optional ArtiGenericComponentInstance that extends this OsIsr with

**Post-build time** –

**Post-build time** –

<span id="page-351-5"></span>**[ECUC\_Arti\_00211] Definition of EcucReferenceDef ArtiOsIsrInstanceTimingPro-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the last time

<span id="page-351-4"></span>5

352 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

frame related to the OsIsr/OsIsrTimingProtection configuration.

<span id="page-351-2"></span>additional parameters.

**Parameter Name** ArtiOsIsrInstanceEcucRef **Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Type** Reference to [OsIsr](#page-270-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsIsrInstance](#page-349-1)

**tectionLastTimeFrameRef** d

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**ComponentRef** d

c

c

**Description** Refers to the EcucDefs/Os/OsIsr of this ISR.

**Parameter Name** ArtiOsIsrInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Parameter Name** ArtiOsIsrInstanceTimingProtectionLastTimeFrameRef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-352-1"></span>**[ECUC\_Arti\_00212] Definition of EcucReferenceDef ArtiOsIsrInstanceTimingPro-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the used

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-352-3"></span>**[ECUC\_Arti\_00157] Definition of EcucReferenceDef ArtiOsIsrInstanceValidRef** d

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

5

353 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-352-2"></span>of this ArtiOsIsrInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

<span id="page-352-0"></span>budget related to the OsIsr/OsIsrTimingProtection configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Multiplicity Configuration Class**

**tectionUsedBudgetRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** ArtiOsIsrInstanceValidRef **Parent Container** [ArtiOsIsrInstance](#page-349-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsIsrInstanceTimingProtectionUsedBudgetRef

**Type** Reference to ArtiObjectInstanceParameter

4

**[ECUC\_Arti\_00126] Definition of EcucParamConfContainerDef ArtiOsMessage**

**Description** Contains the layout of an ARTI "OsMessageContainer" object. The "OsMessage

**Post-build time** –

<span id="page-353-3"></span>**[ECUC\_Arti\_00128] Definition of EcucReferenceDef ArtiOsMessageContainer**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsMessageContainer

<span id="page-353-2"></span>5

354 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsMessageContainerClassGenericComponentClassRef

**Post-build time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

<span id="page-353-0"></span>**10.4.13 ArtiOsMessageContainerClass**

**Container Name** ArtiOsMessageContainerClass

**Value Configuration Class**

**ContainerClass** d

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

[ArtiOsMessageContainerClassGenericComponentClass](#page-353-2)

**ClassGenericComponentClassRef** d

**Multiplicity** 0..1

**Parent Container** [ArtiOsMessageContainerClass](#page-353-1)

Class.

**Type** Reference to ArtiGenericComponentClass

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Ref](#page-353-2)

c

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-353-1"></span>Container" object represents an existing combination of OSEK messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

0..1 [\[ECUC\\_Arti\\_00128\]](#page-353-3)

4

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00127] Definition of EcucParamConfContainerDef ArtiOsMessage**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-354-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

0..1 [\[ECUC\\_Arti\\_00132\]](#page-356-3)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-354-0"></span>**10.4.14 ArtiOsMessageContainerInstance**

**Container Name** ArtiOsMessageContainerInstance

**Description** Represents an instance of an "ArtiMessageContainer" object.

**Parameter Name Multiplicity ECUC ID**

[ArtiOsMessageContainerInstanceMsgName](#page-355-0) 0..1 [\[ECUC\\_Arti\\_00129\]](#page-355-1) [ArtiOsMessageContainerInstanceMsgType](#page-355-2) 0..1 [\[ECUC\\_Arti\\_00130\]](#page-355-3) [ArtiOsMessageContainerInstanceFirstElementRef](#page-356-0) 0..1 [\[ECUC\\_Arti\\_00131\]](#page-356-1)

[ArtiOsMessageContainerInstanceQueueCountRef](#page-357-0) 0..1 [\[ECUC\\_Arti\\_00133\]](#page-357-1) [ArtiOsMessageContainerInstanceQueueSizeRef](#page-357-2) 0..1 [\[ECUC\\_Arti\\_00134\]](#page-357-3) [ArtiOsMessageContainerInstanceValidRef](#page-358-2) 0..1 [\[ECUC\\_Arti\\_00135\]](#page-358-3)

355 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Post-build time** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**ContainerInstance** d

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

[ArtiOsMessageContainerInstanceGenericComponent](#page-356-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[InstanceRef](#page-356-2)

c

c

<span id="page-355-1"></span>**[ECUC\_Arti\_00129] Definition of EcucStringParamDef ArtiOsMessageContainer**

<span id="page-355-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** This attribute provides the name of the message as defined in OIL file.

**Post-build time** –

<span id="page-355-2"></span>**Post-build time** –

**Post-build time** –

**Post-build time** –

356 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-355-3"></span>**[ECUC\_Arti\_00130] Definition of EcucStringParamDef ArtiOsMessageContainer**

**Parameter Name** ArtiOsMessageContainerInstanceMsgName

**Parameter Name** ArtiOsMessageContainerInstanceMsgType

**Description** This attribute provides the type of the message.

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**Type** EcucStringParamDef

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**Type** EcucStringParamDef

**InstanceMsgName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**InstanceMsgType** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

<span id="page-356-1"></span>**[ECUC\_Arti\_00131] Definition of EcucReferenceDef ArtiOsMessageContainerIn-**

<span id="page-356-0"></span>"firstelement" of this "ArtiOsMessageContainer". This attribute provides the formula for evaluation of address of first valid message. This message will be received next. If no

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

message is in the queue the value is zero.

**Post-build time** –

**Post-build time** –

**Parameter Name** ArtiOsMessageContainerInstanceGenericComponentInstanceRef

<span id="page-356-3"></span>**[ECUC\_Arti\_00132] Definition of EcucReferenceDef ArtiOsMessageContainerIn-**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsMessageContainer

**Post-build time** –

**Post-build time** –

357 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsMessageContainerInstanceFirstElementRef

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**Type** Reference to ArtiObjectInstanceParameter

**stanceFirstElementRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**stanceGenericComponentInstanceRef** d

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

<span id="page-356-2"></span>Instance.

**Type** Reference to ArtiGenericComponentInstance

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-357-1"></span>**[ECUC\_Arti\_00133] Definition of EcucReferenceDef ArtiOsMessageContainerIn-**

valid messages in the queue and "1" for unqueued messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-357-2"></span>"queuesize" of this "ArtiOsMessageContainer". This attribute provides the size of the

<span id="page-357-0"></span>"queuecount" of this "ArtiOsMessageContainer". This attribute provides the number of

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

358 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-357-3"></span>**[ECUC\_Arti\_00134] Definition of EcucReferenceDef ArtiOsMessageContainerIn-**

queue for queued messages and "1" for unqueued messages.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsMessageContainerInstanceQueueCountRef

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsMessageContainerInstanceQueueSizeRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**stanceQueueCountRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**stanceQueueSizeRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-358-3"></span>**[ECUC\_Arti\_00135] Definition of EcucReferenceDef ArtiOsMessageContainerIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00136] Definition of EcucParamConfContainerDef ArtiOsResource**

**Description** Contains the layout of an ArtiOsResource object. The ArtiOsResource object represents an OSEK resource.

**Post-build time** –

359 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

[ArtiOsResourceClassGenericComponentClassRef](#page-359-0) 0..1 [\[ECUC\\_Arti\\_00138\]](#page-359-1) [ArtiOsResourceClassLockerRef](#page-359-2) 0..1 [\[ECUC\\_Arti\\_00139\]](#page-359-3) [ArtiOsResourceClassStateRef](#page-360-2) 0..1 [\[ECUC\\_Arti\\_00140\]](#page-360-3)

<span id="page-358-2"></span>of this ArtiOsMessageContainerInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-358-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsMessageContainerInstanceValidRef

**Type** Reference to ArtiObjectInstanceParameter

(object is valid).

**Parent Container** [ArtiOsMessageContainerInstance](#page-354-1)

**stanceValidRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-358-0"></span>**10.4.15 ArtiOsResourceClass**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ArtiOsResourceClass

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Class** d

<span id="page-359-1"></span>**[ECUC\_Arti\_00138] Definition of EcucReferenceDef ArtiOsResourceClass**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsResourceClass.

**Post-build time** –

**Post-build time** –

<span id="page-359-3"></span>**[ECUC\_Arti\_00139] Definition of EcucReferenceDef ArtiOsResourceClassLocker**

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsResource

**Post-build time** –

**Post-build time** –

360 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Instance or ArtiOsIsrInstance.

<span id="page-359-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-359-2"></span>LockerRef in ArtiOsResourceInstances. This attribute indicates the locking ArtiOsTask

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsResourceClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

**GenericComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsResourceClassLockerRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsResourceClass](#page-358-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**Parent Container** [ArtiOsResourceClass](#page-358-1)

<span id="page-360-3"></span>**[ECUC\_Arti\_00140] Definition of EcucReferenceDef ArtiOsResourceClassState**

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsResource

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00137] Definition of EcucParamConfContainerDef ArtiOsResource**

**Post-build time** –

361 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

from integer to human readable "LOCKED" or "UNLOCKED".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-360-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-360-2"></span>StateRef in ArtiOsResourceInstances. This attribute represents the state of a resource ("LOCKED"/"UNLOCKED"). The ArtiObjectClassParameter does include the mapping

**Parameter Name** ArtiOsResourceClassStateRef **Parent Container** [ArtiOsResourceClass](#page-358-1)

**Type** Reference to ArtiObjectClassParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-360-0"></span>**10.4.16 ArtiOsResourceInstance**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** ArtiOsResourceInstance

**Description** Represents an instance of an ArtiOsResource object.

**Parameter Name Multiplicity ECUC ID**

[ArtiOsResourceInstancePriority](#page-361-0) 0..1 [\[ECUC\\_Arti\\_00141\]](#page-361-1) [ArtiOsResourceInstanceEcuCRef](#page-361-2) 0..1 [\[ECUC\\_Arti\\_00142\]](#page-361-3) [ArtiOsResourceInstanceGenericComponentInstanceRef](#page-362-0) 0..1 [\[ECUC\\_Arti\\_00143\]](#page-362-1) [ArtiOsResourceInstanceLockerRef](#page-362-2) 0..1 [\[ECUC\\_Arti\\_00145\]](#page-362-3) [ArtiOsResourceInstanceStateRef](#page-362-4) 0..1 [\[ECUC\\_Arti\\_00144\]](#page-362-5) [ArtiOsResourceInstanceValidRef](#page-363-1) 0..1 [\[ECUC\\_Arti\\_00146\]](#page-363-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

**Instance** d

<span id="page-361-1"></span>**[ECUC\_Arti\_00141] Definition of EcucStringParamDef ArtiOsResourceInstance**

**Description** This attribute has two components that state: that the RESOURCE is used by TASKs

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

362 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-361-3"></span>**[ECUC\_Arti\_00142] Definition of EcucReferenceDef ArtiOsResourceInstanceEcu**

<span id="page-361-0"></span>only or by TASKs and ISRs, and the priority that will be used when locking the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-361-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsResourceInstancePriority **Parent Container** [ArtiOsResourceInstance](#page-360-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsResourceInstanceEcuCRef

**Description** Refers to an EcuC OsResource that is beeing extended.

**Parent Container** [ArtiOsResourceInstance](#page-360-1)

**Type** Reference to [OsResource](#page-284-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

RESOURCE.

c

c

c

**CRef** d

**Priority** d

<span id="page-362-1"></span>**[ECUC\_Arti\_00143] Definition of EcucReferenceDef ArtiOsResourceInstance**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsResourceInstance.

**Post-build time** –

**Post-build time** –

<span id="page-362-3"></span>**[ECUC\_Arti\_00145] Definition of EcucReferenceDef ArtiOsResourceInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "locker"

**Post-build time** –

**Post-build time** –

<span id="page-362-5"></span>**[ECUC\_Arti\_00144] Definition of EcucReferenceDef ArtiOsResourceInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "state" of

<span id="page-362-4"></span>5

363 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-362-2"></span>of this ArtiOsResource.

<span id="page-362-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsResourceInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**GenericComponentInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsResourceInstanceLockerRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsResourceInstance](#page-360-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsResourceInstanceStateRef **Parent Container** [ArtiOsResourceInstance](#page-360-1)

this ArtiOsResource.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**StateRef** d

**LockerRef** d

**Parent Container** [ArtiOsResourceInstance](#page-360-1)

4

**Post-build time** –

**Post-build time** –

<span id="page-363-2"></span>**[ECUC\_Arti\_00146] Definition of EcucReferenceDef ArtiOsResourceInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

<span id="page-363-3"></span>**[ECUC\_Arti\_00182] Definition of EcucParamConfContainerDef ArtiOsSchedule**

364 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-363-1"></span>of this ArtiOsResourceInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-363-0"></span>**10.4.17 ArtiOsScheduleTableClass**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsResourceInstanceValidRef **Parent Container** [ArtiOsResourceInstance](#page-360-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**TableClass** d

**ValidRef** d

**Type** Reference to ArtiObjectInstanceParameter

<span id="page-364-0"></span>**Container Name** ArtiOsScheduleTableClass

**Description** Contains the layout of an ArtiOsScheduleTable object.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsScheduleTableClassCurrentStateRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsScheduleTableClass](#page-364-0)

[ArtiOsScheduleTableClassCurrentStateRef](#page-364-1) 0..1 [\[ECUC\\_Arti\\_00184\]](#page-364-2) [ArtiOsScheduleTableClassGenericComponentClassRef](#page-364-3) 0..1 [\[ECUC\\_Arti\\_00183\]](#page-364-4)

<span id="page-364-2"></span>**[ECUC\_Arti\_00184] Definition of EcucReferenceDef ArtiOsScheduleTableClass**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentScheduleTable StateInstance parameter including the state mapping.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** ArtiOsScheduleTableClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

<span id="page-364-4"></span>**[ECUC\_Arti\_00183] Definition of EcucReferenceDef ArtiOsScheduleTableClass**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsScheduleTableClass.

<span id="page-364-3"></span>5

365 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-364-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**CurrentStateRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**GenericComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parent Container** [ArtiOsScheduleTableClass](#page-364-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-365-2"></span>**[ECUC\_Arti\_00185] Definition of EcucParamConfContainerDef ArtiOsSchedule**

**Description** Represents an instance of an ArtiOsScheduleTable object, extending the EcuC Os

0..1 [\[ECUC\\_Arti\\_00191\]](#page-368-1)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-365-0"></span>**10.4.18 ArtiOsScheduleTableInstance**

**Container Name** ArtiOsScheduleTableInstance

[ArtiOsScheduleTableInstanceGenericComponentInstance](#page-368-0)

<span id="page-365-1"></span>ScheduleTable.

**Parameter Name Multiplicity ECUC ID**

[ArtiOsScheduleTableInstanceCoreRef](#page-366-0) 0..1 [\[ECUC\\_Arti\\_00186\]](#page-366-1) [ArtiOsScheduleTableInstanceCounterValueRef](#page-366-2) 0..1 [\[ECUC\\_Arti\\_00187\]](#page-366-3) [ArtiOsScheduleTableInstanceCurrentStateRef](#page-366-4) 0..1 [\[ECUC\\_Arti\\_00188\]](#page-366-5) [ArtiOsScheduleTableInstanceEcucRef](#page-367-0) 0..1 [\[ECUC\\_Arti\\_00189\]](#page-367-1) [ArtiOsScheduleTableInstanceExpiryTimeRef](#page-367-2) 0..1 [\[ECUC\\_Arti\\_00190\]](#page-367-3)

[ArtiOsScheduleTableInstanceNextEventRef](#page-368-2) 0..1 [\[ECUC\\_Arti\\_00224\]](#page-368-3) [ArtiOsScheduleTableInstanceNextExpiryPointRef](#page-369-0) 0..1 [\[ECUC\\_Arti\\_00192\]](#page-369-1) [ArtiOsScheduleTableInstanceNextScheduleTableRef](#page-369-2) 0..1 [\[ECUC\\_Arti\\_00193\]](#page-369-3)

366 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Value Configuration Class**

**TableInstance** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Ref](#page-368-0)

c

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-366-1"></span>**[ECUC\_Arti\_00186] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

<span id="page-366-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Refers to the ArtiHardwareCoreInstance on which this OsScheduleTable runs.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-366-3"></span>**[ECUC\_Arti\_00187] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the absolute

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-366-5"></span>**[ECUC\_Arti\_00188] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

<span id="page-366-4"></span>5

367 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

state" of this OsScheduleTable.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsScheduleTableInstanceCoreRef **Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Type** Reference to [ArtiHardwareCoreInstance](#page-325-1)

**Parameter Name** ArtiOsScheduleTableInstanceCounterValueRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsScheduleTableInstanceCurrentStateRef

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

<span id="page-366-2"></span>counter value.

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**stanceCoreRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**stanceCounterValueRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**stanceCurrentStateRef** d

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-367-1"></span>**[ECUC\_Arti\_00189] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

<span id="page-367-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-367-3"></span>**[ECUC\_Arti\_00190] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the expiry

<span id="page-367-2"></span>5

368 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**stanceExpiryTimeRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**stanceEcucRef** d

c

c

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsScheduleTableInstanceEcucRef **Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Parameter Name** ArtiOsScheduleTableInstanceExpiryTimeRef

time.

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Type** Reference to [OsScheduleTable](#page-286-2)

**Description** Refers to an EcuC OsScheduleTable that is beeing extended.

4

<span id="page-368-1"></span>**[ECUC\_Arti\_00191] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsScheduleTable

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-368-3"></span>**[ECUC\_Arti\_00224] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "next

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

369 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** ArtiOsScheduleTableInstanceGenericComponentInstanceRef

<span id="page-368-0"></span>Instance.

**Type** Reference to ArtiGenericComponentInstance

**Parameter Name** ArtiOsScheduleTableInstanceNextEventRef

<span id="page-368-2"></span>event".

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**stanceNextEventRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**stanceGenericComponentInstanceRef** d

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

<span id="page-369-0"></span>4

<span id="page-369-1"></span>**[ECUC\_Arti\_00192] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "next

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-369-3"></span>**[ECUC\_Arti\_00193] Definition of EcucReferenceDef ArtiOsScheduleTableIn-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "next

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

370 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsScheduleTableInstanceNextExpiryPointRef

expiry point".

**Parameter Name** ArtiOsScheduleTableInstanceNextScheduleTableRef

<span id="page-369-2"></span>schedule table".

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsScheduleTableInstance](#page-365-1)

**Scope / Dependency** scope: local

**stanceNextExpiryPointRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**stanceNextScheduleTableRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-370-0"></span>**10.4.19 ArtiOsSpinlockClass**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**GenericComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsSpinlockClass](#page-370-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-370-1"></span>**Container Name** ArtiOsSpinlockClass

**Description** Contains the layout of an ArtiOsSpinlock object.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsScheduleTableClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

[ArtiOsScheduleTableClassGenericComponentClassRef](#page-370-2) 0..1 [\[ECUC\\_Arti\\_00195\]](#page-370-3) [ArtiOsSpinlockClassCurrentOwnerTypeRef](#page-371-1) 0..1 [\[ECUC\\_Arti\\_00197\]](#page-371-2) [ArtiOsSpinlockClassCurrentStateRef](#page-371-3) 0..1 [\[ECUC\\_Arti\\_00196\]](#page-371-4)

**Class** d

<span id="page-370-4"></span>**[ECUC\_Arti\_00194] Definition of EcucParamConfContainerDef ArtiOsSpinlock**

<span id="page-370-3"></span>**[ECUC\_Arti\_00195] Definition of EcucReferenceDef ArtiOsScheduleTableClass**

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsSpinlockClass.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

371 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-370-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-371-2"></span>**[ECUC\_Arti\_00197] Definition of EcucReferenceDef ArtiOsSpinlockClassCurrent**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentSpinlockOwner TypeInstance parameter including the type mapping.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-371-3"></span>**Post-build time** –

<span id="page-371-4"></span>**[ECUC\_Arti\_00196] Definition of EcucReferenceDef ArtiOsSpinlockClassCurrent**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentSpinlockState Instance parameter including the state mapping.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-371-5"></span>**[ECUC\_Arti\_00198] Definition of EcucParamConfContainerDef ArtiOsSpinlockIn-**

372 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-371-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsSpinlockClassCurrentOwnerTypeRef

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiOsSpinlockClassCurrentStateRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsSpinlockClass](#page-370-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-371-0"></span>**10.4.20 ArtiOsSpinlockInstance**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsSpinlockClass](#page-370-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**stance** d

**StateRef** d

**OwnerTypeRef** d

<span id="page-372-0"></span>**Container Name** ArtiOsSpinlockInstance

**Description** Represents an instance of an ArtiOsSpinlock object, extending the EcuC OsSpinlock.

<span id="page-372-2"></span>**[ECUC\_Arti\_00199] Definition of EcucReferenceDef ArtiOsSpinlockInstanceCur-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the owner ID

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

373 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsSpinlockInstanceCurrentOwnerRef

**Type** Reference to ArtiObjectInstanceParameter

<span id="page-372-1"></span>(task or ISR2).

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[ArtiOsSpinlockInstanceCurrentOwnerRef](#page-372-1) 0..1 [\[ECUC\\_Arti\\_00199\]](#page-372-2) [ArtiOsSpinlockInstanceCurrentOwnerTypeRef](#page-373-0) 0..1 [\[ECUC\\_Arti\\_00200\]](#page-373-1) [ArtiOsSpinlockInstanceCurrentStateRef](#page-373-2) 0..1 [\[ECUC\\_Arti\\_00201\]](#page-373-3) [ArtiOsSpinlockInstanceEcuCRef](#page-374-0) 0..1 [\[ECUC\\_Arti\\_00202\]](#page-374-1) [ArtiOsSpinlockInstanceGenericComponentInstanceRef](#page-374-2) 0..1 [\[ECUC\\_Arti\\_00203\]](#page-374-3) [ArtiOsSpinlockInstanceLockingCoreRef](#page-375-2) 0..1 [\[ECUC\\_Arti\\_00204\]](#page-375-3)

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rentOwnerRef** d

c

c

<span id="page-373-1"></span>**[ECUC\_Arti\_00200] Definition of EcucReferenceDef ArtiOsSpinlockInstanceCur-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-373-0"></span>owner type" of this OsSpinlock.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-373-3"></span>**[ECUC\_Arti\_00201] Definition of EcucReferenceDef ArtiOsSpinlockInstanceCur-**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

374 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-373-2"></span>state" of this OsSpinlock.

**Parameter Name** ArtiOsSpinlockInstanceCurrentOwnerTypeRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsSpinlockInstanceCurrentStateRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**rentOwnerTypeRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**rentStateRef** d

c

c

<span id="page-374-1"></span>**[ECUC\_Arti\_00202] Definition of EcucReferenceDef ArtiOsSpinlockInstanceEcu**

<span id="page-374-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-374-3"></span>**[ECUC\_Arti\_00203] Definition of EcucReferenceDef ArtiOsSpinlockInstance**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsSpinlockInstance.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

375 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-374-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsSpinlockInstanceEcuCRef

**Description** Refers to an EcuC OsSpinlock that is beeing extended.

**Parameter Name** ArtiOsSpinlockInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**Type** Reference to [OsSpinlock](#page-297-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**GenericComponentInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**CRef** d

c

c

<span id="page-375-3"></span>**[ECUC\_Arti\_00204] Definition of EcucReferenceDef ArtiOsSpinlockInstance**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the current

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Arti\_00147] Definition of EcucParamConfContainerDef ArtiOsStackClass**

**Description** Contains the layout of an ArtiOsStack object. The ArtiOsStack object defines the memory area of any stack in the system.

**Post-build time** –

376 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

[ArtiOsStackClassGenericComponentClassRef](#page-376-2) 0..1 [\[ECUC\\_Arti\\_00149\]](#page-376-3)

<span id="page-375-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsSpinlockInstanceLockingCoreRef

**Type** Reference to ArtiObjectInstanceParameter

<span id="page-375-2"></span>locking core.

**Parent Container** [ArtiOsSpinlockInstance](#page-372-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** ArtiOsStackClass

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-375-0"></span>**10.4.21 ArtiOsStackClass**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**LockingCoreRef** d

<span id="page-376-3"></span>**[ECUC\_Arti\_00149] Definition of EcucReferenceDef ArtiOsStackClassGeneric**

<span id="page-376-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-376-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Refers to an ArtiGenericComponentClass that extends the ArtiOsStackClass.

**Post-build time** –

**Post-build time** –

**[ECUC\_Arti\_00148] Definition of EcucParamConfContainerDef ArtiOsStackIn-**

**Post-build time** –

377 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsStackClassGenericComponentClassRef

**Type** Reference to ArtiGenericComponentClass

**ComponentClassRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-376-0"></span>**10.4.22 ArtiOsStackInstance**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ArtiOsStackInstance

**Description** Represents an instance of an ArtiOsStack object.

**Parameter Name Multiplicity ECUC ID**

[ArtiOsStackInstanceDirection](#page-377-0) 0..1 [\[ECUC\\_Arti\\_00150\]](#page-377-1) [ArtiOsStackInstanceBaseAddressRef](#page-377-2) 0..1 [\[ECUC\\_Arti\\_00151\]](#page-377-3) [ArtiOsStackInstanceFillPatternRef](#page-378-0) 0..1 [\[ECUC\\_Arti\\_00152\]](#page-378-1) [ArtiOsStackInstanceGenericComponentInstanceRef](#page-378-2) 0..1 [\[ECUC\\_Arti\\_00153\]](#page-378-3) [ArtiOsStackInstanceSizeRef](#page-379-0) 0..1 [\[ECUC\\_Arti\\_00154\]](#page-379-1) [ArtiOsStackInstanceValidRef](#page-379-2) 0..1 [\[ECUC\\_Arti\\_00155\]](#page-379-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**stance** d

**Parent Container** [ArtiOsStackClass](#page-375-1)

<span id="page-377-1"></span>**[ECUC\_Arti\_00150] Definition of EcucStringParamDef ArtiOsStackInstanceDi-**

**Description** This attribute specifies the direction of stack growth and may have either "UP" or

**Post-build time** –

**Post-build time** –

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

378 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

memory area, regardless of the stack direction.

<span id="page-377-3"></span>**[ECUC\_Arti\_00151] Definition of EcucReferenceDef ArtiOsStackInstanceBase**

means growing from higher addresses to lower addresses.

<span id="page-377-0"></span>"DOWN" as its value. UP means growing from lower to higher addresses. DOWN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-377-2"></span>"baseaddress" of this ArtiOsStack. This attribute specifies the lowest address of stack

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**rection** d

**Parameter Name** ArtiOsStackInstanceDirection

**Parent Container** [ArtiOsStackInstance](#page-376-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsStackInstanceBaseAddressRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsStackInstance](#page-376-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**AddressRef** d

c

c

<span id="page-378-1"></span>**[ECUC\_Arti\_00152] Definition of EcucReferenceDef ArtiOsStackInstanceFillPat-**

<span id="page-378-0"></span>"fillpattern" of this ArtiOsStack. If the operating system fills the stack during

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-378-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

initialisation, this attribute specifies with which pattern the stack area is initialised. This allows the debugger to evaluate the maximum stack usage. For "stackdirection" "DOWN" the pattern starts at "baseaddress". For "stackdirection" "UP" the pattern starts at "baseaddress" + "size". If no pattern is used, this attribute must be omitted.

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the

**Post-build time** –

**Post-build time** –

<span id="page-378-3"></span>**[ECUC\_Arti\_00153] Definition of EcucReferenceDef ArtiOsStackInstanceGeneric**

**Description** Refers to an ArtiGenericComponentInstance that extends the ArtiOsStackInstance.

**Post-build time** –

**Post-build time** –

379 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name** ArtiOsStackInstanceFillPatternRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsStackInstanceGenericComponentInstanceRef

**Type** Reference to ArtiGenericComponentInstance

**Parent Container** [ArtiOsStackInstance](#page-376-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsStackInstance](#page-376-1)

**Multiplicity Configuration Class**

**ComponentInstanceRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**ternRef** d

<span id="page-379-1"></span>**[ECUC\_Arti\_00154] Definition of EcucReferenceDef ArtiOsStackInstanceSizeRef**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "size" of

**Post-build time** –

**Post-build time** –

<span id="page-379-3"></span>**[ECUC\_Arti\_00155] Definition of EcucReferenceDef ArtiOsStackInstanceValid**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

380 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

allocated for stack.

**Type** Reference to ArtiObjectInstanceParameter

<span id="page-379-0"></span>this ArtiOsStack. This attribute represents the size (in bytes) of the memory area

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-379-2"></span>of this ArtiOsStackInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsStackInstanceSizeRef **Parent Container** [ArtiOsStackInstance](#page-376-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsStackInstanceValidRef **Parent Container** [ArtiOsStackInstance](#page-376-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

c

**Ref** d

**[ECUC\_Arti\_00087] Definition of EcucParamConfContainerDef ArtiOsTaskClass**

<span id="page-380-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Contains the layout of an ARTI "OsTask" object, extending the EcuC OsTask.

**Post-build time** –

<span id="page-380-3"></span>**[ECUC\_Arti\_00077] Definition of EcucReferenceDef ArtiOsTaskClassClass**

<span id="page-380-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** ArtiOsTaskClassClassGenericComponentRef

**Type** Reference to ArtiGenericComponentClass

**Description** Refers to an ArtiGenericComponentClass that extends the OsTask.

**Post-build time** –

**Post-build time** –

381 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[ArtiOsTaskClassClassGenericComponentRef](#page-380-2) 0..1 [\[ECUC\\_Arti\\_00077\]](#page-380-3) [ArtiOsTaskClassContextRef](#page-381-0) 0..1 [\[ECUC\\_Arti\\_00100\]](#page-381-1) [ArtiOsTaskClassCurrentTaskStateRef](#page-381-2) 0..1 [\[ECUC\\_Arti\\_00068\]](#page-381-3) [ArtiOsTaskClassPriorityRef](#page-382-0) 0..1 [\[ECUC\\_Arti\\_00101\]](#page-382-1) [ArtiOsTaskClassStackRef](#page-382-2) 0..1 [\[ECUC\\_Arti\\_00102\]](#page-382-3)

<span id="page-380-0"></span>**10.4.23 ArtiOsTaskClass**

**Container Name** ArtiOsTaskClass

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**GenericComponentRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ArtiOsTaskClass](#page-380-1)

c

c

d

<span id="page-381-1"></span>**[ECUC\_Arti\_00100] Definition of EcucReferenceDef ArtiOsTaskClassContextRef**

**Description** ArtiOsTaskContextRef in ArtiOsTaskInstances. This attribute contains a reference to the context object that the task is currently using.

**Post-build time** –

**Post-build time** –

<span id="page-381-3"></span>**[ECUC\_Arti\_00068] Definition of EcucReferenceDef ArtiOsTaskClassCurrent**

**Description** Refers to the ArtiObjectClassParameter that defines the ArtiCurrentTaskStateInstance parameter including the task state mapping.

**Post-build time** –

**Post-build time** –

382 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-381-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-381-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsTaskClassContextRef

**Type** Reference to ArtiObjectClassParameter

**Parameter Name** ArtiOsTaskClassCurrentTaskStateRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsTaskClass](#page-380-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsTaskClass](#page-380-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**TaskStateRef** d

d

c

c

<span id="page-382-1"></span>**[ECUC\_Arti\_00101] Definition of EcucReferenceDef ArtiOsTaskClassPriorityRef**

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsTaskPriority

**Post-build time** –

**Post-build time** –

<span id="page-382-3"></span>**[ECUC\_Arti\_00102] Definition of EcucReferenceDef ArtiOsTaskClassStackRef** d

**Description** Refers to the ArtiObjectClassParameter that declares the attribute ArtiOsTaskStackRef

**Post-build time** –

**Post-build time** –

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

383 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

task is currently using.

<span id="page-382-0"></span>Ref in ArtiOsTaskInstances. This attribute represents the current priority of the TASK object. The current priority can be different from the static task priority as a result of priority ceiling protocol. The priority displayed is the priority as defined in the OsTask.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-382-2"></span>in ArtiOsTaskInstances. This attribute contains a reference to the stack object that the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsTaskClassPriorityRef

**Type** Reference to ArtiObjectClassParameter

**Parent Container** [ArtiOsTaskClass](#page-380-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsTaskClassStackRef

**Type** Reference to ArtiObjectClassParameter

**<SHORT-NAME>**ArtiOsTaskClass\_Conf**</SHORT-NAME>**

ArtiOs/ArtiOsTaskClass**</DEFINITION-REF>**

**Parent Container** [ArtiOsTaskClass](#page-380-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

ArtiOs/ArtiOsTaskClass/

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

c

ArtiOsTaskClassGenericComponentRef**</DEFINITION-REF>**

ArtiGenericComponentClass\_Vendor1Task**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-383-0"></span>**10.4.24 ArtiOsTaskInstance**

**Parent Container** [ArtiOs](#page-330-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ArtiOsTaskInstance

**stance** d

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

<span id="page-383-2"></span>**[ECUC\_Arti\_00090] Definition of EcucParamConfContainerDef ArtiOsTaskIn-**

**Description** Represents an instance of an ARTI "OsTask" object, extending the EcuC OsTask.

**Post-build time** –

384 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Parameter Name Multiplicity ECUC ID**

[ArtiOsTaskInstanceFunction](#page-384-0) 0..1 [\[ECUC\\_Arti\\_00089\]](#page-384-1) [ArtiOsTaskInstanceId](#page-384-2) 1 [\[ECUC\\_Arti\\_00092\]](#page-384-3) [ArtiOsTaskInstanceContextRef](#page-384-4) 0..1 [\[ECUC\\_Arti\\_00104\]](#page-384-5) [ArtiOsTaskInstanceCurrentActivationsRef](#page-385-0) 0..1 [\[ECUC\\_Arti\\_00105\]](#page-385-1) [ArtiOsTaskInstanceCurrentTaskStateRef](#page-385-2) 0..1 [\[ECUC\\_Arti\\_00069\]](#page-385-3) [ArtiOsTaskInstanceEcucRef](#page-386-0) 1 [\[ECUC\\_Arti\\_00088\]](#page-386-1) [ArtiOsTaskInstanceGenericComponentRef](#page-386-2) 0..1 [\[ECUC\\_Arti\\_00070\]](#page-386-3) [ArtiOsTaskInstancePriorityRef](#page-387-0) 0..1 [\[ECUC\\_Arti\\_00106\]](#page-387-1) [ArtiOsTaskInstanceStackRef](#page-387-2) 0..1 [\[ECUC\\_Arti\\_00107\]](#page-387-3) [ArtiOsTaskInstanceTimingProtectionLastTimeFrameRef](#page-388-0) 0..1 [\[ECUC\\_Arti\\_00214\]](#page-388-1) [ArtiOsTaskInstanceTimingProtectionUsedBudgetRef](#page-388-2) 0..1 [\[ECUC\\_Arti\\_00213\]](#page-388-3) [ArtiOsTaskInstanceValidRef](#page-389-1) 0..1 [\[ECUC\\_Arti\\_00103\]](#page-389-2)

<span id="page-383-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-384-1"></span>**[ECUC\_Arti\_00089] Definition of EcucFunctionNameDef ArtiOsTaskInstance**

<span id="page-384-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** This parameter represents the C function name of the task body.

**Post-build time** –

**Post-build time** –

<span id="page-384-3"></span>**[ECUC\_Arti\_00092] Definition of EcucIntegerParamDef ArtiOsTaskInstanceId** d

**Description** This parameter represents the "TaskID" as given by the OSEK OS, returned by Get

**Post-build time** –

<span id="page-384-5"></span>**[ECUC\_Arti\_00104] Definition of EcucReferenceDef ArtiOsTaskInstanceContext**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the ArtiOs

<span id="page-384-4"></span>5

385 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Context of this ArtiOsTask.

**Function** d

**Parameter Name** ArtiOsTaskInstanceFunction **Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsTaskInstanceId **Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsTaskInstanceContextRef

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Value Configuration Class**

<span id="page-384-2"></span>TaskID().

**Value Configuration Class**

c

c

**Ref** d

4

**Post-build time** –

**Post-build time** –

<span id="page-385-1"></span>**[ECUC\_Arti\_00105] Definition of EcucReferenceDef ArtiOsTaskInstanceCurrent**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

**Post-build time** –

**Post-build time** –

<span id="page-385-3"></span>**[ECUC\_Arti\_00069] Definition of EcucReferenceDef ArtiOsTaskInstanceCurrent**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "current

<span id="page-385-2"></span>5

386 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-385-0"></span>activations" of this task. This attribute specifies the number of current activations for the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstanceCurrentActivationsRef

task.

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstanceCurrentTaskStateRef

**Type** Reference to ArtiObjectInstanceParameter

state" of this task.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**TaskStateRef** d

**Multiplicity Configuration Class**

**Value Configuration Class**

**ActivationsRef** d

c

c

4

<span id="page-386-1"></span>**[ECUC\_Arti\_00088] Definition of EcucReferenceDef ArtiOsTaskInstanceEcucRef**

**Post-build time** –

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the OsTask.

**Post-build time** –

**Description** Refers to an ArtiGenericComponentInstance that extends the OsTask.

**Post-build time** –

**Post-build time** –

387 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-386-3"></span>**[ECUC\_Arti\_00070] Definition of EcucReferenceDef ArtiOsTaskInstanceGeneric**

**Value Configuration Class**

c

d

c

c

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**ComponentRef** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ArtiOsTaskInstanceEcucRef **Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Parameter Name** ArtiOsTaskInstanceGenericComponentRef

**Type** Reference to ArtiGenericComponentInstance

**Type** Reference to [OsTask](#page-300-1)

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-386-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-386-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-387-1"></span>**[ECUC\_Arti\_00106] Definition of EcucReferenceDef ArtiOsTaskInstancePriority**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "task

**Post-build time** –

**Post-build time** –

<span id="page-387-3"></span>**[ECUC\_Arti\_00107] Definition of EcucReferenceDef ArtiOsTaskInstanceStackRef**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the ArtiOs

**Post-build time** –

**Post-build time** –

388 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-387-2"></span>Stack of this ArtiOsTask.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-387-0"></span>priority" of this task.

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstancePriorityRef

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ArtiOsTaskInstanceStackRef

**Type** Reference to ArtiObjectInstanceParameter

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

d

c

<span id="page-388-1"></span>**[ECUC\_Arti\_00214] Definition of EcucReferenceDef ArtiOsTaskInstanceTiming**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the last time

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-388-3"></span>**[ECUC\_Arti\_00213] Definition of EcucReferenceDef ArtiOsTaskInstanceTiming**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the used

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

389 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-388-2"></span>budget related to the OsTask/OsTaskTimingProtection configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-388-0"></span>frame related to the OsTask/OsTaskTimingProtection configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ArtiOsTaskInstanceTimingProtectionLastTimeFrameRef

**Type** Reference to ArtiObjectInstanceParameter

**Parameter Name** ArtiOsTaskInstanceTimingProtectionUsedBudgetRef

**Type** Reference to ArtiObjectInstanceParameter

**ProtectionLastTimeFrameRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

**ProtectionUsedBudgetRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parent Container** [ArtiOsTaskInstance](#page-383-1)

<span id="page-389-2"></span>**[ECUC\_Arti\_00103] Definition of EcucReferenceDef ArtiOsTaskInstanceValidRef**

**Description** Refers to the ArtiObjectInstanceParameter that contains the evaluation for the "validity"

**Post-build time** –

**Post-build time** –

**<SHORT-NAME>**ArtiOsTaskInstance\_TaskHighPriority**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

ArtiGenericComponentInstance\_TaskHighPriority**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1EcucOs/

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-21-7).

390 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

ArtiOsTaskInstanceGenericComponentRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/Arti/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/Vendor1/Vendor1ArtiGeneric/

<span id="page-389-1"></span>of this ArtiOsTaskInstance. Every object declaration may contain a VALID attribute telling the debugger whether the object's attributes are currently valid. It may have an integer type of any size. Its possible values are 0 (invalid) and non zero (object is valid).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** ArtiOsTaskInstanceValidRef **Parent Container** [ArtiOsTaskInstance](#page-383-1)

**Type** Reference to ArtiObjectInstanceParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

ArtiOs/ArtiOsTaskInstance**</DEFINITION-REF>**

ArtiOsTaskInstanceEcucRef**</DEFINITION-REF>**

**Multiplicity Configuration Class**

**<ECUC-CONTAINER-VALUE>**

ArtiOs/ArtiOsTaskInstance/

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

ArtiOs/ArtiOsTaskInstance/

TaskHighPriority**</VALUE-REF> </ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

<span id="page-389-0"></span>**10.5 Published Information**

**<REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**Value Configuration Class**

d

c

<span id="page-390-0"></span>**11 Generation of the OS**

<span id="page-390-1"></span>**11.1 Read in configuration**

<span id="page-390-2"></span>**11.2 Consistency check**

that the generation is not performed.

consistency check of the current configuration.c

formation of a selectable configuration file.c

**Figure 11.1: Generation activities**

**[SWS\_Os\_00172]** dThe generator shall provide the user the ability of reading the in-

The conistency check can issue warnings or errors. Warnings mean that the generation is completed successfully, only indicating a not advisable configuration. Errors mean

**[SWS\_Os\_00173]** dThe generator shall provide the user the ability of performing a

391 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

**[SWS\_Os\_00050]** dIf service protection is required and [OsStatus](#page-279-0) is not equal to EXTENDED (all the associated error handling is provided), the consistency check shall

**[SWS\_Os\_00045]** dIf timing protection is configured together with OSEK OS Category

**[SWS\_Os\_00562]** dIf timing protection is configured together with [OsPreTaskHook](#page-267-4)

**[SWS\_Os\_00320]** dIf configured attributes do not match the configured scalability class (e.g. defining an execution time budget in Tasks or Category 2 ISRs and se-

**[SWS\_Os\_00311]** dIf [OsScalabilityClass](#page-278-0) is SC3 or SC4, or system is Multi-Core, AND a Task OR Category 2 ISR OR Counters OR Alarms OR ScheduleTables does not belong to exactly one OS-Application the consistency check shall issue an

**[SWS\_Os\_00361]** dIf [OsScalabilityClass](#page-278-0) is SC3 or SC4, or system is Multi-Core, AND a Category 1 ISR does not belong to exactly one trusted OS-Application the

**[SWS\_Os\_00177]** dIf [OsScalabilityClass](#page-278-0) is SC3 or SC4, or system is Multi-Core, AND an interrupt source that is used by the OS is assigned to an OS-Application, the

**[SWS\_Os\_00303]** dIf [OsAlarmIncrementCounter](#page-248-1) is configured as action on alarm expiry AND the alarm is driven directly or indirectly (a cyclic chain of alarm actions with [OsAlarmIncrementCounter](#page-248-1)) by that Counter, the consistency check shall issue a

**[SWS\_Os\_00328]** dIf [OsStatus](#page-279-0) is STANDARD and [OsScalabilityClass](#page-278-0) is SC3

**[SWS\_Os\_00343]** dIf [OsScalabilityClass](#page-278-0) is SC3 or SC4, or system is Multi-Core, AND a Task is referenced within a ScheduleTable object AND the OS-Application of the ScheduleTable has no access to the Task, the consistency check shall issue

392 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

1 interrupts, the consistency check shall issue a warning.c

or [OsPostTaskHook](#page-267-0) the consistency check shall issue a warning.c

lected scalability class is 1) the consistency check shall issue a warning.c

issue an error.c

error.c

warning.c

an error.c

consistency check shall issue an errorc

consistency check shall issue an error.c

or SC4 the consistency check shall issue an error.c

**[SWS\_Os\_00344]** dIf [OsScalabilityClass](#page-278-0) is SC3 or SC4, or system is Multi-Core, AND a Task is referenced within an alarm object AND the OS-Application of the alarm

**[SWS\_Os\_00440]** dIf a ScheduleTable has [OsScheduleTblSyncStrategy](#page-297-1) = IM-PLICIT and the [OsCounterMaxAllowedValue](#page-261-0)+1 of the associated Counter is not equal to the duration of the ScheduleTable then the consitency check shall issue an

**[SWS\_Os\_00461]** dIf [OsScalabilityClass](#page-278-0) is SC2, SC3 or SC4 AND Alarm Call-

**[SWS\_Os\_00850]** dIf [OsUseResScheduler](#page-280-0) is TRUE AND the configuration contains a resource called RES\_SCHEDULER, the generation tool shall ignore the configured

**[SWS\_Os\_00179]** dIf the consistency check of the read-in configuration file has not run free of errors, the generator shall not generate/configure the operating system.c

dThe generator shall generate a relocatable memory section containing the interrupt

**[SWS\_Os\_00370]** dThe generator shall print out information about timers used inter-

**[SWS\_Os\_00393]** dThe generator shall create conversation macros to convert counter ticks (given as argument) into real time. The format of the macro is OS\_TICKS2 <Unit>\_<Counter>(ticks) whereas <Unit> is one of NS (nanoseconds), US (microseconds), MS (milliseconds) or SEC (seconds) and <Counter> is the name of the

dThe OS code shall wrap each declaration of Task, ISR, trusted functions, alarm callbacks and hook functions with the Memory Mapping Allocation Keywords macros.

393 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

nally by the OS during generation (e.g. on console, list file).c

Counter; E.g. OS\_TICKS2MS\_MyCounter())c

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-30-17)

has no access to the Task, the consistency check shall issue an error.c

backs are configured the conistency check shall isuue an error.c

<span id="page-392-0"></span>**11.3 Generating operating system**

*Upstream requirements:* [SRS\\_Os\\_11019](#page-31-15)

error.c

RES\_SCHEDULER.c

<span id="page-392-2"></span>**[SWS\_Os\_00336]**

<span id="page-392-1"></span>**[SWS\_Os\_00815]**

vector table.c

<sup>1</sup> #define OS\_START\_SEC\_<sadm> <sup>2</sup> #include "Os\_MemMap.h"

<sup>6</sup> #define OS\_STOP\_SEC\_<sadm> <sup>7</sup> #include "Os\_MemMap.h"

[ryMappingCodeLocationRef](#page-257-2)).c

<sup>4</sup> < Task, ISR, trusted functions or hook functions declaration>

where <sadm> is the shortName of the SwAddrMethod if configured (e.g. in [OsMemo-](#page-257-2)

394 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

3

5

<span id="page-394-0"></span>**12 Application Notes**

ing or endless loops are not acceptable).

<span id="page-394-2"></span>**12.2 Providing Trusted Functions**

In OSEK OS, PreTask & PostTask Hooks run at the level of the OS with unrestricted access rights and therefore must be trusted. It is strongly recommended that these hook routines are only used during debugging and are not used in a final product.

When an OS-Application is killed the shutdown and startup hooks of the OS-Application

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

<sup>24</sup> /\* some implementation specific magic happens: the processor is

395 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<sup>19</sup> StatusType CallTrustedFunction( TrustedFunctionIndexType ix,

<sup>18</sup> \* mode. Note that the example is only a fragment! \*/

TrustedFunctionParameterRefType ref)

<span id="page-394-1"></span>**12.1 Hooks**

are not called.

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

/\* indirectly call target function based on the index \*/

void TRUSTED\_system\_service\_part2 (TrustedFunctionIndexType a,

/\* get parameters out of the structure (parameter1 and

/\* example is for parameter1 being an address and parameter2

else if(OSMEMORY\_IS\_WRITEABLE(CheckTaskMemoryAccess(task,parameter1

local\_struct.return\_value = system\_service\_part3(parameter1,

Note: Since the service of [CallTrustedFunction](#page-162-2) is very generic, it is needed to define a stub-interface which does the packing and unpacking of the arguments (as the example show). Depending on the implementation the stub interface may be (partly)

396 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

/\* example only for system\_service called from tasks \*/

 /\* system\_service\_part3() is now the function as it \* would be if directly called in a non-protected

/\* some implementation specific magic happens: the processor is

{

{

}

{

 } else {

 } }

return(E\_OK);

<span id="page-396-0"></span>**12.3 Software Components and OS-Applications**

configuration process must ensure that this is the case.

• Are not protected from each other at runtime

• Share the same protection boundary

<span id="page-396-1"></span>**12.4 Global Time Synchronization**

time provided by FlexRay in essentially two ways:

a ScheduleTable (implicit synchronization)

<span id="page-396-2"></span>**12.5 Working with FlexRay**

which transfer the information from the time source to the OS.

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

The OS currently assumes that the global time synchronization is done by the user (unless implicit synchronization is used). This allows maximum flexibility regarding the time source. For synchronization with e.g. FlexRay some glue code may be necessary

ScheduleTables in the AUTOSAR OS may be synchronized with a global (network)

397 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• Using the FlexRay interface's services for controlling timer interrupts related to global time to provide a "hardware" counter tick source to drive the processing of

• Using the FlexRay interface's service for accessing the current global time and passing this into the OS through the [SyncScheduleTable](#page-175-1) OS service call

In FlexRay time is presented as a tuple of a Cycle and a MacrotickOffset within the

In AUTOSAR OS a ScheduleTable is associated with an underlying Counter that has a notion of ticks. It is therefore possible to synchronize with either the Cycle or the tuple of Cycle/MacrotickOffset to give the resolution of synchronization required by the

If Cycle only resolution is required then an OS Counter object should be configured to have a [OsCounterMaxAllowedValue](#page-261-0) equal to the maximum number of Cycles. If Cycle/MacrotickOffset is required then an OS Counter object should be configured with a [OsCounterMaxAllowedValue](#page-261-0) of the maximum number of Cycles multiplied by the MacrotickOffset. This provides the OS with a time base against which a Schedule

Synchronization between the OS and an external global time source is provided by telling the OS the global time through the [SyncScheduleTable](#page-175-1) service call. This call takes a scalar parameter of [TickType](#page-21-43) so to interface this to FlexRay's representation of time a small conversion needs to be done. The following example assumes a Cycle

<sup>5</sup> SyncScheduleTable(Tbl, ((OSTIME(Cycle) <<16)+(OSTIME(Macrotick))));

Telling the ScheduleTable that GlobalTime can be done when the application detects that the FlexRay controller has lost synchronization with the network (by polling the controller sync status). The following code indicates how this can be used to force an associated ScheduleTable into the SCHEDULETABLE\_RUNNING state from the SCHED-

<sup>3</sup> if (FrIf\_GetSyncState(Controller, &CurrentSyncStatus) == E\_OK) {

Of course, other actions are possible here, like stopping the ScheduleTable, as best

398 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

of 255 with 65535 Macroticks per Cycle. [TickType](#page-21-43) is at least 24-bits wide.

<sup>3</sup> FrIf\_GetGlobalTime(Controller, &Cycle, &Macrotick);

cycle. Cycle is an 8-bit value and MacrotickOffset is a 16-bit value.

This section looks at the second option only.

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

fits user requirements.

Table can be synchronized.

<span id="page-398-0"></span>**12.6 Migration from OIL to XML**

tools during development.

<span id="page-398-1"></span>**12.7 Debug support**

holds the Resource)

running).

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

• For SchduleTables: Information about the name of the ScheduleTable, its mapping to the identifier, its current state and the next expiry point (if the table is

399 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

Application to whom the Task belongs (if existant) and the used stack.

known vendors support at least the import of existing OIL configurations.

considert for debug support (and may be published, e.g. in the BSWMD):

identifier, the associated hardware and the used stack(s).

and the possible cycle time shall be also published.

identifier, its associated alarms and the current counter value.

their (current) priority and (current) stack.

• For OS-Applications: Information about the name of the OS-Application, its mapping to the identifier, its current state and the memory sections assigned to it (if

User documentation should contain information about the implemeted debug features.

Peripheral protection requires configuration on the core level usually conditioned by a supervisor access. For this reason the task of the peripheral protection is assigned to

When using the memory protection unit, it is reasonable if two or more protected region descriptors are available for peripheral protection mechanism. The region descriptors shall be programmed to allow access to those peripherals the current OS-Application shall work with. The defined regions shall cover all memory mapped configuration registers for the periphiherals to be protected. The advantage of using the MPU is that the configuration is the same as for memory protection. One of the disadvantages of this method is that it could be impossilbe to cover all peripheral control registers with available MPU region descriptors. The number of such descriptors is typically low.

Beware that using this method may have implication to the linker file of the project

Second method is using a dedicated register protection schema. This method shall allow to precisely select peripherals for every OS Application. However the number of peripherals may make the register protection implementation rather bulky. Therefore it is advisable to reduce the number of protected peripherals to a reasonable value.

For both methods the configuration shall be placed into custom OS Application properties. The configuration shall be active when a Task (or ISR) of a particular OS

Inconsistencies may occur when an [OsApplication](#page-249-1) is terminated, depending on its

400 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• A notification from an asynchronous job started before the termination of [OsAp-](#page-249-1)

ARTI implements mechanisms to retrieve the described information (see [\[8\]](#page-21-46)).

<span id="page-399-0"></span>**12.8 Integration hints for peripheral protection**

- using dedicated peripheral protection units of the target MCU.

Peripheral protection may be implemented in two ways

memory protection is used).

the OS module.

- using MPU

software configuration.

Application is running.

state at the termination.

<span id="page-399-1"></span>**12.9 Termination of OS-Applications**

[plication](#page-249-1) can occur afterwards.

• An asynchronous memory read or write started before the termination of [OsAp-](#page-249-1)

• A requested mode or state to another [OsApplication](#page-249-1) (e.g. from a SW-C to A

Therefore special care needs to be taken by developers to avoid such inconsistencies and guaranty a correct behavior. This is especially true if an OS-Application is forcible

401 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

[plication](#page-249-1) can occur afterwards and may cause data inconsistency.

BSW) can lead to unsynchronized state machines.

terminated.

<span id="page-401-0"></span>**13 AUTOSAR Service implemented by the OS**

This chapter is an addition to the specification of the Operating System. Whereas the other parts of the specification define the behavior and the C-interfaces of the OS module, this chapter formally specifies the corresponding AUTOSAR Service in terms of the SWC Template. The interfaces described here will be visible on the VFB and are used by the RTE generator to create the glue code between the application software

The AUTOSAR Operating System is normally not used directly by SWCs. Even the other BSW modules which are below the RTE are using the BSW Scheduler to have access to OS services. The BSW Scheduler of course uses the OS to implement its

Nevertheless there is one case where it makes sense to allow SWCs access to ser-

Since the number of timers in an ECU is limited it make sense to share these units across several SWCs. The functionality of the timer services of the OS which are

• A service which calculates the time difference between the current timer value

• Both services will return real time values instead of ticks. This limits the access to the services to those counters which are counting time. Other counters e.g.

402 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

• A service to get the current value of a - hardware or software - Counter

<span id="page-401-1"></span>**13.1 Scope of this Chapter**

The following definitions are interpreted to be in

and a given (previouls read) timer value

counting errors or angles are not accessible.

The detailed port interface can be found in chapter [8.8.](#page-226-0)

<span id="page-401-4"></span>**13.3 Specification of the Ports and Port Interfaces**

ARPackage AUTOSAR/Services/Os

(SWC) and the OS.

<span id="page-401-2"></span>**13.1.1 Package**

<span id="page-401-3"></span>**13.2 Overview**

vices of the OS:

• Timer services

offered to the SWCs are:

features, e.g. critical sections.

The notation of possible error codes resulting from server calls follows the approach in the meta-model. It is a matter of the RTE specification [\[9\]](#page-21-47), how those error codes will

403 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

be passed via the actual API.

<span id="page-403-0"></span>**14 Outlook on Memory Protection Configuration**

ration might work.

<span id="page-403-1"></span>**14.1 Configuration Approach**

of *Specification of Memory Mapping* [[\[11\]](#page-21-49)], Version 1.0.1).

the specification mentioned above.

section (Task/ISR or OS-Application) in separate files.

data, and one segment for code.

As stated before, memory protection configuration is not standardized yet. Nevertheless it seems helpful to contribute a recommendation in this chapter, how the configu-

Both, SW-Components and BSW modules, map code and variables to dedicated, disjoined memory sections (see meta-class *ObjectFileSection* in chapter 7.3 of *Software Component Template* [[\[10\]](#page-21-48)], Version 2.0.1, and *module specific sections* in chapter 8.2

This essential precondition (avoid an inseparable conglomeration of variables in the default section) can be used to support configuration of memory protection domains:

number of output sections for data in a file (to be used in the linker file).

• The generator can save for each OS-Application a (processor-specific) maximum

• The generator can uniquely identify the address spaces of the data output sections with symbols using the naming convention (see *memory allocation keywords* \_STOP\_SEC\_VAR and \_START\_SEC\_VAR for start and stop symbols) in

The input data sections in the object files of an OS-Application can then be assigned to the output sections (with potential tool support). Usually, this is one segment for global

To archieve portability, the user shall group all variables belonging to a private data

404 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-404-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_-

RS\_Arti\_00035, RS\_Arti\_00036, RS\_Arti\_00037

405 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

dThese requirements are not applicable to this specification.c

BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_- 00384, SRS\_BSW\_00375, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00337, SRS\_BSW\_- 00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_- 00437, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_- 00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00403, SRS\_BSW\_00416, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_- 00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_- 00472, SRS\_BSW\_00478, SRS\_BSW\_00490, SRS\_BSW\_00492, RS\_Arti\_00008, RS\_Arti\_00025, RS\_Arti\_00039, RS\_Arti\_00040, RS\_Arti\_00041, RS\_Arti\_00042, RS\_Arti\_04085, RS\_Arti\_04086, RS\_Arti\_04087, RS\_Arti\_04089, RS\_Arti\_04090, RS\_Arti\_04101, RS\_Arti\_04143, RS\_Arti\_04145, RS\_Arti\_00038, RS\_Arti\_00028,

**[SWS\_Os\_NA\_00767]**

<span id="page-405-0"></span>**B History of Constraints and Specification Items**

[\[ECUC\\_Arti\\_00182\]](#page-363-3) [\[ECUC\\_Arti\\_00183\]](#page-364-4) [\[ECUC\\_Arti\\_00184\]](#page-364-2) [\[ECUC\\_Arti\\_00185\]](#page-365-2) [\[ECUC\\_Arti\\_00186\]](#page-366-1) [\[ECUC\\_Arti\\_00187\]](#page-366-3) [\[ECUC\\_Arti\\_00188\]](#page-366-5) [\[ECUC\\_Arti\\_00189\]](#page-367-1) [\[ECUC\\_Arti\\_00190\]](#page-367-3) [\[ECUC\\_Arti\\_00191\]](#page-368-1) [\[ECUC\\_Arti\\_00192\]](#page-369-1) [\[ECUC\\_Arti\\_00193\]](#page-369-3) [\[ECUC\\_Arti\\_00194\]](#page-370-4) [\[ECUC\\_Arti\\_00195\]](#page-370-3) [\[ECUC\\_Arti\\_00196\]](#page-371-4) [\[ECUC\\_Arti\\_00197\]](#page-371-2) [\[ECUC\\_Arti\\_00198\]](#page-371-5) [\[ECUC\\_Arti\\_00199\]](#page-372-2) [\[ECUC\\_Arti\\_00200\]](#page-373-1) [\[ECUC\\_Arti\\_00201\]](#page-373-3) [\[ECUC\\_Arti\\_00202\]](#page-374-1) [\[ECUC\\_Arti\\_00203\]](#page-374-3) [\[ECUC\\_Arti\\_00204\]](#page-375-3) [\[ECUC\\_Arti\\_00211\]](#page-351-5) [\[ECUC\\_Arti\\_00212\]](#page-352-1) [\[ECUC\\_Arti\\_00213\]](#page-388-3) [\[ECUC\\_Arti\\_00214\]](#page-388-1) [\[ECUC\\_Arti\\_00224\]](#page-368-3)

[\[ECUC\\_Arti\\_00071\]](#page-330-2) [\[ECUC\\_Arti\\_00086\]](#page-349-4) [\[ECUC\\_Arti\\_00090\]](#page-383-2) [\[ECUC\\_Os\\_00044\]](#page-276-4) [\[ECUC\\_Os\\_00114\]](#page-249-4) [\[SWS\\_Os\\_00106\]](#page-82-2) [\[SWS\\_Os\\_00244\]](#page-83-4) [\[SWS\\_Os\\_00258\]](#page-182-1) [\[SWS\\_-](#page-182-3) [Os\\_00287\]](#page-182-3) [\[SWS\\_Os\\_00364\]](#page-164-2) [\[SWS\\_Os\\_00467\]](#page-68-6) [\[SWS\\_Os\\_00502\]](#page-59-3) [\[SWS\\_Os\\_00506\]](#page-82-5) [\[SWS\\_Os\\_00538\]](#page-223-5) [\[SWS\\_Os\\_00563\]](#page-164-1) [\[SWS\\_Os\\_00773\]](#page-152-6) [\[SWS\\_Os\\_00784\]](#page-155-7) [\[SWS\\_-](#page-156-8)

[ECUC\_Os\_00120] [SWS\_Os\_00111] [SWS\_Os\_00365] [SWS\_Os\_00459] [SWS\_- Os\_00497] [SWS\_Os\_00498] [SWS\_Os\_00501] [SWS\_Os\_00503] [SWS\_Os\_00508] [SWS\_Os\_00547] [SWS\_Os\_00548] [SWS\_Os\_00555] [SWS\_Os\_00557] [SWS\_-

406 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-405-1"></span>**B.1 Differences between R23-11 and R24-11**

[\[ECUC\\_Os\\_00410\]](#page-277-2) [\[SWS\\_Os\\_00863\]](#page-82-1) [\[SWS\\_Os\\_91028\]](#page-204-4)

<span id="page-405-3"></span>**B.1.2 Changed Specification Items in R24-11**

[Os\\_00787\]](#page-156-8) [\[SWS\\_Os\\_00788\]](#page-157-4) [\[SWS\\_Os\\_91026\]](#page-206-4)

<span id="page-405-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Os\_00564] [SWS\_Os\_91029]

none

none

<span id="page-405-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-405-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-405-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-406-0"></span>**B.1.6 Deleted Constraints in R24-11**

<span id="page-406-1"></span>**B.2 Differences between R22-11 and R23-11**

[\[SWS\\_Os\\_00859\]](#page-320-2) [\[SWS\\_Os\\_00860\]](#page-84-2) [\[SWS\\_Os\\_00861\]](#page-237-4) [\[SWS\\_Os\\_00862\]](#page-238-2) [\[SWS\\_-](#page-204-5)

[\[SWS\\_Os\\_00261\]](#page-160-4) [\[SWS\\_Os\\_00287\]](#page-182-3) [SWS\_Os\_00548] [\[SWS\\_Os\\_00566\]](#page-37-4) [\[SWS\\_-](#page-87-4) [Os\\_00573\]](#page-87-4) [\[SWS\\_Os\\_00675\]](#page-185-3) [\[SWS\\_Os\\_00798\]](#page-161-2) [\[SWS\\_Os\\_00820\]](#page-209-3) [\[SWS\\_Os\\_00822\]](#page-216-4)

407 of 407 Document ID 34: AUTOSAR\_CP\_SWS\_OS

<span id="page-406-2"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-406-3"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-406-4"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_Os\\_CONSTR\\_00001\]](#page-151-3) [\[SWS\\_Os\\_CONSTR\\_00002\]](#page-151-4)

[\[SWS\\_Os\\_00826\]](#page-151-2) [\[SWS\\_Os\\_91025\]](#page-135-1)

[SWS\_Os\_00821] [SWS\_Os\_00823]

<span id="page-406-5"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-406-6"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-406-7"></span>**B.2.6 Deleted Constraints in R23-11**

none

[Os\\_91034\]](#page-204-5)

none

none