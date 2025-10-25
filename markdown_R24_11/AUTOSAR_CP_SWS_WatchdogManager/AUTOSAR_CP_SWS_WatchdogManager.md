**Document Title** Specification of Watchdog

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 80

Manager

**Document Change History**

• Fixed uptraces to SRS ModeManagement

• Editorial changes

• Editorial changes

• Editorial changes

feature to obsolete

multiple main functions

[port](#page-106-0)

5

1 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• Resolved inconsistency regarding determination of Supervised Entity ID values, between SWS WdgM and TPS

• Set "Partition Restart / Shutdown"

• Removed the redundant parameter [WdgMDemStoppedSupervisionRe-](#page-106-0)

• Extended to support supervision for

Clustered Software Architecture (Classic Platform Flexibility), incl. support of

• Clarified the meaning of thresholds

• Updated the structure and tables of the

• Enhancement of Deadline Supervision

• Correction/Clarification of supervision Algorithms and their configurations

• Clarification of startup behavior (incl. failed [WdgIf\\_SetMode](#page-88-0) during init)

• Corrected/Changed/added Error Codes

• Changed Document Status from Final to

[WdgMDeadlineMin](#page-129-0) and [WdgMDeadlineMax](#page-128-0)

• Editorial/Minor Corrections

and other editorial issues

• EcuPartition vs. OSApplication

• Correction in development errors.

• Renaming of default error to

• Deprecated features removed

• Service interfaces modified/corrected

• Debugging support marked as obsolete

• Fixed handling of development errors.

• Reformulated some requirements to

• Introduced modeling of system services

• Removed duplicate type definitions

development errors.

• Several minor fixes.

• Several minor fixes

constraints

5

2 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• Minor corrections

published

• Header File cleanup

• Editorial changes

to support timeout detection

error sections

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Addition of the OS counters for deadline

• Fixed data types for Supervised Entity

• Several minor corrections throughout the

and [Checkpoints](#page-14-0) (uint16)

• Minor fixes (mode switching, dependencies to other modules)

• Quality corrections in the document (e.g.formatting of requirements)

• Removed chapter(s) on change

• Reworked according to the new

• New indexing scheme for requirements

• Minor corrections in Specification of the

• Clarification in Deadline Supervision

• Added a method to read after restart

4

monitoring

document

• Editorial changes

documentation

SWS\_BSWGeneral

Ports and Port Interfaces

• Include file structure changed.

which SE caused the reset: [WdgM\\_GetFirstExpiredSEID](#page-85-0).

• Streamlined the used terms

• Corrected several bugs

traceability

chapters

5

3 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• New template with requirements

• Reorganized the structure of some

• Clarified ambigous statements and resolved contradicting ones

• Provided more details what WdgM functions do and in which sequence

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• New concept of windowed watchdogs

• Split of the supervision status into local

• New supervision functions, Logical Supervision and Deadline Supervision

and global supervision status

• New concept for activation and deactivation of supervision

• New concept of Defensive Behavior

• Added GPT as activation source for

• Restructure module configuration

• Generated configuration from Meta

• Document meta information extended

• New chapter "Specification of the ports and port interfaces" added from "AUTOSAR Services" document

• New featured added added : active reset

triggering of the Watchdog Driver added

• Default mode for the Watchdog Manager

5

• Small layout adaptations made

• New behavior of Deinit function :

when SetMode service fails

• Legal disclaimer revise

• Release notes added

as optional behavior

operating during Startup, Shutdown and

• Generated APIs from BSW UML module

• New failure recovery concept for partition (application) restart

• Legal disclaimer revised

• Legal disclaimer revised

• Extended mode concept

Sleep

Model

4

Administration

Administration

Administration

Administration

5

4 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

4

• "Advice for users" revised

• "Revision Information" added

4

Administration • Initial Release

5 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-14-1) 15

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-21-0) 22

[7 Functional specification](#page-25-0) 26

7 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[7.1 Interaction of Supervision Functions](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [7.1.1 Overview](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Local Supervision Status](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [7.1.3 Global Supervision Status](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.2 Supervision Functions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.1 Alive Supervision](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2.1.1 Alive Supervision Configuration](#page-39-1) . . . . . . . . . . . . 40 [7.2.1.2 Alive Supervision Algorithm](#page-41-0) . . . . . . . . . . . . . . 42 [7.2.2 Deadline Supervision](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [7.2.2.1 Deadline Supervision Configuration](#page-42-1) . . . . . . . . . . 43 [7.2.2.2 Deadline Supervision Algorithm](#page-44-0) . . . . . . . . . . . . 45 [7.2.3 Logical Supervision](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [7.2.3.1 Logical Supervision Configuration](#page-47-1) . . . . . . . . . . . 48 [7.2.3.2 Logical Supervision Algorithm](#page-49-0) . . . . . . . . . . . . . 50

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations and conditions of use](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 File Structure](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1 Code File Structure](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2 Version Check](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[1.1 Supervised Entities and](#page-10-1) Checkpoints . . . . . . . . . . . . . . . . . . 11 [1.2 Interaction of Supervision Mechanisms](#page-11-0) . . . . . . . . . . . . . . . . . . 12 [1.3 Supervision Functions](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.3.1 Alive Supervision](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.3.2 Deadline Supervision](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . 12 [1.3.3 Logical Supervision](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [1.4 Watchdog Handling](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.5 Error Handling](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.5.1 Error Handling in the Supervised Entity](#page-13-0) . . . . . . . . . . . . 14 [1.5.2 Reset by Hardware Watchdog](#page-13-1) . . . . . . . . . . . . . . . . . 14 [1.5.3 Immediate MCU Reset](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.3 Error Handling / Failure Recovery](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54 [7.3.1 RTE Mode Mechanism Notifications](#page-53-1) . . . . . . . . . . . . . . 54 7.3.2 Report to DEM in [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-53-2) . . . . 54 [7.3.3 Not Setting the Watchdog Trigger Condition](#page-54-0) . . . . . . . . . . 55 [7.3.4 MCU Reset](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.4 Watchdog Handling](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.4.1 Support for Multiple Watchdog Instances](#page-55-1) . . . . . . . . . . . 56 [7.4.2 Setting the Trigger Conditions](#page-55-2) . . . . . . . . . . . . . . . . . 56 [7.5 Switching Modes](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.5.1 Effect on Supervision Status](#page-57-1) . . . . . . . . . . . . . . . . . . 58 [7.5.2 Effect on Watchdogs](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . 58 [7.5.3 Watchdog Handling during Sleep](#page-58-0) . . . . . . . . . . . . . . . . 59 [7.6 Watchdog Manager Configuration](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [7.6.1 Mode-independent Supervision Settings](#page-59-1) . . . . . . . . . . . 60 [7.6.1.1 Supervised Entity](#page-59-2) . . . . . . . . . . . . . . . . . . . . 60 [7.6.1.2 Logical Supervision of](#page-60-0) Internal Graphs . . . . . 61

[7.6.2 Mode-Dependent Parameters](#page-61-0) . . . . . . . . . . . . . . . . . 62 [7.6.2.1 Mode](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.2.2 Logical Supervision of](#page-61-2) External Graphs . . . . . 62 [7.6.2.3 Alive Supervision](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [7.6.2.4 Deadline Supervision](#page-63-1) . . . . . . . . . . . . . . . . . . 64

[Connector \(SwCluC\)](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.1 Software Architectural Assumptions and Constraints](#page-64-1) . . . . . 65 [7.7.2 Configuration Aspects](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . 66 [7.7.2.1 Configuration for](#page-66-0) Cross-Cluster External

[7.8 Error Classification](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.1 Development Errors](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.2 Runtime Errors](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.8.3 Production Errors](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.8.4 Extended Production Errors](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [7.9 Security Events](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[8 API specification](#page-70-0) 71

[8.1 Imported types](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.2 Type definitions](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 8.2.1 [WdgM\\_ConfigType](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . 72

[8.3 Function definitions](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 8.3.1 [WdgM\\_Init](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 8.3.2 [WdgM\\_DeInit](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 8.3.3 [WdgM\\_GetVersionInfo](#page-75-0) . . . . . . . . . . . . . . . . . . . . 76 8.3.4 [WdgM\\_SetMode](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77 8.3.5 [WdgM\\_GetMode](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 8.3.6 [WdgM\\_CheckpointReached](#page-79-0) . . . . . . . . . . . . . . . . . 80 8.3.7 [WdgM\\_GetLocalStatus](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82

8 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[Graph](#page-66-0)s . . . . . . . . . . . . . . . . . . . . . . . . . 67

[7.7 Support for Clustered Software Architecture using Software Cluster](#page-64-0)

8.3.8 [WdgM\\_GetGlobalStatus](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 8.3.9 [WdgM\\_PerformReset](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 8.3.10 [WdgM\\_GetFirstExpiredSEID](#page-85-1) . . . . . . . . . . . . . . . . 86

[8.4 Callback notifications](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.5 Scheduled functions](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 8.5.1 [WdgM\\_MainFunction](#page-86-2) . . . . . . . . . . . . . . . . . . . . . 87

[8.6 Expected interfaces](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.1 Mandatory interfaces](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.2 Optional interfaces](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.6.3 Configurable interfaces](#page-89-1) . . . . . . . . . . . . . . . . . . . . . 90 [8.7 Service Interfaces](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.7.1 Ports and Port Interface for Supervision](#page-91-0) . . . . . . . . . . . . 92 [8.7.1.1 General Approach](#page-91-1) . . . . . . . . . . . . . . . . . . . 92 [8.7.1.2 Data Types](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . 92 [8.7.1.3 Port Interfaces](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.7.1.4 Service Ports](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [8.7.1.5 Error Codes](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . 98 [8.7.2 Ports and Port Interface for Status Reporting](#page-97-1) . . . . . . . . . 98 [8.7.2.1 General Approach](#page-97-2) . . . . . . . . . . . . . . . . . . . 98 [8.7.2.2 Data Types](#page-97-3) . . . . . . . . . . . . . . . . . . . . . . . 98 [8.7.2.3 Port Interfaces](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [8.7.2.4 Mode Ports](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102

[9 Sequence diagrams](#page-104-0) 105

[10 Configuration specification](#page-105-0) 106

9 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[9.1 Initialization](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

[10.1 Parameter Differentiation](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.1.1 Static Configuration Parameters](#page-105-2) . . . . . . . . . . . . . . . . 106 [10.1.2 Runtime Configuration Parameters](#page-105-3) . . . . . . . . . . . . . . . 106 [10.1.3 Precompile Options](#page-105-4) . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2 Containers and configuration parameters](#page-105-5) . . . . . . . . . . . . . . . . . 106 [10.2.1 Configuration Variants](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.2](#page-106-2) WdgM . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 10.2.3 [WdgMGeneral](#page-106-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 10.2.4 [WdgMSupervisedEntity](#page-111-0) . . . . . . . . . . . . . . . . . . . 112 10.2.5 [WdgMCheckpoint](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116 10.2.6 [WdgMInternalTransition](#page-116-0) . . . . . . . . . . . . . . . . . 117 10.2.7 [WdgMWatchdog](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . 119 10.2.8 [WdgMConfigSet](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . 120 10.2.9 [WdgMDemEventParameterRefs](#page-121-0) . . . . . . . . . . . . . . . 122 10.2.10 [WdgMMode](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 10.2.11 [WdgMAliveSupervision](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 10.2.12 [WdgMDeadlineSupervision](#page-128-1) . . . . . . . . . . . . . . . . . 129 10.2.13 [WdgMExternalLogicalSupervision](#page-130-0) . . . . . . . . . . . 131 10.2.14 [WdgMExternalTransition](#page-133-0) . . . . . . . . . . . . . . . . . 134 10.2.15 [WdgMTrigger](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 135

10.2.16 [WdgMLocalStatusParams](#page-136-0) . . . . . . . . . . . . . . . . . . 137 10.2.17 [WdgMMainFunction](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . 139 10.2.18 [WdgMMainFunctionModeProps](#page-139-0) . . . . . . . . . . . . . . . 140 10.2.19 [WdgMCrossClusterTransition](#page-141-0) . . . . . . . . . . . . . . 142 10.2.20 [WdgMTransitionProxy](#page-144-0) . . . . . . . . . . . . . . . . . . . . 145 10.2.21 [WdgMBaseSocket](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . 145

[10.3 Published Information](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 147

[A.1 Scenario A](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [A.2 Scenario B](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150

[A Example Implementation of Alive Supervision Algorithm](#page-147-0) 148

[B Not applicable requirements](#page-151-0) 152

[C Change history of AUTOSAR traceable items](#page-152-0) 153

10 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[lease R24-11](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [C.1.1 Added Specification Items in R24-11](#page-152-2) . . . . . . . . . . . . . . 153 [C.1.2 Changed Specification Items in R24-11](#page-152-3) . . . . . . . . . . . . 153 [C.1.3 Deleted Specification Items in R24-11](#page-152-4) . . . . . . . . . . . . . 153 [C.1.4 Added Constraints in R24-11](#page-152-5) . . . . . . . . . . . . . . . . . . 153 [C.1.5 Changed Constraints in R24-11](#page-152-6) . . . . . . . . . . . . . . . . 153 [C.1.6 Deleted Constraints in R24-11](#page-152-7) . . . . . . . . . . . . . . . . . 153

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-152-1)

<span id="page-10-0"></span>**1 Introduction and functional overview**

dardized basic software architecture of AUTOSAR.

The Watchdog Manager provides three mechanisms:

<span id="page-10-1"></span>**1.1 Supervised Entities and [Checkpoints](#page-14-0)**

CDD instance depending on the choice of the developer.

Watchdog Manager when they have reached a [Checkpoint](#page-14-0).

the triggering of hardware watchdog entities.

recover from this failure.

quence.

The Watchdog Manager is a basic software module at the service layer of the stan-

The Watchdog Manager is able to supervise the program execution abstracting from

The Watchdog Manager supervises the execution of a configurable number of so-called Supervised Entities. When it detects a violation of the configured temporal and/or logical constraints on program execution, it takes a number of configurable actions to

1. Alive Supervision – for supervision of timing of periodic software

2. Deadline Supervision – for supervision of timing of aperiodic software

3. Logical Supervision – for supervision of the correctness of the execution se-

The Watchdog Manager supervises the execution of software. The logical units of supervision are Supervised Entities. There is no fixed relationship between Supervised Entities and the architectural building blocks in AUTOSAR, i.e., SW-Cs, CDDs, RTE, BSW modules, but typically a Supervised Entity may represent one SW-C Prototype or one or more Runnable Entities within a SW-C Prototype, a BSW module instance or

Important places in a Supervised Entity are defined as [Checkpoints](#page-14-0). The code of Supervised Entities is interlaced with the calls of Watchdog Manager that report to the

Each Supervised Entity has one or more [Checkpoints](#page-14-0). The [Checkpoints](#page-14-0) and Transitions between the [Checkpoints](#page-14-0) of a Supervised Entity form a [Graph](#page-15-0). This [Graph](#page-15-0) is called [Internal Graph](#page-15-1). Moreover, [Checkpoints](#page-14-0) from different Supervised Entities may also be connected by External Transition, forming an [External Graph](#page-15-2).

A [Graph](#page-15-0) may have one or more Initial [Checkpoints](#page-14-0) and one or more Final [Check](#page-14-0)[points](#page-14-0). Any sequence of starting with any Initial [Checkpoint](#page-14-0) and finishing with any Final [Checkpoint](#page-14-0) is [correct](#page-25-3) (assuming that the [Checkpoints](#page-14-0) belong to the same

Within the Watchdog Manager configurations, it is possible to configure the required

11 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

There can be several [External Graphs](#page-15-2) in each Watchdog Manager Mode.

[Graph](#page-15-0)). After the Final [Checkpoint](#page-14-0), any Initial [Checkpoint](#page-14-0) can be reported.

timing of [Checkpoints](#page-14-0) as well as the allowed External and Internal [Graphs](#page-15-0).

At runtime, Watchdog Manager verifies if the configured [Graphs](#page-15-0) are executed. This is called Logical Supervision. Watchdog Manager also verifies the timing of [Check](#page-14-0)[points](#page-14-0) and Transitions. The mechanism for periodic [Checkpoints](#page-14-0) is called Alive

The granularity of [Checkpoints](#page-14-0) is not fixed by the Watchdog Manager. Few coarsegrained [Checkpoints](#page-14-0) limit the detection abilities of the Watchdog Manager. For example, if an application SW-C only has one [Checkpoint](#page-14-0) that indicates that a cyclic Runnable has been started, then the Watchdog Manager is only capable of detecting that this Runnable is re-started and check the timing constraints. In contrast, if that SW-C has [Checkpoints](#page-14-0) at each block and branch in the Runnable the Watchdog Manager may also detect failures in the control flow of that SW-C. High granularity of [Checkpoints](#page-14-0) causes a complex and large configuration of the Watchdog Manager.

The three supervision mechanisms supervise each Supervised Entity. A Supervised Entity may have one, two or three mechanisms enabled. Based on the results from each of enabled mechanisms, the status of the Supervised Entity (called Local Super-

When the status of each Supervised Entity is determined, then based on each Local Supervision Status, the status of the whole MCU is determined (called Global Super-

Periodic Supervised Entities have constraints on the number of times they are executed within a given time span. By means of Alive Supervision, Watchdog Manager checks periodically if the [Checkpoints](#page-14-0) of a Supervised Entity have been reached within the given limits. This means that Watchdog Manger checks if a Supervised Entity is run

Aperiodic or episodical Supervised Entities have individual constraints on the timing between two [Checkpoints](#page-14-0). By means of Deadline Supervision, Watchdog Manager checks the timing of transitions between two [Checkpoints](#page-14-0) of a Supervised Entity. This means that Watchdog Manager checks if some steps in a Supervised Entity take a time that is within the configured minimum and maximum values. Watchdog Manager

12 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Supervision and for aperiodic [Checkpoints](#page-14-0) it is called Deadline Supervision.

<span id="page-11-0"></span>**1.2 Interaction of Supervision Mechanisms**

vision Status) is computed.

<span id="page-11-2"></span>**1.3.1 Alive Supervision**

<span id="page-11-1"></span>**1.3 Supervision Functions**

not too frequently or not too rarely.

also detects no arrival to the second [Checkpoint](#page-14-0).

<span id="page-11-3"></span>**1.3.2 Deadline Supervision**

vision Status).

Logical Supervision is a fundamental technique for checking the [correct](#page-25-3) execution of embedded system software. Please refer to the safety standards (IEC 61508 [\[1\]](#page-16-3) or

Logical Supervision focuses on control flow errors, which cause a divergence from the valid (i.e. coded/compiled) program sequence during the error-free execution of the application. An [incorrect](#page-25-4) control flow occurs if one or more program instructions are processed either in the [incorrect](#page-25-4) sequence or are not even processed at all. Control flow errors can lead to data corruption, microcontroller resets, or fail-silence

For the [Control Flow Graph](#page-15-3) this implies that every time the Supervised Entity reports a new [Checkpoint](#page-14-0), it must be verified that there is a Transition configured be-

Watchdog Manager communicates with Watchdog Interface to control the hardware

In contrast to versions before R4.0.1, the Watchdog Manager is no longer responsible for triggering the hardware watchdog via the Watchdog Interface and the Watchdog Driver. Instead, the Watchdog Manager reports via the Watchdog Interface a triggering condition to the Watchdog Driver. The Watchdog Driver is then responsible for triggering the hardware watchdog with the right timing for as long as the condition is true. The triggering condition is a counter value that the Watchdog Manager sets cyclically. The Watchdog Driver decrements this counter every time it triggers the hardware watchdog. When the counter reaches 0, the Watchdog Driver stops triggering the hardware watchdog. Therefore, when the Watchdog Manager fails to execute, this automatically causes a watchdog reset (after the time needed to decrement the counter plus the

When the Supervised Entities are not correctly evaluated due to a programming error or memory failure in the Watchdog Manager itself, it may still happen that the Watchdog Manager erroneously sets the triggering condition and no watchdog reset will be caused. Therefore, it may be needed to use Supervised Entities and [Checkpoints](#page-14-0) (or some other internal supervision mechanism) within Watchdog Manager itself, while

Depending on the Local Supervision Status of each Supervised Entity and on the Global Supervision Status, the Watchdog Manager initiates a number of mechanisms

13 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-12-0"></span>**1.3.3 Logical Supervision**

<span id="page-12-1"></span>**1.4 Watchdog Handling**

timeout value of HW watchdog).

<span id="page-12-2"></span>**1.5 Error Handling**

avoiding recursion in Watchdog Manager.

violations.

watchdog.

ISO 26262 [\[2\]](#page-16-4)) when Logical Supervision is required.

tween the previous [Checkpoint](#page-14-0) and the reported one.

to recover from supervision failures. These range from local error recovery within the

In case the Supervised Entity is an SW-C or a CDD, then the Watchdog Manager may inform the Supervised Entity about supervision failures via the RTE Mode mechanism.

The Watchdog Manager may register an entry with the Diagnostic Event Manager (DEM) when it detects a supervision failure. A Supervised Entity may take recovery

The Watchdog Manager indicates to the Watchdog Interface when Watchdog Interface shall no longer trigger the hardware watchdog. After the timeout of the hardware watchdog, the hardware watchdog resets the ECU or the MCU. This leads to a re-initialization

In case an immediate, global reaction to the supervision failure is necessary, the Watchdog Manager may directly cause an MCU reset. This will lead to a re-initialization of the MCU hardware and the complete software. Usually, a MCU reset will not re-

MCU reset and watchdog reset are two mostly equivalent mechanisms for systemlevel error reaction. In safety-related systems, it is recommended to use both of them in parallel. By this means, the two mechanisms make a "redundant shutdown path".

14 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

of the ECU and/or MCU hardware and the complete reinitialization of software.

Note that a MCU reset is not available on some types of micro controllers.

The Supervised Entity may then take its actions to recover from that failure.

Supervised Entity to a global reset of the ECU.

<span id="page-13-0"></span>**1.5.1 Error Handling in the Supervised Entity**

actions based on that error entry.

<span id="page-13-2"></span>**1.5.3 Immediate MCU Reset**

initialize the rest of the ECU hardware.

<span id="page-13-1"></span>**1.5.2 Reset by Hardware Watchdog**

<span id="page-14-1"></span>**2 Acronyms and Abbreviations**

<span id="page-14-4"></span><span id="page-14-3"></span>BswM Basic Software Mode Manager DEM Diagnostic Event Manager DET Default Error Tracer EAI Expected Alive Indications EcuM ECU State Manager FiM Function Inhibition Manager

**Abbreviation / Acronym: Description:** AI Alive Indication BSW Basic Software

HW Hardware ID Identifier

**Term: Description:**

Deadline End Checkpoint (Deadline

<span id="page-14-6"></span>Stop Checkpoint)

MCU Micro Controller Unit OS Operating System SC Supervision Cycle SE Supervised Entity

<span id="page-14-7"></span>SRC Supervision Reference Cycle SW-C Software Component RTE Runtime Environment WdgM Watchdog Manager

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

[Checkpoint](#page-14-0) to track and handle its amount of Alive Indications.

A [Checkpoint](#page-14-0) for which Deadline Supervision is configured and which is an

It is possible that a [Checkpoint](#page-14-0) is both a Deadline Start [Checkpoint](#page-14-0) and

steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the allowed amount of failed reference cycles).

<span id="page-14-2"></span>(including tolerances) between the Alive Counter and the expected amount of

Deadline End [Checkpoint](#page-14-0) – if Deadline Supervision is chained.

Alive Counter An independent data resource in the Watchdog Manager in context of a

the Watchdog Manager.

Alive Indication An indication provided by a [Checkpoint](#page-14-0) of a Supervised Entity to signal its aliveness to the Watchdog Manager. Alive Supervision Kind of supervision that checks if a Supervised Entity executed sufficiently often and not too often (including tolerances). Checkpoint A point in the control flow of a Supervised Entity where the activity is reported to

<span id="page-14-0"></span>Deadline Supervision Kind of supervision that checks if the execution time between two [Checkpoints](#page-14-0)

Deadline Start Checkpoint A [Checkpoint](#page-14-0) for which Deadline Supervision is configured and which is a

Expired Supervision Cycle A Supervision Cycle where the Alive Supervision has failed its two escalation

Failed Supervision Reference Cycle A [Supervision Reference Cycle](#page-15-4) that ends with a detected deviation

Global Supervision Status Status that summarizes the Local Supervision Status of all Supervised Entities. 5

15 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Alive Indications.

<span id="page-14-5"></span>are lower than a given upper execution time limit.

starting point for a particular Deadline Supervision.

ending point for a particular Deadline Supervision.

where at least one of [Checkpoints](#page-14-0) is an Initial [Checkpoint](#page-14-0). There is a path

(through Transitions) between any two [Checkpoints](#page-14-0) of the [Graph](#page-15-0).

for Clustered Software Architecture. Its configuration is mode-dependent (controlled by Host Software Cluster) and has dedicated configuration structure

Note: [External Graph](#page-15-2) within one Software Cluster can be modelled without the configuration structure dedicated for clustered software architecture.

Entity or set of Supervised Entities) is executed in the sequence defined by the

the vehicle that are relevant to a particular entity, e.g. a SW-C, a BSW module,

Each Supervised Entity has exactly one identifier. A Supervised Entity denotes a collection of [Checkpoints](#page-14-0) within an instance of Software Component Types or Basic Software Modules. There may be zero, one or more Supervised Entities in an instance of Software Component Types or Basic Software Modules.

by the Watchdog Manager during each Supervision Cycle and which is used by the Alive Supervision algorithm to perform the check against counted Alive

where the cyclic Alive Supervision is performed. And it's also the interval for updating Global Supervision Status and execution of resulting Recovery Actions. This is done in every call of the Main Function of belonging Watchdog Manager

Supervision to perform the check of counted Alive Indications (individually for

and mode-dependent (may vary when swiching mode).

each Supervised Entity) and mode-dependent.

<span id="page-15-4"></span>**Table 2.2: Terms used in the scope of this Document**

16 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g. signal reception,

In the context of the Watchdog Manager a mode is defined by a set of configuration options. The set of Supervised Entities to be supervised may vary

mode-independent and can be disabled by disabling the corresponding

<span id="page-15-3"></span><span id="page-15-0"></span>4 Graph Control Flow Graph. A set of [Checkpoints](#page-14-0) connected through Transitions,

<span id="page-15-2"></span>External Graph [Graph](#page-15-0) that may involve more than one Supervised Entity. Its configuration is

Cross-Cluster External Graph A special kind of [External Graph](#page-15-2) that spans over multiple Software Clusters

External Transition An External Transition is a transition between two [Checkpoints](#page-14-0), where the

Logical Supervision Kind of online supervision of software that checks if the software (Supervised

<span id="page-15-1"></span>programmer (by the developed code). Internal Graph [Graph](#page-15-0) that may not span over several Supervised Entity. Its configuration is

Internal Transition An Internal Transition is a transition between two [Checkpoints](#page-14-0) of a Supervised

Mode A mode is a certain set of states of the various state machines that are running in

Supervised Entity A software entity which is included in the supervision of the Watchdog Manager.

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an Application. Supervision Counter An independent data resource in context of a Supervised Entity which is updated

Supervision Cycle The time base of [Supervision Reference Cycle](#page-15-4) of Watchdog Manager,

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by the Alive

an application, a whole vehicle

Local Supervision Status Status that represents the current result of alive-supervision of a single Supervised Entity.

Supervised Entity.

operation invocation.

from mode to mode.

Indications.

Entity.

[Checkpoints](#page-14-0) belong to different Supervised Entities.

<span id="page-15-5"></span>mode-dependent.

additionally.

<span id="page-16-0"></span>**3 Related documentation**

electronic safety-related systems

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-16-6"></span>[4] Specification of ECU State Manager

<span id="page-16-7"></span>[5] Requirements on Health Monitoring

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-16-9"></span>[7] Requirements on Mode Management

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-16-10"></span>[8] Specification of MCU Driver

<span id="page-16-11"></span>[9] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-16-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_RS\_ModeManagement

General), which is also valid for Watchdog Manager.

quired specification for Watchdog Manager.

<https://iec.ch/>

<https://www.iso.org>

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-16-4"></span>[2] ISO 26262 (all parts) – Road vehicles – Functional Safety

<span id="page-16-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-16-8"></span>[6] General Requirements on Basic Software Modules

AUTOSAR\_FO\_RS\_HealthMonitoring

<span id="page-16-3"></span>[1] IEC 61508 (all parts) – Functional safety of electrical/electronic/programmable

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-16-5) (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-17-0"></span>**4 Constraints and assumptions**

<span id="page-17-1"></span>**4.1 Limitations and conditions of use**

moved in upcoming versions of this document:

specified in this release.

ager.

tity.

Further limitations:

facilities (callouts).

Manager.

the microcontroller.

supported.

The main limitations of Watchdog Manager design are as follows. They may be re-

• {DRAFT} Handling of unconnected transition proxies for Logical Supervision based on [Cross-Cluster External Graph](#page-15-5) by Watchdog Manager is un-

• As libraries cannot call BSWs, libraries cannot be supervised by Watchdog Man-

• The nesting of Deadline Supervision (i.e. start 1, start 2, end 2, end 1) is not

• The Alive Supervision function with more than one [Checkpoint](#page-14-0) per Supervised Entity is not consistently specified within the document. For now, it is recommended to support only one Alive Supervision [Checkpoint](#page-14-0) per Supervised En-

• The Watchdog Manager does not encapsulate the Watchdog Driver initialization. The Watchdog Driver must be initialized by [\[4,](#page-16-6) Specification of ECU State Manager] in the startup process before the initialization of the Watchdog Manager.

• The Watchdog Manager is initialized after the OS has been started. Hence, it cannot be responsible for controlling the Watchdog Driver earlier in the startup process. Usually, it is sufficient to configure a large enough initial timeout in the Watchdog Driver to bridge the gap between Watchdog Driver and Watchdog Manager initialization. Alternatively, the Integrator may use ECU State Manager

• The Watchdog Manager is de-initialized before the OS shutdown. Hence, it cannot be responsible for controlling the Watchdog Driver later in the shutdown process. Usually, it is sufficient to configure a large enough final timeout that is set when the Watchdog Manager is de-initialized. This allows bridging the gap between Watchdog Manager de-initialization and system power-off or resetting. Alternatively, the Integrator may use ECU State Manager facilities (callouts).

• For ECUs which implement sleep modes, if the hardware watchdog remains active in these sleep modes, its triggering shall also be handled by the ECU State

• The error recovery mechanism "Immediate MCU Reset" is available only on microcontrollers that are able to perform a reset by using the hardware feature of

18 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• {DRAFT} A Supervised Entity cannot span over multiple EcucPartitions.

• All of following conditions must be met for the expected operation of WdgM su-

**–** Periodic invocation of [WdgM\\_MainFunction](#page-86-3) preferably by AUTOSAR BSW scheduler; during startup the invocation may be done by another module.

∗ Note: The deviations/jitters on the periodic call of [WdgM\\_MainFunc](#page-86-3)[tion](#page-86-3) will lead to a potential risk of delayed detection in both Alive Supervision and Deadline Supervision (timeout detection part) and

∗ Note: Any blocking of this periodic invocation will cause loss of Deadline Supervision (timeout detection part), Alive Supervision, all state transition of both Local/Global Supervision Status and resulting Error Handling mechanisms to recover from supervision failures, except the last resort "Reset by Hardware Watchdog" due to the loss of the Watchdog

Handling (no trigger to the hardware instance via WdgIf).

• A Supervised Entity with all its [Checkpoints](#page-14-0) may belong to only one OS-Application (at most). Because OS-application can run on one core only, there-

• The Deadline Supervision (timeout detection part) and Alive Supervision is highly depending on the periodic invocation of [WdgM\\_MainFunction](#page-86-3): the periodicity shall be chosen carefully according to the requested value of the timeout detec-

• {DRAFT} The result of [WdgM\\_GetFirstExpiredSEID](#page-85-0) in software architecture with multi-partition configuration may be not fully reliable, depending on implementation (at least, it cannot be achieved without reliable and common time

• Watchdog Manager cannot detect timeout of Deadline Supervision for the Super-

ISR blocks the execution of [WdgM\\_MainFunction](#page-86-3) on Task level.

19 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**–** Rationale: A deadlock of Runnable Entities which are running in Category 2

**–** Initialized OS (because of possible usage of OsCounter)

false/missed detection in Alive Supervision.

fore one specific Supervised Entity may run at one core.

stamping over partitions, but it will not to be standardized).

vised Entities which are running in Category 2 ISRs.

<span id="page-18-0"></span>**4.2 Applicability to car domains**

**–** Initialized WdgM (done by calling [WdgM\\_Init](#page-72-1))

pervision:

tion.

No restriction.

**–** Initialized Wdg Interface,

<span id="page-19-0"></span>**5 Dependencies to other modules**

multiple watchdog instances.

watchdog in sleep modes.

provided by the MCU driver.

errors.

RTE.

<span id="page-19-3"></span><span id="page-19-2"></span><span id="page-19-1"></span>vide the timestamp.

**Watchdog Interface (WdgIf)** The Watchdog Manager module is responsible for

**ECU State Manager (EcuM)** The ECU State Manager is responsible for initializing,

**Micro Controller Unit Driver (Mcu)** The Watchdog Manager module may perform an

**Default Error Tracer (Det)** If development error detection is enabled, the Watchdog

**Diagnostic Event Manager (Dem)** The Watchdog Manager may notify the Diagnostic Event Manager about detected functional / production-code relevant errors.

**BSW Scheduler (SchM)** The BSW Scheduler is responsible for calling the scheduled

**Runtime Environment (Rte)** The Runtime Environment is responsible for propagat-

**Operating system (Os)** The Operating System is used by Watchdog Manager to pro-

**{DRAFT} Software Cluster Connector (SwCluC)** SwCluC (introduced by Classic

20 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

(one of typical implementation method is master-satellite pattern).

Platform Flexility Concept) can establish internal connection of WdgM over Software Clusters, by means of Binary Manifests. Note that, inter-EcucPartition connection within a WdgM will be established without SwCluC, as it's a part of BSW Multicore Distribution Concept and its way for implementation is not standardized

uses the services of the BSW Scheduler to implement critical sections.

functions of the Watchdog Manager module. The Watchdog Manager module

ing [Checkpoint](#page-14-0) information from Supervised Entities in SW-Cs or in CDDs to the Watchdog Manager module. The Watchdog Manager module uses the services of the Runtime Environment to inform SW-Cs about changes in the supervision status. BSW Modules can call the Watchdog Manager module without using

changing the mode of the Watchdog Driver and for reporting to the Watchdog Driver the condition to trigger the hardware watchdog. The services of the Watchdog Driver are accessed via the Watchdog Interface which allows addressing

de-initializing of the Watchdog Manager module and for triggering the hardware

immediate reset of the ECU in case of a supervision failure. This reset service is

Manager module informs the Default Error Tracer about detected development

For details refer to the chapter 5.1.6 "Code file structure" in [\[3,](#page-16-5) General Specification

For details refer to the chapter 5.1.8 "Version Check" in [\[3,](#page-16-5) General Specification of

21 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-20-0"></span>**5.1 File Structure**

<span id="page-20-1"></span>**5.1.1 Code File Structure**

of Basic Software Modules].

<span id="page-20-2"></span>**5.2 Version Check**

Basic Software Modules].

[\[SWS\\_WdgM\\_00322\]](#page-79-1) [\[SWS\\_WdgM\\_00373\]](#page-44-1) [\[SWS\\_WdgM\\_00374\]](#page-45-0) [\[SWS\\_WdgM\\_00403\]](#page-46-0)

[\[SWS\\_WdgM\\_00018\]](#page-72-2) [\[SWS\\_WdgM\\_00135\]](#page-72-3) [\[SWS\\_WdgM\\_00268\]](#page-31-0) [\[SWS\\_WdgM\\_00269\]](#page-31-1) [\[SWS\\_WdgM\\_00285\]](#page-35-0) [\[SWS\\_WdgM\\_00296\]](#page-50-0) [\[SWS\\_WdgM\\_00298\]](#page-45-1) [\[SWS\\_WdgM\\_00370\]](#page-73-0)

[\[SWS\\_WdgM\\_00154\]](#page-76-1) [\[SWS\\_WdgM\\_00159\]](#page-86-5) [\[SWS\\_WdgM\\_00168\]](#page-78-1) [\[SWS\\_WdgM\\_00169\]](#page-81-1) [\[SWS\\_WdgM\\_00175\]](#page-83-1) [\[SWS\\_WdgM\\_00261\]](#page-74-1) [\[SWS\\_WdgM\\_00263\]](#page-79-2) [\[SWS\\_WdgM\\_00264\]](#page-84-1)

[\[SWS\\_WdgM\\_00010\]](#page-73-1) [\[SWS\\_WdgM\\_00020\]](#page-77-0) [\[SWS\\_WdgM\\_00021\]](#page-77-1) [\[SWS\\_WdgM\\_00030\]](#page-73-2) [\[SWS\\_WdgM\\_00031\]](#page-76-2) [\[SWS\\_WdgM\\_00039\]](#page-87-1) [\[SWS\\_WdgM\\_00172\]](#page-82-0) [\[SWS\\_WdgM\\_00173\]](#page-82-1) [\[SWS\\_WdgM\\_00176\]](#page-83-2) [\[SWS\\_WdgM\\_00253\]](#page-78-2) [\[SWS\\_WdgM\\_00254\]](#page-79-3) [\[SWS\\_WdgM\\_00256\]](#page-75-2) [\[SWS\\_WdgM\\_00257\]](#page-82-2) [\[SWS\\_WdgM\\_00258\]](#page-83-3) [\[SWS\\_WdgM\\_00270\]](#page-85-2) [\[SWS\\_WdgM\\_00278\]](#page-80-0) [\[SWS\\_WdgM\\_00279\]](#page-80-1) [\[SWS\\_WdgM\\_00284\]](#page-81-2) [\[SWS\\_WdgM\\_00288\]](#page-74-2) [\[SWS\\_WdgM\\_00388\]](#page-75-3) [\[SWS\\_WdgM\\_00389\]](#page-73-3) [\[SWS\\_WdgM\\_00390\]](#page-73-4) [\[SWS\\_WdgM\\_00392\]](#page-77-2) [\[SWS\\_WdgM\\_00394\]](#page-80-2) [\[SWS\\_WdgM\\_00395\]](#page-78-3) [\[SWS\\_WdgM\\_00396\]](#page-81-3) [\[SWS\\_WdgM\\_00397\]](#page-82-3) [\[SWS\\_WdgM\\_00401\]](#page-85-3)

[\[SWS\\_WdgM\\_00129\]](#page-53-3) [\[SWS\\_WdgM\\_00142\]](#page-76-3)

[\[SWS\\_WdgM\\_00025\]](#page-105-7) [\[SWS\\_WdgM\\_00104\]](#page-105-6)

[\[SWS\\_WdgM\\_00404\]](#page-86-4)

[\[SWS\\_WdgM\\_00104\]](#page-105-6)

[\[SWS\\_WdgM\\_00402\]](#page-68-3)

[\[SWS\\_WdgM\\_00261\]](#page-74-1)

[\[SWS\\_WdgM\\_00402\]](#page-68-3)

[\[SWS\\_WdgM\\_00408\]](#page-69-2)

<span id="page-21-0"></span>**6 Requirements Tracing**

requirement is not fulfilled by this document.

<span id="page-21-2"></span>**[RS\_HM\_09235]** Health Monitoring shall provide a

<span id="page-21-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-21-10"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-21-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-21-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-21-3"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

pre-compile configuration

<span id="page-21-9"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

pre-compile-time

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

component that is not required in the ECU shall be configurable at

Modules shall check passed API

parameters for validity

<span id="page-21-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_WdgM\\_00151\]](#page-72-4) [\[SWS\\_WdgM\\_00153\]](#page-75-1)

<span id="page-21-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WdgM\\_00004\]](#page-67-2) [\[SWS\\_WdgM\\_00375\]](#page-68-2)

<span id="page-21-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_WdgM\\_00004\]](#page-67-2) [\[SWS\\_WdgM\\_00375\]](#page-68-2)

5

22 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Deadline Supervision

The following tables reference the requirements specified in [\[5,](#page-16-7) Requirements on Health Monitoring], [\[6,](#page-16-8) General Requirements on Basic Software Modules], [\[7,](#page-16-9) Requirements on Mode Management] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this

[\[SWS\\_WdgM\\_00010\]](#page-73-1) [\[SWS\\_WdgM\\_00020\]](#page-77-0) [\[SWS\\_WdgM\\_00021\]](#page-77-1) [\[SWS\\_WdgM\\_00039\]](#page-87-1) [\[SWS\\_WdgM\\_00172\]](#page-82-0) [\[SWS\\_WdgM\\_00173\]](#page-82-1) [\[SWS\\_WdgM\\_00176\]](#page-83-2) [\[SWS\\_WdgM\\_00253\]](#page-78-2) [\[SWS\\_WdgM\\_00254\]](#page-79-3) [\[SWS\\_WdgM\\_00256\]](#page-75-2) [\[SWS\\_WdgM\\_00257\]](#page-82-2) [\[SWS\\_WdgM\\_00258\]](#page-83-3) [\[SWS\\_WdgM\\_00270\]](#page-85-2) [\[SWS\\_WdgM\\_00278\]](#page-80-0) [\[SWS\\_WdgM\\_00279\]](#page-80-1) [\[SWS\\_WdgM\\_00284\]](#page-81-2) [\[SWS\\_WdgM\\_00288\]](#page-74-2) [\[SWS\\_WdgM\\_00388\]](#page-75-3) [\[SWS\\_WdgM\\_00389\]](#page-73-3) [\[SWS\\_WdgM\\_00390\]](#page-73-4) [\[SWS\\_WdgM\\_00392\]](#page-77-2) [\[SWS\\_WdgM\\_00394\]](#page-80-2) [\[SWS\\_WdgM\\_00395\]](#page-78-3) [\[SWS\\_WdgM\\_00396\]](#page-81-3) [\[SWS\\_WdgM\\_00397\]](#page-82-3) [\[SWS\\_WdgM\\_00401\]](#page-85-3)

[\[SWS\\_WdgM\\_00011\]](#page-70-3)

[\[SWS\\_WdgM\\_00151\]](#page-72-4)

[\[SWS\\_WdgM\\_00159\]](#page-86-5)

[\[SWS\\_WdgM\\_00402\]](#page-68-3)

[\[SWS\\_WdgM\\_00408\]](#page-69-2)

[\[SWS\\_WdgM\\_00408\]](#page-69-2)

[\[SWS\\_WdgM\\_00004\]](#page-67-2)

[\[SWS\\_WdgM\\_00004\]](#page-67-2)

[\[SWS\\_WdgM\\_00004\]](#page-67-2)

[\[SWS\\_WdgM\\_00002\]](#page-55-3)

[\[SWS\\_WdgM\\_00085\]](#page-40-0)

[\[SWS\\_WdgM\\_00151\]](#page-72-4)

[\[SWS\\_WdgM\\_00406\]](#page-28-0) [\[SWS\\_WdgM\\_00407\]](#page-28-1)

[\[SWS\\_WdgM\\_00142\]](#page-76-3) [\[SWS\\_WdgM\\_00319\]](#page-80-3)

[\[SWS\\_WdgM\\_00129\]](#page-53-3) [\[SWS\\_WdgM\\_00408\]](#page-69-2)

[\[SWS\\_WdgM\\_00129\]](#page-53-3) [\[SWS\\_WdgM\\_00408\]](#page-69-2)

[\[SWS\\_WdgM\\_00018\]](#page-72-2) [\[SWS\\_WdgM\\_00135\]](#page-72-3)

[\[SWS\\_WdgM\\_00030\]](#page-73-2) [\[SWS\\_WdgM\\_00031\]](#page-76-2)

4

**Requirement Description Satisfied by**

development errors.

Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

module shall return immediately

production errors and extended

of production errors - the ability to heal from previously detected

errors shall follow a naming rule

The Watchdog Manager shall support multiple watchdog instances

The list of entities supervised by the Watchdog Manager shall be configurable at pre-compile time

The Watchdog Manager shall provide

5

23 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

It shall be possible to prohibit the

production errors

production errors

follow a naming rule

an initialization service

disabling of watchdog

<span id="page-22-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_WdgM\\_00004\]](#page-67-2) [\[SWS\\_WdgM\\_00375\]](#page-68-2)

<span id="page-22-17"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_WdgM\\_00021\]](#page-77-1) [\[SWS\\_WdgM\\_00039\]](#page-87-1)

<span id="page-22-14"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_WdgM\\_00030\]](#page-73-2) [\[SWS\\_WdgM\\_00031\]](#page-76-2)

<span id="page-22-2"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_WdgM\\_00129\]](#page-53-3) [\[SWS\\_WdgM\\_00375\]](#page-68-2)

<span id="page-22-16"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-22-11"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-22-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-22-18"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-22-0"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-22-3"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-22-4"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-22-7"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-22-8"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-22-9"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-22-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-15"></span>**[SRS\_ModeMgm\_-**

**09028]**

**09106]**

**09107]**

**09109]**

<span id="page-22-10"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

[\[SWS\\_WdgM\\_00139\]](#page-38-1) [\[SWS\\_WdgM\\_00154\]](#page-76-1)

[\[SWS\\_WdgM\\_00063\]](#page-39-2) [\[SWS\\_WdgM\\_00074\]](#page-41-1) [\[SWS\\_WdgM\\_00076\]](#page-36-0) [\[SWS\\_WdgM\\_00077\]](#page-37-0) [\[SWS\\_WdgM\\_00078\]](#page-36-1) [\[SWS\\_WdgM\\_00083\]](#page-42-2) [\[SWS\\_WdgM\\_00098\]](#page-41-2) [\[SWS\\_WdgM\\_00115\]](#page-42-3) [\[SWS\\_WdgM\\_00117\]](#page-37-1) [\[SWS\\_WdgM\\_00213\]](#page-35-1) [\[SWS\\_WdgM\\_00214\]](#page-35-2) [\[SWS\\_WdgM\\_00413\]](#page-38-2)

[\[SWS\\_WdgM\\_00413\]](#page-38-2) [\[SWS\\_WdgM\\_00414\]](#page-39-3)

[\[SWS\\_WdgM\\_00083\]](#page-42-2) [\[SWS\\_WdgM\\_00119\]](#page-56-0) [\[SWS\\_WdgM\\_00186\]](#page-58-1) [\[SWS\\_WdgM\\_00223\]](#page-55-4)

[\[SWS\\_WdgM\\_00129\]](#page-53-3) [\[SWS\\_WdgM\\_00408\]](#page-69-2)

[\[SWS\\_WdgM\\_00148\]](#page-102-0) [\[SWS\\_WdgM\\_00150\]](#page-102-1)

[\[SWS\\_WdgM\\_00077\]](#page-37-0) [\[SWS\\_WdgM\\_00215\]](#page-36-2) [\[SWS\\_WdgM\\_00219\]](#page-37-2) [\[SWS\\_WdgM\\_00220\]](#page-38-3)

[\[SWS\\_WdgM\\_00133\]](#page-54-2) [\[SWS\\_WdgM\\_00134\]](#page-54-3)

[\[SWS\\_WdgM\\_00246\]](#page-50-1) [\[SWS\\_WdgM\\_00252\]](#page-51-0) [\[SWS\\_WdgM\\_00271\]](#page-50-2) [\[SWS\\_WdgM\\_00273\]](#page-52-0) [\[SWS\\_WdgM\\_00274\]](#page-51-1) [\[SWS\\_WdgM\\_00295\]](#page-50-3) [\[SWS\\_WdgM\\_00297\]](#page-53-4) [\[SWS\\_WdgM\\_00331\]](#page-52-1)

[\[SWS\\_WdgM\\_00246\]](#page-50-1) [\[SWS\\_WdgM\\_00252\]](#page-51-0) [\[SWS\\_WdgM\\_00271\]](#page-50-2) [\[SWS\\_WdgM\\_00273\]](#page-52-0) [\[SWS\\_WdgM\\_00274\]](#page-51-1) [\[SWS\\_WdgM\\_00295\]](#page-50-3) [\[SWS\\_WdgM\\_00297\]](#page-53-4) [\[SWS\\_WdgM\\_00331\]](#page-52-1)

[\[SWS\\_WdgM\\_00148\]](#page-102-0) [\[SWS\\_WdgM\\_00150\]](#page-102-1)

[\[SWS\\_WdgM\\_00119\]](#page-56-0) [\[SWS\\_WdgM\\_00120\]](#page-56-1) [\[SWS\\_WdgM\\_00121\]](#page-56-2) [\[SWS\\_WdgM\\_00122\]](#page-56-3)

[\[SWS\\_WdgM\\_CONSTR\\_06500\]](#page-54-4)

[\[SWS\\_WdgM\\_00145\]](#page-76-4)

[\[SWS\\_WdgM\\_00223\]](#page-55-4)

[\[SWS\\_WdgM\\_00150\]](#page-102-1)

[\[SWS\\_WdgM\\_00223\]](#page-55-4)

[\[SWS\\_WdgM\\_00223\]](#page-55-4)

5

24 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

4

**Requirement Description Satisfied by**

of the Watchdog Manager

supervised entities

monitoring

Watchdog Manager

monitoring to DEM

monitoring

failure

reset

watchdog reset

The Watchdog Manager shall cyclically check the periodicity of the

The watchdog Manager shall provide a service interface, to select a mode

The Watchdog Manager shall provide a service allowing the Update temporal program flow monitoring

The Watchdog Manager shall set the triggering condition during inactive

The Watchdog Manager shall support Post build time and mode dependent selectable configuration sets for the

The Watchdog Manager shall report failure of temporal or program flow

The Watchdog Manager shall provide the indication of failed temporal

The Watchdog Manager shall reset the triggering condition in the Watchdog Driver in Case of temporal

The Watchdog Manager shall be able to notify the software of an upcoming

The Watchdog Manager shall be able to immediately reset the MCU

The Watchdog Manager shall check the correct sequence of code execution in supervised entities

The Watchdog Manager shall provide a service allowing the Update logical

The Watchdog Manager shall provide the indication of failed logical

The Watchdog Manager shall reset reset the triggering condition in the Watchdog Driver in Case of logical

program flow monitoring

program flow violation

The Watchdog Manager shall periodically set the triggering condition in the Watchdog Driver as long as the monitoring has not failed

monitoring

It shall be possible to configure a delay before provoking a watchdog

<span id="page-23-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-11"></span>**[SRS\_ModeMgm\_-**

**09110]**

**09112]**

**09125]**

**09143]**

**09158]**

**09159]**

**09160]**

**09161]**

**09162]**

**09163]**

**09169]**

**09221]**

**09222]**

**09225]**

**09226]**

**09231]**

[\[SWS\\_WdgM\\_00232\]](#page-84-2) [\[SWS\\_WdgM\\_00233\]](#page-84-3)

[\[SWS\\_WdgM\\_00264\]](#page-84-1)

[\[SWS\\_WdgM\\_00002\]](#page-55-3)

4

**Table 6.1: Requirements Tracing**

25 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Requirement Description Satisfied by**

The Watchdog Manager shall provide a service to cause a watchdog reset

The Watchdog Manager shall support independent triggering condition values for each watchdog instance

<span id="page-24-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-0"></span>**[SRS\_ModeMgm\_-**

**09232]**

**09233]**

<span id="page-25-0"></span>**7 Functional specification**

The available Supervision Functions are:

porting of Start [Checkpoint](#page-14-0).

reporting of Start [Checkpoint](#page-14-0)

Start [Checkpoint](#page-14-0).

• Alive Supervision (see [Section](#page-39-0) [7.2.1\)](#page-39-0)

• Deadline Supervision (see [Section](#page-42-0) [7.2.2\)](#page-42-0)

<span id="page-25-4"></span><span id="page-25-3"></span>• Logical Supervision (see [Section](#page-47-0) [7.2.3\)](#page-47-0)

<span id="page-25-1"></span>**7.1 Interaction of Supervision Functions**

Watchdog Manager module.

<span id="page-25-2"></span>**7.1.1 Overview**

combination of them.

Logical Supervision).

result.

This chapter presents the specification details of the internal functional behavior of the

Supervised Entities are the units of supervision for the Watchdog Manager module. Each Supervised Entity can be supervised by a different Supervision Function or a

Each of three Supervision Functions results with a list of Results of Supervision Function for each Supervised Entity (highlighted in Blue on [Figure](#page-27-0) [7.1\)](#page-27-0), where each Result is either [correct](#page-25-3) or [incorrect](#page-25-4). At Watchdog Manager initialization, all the Results are set to correct. This means that for every Supervised Entity there are three partial results (one from Alive Supervision, one from Deadline Supervision and one from

In a given Mode, each Supervised Entity may have zero, one or more Alive Supervisions ([WdgMAliveSupervision](#page-125-1)), each having one [correct](#page-25-3)/[incorrect](#page-25-4) result.

In a given Mode, each Supervised Entity may have zero, one or more Deadline Supervisions ([WdgMDeadlineSupervision](#page-128-2)), each having one [correct](#page-25-3)/[incorrect](#page-25-4)

Note: Deadline Supervision is the combination of the mechanisms for detection of:

• **early arrivals**: End [Checkpoint](#page-14-0) reported before [WdgMDeadlineMin](#page-129-0) since re-

• **delays**: End [Checkpoint](#page-14-0) reported after [WdgMDeadlineMax](#page-128-0) since reporting of

• **timeouts**: End [Checkpoint](#page-14-0) not reported even after [WdgMDeadlineMax](#page-128-0) since

In a given Mode, each Supervised Entity may have zero, one or more Logical Supervi[s](#page-15-2)ions (i.e. [Graphs](#page-15-0)) configured ([WdgMExternalLogicalSupervision](#page-130-1) for one [Ex-](#page-15-2)

26 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[ternal Graph](#page-15-2), a set of [WdgMInternalTransition](#page-116-1)s for one [Internal Graph](#page-15-1)), each having one [correct](#page-25-3)/[incorrect](#page-25-4) result. Each Logical Supervision is for one

In case there are zero active supervisions in a given Mode, then Main Function sees

Based on the results of Supervision Functions ([correct](#page-25-3)/[incorrect](#page-25-4)), the Local Supervision Status of each Supervised Entity (highlighted in Green on [Figure](#page-27-0) [7.1\)](#page-27-0) is determined by means of the Local Supervision Status state machine (see [Section](#page-29-0) [7.1.2\)](#page-29-0).

Based on Local Supervision Status of each Supervised Entity, the Global Supervision Status highlighted in Red on [Figure](#page-27-0) [7.1\)](#page-27-0) is determined by means of Global Supervision

Based on the Global Supervision Status, the error handling (see [Section](#page-53-0) [7.3\)](#page-53-0) and

27 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

no EXPIRED local status, so [WdgIf\\_SetTriggerCondition](#page-88-2) can be invoked.

[External Graph](#page-15-2) or [Internal Graph](#page-15-1).

Status state machine (see [Section](#page-34-0) [7.1.3\)](#page-34-0).

watchdog handling (see [Section](#page-53-0) [7.3\)](#page-53-0) take place.

<span id="page-27-0"></span>**Figure 7.1: Overview of Watchdog Manager Supervision**

The determination of supervision result for Deadline Supervision (detection of early [a](#page-79-4)rrivals and delays) and Logical Supervision is executed within the function [WdgM\\_-](#page-79-4)

28 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[CheckpointReached](#page-79-4). During one execution of this function, it updates the result for

The determination of supervision result for Deadline Supervision (timeout detection part) and Alive Supervision is executed within the function [WdgM\\_MainFunction](#page-86-3). During one execution of this function, it updates the Results of Deadline Supervision

dThe WdgM module shall start both the Supervision Functions (for all Supervision Algorithms, including [Supervision Reference Cycles](#page-15-4)) and the Watchdog Handling during the first invocation of the [WdgM\\_MainFunction](#page-86-3) after the initialization of

Note: If the WdgM module is not initialized, its Main Function will return immediately without performing any functionality and without raising any errors (see [SWS\_BSW\_- 00037]). Also, the module cannot use RTE APIs before first invocation of the Main Function (see [SWS\_BSW\_00218]). Therefore, the first call of the Main Function after initialization should be considered as the starting point of the Supervision Functions and the resulting handling of the hardware watchdog instances (using the WdgIf mod-

dThe WdgM module shall stop the Supervision Functions (for all Supervision Algo-

**[SWS\_WdgM\_CONSTR\_06510]** dThe following shall be available for the operation

**[SWS\_WdgM\_CONSTR\_06511]** dIt shall be ensured by the callers of WdgM module, that the functions [WdgM\\_DeInit](#page-74-3), [WdgM\\_Init](#page-72-1) and [WdgM\\_SetMode](#page-76-5) are not invoked

29 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

ule), to have consistent behavior as a Safety-related Monitoring Mechanism.

3. initialized WdgM – by invocation of [WdgM\\_Init\(\)](#page-72-1) function, and

4. periodic invocation of [WdgM\\_MainFunction\(\)](#page-86-3) function.

(timeout detection part) and/or Alive Supervision for all Supervised Entities.

one particular Supervised Entity only.

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-22-0)

Supervision Functions of Watchdog Manager:

1. availability of initialized Wdg Interface,

concurrently to the [WdgM\\_MainFunction](#page-86-3).c

2. availability of initialized OS,

rithms) and Watchdog Handling in the [WdgM\\_DeInit](#page-74-3).c

<span id="page-28-0"></span>**[SWS\_WdgM\_00406]**

<span id="page-28-1"></span>**[SWS\_WdgM\_00407]**

c

the module.c

This can be achieved by the integrator by means of appropriate coordination of initial-

{DRAFT} Note that, in the case of clustered software architecture ([WdgMSwCluster-](#page-109-0)[Support](#page-109-0) = [ENABLE\\_SW\\_CLUSTER\\_SUPPORT](#page-109-1)), the [WdgM\\_MainFunction](#page-86-3) instances in Application Software Clusters can be called at any time, regardless of the concurrent invocation of the functions [WdgM\\_DeInit](#page-74-3), [WdgM\\_Init](#page-72-1) and [WdgM\\_SetMode](#page-76-5) in

To be able to continue Alive Supervision and Deadline Supervision (timeout detection part) even if a Supervised Entity had a deadlock, each [WdgM\\_MainFunction](#page-86-3) must be mapped to the tasks which don't contain Supervised Entities to be supervised by the

**[SWS\_WdgM\_CONSTR\_00275]** dThe OS task which is executing the main function [WdgM\\_MainFunction](#page-86-3) shall be separated from the OS task(s) calling any function from

The Local Supervision Status state machine determines the status of the Supervised

2. Current values of result of Alive Supervision, result of Deadline Supervision, re-

dThe Local Supervision Status state machine shall be calculated in every call of the

The Watchdog Manager module provides a feature to provide fault tolerance (corresponding to the local supervision status [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0)) for Alive Supervision for a configurable amount of (cumulative) time measured in multiples of the Supervision Cycle (Supervision Cycle is the period at which [WdgM\\_MainFunction](#page-86-3) is called), named [Failed Supervision Reference Cycles](#page-14-2) (see configuration parameter [WdgMFailedAliveSupervisionRefCycleTol](#page-137-0)). If this parameter is set to

30 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

function [WdgM\\_MainFunction](#page-86-3) which the Supervised Entity is belonging to.c

dThe state machine shall be initialized by the function [WdgM\\_Init](#page-72-1).c

ization and task scheduling.

the Host Software Cluster.

[WdgM\\_MainFunction](#page-86-3) instance.

a Supervised Entity under supervision.c

Entity. This is done based on the following:

sult of Logical Supervision.

**[SWS\_WdgM\_00409]**

**[SWS\_WdgM\_00410]**

*Status:* DRAFT

*Status:* DRAFT

1. Previous value of the Local Supervision Status,

<span id="page-29-0"></span>**7.1.2 Local Supervision Status**

0, then there is no tolerance for Alive Supervision and then Alive Supervision behaves in the same way as Deadline Supervision and Logical Supervision, where the first

Note that, Deadline and Logical Supervisions will not be affected by [WdgM-](#page-137-0)

**[SWS\_WdgM\_00200]** dThe Watchdog Manager module shall track the Local Supervi-

[\[SWS\\_WdgM\\_91006\]](#page-30-0) shows the state machine for Local Supervision Status of a Su-

WDGM\_LOCAL\_STATUS\_OK WDGM\_LOCAL\_STATUS\_DEACTIVATED

(4)

(11)

(8)

WDGM\_LOCAL\_STATUS\_FAILED

(5) (12)

For the transitions between the states of the Local Supervision Status the following

31 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

(9)

(7)

[incorrect](#page-25-4) result causes the transition to [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1).

[FailedAliveSupervisionRefCycleTol](#page-137-0).

sion Status of each Supervised Entity.c

pervised Entity with all possible states.

(1)

c

rules apply:

<span id="page-30-0"></span>**[SWS\_WdgM\_91006] Local Supervision Status** d

(10)

WDGM\_LOCAL\_STATUS\_EXPIRED

(2)

(3)

(6)

stm SPEC\_WdgM\_Local\_Supervision\_Status

<span id="page-31-0"></span>**[SWS\_WdgM\_00268]**

<span id="page-31-1"></span>**[SWS\_WdgM\_00269]**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

sition (10) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

Transition (1) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

[WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) AND:

failed reference cycles.

dIf the function [WdgM\\_Init](#page-72-1) is successfully called, then for each Supervised Entity that is referenced from the Initial Mode ([WdgMInitialMode](#page-120-0)) (i.e. each Supervised Entity that is activated in the Initial Mode), the function [WdgM\\_Init](#page-72-1) shall set the Local Supervision Status for this Supervised Entity to [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2). And the counter for [Failed Supervision Reference Cycles](#page-14-2) shall be set to zero (0). (see Tran-

dIf the function [WdgM\\_Init](#page-72-1) is successfully called, then for each Supervised Entity that is not referenced from the Initial Mode ([WdgMInitialMode](#page-120-0)), the function [WdgM\\_Init](#page-72-1) shall set the Local Supervision Status for this Supervised Entity to [WDGM\\_LOCAL\\_-](#page-98-3)

If the function [WdgM\\_Init](#page-72-1) is successfully called and the parameter [WdgMIni](#page-120-0)[tialMode](#page-120-0) [\[ECUC\\_WdgM\\_00336\]](#page-120-1) of this Supervised Entity in [WdgMInitialMode](#page-120-0) is not configured to [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) then the Watchdog Manager module shall set the Local Supervision Status for this Supervised Entity to [WDGM\\_LOCAL\\_STATUS\\_-](#page-98-3)

**[SWS\_WdgM\_00201]** dIf all values in three sets of results of Supervision (results of Alive Supervision, results of Deadline Supervision, results of Logical Supervision) for the Supervised Entity are [correct](#page-25-3) and the Supervised Entity was in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2), then the function [WdgM\\_MainFunction](#page-86-3) shall keep the Supervised Entity in the Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) (see

**[SWS\_WdgM\_00202]** dIf the Supervised Entity was in Local Supervision Status

[FailedAliveSupervisionRefCycleTol](#page-137-0) [\[ECUC\\_WdgM\\_00327\]](#page-137-1)) OR

1. (At least one result of Alive Supervision of the Supervised Entity is [incorrect](#page-25-4) and a Failure Tolerance of zero is configured (see configuration parameter [WdgM-](#page-137-0)

2. If the result of at least one Deadline Supervision of the Supervised Entity or the result of at least one Logical supervision of the Supervised Entity is [incorrect](#page-25-4)),

THEN the function [WdgM\\_MainFunction](#page-86-3) shall change the Local Supervision Status to [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1) (see Transition (2) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

The below requirements show the important difference of Alive Supervision versus Deadline and Logical Supervision: The Alive Supervision has an error tolerance for

32 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[STATUS\\_DEACTIVATED](#page-98-3) (see Transition (11) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).

[DEACTIVATED](#page-98-3). (see Transition (11) in [\[SWS\\_WdgM\\_91006\]](#page-30-0))c

**[SWS\_WdgM\_00203]** dIf the Supervised Entity was in Local Supervision Status

1. (If the result of at least one Alive Supervision of the Supervised Entity is [incorrect](#page-25-4) and a Failure Tolerance greater than zero is configured (see configuration parameter [WdgMFailedAliveSupervisionRefCycleTol](#page-137-0)

2. If all the results of Deadline Supervision of the Supervised Entity and all results

THEN the function [WdgM\\_MainFunction](#page-86-3) shall change the Local Supervision Status to [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) and increment the counter for [Failed Supervi-](#page-14-2)

**[SWS\_WdgM\_00204]** dIf the Supervised Entity was in Local Supervision Status

1. (If the result of at least one Alive Supervision is [incorrect](#page-25-4) and the counter for [Failed Supervision Reference Cycles](#page-14-2) is less than the configured Failure Tolerance (see parameter [WdgMFailedAliveSupervisionRefCycleTol](#page-137-0)

2. If all the results of Deadline Supervisions of the Supervised Entity and all the

THEN the function [WdgM\\_MainFunction](#page-86-3) shall keep the Local Supervision Status in [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) and increment the counter for [Failed Supervi-](#page-14-2)

**[SWS\_WdgM\_00300]** dIf the Supervised Entity was in Local Supervision Status

1. (If all the results of Alive Supervision of the Supervised Entity are [correct](#page-25-3) and the counter for [Failed Supervision Reference Cycles](#page-14-2) is > 1) AND

2. If all the result of Deadline Supervision of the Supervised Entity and all the result

THEN the function [WdgM\\_MainFunction](#page-86-3) shall keep the Local Supervision Status in [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) and decrement the counter for [Failed Supervi-](#page-14-2)

**[SWS\_WdgM\_00205]** dIf the Supervised Entity was in Local Supervision Status

1. (If all the results of Alive Supervision of the Supervised Entity are [correct](#page-25-3) and the counter for [Failed Supervision Reference Cycles](#page-14-2) equals 1) AND

33 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

result of Logical Supervision of the Supervised Entity are [correct](#page-25-3)),

[sion Reference Cycles](#page-14-2) (see Transition (4)in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

of Logical Supervision of the Supervised Entity are [correct](#page-25-3)),

[sion Reference Cycles](#page-14-2) (see Transition (4) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

of Logical Supervision of the Supervised Entity are [correct](#page-25-3)),

[sion Reference Cycles](#page-14-2) (see Transition (3) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

[WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) AND:

[\[ECUC\\_WdgM\\_00327\]](#page-137-1)) AND

[WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) AND:

[\[ECUC\\_WdgM\\_00327\]](#page-137-1)) AND

[WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) AND:

[WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) AND:

2. If all the results of Deadline Supervisions of the Supervised Entity and all the

THEN the function [WdgM\\_MainFunction](#page-86-3) shall change the Local Supervision Status to [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) and decrement the counter for [Failed Supervision](#page-14-2)

**[SWS\_WdgM\_00206]** dIf the Supervised Entity was in Local Supervision Status

1. (If at least one result of Alive Supervision is [incorrect](#page-25-4) and the counter for [Failed Supervision Reference Cycles](#page-14-2) is equal to the configured Failure Tolerance (see configuration parameter [WdgMFailedAliveSupervisionRef-](#page-137-0)

2. If at least one result of Deadline Supervision of the Supervised Entity or at least one the result of Logical Supervision of the Supervised Entity is [incorrect](#page-25-4)),

THEN the function [WdgM\\_MainFunction](#page-86-3) shall change the Local Supervision Status to [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1) (see Transition (6) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

**[SWS\_WdgM\_00207]** dIf the Supervised Entity was in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) and if a call of [WdgM\\_SetMode](#page-76-5) switches to a mode which deactivates the Supervised Entity (see [\[SWS\\_WdgM\\_00283\]](#page-59-3)), then the Watchdog Manager module shall change the Local Supervision Status to [WDGM\\_LOCAL\\_STA-](#page-98-3)

**[SWS\_WdgM\_00291]** dIf the Supervised Entity was in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) and if a call of [WdgM\\_SetMode](#page-76-5) switches to a mode in which the Supervised Entity is Deactivated (see [\[SWS\\_WdgM\\_00283\]](#page-59-3)), then the Watchdog Manager module shall change the Local Supervision Status to [WDGM\\_LO-](#page-98-3)

Note that the above requirement is only applicable for the [WDGM\\_LOCAL\\_STATUS\\_-](#page-98-0)

**[SWS\_WdgM\_00208]** dIf the Supervised Entity was in the Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_DEACTIVATED](#page-98-3), the functions [WdgM\\_CheckpointReached](#page-79-4) and [WdgM\\_MainFunction](#page-86-3) shall not perform any Supervision Functions for this Supervised Entity and keep the Local Supervision Status in the state [WDGM\\_LOCAL\\_-](#page-98-3)

**[SWS\_WdgM\_00209]** dIf the Supervised Entity was in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_DEACTIVATED](#page-98-3) and if a call of [WdgM\\_SetMode](#page-76-5) switches to a mode in which the Supervised Entity is active (see [\[SWS\\_WdgM\\_00282\]](#page-59-4)), then the [W](#page-98-2)atchdog Manager module shall change the Local Supervision Status to [WDGM\\_LO-](#page-98-2)

34 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[CAL\\_STATUS\\_DEACTIVATED](#page-98-3) (see Transition (12) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

results of Logical Supervision of the Supervised Entity are [correct](#page-25-3)),

[Reference Cycles](#page-14-2) (see Transition (5) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

[TUS\\_DEACTIVATED](#page-98-3) (see Transition (7) in [\[SWS\\_WdgM\\_91006\]](#page-30-0)).c

[FAILED](#page-98-0) status, but not for [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1).

[STATUS\\_DEACTIVATED](#page-98-3). (see Transition (8) in [\[SWS\\_WdgM\\_91006\]](#page-30-0))c

[WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) AND:

[CycleTol](#page-137-0) [\[ECUC\\_WdgM\\_00327\]](#page-137-1)) OR

[CAL\\_STATUS\\_OK](#page-98-2). And the counter for [Failed Supervision Reference Cycles](#page-14-2)

Based on the Local Supervision Status of all Supervised Entities, the Global Supervi-

The Global Supervision Status has similar values as the Local Supervision Status. The main differences are the addition of the [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) value.

WDGM\_GLOBAL\_STATUS\_EXPIRED

(9)

35 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

(16)

(17) (15)

(12)

WDGM\_GLOBAL\_STATUS\_STOPPED

(8)

(7)

shall be set to zero (0). (see Transition (9) in [\[SWS\\_WdgM\\_91006\]](#page-30-0))c

[\[SWS\\_WdgM\\_91005\]](#page-34-1) shows the values and transitions between them.

WDGM\_GLOBAL\_STATUS\_FAILED

(4)

(7)

(8)

(3)

(5)

(9)

(2)

<span id="page-34-1"></span>**[SWS\_WdgM\_91005] Global Supervision Status** d

<span id="page-34-0"></span>**7.1.3 Global Supervision Status**

stm SPEC\_WdgM\_Global\_Supervision\_Status

WDGM\_GLOBAL\_STATUS\_DEACTIVATED

(18)

WDGM\_GLOBAL\_STATUS\_OK

(14)

(13)

(1)

(12)

c

sion Status is computed.

<span id="page-35-1"></span>**[SWS\_WdgM\_00213]**

whole monitored software.c

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

[Tol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)).

<span id="page-35-2"></span>**[SWS\_WdgM\_00214]**

<span id="page-35-0"></span>**[SWS\_WdgM\_00285]**

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

[STATUS\\_EXPIRED](#page-99-2) while the blocking is postponed.

after computation of every Local Supervision Status.c

every call of any [WdgM\\_MainFunction](#page-86-3) instance.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

dThe Watchdog Manager module shall have one Global Supervision Status for the

**[SWS\_WdgM\_00387]** dGlobal Supervision Status shall be statically initialized with [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1) (see Transition (18) in

The Watchdog Manager module provides a feature to postpone the error reaction (the error reaction being not setting a [correct](#page-25-3) trigger condition) for a configurable amount of time measured in multiples of the Supervision Cycle, named Expired Supervision Tolerance (see configuration parameter [WdgMExpiredSupervisionCycle-](#page-123-0)

The Expired Supervision Tolerance is implemented within the state machine of the Global Supervision Status. The defined state machine is in the state [WDGM\\_GLOBAL\\_-](#page-99-2)

dThe function [WdgM\\_MainFunction](#page-86-3) shall calculate the Global Supervision Status in every Main Function Period. The function shall compute the Global Supervision Status

The cyclic update of Global Supervision Status is necessary to trigger the timely transition from [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2) to [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0).

{DRAFT} Note that, in case of clustered software architecture, multiple [WdgM\\_Main-](#page-86-3)[Function](#page-86-3) instances may exist. In this case, Global Supervision Status can be updated

dIf the function [WdgM\\_Init](#page-72-1) [\[SWS\\_WdgM\\_00151\]](#page-72-4) was successfully called then the function shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-3) [OK](#page-99-3). And the Expired Cycle Counter shall be set to zero (0). (see Transition (13) in

**[SWS\_WdgM\_00286]** dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_-](#page-99-3) [STATUS\\_OK](#page-99-3) and the function [WdgM\\_DeInit](#page-74-3) [\[SWS\\_WdgM\\_00261\]](#page-74-1) is successfully [c](#page-99-1)alled, then the function shall change the Global Supervision Status to [WDGM\\_-](#page-99-1)

36 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Following rules shall be used to calculate the Global Supervision Status:

[GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1) (see Transitions (14), (15), (16) and (17) in

It has to be considered carefully that a deactivation of WdgM when it is in states [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2) or [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) can hinder

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) and the Local Supervision Status of all Supervised Entities are either [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) or [WDGM\\_LOCAL\\_STATUS\\_DEACTIVATED](#page-98-3) then the function [WdgM\\_MainFunction](#page-86-3) shall keep the Global Supervision Status [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) (see Transition (1) in

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0), and no Supervised Entity is in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1), then the function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) (see Transition (2) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

The Watchdog Manager module supports a feature to delay the error reaction (switching to [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1)) for a configurable amount of time. This could be used to allow clean-up activities before a watchdog reset, e.g. writing the error

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1), and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [WdgMExpiredSupervisionCycleTol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2). And increment the Expired Cycle Counter. (see

**[SWS\_WdgM\_00216]** dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STA-](#page-99-3)[TUS\\_OK](#page-99-3), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1), and the Expired Supervision Tolerance is config-

37 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

<span id="page-36-1"></span>**[SWS\_WdgM\_00078]**

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

<span id="page-36-0"></span>**[SWS\_WdgM\_00076]**

cause, writing NVRAM data.

<span id="page-36-2"></span>**[SWS\_WdgM\_00215]**

error reporting or error reaction.

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09163](#page-23-1)

Transition (3) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

ured to zero (see configuration parameter [WdgMExpiredSupervisionCycleTol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then the function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see Transition (4) in

**[SWS\_WdgM\_00217]** dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STA-](#page-99-4)[TUS\\_FAILED](#page-99-4), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0), and no Supervised Entity is in Local Supervision Status [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1), then function [WdgM\\_MainFunction](#page-86-3) shall remain in Global Supervision Status [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4). (see Transition

**[SWS\_WdgM\_00218]** dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STA-](#page-99-4)[TUS\\_FAILED](#page-99-4) and the Local Supervision Status of all Supervised Entities is either [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) or [WDGM\\_LOCAL\\_STATUS\\_DEACTIVATED](#page-98-3) then function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_-](#page-99-3)

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STA-](#page-98-1)[TUS\\_EXPIRED](#page-98-1), and the Expired Supervision Tolerance is configured to a value larger than zero (see configuration parameter [WdgMExpiredSupervisionCycle-](#page-123-0)[Tol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2). And increment the

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_EX-](#page-98-1)[PIRED](#page-98-1), and the Expired Supervision Tolerance is configured to zero (see configuration parameter [WdgMExpiredSupervisionCycleTol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_-](#page-99-0)

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_EX-](#page-98-1)[PIRED](#page-98-1), and the Expired Cycle Counter is less than the configured Expired Supervision Tolerance (see configuration parameter [WdgMExpiredSupervisionCycleTol](#page-123-0)

38 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[GLOBAL\\_STATUS\\_OK](#page-99-3) (see Transition (6) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09112,](#page-23-0) [SRS\\_ModeMgm\\_09163](#page-23-1)

Expired Cycle Counter. (see Transition (7) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

[GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see Transition (8) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

(5) in [\[SWS\\_WdgM\\_91005\]](#page-34-1))c

<span id="page-37-0"></span>**[SWS\_WdgM\_00077]**

<span id="page-37-1"></span>**[SWS\_WdgM\_00117]**

<span id="page-37-2"></span>**[SWS\_WdgM\_00219]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09163](#page-23-1)

[\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then function [WdgM\\_MainFunction](#page-86-3) shall keep Global Supervision Status [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2) and increment the Expired Cycle

dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2), the Local Supervision Status of at least one Supervised Entity is [WDGM\\_LOCAL\\_STATUS\\_EX-](#page-98-1)[PIRED](#page-98-1), and the Expired Cycle Counter is equal to the configured Expired Supervision Tolerance (see configuration parameter [WdgMExpiredSupervisionCycle-](#page-123-0)[Tol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)), then function [WdgM\\_MainFunction](#page-86-3) shall change the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see Transition (10)

**[SWS\_WdgM\_00221]** dIf the Global Supervision Status was [WDGM\\_GLOBAL\\_-](#page-99-0) [STATUS\\_STOPPED](#page-99-0), then function [WdgM\\_MainFunction](#page-86-3) shall remain in Global Supervision Status [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see Transition (11) in

dIf a call to [WdgIf\\_SetMode](#page-88-0) fails, function shall assume a global supervision failure and set the Global Supervision Status to [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0). (see

Note: see also [Section](#page-57-2) [7.5.2](#page-57-2) for the information about possible failed call to [WdgIf\\_-](#page-88-0)

This is the final state and the failure recovery mechanisms will be started. Usually a

dAlive Supervision and Deadline Supervision (timeout detection part) for each Supervised Entity shall be executed within the corresponding Main Function instance, which

39 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

watchdog reset will occur after the hardware watchdog has expired.

*Upstream requirements:* [SRS\\_ModeMgm\\_09112,](#page-23-0) [SRS\\_ModeMgm\\_09125](#page-23-3)

is identified by [WdgMMainFunctionPartitionRef](#page-139-1).c

Counter (see Transition (9) in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09163](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09110](#page-23-2)

Transition (12) in [\[SWS\\_WdgM\\_91005\]](#page-34-1))c

<span id="page-38-0"></span>**7.2 Supervision Functions**

*Status:* DRAFT

<span id="page-38-2"></span>**[SWS\_WdgM\_00413]**

<span id="page-38-3"></span>**[SWS\_WdgM\_00220]**

in [\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

[\[SWS\\_WdgM\\_91005\]](#page-34-1)).c

<span id="page-38-1"></span>**[SWS\_WdgM\_00139]**

[SetMode](#page-88-0).

<span id="page-39-2"></span>**[SWS\_WdgM\_00063]**

<span id="page-39-3"></span>**[SWS\_WdgM\_00414]**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-39-0"></span>**7.2.1 Alive Supervision**

[7.3.](#page-40-1)

to the configured Supervision Cycle.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09125](#page-23-3)

<span id="page-39-1"></span>**7.2.1.1 Alive Supervision Configuration**

without any Transitions, as shown in [Figure](#page-39-4) [7.2.](#page-39-4)

dIf the Global Supervision Status is not in the state [WDGM\\_GLOBAL\\_STATUS\\_DEACTI-](#page-99-1)[VATED](#page-99-1), then the [WdgM\\_MainFunction\(\)](#page-86-3) shall execute Alive Supervision according

dIf the Global Supervision Status is not in the state [WDGM\\_GLOBAL\\_STATUS\\_DEACTI-](#page-99-1)[VATED](#page-99-1), then the [WdgM\\_MainFunction\(\)](#page-86-3) shall execute Deadline Supervision (time-

Alive Supervision is one of the Supervision Functions of the Watchdog Manager module. The Alive Supervision offers a mechanism to periodically check the execution reliability of one or several Supervised Entities. This mechanism supports a check of

To provide Alive Supervision, the [Checkpoints](#page-14-0) and their timing constraints need to be configured. The simplest configuration for Alive Supervision is one [Checkpoint](#page-14-0)

SE3

CP3-1 WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

<span id="page-39-4"></span>**Figure 7.2: Simplest Alive Supervision [Checkpoint](#page-14-0) Configuration**

The above configuration provides backward compatibility to Alive Supervision as defined in versions before AUTOSAR Classic Platform R4.0.1, where each Supervised

Moreover, it is also possible to have more than one [Checkpoint](#page-14-0) as shown in [Figure](#page-40-1)

40 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMMaxMargin WdgMMinMargin

out detection part) according to the configured Main Function Period.c

cyclic timing constraints of independent Supervised Entities.

Entity could be supervised with one set of parameters only.

SE3

CP3-1 WdgMExpectedAliveIndications

WdgMSupervisionReferenceCycle

WdgMSupervisionReferenceCycle

WdgMSupervisionReferenceCycle

<span id="page-40-1"></span>**Figure 7.3: Multiple [Checkpoints](#page-14-0) for Alive Supervision in one Supervised Entity**

Each [Checkpoint](#page-14-0) has its own set of Alive Supervision Parameters. Transitions are not used by Alive Supervision. Although each [Checkpoint](#page-14-0) has its own parameters, it is the Supervised Entity for which status is determined based on the frequency of

The parameters of the Alive Supervision (see [WdgMAliveSupervision](#page-125-1)) depend on the Watchdog Manager Mode and are defined for per [Checkpoint](#page-14-0) (and not globally

None, some, or all of the [Checkpoints](#page-14-0) of a Supervised Entity can be configured for Alive Supervision in a given Mode. Moreover, in each Mode the Alive Supervision

The [WdgMExpectedAliveIndications](#page-125-2) [\[ECUC\\_WdgM\\_00311\]](#page-125-3) ([EAI](#page-14-3)) specifies the amount of [Expected Alive Indications](#page-14-4) from a given [Checkpoint](#page-14-0), within a

An acceptable negative variation ([WdgMMinMargin](#page-126-0) [\[ECUC\\_WdgM\\_00312\]](#page-126-1)) and acceptable positive variation ([WdgMMaxMargin](#page-126-2) [\[ECUC\\_WdgM\\_00313\]](#page-126-3)) can be config-

The Watchdog Manager module has to support a configurable amount of independent Supervised Entities. As a consequence, the following general issue has to be consid-

dThe Watchdog Manager module shall derive the required number of independent data resources to perform the Alive Supervision within the Watchdog Manager module from

41 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

CP3-3 WdgMExpectedAliveIndications

CP3-2 WdgMExpectedAliveIndications

WdgMMaxMargin WdgMMinMargin

WdgMMaxMargin WdgMMinMargin

WdgMMaxMargin WdgMMinMargin

[Checkpoints](#page-14-0).

ured.

ered.

<span id="page-40-0"></span>**[SWS\_WdgM\_00085]**

for the whole Supervised Entity).

fixed period of Supervision Cycles.

options of [Checkpoints](#page-14-0) can be different.

*Upstream requirements:* [SRS\\_ModeMgm\\_09106](#page-22-1)

the number of Supervised Entities, number of [WdgMMode](#page-122-1)s and their [WdgMAliveSu-](#page-125-1)

Examples of independent data resources in context of the Watchdog Manager module are: Alive Counters, Supervision Cycles counters, [Failed Supervision Ref](#page-14-2)[erence Cycles](#page-14-2) counters, Expired Supervision Cycles counters, Local Supervision

To send an Alive Indication, a Supervised Entity invokes the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4), which results with incrementation of an Alive Counter for the [Check-](#page-14-0)

Alive Supervision is performed by counting the number of reports from Supervised

This Supervision is executed by [WdgM\\_MainFunction](#page-86-3)s with configurable cycle times. The cyclic examination of the Counter of each [Checkpoint](#page-14-0) of a Supervised Entity by the Main Function happens at every [Supervision Reference Cycle](#page-15-4) (which is a

The Supervision Cycle and [Supervision Reference Cycle](#page-15-4) (see [WdgMSupervi](#page-126-4)[sionReferenceCycle](#page-126-4)) are the properties of an Alive Supervision of a [Checkpoint](#page-14-0)

dThe function [WdgM\\_MainFunction](#page-86-3) shall perform for each Alive Supervision ([Wdg-](#page-125-1)[MAliveSupervision](#page-125-1)) configured in the active Mode, the examination of the Alive Counter of each [Checkpoint](#page-14-0) of the Supervised Entity. The examination shall be done at the period [WdgMSupervisionReferenceCycle](#page-126-4) of the corresponding Alive

Note: During the intermediate Supervision Cycles of the Alive Supervision, the function

dThe function [WdgM\\_MainFunction](#page-86-3) shall examine an Alive Counter by checking if it is within the allowed tolerance (Expected - Min Margin; Expected + Max Margin) (see [WdgMExpectedAliveIndications](#page-125-2) [\[ECUC\\_WdgM\\_00311\]](#page-125-3), [WdgMMinMargin](#page-126-0),

42 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[WdgM\\_MainFunction](#page-86-3) does not perform the examination of Alive Counters.

Entities (by [WdgM\\_CheckpointReached](#page-79-4)) during a configurable period.

[pervision](#page-125-1)s.c

<span id="page-41-0"></span>**7.2.1.2 Alive Supervision Algorithm**

multiple of Supervision Cycle).

<span id="page-41-2"></span>**[SWS\_WdgM\_00098]**

<span id="page-41-1"></span>**[SWS\_WdgM\_00074]**

[WdgMMaxMargin](#page-126-2)).c

in a given Watchdog Manager Mode.

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

Supervision ([WdgMAliveSupervision](#page-125-1)).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

Status.

[point](#page-14-0).

If any [Checkpoint](#page-14-0) of a Supervised Entity fails the examination, then the result of Alive

dIf the function [WdgM\\_MainFunction](#page-86-3) detects a deviation between the counted Alive Indications and the expected amount of alive indications [\[ECUC\\_WdgM\\_00311\]](#page-125-3) (including tolerance margins [\[ECUC\\_WdgM\\_00312\]](#page-126-1), [\[ECUC\\_WdgM\\_00313\]](#page-126-3)) for any [Checkpoint](#page-14-0) of a Supervised Entity, then Alive Supervision at this [Supervision](#page-15-4) [Reference Cycle](#page-15-4) for this Supervised Entity shall be defined as [incorrect](#page-25-4). Other-

If a [Checkpoint](#page-14-0) is not Alive-Supervised in a mode, then it is ignored by Watchdog

dThe function [WdgM\\_MainFunction](#page-86-3) shall not perform the examination of the Alive Counter of a [Checkpoint](#page-14-0) if no corresponding Alive Supervision ([WdgMAliveSuper-](#page-125-1)

Deadline Supervision checks the timing constraints of non-cyclic Supervised Entities. In these Supervised Entities, a certain event happens and a following event happens within a given time span. This time span can have a maximum and minimum deadline

For every Deadline Supervision, two [Checkpoints](#page-14-0) connected by a Transition are configured. The Deadline is attached to the Transition from the Start [Checkpoint](#page-14-0) to the End [Checkpoint](#page-14-0). The simplest Deadline Supervision configuration contains two

43 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09112,](#page-23-0) [SRS\\_ModeMgm\\_09143](#page-23-4)

[vision](#page-125-1)) is defined in the active Watchdog Manager Mode.c

<span id="page-42-1"></span>**7.2.2.1 Deadline Supervision Configuration**

[Checkpoints](#page-14-0) and one Transition, as shown in [Figure](#page-43-0) [7.4.](#page-43-0)

Supervision for the Supervised Entity is set to [incorrect](#page-25-4).

*Upstream requirements:* [SRS\\_ModeMgm\\_09112](#page-23-0)

wise, it shall be defined as [correct](#page-25-3).c

<span id="page-42-3"></span>**[SWS\_WdgM\_00115]**

<span id="page-42-2"></span>**[SWS\_WdgM\_00083]**

<span id="page-42-0"></span>**7.2.2 Deadline Supervision**

(time window).

Manager.

SE4

CP4-1

CP4-2

<span id="page-43-0"></span>**Figure 7.4: Simplest Deadline Supervision Configuration**

More than one Transition can be defined in a Supervised Entity. The Transitions and [Checkpoints](#page-14-0) do not have to form a closed [Graph](#page-15-0). Since only the Start and End (Stop) [Checkpoints](#page-14-0) are considered by this Supervision Function, there can be independent [Graphs](#page-15-0), as shown in [Figure](#page-43-1) [7.5.](#page-43-1) Moreover, the [Checkpoints](#page-14-0) can be

SE4

<span id="page-43-1"></span>**Figure 7.5: Multiple Transitions for Deadline Supervision in one Supervised Entity**

The parameters of the Deadline Supervision (see [WdgMDeadlineSupervision](#page-128-2)) depend on the Watchdog Manager Mode ([WdgMMode](#page-122-1)) and are defined for per a set of two [Checkpoints](#page-14-0). None, some, or all of the [Checkpoints](#page-14-0) of a Supervised Entity

A Deadline Supervision is defined as a set of Transitions with time con[s](#page-14-5)traints. A Transition is defined as two references to two [Checkpoints](#page-14-0), called

44 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

The configuration of Deadline Supervision is similar to the one of Alive Supervision.

CP4-3

CP4-4

+ WdgMDeadlineMin,+ WdgMDeadlineMax

CP4-1

CP4-2

+ WdgMDeadlineMin,+ WdgMDeadlineMax

CP4-5

can be configured for Deadline Supervision in a given Mode.

+WdgMDeadlineMin, +WdgMDeadlineMax

chained.

+ WdgMDeadlineMin,+ WdgMDeadlineMax

[Deadline Start Checkpoint](#page-14-5) and [Deadline End Checkpoint](#page-14-6) ([WdgMDead](#page-129-1)[lineStartRef](#page-129-1) and [WdgMDeadlineStopRef](#page-129-2)). A Transition has minimum and maximum time ( [WdgMDeadlineMin](#page-129-0) [\[ECUC\\_WdgM\\_00317\]](#page-129-3), [WdgMDeadlineMax](#page-128-0)

**[SWS\_WdgM\_00293]** dThe Watchdog Manager module shall derive the required number of independent data resources to perform the Deadline Supervision within the Watchdog Manager module from the number of Supervised Entities, number of [Wdg-](#page-122-1)

For each [Deadline Start Checkpoints](#page-14-5) (i.e. [Checkpoint](#page-14-0) referenced by [Wdg-](#page-129-1)[MDeadlineStartRef](#page-129-1)), Watchdog Manager has a timestamp variable storing the time

A timestamp variable for Deadline Supervision is obtained by reading OS tick. For each

An OS counter can be shared between Supervised Entities, or a separate OS counter can be used for each Supervised Entity (implementation-specific). In case OS-Applications/partitioning is used and a counter is shared across Supervised Entities belonging to different OS-applications, then the list of allowed OS-Applications to ac-

**[SWS\_WdgM\_CONSTR\_06513]** dFor each Supervised Entity, an OS counter shall be configured (see [WdgMOSCounter](#page-114-0), [\[ECUC\\_WdgM\\_00361\]](#page-114-1)) if at least one Deadline Supervision is configured for the Supervised Entity in any of the Watchdog Manager

**[SWS\_WdgM\_CONSTR\_06514]** dThe OS counters for each Supervised Entity shall be configured to be accessible from the OsApplication which contains the Supervised

**[SWS\_WdgM\_CONSTR\_06515]** dThe OS counters for each Supervised Entity shall be configured to be also accessible from the OsApplication which calls [WdgM\\_Main-](#page-86-3)

dTo determine the timestamp and to compute the timestamp differences, the function [WdgM\\_CheckpointReached](#page-79-4) shall use OS function [GetElapsedValue](#page-88-3), using

45 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[Function](#page-86-3), if [WdgMEnableTimeoutDetection](#page-108-0) is set to true.c

cess the counter needs to be configured (OsCounterAccessingApplication).

[\[ECUC\\_WdgM\\_00318\]](#page-128-3)).

Modes.c

Entity.c

<span id="page-44-1"></span>**[SWS\_WdgM\_00373]**

*Upstream requirements:* [RS\\_HM\\_09235](#page-21-2)

[MMode](#page-122-1)s and their [WdgMDeadlineSupervision](#page-128-2)s.c

<span id="page-44-0"></span>**7.2.2.2 Deadline Supervision Algorithm**

when that [Checkpoint](#page-14-0) has been reached.

Supervised Entity, an OS counter is configured.

as 1st parameter the [CounterID](#page-88-4) that is configured for the Supervised Entity. To determine the timestamp and to compute the timestamp differences, the function [WdgM\\_-](#page-79-4) [CheckpointReached](#page-79-4) (for detection of both early arrivals and delays) and the function [WdgM\\_MainFunction](#page-86-3) (for detection of timeouts) shall use OS function [GetElapsed-](#page-88-3)[Value](#page-88-3), using as 1st parameter the [CounterID](#page-88-4) that is configured for the Supervised

The timestamps are in ticks. However, the Watchdog deadline configuration is in sec-

dFor scaling of timestamp difference to the limit values ([WdgMDeadlineMin](#page-129-0) and [WdgMDeadlineMax](#page-128-0)) (see [\[SWS\\_WdgM\\_00294\]](#page-46-1), the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4) (for detection of early arrivals and delays) and the function [WdgM\\_-](#page-86-3) [MainFunction](#page-86-3) (for detection of timeouts) shall use OsSecondsPerTick configuration

During the initialization, all the timestamps of [Deadline Start Checkpoints](#page-14-5) (i.e.

dThe function [WdgM\\_Init](#page-72-1) shall for all [Deadline Start Checkpoints](#page-14-5) set their

When a [Deadline Start Checkpoint](#page-14-5) (i.e. [Checkpoint](#page-14-0) referenced by [Wdg-](#page-129-1)[MDeadlineStartRef](#page-129-1)) is reached, a Supervised Entity invokes the function [WdgM\\_-](#page-79-4) [CheckpointReached](#page-79-4), which results with the execution of Deadline Supervision.

<span id="page-45-2"></span>**[SWS\_WdgM\_00228]** dWhen the [Deadline Start Checkpoint](#page-14-5) is reached and this [Checkpoint](#page-14-0) is referenced in the active Mode, then the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4) shall record the current timestamp under the timestamp of the reached [Deadline Start Checkpoint](#page-14-5). The current timestamp shall be used as the reference for examining the time of the corresponding [Deadline End Checkpoint](#page-14-6).c

The function [WdgM\\_CheckpointReached](#page-79-4) shall determine the current timestamp by

[\[SWS\\_WdgM\\_00228\]](#page-45-2) means that the timestamp of the reached [Deadline Start](#page-14-5) [Checkpoint](#page-14-5) is overwritten by the current timestamp, regardless of the value (just before the overwriting) of the reached [Deadline Start Checkpoint](#page-14-5). Moreover, [\[SWS\\_WdgM\\_00228\]](#page-45-2) means that it is not considered as an error by Deadline Super-

46 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[Checkpoint](#page-14-0) referenced by [WdgMDeadlineStartRef](#page-129-1)) are cleared – set to 0.

Entity (see [WdgMOSCounter](#page-114-0), [\[ECUC\\_WdgM\\_00361\]](#page-114-1))c

<span id="page-45-0"></span>**[SWS\_WdgM\_00374]**

<span id="page-45-1"></span>**[SWS\_WdgM\_00298]**

invoking the OS functions ()

timestamps to 0.c

parameter.c

*Upstream requirements:* [RS\\_HM\\_09235](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

onds. The scaling between ticks and seconds is configured in OS.

vision if a given [Deadline Start Checkpoint](#page-14-5) is reached several times without reaching the corresponding [Deadline End Checkpoint](#page-14-6) (each time the timestamp

<span id="page-46-3"></span>**[SWS\_WdgM\_00229]** dWhen the [Deadline End Checkpoint](#page-14-6) is reached and this [Checkpoint](#page-14-0) is referenced in the active Mode, and timestamp of the corresponding [Deadline Start Checkpoint](#page-14-5) is <>0, then the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4) shall measure the time difference between current timestamp and the corresponding [Deadline Start Checkpoint](#page-14-5) timestamp. Then, the function shall clear (i.e. set to 0) the timestamp of the corresponding [Deadline Start Check-](#page-14-5)

<span id="page-46-2"></span>**[SWS\_WdgM\_00354]** dWhen the [Deadline End Checkpoint](#page-14-6) is reached and this [Checkpoint](#page-14-0) is referenced in the active Mode, and timestamp of the corresponding [Deadline Start Checkpoint](#page-14-5) is =0, then the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4) shall exit with success (without measuring the time difference).c

[\[SWS\\_WdgM\\_00354\]](#page-46-2) means that it is not considered as an error by Deadline Supervision if a given [Deadline End Checkpoint](#page-14-6) is reached several times in a sequence.

<span id="page-46-1"></span>**[SWS\_WdgM\_00294]** dIf the measured time difference (see [\[SWS\\_WdgM\\_00229\]](#page-46-3)) is not within the minimum and the maximum limits (that is, the time difference is either less than [WdgMDeadlineMin](#page-129-0) or greater than [WdgMDeadlineMax](#page-128-0)), then the function [WdgM\\_CheckpointReached](#page-79-4) shall define the result of Deadline Supervision for this

Note: If the maximum limit ([WdgMDeadlineMax](#page-128-0)) is configured with value 'INF', it is not

**[SWS\_WdgM\_00299]** dFor any reported [Checkpoint](#page-14-0) that is neither a [Deadline](#page-14-5) [Start Checkpoint](#page-14-5) nor a [Deadline End Checkpoint](#page-14-6), the function [WdgM\\_-](#page-79-4) [CheckpointReached](#page-79-4) [\[SWS\\_WdgM\\_00263\]](#page-79-2) shall ignore this [Checkpoint](#page-14-0) and not

dIf Deadline Timeout detection is enabled [i.e. [WdgMEnableTimeoutDetection](#page-108-0) [\[ECUC\\_WdgM\\_00363\]](#page-108-1) is set to 'true'] then, for all Deadline Supervisions configured in the active mode, if timestamp of the corresponding [Deadline Start Check](#page-14-5)[point](#page-14-5) is <>0 (i.e. if the Start [Checkpoint](#page-14-0) is reported but corresponding End [Check](#page-14-0)[point](#page-14-0) is not yet reported), then the function [WdgM\\_MainFunction](#page-86-3) shall measure the time difference between current timestamp and the corresponding [Deadline Start](#page-14-5) [Checkpoint](#page-14-5) timestamp. If the measured time difference exceeds (is greater than)

47 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Supervised Entity as [incorrect](#page-25-4). Otherwise, it shall be defined as correct.c

necessary to check whether time difference is greater than the limit.

update the result of the Deadline Supervision for the Supervised Entity.c

is just updated).

[point](#page-14-5).c

<span id="page-46-0"></span>**[SWS\_WdgM\_00403]**

*Upstream requirements:* [RS\\_HM\\_09235](#page-21-2)

maximum limit ([WdgMDeadlineMax](#page-128-0)), then the function [WdgM\\_MainFunction](#page-86-3) shall define the result of Deadline Supervision for the Supervised Entity as [incorrect](#page-25-4).c

Note: With this, it is possible to detect error in case [Deadline End Checkpoint](#page-14-6) is

Logical Supervision checks if the code of Supervised Entities is executed in the [cor-](#page-25-3)

For every Logical Supervision, there is a [Graph](#page-15-0) of [Checkpoints](#page-14-0) connected by Transitions. The [Graph](#page-15-0) abstracts the behavior of the Supervised Entity for the Watchdog

As an example for a Supervised Entity, let us consider the following code fragment,

This Supervised Entity can be represented by the [Graph](#page-15-0) shown by [Figure](#page-48-0) [7.6.](#page-48-0)

48 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

never reached (timeout detection part of Deadline Supervision).

<span id="page-47-0"></span>**7.2.3 Logical Supervision**

<span id="page-47-1"></span>**7.2.3.1 Logical Supervision Configuration**

which contains the [Checkpoints](#page-14-0) CP0-0 to CP0-6.

a[i] = 0;

[rect](#page-25-3) sequence.

Manager module.

CP0-0 i = 0;

CP0-4 else

CP0-5 i++;

CP0-6 }

CP0-1 while(i < n) {

CP0-2 if (a[i] < b[i]) CP0-3 a[i] = b[i];

SE0 CP0-0

CP0-1

CP0-2

CP0-3 CP0-4

CP0-5

CP0-6

<span id="page-48-0"></span>**Figure 7.6: Example [Control Flow Graph](#page-15-3)**

A more abstract view of the Supervised Entity is given by the [Graph](#page-15-0) shown in [Figure](#page-48-1)

SE0

CP0-0

CP0-1

CP0-6

<span id="page-48-1"></span>**Figure 7.7: Abstracted Example [Control Flow Graph](#page-15-3)**

49 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[7.7,](#page-48-1) where the [Checkpoint](#page-14-0) CP0-1 represents the complete while loop.

There are two types of [Graphs](#page-15-0) for Logical Supervision. Firstly, there is an [Internal](#page-15-1) [Graph](#page-15-1), in which all the [Checkpoints](#page-14-0) belong to the same Supervised Entity and the

Second, there is an [External Graph](#page-15-2), in which at least two [Checkpoints](#page-14-0) belong to different Supervised Entities. The [Checkpoints](#page-14-0) are connected with External Transi-

There are two types of [Graphs](#page-15-0) for Logical Supervision. The main difference of the [In](#page-15-1)[ternal Graphs](#page-15-1) and [External Graphs](#page-15-2) is that an [Internal Graph](#page-15-1) is a property of a Supervised Entity and is Mode independent (i.e. its structure does not change by switching Watchdog Manager Modes, even though its supervision behavior can be disabled if the Supervised Entity is disabled in a Mode), whereas an [External Graph](#page-15-2)

The parameters of the Logical Supervision for [Internal Graphs](#page-15-1) are Internal Transitions (see [WdgMInternalTransition](#page-116-1)), which are contained in a Supervised Entity ([WdgMSupervisedEntity](#page-112-0)). Each Internal Transition connects two [Checkpoints](#page-14-0). This means that all the modes share the same Internal Transitions. It is only possible to deactivate a Supervised Entity in a Mode, which makes its Logical Supervision of

The parameters of the [External Graphs](#page-15-2) (see [WdgMExternalLogicalSupervi](#page-130-1)[sion](#page-130-1)) are contained in a Mode ([WdgMMode](#page-122-1)). Each External Transition connects two

**[SWS\_WdgM\_00366]** dThe Watchdog Manager module shall derive the required number of independent data resources to perform the Logical Supervision within the Watchdog Manager module from the number of Supervised Entities, number of [Wdg-](#page-122-1)[MMode](#page-122-1)s and their [WdgMExternalLogicalSupervision](#page-130-1)s and [WdgMInternal-](#page-116-1)

Immediately after initialization of the Watchdog Manager there has not yet been a [Checkpoint](#page-14-0) reported, i.e. Logical Supervision for the Supervised Entity is inactive.

Each [Internal Graph](#page-15-1) represents one Logical Supervision. Assuming N [Internal](#page-15-1) [Graphs](#page-15-1), this means that a Supervised Entity has N results from Logical Supervision for the Supervised Entity (Note: currently N is limited up to one per Supervised Entity).

Each [External Graph](#page-15-2) represents one Logical Supervision, but it spans across possibly several Supervised Entities. Assuming M [External Graphs](#page-15-2) that cross a Super-

50 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

This information is held in the Activity Flag (one flag per [Graph](#page-15-0)).

The [Checkpoints](#page-14-0) exist irrespective if they are connected by any Transitions.

[Checkpoints](#page-14-0) are connected by Internal Transitions.

tions.

is Mode dependent.

[Checkpoints](#page-14-0).

[Transition](#page-116-1)s.c

<span id="page-49-0"></span>**7.2.3.2 Logical Supervision Algorithm**

Internal Transitions inactive.

vised Entity, this results with M results from the Logical Supervision for the Supervised

dThe Watchdog Manager module shall maintain an Activity Flag for each [Graph](#page-15-0).c

dThe function [WdgM\\_Init](#page-72-1) shall set the Activity Flag for each [Graph](#page-15-0) to false.c

Each [Graph](#page-15-0) may have one or more Initial [Checkpoints](#page-14-0). Initial [Checkpoints](#page-14-0) are

To notify reaching a [Checkpoint](#page-14-0), a Supervised Entity invokes the function [WdgM\\_-](#page-79-4) [CheckpointReached](#page-79-4), which results with execution of Logical Supervision algorithm.

To verify if transitions are valid, the algorithm needs to store the most recently reached [Checkpoint](#page-14-0). For every [External Graph](#page-15-2) and [Internal Graph](#page-15-1), the Watchdog

Because a [Checkpoint](#page-14-0) can belong to multiple [Graphs](#page-15-0), the function [WdgM\\_Check](#page-79-4)[pointReached](#page-79-4) has to be able to identify to which [Graph](#page-15-0)(s) a [Checkpoint](#page-14-0) belongs.

dThe Watchdog Manager module shall identify to which [Graph](#page-15-0)(s) each [Checkpoint](#page-14-0)

dThe function [WdgM\\_CheckpointReached](#page-79-4) shall store the [Checkpoint](#page-14-0) that has been most recently reported by a Supervised Entity, for each [Graph](#page-15-0) (see [WdgM\\_-](#page-79-4)

If the Activity Flag for a [Graph](#page-15-0) is true, the function [WdgM\\_CheckpointReached](#page-79-4) checks for each new [Checkpoint](#page-14-0) if the Transition between the stored [Checkpoint](#page-14-0)

51 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

Entity.

<span id="page-50-2"></span>**[SWS\_WdgM\_00271]**

<span id="page-50-0"></span>**[SWS\_WdgM\_00296]**

<span id="page-50-3"></span>**[SWS\_WdgM\_00295]**

<span id="page-50-1"></span>**[SWS\_WdgM\_00246]**

belongs.c

*Status:* DRAFT

*Status:* DRAFT

[CheckpointReached](#page-79-4) [\[SWS\\_WdgM\\_00263\]](#page-79-2)).

and the newly reported [Checkpoint](#page-14-0) is allowed.c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

[Checkpoints](#page-14-0) with which a [Graph](#page-15-0) can start.

Manger stores the most recently reached [Checkpoint](#page-14-0).

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

<span id="page-51-1"></span>**[SWS\_WdgM\_00274]**

following checks:

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

[correct](#page-25-3), otherwise [incorrect](#page-25-4).

were called in the right sequence, then:

previously called in a wrong sequence):

were called in the right sequence, then:

[incorrect](#page-25-4).

[correct](#page-25-4).

<span id="page-51-0"></span>**[SWS\_WdgM\_00252]**

[rect](#page-25-4).

following checks:

c

dThe function [WdgM\\_CheckpointReached](#page-79-4) [\[SWS\\_WdgM\\_00263\]](#page-79-2) shall verify if the reported [Checkpoint](#page-14-0) belonging to an [Internal Graph](#page-15-1) is a [correct](#page-25-3) one by the

1. If the Activity Flag for the [Graph](#page-15-0) of the reported [Checkpoint](#page-14-0) is false, then:

• If the [Checkpoint](#page-14-0) is an Initial [Checkpoint](#page-14-0) ([WdgMInternalCheckpoin](#page-113-0)[tInitialRef](#page-113-0)) the result of Logical Supervision for the Supervised Entity is

• If the reported [Checkpoint](#page-14-0) is a successor of the stored [Check](#page-14-0)[point](#page-14-0) within the [Graph](#page-15-0) of the reported [Checkpoint](#page-14-0) (this means there is an [WdgMInternalTransition](#page-116-1) with [WdgMInternalTransition-](#page-117-0)[SourceRef](#page-117-0) and [WdgMInternalTransitionDestRef](#page-117-1)), then the result of this Logical Supervision of the Supervised Entity is [correct](#page-25-3), otherwise

2. Else if Activity Flag is true and all previously called [Checkpoints](#page-14-0) of this [Graph](#page-15-0)

3. Else (i.e. Activity Flag is true, but at least one [Checkpoint](#page-14-0) in this [Graph](#page-15-0) was

A similar check takes place for [Checkpoints](#page-14-0) belonging to [External Graphs](#page-15-2).

dThe function [WdgM\\_CheckpointReached](#page-79-4) [\[SWS\\_WdgM\\_00263\]](#page-79-2) shall verify if the reported [Checkpoint](#page-14-0) belonging to an [External Graph](#page-15-2) is a [correct](#page-25-3) one by the

1. If the Activity Flag for the [Graph](#page-15-0) of the reported [Checkpoint](#page-14-0) is false, then:

• If the [Checkpoint](#page-14-0) is an Initial [Checkpoint](#page-14-0) ([WdgMExternalCheckpoin](#page-132-0)[tInitialRef](#page-132-0)), then the result of this Logical Supervision within the Supervised Entity of the reported [Checkpoint](#page-14-0) is [correct](#page-25-3), otherwise [incor-](#page-25-4)

2. Else if Activity Flag is true and all previously called [Checkpoints](#page-14-0) of this [Graph](#page-15-0)

52 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

• The result of this Logical Supervision of the Supervised Entity keeps [in-](#page-25-4)

• If the reported [Checkpoint](#page-14-0) is a successor of the stored [Check](#page-14-0)[point](#page-14-0) within the [Graph](#page-15-0) of the reported [Checkpoint](#page-14-0) (this means there is an [WdgMExternalTransition](#page-133-1) with [WdgMExternalTransition-](#page-133-2)[SourceRef](#page-133-2) and [WdgMExternalTransitionDestRef](#page-133-3)), then the result of this Logical Supervision for Supervised Entity of the reported [Checkpoint](#page-14-0)

3. Else (i.e. Activity Flag is true, but at least one [Checkpoint](#page-14-0) in this [Graph](#page-15-0) was

The above requirement means that in case of an [incorrect](#page-25-4) External Transition, the Supervised Entity that is considered as erroneous is the one that reported the [incor-](#page-25-4)

If a [Checkpoint](#page-14-0) is one of the initial [Checkpoints](#page-14-0) of a [Graph](#page-15-0), then the [Graph](#page-15-0) is set

dIf the function [WdgM\\_CheckpointReached](#page-79-4) determines that the result of the Logical Supervision for the given [Checkpoint](#page-14-0) is correct, and the [Checkpoint](#page-14-0) is defined as an initial one, then the function [WdgM\\_CheckpointReached](#page-79-4) shall set the Activity Flag

dIf the function [WdgM\\_CheckpointReached](#page-79-4) determines that the result of the Logical Supervision for the given [Checkpoint](#page-14-0) is correct, and the [Checkpoint](#page-14-0) is defined as a final one, then the function [WdgM\\_CheckpointReached](#page-79-4) shall set the Activity Flag

As a result, after the report from a Final [Checkpoint](#page-14-0), the [correct](#page-25-3) reports within the same [Graph](#page-15-0) are only from Initial [Checkpoints](#page-14-0) (Note: for an evaluation of the [Graph](#page-15-0), any reports from the [Checkpoints](#page-14-0) not belonging to the [Graph](#page-15-0) are ignored,

A [Checkpoint](#page-14-0) can belong to multiple [Graphs](#page-15-0) (can be a combination of [Inter](#page-15-1)[nal Graphs](#page-15-1) and [External Graphs](#page-15-2)). This means that both the check defined in [\[SWS\\_WdgM\\_00274\]](#page-51-1) and the one in [\[SWS\\_WdgM\\_00252\]](#page-51-0) can be executed simultaneously, and also means that, in any execution of [WdgM\\_CheckpointReached](#page-79-4)

53 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

• The result of this Logical Supervision of the Supervised Entity keeps incor-

is correct, otherwise incorrect.

previously called in a wrong sequence):

rect.

[rect](#page-25-4) [Checkpoint](#page-14-0).c

<span id="page-52-0"></span>**[SWS\_WdgM\_00273]**

<span id="page-52-1"></span>**[SWS\_WdgM\_00331]**

of the corresponding [Graph](#page-15-0) to true.c

of the corresponding [Graph](#page-15-0) to false.c

see [\[SWS\\_WdgM\\_00297\]](#page-53-4)).

The reverse applies for the Final [Checkpoint](#page-14-0).

as active.

and if the reported [Checkpoint](#page-14-0) belongs to any [Internal Graphs](#page-15-1) or [External](#page-15-2) [Graphs](#page-15-2), the function can set the result of Logical Supervision for each corresponding Supervised Entity to [correct](#page-25-3) (for all belonging [Graphs](#page-15-0)) or [incorrect](#page-25-4) (for all or a

If the reported [Checkpoint](#page-14-0) does not belong to any [Graph](#page-15-0), then the result of Logical Supervision is not be updated. This is because the [Checkpoint](#page-14-0) may be used by other

dFor any reported [Checkpoint](#page-14-0) that does not belong to any [Graph](#page-15-0), the function [WdgM\\_CheckpointReached](#page-79-4) [\[SWS\\_WdgM\\_00263\]](#page-79-2) shall ignore it and not update the

The Watchdog Manager module initiates a number of mechanisms to recover from supervision failures. These range from local error recovery within the Supervised Entity

The Watchdog Manager module informs SW-Cs and CDDs about supervision failures via the RTE Mode mechanism. The SW-C and CDDs can then take its actions to

The Watchdog Manager module registers an entry with the Diagnostic Event Manager (DEM) when Watchdog Manages reaches the state [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-0) [STOPPED](#page-99-0). An SW-C or a CDD can take recovery actions based on that error entry.

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-3) [SRS\\_BSW\\_00458,](#page-22-2) [SRS\\_BSW\\_00469,](#page-22-3) [SRS\\_BSW\\_-](#page-22-4)

dWithin the first call of [WdgM\\_MainFunction](#page-86-3) after [WdgM\\_Init](#page-72-1) and when the resetcause was that in the previous operation cycle the Global Supervision Status had [r](#page-68-4)eached [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) and if the parameter [WDGM\\_E\\_SUPERVI-](#page-68-4)

54 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[00470,](#page-22-4) [SRS\\_ModeMgm\\_09159](#page-23-7)

recover from that failure. (see [\[SWS\\_WdgM\\_00197\]](#page-102-2), [\[SWS\\_WdgM\\_00198\]](#page-102-3)).

<span id="page-53-2"></span>**7.3.2 Report to DEM in [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0)**

*Upstream requirements:* [SRS\\_ModeMgm\\_09221,](#page-23-5) [SRS\\_ModeMgm\\_09222](#page-23-6)

result of the Logical Supervision for the Supervised Entity.c

<span id="page-53-0"></span>**7.3 Error Handling / Failure Recovery**

<span id="page-53-1"></span>**7.3.1 RTE Mode Mechanism Notifications**

part of belonging [Graphs](#page-15-0)).

<span id="page-53-4"></span>**[SWS\_WdgM\_00297]**

to a global reset of the ECU.

<span id="page-53-3"></span>**[SWS\_WdgM\_00129]**

Supervision Functions (Alive or Deadline).

[SION](#page-68-4) is configured, the Watchdog Manager module shall report an error status FAILED

In the state [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0), the Watchdog Manager module stops setting the trigger condition to Watchdog Interface. As a result, after the timeout of the

For applications which need a microcontroller reset as soon as an unrecoverable supervision failure is detected, or to have the independent shutdown path from the Hardware Watchdog, the Watchdog Manager module can perform an immediate reset of

dIf the configuration parameter [WdgMImmediateReset](#page-108-2) [\[ECUC\\_WdgM\\_00339\]](#page-108-3) is set to TRUE and the Global Supervision Status has reached the state [WDGM\\_GLOBAL\\_-](#page-99-0) [STATUS\\_STOPPED](#page-99-0), the Watchdog Manager module shall call the MCU service [Mcu\\_-](#page-89-3)

dThe parameter [WdgMImmediateReset](#page-108-2) [\[ECUC\\_WdgM\\_00339\]](#page-108-3) may only be set to TRUE if the McuPerformResetApi (defined in SWS MCU Driver [\[8\]](#page-16-10)) is set to TRUE.c

dIn case of an immediate MCU reset, the Watchdog Manager module shall not provide

55 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-54-4"></span>**[SWS\_WdgM\_CONSTR\_06500] Interface provision in MCU driver**

a notification to the application via the RTE mode mechanism.c

for [WDGM\\_E\\_SUPERVISION](#page-68-4) to the DEM.c

<span id="page-54-1"></span>**7.3.4 MCU Reset**

<span id="page-54-2"></span>**[SWS\_WdgM\_00133]**

<span id="page-54-3"></span>**[SWS\_WdgM\_00134]**

the MCU.

<span id="page-54-0"></span>**7.3.3 Not Setting the Watchdog Trigger Condition**

hardware watchdog, it will cause a reset of the ECU.

*Upstream requirements:* [SRS\\_ModeMgm\\_09169](#page-23-8)

[PerformReset](#page-89-3) on the MCU Driver module.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09169](#page-23-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_09169](#page-23-8)

See [Section](#page-55-2) [7.4.2](#page-55-2) for the corresponding requirements.

<span id="page-55-0"></span>**7.4 Watchdog Handling**

execution is running properly.

instance will cause a reset.

<span id="page-55-3"></span>**[SWS\_WdgM\_00002]**

<span id="page-55-4"></span>**[SWS\_WdgM\_00223]**

dogs.c

instructs the Watchdog Driver to continue triggering.

<span id="page-55-1"></span>**7.4.1 Support for Multiple Watchdog Instances**

an internal and an external watchdog in parallel).

<span id="page-55-2"></span>**7.4.2 Setting the Trigger Conditions**

*Upstream requirements:* [SRS\\_ModeMgm\\_09028,](#page-22-5) [SRS\\_ModeMgm\\_09233](#page-24-0)

The handling of watchdogs is an important feature of the Watchdog Manager module. It prevents the ECU from resets by expired hardware watchdog instances while program

Usually hardware watchdogs have their own timing constraints and the trigger for each watchdog instance must be performed cyclically within a maximum time span or within a defined time window according to the timing constraints of the corresponding watchdog instance. If the trigger does not occur, the corresponding hardware watchdog

The actual timing of watchdog triggering is encapsulated in the Watchdog Driver. The Watchdog Manager only sets via the Watchdog Interface a triggering condition that

Some hardware platforms can be designed to have multiple watchdog instances (i.e.

dThe Watchdog Manager module shall support the parallel usage of multiple watch-

The Watchdog Manager module uses the service [WdgIf\\_SetTriggerCondition](#page-88-2) of the Watchdog Interface modules to set (update) the trigger condition of the watchdogs. This service requires the watchdog device index and the timeout/counter as a

*Upstream requirements:* [SRS\\_ModeMgm\\_09143,](#page-23-4) [SRS\\_ModeMgm\\_09161,](#page-23-9) [SRS\\_ModeMgm\\_-](#page-23-10)

dThe Watchdog Manager module shall update the trigger condition every time the Global Supervision Status has been recomputed. The following rules shall be used

1. For the states [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3), [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) and [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2), the function [WdgM\\_MainFunction](#page-86-3)

56 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

parameter (see configuration parameter [WdgMTrigger](#page-134-1) [\[ECUC\\_WdgM\\_00331\]](#page-134-2)).

[09226,](#page-23-10) [SRS\\_ModeMgm\\_09231](#page-23-11)

to derive the decision, how to set the triggering condition:

shall correctly set the trigger conditions.

2. For the state [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0), the function [WdgM\\_MainFunc](#page-86-3)[tion](#page-86-3) shall set the trigger condition to 0, which results in a reset through HW

3. For the state [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1), the function [WdgM\\_Main-](#page-86-3)[Function](#page-86-3) shall not perform setting of the trigger condition (because this state

dIf the Global Supervision Status has recomputed as [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-3) [OK](#page-99-3), then the Watchdog Manager module shall call [WdgIf\\_SetTriggerCondi](#page-88-2)[tion](#page-88-2) for all watchdogs not configured as [WDGIF\\_OFF\\_MODE](#page-70-4) [\[ECUC\\_WdgM\\_00332\]](#page-135-0) with <parameter for id> set to [WdgMWatchdogDeviceRef](#page-119-1) [\[ECUC\\_WdgM\\_00348\]](#page-118-1) and <parameter for trigger condition> set to [WdgMTriggerConditionValue](#page-135-1)

dIf the Global Supervision Status has recomputed as [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-4) [FAILED](#page-99-4), then the Watchdog Manager module shall call [WdgIf\\_SetTriggerCondi](#page-88-2)[tion](#page-88-2) for all watchdogs not configured as [WDGIF\\_OFF\\_MODE](#page-70-4) [\[ECUC\\_WdgM\\_00332\]](#page-135-0) with <parameter for id> set to [WdgMWatchdogDeviceRef](#page-119-1) [\[ECUC\\_WdgM\\_00348\]](#page-118-1) and <parameter for trigger condition> set to [WdgMTriggerConditionValue](#page-135-1)

dIf the Global Supervision Status has recomputed as [WDGM\\_GLOBAL\\_STATUS\\_EX-](#page-99-2)[PIRED](#page-99-2), then the Watchdog Manager module shall call [WdgIf\\_SetTriggerCondi](#page-88-2)[tion](#page-88-2) for all watchdogs not configured as [WDGIF\\_OFF\\_MODE](#page-70-4) [\[ECUC\\_WdgM\\_00332\]](#page-135-0) with <parameter for id> set to [WdgMWatchdogDeviceRef](#page-119-1) [\[ECUC\\_WdgM\\_00348\]](#page-118-1) and <parameter for trigger condition> set to [WdgMTriggerConditionValue](#page-135-1)

dIf the Global Supervision Status has recomputed as [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-0) [STOPPED](#page-99-0), then the Watchdog Manager module shall call [WdgIf\\_SetTriggerCon](#page-88-2)[dition](#page-88-2) for all watchdogs not configured as [WDGIF\\_OFF\\_MODE](#page-70-4) [\[ECUC\\_WdgM\\_00332\]](#page-135-0)

57 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

means that the Watchdog Manager module is not properly initialized).

*Upstream requirements:* [SRS\\_ModeMgm\\_09143,](#page-23-4) [SRS\\_ModeMgm\\_09231](#page-23-11)

watchdog(s).

<span id="page-56-0"></span>**[SWS\_WdgM\_00119]**

[\[ECUC\\_WdgM\\_00333\]](#page-135-2).c

<span id="page-56-1"></span>**[SWS\_WdgM\_00120]**

[\[ECUC\\_WdgM\\_00333\]](#page-135-2).c

<span id="page-56-2"></span>**[SWS\_WdgM\_00121]**

[\[ECUC\\_WdgM\\_00333\]](#page-135-2).c

<span id="page-56-3"></span>**[SWS\_WdgM\_00122]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09231](#page-23-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09231](#page-23-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09231](#page-23-11)

c

with <parameter for id> set to [WdgMWatchdogDeviceRef](#page-119-1) [\[ECUC\\_WdgM\\_00348\]](#page-118-1) and

Setting the trigger condition to zero will immediately prevent the Watchdog Driver mod-

The function [WdgM\\_SetMode](#page-76-5) (see [\[SWS\\_WdgM\\_00154\]](#page-76-1)) is used to switch between different modes. The modes are statically configured and contained in the Watchdog

**[SWS\_WdgM\_00182]** dIf the current global status is [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) or [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) then for each Supervised Entity that is activated in the new mode (passed to function [WdgM\\_SetMode](#page-76-5) as parameter), the function [WdgM\\_-](#page-76-5)

Switching to the mode where a Supervised Entity is deactivated clears also errors that

**[SWS\_WdgM\_00315]** dIf the current global status is [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) or [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) then for each Supervised Entity that is deactivated in the new mode (passed to function [WdgM\\_SetMode](#page-76-5) as parameter), the function [WdgM\\_SetMode](#page-76-5) shall change the state of the Supervised Entity to [WDGM\\_LOCAL\\_STA-](#page-98-3)[TUS\\_DEACTIVATED](#page-98-3); It shall set its Results of Active, Deadline and Logical Supervision

Executing a mode switch is possible when the Watchdog Manager module is in the state [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) or [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4). In other

**[SWS\_WdgM\_00316]** dIf the current global status is not [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) nor [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) then the function [WdgM\\_SetMode](#page-76-5) shall return

58 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

modes the function [WdgM\\_SetMode](#page-76-5) has no effect (see [\[SWS\\_WdgM\\_00145\]](#page-76-4)).

A Mode switch changes the supervision parameters of the Supervised Entities.

[SetMode](#page-76-5) shall retain the current state of the Supervised Entity.

had resulted with the [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) status.c

to [correct](#page-25-3); It shall also clear its failed reference cycle counter to 0.c

A mode switch also changes the parameters for watchdog triggering.

<parameter for trigger condition> set to zero.c

ule from triggering the hardware watchdog.

<span id="page-57-1"></span>**7.5.1 Effect on Supervision Status**

Manager module configuration set.

without doing any actions.c

<span id="page-57-2"></span>**7.5.2 Effect on Watchdogs**

<span id="page-57-0"></span>**7.5 Switching Modes**

<span id="page-58-1"></span>**[SWS\_WdgM\_00186]**

service.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09143](#page-23-4)

dog Manager module is configured.

calls the service [WdgM\\_DeInit](#page-74-3).

<span id="page-58-0"></span>**7.5.3 Watchdog Handling during Sleep**

quence of the concept "Windowed Watchdogs".

[\[SWS\\_WdgM\\_00031\]](#page-76-2)).

dIf function [WdgM\\_SetMode](#page-76-5) (see [\[SWS\\_WdgM\\_00154\]](#page-76-1)) is called, the Watchdog Manager module shall apply the configured watchdog mode parameters (see [WdgMWatch](#page-135-3)[dogMode](#page-135-3) [\[ECUC\\_WdgM\\_00332\]](#page-135-0)) to each watchdog by calling the [WdgM\\_SetMode](#page-76-5)

Note: If a call to [WdgM\\_SetMode](#page-76-5) service fails, the Watchdog Manager module assumes a global supervision failure and set the Global Supervision Status to [WDGM\\_-](#page-99-0) [GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see [\[SWS\\_WdgM\\_00139\]](#page-38-1)). This will cause a reset, either when the first watchdog expires or immediately, if an immediate reset of the Watch-

There is also the possibility to forbid switching off the watchdogs (see

When the ECU State Manager enters SLEEP state it activates the sleep mode and

The [WdgM\\_DeInit](#page-74-3) (see [\[SWS\\_WdgM\\_00261\]](#page-74-1)) updates the trigger conditions via a Watchdog Manager Mode switch to a sleep mode defined by the integrator and deinitializes the Watchdog Manager module. The mode switch is needed to update the watchdogs trigger conditions of all running watchdogs to a timeout that allows the rest of the shutdown to be executed without a watchdog reset. This is needed as a conse-

While the ECU is in SLEEP state, the normal execution of code and therefore also of the Watchdog Manager module is suspended. If the hardware watchdogs cannot or shall not be deactivated during SLEEP, this would inevitably lead to a watchdog reset.

Thus, the watchdogs have to be triggered at some time during SLEEP. BSW components which are still in-service (like the BswM or the EcuM) have to care about the triggering of the hardware watchdogs while the Watchdog Manager module is deacti-

59 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

vated. The Integrator has to configure the needed modes accordingly.

<span id="page-59-0"></span>**7.6 Watchdog Manager Configuration**

<span id="page-59-1"></span>**7.6.1 Mode-independent Supervision Settings**

To support portability of SW-Cs across platforms, the Watchdog Manager module needs to be adapted to the amount of Supervised Entities located on the respective

dA unique Supervised Entity identifier for each Supervised Entity is provided in configuration parameter [WdgMSupervisedEntityId](#page-112-1) (see [\[ECUC\\_WdgM\\_00304\]](#page-112-2)). The

The Supervised Entities and [Checkpoints](#page-14-0) exist irrespective of Modes. On the other side, the Supervision Functions exist partially irrespective of Modes, and partially de-

<span id="page-59-4"></span>**[SWS\_WdgM\_00282]** dIn order to have a Supervised Entity with supervision activated in a given mode (in short: Activated Supervised Entity), the following shall be fulfilled:

1. The Supervised Entity shall be referenced from the Mode (see [WdgMMode](#page-122-1) -> [WdgMLocalStatusParams](#page-136-1) -> [WdgMLocalStatusSupervisedEntityRef](#page-137-2) -

2. At least one of mode-dependent settings of Supervision Functions shall be set

<span id="page-59-3"></span>**[SWS\_WdgM\_00283]** dIn order to have a Supervised Entity with supervision deactivated in a given mode (in short: Deactivated Supervised Entity), the following shall be

1. The Supervised Entity shall not be referenced from the Mode (see [WdgMMode](#page-122-1) - > [WdgMLocalStatusParams](#page-136-1) -> [WdgMLocalStatusSupervisedEntityRef](#page-137-2)

2. No mode-dependent settings of Supervision Functions shall be set for the given

As the Logical supervision for [Internal Graphs](#page-15-1) is a property of a Supervised Entity, the configurations of Logical Supervision for [Internal Graphs](#page-15-1) do not impact the

60 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Mode (Alive, Deadline, Logical for [External Graphs](#page-15-2))

for the given Mode (Alive, Deadline, Logical for [External Graphs](#page-15-2))

Identifier shall be unique in the scope of a Watchdog Manager configuration.c

<span id="page-59-2"></span>**7.6.1.1 Supervised Entity**

<span id="page-59-5"></span>**[SWS\_WdgM\_CONSTR\_06502]**

> [WdgMSupervisedEntity](#page-112-0) AND

-> [WdgMSupervisedEntity](#page-112-0) AND

deactivation/activation status of Supervised Entity.c

ECU.

c

fulfilled:

*Status:* DRAFT

pendent on Modes.

<span id="page-60-0"></span>**7.6.1.2 Logical Supervision of [Internal Graphs](#page-15-1)**

Entity from each mode (see [WdgMLocalStatusParams](#page-136-1)).

the initial one (see [\[ECUC\\_WdgM\\_00343\]](#page-113-1)).

to the same Supervised Entity.c

Each Supervised Entity can have a configured control flow that is supervised by Watchdog Manager. This control flow is abstracted by its [Checkpoints](#page-14-0) and Transitions (see [\[ECUC\\_WdgM\\_00303\]](#page-111-1)). At least one of the [Checkpoints](#page-14-0) per [Graph](#page-15-0) is marked as

**[SWS\_WdgM\_CONSTR\_06506]** dInternal Transitions (see [WdgMInternalTransi](#page-116-1)[tion](#page-116-1)) in a Supervised Entity shall not connect [Checkpoints](#page-14-0) that do not both belong

To switch on and off the Logical Supervision of an [Internal Graph](#page-15-1) depending on the mode, it is needed to reference (or respectively do not reference) the Supervised

It is possible to have zero or one [Internal Graphs](#page-15-1) per Supervised Entity. Not all [Checkpoints](#page-14-0) of a Supervised Entity need to be a part of its [Internal Graph](#page-15-1).

The Internal Transitions and [Internal Graphs](#page-15-1) are a property of Supervised Entity. These Internal Transitions depend only on the control flow within the Supervised Entity. Thus, the developer of an SW-C or BSW module that contains the Supervised Entity can deliver this configuration of [Checkpoints](#page-14-0) and Internal Transitions independently of other Supervised Entities. [Figure](#page-60-1) [7.8](#page-60-1) shows a configuration of two independently

SE1 SE2

CP2-1

CP2-2

Supervised Entities, with independently configured [Internal Graphs](#page-15-1).

CP1-1

CP1-2 CP1-3

CP1-4

<span id="page-60-1"></span>**Figure 7.8: Two Supervised Entities with their [Checkpoints](#page-14-0) and Internal Transitions**

61 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-61-0"></span>**7.6.2 Mode-Dependent Parameters**

[WdgMTrigger](#page-134-1) [\[ECUC\\_WdgM\\_00331\]](#page-134-2)).

Changing the mode of the Watchdog Manager module (Watchdog Manager Mode) also leads to changed conditions for handling the watchdogs, such as different watchdog modes. Therefore the Watchdog Manager module provides for each configured mode and for each watchdog a number of statically configured watchdog parameters (see

**[SWS\_WdgM\_00181]** dFor each watchdog instance, the watchdog mode shall be stat-

The corresponding watchdog can be disabled by configuring the watchdog mode to

The Watchdog Manager module has a set of statically configured supervision parameters for each configured mode ([WdgMMode](#page-122-1) [\[ECUC\\_WdgM\\_00335\]](#page-122-2)) and for each Su-

There are also Transitions that cross the boundaries of Supervised Entities. These External Transitions appear when the Watchdog Manager module should also supervise the execution sequence of multiple Supervised Entities. The External Transitions form

Thus, External Transitions have to be configured independently from the Internal Transitions and only in the context of Logical Supervision. (see [WdgMExternalLogical-](#page-130-1)

When we integrate the two Supervised Entities from [Figure](#page-60-1) [7.8,](#page-60-1) we can for example decide that Supervised Entity SE1 must always be executed to [Checkpoint](#page-14-0) CP1-4 and then Supervised Entity SE2 has to start execution at [Checkpoint](#page-14-0) CP2-1. Then it is necessary to configure a Transition from CP1-4 to CP2-1. This Transition does

There is a significant difference in configuring Internal and External Transitions. An Internal Transition belongs to one Supervised Entity and it does not depend on the Watchdog Manager Modes. One can configure to activate/deactivate an SE in a given mode by referencing it from the mode. However, it is not possible to have different Transitions or [Checkpoints](#page-14-0) within the same SE depending on the mode. In contrary, External Transitions are contained in a particular Watchdog Manager Mode. There can be several External Transition [Graphs](#page-15-0) per mode. In case two different Modes have

62 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

neither belong to SE1 nor to SE2. [Figure](#page-62-0) [7.9](#page-62-0) shows the External Transition.

same global [Graphs](#page-15-0) of global Transitions, then they need to be duplicated.

ically configured and represented by the parameter [WdgMWatchdogMode](#page-135-3).c

pervised Entity that is expected to be supervised in the given mode.

<span id="page-61-2"></span>**7.6.2.2 Logical Supervision of [External Graphs](#page-15-2)**

<span id="page-61-1"></span>**7.6.2.1 Mode**

[WDGIF\\_OFF\\_MODE](#page-70-4).

[External Graphs](#page-15-2).

[Supervision](#page-130-1) [\[ECUC\\_WdgM\\_00319\]](#page-130-2))

CP2-1

CP2-2

SE1 SE2

CP1-1

CP1-2 CP1-3

CP1-4

[\[ECUC\\_WdgM\\_00319\]](#page-130-2)).

[\[ECUC\\_WdgM\\_00335\]](#page-122-2)) is defined by:

[\[ECUC\\_WdgM\\_00331\]](#page-134-2))

supervised.

<span id="page-62-0"></span>**Figure 7.9: Two Supervised Entities with an External Transition**

The start points (see [\[ECUC\\_WdgM\\_00324\]](#page-131-0)), endpoints (see [\[ECUC\\_WdgM\\_00323\]](#page-132-1)) and the External Transitions are configured for each Watchdog Manager Mode (see

The Watchdog Manager module supports a number of different modes (see [WdgM-](#page-120-2)[ConfigSet](#page-120-2) [\[ECUC\\_WdgM\\_00337\]](#page-119-2)) of operation. Each mode (see [WdgMMode](#page-122-1)

• the set of Activated Supervised Entities (see [\[SWS\\_WdgM\\_00282\]](#page-59-4)) and their pa-

• the Supervision Functions (see [WdgMAliveSupervision](#page-125-1) [\[ECUC\\_WdgM\\_00308\]](#page-125-4), [WdgMDeadlineSupervision](#page-128-2) [\[ECUC\\_WdgM\\_00314\]](#page-128-4),

• the set of watchdogs to have their trigger condition updated (see [WdgMTrigger](#page-134-1)

Different modes are needed for different phases in the ECU life cycle. E.g. one mode is active during startup and shutdown, another during normal operation and yet another during sleep. Even during normal operation, multiple modes could be needed: when multiple applications run on the same ECU, one application could be shutdown already and require no supervision, while another application still runs and needs to be

**[SWS\_WdgM\_00178]** dEach mode of the Watchdog Manager module has an identifier

63 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

(see [WdgMModeId](#page-123-2) [\[ECUC\\_WdgM\\_00308\]](#page-125-4)) which shall be unique.c

rameters (see [WdgMLocalStatusParams](#page-136-1) [\[ECUC\\_WdgM\\_00325\]](#page-136-2)),

[WdgMExternalLogicalSupervision](#page-130-1) [\[ECUC\\_WdgM\\_00319\]](#page-130-2)),

**[SWS\_WdgM\_00179]** dThe Watchdog Manager module has one initial mode [Wdg-](#page-120-0)[MInitialMode](#page-120-0) [\[ECUC\\_WdgM\\_00336\]](#page-120-1) which shall be activated when it is initialized.c

The timing constraints of each [Checkpoint](#page-14-0) are represented by configurable parameters of the Watchdog Manager module (see [WdgMAliveSupervision](#page-125-1) [\[ECUC\\_WdgM\\_00308\]](#page-125-4)). Although the timing constraints are defined for a [Check](#page-14-0)[point](#page-14-0), the Watchdog Manager determines the result of the Alive Supervision for the

The acceptable amount of [Failed Supervision Reference Cycles](#page-14-2) is based on application context of each Supervised Entity. Therefore the individual thresholds to check if Alive Supervision of the corresponding Supervised Entity has failed finally, needs to be a configurable parameter (see [WdgMFailedAliveSupervisionRef-](#page-137-0)

When the Alive Supervision has reached expired conditions by any Local Supervision Status, this will make recovery obsolete. As a consequence the watchdog triggering will be stopped, but to ensure a certain time-period for any further reactions on this condition, the blocking of watchdog triggering could be postponed for an amount of consecutive Supervision Cycles (see [WdgMExpiredSupervisionCycle-](#page-123-0)

**[SWS\_WdgM\_CONSTR\_00320]** dNo two [WdgMAliveSupervision](#page-125-1)s aggregated by

**[SWS\_WdgM\_CONSTR\_06505]** dDeadline Supervision ([WdgMDeadlineSupervi](#page-128-2)[sion](#page-128-2)) of a Supervised Entity shall refer to [Checkpoints](#page-14-0) ([WdgMDeadlineStartRef](#page-129-1), [WdgMDeadlineStopRef](#page-129-2)) that both belong to that Supervised Entity. In other words, any of the referred [Checkpoints](#page-14-0) shall not belong to other Supervised Entities.c

**[SWS\_WdgM\_CONSTR\_06512]** dAny ordered set of two [Checkpoints](#page-14-0) shall not have more than one Deadline Supervision ([WdgMDeadlineSupervision](#page-128-2)) defined.c

64 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

the same [WdgMMode](#page-122-1) shall refer to the identical [WdgMCheckpoint](#page-115-1).c

<span id="page-63-0"></span>**7.6.2.3 Alive Supervision**

whole Supervised Entity.

[CycleTol](#page-137-0) [\[ECUC\\_WdgM\\_00327\]](#page-137-1)).

[Tol](#page-123-0) [\[ECUC\\_WdgM\\_00329\]](#page-123-1)).

<span id="page-63-1"></span>**7.6.2.4 Deadline Supervision**

<span id="page-64-0"></span>**7.7 Support for Clustered Software Architecture using Software**

This section is applicable to clustered software architecture ([WdgMSwClusterSup](#page-109-0)[port](#page-109-0) = [ENABLE\\_SW\\_CLUSTER\\_SUPPORT](#page-109-1)) only, i.e. not applicable to non-clustered

For an ECU Software which supports clustered software architecture (with or without a multi-partition configuration), it is assumed that the Watchdog Manager will be allocated to each Software Cluster with the fashion below (also illustrated in [Figure](#page-65-1) [7.10\)](#page-65-1):

• Within the Host Software Cluster, the WdgM shall provide complete sets of APIs ([WdgM\\_MainFunction](#page-86-3), [WdgM\\_CheckpointReached](#page-79-4) etc.). At least one [WdgM\\_MainFunction](#page-86-3) will be available per EcucPartition. These API sets per-

**–** Alive, Deadline and Logical Supervision within the Host Software Cluster,

**–** Logical Supervision over Software Clusters, based on [Cross-Cluster](#page-15-5) [External Graph](#page-15-5) (only in the EcucPartition which contains master side of

**–** Recovery Actions based on Global Supervision Status (only in the master)

**–** Watchdog Handling (incl. Watchdog Trigger via WdgIf and Wdg modules)

• Within the Host Software Cluster, WdgM shall provide satellites ([WdgM\\_Main-](#page-86-3)[Function](#page-86-3)s) on all EcucPartitions, that can be connected to WdgM masters within every Application Software Cluster. This ensures that each WdgM (master) in an Application Software Cluster can get access to the WdgM in the Host

• Within each Application Software Cluster, WdgM shall provide subsets of APIs.

**–** Alive, Deadline and Logical Supervision within the Host Software Cluster,

At least one [WdgM\\_MainFunction](#page-86-3) will be available per EcucPartition.

per EcucPartition (i.e. in the master and in every satellites)

**–** Recovery Actions based on Local Supervision Status

**–** Determination of Local Supervision Status per Supervised Entity

65 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

per EcucPartition (i.e. in the master and in every satellites)

**–** Determination of Local Supervision Status per Supervised Entity

**–** Determination of Global Supervision Status (only in the master)

**–** Recovery Actions based on Local Supervision Status

**Cluster Connector (SwCluC)**

<span id="page-64-1"></span>**7.7.1 Software Architectural Assumptions and Constraints**

software architecture.

form:

WdgM)

(only in the master)

Software Cluster on the same partition.

Note that, if there're multiple Main Functions in the master side within Host Software Cluster, following design decision will be required, but not standardized in this specification (because realization of master-satellite pattern is implementation specific).

<span id="page-65-1"></span>**Figure 7.10: Overview of Watchdog Manager with Software Clustering**

**[SWS\_WdgM\_CONSTR\_06516] Software Cluster related configurations cannot**

dIn case of non-clustered software architecture ([WdgMSwClusterSupport](#page-109-0) is not set or set to [DISABLE\\_SW\\_CLUSTER\\_SUPPORT](#page-109-2)), the parameters and containers [WdgM-](#page-141-1)[CrossClusterTransition](#page-141-1), [WdgMTransitionProxy](#page-144-2) and [WdgMBaseSocket](#page-145-0) shall

• Mapping of Recovery Action etc. to Main Functions

• Availability of Init / DeInit APIs etc.

<span id="page-65-0"></span>**7.7.2 Configuration Aspects**

Software Cluster only)

*Status:* DRAFT

*Status:* DRAFT

not exist.c

**be used with disabled Software Cluster Support**

**[SWS\_WdgM\_CONSTR\_06517] Valid cross cluster transition**

• from a [WdgMCheckpoint](#page-115-1) to a [WdgMTransitionProxy](#page-144-2)

• from a [WdgMTransitionProxy](#page-144-2) to a [WdgMCheckpoint](#page-115-1)

dA [WdgMCrossClusterTransition](#page-141-1) is only valid in following configurations:

• from a [WdgMTransitionProxy](#page-144-2) to another [WdgMTransitionProxy](#page-144-2) (in Host

66 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• from a [WdgMTransitionProxy](#page-144-2) to the identical [WdgMTransitionProxy](#page-144-2) (in Application Software Cluster only for the case that no [WdgMCheckpoint](#page-115-1) has

• from a [WdgMCheckpoint](#page-115-1) to a [WdgMCheckpoint](#page-115-1) (in case the cross cluster transition [Graph](#page-15-0) is entirely described with [WdgMCrossClusterTransition](#page-141-1) con-

Hereby the "from" is configured with the [WdgMCrossClusterTransition-](#page-142-0)[SourceRef](#page-142-0), and the "to" is given by the [WdgMCrossClusterTransitionDe-](#page-142-1)

**[SWS\_WdgM\_CONSTR\_06518] [WdgMBaseSocket](#page-145-0) relates only to a [CpSoft](#page-19-1)[wareClusterServiceResource](#page-19-1) of category [SWCLUSTER\\_RES\\_WDGM\\_BASES\\_-](#page-19-2)**

dThe [WdgMBaseSocket](#page-145-0).[WdgMResourceRef](#page-145-1) shall only reference a [CpSoft](#page-19-1)[wareClusterServiceResource](#page-19-1) of category [SWCLUSTER\\_RES\\_WDGM\\_BASES\\_-](#page-19-2)

**[SWS\_WdgM\_CONSTR\_06519] [WdgMTransitionProxy](#page-144-2) relates only to a [CpSoftwareClusterServiceResource](#page-19-1) of category [SWCLUSTER\\_RES\\_WDGM\\_-](#page-19-3)**

dThe [WdgMTransitionProxy](#page-144-2).[WdgMResourceRef](#page-144-3) shall only reference a [CpSoft](#page-19-1)[wareClusterServiceResource](#page-19-1) of category [SWCLUSTER\\_RES\\_WDGM\\_TRANSI-](#page-19-3)

• A Supervised Entity ID can be reused in different Software Clusters (see also

• [WdgMMode](#page-122-1) and [WdgMInitialMode](#page-120-0) configuration must be consistent over Software Clusters (Host Software Clusters and Application Software Clusters)

Note that, type of Software Cluster can be identified by SwCluCGeneral. SwCluCDefi-

[Cross-Cluster External Graph](#page-15-5) is an extension of [External Graph](#page-15-2) to model [Graphs](#page-15-0) that spans over multiple Software Clusters for clustered software architecture.

67 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

ECU Configuration will be made per Software Cluster. Therefore,

<span id="page-66-0"></span>**7.7.2.1 Configuration for [Cross-Cluster External Graphs](#page-15-5)**

[\[SWS\\_WdgM\\_CONSTR\\_06502\]](#page-59-5))

to be reached in the Application Software Cluster), or

tainers).

[stRef](#page-142-1).c

**[SOCKET](#page-19-2)**

[SOCKET](#page-19-2).c

**[TRANSITION](#page-19-3)**

[TION](#page-19-3).c

*Status:* DRAFT

nitionSelection.

*Status:* DRAFT

To model [Graphs](#page-15-0) with inter-Cluster Transitions, following configuration elements can

• [WdgMCrossClusterTransition](#page-141-1) (instead of [WdgMExternalTransition](#page-133-1)) which represents a Transition to other Software Cluster (contains reference to destination [Checkpoint](#page-14-0) in other Software Cluster) or a Transition from other Software Cluster (contains reference to source [Checkpoint](#page-14-0) in other Software

• [WdgMTransitionProxy](#page-144-2) (instead of [WdgMCheckpoint](#page-115-1)) which represents a

Section "Error Handling" of the document [\[3,](#page-16-5) General Specification of Basic Software Modules] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-21-4) [SRS\\_BSW\\_00337,](#page-21-5) [SRS\\_BSW\\_00385,](#page-22-6) [SRS\\_BSW\\_-](#page-22-7) [00480,](#page-22-7) [SRS\\_BSW\\_00481,](#page-22-8) [SRS\\_BSW\\_00487](#page-22-9)

*Type of error Related error code Error value*

API service called with wrong "mode" parameter WDGM\_E\_PARAM\_MODE 0x12

API service called with invalid pointer WDGM\_E\_INV\_POINTER 0x14 API service used with an invalid CheckpointId. WDGM\_E\_CPID 0x16

5

68 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WDGM\_E\_UNINIT 0x10

WDGM\_E\_PARAM\_CONFIG 0x11

WDGM\_E\_PARAM\_SEID 0x13

WDGM\_E\_NO\_DEINIT 0x1A

<span id="page-67-2"></span>**[SWS\_WdgM\_00004] Definiton of development errors in module WdgM**

be used:

Cluster)

BSW modules.

d

initialization)

<span id="page-67-0"></span>**7.8 Error Classification**

the respective subsections below.

API service used in wrong context (without module

API service called with wrong "supervised entity

API service used in wrong context - WdgM\_Init called when module is not deinitialized (global status is not WDGM\_GLOBAL\_STATUS\_

API service Wdg\_Init was called with an

erroneous configuration set

identifier" parameter

DEACTIVATED)

<span id="page-67-8"></span><span id="page-67-7"></span><span id="page-67-6"></span><span id="page-67-5"></span><span id="page-67-4"></span><span id="page-67-3"></span><span id="page-67-1"></span>**7.8.1 Development Errors**

[Checkpoint](#page-14-0) in other Software Cluster

WDGM\_E\_INIT\_FAILED 0x1B

WDGM\_E\_DISABLE\_NOT\_ALLOWED 0x15

WDGM\_E\_SEDEACTIVATED 0x19

4 *Type of error Related error code Error value*

API service called with a null pointer parameter WDGM\_E\_PARAM\_POINTER 0x1C

<span id="page-68-3"></span>**[SWS\_WdgM\_00402] Definiton of runtime errors in module WdgM** *Upstream requirements:* [SRS\\_BSW\\_00327,](#page-21-4) [SRS\\_BSW\\_00337,](#page-21-5) [SRS\\_BSW\\_00385](#page-22-6)

*Type of error Related error code Error value*

Watchdog drivers' mode switch has failed WDGM\_E\_SET\_MODE 0x1D

The Watchdog Manager module detects the following production errors:

[00458](#page-22-2)

*Error Name:* [WDGM\\_E\\_SUPERVISION](#page-68-4)

occur.

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-21-4) [SRS\\_BSW\\_00337,](#page-21-5) [SRS\\_BSW\\_00385,](#page-22-6) [SRS\\_BSW\\_-](#page-22-2)

*Long Description:* Supervision has failed (Global Supervision Status has reached

<span id="page-68-4"></span>5

69 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0)) and a watchdog reset will

*Short Description:* Supervision has failed and a watchdog reset will occur

Initialization failed, e.g. selected configuration set

<span id="page-68-7"></span><span id="page-68-6"></span><span id="page-68-5"></span><span id="page-68-0"></span>**7.8.2 Runtime Errors**

Disabling of watchdog not allowed (e.g. in

API service used with a checkpoint of a

<span id="page-68-1"></span>**7.8.3 Production Errors**

<span id="page-68-2"></span>**[SWS\_WdgM\_00375]**

Supervised Entity that is deactivated in the current

safety-related systems)

Watchdog Manager mode.

doesn't exist

c

d

c

d

4

Note: The stored DTC will never show up as "confirmed", because it will be reset at

Note: The stored DTC may not show up "test failed (event active)" even if DemStatusBitStorageTestFailed were set to true, because storage of the DTC cannot be always ensured after reaching Global Supervision Status = [WDGM\\_GLOBAL\\_STATUS\\_-](#page-99-0)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-3) [SRS\\_BSW\\_00458,](#page-22-2) [SRS\\_BSW\\_00469,](#page-22-3) [SRS\\_BSW\\_-](#page-22-4) [00470,](#page-22-4) [SRS\\_BSW\\_00471,](#page-22-10) [SRS\\_ModeMgm\\_09159](#page-23-7)

dWithin the first call of [WdgM\\_MainFunction](#page-86-3) after [WdgM\\_Init](#page-72-1), but after [\[SWS\\_WdgM\\_00129\]](#page-53-3) is executed and if the parameter [WDGM\\_E\\_SUPERVISION](#page-68-4) is configured, the Watchdog Manager module shall report an error status PASSED for

70 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Pass After a start up.

-

each start up (see [SWS\_Dem\_00391]).

[WDGM\\_E\\_SUPERVISION](#page-68-4) to the DEM.c

<span id="page-69-0"></span>**7.8.4 Extended Production Errors**

<span id="page-69-1"></span>**7.9 Security Events**

There are no extended production errors.

The module does not report security events.

*Time Required:* depending on configuration of WdgM *Monitor Frequency:* periodic supervision within WdgM

[STOPPED](#page-99-0) (see [SWS\_Dem\_00388] and [SWS\_Dem\_00525]).

*Detection Criteria:*

<span id="page-69-2"></span>**[SWS\_WdgM\_00408]**

*Secondary Parameters:*

c

Fail [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) has been reached, the reset will occur.

<span id="page-70-10"></span><span id="page-70-0"></span>**8 API specification**

<span id="page-70-1"></span>**8.1 Imported types**

d

Os

SwCluC

<span id="page-70-2"></span>**8.2 Type definitions**

c

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-22-11)

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h [Std\\_ReturnType](#page-70-5)

WdgIf WdgIf.h [WdgIf\\_ModeType](#page-70-7)

<span id="page-70-9"></span><span id="page-70-8"></span><span id="page-70-7"></span><span id="page-70-6"></span><span id="page-70-5"></span><span id="page-70-4"></span>The following data types are used by Watchdog Manager module.

<span id="page-70-3"></span>**[SWS\_WdgM\_00011] Definition of imported datatypes of module WdgM**

Rte\_Dem\_Type.h Dem\_EventStatusType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

Std\_Types.h [Std\\_VersionInfoType](#page-70-6)

SwCluC\_BManif.h SwCluC\_BManif\_HandleIndexType SwCluC\_BManif.h SwCluC\_BManif\_SwClusterIdType

SwCluC\_BManif.h SwCluC\_BManif\_TableIndexType

The following Data Types are used for the functions defined in this specification.

71 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-71-0"></span>**8.2.1 [WdgM\\_ConfigType](#page-71-2)**

*Kind* Structure

*Available via* WdgM.h

<span id="page-71-1"></span>**8.3 Function definitions**

manently available or enabled by configuration.c

**[SWS\_WdgM\_00411]**

**[SWS\_WdgM\_00412]**

• [WdgM\\_GetMode](#page-78-4)

• [WdgM\\_GetVersionInfo](#page-75-4)

• [WdgM\\_GetLocalStatus](#page-81-4)

• [WdgM\\_CheckpointReached](#page-79-4)

*Status:* DRAFT

c

*Status:* DRAFT

*Elements*

c

*Name* WdgM\_ConfigType

**[SWS\_WdgM\_00355] Definition of datatype WdgM\_ConfigType** d

*Comment* The contents of this structure depends on the configuration variant.

to this structure is passed to the Watchdog Manager initialization function for configuration.

*Description* This structure contains all post-build configurable parameters of the Watchdog Manager. A pointer

dFor clustered software architecture (one Host Software Cluster and zero or more Application Software Cluster), Host Software Cluster shall provide all APIs which are per-

dFor clustered software architecture, Application Software Cluster shall provide follow-

72 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

ing APIs which are permanently available or enabled by configuration.

<span id="page-71-2"></span>implementation specific *Type* –

<span id="page-72-0"></span>**8.3.1 [WdgM\\_Init](#page-72-1)**

*Service Name* WdgM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WdgM.h

[DeInit\(\)](#page-74-3) and then [WdgM\\_Init\(\)](#page-72-1).

<span id="page-72-2"></span>**[SWS\_WdgM\_00018]**

<span id="page-72-3"></span>**[SWS\_WdgM\_00135]**

module.c

Watchdog Manager module.c

*Syntax* void WdgM\_Init (

<span id="page-72-5"></span>)

*Description* Initializes the Watchdog Manager.

d

c

Mode.

<span id="page-72-4"></span>**[SWS\_WdgM\_00151] Definition of API function WdgM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-21-6) [SRS\\_BSW\\_00358,](#page-22-12) [SRS\\_ModeMgm\\_09107](#page-22-13)

<span id="page-72-1"></span>[const WdgM\\_ConfigType\\*](#page-71-2) ConfigPtr

This function initializes the Watchdog Manager. After execution of this function, supervision is activated according to the list of Supervised Entities defined in the initial

To perform a module reinitialization (e.g. after error), the caller can invoke [WdgM\\_-](#page-74-3)

dThe function [WdgM\\_Init](#page-72-1) shall initialize all module variables (global and static) of the

dThe function [WdgM\\_Init](#page-72-1) shall establish the initial mode of the Watchdog Manager

Note: If a call to [WdgIf\\_SetMode](#page-88-0) service fails during [WdgM\\_Init](#page-72-1), then the MCU Reset API is called directly (only if configured, see [\[SWS\\_WdgM\\_00133\]](#page-54-2)) and the Watchdog Manager module will be in state initialized afterwards with Global Supervision Status = [WDGM\\_GLOBAL\\_STATUS\\_STOPPED](#page-99-0) (see [\[SWS\\_WdgM\\_00139\]](#page-38-1)). This will cause a reset, either when the first watchdog expires (if an immediate reset of the

73 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-21-1) [SRS\\_ModeMgm\\_09107](#page-22-13)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-21-1) [SRS\\_ModeMgm\\_09107](#page-22-13)

Watchdog Manager module is not configured) or immediately (if an immediate reset is

dIf the [WdgMOffModeEnabled](#page-109-3) [\[ECUC\\_WdgM\\_00340\]](#page-109-4) switch is not enabled, and the initial mode provided by the configuration ([ConfigPtr](#page-72-5)) will disable the watchdog [\(](#page-70-4) [WDGIF\\_OFF\\_MODE](#page-70-4)) then the function [WdgM\\_Init](#page-72-1) shall return with [E\\_NOT\\_OK](#page-70-8) without any action, and the function [WdgM\\_Init](#page-72-1) shall report runtime error code [WDGM\\_E\\_-](#page-68-5)

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_Init](#page-72-1) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog Manager is in

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_Init](#page-72-1) shall return without any effect if the Watchdog Man-

dIf the [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function [WdgM\\_Init](#page-72-1) shall check the contents of the given configuration set for being within the allowed boundaries. If the function [WdgM\\_Init](#page-72-1) detects an error, then it shall not execute the initialization of the Watchdog Manager module and it shall report the error code [WDGM\\_E\\_PARAM\\_CONFIG](#page-67-4)

dThe function [WdgM\\_Init](#page-72-1) shall clear from the non-initialized RAM the double-inverse

74 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00452,](#page-22-14) [SRS\\_ModeMgm\\_09109](#page-22-15)

[DISABLE\\_NOT\\_ALLOWED](#page-68-5) to the Default Error Tracer.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

ager is not in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

to the [Det\\_ReportError](#page-89-4) service of the Default Error Tracer.c

value storing the [SEID](#page-79-5) that first reached the EXIRED state.c

[WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

configured).

enabled.

<span id="page-73-2"></span>**[SWS\_WdgM\_00030]**

<span id="page-73-3"></span>**[SWS\_WdgM\_00389]**

<span id="page-73-4"></span>**[SWS\_WdgM\_00390]**

<span id="page-73-1"></span>**[SWS\_WdgM\_00010]**

<span id="page-73-0"></span>**[SWS\_WdgM\_00370]**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-1)

See [Section](#page-85-1) [8.3.10](#page-85-1) for more information.

<span id="page-74-1"></span>**[SWS\_WdgM\_00261] Definition of API function WdgM\_DeInit**

This function deinitializes the Watchdog Manager module and updates the trigger con-

Note this service is needed as a consequence of the concept "Windowed Watchdogs". Before the Watchdog Manager module stops working, it has to set the trigger conditions of all running watchdogs to a timeout that allows the rest of the shutdown to be executed

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_DeInit](#page-74-3) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog Manager is in

75 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

ditions of all Watchdog Drivers via a mode switch (see [\[SWS\\_WdgM\\_00154\]](#page-76-1)).

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-21-6) [SRS\\_BSW\\_00336](#page-21-8)

<span id="page-74-0"></span>**8.3.2 [WdgM\\_DeInit](#page-74-3)**

*Service Name* WdgM\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WdgM.h

without a watchdog reset.

<span id="page-74-2"></span>**[SWS\_WdgM\_00288]**

*Syntax* void WdgM\_DeInit (

<span id="page-74-3"></span>void )

*Description* De-initializes the Watchdog Manager.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

[WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

d

c

enabled.

<span id="page-75-3"></span>**[SWS\_WdgM\_00388]**

d

c

<span id="page-75-0"></span>**8.3.3 [WdgM\\_GetVersionInfo](#page-75-4)**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-21-6)

*Service Name* WdgM\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

<span id="page-75-2"></span>**[SWS\_WdgM\_00256]**

Default Error Tracer.c

*Available via* WdgM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void WdgM\_GetVersionInfo (

*Description* Returns the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

<span id="page-75-5"></span>)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

ager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_DeInit](#page-74-3) shall return without any effect if the Watchdog Man-

<span id="page-75-1"></span>**[SWS\_WdgM\_00153] Definition of API function WdgM\_GetVersionInfo**

<span id="page-75-4"></span>[Std\\_VersionInfoType\\*](#page-70-6) VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of the module WdgM.

dIf the [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) switch is enabled, the function [WdgM\\_GetVersionInfo](#page-75-4) shall check if a NULL pointer is passed for the [Version-](#page-75-5)[Info](#page-75-5) parameter. In case of an error the remaining function [WdgM\\_GetVersionInfo](#page-75-4) shall not be executed and the function [WdgM\\_GetVersionInfo](#page-75-4) shall report development error code [WDGM\\_E\\_INV\\_POINTER](#page-67-5) to the [Det\\_ReportError](#page-89-4) service of the

76 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-76-0"></span>**8.3.4 [WdgM\\_SetMode](#page-76-5)**

*Service Name* WdgM\_SetMode

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* WdgM.h

scribed in [Section](#page-57-0) [7.5.](#page-57-0)

<span id="page-76-4"></span>**[SWS\_WdgM\_00145]**

<span id="page-76-3"></span>**[SWS\_WdgM\_00142]**

<span id="page-76-2"></span>**[SWS\_WdgM\_00031]**

while it is not allowed),

[GLOBAL\\_STATUS\\_FAILED](#page-99-4).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_SetMode (

*Description* Sets the current mode of Watchdog Manager.

*Upstream requirements:* [SRS\\_ModeMgm\\_09158](#page-23-12)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-3) [SRS\\_BSW\\_00452](#page-22-14)

)

d

c

<span id="page-76-1"></span>**[SWS\_WdgM\_00154] Definition of API function WdgM\_SetMode**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-21-6) [SRS\\_ModeMgm\\_09110](#page-23-2)

<span id="page-76-5"></span>[WdgM\\_ModeType](#page-99-5) Mode

*Parameters (in)* Mode One of the configured Watchdog Manager modes.

*Return value* [Std\\_ReturnType](#page-70-5) E\_OK: Successfully changed to the new mode

The behavior of this service and the corresponding functional requirements are de-

dThe Watchdog Manager module shall only execute the service [WdgM\\_SetMode](#page-76-5) if the Global Supervision Status is equal to [[WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) or [WDGM\\_-](#page-99-4)

dIf the function [WdgM\\_SetMode](#page-76-5) [\[SWS\\_WdgM\\_00154\]](#page-76-1) fails because a call to [WdgIf\\_-](#page-88-0) [SetMode](#page-88-0) service fails [\[SWS\\_WdgM\\_00139\]](#page-38-1), the Watchdog Manager shall report to

dIf disabling the watchdog is not allowed by setting the parameter [WdgMOffModeEn](#page-109-3)[abled](#page-109-3) [\[ECUC\\_WdgM\\_00340\]](#page-109-4) to FALSE, the routine shall check if the requested mode would disable the watchdog ([WDGIF\\_OFF\\_MODE](#page-70-4)). In this case (i.e. it would disable

77 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

the Default Error Tracer a runtime error with the value [WDGM\\_E\\_SET\\_MODE](#page-68-6).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00452,](#page-22-14) [SRS\\_ModeMgm\\_09109](#page-22-15)

E\_NOT\_OK: Changing to the new mode failed

1. The mode switch shall not be executed.

[WDGM\\_E\\_DISABLE\\_NOT\\_ALLOWED](#page-68-5).

c

enabled.

<span id="page-77-0"></span>**[SWS\_WdgM\_00020]**

<span id="page-77-1"></span>**[SWS\_WdgM\_00021]**

<span id="page-77-2"></span>**[SWS\_WdgM\_00392]**

3. The routine shall return the value [E\\_NOT\\_OK](#page-70-8).

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Default Error Tracer with the value [WDGM\\_E\\_PARAM\\_MODE](#page-67-6).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

[WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350,](#page-22-16) [SRS\\_BSW\\_00406](#page-22-17)

2. The error shall be reported to the Default Error Tracer with the runtime error code

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the parameter Mode shall be checked for being in the allowed range. In case of an error, the mode switch shall not be executed and the error shall be reported to the

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_SetMode](#page-76-5) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog Manager is in

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_SetMode](#page-76-5) shall return without any effect if the Watchdog

78 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-78-0"></span>**8.3.5 [WdgM\\_GetMode](#page-78-4)**

d

c

enabled.

<span id="page-78-2"></span>**[SWS\_WdgM\_00253]**

<span id="page-78-3"></span>**[SWS\_WdgM\_00395]**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-21-6)

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_GetMode (

)

*Service Name* WdgM\_GetMode

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* WdgM.h

<span id="page-78-1"></span>**[SWS\_WdgM\_00168] Definition of API function WdgM\_GetMode**

<span id="page-78-4"></span>[WdgM\\_ModeType\\*](#page-99-5) Mode

*Parameters (out)* Mode Current mode of the Watchdog Manager. *Return value* [Std\\_ReturnType](#page-70-5) E\_OK: Current mode successfully returned

**[SWS\_WdgM\_00170]** dThe [WdgM\\_GetMode](#page-78-4) service shall return the currently active mode of the Watchdog Manager. If the [WdgM\\_SetMode](#page-76-5) service is active while this service is called, [WdgM\\_GetMode](#page-78-4) shall return the previously active mode as long as

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_GetMode](#page-78-4) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog Manager is in

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_GetMode](#page-78-4) shall return without any effect if the Watchdog

79 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Description* Returns the current mode of the Watchdog Manager.

the new mode has not been completely activated.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

[WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

E\_NOT\_OK: Returning current mode failed

<span id="page-79-3"></span>**[SWS\_WdgM\_00254]**

d

c

<span id="page-79-0"></span>**8.3.6 [WdgM\\_CheckpointReached](#page-79-4)**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-21-6)

*Service Name* WdgM\_CheckpointReached

)

reached.

the Alive Counter of reported [Checkpoint](#page-14-0).c

*Upstream requirements:* [RS\\_HM\\_09235](#page-21-2)

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* WdgM.h

<span id="page-79-1"></span>**[SWS\_WdgM\_00322]**

for the Supervised Entity.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_CheckpointReached (

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

the Default Error Tracer with the error code [WDGM\\_E\\_INV\\_POINTER](#page-67-5).c

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to

<span id="page-79-2"></span>**[SWS\_WdgM\_00263] Definition of API function WdgM\_CheckpointReached**

<span id="page-79-4"></span>[WdgM\\_SupervisedEntityIdType](#page-91-3) SEID, [WdgM\\_CheckpointIdType](#page-92-1) CheckpointID

*Return value* [Std\\_ReturnType](#page-70-5) E\_OK: Successfully updated alive counter

*Parameters (in)* SEID Identifier of the Supervised Entity that reports a Checkpoint.

*Description* Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity has been

**[SWS\_WdgM\_00321]** dThe function [WdgM\\_CheckpointReached\(\)](#page-79-4) shall increment

dThe function [WdgM\\_CheckpointReached\(\)](#page-79-4) shall perform the Deadline Supervision (detection of early arrivals and delays) for the reported Supervised Entity using the reported [Checkpoint](#page-14-0). The output shall be an updated result of Deadline Supervision

80 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

been reached.

<span id="page-79-6"></span><span id="page-79-5"></span>CheckpointID Identifier of the Checkpoint within a Supervised Entity that has

E\_NOT\_OK: Update failed

**[SWS\_WdgM\_00323]** dThe function [WdgM\\_CheckpointReached\(\)](#page-79-4) shall perform the Logical Supervision for the reported Supervised Entity using the reported [Check](#page-14-0)[point](#page-14-0). The output shall be an updated result of Logical Supervision for the Supervised

dThe routine shall check if Supervised Entity to which the parameter [CheckpointID](#page-79-6) belongs, is activated in the current mode. In case of an error (i.e. the Supervised Entity is deactivated in the current mode), the service shall return with [E\\_NOT\\_OK](#page-70-8) without any action, and the error shall be reported to the Default Error Tracer with the runtime error

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_CheckpointReached](#page-79-4) shall return without any effect if the

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the parameter [SEID](#page-79-5) shall be checked for being in the list of the entities under control of the Watchdog Manager. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_CheckpointReached](#page-79-4) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog

81 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Entity.c

enabled.

<span id="page-80-3"></span>**[SWS\_WdgM\_00319]**

<span id="page-80-2"></span>**[SWS\_WdgM\_00394]**

<span id="page-80-0"></span>**[SWS\_WdgM\_00278]**

[WDGM\\_E\\_PARAM\\_SEID](#page-67-7).c

<span id="page-80-1"></span>**[SWS\_WdgM\_00279]**

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-22-14)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

Watchdog Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

code [WDGM\\_E\\_SEDEACTIVATED](#page-68-7).c

<span id="page-81-3"></span>**[SWS\_WdgM\_00396]**

<span id="page-81-2"></span>**[SWS\_WdgM\_00284]**

<span id="page-81-0"></span>**8.3.7 [WdgM\\_GetLocalStatus](#page-81-4)**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-21-6)

*Service Name* WdgM\_GetLocalStatus

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Available via* WdgM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-81-5"></span>)

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_GetLocalStatus (

[E\\_CPID](#page-67-8).c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Watchdog Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_CheckpointReached](#page-79-4) shall return without any effect if the

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if the parameter [CheckpointID](#page-79-6) is within the set of [Checkpoints](#page-14-0) (see [\[ECUC\\_WdgM\\_00303\]](#page-111-1)) associated with the Supervised Entity given by the parameter [SEID](#page-79-5). In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code [WDGM\\_-](#page-67-8)

<span id="page-81-1"></span>**[SWS\_WdgM\_00169] Definition of API function WdgM\_GetLocalStatus**

<span id="page-81-4"></span>[WdgM\\_SupervisedEntityIdType](#page-91-3) SEID, [WdgM\\_LocalStatusType\\*](#page-98-4) Status

*Parameters (out)* Status Supervision status of the given supervised entity. *Return value* [Std\\_ReturnType](#page-70-5) E\_OK: Current supervision status successfully returned

*Description* Returns the supervision status of an individual Supervised Entity.

ual supervision status of the given Supervised Entity.c

*Parameters (in)* SEID Identifier of the supervised entity whose supervision status shall be returned.

**[SWS\_WdgM\_00171]** dThe [WdgM\\_GetLocalStatus](#page-81-4) service shall return the individ-

82 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

E\_NOT\_OK: Returning current supervision status failed

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the parameter [SEID](#page-81-5) shall be checked for being in the list of entities under control of the Watchdog Manager. In case of an error, the service shall not be executed and the error shall be reported to the Default Error Tracer with the error code [WDGM\\_E\\_-](#page-67-7)

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_GetLocalStatus](#page-81-4) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_GetLocalStatus](#page-81-4) shall return without any effect if the

83 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

Watchdog Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

the Default Error Tracer with the error code [WDGM\\_E\\_INV\\_POINTER](#page-67-5).c

enabled.

<span id="page-82-0"></span>**[SWS\_WdgM\_00172]**

[PARAM\\_SEID](#page-67-7).c

<span id="page-82-2"></span>**[SWS\_WdgM\_00257]**

<span id="page-82-1"></span>**[SWS\_WdgM\_00173]**

<span id="page-82-3"></span>**[SWS\_WdgM\_00397]**

E\_NOT\_OK: Returning current supervision status failed

<span id="page-83-0"></span>**8.3.8 [WdgM\\_GetGlobalStatus](#page-83-4)**

d

c

enabled.

<span id="page-83-3"></span>**[SWS\_WdgM\_00258]**

<span id="page-83-2"></span>**[SWS\_WdgM\_00176]**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-21-6)

*Service Name* WdgM\_GetGlobalStatus

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* WdgM.h

)

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_GetGlobalStatus (

<span id="page-83-1"></span>**[SWS\_WdgM\_00175] Definition of API function WdgM\_GetGlobalStatus**

<span id="page-83-4"></span>[WdgM\\_GlobalStatusType\\*](#page-99-6) Status

*Parameters (out)* Status Global supervision status of the Watchdog Manager. *Return value* [Std\\_ReturnType](#page-70-5) E\_OK: Current supervision status successfully returned

**[SWS\_WdgM\_00344]** dIf development error detection for the Watchdog Manager module is enabled, then the function [WdgM\\_GetGlobalStatus](#page-83-4) shall check whether the parameter Status is a NULL pointer (NULL\_PTR, see [SWS\_Std\_00031]). If Status is a NULL pointer, then the function shall raise the development error [WDGM\\_E\\_INV\\_-](#page-67-5)

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if NULL pointers are passed for OUT parameters. In case of an error, the service shall not be executed and the error shall be reported to

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an

84 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Description* Returns the global supervision status of the Watchdog Manager.

[POINTER](#page-67-5) (i.e. invalid pointer), without any further effect.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

the Default Error Tracer with the error code [WDGM\\_E\\_INV\\_POINTER](#page-67-5).c

error, the service shall not be executed and the error shall be reported to the Default

<span id="page-84-1"></span>**[SWS\_WdgM\_00264] Definition of API function WdgM\_PerformReset**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-21-6) [SRS\\_ModeMgm\\_09232](#page-24-1)

*Description* Instructs the Watchdog Manager to cause a watchdog reset.

dWhen this service is called, the Watchdog Manager shall set the trigger condition for

dAfter this service has been called, the Watchdog Manager shall not update the trigger

When this API has been called, Global Supervision Status is not considered anymore.

There are optional checks that are executed if and only if [WdgMDevErrorDetect](#page-107-0) is

85 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Thereby, the hardware watchdogs will cause an external hardware reset.

Error Tracer with the error code [WDGM\\_E\\_UNINIT](#page-67-3).c

<span id="page-84-0"></span>**8.3.9 [WdgM\\_PerformReset](#page-84-4)**

<span id="page-84-4"></span>*Service Name* WdgM\_PerformReset

*Service ID [hex]* 0x0f

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WdgM.h

<span id="page-84-2"></span>**[SWS\_WdgM\_00232]**

<span id="page-84-3"></span>**[SWS\_WdgM\_00233]**

condition anymore.c

enabled.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void WdgM\_PerformReset ( void )

*Upstream requirements:* [SRS\\_ModeMgm\\_09232](#page-24-1)

all configured Watchdog Drivers to 0 (zero).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09232](#page-24-1)

d

c

<span id="page-85-2"></span>**[SWS\_WdgM\_00270]**

<span id="page-85-3"></span>**[SWS\_WdgM\_00401]**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350](#page-22-16)

dog Manager is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

*Syntax* [Std\\_ReturnType](#page-70-5) WdgM\_GetFirstExpiredSEID (

*Return value* [Std\\_ReturnType](#page-70-5) E\_OK: SEID successfully returned

[E\\_INV\\_POINTER](#page-67-5) (i.e. invalid pointer), without any further effect.c

is in [WDGM\\_GLOBAL\\_STATUS\\_DEACTIVATED](#page-99-1).c

<span id="page-85-1"></span>**8.3.10 [WdgM\\_GetFirstExpiredSEID](#page-85-0)**

*Service Name* WdgM\_GetFirstExpiredSEID

<span id="page-85-4"></span>)

*Service ID [hex]* 0x10

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* WdgM.h

available before [WdgM\\_Init](#page-72-1).c

c

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled: The function [WdgM\\_PerformReset](#page-84-4) shall report the error to default error tracer with error code [WDGM\\_E\\_UNINIT](#page-67-3), without any further effect, if the Watchdog Manager

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is disabled: The function [WdgM\\_PerformReset](#page-84-4) shall return without any effect if the Watch-

**[SWS\_WdgM\_00346] Definition of API function WdgM\_GetFirstExpiredSEID** d

*Parameters (out)* SEID Identifier of the supervised entity that first reached the state

**[SWS\_WdgM\_00347]** dIf development error detection for the Watchdog Manager module is enabled, then the function [WdgM\\_GetFirstExpiredSEID\(\)](#page-85-0) shall check whether the parameter [SEID](#page-85-4) is a NULL pointer (NULL\_PTR, see [SWS\_Std\_00031]). If Status is a NULL pointer, then the function shall raise the development error [WDGM\\_-](#page-67-5)

**[SWS\_WdgM\_00348]** dThe function [WdgM\\_GetFirstExpiredSEID\(\)](#page-85-0) shall be

86 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Description* Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

WDGM\_LOCAL\_STATUS\_EXPIRED.

E\_NOT\_OK: Error when returning the SEID

<span id="page-85-0"></span>[WdgM\\_SupervisedEntityIdType\\*](#page-91-3) SEID

**[SWS\_WdgM\_00349]** dThe function [WdgM\\_GetFirstExpiredSEID\(\)](#page-85-0) shall read the [SEID](#page-85-4) from non-initialized RAM location, stored as a double-inverse value. In case the value and the inverse value do not correspond to each other, then the function shall return [E\\_NOT\\_OK](#page-70-8) and shall write 0 to [\\*SEID](#page-85-4). In case the value and the inverse value correspond, the function shall return [E\\_OK](#page-70-9) and set write the read value to [\\*SEID](#page-85-4).c

<span id="page-86-0"></span>**8.4 Callback notifications**

<span id="page-86-1"></span>**8.5 Scheduled functions**

<span id="page-86-2"></span>**8.5.1 [WdgM\\_MainFunction](#page-86-3)**

<span id="page-86-3"></span>*Service Name* WdgM\_MainFunction

*Service ID [hex]* 0x08

<span id="page-86-4"></span>**[SWS\_WdgM\_00404]**

*Upstream requirements:* [RS\\_HM\\_09235](#page-21-2)

*Available via* SchM\_WdgM.h

*Syntax* void WdgM\_MainFunction ( void )

These functions are directly called by Basic Software Scheduler.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-21-6) [SRS\\_BSW\\_00373](#page-22-18)

*Description* Performs the processing of the cyclic Watchdog Manager jobs.

<span id="page-86-5"></span>**[SWS\_WdgM\_00159] Definition of scheduled function WdgM\_MainFunction**

**[SWS\_WdgM\_00324]** dThe function [WdgM\\_MainFunction\(\)](#page-86-3) shall perform the Alive Supervision for the reported Supervised Entity using the reported [Checkpoint](#page-14-0). The input of this function shall be the Alive Counters of the [Checkpoint](#page-14-0). The output of

dThe function [WdgM\\_MainFunction\(\)](#page-86-3) shall perform the Deadline Supervision (detection of timeouts) for the all Supervised Entities with active Deadline Supervisions [\(](#page-14-6)e.g. reached a Deadline Start [Checkpoints](#page-14-0) and before reaching the corresponding

87 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

this function shall be the Results of Alive Supervision for the Supervised Entity.c

Not Applicable.

d

c

[Deadline End Checkpoint](#page-14-6)). The output shall be an updated result of Deadline

**[SWS\_WdgM\_00325]** dBased on the results from Alive, Deadline and Logical Supervision, for each activated Supervised Entity the function [WdgM\\_MainFunction\(\)](#page-86-3) shall

**[SWS\_WdgM\_00351]** dFor the first Supervised Entity that switched to the state [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1) since the last time [WdgM\\_Init\(\)](#page-72-1) was called, the function [WdgM\\_MainFunction\(\)](#page-86-3) shall store the [SEID](#page-79-5) of that Supervised Entity in a

**[SWS\_WdgM\_00326]** dBased on the Local Supervision Status of each activated Supervised Entity, the function [WdgM\\_MainFunction\(\)](#page-86-3) shall determine the Global Su-

dIf multiple Main Functions were configured (see [WdgMMainFunction](#page-138-1)), each Main Function shall have function name [WdgM\\_MainFunction\\_](#page-86-3)<shortName>. The suffix <shortName> shall be derived from the short name of the [WdgMMainFunction](#page-138-1)

dIf the configuration parameter [WdgMDevErrorDetect](#page-107-0) [\[ECUC\\_WdgM\\_00301\]](#page-107-1) is enabled, the routine shall check if the Watchdog Manager is initialized. In case of an error, the main function shall not be executed and the development error shall be reported to

88 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

non-initialized RAM, as a double-inverted value (i.e. [SEID](#page-79-5) and ~[SEID](#page-79-5)).c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-7) [SRS\\_BSW\\_00350,](#page-22-16) [SRS\\_BSW\\_00406](#page-22-17)

the Default Error Tracer with the error code [WDGM\\_E\\_UNINIT](#page-67-3).c

In this chapter all interfaces required from other modules are listed.

Supervision for the Supervised Entity.c

determine the Local Supervision Status.c

configuration container in the ECU configuration.c

pervision Status.c

*Status:* DRAFT

**[SWS\_WdgM\_00415]**

<span id="page-87-1"></span>**[SWS\_WdgM\_00039]**

<span id="page-87-0"></span>**8.6 Expected interfaces**

Mcu\_PerformReset

Det\_ReportError

Dem\_SetEventStatus

been configured then this callout shall be called.

current tick value and a previously read tick value.

Wdg\_SetMode of the corresponding Watchdog

service Wdg\_SetTriggerCondition of the corresponding Watchdog Driver.

GetElapsedValue

«mandatory»

«optional»

«optional»

«optional»

**Figure 8.1: Expected Interfaces**

This section defines all interfaces, which are required to fulfill the core functionality of

**[SWS\_WdgM\_00161] Definition of mandatory interfaces required by module Wdg**

[Det\\_ReportRuntimeError](#page-88-5) Det.h Service to report runtime errors. If a callout has

[GetElapsedValue](#page-88-3) Os.h This service gets the number of ticks between the

[WdgIf\\_SetMode](#page-88-0) WdgIf.h Map the service WdgIf\_SetMode to the service

[WdgIf\\_SetTriggerCondition](#page-88-2) WdgIf.h Map the service WdgIf\_SetTriggerCondition to the

89 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Driver.

*API Function Header File Description*

«mandatory»

«mandatory»

WdgIf\_SetMode

WdgIf\_SetTriggerCondition

«module» WdgM

«mandatory»

Det\_ReportRuntimeError

<span id="page-88-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-88-5"></span><span id="page-88-4"></span><span id="page-88-3"></span><span id="page-88-2"></span><span id="page-88-0"></span>the module.

**M** d

c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

a Notifier Handle of a Provide Resource Entry or a Provide Handle of a Require Resource Entry

a Notifier Handle of a Provide Resource Entry or a Provide Handle of a Require Resource Entry

SwCluC\_BManif.h Returns the Id of the connected Software Cluster for

SwCluC\_BManif.h Returns the Id of the connected Software Cluster for

SwCluC\_BManif.h Returns a handle of a Resource Entry in a Resource

SwCluC\_BManif.h Returns a handle of a Resource Entry in a Resource

SwCluC\_BManif.h Returns the number of actually used - and thereby connected - handle sets.

SwCluC\_BManif.h Returns the number of actually used - and thereby connected - handle sets

Entry Group

Entry Group

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_WdgM\_00162] Definition of optional interfaces requested by module Wdg**

[Dem\\_SetEventStatus](#page-89-5) Dem.h Called by SW-Cs or BSW modules to report monitor

This chapter specifies the AUTOSAR Interfaces which are provided by the Watchdog Manager module. The SW-C description of the Watchdog Manager Service will define the Watchdog Manager ports available to SW-Cs and CDDs. Each AUTOSAR SW-C or CDD that uses the service must contain service ports in its own description. These ports are typed with the same interfaces and have to be connected to the ports of the

90 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[Det\\_ReportError](#page-89-4) Det.h Service to report development errors. [Mcu\\_PerformReset](#page-89-3) Mcu.h The service performs a microcontroller reset.

*API Function Header File Description*

<span id="page-89-0"></span>**8.6.2 Optional interfaces**

[SwCluC\\_BManif\\_GetConSwClusterId](#page-89-6) [\\_<ResourceEntryGroup>\\_<Handle>](#page-89-6)

[SwCluC\\_BManif\\_GetConSwClusterId](#page-89-7) [\\_<ResourceEntryGroup>\\_<Resource](#page-89-7)

[SwCluC\\_BManif\\_GetNoOfHandleSets](#page-89-10)

[SwCluC\\_BManif\\_GetNoOfHandleSets](#page-89-11) [\\_<Resource Entry Group>\\_<Resource](#page-89-11)

<span id="page-89-1"></span>**8.6.3 Configurable interfaces**

<span id="page-89-2"></span>**8.7 Service Interfaces**

[SwCluC\\_BManif\\_GetHandle\\_<](#page-89-8) [ResourceEntryGroup>\\_<Handle>](#page-89-8)

[SwCluC\\_BManif\\_GetHandle\\_<](#page-89-9) [ResourceEntryGroup>\\_<Resource](#page-89-9)

[\\_<Resource Entry Group>](#page-89-10)

[Entry>\\_<Handle>](#page-89-7)

[Entry>\\_<Handle>](#page-89-9)

Not Applicable.

[Entry>](#page-89-11)

c

<span id="page-89-11"></span><span id="page-89-10"></span><span id="page-89-9"></span><span id="page-89-8"></span><span id="page-89-7"></span><span id="page-89-6"></span><span id="page-89-5"></span><span id="page-89-4"></span><span id="page-89-3"></span>of the module.

**M** d

Watchdog Manager module, so that the RTE can generate the appropriate IDs and the

The Local Supervision Status and the Global Supervision Status of the Watchdog Manager module are reported to SW-Cs and CDDs through mode ports. An SW-C and CDD can define its own mode port with the same interface as the mode ports of the Watchdog Manager module. Afterwards the SW-C or CDD can query the status and will be informed of status changes via the mode port. In addition, the SW-C can define

BSW modules can call the WdgM API functions directly and taking into account the

dFor clustered software architecture (one Host Software Cluster and zero or more Application Software Cluster), Host Software Cluster shall provide all Ports and corresponding Port Interfaces with all Operations and ModeGroups which are permanently

dFor clustered software architecture, Application Software Cluster shall provide following Ports and corresponding Port Interfaces with listed Operations and ModeGroups

• Port: [localSupervision\\_{SupervisedEntityCheckpointName}](#page-96-0) [\[SWS\\_WdgM\\_00147\]](#page-96-1) (Port Interface: [WdgM\\_LocalSupervision](#page-92-2)

• Port: [globalSupervision](#page-96-2) [\[SWS\\_WdgM\\_91002\]](#page-96-3) (Port Interface: [WdgM\\_-](#page-93-0) [GlobalSupervision](#page-93-0) [\[SWS\\_WdgM\\_91001\]](#page-93-1) with the Operation: [GetMode](#page-94-0))

• Port: [mode\\_{SupervisedEntityName}](#page-102-4) [\[SWS\\_WdgM\\_00149\]](#page-102-5) (Port Interface: [WdgM\\_LocalMode](#page-100-1) [\[SWS\\_WdgM\\_00335\]](#page-100-2) with the ModeGroup: [currentMode](#page-98-5)

91 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[\[SWS\\_WdgM\\_00333\]](#page-92-3) with the Operation: [CheckpointReached](#page-92-4))

Runnables that are started or stopped by the RTE because of status changes.

mapping by RTE, or call them via Service Ports using RTE.

which are permanently available or enabled by configuration.

required symbols.

**[SWS\_WdgM\_00416]**

**[SWS\_WdgM\_00417]**

*Status:* DRAFT

c

available or enabled by configuration.c

*Status:* DRAFT

<span id="page-91-0"></span>**8.7.1 Ports and Port Interface for Supervision**

this functionality, the Client/Server paradigm has been chosen.

for this approach, there will be separate ports for each Supervised Entity.

The information passed between the application and the service are:

*Description* This type identifies an individual Supervised Entity for the Watchdog Manager.

1. ID to identify a Supervised Entity (as port defined argument value) and

The type for this Supervised Entity Identifier shall be based on the type [WdgM\\_Super](#page-91-3)[visedEntityIdType](#page-91-3). This type is defined as uint16. Therefore, the following type

**[SWS\_WdgM\_00356] Definition of ImplementationDataType WdgM\_Supervised**

92 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-91-3"></span>– The range of valid IDs depends

on the number of configured Supervised Entities.

To reduce the number of ports provided by the Watchdog Manager module all interfaces between SW-Cs / CDD and the service are modeled as Client/Server communication. To report [Checkpoints](#page-14-0) the sender-receiver paradigm may seem more appropriate, but this kind of modeling would double the number of ports. Therefore, also for

The unique Supervised Entity IDs are used to identify the Supervised Entities within an ECU. In order to keep the application code independent of the configuration of ECUdependent Supervised Entity IDs, the IDs used by SW-Cs and CDDs are not modeled explicitly as data elements to be passed between SW-C and service. These IDs are modeled as "port defined argument values" of the Provide Ports of the Watchdog Manager module. As a consequence, the Supervised Entity IDs will not show up as arguments in the operations of the client-server interface. As a further consequence

<span id="page-91-1"></span>**8.7.1.1 General Approach**

<span id="page-91-2"></span>**8.7.1.2 Data Types**

description is required:

*Kind* Type *Derived from* uint16

*Variation* –

c

**EntityIdType** d

2. ID to identify a [Checkpoint](#page-14-0).

*Name* WdgM\_SupervisedEntityIdType

*Range* 0-<Number of Supervised Entities>

*Available via* Rte\_WdgM\_Type.h

<span id="page-92-1"></span>– The range of valid IDs depends

on the maximum number of configured Checkpoints within all configured Supervised Entities.

The type for this [Checkpoint](#page-14-0) Identifier shall be based on the type [WdgM\\_Check](#page-92-1)[pointIdType](#page-92-1). This type is defined as uint16. Therefore, the following type descrip-

**[SWS\_WdgM\_00357] Definition of ImplementationDataType WdgM\_Checkpoint**

*Description* This type identifies a Checkpoint in the context of a Supervised Entity for the Watchdog Manager.

Beware, that the [Checkpoint](#page-14-0) ID by itself is not unique. Only the pair of Supervised

All operations are put into two interfaces (one with operations specific for an individual

<span id="page-92-3"></span>**[SWS\_WdgM\_00333] Definition of ClientServerInterface WdgM\_LocalSupervi-**

<span id="page-92-6"></span><span id="page-92-5"></span><span id="page-92-4"></span><span id="page-92-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Indicates to the Watchdog Manager that a Checkpoint within a Supervised Entity has been

93 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Entity ID and [Checkpoint](#page-14-0) ID uniquely identifies a [Checkpoint](#page-14-0).

*Possible Errors* 0 E\_OK Operation successful

Supervised Entity, and one for global WdgM operations).

*Name* WdgM\_LocalSupervision

*Operation* CheckpointReached

reached.

[E\\_NOT\\_OK](#page-92-6)

*Mapped to API* [WdgM\\_CheckpointReached](#page-79-4)

Note that an individual Checkpoint can only be identified by the pair of Supervised Entity ID and

tion is required:

*Kind* Type *Derived from* uint16

*Variation* –

<span id="page-92-0"></span>**8.7.1.3 Port Interfaces**

*Comment* – *IsService* true *Variation* –

*Variation* – *Possible Errors* [E\\_OK](#page-92-5)

*Name* WdgM\_CheckpointIdType

*Range* 0-<Maximum number of

*Available via* Rte\_WdgM\_Type.h

Checkpoints>

Checkpoint ID.

**IdType** d

c

**sion** d

**[SWS\_WdgM\_91004] Definition of ClientServerInterface WdgM\_LocalSupervi-**

<span id="page-93-6"></span><span id="page-93-3"></span><span id="page-93-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Supervision status of the given supervised entity.

<span id="page-93-1"></span>**[SWS\_WdgM\_91001] Definition of ClientServerInterface WdgM\_GlobalSupervi-**

<span id="page-93-5"></span><span id="page-93-4"></span><span id="page-93-0"></span>1 E\_NOT\_OK Operation failed

*Comment* Returns SEID that first reached the state WDGM\_LOCAL\_STATUS\_EXPIRED.

*Type* [WdgM\\_SupervisedEntityIdType](#page-91-3)

STATUS\_EXPIRED.

5

94 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Comment* Identifier of the supervised entity that first reached the state WDGM\_LOCAL\_

c

**sionStatus** d

*Comment* – *IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-93-2)

*Comment* – *IsService* true *Variation* –

*Variation* –

*Parameters*

*Parameters*

c

**sion** d

*Operation* GetLocalStatus

*Mapped to API* [WdgM\\_GetLocalStatus](#page-81-4)

*Name* WdgM\_GlobalSupervision

*Operation* GetFirstExpiredSEID

*Mapped to API* [WdgM\\_GetFirstExpiredSEID](#page-85-0)

SEID

*Direction* OUT

*Variation* –

Status

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-93-3)

*Name* WdgM\_LocalSupervisionStatus

*Possible Errors* 0 E\_OK Operation successful

*Comment* Returns the supervision status of an individual Supervised Entity.

*Type* [WdgM\\_LocalStatusType](#page-98-4)

*Possible Errors* 0 E\_OK Operation successful

4

*Comment* Global supervision status of the Watchdog Manager.

*Possible Errors* [E\\_OK](#page-93-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-93-4)

*Operation* GetMode

*Variation* –

*Possible Errors* [E\\_OK](#page-93-4)

*Variation* – *Possible Errors* –

*Variation* –

*Possible Errors* [E\\_OK](#page-93-4)

*Parameters*

c

*Operation* SetMode

*Mapped to API* [WdgM\\_SetMode](#page-76-5)

*Operation* PerformReset

*Mapped to API* [WdgM\\_PerformReset](#page-84-4)

*Mapped to API* [WdgM\\_GetMode](#page-78-4)

*Parameters*

*Parameters*

*Operation* GetGlobalStatus

*Mapped to API* [WdgM\\_GetGlobalStatus](#page-83-4)

[E\\_NOT\\_OK](#page-93-5)

Status

*Direction* OUT

*Comment* Returns the current mode of the Watchdog Manager.

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-93-5)

*Comment* Sets the current mode of Watchdog Manager.

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-93-5)

Mode

*Type* [WdgM\\_ModeType](#page-99-5)

*Comment* Instructs the Watchdog Manager to cause a watchdog reset.

*Type* [WdgM\\_ModeType](#page-99-5)

*Comment* One of the configured Watchdog Manager modes.

95 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Comment* Current mode of the Watchdog Manager.

*Variation* –

<span id="page-94-0"></span>[E\\_NOT\\_OK](#page-93-5)

Mode

*Comment* Returns the global supervision status of the Watchdog Manager.

*Type* [WdgM\\_GlobalStatusType](#page-99-6)

Compared to the API, the "[WdgM\\_](#page-70-10)" prefix in the names is not required, because the names given here will show up in the XML not globally but as part of an interface

[Figure](#page-95-1) [8.2](#page-95-1) shows how AUTOSAR Software components (single or multiple instances) are connected via service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one instance

<span id="page-95-1"></span>**Figure 8.2: Example of SW-Cs connected to the Watchdog Manager via service ports**

On the Watchdog Manager side, there is one port per Supervised Entity providing all the services of the interface [WdgM\\_LocalSupervision](#page-92-2) described above. Each Supervised Entity has one port for requiring those services for each Supervised Entity

96 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

description.

<span id="page-95-0"></span>**8.7.1.4 Service Ports**

(swc3) of component SWC Type B.

associated with that application.

**[SWS\_WdgM\_00146]** dThe Watchdog Manager module shall provide a single service

To be able to match a Supervision port with its corresponding mode port for Status

The Local Supervision ports of the Watchdog Manager module is named as follows:

<span id="page-96-1"></span>**[SWS\_WdgM\_00147] Definition of Port localSupervision\_{SupervisedEntity**

*Description* This port provides the Supervision interface of one Supervised Entity Checkpoint to a SWC.

*Value* {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/WdgMSupervisedEntity

*Value* ecuc{WdgM/WdgMGeneral/WdgMSupervisedEntity/WdgMCheckpoint/Wdg

Entity.SHORT-NAME)}\_{ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/Wdg

**[SWS\_WdgM\_91003] Definition of Port localSupervisonStatus\_{SupervisedEn-**

*Argument Value(s) Value* {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/WdgMSupervisedEntity

*Variation* SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity.SHORT-NAME)}

The Global Supervision ports of the Watchdog Manager module is named as follows:

<span id="page-96-3"></span>**[SWS\_WdgM\_91002] Definition of Port globalSupervision provided by module**

97 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-96-0"></span>*Type* [WdgM\\_SupervisedEntityIdType](#page-91-3)

Id.value)} *Type* [WdgM\\_CheckpointIdType](#page-92-1)

*Kind* ProvidedPort *Interface* [WdgM\\_LocalSupervisionStatus](#page-93-6)

<span id="page-96-2"></span>Id.value)}

*Kind* ProvidedPort *Interface* [WdgM\\_GlobalSupervision](#page-93-0) *Description* This port provides the Global Supervision interface of the WdgM.

*Description* This port provides the Supervision status interface of one Supervised Entity to a SWC.

MCheckpointId} *Variation* SupervisedEntityCheckpointName = {ecuc(WdgM/WdgMGeneral/WdgMSupervised

port for Supervision for each Supervised Entity that is configured.

Reporting, a naming convention is necessary.c

**CheckpointName} provided by module WdgM** d

*Port Defined Argument Value(s)*

c

c

**WdgM** d

*Name* globalSupervision

*Variation* –

*Name* localSupervision\_{SupervisedEntityCheckpointName}

MCheckpoint.SHORT-NAME)}

**tityName} provided by module WdgM** d

*Name* localSupervisonStatus\_{SupervisedEntityName}

*Port Defined Type* [WdgM\\_SupervisedEntityIdType](#page-91-3)

*Kind* ProvidedPort *Interface* [WdgM\\_LocalSupervision](#page-92-2)

c

<span id="page-97-0"></span>**8.7.1.5 Error Codes**

<span id="page-97-2"></span>**8.7.2.1 General Approach**

the mode information in two ways:

because of mode changes.

sender and the SW-Cs are the receivers.

fore, it has one additional mode port.

<span id="page-97-3"></span>**8.7.2.2 Data Types**

The Supervision service does not return any service specific error codes.

• The SW-C / CDD can query the current mode via the mode port.

To control the state-dependent behavior of SW-Cs and CDDs, the RTE provides the mechanism of mode ports. A mode manager can switch between different modes that are defined in the mode port. The SW-C / CDD that connects to the mode port can use

• The SW-C / CDD can declare Runnables that are started or stopped by the RTE

According to RTE Specification [\[9,](#page-16-11) Specification of RTE Software] a mode port has a ModeSwitchInterface. The mode manager, here the Watchdog Manager module, is the

The Watchdog Manager module uses mode ports to provide two kinds of information:

• First, it provides the Local Supervision Status of each Supervised Entity. Therefore, the Watchdog Manager module has a mode port for each Supervised Entity.

• Second, the Watchdog Manager module provides the Global Supervision Status which reflects the combined Supervision Status of all Supervised Entities. There-

The mode declaration group [WdgM\\_Mode](#page-98-5) represents the modes of the Watchdog Man-

98 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

ager module that will be notified to the SW-Cs / CDDs and the RTE.

<span id="page-97-1"></span>**8.7.2 Ports and Port Interface for Status Reporting**

**[SWS\_WdgM\_00334] Definition of ModeDeclarationGroup WdgM\_Mode** d

<span id="page-98-6"></span><span id="page-98-5"></span>SUPERVISION\_OK 0 SUPERVISION\_FAILED 1 SUPERVISION\_EXPIRED 2 SUPERVISION\_STOPPED 3

SUPERVISION\_DEACTIVATED 4

attribute value for the ModeDeclaration are set as following:

"SUPERVISION\_OK" = 0 "SUPERVISION\_FAILED" = 1 "SUPERVISION\_ EXPIRED" = 2 "SUPERVISION\_STOPPED" = 3 "SUPERVISION\_DEACTIVATED"

<span id="page-98-4"></span>0 The supervision of this

1 The supervision of this

2 The supervision of this

4 The supervision of this

Supervised Entity has not shown

Supervised Entity has failed but can still be "healed". I.e., if the Supervised Entity returns to a normal behavior, its supervision state will also return to WDGM\_ LOCAL\_STATUS\_OK.

Furthermore, the number of times that the supervision has failed has not yet exceeded a configurable limit. When this limit has been exceeded the state will change to WDGM\_LOCAL\_STATUS\_

Supervised Entity has failed permanently. This state cannot be

Supervised Entity is temporarily

any failures.

EXPIRED.

left.

disabled.

*Description* The category of ModeDeclarationGroup WdgM\_Mode is EXPLICIT\_ORDER, The

The onTransitionValue is defined as 255

**[SWS\_WdgM\_00359] Definition of ImplementationDataType WdgM\_LocalStatus**

*Description* This type shall be used for variables that represent the current status of supervision for individual

5

99 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

= 4

WDGM\_LOCAL\_STATUS\_

WDGM\_LOCAL\_STATUS\_

WDGM\_LOCAL\_STATUS\_

WDGM\_LOCAL\_STATUS\_

*Name* WdgM\_Mode

*On transition value* 255

*Name* WdgM\_LocalStatusType

<span id="page-98-2"></span>OK

<span id="page-98-0"></span>FAILED

<span id="page-98-1"></span>EXPIRED

<span id="page-98-3"></span>DEACTIVATED

Supervised Entities.

*Kind* Type *Derived from* uint8

*Variation* –

*Modes*

c

**Type** d

*Range*

*Kind* ModeDeclarationGroup *Category* EXPLICIT\_ORDER *Initial mode* [SUPERVISION\\_OK](#page-98-6)

<span id="page-99-6"></span>0 Supervision did not show any

<span id="page-99-2"></span>2 Supervision has failed, the

<span id="page-99-0"></span>3 Supervision has failed, the

<span id="page-99-1"></span>4 WdgM is not initialized and

<span id="page-99-4"></span>1 Supervision has failed but is still

failures.

to stop triggering.

about to happen.

watchdogs.

within the limit of allowed failures.

allowed limit of failures has been exceeded, but the Watchdog Driver has not yet been instructed

allowed limit of failures has been exceeded, and the Watchdog Driver has been instructed to stop triggering. A watchdog reset is

therefore will not manage the

the number of configured modes for Watchdog Manager.

4

**[SWS\_WdgM\_00360] Definition of ImplementationDataType WdgM\_GlobalStatus**

*Description* This type shall be used for variables that represent the global supervision status of the Watchdog

**[SWS\_WdgM\_00358] Definition of ImplementationDataType WdgM\_ModeType** d

*Range* 0-<Number of Modes> – The actual upper limit depends on

100 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

*Description* This type distinguishes the different modes that were configured for the Watchdog Manager.

*Available via* Rte\_WdgM\_Type.h

*Name* WdgM\_GlobalStatusType

<span id="page-99-3"></span>WDGM\_GLOBAL\_ STATUS\_OK

WDGM\_GLOBAL\_ STATUS\_FAILED

WDGM\_GLOBAL\_ STATUS\_EXPIRED

WDGM\_GLOBAL\_ STATUS\_STOPPED

WDGM\_GLOBAL\_ STATUS\_DEACTIVATED

<span id="page-99-5"></span>Manager module.

*Kind* Type *Derived from* uint8

*Variation* –

c

c

*Available via* Rte\_WdgM\_Type.h

*Name* WdgM\_ModeType

*Available via* Rte\_WdgM\_Type.h

*Kind* Type *Derived from* uint8

*Variation* –

c

**Type** d

*Range*

There are two different interfaces to indicate changes in the Supervision Status to

The interface [WdgM\\_LocalMode](#page-100-1) is used to signal the Local Supervision Status of a

The interface [WdgM\\_GlobalMode](#page-100-3) is used to signal the Global Supervision Status that

**[SWS\_WdgM\_00336] Definition of ModeSwitchInterface WdgM\_GlobalMode** d

The reason for defining two different interfaces is the way these interfaces are used. For the [WdgM\\_GlobalMode](#page-100-3) interfaces the Watchdog Manager module provides only one single port with that interface. By contrast, for the [WdgM\\_LocalMode](#page-100-1) interface the Watchdog Manager module provides as many ports as there are Supervised Entities. In order to access these ports efficiently, the Indirect Port API of the RTE can be used.

<sup>7</sup> Rte\_PortHandle\_WdgM\_LocalMode\_P ph = Rte\_Ports\_WdgM\_LocalMode\_P(); <sup>8</sup> ph[se].Switch\_currentMode(RTE\_MODE\_WdgM\_Mode\_SUPERVISION\_OK);

To avoid that the mode port for the Global Supervision Status shows up in this list, this port uses a different interface, i.e. [WdgM\\_GlobalMode](#page-100-3) instead of [WdgM\\_LocalMode](#page-100-1).

101 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-100-2"></span>**[SWS\_WdgM\_00335] Definition of ModeSwitchInterface WdgM\_LocalMode** d

*ModeGroup* currentMode [WdgM\\_Mode](#page-98-5)

*ModeGroup* currentMode [WdgM\\_Mode](#page-98-5)

This API provides a list of all ports that have the same interface, e.g.:

<sup>2</sup> \* Called within WdgM. Reports the status/mode of the SE

<sup>5</sup> void WdgM\_NotifyOKToSE(WdgM\_SupervisedEntityIdType se)

is combined from all individual Supervised Entities.

<span id="page-100-0"></span>**8.7.2.3 Port Interfaces**

single Supervised Entity.

*Comment* – *IsService* true *Variation* –

c

c

<sup>1</sup> /\*\*

<sup>4</sup> \*/

<sup>6</sup> {

<sup>9</sup> }

interested SW-Cs / CDDs and the RTE.

<span id="page-100-1"></span>*Name* WdgM\_LocalMode

<span id="page-100-3"></span>*Name* WdgM\_GlobalMode

<sup>3</sup> \* to SW-Cs / CDDs through Rte

*Comment* – *IsService* true *Variation* –

[Figure](#page-101-1) [8.3](#page-101-1) shows how AUTOSAR Software components (single or multiple instances) are connected via mode and service ports to the Watchdog Manager module. On the left side, there are two instances (swc1 and swc2) of component SWC Type A and one instance (swc3) of component SWC Type B. Each component is connected to the mode ports that correspond to its own Supervised Entities. In addition, swc3 is connected to the global mode port and can therefore react to changes in the combined Supervision

<span id="page-101-1"></span>**Figure 8.3: Example of SW-Cs connected to the Watchdog Manager via service ports**

102 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

This results in one mode port per Supervised Entity.

<span id="page-101-0"></span>**8.7.2.4 Mode Ports**

**and mode ports**

Status of all Supervised Entities.

<span id="page-102-0"></span>**[SWS\_WdgM\_00148]**

each Supervised Entity:

**by module WdgM** d

*Description* –

pervision Status:

*Name* globalmode

*Description* – *Variation* –

c

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09160,](#page-23-13) [SRS\\_ModeMgm\\_09225](#page-23-14)

Reporting, a naming convention is necessary.c

*Name* mode\_{SupervisedEntityName}

*Kind* ProvidedPort *Interface* [WdgM\\_LocalMode](#page-100-1)

<span id="page-102-4"></span>EntityId.SHORT-NAME)}

[09162](#page-23-15)

*Kind* ProvidedPort *Interface* [WdgM\\_GlobalMode](#page-100-3)

Manager module shall report that change via the global mode port.c

Local Supervision Status of each Supervised Entity that is configured.

dThe Watchdog Manager module shall provide a single mode port for reporting the

To be able to match a Supervision port with its corresponding mode port for Status

The Watchdog Manager provides mode ports for reporting the Supervision Status of

<span id="page-102-5"></span>**[SWS\_WdgM\_00149] Definition of Port mode\_{SupervisedEntityName} provided**

*Variation* SupervisedEntityName = {ecuc(WdgM/WdgMGeneral/WdgMSupervisedEntity/WdgMSupervised

<span id="page-102-2"></span>**[SWS\_WdgM\_00197]** dWhen the Local Supervision Status of a single Supervised Entity changes, the Watchdog Manager module shall report that change via the mode

The Watchdog Manager module provides one mode port for reporting the Global Su-

<span id="page-102-1"></span>**[SWS\_WdgM\_00150] Definition of Port globalmode provided by module WdgM** *Upstream requirements:* [SRS\\_ModeMgm\\_09160,](#page-23-13) [SRS\\_ModeMgm\\_09225,](#page-23-14) [SRS\\_ModeMgm\\_-](#page-23-15)

<span id="page-102-3"></span>**[SWS\_WdgM\_00198]** dWhen the Global Supervision Status changes, the Watchdog

103 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

port for that Supervised Entity immediately after it has been recognized.c

**[SWS\_WdgM\_00199]** dAfter computing the Global Supervision Status from all Local Supervision Status, the Watchdog Manager module shall report any change in the

The resulting behavior is that first all changes in Local Supervision Status are reported. Afterwards the Global Supervision Status is reported only once and only if it changed

For instance, if in one Supervision Cycle SE1 goes from [WDGM\\_LOCAL\\_STATUS\\_OK](#page-98-2) to [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0), [WDGM\\_LOCAL\\_STATUS\\_FAILED](#page-98-0) is reported on the local mode port for SE1. In the same Supervision Cycle SE2 goes from [WDGM\\_LO-](#page-98-2)[CAL\\_STATUS\\_OK](#page-98-2) to [WDGM\\_LOCAL\\_STATUS\\_EXPIRED](#page-98-1) directly, [WDGM\\_LOCAL\\_STA-](#page-98-1)[TUS\\_EXPIRED](#page-98-1) is reported on the local mode port for SE2. The resulting Global Supervision Status in this Supervision Cycle changes from [WDGM\\_GLOBAL\\_STATUS\\_OK](#page-99-3) to [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2) and only [WDGM\\_GLOBAL\\_STATUS\\_EXPIRED](#page-99-2) is reported on the global mode port. In that example [WDGM\\_GLOBAL\\_STATUS\\_FAILED](#page-99-4) is not reported on the global mode port, because it was only an intermediate state while

104 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

resulting Global Supervision Status only once.c

evaluating a subset of Supervised Entities.

due to the individual changes.

<span id="page-104-0"></span>**9 Sequence diagrams**

<span id="page-104-1"></span>**9.1 Initialization**

OS.

modules as well as Supervised Entities.

This chapter shows the interactions between the Watchdog Manager and other BSW

The diagram shows the initialization of the Watchdog Manager module. The initialization should be done at a late phase of ECU initialization after the initialization of the

-

WdgM\_SetMode(Std\_ReturnType,

WdgM\_ModeType)

**Figure 9.1: Initialization of the Watchdog Manager module**

105 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

 

> 

 -

WdgIf\_SetMode(Std\_ReturnType, uint8, WdgIf\_ModeType)

 

 

:EcuM :WdgM :WdgIf

WdgM\_Init(const WdgM\_ConfigType\*)

<span id="page-105-0"></span>**10 Configuration specification**

issue for parameters in Watchdog Manager context.

General Specification of Basic Software Modules].

<span id="page-105-2"></span>**10.1.1 Static Configuration Parameters**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-21-9)

<span id="page-105-3"></span>**10.1.2 Runtime Configuration Parameters**

*Upstream requirements:* [SRS\\_BSW\\_00345,](#page-21-9) [SRS\\_BSW\\_00171](#page-21-10)

<span id="page-105-5"></span>**10.2 Containers and configuration parameters**

The following variants are supported by Watchdog Manager module:

be configurable at post-build time.c

<span id="page-105-4"></span>**10.1.3 Precompile Options**

settings of static configuration.c

<span id="page-105-6"></span>**[SWS\_WdgM\_00104]**

<span id="page-105-7"></span>**[SWS\_WdgM\_00025]**

Within this chapter, you find a brief introduction of terms, which are used to differentiate type of configuration parameters. In the subchapter you find concrete specification

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-16-5)

dThe parameters of the Watchdog Manager module that shall minimally be config-

**[SWS\_WdgM\_00029]** dThe parameters of the Watchdog Manager module that shall

dThe precompile options shall be used for code implementations that are not directly generated out of code generators. Therefore, the precompile options support the optimization of re-used source code-file of the Watchdog Manager module according to

106 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

urable at system generation and / or system compile time (pre-compile).c

<span id="page-105-1"></span>**10.1 Parameter Differentiation**

<span id="page-106-1"></span>**10.2.1 Configuration Variants**

**Module Name** WdgM

**Post-Build Variant Support** true

Modules].

<span id="page-106-2"></span>**10.2.2 [WdgM](#page-106-4)**

**Included Containers**

<span id="page-106-3"></span><span id="page-106-0"></span>**10.2.3 [WdgMGeneral](#page-106-5)**

**Configuration Parameters**

<span id="page-106-5"></span>**Container Name** WdgMGeneral **Parent Container** [WdgM](#page-106-4)

c

d

For details refer to chapter "Variants" in [\[3,](#page-16-5) General Specification of Basic Software

**[ECUC\_WdgM\_00001] Definition of EcucModuleDef WdgM** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

WdgM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Description** Configuration of the WdgM (Watchdog Manager) module.

[WdgMConfigSet](#page-120-2) 1 This container describes one of multiple configuration sets of WdgM. [WdgMGeneral](#page-106-5) 1 Container defines all general configuration parameters of the

<span id="page-106-4"></span>Watchdog Manager.

+container

**Figure 10.1: Configuration Module Watchdog Manager ([WdgM](#page-106-4))**

**[ECUC\_WdgM\_00300] Definition of EcucParamConfContainerDef WdgMGeneral**

**Description** Container defines all general configuration parameters of the Watchdog Manager.

107 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

+container

WdgMGeneral: EcucParamConfContainerDef

WdgMConfigSet: EcucParamConfContainerDef

infrastructure links are required for the WdgM instances in Application Software Clusters provided by the Host Software Cluster. Such infrastructure links serve for: the initialization of Application Software Cluster WdgM instances by Host WdgM instance the transmission of supervision results from Application Software Cluster WdgM instances to Host WdgM instance any other implementation specific purpose which is need for the interaction of Application Software Cluster WdgM instances and

If the infrastructure connection is specific to one or several Ecuc Partition(s) the WdgMSocketEcucPartitionRef(s) denotes the

Supervised Entity belongs to. Relevant to Alive Supervision and

parameters of a Supervised Entity to be supervised by the

parameters of a Watchdog to be triggered by the Watchdog

**Included Parameters**

**Included Containers**

c

**tect** d

**Parameter Name** WdgMDevErrorDetect **Parent Container** [WdgMGeneral](#page-106-5)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[WdgMDevErrorDetect](#page-107-0) 1 [\[ECUC\\_WdgM\\_00301\]](#page-107-1) [WdgMEnableTimeoutDetection](#page-108-0) 1 [\[ECUC\\_WdgM\\_00363\]](#page-108-1) [WdgMImmediateReset](#page-108-2) 0..1 [\[ECUC\\_WdgM\\_00339\]](#page-108-3) [WdgMOffModeEnabled](#page-109-3) 0..1 [\[ECUC\\_WdgM\\_00340\]](#page-109-4) [WdgMSwClusterSupport](#page-109-0) 0..1 [\[ECUC\\_WdgM\\_00365\]](#page-109-5) [WdgMVersionInfoApi](#page-110-0) 1 [\[ECUC\\_WdgM\\_00302\]](#page-110-1)

[WdgMBaseSocket](#page-145-0) 0..\* This container configures how many EcucPartitions specific

[WdgMMainFunction](#page-138-1) 0..\* Reference to the WdgMInstanceMainFunction which this

[WdgMSupervisedEntity](#page-112-0) 0..65535 This container collects all common (mode-independent)

[WdgMWatchdog](#page-118-2) 0..255 This container collects all common (mode-independent)

Host WdgM instance

applicable EcucPartition. **Tags:** atp.Status=draft

Deadline Supervision **Tags:** atp.Status=draft

Watchdog Manager.

Manager.

<span id="page-107-1"></span>**[ECUC\_WdgM\_00301] Definition of EcucBooleanParamDef WdgMDevErrorDe-**

<span id="page-107-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

108 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Description** Switches the development error detection and notification on or off.

**Value Configuration Class Pre-compile time** X All Variants

4

<span id="page-108-1"></span>**[ECUC\_WdgM\_00363] Definition of EcucBooleanParamDef WdgMEnableTimeout**

**Description** This parameter enables the timeout detection part of the Deadline Supervision (needed

**Pre-compile time** X All Variants

true : Timeout detection is enabled. false : Timeout detection is disabled.

**Link time** –

**Post-build time** –

**Description** This parameter enables/disablse the immediate reset feature in case of alive-supervision failure.

**Link time** –

**Post-build time** –

109 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-108-3"></span>**[ECUC\_WdgM\_00339] Definition of EcucBooleanParamDef WdgMImmediateRe-**

<span id="page-108-2"></span>true: Immediate reset is enabled false: Immediate reset is disabled

**Pre-compile time** X All Variants

<span id="page-108-0"></span>to detect deadline supervision violation when end checkpoint is never reached).

Note: By default this option is disabled for backward compatibility reasons.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [WdgMGeneral](#page-106-5)

**Type** EcucBooleanParamDef

**Parameter Name** WdgMImmediateReset

**Type** EcucBooleanParamDef

**Parent Container** [WdgMGeneral](#page-106-5)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgMEnableTimeoutDetection

c

c

c

**set** d

**Detection** d

<span id="page-109-4"></span>**[ECUC\_WdgM\_00340] Definition of EcucBooleanParamDef WdgMOffModeEn-**

**Description** This parameter enables/disables the selection of the "OffMode" of the watchdog driver.

**Link time** –

**Post-build time** –

<span id="page-109-5"></span>**[ECUC\_WdgM\_00365] Definition of EcucEnumerationParamDef WdgMSwCluster**

**Description** This parameter selects the support for SW Architecture with Software Clusters. If the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

110 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-109-0"></span>parameter is not set the default behavior DISABLE\_SW\_CLUSTER\_SUPPORT

Additional functionality to support the Watchdog Manager integration into a SW Architecture with

Additional functionality to support the Watchdog Manger integration into a SW Architecture with

Software Clusters is disabled. **Tags:** atp.Status=draft

Software Clusters is enabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-109-3"></span>true: "OffMode" selection is allowed false: "OffMode" selection is disallowed

**abled** d

c

d

**Support**

**Range**

c

*Status:* DRAFT

**Parameter Name** WdgMOffModeEnabled

**Type** EcucBooleanParamDef

**Parameter Name** WdgMSwClusterSupport

**Type** EcucEnumerationParamDef

applies.

SUPPORT

<span id="page-109-1"></span>SUPPORT

**Default value** [DISABLE\\_SW\\_CLUSTER\\_SUPPORT](#page-109-2)

**Tags:** atp.Status=draft

<span id="page-109-2"></span>DISABLE\_SW\_CLUSTER\_

ENABLE\_SW\_CLUSTER\_

**Parent Container** [WdgMGeneral](#page-106-5)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [WdgMGeneral](#page-106-5)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-110-1"></span>**[ECUC\_WdgM\_00302] Definition of EcucBooleanParamDef WdgMVersionInfoApi**

**Description** Preprocessor switch to enable/disable the existence of the API WdgM\_GetVersionInfo. Shall be used to remove unneeded code segments.

**Pre-compile time** X All Variants

<span id="page-110-0"></span>true: API is enabled false: API is disabled

**Link time** –

**Post-build time** –

111 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

d

c

**Parameter Name** WdgMVersionInfoApi **Parent Container** [WdgMGeneral](#page-106-5)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

WdgMGeneral: EcucParamConfContainerDef

> WdgMImmediateReset: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgMOffModeEnabled: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMWatchdog: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

WdgMEnableTimeoutDetection: EcucBooleanParamDef defaultValue = false

WdgMBaseSocket: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-111-0"></span>**10.2.4 [WdgMSupervisedEntity](#page-112-0)**

**visedEntity** d

+parameter

+subContainer

+parameter

+subContainer

+subContainer

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2: Configuration Container [WdgMGeneral](#page-106-5)**

<span id="page-111-1"></span>**[ECUC\_WdgM\_00303] Definition of EcucParamConfContainerDef WdgMSuper-**

112 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMSwClusterSupport: EcucEnumerationParamDef defaultValue = DISABLE\_SW\_CLUSTER\_SUPPORT

WdgMVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

WdgMDevErrorDetect: EcucBooleanParamDef defaultValue = false

AUTOSAR CP R24-11

DISABLE\_SW\_CLUSTER\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

ENABLE\_SW\_CLUSTER\_SUPPORT: EcucEnumerationLiteralDef

<span id="page-112-0"></span>**Container Name** WdgMSupervisedEntity

**Description** This container collects all common (mode-independent) parameters of a Supervised Entity to be supervised by the Watchdog Manager.

[WdgMCheckpoint](#page-115-1) 1..65535 This container collects all Checkpoints of this Supervised Entity.

[WdgMInternalTransition](#page-116-1) 0..65535 This container defines the graph of Internal Transitions within this

<span id="page-112-2"></span>**[ECUC\_WdgM\_00304] Definition of EcucIntegerParamDef WdgMSupervisedEn-**

**Pre-compile time** X All Variants

**Description** This parameter shall contain the unique identifier of the supervised entity.

**Link time** –

**Post-build time** –

113 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-112-1"></span>Supervised Entity.

Each Supervised Entity has at least one Checkpoint.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** WdgMSupervisedEntityId **Parent Container** [WdgMSupervisedEntity](#page-112-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

[WdgMSupervisedEntityId](#page-112-1) 1 [\[ECUC\\_WdgM\\_00304\]](#page-112-2) [WdgMInternalCheckpointInitialRef](#page-113-0) 0..65535 [\[ECUC\\_WdgM\\_00343\]](#page-113-1) [WdgMInternallCheckpointFinalRef](#page-113-2) 0..65535 [\[ECUC\\_WdgM\\_00344\]](#page-113-3) [WdgMMainFunctionRef](#page-113-4) 0..1 [\[ECUC\\_WdgM\\_00368\]](#page-113-5) [WdgMOSCounter](#page-114-0) 0..1 [\[ECUC\\_WdgM\\_00361\]](#page-114-1)

**Parent Container** [WdgMGeneral](#page-106-5)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**tityId** d

<span id="page-113-1"></span>**[ECUC\_WdgM\_00343] Definition of EcucReferenceDef WdgMInternalCheckpoint**

<span id="page-113-0"></span>**Pre-compile time** X All Variants

**Description** This is the reference to the initial Checkpoint for this Supervised Entity.

**Link time** –

**Post-build time** –

**Description** This is the reference to the final Checkpoint(s) for this Supervised Entity.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-113-5"></span>**[ECUC\_WdgM\_00368] Definition of EcucReferenceDef WdgMMainFunctionRef**

**Description** Reference to the WdgMInstanceMainFunction which this Supervised Entity belongs to. Relevant to Alive Supervision and Deadline Supervision

<span id="page-113-4"></span>5

114 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Tags:** atp.Status=draft

<span id="page-113-3"></span>**[ECUC\_WdgM\_00344] Definition of EcucReferenceDef WdgMInternallCheckpoint**

<span id="page-113-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** WdgMInternalCheckpointInitialRef

**Parameter Name** WdgMInternallCheckpointFinalRef

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parent Container** [WdgMSupervisedEntity](#page-112-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: local

**Parameter Name** WdgMMainFunctionRef **Parent Container** [WdgMSupervisedEntity](#page-112-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parent Container** [WdgMSupervisedEntity](#page-112-0)

**Multiplicity** 0..65535

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Value Configuration Class**

**InitialRef** d

c

c

d

**FinalRef** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-114-1"></span>**[ECUC\_WdgM\_00361] Definition of EcucReferenceDef WdgMOSCounter** d

**Description** OS counter used by Watchdog Manager to perform the deadline supervision of the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

115 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-114-0"></span>Supervised Entity.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to [WdgMMainFunction](#page-138-1)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WdgMOSCounter **Parent Container** [WdgMSupervisedEntity](#page-112-0)

**Type** Reference to OsCounter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Multiplicity Configuration Class**

**Value Configuration Class**

c

WdgMCheckpointId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+parameter

+destination

+subContainer

+destination

+destination

+destination

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMSupervisedEntityId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

WdgMInternalCheckpointInitialRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535 requiresSymbolicNameValue = true

WdgMInternallCheckpointFinalRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535 requiresSymbolicNameValue = true

WdgMInternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMOSCounter: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-115-1"></span>WdgMMainFunctionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Configuration Container [WdgMSupervisedEntity](#page-112-0)**

**[ECUC\_WdgM\_00305] Definition of EcucParamConfContainerDef WdgMCheck-**

**Description** This container collects all Checkpoints of this Supervised Entity. Each Supervised Entity has at least one Checkpoint.

116 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Parameter Name Multiplicity ECUC ID**

[WdgMCheckpointId](#page-116-2) 1 [\[ECUC\\_WdgM\\_00306\]](#page-116-3)

+reference

<span id="page-115-0"></span>**10.2.5 [WdgMCheckpoint](#page-115-1)**

**Configuration Parameters**

**Included Parameters**

**Container Name** WdgMCheckpoint **Parent Container** [WdgMSupervisedEntity](#page-112-0)

**point** d

+reference

+parameter

+reference

+subContainer

+reference

<span id="page-116-3"></span>**[ECUC\_WdgM\_00306] Definition of EcucIntegerParamDef WdgMCheckpointId** d

<span id="page-116-2"></span>**Pre-compile time** X All Variants

+parameter

**Figure 10.4: Configuration Container [WdgMCheckpoint](#page-115-1)**

**[ECUC\_WdgM\_00345] Definition of EcucParamConfContainerDef WdgMInternal**

**Description** This container defines the graph of Internal Transitions within this Supervised Entity.

117 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMCheckpointId: EcucIntegerParamDef symbolicNameValue = true

<span id="page-116-1"></span>max = 65535 min = 0

**Description** This parameter shall contain the unique identifier of Checkpoint.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**No Included Containers**

**Parameter Name** WdgMCheckpointId **Parent Container** [WdgMCheckpoint](#page-115-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.2.6 [WdgMInternalTransition](#page-116-1)**

**Container Name** WdgMInternalTransition **Parent Container** [WdgMSupervisedEntity](#page-112-0)

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

c

c

**Transition** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**SourceRef** d

**DestRef** d

**Parameter Name Multiplicity ECUC ID**

<span id="page-117-1"></span>Supervised Entity.

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parameter Name** WdgMInternalTransitionDestRef

**Parameter Name** WdgMInternalTransitionSourceRef

**Parent Container** [WdgMInternalTransition](#page-116-1)

**Parent Container** [WdgMInternalTransition](#page-116-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

[WdgMInternalTransitionDestRef](#page-117-1) 1 [\[ECUC\\_WdgM\\_00351\]](#page-117-2) [WdgMInternalTransitionSourceRef](#page-117-0) 1 [\[ECUC\\_WdgM\\_00350\]](#page-117-3)

<span id="page-117-2"></span>**[ECUC\_WdgM\_00351] Definition of EcucReferenceDef WdgMInternalTransition**

**Description** This is the reference to the destination Checkpoint of a Internal Transition within this

**Link time** –

**Post-build time** –

<span id="page-117-3"></span>**[ECUC\_WdgM\_00350] Definition of EcucReferenceDef WdgMInternalTransition**

**Pre-compile time** X All Variants

**Description** This is the reference to the source Checkpoint of a Internal Transition within this

**Link time** –

**Post-build time** –

118 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-117-0"></span>Supervised Entity.

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Pre-compile time** X All Variants

WdgMInternalTransitionSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

<span id="page-118-2"></span>WdgMInternalTransitionDestRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.5: Configuration Container [WdgMInternalTransition](#page-116-1)**

**[ECUC\_WdgM\_00347] Definition of EcucParamConfContainerDef WdgMWatch-**

**Description** This container collects all common (mode-independent) parameters of a Watchdog to be triggered by the Watchdog Manager.

<span id="page-118-1"></span>**[ECUC\_WdgM\_00348] Definition of EcucStringParamDef WdgMWatchdogName**

**Parameter Name Multiplicity ECUC ID**

[WdgMWatchdogName](#page-118-3) 1 [\[ECUC\\_WdgM\\_00348\]](#page-118-1) [WdgMWatchdogDeviceRef](#page-119-1) 1 [\[ECUC\\_WdgM\\_00349\]](#page-119-3)

**Description** This parameter shall contain the name of the watchdog instance.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-118-3"></span>5

119 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

+reference +destination

WdgMInternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-118-0"></span>**10.2.7 [WdgMWatchdog](#page-118-2)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** WdgMWatchdog **Parent Container** [WdgMGeneral](#page-106-5)

**Parameter Name** WdgMWatchdogName **Parent Container** [WdgMWatchdog](#page-118-2)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**dog** d

c

d

AUTOSAR CP R24-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

4

<span id="page-119-3"></span>**[ECUC\_WdgM\_00349] Definition of EcucReferenceDef WdgMWatchdogDevice**

**Description** Reference to one device container of Watchdog Interface. In the referenced container

**Link time** –

**Post-build time** –

WdgMWatchdogName: EcucStringParamDef

WdgMWatchdogDeviceRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 10.6: Configuration Container [WdgMWatchdog](#page-118-2)**

<span id="page-119-2"></span>**[ECUC\_WdgM\_00337] Definition of EcucParamConfContainerDef WdgMConfig**

120 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

+destination

**Pre-compile time** X All Variants

<span id="page-119-1"></span>WdgIfDevice, the parameter WdgIfDeviceIndex contains the Index parameter that Wdg M has to use for WdgIf\_SetTriggerCondition calls for that watchdog instance.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** WdgMWatchdogDeviceRef

**Type** Symbolic name reference to WdgIfDevice

+parameter

+reference

**Parent Container** [WdgMWatchdog](#page-118-2)

**Multiplicity** 1

**Value Configuration Class**

WdgMWatchdog: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-119-0"></span>**10.2.8 [WdgMConfigSet](#page-120-2)**

**Set** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Ref** d

AUTOSAR CP R24-11

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 255

+parameter

<span id="page-120-2"></span>which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Container Name** WdgMConfigSet

**Parameter Name** WdgMInitialMode **Parent Container** [WdgMConfigSet](#page-120-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** This container describes one of multiple configuration sets of WdgM.

[WdgMInitialMode](#page-120-0) 1 [\[ECUC\\_WdgM\\_00336\]](#page-120-1)

[WdgMDemEventParameterRefs](#page-121-1) 0..1 Container for the references to DemEventParameter elements

[WdgMMode](#page-122-1) 1..255 The container describes one of several modes of the Watchdog Manager.

<span id="page-120-1"></span>**[ECUC\_WdgM\_00336] Definition of EcucReferenceDef WdgMInitialMode** d

**Link time** –

121 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-120-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** The mode that the Watchdog Manager is in after it has been initialized.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Type** Symbolic name reference to [WdgMMode](#page-122-1)

**Parent Container** [WdgM](#page-106-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

WdgMConfigSet: EcucParamConfContainerDef

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+destination

+reference

+subContainer

<span id="page-121-0"></span>**10.2.9 [WdgMDemEventParameterRefs](#page-121-1)**

**Parent Container** [WdgMConfigSet](#page-120-2)

**Container Name** WdgMDemEventParameterRefs

**EventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

+subContainer

WdgMInitialMode: EcucReferenceDef requiresSymbolicNameValue = true

WdgMDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.7: Configuration Container [WdgMConfigSet](#page-120-2)**

**[ECUC\_WdgM\_00353] Definition of EcucParamConfContainerDef WdgMDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

122 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

vendor-specific error references.

[WDGM\\_E\\_SUPERVISION](#page-122-3) 0..1 [\[ECUC\\_WdgM\\_00362\]](#page-122-4)

**Parameter Name Multiplicity ECUC ID**

AUTOSAR CP R24-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

WDGM\_E\_SUPERVISION: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

<span id="page-121-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

+destination

<span id="page-122-4"></span>**[ECUC\_WdgM\_00362] Definition of EcucReferenceDef WDGM\_E\_SUPERVISION**

<span id="page-122-3"></span>"Supervision has failed (Global Supervision Status has reached WDGM\_GLOBAL\_

STATUS\_STOPPED) and a watchdog reset will occur" has occurred.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-122-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the DemEventParameter which shall be issued when the error

**Link time** –

**Link time** –

<span id="page-122-2"></span>**[ECUC\_WdgM\_00335] Definition of EcucParamConfContainerDef WdgMMode** d

**Description** The container describes one of several modes of the Watchdog Manager.

[WdgMExpiredSupervisionCycleTol](#page-123-0) 1 [\[ECUC\\_WdgM\\_00329\]](#page-123-1) [WdgMModeId](#page-123-2) 1 [\[ECUC\\_WdgM\\_00307\]](#page-123-3)

[WdgMAliveSupervision](#page-125-1) 0..65535 This container collects all configuration parameters of

[WdgMDeadlineSupervision](#page-128-2) 0..65535 This container collects all configuration parameters for Deadline

[WdgMExternalLogicalSupervision](#page-130-1) 0..65535 This container collects all configuration parameters for Logical

5

123 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

Alive-Supervision of one Checkpoint. Note that each Checkpoint may have different parameters. For example, it may have

different min and max margin.

Supervision for a Supervised Entity.

Supervision for one external graph.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** WDGM\_E\_SUPERVISION **Parent Container** [WdgMDemEventParameterRefs](#page-121-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** WdgMMode **Parent Container** [WdgMConfigSet](#page-120-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-122-0"></span>**10.2.10 [WdgMMode](#page-122-1)**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

d

c

4

[WdgMLocalStatusParams](#page-136-1) 0..65535 This container collects all configuration parameters for the Local

[WdgMMainFunctionModeProps](#page-140-0) 0..\* This container provides configuration values for a WdgMMain

[WdgMTrigger](#page-134-1) 0..255 This container collects all configuration parameters for the

<span id="page-123-1"></span>**[ECUC\_WdgM\_00329] Definition of EcucIntegerParamDef WdgMExpiredSupervi-**

**Description** This parameter shall be used to define a value that fixes the amount of expired

**Link time** –

<span id="page-123-3"></span>**[ECUC\_WdgM\_00307] Definition of EcucIntegerParamDef WdgMModeId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

124 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Description** This parameter fixes the identifier for the mode. This identifier is for instance passed as a parameter to the WdgM\_SetMode service.

**Pre-compile time** X All Variants

Status of a Supervised Entity.

<span id="page-123-0"></span>triggering of hardware watchdogs.

supervision cycles for how long the blocking of watchdog triggering shall be postponed,

AFTER THE GLOBAL SUPERVISION STATUS HAS REACHED THE STATE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-123-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

Function which apply in a specific WdgMMode.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** WdgMExpiredSupervisionCycleTol

EXPIRED.

**Parent Container** [WdgMMode](#page-122-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** WdgMModeId **Parent Container** [WdgMMode](#page-122-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**sionCycleTol** d

c

c

4

WdgMModeId: EcucIntegerParamDef

symbolicNameValue = true

WdgMAliveSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMDeadlineSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMTrigger: EcucParamConfContainerDef

WdgMMainFunctionModePropsTimePeriod: EcucFloatParamDef

**Figure 10.8: Configuration Container [WdgMMode](#page-122-1)**

125 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMMainFunctionModePropsMainFunctionRef: EcucReferenceDef

+reference +destination

WdgMExpiredSupervisionCycleTol: EcucIntegerParamDef

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMLocalStatusParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 255

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

min = 0 max = INF

max = 255 min = 0

**Scope / Dependency** scope: local

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

WdgMMainFunctionModeProps: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

c

AUTOSAR CP R24-11

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-125-0"></span>**10.2.11 [WdgMAliveSupervision](#page-125-1)**

**Parent Container** [WdgMMode](#page-122-1)

**Container Name** WdgMAliveSupervision

**Parameter Name** WdgMExpectedAliveIndications

SE.

**Parent Container** [WdgMAliveSupervision](#page-125-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**pervision** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Indications** d

c

c

<span id="page-125-4"></span>**[ECUC\_WdgM\_00308] Definition of EcucParamConfContainerDef WdgMAliveSu-**

<span id="page-125-1"></span>Checkpoint. Note that each Checkpoint may have different parameters. For example, it

<span id="page-125-2"></span>within the referenced amount of defined supervision cycles according to corresponding

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This container collects all configuration parameters of Alive-Supervision of one

may have different min and max margin.

[WdgMExpectedAliveIndications](#page-125-2) 1 [\[ECUC\\_WdgM\\_00311\]](#page-125-3) [WdgMMaxMargin](#page-126-2) 1 [\[ECUC\\_WdgM\\_00313\]](#page-126-3) [WdgMMinMargin](#page-126-0) 1 [\[ECUC\\_WdgM\\_00312\]](#page-126-1) [WdgMSupervisionReferenceCycle](#page-126-4) 1 [\[ECUC\\_WdgM\\_00310\]](#page-126-5) [WdgMAliveSupervisionCheckpointRef](#page-127-0) 1 [\[ECUC\\_WdgM\\_00309\]](#page-127-1)

<span id="page-125-3"></span>**[ECUC\_WdgM\_00311] Definition of EcucIntegerParamDef WdgMExpectedAlive**

**Description** This parameter contains the amount of expected alive indications of the Checkpoint

**Link time** –

126 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Parameter Name Multiplicity ECUC ID**

<span id="page-126-3"></span>**[ECUC\_WdgM\_00313] Definition of EcucIntegerParamDef WdgMMaxMargin** d

**Description** This parameter contains the amount of alive indications of the Checkpoint that are

**Link time** –

<span id="page-126-1"></span>**[ECUC\_WdgM\_00312] Definition of EcucIntegerParamDef WdgMMinMargin** d

**Description** This parameter contains the amount of alive indications of the Checkpoint that are

**Link time** –

<span id="page-126-5"></span>**[ECUC\_WdgM\_00310] Definition of EcucIntegerParamDef WdgMSupervisionRef-**

**Description** This parameter shall contain the amount of supervision cycles to be used as reference

<span id="page-126-4"></span>5

127 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

indications according to corresponding SE.

supervision reference cycle.

supervision reference cycle.

<span id="page-126-2"></span>acceptable to be additional to the expected alive indications within the corresponding

<span id="page-126-0"></span>acceptable to be missed from the expected alive indications within the corresponding

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

by the alive-supervision mechanism to perform the checkup with counted alive

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** WdgMMaxMargin **Parent Container** [WdgMAliveSupervision](#page-125-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WdgMMinMargin **Parent Container** [WdgMAliveSupervision](#page-125-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**erenceCycle** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WdgMSupervisionReferenceCycle

**Parent Container** [WdgMAliveSupervision](#page-125-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

4

<span id="page-127-1"></span>**[ECUC\_WdgM\_00309] Definition of EcucReferenceDef WdgMAliveSupervision**

**Link time** –

**Description** Reference to Checkpoint within a Supervised Entity that shall be supervised.

**Link time** –

WdgMExpectedAliveIndications: EcucIntegerParamDef

WdgMMinMargin: EcucIntegerParamDef

WdgMMaxMargin: EcucIntegerParamDef

**Figure 10.9: Configuration Container [WdgMAliveSupervision](#page-125-1)**

128 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMSupervisionReferenceCycle: EcucIntegerParamDef

WdgMAliveSupervisionCheckpointRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

min = 0 max = 65535

min = 0 max = 255

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

min = 1 max = 65535

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-127-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** WdgMAliveSupervisionCheckpointRef

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parent Container** [WdgMAliveSupervision](#page-125-1)

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

WdgMAliveSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

**Value Configuration Class**

**CheckpointRef** d

c

c

AUTOSAR CP R24-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

<span id="page-128-1"></span>**10.2.12 [WdgMDeadlineSupervision](#page-128-2)**

**Container Name** WdgMDeadlineSupervision

**Parent Container** [WdgMMode](#page-122-1)

**Parameter Name** WdgMDeadlineMax **Parent Container** [WdgMDeadlineSupervision](#page-128-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-128-0"></span>be met. Unit: [s]

**Supervision** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-128-4"></span>**[ECUC\_WdgM\_00314] Definition of EcucParamConfContainerDef WdgMDeadline**

**Description** This container collects all configuration parameters for Deadline Supervision for a

<span id="page-128-3"></span>**[ECUC\_WdgM\_00318] Definition of EcucFloatParamDef WdgMDeadlineMax** d

**Description** This parameter contains the longest time span after which the deadline is considered to

**Link time** –

129 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-128-2"></span>Supervised Entity.

**Parameter Name Multiplicity ECUC ID**

[WdgMDeadlineMax](#page-128-0) 1 [\[ECUC\\_WdgM\\_00318\]](#page-128-3) [WdgMDeadlineMin](#page-129-0) 1 [\[ECUC\\_WdgM\\_00317\]](#page-129-3) [WdgMDeadlineStartRef](#page-129-1) 1 [\[ECUC\\_WdgM\\_00315\]](#page-129-4) [WdgMDeadlineStopRef](#page-129-2) 1 [\[ECUC\\_WdgM\\_00316\]](#page-129-5)

<span id="page-129-3"></span>**[ECUC\_WdgM\_00317] Definition of EcucFloatParamDef WdgMDeadlineMin** d

**Description** This parameter contains the shortest time span after which the deadline is considered

**Link time** –

<span id="page-129-4"></span>**[ECUC\_WdgM\_00315] Definition of EcucReferenceDef WdgMDeadlineStartRef** d

**Description** This is the reference to the start Checkpoint for Deadline Supervision.

**Link time** –

<span id="page-129-5"></span>**[ECUC\_WdgM\_00316] Definition of EcucReferenceDef WdgMDeadlineStopRef** d

**Description** This is the reference to the stop Checkpoint for Deadline Supervision.

**Link time** –

130 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-129-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-129-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** WdgMDeadlineMin

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** WdgMDeadlineStopRef **Parent Container** [WdgMDeadlineSupervision](#page-128-2)

**Value Configuration Class**

**Parameter Name** WdgMDeadlineStartRef **Parent Container** [WdgMDeadlineSupervision](#page-128-2)

**Parent Container** [WdgMDeadlineSupervision](#page-128-2)

<span id="page-129-0"></span>to be met. Unit: [s]

+destination

+destination

WdgMDeadlineStartRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgMDeadlineStopRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgMDeadlineMin: EcucFloatParamDef

WdgMDeadlineMax: EcucFloatParamDef

**Figure 10.10: Configuration Container [WdgMDeadlineSupervision](#page-128-2)**

<span id="page-130-2"></span>**[ECUC\_WdgM\_00319] Definition of EcucParamConfContainerDef WdgMExternal**

**Description** This container collects all configuration parameters for Logical Supervision for one

131 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

min = 0 max = INF

+parameter

+parameter

<span id="page-130-0"></span>**10.2.13 [WdgMExternalLogicalSupervision](#page-130-1)**

**Container Name** WdgMExternalLogicalSupervision

<span id="page-130-1"></span>external graph.

**Parameter Name Multiplicity ECUC ID**

[WdgMExternalCheckpointFinalRef](#page-131-1) 1..65535 [\[ECUC\\_WdgM\\_00324\]](#page-131-0) [WdgMExternalCheckpointInitialRef](#page-132-0) 1..65535 [\[ECUC\\_WdgM\\_00323\]](#page-132-1)

**Parent Container** [WdgMMode](#page-122-1)

+reference

+reference

min = 0 max = INF

WdgMDeadlineSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

**LogicalSupervision** d

**Configuration Parameters**

**Included Parameters**

AUTOSAR CP R24-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

A WdgMCrossClusterTransition can be configured • from a WdgMCheckpoint to a WdgMTransitionProxy • from a WdgMTransitionProxy to a WdgMCheckpoint

(in Host Software Cluster only)

MCrossClusterTransition containers)

Software Cluster)

**Tags:** atp.Status=draft

<span id="page-131-1"></span>**Tags:** atp.Status=draft

with a WdgMCheckpoint or in case of cross cluster transitions with a WdgMTransition Proxy. Both WdgMCheckpoint(s) and WdgMTransitionProxy(s) could be mixed inside

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

across Supervised Entities.

[WdgMExternalTransition](#page-133-1) 0..65535 This container collects the Checkpoints for an External Transition

<span id="page-131-0"></span>**[ECUC\_WdgM\_00324] Definition of EcucChoiceReferenceDef WdgMExternal**

**Description** This is the reference to the final Checkpoint(s) for this External Graph which can end

the same WdgMExternalLogicalSupervision.

**Type** Choice symbolic name reference to [ [WdgMCheckpoint,](#page-115-1) [WdgMTransitionProxy](#page-144-2) ]

**Link time** –

**Link time** –

5

132 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[WdgMTransitionProxy](#page-144-2) 0..65535 The WdgMTransitionProxy defines a proxy for a transition

• from a WdgMTransitionProxy to another WdgMTransitionProxy

• from a WdgMTransitionProxy to the identical WdgMTransition Proxy (in Application Software Cluster only for the case that no WdgMCheckpoint has to be reached in the Application

• from a WdgMCheckpoint to a WdgMCheckpoint (in case the cross cluster transition graph is entirely described with Wdg

between the Host Software Cluster and an Application Software Cluster and vice versa. From the Host Software Cluster perspective a Cross Cluster Transition graph leaves the host after the transition which has the WdgMTransitionProxy as a destination or initial reference and returns in this Wdg

MTransitionProxy after the configured transitions are occurred in the related Application Software Cluster. Afterwards the transition in the host are expected which are referencing the WdgMTransitionProxy by a source or final reference.

**Included Containers**

c

**CheckpointFinalRef** d

**Multiplicity** 1..65535

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** WdgMExternalCheckpointFinalRef **Parent Container** [WdgMExternalLogicalSupervision](#page-130-1)

**Container Name Multiplicity Scope / Dependency**

[WdgMCrossClusterTransition](#page-141-1) 0..65535 This container configures a cross cluster transition.

<span id="page-132-0"></span>4

<span id="page-132-1"></span>**[ECUC\_WdgM\_00323] Definition of EcucChoiceReferenceDef WdgMExternal**

**Description** This is the reference to the initial Checkpoint(s) for this External Graph which can start

the same WdgMExternalLogicalSupervision.

**Type** Choice symbolic name reference to [ [WdgMCheckpoint,](#page-115-1) [WdgMTransitionProxy](#page-144-2) ]

**Link time** –

**Link time** –

WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

+reference

+reference

WdgMExternalCheckpointInitialRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true WdgMExternalCheckpointFinalRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

**Figure 10.11: Configuration Container [WdgMExternalLogicalSupervision](#page-130-1)**

133 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

with a WdgMCheckpoint or in case of cross cluster transitions with a WdgMTransition Proxy. Both WdgMCheckpoint(s) and WdgMTransitionProxy(s) could be mixed inside

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1..65535

**Scope / Dependency** scope: local

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** WdgMExternalCheckpointInitialRef **Parent Container** [WdgMExternalLogicalSupervision](#page-130-1)

**CheckpointInitialRef** d

c

c

AUTOSAR CP R24-11

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

<span id="page-133-0"></span>**10.2.14 [WdgMExternalTransition](#page-133-1)**

**Container Name** WdgMExternalTransition

**Parent Container** [WdgMExternalLogicalSupervision](#page-130-1)

**Parameter Name** WdgMExternalTransitionDestRef

**Parameter Name** WdgMExternalTransitionSourceRef

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parent Container** [WdgMExternalTransition](#page-133-1)

**Type** Symbolic name reference to [WdgMCheckpoint](#page-115-1)

**Parent Container** [WdgMExternalTransition](#page-133-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-133-1"></span>Entities.

**Parameter Name Multiplicity ECUC ID**

[WdgMExternalTransitionDestRef](#page-133-3) 1 [\[ECUC\\_WdgM\\_00322\]](#page-133-4) [WdgMExternalTransitionSourceRef](#page-133-2) 1 [\[ECUC\\_WdgM\\_00321\]](#page-133-5)

**Transition** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**SourceRef** d

**DestRef** d

**[ECUC\_WdgM\_00320] Definition of EcucParamConfContainerDef WdgMExternal**

**Description** This container collects the Checkpoints for an External Transition across Supervised

<span id="page-133-4"></span>**[ECUC\_WdgM\_00322] Definition of EcucReferenceDef WdgMExternalTransition**

<span id="page-133-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This is the reference to the destination Checkpoint of an External Transition.

**Link time** –

**Description** This is the reference to the source Checkpoint of an External Transition.

<span id="page-133-5"></span>**[ECUC\_WdgM\_00321] Definition of EcucReferenceDef WdgMExternalTransition**

<span id="page-133-2"></span>5

134 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

4

WdgMExternalTransitionSourceRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgMExternalTransitionDestRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.12: Configuration Container [WdgMExternalTransition](#page-133-1)**

<span id="page-134-2"></span>**[ECUC\_WdgM\_00331] Definition of EcucParamConfContainerDef WdgMTrigger** d

135 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Description** This container collects all configuration parameters for the triggering of hardware

**Link time** –

+reference

+reference

<span id="page-134-1"></span>watchdogs.

**Parameter Name Multiplicity ECUC ID**

[WdgMTriggerConditionValue](#page-135-1) 1 [\[ECUC\\_WdgM\\_00333\]](#page-135-2) [WdgMWatchdogMode](#page-135-3) 1 [\[ECUC\\_WdgM\\_00332\]](#page-135-0) [WdgMTriggerWatchdogRef](#page-135-4) 1 [\[ECUC\\_WdgM\\_00334\]](#page-135-5)

**Value Configuration Class**

c

**Scope / Dependency** scope: local

WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-134-0"></span>**10.2.15 [WdgMTrigger](#page-134-1)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** WdgMTrigger **Parent Container** [WdgMMode](#page-122-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-135-2"></span>**[ECUC\_WdgM\_00333] Definition of EcucIntegerParamDef WdgMTriggerCondi-**

**Description** This parameter shall contain the value that is passed to WdgIf\_SetTriggerCondition for

**Link time** –

<span id="page-135-0"></span>**[ECUC\_WdgM\_00332] Definition of EcucEnumerationParamDef WdgMWatchdog**

**Description** This parameter contains the watchdog mode that shall be used for the referenced watchdog in this Watchdog Manager mode. Implementation Type: WdgIf\_ModeType

> <span id="page-135-3"></span>WDGIF\_FAST\_MODE – WDGIF\_OFF\_MODE –

> WDGIF\_SLOW\_MODE –

**Link time** –

<span id="page-135-5"></span>**[ECUC\_WdgM\_00334] Definition of EcucReferenceDef WdgMTriggerWatchdog**

<span id="page-135-4"></span>5

136 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**tionValue** d

**Parameter Name** WdgMTriggerConditionValue

**Type** EcucIntegerParamDef

<span id="page-135-1"></span>this watchdog.

**Parent Container** [WdgMTrigger](#page-134-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** WdgMWatchdogMode

**Type** EcucEnumerationParamDef

**Parameter Name** WdgMTriggerWatchdogRef

**Description** This parameter is a reference to the configured watchdog.

**Parent Container** [WdgMTrigger](#page-134-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [WdgMTrigger](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Mode** d

**Range**

c

**Ref** d

4

**Link time** –

+parameter

+reference

+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

WdgMWatchdog: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+destination

**Figure 10.13: Configuration Container [WdgMTrigger](#page-134-1)**

<span id="page-136-2"></span>**[ECUC\_WdgM\_00325] Definition of EcucParamConfContainerDef WdgMLocal**

**Description** This container collects all configuration parameters for the Local Status of a Supervised

137 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

WdgMTriggerWatchdogRef: EcucReferenceDef

WdgMTriggerConditionValue: EcucIntegerParamDef

WdgMWatchdogMode: EcucEnumerationParamDef

min = 1 max = 65535

**Type** Reference to [WdgMWatchdog](#page-118-2)

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-136-0"></span>**10.2.16 [WdgMLocalStatusParams](#page-136-1)**

**Parent Container** [WdgMMode](#page-122-1)

**Container Name** WdgMLocalStatusParams

<span id="page-136-1"></span>Entity.

**StatusParams** d

**Configuration Parameters**

**Value Configuration Class**

WdgMTrigger: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

c

AUTOSAR CP R24-11

WDGIF\_FAST\_MODE: EcucEnumerationLiteralDef

WDGIF\_SLOW\_MODE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+parameter

WDGIF\_OFF\_MODE: EcucEnumerationLiteralDef

WdgMWatchdogName: EcucStringParamDef

**Included Parameters**

**No Included Containers**

**pervisionRefCycleTol** d

**Multiplicity** 1

**Value Configuration Class**

**visedEntityRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** WdgMFailedAliveSupervisionRefCycleTol

**Parameter Name** WdgMLocalStatusSupervisedEntityRef

<span id="page-137-2"></span>are specified.

**Type** Symbolic name reference to [WdgMSupervisedEntity](#page-112-0)

**Parent Container** [WdgMLocalStatusParams](#page-136-1)

**Parent Container** [WdgMLocalStatusParams](#page-136-1)

**Type** EcucIntegerParamDef

[WdgMFailedAliveSupervisionRefCycleTol](#page-137-0) 1 [\[ECUC\\_WdgM\\_00327\]](#page-137-1) [WdgMLocalStatusSupervisedEntityRef](#page-137-2) 1 [\[ECUC\\_WdgM\\_00326\]](#page-137-3)

<span id="page-137-1"></span>**[ECUC\_WdgM\_00327] Definition of EcucIntegerParamDef WdgMFailedAliveSu-**

**Description** This parameter shall contain the acceptable amount of reference cycles with incorrect/ failed alive supervisions for this Supervised Entity.

**Link time** –

<span id="page-137-3"></span>**[ECUC\_WdgM\_00326] Definition of EcucReferenceDef WdgMLocalStatusSuper-**

**Description** This is the reference to the Supervised Entity for which the Local Status parameters

**Link time** –

138 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-137-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

WdgMSupervisedEntity: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+destination

WdgMFailedAliveSupervisionRefCycleTol: EcucIntegerParamDef

**Figure 10.14: Configuration Container [WdgMLocalStatusParams](#page-136-1)**

**[ECUC\_WdgM\_00373] Definition of EcucParamConfContainerDef WdgMMain**

**Description** Reference to the WdgMInstanceMainFunction which this Supervised Entity belongs to. Relevant to Alive Supervision and Deadline Supervision

139 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Link time** –

**Post-build time** –

[WdgMMainFunctionPartitionRef](#page-139-1) 0..1 [\[ECUC\\_WdgM\\_00369\]](#page-139-2)

**Pre-compile time** X All Variants

<span id="page-138-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

WdgMLocalStatusSupervisedEntityRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0 max = 255

+parameter

+reference

WdgMLocalStatusParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

<span id="page-138-0"></span>**10.2.17 [WdgMMainFunction](#page-138-1)**

**Container Name** WdgMMainFunction **Parent Container** [WdgMGeneral](#page-106-5)

**Function**

d

c

*Status:* DRAFT

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPartition)

<span id="page-139-2"></span>**[ECUC\_WdgM\_00369] Definition of EcucReferenceDef WdgMMainFunctionParti-**

**Description** Reference to EcucPartition, where the according WdgM\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

WdgMMainFunctionPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

**Figure 10.15: Configuration Container [WdgMMainFunction](#page-138-1)**

**[ECUC\_WdgM\_00372] Definition of EcucParamConfContainerDef WdgMMain**

140 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-139-1"></span>assigned to. For the software architecture with single partition, this reference is

**tionRef**

d

c

*Status:* DRAFT

**Parameter Name** WdgMMainFunctionPartitionRef

**Type** Reference to EcucPartition

unnecessary.

**Tags:** atp.Status=draft

**Parent Container** [WdgMMainFunction](#page-138-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

WdgMMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-139-0"></span>**10.2.18 [WdgMMainFunctionModeProps](#page-140-0)**

+subContainer

**FunctionModeProps**

*Status:* DRAFT

d

WdgMGeneral: EcucParamConfContainerDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Container Name** WdgMMainFunctionModeProps

**Description** This container provides configuration values for a WdgMMainFunction which apply in a

<span id="page-140-2"></span>**[ECUC\_WdgM\_00370] Definition of EcucFloatParamDef WdgMMainFunction**

**Description** The period between successive calls to according instance of WdgM\_MainFunction in

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

141 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-140-1"></span>seconds. This parameter may be used by the WdgM generator to transform the values of the WdgMModes and/or WdhMSupervisedEntities timing configuration parameters of the WdgM module to internal implementation specific counter or tick values. The WdgM module's internal timing handling is implementation specific. The WdgM module (generator) may rely on the fact that Wdg\_MainFunction is scheduled according to the

**Link time** –

**Post-build time** –

[WdgMMainFunctionModePropsTimePeriod](#page-140-1) 1 [\[ECUC\\_WdgM\\_00370\]](#page-140-2) [WdgMMainFunctionModePropsMainFunctionRef](#page-141-2) 1 [\[ECUC\\_WdgM\\_00371\]](#page-141-3)

**Pre-compile time** X All Variants

<span id="page-140-0"></span>specific WdgMMode. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** WdgMMainFunctionModePropsTimePeriod

Unit: [s]

value configured here.

**Tags:** atp.Status=draft

**Parent Container** [WdgMMainFunctionModeProps](#page-140-0)

**Parent Container** [WdgMMode](#page-122-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ModePropsTimePeriod**

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

*Status:* DRAFT

c

d

c

<span id="page-141-3"></span>**[ECUC\_WdgM\_00371] Definition of EcucReferenceDef WdgMMainFunctionMode**

**Description** Reference to the WdgMMainFunction for which the WdgMMainFunctionModeProps

**Link time** –

**Post-build time** –

**[ECUC\_WdgM\_00376] Definition of EcucParamConfContainerDef WdgMCross**

<span id="page-141-1"></span>A WdgMCrossClusterTransition can be configured • from a WdgMCheckpoint to a WdgMTransitionProxy • from a WdgMTransitionProxy to a WdgMCheckpoint

142 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

• from a WdgMTransitionProxy to another WdgMTransitionProxy (in Host Software

• from a WdgMTransitionProxy to the identical WdgMTransitionProxy (in Application Software Cluster only for the case that no WdgMCheckpoint has to be reached in the

• from a WdgMCheckpoint to a WdgMCheckpoint (in case the cross cluster transition graph is entirely described with WdgMCrossClusterTransition containers)

**Pre-compile time** X All Variants

**Parameter Name** WdgMMainFunctionModePropsMainFunctionRef

**Tags:** atp.Status=draft

<span id="page-141-2"></span>apply.

**Parent Container** [WdgMMainFunctionModeProps](#page-140-0)

**Type** Reference to [WdgMMainFunction](#page-138-1)

**PropsMainFunctionRef**

**Multiplicity** 1

**Value Configuration Class**

**ClusterTransition** *Status:* DRAFT

**Configuration Parameters**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-141-0"></span>**10.2.19 [WdgMCrossClusterTransition](#page-141-1)**

**Container Name** WdgMCrossClusterTransition **Parent Container** [WdgMExternalLogicalSupervision](#page-130-1)

**Description** This container configures a cross cluster transition.

Cluster only)

**Tags:** atp.Status=draft

Application Software Cluster)

*Status:* DRAFT

d

c

d

**Included Parameters**

**No Included Containers**

**terTransitionDestRef**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**terTransitionSourceRef**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

c

d

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** WdgMCrossClusterTransitionDestRef

**Parameter Name** WdgMCrossClusterTransitionSourceRef

**Description** This is the reference to the source of a cross cluster transition. **Tags:** atp.Status=draft

**Type** Choice symbolic name reference to [ [WdgMCheckpoint,](#page-115-1) [WdgMTransitionProxy](#page-144-2) ]

**Link time** –

**Post-build time** –

143 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Parent Container** [WdgMCrossClusterTransition](#page-141-1)

**Parent Container** [WdgMCrossClusterTransition](#page-141-1)

[WdgMCrossClusterTransitionDestRef](#page-142-1) 1 [\[ECUC\\_WdgM\\_00375\]](#page-142-2) [WdgMCrossClusterTransitionSourceRef](#page-142-0) 1 [\[ECUC\\_WdgM\\_00374\]](#page-142-3)

**Description** This is the reference to the destination of a cross cluster transition. **Tags:** atp.Status=draft

**Type** Choice symbolic name reference to [ [WdgMCheckpoint,](#page-115-1) [WdgMTransitionProxy](#page-144-2) ]

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_WdgM\_00374] Definition of EcucChoiceReferenceDef WdgMCrossClus-**

<span id="page-142-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-142-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-142-2"></span>**[ECUC\_WdgM\_00375] Definition of EcucChoiceReferenceDef WdgMCrossClus-**

WdgMCheckpoint: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

WdgMCrossClusterTransitionSourceRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

WdgMCrossClusterTransitionDestRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

+destination

+destination

+destination

+reference

+reference

WdgMExternalLogicalSupervision: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

+subContainer

WdgMTransitionProxy: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

**Software Architecture)**

+destination

+reference

+reference

+subContainer

+subContainer

+destination

+destination +destination

+reference

WdgMMode: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

> WdgMExternalTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

> WdgMCrossClusterTransition: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 0

WdgMExternalCheckpointInitialRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

WdgMExternalCheckpointFinalRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535 requiresSymbolicNameValue = true

WdgMResourceRef: EcucForeignReferenceDef destinationType = CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

**Figure 10.16: Configuration Container [WdgMCrossClusterTransition](#page-141-1) (for Clustered**

144 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

SoftwareCluster::CpSoftwareClusterServiceResource

CpSoftwareClusterResource

<span id="page-144-0"></span>**10.2.20 [WdgMTransitionProxy](#page-144-2)**

**Container Name** WdgMTransitionProxy

**Parent Container** [WdgMExternalLogicalSupervision](#page-130-1)

**tionProxy**

d

c

**Socket**

d

*Status:* DRAFT

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

container [WdgMBaseSocket.](#page-145-0)

<span id="page-144-1"></span>**10.2.21 [WdgMBaseSocket](#page-145-0)**

**[ECUC\_WdgM\_00364] Definition of EcucParamConfContainerDef WdgMTransi-**

**Description** The WdgMTransitionProxy defines a proxy for a transition between the Host Software

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[WdgMResourceRef](#page-144-3) 1 [\[ECUC\\_WdgM\\_00367\]](#page-145-2)

<span id="page-144-3"></span>For parameter table [\[ECUC\\_WdgM\\_00367\]](#page-145-2) [WdgMResourceRef,](#page-145-1) see definition below

**[ECUC\_WdgM\_00377] Definition of EcucParamConfContainerDef WdgMBase**

145 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-144-2"></span>Cluster and an Application Software Cluster and vice versa. From the Host Software Cluster perspective a Cross Cluster Transition graph leaves the host after the transition which has the WdgMTransitionProxy as a destination or initial reference and returns in this WdgMTransitionProxy after the configured transitions are occurred in the related Application Software Cluster. Afterwards the transition in the host are expected which

are referencing the WdgMTransitionProxy by a source or final reference.

**Container Name** WdgMBaseSocket **Parent Container** [WdgMGeneral](#page-106-5)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

<span id="page-145-1"></span>**Parameter Name** WdgMResourceRef

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Parent Container** [WdgMBaseSocket,](#page-145-0) [WdgMTransitionProxy](#page-144-2)

**Description** Reference to the CpSoftwareClusterServiceResource. **Tags:** atp.Status=draft

**Type** Foreign reference to CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

146 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

c

**Ref**

d

c

**Description** This container configures how many EcucPartitions specific infrastructure links are

**Link time** –

**Post-build time** –

[WdgMResourceRef](#page-145-1) 1 [\[ECUC\\_WdgM\\_00367\]](#page-145-2) [WdgMSocketEcucPartitionRef](#page-146-1) 0..\* [\[ECUC\\_WdgM\\_00366\]](#page-146-2)

<span id="page-145-2"></span>**[ECUC\_WdgM\_00367] Definition of EcucForeignReferenceDef WdgMResource**

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-145-0"></span>required for the WdgM instances in Application Software Clusters provided by the Host Software Cluster. Such infrastructure links serve for: the initialization of Application Software Cluster WdgM instances by Host WdgM instance the transmission of supervision results from Application Software Cluster WdgM instances to Host WdgM instance any other implementation specific purpose which is need for the interaction of

If the infrastructure connection is specific to one or several EcucPartition(s) the Wdg

Application Software Cluster WdgM instances and Host WdgM instance

MSocketEcucPartitionRef(s) denotes the applicable EcucPartition.

**Pre-compile time** X All Variants

<span id="page-146-2"></span>**[ECUC\_WdgM\_00366] Definition of EcucReferenceDef WdgMSocketEcucParti-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SoftwareCluster::CpSoftwareClusterServiceResource

WdgMResourceRef: EcucForeignReferenceDef destinationType = CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

SoftwareCluster:: CpSoftwareClusterResource + globalResourceId: PositiveInteger [0..1] + isMandatory: Boolean [0..1]

Identifiable

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPartition)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

WdgMSocketEcucPartitionRef: EcucReferenceDef

**Figure 10.17: Configuration Container [WdgMBaseSocket](#page-145-0) (for Clustered Software Archi-**

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-16-5) General Specification

147 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

+destination +reference

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

**tionRef**

d

c

*Status:* DRAFT

**Parameter Name** WdgMSocketEcucPartitionRef

**Description** Reference to the EcucPartition.

**Type** Reference to EcucPartition

<span id="page-146-1"></span>**Tags:** atp.Status=draft

**Parent Container** [WdgMBaseSocket](#page-145-0)

**Multiplicity** 0..\*

**Scope / Dependency** scope: ECU

WdgMBaseSocket: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-146-0"></span>**10.3 Published Information**

of Basic Software Modules].

+subContainer

**tecture)**

WdgMGeneral: EcucParamConfContainerDef

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-147-0"></span>**A Example Implementation of Alive Supervision**

With this approach, it must be possible to deal with two different scenarios:

To cope with these two scenarios, it is necessary to count both AI and SC.

[\[ECUC\\_WdgM\\_00313\]](#page-126-3) to define tolerances on the timing constraints.

(n (AI) - n (SC) + f([EAI](#page-14-3), [SRC](#page-14-7)) <= [WdgMMinMargin](#page-126-0) ) and

(n (AI) - n (SC) + f([EAI](#page-14-3), [SRC](#page-14-7)) >= - [WdgMMinMargin](#page-126-0) ),

For the Alive Supervision, an algorithm to detect mismatching timing constraints of the [Checkpoints](#page-14-0) is provided in order to clearly define the parameters needed for the

Doing this with incremental Alive Counters for the [Checkpoints](#page-14-0) brings up a representation of aliveness by a counted number of alive indications in relationship with the

A) The alive indications of a [Checkpoint](#page-14-0) are expected to occur at least one time within one supervision cycle. The number of alive indications (AI) within one supervision cycle

B) The alive indication of a [Checkpoint](#page-14-0) is expected to occur less often than the supervision cycle. The number of supervision cycles (SC) between two alive indications

We also need the parameter [WdgMExpectedAliveIndications](#page-125-2) [\[ECUC\\_WdgM\\_00311\]](#page-125-3) ([EAI](#page-14-3)) which represents the expected amount of alive indications of the [Checkpoint](#page-14-0) within the referenced amount of supervision cycles also called [Supervision Reference Cycle](#page-15-4) [\[ECUC\\_WdgM\\_00310\]](#page-126-5) ([SRC](#page-14-7)). The value of this parameter should have been determined during the design phase and defined

To avoid the detection of too many supervision errors for the [Checkpoints](#page-14-0), there are parameters [WdgMMinMargin](#page-126-0) [\[ECUC\\_WdgM\\_00312\]](#page-126-1) and [WdgMMinMargin](#page-126-0)

[WdgMMinMargin](#page-126-0) represents the allowed number of missing executions of the [Check-](#page-14-0)

[WdgMMaxMargin](#page-126-2) represents the allowed number of additional executions of the

Note that f([EAI](#page-14-3), [SRC](#page-14-7)) has a constant value and can be preliminary computed if [EAI](#page-14-3)

148 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

**Algorithm**

Alive Supervision period.

(SC) shall be counted.

(AI) has to be counted.

by configuration.

[point](#page-14-0).

[Checkpoint](#page-14-0).

Therefore, the algorithm becomes:

where the function f is defined as

f([EAI](#page-14-3), [SRC](#page-14-7)) = [SRC](#page-14-7) - [EAI](#page-14-3) .

and [SRC](#page-14-7) are constant.

Alive Supervision.

The alive indications (AI) of a [Checkpoint](#page-14-0) are expected to occur at least one time

Example: 2 alive indications are expected in one supervision cycle which represents

When SC occurs, the number of supervision cycles is incremented (n (SC) = 1) and the regularly checkup is performed during each supervision cycle ([Supervision Ref-](#page-15-4)

After performing the check, the current numbers of alive indications and supervision

For our examples, Max and Min margins are set to 0 for more simplicity, so the algo-

This brings the compare algorithm to a negative result if not enough alive indications occurred before the supervision cycle. If the number of alive indications fits exactly to the expected number, the result is 0. If more alive indications have occurred, the

The result of the algorithm represents exactly the number of "extra" alive indications

149 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

the [Supervision Reference Cycle](#page-15-4) then the value of f([EAI](#page-14-3), [SRC](#page-14-7)) is:

[erence Cycle](#page-15-4) = 1 supervision cycle) with the algorithm.

<span id="page-148-0"></span>**A.1 Scenario A**

f([EAI](#page-14-3), [SRC](#page-14-7)) = 1 - 2 = -1

cycles are reset.

rithm used is

within one supervision cycle.

n (AI) - n (SC) + f([EAI](#page-14-3), [SRC](#page-14-7)) = 0.

within the last supervision cycle.

number is bigger than 0.

**Figure A.1: Alive-supervision algorithm – Scenario A**

The supervision cycle is expected more often than the alive indication. In this case, we have to count the supervision cycles, which have occurred, until the Alive Counter is incremented again. The check of aliveness should be performed during each [Super-](#page-15-4)

The alive indication must occur at least within a predefined number of supervision

Example: one alive indication is expected within 2 supervision cycles ([Supervision](#page-15-4)

The Alive Counter has to be incremented by 1 with every alive indication. Aliveness should be evaluated in the supervision cycle corresponding to the [Supervi](#page-15-4)[sion Reference Cycle](#page-15-4). The compare-conditions of the algorithm remain in the

150 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

[vision Reference Cycle](#page-15-4) and the same algorithm should be used:

cycles which represent the [Supervision Reference Cycle](#page-15-4).

<span id="page-149-0"></span>**A.2 Scenario B**

n (AI) - n (SC) + f([EAI](#page-14-3), [SRC](#page-14-7)) = 0

f([EAI](#page-14-3), [SRC](#page-14-7)) = 2 - 1 = +1

[Reference Cycle](#page-15-4) = 2 supervision cycles):

same manner, but the detected incrementation of the Alive Counter should also invoke a reset of the Alive Counter and Supervision Counter after this compare-operation.

**Figure A.2: Alive-supervision algorithm – Scenario B**

151 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-151-0"></span>**B Not applicable requirements**

SRS\_BSW\_00493 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00004, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_-

152 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager

00168, SRS\_BSW\_00170, SRS\_BSW\_00344, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_- 00384, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_- 00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_- 00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00407, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_- 00451, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00488, SRS\_BSW\_- 00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492,

**[SWS\_WdgM\_NA\_00345]**

<span id="page-152-0"></span>**C Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R24-11**

**Number Heading**

none

none

none

none

none

<span id="page-152-2"></span>**C.1.1 Added Specification Items in R24-11**

[\[SWS\\_WdgM\\_91005\]](#page-34-1) Global Supervision Status [\[SWS\\_WdgM\\_91006\]](#page-30-0) Local Supervision Status

<span id="page-152-3"></span>**C.1.2 Changed Specification Items in R24-11**

<span id="page-152-4"></span>**C.1.3 Deleted Specification Items in R24-11**

<span id="page-152-5"></span>**C.1.4 Added Constraints in R24-11**

<span id="page-152-6"></span>**C.1.5 Changed Constraints in R24-11**

<span id="page-152-7"></span>**C.1.6 Deleted Constraints in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-152-1"></span>**C.1 Traceable item history of this document according to AU-**

**Table C.1: Added Specification Items in R24-11**

153 of 153 Document ID 80: AUTOSAR\_CP\_SWS\_WatchdogManager