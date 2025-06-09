• Corrected broken chapter structure • EcuM\_UserType handling improved • Minor content changes, clarifications (multi-core, configuration, values)

• Changed Document Status from

• Reworked BswM interface through

• Adapt API Can\_CheckWakeup • Removed ConfigPtr parameter

• Removed unused DIO driver

on service partition only

• EcuM AUTOSAR service configure

• Partial Network Cluster Support • Initialization BSW scheduler slipt • Added a driver initialization list • Removed EcuM\_StateType

• No content changes

Final to published

references

EcuM\_GoDownHaltPoll • Removed EcuM fixed version

• Removed Default error

<span id="page-0-0"></span>**Document Title** Specification of ECU State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Document Identification No** 78

Manager

**Document Change History**

• Reworked slave core poll sequence

• Reviewed multicore shutdown

synchronization

• Editorial changes

• Type conflicts solved • Editorial changes

• EcuM errors reworked

Interfaces resolved • Type conflicts solved • Editorial changes

interfaces

• Added API table for service

• Fixed traceability topics

• Editorial changes

2 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

• Reclassified error types

• Added switch configuration • Defined initialization order for InitListZero/InitListOne

• Definition of the name pattern of c-init-data struct corrected

• Inconsistencies between APIs and

• General clean-up of requirements (reviewed different interfaces,

operations, descriptions and figures).

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Specified reset mode to use in case of pending wakeup events during

• Extended specification of parameter

EcuM\_GetMostRecentShutdown" • Improved configuration description

asynchronous Trcv handling for

• Adaption of EcuM Flex to support BSW modules distributed over

• Enhancement of configuration to

• Fixed interoperability problems between EcuM and BswM

• Terminology of ECU State Manager Flexible more consistently described • Modification of sleep sequences to minimize misses of wakeup

• Updated pseudo code for AUTOSAR

• Update startup procedure for multi

accommodate mode-dependent

• Removed state machine to

• Added Multi-Core support • Added Alarm Clock feature

initialize BSW modules by the EcuM

• Reclassified which Production Errors are Extended Production Errors • Added possible error to operations of Client/Server-Interfaces, where no

• Added callout for Reset Loop

• Added new APIs to enable

shutdown

Detection

"time" of function "

CAN/FR Wakeup

multiple partitions

errors where defined

Flex

interrupts

Services

core systems

scheduling

Administration • Legal disclaimer revised

3 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

• Revised disclaimer

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Administration

Administration

Administration

Administration

• Fixed Wakeup mechanisms • Included optional triggering of

Shutdown, and Sleep

model

Model

extended

concept.

management.

ports.

Administration • Initial Release

4 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Watchdog Manager during Startup,

• Extended startup sequence to have more flexibility and to directly initialize all other BSW modules • Generated APIs from BSW UML

• Generated configuration from Meta

• Document meta information

• Modified configuration for compliance with variant

• Added new API services. • Legal disclaimer revised • Release Notes added • " Advice for users" revised • " Revision Information" added

• Small layout adaptations made

• Corrected startup flow and wakeup

• Added specification for AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-12-0) 13

[2 Definitions and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-16-0) 17

[4 Constraints and Assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-18-0) 19

[6 Requirements Tracing](#page-22-0) 23

[7 Functional Specification](#page-27-0) 28

6 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[7.1 Phases of the ECU Manager Module](#page-27-1) . . . . . . . . . . . . . . . . . . . 28 [7.1.1 STARTUP Phase](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.2 UP Phase](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.3 SHUTDOWN Phase](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.4 SLEEP Phase](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.5 OFF Phase](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.2 Structural Description of the ECU Manager](#page-32-0) . . . . . . . . . . . . . . . 33 [7.2.1 Standardized AUTOSAR Software Modules](#page-33-0) . . . . . . . . . . 34 [7.2.2 Software Components](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34 [7.3 STARTUP Phase](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.1 Activities before EcuM\\_Init](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.3.2 Activities in StartPreOS Sequence](#page-34-1) . . . . . . . . . . . . . . . 35 [7.3.3 Activities in the StartPostOS Sequence](#page-37-0) . . . . . . . . . . . . 38

[5.1 SPAL Modules](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.1 MCU Driver](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.2 Driver Dependencies and Initialization Order](#page-18-3) . . . . . . . . . 19 [5.2 Peripherals with Wakeup Capability](#page-18-4) . . . . . . . . . . . . . . . . . . . . 19 [5.3 Operating System](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.4 BSW Scheduler](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 BSW Mode Manager](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 Software Components](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7 File Structure](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7.1 Code file structure](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7.2 Header file structure](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22

[1.1 Backwards Compatibility to Previous ECU Manager Module Versions](#page-13-0) . 14

[2.1 Definitions](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.2 Abbreviations](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Hardware Requirements](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3 Applicability to car domains](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

[7.3.4 Checking Configuration Consistency](#page-38-0) . . . . . . . . . . . . . . 39 [7.3.4.1 The Necessity for Checking Configuration Consis-](#page-38-1)

[7.9 MultiCore](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.9.1 Master Core](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.9.2 Slave Core](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.9.3 Master Core - Slave Core Signalling](#page-69-2) . . . . . . . . . . . . . . 70 [7.9.3.1 BSW Level](#page-69-3) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.9.3.2 Example for Shutdown Synchronization](#page-70-0) . . . . . . . 71 [7.9.4 UP Phase](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.9.5 STARTUP Phase](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.9.5.1 Master Core STARTUP](#page-73-0) . . . . . . . . . . . . . . . . 74 [7.9.5.2 Slave Core STARTUP](#page-75-0) . . . . . . . . . . . . . . . . . 76 [7.9.6 SHUTDOWN Phase](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78

7 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[7.3.4.2 Example Hash Computation Algorithm](#page-40-0) . . . . . . . . 41 [7.3.5 Driver Initialization](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.3.6 BSW Initialization](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.4 SHUTDOWN Phase](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.4.1 Activities in the OffPreOS Sequence](#page-43-0) . . . . . . . . . . . . . . 44 [7.4.2 Activities in the OffPostOS Sequence](#page-44-0) . . . . . . . . . . . . . 45 [7.5 SLEEP Phase](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.1 Activities in the GoSleep Sequence](#page-48-0) . . . . . . . . . . . . . . 49 [7.5.2 Activities in the Halt Sequence](#page-48-1) . . . . . . . . . . . . . . . . . 49 [7.5.3 Activities in the Poll Sequence](#page-51-0) . . . . . . . . . . . . . . . . . 52 [7.5.4 Leaving Halt or Poll](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.5.5 Activities in the WakeupRestart Sequence](#page-53-1) . . . . . . . . . . 54 [7.6 UP Phase](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.6.1 Alarm Clock Handling](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [7.6.2 Wakeup Source State Handling](#page-55-2) . . . . . . . . . . . . . . . . 56 [7.6.3 Internal Representation of Wakeup States](#page-57-0) . . . . . . . . . . 58 [7.6.4 Activities in the WakeupValidation Sequence](#page-58-0) . . . . . . . . . 59 [7.6.4.1 Wakeup of Communication Channels](#page-60-0) . . . . . . . . . 61 [7.6.4.2 Interaction of Wakeup Sources and the ECU Manager](#page-61-0) 62 [7.6.4.3 Wakeup Validation Timeout](#page-61-1) . . . . . . . . . . . . . . 62 [7.6.4.4 Requirements for Drivers with Wakeup Sources](#page-62-0) . . . 63 [7.6.5 Requirements for Wakeup Validation](#page-62-1) . . . . . . . . . . . . . . 63 [7.6.6 Wakeup Sources and Reset Reason](#page-62-2) . . . . . . . . . . . . . . 63 [7.6.7 Wakeup Sources with Integrated Power Control](#page-63-0) . . . . . . . 64 [7.7 Shutdown Targets](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.7.1 Sleep](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.7.2 Reset](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.8 Alarm Clock](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.8.1 Alarm Clocks and Users](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [7.8.2 EcuM Clock Time](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.8.2.1 EcuM Clock Time in the UP Phase](#page-67-1) . . . . . . . . . . 68 [7.8.2.2 EcuM Clock Time in the Sleep Phase](#page-67-2) . . . . . . . . 68

[tency in the ECU Manager](#page-38-1) . . . . . . . . . . . . . . . 39

[7.9.6.1 Master Core SHUTDOWN](#page-79-0) . . . . . . . . . . . . . . . 80 [7.9.6.2 Slave Core SHUTDOWN](#page-81-0) . . . . . . . . . . . . . . . . 82 [7.9.7 SLEEP Phase](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [7.9.7.1 Master Core SLEEP](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [7.9.7.2 Slave Core SLEEP](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [7.9.8 Runnables and Entry points](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [7.9.8.1 Internal behavior](#page-90-1) . . . . . . . . . . . . . . . . . . . . 91

[7.10 EcuM Mode Handling](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.11 Advanced Topics](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [7.11.1 Relation to Bootloader](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . 95 [7.11.2 Relation to Complex Drivers](#page-95-0) . . . . . . . . . . . . . . . . . . 96 [7.11.3 Handling Errors during Startup and Shutdown](#page-95-1) . . . . . . . . 96 [7.12 ErrorHook](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.13 Error classification](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [7.13.1 Development Errors](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . 97 [7.13.2 Runtime Errors](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [7.13.3 Transient Faults](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . 98 [7.13.4 Production Errors](#page-97-2) . . . . . . . . . . . . . . . . . . . . . . . . 98 [7.13.5 Extended Production Errors](#page-97-3) . . . . . . . . . . . . . . . . . . . 98

[8 API specification](#page-98-0) 99

8 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[8.1 Imported Types](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.2 Type definitions](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.2.1 EcuM\\_ConfigType](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.2.2 EcuM\\_RunStatusType](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101 [8.2.3 EcuM\\_WakeupSourceType](#page-100-1) . . . . . . . . . . . . . . . . . . . 101 [8.2.4 EcuM\\_WakeupStatusType](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [8.2.5 EcuM\\_ResetType](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.2.6 EcuM\\_StateType](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.3 Function Definitions](#page-102-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.3.1 General](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [8.3.1.1 EcuM\\_GetVersionInfo](#page-103-1) . . . . . . . . . . . . . . . . . 104 [8.3.2 Initialization and Shutdown Sequences](#page-103-2) . . . . . . . . . . . . 104 [8.3.2.1 EcuM\\_GoDownHaltPoll](#page-103-3) . . . . . . . . . . . . . . . . 104 [8.3.2.2 EcuM\\_Init](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [8.3.2.3 EcuM\\_StartupTwo](#page-104-1) . . . . . . . . . . . . . . . . . . . 105 [8.3.2.4 EcuM\\_Shutdown](#page-105-0) . . . . . . . . . . . . . . . . . . . . 106 [8.3.3 State Management](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . 107 [8.3.3.1 EcuM\\_ SetState](#page-106-1) . . . . . . . . . . . . . . . . . . . . 107 [8.3.3.2 EcuM\\_RequestRUN](#page-106-2) . . . . . . . . . . . . . . . . . . 107 [8.3.3.3 EcuM\\_ReleaseRUN](#page-107-0) . . . . . . . . . . . . . . . . . . 108 [8.3.3.4 EcuM\\_RequestPOST\\_RUN](#page-108-0) . . . . . . . . . . . . . . 109 [8.3.3.5 EcuM\\_ReleasePOST\\_RUN](#page-108-1) . . . . . . . . . . . . . . 109 [8.3.4 Shutdown Management](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [8.3.4.1 EcuM\\_SelectShutdownTarget](#page-109-1) . . . . . . . . . . . . . 110 [8.3.4.2 EcuM\\_GetShutdownTarget](#page-110-0) . . . . . . . . . . . . . . 111

[8.3.4.3 EcuM\\_GetLastShutdownTarget](#page-111-0) . . . . . . . . . . . . 112 [8.3.4.4 EcuM\\_SelectShutdownCause](#page-112-0) . . . . . . . . . . . . . 113 [8.3.4.5 EcuM\\_GetShutdownCause](#page-112-1) . . . . . . . . . . . . . . 113 [8.3.5 Wakeup Handling](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.5.1 EcuM\\_GetPendingWakeupEvents](#page-113-1) . . . . . . . . . . 114 [8.3.5.2 EcuM\\_ClearWakeupEvent](#page-114-0) . . . . . . . . . . . . . . . 115 [8.3.5.3 EcuM\\_GetValidatedWakeupEvents](#page-115-0) . . . . . . . . . . 116 [8.3.5.4 EcuM\\_GetExpiredWakeupEvents](#page-115-1) . . . . . . . . . . . 116 [8.3.6 Alarm Clock](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.6.1 EcuM\\_SetRelWakeupAlarm](#page-116-1) . . . . . . . . . . . . . . 117 [8.3.6.2 EcuM\\_SetAbsWakeupAlarm](#page-117-0) . . . . . . . . . . . . . . 118 [8.3.6.3 EcuM\\_AbortWakeupAlarm](#page-117-1) . . . . . . . . . . . . . . . 118 [8.3.6.4 EcuM\\_GetCurrentTime](#page-118-0) . . . . . . . . . . . . . . . . 119 [8.3.6.5 EcuM\\_GetWakeupTime](#page-118-1) . . . . . . . . . . . . . . . . 119 [8.3.6.6 EcuM\\_SetClock](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120 [8.3.7 Miscellaneous](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.3.7.1 EcuM\\_SelectBootTarget](#page-120-1) . . . . . . . . . . . . . . . . 121 [8.3.7.2 EcuM\\_GetBootTarget](#page-120-2) . . . . . . . . . . . . . . . . . 121

[8.4 Callback Definitions](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.4.1 Callbacks from Wakeup Sources](#page-121-1) . . . . . . . . . . . . . . . . 122 [8.4.1.1 EcuM\\_CheckWakeup](#page-121-2) . . . . . . . . . . . . . . . . . 122 [8.4.1.2 EcuM\\_SetWakeupEvent](#page-121-3) . . . . . . . . . . . . . . . . 122 [8.4.1.3 EcuM\\_ValidateWakeupEvent](#page-122-0) . . . . . . . . . . . . . 123

[8.5 Callout Definitions](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.5.1 Generic Callouts](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.5.1.1 EcuM\\_ErrorHook](#page-123-2) . . . . . . . . . . . . . . . . . . . . 124 [8.5.2 Callouts from the STARTUP Phase](#page-124-0) . . . . . . . . . . . . . . 125 [8.5.2.1 EcuM\\_AL\\_SetProgrammableInterrupts](#page-124-1) . . . . . . . . 125 [8.5.2.2 EcuM\\_AL\\_DriverInitZero](#page-125-0) . . . . . . . . . . . . . . . . 126 [8.5.2.3 EcuM\\_DeterminePbConfiguration](#page-125-1) . . . . . . . . . . . 126 [8.5.2.4 EcuM\\_AL\\_DriverInitOne](#page-126-0) . . . . . . . . . . . . . . . . 127 [8.5.2.5 EcuM\\_LoopDetection](#page-127-0) . . . . . . . . . . . . . . . . . 128 [8.5.3 Callouts from the SHUTDOWN Phase](#page-127-1) . . . . . . . . . . . . . 128 [8.5.3.1 EcuM\\_OnGoOffOne](#page-127-2) . . . . . . . . . . . . . . . . . . 128 [8.5.3.2 EcuM\\_OnGoOffTwo](#page-128-0) . . . . . . . . . . . . . . . . . . 129 [8.5.3.3 EcuM\\_AL\\_SwitchOff](#page-128-1) . . . . . . . . . . . . . . . . . . 129 [8.5.3.4 EcuM\\_AL\\_Reset](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [8.5.4 Callouts from the SLEEP Phase](#page-130-0) . . . . . . . . . . . . . . . . 131 [8.5.4.1 EcuM\\_EnableWakeupSources](#page-130-1) . . . . . . . . . . . . 131 [8.5.4.2 EcuM\\_GenerateRamHash](#page-130-2) . . . . . . . . . . . . . . . 131 [8.5.4.3 EcuM\\_SleepActivity](#page-131-0) . . . . . . . . . . . . . . . . . . 132 [8.5.4.4 EcuM\\_StartCheckWakeup](#page-132-0) . . . . . . . . . . . . . . . 133 [8.5.4.5 EcuM\\_CheckWakeup](#page-132-1) . . . . . . . . . . . . . . . . . 133 [8.5.4.6 EcuM\\_EndCheckWakeup](#page-133-0) . . . . . . . . . . . . . . . 134 [8.5.4.7 EcuM\\_CheckRamHash](#page-134-0) . . . . . . . . . . . . . . . . 135 [8.5.4.8 EcuM\\_DisableWakeupSources](#page-134-1) . . . . . . . . . . . . 135

9 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[8.5.4.9 EcuM\\_AL\\_DriverRestart](#page-135-0) . . . . . . . . . . . . . . . . 136 [8.5.5 Callouts from the UP Phase](#page-136-0) . . . . . . . . . . . . . . . . . . 137 [8.5.5.1 EcuM\\_StartWakeupSources](#page-136-1) . . . . . . . . . . . . . . 137 [8.5.5.2 EcuM\\_CheckValidation](#page-136-2) . . . . . . . . . . . . . . . . . 137 [8.5.5.3 EcuM\\_StopWakeupSources](#page-137-0) . . . . . . . . . . . . . . 138

[8.6 Scheduled Functions](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.6.1 EcuM\\_MainFunction](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.7 Expected Interfaces](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [8.7.1 Optional Interfaces](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . 140 [8.7.2 Configurable interfaces](#page-140-0) . . . . . . . . . . . . . . . . . . . . . 141 [8.7.2.1 Callbacks from the STARTUP phase](#page-140-1) . . . . . . . . . 141

[8.8 Specification of the Port Interfaces](#page-141-0) . . . . . . . . . . . . . . . . . . . . 142 [8.8.1 Ports and Port Interface for EcuM\\_ShutdownTarget Interface](#page-141-1) 142 [8.8.1.1 General Approach](#page-141-2) . . . . . . . . . . . . . . . . . . . 142 [8.8.1.2 Service Interfaces](#page-141-3) . . . . . . . . . . . . . . . . . . . 142 [8.8.2 Port Interface for EcuM\\_BootTarget Interface](#page-144-0) . . . . . . . . . 145 [8.8.2.1 General Approach](#page-144-1) . . . . . . . . . . . . . . . . . . . 145 [8.8.2.2 Service Interfaces](#page-144-2) . . . . . . . . . . . . . . . . . . . 145 [8.8.3 Port Interface for EcuM\\_AlarmClock Interface](#page-145-0) . . . . . . . . 146 [8.8.3.1 General Approach](#page-145-1) . . . . . . . . . . . . . . . . . . . 146 [8.8.3.2 Service Interfaces](#page-145-2) . . . . . . . . . . . . . . . . . . . 146 [8.8.4 Port Interface for EcuM\\_Time Interface](#page-146-0) . . . . . . . . . . . . 147 [8.8.4.1 General Approach](#page-146-1) . . . . . . . . . . . . . . . . . . . 147 [8.8.4.2 Data Types](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . . 147 [8.8.4.3 Service Interfaces](#page-146-3) . . . . . . . . . . . . . . . . . . . 147 [8.8.5 Port Interface for EcuM\\_StateRequest Interface](#page-147-0) . . . . . . . 148 [8.8.5.1 General Approach](#page-148-0) . . . . . . . . . . . . . . . . . . . 149 [8.8.5.2 Data Types](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . 149 [8.8.5.3 Service Interfaces](#page-148-2) . . . . . . . . . . . . . . . . . . . 149 [8.8.6 Port Interface for EcuM\\_CurrentMode Interface](#page-149-0) . . . . . . . . 150 [8.8.6.1 General Approach](#page-149-1) . . . . . . . . . . . . . . . . . . . 150 [8.8.6.2 Data Types](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . 151 [8.8.6.3 Service Interfaces](#page-150-1) . . . . . . . . . . . . . . . . . . . 151 [8.8.7 Definition of the ECU Manager Service](#page-150-2) . . . . . . . . . . . . 151 [8.9 API Parameter Checking](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 156

[9 Sequence Charts](#page-156-0) 157

[10 Configuration specification](#page-175-0) 176

10 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[10.1 Common Containers and configuration parameters](#page-175-1) . . . . . . . . . . . 176

[9.1 State Sequences](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.2 Wakeup Sequences](#page-156-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.2.1 GPT Wakeup Sequences](#page-156-3) . . . . . . . . . . . . . . . . . . . . 157 [9.2.2 ICU Wakeup Sequences](#page-159-0) . . . . . . . . . . . . . . . . . . . . 160 [9.2.3 CAN Wakeup Sequences](#page-161-0) . . . . . . . . . . . . . . . . . . . . 162 [9.2.4 LIN Wakeup Sequences](#page-168-0) . . . . . . . . . . . . . . . . . . . . . 169 [9.2.5 FlexRay Wakeup Sequences](#page-172-0) . . . . . . . . . . . . . . . . . . 173

[10.1.1 EcuM](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [10.1.2 EcuMGeneral](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [10.1.3 EcuMConfiguration](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . 180 [10.1.4 EcuMCommonConfiguration](#page-180-0) . . . . . . . . . . . . . . . . . . 181 [10.1.5 EcuMDefaultShutdownTarget](#page-182-0) . . . . . . . . . . . . . . . . . . 183 [10.1.6 EcuMDriverInitListOne](#page-184-0) . . . . . . . . . . . . . . . . . . . . . 185 [10.1.7 EcuMDriverInitListZero](#page-185-0) . . . . . . . . . . . . . . . . . . . . . 186 [10.1.8 EcuMDriverRestartList](#page-185-1) . . . . . . . . . . . . . . . . . . . . . 186 [10.1.9 EcuMDriverInitItem](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . 187 [10.1.10 EcuMSleepMode](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . 190 [10.1.11 EcuMWakeupSource](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . 192 [10.2 EcuM-Flex Containers and configuration parameters](#page-195-0) . . . . . . . . . . 196 [10.2.1 EcuMFlexGeneral](#page-195-1) . . . . . . . . . . . . . . . . . . . . . . . . 196 [10.2.2 EcuMFlexConfiguration](#page-199-0) . . . . . . . . . . . . . . . . . . . . . 200 [10.2.3 EcuMAlarmClock](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.2.4 EcuMDriverInitListBswM](#page-203-0) . . . . . . . . . . . . . . . . . . . . 204 [10.2.5 EcuMGoDownAllowedUsers](#page-205-0) . . . . . . . . . . . . . . . . . . 206 [10.2.6 EcuMResetMode](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . 206 [10.2.7 EcuMSetClockAllowedUsers](#page-206-0) . . . . . . . . . . . . . . . . . . 207 [10.3 Published Information](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 209

[A Not applicable requirements](#page-209-0) 210

11 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

• The ECU Manager module interfaces must be specified as reentrant in the Multi-

12 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Known Limitations**

Core context.

<span id="page-12-0"></span>**1 Introduction and Functional Overview**

basic software driver modules.

nated on all cores of the ECU.

mode-switching facilities.

• Early STARTUP phases,

• Late SHUTDOWN phases,

the necessary actions to do so.

by the following modules:

wakeup events from 'erratic' ones.

• manages all wakeup events on the ECU

module:

Furthermore:

The ECU Manager module (as specified in this document) is a basic software module (see [\[1\]](#page-16-3)) that manages common aspects of ECU states. Specifically, the ECU Manager

• Initializes and de-initializes the OS, the SchM and the BswM as well as some

The ECU Manager module provides the wakeup validation protocol to distinguish 'real'

• Partial or fast startup where he ECU starts up with limited capabilities and later,

• Interleaved startup where the ECU starts minimally and then starts the RTE to execute functionality in SW-Cs as soon as possible. It then continues to start further BSW and SW-Cs, thus interleaving BSW and application functionality..

• Multiple operational states where the ECU has more than one RUN state. This, among other things, refines the notion of a spectrum of SLEEP states to RUN states. There can now be a continuum of operational states spanning from the

• Multi-Core ECUs: STARTUP, SHUTDOWN, SLEEP and WAKEUP are coordi-

• RTE and BSW Scheduler module [\[2\]](#page-16-4) are now amalgamated into one module: This module supports freely configurable BSW and application modes and their

• BSW Mode Manager module [\[3\]](#page-16-5): This module implements configurable rules and action lists to evaluate the conditions for switching ECU modes and to implement

Thus with Flexible ECU Management, most ECU states are no longer implemented in the ECU Manager module itself. In general, the ECU Manager module takes over

13 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

control when the generic mode management facilities are unavailable in:

• SLEEP phases where the facilities are locked out by the scheduler.

Flexible ECU management employs the generic mode management facilities provided

classic RUN (fully operational) to the deepest SLEEP (processor halted).

• configures the ECU for SLEEP and SHUTDOWN when requested.

as determined by the application, continues startup step by step.

During the UP Phase of the ECU Manager module the BSW Mode Manager is responsible for further actions. Whereas, the ECU Manager module arbitrates RUN and POST\_RUN Requests from SW-Cs and notifies BswM about the status of the modes.

<span id="page-13-0"></span>**1.1 Backwards Compatibility to Previous ECU Manager Module**

Flexible ECU management is backward compatible to previous ECU Manager versions

For more information about a configuration in respect to compatibility see the "Guide

14 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Versions**

if it is configured accordingly.

to Mode Management" [\[4\]](#page-16-6).

'Callouts' are function stubs that the system designer can replace with code, usually at configuration time, to add functionality to the ECU Manager module. Callouts are separated into two classes. One class provides mandatory ECU Manager module functionality and serves as a hardware abstraction layer. The other class

A Mode is a certain set of states of the various state machines (not only of the ECU Manager) that are running in the vehicle and are relevant to a particular entity, an application or the whole

A logical or temporal assembly of ECU Manager's actions and events, e.g. STARTUP, UP, SHUTDOWN, SLEEP, ... Phases can consist of Sub-Phases which are often called Sequences if they above all exist to group sequences of executed actions into logical units. Phases in this context are not the phases of the

The ECU must be shut down before it is put to sleep, before it is powered off or before it is reset. SLEEP, OFF, and RESET are therefore valid shutdown targets. By selecting a shutdown target, an application can communicate its wishes for the ECU behavior

States are internal to their respective BSW component and thus not visible to the application. So they are only used by the BSW's internal state machine. The States inside the ECU Manager build

A physical event which causes a wakeup. A CAN message or a toggling IO line can be wakeup events. Similarly, the internal SW representation, e.g. an interrupt, may also be called a wakeup

The peripheral or ECU component which deals with wakeup

after the next shutdown to the ECU Manager module.

the phases and therefore handle the modes.

<span id="page-14-0"></span>**2 Definitions and Abbreviations**

the acronyms of related modules.

**Term Description**

Callback Refer to the Glossary [\[5\]](#page-16-7)

Integration Code Refer to the Glossary [\[5\]](#page-16-7)

vehicle

event.

<span id="page-14-1"></span>**2.1 Definitions**

Callout

Mode

Phase

State

Shutdown Target

Wakeup Event

Wakeup Source

<span id="page-14-2"></span>**2.2 Abbreviations**

This chapter defines terms that are of special significance to the ECU Manager and

provides optional functionality.

Passive Wakeup A wakeup caused from an attached bus rather than an internal event like a timer or sensor activity.

AUTOSAR Methodology.

Wakeup Reason The wakeup reason is the wakeup event that is the actual cause

15 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

events is called a wakeup source.

of the last wakeup.

**Abbreviation Description**

BswM Basic Software Mode Manager Dem Diagnostic Event Manager Det Default Error Tracer EcuM ECU Manager

NVRAM Non-volatile random access memory

16 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Gpt General Purpose Timer Icu Input Capture Unit ISR Interrupt Service Routine Mcu Microcontroller Unit

Os Operating System Rte Runtime Environment VFB Virtual Function Bus

<span id="page-16-0"></span>**3 Related documentation**

<span id="page-16-3"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-16-4"></span>[2] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-16-6"></span>[4] Guide to Mode Management

AUTOSAR\_TR\_Glossary

<span id="page-16-9"></span>[7] Virtual Functional Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_SWS\_MCUDriver

<span id="page-16-12"></span>[10] Specification of MCU Driver

<span id="page-16-2"></span>**3.2 Related specification**

<span id="page-16-11"></span>[9] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

<span id="page-16-13"></span>[11] Specification of CAN Transceiver Driver

AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR provides a General Specification on Basic Software modules (see [\[6\]](#page-16-8)), which is also valid for ECU State Manager. Thus, the specification [\[6\]](#page-16-8) shall be con-

17 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

sidered as additional and required specification for ECU State Manager.

<span id="page-16-7"></span>[5] Glossary

<span id="page-16-5"></span>[3] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-16-8"></span>[6] General Specification of Basic Software Modules

<span id="page-16-10"></span>[8] General Requirements on Basic Software Modules

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-0"></span>**4 Constraints and Assumptions**

ECUs cannot always be switched off (i.e. zero power consumption).

to issue a reset instead. Other default behaviors are permissible, however.

*Rationale*: The shutdown target OFF can only be reached using ECU special hardware (e.g. a power hold circuit). If this hardware is not available, this specification proposes

In this section, the term "EcuM RAM" refers to a block of RAM reserved for use by the

The EcuM RAM shall keep contents of vital data while the ECU clock is switched off.

*Rationale*: This requirement is needed to implement sleep states as required in section

The no-init area of the EcuM RAM (see EcuM2869) shall only be initialized on a power

The system designer is responsible for establishing an initialization strategy for the no

18 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

The EcuM RAM shall provide a no-init area that keeps contents over a reset cycle.

<span id="page-17-1"></span>**4.1 Limitations**

ECU Manager module.

[7.5](#page-46-0) SLEEP Phase.

on event (clamp 30).

init area of the ECU RAM.

<span id="page-17-3"></span>**4.3 Applicability to car domains**

The ECU Manager module is applicable to all car domains.

<span id="page-17-2"></span>**4.2 Hardware Requirements**

<span id="page-18-0"></span>**5 Dependencies to other modules**

the ECU Manager module.

<span id="page-18-1"></span>**5.1 SPAL Modules**

<span id="page-18-2"></span>**5.1.1 MCU Driver**

initialized.

follows:

in the shared part of the memory space.

[7.3.2](#page-34-1) Activities in StartPreOS Sequence for details.

<span id="page-18-3"></span>**5.1.2 Driver Dependencies and Initialization Order**

[RestartList](#page-185-3) and in [EcuMDriverInitListBswM](#page-204-0).

<span id="page-18-4"></span>**5.2 Peripherals with Wakeup Capability**

Wakeup sources must be handled and encapsulated by drivers.

The following sections outline the important relationships to other modules. They also contain some requirements that these modules must fulfill to collaborate correctly with

If data pointers are passed to a BSW module, the address needs to point to a location

The MCU Driver is the first basic software module initialized by the ECU Manager module. When MCU\_Init returns (see [\[SWS\\_EcuM\\_02858\]](#page-138-2)), the MCU module and the MCU Driver module are not necessarily fully initialized, however. Additional MCU module specific steps may be needed to complete the initialization. The ECU Manager module provides two callout where this additional code can be placed. Refer to section

BSW drivers may depend on each other. A typical example is the watchdog driver, which needs the SPI driver to access an external watchdog. This means on the one hand, that drivers may be stacked (not relevant to the ECU Manager module) and on the other hand that the called module must be initialized before the calling module is

The system designer is responsible for defining the initialization order at configuration time in [EcuMDriverInitListZero](#page-185-2), [EcuMDriverInitListOne](#page-184-1), [EcuMDriver-](#page-185-3)

These drivers must follow the protocols and requirements presented in this document to ensure a seamless integration into the AUTOSAR BSW. Basically, the protocol is as

The driver must invoke EcuM\_SetWakeupEvent (see [\[SWS\\_EcuM\\_02826\]](#page-121-4)) to notify the ECU Manager module that a pending wakeup event has been detected. The driver must not only invoke EcuM\_SetWakeupEvent while the ECU is waiting for a wakeup

19 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

then either

event during a sleep phase but also during the driver initialization phase and during

The driver must provide an explicit function to put the wakeup source to sleep. This function shall put the wakeup source into an energy saving and inert operation mode

must either provide a validation callout for the wakeup event or call the ECU Manager module's validation function. If validation is not necessary, then this requirement is not

The ECU Manager module starts the AUTOSAR OS and also shuts it down. The ECU Manager module defines the protocol how control is handled before the OS is started

The ECU Manager module initializes the BSW Scheduler and the ECU Manager module also contains EcuM\_MainFunction (see [\[SWS\\_EcuM\\_02837\]](#page-138-3)) which is scheduled

ECU states are generally implemented as AUTOSAR modes and the BSW Mode Manager is responsible for monitoring changes in the ECU and affecting the corresponding changes to the ECU state machine as appropriate. Refer to the Specification of the Virtual Function Bus [\[7\]](#page-16-9) for a discussion of AUTOSAR mode management and to the Guide to Mode Management [\[4\]](#page-16-6) for ECU state machine implementation details and for guidelines about how to configure the BSW Mode Manager to implement the ECU

The BSW Mode Manager can only manage the ECU state machine after mode management is operational - that is, after the SchM has been initialized and until the SchM

20 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-19-3"></span><sup>1</sup>Spurious wakeup events may result from EMV spikes, bouncing effects on wakeup lines etc.

normal operation when EcuM\_MainFunction is running.

If the wakeup source is capable of generating spurious events[1](#page-19-3)

and how control is handled after the OS has been shut down.

to periodically evaluate wakeup requests and update the Alarm Clock.

and rearm the wakeup notification mechanism.

• the software stack consuming the driver or

applicable for the corresponding wakeup source.

• another appropriate BSW module

• the driver or

<span id="page-19-0"></span>**5.3 Operating System**

<span id="page-19-1"></span>**5.4 BSW Scheduler**

<span id="page-19-2"></span>**5.5 BSW Mode Manager**

state machine

is de-initialised or halted. The ECU Manager module takes control of the ECU when

The ECU Manager module therefore takes control immediately after the ECU has booted and relegates control to the BSW Mode Manager after initializing the SchM

The BswM passes control of the ECU back to the ECU Manager module to lock the

The BswM also passes control back to the ECU Manager immediately before the OS

When wakeup sources are being validated, the ECU Manager module indicates

This specification assumes that SW-Cs set these properties (through AUTOSAR ports), typically by some ECU specific part of the SW-C. The ECU Manager does not prevent a SW-C from overrighting settings made by SW-Cs. The policy must be defined at a

• The SW-C Template may contain a field to indicate whether the SW-C sets the

• The generation tool may only allow configurations that have one SW-C accessing

**[SWS\_EcuM\_02990]** dThe ECU Manager module implementation shall provide a single EcuM\_Callout\_Stubs.c file which contains the stubs of the callouts realized in

See also section [8.5](#page-123-0) Callout Definitions for a list of the callouts that could possibly be

21 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

wakeup source state changes to the BswM through mode switch requests.

The ECU Manager module handles the following ECU-wide properties:

This specification does not define the code file structure completely.

The following measures might help to resolve this issue.

the BSW Mode manager is not operational.

operating system and handle wakeup events.

and the BswM.

is stopped on shutdown.

<span id="page-20-0"></span>**5.6 Software Components**

• Shutdown targets.

shutdown target.

<span id="page-20-1"></span>**5.7 File Structure**

this implementation.c*()*

implemented.

<span id="page-20-2"></span>**5.7.1 Code file structure**

the shutdown target.

higher level.

Whether EcuM\_Callout\_Stubs.c can be edited manually or is composed only of

Also refer to chapter [8.7](#page-138-1) Expected Interfaces for dependencies to other modules.

22 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

other generated files depends on the implementation.

<span id="page-21-0"></span>**5.7.2 Header file structure**

<span id="page-22-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-16-10) and [\[9\]](#page-16-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02811\]](#page-104-2)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02836\]](#page-120-3)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

horizontal interfaces

(MCAL) may not have hard coded

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-22-11"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

separate the interrupt frame definition

5

23 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

from the service routine

SW Modules shall be documented for a defined configuration for all supported platforms.

<span id="page-22-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-22-15"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-22-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-22-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-22-10"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-22-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-22-7"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-22-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-22-2"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-22-13"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-22-14"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-22-12"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

the Basis-SW

plausibility checks

used in the system

<span id="page-22-9"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-22-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

for human beings

4

[\[SWS\\_EcuM\\_03009\]](#page-155-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02987\]](#page-134-2)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_04032\]](#page-96-2)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02811\]](#page-104-2)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02826\]](#page-121-4) [\[SWS\\_EcuM\\_02829\]](#page-122-2)

[\[SWS\\_EcuM\\_02826\]](#page-121-4) [\[SWS\\_EcuM\\_02829\]](#page-122-2)

[\[SWS\\_EcuM\\_02171\]](#page-122-1) [\[SWS\\_EcuM\\_02345\]](#page-123-3)

[\[SWS\\_EcuM\\_91005\]](#page-102-3)

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-23-0"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_EcuM\\_04032\]](#page-96-2)

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

<span id="page-23-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_EcuM\\_04032\]](#page-96-2)

instances of BSW drivers shall be in

constants shall be placed and organized in a standard type header

Modules shall allow the enabling/ disabling of detection and reporting of

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

5

24 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

development errors.

all needed informations

<span id="page-23-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-23-10"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-23-15"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-23-3"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-23-17"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

information

context or not

meta data

<span id="page-23-8"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-23-16"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

<span id="page-23-11"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-23-12"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-23-13"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

possible

<span id="page-23-6"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-23-14"></span>**[SRS\_BSW\_00361]** All mappings of not standardized

header

have parameters

<span id="page-23-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-23-5"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-23-2"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-23-7"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

kept short

4

[\[SWS\\_EcuM\\_02837\]](#page-138-3)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02813\]](#page-103-4)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02837\]](#page-138-3)

[\[SWS\\_EcuM\\_02811\]](#page-104-2)

[\[SWS\\_EcuM\\_02559\]](#page-41-1)

[\[SWS\\_EcuM\\_02813\]](#page-103-4)

**Requirement Description Satisfied by**

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-24-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EcuM\\_04032\]](#page-96-2)

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SW-C shall report error events only after the DEM is fully operational.

information is done within the DEM

consistency of data which is shared

documented in the BSW module

processing functions for read/receive and write/transmit data path

possibility to define RAM segments which are not to be initialized during

5

25 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

template shall provide means to model the defined trigger conditions

of schedulable objects

between BSW modules

description template

initialized shall be configurable

<span id="page-24-6"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-24-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-24-2"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-24-16"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

the API

<span id="page-24-15"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-24-14"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-24-0"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-24-12"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-24-13"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-24-5"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-24-9"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-24-10"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-24-11"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-24-8"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-24-17"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-24-4"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-24-3"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

implementation

[\[SWS\\_EcuM\\_02826\]](#page-121-4) [\[SWS\\_EcuM\\_02829\]](#page-122-2)

[\[SWS\\_EcuM\\_02952\]](#page-43-1) [\[SWS\\_EcuM\\_02953\]](#page-44-1)

[\[SWS\\_EcuM\\_00624\]](#page-110-1) [\[SWS\\_EcuM\\_02185\]](#page-110-2) [\[SWS\\_EcuM\\_02585\]](#page-110-3) [\[SWS\\_EcuM\\_02812\]](#page-105-1)

[\[SWS\\_EcuM\\_04115\]](#page-93-0) [\[SWS\\_EcuM\\_04116\]](#page-93-1) [\[SWS\\_EcuM\\_04117\]](#page-93-2) [\[SWS\\_EcuM\\_04118\]](#page-93-3) [\[SWS\\_EcuM\\_04119\]](#page-93-4) [\[SWS\\_EcuM\\_04120\]](#page-100-2) [\[SWS\\_EcuM\\_04121\]](#page-100-3) [\[SWS\\_EcuM\\_04123\]](#page-106-3) [\[SWS\\_EcuM\\_04125\]](#page-107-1) [\[SWS\\_EcuM\\_04126\]](#page-107-2) [\[SWS\\_EcuM\\_04127\]](#page-107-3) [\[SWS\\_EcuM\\_04128\]](#page-108-2) [\[SWS\\_EcuM\\_04129\]](#page-108-3) [\[SWS\\_EcuM\\_04130\]](#page-147-1)

[\[SWS\\_EcuM\\_02827\]](#page-113-2) [\[SWS\\_EcuM\\_02828\]](#page-114-1) [\[SWS\\_EcuM\\_02830\]](#page-115-2) [\[SWS\\_EcuM\\_02831\]](#page-115-3)

[\[SWS\\_EcuM\\_02822\]](#page-109-2) [\[SWS\\_EcuM\\_02824\]](#page-110-4)

[\[SWS\\_EcuM\\_04054\]](#page-116-2) [\[SWS\\_EcuM\\_04055\]](#page-116-3) [\[SWS\\_EcuM\\_04056\]](#page-117-2) [\[SWS\\_EcuM\\_04057\]](#page-117-3) [\[SWS\\_EcuM\\_04058\]](#page-117-4) [\[SWS\\_EcuM\\_04059\]](#page-117-5)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

[\[SWS\\_EcuM\\_02826\]](#page-121-4)

[\[SWS\\_EcuM\\_02389\]](#page-48-2)

[\[SWS\\_EcuM\\_02932\]](#page-37-1)

[\[SWS\\_EcuM\\_02822\]](#page-109-2)

[\[SWS\\_EcuM\\_04132\]](#page-149-2)

[\[SWS\\_EcuM\\_03021\]](#page-43-2)

[\[SWS\\_EcuM\\_02825\]](#page-111-1)

[\[SWS\\_EcuM\\_04091\]](#page-55-3)

[\[SWS\\_EcuM\\_04060\]](#page-117-6)

[\[SWS\\_EcuM\\_04009\]](#page-67-3)

[\[SWS\\_EcuM\\_04010\]](#page-68-1)

[\[SWS\\_EcuM\\_04054\]](#page-116-2)

4

ECU shutdown shall be forced [\[SWS\\_EcuM\\_03022\]](#page-31-3)

**Requirement Description Satisfied by**

servers via Rte\_Call API

the BSW module shall follow the signature provided by RTE to invoke

Application Software shall return a

module shall return immediately

<span id="page-25-16"></span>**[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_EcuM\\_NA\\_00000\]](#page-209-1)

Storing the wake-up reasons shall be

Selection of wake-up sources shall

ECU State Manager shall take over control after OS shutdown

Initialization of Basic Software modules shall be done

Starting/invoking the shutdown process shall be provided

state shall be provided

Requesting and releasing the RUN

An API for querying the wake-up reason shall be provided

The ECU State Manager shall de-initialize Basic Software modules where appropriate during the

Several shutdown targets shall be

The ECU State Manager shall be the receiver of all wake-up events

Alarm Clock shall be active while the

In Case of wakeup, all the alarm clock shall be canceled

In Case of startup, all the alarm clock

The alarm clock service shall allow setting an alarm relative to the current time using a time resolution of

5

26 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shutdown process

ECU is powered

shall be canceled

seconds

supported

<span id="page-25-14"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-25-18"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-25-17"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

available

be configurable

<span id="page-25-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-13"></span>**[SRS\_ModeMgm\_-**

**09072]**

**09098]**

**09100]**

**09104]**

**09113]**

**09114]**

**09116]**

**09126]**

**09127]**

**09128]**

**09136]**

**09186]**

**09187]**

**09188]**

**09190]**

Std\_ReturnType

4

**Table 6.1: RequirementsTracing**

27 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[\[SWS\\_EcuM\\_04064\]](#page-119-1)

[\[SWS\\_EcuM\\_04057\]](#page-117-3)

[\[SWS\\_EcuM\\_02947\]](#page-41-3)

[\[SWS\\_EcuM\\_02825\]](#page-111-1)

[\[SWS\\_EcuM\\_04024\]](#page-83-1)

[\[SWS\\_EcuM\\_02559\]](#page-41-1) [\[SWS\\_EcuM\\_02730\]](#page-41-2)

[\[SWS\\_EcuM\\_00624\]](#page-110-1) [\[SWS\\_EcuM\\_02156\]](#page-111-2) [\[SWS\\_EcuM\\_02822\]](#page-109-2) [\[SWS\\_EcuM\\_02824\]](#page-110-4)

**Requirement Description Satisfied by**

The EcuM shall handle the initialization of Basic Software

synchronizing all cores

setting the clock

seconds

modules

The alarm clock service shall allow

The alarm clock service shall allow setting an alarm absolute by using an absolute time with a resolution of

The ECU State Manager shall offer two targets for shutting down the ECU

To shutdown, ShutdownAllCores shall be called on the master core after

<span id="page-26-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-1"></span>**[SRS\_ModeMgm\_-**

**09194]**

**09199]**

**09234]**

**09235]**

**09239]**

<span id="page-27-0"></span>**7 Functional Specification**

also configure them.

Manager module [\[3\]](#page-16-5).

an EcuM Mode by BswM actions.

Chapter 1 introduced the new, more flexible approach to ECU state management.

However, this flexibility comes at the price of responsibility. There are no standard ECU modes, or states. The integrator of an ECU must decide which states are needed and

When ECU Mode Handling is used, the standard states RUN and POST\_RUN are arbitrated by the RUN Request Protocol and propagated to the BswM. The system designer has to make sure that pre-conditions of respective states are met when setting

Note that neither the BSW nor SW-Cs will be able to rely on certain ECU modes or

This document only specifies the functionality that remains in the ECU Manager module. For a complete picture of ECU State Management, refer to the specifications of the other relevant modules, i.e., RTE and BSW Scheduler module [\[2\]](#page-16-4) and BSW Mode

Refer to the Guide to Mode Management [\[4\]](#page-16-6) for some example use cases for ECU

The ECU Manager module manages the state of wakeup sources in the same way as it has in the past. The APIs to set/clear/validate wakeup events remain the same - with

It was always intended that wakeup source handling take place not only during wakeup but continuously, in parallel to all other EcuM activities. This functionality is now fully

Previous versions of the ECU Manager Module specification have differentiated be-

ECU modes were longer-lasting periods of operational ECU activities that were visible to applications and provided orientation to them, i.e. starting up, shutting down, going

The ECU Manager states were generally continuous sequences of ECU Manager Module operations terminated by waiting until external conditions were fulfilled. Startup1, for example, contained all BSW initialization before the OS was started and terminated

For the current Flexible ECU Manager there exist *States, Modes* and *Phases* which

28 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

states, although previous versions of the BSW have largely not relied on them..

states and the interaction between the involved BSW modules.

decoupled from the rest of ECU management via mode requests.

the notable difference that these APIs are Callbacks.

<span id="page-27-1"></span>**7.1 Phases of the ECU Manager Module**

when the OS returned control to the ECU Manager module.

tween ECU states and ECU modes.

are defined in Definitions and Acronyms.

to sleep and waking up.

Here the ECU state machine is implemented as general modes under the control of the BSW Mode Manager module. This creates a terminology problem as the old ECU *States* now become *Modes* that are visible through the RTE\_Mode port interface and

Because *Modes* as defined by the VFB and used in the RTE are only available in the UP phase (where the ECU Manager is passive) the change of terminology from *Modes*

Figure [7.1](#page-29-0) shows an overview over the phases of the Flexible ECU Manager module.

The STARTUP phase lasts until the mode management facilities are running. Basically the STARTUP phase consists of the minimal activities needed to start mode management: initializing low-level drivers, starting the OS and initializing the BSW Scheduler and the BSW Mode Manager modules. Similarly the SHUTDOWN phase is the reverse

The UP phase consists of all states that are not highlighted. During that phase, the ECU goes from *State* to *State* and from *Mode* to *Mode*, as dictated by the Integrator-

The UP phase contains default Modes in case ECU Mode Handling is used. The transition between these Modes is done by cooperation between the ECU State Manager

Note that the UP phase contains some former sleep states. The mode management facilities do not operate from the point where the OS Scheduler has been locked to prevent other tasks from running in sleep to the point where the MCU mode that puts the ECU to sleep has been exited. The ECU Manager module provides wakeup handling

29 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

of the STARTUP phase is where mode management is de-initialized.

the old ECU *Modes* become *Phases*.

to *Phases* got necessary.

defined state machine.

support at this time.

module and the BSW Mode Manager module.

SLEEP

- 

- 

-

-

 

 

GoSleep

- --

-

**Figure 7.1: Phases of the ECU Manager** 30 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

Poll Halt

WakeUpRestart

SHUTDOWN

OffPreOs

OffPostOs

SchM and BswM deinitialized; OS will be shutdown

Reset if Shutdown Target is RESET

<span id="page-29-0"></span>OFF

STARTUP

StartPreOs

StartPostOs

OS started

UP

BswM, Os and SchM initialized

The purpose of the STARTUP phase is to initialize the basic software modules to the point where Generic Mode Management facilities are operational. For more details

Essentially, the UP phase starts when the BSW Scheduler has started and BswM\_- Init has been called. At that point, memory management is not initialized, there are no communication stacks, no SW-C support (RTE) and the SW-Cs have not started. Processing starts in a certain mode (the next one configured after Startup) with corresponding runnables, i.e. the BSW MainFunctions, and continues as an arbitrary combination of mode changes which cause the BswM to execute actions as well as

From the ECU Manager Module perspective, the ECU is "up", however. The BSW Mode Manager Module then starts mode arbitration and all further BSW initialization, starting the RTE and (implicitly) starting SW-Cs becomes code executed in the BswM's action lists or driven by mode-dependent scheduling, effectively under the control of

Initializing the NvM and calling NvM\_Readall therefore also becomes integration code. This means that the integrator is responsible for triggering the initialization of Com, DEM and FIM at the end of NvM\_ReadAll. The NvM will notify the BswM when NvM\_

Note that the RTE can be started after NvM and COM have been initialized. Note also that the communication stack need not be fully initialized before COM can be initialized.

These changes initialize BSW modules as well as starting SW-Cs in arbitrary order until the ECU reaches full capacity and the changes continue to determine the ECU

Ultimately mode switches stop SW-Cs and de-initialize the BSW so that the Up phase

So, as far as the ECU Manager module is concerned, the BSW and SW-Cs run until

Refer to the Guide to Mode Management [\[4\]](#page-16-6) for guidance on how to design modedriven ECU management and for configuring the BSW Mode Manager accordingly.

31 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ends when the ECU reaches a state where it can be powered off.

they are ready for the ECU to be shut down or put to sleep.

<span id="page-30-0"></span>**7.1.1 STARTUP Phase**

<span id="page-30-1"></span>**7.1.2 UP Phase**

the integrator.

ReadAll has finished.

capabilities thereafter as well.

about the initialization see chapter [7.3.](#page-33-2)

triggering and disabling corresponding runnables.

<span id="page-31-3"></span>**[SWS\_EcuM\_03022]** dThe SHUTDOWN phase handles the controlled shutdown of basic software modules and finally results in the selected shutdown target OFF or

The ECU saves energy in the SLEEP phase. Typically, no code is executed but power

ECU Manager module provides a configurable set of (hardware) sleep modes which typically are a trade off between power consumption and time to restart the ECU.

The ECU Manager module wakes the ECU up in response to intended or unintended wakeup events. Since unintended wakeup events should be ignored, the ECU Manager module provides a protocol to validate wakeup events. The protocol specifies a cooperative process between the driver which handles the wakeup source and the

The ECU enters the OFF state when it is powered down. The ECU may be wakeable in this state but only for wakeup sources with integrated power control. In any case the

<span id="page-31-4"></span><sup>1</sup>Some ECU designs actually do require code execution to implement a SLEEP state (and the wakeup capability). For these ECUs, the clock speed is typically dramatically reduced. These could be imple-

32 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

is still supplied, and if configured accordingly, the ECU is wakeable in this state[1](#page-31-4)

<span id="page-31-0"></span>**7.1.3 SHUTDOWN Phase**

<span id="page-31-1"></span>**7.1.4 SLEEP Phase**

<span id="page-31-2"></span>**7.1.5 OFF Phase**

RESET.c*[\(SRS\\_ModeMgm\\_09072\)](#page-25-0)*

ECU Manager (see section [7.6.4](#page-58-0) ).

ECU must be startable (e.g. by reset events).

mented with a small loop inside the SLEEP state.

AUTOSAR CP R20-11

. The

Can\_Init

«optional»

«optional»

«optional»

«optional»

Det\_Init

EthTrcv\_Init

Fr\_Init

«optional»

«optional»

«optional»

GetCoreID

Icu\_Init

LinTrcv\_Init

Port\_Init

«optional»

«optional»

«optional»

Wdg\_Init

<span id="page-32-0"></span>**7.2 Structural Description of the ECU Manager**

«realize»

«realize»

«configurable»

«realize»

«mandatory»

«mandatory»

«configurable»

BswM\_Deinit

EcuM\_SelectShutdownTarget

EcuM\_GetShutdownTarget

EcuM\_flex\_Types

EcuM\_GetLastShutdownTarget

SchM\_Deinit

Dem\_PreInit

Mcu\_GetResetReason

BswM\_EcuM\_CurrentWakeup

ReleaseResource

EnableAllInterrupts

ShutdownOS

Mcu\_Init

Mcu\_PerformReset

ComM\_EcuM\_WakeUpIndication

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

<span id="page-32-1"></span>«mandatory»

**Figure 7.2: ECU Manager Module Relationships**

Figure [7.2](#page-32-1) illustrates the ECU Manager module's relationship to the interfaces of other BSW modules. In most cases, the ECU Manager module is simply responsible for

33 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

CanSM\_EcuMWakeUpValidation

GetResource

DisableAllInterrupts

ComM\_EcuM\_PNCWakeUpIndication

StartOS

Mcu\_SetMode

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

Dem\_Shutdown

SchM\_Init

EcuM\_EndCheckWakeup

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«realize»

«realize»

«realize»

«realize»

«realize»

EcuM\_SetState

EcuM\_StartCheckWakeup

EcuM\_Types\_both

EcuM\_AL\_DriverInitBswM\_<x>

Dem\_Init

«module» EcuM

«mandatory» «optional»

EcuM\_GoDownHaltPoll EcuM\_Types

AUTOSAR CP R20-11

Adc\_Init

CanTrcv\_Init

Det\_ReportError

Eth\_Init

Fls\_Init

FrTrcv\_Init

Gpt\_Init

IoHwAb\_Init

Lin\_Init

Pwm\_Init

Spi\_Init

BswM\_Init

ShutdownAllCores

SetEvent

WdgM\_PerformReset

EthSwt\_Init

GetEvent

«optional»

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«realize»

StartCore

Ocu\_Init

. There are however some modules that have a functional relationship

with the ECU Manager module, which is explained in the following paragraphs.

Some Basic Software driver modules are initialized, shut down and re-initialized upon

After the OS initialization, additional initialization steps are undertaken by the ECU Manager module before passing control to the BswM. The BswM hands execution control back to the ECU Manager module immediately before OS shutdown. Details

<span id="page-33-0"></span>**7.2.1 Standardized AUTOSAR Software Modules**

The OS is initialized and shut down by the ECU Manager.

are provided in the chapters [7.3](#page-33-2) STARTUP and [7.4](#page-42-1) SHUTDOWN .

SW-Components contain the AUTOSAR ECU's application code.

A SW-C interacts with the ECU Manager module using AUTOSAR ports.

See Chapter [7.1.1](#page-30-0) for an overview description of the STARTUP phase.

34 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-33-3"></span><sup>2</sup>To be precise, "initialization" could also mean de-initialization.

wakeup by the ECU Manager module.

<span id="page-33-1"></span>**7.2.2 Software Components**

<span id="page-33-2"></span>**7.3 STARTUP Phase**

initialization[2](#page-33-3)

ref

EcuM\_StartupTwo()

ref

StartPostOS Sequence

StartPreOS Sequence

«module» Os

Boot Menu

Jump()

calls [EcuM\\_StartupTwo](#page-104-4) as its first action.

<span id="page-34-1"></span>**7.3.2 Activities in StartPreOS Sequence**

<span id="page-34-0"></span>**7.3.1 Activities before EcuM\_Init**

variables has been performed.

[\[SWS\\_EcuM\\_02811\]](#page-104-2) ).c*()*

Set up stack()

Reset

Reset Vector() C Init Code «module»

ActivateTask()

StartupHook()

<span id="page-34-2"></span>**Figure 7.3: STARTUP Phase**

Figure [7.3](#page-34-2) shows the startup behavior of the ECU. When invoked through [EcuM\\_Init](#page-104-3), the ECU Manager module takes control of the ECU startup procedure. With the call to StartOS, the ECU Manager module temporarily relinquishes control. To regain control, the Integrator has to implement an OS task that is automatically started and

The ECU Manager module assumes that before [EcuM\\_Init](#page-104-3) (see [\[SWS\\_EcuM\\_02811\]](#page-104-2) ) is called a minimal initialization of the MCU has taken place, so that a stack is set up and code can be executed, also that C initialization of

**[SWS\_EcuM\_02411]** dTable *StartPreOS Sequence* shows the activities in StartPre OS Sequence and the order in which they shall be executed in [EcuM\\_Init](#page-104-3) (see

35 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_Init()

StartOS()

BSW Task (OS task or cyclic call)

AUTOSAR CP R20-11

EcuM

On ECUs with programmable interrupt priorities, these priorities must be set before the

This callout may only initialize BSW modules that do not use post-build configuration parameters. The callout may not only contain driver initialization but also any kind of pre-OS, low level initialization code. See [7.3.5](#page-41-0)

This callout is expected to return a pointer to a fully initialized [EcuM\\_ConfigType](#page-99-2) structure containing the post-build configuration data for the ECU Manager module and all other

If check fails the [EcuM\\_ErrorHook](#page-124-3) is called. See [7.3.4](#page-38-0) Checking Configuration Consistency for details on the consistency check.

The callout may not only contain driver initialization but any kind of pre-OS, low level initialization code. See [7.3.5](#page-41-0) Driver Initialization

The reset reason is derived from a call to Mcu\_GetResetReason and the mapping defined via the EcuMWakeupSource configuration containers. See [8.4.1.2](#page-121-3) [EcuM\\_SetWakeupEvent](#page-121-5) and [8.3.5.3](#page-115-0) [EcuM\\_GetValidatedWakeupEvents](#page-115-4) (see

called on every startup. yes

<span id="page-35-1"></span>**StartPreOS Sequence Initialization Activity Comment Opt.**

OS is started.

Driver Initialization

BSW modules.

[\[SWS\\_EcuM\\_02830\]](#page-115-2) )

[\[SWS\\_EcuM\\_02603\]](#page-37-3)

Init block I

Select default shutdown target See [\[SWS\\_EcuM\\_02181\]](#page-37-2) no Callout [EcuM\\_LoopDetection](#page-127-3) If Loop Detection is enabled, this callout is

**Table 7.1: StartPreOS Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration.

<span id="page-35-0"></span>**[SWS\_EcuM\_02623]** dThe ECU Manager module shall remember the wakeup source

Rationale for [\[SWS\\_EcuM\\_02623\]](#page-35-0): The wakeup sources must be validated by the [EcuM\\_MainFunction](#page-138-4) (see section [7.6.4](#page-58-0) Activities in the WakeupValidation Se-

**[SWS\_EcuM\_02684]** dWhen activated through the [EcuM\\_Init](#page-104-3) (see [\[SWS\\_EcuM\\_02811\]](#page-104-2) ) function, the ECU Manager module shall perform the ac-

36 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Start OS Start the AUTOSAR OS, see

See section [10.1](#page-175-1) Common Containers and configuration parameters for details.

resulting from the reset reason translation (see table *StartPreOS Sequence* ).c*()*

tions in the StartPreOS Sequence (see table *StartPreOS Sequence* ).c*()*

Init block 0

Callout [EcuM\\_AL\\_SetProgrammableIn-](#page-124-2)

Callout [EcuM\\_DeterminePbConfigura-](#page-126-1)

Check consistency of configuration data

Callout [EcuM\\_AL\\_DriverInitOne](#page-126-2)

Callout [EcuM\\_AL\\_DriverInitZero](#page-125-2)

[terrupts](#page-124-2)

[tion](#page-126-1)

Get reset reason

quence).

AUTOSAR CP R20-11

yes

yes

no

no

yes

no

no

«module» Mcu

Integration Code

-  - 

StartOS(ECUM\_DEFAULT\_APP\_MODE)

<span id="page-36-0"></span>**Figure 7.4: StartPreOS Sequence**

37 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_AL\_DriverInitOne()

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

Mcu\_GetResetReason()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

Mcu\_GetResetReason(Mcu\_ResetType)

Check consistency of configuration


 -

-

«module» EcuM

EcuM\_ConfigType\*)

opt Configuration data inconsistent

data()

EcuM\_DeterminePbConfiguration(const

EcuM\_AL\_DriverInitZero()

EcuM\_LoopDetection()

source()

Map reset reason to wakeup

AUTOSAR CP R20-11

«module» Os

The StartPreOS Sequence is intended to prepare the ECU to initialize the OS and should be kept as short as possible. Drivers should be initialised in the UP phase when possible and the callouts should also be kept short. Interrupts should not be used during this sequence. If interrupts have to be used, only category I interrupts are

Initialization of drivers and hardware abstraction modules is not strictly defined by the ECU Manager. Two callouts [EcuM\\_AL\\_DriverInitZero](#page-125-2) (see [\[SWS\\_EcuM\\_02905\]](#page-125-3) ) and [EcuM\\_AL\\_DriverInitOne](#page-126-2) (see [\[SWS\\_EcuM\\_02907\]](#page-126-3) ) are provided to define the init blocks 0 and I. These blocks contain the initialization activities associated with

MCU\_Init does not provide complete MCU initialization. Additionally, hardware dependent steps have to be executed and must be defined at system design time. These steps are supposed to be taken within the [EcuM\\_AL\\_DriverInitZero](#page-125-2) (see [EcuM\\_-](#page-125-2) [AL\\_DriverInitZero](#page-125-2), [\[SWS\\_EcuM\\_02905\]](#page-125-3) ) or [EcuM\\_AL\\_DriverInitOne](#page-126-2) callouts (see [EcuM\\_AL\\_DriverInitOne](#page-126-2), [\[SWS\\_EcuM\\_02907\]](#page-126-3) ). Details can be found

<span id="page-37-2"></span>**[SWS\_EcuM\_02181]** dThe ECU Manager module shall call [EcuM\\_GetValidated-](#page-115-4)[WakeupEvents](#page-115-4) with the configured default shutdown target ([EcuMDefaultShut-](#page-182-1)

<span id="page-37-3"></span>**[SWS\_EcuM\_02603]** dThe StartPreOS Sequence shall initialize all basic software

**StartPostOS Sequence**

**Table 7.2: StartPostOS Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration.

<span id="page-37-1"></span>**[SWS\_EcuM\_02932]** dWhen activated through the [EcuM\\_StartupTwo](#page-104-4) (see [\[SWS\\_EcuM\\_02838\]](#page-104-5) ) function, the ECU Manager module shall perform the actions

<span id="page-37-4"></span><sup>3</sup>Category II interrupts require a running OS while category I interrupts do not. AUTOSAR OS re-

38 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

See section [10.1](#page-175-1) Common Containers and configuration parameters for details.

in StartPostOS Sequence (see table [7.2\)](#page-37-5).c*[\(SRS\\_ModeMgm\\_09113\)](#page-25-1)*

quires each interrupt vector to be exclusively put into one category.

by BSW modules no

<span id="page-37-5"></span>**Initialization Activity Comment Opt.** Start BSW Scheduler no Init BSW Mode Manager no Init BSW Scheduler Initialize the semaphores for critical sections used

Start Scheduler Timing Start periodical events for BSW/SWCs no

.

allowed in the StartPreOS Sequence 1[3](#page-37-4)

in the Specification of MCU Driver [\[10\]](#page-16-12).

See section [7.7](#page-63-1) Shutdown Targets.

modules that are needed to start the OS.c*()*

<span id="page-37-0"></span>**7.3.3 Activities in the StartPostOS Sequence**

the StartPreOS sequence.

[downTarget](#page-182-1)).c*()*

«module» SchM

BswM\_Init(const BswM\_ConfigType \*)

<span id="page-38-2"></span>**Figure 7.5: StartPostOS Sequence**

<span id="page-38-1"></span>**7.3.4.1 The Necessity for Checking Configuration Consistency in the ECU Man-**

In an AUTOSAR ECU several configuration parameters are set and put into the ECU at different times. Pre-compile parameters are set, inserted into the generated source code and compiled into object code. When the source code has been compiled, linktime parameters are set, compiled, and linked with the previously configured object code into an image that is put into the ECU. Finally, post-build parameters are set, compiled, linked, and put into the ECU at a different time. All these parameters must

39 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

> SchM\_Start(): Std\_ReturnType

SchM\_StartTiming(const SchM\_ConfigType\*)

<span id="page-38-0"></span>**7.3.4 Checking Configuration Consistency**

**ager**

match to obtain a stable ECU.

SchM\_Init(const SchM\_ConfigType\*)

AUTOSAR CP R20-11

«module» BswM

**Figure 7.6: BSW Configuration Steps**

The configuration tool can check the consistency of configuration time parameters itself. The compiler may detect parameter errors at compilation time and the linker may find additional errors at link time. Unfortunately, finding configuration errors in post-

• the pre-compile and link-time parameter settings used when compiling the code

• the pre-compile and link-time parameter settings used when configuring and com-

Explanation for [\[SWS\\_EcuM\\_02796\]](#page-39-0): The ECU Manager module checks the consistency once before initializing the first BSW module to avoid multiple checks scattered

<span id="page-39-0"></span>**[SWS\_EcuM\_02796]** dThe ECU Manager module shall not only check the consistency of its own parameters but of all post-build configurable BSW modules before initializing

The ECU Manager Configuration Tool must compute a hash value over all pre-compile and link-time configuration parameters of all BSW modules and store the value in the link-time ECUM\_CONFIGCONSISTENCY\_HASH (see [EcuMConfigConsistencyHash](#page-180-1)) configuration parameter. The hash value is necessary for two reasons. First, the precompile and link-time parameters are not accessible at run-time. Second, the check

40 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

build parameters is very difficult. This can only be achieved by checking that

are exactly the same as

This also implies that:

the first BSW module.c*()*

piling the post-build parameters.

This can only be done at run-time.

over the different BSW modules.

must be very efficient at run-time. Comparing hundreds of parameters would cause an

The ECU Manager module Configuration Tool must in turn put the computed ECUM\_ CONFIGCONSISTENCY\_HASH value into the field in the [EcuM\\_ConfigType](#page-99-2) structure

**[SWS\_EcuM\_02798]** dThe ECU Manager module shall check in [EcuM\\_Init](#page-104-3) (see [\[SWS\\_EcuM\\_02811\]](#page-104-2) ) that the field in the structure is equal to the value of ECUM\_

By computing hash values at configuration time and comparing them at run-time the EcuM code can be very efficient and is furthermore independent of a particular hash computation algorithm. This allows the use of complex hash computation algorithms,

Note that the same hash algorithm can be used to produce the value for the post-build configuration identifier in the [EcuM\\_ConfigType](#page-99-2) structure. Then the hash algorithm is applied to the post-build parameters instead of the pre-compile and link-time param-

**[SWS\_EcuM\_02799]** dThe hash computation algorithm used to compute a hash value over all pre-compile and link-time configuration parameters of all BSW modules shall always produce the same hash value for the same set of configuration data regardless

Note: This chapter is not normative. It describes one possible way to compute hash

A simple CRC over the values of configuration parameters will not serve as a good hash algorithm. It only detects global changes, e.g. one parameter has changed from 1 to 2. But if another parameter changed from 2 to 1, the CRC might stay the same.

Additionally, not only the values of the configuration parameters but also their names must be taken into account in the hash algorithm. One possibility is to build a text file that contains the names of the configuration parameters and containers, separate them from the values using a delimiter, e.g. a colon, and putting each parameter as a

If there are multiple containers of the same type, each container name can be ap-

To make the hash value independent of the order in which the parameters are written

41 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

into the text file, the lines in the file must now be sorted lexicographically.

unacceptable delay in the ECU startup process.

CONFIGCONSISTENCY\_HASH .c*()*

eters.

values.

line into a text file.

e.g. cryptographically strong hash functions.

of the order of configuration parameters in the XML files.c*()*

<span id="page-40-0"></span>**7.3.4.2 Example Hash Computation Algorithm**

pended with a number, e.g. "\_0", "\_1" and so on.

which contains the root of all post-build configuration parameters.

Finally, a cryptographically strong hash function, e.g. MD5, can be run on the text file to produce the hash value. These hash functions produce completely different hash

A driver's location in the initialization process depends strongly on its implementation

Drivers can be initialized by the ECU Manager module in Init Block 0 or Init Block 1 of the STARTUP phase or re-initialized in the [EcuM\\_AL\\_DriverRestart](#page-135-1) callout of the WakeupRestart Sequence. Drivers can also be initialized or re-initialized by the BswM

This chapter applies to those AUTOSAR Basic Software drivers, other than SchM and BswM, whose initialization and re-initialization is handled by the ECU Manager module

<span id="page-41-1"></span>**[SWS\_EcuM\_02559]** dThe configuration of the ECU Manager module shall specify the order of initialization calls inside init block 0 and init block 1. (see [EcuM-](#page-185-2)[DriverInitListZero](#page-185-2) and [EcuMDriverInitListOne](#page-184-1) ).c*[\(SRS\\_BSW\\_00416,](#page-24-0)*

<span id="page-41-2"></span>**[SWS\_EcuM\_02730]** dThe ECU Manager module shall call each driver's init function with the parameters derived from the driver's EcuMModuleService configuration con-

<span id="page-41-3"></span>**[SWS\_EcuM\_02947]** dFor re-initialization during WakeupRestart, the integrator shall integrate a restart block into the integration code for [EcuM\\_AL\\_DriverRestart](#page-135-1) (see [\[SWS\\_EcuM\\_02923\]](#page-135-2) ) using the [EcuMDriverRestartList](#page-185-3).c*[\(SRS\\_ModeMgm\\_-](#page-26-0)*

**[SWS\_EcuM\_02562]** d[EcuMDriverRestartList](#page-185-3) may contain drivers that serve as wakeup sources. [EcuM\\_AL\\_DriverRestart](#page-135-1) shall re-arm the trigger mechanism of

<span id="page-41-4"></span>**[SWS\_EcuM\_02561]** dThe ECU Manager module shall initialize the drivers in Ecu MDriverRestartList in the same order as in the combined list of init block 0 and init

Hint for [\[SWS\\_EcuM\\_02561\]](#page-41-4): [EcuMDriverRestartList](#page-185-3) will typically only contain a

Table [7.3](#page-42-2) shows one possible (and recommended) sequence of activities for the Init Blocks 0 and I. Depending on hardware and software configuration, BSW modules

42 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

values for slightly changed input files.

<span id="page-41-0"></span>**7.3.5 Driver Initialization**

during the UP phase.

and not the BswM.

*[09234\)](#page-26-0)*

block 1.c*()*

*[SRS\\_ModeMgm\\_09234\)](#page-26-0)*

tainer.c*[\(SRS\\_ModeMgm\\_09234\)](#page-26-0)*

these drivers' 'wakeup detected' callback.c*()*

See Section [7.5.5](#page-53-1) Activities in the WakeupRestart Sequence.

subset of the combined list of init block 0 and init block 1 drivers.

may be added or left out and other sequences may also be possible.

and the target hardware design.

This should always be the first module to be initialized, so that other modules can report development

These drivers shall not depend on the post-build

configuration or on OS features.

**Recommended Init Block**

errors.

SPI

**Table 7.3: Driver Initialization Details, Sample Configuration**

The remaining BSW modules are initialized by the BSW Mode Manager, using a configured function of the ECU Manager (EcuMDriverInitCalloutName ECUC\_EcuM\_00227) created from the configured list of init functions ( [EcuMDriverInitListBswM](#page-204-0) ).

<span id="page-42-5"></span>**[SWS\_EcuM\_04142]** dThe configuration of the ECU Manager module shall specify the order of initialization calls inside the BSW initialization (see [EcuMDriverInitListB-](#page-204-0)

Refer to Section [7.1.3](#page-31-0) SHUTDOWN Phase for an overview of the SHUTDOWN phase. [EcuM\\_GoDownHaltPoll](#page-103-5) with shutdown target RESET or OFF initiates the SHUT-

**[SWS\_EcuM\_02756]** dWhen a wakeup event occurs during the shutdown phase, the ECU Manager module shall complete the shutdown and restart immediately there-

43 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-42-4"></span><span id="page-42-3"></span><sup>4</sup>Drivers in Init Block 0 are listed in the EcuMDriverInitListZero configuration container. <sup>5</sup>Drivers in Init Block I are listed in the EcuMDriverInitListOne configuration container.

Watchdog Driver Internal watchdogs only, external ones may need

**Initialization Activity Comment**

Diagnostic Event Manager Pre-Initialization

<span id="page-42-2"></span>Init Block 0[4](#page-42-3)

Init Block I[5](#page-42-4)

Default Error Tracer

General Purpose Timer

Watchdog Manager

MCU Driver Port Driver

ADC Driver ICU Driver PWM Driver OCU Driver

<span id="page-42-0"></span>**7.3.6 BSW Initialization**

<span id="page-42-1"></span>**7.4 SHUTDOWN Phase**

[swM](#page-204-0) ).c*()*

DOWN Phase.

after.c*()*

Any drivers needed to access post-build configuration data

ShutdownHook()

«module» Os

EcuM\_Shutdown()

that occurred during shutdown no

no

This action shall only be carried out when pending wakeup events were detected to allow an immediate startup

ShutdownOS()

<span id="page-43-4"></span>**Figure 7.7: SHUTDOWN Phase**

**OffPreOS Sequence Shutdown Activity Comment Opt.** De-init BSW Mode Manager no De-init BSW Scheduler no Check for pending wakeup events Purpose is to detect wakeup events

ShutdownOS Last operation in this OS task no

**Table 7.4: OffPreOs Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration. It shall be the system designers choice if a module is compiled in or not for an ECU design. See chapter [10.1](#page-175-1) Common Containers and configuration parameters for details.

<span id="page-43-1"></span>**[SWS\_EcuM\_02952]** dAs its last activity, the ECU Manager module shall call the Shut-

44 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

OffPreOS Sequence

OffPostOS Sequence

BswM

ref

EcuM\_GoDownHaltPoll

(Std\_ReturnType, EcuM\_UserType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

EcuM\_SelectShutdownTarget(Std\_ReturnType,

ref

<span id="page-43-0"></span>**7.4.1 Activities in the OffPreOS Sequence**

Set RESET as shutdown target, if wakeup events are pending (default reset mode of [EcuMDefaultReset-](#page-183-0)

downOS function.c*[\(SRS\\_ModeMgm\\_09104\)](#page-25-3)*

The OS calls the shutdown hook at the end of its shutdown.

[ModeRef](#page-183-0) will be used)

<span id="page-43-3"></span><span id="page-43-2"></span>**[SWS\_EcuM\_03021]** dSee [7.4](#page-43-3)c*[\(SRS\\_ModeMgm\\_09127\)](#page-25-2)*

«module» Integration Code

«module» SchM

<span id="page-44-1"></span>**[SWS\_EcuM\_02953]** dThe shutdown hook shall call [EcuM\\_Shutdown](#page-105-2) (see [\[SWS\\_EcuM\\_02812\]](#page-105-1) ) to terminate the shutdown process. [EcuM\\_Shutdown](#page-105-2)(see [\[SWS\\_EcuM\\_02812\]](#page-105-1) ) shall not return but switch off the ECU or issue a reset.c*[\(SRS\\_-](#page-25-3)*

> «module» BswM

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

<span id="page-44-2"></span>ShutdownOS()

**Figure 7.8: OffPreOS Sequence**

The OffPostOS sequence implements the final steps to reach the shutdown target after the OS has been shut down. [EcuM\\_Shutdown](#page-105-2) (see [\[SWS\\_EcuM\\_02812\]](#page-105-1) ) initiates the

45 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_SelectShutdownTarget(Std\_ReturnType,

SchM\_Deinit()

Integration Code

BswM\_Deinit()

<span id="page-44-0"></span>**7.4.2 Activities in the OffPostOS Sequence**

*[ModeMgm\\_09104\)](#page-25-3)*

EcuM\_OnGoOffOne()

opt Pending wakeup events?

sequence.

«module» EcuM

AUTOSAR CP R20-11

«module» Os

The shutdown target can be either ECUM\_SHUTDOWN\_TARGET\_RESET or ECUM\_ SHUTDOWN\_TARGET\_OFF, whereby the specific reset modality is determined by the

**OffPostOS Sequence Shutdown Activity Comment Opt.**

**Table 7.5: OffPostOs Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration. It shall be the system designers choice if a module is compiled in or not for an ECU design. See chapter [10.1](#page-175-1) Common Containers and configuration parameters for details.

get (RESET or OFF)

Depends on the selected shutdown tar-

reset mode. See section [7.7](#page-63-1) Shutdown Targets for details.

«module» Integration Code

EcuM\_OnGoOffTwo()

EcuM\_AL\_SwitchOff()

<span id="page-45-0"></span>**Figure 7.9: OffPostOS Sequence**

**[SWS\_EcuM\_04074]** dWhen the shutdown target is RESET, the ECU Manager module

46 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_AL\_Reset(EcuM\_ResetType)

Callout [EcuM\\_OnGoOffTwo](#page-128-2)

[EcuM\\_AL\\_SwitchOff](#page-129-2)

EcuM

alt Shutdown Target

shall call the [EcuM\\_AL\\_Reset](#page-129-1) callout.c*()*

[Reset]

[Off]

Callout [EcuM\\_AL\\_Reset](#page-129-1) or Callout

AUTOSAR CP R20-11

no

See section [8.5.3.4](#page-129-0) [EcuM\\_AL\\_Reset](#page-129-1) ([\[SWS\\_EcuM\\_04065\]](#page-129-3) ) for details.

See section [8.5.3.3](#page-128-1) [EcuM\\_AL\\_SwitchOff](#page-129-2) ([\[SWS\\_EcuM\\_02920\]](#page-128-3) ) for details.

[GoDownHaltPoll](#page-103-5) with shutdown target SLEEP initiate the SLEEP phase.

shall call the [EcuM\\_AL\\_SwitchOff](#page-129-2) callout.c*()*

for preparing for and recovering from sleep, however.

<span id="page-46-0"></span>**7.5 SLEEP Phase**

**[SWS\_EcuM\_04075]** dWhen the shutdown target is OFF, the ECU Manager module

Refer to Section [7.1.4](#page-31-1) SLEEP Phase for an overview of the SLEEP phase. [EcuM\\_-](#page-103-5)

[EcuM\\_GoDownHaltPoll](#page-103-5) with shutdown target SLEEP initiate two control streams, depending on the sleep mode selected (EcuMSleepModeSuspend parameter), that differ structurally in the mechanisms used to realize sleep. They share the sequences

47 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

GoSleep Sequence

Halt Sequence

Polling Sequence

WakeupRestart Sequence

ref

(Std\_ReturnType, EcuM\_UserType)

[EcuM\_GoDownHaltPoll called]

ref

[EcuM\_GoDownHaltPoll called]

ref

ref

<span id="page-47-0"></span>**Figure 7.10: SLEEP Phase**

Another module, presumably the BswM, although it could be an SW-C as well, must ensure that an appropriate ECUM\_STATE\_SLEEP shutdown target has been selected

48 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

alt

before calling [EcuM\\_GoDownHaltPoll](#page-103-5).

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_GoDownHaltPoll

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

«module» BswM

<span id="page-48-0"></span>**7.5.1 Activities in the GoSleep Sequence**

OS.c*()*

Sleep.c*()*

<span id="page-48-1"></span>**7.5.2 Activities in the Halt Sequence**

module does not execute any code.c*()*

«module» EcuM

In the GoSleep sequence the ECU Manager module configures hardware for the up-

<span id="page-48-2"></span>**[SWS\_EcuM\_02389]** dTo set the wakeup sources up for the next sleep mode, the ECU Manager module shall execute the [EcuM\\_EnableWakeupSources](#page-130-3) callout (see [\[SWS\\_EcuM\\_02546\]](#page-130-4) ) for each wakeup source that is configured in [EcuMWakeup-](#page-190-0)

**[SWS\_EcuM\_02951]** dIn contrast to the SHUTDOWN phase, the ECU Manager module shall not shut down the OS when entering the SLEEP phase. The sleep mode, i.e. combination of the EcuM SLEEP phase and the Mcu Mode, shall be transparent to the

Integration Code «module»

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

<span id="page-48-4"></span>**Figure 7.11: GoSleep Sequence**

**[SWS\_EcuM\_03010]** dWhen operating on a multicore ECU ECUM shall reserve a dedicated resource (RES\_AUTOSAR\_ECUM) for each core, which is allocated during Go

**[SWS\_EcuM\_02960]** dThe ECU Manager module shall execute the Halt Sequence in sleep modes that halt the microcontroller. In these sleep modes the ECU Manager

<span id="page-48-3"></span>**[SWS\_EcuM\_02863]** dThe ECU Manager module shall invoke the [EcuM\\_Generat](#page-131-1)[eRamHash](#page-131-1) (see [\[SWS\\_EcuM\\_02919\]](#page-130-5) ) callout before halting the microcontroller the

49 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

:BswM

coming sleep phase and sets the ECU up for the next wakeup event.

[SourceMask](#page-190-0) for the target sleep mode.c*[\(SRS\\_ModeMgm\\_09100\)](#page-25-4)*

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

AUTOSAR CP R20-11

«module» Os

[EcuM\\_CheckRamHash](#page-134-3) (see [\[SWS\\_EcuM\\_02921\]](#page-134-4) ) callout after the processor returns

In case of applied multi core and existence of "slave" EcuM(s) this check should be executed on the "master" EcuM only. The "master" EcuM generates the hash out of all

Rationale for [\[SWS\\_EcuM\\_02863\]](#page-48-3) : Ram memory may become corrupted when an ECU is held in sleep mode for a long time. The RAM memory's integrity should therefore be checked to prevent unforeseen behavior. The system designer may choose an

50 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

data that lie within its reach. Private data of "slave" EcuMs are out of scope.c*()*

adequate checksum algorithm to perform the check.

from halt.

«Peripheral» Wakeup Source

«module» Wakeup Source

«module» Mcu

HALT

<Module>\_CheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Return from interrupt()

Interrupt()

 

 - - 

 

- 

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

<span id="page-50-0"></span>**Figure 7.12: Halt Sequence**

51 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_PENDING)

Integration Code

DisableAllInterrupts()

Activate PLL()

Mcu\_SetMode(Mcu\_ModeType)

«module» Os

«module» EcuM

opt RAM check failed

EcuM\_CheckRamHash(uint8)

EcuM\_ErrorHook(uint16)

alt AlarmClock Service Present

EcuM\_GenerateRamHash()

opt Wakeup handling [Wakeup detected]

EcuM\_StartCheckWakeup()

EcuM\_GenerateRamHash()

[No Wakeup detected]

[EcuM\_AlarmClock only pending event AND Alarm not expired]

EnableAllInterrupts()

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

alt Validation Needed

[Yes]

[No]

AUTOSAR CP R20-11

«module» :BswM

**[SWS\_EcuM\_02961]** dThe ECU Manager module shall invoke the [EcuM\\_Generat](#page-131-1)[eRamHash](#page-131-1) (see [\[SWS\\_EcuM\\_02919\]](#page-130-5) ) where the system designer can place a RAM

**[SWS\_EcuM\_02962]** dThe ECU Manager module shall execute the Poll Sequence in sleep modes that reduce the power consumption of the microcontroller but still execute

**[SWS\_EcuM\_03020]** dIn the Poll sequence the EcuM shall call the callouts [EcuM\\_-](#page-131-2) [SleepActivity](#page-131-2) and [EcuM\\_CheckWakeup](#page-132-2)() in a blocking loop until a pending/vali-

52 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

integrity check.c*()*

code.c*()*

<span id="page-51-0"></span>**7.5.3 Activities in the Poll Sequence**

dated wakeup event is reported.c*()*

«module» Wakeup Source

" #
-

«module» EcuM

loop WHILE no pending/validated wakeup events

EcuM\_SleepActivity()

loop FOR all wakeup sources that need polling

EcuM\_StartCheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_VALIDATED)

<span id="page-52-0"></span>**Figure 7.13: Poll Sequence**

53 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_PENDING)

EcuM\_EndCheckWakeup()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

opt Wakeup handling [Wakeup detected]

[No wakeup detected]

alt Validation Needed

[Yes]

[No]

Integration Code «module»

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

DisableAllInterrupts()

«module» Os

> -- -

<Module>\_CheckWakeup()

Mcu

 

! -

AUTOSAR CP R20-11

\$

«module» :BswM

**[SWS\_EcuM\_02963]** dIf a wakeup event (e.g. toggling a wakeup line, communication on a CAN bus etc.) occurs while the ECU is in Halt or Poll, then the ECU Manager module shall regain control and exit the SLEEP phase by executing the WakeupRestart

An ISR may be invoked to handle the wakeup event, but this depends on the hardware

**[SWS\_EcuM\_04001]** dIf irregular events (a hardware reset or a power cycle) occur while the ECU is in Halt or Poll, the ECU Manager module shall restart the ECU in the

**WakeupRestart**[6](#page-0-0) **Wakeup Activity Comment Opt.**

Callout [EcuM\\_AL\\_DriverRestart](#page-135-1) Initialize drivers that need restarting Unlock Scheduler From this point on, all other tasks may

on driver initialization refer to section [7.3.5](#page-41-0) Driver Initialization.

malMcuModeRef

run again.

**Table 7.6: Wakeup Restart activities**

The ECU Manager module invokes the [EcuM\\_AL\\_DriverRestart](#page-135-1) (see [\[SWS\\_EcuM\\_02923\]](#page-135-2) ) callout which is intended for re-initializing drivers. Among others, drivers with wakeup sources typically require re-initialization. For more details

During re-initialization, a driver must check if one of its assigned wakeup sources was the reason for the previous wakeup. If this test is true, the driver must invoke its 'wakeup detected' callback (see the Specification of CAN Transceiver Driver [\[11\]](#page-16-13) for example), which in turn must call the [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) func-

The driver implementation should only invoke the wakeup callback once. Thereafter it should not invoke the wakeup callback again until it has been re-armed by an explicit

54 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

function call. The driver must thus be re-armed to fire the callback again.

Selected MCU mode is configured in the configuration parameter EcuMNor-

Disable currently pending wakeup source but leave the others armed so that later wakeups are possible.

See section [7.5.5](#page-53-1) Activities in the WakeupRestart Sequence.

<span id="page-53-1"></span>**7.5.5 Activities in the WakeupRestart Sequence**

<span id="page-53-0"></span>**7.5.4 Leaving Halt or Poll**

and the driver implementation.c*()*

Restore MCU normal mode

Get the pending wakeup sources

Callout [EcuM\\_DisableWakeup-](#page-135-3)

sequence.

STARTUP phase.c*()*

[Sources](#page-135-3)

tion.

<span id="page-54-0"></span>**[SWS\_EcuM\_02539]** dIf the ECU Manager module has a list of wakeup source candidates when the WakeupRestart Sequence has finished, the ECU Manager module

Mcu\_SetMode(Mcu\_ModeType)

«module» Os

shall validate these wakeup source candidates in [EcuM\\_MainFunction](#page-138-4).c*()*

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_AL\_DriverRestart()

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

<span id="page-54-1"></span>**Figure 7.14: WakeupRestart Sequence**

55 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

See section [7.6.4](#page-58-0) Activities in the WakeupValidation Sequence.

**[SWS\_EcuM\_04066]** d

«module» EcuM

*()*

AUTOSAR CP R20-11

«module» Mcu

In the UP Phase, the [EcuM\\_MainFunction](#page-138-4) is executed regularly and it has three

necessary (see [7.6.4](#page-58-0) Activities in the WakeupValidation Sequence)

See section [7.8.2](#page-67-0) EcuM Clock Time in the UP Phase for implementation details.

**[SWS\_EcuM\_04002]** dWhen the Alarm Clock service is present (see [EcuMAlarm-](#page-196-0)[ClockPresent](#page-196-0) ) the [EcuM\\_MainFunction](#page-138-4) shall update the Alarm Clock Timerc*()*

Wakeup source are not only handled during wakeup but continuously, in parallel to all other EcuM activities. This functionality runs in the [EcuM\\_MainFunction](#page-138-4) fully

NONE No wakeup event was detected

PENDING A wakeup event was detected

VALIDATED A wakeup event was detected

**Table 7.7: Wakeup sources**

Figure [7.15](#page-56-0) illustrates the relationship between the wakeup source states and the conditions functions that evoke state changes. The two super-states Disabled and Valida-

56 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

or has been cleared.

but not yet validated.

but validation failed.

and succesfully validated.

A wakeup event was detected

• Arbitrate RUN and POST\_RUN requests and releases.

decoupled from the rest of ECU management via mode requests.

<span id="page-55-3"></span>**[SWS\_EcuM\_04091]** dThe wakeup sources can be in the following states:

**State Description**

tion are only shown here for clarification and better understandability.

• To check if wakeup sources have woken up and to initiate wakeup validation, if

<span id="page-55-0"></span>**7.6 UP Phase**

major functions:

• To update the Alarm Clock timer

<span id="page-55-2"></span>**7.6.2 Wakeup Source State Handling**

EXPIRED

c*[\(SRS\\_ModeMgm\\_09136\)](#page-25-5)*

<span id="page-55-1"></span>**7.6.1 Alarm Clock Handling**

ECUM\_WKSTATUS\_EXPIRED entry / BswM\_EcuM\_CurrentWakeup(sources, EXPIRED)

<span id="page-56-0"></span>entry / EcuM\_StopWakeupSources()

Timer Expired

EcuM\_SetWakeupEvent(sources)

[With Validation]

ECUM\_WKSTATUS\_NONE

ECUM\_WKSTATUS\_PENDING entry / BswM\_EcuM\_CurrentWakeup(sources, PENDING)

EcuM\_ClearWakeupEvent(sources)

entry / EcuM\_StartWakeupSources() do / exec. wakeup validation seq.

**Figure 7.15: Wakeup Source States**

**[SWS\_EcuM\_04003]** dWhen an ECU Manager action causes the state of a wakeup source to change, the ECU Manager module shall issue a mode request to the BswM

For the communication of these wakeup source states the type [EcuM\\_WakeupSta-](#page-101-1)

When the ECU Manager module is in the UP phase, wakeup events do not usually trigger state changes. They trigger the end of the Halt and Poll Sub-Phases, however. The ECU Manager module then executes the WakeupRestart Sequence automatically

It is up to the integrator to configure rules in the BswM so that the ECU reacts correctly to the wakeup events, as the reaction depends fully on the current ECU (not ECU

If the wakeup source is valid, the BswM returns the ECU to its RUN state. If all wakeup events have gone back to NONE or EXPIRED, the BswM prepares the BSW for SLEEP

57 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

to change the wakeup source's mode to the new the wakeup source state.c*()*

EcuM\_ValidateWakeupEvent()

ECUM\_WKSTATUS\_VALIDATED entry / BswM\_EcuM\_CurrentWakeup(sources, VALIDATED)

[tusType](#page-101-1) (see SWS\_ECUM\_04041) is used.

or OFF again and invokes [EcuM\\_GoDownHaltPoll](#page-103-5).

and returns thereafter to the UP phase.

Management) state.

EcuM\_SetWakeupEvent(sources)

[No Validation]

entry / ComM\_EcuM\_WakeUpIndication()

entry / BswM\_EcuM\_CurrentWakeup(sources, NONE)

Power On / Initial

Summarizing: every pending event is validated independently (if configured) and the EcuM publishes the result as a mode request to the BswM, which in turn can trigger

The EcuM manager module offers the following interfaces to ascertain the state of

and manipulates the state of the wakeup sources through the following interfaces

The ECU Manager module can manage up to 32 wakeup sources. The state of the wakeup sources is typically represented at the EcuM interfaces named above by means of an [EcuM\\_WakeupSourceType](#page-100-4) bitmask where the individual wakeup sources correspond to a fixed bit position. There are 5 predefined bit positions and the rest can be assigned by configuration. See section [8.2.3](#page-100-1) [EcuM\\_WakeupSource-](#page-100-4)

On the one hand, the ECU Manager module manages the modes of each wakeup source. On the other hand, the ECU Manager module presupposes that there are "internal variables" (i.e. [EcuM\\_WakeupSourceType](#page-100-4) instances) that track which wakeup sources are in a particular state (especially NONE (i.e. cleared), PENDING, VALI-DATED and EXPIRED). The ECU Manager module uses these "internal variables" in

Whether these "internal variables" are indeed implemented is therefore of secondary

58 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

the respective interface definitions to define the semantics of the interface.

importance. They are simply used to explain the semantics of the interfaces.

state changes in the EcuM.

those wakeup sources:

<span id="page-57-0"></span>**7.6.3 Internal Representation of Wakeup States**

• [EcuM\\_GetPendingWakeupEvents](#page-113-3)

• [EcuM\\_GetExpiredWakeupEvents](#page-115-5)

• [EcuM\\_ClearWakeupEvent](#page-114-2)

• [EcuM\\_ValidateWakeupEvent](#page-122-3)

• [EcuM\\_DisableWakeupSources](#page-135-3)

• [EcuM\\_EnableWakeupSources](#page-130-3)

• [EcuM\\_StartWakeupSources](#page-136-3)

• [EcuM\\_StopWakeupSources](#page-137-2)

• [EcuM\\_SetWakeupEvent](#page-121-5)

• [EcuM\\_CheckWakeup](#page-132-2)

[Type](#page-100-4) for details.

• [EcuM\\_GetValidatedWakeupEvents](#page-115-4)

. When the WakeupRestart Sequence has

<span id="page-58-0"></span>**7.6.4 Activities in the WakeupValidation Sequence**

disable the [EcuM\\_MainFunction](#page-138-4) accordingly (see [\[2\]](#page-16-4) ).

MCU\_SetMode service of the MCU driver [7](#page-58-1)

Function can resume processing.

to hardware and/or driver implementation.

Since wakeup events can be generated unintentionally (e.g. EVM spike on CAN line),

The validation mechanism is the same for all wakeup sources. When a wakeup event occurs, the ECU is woken up from its SLEEP state and execution resumes within the

finished, the ECU Manager module will have a list of pending wakeup events to be validated (see [\[SWS\\_EcuM\\_02539\]](#page-54-0) ). The ECU Manager module then releases the BSW Scheduler and all BSW MainFunctions; most notably in this case, the EcuM Main

Implementation hint: Since SchM will be running at the end of the StartPostOS and WakeupRestart sequences, there is the possibility that the [EcuM\\_MainFunction](#page-138-4) will initiate validation for a source whose stack has not yet been initialized. The integrator should configure appropriate modes which indicate that the stack is not available and

<span id="page-58-1"></span><sup>7</sup>Actually, the first code to be executed may be an ISR, e.g. a wakeup ISR. However, this is specific

59 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

it is necessary to validate wakeups before the ECU resumes full operation.

BswM

«module» ComM

«module» Wakeup Source

NetworkHandleType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

Integration Code «module»

CanSM\_StartWakeupSource(Std\_ReturnType,

CanSM\_StopWakeupSource(Std\_ReturnType,

<span id="page-59-0"></span>NetworkHandleType)

**Figure 7.16: The WakeupValidation Sequence**

<span id="page-59-1"></span>**[SWS\_EcuM\_02566]** dThe ECU Manager module shall only invoke wakeup validation on those wakeup sources where it is required by configuration. If the validation protocol

60 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

opt Wakeup validated

loop WHILE no wakeup event has been validated AND timeout not expired

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

Start validation timeout()

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

opt No wakeup event was validated

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_EXPIRED)

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

<Module>\_CheckValidation()

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_VALIDATED)

AUTOSAR CP R20-11

«module» CanSM

is not configured (see [EcuMValidationTimeout](#page-192-0) ), then a call to [EcuM\\_SetWakeu-](#page-121-5)

<span id="page-60-1"></span>**[SWS\_EcuM\_02565]** dThe ECU Manager module shall start a validation timeout for each pending wakeup event that should be validated. The timeout shall be event-

Implementation hint for [\[SWS\\_EcuM\\_02565\]](#page-60-1): It is sufficient for an implementation to provide only one timer, which is prolonged to the largest timeout when new wakeup

**[SWS\_EcuM\_04081]** dWhen the validation timeout expires for a pending wakeup event, the [EcuM\\_MainFunction](#page-138-4) sets (OR-operation) set the bit in the internal expired

**[SWS\_EcuM\_04082]** dWhen the validation timeout expires for a pending wakeup event, the [EcuM\\_MainFunction](#page-138-4) shall invoke BswM\_EcuM\_Current\_Wakeup with an [EcuM\\_WakeupSourceType](#page-100-4) bitmask parameter with the bit corresponding to the wakeup event set and state value parameter set to ECUM\_WKSTATUS\_EXPIRED.c*()*

The BswM will be configured to monitor the wakeup validation through mode switch requests coming from the EcuM as the wakeup sources are validated or the timers expire. If the last validation timeout (see [\[SWS\\_EcuM\\_02565\]](#page-60-1) ) expires without validation then the BswM shall consider wakeup validation to have failed. If at least one of the

Pending events are validated with a call of [EcuM\\_ValidateWakeupEvent](#page-122-3) (see [\[SWS\\_EcuM\\_02829\]](#page-122-2) ). This call must be placed in the driver or the consuming stack on top of the driver (e.g. the handler). The best place to put this depends on hardware and software design. See also section [7.6.4.4](#page-62-0) Requirements for Drivers with Wakeup

If a wakeup occurs on a communication channel, the corresponding bus transceiver driver must notify the ECU Manager module by invoking [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) function. Requirements for this notification are described in

**[SWS\_EcuM\_02479]** dThe ECU Manager module shall execute the Wakeup Validation Protocol upon the [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) function call according to *Interaction of Wakeup Sources and the ECU Manager* later in this

61 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

See also [7.6.4.2](#page-61-0) Interaction of Wakeup Sources and the ECU Manager.

[pEvent](#page-121-5) shall also imply a call to [EcuM\\_ValidateWakeupEvent](#page-122-3) .c*()*

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

pending events is validated then the entire validation shall have passed.

<span id="page-60-0"></span>**7.6.4.1 Wakeup of Communication Channels**

section [5.2](#page-18-4) Peripherals with Wakeup Capability.

specific (see [EcuMValidationTimeout](#page-192-0) ).c*()*

events are reported.

Sources .

chapter.c*()*

wakeup events variable.c*()*

<span id="page-61-0"></span>**7.6.4.2 Interaction of Wakeup Sources and the ECU Manager**

module of the wakeup. The most likely modalities for this notification are:

dure shall be as follows:

e.g. for pending wakeup interrupts.

module shall invoke the validation protocolc*()*

[pEvents](#page-115-4) (see [\[SWS\\_EcuM\\_02830\]](#page-115-2) ) function.c*()*

tion timeout timer (see [\[SWS\\_EcuM\\_02829\]](#page-122-2) ).c*()*

restart the wakeup validation timeout.c*()*

validation timeout timer or one timer per wakeup source.c*()*

If only one timer is used, the following approach is proposed:

should prolong the validation timeout of that wakeup source.

<span id="page-61-1"></span>**7.6.4.3 Wakeup Validation Timeout**

The following requirements apply:

WKSTATUS\_VALIDATED.c*()*

The ECU Manager module shall treat all wakeup sources in the same way. The proce-

When a wakeup event occurs, the corresponding driver shall notify the ECU Manager

• After exiting the Halt or Poll sequences. In this scenario, the ECU Manager module invokes [EcuM\\_AL\\_DriverRestart](#page-135-1) (see [\[SWS\\_EcuM\\_02923\]](#page-135-2) ) to reinitialize of the relevant drivers, which in turn get a chance to scan their hardware

• If the wakeup source is actually in sleep mode, the driver must scan autonomously for wakeup events; either by polling or by waiting for an interrupt.

**[SWS\_EcuM\_02975]** dIf a wakeup event requires validation then the ECU Manager

**[SWS\_EcuM\_02976]** dIf a wakeup event does not require validation, the ECU Manager module shall issue a mode switch request to set the event's mode to ECUM\_

**[SWS\_EcuM\_02496]** dIf the wakeup event is validated (either immediately or by the wakeup validation protocol), the ECU Manager module shall make the information that it is a source of the current ECU wakeup through the [EcuM\\_GetValidatedWakeu-](#page-115-4)

**[SWS\_EcuM\_04004]** dThe ECU Manager Module shall either provide a single wakeup

**[SWS\_EcuM\_02709]** dThe ECU Manager module shall start the wakeup validation timeout timer when [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) is called.c*()*

**[SWS\_EcuM\_02710]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall stop the wakeup valida-

**[SWS\_EcuM\_02712]** dIf [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) is called subsequently for the same wakeup source, the ECU Manager module shall not

If [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) is called for a wakeup source that did not yet fire during the same wakeup cycle then the ECU Manager module

62 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Wakeup timeouts are defined by configuration (see [EcuMValidationTimeout](#page-192-0)).

The driver must invoke [EcuM\\_SetWakeupEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) once when the wakeup event is detected and supply a [EcuM\\_WakeupSource-](#page-100-4)[Type](#page-100-4) parameter identifying the source of the wakeup (see [\[SWS\\_EcuM\\_02165\]](#page-101-2), [\[SWS\\_EcuM\\_02166\]](#page-101-3) ) as specified in the configuration (see [EcuMWakeupSourceId](#page-193-0)

**[SWS\_EcuM\_02572]** dThe ECU Manager module shall detect wakeups that occurr

The driver must provide an API to configure the wakeup source for the SLEEP state, to enable or disable the wakeup source, and to put the related peripherals to sleep. This

If the wakeup source requires validation, this may be done by any but only by one appropriate module of the basic software. This may be a driver, an interface, a handler,

Validation is done by calling the [EcuM\\_ValidateWakeupEvent](#page-122-3) (see

**[SWS\_EcuM\_02601]** dIf the EcuM cannot determine the reset reason returned by the Mcu driver, then the EcuM set a wakeup event for default wakeup source ECUM\_

The ECU Manager module API only provides one type ([EcuM\\_WakeupSourceType](#page-100-4) , see [8.2.3](#page-100-1) [EcuM\\_WakeupSourceType](#page-100-4) ), which can describe all reasons why the ECU

**[SWS\_EcuM\_02625]** dThe ECU Manager module shall never invoke validation for the

63 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-62-0"></span>**7.6.4.4 Requirements for Drivers with Wakeup Sources**

prior to driver initialization, both from Halt/Poll or from OFF.c*()*

requirement only applies if hardware provides these capabilities.

<span id="page-62-1"></span>**7.6.5 Requirements for Wakeup Validation**

<span id="page-62-2"></span>**7.6.6 Wakeup Sources and Reset Reason**

• ECUM\_WKSOURCE\_POWER

• ECUM\_WKSOURCE\_RESET

• ECUM\_WKSOURCE\_INTERNAL\_RESET

The driver should enable the callback invocation in its initialization function.

).

or a manager.

starts or wakes up.

following wakeup sources:

[\[SWS\\_EcuM\\_02829\]](#page-122-2) ) function.

WKSOURCE\_RESET instead.c*()*

• ECUM\_WKSOURCE\_INTERNAL\_WDG

• ECUM\_WKSOURCE\_EXTERNAL\_WDG.

<span id="page-63-0"></span>**7.6.7 Wakeup Sources with Integrated Power Control**

which is under control of the system designer.

[\[SWS\\_EcuM\\_02828\]](#page-114-1) ) functions.

<span id="page-63-1"></span>**7.7 Shutdown Targets**

targets:

• Off[8](#page-63-2)

• Sleep

hardware designs.

The CAN transceiver only serves as an example.

SLEEP can be realized by a system chip which controls the MCU's power supply. Typical examples are CAN transceivers with integrated power supplies which switch

The consequence is that SLEEP looks like OFF to the ECU Manager module on this type of hardware. This distinction is rather philosophical and not of practical impor-

The practical impact is that a passive wakeup on CAN looks like a power on reset to the ECU. Hence, the ECU will continue with the STARTUP sequence after a wakeup event. Wakeup validation is required nonetheless and the system designer must consider the

• The CAN transceiver is initialized during one of the driver initialization blocks (under BswM control by default). This is configured or generated code, i.e. code

• The CAN transceiver driver API provides functions to find out if it was the CAN transceiver which started the ECU due to a passive wakeup. It is the system designer's responsibility to check the CAN transceiver for wakeup reasons and pass this information on to the ECU Manager module by using the [EcuM\\_SetWake](#page-121-5)[upEvent](#page-121-5) (see [\[SWS\\_EcuM\\_02826\]](#page-121-4) ) and EcuM\_ClearWakeupEvents (see

These principles can be applied to all wakeup sources with integrated power control.

"Shutdown Targets" is a descriptive term for all states ECU where no code is executed. They are called shutdown targets because they are the destination states where the state machine will drive to when the UP phase is left. The following states are shutdown

<span id="page-63-2"></span><sup>8</sup>The OFF state requires the capability of the ECU to switch off itself. This is not granted for all

64 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

power off at application request and switch power on upon CAN activity.

c*()*

tance.

following topics:

Note that the time at which a shutdown target is or can be determined is not necessarily the start of the shutdown. Since the BswM now controls most ECU resources, it will determine the time at which the shutdown target should be set and will set it, either directly or indirectly. The BswM must therefore ensure that, for example, the shutdown target must be changed from its default to ECUM\_STATE\_SLEEP before

In previous versions of the ECU Manager module, sleep targets were treated specially, as the sleep modes realized in the ECU depended on the capabilities of the ECU. These sleep modes depend on hardware and differ typically in clock settings or other low power features provided by the hardware. These different features are accessible through the MCU driver as so-called MCU modes (see [\[10\]](#page-16-12) ). There are also various modalities for performing a reset which are controlled, or triggered, by different

The ECU Manager module offers a facility to manage these reset modalities by to tracking the time and cause of previous resets. The various reset modalities will be

Refer to section [8.3.4](#page-109-0) Shutdown Management for the shutdown management facility's

**[SWS\_EcuM\_02188]** dNo wakeup event shall be missed in the SLEEP phase. The Halt or Poll Sequences shall not be entered if a wakeup event has occurred in the Go

**[SWS\_EcuM\_02957]** dThe ECU Manager module may define a configurable set of sleep modes (see [EcuMSleepMode](#page-189-1) ) where each mode itself is a shutdown target.c*()*

**[SWS\_EcuM\_02958]** dThe ECU Manager module shall allow mapping the MCU sleep modes to ECU sleep modes and hence allow them to be addressed as shutdown tar-

**[SWS\_EcuM\_04092]** dThe ShutdownTarget Sleep shall put the all cores into sleep.c*()*

65 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

treated as reset modes, using the same mode facitlities as sleep.

• Reset

modules:

calling [EcuM\\_GoDownHaltPoll](#page-103-5).

• Mcu\_PerformReset

interface definitions.

Sleep sequence.c*()*

<span id="page-64-0"></span>**7.7.1 Sleep**

gets.c*()*

• WdgM\_PerformReset

• Toggle I/O Pin via DIO / SPI

**[SWS\_EcuM\_04005]** dThe ECU Manager module shall define a configurable set of reset modes (see [EcuMResetMode](#page-205-2) and [EcuM\\_ResetType](#page-102-4) ), where each mode itself

**[SWS\_EcuM\_04006]** dThe ECU Manager module shall allow defining aliases for reset

**[SWS\_EcuM\_04007]** dThe ECU Manager module shall define a configurable set of reset causes (see [EcuMShutdownCause](#page-206-1) and [EcuM\\_ShutdownCauseType](#page-153-0) ). The

**[SWS\_EcuM\_04008]** dThe ECU Manager Module shall offer facilities to BSW modules

The ECU Manager module provides an optional persistent clock service which remains "active" even during sleep. It thus guarantees that an ECU will be woken up at a certain time in the future (assuming that the hardware does not fail) and provides clock

Generally, this service will be realized with timers in the ECU that can induce wakeups. In some cases, external devices can also use a regular interrupt line to periodically wake the ECU up, however. Whatever the mechanism used, the service uses one

66 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

services for long-term activities (i.e. measured in hours to days, even years).

is a shutdown target. The set will minimally contain targets for

<span id="page-65-0"></span>**7.7.2 Reset**

c*()*

• Mcu\_PerformReset

• WdgM\_PerformReset

targets (See EcuM180\_Conf).c*()*

set shall minimally contain targets for

• WdgM detected a failure

• DCM requests shutdownI

• Record a shutdown cause

• Get a set of recent shutdown causes

See also section [8.3.4](#page-109-0) Shutdown Management.

and the time of the reset.c*()*

<span id="page-65-1"></span>**7.8 Alarm Clock**

wakeup source privately.

and SW-Cs to

c*()*

• ECU state machine entered a shutdown state

• Toggle I/O Pin via DIO / SPI

The ECU Manager module maintains a master alarm clock whose value determines the time at which the ECU will be woken up. Moreover the ECU manager manages an

Note that the alarm wakeup mechanisms are only relevant to the SLEEP phase. SW-Cs and BSW modules can set and retrieve alarm values during the UP phase (and only during the UP phase), which will be respected during the SLEEP phase, however.

Compared to other timing/wakeup mechanisms that could be implemented using general ECU Manager module facilities, the Alarm Clock service will not initiate the WakeupRestart Sequence until the timer expires. When the ECU Module detects that its timer has caused a wakeup event, it increments its timer and returns immediately to

<span id="page-66-2"></span>**[SWS\_EcuM\_04069]** dWhen the Alarm Clock service is present (see [EcuMAlarm-](#page-196-0)[ClockPresent](#page-196-0) ) the EcuM Manager module shall maintain an EcuM clock whose

**[SWS\_EcuM\_04086]** dThe EcuM clock shall track time in the UP and SLEEP phases.c

**[SWS\_EcuM\_04087]** dHardware permitting, the EcuM clock time shall not be reset by

**[SWS\_EcuM\_04088]** dThere shall be one and only one wakeup source assigned to

SW-Cs and BSW modules can each maintain an alarm clock (user alarm clock). Each user alarm clock (see [EcuMAlarmClock](#page-201-1) ) is associated with an [EcuMAlarm-](#page-202-0)

**[SWS\_EcuM\_04070]** dEach EcuM User shall have at most one user alarm clock.c*()*

**[SWS\_EcuM\_04071]** dAn EcuM User shall not be able to set the value of another

**[SWS\_EcuM\_04072]** dThe ECU Manager module shall set always the master alarm

This means as well that when an EcuM User issues an abort on its alarm clock and that user alarm clock determines the current master alarm clock value, the ECU Manager module shall set the master alarm clock value to the next earliest user alarm clock

<span id="page-66-1"></span>**[SWS\_EcuM\_04073]** dOnly authorized EcuM Users can set the EcuM clock time (see

67 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

internal clock, the EcuM clock, which is used to compare with the master alarm.

sleep unless the clock time has exceeded the alarm time.

time shall be the time in seconds since battery connect.c*()*

the EcuM Clock (see [EcuMAlarmWakeupSource](#page-197-0) ).c*()*

[ClockUser](#page-202-0) which identifies the respective SW-C or BSW module.

clock value to the value of the earliest user alarm clock value.c*()*

*()*

an ECU reset.c*()*

user's alarm clock.c*()*

value.

<span id="page-66-0"></span>**7.8.1 Alarm Clocks and Users**

[EcuMSetClockAllowedUsers](#page-207-0) ).c*()*

Rationale for [\[SWS\\_EcuM\\_04073\]](#page-66-1): Generally EcuM Users shall not be able to set the EcuM clock time. The EcuM clock time can be set to an arbitrary time to allow testing

**[SWS\_EcuM\_04089]** dIf the underlying hardware mechanism is tick based, the ECUM

The [EcuM\\_MainFunction](#page-138-4) increments the EcuM clock during the UP Phase. It uses standard OS mechanisms (alarms / counters) to derive its time. Note the difference in granularity between the counters and EcuM time, which is measured in seconds

There are two alternatives to increment the EcuM clock during sleep depending on

Within the Halt Sequence (see [7.5.2](#page-48-1) Activities in the Halt Sequence) the GPT Driver must be put in to a GPT\_MODE\_SLEEP to only configure those timer channels required for the time base. It also requires the GPT to enable the timer based wakeup channel using the Gpt\_EnableWakeup API. Preferably the Gpt\_StartTimer API will be set to 1 sec but if this value is not reachable the EcuM will need to be woken up more often to accumulate several timer wakeups until 1 sec has been accumulated to incre-

Within the Poll Sequence (see [7.5.3](#page-51-0) Activities in the Poll Sequence) the EcuM clock can be periodically updated during the [EcuM\\_SleepActivity](#page-131-2) function using the [EcuM\\_-](#page-119-2) [SetClock](#page-119-2) function, assuming a notion of time is still available. The clock must only be

In both situations after the clock has been incremented during Sleep the ECU Manager module must evaluate if the master alarm has expired. If so the BswM will initiate a full

<span id="page-67-3"></span>**[SWS\_EcuM\_04009]** dWhen leaving the Sleep state the ECU Manager Module will abort any active user alarm clock and the master alarm clock. This means that both clock induced and wakeups due to other events will result in clearing all alarms.c*[\(SRS\\_-](#page-25-6)*

68 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

which sleep mode was selected (EcuMSleepModeSuspend parameter)

alarms that take days to expire.

shall "correct" the time accordinglyc*()*

<span id="page-67-1"></span>**7.8.2.1 EcuM Clock Time in the UP Phase**

<span id="page-67-2"></span>**7.8.2.2 EcuM Clock Time in the Sleep Phase**

incremented when 1 sec of time has been accumulated.

startup or set the ECU in Sleep again.

<span id="page-67-0"></span>**7.8.2 EcuM Clock Time**

([\[SWS\\_EcuM\\_04069\]](#page-66-2) ).

ment the clock value.

*[ModeMgm\\_09187\)](#page-25-6)*

<span id="page-68-1"></span>**[SWS\_EcuM\_04010]** dUser alarms and the master alarm shall be cancelled during the StartPreOS Sequence, in the WakeupRestart Sequence and the OffPreOS Se-

A partition can be seen as an independent section that is mapped on one core. So every core (both in single and in multi core architectures) contains at least one but also can contain arbitrary numbers of partitions. But no partition can span over more than

The BSW modules can be distributed over different partitions and therefore over different cores. Some BSW modules as the BswM have to be included into every partition. Other modules like the OS or the EcuM have be included into one partition per core.

<span id="page-68-2"></span>**Figure 7.17: Partitions inside an ECU**

In a multi core architecture the EcuM has to be distributed in a way, that one instance

There is one designated master core in which the boot loader starts the master Ecu M via [EcuM\\_Init](#page-104-3). The master EcuM starts some drivers, determines the Post Build

Each EcuM now starts the core local OS and all core local BswMs (in every partition

69 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

configuration and starts all remaining cores with all their satellite EcuMs.

The distribution of BSW modules onto different partitions was introduced.

quence.c*[\(SRS\\_ModeMgm\\_09188\)](#page-25-7)*

An example is shown in Figure [7.17.](#page-68-2)

<span id="page-68-0"></span>**7.9 MultiCore**

one core.

per core exists.

resides exactly one BswM).

If the same image of EcuM is executed on every core of the ECU, the ECU Manager's behavior has to differ on the different cores. This can be accomplished by the ECU Manager by testing first whether it is on a master or a slave core and act appropriately.

The ECU Manager module supports the same phases on a MultiCore ECU as are

If safety mechanisms are used, The ECU State Manager has to run with full trust level.

This section uses previous ECU Manager terms for various ECU states, notably Run/ PostRun. With flexible ECU management, the system integrator determines the ECU's states' names and semantics. Methods to ensure a de-initialization phase must be

There is one explicit master core. Which core the master core is, is determined by the boot loader. The EcuM of the master core gets started as first BSW module and

When these are started, it initializes together with each satellite EcuM the core local

On every slave core, one satellite EcuM has to run. If a core contains more than one

This section discusses the general mechanisms with which BSW can communicate over cores. It presupposed general knowledge of the SchM, which is described and

The Operating System provides a basic mechanism for synchronizing the starts of the operating systems on the master and slave cores. The Scheduler Manager provides basic mechanisms for communication of BSW modules across partition boundaries. One BSW Mode Manager per core is responsible for starting and stopping the RTE.

70 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

available on conventional ECUs (i.e. STARTUP, UP, SHUTDOWN and SLEEP).

upheld, however. The names used here are therefore not normative.

<span id="page-69-0"></span>**7.9.1 Master Core**

OS and BswM.

<span id="page-69-1"></span>**7.9.2 Slave Core**

specified in the RTE.

<span id="page-69-3"></span>**7.9.3.1 BSW Level**

performs initialization actions.

Then is starts all other cores with all other EcuMs.

partition, only on EcuM per core has to exist.

<span id="page-69-2"></span>**7.9.3 Master Core - Slave Core Signalling**

Refer to the Guide to Mode Management [23] for a more complete description of the solution approaches and for a discussion of the considerations in choosing between

Before calling ShutdownAllCores, the "master" ECU Manager Module must start the shutdown of all "slave" ECU Manager Modules and has to wait until all modules have de-initialized the BSW modules for which they are responsible and successfully

Therefore the master ECU Manager Module sets a shutdown flag which can be read by all slave modules. The EcuM activates afterwards tasks for every configured slave core. The slave modules read the flag inside the main routine and shutdown if requested. The task name is "EcuM\_SlaveCore<X>\_Task", where X is a number. The task need to be configured by the integrator. The number of tasks which need to be activated can be calculated by counting the instances of EcuMPartitionRef minus one, because one

Example: Three instances of EcuMPartitionRef are configured. Then during call of [EcuM\\_GoDownHaltPoll](#page-103-5)() "EcuM\_SlaveCore1\_Task" and "EcuM\_SlaveCore2\_Task" would be started. The slave modules read the flag inside the main routine and shut-

The Operating System extends the OSEK SetEvent function across cores. A task on one core can wait for an event set on another core. Figure 18 illustrates how this applies to the problem of synchronizing the cores before calling ShutdownAllCores (whereby the de-initialization details have been omitted). The Set/WaitEvent functions accept a bitmask which can be used to indicate shutdown-readiness on the individual slave cores. Each SetEvent call from a "slave" ECU Manager module will stop the "master" ECU Manager module's wait. The "master" ECU Manager module must therefore track the state of the individual slave cores and set the wait until all cores

The WaitEvent() function can be replaced by a GetEvent() loop if the caller already has

71 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-70-0"></span>**7.9.3.2 Example for Shutdown Synchronization**

EcuMFlexPartionRef is used for the master.

them.

shutdown.

down if requested.

have registered their readiness.

taken a resource or spinlock.

«module» Slave n: SchM

- 

-

 

 

 

alt loop until all cores done

[resource or spinlock already taken]

GetEvent(Mask)

WaitEvent(Mask)

<span id="page-71-0"></span>ShutdownAllCores(StatusType)

The behavior of this function on slave cores is implementation specific.

**Figure 7.18: Master / Slave Core Shutdown Synchronization (this is an example)**

Note: Figure [7.18](#page-71-0) is an example of the logical control flow on the master core. The API [EcuM\\_GoDownHaltPoll](#page-103-5) needs to be offered on every core managed by the EcuM.

Integration note: If synchronization between master and slave cores is achieved by means SetEvent/WaitEvent, then [EcuM\\_GoDownHaltPoll](#page-103-5) will be called by the

72 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

«module» Master: EcuM

«module» :BswM

EcuM\_GoDownHaltPoll (Std\_ReturnType, EcuM\_UserType)

 

Master Core Slave Core n

-

- 

-

 

 

 

 

SetEvent(TaskId, Mask)

 

EcuM\_MainFunction()

«module» Master: McOs

«module» Slave n: EcuM AUTOSAR CP R20-11

«module» :McOs

BswM in the context of its main function task (deferred processing of mode arbitration).

From the hardware perspective, it is possible that wakeup interrupts could occur on all cores. Then the whole ECU gets woken up and the EcuM running on that processes

**[SWS\_EcuM\_04011]** dThe [EcuM\\_MainFunction](#page-138-4) shall run in all EcuM instances.c*()*

**[SWS\_EcuM\_04012]** dEach instance of the ECU Manager module shall process the

As in the single-core case, the BswM (as configured by the integrator) has the responsibility for controlling ECU resources, establishing that the local core can be powered down or halted as well as de-initializing the appropriate applications and BSW before

The ECU Manager module functions nearly identically on all cores. That is, as for the single-core case, the ECU Manager module performs the steps specified for Startup; most importantly starting the OS, initializing the SchM and starting the core local

The master EcuM activates all slave cores after calling InitBlock 1 and doing the reset / wakeup housekeeping. After being activated, the slave cores execute their startup

**[SWS\_EcuM\_04146]** dIf [EcuMEcucCoreDefinitionRef](#page-188-0) is missing then the initial-

Note: If you need to initialize a module on multiple cores you have to add the module for each core to the specific initialization list. Please be aware that in such cases the init() function might be called in parallel from different cores and init() functions are

After each EcuM has called StartOs on its core, the OS synchronizes the cores before executing the core-individual startup hooks and synchronizes the cores again before

StartPostOS is executed on each core and the SchM is initialized on each core. All

73 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

This additionally requires that the main function task is an extended task.

<span id="page-72-0"></span>**7.9.4 UP Phase**

the wakeup event.

wakeup events of its core.c*()*

<span id="page-72-1"></span>**7.9.5 STARTUP Phase**

BswMs.

handing control over to the EcuM of its core.

routines, which call [EcuM\\_Init](#page-104-3) on their core.

normally defined to be non-reentrant.

executing the first tasks on each core.

core local BswMs are initialized by each EcuM.

One BswM on every partition has to start the RTE for that core.

ization call shall only be performed on the master core.c*()*

**[SWS\_EcuM\_04093]** dThe ECU Manager module shall start the SchM and the OS on

**[SWS\_EcuM\_04014]** dThe ECU Manager module shall call BswM\_Init for all core

74 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

local BswMs on the master and all slave cores.c*()*

<span id="page-73-0"></span>**7.9.5.1 Master Core STARTUP**

**[SWS\_EcuM\_04015]** d

every core.c*()*

«module» Os

«module» Mcu

- 

EcuM\_SelectShutdownTarget(Std\_ReturnType, EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

Mcu\_GetResetReason(Mcu\_ResetType)

Mcu\_GetResetReason()

Map reset reason to wakeup

source()

EcuM\_LoopDetection()

StartOS(ECUM\_DEFAULT\_APP\_MODE)

StartCore(CoreIdType, StatusType\*\*)

**Figure 7.19: Master Core StartPreOS Sequence**

75 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 -

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

EcuM\_AL\_DriverInitOne()

Check consistency of configuration

- 

-

GetCoreID(CoreIdType)

Integration Code «module»

«module» EcuM

EcuM\_ConfigType\*)

opt Configuration data inconsistent

data()

EcuM\_DeterminePbConfiguration(const

EcuM\_AL\_DriverInitZero()

loop FOR all configured cores

**[SWS\_EcuM\_04016]** d

*()*

AUTOSAR CP R20-11

McOs

«module» BswM

«module» SchM

GetCoreID(CoreIdType)

**Figure 7.20: Master Core StartPostOS Sequence**

**[SWS\_EcuM\_04145]** dThe EcuM [EcuM\\_AL\\_DriverInitZero](#page-125-2) and [EcuM\\_AL\\_-](#page-126-2) [DriverInitOne](#page-126-2) functions shall be called by the [EcuM\\_Init](#page-104-3) function on each core. The implementation of these callout functions shall ensure that only those MCAL mod-

76 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

BswM\_Init(const BswM\_ConfigType \*)

«module» EcuM

*()*

loop over every BswM running in this core

<span id="page-75-0"></span>**7.9.5.2 Slave Core STARTUP**

**[SWS\_EcuM\_04017]** d

SchM\_StartTiming(const SchM\_ConfigType\*)

ules are initialized that run on the currently active core.c*()*

SchM\_Init(const SchM\_ConfigType\*)

SchM\_Start(): Std\_ReturnType AUTOSAR CP R20-11

«module» McOs

«module» Os

- 

- 

 -

-

Integration Code

**Figure 7.21: Slave Core StartPreOS Sequence**

77 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

opt Configuration data inconsistent

**[SWS\_EcuM\_04018]** d

*()*

StartOS(ECUM\_DEFAULT\_APP\_MODE)

EcuM\_AL\_DriverInitOne(const EcuM\_ConfigType\*)

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

EcuM\_DeterminePbConfiguration(EcuM\_ConfigType\*)

EcuM\_AL\_DriverInitZero()

GetCoreID(CoreIdType)

AUTOSAR CP R20-11

«module» McOs

«module» BswM

«module» SchM

BswM\_Init(const BswM\_ConfigType \*)

SchM\_Init(const SchM\_ConfigType\*)

SchM\_StartTiming()

not supported. All cores are shut down simultaneously.

to the other BswMs to indicate their readiness to shut down.

GetCoreID(CoreIdType)

**Figure 7.22: Slave Core StartPostOS Sequence**

Individual core shutdown (i.e. while the rest of the ECU continues to run) is currently

When the ECU shall be shut down, the master ECU Manager module calls ShutdownAllCores rather than somehow calling ShutdownOS on the individual cores. The

Since the master core could issue the ShutdownAllCores before all slave cores are finished processing, the cores must be synchronized before entering SHUTDOWN.

The BswM (which is distributed over all partitions) ascertains that the ECU should be shut down and synchronizes with each BwsM in the ECU. All BswMs induce deinitialization of all the partition's BSWs, SWCs and CDDs and send appropriate signals

78 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ShutdownAllCores stops the OS on all cores and stops all cores as well.

«module» EcuM

loop over every BswM running in this core

<span id="page-77-0"></span>**7.9.6 SHUTDOWN Phase**

*()*

SchM\_Start(): Std\_ReturnType AUTOSAR CP R20-11

«module» McOs

For a shutdown of the ECU, the BswM (which lies in the same partition of the master EcuM) ultimately calls GoOff on the master core which distributes that request to all slave cores. The "master" EcuM de-initializes the BswM, and the SchM. The EcuMs on the slave cores de-initialize their SchM and BswM and then send a signal to indicate that the core is ready for ShutdownOS (again, see section section 7.9.3 Master Core -

The master EcuM waits for the signal from each slave core EcuM and then initiates shutdown as usual on the master core (the master EcuM calls ShutdownAllCores,

79 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Slave Core Signalling for details).

and the ECU is put to bed with the global shutdown hook)

«module» SchM

«module» BswM

GetCoreID(CoreIdType)

<span id="page-79-0"></span>**7.9.6.1 Master Core SHUTDOWN**

loop over every BswM running in this core

EcuM\_OnGoOffOne()

Integration Code

BswM\_Deinit()

«module» EcuM

opt Pending wakeup events?

loop FOR all configured cores

-

 

-

 

ShutdownAllCores(StatusType)

**Figure 7.23: Master Core OffPreOS Sequence**

80 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

WaitEvent(Mask)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

SchM\_Deinit()

EcuM\_SelectShutdownTarget(Std\_ReturnType,

AUTOSAR CP R20-11

«module» McOs

**[SWS\_EcuM\_04020]** d

EcuM

alt Shutdown Target

[Reset]

[Off]

*()*

«module» Integration Code

EcuM\_AL\_SwitchOff()

EcuM\_AL\_Reset(EcuM\_ResetType)

EcuM\_OnGoOffTwo()

GetCoreID(CoreIdType)

**Figure 7.24: Master Core OffPostOS Sequence**

81 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

AUTOSAR CP R20-11

«module» McOs

«module» :SchM

<span id="page-81-0"></span>**7.9.6.2 Slave Core SHUTDOWN**

loop over every BswM running in this core

**[SWS\_EcuM\_04022]** d

EcuM\_OnGoOffOne()

Integration Code «module»

SchM\_Deinit()

BswM\_Deinit()

BswM

GetCoreID(CoreIdType)

SetEvent(TaskId, Mask)

**Figure 7.25: Slave Core OffPreOS Sequence**

82 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

AUTOSAR CP R20-11

«module» McOs

Integration Code

GetCoreID(CoreIdType)

**Figure 7.26: Slave Core OffPostOS Sequence**

When the shutdown target Sleep is requested, all cores are put to sleep simultaneously. The MCU must issue a halt for each core. As task timing and priority are local to a core in the OS, neither the scheduler nor the RTE must be synchronized after a halt. Because the master core could issue the MCU halt before all slave cores are finished

The BswMs ascertain that sleep should be initiated and distribute an appropriate ECU mode to each core. The BSWs, SWCs and CDDs on the slave cores must be informed by their partition local BswM, de-initialize appropriately and send appropriate mode

If the ECU is put to sleep, the "halt"s must be synchronized so that all slave cores are halted before the master core computes the checksum. The ECU Manager module on the master core uses the same "signal" mechanism as for synchronizing cores on Go

Similarly, the ECU Manager module on the master core must validate the checksum

83 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

processing, the cores must be synchronized before entering GoHalt.

requests to the BswM to indicate their readiness.

before releasing the slave cores from the "halt" state

EcuM\_OnGoOffTwo()

«module» EcuM

*()*

Off.

<span id="page-82-0"></span>**7.9.7 SLEEP Phase**

AUTOSAR CP R20-11

«module» McOs

Integration Code «module»

GetCoreID(CoreIdType)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 7.27: Master Core GoSleep Sequence**

84 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

:BswM

<span id="page-83-0"></span>**7.9.7.1 Master Core SLEEP**

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

**[SWS\_EcuM\_04023]** d

«module» EcuM

*()*

<span id="page-83-1"></span>**[SWS\_EcuM\_04024]** d

AUTOSAR CP R20-11

«module» Os

«Peripheral» Wakeup Source

Integration Code «module»

«module» Wakeup Source

 

 - 

Return from interrupt()

Interrupt()

-

 

«module» Mcu

HALT

«module» Os

Wait for all SlaveCores to be ready to

Mcu\_SetMode(Mcu\_ModeType)

Activate PLL()

«module» EcuM

EcuM\_GenerateRamHash()

sleep()

DisableAllInterrupts()

- 

Mcu\_SetMode(Mcu\_ModeType)

BswM\_EcuM\_CurrentWakeup(Sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.28: Master Core Halt Sequence** 85 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

Signal all SlaveCores to continue()

[EcuM\_AlarmClock only pending event AND Alarm not expired]

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

opt RAM check failed

alt AlarmClock Service Present

EcuM\_CheckRamHash(uint8)

EcuM\_GenerateRamHash()

EcuM\_ErrorHook(uint16)

alt Validation Needed

[Yes]

[No]

AUTOSAR CP R20-11

:BswM

«module» Wakeup Source

 

" #
-

! -

c*[\(SRS\\_ModeMgm\\_09239\)](#page-26-1)*

Integration Code «module»

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

BswMEcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.29: Master Core Poll Sequence**

86 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

«module» Os

Mcu

-- -

<Module>\_CheckWakeup()

**[SWS\_EcuM\_04025]** d

loop WHILE no pending/validated events

opt Wakeup detected

alt [Yes]

[No]

*()*

loop FOR all wakeup sources that need polling

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SleepActivity()

Signal SlaveCores to continue()

**[SWS\_EcuM\_04026]** d

EnableAllInterrupts()

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

«module» EcuM

AUTOSAR CP R20-11

«module» :BswM

\$

«module» Os

Integration Code

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

**Figure 7.30: Master Core WakeupRestart Sequence**

87 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_AL\_DriverRestart()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

«module» EcuM

*()*

<span id="page-86-0"></span>**7.9.7.2 Slave Core SLEEP**

**[SWS\_EcuM\_04027]** d

AUTOSAR CP R20-11

«module» Mcu

«module» :BswM

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

GetCoreID(CoreIdType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 7.31: Slave Core GoSleep Sequence**

88 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

*()*

**[SWS\_EcuM\_04028]** d

AUTOSAR CP R20-11

«module» Os

«Peripheral» Wakeup Source

Integration Code «module»

«module» Os

Signal MasterCore that Slave is ready to sleep()

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup()

Mcu\_SetMode()

EnableAllInterrupts()

Wait for MasterCore to continue()

«module» Mcu

HALT

BswM\_EcuM\_CurrentState(ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(Sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.32: Slave Core Halt Sequence**

89 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

alt Validation Needed

[Yes]

[No]

**[SWS\_EcuM\_04029]** d

*()*

Wakeup Source

Interrupt()

Return from interrupt()

AUTOSAR CP R20-11

c

«module» :BswM

«module» Wakeup Source

 

-

#

!

c

«module» Mcu

> -- -

"
-

«module» EcuM

loop WHILE no pending/validated events

opt Wakeup detected

alt [Yes]

[No]

*()*

**[SWS\_EcuM\_04030]** d

loop FOR all wakeup sources that need polling

EcuM\_SleepActivity()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Wait for signal from MasterCore to continue()

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

Integration Code «module»

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

DisableAllInterrupts()

Os

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup()

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.33: Slave Core Poll Sequence**

90 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

AUTOSAR CP R20-11

«module» BswM

«module» Os

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

**Figure 7.34: Slave Core WakeupRestart Sequence**

**[SWS\_EcuM\_03018]** dThe definition of the internal behavior of the the ECU Manager module shall be as follows. This detailed description is only needed for the configura-

91 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» EcuM

*()*

<span id="page-90-0"></span>**7.9.8 Runnables and Entry points**

InternalBehavior EcuStateManager {

RunnableEntity SelectShutdownTarget symbol "EcuM\_SelectShutdownTarget" canbeInvokedConcurrently = TRUE RunnableEntity GetShutdownTarget

// Runnable entities of the EcuStateManager

<span id="page-90-1"></span>**7.9.8.1 Internal behavior**

tion of the local RTE.

AUTOSAR CP R20-11

«module» Mcu

symbol "EcuM\_GetShutdownTarget" canbeInvokedConcurrently = TRUE RunnableEntity GetLastShutdownTarget symbol "EcuM\_GetLastShutdownTarget" canbeInvokedConcurrently = TRUE RunnableEntity SelectShutdownCause symbol "EcuM\_SelectShutdownCause" canbeInvokedConcurrently = TRUE RunnableEntity GetShutdownCause symbol "EcuM\_GetShutdownCause" canbeInvokedConcurrently = TRUE RunnableEntity SelectBootTarget symbol "EcuM\_SelectBootTarget" canbeInvokedConcurrently = TRUE

RunnableEntity GetBootTarget symbol "EcuM\_GetBootTarget" canbeInvokedConcurrently = TRUE RunnableEntity SetRelWakeupAlarm symbol "EcuM\_SetRelWakeupAlarm" canbeInvokedConcurrently = TRUE RunnableEntity SetAbsWakeupAlarm symbol "EcuM\_SetAbsWakeupAlarm" canbeInvokedConcurrently = TRUE RunnableEntity AbortWakeupAlarm symbol "EcuM\_AbortWakeupAlarm" canbeInvokedConcurrently = TRUE

RunnableEntity GetCurrentTime symbol "EcuM\_GetCurrentTime" canbeInvokedConcurrently = TRUE

RunnableEntity GetWakeupTime symbol "EcuM\_GetWakeupTime" canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

// Port present for each user. There are NU users

PortArgument {port=SR000, value.type=EcuM\_UserType,

value.value=EcuMUser[0].User }

92 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

RunnableEntity SetClock symbol "EcuM\_SetClock"

RunnableEntity RequestRUN symbol "EcuM\_RequestRUN"

RunnableEntity ReleaseRUN symbol "EcuM\_ReleaseRUN"

RunnableEntity RequestPOSTRUN symbol "EcuM\_RequestPOST\_RUN" canbeInvokedConcurrently = TRUE

RunnableEntity ReleasePOSTRUN symbol "EcuM\_ReleasePOST\_RUN" canbeInvokedConcurrently = TRUE

SR000.RequestRUN -> RequestRUN SR000.ReleaseRUN -> ReleaseRUN

SR000.RequestPOSTRUN -> RequestPOSTRUN SR000.ReleasePOSTRUN -> RequestPOSTRUN

(...)

};

c*()*

SRnnn.RequestRUN -> RequestRUN SRnnn.ReleaseRUN -> ReleaseRUN

SRnnn.RequestPOSTRUN -> RequestPOSTRUN SRnnn.ReleasePOSTRUN -> RequestPOSTRUN

PortArgument {port=SRnnn, value.type=EcuM\_UserType,

shutDownTarget.GetShutdownTarget -> GetShutdownTarget

shutDownTarget.GetShutdownCause -> GetShutdownCause bootTarget.SelectBootTarget -> SelectBootTarget

alarmClock.SetRelWakeupAlarm-> SetRelWakeupAlarm alarmClock.SetAbsWakeupAlarm -> SetAbsWakeupAlarm alarmClock.AbortWakeupAlarm -> AbortWakeupAlarm alarmClock.GetCurrentTime -> GetCurrentTime alarmClock.GetWakeupTime -> GetWakeupTime

bootTarget.GetBootTarget -> GetBootTarget

alarmClock.SetClock -> SetClock

<span id="page-92-0"></span>**7.10 EcuM Mode Handling**

modes RUN and POST\_RUN optionally.

ArchitecturalComponentsofECUModeHandling

value.value=EcuMUser[nnn].User }

shutDownTarget.SelectShutdownTarget -> SelectShutdownTarget

shutDownTarget.GetLastShutdownTarget -> GetLastShutdownTarget shutDownTarget.SelectShutdownCause -> SelectShutdownCause

The ECU State Manager provides interfaces for SW-Cs to request and release the

EcuMFlex arbitrates the requests and releases made by SW-Cs and propagates the result to BswM. The cooperation between EcuM and BswM is necessary as only the BswM can decide when a transition to a different mode can be made. Due to the fact that the EcuM does not have an own state machine, the EcuM relies on the state transitions made by BswM. Therefore the EcuM does not request a state. Furthermore it notifies the BswM about the current arbitration of all requests. And the BswM is

notified when the RTE has executed all Runnables belonging to a certain mode.

93 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-93-5"></span>**Figure 7.35: Architectural Components of ECU Mode Handling**

<span id="page-93-0"></span>**[SWS\_EcuM\_04115]** dECU Mode Handling shall be applied when [EcuMModeHan-](#page-196-1)

<span id="page-93-1"></span>**[SWS\_EcuM\_04116]** dWhen the BswM sets a state of the EcuM by [EcuM\\_SetState](#page-106-4), the EcuM shall indicate the corresponding mode to the RTE.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

<span id="page-93-2"></span>**[SWS\_EcuM\_04117]** dWhen the last RUN request has been released, ECU State Manager module shall indicate this to BswM using the API BswM\_EcuM\_- RequestedState(ECUM\_STATE\_APP\_RUN, ECUM\_RUNSTATUS\_RELEASED).c

If a SW-C needs post run activity during POST\_RUN (e.g. shutdown preparation), then it must request POST\_RUN before releasing the RUN request. Otherwise it is not

<span id="page-93-3"></span>**[SWS\_EcuM\_04118]** dWhen the ECU State Manager is not in the state which is requested by a SWC, it shall inform BswM about requested states using the BswM\_-

POST\_RUN state provides a post run phase for SW-C's and allows them to save im-

**[SWS\_EcuM\_04144]** dWhen the first RUN or POST\_RUN request has been received, ECU State Manager module shall indicate this to BswM using BswM\_EcuM\_Request-

<span id="page-93-4"></span>**[SWS\_EcuM\_04119]** dWhen the last POST\_RUN request has been released, ECU State Manager module shall indicate this to BswM using the API BswM\_EcuM\_RequestedState(ECUM\_STATE\_APP\_POST\_RUN, ECUM\_RUNSTATUS\_RELEASED).c

94 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

edState(ECUM\_STATE\_APP\_RUN, ECUM\_RUNSTATUS\_REQUESTED).c*()*

guaranteed that this SW-C will get a chance to run its POST\_RUN code.

Figure [7.35](#page-93-5) illustrates the architectural components of ECU Mode Handling.

[dling](#page-196-1) is configured to true.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

EcuM\_RequestedState API.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

portant data or switch off peripherals.

Hint: To prevent, that the mode machine instance of ECU Mode lags behind and the states EcuM and the RTE get out of phase, the EcuM can use acknowledgement feed-

Note that EcuM only requests Modes from and to RUN and POST\_RUN, the SLEEP Mode has to be set by BswM, as the EcuM has no information about when this Mode

STARTUP Initial value. Set by Rte when

Rte\_Start() has been called.

switches to this Mode.

available.

DOWN.

**Table 7.8: EcuM Modes**

**[SWS\_EcuM\_04143]** dEcuM shall notify BswM about the current State by calling the interface BswM\_EcuM\_CurrentState(EcuM\_StateType State). A new state shall be set by EcuM when RTE has given its feedback via the acknowledgement port.c*()*

The Bootloader is not part of AUTOSAR. Still, the application needs an interface to activate the bootloader. For this purpose, two functions are provided: [EcuM\\_Select-](#page-120-4)

95 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

As soon as all necesseray BSW modules are inistialized, BswM

EcuM requests POST\_RUN, when no RUN requests are

EcuM requests SLEEP Mode when no RUN and POST\_RUN requests are available and Shutdown Target is set to SLEEP.

EcuM requests SHUTDOWN Mode when no RUN and POST\_ RUN requests are available and Shutdown Target is set to SHUT-

**State Description**

back for the mode switch notification.

RUN

POST\_RUN

SHUTDOWN

SLEEP

<span id="page-94-0"></span>**7.11 Advanced Topics**

<span id="page-94-1"></span>**7.11.1 Relation to Bootloader**

[BootTarget](#page-120-4) and [EcuM\\_GetBootTarget](#page-120-5) .

can be entered.

Reset

standardized.

tialization.

*()*

<span id="page-95-2"></span>**7.12 ErrorHook**

Boot Menu

image depending on the selected boot target.

<span id="page-95-0"></span>**7.11.2 Relation to Complex Drivers**

wakeup events specified in this document.

<span id="page-95-1"></span>**7.11.3 Handling Errors during Startup and Shutdown**

occur during initialization, e.g. values returned by init functionsc*()*

Boot Target

**Figure 7.36: Selection of Boot Targets**

Bootloader, system supplier bootloader and application are separate program images, which in many cases even can be flashed separately. The only way to get from one image to another is through reset. The boot menu will branch into the one or other

If a complex driver handles a wakeup source, it must follow the protocol for handling

**[SWS\_EcuM\_02980]** dThe ECU Manager module shall ignore all types of errors that

Initialization is a configuration issue (see [EcuMDriverInitListZero](#page-185-2) , [EcuM-](#page-184-1)[DriverInitListOne](#page-184-1) and [EcuMDriverRestartList](#page-185-3) ) and therefore cannot be

BSW modules are responsible themselves for reporting errors occurring during their initialization directly to the DEM module or the DET module, as specified in their SWSs. The ECU Manager module does not report the errors. The BSW module is also responsible for taking any special measures to react to errors occurring during their ini-

<span id="page-95-3"></span>**[SWS\_EcuM\_04033]** dIn the unrecoverable error situations defined in the first column of Table in [\[SWS\\_EcuM\\_04032\]](#page-96-2), the ECU Manager module shall call the [EcuM\\_Er](#page-124-3)[rorHook](#page-124-3) callout with the parameter value set to the corresponding related error code.c

96 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

AUTOSAR CP R20-11

Bootloader

SS Bootloader

Application

Clarification to [\[SWS\\_EcuM\\_04033\]](#page-95-3): EcuM shall assume that the [EcuM\\_ErrorHook](#page-124-3)

Clarification to [\[SWS\\_EcuM\\_04033\]](#page-95-3): In case a Dem error is needed, it is integrator's responsibility to define a strategy to handle it (e.g.: As EcuM does not directly call Dem,

**[SWS\_EcuM\_04139]** dIf an OS function call fails and no other fault reaction is defined, the EcuM shall not change the requested state. In such cases an error reporting via

Note: The exact error code used when calling [EcuM\\_ErrorHook](#page-124-3) depends on the OS

Section "Error Handling" of the document [\[6\]](#page-16-8) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five

Based on this foundation, the following section specifies particular errors arranged in

AUTOSAR BSW modules normally report their errors to Det (development errors) or

If a reporting of errors to Dem/Det is needed the user can perform these actions in the

The following subchapters contains all error codes which might be reported from the

*Type of error Related error code Error value* Multiple requests by the same user were detected ECUM\_E\_MULTIPLE\_RUN\_REQUESTS Assigned by

A service was called prior to initialization ECUM\_E\_UNINIT Assigned by

5

97 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ECUM\_E\_SERVICE\_DISABLED Assigned by

The EcuM handles errors differently and does not report its errors to Dem/Det.

EcuM (besides those individual error codes defined by the integrator).

will not return (integrator's code).

<span id="page-96-0"></span>**7.13 Error classification**

the respective subsections below.

Dem (production errors).

[EcuM\\_ErrorHook](#page-124-3) .

<span id="page-96-1"></span>**7.13.1 Development Errors**

A function was called which was disabled by

<span id="page-96-2"></span>**[SWS\_EcuM\_04032]** d

configuration

set the Dem error after a reset recovery).

[EcuM\\_ErrorHook](#page-124-3) shall be performed.c*()*

error types which may occur in BSW modules.

function and their return value and is not standardized.

AUTOSAR CP R20-11

Implementation

Implementation

Implementation

ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE Assigned by

ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE Assigned by

ECUM\_E\_MISMATCHED\_RUN\_RELEASE Assinged by

4 *Type of error Related error code Error value*

The initialization failed ECUM\_E\_INIT\_FAILED Assigned by

A parameter was invalid (unspecific) ECUM\_E\_INVALID\_PAR Assigned by

A invalid pointer was passed as an argument ECUM\_E\_PARAM\_POINTER Assigned by

c*[\(SRS\\_BSW\\_00327,](#page-23-0) [SRS\\_BSW\\_00337,](#page-23-1) [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00385\)](#page-24-1)*

*Type of error Related error code Error value*

The RAM check during wakeup failed ECUM\_E\_RAM\_CHECK\_FAILED Assigned by

INCONSISTENT

98 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Postbuild configuration data is inconsistent ECUM\_E\_CONFIGURATION\_DATA\_

An unknown wakeup source was passed as a

A state, passed as an argument to a service, was

A previous matching request for the provided user

out of range (specific parameter test)

<span id="page-97-0"></span>**7.13.2 Runtime Errors**

**[SWS\_EcuM\_91003]** d

<span id="page-97-1"></span>**7.13.3 Transient Faults**

There are no transient faults.

<span id="page-97-2"></span>**7.13.4 Production Errors**

There are no production errors.

<span id="page-97-3"></span>**7.13.5 Extended Production Errors**

There are no extended production errors.

parameter to an API

was not found

c*()*

AUTOSAR CP R20-11

Implementation

Implementation

Implementation

Implementation

Implementation

Implementation

Assigned by Implementation

Implementation

This section lists all types imported by the ECU Manager module from the correspond-

ComStack\_Types.h PNCHandleType

<span id="page-98-0"></span>**8 API specification**

*Module Header File Imported Type* Adc Adc.h Adc\_ConfigType BswM BswM.h BswM\_ConfigType Can Can.h Can\_ConfigType CanTrcv CanTrcv.h CanTrcv\_ConfigType ComStack\_Types ComStack\_Types.h NetworkHandleType

Dem Dem.h Dem\_ConfigType Det Det.h Det\_ConfigType Eth Eth.h Eth\_ConfigType EthSwt EthSwt.h EthSwt\_ConfigType EthTrcv EthTrcv.h EthTrcv\_ConfigType Fls Fls.h Fls\_ConfigType Fr Fr.h Fr\_ConfigType FrTrcv FrTrcv.h FrTrcv\_ConfigType Gpt Gpt.h Gpt\_ConfigType Icu Icu.h Icu\_ConfigType

IoHwAb IoHwAb.h IoHwAb<Init\_Id>\_ConfigType

Os.h CoreIdType Mcu.h Mcu\_ConfigType Mcu.h Mcu\_ModeType

Mcu.h Mcu\_ResetType

Std\_Types.h Std\_VersionInfoType

99 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Lin Lin.h Lin\_ConfigType LinTrcv LinTrcv.h LinTrcv\_ConfigType McOs Os.h AppModeType

Ocu Ocu.h Ocu\_ConfigType Os Os.h StatusType Port Port.h Port\_ConfigType Pwm Pwm.h Pwm\_ConfigType SchM SchM.h SchM\_ConfigType Spi Spi.h Spi\_ConfigType Std Std\_Types.h Std\_ReturnType

Wdg Wdg.h Wdg\_ConfigType

<span id="page-98-1"></span>**8.1 Imported Types**

ing AUTOSAR modules.

**[SWS\_EcuM\_02810]** d

Mcu

c*()*

**[SWS\_EcuM\_03019]** dECUM\_E\_EARLIER\_ACTIVE and ECUM\_E\_PAST shall be of

*Comment* The content of this structure depends on the post-build configuration of

type Std\_ReturnType and represent the following values

• ECUM\_E\_EARLIER\_ACTIVE = 3

• ECUM\_E\_PAST = 4

<span id="page-99-0"></span>**8.2 Type definitions**

<span id="page-99-1"></span>**8.2.1 EcuM\_ConfigType**

*Kind* Structure

*Available via* EcuM.h

*Name* EcuM\_ConfigType

<span id="page-99-2"></span>-

the corresponding EcuM parameters

ing on algorithm to compute the identifier).c*()*

See also Chapter [7.3.4](#page-38-0) Checking Configuration Consistency.

See also section [7.3.4](#page-38-0) Checking Configuration Consistency.

configuration.

*Type* –

EcuM. *Description* A pointer to such a structure shall be provided to the ECU State Manager initialization routine for

**[SWS\_EcuM\_02801]** dThe structure defined by type EcuM\_ConfigType shall hold the post-build configuration parameters for the ECU Manager module as well as pointers to all ConfigType structures of modules that are initialized by the ECU Manager module.c

The ECU Manager module Configuration Tool must generate the structure defined by the EcuM\_ConfigType type specifically for a given set of basic software modules that comprise the ECU configuration. The set of basic software modules is derived from

**[SWS\_EcuM\_02794]** dThe structure defined in the EcuM\_ConfigType type shall contain an additional post-build configuration variant identifier (uint8/uint16/uint32 depend-

**[SWS\_EcuM\_02795]** dThe structure defined by the EcuM\_ConfigType type shall contain an additional hash code that is tested against the configuration parameter [EcuM-](#page-180-1)[ConfigConsistencyHash](#page-180-1) for checking consistency of the configuration data.c*()*

100 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**[SWS\_EcuM\_04038]** d

*Elements*

c*()*

*()*

c*()*

For each given ECU configuration, the ECU Manager module Configuration Tool must generate an instance of this structure that is filled with the post-build configuration parameters of the ECU Manager module as well as pointers to instances of configuration structures for the modules mentioned above. The pointers are derived from the corre-

ECUM\_RUNSTATUS\_UNKNOWN 0 Unknown status. Init Value.

<span id="page-100-3"></span>**[SWS\_EcuM\_04121]** dThe ECU Manager module shall inform BswM about the state of the Run Request Protocol as listed in the EcuM\_RunStatusType.c*[\(SRS\\_ModeMgm\\_-](#page-25-8)*

ECUM\_WKSOURCE\_POWER 0x01 Power cycle (bit 0)

5

101 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

1 Status requested from EcuM

2 Status released from EcuM.

<span id="page-100-4"></span>0x02 Hardware reset (bit 1).

If the Mcu driver cannot

distinguish between a power cycle and a reset reason, then this shall be the default wakeup source.

sponding EcuM parameters.

<span id="page-100-0"></span>**8.2.2 EcuM\_RunStatusType**

*Name* EcuM\_RunStatusType

ECUM\_RUNSTATUS\_ REQUESTED

ECUM\_RUNSTATUS\_

*Description* Result of the Run Request Protocol sent to BswM

RELEASED

<span id="page-100-2"></span>**[SWS\_EcuM\_04120]** d

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

**[SWS\_EcuM\_04040]** d

*Kind* Type *Derived from* uint32

<span id="page-100-1"></span>**8.2.3 EcuM\_WakeupSourceType**

*Name* EcuM\_WakeupSourceType

(default)

ECUM\_WKSOURCE\_RESET

*Range*

*[09116\)](#page-25-8)*

0x04 Internal reset of µC (bit 2)

0x08 Reset by internal watchdog (bit 3)

0x10 Reset by external watchdog (bit

hardware

detected

therefore

but not yet validated

validated and has expired

4

*Description* EcuM\_WakeupSourceType defines a bitfield with 5 pre-defined positions (see Range). The bitfield

In WAKEUP, all bits cleared indicates that no wakeup source is known.

<span id="page-101-2"></span>**[SWS\_EcuM\_02165]** dAdditional wakeup sources (to the pre-defined sources) shall be assigned individually to bitfield positions 5 to 31 by configuration. The bit assignment

<span id="page-101-3"></span>**[SWS\_EcuM\_02166]** dThe EcuMWakeupSourceId (see ECUC\_EcuM\_00151) field in the EcuMWakeupSource container shall define the position corresponding to that

In STARTUP, all bits cleared indicates that no reason for restart or reset is known. In this case,

<span id="page-101-1"></span>ECUM\_WKSTATUS\_NONE 0 No pending wakeup event was

ECUM\_WKSTATUS\_PENDING 1 The wakeup event was detected

ECUM\_WKSTATUS\_EXPIRED 3 The wakeup event has not been

ECUM\_WKSTATUS\_VALIDATED 2 The wakeup event is valid

c*()* NOTE: This declaration has to be changed to a mode. The name has to be

102 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ECUM\_WKSOURCE\_ INTERNAL\_RESET

ECUM\_WKSOURCE\_ INTERNAL\_WDG

ECUM\_WKSOURCE\_ EXTERNAL\_WDG

*Available via* EcuM.h

shall be done by the configuration tool.c*()*

<span id="page-101-0"></span>**8.2.4 EcuM\_WakeupStatusType**

*Name* EcuM\_WakeupStatusType

**[SWS\_EcuM\_04041]** d

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

*Range*

changed.

c*()*

provides one bit for each wakeup source.

ECUM\_WKSOURCE\_RESET shall be assumed.

wakeup source in all instances the EcuM\_WakeupSourceType bitfield.c*()*

*Description* The type describes the possible states of a wakeup source.

AUTOSAR CP R20-11

The internal reset typically only resets the µC core but not peripherals or memory controllers. The exact behavior is hardware specific. This source may also indicate an unhandled exception.

4), if detection supported by

PerformReset

PerformReset

<span id="page-102-4"></span>ECUM\_RESET\_MCU 0 Microcontroller reset via Mcu\_

ECUM\_RESET\_WDG 1 Watchdog reset via WdgM\_

*Description* This type describes the reset mechanisms supported by the ECU State Manager. It can be

ECUM\_SUBSTATE\_MASK 0x0f – ECUM\_STATE\_STARTUP 0x10 – ECUM\_STATE\_RUN 0x32 – ECUM\_STATE\_POST\_RUN 0x33 – ECUM\_STATE\_SHUTDOWN 0x40 –

ECUM\_STATE\_SLEEP 0x50 –

**[SWS\_EcuM\_02664]** dThe ECU Manager module shall define all states as listed in the

103 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

extended by configuration.

ECUM\_RESET\_IO 2 Reset by toggeling an I/O line.

<span id="page-102-0"></span>**8.2.5 EcuM\_ResetType**

*Name* EcuM\_ResetType

**[SWS\_EcuM\_04044]** d

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

<span id="page-102-1"></span>**8.2.6 EcuM\_StateType**

<span id="page-102-3"></span>**[SWS\_EcuM\_91005]** d

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

c*[\(SRS\\_BSW\\_00331\)](#page-23-3)*

EcuM\_StateType.c*()*

*Name* EcuM\_StateType

*Description* ECU State Manager states.

<span id="page-102-2"></span>**8.3 Function Definitions**

This is a list of functions provided for upper layer modules.

*Range*

c*()*

*Range*

<span id="page-103-0"></span>**8.3.1 General**

<span id="page-103-1"></span>**8.3.1.1 EcuM\_GetVersionInfo**

*Service Name* EcuM\_GetVersionInfo

*Syntax* void EcuM\_GetVersionInfo **(**

*Description* Returns the version information of this module.

**)**

c*[\(SRS\\_BSW\\_00407,](#page-24-2) [SRS\\_BSW\\_00411\)](#page-24-3)*

<span id="page-103-3"></span>**8.3.2.1 EcuM\_GoDownHaltPoll**

*Service Name* EcuM\_GoDownHaltPoll

**)**

**[SWS\_EcuM\_91002]** d

*Service ID [hex]* 0x2c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-103-2"></span>**8.3.2 Initialization and Shutdown Sequences**

*Syntax* Std\_ReturnType EcuM\_GoDownHaltPoll **(**

<span id="page-103-5"></span>EcuM\_UserType UserID

*Return value* Std\_ReturnType E\_NOT\_OK: The request was not accepted.

the previously selected shutdown target.

Std\_VersionInfoType**\*** versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Parameters (in)* UserID Id of the user calling this API. Only configured users are allowed

return. *Description* Instructs the ECU State Manager module to go into a sleep mode, Reset or OFF depending on

5

104 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

to call this function.

E\_OK: If the ShutdownTargetType is SLEEP the call successfully

If the ShutdownTargetType is RESET or OFF this call will not

returns, the ECU has left the sleep again.

<span id="page-103-4"></span>**[SWS\_EcuM\_02813]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4

*Description* Initializes the ECU state manager and carries out the startup procedure. The function will never

5

105 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Available via* EcuM.h

<span id="page-104-0"></span>**8.3.2.2 EcuM\_Init**

<span id="page-104-2"></span>**[SWS\_EcuM\_02811]** d

*Service Name* EcuM\_Init

*Service ID [hex]* 0x01

*Available via* EcuM.h

<span id="page-104-1"></span>**8.3.2.3 EcuM\_StartupTwo**

*Service Name* EcuM\_StartupTwo

*Syntax* void EcuM\_StartupTwo **(**

<span id="page-104-4"></span>void **)**

*Description* This function implements the STARTUP II state.

<span id="page-104-5"></span>**[SWS\_EcuM\_02838]** d

*Service ID [hex]* 0x1a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void EcuM\_Init **(**

<span id="page-104-3"></span>void **)**

return (it calls StartOS)

c*[\(SRS\\_BSW\\_00358,](#page-23-4) [SRS\\_BSW\\_00414,](#page-24-4) [SRS\\_BSW\\_00101\)](#page-22-1)*

c*()*

4

<span id="page-105-3"></span>**[SWS\_EcuM\_02806]** dCaveats of EcuM\_StartupTwo: This function must be called from a task, which is started directly as a consequence of StartOS. I.e. either the EcuM\_StartupTwo function must be called from an autostart task or the EcuM\_Startup

Clarification to [\[SWS\\_EcuM\\_02806\]](#page-105-3) : The OS offers different mechanisms to activate a task on startup. Normally EcuM\_StartupTwo would be configured as an autostart

The integrator can configure the OS to activate the EcuM\_StartupTwo task by any mechanism, as long as it is started immediately after StartOS is called. The task can also be activated from within another task and this other task could be an autostart

Starting EcuM\_StartupTwo as an autostart task is an implicit activation. The other

*Description* Typically called from the shutdown hook, this function takes over execution control and will carry

106 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Two function must be called from a task, which is explicitly started.c*()*

*Available via* EcuM.h

task in the default application mode.

mechanisms would be an explicit activation.

<span id="page-105-0"></span>**8.3.2.4 EcuM\_Shutdown**

*Service Name* EcuM\_Shutdown

*Syntax* void EcuM\_Shutdown **(**

<span id="page-105-2"></span>void **)**

out GO OFF II activities.

<span id="page-105-1"></span>**[SWS\_EcuM\_02812]** d

*Service ID [hex]* 0x02

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09114\)](#page-25-9)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

task.

<span id="page-106-0"></span>**8.3.3 State Management**

<span id="page-106-1"></span>**8.3.3.1 EcuM\_ SetState**

*Service Name* EcuM\_SetState

*Syntax* void EcuM\_SetState **(**

**)**

<span id="page-106-4"></span>EcuM\_StateType state

*Parameters (in)* state State indicated by BswM.

*Description* Function called by BswM to notify about State Switch.

<span id="page-106-3"></span>**[SWS\_EcuM\_04123]** dThe EcuM\_SetState function shall set the EcuM State to the

If the State parameter is not a valid value, the EcuM\_SetState function shall not change the State and if Development Error Reporting is turned on, the EcuM\_SetState function shall additionally send an ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE error message to

**[SWS\_EcuM\_04122]** d

*Service ID [hex]* 0x2b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

value of the State parameter.

<span id="page-106-2"></span>**8.3.3.2 EcuM\_RequestRUN**

*Service Name* EcuM\_RequestRUN

**[SWS\_EcuM\_04124]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

the DET module.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

*Syntax* Std\_ReturnType EcuM\_RequestRUN **(**

**)**

<span id="page-106-5"></span>EcuM\_UserType user

*Parameters (in)* user ID of the entity requesting the RUN state.

5

107 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: The request was not accepted by EcuM

E\_NOT\_OK: The release request was not accepted by EcuM

4

*Description* Places a request for the RUN state. Requests can be placed by every user made known to the

<span id="page-107-1"></span>**[SWS\_EcuM\_04125]** dRequests of EcuM\_RequestRUN cannot be nested, i.e. one user can only place one request but not more. Additional or duplicate user requests by the same user shall be reported to DET. Of course the DET will only be notified under

<span id="page-107-2"></span>**[SWS\_EcuM\_04126]** dAn implementation must track requests for each user known on

**[SWS\_EcuM\_03024]** dIf development error detection is enabled and there are multiple requests by the same user detected by [EcuM\\_RequestRUN](#page-106-5) the function shall report

the ECU. Run requests are specific to the user.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

*Return value* Std\_ReturnType E\_OK: The request was accepted by EcuM.

state manager at configuration time.

development conditions.c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

ECUM\_E\_MULTIPLE\_RUN\_REQUESTS to Det.c*()*

*Syntax* Std\_ReturnType EcuM\_ReleaseRUN **(**

**)**

<span id="page-107-4"></span>EcuM\_UserType user

*Parameters (in)* user ID of the entity releasing the RUN state.

*Return value* Std\_ReturnType E\_OK: The release request was accepted by EcuM

intended for implementing AUTOSAR ports.

function shall report ECUM\_E\_MISMATCHED\_RUN\_RELEASE to Det.c*()*

*Description* Releases a RUN request previously done with a call to EcuM\_RequestRUN. The service is

**[SWS\_EcuM\_03023]** dIf development error detection is enabled and [EcuM\\_Re](#page-107-4)[leaseRUN](#page-107-4) did not find a previous matching request for the provided user, then the

Configuration of EcuM\_ReleaseRUN: Refer to EcuM\_UserType for more information

108 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Available via* EcuM.h

<span id="page-107-0"></span>**8.3.3.3 EcuM\_ReleaseRUN**

*Service Name* EcuM\_ReleaseRUN

<span id="page-107-3"></span>**[SWS\_EcuM\_04127]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

about user IDs and their generation.

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

E\_NOT\_OK: The request was not accepted by EcuM

to the state manager at configuration time. Requests for RUN and POST RUN must be tracked independently (in other words: two independent variables). The service is intended for

<span id="page-108-0"></span>**8.3.3.4 EcuM\_RequestPOST\_RUN**

*Service Name* EcuM\_RequestPOST\_RUN

<span id="page-108-4"></span>**)**

*Syntax* Std\_ReturnType EcuM\_RequestPOST\_RUN **(** EcuM\_UserType user

*Parameters (in)* user ID of the entity requesting the POST RUN state.

*Return value* Std\_ReturnType E\_OK: The request was accepted by EcuM

implementing AUTOSAR ports.

report ECUM\_E\_MULTIPLE\_RUN\_REQUESTS to Det.c*()*

*Syntax* Std\_ReturnType EcuM\_ReleasePOST\_RUN **(** EcuM\_UserType user

mation about user IDs and their generation.

<span id="page-108-1"></span>**8.3.3.5 EcuM\_ReleasePOST\_RUN**

*Service Name* EcuM\_ReleasePOST\_RUN

**)**

*Description* Places a request for the POST RUN state. Requests can be placed by every user made known

**[SWS\_EcuM\_03025]** dIf development error detection is enabled and there are multiple requests by the same user detected by [EcuM\\_RequestPOST\\_RUN](#page-108-4) the function shall

All requirements of [8.3.3.2](#page-106-2) EcuM\_RequestRUN apply accordingly to the function Ecu

Configuration of EcuM\_RequestPOST\_RUN: Refer to EcuM\_UserType for more infor-

<span id="page-108-5"></span>5

109 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-108-2"></span>**[SWS\_EcuM\_04128]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

M\_RequestPOST\_RUN.

<span id="page-108-3"></span>**[SWS\_EcuM\_04129]** d

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: The release request was not accepted by EcuM

4

*Description* Releases a POST RUN request previously done with a call to EcuM\_RequestPOST\_RUN. The

**[SWS\_EcuM\_03026]** dIf development error detection is enabled and [EcuM\\_Release-](#page-108-5)[POST\\_RUN](#page-108-5) did not find a previous matching request for the provided user, then the

Configuration of EcuM\_ReleasePOST\_RUN: Refer to EcuM\_UserType for more infor-

EcuM\_ShutdownTargetType shutdownTarget, EcuM\_ShutdownModeType shutdownMode

*Description* EcuM\_SelectShutdownTarget selects the shutdown target. EcuM\_SelectShutdownTarget is

110 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shutdownMode The identfier of a sleep mode (if target is ECUM\_SHUTDOWN\_

TARGET\_SLEEP) or a reset mechanism (if target is ECUM\_ SHUTDOWN\_TARGET\_RESET) as defined by configuration.

E\_NOT\_OK: The new shutdown target was not set

*Parameters (in)* user ID of the entity releasing the POST RUN state.

*Return value* Std\_ReturnType E\_OK: The release request was accepted by EcuM

service is intended for implementing AUTOSAR ports.

function shall report ECUM\_E\_MISMATCHED\_RUN\_RELEASE to Det.c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

mation about user IDs and their generation.

<span id="page-109-1"></span>**8.3.4.1 EcuM\_SelectShutdownTarget**

*Service Name* EcuM\_SelectShutdownTarget

**)**

*Syntax* Std\_ReturnType EcuM\_SelectShutdownTarget **(**

*Parameters (in)* shutdownTarget The selected shutdown target.

*Return value* Std\_ReturnType E\_OK: The new shutdown target was set

part of the ECU Manager Module port interface.

c*[\(SRS\\_ModeMgm\\_09114,](#page-25-9) [SRS\\_ModeMgm\\_09128,](#page-25-10) [SRS\\_ModeMgm\\_09235\)](#page-26-2)*

<span id="page-109-0"></span>**8.3.4 Shutdown Management**

<span id="page-109-2"></span>**[SWS\_EcuM\_02822]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-110-1"></span>**[SWS\_EcuM\_00624]** dThe EcuM\_SelectShutdownTarget function shall set the shutdown target to the value of the shutdownTarget parameter.c*[\(SRS\\_ModeMgm\\_09114,](#page-25-9)*

<span id="page-110-2"></span>**[SWS\_EcuM\_02185]** dThe parameter mode of the function EcuM\_SelectShutdown Target shall be the identifier of a sleep or reset mode. The mode parameter shall only be used if the target parameter equals ECUM\_SHUTDOWN\_TARGET\_SLEEP or ECUM\_SHUTDOWN\_TARGET\_RESET. In all other cases, it shall be ignored. Only sleep or reset modes that are defined at configuration time and are stored in the Ecu MCommonConfiguration container (see ECUC\_EcuM\_00181) are allowed as parame-

<span id="page-110-3"></span>**[SWS\_EcuM\_02585]** dEcuM\_SelectShutdownTarget shall not initiate any setup activities but only store the value for later use in the SHUTDOWN or SLEEP phase.c*[\(SRS\\_-](#page-25-9)*

Implementation hint: The ECU Manager module does not define any mechanism to resolve conflicts arising from requests from different sources. The shutdown target is

> <span id="page-110-5"></span>EcuM\_ShutdownTargetType**\*** shutdownTarget, EcuM\_ShutdownModeType**\*** shutdownMode

shutdownTarget One of these values is returned: ECUM\_SHUTDOWN\_TARGET\_

SHUTDOWN\_TARGET\_OFF

being passed

*Description* EcuM\_GetShutdownTarget returns the currently selected shutdown target as set by EcuM\_

5

111 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shutdownMode If the out parameter "shutdownTarget" is ECUM\_SHUTDOWN\_

SelectShutdownTarget. EcuM\_GetShutdownTarget is part of the ECU Manager Module port

configured reset modes was actually chosen.

SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_

TARGET\_SLEEP, sleepMode tells which of the configured sleep modes was actually chosen. If "shutdownTarget" is ECUM\_ SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

*[SRS\\_ModeMgm\\_09235\)](#page-26-2)*

ters.c*[\(SRS\\_ModeMgm\\_09114\)](#page-25-9)*

*[ModeMgm\\_09114\)](#page-25-9)*

always the last value set.

<span id="page-110-4"></span>**[SWS\_EcuM\_02824]** d

*Service ID [hex]* 0x09

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-110-0"></span>**8.3.4.2 EcuM\_GetShutdownTarget**

*Service Name* EcuM\_GetShutdownTarget

**)**

*Syntax* Std\_ReturnType EcuM\_GetShutdownTarget **(**

*Return value* Std\_ReturnType E\_OK: The service has succeeded

interface.

4

**[SWS\_EcuM\_02788]** dIf the pointer to the shutdownMode parameter is NULL, EcuM\_ GetShutdownTarget shall simply ignore the shutdownMode parameter. If Development Error Detection is activated, [EcuM\\_GetShutdownTarget](#page-110-5) shall send the ECUM\_E\_

> <span id="page-111-3"></span>EcuM\_ShutdownTargetType**\*** shutdownTarget, EcuM\_ShutdownModeType**\*** shutdownMode

shutdownTarget One of these values is returned: ECUM\_SHUTDOWN\_TARGET\_

SHUTDOWN\_TARGET\_OFF

being passed

EcuM\_GetLastShutdownTarget is part of the ECU Manager Module port interface.

*Description* EcuM\_GetLastShutdownTarget returns the shutdown target of the previous shutdown process.

<span id="page-111-2"></span>**[SWS\_EcuM\_02156]** dEcuM\_GetLastShutdownTarget shall return the ECU state from which the last wakeup or power up occurred in the shutdownTarget parameter. EcuM\_ GetLastShutdownTarget shall always return the same value until the next shutdown.c

**[SWS\_EcuM\_02336]** dIf the call of GetLastShutdownTarget() passes ECU\_STATE\_ SLEEP in the parameter shutdownTarget, in the parameter shutdownMode it returns

112 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shutdownMode If the out parameter "shutdownTarget" is ECUM\_SHUTDOWN\_

configured reset modes was actually chosen.

SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_

TARGET\_SLEEP, sleepMode tells which of the configured sleep modes was actually chosen. If "shutdownTarget" is ECUM\_ SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

*Available via* EcuM.h

<span id="page-111-1"></span>**[SWS\_EcuM\_02825]** d

*Service ID [hex]* 0x08

*Available via* EcuM.h

*[\(SRS\\_ModeMgm\\_09235\)](#page-26-2)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(SRS\\_ModeMgm\\_09128,](#page-25-10) [SRS\\_ModeMgm\\_09235\)](#page-26-2)*

<span id="page-111-0"></span>**8.3.4.3 EcuM\_GetLastShutdownTarget**

*Service Name* EcuM\_GetLastShutdownTarget

**)**

PARAM\_POINTER development error to the DET module.c*()*

*Syntax* Std\_ReturnType EcuM\_GetLastShutdownTarget **(**

*Return value* Std\_ReturnType E\_OK: The service has succeeded

c*[\(SRS\\_ModeMgm\\_09128,](#page-25-10) [SRS\\_ModeMgm\\_09235\)](#page-26-2)*

which of the configured sleep modes was actually chosen.

If the call of GetLastShutdownTarget() passes ECU\_STATE\_RESET in the parameter shutdownTarget, in the parameter sleepMode it returns which of the configured reset

**[SWS\_EcuM\_02337]** dIf the pointer to the shutdownMode parameter is NULL, Ecu M\_GetLastShutdownTarget shall simply ignore the shutdownMode parameter and return the last shutdown target regardless of whether it was SLEEP or not. If Development Error Detection is activated, EcuM\_GetShutdownTarget shall send the ECUM\_

<span id="page-112-2"></span>**[SWS\_EcuM\_02157]** dEcuM\_GetLastShutdownTarget may return a shutdown target in a STARTUP phase that set late in a previous SHUTDOWN phase. If so, implementation

The [EcuM\\_GetLastShutdownTarget](#page-111-3) function is intended primarily for use in the ECU STARTUP or RUN states. To simplify implementation, it is acceptable if the value

E\_PARAM\_POINTER development error to the DET module.c*()*

is set in late shutdown phase for use during the next startup.

*Syntax* Std\_ReturnType EcuM\_SelectShutdownCause **(**

*Parameters (in)* target The selected shutdown cause.

*Return value* Std\_ReturnType E\_OK: The new shutdown cause was set

is part of the ECU Manager Module port interface.

*Description* EcuM\_SelectShutdownCause elects the cause for a shutdown. EcuM\_SelectShutdownCause

113 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

E\_NOT\_OK: The new shutdown cause was not set

EcuM\_ShutdownCauseType target

specific limitations shall be clearly documented.c*()*

modes was actually chosen.c*()*

Rationale for [\[SWS\\_EcuM\\_02157\]](#page-112-2)

<span id="page-112-0"></span>**8.3.4.4 EcuM\_SelectShutdownCause**

*Service Name* EcuM\_SelectShutdownCause

**)**

**[SWS\_EcuM\_04050]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

**[SWS\_EcuM\_04051]** d

<span id="page-112-1"></span>**8.3.4.5 EcuM\_GetShutdownCause**

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

*Service Name* EcuM\_GetShutdownCause

**)**

interface.

<span id="page-113-1"></span>**8.3.5.1 EcuM\_GetPendingWakeupEvents**

*Service Name* EcuM\_GetPendingWakeupEvents

*Reentrancy* Non-Reentrant, Non-Interruptible

[Type](#page-100-4)

*Description* Gets pending wakeup events.

*Return value* [EcuM\\_WakeupSource](#page-100-4)

<span id="page-113-3"></span>void **)**

*Service ID [hex]* 0x1c

*Available via* EcuM.h

<span id="page-113-0"></span>**8.3.5 Wakeup Handling**

<span id="page-113-2"></span>**[SWS\_EcuM\_02827]** d

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09126\)](#page-25-11)*

[WakeupSourceType](#page-100-4) bitmask.c*()*

*Sync/Async* Synchronous

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* Std\_ReturnType EcuM\_GetShutdownCause **(**

EcuM\_ShutdownCauseType**\*** shutdownCause

being passed

All wakeup events

**[SWS\_EcuM\_01156]** d[EcuM\\_GetPendingWakeupEvents](#page-113-3) shall return wakeup events which have been set to pending but not yet validated as bits set in a [EcuM\\_-](#page-100-4)

114 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ShutdownCause. EcuM\_GetShutdownCause is part of the ECU Manager Module port

*Description* EcuM\_GetShutdownCause returns the selected shutdown cause as set by EcuM\_Select

*Parameters (out)* shutdownCause The selected cause of the next shutdown. *Return value* Std\_ReturnType E\_OK: The service has succeeded

*Syntax* EcuM\_WakeupSourceType EcuM\_GetPendingWakeupEvents **(**

**[SWS\_EcuM\_02172]** d[EcuM\\_GetPendingWakeupEvents](#page-113-3) shall be callable from in-

**[SWS\_EcuM\_03003]** dCaveat of [EcuM\\_GetPendingWakeupEvents](#page-113-3): This function

**[SWS\_EcuM\_02683]** dEcuM\_ClearWakeupEvent clears all pending events passed as a bit set in the sources in parameter (EcuM\_WakeupSourceType bitmask) from the internal pending wakeup events variable, the internal validated events variable and the

**[SWS\_EcuM\_02807]** dEcuM\_ClearWakeupEvent shall be callable from interrupt con-

Integration note: The clearing of wakeup sources shall take place during ECU shutdown prior to the call of Dem\_Shutdown() and NvM\_WriteAll(). This can be achieved by configuring BswMRules in the BswM module containing BswMActions of type BswMUserCallout with their BswMUserCalloutFunction parameter set to "EcuM\_Clear WakeupEvents(<sources>)". Hereby <sources> needs to be derived from the Ecu MWakeupSourceIds in the EcuM configuration. These BswMRules must then be configured in a way that they get triggered during ECU shutdown prior to the call of Dem\_

115 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

only returns the wakeup events with status ECUM\_WKSTATUS\_PENDING.c*()*

<span id="page-114-2"></span>EcuM\_WakeupSourceType sources

terrupt context, from OS context and an OS-free context.c*()*

<span id="page-114-0"></span>**8.3.5.2 EcuM\_ClearWakeupEvent**

*Service Name* EcuM\_ClearWakeupEvent

**)**

*Reentrancy* Non-Reentrant, Non-Interruptible

*Description* Clears wakeup events.

internal expired events variable.c*()*

Shutdown() and NvM\_WriteAll().

text, from OS context and an OS-free context.c*()*

*Parameters (in)* sources Events to be cleared

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

*Syntax* void EcuM\_ClearWakeupEvent **(**

<span id="page-114-1"></span>**[SWS\_EcuM\_02828]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09126\)](#page-25-11)*

*Sync/Async* Synchronous

<span id="page-115-0"></span>**8.3.5.3 EcuM\_GetValidatedWakeupEvents**

*Service Name* EcuM\_GetValidatedWakeupEvents

*Reentrancy* Non-Reentrant, Non-Interruptible

[Type](#page-100-4)

bits set in a [EcuM\\_WakeupSourceType](#page-100-4) bitmask.c*()*

<span id="page-115-1"></span>**8.3.5.4 EcuM\_GetExpiredWakeupEvents**

*Service Name* EcuM\_GetExpiredWakeupEvents

*Reentrancy* Non-Reentrant, Non-Interruptible

<span id="page-115-5"></span>void **)**

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

*Syntax* EcuM\_WakeupSourceType EcuM\_GetExpiredWakeupEvents **(**

terrupt context, from OS context and an OS-free context.c*()*

*Description* Gets validated wakeup events.

*Return value* [EcuM\\_WakeupSource](#page-100-4)

<span id="page-115-4"></span>void **)**

*Syntax* EcuM\_WakeupSourceType EcuM\_GetValidatedWakeupEvents **(**

All wakeup events

**[SWS\_EcuM\_02533]** dEcuM\_GetValidatedWakeupEvent shall return wakeup events which have been set to validated in the internal validated events variable as

**[SWS\_EcuM\_02532]** dEcuM\_GetValidatedWakeupEvent shall be callable from in-

5

116 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-115-2"></span>**[SWS\_EcuM\_02830]** d

*Service ID [hex]* 0x15

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09126\)](#page-25-11)*

<span id="page-115-3"></span>**[SWS\_EcuM\_02831]** d

*Service ID [hex]* 0x19

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous

All wakeup events: Returns all events that have been set and for which validation has failed. Events which do not need validation

must never be reported by this function.

4

**[SWS\_EcuM\_04076]** d[EcuM\\_GetExpiredWakeupEvents](#page-115-5) shall return wakeup events which have been set to validated in the internal expired events variable as bits

**[SWS\_EcuM\_02589]** d[EcuM\\_GetExpiredWakeupEvents](#page-115-5) shall be callable from in-

*Return value* [EcuM\\_WakeupSource](#page-100-4)

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09126\)](#page-25-11)*

<span id="page-116-0"></span>**8.3.6 Alarm Clock**

<span id="page-116-2"></span>**[SWS\_EcuM\_04054]** d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*[09186\)](#page-25-12)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

[Type](#page-100-4)

set in a [EcuM\\_WakeupSourceType](#page-100-4) bitmask.c*()*

<span id="page-116-1"></span>**8.3.6.1 EcuM\_SetRelWakeupAlarm**

*Service Name* EcuM\_SetRelWakeupAlarm

<span id="page-116-4"></span>**)**

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

terrupt context, from OS context and an OS-free context.c*()*

*Syntax* Std\_ReturnType EcuM\_SetRelWakeupAlarm **(** EcuM\_UserType user, EcuM\_TimeType time

*Parameters (in)* user The user that wants to set the wakeup alarm.

*Return value* Std\_ReturnType E\_OK: The service has succeeded

c*[\(SRS\\_ModeMgm\\_09186,](#page-25-12) [SRS\\_ModeMgm\\_09190\)](#page-25-13)*

time Relative time from now in seconds.

*Description* EcuM\_SetRelWakeupAlarm sets a user's wakeup alarm relative to the current point in time.

<span id="page-116-3"></span>**[SWS\_EcuM\_04055]** dIf the relative time from now is earlier than the current wakeup time, [EcuM\\_SetRelWakeupAlarm](#page-116-4) shall update the wakeup time.c*[\(SRS\\_ModeMgm\\_-](#page-25-12)*

117 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

E\_NOT\_OK: The service failed

EcuM\_SetRelWakeupAlarm is part of the ECU Manager Module port interface.

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set

*Description* Gets expired wakeup events.

<span id="page-117-2"></span>**[SWS\_EcuM\_04056]** dIf the relative time from now is later than the current wakeup time, [EcuM\\_SetRelWakeupAlarm](#page-116-4) shall not update the wakeup time and shall return

ECUM\_E\_EARLIER\_ACTIVE.c*[\(SRS\\_ModeMgm\\_09186\)](#page-25-12)*

*Syntax* Std\_ReturnType EcuM\_SetAbsWakeupAlarm **(** EcuM\_UserType user, EcuM\_TimeType time

*Parameters (in)* user The user that wants to set the wakeup alarm.

*Return value* Std\_ReturnType E\_OK: The service has succeeded

c*[\(SRS\\_ModeMgm\\_09186,](#page-25-12) [SRS\\_ModeMgm\\_09199\)](#page-26-3)*

ECUM\_E\_EARLIER\_ACTIVE.c*[\(SRS\\_ModeMgm\\_09186\)](#page-25-12)*

time Absolute time in seconds. Note that, absolute alarms use knowledge of the current time.

E\_NOT\_OK: The service failed

*Description* EcuM\_SetAbsWakeupAlarm sets the user's wakeup alarm to an absolute point in time. EcuM\_ SetAbsWakeupAlarm is part of the ECU Manager Module port interface.

<span id="page-117-4"></span>**[SWS\_EcuM\_04058]** dIf the time parameter is earlier than the current wakeup time, [EcuM\\_SetAbsWakeupAlarm](#page-117-7) shall update the wakeup time.c*[\(SRS\\_ModeMgm\\_-](#page-25-12)*

<span id="page-117-5"></span>**[SWS\_EcuM\_04059]** dIf the time parameter is later than the current wakeup time, [EcuM\\_SetAbsWakeupAlarm](#page-117-7) shall not update the wakeup time and shall return

<span id="page-117-6"></span>**[SWS\_EcuM\_04060]** dIf the time parameter is earlier than now, [EcuM\\_SetAbsWake](#page-117-7)[upAlarm](#page-117-7) shall not update the wakeup time and shall return ECUM\_E\_PAST.c*[\(SRS\\_-](#page-25-12)*

118 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set ECUM\_E\_PAST: The given point in time has already passed

<span id="page-117-0"></span>**8.3.6.2 EcuM\_SetAbsWakeupAlarm**

*Service Name* EcuM\_SetAbsWakeupAlarm

<span id="page-117-7"></span>**)**

<span id="page-117-3"></span>**[SWS\_EcuM\_04057]** d

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*[09186\)](#page-25-12)*

*[ModeMgm\\_09186\)](#page-25-12)*

**[SWS\_EcuM\_04061]** d

<span id="page-117-1"></span>**8.3.6.3 EcuM\_AbortWakeupAlarm**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EcuM\_AbortWakeupAlarm

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-118-0"></span>**8.3.6.4 EcuM\_GetCurrentTime**

*Service Name* EcuM\_GetCurrentTime

**)**

*Syntax* Std\_ReturnType EcuM\_GetCurrentTime **(**

EcuM\_TimeType**\*** time

*Parameters (out)* time Absolute time in seconds since battery connect.

*Description* EcuM\_GetCurrentTime returns the current value of the EcuM clock (i.e. the time since battery

119 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

connect). EcuM\_GetCurrentTime is part of the ECU Manager Module port interface.

*Return value* Std\_ReturnType E\_OK: The service has succeeded

**[SWS\_EcuM\_04062]** d

*Service ID [hex]* 0x25

*Available via* EcuM.h

**[SWS\_EcuM\_04063]** d

<span id="page-118-1"></span>**8.3.6.5 EcuM\_GetWakeupTime**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**)**

*Syntax* Std\_ReturnType EcuM\_AbortWakeupAlarm **(** EcuM\_UserType user

*Parameters (in)* user The user that wants to cancel the wakeup alarm.

*Description* Ecum\_AbortWakeupAlarm aborts the wakeup alarm previously set by this user. EcuM\_Abort WakeupAlarm is part of the ECU Manager Module port interface.

E\_NOT\_OK: The service failed

ECUM\_E\_NOT\_ACTIVE: No owned alarm found

E\_NOT\_OK: time points to NULL or the module is not initialized

*Return value* Std\_ReturnType E\_OK: The service has succeeded

E\_NOT\_OK: time points to NULL or the module is not initialized

*Service Name* EcuM\_GetWakeupTime

*Service ID [hex]* 0x26

*Available via* EcuM.h

<span id="page-119-0"></span>**8.3.6.6 EcuM\_SetClock**

*Service Name* EcuM\_SetClock

*Syntax* Std\_ReturnType EcuM\_SetClock **(**

**)**

<span id="page-119-2"></span>EcuM\_UserType user, EcuM\_TimeType time

*Parameters (in)* user User that wants to set the clock

*Return value* Std\_ReturnType E\_OK: The service has succeeded

ECU Manager Module port interface.

<span id="page-119-1"></span>**[SWS\_EcuM\_04064]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

c*[\(SRS\\_ModeMgm\\_09194\)](#page-26-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

**)**

*Syntax* Std\_ReturnType EcuM\_GetWakeupTime **(**

EcuM\_TimeType**\*** time

*Return value* Std\_ReturnType E\_OK: The service has succeeded

Module port interface.

*Parameters (out)* time Absolute time in seconds for next wakeup. 0xFFFFFFFF means

*Description* EcuM\_GetWakeupTime returns the current value of the master alarm clock (the minimum

no active alarm.

time Absolute time in seconds since battery connect.

*Description* EcuM\_SetClock sets the EcuM clock time to the provided value. This API is useful for testing

120 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

E\_NOT\_OK: The service failed

the alarm services; Alarms that take days to expire can be tested. EcuM\_SetClock is part of the

absolute time of all user alarm clocks). EcuM\_GetWakeupTime is part of the ECU Manager

E\_NOT\_OK: The new boot target was not accepted by EcuM

<span id="page-120-0"></span>**8.3.7 Miscellaneous**

**[SWS\_EcuM\_02835]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-120-2"></span>**8.3.7.2 EcuM\_GetBootTarget**

*Service Name* EcuM\_GetBootTarget

**)**

<span id="page-120-3"></span>**[SWS\_EcuM\_02836]** d

*Service ID [hex]* 0x13

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-120-1"></span>**8.3.7.1 EcuM\_SelectBootTarget**

*Service Name* EcuM\_SelectBootTarget

**)**

*Syntax* Std\_ReturnType EcuM\_SelectBootTarget **(**

*Parameters (in)* target The selected boot target.

Manager Module port interface.

lected target in a way that is compatible with the boot loader.c*()*

then can be evaluated by the boot manager after a reset.

SW-C's related to diagnostics (boot management).c*()*

*Syntax* Std\_ReturnType EcuM\_GetBootTarget **(**

<span id="page-120-5"></span>EcuM\_BootTargetType **\*** target

<span id="page-120-4"></span>EcuM\_BootTargetType target

*Return value* Std\_ReturnType E\_OK: The new boot target was accepted by EcuM

*Description* EcuM\_SelectBootTarget selects a boot target. EcuM\_SelectBootTarget is part of the ECU

<span id="page-120-6"></span>**[SWS\_EcuM\_02247]** dThe service [EcuM\\_SelectBootTarget](#page-120-4) shall store the se-

Explanation for [\[SWS\\_EcuM\\_02247\]](#page-120-6): This may mean format AND location. The implementer must ensure that the boot target information is placed at a safe location which

**[SWS\_EcuM\_03000]** dCaveat for the function [EcuM\\_SelectBootTarget](#page-120-4): This service may depend on the boot loader used. This service is only intended for use by

5

121 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

4

*Description* EcuM\_GetBootTarget returns the current boot target - see EcuM\_SelectBootTarget. EcuM\_Get BootTarget is part of the ECU Manager Module port interface.

See [EcuM\\_StartCheckWakeup](#page-132-3) ([\[SWS\\_EcuM\\_02929\]](#page-132-4)) for a description of the

This service [EcuM\\_CheckWakeup](#page-132-2) is a Callout of the ECU Manager module as well as

c*[\(SRS\\_BSW\\_00359,](#page-23-5) [SRS\\_BSW\\_00360,](#page-23-6) [SRS\\_BSW\\_00440,](#page-25-14) [SRS\\_ModeMgm\\_-](#page-25-15)*

122 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

a Callback that wakeup sources invoke when they process wakeup interrupts.

<span id="page-121-5"></span>EcuM\_WakeupSourceType sources

*Parameters (out)* target The currently selected boot target. *Return value* Std\_ReturnType E\_OK: The service always succeeds.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* EcuM.h

<span id="page-121-0"></span>**8.4 Callback Definitions**

<span id="page-121-2"></span>**8.4.1.1 EcuM\_CheckWakeup**

[EcuM\\_CheckWakeup](#page-132-2) function.

<span id="page-121-3"></span>**8.4.1.2 EcuM\_SetWakeupEvent**

*Service Name* EcuM\_SetWakeupEvent

*Syntax* void EcuM\_SetWakeupEvent **(**

**)**

*Reentrancy* Non-Reentrant, Non-Interruptible

*Description* Sets the wakeup event.

*Parameters (in)* sources Value to be set

<span id="page-121-4"></span>**[SWS\_EcuM\_02826]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

*[09098\)](#page-25-15)*

*Sync/Async* Synchronous

<span id="page-121-1"></span>**8.4.1 Callbacks from Wakeup Sources**

c*[\(SRS\\_BSW\\_00172\)](#page-22-2)*

**[SWS\_EcuM\_01117]** d[EcuM\\_SetWakeupEvent](#page-121-5) sets (OR-operation) all events passed as a bit set in the sources in parameter ([EcuM\\_WakeupSourceType](#page-100-4) bitmask)

**[SWS\_EcuM\_02707]** d[EcuM\\_SetWakeupEvent](#page-121-5) shall start the wakeup validation

**[SWS\_EcuM\_02867]** dIf Development Error Reporting is turned on and parameter "sources" contains an unknown (unconfigured) wakeup source, [EcuM\\_SetWake](#page-121-5)[upEvent](#page-121-5) shall not update its internal variable and shall send the ECUM\_E\_UN-

<span id="page-122-1"></span>**[SWS\_EcuM\_02171]** d[EcuM\\_SetWakeupEvent](#page-121-5) must be callable from interrupt con-

**[SWS\_EcuM\_04138]** d[EcuM\\_SetWakeupEvent](#page-121-5) shall ignore all events passed in the

*Description* After wakeup, the ECU State Manager will stop the process during the WAKEUP VALIDATION

**[SWS\_EcuM\_04078]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) sets (OR-operation) all events passed as a bit set in the sources in parameter (EcuM\_WakeupSourceType bitmask)

123 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

state/sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have

KNOWN\_WAKEUP\_SOURCE error message to the DET module instead.c*()*

sources parameter that are not associated to the selected sleep mode.c*()*

<span id="page-122-3"></span>EcuM\_WakeupSourceType sources

*Parameters (in)* sources Events that have been validated

text, from OS context and an OS-free context.c*[\(SRS\\_BSW\\_00333\)](#page-23-7)*

in the internal pending wakeup events variable.c*()*

See section [7.6.4.3](#page-61-1) Wakeup Validation Timeout.

<span id="page-122-0"></span>**8.4.1.3 EcuM\_ValidateWakeupEvent**

*Service Name* EcuM\_ValidateWakeupEvent

**)**

*Syntax* void EcuM\_ValidateWakeupEvent **(**

been validated.

in the internal validated wakeup events variable.c*()*

c*[\(SRS\\_BSW\\_00359,](#page-23-5) [SRS\\_BSW\\_00360,](#page-23-6) [SRS\\_BSW\\_00440\)](#page-25-14)*

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

<span id="page-122-2"></span>**[SWS\_EcuM\_02829]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

See also section [7.6.3](#page-57-0) Internal Representation of Wakeup States.

timeout timer according to *Wakeup Validation Timeout*.c*()*

**[SWS\_EcuM\_04079]** dEcuMValidateWakeupEvent shall invoke BswM\_EcuM\_Current Wakeup with its sources parameter and state value ECUM\_WKSTATUS\_VALIDATED.c

<span id="page-123-4"></span>**[SWS\_EcuM\_02645]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall invoke ComM\_EcuM\_ WakeUpIndication for each wakeup event if the EcuMComMChannelRef parameter (see ECUC\_EcuM\_00101) in the EcuMWakeupSource configuration container for the

**[SWS\_EcuM\_02868]** dIf Development Error Reporting is turned on and the sources parameter contains an unknown (unconfigured) wakeup source, [EcuM\\_Validate-](#page-122-3)[WakeupEvent](#page-122-3) shall ignore the call and send the ECUM\_E\_UNKNOWN\_WAKEUP\_

<span id="page-123-3"></span>**[SWS\_EcuM\_02345]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall be callable from interrupt

**[SWS\_EcuM\_02790]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall return without effect for all sources except communication channels when called while the ECU Manager mod-

**[SWS\_EcuM\_02791]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall have full effect in any ECU Phase for those sources that correspond to a communication channel (see

**[SWS\_EcuM\_04140]** d[EcuM\\_ValidateWakeupEvent](#page-122-3) shall invoke ComM\_EcuM\_ PNCWakeUpIndication for each wakeup event and for every referenced PNC if at least one EcuMComMPNCRef parameter (see ECUC\_EcuM\_00228) in the EcuMWakeup Source configuration container for the corresponding wakeup source is configured.c*()*

Callouts are code fragments that must be added to the ECU Manager module during ECU integration. The content of most callouts is hand-written code. The ECU Manager module configuration tool generates a default implementation for some callouts which is edited manually by the integrator. Conceptually, these callouts belong to the ECU

124 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

corresponding wakeup source is configured.c*()*

SOURCE error message to the DET module.c*()*

context and task context.c*[\(SRS\\_BSW\\_00333\)](#page-23-7)*

ule is in the RUN state.c*()*

[\[SWS\\_EcuM\\_02645\]](#page-123-4)).c*()*

<span id="page-123-0"></span>**8.5 Callout Definitions**

integration code.

<span id="page-123-1"></span>**8.5.1 Generic Callouts**

**[SWS\_EcuM\_02904]** d

<span id="page-123-2"></span>**8.5.1.1 EcuM\_ErrorHook**

*()*

*Service Name* EcuM\_ErrorHook

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

Class of [EcuM\\_ErrorHook](#page-124-3): Mandatory

<span id="page-124-0"></span>**8.5.2 Callouts from the STARTUP Phase**

**[SWS\_EcuM\_04085]** d

*Service ID [hex]* 0x4A

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-124-1"></span>**8.5.2.1 EcuM\_AL\_SetProgrammableInterrupts**

*Service Name* EcuM\_AL\_SetProgrammableInterrupts

<span id="page-124-2"></span>void **)**

*Syntax* void EcuM\_AL\_SetProgrammableInterrupts **(**

*Syntax* void EcuM\_ErrorHook **(**

**)**

<span id="page-124-3"></span>uint16 reason

*Parameters (in)* reason Reason for calling the error hook

*Description* The ECU State Manager will call the error hook if the error codes "ECUM\_E\_RAM\_CHECK\_

[EcuM\\_ErrorHook](#page-124-3) is integration code and the integrator is free to define additional individual error codes to be passed as the reason parameter. These codes shall not conflict with the development and production error codes as defined in Table [7.1](#page-35-1) and

5

125 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

c*()* The ECU Manager module can invoke [EcuM\\_ErrorHook](#page-124-3): in all phases

Table [7.13.1](#page-96-1) nor with the standard error codes, i.e. E\_OK, E\_NOT\_OK, etc.

the modality how the ECU is stopped, i.e. reset, halt, restart, safe state etc.

FAILED" or "ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT" occur. In this situation it is not possible to continue processing and the ECU must be stopped. The integrator may choose

4 *Description* If the configuration parameter EcuMSetProgrammableInterrupts is set to true, this callout Ecu

*Description* This callout shall provide driver initialization and other hardware-related startup activities for

c*()* The ECU Manager module invokes [EcuM\\_AL\\_DriverInitZero](#page-125-2) early in the Pre

The ECU Manager module configuration tool must generate a default implementation of the [EcuM\\_AL\\_DriverInitZero](#page-125-2) callout ([\[SWS\\_EcuM\\_02905\]](#page-125-3)) from the sequence of modules defined in the EcuMDriverInitListZero configuration container (see ECUC\_

126 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

configurable modules may be used.

OS Sequence (see section [7.3.2](#page-34-1) Activities in StartPreOS Sequence)

EcuM\_00114). See also [\[SWS\\_EcuM\\_02559\]](#page-41-1) and [\[SWS\\_EcuM\\_02730\]](#page-41-2).

loading the post-build configuration data. Beware: Here only pre-compile and link-time

<span id="page-125-2"></span>programmable interrupts.

*Available via* EcuM\_Externals.h

<span id="page-125-0"></span>**8.5.2.2 EcuM\_AL\_DriverInitZero**

*Service Name* EcuM\_AL\_DriverInitZero

*Syntax* void EcuM\_AL\_DriverInitZero **(** void **)**

<span id="page-125-3"></span>**[SWS\_EcuM\_02905]** d

*Service ID [hex]* 0x31

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

**[SWS\_EcuM\_02906]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-125-1"></span>**8.5.2.3 EcuM\_DeterminePbConfiguration**

c*()*

M\_AL\_SetProgrammableInterrupts is executed and shall set the interrupts on ECUs with

pointers to all other BSW module post-build configurations.

post-build configuration shall be used in the remainder of the startup process. It shall load this configuration data into a piece of memory that is accessible by all BSW modules and shall return a pointer to the EcuM post-build configuration as a base for all BSW module post-build

*Service Name* EcuM\_DeterminePbConfiguration

*Service ID [hex]* 0x32

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-126-0"></span>**8.5.2.4 EcuM\_AL\_DriverInitOne**

*Service Name* EcuM\_AL\_DriverInitOne

*Syntax* void EcuM\_AL\_DriverInitOne **(** void **)**

<span id="page-126-2"></span>case of a power on reset.

(see section [7.3.2](#page-34-1) Activities in StartPreOS Sequence)

<span id="page-126-3"></span>**[SWS\_EcuM\_02907]** d

*Service ID [hex]* 0x33

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

c*()*

c*()*

<span id="page-126-1"></span>void **)**

configrations.

*Syntax* const EcuM\_ConfigType**\*** EcuM\_DeterminePbConfiguration **(**

*Return value* [const EcuM\\_ConfigType\\*](#page-99-2) Pointer to the EcuM post-build configuration which contains

*Description* This callout should evaluate some condition, like port pin or NVRAM value, to determine which

The ECU Manager module invokes [EcuM\\_DeterminePbConfiguration](#page-126-1) early in the

*Description* This callout shall provide driver initialization and other hardware-related startup activities in

The ECU Manager module invokes EcuM\_AL\_DriverInitOne in the PreOS Sequence

127 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

PreOS Sequence (see section [7.3.2](#page-34-1) Activities in StartPreOS Sequence)

The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitOne callout from the sequence of modules defined in the EcuMDriverInitListOne configuration container (see ECUC\_EcuM\_00111). See also

Besides driver initialization, the following initialization sequences should be considered in this block: MCU initialization according to AUTOSAR\_SWS\_Mcu\_Driver chapter 9.1.

*Description* If the configuration parameter EcuMResetLoopDetection is set to true, this callout EcuM\_Loop

5

128 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-127-3"></span>Detection is called on every startup.

[\[SWS\\_EcuM\\_02559\]](#page-41-1) and [\[SWS\\_EcuM\\_02730\]](#page-41-2).

<span id="page-127-0"></span>**8.5.2.5 EcuM\_LoopDetection**

*Service Name* EcuM\_LoopDetection

*Syntax* void EcuM\_LoopDetection **(** void **)**

**[SWS\_EcuM\_04137]** d

*Service ID [hex]* 0x4B *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Available via* EcuM\_Externals.h

<span id="page-127-2"></span>**8.5.3.1 EcuM\_OnGoOffOne**

*Service Name* EcuM\_OnGoOffOne

*Syntax* void EcuM\_OnGoOffOne **(**

void **)**

**[SWS\_EcuM\_02916]** d

*Service ID [hex]* 0x3C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-127-1"></span>**8.5.3 Callouts from the SHUTDOWN Phase**

4

*Description* This call allows the system designer to notify that the GO OFF I state is about to be entered.

The ECU Manager module invokes EcuM\_OnGoOffOne on entry to the OffPreOS Se-

*Description* This call allows the system designer to notify that the GO OFF II state is about to be entered.

The ECU Manager module invokes EcuM\_OnGoOffTwo on entry to the OffPostOS

129 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Sequence (see section [7.4.2](#page-44-0) Activities in the OffPostOS Sequence).

quence (see section [7.4.1](#page-43-0) Activities in the OffPreOS Sequence).

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

c*()*

*Available via* EcuM\_Externals.h

<span id="page-128-0"></span>**8.5.3.2 EcuM\_OnGoOffTwo**

*Service Name* EcuM\_OnGoOffTwo

*Available via* EcuM\_Externals.h

<span id="page-128-1"></span>**8.5.3.3 EcuM\_AL\_SwitchOff**

<span id="page-128-3"></span>**[SWS\_EcuM\_02920]** d

*Syntax* void EcuM\_OnGoOffTwo **(**

<span id="page-128-2"></span>void **)**

**[SWS\_EcuM\_02917]** d

*Service ID [hex]* 0x3D *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-129-2"></span>*Service Name* EcuM\_AL\_SwitchOff

*Service ID [hex]* 0x3E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

Reset().

<span id="page-129-0"></span>**8.5.3.4 EcuM\_AL\_Reset**

*Service Name* EcuM\_AL\_Reset

*Syntax* void EcuM\_AL\_Reset **(**

**)**

<span id="page-129-1"></span>EcuM\_ResetType reset

*Parameters (in)* reset Type of reset to be performed.

<span id="page-129-3"></span>**[SWS\_EcuM\_04065]** d

*Service ID [hex]* 0x4C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM\_Externals.h

*Syntax* void EcuM\_AL\_SwitchOff **(** void **)**

*Description* This callout shall take the code for shutting off the power supply of the ECU. If the ECU cannot

The ECU Manager module invokes EcuM\_AL\_SwitchOff as the last activity in the Off

Note: In some cases of HW/SW concurrency, it may happen that during the power down in EcuM\_AL\_SwitchOff (endless loop) some hardware (e.g. a CAN transceiver) switches on the ECU again. In this case the ECU may be in a deadlock until the hardware watchdog resets the ECU. To reduce the time until the hardware watchdog fixes this deadlock, the integrator code in EcuM\_AL\_SwitchOff as last action can limit the endless loop and after a sufficient long time reset the ECU using Mcu\_Perform

5

130 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

unpower itself, a reset may be an adequate reaction.

PostOS Sequence (see section [7.4.2](#page-44-0) Activities in the OffPostOS Sequence).

4

<span id="page-130-3"></span>EcuM\_WakeupSourceType wakeupSource

*Description* The ECU Manager Module calls EcuM\_EnableWakeupSource to allow the system designer to

The ECU Manager module invokes EcuM\_EnableWakeupSources in the GoSleep Se-

<span id="page-130-4"></span>**[SWS\_EcuM\_02546]** dThe ECU Manager module shall derive the wakeup sources to be enabled (and used as the wakeupSource parameter) from the EcuMWakeupSource

131 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

(see ECUC\_EcuM\_00152) bitfield configured for the current sleep mode.c*()*

adjust their source accordingly.

quence (see section [7.5.1](#page-48-0) Activities in the GoSleep Sequence)

notify wakeup sources defined in the wakeupSource bitfield that SLEEP will be entered and to

*Description* This callout shall take the code for resetting the ECU.

*Available via* EcuM\_Externals.h

<span id="page-130-0"></span>**8.5.4 Callouts from the SLEEP Phase**

<span id="page-130-1"></span>**8.5.4.1 EcuM\_EnableWakeupSources**

*Service Name* EcuM\_EnableWakeupSources

**)**

*Parameters (in)* wakeupSource –

*Syntax* void EcuM\_EnableWakeupSources **(**

**[SWS\_EcuM\_02918]** d

*Service ID [hex]* 0x3F

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-130-2"></span>**8.5.4.2 EcuM\_GenerateRamHash**

<span id="page-130-5"></span>**[SWS\_EcuM\_02919]** d

c*()*

c*()*

<span id="page-131-1"></span>*Service Name* EcuM\_GenerateRamHash

*Description* see EcuM\_CheckRamHash

The ECU Manager module invokes EcuM\_GenerateRamHash: in the Halt Sequence just before putting the ECU physically to sleep (see section [7.5.2](#page-48-1) Activities in the Halt

*Description* This callout is invoked periodically in all reduced clock sleep modes. It is explicitely allowed to

The ECU Manager module invokes EcuM\_SleepActivity periodically during the Poll Sequence (see section [7.5.3](#page-51-0) Activities in the Poll Sequence) if the MCU is not halted

132 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

end of the sleep state to the ECU State Manager.

poll wakeup sources from this callout and to call wakeup notification functions to indicate the

*Available via* EcuM\_Externals.h

<span id="page-131-0"></span>**8.5.4.3 EcuM\_SleepActivity**

<span id="page-131-2"></span>*Service Name* EcuM\_SleepActivity

*Syntax* void EcuM\_SleepActivity **(** void **)**

**[SWS\_EcuM\_02928]** d

*Service ID [hex]* 0x41

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

(i.e. clock is reduced).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Service ID [hex]* 0x40

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

c*()*

Sequence).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EcuM\_GenerateRamHash **(** void **)**

Note: If called from the Poll sequence the EcuMcalls this callout functions in a blocking loop at maximum frequency. The callout implementation must ensure by other means if callout code shall be executed with a lower period. The integrator may choose any method to control this, e.g. with the help of OS counters, OS alarms, or Gpt timers.

<span id="page-132-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource For this wakeup source the corresponding CheckWakeupTimer

*Description* This API is called by the ECU Firmware to start the CheckWakeupTimer for the corresponding

<span id="page-132-2"></span>EcuM\_WakeupSourceType wakeupSource

5

133 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shall be started.

WakeupSource. If EcuMCheckWakeupTimeout > 0 the CheckWakeupTimer for the Wakeup Source is started. If EcuMCheckWakeupTimeout <= 0 the API call is ignored by the EcuM.

<span id="page-132-0"></span>**8.5.4.4 EcuM\_StartCheckWakeup**

*Service Name* EcuM\_StartCheckWakeup

**)**

*Syntax* void EcuM\_StartCheckWakeup **(**

**[SWS\_EcuM\_04096]** d

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-132-1"></span>**8.5.4.5 EcuM\_CheckWakeup**

*Service Name* EcuM\_CheckWakeup

*Syntax* void EcuM\_CheckWakeup **(**

**)**

*Parameters (in)* wakeupSource –

<span id="page-132-4"></span>**[SWS\_EcuM\_02929]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4 *Description* This callout is called by the EcuM to poll a wakeup source. It shall also be called by the ISR of a

**[SWS\_EcuM\_04098]** dIf [EcuM\\_SetWakeupEvent](#page-121-5) is called for the corresponding

EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource For this wakeup source the corresponding CheckWakeupTimer

*Description* This API is called by any SW Module whose wakeup source is checked asynchronously (e.g.

The ECU Manager module invokes EcuM\_CheckWakeup periodically during the Poll Sequence (see section [7.5.3](#page-51-0) Activities in the Poll Sequence) if the MCU is not halted,

Note: If called from the Poll sequence the EcuMcalls this callout functions in a blocking loop at maximum frequency. The callout implementation must ensure by other means if callout code shall be executed with a lower period. The integrator may choose any method to control this, e.g. with the help of OS counters, OS alarms, or Gpt timers.

**[SWS\_EcuM\_04080]** dThe ECU Manager module shall derive the wakeup sources to be checked (and used as the wakeupSource parameter) from the EcuMWakeup Source (see ECUC\_EcuM\_00152) bitfield configured for the current sleep mode. The integration code used for this callout must determine which wakeup sources must be

134 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shall be canceled.

asynchronous Can Trcv Driver) and the Check of the Wakeup returns a negative Result (no Wakeup by this Source). The API cancels the CheckWakeupTimer for the WakeupSource. If the correponding CheckWakeupTimer is canceled the check of this wakeup source is finished.

the same interrupt.

wakeup source the CheckWakeupTimer is cancelled.c*()*

*Available via* EcuM\_Externals.h

<span id="page-133-0"></span>**8.5.4.6 EcuM\_EndCheckWakeup**

*Service Name* EcuM\_EndCheckWakeup

*Syntax* void EcuM\_EndCheckWakeup **(**

**)**

**[SWS\_EcuM\_02927]** d

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

or when handling a wakeup interrupt.

c*()*

c*()*

checked.c*()*

wakeup source to set up the PLL and check other wakeup sources that may be connected to

<span id="page-134-0"></span>**8.5.4.7 EcuM\_CheckRamHash**

*Service Name* EcuM\_CheckRamHash

*Syntax* uint8 EcuM\_CheckRamHash **(** void **)**

*Return value* uint8 0: RAM integrity test failed

<span id="page-134-3"></span>else: RAM integrity test passed

after a long SLEEP duration, RAM contents is still consistent. The check does not need to be exhaustive since this would consume quite some processing time during wakeups. A well designed check will execute quickly and detect RAM integrity defects with a sufficient probability. This specification does not make any assumption about the algorithm chosen for a particular ECU. The areas of RAM which will be checked have to be chosen carefully. It depends on the check algorithm itself and the task structure. Stack contents of the task executing the RAM check e.g. very likely cannot be checked. It is good practice to have the hash generation and checking in the same task and that this task is not preemptible and that there is only little activity between hash generation and hash check. The RAM check itself is provided by the system designer. In case of applied multi core and existence of Satellite-Ecu

*Description* This callout is intended to provide a RAM integrity test. The goal of this test is to ensure that

M(s): this API will be called by the Master-EcuM only.

Sequence (see section [7.5.5](#page-53-1) Activities in the WakeupRestart Sequence)

See also section [7.5.2](#page-48-1) Activities in the Halt Sequence.

<span id="page-134-1"></span>**8.5.4.8 EcuM\_DisableWakeupSources**

**[SWS\_EcuM\_02922]** d

The ECU Manager module invokes EcuM\_CheckRamHash early in the WakeupRestart

<span id="page-134-2"></span>**[SWS\_EcuM\_02987]** dWhen the RAM check fails on wakeup the ECU Manager module shall invoke [EcuM\\_ErrorHook](#page-124-3) with the parameter ECUM\_E\_RAM\_CHECK\_FAILED . It is left integrator's discretion to allow [EcuM\\_ErrorHook](#page-124-3) to relay the error to the DEM when he judges that the DEM will not write damaged NVRAM blocks.c*[\(SRS\\_BSW\\_-](#page-23-8)*

135 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-134-4"></span>**[SWS\_EcuM\_02921]** d

*Service ID [hex]* 0x43

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

c*()*

*[00339\)](#page-23-8)*

*Service Name* EcuM\_DisableWakeupSources

**)**

*Parameters (in)* wakeupSource –

*Service ID [hex]* 0x44

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-135-0"></span>**8.5.4.9 EcuM\_AL\_DriverRestart**

*Service Name* EcuM\_AL\_DriverRestart

*Syntax* void EcuM\_AL\_DriverRestart **(** void **)**

<span id="page-135-1"></span>wakeup case.

<span id="page-135-2"></span>**[SWS\_EcuM\_02923]** d

*Service ID [hex]* 0x45

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Syntax* void EcuM\_DisableWakeupSources **(**

determine which wakeup sources must be disabled.c*()*

<span id="page-135-3"></span>EcuM\_WakeupSourceType wakeupSource

*Description* The ECU Manager Module calls EcuM\_DisableWakeupSources to set the wakeup source(s)

The ECU Manager module invokes EcuM\_DisableWakeupSources in the Wakeup

**[SWS\_EcuM\_04084]** dThe ECU Manager module shall derive the wakeup sources to be disabled (and used as the wakeupSource parameter) from the internal pending events variable (NOT operation). The integration code used for this callout must

*Description* This callout shall provide driver initialization and other hardware-related startup activities in the

136 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Restart Sequence (see section [7.5.5](#page-53-1) Activities in the WakeupRestart Sequence)

defined in the wakeupSource bitfield so that they are not able to wake the ECU up.

The ECU Manager module invokes EcuM\_EcuM\_AL\_DriverRestart in the Wakeup

The ECU Manager module Configuration Tool shall generate a default implementation of the EcuM\_AL\_DriverRestart callout from the sequence of modules defined in the EcuMDriverRestartList configuration container (see ECUC\_EcuM\_00115). See also

Restart Sequence (see section [7.5.5](#page-53-1) Activities in the WakeupRestart Sequence)

[\[SWS\\_EcuM\\_02561\]](#page-41-4), [\[SWS\\_EcuM\\_02559\]](#page-41-1) and [\[SWS\\_EcuM\\_02730\]](#page-41-2).

<span id="page-136-3"></span>EcuM\_WakeupSourceType wakeupSource

*Description* The callout shall start the given wakeup source(s) so that they are ready to perform wakeup

The EcuM Manager module invokes EcuM\_StartWakeupSources in the WakeupValidation Sequence (see section [7.6.4](#page-58-0) Activities in the WakeupValidation Sequence).

EcuM\_WakeupSourceType wakeupSource

5

137 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-136-0"></span>**8.5.5 Callouts from the UP Phase**

<span id="page-136-4"></span>**[SWS\_EcuM\_02924]** d

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-136-2"></span>**8.5.5.2 EcuM\_CheckValidation**

*Service Name* EcuM\_CheckValidation

*Syntax* void EcuM\_CheckValidation **(**

**)**

<span id="page-136-5"></span>**[SWS\_EcuM\_02925]** d

*Service ID [hex]* 0x47

<span id="page-136-1"></span>**8.5.5.1 EcuM\_StartWakeupSources**

*Service Name* EcuM\_StartWakeupSources

**)**

*Parameters (in)* wakeupSource –

validation.

*Syntax* void EcuM\_StartWakeupSources **(**

4

*Description* This callout is called by the EcuM to validate a wakeup source. If a valid wakeup has been

The EcuM Manager module invokes EcuM\_CheckValidation in the WakeupValidation

Sequence (see section [7.6.4](#page-58-0) Activities in the WakeupValidation Sequence).

<span id="page-137-2"></span>EcuM\_WakeupSourceType wakeupSource

*Description* The callout shall stop the given wakeup source(s) after unsuccessful wakeup validation.

The EcuM Manager module invokes EcuM\_StopWakeupSources in the WakeupValidation Sequence (see section [7.6.4](#page-58-0) Activities in the WakeupValidation Sequence).

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

138 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

detected, it shall be reported to EcuM via EcuM\_ValidateWakeupEvent().

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-137-0"></span>**8.5.5.3 EcuM\_StopWakeupSources**

*Service Name* EcuM\_StopWakeupSources

**)**

*Parameters (in)* wakeupSource –

*Syntax* void EcuM\_StopWakeupSources **(**

<span id="page-137-3"></span>**[SWS\_EcuM\_02926]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-137-1"></span>**8.6 Scheduled Functions**

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

c*()*

*Parameters (in)* wakeupSource –

<span id="page-138-0"></span>**8.6.1 EcuM\_MainFunction**

*Service Name* EcuM\_MainFunction

*Syntax* void EcuM\_MainFunction **(** void **)**

<span id="page-138-4"></span>OS is up and running.

long as the shortest validation timeout.

*Description* The purpose of this service is to implement all activities of the ECU State Manager while the

c*[\(SRS\\_BSW\\_00425,](#page-24-5) [SRS\\_BSW\\_00373\)](#page-24-6)* To determine the period, the system de-

The shortest validation timeout typically should limit the period.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

• The function will perform wakeup validation (see 7.8 Wakeup Validation Protocol).

• As a rule of thumb, the period of this function should be approximately half as

EcuM\_MainFunction should not be called from tasks that may invoke runnable entities.

This chapter defines all interfaces which are required to fulfill the core functionality of

BswM\_EcuM\_CurrentWakeup BswM\_EcuM.h Function called by EcuM to indicate the current state

of a wakeup source.

partial network cluster.

channel.

wakeup source shall be started.

wakeup source shall be stopped.

BswM\_Deinit BswM.h Deinitializes the BSW Mode Manager.

BswM\_Init BswM.h Initializes the BSW Mode Manager.

CanSM\_StartWakeupSource CanSM.h This function shall be called by EcuM when a

CanSM\_StopWakeupSource CanSM.h This function shall be called by EcuM when a

ComM\_EcuM\_PNCWakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

ComM\_EcuM\_WakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

5

139 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

<span id="page-138-3"></span>**[SWS\_EcuM\_02837]** d

*Service ID [hex]* 0x18

signer should consider:

*Available via* SchM\_EcuM.h

<span id="page-138-1"></span>**8.7 Expected Interfaces**

the module.

<span id="page-138-2"></span>**[SWS\_EcuM\_02858]** d

Scheduler part of the RTE of the core on which it is called. This service releases all system resources allocated by the Basic Software Scheduler part on

system resources used by the Basic Software Scheduler part of the RTE for the core on which it is

events reported by BSW-modules.

if supported.

that core.

called.

4

Dem\_PreInit Dem.h Initializes the internal states necessary to process

Mcu\_GetResetReason Mcu.h The service reads the reset type from the hardware,

SchM\_Deinit SchM.h SchM\_Deinit is used to finalize Basic Software

SchM\_Init SchM.h SchM\_Init is intended to allocate and initialize

This chapter defines all interfaces which are required to fulfill an optional functionality

Adc\_Init Adc.h Initializes the ADC hardware units and driver.

Det\_Init Det.h Service to initialize the Default Error Tracer. Det\_ReportError Det.h Service to report development errors.

Can\_Init Can.h This function initializes the module. CanTrcv\_Init CanTrcv.h Initializes the CanTrcv module.

Eth\_Init Eth.h Initializes the Ethernet Driver EthSwt\_Init EthSwt.h Initializes the Ethernet Switch Driver EthTrcv\_Init EthTrcv.h Initializes the Ethernet Transceiver Driver

Fls\_Init Fls.h Initializes the Flash Driver.

FrTrcv\_Init FrTrcv.h This service initializes the FrTrcv.

GetCoreID Os.h The function returns a unique core identifier. 5

140 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Fr\_Init Fr.h Initializes the Fr.

Dem\_Init Dem.h Initializes or reinitializes this module.

Mcu\_Init Mcu.h This service initializes the MCU driver. Mcu\_PerformReset Mcu.h The service performs a microcontroller reset. Mcu\_SetMode Mcu.h This service activates the MCU power modes.

Dem\_Shutdown Dem.h Shuts down this module.

*API Function Header File Description*

GetResource Os.h –

ReleaseResource Os.h –

ShutdownOS Os.h – StartOS Os.h –

*API Function Header File Description*

c*()*

<span id="page-139-0"></span>**8.7.1 Optional Interfaces**

**[SWS\_EcuM\_02859]** d

of the module.

software or is a part of the IO Hardware Abstraction.

shut down. Allowed at TASK level and ISR level and also internally by the OS. The function will never return. The function will force other cores into a

OS(). The function starts the core specified by the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this function StartOS shall be called on the core.

4

IoHwAb\_Init<Init\_Id> IoHwAb.h Initializes either all the IO Hardware Abstraction

LinTrcv\_Init LinTrcv.h Initializes the Lin Transceiver Driver module.

ShutdownAllCores Os.h After this service the OS on all AUTOSAR cores is

StartCore Os.h It is not supported to call this function after Start

WdgM\_PerformReset WdgM.h Instructs the Watchdog Manager to cause a

*Description* This callback shall provide BSW module initializations to be called by the BSW Mode Manager. 5

141 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

shutdown.

watchdog reset.

*API Function Header File Description*

Gpt\_Init Gpt.h Initializes the GPT driver. Icu\_Init Icu.h This function initializes the driver.

Lin\_Init Lin.h Initializes the LIN module.

Ocu\_Init Ocu.h Service for OCU initialization. Port\_Init Port.h Initializes the Port Driver module. Pwm\_Init Pwm.h Service for PWM initialization.

Spi\_Init Spi.h Service for SPI initialization.

Wdg\_Init Wdg.h Initializes the module.

c*()*

<span id="page-140-0"></span>**8.7.2 Configurable interfaces**

**[SWS\_EcuM\_91001]** d

*Service ID [hex]* 0x28

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-140-1"></span>**8.7.2.1 Callbacks from the STARTUP phase**

*Syntax* void EcuM\_AL\_DriverInitBswM\_<x> **(** void **)**

*Service Name* EcuM\_AL\_DriverInitBswM\_<x>

4

The EcuM\_AL\_DriverInitBswM\_<x> callbacks are called by the BSW Mode Manager during initialization. The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitBswM\_<x> callbacks from the sequence of modules defined in the EcuMDriverInitListBswM configuration container (see

**[SWS\_EcuM\_04114]** dEcuM\_AL\_DriverInitBswM\_<x> is generated for every configured EcuMDriverInitListBswM. The name of the generated functions shall be EcuM\_ AL\_DriverInitBswM\_<x>, where <x> represents the short name of the EcuMDriverInit

This chapter specifies the port interfaces and ports needed to access the ECU Man-

The EcuM\_ShutdownTarget client-server interface allows an SW-C to select a shutdown target which will be respected during the next shutdown phase. Note that the ECU Manager module does not offer a port interface to allow a SW-C to initiate shut-

<span id="page-141-1"></span>**8.8.1 Ports and Port Interface for EcuM\_ShutdownTarget Interface**

*Available via* EcuM.h

ListBswM container.c*()*

ager module over the VFB.

<span id="page-141-2"></span>**8.8.1.1 General Approach**

<span id="page-141-3"></span>**8.8.1.2 Service Interfaces**

*Name* EcuM\_ShutdownTarget

*Comment* A SW-C can select a shutdown target using this interface

*Possible Errors* 0 E\_OK Operation successful

<span id="page-141-6"></span><span id="page-141-5"></span><span id="page-141-4"></span>1 E\_NOT\_OK Operation failed

142 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**[SWS\_EcuM\_03011]** d

*IsService* true *Variation* –

down, however.

ECUC\_EcuM\_00226). See also [\[SWS\\_EcuM\\_04142\]](#page-42-5).

<span id="page-141-0"></span>**8.8 Specification of the Port Interfaces**

c*()*

*Operation* GetLastShutdownTarget

*Variation* –

*Possible Errors* [E\\_OK](#page-141-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-141-4)

*Variation* –

*Parameters*

*Parameters*

*Operation* GetShutdownCause

*Operation* GetShutdownTarget

*Parameters*

*Comment* Returns the shutdown target of the previous shutdown

*Type* [EcuM\\_ShutdownTargetType](#page-154-0)

*Type* [EcuM\\_ShutdownModeType](#page-154-1)

shutdown

*Comment* Returns the selected shutdown cause as set by the operation SelectShutdownCause.

*Comment* The selected cause of the next shutdown

*Comment* Returns the currently selected shutdown target for the next shutdown as set by the operation

*Comment* The shutdown target of the next shutdown

5

143 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Comment* The sleep mode (if target is ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the

reset mechanism (if target is ECUM\_SHUTDOWN\_TARGET\_RESET) of the

*Type* [EcuM\\_ShutdownCauseType](#page-153-0)

*Type* [EcuM\\_ShutdownTargetType](#page-154-0)

*Type* [EcuM\\_ShutdownModeType](#page-154-1)

shutdown

*Comment* The shutdown target of the previous shutdown

*Comment* The sleep mode (if target is ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the

reset mechanism (if target is ECUM\_SHUTDOWN\_TARGET\_RESET) of the

shutdownTarget

*Direction* OUT

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-141-5)

shutdownCause

*Direction* OUT

SelectShutdownTarget.

*Direction* OUT

*Direction* OUT

*Variation* –

*Variation* – shutdownMode

shutdownTarget

*Variation* –

[E\\_NOT\\_OK](#page-141-5)

*Variation* – shutdownMode

4

*Possible Errors* [E\\_OK](#page-141-4)

*Comment* – *Variation* –

*Possible Errors* [E\\_OK](#page-141-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-141-4)

otherwise it shall be ignored.c*()*

*Parameters*

*Parameters*

c*()*

*Operation* SelectShutdownCause

*Operation* SelectShutdownTarget

[E\\_NOT\\_OK](#page-141-5)

shutdownCause

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-141-5)

shutdownTarget

*Direction* IN

*Variation* – shutdownMode

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-141-5)

*Type* [EcuM\\_ShutdownCauseType](#page-153-0)

*Comment* The selected shutdown cause

*Comment* The SW-C selects the cause corresponding to the next shutdown target

*Type* [EcuM\\_ShutdownTargetType](#page-154-0)

*Comment* The selected shutdown cause

*Type* [EcuM\\_ShutdownModeType](#page-154-1)

**[SWS\_EcuM\_02979]** dThe shutdownMode parameter shall determine the specific sleep or reset mode (see ECUC\_EcuM\_00132) relevant to SelectShutdownTarget, GetShutdownTarget and GetLastShutdownTarget. The ECU Manager module shall only use the shutdownMode parameter is if the shutdownTarget parameter is equal to ECUM\_SHUTDOWN\_TARGET\_SLEEP or ECUM\_SHUTDOWN\_TARGET\_RESET,

144 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Comment* The identfier of a sleep mode (if shutdownTarget is ECUM\_SHUTDOWN\_

TARGET\_SLEEP) or a reset mechanism (if shutdownTarget is ECUM\_ SHUTDOWN\_TARGET\_RESET) as defined by configuration.

<span id="page-144-0"></span>**8.8.2 Port Interface for EcuM\_BootTarget Interface**

A SW-C that wants to select a boot target must require the client-server interface Ecu

*Comment* A SW-C that wants to select a boot target must use the client-server interface EcuM\_Boot

<span id="page-144-4"></span><span id="page-144-3"></span>1 E\_NOT\_OK Operation failed

<span id="page-144-1"></span>**8.8.2.1 General Approach**

<span id="page-144-2"></span>**8.8.2.2 Service Interfaces**

*Name* EcuM\_BootTarget

*Operation* GetBootTarget

*Comment* Returns the current boot target

target

target

*Direction* OUT

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-144-4)

<span id="page-144-5"></span>Target.

*Possible Errors* 0 E\_OK Operation successful

*Type* [EcuM\\_BootTargetType](#page-153-1)

*Type* [EcuM\\_BootTargetType](#page-153-1)

*Comment* The selected boot target

145 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Comment* The currently selected boot target

**[SWS\_EcuM\_03012]** d

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-144-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-144-3)

*Operation* SelectBootTarget *Comment* Selects a boot target

*Parameters*

*Parameters*

c*()*

M\_BootTarget.

<span id="page-145-0"></span>**8.8.3 Port Interface for EcuM\_AlarmClock Interface**

cation of RTE [\[2\]](#page-16-4) for a description of port-defined argument values.

*Variation* {ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == True

<span id="page-145-6"></span>3 ECUM\_E\_EARLIER\_ ACTIVE

*Comment* Aborts the wakeup alarm previously set by this user

[ECUM\\_E\\_NOT\\_ACTIVE](#page-145-5)

*Comment* Sets the user's wakeup alarm to an absolute point in time

*Direction* IN

*Variation* –

[ECUM\\_E\\_PAST](#page-145-7)

[E\\_NOT\\_OK](#page-145-4)

*Type* [EcuM\\_TimeType](#page-153-2)

[ECUM\\_E\\_EARLIER\\_ACTIVE](#page-145-6)

current time

146 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[E\\_NOT\\_OK](#page-145-4)

A SW-C that wants to use an alarm clock must require the client-server interface Ecu M\_AlarmClock. The EcuM\_AlarmClock interface uses port-defined argument values to identify the user that manages its alarm clock. See [SWS\_Rte\_1350] in the Specifi-

*Comment* A SW-C that wants to use an alarm clock must use the client-server interface EcuM\_Alarm

<span id="page-145-3"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

5 ECUM\_E\_NOT\_ACTIVE No active alarm found

4 ECUM\_E\_PAST The desired point in time has already passed

*Comment* Absolute time in seconds. Note that, absolute alarms use knowledge of the

<span id="page-145-7"></span><span id="page-145-5"></span><span id="page-145-4"></span>An earlier alarm is already set

<span id="page-145-1"></span>**8.8.3.1 General Approach**

<span id="page-145-2"></span>**8.8.3.2 Service Interfaces**

*Name* EcuM\_AlarmClock

*Operation* AbortWakeupAlarm

*Operation* SetAbsWakeupAlarm

time

<span id="page-145-8"></span>Clock.

**[SWS\_EcuM\_04105]** d

*IsService* true

*Variation* – *Possible Errors* [E\\_OK](#page-145-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-145-3)

*Parameters*

*Possible Errors*

*Operation* SetClock

*Variation* –

*Possible Errors* [E\\_OK](#page-145-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-145-3)

<span id="page-146-1"></span>**8.8.4.1 General Approach**

server interface EcuM\_Time.

<span id="page-146-3"></span>**8.8.4.3 Service Interfaces**

**[SWS\_EcuM\_04109]** d

<span id="page-146-2"></span>**8.8.4.2 Data Types**

*Operation* SetRelWakeupAlarm

*Parameters*

*Parameters*

c*()*

*Comment* Sets the EcuM clock time to the provided value

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-145-4)

<span id="page-146-0"></span>**8.8.4 Port Interface for EcuM\_Time Interface**

[E\\_NOT\\_OK](#page-145-4)

time

*Type* [EcuM\\_TimeType](#page-153-2)

*Comment* Sets a user's wakeup alarm relative to the current point in time

*Type* [EcuM\\_TimeType](#page-153-2)

[ECUM\\_E\\_EARLIER\\_ACTIVE](#page-145-6)

The EcuM\_Time service does not have any specific data types.

*Comment* Relative time from now in seconds

A SW-C that wants to use the time functionality of the EucM must require the client-

147 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Comment* Absolute time in seconds since battery connect

time

*Name* EcuM\_Time

*Operation* GetCurrentTime

time

*Possible Errors* 0 E\_OK Operation successful

*Type* [EcuM\\_TimeType](#page-153-2)

*Type* [EcuM\\_TimeType](#page-153-2)

alarm.

*Direction* OUT

*Variation* –

<span id="page-147-0"></span>**8.8.5 Port Interface for EcuM\_StateRequest Interface**

[E\\_NOT\\_OK](#page-147-3)

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-147-3)

alarm clocks)

time

<span id="page-147-4"></span><span id="page-147-3"></span><span id="page-147-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Returns the current value of the EcuM clock (i.e. the time in seconds since battery connect)

*Comment* Absolute time in seconds since battery connect

*Comment* Returns the current value of the master alarm clock (the minimum absolute time of all user

<span id="page-147-1"></span>**[SWS\_EcuM\_04130]** dThe ECU State Manager module shall provide System Services for the following functionalities when the container EcuMModeHandling (see 10.2.1) is

148 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

*Comment* Absolute time in seconds for next wakeup. 0xFFFFFFFF means no active

*Comment* – *IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-147-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-147-2)

• requesting RUN

• releasing RUN

• requesting POST\_RUN

• releasing POST\_RUN

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

*Operation* GetWakeupTime

*Parameters*

*Parameters*

c*()*

available:

A SW-C which needs to keep the ECU alive or needs to execute any operations before the ECU is shut down shall require the client-server interface EcuM\_StateRequest. This interface uses port-defined argument values to identify the user that requests

modes. See [SWS\_Rte\_1350] for a description of port-defined argument values.

<span id="page-148-0"></span>**8.8.5.1 General Approach**

<span id="page-148-1"></span>**8.8.5.2 Data Types**

<span id="page-148-2"></span>**8.8.5.3 Service Interfaces**

*Name* EcuM\_StateRequest

*Operation* ReleasePOSTRUN

*Operation* ReleaseRUN

*Operation* RequestPOSTRUN

*Comment* Interface to request a specific ECU state

[E\\_NOT\\_OK](#page-148-4)

[E\\_NOT\\_OK](#page-148-4)

[E\\_NOT\\_OK](#page-148-4)

*Possible Errors* 0 E\_OK Operation successful

<span id="page-148-5"></span><span id="page-148-4"></span><span id="page-148-3"></span>1 E\_NOT\_OK Operation failed

149 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**[SWS\_EcuM\_04131]** d

*IsService* true *Variation* –

*Comment* – *Variation* – *Possible Errors* [E\\_OK](#page-148-3)

*Comment* – *Variation* – *Possible Errors* [E\\_OK](#page-148-3)

*Comment* – *Variation* – *Possible Errors* [E\\_OK](#page-148-3)

No data types are needed for this interface.

*Operation* RequestRUN

<span id="page-149-1"></span>**8.8.6.1 General Approach**

the following modes:

• STARTUP

• POST\_RUN

• SHUTDOWN

c*[\(SRS\\_ModeMgm\\_09116\)](#page-25-8)*

• RUN

• SLEEP

[E\\_NOT\\_OK](#page-148-4)

<span id="page-149-0"></span>**8.8.6 Port Interface for EcuM\_CurrentMode Interface**

tions modes are completely handled by the application itself.

Rte\_StatusType Rte\_Switch\_currentMode\_currentMode(

ous requirement. The return value shall be ignored.

mode ports when the mode change occurs.

Rte\_ModeType\_EcuM\_Mode mode)

interface EcuM\_CurrentMode.c*()*

<span id="page-149-2"></span>**[SWS\_EcuM\_04132]** dThe mode port of the ECU State Manager module shall declare

This definition is a simplified view of ECU Modes that applications do need to know. It does not restrict or limit in any way how application modes could be defined. Applica-

**[SWS\_EcuM\_04133]** dMode changes shall be notified to SW-Cs through the RTE

This specification assumes that the port name is currentMode and that the direct API

where mode is the new mode to be notified. The value range is specified by the previ-

A SW-C which wants to be notified of mode changes should require the mode switch

150 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

of RTE will be used. Under these conditions mode changes signaled by invoking

*Comment* – *Variation* – *Possible Errors* [E\\_OK](#page-148-3)

c*()*

The mode declaration group EcuM\_Mode represents the modes of the ECU State

<span id="page-150-4"></span>POST\_RUN – RUN – SHUTDOWN – SLEEP –

<span id="page-150-5"></span><span id="page-150-3"></span>STARTUP –

<span id="page-150-0"></span>**8.8.6.2 Data Types**

initialMode = STARTUP

**[SWS\_EcuM\_04107]** d

};

*Modes*

c*()*

c*()*

Manager module that will be notified to the SW-Cs.

{ STARTUP, RUN, POST\_RUN, SLEEP, SHUTDOWN }

ModeDeclarationGroup EcuM\_Mode {

*Name* EcuM\_Mode

*Initial mode* [STARTUP](#page-150-3)

*On transition value* –

*Description* –

<span id="page-150-1"></span>**8.8.6.3 Service Interfaces**

*Name* EcuM\_CurrentMode

*Comment* Interface to read the current ECU mode

<span id="page-150-2"></span>**8.8.7 Definition of the ECU Manager Service**

*ModeGroup* currentMode [EcuM\\_Mode](#page-150-4)

This section provides guidance on the definition of the ECU Manager module Service. Note that these definitions can only be completed during ECU configuration (since certain ECU Manager module configuration parameters determine the number of ports

151 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**[SWS\_EcuM\_04108]** d

*IsService* true *Variation* –

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER

provided by the ECU Manager module service). Also note a SW-C's implementation

In an AUTOSAR system, there are ports both above and below the RTE. The ECU Manager module service description defines ports provided to the RTE and the descriptions of every SW-C that uses this service must contain "service ports" which

*Description* Provides an interface to SW-Cs to select a new shutdown target and query the current shutdown

*Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

*Description* Provides an interface to SW-Cs to select a new boot target and query the current boot target. *Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

*Description* Provides to SW-Cs an alarm clock. The EcuM\_AlarmClock port uses port-defined argument values

152 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMAlarm

*Argument Value(s) Value* {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUser Config/EcuMFlexUser.value)}

does not depend on these definitions.

The EcuM provides the following ports:

*Name* ShutdownTarget\_{UserName}

target.

*Name* BootTarget\_{UserName}

*Name* AlarmClock\_{UserName}

*Port Defined Type* [EcuM\\_UserType](#page-152-0)

Clock.SHORT-NAME)}

**[SWS\_EcuM\_04111]** d

**[SWS\_EcuM\_04110]** d

**[SWS\_EcuM\_03017]** d

**[SWS\_EcuM\_04113]** d

c*()*

c*()*

c*()*

required these ECU Manager module ports from the RTE.

*Kind* ProvidedPort *Interface* [EcuM\\_ShutdownTarget](#page-141-6)

MFlexUser.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [EcuM\\_BootTarget](#page-144-5)

*Kind* ProvidedPort *Interface* [EcuM\\_AlarmClock](#page-145-8)

*Variation* {ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == true

to identify the user that manages its alarm clock.

MFlexUser.SHORT-NAME)}

*Name* time

*Variation* –

**[SWS\_EcuM\_04135]** d

**[SWS\_EcuM\_04112]** d

*Description* – *Variation* –

**[SWS\_EcuM\_91004]** d

*Kind* Type *Derived from* uint8

*Variation* –

**[SWS\_EcuM\_04102]** d

<span id="page-152-0"></span>*Name* EcuM\_UserType

*Available via* Rte\_EcuM\_Type.h

*Name* currentMode

The EcuM provides the following types:

*Description* Unique value for each user.

*Name* StateRequest\_{UserName}

*Port Defined Type* [EcuM\\_UserType](#page-152-0)

c*()*

c*()*

c*()*

c*()*

*Kind* ProvidedPort *Interface* [EcuM\\_Time](#page-147-4)

*Kind* ProvidedPort *Interface* [EcuM\\_StateRequest](#page-148-5)

MFlexUser.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [EcuM\\_CurrentMode](#page-150-5)

*Description* Provides an interface to SW-Cs to request state changes of the ECU state. The port uses

*Argument Value(s) Value* {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUser Config/EcuMFlexUser.value)} *Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

153 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

port-defined argument values to identify the user.

*Description* Provides the EcuM's time service to SWCs

application

<span id="page-153-1"></span>1 The ECU will boot into the OEM bootloader

2 The ECU will boot into the system

supplier bootloader

state for shutdown

Manager requests a shutdown due to a service request

failure

<span id="page-153-2"></span>*Name* EcuM\_TimeType

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_BootTargetType

*Description* This data type represents the time of the ECU Manager module.

ECUM\_BOOT\_TARGET\_OEM\_

ECUM\_BOOT\_TARGET\_SYS\_

BOOTLOADER

BOOTLOADER

ECUM\_BOOT\_TARGET\_APP 0 The ECU will boot into the

<span id="page-153-0"></span>ECUM\_CAUSE\_UNKNOWN 0 No cause was set.

*Description* This type describes the cause for a shutdown by the ECU State Manager. It can be extended by

154 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

ECUM\_CAUSE\_ECU\_STATE 1 ECU state machine entered a

ECUM\_CAUSE\_WDGM 2 Watchdog Manager detected a

ECUM\_CAUSE\_DCM 3 Diagnostic Communication

*Description* This type represents the boot targets the ECU Manager module can be configured with. The default boot target is ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER.

*Kind* Type *Derived from* uint32

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

**[SWS\_EcuM\_04045]** d

*Kind* Type *Derived from* uint8

*Variation* –

**[SWS\_EcuM\_04101]** d

*Available via* Rte\_EcuM\_Type.h

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_ShutdownCauseType

configuration.

c*()*

**[]** d

*Range*

c*()*

*Range*

c*()*

Configured Sleep Modes

<span id="page-154-1"></span>{256 + ecuc(EcuM/Ecu MConfiguration/Ecu MFlexConfiguration/ EcuMResetMode.Ecu MResetModeId)}

{ecuc(EcuM/ Ecu MConfiguration/Ecu MCommon Configuration/Ecu MSleepMode.Ecu MSleepModeId)}

<span id="page-154-0"></span>0x0 –

0x1 –

0x2 –

**[SWS\_EcuM\_04094]** dIn the case of a MultiCore ECU, the EcuM AUTOSAR service

Although the EcuM service interfaces are available on every core (see section 7.9 Multi Core for details), the EcuC allows the provided ports to be bound to the interface on a particular partition, and therefore to a particular core (see the Specification of ECU Configuration [5]) and only that port will be visible to the VFB. In the case of Multi-Core, this should be bound to the master core. SW-Cs and CDDs on the ECU that need to access EcuM Services can access the master core via the IOC as generated by the

**[SWS\_EcuM\_04095]** dIn the case of a MultiCore ECU, the EcuM C-API Interfaces (Standardized Interfaces) which are used by other BSW modules shall be offered in

155 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

(Standardized AUTOSAR Interfaces) may be offered on one or more cores.c*()*

*Name* EcuM\_ShutdownModeType

{ecuc(EcuM/EcuMConfiguration/ EcuMFlexConfiguration/Ecu MResetMode.SHORT-NAME)}

{ecuc(EcuM/EcuMConfiguration/ EcuMCommonConfiguration/Ecu MSleepMode.SHORT-NAME)}

ECUM\_SHUTDOWN\_TARGET\_

ECUM\_SHUTDOWN\_TARGET\_

ECUM\_SHUTDOWN\_TARGET\_

*Description* This data type represents the modes of the ECU Manager module.

*Range* Configured Reset Modes

*Kind* Type *Derived from* uint16

*Variation* –

**[SWS\_EcuM\_04136]** d

*Kind* Type *Derived from* uint8

*Description* – *Variation* –

c*()*

*Range*

c*()*

RTE.

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_ShutdownTargetType

SLEEP

RESET

OFF

*Available via* Rte\_EcuM\_Type.h

every partition a EcuM runs in.c*()*

The C-API interfaces which are used by other BSW module to communicate with the EcuM are offered by every EcuM instance because every EcuM instance can do some independent actions. If BSW modules want to use the EcuM but are inside partitions that contain no own EcuM instance. These modules can use the SchM functions to

<span id="page-155-1"></span>**[SWS\_EcuM\_03009]** dIf Development Error Detection is enabled for this module, then all functions shall test input parameters and running conditions and use the following

Specific development errors are listed in the functions, where they apply.c*[\(SRS\\_BSW\\_-](#page-23-9)*

156 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

cross partition boundaries.

<span id="page-155-0"></span>**8.9 API Parameter Checking**

• ECUM\_E\_SERVICE\_DISABLED

• ECUM\_E\_PARAM\_POINTER

• ECUM\_E\_INVALID\_PAR

error codes in an adequate way:

• ECUM\_E\_UNINIT

*[00323\)](#page-23-9)*

Sequence charts showing the behavior of the ECU Manager module in various states are contained in the flow of the specification text. The following list shows all sequence

The Wake-up Sequences show how a number of modules cooperate to put the ECU into a sleep state to be able to wake up and startup the ECU when a wake up event

The General Purpose Timer (GPT) is one of the possible wake up sources. Usually the GPT is started before the ECU is put to sleep and the hardware timer causes an interrupt when it expires. The interrupt wakes the microcontroller, and executes the interrupt handler in the GPT module. It informs the ECU State Manager module that a GPT wake up has occurred. In order to distinguish different GPT channels that caused the wake up, the integrator can assign a different wake up source identifier to each

157 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

GPT channel. Figure [9.1](#page-157-0) shows the corresponding sequence of calls.

<span id="page-156-0"></span>**9 Sequence Charts**

charts presented in this specification.

• Figure [7.3](#page-34-2) - STARTUP Phase

• Figure [7.4](#page-36-0) - StartPreOS Sequence

• Figure [7.5](#page-38-2) - StartPostOS Sequence

• Figure [7.7](#page-43-4) - SHUTDOWN Phase

• Figure [7.8](#page-44-2) - OffPreOS Sequence

• Figure [7.9](#page-45-0) - OffPostOS Sequence

• Figure [7.11](#page-48-4) - GoSleep Sequence

• Figure [7.14](#page-54-1) - WakeupRestart Sequence

• Figure [7.16](#page-59-0) - The WakeupValidation Sequence

• Figure [7.10](#page-47-0) - SLEEP Phase

• Figure [7.12](#page-50-0) - Halt Sequence

• Figure [7.13](#page-52-0) - Poll Sequence

<span id="page-156-2"></span>**9.2 Wakeup Sequences**

<span id="page-156-3"></span>**9.2.1 GPT Wakeup Sequences**

has occurred.

<span id="page-156-1"></span>**9.1 State Sequences**

«module» Gpt

Integration Code «Peripheral»

 

HALT

 

 

 

 -  -

«module» Os

-

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

-

 

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

Gpt\_EnableWakeup()

 

"#

Gpt\_CheckWakeup()

EcuM\_CheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent()

<span id="page-157-0"></span> 

**Figure 9.1: GPT wake up by interrupt**

If the GPT hardware is capable of latching timer overruns, it is also possible to poll the

158 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_DisableWakeup(Gpt\_ChannelType)

Gpt\_DisableWakeup()

 

 

!

 - 

!

Return from interrupt()

Wakeup interrupt()

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_EnableWakeupSources()

SLEEP

WAKEUP I

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

ReleaseResource()

GPT for wake ups as shown in Figure [9.2](#page-158-0) .

EcuM\_DisableWakeupSources()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

DisableAllInterrupts()

GetResource() GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

«module» Mcu

AUTOSAR CP R20-11

   -

!

GPT Hardware

«module» Gpt

-

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

EcuM\_SetWakeupEvent()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Os

Integration Code «module»

«module» EcuM

GOSLEEP

SLEEP

loop WHILE no pending/validated events

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeup()

EcuM\_SleepActivity()

EcuM\_SleepActivity()

EcuM\_EnableWakeupSources()

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

GetResource() GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_DisableWakeupSources()

opt Wakeup detected

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EnableAllInterrupts()

DisableAllInterrupts()

ReleaseResource()

WAKEUP I

 -

Gpt\_EnableWakeup()

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

" - 
 -

**Figure 9.2: GPT wake up by polling**

159 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Gpt\_DisableWakeup()

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_DisableWakeup(Gpt\_ChannelType)

Gpt\_CheckWakeup()

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

<span id="page-158-0"></span> 

 

 

-

-

«module» Mcu

 

 

 -

 -- 

 

 - ! 

 --

 

<span id="page-159-0"></span>**9.2.2 ICU Wakeup Sequences**

checked directly as shown in Figure 38.

The Input Capture Unit (ICU) is another wake up source. In contrast to GPT, the ICU driver is not itself the wake up source. It is just the module that processes the wake up interrupt. Therefore, only the driver of the wake up source can tell if it was responsible for that wake up. This makes it necessary for EcuM\_CheckWakeup (see [\[](#page-132-4) [SWS\\_EcuM\\_02929\]](#page-132-4)) to ask the module that is the actual wake up source. In order to know which module to ask, the ICU has to pass the identifier of the wake up source to EcuM\_CheckWakeup. For shared interrupts the Integration Code may have to check multiple wake up sources within EcuM\_CheckWakeup (see [\[SWS\\_EcuM\\_02929\]](#page-132-4)). To this end, the ICU has to pass the identifiers of all wake up sources that may have caused this interrupt to EcuM\_CheckWakeup. Note that, EcuM\_WakeupSourceType (see [8.2.3](#page-100-1) EcuM\_WakeupSourceType) contains one bit for each wake up source, so that multiple wake up sources can be passed in one call. Figure [9.3](#page-160-0) shows the resulting sequence of calls. Since the ICU is only responsible for processing the wake up interrupt, polling the ICU is not sensible. For polling the wake up sources have to be

160 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Wakeup Source

 - -

 - - - --

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources()

GetResource()

DisableAllInterrupts()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

SLEEP

WAKEUP I

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EcuM\_DisableWakeupSources()

ReleaseResource()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

activate PLL()

Integration Code «module»

«module» Mcu

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

 - - -

 - - --

> -! -

  --

Icu\_EnableWakeup()

Icu\_EnableWakeup(Icu\_ChannelType)

-

EcuM\_CheckWakeup()

<Module>\_CheckWakeup()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent()

<Module>\_CheckWakeup (EcuM\_WakeupSourceType)

Icu\_DisableWakeup()

Icu\_DisableWakeup(Icu\_ChannelType)

-

-

<span id="page-160-0"></span>--- - - --

**Figure 9.3: ICU wake up by interrupt**

161 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 -

 

«module» Os

AUTOSAR CP R20-11


 

-

" #

Wakeup interrupt()

Return from interrupt()

«Peripheral» ICU Hardware

> -

«module» Icu

<span id="page-161-0"></span>**9.2.3 CAN Wakeup Sequences**

code of EcuM\_CheckWakeup().

Wakeup() was called with.

to configure them with different wake up sources.

ager module.

On CAN a wake up can be detected by the transceiver or the communication controller using either an interrupt or polling. Wake up source identifiers should be shared between transceiver and controller as the ECU State Manager module only needs to know the network that has woken up and passes that on to the Communication Man-

In interrupt case or in shared interrupt case it is not clear which specific wake up source (CAN controller, CAN transceiver, LIN controller etc.) detected the wake up. Therefore the integrator has to assign the derived wakeupSource of EcuM\_ CheckWakeup(wakeupSource), which could stand for a shared interrupt or just for an interrupt channel, to specific wake up sources which are passed to CanIf\_Check Wakeup(WakeupSource). So here the parameters wakeupSource from EcuM\_Check Wakeup() could be different to WakeupSource of CanIf\_CheckWakeup or they could equal. It depends on the hardware topology and the implementation in the integrator

During CanIf\_CheckWakeup(WakeupSource) the CAN Interface module (CanIf) will check if any device (CAN communication controller or transceiver) is configured with the value of "WakeupSource". If this is the case, the device is checked for wake up via the corresponding device driver module. If the device detected a wake up, the device driver informs EcuM via EcuM\_SetWakeupEvent(sources). The parameter "sources" is set to the configured value at the device. Thus it is set to the value CanIf\_Check

Multiple devices might be configured with the same wake up source value. But if devices are connected to different bus medium and they are wake-able, it makes sense

The following CAN Wake-up Sequences are partly optional, because there is no specification for the "Integration Code". Thus it is implementation specific if e.g. during Ecu

162 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

M\_CheckWakeup() the CanIf is called to check the wake up source.


 -

!

Wakeup interrupt()

Return from interrupt()

 - 

«module» CanTrcv

«module» Can

 

-\$ - &- -%-\$ - -

CanTrcv\_SetWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

 - -

«module» CanIf

 \$ %-- &-

«module» Icu

 -

"#-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

-

-

CanTrcv\_CheckWakeup(uint8): Std\_ReturnType

  --

 - --

> - - - 
> --

 - -

«module» Mcu

 - - -

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

Icu\_EnableWakeup(Icu\_ChannelType)

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

CanIf\_CheckWakeup(EcuM\_WakeupSourceType):

activate PLL()

> <span id="page-162-0"></span>--- - - --

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

Icu\_DisableWakeup(Icu\_ChannelType)

 -

**Figure 9.4: CAN transceiver wake up by interrupt**

163 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

CanTrcv\_SetWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

«module» Os

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

ReleaseResource(uint8)

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

Std\_ReturnType

AUTOSAR CP R20-11

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

 --

Figure [9.4](#page-162-0) shows the CAN transceiver wakeup via interrupt. The interrupt is usually

A CAN controller wakeup by interrupt works similar to the GPT wakeup. Here the interrupt handler and the CheckWakeup functionality are both encapsulated in the CAN

> «module» CanIf

«module» Icu

-

 

Can\_CheckWakeup(Std\_ReturnType, uint8)

<span id="page-163-0"></span>%  \$ 

**Figure 9.5: CAN controller wake up by interrupt**

164 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

handled by the ICU Driver as described in Chapter [9.2.2.](#page-159-0)

«module» Mcu

HALT

CanIf\_CheckWakeup(EcuM\_WakeupSourceType):

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Std\_ReturnType

Driver module, as shown in Figure [9.5](#page-163-0) .

«module» Os

Integration Code

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

> Activate PLL()

GetResource(uint8)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode()

DisableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

ReleaseResource(uint8)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION AUTOSAR CP R20-11

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

«module» CanTrcv

 !    " 

Return from interrupt()

Wakeup interrupt()

  # \$    %  &

«module» Can

Wake up by polling is possible both for CAN transceiver and controller. The ECU State Manager module will regularly check the CAN Interface module, which in turn asks either the CAN Driver module or the CAN Transceiver Driver module depending on the wake up source parameter passed to the CAN Interface module, as shown in Figure

165 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[9.6](#page-165-0) .

«module» CanTrcv

 

«module» Can

 

CanTrcv\_CheckWakeup(Std\_ReturnType, uint8)

Can\_CheckWakeup(Std\_ReturnType, uint8)

 

-

 -

> -

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

CanIf\_CheckWakeup(EcuM\_WakeupSourceType):

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

-

-

«module» Mcu

«module» Os

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

loop WHILE no pending/validated events

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

EcuM\_SleepActivity()

[CAN Controller]

[CAN Transceiver]

opt Wakeup Detected

opt Wakeup Detected

alt WakeupSource parameter of CanIf\_CheckWakeup()

Std\_ReturnType

EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource(uint8)

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

 

 "-

 -- 

 -  -

<span id="page-165-0"></span>**Figure 9.6: CAN controller or transceiver wake up by polling**

166 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

 

 

  -

  ! 

 

 - # \$ 

«module» Icu

 

 --

«module» CanIf

AUTOSAR CP R20-11

«Peripheral» CanController

«Peripheral» CAN Transceiver Hardware

After the detection of a wake up event from the CAN transceiver or controller by either interrupt or polling, the wake up event can be validated (see [\[SWS\\_EcuM\\_02566\]](#page-59-1)). This is done by switching on the corresponding CAN transceiver and controller in EcuM\_StartWakeupSources (see [\[SWS\\_EcuM\\_02924\]](#page-136-4)). It depends on the used CAN transceivers and controllers, which function calls in Integrator Code EcuM\_Start WakeupSource are necessary. In Figure [9.7](#page-167-0) e.g. the needed function calls to start and

Note that, although controller and transceiver are switched on, no CAN message will

Only when the corresponding PDU channel modes of the CanIf are set to "Online", it

The CanIf recognizes the successful reception of at least one message and records it as a successful validation. During validation the ECU State Manager module regularly checks the CanIf in Integrator Code EcuM\_CheckValidation (see

The ECU State Manager module will, after successful validation, continue the normal

Otherwise, it will shutdown the CAN controller and transceiver in EcuM\_StopWakeup

167 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

startup of the CAN network via the Communication Manager module.

Sources (see [\[SWS\\_EcuM\\_02926\]](#page-137-3)) and go back to sleep.

The resulting sequence is shown in Figure [9.7](#page-167-0) .

stop the wake up sources from CAN state manager module are mentioned.

be forwarded by the CAN interface module (CanIf) to any upper layer module.

will forward CAN messages.

[\[SWS\\_EcuM\\_02925\]](#page-136-5)).

«module» Icu

-

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

<span id="page-167-0"></span>**Figure 9.7: CAN wake up validation**

168 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Integration Code «module»

«module» CanSM

Mcu

 

CanIf\_CheckValidation(EcuM\_WakeupSourceType)

 

 

 
-

 

 - 

«module» EcuM

WAKEUP VALIDATION

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

Start validation timeout()

CanSM\_StartWakeupSource(Std\_ReturnType,

loop Validate Wakeup Event

NetworkHandleType)

alt Check Validation Result [SUCCESSFUL VALIDATION]

> Stop validation timeout()

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

[NO VALIDATION YET]

[VALIDATION TIMEOUT]

NetworkHandleType)

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

CanSM\_StopWakeupSource(Std\_ReturnType,

Detect validation timeout()

GOSLEEP

AUTOSAR CP R20-11

«module» CanIf

<span id="page-168-0"></span>**9.2.4 LIN Wakeup Sequences**

handled by the ICU Driver as described in Chapter [9.2.2](#page-159-0) .

Figure [9.8](#page-169-0) shows the LIN transceiver wakeup via interrupt. The interrupt is usually

169 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» LinTrcv

«module» LinIf

«module» Icu

«module» Mcu

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Icu\_EnableWakeup(Icu\_ChannelType)

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

<span id="page-169-0"></span>)  \$ 

**Figure 9.8: LIN transceiver wake up by interrupt**

170 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» Os

Activate PLL()

Mcu\_SetMode(Mcu\_ModeType)

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

DisableAllInterrupts()

GetResource(uint8)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource(uint8)

EnableAllInterrupts()

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

Icu\_DisableWakeup(Icu\_ChannelType)

Mcu\_SetMode()

«module» Lin

  ! # \$% % 
  

Wakeup interrupt()

Return from interrupt()

 % &    ' 

 % ( \$    ) # \*

     !"#" 

LinTrcv\_CheckWakeup(uint8)

AUTOSAR CP R20-11

«Peripher... Lin Transceiver Hardware

«module» LinTrcv

 ! 

Wakeup interrupt()

Return from interrupt()

Lin\_CheckWakeup(uint8)

 - -

 - - - --

 -

+


# -

 - 

As shown in Figure [9.9](#page-170-0) , the LIN controller wake up by interrupt works similar to the CAN controller wake up by interrupt. In both cases the Driver module encapsulates the

> «module» Icu

 - - - 

-- -

 !-

'()  !--

 -

 !- & - --

 -- - -

-

 - - -

«module» Mcu

HALT

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

--- - - --

",-

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

-

-

 '() 

" -

<span id="page-170-0"></span>\$ -

 -

-

 
# 
# ! -

%-

**Figure 9.9: LIN controller wake up by interrupt**

171 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

  #

«module» Os

«module» LinIf

> -!-

 

 -\* -

«module» Lin

interrupt handler.

EcuM

GOSLEEP

SLEEP

WAKEUP I

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

«module» Integration Code

DisableAllInterrupts()

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

Activate PLL()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode(Mcu\_ModeType)

AUTOSAR CP R20-11

«Peripheral» LinController/UART

«module» Lin

 - -

# -

 -

 

Lin\_CheckWakeup(uint8)

LinTrcv\_CheckWakeup(uint8)

\*

 

Wake up by polling is possible for LIN transceiver and controller. The ECU State Manager module will regularly check the LIN Interface module, which in turn asks either the LIN Driver module or the LIN Transceiver Driver module, as shown in Figure [9.10](#page-171-0) .

> «module» Icu

 - 

 

  - - 

 

' -

 

%& #-

«module» Mcu

-

-

!" -

 

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

# -

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM

GOSLEEP

SLEEP

GetResource(uint8)

loop WHILE no pending/validated events

alt WakeupSource parameter of LinIf\_CheckWakeup()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

WAKEUP I

ReleaseResource(uint8)

\$ 

Note that LIN does not require wakeup validation.

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

<span id="page-171-0"></span> 

 

 

**Figure 9.10: LIN controller or transceiver wake up by polling**

172 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«module» Os

«module» LinIf

   -

 -

 

> -

( -

 # - #

-

AUTOSAR CP R20-11

«module» LinTrcv

 

«Peripheral» Lin Transceiver Hardware

<span id="page-172-0"></span>**9.2.5 FlexRay Wakeup Sequences**

[9.2.2.](#page-159-0)

For FlexRay a wake up is only possible via the FlexRay transceivers. There are two transceivers for the two different channels in a FlexRay cluster. They are treated as belonging to one network and thus, there should be only one wake up source identifier configured for both channels. Figure [9.11](#page-173-0) shows the FlexRay transceiver wakeup via interrupt. The interrupt is usually handled by the ICU Driver as described in Chapter

173 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

«Peripheral» FlexRay Controller

   -

«module» FrTrcv

!

 \$#%

'(

Wakeup interrupt()

FrTrcv\_CheckWakeupByTransceiver(uint8)

FrTrcv\_CheckWakeupByTransceiver()

-

Icu\_EnableWakeup(Icu\_ChannelType)

Icu\_EnableWakeup()

HALT

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

FrIf\_CheckWakeupByTransceiver(uint8,

Fr\_ChannelType)

activate PLL()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_CheckWakeup()

FrIf\_CheckWakeupByTransceiver()

Icu\_DisableWakeup(Icu\_ChannelType)

Icu\_DisableWakeup()

«module» Mcu

«module» Os

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource()

DisableAllInterrupts()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_EnableWakeupSources()

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

ReleaseResource()

EcuM\_DisableWakeupSources()

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

opt Wakeup detected

 

 

 

 

"#

EcuM\_SetWakeupEvent()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<span id="page-173-0"></span> 

 

**Figure 9.11: FlexRay transceiver wake up by interrupt**

174 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 - 

!

Return from interrupt()

 

!

«module» Icu

 

«module» FrIf

 

«module» Fr

 -

 - 

 -

 &!! \$#%

AUTOSAR CP R20-11

«Peripheral» FlexRay Transceiver Hardware

 - 

«Periphe... FlexRay Controller

«module» FrTrcv

«module» Fr

 

 !  ! 

FrTrcv\_CheckWakeupByTransceiver(uint8)

FrTrcv\_CheckWakeupByTransceiver()

 &

 \$
"% -

 \$
"% -

 

 

Note that in EcuM\_CheckWakeup (see [\[SWS\\_EcuM\\_02929\]](#page-132-4)) there need to be two

«module» FrIf

separate calls to FrIf\_WakeupByTransceiver, one for each FlexRay channel.

«module» Icu

 

 

 -

 -- 

 

 -

# -

 --

 ! 

«module» Mcu

-

 -

-

-

EcuM\_SetWakeupEvent()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

FrIf\_CheckWakeupByTransceiver()

FrIf\_CheckWakeupByTransceiver(uint8,

Fr\_ChannelType)

" -  -

 

**Figure 9.12: FlexRay transceiver wake up by polling**

175 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

 

«module» Os

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

DisableAllInterrupts()

EnableAllInterrupts()

GetResource()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

loop WHILE no pending/validated events

EcuM\_SleepActivity()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

opt Wakeup detected

EcuM\_CheckWakeupEvent()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

ReleaseResource()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

AUTOSAR CP R20-11

«Peripheral» FlexRay Transceiver Hardware

<span id="page-175-0"></span>**10 Configuration specification**

of the parameters describe Chapters 7 and Chapter 8.

tainers.

module ECU Manager.

In general, this chapter defines configuration parameters and their clustering into con-

Chapters 10.1 and 10.2 specify the structure (containers) and the parameters of the

The following chapters summarize all configuration parameters. The detailed meanings

The following containers contain various references to initialization structures of BSW modules. NULL shall be a valid reference meaning 'no configuration data available' but

176 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

Chapter 10.3 specifies published information of the module ECU State Manager.

<span id="page-175-1"></span>**10.1 Common Containers and configuration parameters**

only if the implementation of the initialized BSW module supports this.

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

of the ECU State Manager.

configuration parameters.

configuration parameters for the EcuMFlex.

Only applicable if EcuMFlex is implemented.

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+subContainer

<span id="page-176-0"></span>**10.1.1 EcuM**

EcuM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> EcuMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> > EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Module Description** Configuration of the EcuM (ECU State Manager) module.

**Figure 10.1: EcuM configuration overview**

[EcuMConfiguration](#page-179-1) 1 This container contains the configuration (parameters)

177 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[EcuMFlexGeneral](#page-195-2) 0..1 This container holds the general, pre-compile

[EcuMGeneral](#page-177-1) 1 This container holds the general, pre-compile

EcuMGeneral: EcucParamConfContainerDef

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

+container

**Module SWS Item** ECUC\_EcuM\_00225

<span id="page-176-1"></span>true

**Container Name Multiplicity Scope / Dependency**

**Module Name** EcuM

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

EcuMDevErrorDetect: EcucBooleanParamDef defaultValue = false

EcuMMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF

+parameter

<span id="page-177-1"></span>+parameter

**Figure 10.2: EcuMGeneral configuration overview**

**Description** This container holds the general, pre-compile configuration

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter defines the schedule period of EcuM\_MainFunction.

178 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Name** EcuMMainFunctionPeriod [ECUC\_EcuM\_00121]

Unit: [s]

parameters.

**Name** EcuMDevErrorDetect [ECUC\_EcuM\_00108]

+parameter

EcuMVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-177-0"></span>**10.1.2 EcuMGeneral**

EcuMGeneral: EcucParamConfContainerDef

**SWS Item** [ECUC\_EcuM\_00116]

**Container Name** EcuMGeneral

**Parent Container** [EcuMGeneral](#page-177-1)

**Type** EcucBooleanParamDef

false

**Parent Container** [EcuM](#page-176-1)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EcuMGeneral](#page-177-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value**

**Range** ]0 .. INF[

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [EcuMGeneral](#page-177-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Default Value** false

false

**Name** EcuMVersionInfoApi [ECUC\_EcuM\_00149]

**Description** Switches the version info API on or off

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

179 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

+subContainer

+subContainer

+subContainer

<span id="page-179-1"></span>+subContainer

1 This container contains the common configuration (parameters) of the ECU State Manager.

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

EcuMDefaultShutdownTarget: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

EcuMDefaultAppMode: EcucReferenceDef

+reference +destination

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

EcuMDriverInitListOne: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +subContainer

EcuMOSResource: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

EcuMDriverRestartList: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EcuMDriverInitListZero: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.3: EcuMConfiguration configuration overview**

**Description** This container contains the configuration (parameters) of the ECU

180 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

+subContainer

State Manager.

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_EcuM\_00103] **Container Name** EcuMConfiguration

**Parent Container** [EcuM](#page-176-1)

**Configuration Parameters**

**Included Containers**

[EcuMCommon](#page-180-2) [Configuration](#page-180-2)

+subContainer

+reference

EcuMConfigConsistencyHash: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

<span id="page-179-0"></span>**10.1.3 EcuMConfiguration**

EcuMConfiguration: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

[EcuMFlexConfiguration](#page-199-1) 0..1 This container contains the configuration (parameters) of the EcuMFlex.

**Description** This container contains the common configuration (parameters) of the

**Description** In the pre-compile and link-time configuration phase a hash value is

<span id="page-180-1"></span>ECU State Manager.

**Name** EcuMConfigConsistencyHash [ECUC\_EcuM\_00102]

<span id="page-180-0"></span>**10.1.4 EcuMCommonConfiguration**

**SWS Item** [ECUC\_EcuM\_00181] **Container Name** EcuMCommonConfiguration

**Parent Container** [EcuMCommonConfiguration](#page-180-2)

modules.

**Parent Container** [EcuMConfiguration](#page-179-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Type** EcucIntegerParamDef

false

false

<span id="page-180-2"></span>Only applicable if EcuMFlex is implemented.

generated across all pre-compile and link-time parameters of all BSW

pre-compile and link-time parameters, except for parameters located in EcucParamConfContainerDef instances or subContainers which have

This hash value is compared against each other and allows checking

Note: In systems which do not make use of post-build configurations

In the post-build phase a hash value is generated across all

been introduced at post-build configuration time.

the consistency of the entire configuration.

**Pre-compile time** X All Variants

181 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

this parameter can be omitted.

**Link time** – **Post-build time** –

**Link time** –

18446744073709551615

**Name** EcuMDefaultAppMode [ECUC\_EcuM\_00104]

**Description** The default application mode loaded when the ECU comes out of reset.

**Link time** –

the ECU into sleep mode.

**Description** This parameter is a reference to a OS resource which is used to bring

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

service.

the list order.

182 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

In case of multi core each core shall have an own OsResource.

1 This container describes the default shutdown target to

be selected by EcuM. The actual shutdown target may be overridden by the EcuM\_SelectShutdownTarget

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in

All modules in this list are initialized before the OS is started and so these modules require no OS support.

**Parent Container** [EcuMCommonConfiguration](#page-180-2)

**Type** Reference to OsAppMode

true

**Name** EcuMOSResource [ECUC\_EcuM\_00183]

**Parent Container** [EcuMCommonConfiguration](#page-180-2)

**Type** Reference to OsResource

false

false

**Container Name Multiplicity Scope / Dependency**

[EcuMDriverInitListOne](#page-184-1) 0..1 Container for Init Block I.

**Multiplicity** 1

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[EcuMDefaultShutdown](#page-182-1)

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Target](#page-182-1)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMResetMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMShutdownTargetSleep: EcucEnumerationLiteralDef

EcuMShutdownTargetOff: EcucEnumerationLiteralDef

EcuMShutdownTargetReset: EcucEnumerationLiteralDef

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in

All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules may not use post-build

The names of these containers specify the symbolic

+literal

+literal

+destination

+destination

+literal

names of the different sleep modes.

[EcuMDriverInitListZero](#page-185-2) 0..1 Container for Init Block 0.

[EcuMDriverRestartList](#page-185-3) 0..1 List of modules to be initialized.

+reference

+reference

+parameter

<span id="page-182-0"></span>**10.1.5 EcuMDefaultShutdownTarget**

**SWS Item** [ECUC\_EcuM\_00105]

**Configuration Parameters**

**Container Name** EcuMDefaultShutdownTarget **Parent Container** [EcuMCommonConfiguration](#page-180-2)

EcuMDefaultShutdownTarget: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

the list order.

configuration.

[EcuMSleepMode](#page-189-1) 1..256 These containers describe the configured sleep modes.

EcuMDefaultShutdownTarget: EcucEnumerationParamDef

> EcuMDefaultSleepModeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> <span id="page-182-1"></span>EcuMDefaultResetModeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.4: EcuMDefaultShutdownTarget configuration overview**

**Description** This container describes the default shutdown target to be selected by

183 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM\_SelectShutdownTarget service.

EcuM. The actual shutdown target may be overridden by the

[EcuMWakeupSource](#page-191-1) 1..32 These containers describe the configured wakeup sources.

ECUM\_SHUTDOWN\_TARGET\_OFF in EcuM\_ShutdownTargetType.

ECUM\_SHUTDOWN\_TARGET\_RESET in EcuM\_ShutdownTargetType. This literal is only be applicable for

ECUM\_SHUTDOWN\_TARGET\_SLEEP

<span id="page-183-0"></span>in EcuM\_ShutdownTargetType.

Corresponds to

Corresponds to

EcuMFlex.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

parameter selects the default reset mode. Otherwise this parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Name** EcuMDefaultShutdownTarget [ECUC\_EcuM\_00107]

**Range** EcuMShutdownTargetOff Corresponds to

EcuMShutdownTarget

EcuMShutdownTarget

**Name** EcuMDefaultResetModeRef [ECUC\_EcuM\_00205]

may be ignored.

**Type** Symbolic name reference to EcuMResetMode

**Link time** –

**Description** If EcuMDefaultShutdownTarget is EcuMShutdownTargetReset, this

**Link time** –

**Link time** –

184 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Description** This parameter describes the state part of the default shutdown target selected when the ECU comes out of reset. If

> EcuMShutdownTargetSleep is selected, the parameter EcuMDefaultSleepModeRef selects the specific sleep mode.

**Parent Container** [EcuMDefaultShutdownTarget](#page-182-1)

**Type** EcucEnumerationParamDef

Reset

Sleep

true

**Parent Container** [EcuMDefaultShutdownTarget](#page-182-1)

true

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Value**

**Class**

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

+subContainer

+subContainer

This container holds a list of modules to be initialized. Each module in

All modules in this list are initialized before the OS is started and so

the list will be called for initialization in the list order.

these modules require no OS support.

185 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Name** EcuMDefaultSleepModeRef [ECUC\_EcuM\_00106]

may be ignored.

**Type** Symbolic name reference to EcuMSleepMode

**Description** If EcuMDefaultShutdownTarget is EcuMShutdownTargetSleep, this

**Link time** –

**Link time** –

<span id="page-184-1"></span>EcuMDriverInitListOne: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.5: EcuMInitLists configuration overview**

+subContainer

+subContainer

EcuMDriverInitListZero: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

parameter selects the default sleep mode. Otherwise this parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [EcuMDefaultShutdownTarget](#page-182-1)

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-184-0"></span>**10.1.6 EcuMDriverInitListOne**

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item** [ECUC\_EcuM\_00111] **Container Name** EcuMDriverInitListOne **Parent Container** [EcuMCommonConfiguration](#page-180-2) **Description** Container for Init Block I.

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

[EcuMDriverInitItem](#page-186-1) 1..\* These containers describe the entries in a driver init list.

<span id="page-185-2"></span>This container holds a list of modules to be initialized. Each module in

All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules

the list will be called for initialization in the list order.

may not use post-build configuration.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

[EcuMDriverInitItem](#page-186-1) 1..\* These containers describe the entries in a driver init list.

**Pre-compile time** X All Variants

186 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Container Name Multiplicity Scope / Dependency**

**Multiplicity**

**Configuration Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

<span id="page-185-1"></span>**10.1.8 EcuMDriverRestartList**

**SWS Item** [ECUC\_EcuM\_00115] **Container Name** EcuMDriverRestartList **Parent Container** [EcuMCommonConfiguration](#page-180-2) **Description** List of modules to be initialized.

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

<span id="page-185-0"></span>**10.1.7 EcuMDriverInitListZero**

**SWS Item** [ECUC\_EcuM\_00114] **Container Name** EcuMDriverInitListZero **Parent Container** [EcuMCommonConfiguration](#page-180-2) **Description** Container for Init Block 0.

false

**Container Name Multiplicity Scope / Dependency**

<span id="page-185-3"></span>false

ARElement

POSTBUILD\_PTR: EcucEnumerationLiteralDef

NULL\_PTR: EcucEnumerationLiteralDef

VOID: EcucEnumerationLiteralDef

> EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucModuleConfigurationValues

EcuMModuleRef: EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+literal

+literal

+destination

+literal

+ ecucDefEdition: RevisionLabelString [0..1]

+ postBuildVariantUsed: Boolean [0..1]

EcuMModuleParameter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-186-1"></span>EcuMEcucCoreDefinitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: EcuMDriverInitItem configuration overview**

**Parent Container** [EcuMDriverInitListBswM,](#page-204-0) [EcuMDriverInitListOne,](#page-184-1) [EcuMDriverInitList](#page-185-2)

**Pre-compile time** X All Variants

187 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

[Zero,](#page-185-2) [EcuMDriverRestartList](#page-185-3) **Description** These containers describe the entries in a driver init list.

> **Link time** – **Post-build time** –

**Attributes:**

false

requiresIndex=true

+reference

**SWS Item** [ECUC\_EcuM\_00110] **Container Name** EcuMDriverInitItem

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

+parameter

**Configuration Parameters**

<span id="page-186-0"></span>**10.1.9 EcuMDriverInitItem**

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

**Container Name Multiplicity Scope / Dependency**

+parameter

+reference

[EcuMDriverInitItem](#page-186-1) 1..\* These containers describe the entries in a driver init list.

EcuMModuleService: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

**Included Containers**

expects as prototype: void

Pointer:

valid pointer:

VOID If VOID is configured EcuM expects as prototype: void

**Pre-compile time** X All Variants

**Description** The service to be called to initialize that module, e.g. Init, PreInit, Start etc. If nothing is defined "Init" is taken by default.

188 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

EcuM will call

(&<Mip>\_Config

POSTBUILD\_PTR If POSTBUILD\_PTR is configured

<Mip>\_<EcuMModuleService>(const <Mip>\_ConfigType\* <Mip>\_Config). EcuM shall call this function with NULL

<Mip>\_<EcuMModuleService>(NULL).

EcuM expects as prototype: void <Mip>\_<EcuMModuleService>(const <Mip>\_ConfigType\* <Mip>\_Config). EcuM shall call this function with a

<Mip>\_<EcuMModuleService>

[Predefinedvariant.shortName]).

<Mip>\_<EcuMModuleService>(void).

<Mip>\_<EcuMModuleService>().

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Value**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Parent Container** [EcuMDriverInitItem](#page-186-1)

**Type** EcucStringParamDef

false

false

**Value**

**Class**

**Parent Container** [EcuMDriverInitItem](#page-186-1)

**Name** EcuMModuleParameter [ECUC\_EcuM\_00224]

function.

**Type** EcucEnumerationParamDef

false

**Name** EcuMModuleService [ECUC\_EcuM\_00124]

**Description** Definition of the function prototype and the parameter passed to the

**Range** NULL\_PTR If NULL\_PTR is configured EcuM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Reference denotes the core the EcuM AUTOSAR services shall be

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Foreign reference to the configuration of a module instance which shall

**Pre-compile time** X All Variants

189 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EcuMEcucCoreDefinitionRef [ECUC\_EcuM\_00229]

<span id="page-188-0"></span>offered on.

**Type** Reference to EcucCoreDefinition

false

false

**Name** EcuMModuleRef [ECUC\_EcuM\_00223]

false

be initialized by EcuM

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Parent Container** [EcuMDriverInitItem](#page-186-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMDriverInitItem](#page-186-1)

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

The names of these containers specify the symbolic names of the

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

<span id="page-189-0"></span>**10.1.10 EcuMSleepMode**

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**SWS Item** [ECUC\_EcuM\_00131] **Container Name** EcuMSleepMode

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Parent Container** [EcuMSleepMode](#page-189-1)

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [EcuMCommonConfiguration](#page-180-2)

false

**Name** EcuMSleepModeId [ECUC\_EcuM\_00132]

false

**Description** This ID identifies this sleep mode in services like

EcuMSleepModeMcuModeRef: EcucReferenceDef requiresSymbolicNameValue = true

symbolicNameValue = true

EcuMSleepModeId: EcucIntegerParamDef max = 255 min = 0

<span id="page-189-1"></span>EcuMWakeupSourceMask: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

**Figure 10.7: EcuMSleepMode configuration overview**

**Pre-compile time** X All Variants

**Description** These containers describe the configured sleep modes.

**Link time** – **Post-build time** –

EcuM\_SelectShutdownTarget.

**Link time** – **Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

190 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

different sleep modes.

EcuMSleepModeSuspend: EcucBooleanParamDef

+parameter

+reference

+parameter

+reference

**Name** EcuMSleepModeSuspend [ECUC\_EcuM\_00136]

this flag must be set to false.

**Link time** – **Post-build time** –

**Name** EcuMSleepModeMcuModeRef [ECUC\_EcuM\_00133]

**Type** Symbolic name reference to McuModeSettingConf

**Name** EcuMWakeupSourceMask [ECUC\_EcuM\_00152]

**Type** Symbolic name reference to EcuMWakeupSource

false

false

<span id="page-190-0"></span>enabled for this sleep mode.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

sleep mode.

false

**Description** Flag, which is set true, if the CPU is suspended, halted, or powered off

**Pre-compile time** X All Variants

**Description** This parameter is a reference to the corresponding MCU mode for this

**Pre-compile time** X All Variants

**Description** These parameters are references to the wakeup sources that shall be

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

191 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

in the sleep mode. If the CPU keeps running in this sleep mode, then

**Parent Container** [EcuMSleepMode](#page-189-1)

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMSleepMode](#page-189-1)

**Parent Container** [EcuMSleepMode](#page-189-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

<span id="page-191-1"></span>+destination

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

McuResetReasonConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**No Included Containers**

<span id="page-191-0"></span>**10.1.11 EcuMWakeupSource**

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

> EcuMValidationTimeout: EcucFloatParamDef

symbolicNameValue = true

EcuMWakeupSourceId: EcucIntegerParamDef

EcuMResetReasonRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

+destination +reference

EcuMComMChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

+reference +destination

EcuMWakeupSourcePolling: EcucBooleanParamDef

EcuMCheckWakeupTimeout: EcucFloatParamDef

EcuMComMPNCRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

**Figure 10.8: EcuMWakeupSource configuration overview**

min = 0.0 max = 10.0 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0.0

**Description** These containers describe the configured wakeup sources.

**Link time** –

192 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

+parameter

+parameter

+parameter

+parameter

+reference

**SWS Item** [ECUC\_EcuM\_00150] **Container Name** EcuMWakeupSource

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Parent Container** [EcuMCommonConfiguration](#page-180-2)

true

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 5 max = 31

**Name** EcuMCheckWakeupTimeout [ECUC\_EcuM\_00208]

The unit is in seconds.

**Description** This Parameter is the initial Value for the Time of the EcuM to delay

asynchronously (CheckWakeupTimer).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** The validation timeout (period for which the ECU State Manager will

<span id="page-192-0"></span>wait for the validation of a wakeup event) can be defined for each wakeup source independently. The timeout is specified in seconds.

the ECU Manager shall not validate the wakeup source.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

193 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

When the timeout is not instantiated, there is no validation routine and

**Name** EcuMValidationTimeout [ECUC\_EcuM\_00148]

shut down of the ECU if the check of the Wakeup Source is done

**Parent Container** [EcuMWakeupSource](#page-191-1)

**Type** EcucFloatParamDef

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. 10] **Default Value** 0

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

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [EcuMWakeupSource](#page-191-1)

**Type** EcucFloatParamDef

false

false

**Name** EcuMWakeupSourceId [ECUC\_EcuM\_00151]

**Description** This parameter defines the identifier of this wakeup source. The first

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter could reference multiple Networks (channels) defined

wakeup source is not a communication channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

194 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

in the Communication Manager. No reference indicates that the

**Link time** – **Post-build time** –

**Description** This parameter describes if the wakeup source needs polling.

**Link time** – **Post-build time** –

**Name** EcuMComMChannelRef [ECUC\_EcuM\_00101]

**Type** Symbolic name reference to ComMChannel

false

false

**Name** EcuMWakeupSourcePolling [ECUC\_EcuM\_00153]

<span id="page-193-0"></span>five bits are reserved values from the EcuM\_WakeupSourceType.

**Parent Container** [EcuMWakeupSource](#page-191-1)

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 5 .. 31

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMWakeupSource](#page-191-1)

**Multiplicity** 1

**Parent Container** [EcuMWakeupSource](#page-191-1)

**Type** EcucBooleanParamDef

false

**Name** EcuMComMPNCRef [ECUC\_EcuM\_00228]

partial network.

**Type** Symbolic name reference to ComMPnc

true

false

**Description** This is a reference to a one or more PNC's defined in the Communication Manager.

No reference indicates that the wakeup source is not assigned to a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This parameter describes the mapping of reset reasons detected by the MCU driver into wakeup sources.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

195 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Name** EcuMResetReasonRef [ECUC\_EcuM\_00128]

**Type** Symbolic name reference to McuResetReasonConf

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [EcuMWakeupSource](#page-191-1)

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMWakeupSource](#page-191-1)

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1 EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

+subContainer

+subContainer

+destination

<span id="page-195-0"></span>**10.2 EcuM-Flex Containers and configuration parameters**

EcuMGeneral: EcucParamConfContainerDef

+container

+container

+container

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.9: EcuMFlex configuration overview**

EcuMResetLoopDetection: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMAlarmClockPresent: EcucBooleanParamDef

+parameter

+reference

+parameter

+parameter

+parameter

for the EcuMFlex.

false

EcuMAlarmWakeupSource: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcuMSetProgrammableInterrupts: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-195-2"></span>EcuMModeHandling: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: EcuMFlexGeneral configuration overview**

**Description** This container holds the general, pre-compile configuration parameters

Only applicable if EcuMFlex is implemented.

196 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-195-1"></span>**10.2.1 EcuMFlexGeneral**

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item** [ECUC\_EcuM\_00168] **Container Name** EcuMFlexGeneral

**Parent Container** [EcuM](#page-176-1)

**Post-Build Variant**

**Multiplicity**

**Pre-compile time** X All Variants

**Description** This flag indicates whether the optional AlarmClock feature is present.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** If false, no reset loop detection is performed. If this configuration

197 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

parameter exists and is set to true, the callout "EcuM\_LoopDetection"

is called during startup of EcuM (during StartPreOS).

**Name** EcuMResetLoopDetection [ECUC\_EcuM\_00171]

<span id="page-196-1"></span>**Link time** – **Post-build time** –

<span id="page-196-0"></span>**Link time** – **Post-build time** –

**Name** EcuMAlarmClockPresent [ECUC\_EcuM\_00199]

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value**

**Parent Container** [EcuMFlexGeneral](#page-195-2)

**Type** EcucBooleanParamDef

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [EcuMFlexGeneral](#page-195-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parent Container** [EcuMFlexGeneral](#page-195-2)

**Type** EcucBooleanParamDef

false

false

**Type** EcucBooleanParamDef

false

**Name** EcuMModeHandling [ECUC\_EcuM\_00221]

**Description** If false, Run Request Protocol is not performed.

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

**Parent Container** [EcuMFlexGeneral](#page-195-2)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMFlexGeneral](#page-195-2)

**Type** EcucBooleanParamDef

false

false

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

"EcuM\_AL\_SetProgrammableInterrupts" is called during startup of

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EcuMSetProgrammableInterrupts [ECUC\_EcuM\_00210]

EcuM (during StartPreOS).

**Description** If this configuration parameter exists and is to true, the callout

**Link time** – **Post-build time** –

<span id="page-197-0"></span>**Link time** – **Post-build time** –

**Description** This parameter describes the reference to the EcuMWakeupSource being used for the EcuM AlarmClock.

198 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Name** EcuMAlarmWakeupSource [ECUC\_EcuM\_00200]

**Type** Symbolic name reference to EcuMWakeupSource

false

false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

199 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

EcuMResetModeId: EcucIntegerParamDef

symbolicNameValue = true

EcuMShutdownCauseId: EcucIntegerParamDef

symbolicNameValue = true

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcuMAlarmClockId: EcucIntegerParamDef

symbolicNameValue = true

EcuMAlarmClockTimeOut: EcucFloatParamDef

> EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMGoDownAllowedUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

+destination

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+destination

+destination

+destination

+subContainer

+destination

<span id="page-199-1"></span>+reference

min = 0 max = 255

+parameter

+parameter

min = 0 max = 255

EcuMResetMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMShutdownCause: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMNormalMcuModeRef: EcucReferenceDef requiresSymbolicNameValue = true

EcuMAlarmClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcuMPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+subContainer

+reference

+subContainer

+subContainer

EcuMAlarmClockUser: EcucReferenceDef requiresSymbolicNameValue = true

+reference

EcuMSetClockAllowedUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

+reference

EcuMGoDownAllowedUsers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container contains the configuration (parameters) of the

**Figure 10.11: EcuMFlexConfiguration configuration overview**

Only applicable if EcuMFlex is implemented.

200 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

EcuMSetClockAllowedUsers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

EcuMFlex.

**SWS Item** [ECUC\_EcuM\_00167] **Container Name** EcuMFlexConfiguration **Parent Container** [EcuMConfiguration](#page-179-1)

<span id="page-199-0"></span>**10.2.2 EcuMFlexConfiguration**

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EcuMFlexConfiguration](#page-199-1)

**Type** Reference to EcucPartition

false

false

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Parent Container** [EcuMFlexConfiguration](#page-199-1)

**Pre-compile time** X All Variants

**Description** This parameter is a reference to the normal MCU mode to be restored

**Pre-compile time** X All Variants

**Description** Reference denotes the partition a EcuM shall run inside. Please note

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[EcuMAlarmClock](#page-201-1) 0..\* These containers describe the configured alarm clocks.

201 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

name to one alarm clock.

The name of these conatiners allows giving a symbolic

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

that in case of a multicore ECU this reference is mandatory.

**Link time** – **Post-build time** –

**Name** EcuMNormalMcuModeRef [ECUC\_EcuM\_00204]

**Type** Symbolic name reference to McuModeSettingConf

**Link time** – **Post-build time** –

after a sleep.

**Name** EcuMPartitionRef [ECUC\_EcuM\_00217]

false

**Multiplicity**

**Multiplicity**

needed to refer to a software component or another appropriate entity in the system which uses the

which are allowed to call the EcuM\_GoDownHaltPoll API

shutdown target is TARGET\_RESET or TARGET\_OFF).

The name of these containers allows one of the following symbolic names to be given to the different reset modes:

0..1 This container describes the collection of allowed users

(only applies in the case that the previously set

0..1 This container describes the collection of allowed users which are allowed to call the EcuM\_SetClock API.

> <span id="page-201-1"></span>(split into UDS services?), • and values from configuration.

The name of these conatiners allows giving a symbolic name to one

reset causes. The name of these containers allows to give one of the following symbolic names to the different

• ECUM\_CAUSE\_ECU\_STATE - ECU state machine entered a state for shutdown,

• ECUM\_CAUSE\_WDGM - WdgM detected failure, • ECUM\_CAUSE\_DCM - Dcm requests shutdown

• ECUM\_RESET\_MCU • ECUM\_RESET\_WDG • ECUM\_RESET\_IO.

[EcuMDriverInitListBswM](#page-204-0) 0..\* This container holds a list of modules to be initialized by the BswM. [EcuMFlexUserConfig](#page-203-1) 1..256 These containers describe the identifiers that are

[EcuMResetMode](#page-205-2) 1..256 These containers describe the configured reset modes.

[EcuMShutdownCause](#page-206-1) 1..256 These containers describe the configured shut down or

shut down causes:

[EcuMGoDownAllowed](#page-205-3)

[EcuMSetClockAllowed](#page-207-0)

<span id="page-201-0"></span>**10.2.3 EcuMAlarmClock**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_EcuM\_00184] **Container Name** EcuMAlarmClock **Parent Container** [EcuMFlexConfiguration](#page-199-1)

**Description** These containers describe the configured alarm clocks.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

202 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

alarm clock.

false

[Users](#page-205-3)

[Users](#page-207-0)

EcuMFlex Interfaces.

**Name** EcuMAlarmClockId [ECUC\_EcuM\_00186]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

203 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Description** This parameter allows to define a timeout for this alarm clock.

<span id="page-202-0"></span>**Link time** – **Post-build time** –

**Description** This parameter allows an alarm to be assigned to a user.

**Link time** – **Post-build time** –

**Type** Symbolic name reference to EcuMFlexUserConfig

**Name** EcuMAlarmClockUser [ECUC\_EcuM\_00195]

**Name** EcuMAlarmClockTimeOut [ECUC\_EcuM\_00188]

**Description** This ID identifies this alarmclock.

false

**Parent Container** [EcuMAlarmClock](#page-201-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Parent Container** [EcuMAlarmClock](#page-201-1)

**Parent Container** [EcuMAlarmClock](#page-201-1)

**Type** EcucFloatParamDef

false

false

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-203-1"></span>+destination

software component or another appropriate entity in the system which

<span id="page-203-0"></span>**10.2.4 EcuMDriverInitListBswM**

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**SWS Item** [ECUC\_EcuM\_00201] **Container Name** EcuMFlexUserConfig **Parent Container** [EcuMFlexConfiguration](#page-199-1)

false

**Name** EcuMFlexUser [ECUC\_EcuM\_00146]

**Description** Parameter used to identify one user.

false

**Parent Container** [EcuMFlexUserConfig](#page-203-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

**Parent Container** [EcuMFlexUserConfig](#page-203-1)

**Type** Reference to EcucPartition

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

EcuMFlexUser: EcucIntegerParamDef

symbolicNameValue = true

EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.12: EcuMFlexUserConfig configuration overview**

**Description** These containers describe the identifiers that are needed to refer to a

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Denotes in which "EcucPartition" the user of the EcuM is executed.

204 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Name** EcuMFlexEcucPartitionRef [ECUC\_EcuM\_00203]

uses the EcuMFlex Interfaces.

**Link time** – **Post-build time** –

min = 0 max = 255

+parameter

+reference

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMDriverInitListBswM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

+subContainer

**SWS Item** [ECUC\_EcuM\_00226] **Container Name** EcuMDriverInitListBswM **Parent Container** [EcuMFlexConfiguration](#page-199-1)

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+reference

<span id="page-204-0"></span>+parameter

**Figure 10.13: EcuMFlexDriverInitListBswM configuration overview**

**Description** This container holds a list of modules to be initialized by the BswM.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

205 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

+parameter

EcuMModuleService: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

> > EcucModuleConfigurationValues

EcuMModuleRef: EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+literal

+literal

+literal

+ ecucDefEdition: RevisionLabelString [0..1]

+ postBuildVariantUsed: Boolean [0..1]

EcuMModuleParameter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

> EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

**Value**

**Class**

**Multiplicity**

AUTOSAR CP R20-11

ARElement

POSTBUILD\_PTR: EcucEnumerationLiteralDef

NULL\_PTR: EcucEnumerationLiteralDef

VOID: EcucEnumerationLiteralDef

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

<span id="page-205-1"></span>**10.2.6 EcuMResetMode**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_EcuM\_00172]

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Container Name Multiplicity Scope / Dependency**

TARGET\_OFF).

false

**Parent Container** [EcuMGoDownAllowedUsers](#page-205-3) **Description** This references an allowed user.

false

false

<span id="page-205-0"></span>**10.2.5 EcuMGoDownAllowedUsers**

**SWS Item** [ECUC\_EcuM\_00206] **Container Name** EcuMGoDownAllowedUsers **Parent Container** [EcuMFlexConfiguration](#page-199-1)

[EcuMDriverInitItem](#page-186-1) 1..\* These containers describe the entries in a driver init list.

**Description** This container describes the collection of allowed users which are

**Link time** – **Post-build time** –

**Name** EcuMGoDownAllowedUserRef [ECUC\_EcuM\_00207]

**Type** Symbolic name reference to EcuMFlexUserConfig

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

206 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

<span id="page-205-2"></span>**Link time** – **Post-build time** –

<span id="page-205-3"></span>allowed to call the EcuM\_GoDownHaltPoll API (only applies in the case

that the previously set shutdown target is TARGET\_RESET or

**Container Name** EcuMResetMode **Parent Container** [EcuMFlexConfiguration](#page-199-1)

false

**Name** EcuMResetModeId [ECUC\_EcuM\_00173]

false

**Description** This ID identifies this reset mode in services like

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

<span id="page-206-0"></span>**10.2.7 EcuMSetClockAllowedUsers**

**SWS Item** [ECUC\_EcuM\_00175] **Container Name** EcuMShutdownCause **Parent Container** [EcuMFlexConfiguration](#page-199-1)

**Parent Container** [EcuMResetMode](#page-205-2)

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Description** These containers describe the configured reset modes. The name of

**Pre-compile time** X All Variants

given to the different reset modes: • ECUM\_RESET\_MCU • ECUM\_RESET\_WDG • ECUM\_RESET\_IO.

**Link time** – **Post-build time** –

EcuM\_SelectShutdownTarget.

<span id="page-206-1"></span>**Link time** – **Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

207 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

these containers allows one of the following symbolic names to be

**Description** These containers describe the configured shut down or reset causes.

• and values from configuration.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This container describes the collection of allowed users which are allowed to call the EcuM\_SetClock API.

> **Link time** – **Post-build time** –

**Pre-compile time** X All Variants

208 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

state for shutdown,

**Link time** – **Post-build time** –

**Name** EcuMShutdownCauseId [ECUC\_EcuM\_00176]

**Description** This ID identifies this shut down cause.

false

services?),

false

**Parent Container** [EcuMShutdownCause](#page-206-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_EcuM\_00197] **Container Name** EcuMSetClockAllowedUsers **Parent Container** [EcuMFlexConfiguration](#page-199-1)

<span id="page-207-0"></span>false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

symbolic names to the different shut down causes:

The name of these containers allows to give one of the following

• ECUM\_CAUSE\_WDGM - WdgM detected failure,

• ECUM\_CAUSE\_ECU\_STATE - ECU state machine entered a

• ECUM\_CAUSE\_DCM - Dcm requests shutdown (split into UDS

**Name** EcuMSetClockAllowedUserRef [ECUC\_EcuM\_00198]

**Type** Symbolic name reference to EcuMFlexUserConfig

**Description** These parameters describe the references to the users which are allowed to call the EcuM\_SetClock API.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Currently there exists no published information except the ones specified in SWS BSW

209 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [EcuMSetClockAllowedUsers](#page-207-0)

false

false

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-208-0"></span>**10.3 Published Information**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

General.

<span id="page-209-0"></span>**A Not applicable requirements**

*[BSW\\_00010,](#page-22-15) [SRS\\_BSW\\_00341,](#page-23-16) [SRS\\_BSW\\_00334\)](#page-23-17)*

<span id="page-209-1"></span>**[SWS\_EcuM\_NA\_00000]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00159,](#page-22-3) [SRS\\_BSW\\_00167,](#page-22-4) [SRS\\_BSW\\_00406,](#page-24-7) [SRS\\_BSW\\_00437,](#page-24-8) [SRS\\_BSW\\_00168,](#page-22-5) [SRS\\_BSW\\_00426,](#page-24-9) [SRS\\_BSW\\_00427,](#page-24-10) [SRS\\_BSW\\_00432,](#page-24-11) [SRS\\_-](#page-24-12) [BSW\\_00417,](#page-24-12) [SRS\\_BSW\\_00422,](#page-24-13) [SRS\\_BSW\\_00161,](#page-22-6) [SRS\\_BSW\\_00162,](#page-22-7) [SRS\\_-](#page-22-8) [BSW\\_00005,](#page-22-8) [SRS\\_BSW\\_00415,](#page-24-14) [SRS\\_BSW\\_00325,](#page-23-10) [SRS\\_BSW\\_00164,](#page-22-9) [SRS\\_-](#page-22-10) [BSW\\_00160,](#page-22-10) [SRS\\_BSW\\_00453,](#page-25-16) [SRS\\_BSW\\_00413,](#page-24-15) [SRS\\_BSW\\_00347,](#page-23-11) [SRS\\_-](#page-22-11) [BSW\\_00307,](#page-22-11) [SRS\\_BSW\\_00450,](#page-25-17) [SRS\\_BSW\\_00410,](#page-24-16) [SRS\\_BSW\\_00314,](#page-22-12) [SRS\\_-](#page-23-12) [BSW\\_00348,](#page-23-12) [SRS\\_BSW\\_00353,](#page-23-13) [SRS\\_BSW\\_00361,](#page-23-14) [SRS\\_BSW\\_00439,](#page-24-17) [SRS\\_-](#page-25-18) [BSW\\_00449,](#page-25-18) [SRS\\_BSW\\_00308,](#page-22-13) [SRS\\_BSW\\_00309,](#page-22-14) [SRS\\_BSW\\_00330,](#page-23-15) [SRS\\_-](#page-22-15)*

210 of 210 Document ID 78: AUTOSAR\_SWS\_ECUStateManager