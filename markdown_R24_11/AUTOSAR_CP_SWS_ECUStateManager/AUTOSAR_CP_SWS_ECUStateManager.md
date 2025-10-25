<span id="page-0-0"></span>**Document Title** Specification of ECU State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 78

Manager

**Document Change History**

• Correct broken references

• update related documents

• Correct broken references

• Updates on error handling

• No content changes

published

5

1 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

wakeup)

• Correct uptraces to SRS document

• Correct some document syntax issues

• Minor content changes, clarifications

• Minor content changes, clarifications

• Minor content changes, clarifications

• Corrected broken chapter structure

• EcuM\_UserType handling improved

• Minor content changes, clarifications (multi-core, configuration, values)

• Changed Document Status from Final to

• Updates on wakeup handling (ethernet

• Added uptraces to SRS document

• Reworked BswM interface through

• Adapt API Can\_CheckWakeup

• Removed ConfigPtr parameter

• Removed unused DIO driver

• Partial Network Cluster Support

• Initialization BSW scheduler slipt

• Reworked slave core poll sequence

• Added a driver initialization list

• Reviewed multicore shutdown

synchronization

• Editorial changes

• Type conflicts solved

• EcuM errors reworked

Interfaces resolved

• Type conflicts solved

• Editorial changes

5

2 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

• Editorial changes

• Reclassified error types

• Added switch configuration

• Defined initialization order for InitListZero/InitListOne

• Definition of the name pattern of c-init-data struct corrected

• Inconsistencies between APIs and

• Removed EcuM\_StateType

• Removed EcuM fixed version references

• EcuM AUTOSAR service configure on

EcuM\_GoDownHaltPoll

• Removed Default error

service partition only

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

• Added API table for service interfaces

operations, descriptions and figures).

• Specified reset mode to use in case of pending wakeup events during shutdown

• Added callout for Reset Loop Detection

• Extended specification of parameter

EcuM\_GetMostRecentShutdown"

• Improved configuration description

asynchronous Trcv handling for CAN/FR

• Adaption of EcuM Flex to support BSW modules distributed over multiple

• Reclassified which Production Errors are

initialize BSW modules by the EcuM Flex

• Fixed interoperability problems between

• Terminology of ECU State Manager Flexible more consistently described

• Modification of sleep sequences to minimize misses of wakeup interrupts

• Added possible error to operations of Client/Server-Interfaces, where no errors

• Enhancement of configuration to

Extended Production Errors

• Added new APIs to enable

• General clean-up of requirements (reviewed different interfaces,

• Fixed traceability topics

• Editorial changes

"time" of function "

Wakeup

partitions

where defined

EcuM and BswM

4

AUTOSAR Release Management

Administration

Administration

5

3 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Updated pseudo code for AUTOSAR

• Update startup procedure for multi core

• Removed state machine to

• Added Multi-Core support

• Added Alarm Clock feature

• Legal disclaimer revised

other BSW modules

• Fixed Wakeup mechanisms

• Included optional triggering of Watchdog Manager during Startup, Shutdown, and

more flexibility and to directly initialize all

• Generated APIs from BSW UML model

• Generated configuration from Meta

• Document meta information extended

• Small layout adaptations made

• Extended startup sequence to have

• Revised disclaimer

accommodate mode-dependent

4

Services

systems

scheduling

Sleep

Model

5

4 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• Corrected startup flow and wakeup

• Added specification for AUTOSAR ports.

• Modified configuration for compliance

with variant management.

• Added new API services.

• Legal disclaimer revised

• " Advice for users" revised

• " Revision Information" added

• Release Notes added

4

Administration • Initial Release

5 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

concept.

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-13-0) 14

[2 Definitions and Abbreviations](#page-15-0) 16

[3 Related documentation](#page-17-0) 18

[4 Constraints and Assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-23-0) 24

[7 Functional Specification](#page-28-0) 29

7 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[7.1 Phases of the ECU Manager Module](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [7.1.1 STARTUP Phase](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.2 UP Phase](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.3 SHUTDOWN Phase](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.4 SLEEP Phase](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.5 OFF Phase](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2 Structural Description of the ECU Manager](#page-33-0) . . . . . . . . . . . . . . . 34 [7.2.1 Standardized AUTOSAR Software Modules](#page-34-0) . . . . . . . . . . 35 [7.2.2 Software Components](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [7.3 STARTUP Phase](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.1 Activities before EcuM\\_Init](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.3.2 Activities in StartPreOS Sequence](#page-35-1) . . . . . . . . . . . . . . . 36 [7.3.3 Activities in the StartPostOS Sequence](#page-40-0) . . . . . . . . . . . . 41 [7.3.4 Checking Configuration Consistency](#page-41-0) . . . . . . . . . . . . . . 42

[1.1 Backwards Compatibility to Previous ECU Manager Module Versions](#page-14-0) . 15

[2.1 Definitions](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 Abbreviations](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-17-1) . . . . . . . . . . . . 18 [3.2 Related specification](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 SPAL Modules](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.1 MCU Driver](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.2 Driver Dependencies and Initialization Order](#page-19-3) . . . . . . . . . 20 [5.2 Peripherals with Wakeup Capability](#page-19-4) . . . . . . . . . . . . . . . . . . . . 20 [5.3 Operating System](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.4 BSW Scheduler](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.5 BSW Mode Manager](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.6 Software Components](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7 File Structure](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.1 Code file structure](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.2 Header file structure](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23

**Contents**

[7.3.4.1 The Necessity for Checking Configuration Consis-](#page-41-1)

[7.9 MultiCore](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.9.1 Master Core](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.2 Slave Core](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.3 Master Core - Slave Core Signalling](#page-79-2) . . . . . . . . . . . . . . 80 [7.9.3.1 BSW Level](#page-79-3) . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.3.2 Example for Shutdown Synchronization](#page-79-4) . . . . . . . 80 [7.9.4 UP Phase](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [7.9.5 STARTUP Phase](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [7.9.5.1 Master Core STARTUP](#page-83-0) . . . . . . . . . . . . . . . . 84 [7.9.5.2 Slave Core STARTUP](#page-85-0) . . . . . . . . . . . . . . . . . 86 [7.9.6 SHUTDOWN Phase](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [7.9.6.1 Master Core SHUTDOWN](#page-89-0) . . . . . . . . . . . . . . . 90

8 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[7.3.4.2 Example Hash Computation Algorithm](#page-43-0) . . . . . . . . 44 [7.3.5 Driver Initialization](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.6 BSW Initialization](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.4 SHUTDOWN Phase](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.4.1 Activities in the OffPreOS Sequence](#page-47-0) . . . . . . . . . . . . . . 48 [7.4.2 Activities in the OffPostOS Sequence](#page-50-0) . . . . . . . . . . . . . 51 [7.5 SLEEP Phase](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.5.1 Activities in the GoSleep Sequence](#page-54-0) . . . . . . . . . . . . . . 55 [7.5.2 Activities in the Halt Sequence](#page-55-0) . . . . . . . . . . . . . . . . . 56 [7.5.3 Activities in the Poll Sequence](#page-56-0) . . . . . . . . . . . . . . . . . 57 [7.5.4 Leaving Halt or Poll](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [7.5.5 Activities in the WakeupRestart Sequence](#page-58-1) . . . . . . . . . . 59 [7.6 UP Phase](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.1 Alarm Clock Handling](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.2 Wakeup Source State Handling](#page-62-0) . . . . . . . . . . . . . . . . 63 [7.6.3 Internal Representation of Wakeup States](#page-64-0) . . . . . . . . . . 65 [7.6.4 Activities in the WakeupValidation Sequence](#page-65-0) . . . . . . . . . 66 [7.6.4.1 Wakeup of Communication Channels](#page-68-0) . . . . . . . . . 69 [7.6.4.2 Interaction of Wakeup Sources and the ECU Manager](#page-68-1) 69 [7.6.4.3 Wakeup Validation Timeout](#page-69-0) . . . . . . . . . . . . . . 70 [7.6.4.4 Requirements for Drivers with Wakeup Sources](#page-70-0) . . . 71 [7.6.5 Requirements for Wakeup Validation](#page-70-1) . . . . . . . . . . . . . . 71 [7.6.6 Wakeup Sources and Reset Reason](#page-71-0) . . . . . . . . . . . . . . 72 [7.6.7 Wakeup Sources with Integrated Power Control](#page-71-1) . . . . . . . 72 [7.7 Shutdown Targets](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.7.1 Sleep](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.7.2 Reset](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.8 Alarm Clock](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.8.1 Alarm Clocks and Users](#page-75-0) . . . . . . . . . . . . . . . . . . . . . 76 [7.8.2 EcuM Clock Time](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [7.8.2.1 EcuM Clock Time in the UP Phase](#page-76-1) . . . . . . . . . . 77 [7.8.2.2 EcuM Clock Time in the Sleep Phase](#page-77-0) . . . . . . . . 78

[tency in the ECU Manager](#page-41-1) . . . . . . . . . . . . . . . 42

[7.9.6.2 Slave Core SHUTDOWN](#page-91-0) . . . . . . . . . . . . . . . . 92 [7.9.7 SLEEP Phase](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.9.7.1 Master Core SLEEP](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [7.9.7.2 Slave Core SLEEP](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [7.9.8 Runnables and Entry points](#page-100-0) . . . . . . . . . . . . . . . . . . . 101 [7.9.8.1 Internal behavior](#page-100-1) . . . . . . . . . . . . . . . . . . . . 101

[7.10 EcuM Mode Handling](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [7.11 Advanced Topics](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [7.11.1 Relation to Bootloader](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [7.11.2 Relation to Complex Drivers](#page-105-2) . . . . . . . . . . . . . . . . . . 106 [7.11.3 Handling Errors during Startup and Shutdown](#page-106-0) . . . . . . . . 107 [7.12 ErrorHook](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.13 Error classification](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [7.13.1 Development Errors](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . 108 [7.13.2 Runtime Errors](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.13.3 Transient Faults](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.13.4 Production Errors](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . 109 [7.13.5 Extended Production Errors](#page-108-3) . . . . . . . . . . . . . . . . . . . 109

[8 API specification](#page-109-0) 110

9 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[8.1 Imported Types](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.2 Type definitions](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.2.1 EcuM\\_ConfigType](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.2.2 EcuM\\_RunStatusType](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . 112 [8.2.3 EcuM\\_WakeupSourceType](#page-112-0) . . . . . . . . . . . . . . . . . . . 113 [8.2.4 EcuM\\_WakeupStatusType](#page-113-0) . . . . . . . . . . . . . . . . . . . 114 [8.2.5 EcuM\\_ResetType](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.2.6 EcuM\\_StateType](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.3 Function Definitions](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.1 General](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.1.1 EcuM\\_GetVersionInfo](#page-115-2) . . . . . . . . . . . . . . . . . 116 [8.3.2 Initialization and Shutdown Sequences](#page-116-0) . . . . . . . . . . . . 117 [8.3.2.1 EcuM\\_GoDownHaltPoll](#page-116-1) . . . . . . . . . . . . . . . . 117 [8.3.2.2 EcuM\\_Init](#page-116-2) . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.2.3 EcuM\\_StartupTwo](#page-117-0) . . . . . . . . . . . . . . . . . . . 118 [8.3.2.4 EcuM\\_Shutdown](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [8.3.3 State Management](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . 119 [8.3.3.1 EcuM\\_SetState](#page-118-2) . . . . . . . . . . . . . . . . . . . . . 119 [8.3.3.2 EcuM\\_RequestRUN](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [8.3.3.3 EcuM\\_ReleaseRUN](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.3.3.4 EcuM\\_RequestPOST\\_RUN](#page-121-0) . . . . . . . . . . . . . . 122 [8.3.3.5 EcuM\\_ReleasePOST\\_RUN](#page-122-0) . . . . . . . . . . . . . . 123 [8.3.4 Shutdown Management](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [8.3.4.1 EcuM\\_SelectShutdownTarget](#page-123-1) . . . . . . . . . . . . . 124 [8.3.4.2 EcuM\\_GetShutdownTarget](#page-124-0) . . . . . . . . . . . . . . 125 [8.3.4.3 EcuM\\_GetLastShutdownTarget](#page-125-0) . . . . . . . . . . . . 126

[8.3.4.4 EcuM\\_SelectShutdownCause](#page-126-0) . . . . . . . . . . . . . 127 [8.3.4.5 EcuM\\_GetShutdownCause](#page-127-0) . . . . . . . . . . . . . . 128 [8.3.5 Wakeup Handling](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.3.5.1 EcuM\\_CheckWakeup](#page-128-1) . . . . . . . . . . . . . . . . . 129 [8.3.5.2 EcuM\\_GetPendingWakeupEvents](#page-128-2) . . . . . . . . . . 129 [8.3.5.3 EcuM\\_ClearWakeupEvent](#page-129-0) . . . . . . . . . . . . . . . 130 [8.3.5.4 EcuM\\_GetValidatedWakeupEvents](#page-130-0) . . . . . . . . . . 131 [8.3.5.5 EcuM\\_GetExpiredWakeupEvents](#page-131-0) . . . . . . . . . . . 132 [8.3.6 Alarm Clock](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.3.6.1 EcuM\\_SetRelWakeupAlarm](#page-132-1) . . . . . . . . . . . . . . 133 [8.3.6.2 EcuM\\_SetAbsWakeupAlarm](#page-133-0) . . . . . . . . . . . . . . 134 [8.3.6.3 EcuM\\_AbortWakeupAlarm](#page-134-0) . . . . . . . . . . . . . . . 135 [8.3.6.4 EcuM\\_GetCurrentTime](#page-135-0) . . . . . . . . . . . . . . . . 136 [8.3.6.5 EcuM\\_GetWakeupTime](#page-136-0) . . . . . . . . . . . . . . . . 137 [8.3.6.6 EcuM\\_SetClock](#page-136-1) . . . . . . . . . . . . . . . . . . . . . 137 [8.3.7 Miscellaneous](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.3.7.1 EcuM\\_SelectBootTarget](#page-137-1) . . . . . . . . . . . . . . . . 138 [8.3.7.2 EcuM\\_GetBootTarget](#page-138-0) . . . . . . . . . . . . . . . . . 139

[8.4 Callback Definitions](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [8.4.1 Callbacks from Wakeup Sources](#page-139-1) . . . . . . . . . . . . . . . . 140 [8.4.1.1 EcuM\\_SetWakeupEvent](#page-139-2) . . . . . . . . . . . . . . . . 140 [8.4.1.2 EcuM\\_ValidateWakeupEvent](#page-140-0) . . . . . . . . . . . . . 141

[8.5 Callout Definitions](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.5.1 Generic Callouts](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.5.1.1 EcuM\\_ErrorHook](#page-142-2) . . . . . . . . . . . . . . . . . . . . 143 [8.5.2 Callouts from the STARTUP Phase](#page-143-0) . . . . . . . . . . . . . . 144 [8.5.2.1 EcuM\\_AL\\_SetProgrammableInterrupts](#page-143-1) . . . . . . . . 144 [8.5.2.2 EcuM\\_AL\\_DriverInitZero](#page-144-0) . . . . . . . . . . . . . . . . 145 [8.5.2.3 EcuM\\_DeterminePbConfiguration](#page-144-1) . . . . . . . . . . . 145 [8.5.2.4 EcuM\\_AL\\_DriverInitOne](#page-145-0) . . . . . . . . . . . . . . . . 146 [8.5.2.5 EcuM\\_LoopDetection](#page-146-0) . . . . . . . . . . . . . . . . . 147 [8.5.3 Callouts from the SHUTDOWN Phase](#page-146-1) . . . . . . . . . . . . . 147 [8.5.3.1 EcuM\\_OnGoOffOne](#page-146-2) . . . . . . . . . . . . . . . . . . 147 [8.5.3.2 EcuM\\_OnGoOffTwo](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [8.5.3.3 EcuM\\_AL\\_SwitchOff](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [8.5.3.4 EcuM\\_AL\\_Reset](#page-149-0) . . . . . . . . . . . . . . . . . . . . 150 [8.5.4 Callouts from the SLEEP Phase](#page-149-1) . . . . . . . . . . . . . . . . 150 [8.5.4.1 EcuM\\_EnableWakeupSources](#page-149-2) . . . . . . . . . . . . 150 [8.5.4.2 EcuM\\_GenerateRamHash](#page-150-0) . . . . . . . . . . . . . . . 151 [8.5.4.3 EcuM\\_SleepActivity](#page-151-0) . . . . . . . . . . . . . . . . . . 152 [8.5.4.4 EcuM\\_StartCheckWakeup](#page-152-0) . . . . . . . . . . . . . . . 153 [8.5.4.5 EcuM\\_CheckWakeupHook](#page-152-1) . . . . . . . . . . . . . . 153 [8.5.4.6 EcuM\\_CheckRamHash](#page-153-0) . . . . . . . . . . . . . . . . 154 [8.5.4.7 EcuM\\_DisableWakeupSources](#page-154-0) . . . . . . . . . . . . 155 [8.5.4.8 EcuM\\_AL\\_DriverRestart](#page-155-0) . . . . . . . . . . . . . . . . 156 [8.5.5 Callouts from the UP Phase](#page-156-0) . . . . . . . . . . . . . . . . . . 157

10 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[8.5.5.1 EcuM\\_StartWakeupSources](#page-156-1) . . . . . . . . . . . . . . 157 [8.5.5.2 EcuM\\_CheckValidation](#page-157-0) . . . . . . . . . . . . . . . . . 158 [8.5.5.3 EcuM\\_StopWakeupSources](#page-157-1) . . . . . . . . . . . . . . 158

[8.6 Scheduled Functions](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [8.6.1 EcuM\\_MainFunction](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . 159 [8.7 Expected Interfaces](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [8.7.1 Optional Interfaces](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . 161 [8.7.2 Configurable interfaces](#page-161-0) . . . . . . . . . . . . . . . . . . . . . 162 [8.7.2.1 Callbacks from the STARTUP phase](#page-161-1) . . . . . . . . . 162

[8.8 Specification of the Port Interfaces](#page-161-2) . . . . . . . . . . . . . . . . . . . . 162 [8.8.1 Ports and Port Interface for EcuM\\_ShutdownTarget Interface](#page-162-0) 163 [8.8.1.1 General Approach](#page-162-1) . . . . . . . . . . . . . . . . . . . 163 [8.8.1.2 Service Interfaces](#page-162-2) . . . . . . . . . . . . . . . . . . . 163 [8.8.2 Port Interface for EcuM\\_BootTarget Interface](#page-164-0) . . . . . . . . . 165 [8.8.2.1 General Approach](#page-164-1) . . . . . . . . . . . . . . . . . . . 165 [8.8.2.2 Service Interfaces](#page-164-2) . . . . . . . . . . . . . . . . . . . 165 [8.8.3 Port Interface for EcuM\\_AlarmClock Interface](#page-165-0) . . . . . . . . 166 [8.8.3.1 General Approach](#page-165-1) . . . . . . . . . . . . . . . . . . . 166 [8.8.3.2 Service Interfaces](#page-166-0) . . . . . . . . . . . . . . . . . . . 167 [8.8.4 Port Interface for EcuM\\_Time Interface](#page-167-0) . . . . . . . . . . . . 168 [8.8.4.1 General Approach](#page-167-1) . . . . . . . . . . . . . . . . . . . 168 [8.8.4.2 Data Types](#page-167-2) . . . . . . . . . . . . . . . . . . . . . . . 168 [8.8.4.3 Service Interfaces](#page-167-3) . . . . . . . . . . . . . . . . . . . 168 [8.8.5 Port Interface for EcuM\\_StateRequest Interface](#page-168-0) . . . . . . . 169 [8.8.5.1 General Approach](#page-169-0) . . . . . . . . . . . . . . . . . . . 170 [8.8.5.2 Data Types](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . 170 [8.8.5.3 Service Interfaces](#page-169-2) . . . . . . . . . . . . . . . . . . . 170 [8.8.6 Port Interface for EcuM\\_CurrentMode Interface](#page-170-0) . . . . . . . . 171 [8.8.6.1 General Approach](#page-170-1) . . . . . . . . . . . . . . . . . . . 171 [8.8.6.2 Data Types](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . 172 [8.8.6.3 Service Interfaces](#page-172-0) . . . . . . . . . . . . . . . . . . . 173 [8.8.7 Definition of the ECU Manager Service](#page-172-1) . . . . . . . . . . . . 173

[9 Sequence Charts](#page-178-0) 179

[10 Configuration specification](#page-201-0) 202

11 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[10.1 Common Containers and configuration parameters](#page-201-1) . . . . . . . . . . . 202 [10.1.1 EcuM](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 203 [10.1.2 EcuMGeneral](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 204

[9.1 State Sequences](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [9.2 Wakeup Sequences](#page-178-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [9.2.1 GPT Wakeup Sequences](#page-178-3) . . . . . . . . . . . . . . . . . . . . 179 [9.2.2 ICU Wakeup Sequences](#page-181-0) . . . . . . . . . . . . . . . . . . . . 182 [9.2.3 CAN Wakeup Sequences](#page-183-0) . . . . . . . . . . . . . . . . . . . . 184 [9.2.4 LIN Wakeup Sequences](#page-190-0) . . . . . . . . . . . . . . . . . . . . . 191 [9.2.5 FlexRay Wakeup Sequences](#page-193-0) . . . . . . . . . . . . . . . . . . 194 [9.2.6 Ethernet Wakeup Sequence](#page-196-0) . . . . . . . . . . . . . . . . . . 197

[10.1.3 EcuMConfiguration](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . 206 [10.1.4 EcuMCommonConfiguration](#page-206-0) . . . . . . . . . . . . . . . . . . 207 [10.1.5 EcuMDefaultShutdownTarget](#page-209-0) . . . . . . . . . . . . . . . . . . 210 [10.1.6 EcuMDriverInitListOne](#page-211-0) . . . . . . . . . . . . . . . . . . . . . 212 [10.1.7 EcuMDriverInitListZero](#page-212-0) . . . . . . . . . . . . . . . . . . . . . 213 [10.1.8 EcuMDriverRestartList](#page-212-1) . . . . . . . . . . . . . . . . . . . . . 213 [10.1.9 EcuMDriverInitItem](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . 214 [10.1.10 EcuMSleepMode](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . 217 [10.1.11 EcuMWakeupSource](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . 220 [10.2 EcuM-Flex Containers and configuration parameters](#page-224-0) . . . . . . . . . . 225 [10.2.1 EcuMFlexGeneral](#page-224-1) . . . . . . . . . . . . . . . . . . . . . . . . 225 [10.2.2 EcuMFlexConfiguration](#page-228-0) . . . . . . . . . . . . . . . . . . . . . 229 [10.2.3 EcuMAlarmClock](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . 231 [10.2.4 EcuMDriverInitListBswM](#page-232-0) . . . . . . . . . . . . . . . . . . . . 233 [10.2.5 EcuMGoDownAllowedUsers](#page-235-0) . . . . . . . . . . . . . . . . . . 236 [10.2.6 EcuMResetMode](#page-236-0) . . . . . . . . . . . . . . . . . . . . . . . . 237 [10.2.7 EcuMSetClockAllowedUsers](#page-237-0) . . . . . . . . . . . . . . . . . . 238 [10.3 Published Information](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 240

[A Not applicable requirements](#page-240-0) 241

[B Change history of AUTOSAR traceable items](#page-241-0) 242

[lease R21-11](#page-241-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 242 [B.1.1 Added Specification Items in R21-11](#page-241-2) . . . . . . . . . . . . . . 242 [B.1.2 Changed Specification Items in R21-11](#page-241-3) . . . . . . . . . . . . 242 [B.1.3 Deleted Specification Items in R21-11](#page-241-4) . . . . . . . . . . . . . 242

[lease R22-11](#page-241-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 242 [B.2.1 Added Specification Items in R22-11](#page-241-6) . . . . . . . . . . . . . . 242 [B.2.2 Changed Specification Items in R22-11](#page-241-7) . . . . . . . . . . . . 242 [B.2.3 Deleted Specification Items in R22-11](#page-242-0) . . . . . . . . . . . . . 243

[lease R23-11](#page-242-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 243 [B.3.1 Added Specification Items in R23-11](#page-242-2) . . . . . . . . . . . . . . 243 [B.3.2 Changed Specification Items in R23-11](#page-242-3) . . . . . . . . . . . . 243 [B.3.3 Deleted Specification Items in R23-11](#page-242-4) . . . . . . . . . . . . . 243

[lease R24-11](#page-243-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 244 [B.4.1 Added Specification Items in R24-11](#page-243-1) . . . . . . . . . . . . . . 244 [B.4.2 Changed Specification Items in R24-11](#page-243-2) . . . . . . . . . . . . 244 [B.4.3 Deleted Specification Items in R24-11](#page-244-0) . . . . . . . . . . . . . 245

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-241-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-241-5)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-242-1)

[B.4 Traceable item history of this document according to AUTOSAR Re-](#page-243-0)

12 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

• The ECU Manager module interfaces must be specified as reentrant in the Multi-

13 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Known Limitations**

Core context.

<span id="page-13-0"></span>**1 Introduction and Functional Overview**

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

The ECU Manager module (as specified in this document) is a basic software module (see [\[1\]](#page-17-3)) that manages common aspects of ECU states. Specifically, the ECU Manager

• Initializes and de-initializes the OS, the SchM and the BswM as well as some

The ECU Manager module provides the wakeup validation protocol to distinguish 'real'

• Partial or fast startup where he ECU starts up with limited capabilities and later,

• Interleaved startup where the ECU starts minimally and then starts the RTE to execute functionality in SW-Cs as soon as possible. It then continues to start further BSW and SW-Cs, thus interleaving BSW and application functionality..

• Multiple operational states where the ECU has more than one RUN state. This, among other things, refines the notion of a spectrum of SLEEP states to RUN states. There can now be a continuum of operational states spanning from the

• Multi-Core ECUs: STARTUP, SHUTDOWN, SLEEP and WAKEUP are coordi-

• RTE and BSW Scheduler module [\[2\]](#page-17-4) are now amalgamated into one module: This module supports freely configurable BSW and application modes and their

• BSW Mode Manager module [\[3\]](#page-17-5): This module implements configurable rules and action lists to evaluate the conditions for switching ECU modes and to implement

Thus with Flexible ECU Management, most ECU states are no longer implemented in the ECU Manager module itself. In general, the ECU Manager module takes over

14 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

control when the generic mode management facilities are unavailable in:

• SLEEP phases where the facilities are locked out by the scheduler.

Flexible ECU management employs the generic mode management facilities provided

classic RUN (fully operational) to the deepest SLEEP (processor halted).

• configures the ECU for SLEEP and SHUTDOWN when requested.

as determined by the application, continues startup step by step.

During the UP Phase of the ECU Manager module the BSW Mode Manager is responsible for further actions. Whereas, the ECU Manager module arbitrates RUN and POST\_RUN Requests from SW-Cs and notifies BswM about the status of the modes.

<span id="page-14-0"></span>**1.1 Backwards Compatibility to Previous ECU Manager Module**

Flexible ECU management is backward compatible to previous ECU Manager versions

For more information about a configuration in respect to compatibility see the "Guide

15 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Versions**

if it is configured accordingly.

to Mode Management" [\[4\]](#page-17-6).

'Callouts' are function stubs that the system designer can replace with code, usually at configuration time, to add functionality to the ECU Manager module. Callouts are separated into two classes. One class provides mandatory ECU Manager module functionality and serves as a hardware abstraction layer. The other class

A Mode is a certain set of states of the various state machines (not only of the ECU Manager) that are running in the vehicle and are relevant to a particular entity, an application or the whole

A logical or temporal assembly of ECU Manager's actions and events, e.g. STARTUP, UP, SHUTDOWN, SLEEP, ... Phases can consist of Sub-Phases which are often called Sequences if they above all exist to group sequences of executed actions into logical units. Phases in this context are not the phases of the

The ECU must be shut down before it is put to sleep, before it is powered off or before it is reset. SLEEP, OFF, and RESET are therefore valid shutdown targets. By selecting a shutdown target, an application can communicate its wishes for the ECU behavior

States are internal to their respective BSW component and thus not visible to the application. So they are only used by the BSW's internal state machine. The States inside the ECU Manager build

A physical event which causes a wakeup. A CAN message or a toggling IO line can be wakeup events. Similarly, the internal SW representation, e.g. an interrupt, may also be called a wakeup

The peripheral or ECU component which deals with wakeup

after the next shutdown to the ECU Manager module.

the phases and therefore handle the modes.

<span id="page-15-0"></span>**2 Definitions and Abbreviations**

the acronyms of related modules.

**Term Description**

Callback Refer to the Glossary [\[5\]](#page-17-7)

Integration Code Refer to the Glossary [\[5\]](#page-17-7)

vehicle

event.

<span id="page-15-1"></span>**2.1 Definitions**

Callout

Mode

Phase

State

Shutdown Target

Wakeup Event

Wakeup Source

<span id="page-15-2"></span>**2.2 Abbreviations**

This chapter defines terms that are of special significance to the ECU Manager and

provides optional functionality.

Passive Wakeup A wakeup caused from an attached bus rather than an internal event like a timer or sensor activity.

AUTOSAR Methodology.

Wakeup Reason The wakeup reason is the wakeup event that is the actual cause

16 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

events is called a wakeup source.

of the last wakeup.

**Abbreviation Description**

BswM Basic Software Mode Manager Dem Diagnostic Event Manager Det Default Error Tracer EcuM ECU Manager

NVRAM Non-volatile random access memory

17 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Gpt General Purpose Timer Icu Input Capture Unit ISR Interrupt Service Routine Mcu Microcontroller Unit

Os Operating System Rte Runtime Environment VFB Virtual Function Bus

<span id="page-17-0"></span>**3 Related documentation**

<span id="page-17-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-3"></span>[1] General Specification of Basic Software Modules

<span id="page-17-5"></span>[3] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-17-9"></span>[7] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-17-4"></span>[2] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-17-6"></span>[4] Guide to Mode Management

<span id="page-17-8"></span>[6] Virtual Functional Bus

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-17-10"></span>[8] Requirements on Mode Management

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-17-12"></span>[10] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_RS\_ModeManagement

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-17-3)), which is also valid for ECU State Manager. Thus, the specification [\[1\]](#page-17-3) shall be con-

18 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

sidered as additional and required specification for ECU State Manager.

AUTOSAR\_CP\_EXP\_VFB

<span id="page-17-11"></span>[9] Specification of MCU Driver

<span id="page-17-2"></span>**3.2 Related specification**

<span id="page-17-7"></span>[5] Glossary

<span id="page-18-0"></span>**4 Constraints and Assumptions**

<span id="page-18-2"></span>**4.2 Applicability to car domains**

The ECU Manager module is applicable to all car domains.

ECUs cannot always be switched off (i.e. zero power consumption).

to issue a reset instead. Other default behaviors are permissible, however.

*Rationale*: The shutdown target OFF can only be reached using ECU special hardware (e.g. a power hold circuit). If this hardware is not available, this specification proposes

19 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-18-1"></span>**4.1 Limitations**

<span id="page-19-0"></span>**5 Dependencies to other modules**

the ECU Manager module.

<span id="page-19-1"></span>**5.1 SPAL Modules**

<span id="page-19-2"></span>**5.1.1 MCU Driver**

initialized.

follows:

in the shared part of the memory space.

[7.3.2](#page-35-1) Activities in StartPreOS Sequence for details.

<span id="page-19-3"></span>**5.1.2 Driver Dependencies and Initialization Order**

[RestartList](#page-213-1) and in [EcuMDriverInitListBswM](#page-234-0).

<span id="page-19-4"></span>**5.2 Peripherals with Wakeup Capability**

Wakeup sources must be handled and encapsulated by drivers.

The following sections outline the important relationships to other modules. They also contain some requirements that these modules must fulfill to collaborate correctly with

If data pointers are passed to a BSW module, the address needs to point to a location

The MCU Driver is the first basic software module initialized by the ECU Manager module. When MCU\_Init returns (see [\[SWS\\_EcuM\\_02858\]](#page-159-1)), the MCU module and the MCU Driver module are not necessarily fully initialized, however. Additional MCU module specific steps may be needed to complete the initialization. The ECU Manager module provides two callout where this additional code can be placed. Refer to section

BSW drivers may depend on each other. A typical example is the watchdog driver, which needs the SPI driver to access an external watchdog. This means on the one hand, that drivers may be stacked (not relevant to the ECU Manager module) and on the other hand that the called module must be initialized before the calling module is

The system designer is responsible for defining the initialization order at configuration time in [EcuMDriverInitListZero](#page-212-2), [EcuMDriverInitListOne](#page-211-1), [EcuMDriver-](#page-213-1)

These drivers must follow the protocols and requirements presented in this document to ensure a seamless integration into the AUTOSAR BSW. Basically, the protocol is as

The driver must invoke EcuM\_SetWakeupEvent (see [\[SWS\\_EcuM\\_02826\]](#page-139-3)) to notify the ECU Manager module that a pending wakeup event has been detected. The driver must not only invoke EcuM\_SetWakeupEvent while the ECU is waiting for a wakeup

20 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

then either

event during a sleep phase but also during the driver initialization phase and during

The driver must provide an explicit function to put the wakeup source to sleep. This function shall put the wakeup source into an energy saving and inert operation mode

must either provide a validation callout for the wakeup event or call the ECU Manager module's validation function. If validation is not necessary, then this requirement is not

The ECU Manager module starts the AUTOSAR OS and also shuts it down. The ECU Manager module defines the protocol how control is handled before the OS is started

The ECU Manager module initializes the BSW Scheduler and the ECU Manager module also contains EcuM\_MainFunction (see [\[SWS\\_EcuM\\_02837\]](#page-158-2)) which is scheduled

ECU states are generally implemented as AUTOSAR modes and the BSW Mode Manager is responsible for monitoring changes in the ECU and affecting the corresponding changes to the ECU state machine as appropriate. Refer to the Specification of the Virtual Function Bus [\[6\]](#page-17-8) for a discussion of AUTOSAR mode management and to the Guide to Mode Management [\[4\]](#page-17-6) for ECU state machine implementation details and for guidelines about how to configure the BSW Mode Manager to implement the ECU

The BSW Mode Manager can only manage the ECU state machine after mode management is operational - that is, after the SchM has been initialized and until the SchM

<span id="page-20-3"></span><sup>1</sup>Spurious wakeup events may result from EMV spikes, bouncing effects on wakeup lines etc.

21 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

normal operation when EcuM\_MainFunction is running.

If the wakeup source is capable of generating spurious events[1](#page-20-3)

and how control is handled after the OS has been shut down.

to periodically evaluate wakeup requests and update the Alarm Clock.

and rearm the wakeup notification mechanism.

• the software stack consuming the driver or

applicable for the corresponding wakeup source.

• another appropriate BSW module

• the driver or

<span id="page-20-0"></span>**5.3 Operating System**

<span id="page-20-1"></span>**5.4 BSW Scheduler**

<span id="page-20-2"></span>**5.5 BSW Mode Manager**

state machine

is de-initialised or halted. The ECU Manager module takes control of the ECU when

The ECU Manager module therefore takes control immediately after the ECU has booted and relegates control to the BSW Mode Manager after initializing the SchM

The BswM passes control of the ECU back to the ECU Manager module to lock the

The BswM also passes control back to the ECU Manager immediately before the OS

When wakeup sources are being validated, the ECU Manager module indicates

This specification assumes that SW-Cs set these properties (through AUTOSAR ports), typically by some ECU specific part of the SW-C. The ECU Manager does not prevent a SW-C from overrighting settings made by SW-Cs. The policy must be defined at a

• The SW-C Template may contain a field to indicate whether the SW-C sets the

• The generation tool may only allow configurations that have one SW-C accessing

dThe ECU Manager module implementation shall provide a single EcuM\_Callout\_ Stubs.c file which contains the stubs of the callouts realized in this implementation.c

22 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

wakeup source state changes to the BswM through mode switch requests.

The ECU Manager module handles the following ECU-wide properties:

This specification does not define the code file structure completely.

The following measures might help to resolve this issue.

the BSW Mode manager is not operational.

operating system and handle wakeup events.

and the BswM.

is stopped on shutdown.

<span id="page-21-0"></span>**5.6 Software Components**

• Shutdown targets.

shutdown target.

<span id="page-21-1"></span>**5.7 File Structure**

<span id="page-21-3"></span>**[SWS\_EcuM\_02990]**

<span id="page-21-2"></span>**5.7.1 Code file structure**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-23-1)

the shutdown target.

higher level.

See also section [8.5](#page-142-0) Callout Definitions for a list of the callouts that could possibly be

Whether EcuM\_Callout\_Stubs.c can be edited manually or is composed only of

Also refer to chapter [8.7](#page-159-0) Expected Interfaces for dependencies to other modules.

23 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

other generated files depends on the implementation.

implemented.

<span id="page-22-0"></span>**5.7.2 Header file structure**

[\[SWS\\_EcuM\\_02811\]](#page-116-3) [\[SWS\\_EcuM\\_02907\]](#page-145-1)

[\[SWS\\_EcuM\\_02810\]](#page-109-2) [\[SWS\\_EcuM\\_02858\]](#page-159-1)

[\[SWS\\_EcuM\\_04102\]](#page-175-1) [\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04136\]](#page-176-1) [\[SWS\\_EcuM\\_91004\]](#page-174-0)

[\[SWS\\_EcuM\\_02664\]](#page-115-3) [\[SWS\\_EcuM\\_91005\]](#page-114-2)

[\[SWS\\_EcuM\\_02171\]](#page-140-1) [\[SWS\\_EcuM\\_02172\]](#page-129-1) [\[SWS\\_EcuM\\_02345\]](#page-141-0) [\[SWS\\_EcuM\\_02532\]](#page-131-1) [\[SWS\\_EcuM\\_02589\]](#page-132-2) [\[SWS\\_EcuM\\_02807\]](#page-130-1)

[\[SWS\\_EcuM\\_02337\]](#page-126-1) [\[SWS\\_EcuM\\_02788\]](#page-125-1) [\[SWS\\_EcuM\\_02867\]](#page-140-2) [\[SWS\\_EcuM\\_02868\]](#page-141-1) [\[SWS\\_EcuM\\_03023\]](#page-121-1) [\[SWS\\_EcuM\\_03024\]](#page-120-1) [\[SWS\\_EcuM\\_03025\]](#page-121-2) [\[SWS\\_EcuM\\_03026\]](#page-122-1)

[\[SWS\\_EcuM\\_02829\]](#page-140-3) [\[SWS\\_EcuM\\_02838\]](#page-117-1) [\[SWS\\_EcuM\\_02905\]](#page-144-2) [\[SWS\\_EcuM\\_02906\]](#page-144-3) [\[SWS\\_EcuM\\_04137\]](#page-146-3) [\[SWS\\_EcuM\\_91002\]](#page-116-4)

[\[SWS\\_EcuM\\_01117\]](#page-139-4) [\[SWS\\_EcuM\\_02826\]](#page-139-3)

[\[SWS\\_EcuM\\_01156\]](#page-129-2) [\[SWS\\_EcuM\\_02496\]](#page-69-1) [\[SWS\\_EcuM\\_02623\]](#page-36-0) [\[SWS\\_EcuM\\_04003\]](#page-63-0)

[\[SWS\\_EcuM\\_02923\]](#page-155-1)

[\[SWS\\_EcuM\\_03018\]](#page-100-2)

[\[SWS\\_EcuM\\_91008\]](#page-175-2)

[\[SWS\\_EcuM\\_04089\]](#page-76-2)

[\[SWS\\_EcuM\\_02990\]](#page-21-3)

[\[SWS\\_EcuM\\_04123\]](#page-119-1)

[\[SWS\\_EcuM\\_02811\]](#page-116-3)

[\[SWS\\_EcuM\\_02829\]](#page-140-3)

[\[SWS\\_EcuM\\_02837\]](#page-158-2)

[\[SWS\\_EcuM\\_04040\]](#page-112-1)

5

24 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-23-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[7\]](#page-17-9) and [\[8\]](#page-17-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-23-16"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_EcuM\\_04045\]](#page-175-0) [\[SWS\\_EcuM\\_04101\]](#page-176-0)

<span id="page-23-5"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_EcuM\\_04032\]](#page-107-2) [\[SWS\\_EcuM\\_91003\]](#page-108-4)

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

strictly separate error and status

specified if it is called from interrupt

<span id="page-23-6"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_EcuM\\_04032\]](#page-107-2)

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

Software shall support a tool based

<span id="page-23-11"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-23-4"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-23-7"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-23-8"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

context or not

set of module files

development errors.

<span id="page-23-13"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-23-3"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

unit

<span id="page-23-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-23-12"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-23-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-23-9"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-23-14"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-23-15"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-23-2"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

have parameters

configuration

[\[SWS\\_EcuM\\_04139\]](#page-107-3) [\[SWS\\_EcuM\\_91003\]](#page-108-4)

[\[SWS\\_EcuM\\_02337\]](#page-126-1) [\[SWS\\_EcuM\\_02788\]](#page-125-1) [\[SWS\\_EcuM\\_02867\]](#page-140-2) [\[SWS\\_EcuM\\_02868\]](#page-141-1) [\[SWS\\_EcuM\\_02980\]](#page-106-3) [\[SWS\\_EcuM\\_02987\]](#page-154-1) [\[SWS\\_EcuM\\_03023\]](#page-121-1) [\[SWS\\_EcuM\\_03024\]](#page-120-1) [\[SWS\\_EcuM\\_03025\]](#page-121-2) [\[SWS\\_EcuM\\_03026\]](#page-122-1) [\[SWS\\_EcuM\\_04033\]](#page-106-4) [\[SWS\\_EcuM\\_04123\]](#page-119-1)

[\[SWS\\_EcuM\\_02794\]](#page-111-1) [\[SWS\\_EcuM\\_02795\]](#page-111-2) [\[SWS\\_EcuM\\_02801\]](#page-110-2) [\[SWS\\_EcuM\\_02811\]](#page-116-3)

[\[SWS\\_EcuM\\_02411\]](#page-35-2) [\[SWS\\_EcuM\\_02559\]](#page-44-1) [\[SWS\\_EcuM\\_02684\]](#page-37-0) [\[SWS\\_EcuM\\_04137\]](#page-146-3) [\[SWS\\_EcuM\\_04142\]](#page-46-2) [\[SWS\\_EcuM\\_04145\]](#page-85-1)

[\[SWS\\_EcuM\\_02794\]](#page-111-1) [\[SWS\\_EcuM\\_02795\]](#page-111-2)

[\[SWS\\_EcuM\\_04011\]](#page-82-2) [\[SWS\\_EcuM\\_04012\]](#page-82-3) [\[SWS\\_EcuM\\_04094\]](#page-177-0) [\[SWS\\_EcuM\\_04095\]](#page-177-1)

[\[SWS\\_EcuM\\_02411\]](#page-35-2) [\[SWS\\_EcuM\\_02559\]](#page-44-1) [\[SWS\\_EcuM\\_02561\]](#page-45-0) [\[SWS\\_EcuM\\_02562\]](#page-45-1) [\[SWS\\_EcuM\\_02603\]](#page-39-0) [\[SWS\\_EcuM\\_02684\]](#page-37-0) [\[SWS\\_EcuM\\_02730\]](#page-44-2) [\[SWS\\_EcuM\\_02796\]](#page-42-0) [\[SWS\\_EcuM\\_02798\]](#page-43-1) [\[SWS\\_EcuM\\_02799\]](#page-43-2) [\[SWS\\_EcuM\\_02806\]](#page-117-2) [\[SWS\\_EcuM\\_02838\]](#page-117-1) [\[SWS\\_EcuM\\_02905\]](#page-144-2) [\[SWS\\_EcuM\\_02906\]](#page-144-3) [\[SWS\\_EcuM\\_02907\]](#page-145-1) [\[SWS\\_EcuM\\_02921\]](#page-153-1) [\[SWS\\_EcuM\\_02923\]](#page-155-1) [\[SWS\\_EcuM\\_02932\]](#page-40-1) [\[SWS\\_EcuM\\_02934\]](#page-40-2) [\[SWS\\_EcuM\\_02947\]](#page-44-3) [\[SWS\\_EcuM\\_04001\]](#page-58-2) [\[SWS\\_EcuM\\_04014\]](#page-83-1) [\[SWS\\_EcuM\\_04015\]](#page-83-2) [\[SWS\\_EcuM\\_04016\]](#page-85-2) [\[SWS\\_EcuM\\_04017\]](#page-86-0) [\[SWS\\_EcuM\\_04018\]](#page-86-1) [\[SWS\\_EcuM\\_04085\]](#page-143-2) [\[SWS\\_EcuM\\_04093\]](#page-83-3) [\[SWS\\_EcuM\\_04114\]](#page-161-3) [\[SWS\\_EcuM\\_04137\]](#page-146-3) [\[SWS\\_EcuM\\_04142\]](#page-46-2) [\[SWS\\_EcuM\\_04145\]](#page-85-1) [\[SWS\\_EcuM\\_04146\]](#page-82-4) [\[SWS\\_EcuM\\_91001\]](#page-161-4)

[\[SWS\\_EcuM\\_02863\]](#page-55-1) [\[SWS\\_EcuM\\_02928\]](#page-151-1) [\[SWS\\_EcuM\\_02951\]](#page-54-2) [\[SWS\\_EcuM\\_02957\]](#page-73-3) [\[SWS\\_EcuM\\_02958\]](#page-73-4) [\[SWS\\_EcuM\\_02960\]](#page-55-2) [\[SWS\\_EcuM\\_02961\]](#page-56-1) [\[SWS\\_EcuM\\_03010\]](#page-54-3) [\[SWS\\_EcuM\\_03020\]](#page-57-0) [\[SWS\\_EcuM\\_04023\]](#page-93-1) [\[SWS\\_EcuM\\_04024\]](#page-93-2) [\[SWS\\_EcuM\\_04027\]](#page-97-1) [\[SWS\\_EcuM\\_04028\]](#page-97-2) [\[SWS\\_EcuM\\_04092\]](#page-73-5) [\[SWS\\_EcuM\\_04149\]](#page-61-3) [\[SWS\\_EcuM\\_91002\]](#page-116-4)

[\[SWS\\_EcuM\\_02813\]](#page-115-4)

[\[SWS\\_EcuM\\_04038\]](#page-110-3)

[\[SWS\\_EcuM\\_02801\]](#page-110-2)

[\[SWS\\_EcuM\\_04085\]](#page-143-2)

Put ECU to sleep [\[SWS\\_EcuM\\_02188\]](#page-73-2) [\[SWS\\_EcuM\\_02389\]](#page-54-1)

5

25 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

4

<span id="page-24-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EcuM\\_04032\]](#page-107-2) [\[SWS\\_EcuM\\_04037\]](#page-106-2)

<span id="page-24-3"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_EcuM\\_04150\]](#page-61-2) [\[SWS\\_EcuM\\_91003\]](#page-108-4)

**Requirement Description Satisfied by**

detecting an error

implementation

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

initialized shall be configurable

execute a service offered by a BSW module in different partitions

Initialization of Basic Software

<span id="page-24-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-24-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-24-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-24-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-24-1"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-24-10"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-24-4"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

modules

<span id="page-24-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-2"></span>**[SRS\_ModeMgm\_-**

**00002]**

**00001]**

[\[SWS\\_EcuM\\_02171\]](#page-140-1) [\[SWS\\_EcuM\\_02345\]](#page-141-0) [\[SWS\\_EcuM\\_02389\]](#page-54-1) [\[SWS\\_EcuM\\_02479\]](#page-68-2) [\[SWS\\_EcuM\\_02496\]](#page-69-1) [\[SWS\\_EcuM\\_02539\]](#page-59-0) [\[SWS\\_EcuM\\_02546\]](#page-150-1) [\[SWS\\_EcuM\\_02565\]](#page-67-0) [\[SWS\\_EcuM\\_02566\]](#page-67-1) [\[SWS\\_EcuM\\_02572\]](#page-70-2) [\[SWS\\_EcuM\\_02601\]](#page-71-2) [\[SWS\\_EcuM\\_02623\]](#page-36-0) [\[SWS\\_EcuM\\_02625\]](#page-71-3) [\[SWS\\_EcuM\\_02645\]](#page-141-2) [\[SWS\\_EcuM\\_02683\]](#page-130-2) [\[SWS\\_EcuM\\_02707\]](#page-139-5) [\[SWS\\_EcuM\\_02709\]](#page-69-2) [\[SWS\\_EcuM\\_02710\]](#page-69-3) [\[SWS\\_EcuM\\_02712\]](#page-69-4) [\[SWS\\_EcuM\\_02790\]](#page-141-3) [\[SWS\\_EcuM\\_02791\]](#page-141-4) [\[SWS\\_EcuM\\_02807\]](#page-130-1) [\[SWS\\_EcuM\\_02826\]](#page-139-3) [\[SWS\\_EcuM\\_02829\]](#page-140-3) [\[SWS\\_EcuM\\_02867\]](#page-140-2) [\[SWS\\_EcuM\\_02868\]](#page-141-1) [\[SWS\\_EcuM\\_02918\]](#page-149-3) [\[SWS\\_EcuM\\_02922\]](#page-154-2) [\[SWS\\_EcuM\\_02924\]](#page-156-2) [\[SWS\\_EcuM\\_02925\]](#page-157-2) [\[SWS\\_EcuM\\_02926\]](#page-157-3) [\[SWS\\_EcuM\\_02963\]](#page-58-3) [\[SWS\\_EcuM\\_02975\]](#page-68-3) [\[SWS\\_EcuM\\_02976\]](#page-69-5) [\[SWS\\_EcuM\\_04004\]](#page-69-6) [\[SWS\\_EcuM\\_04025\]](#page-95-0) [\[SWS\\_EcuM\\_04026\]](#page-96-0) [\[SWS\\_EcuM\\_04029\]](#page-98-0) [\[SWS\\_EcuM\\_04030\]](#page-99-0) [\[SWS\\_EcuM\\_04041\]](#page-113-2) [\[SWS\\_EcuM\\_04066\]](#page-59-1) [\[SWS\\_EcuM\\_04078\]](#page-141-5) [\[SWS\\_EcuM\\_04079\]](#page-141-6) [\[SWS\\_EcuM\\_04081\]](#page-67-2) [\[SWS\\_EcuM\\_04082\]](#page-67-3) [\[SWS\\_EcuM\\_04084\]](#page-155-2) [\[SWS\\_EcuM\\_04091\]](#page-62-1) [\[SWS\\_EcuM\\_04096\]](#page-152-2) [\[SWS\\_EcuM\\_04138\]](#page-140-4) [\[SWS\\_EcuM\\_04140\]](#page-142-3) [\[SWS\\_EcuM\\_04147\]](#page-70-3) [\[SWS\\_EcuM\\_04148\]](#page-60-0) [\[SWS\\_EcuM\\_04149\]](#page-61-3) [\[SWS\\_EcuM\\_04150\]](#page-61-2) [\[SWS\\_EcuM\\_04151\]](#page-47-1) [\[SWS\\_EcuM\\_04152\]](#page-47-2) [\[SWS\\_EcuM\\_91006\]](#page-152-3) [\[SWS\\_EcuM\\_91007\]](#page-128-3)

[\[SWS\\_EcuM\\_02562\]](#page-45-1) [\[SWS\\_EcuM\\_02683\]](#page-130-2) [\[SWS\\_EcuM\\_02756\]](#page-46-3) [\[SWS\\_EcuM\\_02807\]](#page-130-1) [\[SWS\\_EcuM\\_02828\]](#page-129-3) [\[SWS\\_EcuM\\_04003\]](#page-63-0) [\[SWS\\_EcuM\\_04025\]](#page-95-0) [\[SWS\\_EcuM\\_04026\]](#page-96-0) [\[SWS\\_EcuM\\_04029\]](#page-98-0) [\[SWS\\_EcuM\\_04030\]](#page-99-0) [\[SWS\\_EcuM\\_04041\]](#page-113-2) [\[SWS\\_EcuM\\_04084\]](#page-155-2) [\[SWS\\_EcuM\\_04151\]](#page-47-1) [\[SWS\\_EcuM\\_04152\]](#page-47-2)

[\[SWS\\_EcuM\\_02172\]](#page-129-1) [\[SWS\\_EcuM\\_02181\]](#page-39-1) [\[SWS\\_EcuM\\_02496\]](#page-69-1) [\[SWS\\_EcuM\\_02532\]](#page-131-1) [\[SWS\\_EcuM\\_02533\]](#page-131-2) [\[SWS\\_EcuM\\_02589\]](#page-132-2) [\[SWS\\_EcuM\\_02827\]](#page-128-4) [\[SWS\\_EcuM\\_02830\]](#page-130-3) [\[SWS\\_EcuM\\_02831\]](#page-131-3) [\[SWS\\_EcuM\\_03003\]](#page-129-4)

[\[SWS\\_EcuM\\_02920\]](#page-148-1) [\[SWS\\_EcuM\\_02952\]](#page-48-0) [\[SWS\\_EcuM\\_02953\]](#page-48-1) [\[SWS\\_EcuM\\_03021\]](#page-47-3) [\[SWS\\_EcuM\\_03022\]](#page-32-3) [\[SWS\\_EcuM\\_04020\]](#page-90-0) [\[SWS\\_EcuM\\_04022\]](#page-91-1) [\[SWS\\_EcuM\\_04065\]](#page-149-4) [\[SWS\\_EcuM\\_04074\]](#page-51-0) [\[SWS\\_EcuM\\_04075\]](#page-51-1)

[\[SWS\\_EcuM\\_04132\]](#page-170-2) [\[SWS\\_EcuM\\_91005\]](#page-114-2)

4

Validation of wake-ups [\[SWS\\_EcuM\\_01117\]](#page-139-4) [\[SWS\\_EcuM\\_02165\]](#page-113-1)

Handling of valid wake-ups [\[SWS\\_EcuM\\_02165\]](#page-113-1) [\[SWS\\_EcuM\\_02188\]](#page-73-2)

Reason for last wake-up [\[SWS\\_EcuM\\_01156\]](#page-129-2) [\[SWS\\_EcuM\\_02166\]](#page-113-3)

Shutdown ECU [\[SWS\\_EcuM\\_02756\]](#page-46-3) [\[SWS\\_EcuM\\_02812\]](#page-118-3)

Synchronous shutdown across cores [\[SWS\\_EcuM\\_04020\]](#page-90-0) [\[SWS\\_EcuM\\_04022\]](#page-91-1)

Enter RUN state after start-up [\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2)

5

26 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[\[SWS\\_EcuM\\_04076\]](#page-132-3)

[\[SWS\\_EcuM\\_91002\]](#page-116-4)

**Requirement Description Satisfied by**

<span id="page-25-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-5"></span>**[SRS\_ModeMgm\_-**

**00004]**

**00005]**

**00006]**

**00007]**

**00008]**

**00003]**

[\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2) [\[SWS\\_EcuM\\_04112\]](#page-174-1) [\[SWS\\_EcuM\\_04117\]](#page-103-0) [\[SWS\\_EcuM\\_04118\]](#page-104-0) [\[SWS\\_EcuM\\_04119\]](#page-104-1) [\[SWS\\_EcuM\\_04120\]](#page-111-3) [\[SWS\\_EcuM\\_04121\]](#page-112-2) [\[SWS\\_EcuM\\_04122\]](#page-118-4) [\[SWS\\_EcuM\\_04123\]](#page-119-1) [\[SWS\\_EcuM\\_04127\]](#page-120-2) [\[SWS\\_EcuM\\_04128\]](#page-121-3) [\[SWS\\_EcuM\\_04129\]](#page-122-2) [\[SWS\\_EcuM\\_04130\]](#page-168-1) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04132\]](#page-170-2) [\[SWS\\_EcuM\\_04135\]](#page-174-2) [\[SWS\\_EcuM\\_04144\]](#page-104-2) [\[SWS\\_EcuM\\_91004\]](#page-174-0) [\[SWS\\_EcuM\\_91005\]](#page-114-2)

[\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2) [\[SWS\\_EcuM\\_04112\]](#page-174-1) [\[SWS\\_EcuM\\_04117\]](#page-103-0) [\[SWS\\_EcuM\\_04118\]](#page-104-0) [\[SWS\\_EcuM\\_04120\]](#page-111-3) [\[SWS\\_EcuM\\_04121\]](#page-112-2) [\[SWS\\_EcuM\\_04122\]](#page-118-4) [\[SWS\\_EcuM\\_04123\]](#page-119-1) [\[SWS\\_EcuM\\_04124\]](#page-119-2) [\[SWS\\_EcuM\\_04126\]](#page-120-3) [\[SWS\\_EcuM\\_04127\]](#page-120-2) [\[SWS\\_EcuM\\_04130\]](#page-168-1) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04132\]](#page-170-2) [\[SWS\\_EcuM\\_04135\]](#page-174-2) [\[SWS\\_EcuM\\_04144\]](#page-104-2) [\[SWS\\_EcuM\\_91004\]](#page-174-0)

[\[SWS\\_EcuM\\_02919\]](#page-150-2) [\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2) [\[SWS\\_EcuM\\_04112\]](#page-174-1) [\[SWS\\_EcuM\\_04119\]](#page-104-1) [\[SWS\\_EcuM\\_04120\]](#page-111-3) [\[SWS\\_EcuM\\_04121\]](#page-112-2) [\[SWS\\_EcuM\\_04122\]](#page-118-4) [\[SWS\\_EcuM\\_04129\]](#page-122-2) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04132\]](#page-170-2) [\[SWS\\_EcuM\\_04135\]](#page-174-2) [\[SWS\\_EcuM\\_91004\]](#page-174-0) [\[SWS\\_EcuM\\_91005\]](#page-114-2)

[\[SWS\\_EcuM\\_02585\]](#page-124-1) [\[SWS\\_EcuM\\_02822\]](#page-123-4) [\[SWS\\_EcuM\\_02824\]](#page-124-2) [\[SWS\\_EcuM\\_02825\]](#page-125-2) [\[SWS\\_EcuM\\_02979\]](#page-164-3) [\[SWS\\_EcuM\\_03011\]](#page-162-3) [\[SWS\\_EcuM\\_04005\]](#page-73-6) [\[SWS\\_EcuM\\_04006\]](#page-74-1) [\[SWS\\_EcuM\\_04007\]](#page-74-2) [\[SWS\\_EcuM\\_04101\]](#page-176-0) [\[SWS\\_EcuM\\_04111\]](#page-172-3) [\[SWS\\_EcuM\\_04136\]](#page-176-1)

[\[SWS\\_EcuM\\_04087\]](#page-75-3) [\[SWS\\_EcuM\\_04089\]](#page-76-2)

[\[SWS\\_EcuM\\_04109\]](#page-167-4) [\[SWS\\_EcuM\\_04113\]](#page-173-0)

[\[SWS\\_EcuM\\_04054\]](#page-132-4) [\[SWS\\_EcuM\\_04055\]](#page-133-1) [\[SWS\\_EcuM\\_04056\]](#page-133-2) [\[SWS\\_EcuM\\_04057\]](#page-133-3) [\[SWS\\_EcuM\\_04058\]](#page-134-1) [\[SWS\\_EcuM\\_04059\]](#page-134-2) [\[SWS\\_EcuM\\_04060\]](#page-134-3) [\[SWS\\_EcuM\\_04061\]](#page-134-4) [\[SWS\\_EcuM\\_04070\]](#page-76-4) [\[SWS\\_EcuM\\_04071\]](#page-76-5) [\[SWS\\_EcuM\\_04102\]](#page-175-1) [\[SWS\\_EcuM\\_04105\]](#page-166-1)

[\[SWS\\_EcuM\\_04088\]](#page-75-4) [\[SWS\\_EcuM\\_04109\]](#page-167-4)

4

Switch to POST\_RUN state [\[SWS\\_EcuM\\_03025\]](#page-121-2) [\[SWS\\_EcuM\\_03026\]](#page-122-1)

Switch to RUN state [\[SWS\\_EcuM\\_03023\]](#page-121-1) [\[SWS\\_EcuM\\_03024\]](#page-120-1)

Enter SHUTDOWN or SLEEP [\[SWS\\_EcuM\\_02916\]](#page-146-4) [\[SWS\\_EcuM\\_02917\]](#page-147-1)

Select target shutdown state [\[SWS\\_EcuM\\_00624\]](#page-123-2) [\[SWS\\_EcuM\\_02185\]](#page-123-3)

Increment ECU clock [\[SWS\\_EcuM\\_04069\]](#page-75-1) [\[SWS\\_EcuM\\_04086\]](#page-75-2)

Set ECU clock [\[SWS\\_EcuM\\_04064\]](#page-136-2) [\[SWS\\_EcuM\\_04073\]](#page-76-3)

Provide time since power-up [\[SWS\\_EcuM\\_04062\]](#page-135-1) [\[SWS\\_EcuM\\_04102\]](#page-175-1)

Start and cancel Wake-up Alarm [\[SWS\\_EcuM\\_03017\]](#page-173-1) [\[SWS\\_EcuM\\_03019\]](#page-110-4)

ECU Wake-up by Alarm [\[SWS\\_EcuM\\_04063\]](#page-136-3) [\[SWS\\_EcuM\\_04072\]](#page-76-6)

Cancel all Wake-Up Alarms [\[SWS\\_EcuM\\_04009\]](#page-77-2) [\[SWS\\_EcuM\\_04010\]](#page-77-3)

Increment Alarm Clock [\[SWS\\_EcuM\\_04002\]](#page-61-4)

5

27 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[\[SWS\\_EcuM\\_04105\]](#page-166-1)

[\[SWS\\_EcuM\\_04098\]](#page-153-2)

[\[SWS\\_EcuM\\_91005\]](#page-114-2)

**Requirement Description Satisfied by**

<span id="page-26-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-0"></span>**[SRS\_ModeMgm\_-**

**00009]**

**00010]**

**00011]**

**00012]**

**00013]**

**00014]**

**00015]**

**00016]**

**00017]**

**00018]**

**00019]**

[\[SWS\\_EcuM\\_02904\]](#page-142-4) [\[SWS\\_EcuM\\_02905\]](#page-144-2) [\[SWS\\_EcuM\\_02907\]](#page-145-1) [\[SWS\\_EcuM\\_02916\]](#page-146-4) [\[SWS\\_EcuM\\_02917\]](#page-147-1) [\[SWS\\_EcuM\\_02923\]](#page-155-1) [\[SWS\\_EcuM\\_02928\]](#page-151-1) [\[SWS\\_EcuM\\_04114\]](#page-161-3)

[\[SWS\\_EcuM\\_02836\]](#page-138-1) [\[SWS\\_EcuM\\_03000\]](#page-138-2) [\[SWS\\_EcuM\\_03012\]](#page-164-4) [\[SWS\\_EcuM\\_04110\]](#page-173-2)

[\[SWS\\_EcuM\\_02336\]](#page-126-3) [\[SWS\\_EcuM\\_02337\]](#page-126-1) [\[SWS\\_EcuM\\_02788\]](#page-125-1) [\[SWS\\_EcuM\\_02979\]](#page-164-3) [\[SWS\\_EcuM\\_03011\]](#page-162-3) [\[SWS\\_EcuM\\_04005\]](#page-73-6) [\[SWS\\_EcuM\\_04006\]](#page-74-1) [\[SWS\\_EcuM\\_04007\]](#page-74-2) [\[SWS\\_EcuM\\_04008\]](#page-74-3) [\[SWS\\_EcuM\\_04044\]](#page-114-3) [\[SWS\\_EcuM\\_04045\]](#page-175-0) [\[SWS\\_EcuM\\_04050\]](#page-126-4) [\[SWS\\_EcuM\\_04051\]](#page-127-1) [\[SWS\\_EcuM\\_04101\]](#page-176-0) [\[SWS\\_EcuM\\_04111\]](#page-172-3) [\[SWS\\_EcuM\\_04136\]](#page-176-1)

[\[SWS\\_EcuM\\_91001\]](#page-161-4)

[\[SWS\\_EcuM\\_04143\]](#page-105-3)

[\[SWS\\_EcuM\\_91008\]](#page-175-2)

[\[SWS\\_EcuM\\_04115\]](#page-103-2)

State changes are global [\[SWS\\_EcuM\\_04116\]](#page-103-1) [\[SWS\\_EcuM\\_04133\]](#page-170-3)

Activate Bootloader [\[SWS\\_EcuM\\_02247\]](#page-137-2) [\[SWS\\_EcuM\\_02835\]](#page-137-3)

Reason for last shutdown [\[SWS\\_EcuM\\_02156\]](#page-125-3) [\[SWS\\_EcuM\\_02157\]](#page-126-2)

4

**Table 6.1: Requirements Tracing**

28 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Requirement Description Satisfied by**

transitions

RUN

Execute external code on state

Configure states RUN and POST\_

<span id="page-27-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-27-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-27-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-27-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-27-1"></span>**[SRS\_ModeMgm\_-**

**00020]**

**00021]**

**00022]**

**00023]**

**00024]**

<span id="page-28-0"></span>**7 Functional Specification**

also configure them.

Manager module [\[3\]](#page-17-5).

an EcuM Mode by BswM actions.

Chapter 1 introduced the new, more flexible approach to ECU state management.

However, this flexibility comes at the price of responsibility. There are no standard ECU modes, or states. The integrator of an ECU must decide which states are needed and

When ECU Mode Handling is used, the standard states RUN and POST\_RUN are arbitrated by the RUN Request Protocol and propagated to the BswM. The system designer has to make sure that pre-conditions of respective states are met when setting

Note that neither the BSW nor SW-Cs will be able to rely on certain ECU modes or

This document only specifies the functionality that remains in the ECU Manager module. For a complete picture of ECU State Management, refer to the specifications of the other relevant modules, i.e., RTE and BSW Scheduler module [\[2\]](#page-17-4) and BSW Mode

Refer to the Guide to Mode Management [\[4\]](#page-17-6) for some example use cases for ECU

The ECU Manager module manages the state of wakeup sources in the same way as it has in the past. The APIs to set/clear/validate wakeup events remain the same - with

It was always intended that wakeup source handling take place not only during wakeup but continuously, in parallel to all other EcuM activities. This functionality is now fully

Previous versions of the ECU Manager Module specification have differentiated be-

ECU modes were longer-lasting periods of operational ECU activities that were visible to applications and provided orientation to them, i.e. starting up, shutting down, going

The ECU Manager states were generally continuous sequences of ECU Manager Module operations terminated by waiting until external conditions were fulfilled. Startup1, for example, contained all BSW initialization before the OS was started and terminated

For the current Flexible ECU Manager there exist *States, Modes* and *Phases* which

29 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

states, although previous versions of the BSW have largely not relied on them..

states and the interaction between the involved BSW modules.

decoupled from the rest of ECU management via mode requests.

the notable difference that these APIs are Callbacks.

<span id="page-28-1"></span>**7.1 Phases of the ECU Manager Module**

when the OS returned control to the ECU Manager module.

tween ECU states and ECU modes.

are defined in Definitions and Acronyms.

to sleep and waking up.

Here the ECU state machine is implemented as general modes under the control of the BSW Mode Manager module. This creates a terminology problem as the old ECU *States* now become *Modes* that are visible through the RTE\_Mode port interface and

Because *Modes* as defined by the VFB and used in the RTE are only available in the UP phase (where the ECU Manager is passive) the change of terminology from *Modes*

Figure [7.1](#page-30-0) shows an overview over the phases of the Flexible ECU Manager module.

The STARTUP phase lasts until the mode management facilities are running. Basically the STARTUP phase consists of the minimal activities needed to start mode management: initializing low-level drivers, starting the OS and initializing the BSW Scheduler and the BSW Mode Manager modules. Similarly the SHUTDOWN phase is the reverse

The UP phase consists of all states that are not highlighted. During that phase, the ECU goes from *State* to *State* and from *Mode* to *Mode*, as dictated by the Integrator-

The UP phase contains default Modes in case ECU Mode Handling is used. The transition between these Modes is done by cooperation between the ECU State Manager

Note that the UP phase contains some former sleep states. The mode management facilities do not operate from the point where the OS Scheduler has been locked to prevent other tasks from running in sleep to the point where the MCU mode that puts the ECU to sleep has been exited. The ECU Manager module provides wakeup handling

30 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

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

**Figure 7.1: Phases of the ECU Manager** 31 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 

Poll Halt

WakeUpRestart

SHUTDOWN

OffPreOs

OffPostOs

Reset if Shutdown Target is RESET

SchM and BswM deinitialized; OS will be shutdown

<span id="page-30-0"></span>OFF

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

Refer to the Guide to Mode Management [\[4\]](#page-17-6) for guidance on how to design modedriven ECU management and for configuring the BSW Mode Manager accordingly.

32 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ends when the ECU reaches a state where it can be powered off.

they are ready for the ECU to be shut down or put to sleep.

<span id="page-31-0"></span>**7.1.1 STARTUP Phase**

<span id="page-31-1"></span>**7.1.2 UP Phase**

the integrator.

ReadAll has finished.

capabilities thereafter as well.

about the initialization see chapter [7.3.](#page-34-2)

triggering and disabling corresponding runnables.

<span id="page-32-0"></span>**7.1.3 SHUTDOWN Phase**

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

dThe SHUTDOWN phase handles the controlled shutdown of basic software modules

The ECU saves energy in the SLEEP phase. Typically, no code is executed but power

ECU Manager module provides a configurable set of (hardware) sleep modes which typically are a trade off between power consumption and time to restart the ECU.

The ECU Manager module wakes the ECU up in response to intended or unintended wakeup events. Since unintended wakeup events should be ignored, the ECU Manager module provides a protocol to validate wakeup events. The protocol specifies a cooperative process between the driver which handles the wakeup source and the

The ECU enters the OFF state when it is powered down. The ECU may be wakeable in this state but only for wakeup sources with integrated power control. In any case the

<span id="page-32-4"></span><sup>1</sup>Some ECU designs actually do require code execution to implement a SLEEP state (and the wakeup capability). For these ECUs, the clock speed is typically dramatically reduced. These could be imple-

33 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

is still supplied, and if configured accordingly, the ECU is wakeable in this state[1](#page-32-4)

and finally results in the selected shutdown target OFF or RESET.c

<span id="page-32-3"></span>**[SWS\_EcuM\_03022]**

<span id="page-32-1"></span>**7.1.4 SLEEP Phase**

<span id="page-32-2"></span>**7.1.5 OFF Phase**

ECU Manager (see section [7.6.4](#page-65-0) ).

ECU must be startable (e.g. by reset events).

mented with a small loop inside the SLEEP state.

AUTOSAR CP R24-11

. The

Can\_Init

«optional»

«optional»

«optional»

«optional»

«optional»

Det\_Init

EthTrcv\_Init

Fr\_Init

GetCoreID

Icu\_Init

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«mandatory» «optional»

«optional»

«realize»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

LinTrcv\_Init

«optional»

Port\_Init

Wdg\_Init

<span id="page-33-0"></span>**7.2 Structural Description of the ECU Manager**

«realize»

«realize»

«realize»

«configurable»

BswM\_Deinit

EcuM\_SelectShutdownTarget

EcuM\_GetShutdownTarget

EcuM\_GetLastShutdownTarget

SchM\_Deinit

Dem\_PreInit

Mcu\_GetResetReason

BswM\_EcuM\_CurrentWakeup

ReleaseResource

ShutdownOS

Mcu\_Init

Mcu\_PerformReset

ComM\_EcuM\_WakeUpIndication

«mandatory»

«mandatory»

«mandatory»

«mandatory»

<span id="page-33-1"></span>«mandatory»

**Figure 7.2: ECU Manager Module Relationships**

Figure [7.2](#page-33-1) illustrates the ECU Manager module's relationship to the interfaces of other BSW modules. In most cases, the ECU Manager module is simply responsible for

34 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«mandatory»

«mandatory»

«mandatory»

CanSM\_EcuMWakeUpValidation

GetResource

ComM\_EcuM\_PNCWakeUpIndication

StartOS

«mandatory»

«mandatory»

Mcu\_SetMode

Dem\_Shutdown

SchM\_Init

EcuM\_SetState

EcuM\_StartCheckWakeup

«realize»

«realize»

«realize»

EcuM\_Types\_both

EcuM\_AL\_DriverInitBswM\_<x>

«realize»

Dem\_Init

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«module» EcuM

EcuM\_GoDownHaltPoll EcuM\_Types

AUTOSAR CP R24-11

Adc\_Init

CanTrcv\_Init

Det\_ReportError

Eth\_Init

Fls\_Init

FrTrcv\_Init

Gpt\_Init

Lin\_Init

Pwm\_Init

Spi\_Init

IoHwAb\_Init<Init\_Id>

BswM\_Init

ShutdownAllCores

WdgM\_PerformReset

EthSwt\_Init

StartCore

Ocu\_Init

«optional»

«optional»

«mandatory»

«optional»

«optional»

. There are however some modules that have a functional relationship

with the ECU Manager module, which is explained in the following paragraphs.

Some Basic Software driver modules are initialized, shut down and re-initialized upon

After the OS initialization, additional initialization steps are undertaken by the ECU Manager module before passing control to the BswM. The BswM hands execution control back to the ECU Manager module immediately before OS shutdown. Details

<span id="page-34-0"></span>**7.2.1 Standardized AUTOSAR Software Modules**

The OS is initialized and shut down by the ECU Manager.

are provided in the chapters [7.3](#page-34-2) STARTUP and [7.4](#page-46-1) SHUTDOWN .

SW-Components contain the AUTOSAR ECU's application code.

A SW-C interacts with the ECU Manager module using AUTOSAR ports.

See Chapter [7.1.1](#page-31-0) for an overview description of the STARTUP phase.

<span id="page-34-3"></span><sup>2</sup>To be precise, "initialization" could also mean de-initialization.

35 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

wakeup by the ECU Manager module.

<span id="page-34-1"></span>**7.2.2 Software Components**

<span id="page-34-2"></span>**7.3 STARTUP Phase**

initialization[2](#page-34-3)

ref

EcuM\_StartupTwo()

ref

StartPostOS Sequence

StartPreOS Sequence

«module» Os

Boot Menu

Jump()

[EcuM\\_StartupTwo](#page-117-3) as its first action.

<span id="page-35-0"></span>**7.3.1 Activities before EcuM\_Init**

<span id="page-35-1"></span>**7.3.2 Activities in StartPreOS Sequence**

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00416](#page-24-1)

variables has been performed.

<span id="page-35-2"></span>**[SWS\_EcuM\_02411]**

Set up stack()

Reset

Reset Vector() C Init Code «module»

StartupHook()

<span id="page-35-3"></span>**Figure 7.3: STARTUP Phase**

Figure [7.3](#page-35-3) shows the startup behavior of the ECU. When invoked through [EcuM\\_Init](#page-116-5), the ECU Manager module takes control of the ECU startup procedure. With the call to StartOS, the ECU Manager module temporarily relinquishes control. To regain control, the Integrator has to implement an OS task that is automatically started and calls

The ECU Manager module assumes that before [EcuM\\_Init](#page-116-5) (see [\[SWS\\_EcuM\\_02811\]](#page-116-3) ) is called a minimal initialization of the MCU has taken place, so that a stack is set up and code can be executed, also that C initialization of

dTable *StartPreOS Sequence* shows the activities in StartPreOS Sequence and the order in which they shall be executed in [EcuM\\_Init](#page-116-5) (see [\[SWS\\_EcuM\\_02811\]](#page-116-3) ).c

36 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ActivateTask()

EcuM\_Init()

StartOS()

BSW Task (OS task or cyclic call)

AUTOSAR CP R24-11

EcuM

On ECUs with programmable interrupt priorities, these priorities must be set before the

This callout may only initialize BSW modules that do not use post-build configuration parameters. The callout may not only contain driver initialization but also any kind of pre-OS, low level initialization code. See [7.3.5](#page-44-0)

This callout is expected to return a pointer to a fully initialized [EcuM\\_ConfigType](#page-110-5) structure containing the post-build configuration data for the ECU Manager module and all other

If check fails the [EcuM\\_ErrorHook](#page-142-5) is called. See [7.3.4](#page-41-0) Checking Configuration Consistency for details on the consistency check.

The callout may not only contain driver initialization but any kind of pre-OS, low level initialization code. See [7.3.5](#page-44-0) Driver Initialization

The reset reason is derived from a call to Mcu\_GetResetReason and the mapping defined via the EcuMWakeupSource configuration containers. See [8.4.1.1](#page-139-2) [EcuM\\_SetWakeupEvent](#page-139-6) and [8.3.5.4](#page-130-0) [EcuM\\_GetValidatedWakeupEvents](#page-130-4) (see

called on every startup. yes

**StartPreOS Sequence Initialization Activity Comment Opt.**

OS is started.

Driver Initialization

BSW modules.

[\[SWS\\_EcuM\\_02830\]](#page-130-3) )

[\[SWS\\_EcuM\\_02603\]](#page-39-0)

Init block I

Select default shutdown target See [\[SWS\\_EcuM\\_02181\]](#page-39-1) no

**Table 7.1: StartPreOS Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration.

dThe ECU Manager module shall remember the wakeup source resulting from the

Rationale for [\[SWS\\_EcuM\\_02623\]](#page-36-0): The wakeup sources must be validated by the [EcuM\\_MainFunction](#page-158-3) (see section [7.6.4](#page-65-0) Activities in the WakeupValidation Se-

37 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Callout [EcuM\\_LoopDetection](#page-146-5) If Loop Detection is enabled, this callout is

Start OS Start the AUTOSAR OS, see

See section [10.1](#page-201-1) Common Containers and configuration parameters for details.

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00375](#page-23-2)

reset reason translation (see table *StartPreOS Sequence* ).c

Init block 0

Callout [EcuM\\_AL\\_SetProgrammableIn-](#page-143-3)

Callout [EcuM\\_DeterminePbConfigura-](#page-144-5)

Check consistency of configuration data

Callout [EcuM\\_AL\\_DriverInitOne](#page-145-2)

Callout [EcuM\\_AL\\_DriverInitZero](#page-144-4)

[terrupts](#page-143-3)

[tion](#page-144-5)

Get reset reason

<span id="page-36-0"></span>**[SWS\_EcuM\_02623]**

quence).

AUTOSAR CP R24-11

yes

yes

no

no

yes

no

no

<span id="page-37-0"></span>**[SWS\_EcuM\_02684]**

table *StartPreOS Sequence* ).c

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00416](#page-24-1)

dWhen activated through the [EcuM\\_Init](#page-116-5) (see [\[SWS\\_EcuM\\_02811\]](#page-116-3) ) function, the ECU Manager module shall perform the actions in the StartPreOS Sequence (see

38 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» Mcu

Integration Code

Check consistency of configuration

EcuM\_AL\_DriverInitOne()

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

-  - 

StartOS(ECUM\_DEFAULT\_APP\_MODE)

<span id="page-38-0"></span>**Figure 7.4: StartPreOS Sequence**

39 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Mcu\_GetResetReason()

Mcu\_GetResetReason(Mcu\_ResetType)

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

EcuM\_LoopDetection()

source()

Map reset reason to wakeup


 -

-

«module» EcuM

EcuM\_ConfigType\*)

opt Configuration data inconsistent

data()

EcuM\_DeterminePbConfiguration(const

EcuM\_AL\_DriverInitZero()

AUTOSAR CP R24-11

«module» Os

The StartPreOS Sequence is intended to prepare the ECU to initialize the OS and should be kept as short as possible. Drivers should be initialised in the UP phase when possible and the callouts should also be kept short. Interrupts should not be used during this sequence. If interrupts have to be used, only category I interrupts are

Initialization of drivers and hardware abstraction modules is not strictly defined by the ECU Manager. Two callouts [EcuM\\_AL\\_DriverInitZero](#page-144-4) (see [\[SWS\\_EcuM\\_02905\]](#page-144-2) ) and [EcuM\\_AL\\_DriverInitOne](#page-145-2) (see [\[SWS\\_EcuM\\_02907\]](#page-145-1) ) are provided to define the init blocks 0 and I. These blocks contain the initialization activities associated with

MCU\_Init does not provide complete MCU initialization. Additionally, hardware dependent steps have to be executed and must be defined at system design time. These steps are supposed to be taken within the [EcuM\\_AL\\_DriverInitZero](#page-144-4) (see [EcuM\\_-](#page-144-4) [AL\\_DriverInitZero](#page-144-4), [\[SWS\\_EcuM\\_02905\]](#page-144-2) ) or [EcuM\\_AL\\_DriverInitOne](#page-145-2) callouts (see [EcuM\\_AL\\_DriverInitOne](#page-145-2), [\[SWS\\_EcuM\\_02907\]](#page-145-1) ). Details can be found

dThe ECU Manager module shall call [EcuM\\_GetValidatedWakeupEvents](#page-130-4) with the

dThe StartPreOS Sequence shall initialize all basic software modules that are needed

<span id="page-39-2"></span><sup>3</sup>Category II interrupts require a running OS while category I interrupts do not. AUTOSAR OS re-

40 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

configured default shutdown target ([EcuMDefaultShutdownTarget](#page-209-1)).c

.

allowed in the StartPreOS Sequence 1[3](#page-39-2)

in the Specification of MCU Driver [\[9\]](#page-17-11).

See section [7.7](#page-72-0) Shutdown Targets.

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

quires each interrupt vector to be exclusively put into one category.

the StartPreOS sequence.

<span id="page-39-1"></span>**[SWS\_EcuM\_02181]**

<span id="page-39-0"></span>**[SWS\_EcuM\_02603]**

to start the OS.c

<span id="page-40-0"></span>**7.3.3 Activities in the StartPostOS Sequence**

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

ules

**StartPostOS Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration.

dWhen activated through the [EcuM\\_StartupTwo](#page-117-3) (see [\[SWS\\_EcuM\\_02838\]](#page-117-1) ) function, the ECU Manager module shall perform the actions in StartPostOS Sequence (see

41 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

See section [10.1](#page-201-1) Common Containers and configuration parameters for details.

**Initialization Activity Comment Opt.** Start BSW Scheduler no Init BSW Mode Manager no Init BSW Scheduler Initialize the semaphores for critical sections used by BSW mod-

Start Scheduler Timing Start periodical events for BSW/SWCs no

<span id="page-40-2"></span>**[SWS\_EcuM\_02934]**

<span id="page-40-1"></span>**[SWS\_EcuM\_02932]**

table in [\[SWS\\_EcuM\\_02934\]](#page-40-2)).c

d

c

AUTOSAR CP R24-11

no

«module» SchM

BswM\_Init(const BswM\_ConfigType \*)

<span id="page-41-2"></span>**Figure 7.5: StartPostOS Sequence**

<span id="page-41-1"></span>**7.3.4.1 The Necessity for Checking Configuration Consistency in the ECU Man-**

In an AUTOSAR ECU several configuration parameters are set and put into the ECU at different times. Pre-compile parameters are set, inserted into the generated source code and compiled into object code. When the source code has been compiled, linktime parameters are set, compiled, and linked with the previously configured object code into an image that is put into the ECU. Finally, post-build parameters are set, compiled, linked, and put into the ECU at a different time. All these parameters must

42 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» EcuM

> SchM\_Start(): Std\_ReturnType

SchM\_StartTiming(const SchM\_ConfigType\*)

<span id="page-41-0"></span>**7.3.4 Checking Configuration Consistency**

**ager**

match to obtain a stable ECU.

SchM\_Init(const SchM\_ConfigType\*)

AUTOSAR CP R24-11

«module» BswM

**Figure 7.6: BSW Configuration Steps**

The configuration tool can check the consistency of configuration time parameters itself. The compiler may detect parameter errors at compilation time and the linker may find additional errors at link time. Unfortunately, finding configuration errors in post-

• the pre-compile and link-time parameter settings used when compiling the code

• the pre-compile and link-time parameter settings used when configuring and com-

Explanation for [\[SWS\\_EcuM\\_02796\]](#page-42-0): The ECU Manager module checks the consistency once before initializing the first BSW module to avoid multiple checks scattered

dThe ECU Manager module shall not only check the consistency of its own parameters but of all post-build configurable BSW modules before initializing the first BSW

The ECU Manager Configuration Tool must compute a hash value over all pre-compile and link-time configuration parameters of all BSW modules and store the value in the

43 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

build parameters is very difficult. This can only be achieved by checking that

are exactly the same as

This also implies that:

<span id="page-42-0"></span>**[SWS\_EcuM\_02796]**

module.c

piling the post-build parameters.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

This can only be done at run-time.

over the different BSW modules.

link-time ECUM\_CONFIGCONSISTENCY\_HASH (see [EcuMConfigConsistencyHash](#page-207-0)) configuration parameter. The hash value is necessary for two reasons. First, the precompile and link-time parameters are not accessible at run-time. Second, the check must be very efficient at run-time. Comparing hundreds of parameters would cause an

The ECU Manager module Configuration Tool must in turn put the computed ECUM\_ CONFIGCONSISTENCY\_HASH value into the field in the [EcuM\\_ConfigType](#page-110-5) structure

dThe ECU Manager module shall check in [EcuM\\_Init](#page-116-5) (see [\[SWS\\_EcuM\\_02811\]](#page-116-3) ) that the field in the structure is equal to the value of ECUM\_CONFIGCONSISTENCY\_

By computing hash values at configuration time and comparing them at run-time the EcuM code can be very efficient and is furthermore independent of a particular hash computation algorithm. This allows the use of complex hash computation algorithms,

Note that the same hash algorithm can be used to produce the value for the post-build configuration identifier in the [EcuM\\_ConfigType](#page-110-5) structure. Then the hash algorithm is applied to the post-build parameters instead of the pre-compile and link-time param-

dThe hash computation algorithm used to compute a hash value over all pre-compile and link-time configuration parameters of all BSW modules shall always produce the same hash value for the same set of configuration data regardless of the order of

Note: This chapter is not normative. It describes one possible way to compute hash

A simple CRC over the values of configuration parameters will not serve as a good hash algorithm. It only detects global changes, e.g. one parameter has changed from 1 to 2. But if another parameter changed from 2 to 1, the CRC might stay the same.

Additionally, not only the values of the configuration parameters but also their names must be taken into account in the hash algorithm. One possibility is to build a text

44 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

unacceptable delay in the ECU startup process.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

e.g. cryptographically strong hash functions.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

configuration parameters in the XML files.c

<span id="page-43-0"></span>**7.3.4.2 Example Hash Computation Algorithm**

<span id="page-43-1"></span>**[SWS\_EcuM\_02798]**

<span id="page-43-2"></span>**[SWS\_EcuM\_02799]**

HASH .c

eters.

values.

which contains the root of all post-build configuration parameters.

file that contains the names of the configuration parameters and containers, separate them from the values using a delimiter, e.g. a colon, and putting each parameter as a

If there are multiple containers of the same type, each container name can be ap-

To make the hash value independent of the order in which the parameters are written

Finally, a cryptographically strong hash function, e.g. MD5, can be run on the text file to produce the hash value. These hash functions produce completely different hash

A driver's location in the initialization process depends strongly on its implementation

Drivers can be initialized by the ECU Manager module in Init Block 0 or Init Block 1 of the STARTUP phase or re-initialized in the [EcuM\\_AL\\_DriverRestart](#page-155-3) callout of the WakeupRestart Sequence. Drivers can also be initialized or re-initialized by the BswM

This chapter applies to those AUTOSAR Basic Software drivers, other than SchM and BswM, whose initialization and re-initialization is handled by the ECU Manager module

dThe configuration of the ECU Manager module shall specify the order of initialization calls inside init block 0 and init block 1. (see [EcuMDriverInitListZero](#page-212-2) and

dThe ECU Manager module shall call each driver's init function with the parameters

dFor re-initialization during WakeupRestart, the integrator shall integrate a restart block into the integration code for [EcuM\\_AL\\_DriverRestart](#page-155-3) (see [\[SWS\\_EcuM\\_02923\]](#page-155-1) )

45 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

derived from the driver's [EcuMModuleService](#page-215-0) configuration container.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00416,](#page-24-1)

into the text file, the lines in the file must now be sorted lexicographically.

line into a text file.

pended with a number, e.g. "\_0", "\_1" and so on.

values for slightly changed input files.

<span id="page-44-0"></span>**7.3.5 Driver Initialization**

during the UP phase.

and not the BswM.

<span id="page-44-1"></span>**[SWS\_EcuM\_02559]**

<span id="page-44-2"></span>**[SWS\_EcuM\_02730]**

<span id="page-44-3"></span>**[SWS\_EcuM\_02947]**

[EcuMDriverInitListOne](#page-211-1) ).c

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

using the [EcuMDriverRestartList](#page-213-1).c

and the target hardware design.

<span id="page-45-1"></span>**[SWS\_EcuM\_02562]**

<span id="page-45-0"></span>**[SWS\_EcuM\_02561]**

Init Block 0[4](#page-45-3)

Init Block I[5](#page-45-4)

'wakeup detected' callback.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00004](#page-25-3)

See Section [7.5.5](#page-58-1) Activities in the WakeupRestart Sequence.

same order as in the combined list of init block 0 and init block 1.c

subset of the combined list of init block 0 and init block 1 drivers.

**Initialization Activity Comment**

Diagnostic Event Manager Pre-Initialization

<span id="page-45-2"></span>may be added or left out and other sequences may also be possible.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

Default Error Tracer

General Purpose Timer

Watchdog Manager

MCU Driver Port Driver

ADC Driver ICU Driver PWM Driver OCU Driver

Any drivers needed to access post-build configuration data

d[EcuMDriverRestartList](#page-213-1) may contain drivers that serve as wakeup sources. [EcuM\\_AL\\_DriverRestart](#page-155-3) shall re-arm the trigger mechanism of these drivers'

dThe ECU Manager module shall initialize the drivers in EcuMDriverRestartList in the

Hint for [\[SWS\\_EcuM\\_02561\]](#page-45-0): [EcuMDriverRestartList](#page-213-1) will typically only contain a

Table [7.2](#page-45-2) shows one possible (and recommended) sequence of activities for the Init Blocks 0 and I. Depending on hardware and software configuration, BSW modules

**Recommended Init Block**

errors.

SPI

**Table 7.2: Driver Initialization Details, Sample Configuration**

46 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-45-4"></span><span id="page-45-3"></span><sup>4</sup>Drivers in Init Block 0 are listed in the EcuMDriverInitListZero configuration container. <sup>5</sup>Drivers in Init Block I are listed in the EcuMDriverInitListOne configuration container.

Watchdog Driver Internal watchdogs only, external ones may need

This should always be the first module to be initialized, so that other modules can report development

These drivers shall not depend on the post-build

configuration or on OS features.

The remaining BSW modules are initialized by the BSW Mode Manager, using a configured function of the ECU Manager (EcuMDriverInitCalloutName ECUC\_EcuM\_00227) created from the configured list of init functions ( [EcuMDriverInitListBswM](#page-234-0) ).

dThe configuration of the ECU Manager module shall specify the order of initialization

Refer to Section [7.1.3](#page-32-0) SHUTDOWN Phase for an overview of the SHUTDOWN phase. [EcuM\\_GoDownHaltPoll](#page-116-6) with shutdown target RESET or OFF initiates the SHUT-

dWhen a wakeup event occurs during the shutdown phase, the ECU Manager module

«module» Integration Code

ShutdownOS()

<span id="page-46-4"></span>**Figure 7.7: SHUTDOWN Phase**

47 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_Shutdown()

«module» Os

ShutdownHook()

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00416](#page-24-1)

calls inside the BSW initialization (see [EcuMDriverInitListBswM](#page-234-0) ).c

*Upstream requirements:* [SRS\\_ModeMgm\\_00006,](#page-25-0) [SRS\\_ModeMgm\\_00004](#page-25-3)

shall complete the shutdown and restart immediately thereafter.c

OffPreOS Sequence

OffPostOS Sequence

«module» EcuM

<span id="page-46-0"></span>**7.3.6 BSW Initialization**

<span id="page-46-2"></span>**[SWS\_EcuM\_04142]**

DOWN Phase.

<span id="page-46-3"></span>**[SWS\_EcuM\_02756]**

BswM

ref

EcuM\_GoDownHaltPoll

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

EcuM\_SelectShutdownTarget(Std\_ReturnType,

(Std\_ReturnType, EcuM\_UserType)

ref

<span id="page-46-1"></span>**7.4 SHUTDOWN Phase**

<span id="page-47-0"></span>**7.4.1 Activities in the OffPreOS Sequence**

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

Check for wakeup events. All pending wakeup events or only wakeup events validated during shutdown are considered depending on the configuration of [EcuMIgnoreWakeupEvValOff-](#page-208-0)

Set RESET as shutdown target, if wakeup events are pending (default reset mode of [EcuMDe-](#page-210-0)

[faultResetModeRef](#page-210-0) will be used)

other wakeup events shall be ignored.c

that need validation shall be considered.c

[EcuMIgnoreWakeupEvValOffPreOS](#page-208-0)

**OffPreOS Sequence Shutdown Activity Comment Opt.** De-init BSW Mode Manager no De-init BSW Scheduler no

curred during shutdown

mediate startup

ShutdownOS Last operation in this OS task no

Note to column *Opt.* : Optional activities can be switched on or off by configuration. It shall be the system designers choice if a module is compiled in or not for an ECU design. See chapter [10.1](#page-201-1) Common Containers and configuration parameters for details.

dIn OffPreOS and configuration parameter [EcuMIgnoreWakeupEvValOffPreOS](#page-208-0) is set to true, only wakeup events which do not need validation shall be considered, all

dIn OffPreOS and configuration parameter [EcuMIgnoreWakeupEvValOffPreOS](#page-208-0) is set to false, wakeup events which do not need validation and pending wakeup events

Note: As the SchM is already de-initalized during the OffPreOS sequence, scheduled functions are not executed therefore validation of wakeups is no longer possible. The wakeup events that will be considered in the OffPreOS depend on the configuration of

48 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

Purpose is to detect wakeup events that oc-

This action shall only be carried out when pending wakeup events were detected to allow an im-

<span id="page-47-3"></span>**[SWS\_EcuM\_03021]**

[PreOS](#page-208-0).

<span id="page-47-1"></span>**[SWS\_EcuM\_04151]**

<span id="page-47-2"></span>**[SWS\_EcuM\_04152]**

d

c

AUTOSAR CP R24-11

no

no

<span id="page-48-0"></span>**[SWS\_EcuM\_02952]**

<span id="page-48-1"></span>**[SWS\_EcuM\_02953]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

return but switch off the ECU or issue a reset.c

The OS calls the shutdown hook at the end of its shutdown.

dAs its last activity, the ECU Manager module shall call the ShutdownOS function.c

dThe shutdown hook shall call [EcuM\\_Shutdown](#page-118-5) (see [\[SWS\\_EcuM\\_02812\]](#page-118-3) ) to terminate the shutdown process. [EcuM\\_Shutdown](#page-118-5)(see [\[SWS\\_EcuM\\_02812\]](#page-118-3) ) shall not

49 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» SchM

«module» BswM

Integration Code

BswM\_Deinit()

opt Pending wakeup events?

[EcuMIgnoreWakeupEvValOffPreOS is TRUE]

EcuM\_OnGoOffOne()

[EcuMIgnoreWakeupEvValOffPreOS is FALSE]

EcuM\_SelectShutdownTarget(Std\_ReturnType,

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

<span id="page-49-0"></span>ShutdownOS()

**Figure 7.8: OffPreOS Sequence**

50 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_GetValidatedWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

SchM\_Deinit()

alt

«module» EcuM

AUTOSAR CP R24-11

«module» Os

<span id="page-50-0"></span>**7.4.2 Activities in the OffPostOS Sequence**

Callout [EcuM\\_OnGoOffTwo](#page-147-2)

[EcuM\\_AL\\_SwitchOff](#page-148-2)

Callout [EcuM\\_AL\\_Reset](#page-149-5) or Callout

reset mode. See section [7.7](#page-72-0) Shutdown Targets for details.

sequence.

The OffPostOS sequence implements the final steps to reach the shutdown target after the OS has been shut down. [EcuM\\_Shutdown](#page-118-5) (see [\[SWS\\_EcuM\\_02812\]](#page-118-3) ) initiates the

The shutdown target can be either ECUM\_SHUTDOWN\_TARGET\_RESET or ECUM\_ SHUTDOWN\_TARGET\_OFF, whereby the specific reset modality is determined by the

**OffPostOS Sequence Shutdown Activity Comment Opt.**

**Table 7.3: OffPostOs Sequence**

Note to column *Opt.* : Optional activities can be switched on or off by configuration. It shall be the system designers choice if a module is compiled in or not for an ECU design. See chapter [10.1](#page-201-1) Common Containers and configuration parameters for details.

51 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

get (RESET or OFF)

Depends on the selected shutdown tar-

AUTOSAR CP R24-11

no

alt Shutdown Target

EcuM

«module» Integration Code

EcuM\_OnGoOffTwo()

EcuM\_AL\_SwitchOff()

<span id="page-51-2"></span>**Figure 7.9: OffPostOS Sequence**

dWhen the shutdown target is RESET, the ECU Manager module shall call the [EcuM\\_-](#page-149-5)

dWhen the shutdown target is OFF, the ECU Manager module shall call the [EcuM\\_-](#page-148-2)

52 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

See section [8.5.3.3](#page-148-0) [EcuM\\_AL\\_SwitchOff](#page-148-2) ([\[SWS\\_EcuM\\_02920\]](#page-148-1) ) for details.

See section [8.5.3.4](#page-149-0) [EcuM\\_AL\\_Reset](#page-149-5) ([\[SWS\\_EcuM\\_04065\]](#page-149-4) ) for details.

EcuM\_AL\_Reset(EcuM\_ResetType)

[Reset]

[Off]

<span id="page-51-0"></span>**[SWS\_EcuM\_04074]**

[AL\\_Reset](#page-149-5) callout.c

<span id="page-51-1"></span>**[SWS\_EcuM\_04075]**

[AL\\_SwitchOff](#page-148-2) callout.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

Refer to Section [7.1.4](#page-32-1) SLEEP Phase for an overview of the SLEEP phase. [EcuM\\_-](#page-116-6)

[EcuM\\_GoDownHaltPoll](#page-116-6) with shutdown target SLEEP initiate two control streams, depending on the sleep mode selected (EcuMSleepModeSuspend parameter), that differ structurally in the mechanisms used to realize sleep. They share the sequences

53 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[GoDownHaltPoll](#page-116-6) with shutdown target SLEEP initiate the SLEEP phase.

for preparing for and recovering from sleep, however.

<span id="page-52-0"></span>**7.5 SLEEP Phase**

«module» EcuM

GoSleep Sequence

Halt Sequence

Polling Sequence

WakeupRestart Sequence

ref

(Std\_ReturnType, EcuM\_UserType)

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

EcuM\_GoDownHaltPoll

EcuM\_SelectShutdownTarget(Std\_ReturnType,

[EcuM\_GoDownHaltPoll called]

ref

[EcuM\_GoDownHaltPoll called]

ref

ref

<span id="page-53-0"></span>**Figure 7.10: SLEEP Phase**

Another module, presumably the BswM, although it could be an SW-C as well, must ensure that an appropriate ECUM\_STATE\_SLEEP shutdown target has been selected

54 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

alt

before calling [EcuM\\_GoDownHaltPoll](#page-116-6).

«module» BswM

<span id="page-54-0"></span>**7.5.1 Activities in the GoSleep Sequence**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

<span id="page-54-1"></span>**[SWS\_EcuM\_02389]**

<span id="page-54-2"></span>**[SWS\_EcuM\_02951]**

«module» EcuM

<span id="page-54-3"></span>**[SWS\_EcuM\_03010]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

sleep mode.c

In the GoSleep sequence the ECU Manager module configures hardware for the up-

dTo set the wakeup sources up for the next sleep mode, the ECU Manager module shall execute the [EcuM\\_EnableWakeupSources](#page-149-6) callout (see [\[SWS\\_EcuM\\_02546\]](#page-150-1) ) for each wakeup source that is configured in [EcuMWakeupSourceMask](#page-218-0) for the target

dIn contrast to the SHUTDOWN phase, the ECU Manager module shall not shut down the OS when entering the SLEEP phase. The sleep mode, i.e. combination of the Ecu

Integration Code «module»

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

<span id="page-54-4"></span>**Figure 7.11: GoSleep Sequence**

dWhen operating on a multicore ECU ECUM shall reserve a dedicated resource (RES\_

55 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_ECUM) for each core, which is allocated during GoSleep.c

:BswM

coming sleep phase and sets the ECU up for the next wakeup event.

*Upstream requirements:* [SRS\\_ModeMgm\\_00002,](#page-24-2) [SRS\\_ModeMgm\\_00003](#page-25-1)

M SLEEP phase and the Mcu Mode, shall be transparent to the OS.c

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

AUTOSAR CP R24-11

«module» Os

<span id="page-55-0"></span>**7.5.2 Activities in the Halt Sequence**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

adequate checksum algorithm to perform the check.

dThe ECU Manager module shall execute the Halt Sequence in sleep modes that halt the microcontroller. In these sleep modes the ECU Manager module does not execute

dThe ECU Manager module shall invoke the [EcuM\\_GenerateRamHash](#page-150-3) (see [\[SWS\\_EcuM\\_02919\]](#page-150-2) ) callout before halting the microcontroller the [EcuM\\_Check-](#page-153-3)[RamHash](#page-153-3) (see [\[SWS\\_EcuM\\_02921\]](#page-153-1) ) callout after the processor returns from halt.

In case of applied multi core and existence of "slave" EcuM(s) this check should be executed on the "master" EcuM only. The "master" EcuM generates the hash out of all

Rationale for [\[SWS\\_EcuM\\_02863\]](#page-55-1) : Ram memory may become corrupted when an ECU is held in sleep mode for a long time. The RAM memory's integrity should therefore be checked to prevent unforeseen behavior. The system designer may choose an

56 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

data that lie within its reach. Private data of "slave" EcuMs are out of scope.c

<span id="page-55-2"></span>**[SWS\_EcuM\_02960]**

<span id="page-55-1"></span>**[SWS\_EcuM\_02863]**

any code.c

«Peripheral» Wakeup Source

Interrupt()

Return from interrupt()

- 

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

<span id="page-56-0"></span>**7.5.3 Activities in the Poll Sequence**

 -

**Figure 7.12: Halt Sequence**

dThe ECU Manager module shall invoke the [EcuM\\_GenerateRamHash](#page-150-3) (see [\[SWS\\_EcuM\\_02919\]](#page-150-2) ) where the system designer can place a RAM integrity check.c

57 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

The Poll Sequence in sleep modes can be used to check the wakeup sources.

<Module>\_CheckWakeup()

<span id="page-56-2"></span>

Integration Code «module»

«module» Wakeup Source

«module» Mcu

HALT

«module» Os

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

Activate PLL()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

«module» EcuM

EcuM\_GenerateRamHash()

DisableInterruptSource(StatusType, ISRType)

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

opt Wakeup handling [Wakeup detected]

<span id="page-56-1"></span>**[SWS\_EcuM\_02961]**

EcuM\_StartCheckWakeup()

AUTOSAR CP R24-11

:BswM

«module» Wakeup Source

" #
-

 

! -

<span id="page-57-0"></span>**[SWS\_EcuM\_03020]**

«module» EcuM

loop WHILE no pending/validated wakeup events

EcuM\_SleepActivity()

loop FOR all wakeup sources that need polling

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

opt Wakeup handling [Wakeup detected]

alt Validation Needed

[Yes]

[No]

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

DisableAllInterrupts()

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

set to true) until a pending/validated wakeup event is reported.c

Integration Code «module»

«module» Os

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

dIn the Poll sequence the EcuM shall call the callouts [EcuM\\_SleepActivity](#page-151-2) and [EcuM\\_CheckWakeupHook](#page-152-4)() in a blocking loop (if [EcuMWakeupSourcePolling](#page-222-0) is

> -- -

<Module>\_CheckWakeup()

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(sources. ECUM\_WKSTATUS\_VALIDATED)

<span id="page-57-1"></span>**Figure 7.13: Poll Sequence**

58 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Mcu

AUTOSAR CP R24-11

\$

«module» :BswM

<span id="page-58-0"></span>**7.5.4 Leaving Halt or Poll**

and the driver implementation.c

Restore MCU normal mode

[Sources](#page-154-3)

Get the pending wakeup sources

Callout [EcuM\\_DisableWakeup-](#page-154-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

<span id="page-58-1"></span>**7.5.5 Activities in the WakeupRestart Sequence**

dIf a wakeup event (e.g. toggling a wakeup line, communication on a CAN bus etc.) occurs while the ECU is in Halt or Poll, then the ECU Manager module shall regain

An ISR may be invoked to handle the wakeup event, but this depends on the hardware

dIf irregular events (a hardware reset or a power cycle) occur while the ECU is in Halt or Poll, the ECU Manager module shall restart the ECU in the STARTUP phase.c

**WakeupRestart**[6](#page-0-0) **Wakeup Activity Comment Opt.**

Callout [EcuM\\_AL\\_DriverRestart](#page-155-3) Initialize drivers that need restarting Unlock Scheduler From this point on, all other tasks may

on driver initialization refer to section [7.3.5](#page-44-0) Driver Initialization.

malMcuModeRef

run again.

**Table 7.4: Wakeup Restart activities**

The ECU Manager module invokes the [EcuM\\_AL\\_DriverRestart](#page-155-3) (see [\[SWS\\_EcuM\\_02923\]](#page-155-1) ) callout which is intended for re-initializing drivers. Among others, drivers with wakeup sources typically require re-initialization. For more details

During re-initialization, a driver must check if one of its assigned wakeup sources was the reason for the previous wakeup. If this test is true, the driver must invoke its 'wakeup detected' callback (see the Specification of CAN Transceiver Driver [\[10\]](#page-17-12) for example),

59 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Selected MCU mode is configured in the configuration parameter EcuMNor-

Disable currently pending wakeup source but leave the others armed so that later wakeups are possible.

control and exit the SLEEP phase by executing the WakeupRestart sequence.

See section [7.5.5](#page-58-1) Activities in the WakeupRestart Sequence.

<span id="page-58-3"></span>**[SWS\_EcuM\_02963]**

<span id="page-58-2"></span>**[SWS\_EcuM\_04001]**

which in turn must call the [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) func-

The driver implementation should only invoke the wakeup callback once. Thereafter it should not invoke the wakeup callback again until it has been re-armed by an explicit

dIf the ECU Manager module has a list of wakeup source candidates when the Wakeup Restart Sequence has finished, the ECU Manager module shall validate these wakeup

60 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

function call. The driver must thus be re-armed to fire the callback again.

See section [7.6.4](#page-65-0) Activities in the WakeupValidation Sequence.

tion.

dc

<span id="page-59-0"></span>**[SWS\_EcuM\_02539]**

<span id="page-59-1"></span>**[SWS\_EcuM\_04066]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

source candidates in [EcuM\\_MainFunction](#page-158-3).c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

«module» Os

Integration Code

DisableAllInterrupts()

EcuM\_AL\_DriverRestart()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

<span id="page-60-1"></span>**Figure 7.14: WakeupRestart Sequence**

61 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

«module» EcuM

<span id="page-60-0"></span>**[SWS\_EcuM\_04148]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

dIf WakeupEvent was reported EcuM shall exit sleep mode.c

AUTOSAR CP R24-11

«module» Mcu

<span id="page-61-3"></span>**[SWS\_EcuM\_04149]**

<span id="page-61-2"></span>**[SWS\_EcuM\_04150]**

<span id="page-61-0"></span>**7.6 UP Phase**

major functions:

• To update the Alarm Clock timer

*Upstream requirements:* [SRS\\_ModeMgm\\_00019](#page-26-0)

<span id="page-61-1"></span>**7.6.1 Alarm Clock Handling**

<span id="page-61-4"></span>**[SWS\_EcuM\_04002]**

expires.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00002](#page-24-2)

chronous communication towards the used hardware (e.g. SPI).

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00452](#page-24-3)

dIf all CheckWakeupTimers for all WakeupSources have been expired, EcuM shall transit to GoSleep state and begin sending EcuM to sleep (halt or polling) again.c

Note: When EcuM was resumed by an asynchronous WakeupSource the EcuM has to execute WakeRestart sequence to re-start the mainfunctions to establish asyn-

dEcuM shall report the run-time error ECUM\_E\_WAKEUP\_TIMEOUT if no wake up event was set after a signaled wake up and the corresponding CheckWakeupTimer

In the UP Phase, the [EcuM\\_MainFunction](#page-158-3) is executed regularly and it has three

necessary (see [7.6.4](#page-65-0) Activities in the WakeupValidation Sequence)

See section [7.8.2](#page-76-0) EcuM Clock Time in the UP Phase for implementation details.

dWhen the Alarm Clock service is present (see [EcuMAlarmClockPresent](#page-225-0) ) the

62 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

• Arbitrate RUN and POST\_RUN requests and releases.

[EcuM\\_MainFunction](#page-158-3) shall update the Alarm Clock Timerc

• To check if wakeup sources have woken up and to initiate wakeup validation, if

<span id="page-62-0"></span>**7.6.2 Wakeup Source State Handling**

<span id="page-62-1"></span>**[SWS\_EcuM\_04091]**

d

c

Wakeup source are not only handled during wakeup but continuously, in parallel to all other EcuM activities. This functionality runs in the [EcuM\\_MainFunction](#page-158-3) fully

NONE No wakeup event was detected or has

PENDING A wakeup event was detected but not yet

VALIDATED A wakeup event was detected and suc-

EXPIRED A wakeup event was detected but valida-

Figure [7.15](#page-63-1) illustrates the relationship between the wakeup source states and the conditions functions that evoke state changes. The two super-states Disabled and Valida-

63 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

been cleared.

cesfully validated.

validated.

tion failed.

decoupled from the rest of ECU management via mode requests.

**State Description**

tion are only shown here for clarification and better understandability.

The wakeup sources can be in the following states:

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

ECUM\_WKSTATUS\_EXPIRED entry / BswM\_EcuM\_CurrentWakeup(sources, EXPIRED)

EcuM\_SetWakeupEvent(sources)

[With Validation]

<span id="page-63-1"></span>entry / EcuM\_StopWakeupSources()

Timer Expired

ECUM\_WKSTATUS\_NONE

:

**Figure 7.15: Wakeup Source States**

dWhen an ECU Manager action causes the state of a wakeup source to change, the ECU Manager module shall issue a mode request to the BswM to change the wakeup

For the communication of these wakeup source states the type [EcuM\\_WakeupSta-](#page-113-4)

When the ECU Manager module is in the UP phase, wakeup events do not usually trigger state changes. They trigger the end of the Halt and Poll Sub-Phases, however. The ECU Manager module then executes the WakeupRestart Sequence automatically

It is up to the integrator to configure rules in the BswM so that the ECU reacts correctly to the wakeup events, as the reaction depends fully on the current ECU (not ECU

64 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_ClearWakeupEvent(sources)

entry / EcuM\_StartWakeupSources() do / exec. wakeup validation seq.

EcuM\_ValidateWakeupEvent()

*Upstream requirements:* [SRS\\_ModeMgm\\_00004,](#page-25-3) [SRS\\_BSW\\_00375](#page-23-2)

source's mode to the new the wakeup source state.c

[tusType](#page-113-4) (see SWS\_ECUM\_04041) is used.

and returns thereafter to the UP phase.

ECUM\_WKSTATUS\_VALIDATED entry / BswM\_EcuM\_CurrentWakeup(sources, VALIDATED)

EcuM\_SetWakeupEvent(sources)

[No Validation]

entry / ComM\_EcuM\_WakeUpIndication()

<span id="page-63-0"></span>**[SWS\_EcuM\_04003]**

Management) state.

ECUM\_WKSTATUS\_PENDING entry / BswM\_EcuM\_CurrentWakeup(sources, PENDING)

entry / BswM\_EcuM\_CurrentWakeup(sources, NONE)

Power On / Initial

If the wakeup source is valid, the BswM returns the ECU to its RUN state. If all wakeup events have gone back to NONE or EXPIRED, the BswM prepares the BSW for SLEEP

Summarizing: every pending event is validated independently (if configured) and the EcuM publishes the result as a mode request to the BswM, which in turn can trigger

The EcuM manager module offers the following interfaces to ascertain the state of

and manipulates the state of the wakeup sources through the following interfaces

The ECU Manager module can manage up to 32 wakeup sources. The state of the wakeup sources is typically represented at the EcuM interfaces named above by means of an [EcuM\\_WakeupSourceType](#page-112-3) bitmask where the individual wakeup sources correspond to a fixed bit position. There are 5 predefined bit positions and the rest can be assigned by configuration. See section [8.2.3](#page-112-0) [EcuM\\_WakeupSource-](#page-112-3)

On the one hand, the ECU Manager module manages the modes of each wakeup source. On the other hand, the ECU Manager module presupposes that there are "internal variables" (i.e. [EcuM\\_WakeupSourceType](#page-112-3) instances) that track which wakeup sources are in a particular state (especially NONE (i.e. cleared), PENDING, VALI-DATED and EXPIRED). The ECU Manager module uses these "internal variables" in

65 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

the respective interface definitions to define the semantics of the interface.

or OFF again and invokes [EcuM\\_GoDownHaltPoll](#page-116-6).

<span id="page-64-0"></span>**7.6.3 Internal Representation of Wakeup States**

• [EcuM\\_GetPendingWakeupEvents](#page-128-5)

• [EcuM\\_GetExpiredWakeupEvents](#page-131-4)

• [EcuM\\_ClearWakeupEvent](#page-129-5)

• [EcuM\\_ValidateWakeupEvent](#page-140-5)

• [EcuM\\_DisableWakeupSources](#page-154-3)

• [EcuM\\_EnableWakeupSources](#page-149-6)

• [EcuM\\_StartWakeupSources](#page-156-3)

• [EcuM\\_StopWakeupSources](#page-157-4)

• [EcuM\\_SetWakeupEvent](#page-139-6)

• [EcuM\\_CheckWakeup](#page-128-6)

[Type](#page-112-3) for details.

• [EcuM\\_GetValidatedWakeupEvents](#page-130-4)

state changes in the EcuM.

those wakeup sources:

. When the WakeupRestart Sequence has

Whether these "internal variables" are indeed implemented is therefore of secondary

Since wakeup events can be generated unintentionally (e.g. EVM spike on CAN line),

The validation mechanism is the same for all wakeup sources. When a wakeup event occurs, the ECU is woken up from its SLEEP state and execution resumes within the

finished, the ECU Manager module will have a list of pending wakeup events to be validated (see [\[SWS\\_EcuM\\_02539\]](#page-59-0) ). The ECU Manager module then releases the BSW Scheduler and all BSW MainFunctions; most notably in this case, the EcuM Main

Implementation hint: Since SchM will be running at the end of the StartPostOS and WakeupRestart sequences, there is the possibility that the [EcuM\\_MainFunction](#page-158-3) will initiate validation for a source whose stack has not yet been initialized. The integrator should configure appropriate modes which indicate that the stack is not available and

<span id="page-65-1"></span><sup>7</sup>Actually, the first code to be executed may be an ISR, e.g. a wakeup ISR. However, this is specific

66 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

importance. They are simply used to explain the semantics of the interfaces.

it is necessary to validate wakeups before the ECU resumes full operation.

<span id="page-65-0"></span>**7.6.4 Activities in the WakeupValidation Sequence**

disable the [EcuM\\_MainFunction](#page-158-3) accordingly (see [\[2\]](#page-17-4) ).

MCU\_SetMode service of the MCU driver [7](#page-65-1)

Function can resume processing.

to hardware and/or driver implementation.

BswM

«module» ComM

«module» Wakeup Source

NetworkHandleType)

Integration Code «module»

CanSM\_StartWakeupSource(Std\_ReturnType,

CanSM\_StopWakeupSource(Std\_ReturnType,

<span id="page-66-0"></span>NetworkHandleType)

**Figure 7.16: The WakeupValidation Sequence**

67 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

opt No wakeup event was validated

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

opt Wakeup validated

«module» EcuM

loop WHILE no wakeup event has been validated AND timeout not expired

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

Start validation timeout()

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

<Module>\_CheckValidation()

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_VALIDATED)

BswM\_EcuM\_CurrentWakeup(Source, ECUM\_WKSTATUS\_EXPIRED)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

AUTOSAR CP R24-11

«module» CanSM

<span id="page-67-1"></span>**[SWS\_EcuM\_02566]**

<span id="page-67-0"></span>**[SWS\_EcuM\_02565]**

[dationTimeout](#page-221-0) ).c

events are reported.

<span id="page-67-2"></span>**[SWS\_EcuM\_04081]**

<span id="page-67-3"></span>**[SWS\_EcuM\_04082]**

able.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

also imply a call to [EcuM\\_ValidateWakeupEvent](#page-140-5) .c

dThe ECU Manager module shall only invoke wakeup validation on those wakeup sources where it is required by configuration. If the validation protocol is not configured (see [EcuMValidationTimeout](#page-221-0) ), then a call to [EcuM\\_SetWakeupEvent](#page-139-6) shall

dThe ECU Manager module shall start a validation timeout for each pending wakeup event that should be validated. The timeout shall be event-specific (see [EcuMVali-](#page-221-0)

Implementation hint for [\[SWS\\_EcuM\\_02565\]](#page-67-0): It is sufficient for an implementation to provide only one timer, which is prolonged to the largest timeout when new wakeup

dWhen the validation timeout expires for a pending wakeup event, the [EcuM\\_Main-](#page-158-3)[Function](#page-158-3) sets (OR-operation) set the bit in the internal expired wakeup events vari-

dWhen the validation timeout expires for a pending wakeup event, the [EcuM\\_-](#page-158-3) [MainFunction](#page-158-3) shall invoke BswM\_EcuM\_CurrentWakeup with an [EcuM\\_Wakeup-](#page-112-3)[SourceType](#page-112-3) bitmask parameter with the bit corresponding to the wakeup event set

The BswM will be configured to monitor the wakeup validation through mode switch requests coming from the EcuM as the wakeup sources are validated or the timers expire. If the last validation timeout (see [\[SWS\\_EcuM\\_02565\]](#page-67-0) ) expires without validation then the BswM shall consider wakeup validation to have failed. If at least one of the

Pending events are validated with a call of [EcuM\\_ValidateWakeupEvent](#page-140-5) (see [\[SWS\\_EcuM\\_02829\]](#page-140-3) ). This call must be placed in the driver or the consuming stack on top of the driver (e.g. the handler). The best place to put this depends on hardware

68 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

and state value parameter set to ECUM\_WKSTATUS\_EXPIRED.c

pending events is validated then the entire validation shall have passed.

and software design. See also section [7.6.4.4](#page-70-0) Requirements for Drivers with Wakeup

If a wakeup occurs on a communication channel, the corresponding bus transceiver driver must notify the ECU Manager module by invoking [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) function. Requirements for this notification are described in

dThe ECU Manager module shall execute the Wakeup Validation Protocol upon the [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) function call according to *Inter-*

The ECU Manager module shall treat all wakeup sources in the same way. The proce-

When a wakeup event occurs, the corresponding driver shall notify the ECU Manager

• After exiting the Halt or Poll sequences. In this scenario, the ECU Manager module invokes [EcuM\\_AL\\_DriverRestart](#page-155-3) (see [\[SWS\\_EcuM\\_02923\]](#page-155-1) ) to reinitialize of the relevant drivers, which in turn get a chance to scan their hardware

• If the wakeup source is actually in sleep mode, the driver must scan autonomously for wakeup events; either by polling or by waiting for an interrupt.

dIf a wakeup event requires validation then the ECU Manager module shall invoke the

69 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*action of Wakeup Sources and the ECU Manager* later in this chapter.c

See also [7.6.4.2](#page-68-1) Interaction of Wakeup Sources and the ECU Manager.

module of the wakeup. The most likely modalities for this notification are:

<span id="page-68-1"></span>**7.6.4.2 Interaction of Wakeup Sources and the ECU Manager**

<span id="page-68-0"></span>**7.6.4.1 Wakeup of Communication Channels**

section [5.2](#page-19-4) Peripherals with Wakeup Capability.

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

e.g. for pending wakeup interrupts.

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

Sources .

<span id="page-68-2"></span>**[SWS\_EcuM\_02479]**

dure shall be as follows:

<span id="page-68-3"></span>**[SWS\_EcuM\_02975]**

validation protocolc

<span id="page-69-5"></span>**[SWS\_EcuM\_02976]**

<span id="page-69-1"></span>**[SWS\_EcuM\_02496]**

<span id="page-69-6"></span>**[SWS\_EcuM\_04004]**

<span id="page-69-2"></span>**[SWS\_EcuM\_02709]**

<span id="page-69-3"></span>**[SWS\_EcuM\_02710]**

[\[SWS\\_EcuM\\_02829\]](#page-140-3) ).c

<span id="page-69-4"></span>**[SWS\_EcuM\_02712]**

timeout.c

[\[SWS\\_EcuM\\_02830\]](#page-130-3) ) function.c

<span id="page-69-0"></span>**7.6.4.3 Wakeup Validation Timeout**

timer or one timer per wakeup source.c

The following requirements apply:

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

dIf a wakeup event does not require validation, the ECU Manager module shall issue a mode switch request to set the event's mode to ECUM\_WKSTATUS\_VALIDATED.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00005,](#page-25-2) [SRS\\_BSW\\_00375](#page-23-2)

dIf the wakeup event is validated (either immediately or by the wakeup validation protocol), the ECU Manager module shall make the information that it is a source of the current ECU wakeup through the [EcuM\\_GetValidatedWakeupEvents](#page-130-4) (see

dThe ECU Manager Module shall either provide a single wakeup validation timeout

dThe ECU Manager module shall start the wakeup validation timeout timer when

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall stop the wakeup validation timeout timer (see

dIf [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) is called subsequently for the same wakeup source, the ECU Manager module shall not restart the wakeup validation

70 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) is called.c

If only one timer is used, the following approach is proposed:

If [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) is called for a wakeup source that did not yet fire during the same wakeup cycle then the ECU Manager module

The driver must invoke [EcuM\\_SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) once when the wakeup event is detected and supply a [EcuM\\_WakeupSource-](#page-112-3)[Type](#page-112-3) parameter identifying the source of the wakeup (see [\[SWS\\_EcuM\\_02165\]](#page-113-1), [\[SWS\\_EcuM\\_02166\]](#page-113-3) ) as specified in the configuration (see [EcuMWakeupSourceId](#page-221-1)

dThe ECU Manager module shall detect wakeups that occurr prior to driver initializa-

The driver must provide an API to configure the wakeup source for the SLEEP state, to enable or disable the wakeup source, and to put the related peripherals to sleep. This

d[EcuMWakeupSource](#page-219-1) partition assignment shall be identified from module configura-

Note: Wakeup validation call and wakeup callouts (start/enable/disable) of a wakeup source should be executed on that core, which wakeup source is assigned to. (Or in other way around, in execution context of a certain core only those wakeup sources

If the wakeup source requires validation, this may be done by any but only by one appropriate module of the basic software. This may be a driver, an interface, a handler,

Validation is done by calling the [EcuM\\_ValidateWakeupEvent](#page-140-5) (see

71 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Wakeup timeouts are defined by configuration (see [EcuMValidationTimeout](#page-221-0)).

should prolong the validation timeout of that wakeup source.

<span id="page-70-0"></span>**7.6.4.4 Requirements for Drivers with Wakeup Sources**

requirement only applies if hardware provides these capabilities.

The driver should enable the callback invocation in its initialization function.

).

<span id="page-70-2"></span>**[SWS\_EcuM\_02572]**

<span id="page-70-3"></span>**[SWS\_EcuM\_04147]**

tion, which refers it.c

or a manager.

[\[SWS\\_EcuM\\_02829\]](#page-140-3) ) function.

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

<span id="page-70-1"></span>**7.6.5 Requirements for Wakeup Validation**

shall be handled, which assigned to partition of that core)

tion, both from Halt/Poll or from OFF.c

<span id="page-71-2"></span>**[SWS\_EcuM\_02601]**

starts or wakes up.

<span id="page-71-3"></span>**[SWS\_EcuM\_02625]**

instead.c

sources:

c

tance.

following topics:

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

<span id="page-71-0"></span>**7.6.6 Wakeup Sources and Reset Reason**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

• ECUM\_WKSOURCE\_INTERNAL\_RESET

• ECUM\_WKSOURCE\_INTERNAL\_WDG

• ECUM\_WKSOURCE\_EXTERNAL\_WDG.

<span id="page-71-1"></span>**7.6.7 Wakeup Sources with Integrated Power Control**

• ECUM\_WKSOURCE\_POWER

• ECUM\_WKSOURCE\_RESET

dIf the EcuM cannot determine the reset reason returned by the Mcu driver, then the EcuM set a wakeup event for default wakeup source ECUM\_WKSOURCE\_RESET

The ECU Manager module API only provides one type ([EcuM\\_WakeupSourceType](#page-112-3) , see [8.2.3](#page-112-0) [EcuM\\_WakeupSourceType](#page-112-3) ), which can describe all reasons why the ECU

dThe ECU Manager module shall never invoke validation for the following wakeup

SLEEP can be realized by a system chip which controls the MCU's power supply. Typical examples are CAN transceivers with integrated power supplies which switch

The consequence is that SLEEP looks like OFF to the ECU Manager module on this type of hardware. This distinction is rather philosophical and not of practical impor-

The practical impact is that a passive wakeup on CAN looks like a power on reset to the ECU. Hence, the ECU will continue with the STARTUP sequence after a wakeup event. Wakeup validation is required nonetheless and the system designer must consider the

72 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

power off at application request and switch power on upon CAN activity.

• The CAN transceiver is initialized during one of the driver initialization blocks (under BswM control by default). This is configured or generated code, i.e. code

• The CAN transceiver driver API provides functions to find out if it was the CAN transceiver which started the ECU due to a passive wakeup. It is the system designer's responsibility to prevent a shutdown of the ECU before the potential wake-up sources has been checked ed by calling [EcuM\\_StartCheckWakeup](#page-152-5) (see [\[SWS\\_EcuM\\_04096\]](#page-152-2)) and to check the CAN transceiver for wakeup reasons and pass this information on to the ECU Manager module by using the [EcuM\\_-](#page-139-6) [SetWakeupEvent](#page-139-6) (see [\[SWS\\_EcuM\\_02826\]](#page-139-3) ) and [EcuM\\_ClearWakeupEvent](#page-129-5)

These principles can be applied to all wakeup sources with integrated power control.

"Shutdown Targets" is a descriptive term for all states ECU where no code is executed. They are called shutdown targets because they are the destination states where the state machine will drive to when the UP phase is left. The following states are shutdown

Note that the time at which a shutdown target is or can be determined is not necessarily the start of the shutdown. Since the BswM now controls most ECU resources, it will determine the time at which the shutdown target should be set and will set it, either directly or indirectly. The BswM must therefore ensure that, for example, the shutdown target must be changed from its default to ECUM\_STATE\_SLEEP before

In previous versions of the ECU Manager module, sleep targets were treated specially, as the sleep modes realized in the ECU depended on the capabilities of the ECU. These sleep modes depend on hardware and differ typically in clock settings or other low power features provided by the hardware. These different features are accessible through the MCU driver as so-called MCU modes (see [\[9\]](#page-17-11) ). There are also various modalities for performing a reset which are controlled, or triggered, by different mod-

<span id="page-72-1"></span><sup>8</sup>The OFF state requires the capability of the ECU to switch off itself. This is not granted for all

73 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

which is under control of the system designer.

(see [\[SWS\\_EcuM\\_02828\]](#page-129-3) ) functions.

The CAN transceiver only serves as an example.

<span id="page-72-0"></span>**7.7 Shutdown Targets**

calling [EcuM\\_GoDownHaltPoll](#page-116-6).

• Mcu\_PerformReset

• WdgM\_PerformReset

targets:

ules:

hardware designs.

• Off[8](#page-72-1)

• Sleep

• Reset

• Toggle I/O Pin via DIO / SPI

interface definitions.

<span id="page-73-2"></span>**[SWS\_EcuM\_02188]**

<span id="page-73-3"></span>**[SWS\_EcuM\_02957]**

<span id="page-73-4"></span>**[SWS\_EcuM\_02958]**

<span id="page-73-5"></span>**[SWS\_EcuM\_04092]**

<span id="page-73-6"></span>**[SWS\_EcuM\_04005]**

• Mcu\_PerformReset

<span id="page-73-1"></span>**7.7.2 Reset**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

The set will minimally contain targets for

<span id="page-73-0"></span>**7.7.1 Sleep**

The ECU Manager module offers a facility to manage these reset modalities by to tracking the time and cause of previous resets. The various reset modalities will be

Refer to section [8.3.4](#page-123-0) Shutdown Management for the shutdown management facility's

dNo wakeup event shall be missed in the SLEEP phase. The Halt or Poll Sequences

dThe ECU Manager module may define a configurable set of sleep modes (see [EcuM-](#page-216-1)

dThe ECU Manager module shall allow mapping the MCU sleep modes to ECU sleep

dThe ECU Manager module shall define a configurable set of reset modes (see [EcuM-](#page-236-1)[ResetMode](#page-236-1) and [EcuM\\_ResetType](#page-114-4) ), where each mode itself is a shutdown target.

74 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

shall not be entered if a wakeup event has occurred in the GoSleep sequence.c

treated as reset modes, using the same mode facitlities as sleep.

*Upstream requirements:* [SRS\\_ModeMgm\\_00002,](#page-24-2) [SRS\\_ModeMgm\\_00004](#page-25-3)

[SleepMode](#page-216-1) ) where each mode itself is a shutdown target.c

modes and hence allow them to be addressed as shutdown targets.c

dThe ShutdownTarget Sleep shall put the all cores into sleep.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00023,](#page-27-0) [SRS\\_ModeMgm\\_00012](#page-26-1)

• WdgM\_PerformReset

<span id="page-74-1"></span>**[SWS\_EcuM\_04006]**

<span id="page-74-2"></span>**[SWS\_EcuM\_04007]**

contain targets for

• WdgM detected a failure

• DCM requests shutdownI

• Record a shutdown cause

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

• Get a set of recent shutdown causes

See also section [8.3.4](#page-123-0) Shutdown Management.

and the time of the reset.c

<span id="page-74-3"></span>**[SWS\_EcuM\_04008]**

<span id="page-74-0"></span>**7.8 Alarm Clock**

c

M180\_Conf).c

c

• Toggle I/O Pin via DIO / SPI

*Upstream requirements:* [SRS\\_ModeMgm\\_00023,](#page-27-0) [SRS\\_ModeMgm\\_00012](#page-26-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00023,](#page-27-0) [SRS\\_ModeMgm\\_00012](#page-26-1)

• ECU state machine entered a shutdown state

dThe ECU Manager module shall allow defining aliases for reset targets (See Ecu

dThe ECU Manager module shall define a configurable set of reset causes (see [EcuMShutdownCause](#page-237-1) and [EcuM\\_ShutdownCauseType](#page-175-3) ). The set shall minimally

dThe ECU Manager Module shall offer facilities to BSW modules and SW-Cs to

The ECU Manager module provides an optional persistent clock service which remains "active" even during sleep. It thus guarantees that an ECU will be woken up at a certain time in the future (assuming that the hardware does not fail) and provides clock

Generally, this service will be realized with timers in the ECU that can induce wakeups. In some cases, external devices can also use a regular interrupt line to periodically

75 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

services for long-term activities (i.e. measured in hours to days, even years).

wake the ECU up, however. Whatever the mechanism used, the service uses one

The ECU Manager module maintains a master alarm clock whose value determines the time at which the ECU will be woken up. Moreover the ECU manager manages an

Note that the alarm wakeup mechanisms are only relevant to the SLEEP phase. SW-Cs and BSW modules can set and retrieve alarm values during the UP phase (and only during the UP phase), which will be respected during the SLEEP phase, however.

Compared to other timing/wakeup mechanisms that could be implemented using general ECU Manager module facilities, the Alarm Clock service will not initiate the WakeupRestart Sequence until the timer expires. When the ECU Module detects that its timer has caused a wakeup event, it increments its timer and returns immediately to

dWhen the Alarm Clock service is present (see [EcuMAlarmClockPresent](#page-225-0) ) the Ecu M Manager module shall maintain an EcuM clock whose time shall be the time in

dHardware permitting, the EcuM clock time shall not be reset by an ECU reset.c

dThere shall be one and only one wakeup source assigned to the EcuM Clock (see

SW-Cs and BSW modules can each maintain an alarm clock (user alarm clock). Each user alarm clock (see [EcuMAlarmClock](#page-231-0) ) is associated with an [EcuMAlarm-](#page-232-1)

76 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[ClockUser](#page-232-1) which identifies the respective SW-C or BSW module.

internal clock, the EcuM clock, which is used to compare with the master alarm.

sleep unless the clock time has exceeded the alarm time.

dThe EcuM clock shall track time in the UP and SLEEP phases.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00013](#page-26-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00013](#page-26-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00013](#page-26-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00017](#page-26-3)

wakeup source privately.

<span id="page-75-1"></span>**[SWS\_EcuM\_04069]**

<span id="page-75-2"></span>**[SWS\_EcuM\_04086]**

<span id="page-75-3"></span>**[SWS\_EcuM\_04087]**

<span id="page-75-4"></span>**[SWS\_EcuM\_04088]**

[EcuMAlarmWakeupSource](#page-227-0) ).c

<span id="page-75-0"></span>**7.8.1 Alarm Clocks and Users**

seconds since battery connect.c

<span id="page-76-4"></span>**[SWS\_EcuM\_04070]**

<span id="page-76-5"></span>**[SWS\_EcuM\_04071]**

<span id="page-76-6"></span>**[SWS\_EcuM\_04072]**

<span id="page-76-3"></span>**[SWS\_EcuM\_04073]**

alarms that take days to expire.

<span id="page-76-0"></span>**7.8.2 EcuM Clock Time**

<span id="page-76-2"></span>**[SWS\_EcuM\_04089]**

time accordinglyc

[lowedUsers](#page-238-0) ).c

value.

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00017](#page-26-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00014](#page-26-5)

<span id="page-76-1"></span>**7.8.2.1 EcuM Clock Time in the UP Phase**

*Upstream requirements:* [SRS\\_ModeMgm\\_00013,](#page-26-2) [SRS\\_BSW\\_00343](#page-23-3)

of the earliest user alarm clock value.c

dEach EcuM User shall have at most one user alarm clock.c

dAn EcuM User shall not be able to set the value of another user's alarm clock.c

dThe ECU Manager module shall set always the master alarm clock value to the value

This means as well that when an EcuM User issues an abort on its alarm clock and that user alarm clock determines the current master alarm clock value, the ECU Manager module shall set the master alarm clock value to the next earliest user alarm clock

dOnly authorized EcuM Users can set the EcuM clock time (see [EcuMSetClockAl-](#page-238-0)

Rationale for [\[SWS\\_EcuM\\_04073\]](#page-76-3): Generally EcuM Users shall not be able to set the EcuM clock time. The EcuM clock time can be set to an arbitrary time to allow testing

dIf the underlying hardware mechanism is tick based, the ECUM shall "correct" the

The [EcuM\\_MainFunction](#page-158-3) increments the EcuM clock during the UP Phase. It uses standard OS mechanisms (alarms / counters) to derive its time. Note the difference

77 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

in granularity between the counters and EcuM time, which is measured in seconds

There are two alternatives to increment the EcuM clock during sleep depending on

Within the Halt Sequence (see [7.5.2](#page-55-0) Activities in the Halt Sequence) the GPT Driver must be put in to a GPT\_MODE\_SLEEP to only configure those timer channels required for the time base. It also requires the GPT to enable the timer based wakeup channel using the Gpt\_EnableWakeup API. Preferably the Gpt\_StartTimer API will be set to 1 sec but if this value is not reachable the EcuM will need to be woken up more often to accumulate several timer wakeups until 1 sec has been accumulated to incre-

Within the Poll Sequence (see [7.5.3](#page-56-0) Activities in the Poll Sequence) the EcuM clock can be periodically updated during the [EcuM\\_SleepActivity](#page-151-2) function using the [EcuM\\_-](#page-136-4) [SetClock](#page-136-4) function, assuming a notion of time is still available. The clock must only be

In both situations after the clock has been incremented during Sleep the ECU Manager module must evaluate if the master alarm has expired. If so the BswM will initiate a full

dWhen leaving the Sleep state the ECU Manager Module will abort any active user alarm clock and the master alarm clock. This means that both clock induced and

dUser alarms and the master alarm shall be cancelled during the StartPreOS Se-

A partition can be seen as an independent section that is mapped on one core. So every core (both in single and in multi core architectures) contains at least one but also

78 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

quence, in the WakeupRestart Sequence and the OffPreOS Sequence.c

The distribution of BSW modules onto different partitions was introduced.

which sleep mode was selected (EcuMSleepModeSuspend parameter)

([\[SWS\\_EcuM\\_04069\]](#page-75-1) ).

ment the clock value.

<span id="page-77-2"></span>**[SWS\_EcuM\_04009]**

<span id="page-77-3"></span>**[SWS\_EcuM\_04010]**

<span id="page-77-1"></span>**7.9 MultiCore**

<span id="page-77-0"></span>**7.8.2.2 EcuM Clock Time in the Sleep Phase**

incremented when 1 sec of time has been accumulated.

wakeups due to other events will result in clearing all alarms.c

startup or set the ECU in Sleep again.

*Upstream requirements:* [SRS\\_ModeMgm\\_00018](#page-26-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_00018](#page-26-6)

can contain arbitrary numbers of partitions. But no partition can span over more than

The BSW modules can be distributed over different partitions and therefore over different cores. Some BSW modules as the BswM have to be included into every partition. Other modules like the OS or the EcuM have be included into one partition per core.

<span id="page-78-0"></span>**Figure 7.17: Partitions inside an ECU**

In a multi core architecture the EcuM has to be distributed in a way, that one instance

There is one designated master core in which the boot loader starts the master Ecu M via [EcuM\\_Init](#page-116-5). The master EcuM starts some drivers, determines the Post Build

Each EcuM now starts the core local OS and all core local BswMs (in every partition

If the same image of EcuM is executed on every core of the ECU, the ECU Manager's behavior has to differ on the different cores. This can be accomplished by the ECU Manager by testing first whether it is on a master or a slave core and act appropriately.

The ECU Manager module supports the same phases on a MultiCore ECU as are

If safety mechanisms are used, The ECU State Manager has to run with full trust level.

This section uses previous ECU Manager terms for various ECU states, notably Run/ PostRun. With flexible ECU management, the system integrator determines the ECU's states' names and semantics. Methods to ensure a de-initialization phase must be

79 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

available on conventional ECUs (i.e. STARTUP, UP, SHUTDOWN and SLEEP).

upheld, however. The names used here are therefore not normative.

configuration and starts all remaining cores with all their satellite EcuMs.

one core.

per core exists.

resides exactly one BswM).

An example is shown in Figure [7.17.](#page-78-0)

There is one explicit master core. Which core the master core is, is determined by the boot loader. The EcuM of the master core gets started as first BSW module and

When these are started, it initializes together with each satellite EcuM the core local

On every slave core, one satellite EcuM has to run. If a core contains more than one

This section discusses the general mechanisms with which BSW can communicate over cores. It presupposed general knowledge of the SchM, which is described and

The Operating System provides a basic mechanism for synchronizing the starts of the operating systems on the master and slave cores. The Scheduler Manager provides basic mechanisms for communication of BSW modules across partition boundaries. One BSW Mode Manager per core is responsible for starting and stopping the RTE.

Refer to the Guide to Mode Management [23] for a more complete description of the solution approaches and for a discussion of the considerations in choosing between

Before calling ShutdownAllCores, the "master" ECU Manager Module must start the shutdown of all "slave" ECU Manager Modules and has to wait until all modules have de-initialized the BSW modules for which they are responsible and successfully

Therefore the master ECU Manager Module sets a shutdown flag which can be read by all slave modules. The EcuM activates afterwards tasks for every configured slave core. The slave modules read the flag inside the main routine and shutdown if requested.

80 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-79-0"></span>**7.9.1 Master Core**

OS and BswM.

<span id="page-79-1"></span>**7.9.2 Slave Core**

specified in the RTE.

<span id="page-79-3"></span>**7.9.3.1 BSW Level**

them.

shutdown.

performs initialization actions.

Then is starts all other cores with all other EcuMs.

partition, only on EcuM per core has to exist.

<span id="page-79-2"></span>**7.9.3 Master Core - Slave Core Signalling**

<span id="page-79-4"></span>**7.9.3.2 Example for Shutdown Synchronization**

The task name is "EcuM\_SlaveCore<X>\_Task", where X is a number. The task need to be configured by the integrator. The number of tasks which need to be activated can be calculated by counting the instances of EcuMPartitionRef minus one, because one

Example: Three instances of EcuMPartitionRef are configured. Then during call of [EcuM\\_GoDownHaltPoll](#page-116-6)() "EcuM\_SlaveCore1\_Task" and "EcuM\_SlaveCore2\_Task" would be started. The slave modules read the flag inside the main routine and shut-

The Operating System extends the OSEK SetEvent function across cores. A task on one core can wait for an event set on another core. Figure 18 illustrates how this applies to the problem of synchronizing the cores before calling ShutdownAllCores (whereby the de-initialization details have been omitted). The Set/WaitEvent functions accept a bitmask which can be used to indicate shutdown-readiness on the individual slave cores. Each SetEvent call from a "slave" ECU Manager module will stop the "master" ECU Manager module's wait. The "master" ECU Manager module must therefore track the state of the individual slave cores and set the wait until all cores

The WaitEvent() function can be replaced by a GetEvent() loop if the caller already has

81 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuMFlexPartionRef is used for the master.

down if requested.

have registered their readiness.

taken a resource or spinlock.

«module» Slave n: SchM

Master Core Slave Core n

-

- 

-

 

 

 

 

SetEvent(TaskId, Mask)

 

EcuM\_MainFunction()

«module» Master: Os

«module» Slave n: EcuM

alt loop until all cores done

 

WaitEvent(Mask)

GetEvent(Mask)

- 

-

 

 

 

«module» Master: EcuM

«module» :BswM

EcuM\_GoDownHaltPoll (Std\_ReturnType, EcuM\_UserType)

[resource or spinlock already taken]

 

<span id="page-81-0"></span>ShutdownAllCores(StatusType)

The behavior of this function on slave cores is implementation specific.

**Figure 7.18: Master / Slave Core Shutdown Synchronization (this is an example)**

Note: Figure [7.18](#page-81-0) is an example of the logical control flow on the master core. The API [EcuM\\_GoDownHaltPoll](#page-116-6) needs to be offered on every core managed by the EcuM.

Integration note: If synchronization between master and slave cores is achieved by means SetEvent/WaitEvent, then [EcuM\\_GoDownHaltPoll](#page-116-6) will be called by the BswM

82 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR CP R24-11

«module» Os

in the context of its main function task (deferred processing of mode arbitration). This

From the hardware perspective, it is possible that wakeup interrupts could occur on all cores. Then the whole ECU gets woken up and the EcuM running on that processes

dEach instance of the ECU Manager module shall process the wakeup events of its

As in the single-core case, the BswM (as configured by the integrator) has the responsibility for controlling ECU resources, establishing that the local core can be powered down or halted as well as de-initializing the appropriate applications and BSW before

The ECU Manager module functions nearly identically on all cores. That is, as for the single-core case, the ECU Manager module performs the steps specified for Startup; most importantly starting the OS, initializing the SchM and starting the core local

The master EcuM activates all slave cores after calling InitBlock 1 and doing the reset / wakeup housekeeping. After being activated, the slave cores execute their startup

dIf [EcuMEcucCoreDefinitionRef](#page-215-1) is missing then the initialization call shall only be

Note: If you need to initialize a module on multiple cores you have to add the module for each core to the specific initialization list. Please be aware that in such cases the

83 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

additionally requires that the main function task is an extended task.

dThe [EcuM\\_MainFunction](#page-158-3) shall run in all EcuM instances.c

<span id="page-82-0"></span>**7.9.4 UP Phase**

the wakeup event.

<span id="page-82-2"></span>**[SWS\_EcuM\_04011]**

<span id="page-82-3"></span>**[SWS\_EcuM\_04012]**

<span id="page-82-1"></span>**7.9.5 STARTUP Phase**

<span id="page-82-4"></span>**[SWS\_EcuM\_04146]**

performed on the master core.c

core.c

BswMs.

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-24-4)

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-24-4)

handing control over to the EcuM of its core.

routines, which call [EcuM\\_Init](#page-116-5) on their core.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

init() function might be called in parallel from different cores and init() functions are

After each EcuM has called StartOs on its core, the OS synchronizes the cores before executing the core-individual startup hooks and synchronizes the cores again before

StartPostOS is executed on each core and the SchM is initialized on each core. All

dThe ECU Manager module shall call BswM\_Init for all core local BswMs on the

84 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

dThe ECU Manager module shall start the SchM and the OS on every core.c

normally defined to be non-reentrant.

executing the first tasks on each core.

<span id="page-83-3"></span>**[SWS\_EcuM\_04093]**

<span id="page-83-1"></span>**[SWS\_EcuM\_04014]**

<span id="page-83-2"></span>**[SWS\_EcuM\_04015]**

dc

master and all slave cores.c

<span id="page-83-0"></span>**7.9.5.1 Master Core STARTUP**

core local BswMs are initialized by each EcuM.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

One BswM on every partition has to start the RTE for that core.

«module» Mcu

Integration Code

- 

GetCoreID(CoreIdType)

- 

EcuM\_SelectShutdownTarget(Std\_ReturnType,

Mcu\_GetResetReason()

Mcu\_GetResetReason(Mcu\_ResetType)

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

Check consistency of configuration

EcuM\_AL\_DriverInitOne()

Map reset reason to wakeup

EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

StartCore(CoreIdType,

StatusType\*\*)

StartOS(ECUM\_DEFAULT\_APP\_MODE)

**Figure 7.19: Master Core StartPreOS Sequence** 85 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 -

-

«module» EcuM

EcuM\_ConfigType\*)

opt Configuration data inconsistent

EcuM\_DeterminePbConfiguration(const

data()

EcuM\_AL\_DriverInitZero()

loop FOR all configured cores

EcuM\_LoopDetection()

source()

AUTOSAR CP R24-11

«module» Os

«module» BswM

<span id="page-85-2"></span>**[SWS\_EcuM\_04016]**

«module» EcuM

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

loop over every BswM running in this core

<span id="page-85-0"></span>**7.9.5.2 Slave Core STARTUP**

<span id="page-85-1"></span>**[SWS\_EcuM\_04145]**

SchM\_Start(): Std\_ReturnType

SchM\_StartTiming(const SchM\_ConfigType\*)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00416](#page-24-1)

SchM\_Init(const SchM\_ConfigType\*)

«module» SchM

GetCoreID(CoreIdType)

**Figure 7.20: Master Core StartPostOS Sequence**

dThe EcuM [EcuM\\_AL\\_DriverInitZero](#page-144-4) and [EcuM\\_AL\\_DriverInitOne](#page-145-2) functions shall be called by the [EcuM\\_Init](#page-116-5) function on each core. The implementation of these

86 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

BswM\_Init(const BswM\_ConfigType \*)

AUTOSAR CP R24-11

«module» Os

«module» Os

 

- 

 

 

callout functions shall ensure that only those MCAL modules are initialized that run on

Integration Code

the currently active core.c

opt Configuration data inconsistent

<span id="page-86-1"></span>**[SWS\_EcuM\_04018]**

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

GetCoreID(CoreIdType)

EcuM\_AL\_DriverInitZero()

EcuM\_DeterminePbConfiguration(EcuM\_ConfigType\*)

EcuM\_AL\_DriverInitOne(const EcuM\_ConfigType\*)

EcuM\_ErrorHook(ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT)

**Figure 7.21: Slave Core StartPreOS Sequence**

87 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

StartOS(ECUM\_DEFAULT\_APP\_MODE)

<span id="page-86-0"></span>**[SWS\_EcuM\_04017]**

«module» EcuM

dc

«module» BswM

«module» SchM

GetCoreID(CoreIdType)

**Figure 7.22: Slave Core StartPostOS Sequence**

Individual core shutdown (i.e. while the rest of the ECU continues to run) is currently

When the ECU shall be shut down, the master ECU Manager module calls ShutdownAllCores rather than somehow calling ShutdownOS on the individual cores. The

Since the master core could issue the ShutdownAllCores before all slave cores are finished processing, the cores must be synchronized before entering SHUTDOWN.

The BswM (which is distributed over all partitions) ascertains that the ECU should be shut down and synchronizes with each BwsM in the ECU. All BswMs induce deinitialization of all the partition's BSWs, SWCs and CDDs and send appropriate signals

88 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ShutdownAllCores stops the OS on all cores and stops all cores as well.

BswM\_Init(const BswM\_ConfigType \*)

«module» EcuM

loop over every BswM running in this core

<span id="page-87-0"></span>**7.9.6 SHUTDOWN Phase**

SchM\_Start(): Std\_ReturnType

SchM\_StartTiming()

not supported. All cores are shut down simultaneously.

to the other BswMs to indicate their readiness to shut down.

SchM\_Init(const SchM\_ConfigType\*)

AUTOSAR CP R24-11

«module» Os

For a shutdown of the ECU, the BswM (which lies in the same partition of the master EcuM) ultimately calls GoOff on the master core which distributes that request to all slave cores. The "master" EcuM de-initializes the BswM, and the SchM. The EcuMs on the slave cores de-initialize their SchM and BswM, check if no wakeup events occurred during shutdown (see [\[SWS\\_EcuM\\_04151\]](#page-47-1) and [\[SWS\\_EcuM\\_04152\]](#page-47-2)) and then send a signal to indicate that the core is ready for ShutdownOS (again, see section section

The master EcuM waits for the signal from each slave core EcuM and then initiates shutdown as usual on the master core (the master EcuM calls ShutdownAllCores,

89 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

7.9.3 Master Core - Slave Core Signalling for details).

and the ECU is put to bed with the global shutdown hook)

Os

«module» SchM

«module» BswM

GetCoreID(CoreIdType)

Integration Code «module»

<span id="page-89-0"></span>**7.9.6.1 Master Core SHUTDOWN**

«module» EcuM

loop over every BswM running in this core

EcuM\_OnGoOffOne()

BswM\_Deinit()

[EcuMIgnoreWakeupEvValOffPreOS is TRUE]

[EcuMIgnoreWakeupEvValOffPreOS is FALSE]

opt Pending wakeup events?

loop FOR all configured cores

-

alt

 

-

 

ShutdownAllCores(StatusType)

**Figure 7.23: Master Core OffPreOS Sequence**

90 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

WaitEvent(Mask)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_GetValidatedWakeupEvents(EcuM\_WakeupSourceType)

EcuM\_SelectShutdownTarget(Std\_ReturnType, EcuM\_ShutdownTargetType, EcuM\_ShutdownModeType)

SchM\_Deinit()

<span id="page-90-0"></span>**[SWS\_EcuM\_04020]**

EcuM

alt Shutdown Target

[Reset]

[Off]

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00006,](#page-25-0) [SRS\\_ModeMgm\\_00007](#page-25-4)

«module» Integration Code

GetCoreID(CoreIdType)

EcuM\_OnGoOffTwo()

EcuM\_AL\_SwitchOff()

**Figure 7.24: Master Core OffPostOS Sequence**

91 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_AL\_Reset(EcuM\_ResetType)

AUTOSAR CP R24-11

«module» Os

«module» :SchM

<span id="page-91-0"></span>**7.9.6.2 Slave Core SHUTDOWN**

Integration Code «module»

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

*Upstream requirements:* [SRS\\_ModeMgm\\_00006,](#page-25-0) [SRS\\_ModeMgm\\_00007](#page-25-4)

EcuM\_GetValidatedWakeupEvents(EcuM\_WakeupSourceType)

SchM\_Deinit()

BswM\_Deinit()

SetEvent(TaskId, Mask)

**Figure 7.25: Slave Core OffPreOS Sequence**

92 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

BswM

GetCoreID(CoreIdType)

«module» EcuM

loop over every BswM running in this core

EcuM\_OnGoOffOne()

[EcuMIgnoreWakeupEvValOffPreOS is TRUE]

[EcuMIgnoreWakeupEvValOffPreOS is FALSE]

<span id="page-91-1"></span>**[SWS\_EcuM\_04022]**

alt

dc

AUTOSAR CP R24-11

«module» Os

Integration Code «module»

GetCoreID(CoreIdType)

**Figure 7.26: Slave Core OffPostOS Sequence**

When the shutdown target Sleep is requested, all cores are put to sleep simultaneously. The MCU must issue a halt for each core. As task timing and priority are local to a core in the OS, neither the scheduler nor the RTE must be synchronized after a halt. Because the master core could issue the MCU halt before all slave cores are finished

The BswMs ascertain that sleep should be initiated and distribute an appropriate ECU mode to each core. The BSWs, SWCs and CDDs on the slave cores must be informed by their partition local BswM, de-initialize appropriately and send appropriate mode

If the ECU is put to sleep, the "halt"s must be synchronized so that all slave cores are halted before the master core computes the checksum. The ECU Manager module on the master core uses the same "signal" mechanism as for synchronizing cores on Go

Similarly, the ECU Manager module on the master core must validate the checksum

93 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

processing, the cores must be synchronized before entering GoHalt.

requests to the BswM to indicate their readiness.

before releasing the slave cores from the "halt" state

EcuM\_OnGoOffTwo()

«module» EcuM

<span id="page-92-0"></span>**7.9.7 SLEEP Phase**

Off.

AUTOSAR CP R24-11

Os

<span id="page-93-0"></span>**7.9.7.1 Master Core SLEEP**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

Integration Code «module»

GetCoreID(CoreIdType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 7.27: Master Core GoSleep Sequence**

94 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

:BswM

<span id="page-93-1"></span>**[SWS\_EcuM\_04023]**

«module» EcuM

<span id="page-93-2"></span>**[SWS\_EcuM\_04024]**

dc

dc

AUTOSAR CP R24-11

«module» Os

«Peripheral» Wakeup Source

Integration Code «module»

«module» Wakeup Source

«module» Mcu

HALT

-

 

 

 

Return from interrupt()

Interrupt()

 

«module» Os

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

Activate PLL()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup()

Mcu\_SetMode(Mcu\_ModeType)

Wait for all SlaveCores to be ready to

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

Mcu\_SetMode()

DisableAllInterrupts()

EcuM\_GenerateRamHash()

sleep()

«module» EcuM

opt RAM check failed

EcuM\_ErrorHook(uint16)

EcuM\_CheckRamHash(uint8)

EcuM\_GenerateRamHash()

alt AlarmClock Service Present

[EcuM\_AlarmClock only pending event AND Alarm not expired]

DisableAllInterrupts()

EnableAllInterrupts()

Signal all SlaveCores to continue()

Mcu\_SetMode(Mcu\_ModeType)

 

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

BswM\_EcuM\_CurrentWakeup(Sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.28: Master Core Halt Sequence** 95 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

alt Validation Needed

[Yes]

[No]

AUTOSAR CP R24-11

:BswM

«module» Wakeup Source

 

" #
-

! -

<span id="page-95-0"></span>**[SWS\_EcuM\_04025]**

loop WHILE no pending/validated events

opt Wakeup detected

alt [Yes]

[No]

loop FOR all wakeup sources that need polling

Signal SlaveCores to continue()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

BswMEcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.29: Master Core Poll Sequence**

96 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SleepActivity()

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

«module» EcuM

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

Integration Code «module»

«module» Os

Mcu

-- -

<Module>\_CheckWakeup()

AUTOSAR CP R24-11

«module» :BswM

\$

«module» Os

<span id="page-96-0"></span>**[SWS\_EcuM\_04026]**

«module» EcuM

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

Integration Code

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

**Figure 7.30: Master Core WakeupRestart Sequence**

97 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_AL\_DriverRestart()

AUTOSAR CP R24-11

«module» Mcu

«module» :BswM

<span id="page-97-0"></span>**7.9.7.2 Slave Core SLEEP**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_NONE)

GetCoreID(CoreIdType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

**Figure 7.31: Slave Core GoSleep Sequence**

98 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-97-1"></span>**[SWS\_EcuM\_04027]**

«module» EcuM

<span id="page-97-2"></span>**[SWS\_EcuM\_04028]**

dc

*Upstream requirements:* [SRS\\_ModeMgm\\_00002](#page-24-2)

dc

AUTOSAR CP R24-11

«module» Os

«Peripheral» Wakeup Source

Integration Code «module»

«module» Os

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Wait for MasterCore to continue()

Mcu\_SetMode()

Signal MasterCore that Slave is ready to sleep()

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

«module» Mcu

HALT

BswM\_EcuM\_CurrentWakeup(Sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.32: Slave Core Halt Sequence**

99 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

BswM\_EcuM\_CurrentState(ECUM\_WKSTATUS\_PENDING)

«module» EcuM

alt Validation Needed

[Yes]

[No]

<span id="page-98-0"></span>**[SWS\_EcuM\_04029]**

dc

Wakeup Source

Interrupt()

Return from interrupt()

AUTOSAR CP R24-11

«module» :BswM

«module» Wakeup Source

 

-

#

!

«module» Mcu

> -- -

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_VALIDATED)

**Figure 7.33: Slave Core Poll Sequence**

100 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

BswM\_EcuM\_CurrentWakeup(sources, ECUM\_WKSTATUS\_PENDING)

<Module>\_CheckWakeup()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

"
-

«module» EcuM

loop WHILE no pending/validated events

opt Wakeup detected

<span id="page-99-0"></span>**[SWS\_EcuM\_04030]**

alt [Yes]

[No]

dc

loop FOR all wakeup sources that need polling

EcuM\_SleepActivity()

Integration Code «module»

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_GetPendingWakeupEvents(EcuM\_WakeupSourceType)

Wait for signal from MasterCore to continue()

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

Os

AUTOSAR CP R24-11

«module» BswM

«module» Os

Integration Code

DisableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

<span id="page-100-0"></span>**7.9.8 Runnables and Entry points**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-23-4)

InternalBehavior EcuStateManager {

RunnableEntity SelectShutdownTarget symbol "EcuM\_SelectShutdownTarget"

// Runnable entities of the EcuStateManager

<span id="page-100-1"></span>**7.9.8.1 Internal behavior**

<span id="page-100-2"></span>**[SWS\_EcuM\_03018]**

Mcu\_SetMode(Mcu\_ModeType)

**Figure 7.34: Slave Core WakeupRestart Sequence**

dThe definition of the internal behavior of the the ECU Manager module shall be as follows. This detailed description is only needed for the configuration of the local RTE.

101 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EnableAllInterrupts()

«module» EcuM

AUTOSAR CP R24-11

«module» Mcu

canbeInvokedConcurrently = TRUE RunnableEntity GetShutdownTarget symbol "EcuM\_GetShutdownTarget" canbeInvokedConcurrently = TRUE RunnableEntity GetLastShutdownTarget symbol "EcuM\_GetLastShutdownTarget" canbeInvokedConcurrently = TRUE RunnableEntity SelectShutdownCause symbol "EcuM\_SelectShutdownCause" canbeInvokedConcurrently = TRUE RunnableEntity GetShutdownCause symbol "EcuM\_GetShutdownCause" canbeInvokedConcurrently = TRUE RunnableEntity SelectBootTarget symbol "EcuM\_SelectBootTarget" canbeInvokedConcurrently = TRUE

RunnableEntity GetBootTarget symbol "EcuM\_GetBootTarget" canbeInvokedConcurrently = TRUE RunnableEntity SetRelWakeupAlarm symbol "EcuM\_SetRelWakeupAlarm" canbeInvokedConcurrently = TRUE RunnableEntity SetAbsWakeupAlarm symbol "EcuM\_SetAbsWakeupAlarm" canbeInvokedConcurrently = TRUE RunnableEntity AbortWakeupAlarm symbol "EcuM\_AbortWakeupAlarm" canbeInvokedConcurrently = TRUE

RunnableEntity GetCurrentTime symbol "EcuM\_GetCurrentTime" canbeInvokedConcurrently = TRUE

RunnableEntity GetWakeupTime symbol "EcuM\_GetWakeupTime" canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

// Port present for each user. There are NU users

PortArgument {port=SR000, value.type=EcuM\_UserType,

102 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

RunnableEntity SetClock symbol "EcuM\_SetClock"

RunnableEntity RequestRUN symbol "EcuM\_RequestRUN"

RunnableEntity ReleaseRUN symbol "EcuM\_ReleaseRUN"

RunnableEntity RequestPOSTRUN symbol "EcuM\_RequestPOST\_RUN" canbeInvokedConcurrently = TRUE

RunnableEntity ReleasePOSTRUN symbol "EcuM\_ReleasePOST\_RUN" canbeInvokedConcurrently = TRUE

SR000.RequestRUN -> RequestRUN SR000.ReleaseRUN -> ReleaseRUN

SR000.RequestPOSTRUN -> RequestPOSTRUN SR000.ReleasePOSTRUN -> RequestPOSTRUN

value.value=EcuMUser[0].User }

PortArgument {port=SRnnn, value.type=EcuM\_UserType,

shutDownTarget.GetShutdownTarget -> GetShutdownTarget

shutDownTarget.GetShutdownCause -> GetShutdownCause bootTarget.SelectBootTarget -> SelectBootTarget

alarmClock.SetRelWakeupAlarm-> SetRelWakeupAlarm alarmClock.SetAbsWakeupAlarm -> SetAbsWakeupAlarm alarmClock.AbortWakeupAlarm -> AbortWakeupAlarm alarmClock.GetCurrentTime -> GetCurrentTime alarmClock.GetWakeupTime -> GetWakeupTime

bootTarget.GetBootTarget -> GetBootTarget

alarmClock.SetClock -> SetClock

<span id="page-102-0"></span>**7.10 EcuM Mode Handling**

modes RUN and POST\_RUN optionally.

ArchitecturalComponentsofECUModeHandling

value.value=EcuMUser[nnn].User }

shutDownTarget.SelectShutdownTarget -> SelectShutdownTarget

shutDownTarget.GetLastShutdownTarget -> GetLastShutdownTarget shutDownTarget.SelectShutdownCause -> SelectShutdownCause

The ECU State Manager provides interfaces for SW-Cs to request and release the

EcuMFlex arbitrates the requests and releases made by SW-Cs and propagates the result to BswM. The cooperation between EcuM and BswM is necessary as only the BswM can decide when a transition to a different mode can be made. Due to the fact that the EcuM does not have an own state machine, the EcuM relies on the state transitions made by BswM. Therefore the EcuM does not request a state. Furthermore it notifies the BswM about the current arbitration of all requests. And the BswM is

notified when the RTE has executed all Runnables belonging to a certain mode.

103 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

SRnnn.RequestRUN -> RequestRUN SRnnn.ReleaseRUN -> ReleaseRUN

SRnnn.RequestPOSTRUN -> RequestPOSTRUN SRnnn.ReleasePOSTRUN -> RequestPOSTRUN

(...)

};

c

<span id="page-103-3"></span>**Figure 7.35: Architectural Components of ECU Mode Handling**

dECU Mode Handling shall be applied when [EcuMModeHandling](#page-225-1) is configured to

dWhen the BswM sets a state of the EcuM by [EcuM\\_SetState](#page-118-6), the EcuM shall indi-

dWhen the last RUN request has been released, ECU State Manager module shall indicate this to BswM using the API BswM\_EcuM\_RequestedState(ECUM\_STATE\_RUN,

If a SW-C needs post run activity during POST\_RUN (e.g. shutdown preparation), then it must request POST\_RUN before releasing the RUN request. Otherwise it is not

104 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009](#page-26-8)

guaranteed that this SW-C will get a chance to run its POST\_RUN code.

Figure [7.35](#page-103-3) illustrates the architectural components of ECU Mode Handling.

<span id="page-103-2"></span>**[SWS\_EcuM\_04115]**

<span id="page-103-1"></span>**[SWS\_EcuM\_04116]**

<span id="page-103-0"></span>**[SWS\_EcuM\_04117]**

true.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00024](#page-27-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00021](#page-27-2)

cate the corresponding mode to the RTE.c

ECUM\_RUNSTATUS\_RELEASED).c

<span id="page-104-0"></span>**[SWS\_EcuM\_04118]**

<span id="page-104-2"></span>**[SWS\_EcuM\_04144]**

<span id="page-104-1"></span>**[SWS\_EcuM\_04119]**

can be entered.

portant data or switch off peripherals.

back for the mode switch notification.

RUN

POST\_RUN

SHUTDOWN

SLEEP

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009](#page-26-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009](#page-26-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_00011](#page-26-9)

**State Description**

STATE\_POST\_RUN, ECUM\_RUNSTATUS\_RELEASED).c

STATE\_RUN, ECUM\_RUNSTATUS\_REQUESTED).c

dWhen the ECU State Manager is not in the state which is requested by a SWC, it shall inform BswM about requested states using the BswM\_EcuM\_RequestedState API.c

POST\_RUN state provides a post run phase for SW-C's and allows them to save im-

dWhen the first RUN or POST\_RUN request has been received, ECU State Manager module shall indicate this to BswM using BswM\_EcuM\_RequestedState(ECUM\_

dWhen the last POST\_RUN request has been released, ECU State Manager module shall indicate this to BswM using the API BswM\_EcuM\_RequestedState(ECUM\_

Hint: To prevent, that the mode machine instance of ECU Mode lags behind and the states EcuM and the RTE get out of phase, the EcuM can use acknowledgement feed-

Note that EcuM only requests Modes from and to RUN and POST\_RUN, the SLEEP Mode has to be set by BswM, as the EcuM has no information about when this Mode

STARTUP Initial value. Set by Rte when

Rte\_Start() has been called.

switches to this Mode.

available.

DOWN.

105 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

As soon as all necesseray BSW modules are inistialized, BswM

EcuM requests POST\_RUN, when no RUN requests are

EcuM requests SLEEP Mode when no RUN and POST\_RUN requests are available and Shutdown Target is set to SLEEP.

EcuM requests SHUTDOWN Mode when no RUN and POST\_ RUN requests are available and Shutdown Target is set to SHUT-

**State Description**

<span id="page-105-3"></span>**[SWS\_EcuM\_04143]**

<span id="page-105-0"></span>**7.11 Advanced Topics**

Reset

<span id="page-105-1"></span>**7.11.1 Relation to Bootloader**

*Upstream requirements:* [SRS\\_ModeMgm\\_00021](#page-27-2)

[BootTarget](#page-137-4) and [EcuM\\_GetBootTarget](#page-138-3) .

image depending on the selected boot target.

<span id="page-105-2"></span>**7.11.2 Relation to Complex Drivers**

wakeup events specified in this document.

Boot Menu

given its feedback via the acknowledgement port.c

**Table 7.5: EcuM Modes**

dEcuM shall notify BswM about the current State by calling the interface BswM\_EcuM\_ CurrentState(EcuM\_StateType State). A new state shall be set by EcuM when RTE has

The Bootloader is not part of AUTOSAR. Still, the application needs an interface to activate the bootloader. For this purpose, two functions are provided: [EcuM\\_Select-](#page-137-4)

Boot Target

**Figure 7.36: Selection of Boot Targets**

Bootloader, system supplier bootloader and application are separate program images, which in many cases even can be flashed separately. The only way to get from one image to another is through reset. The boot menu will branch into the one or other

If a complex driver handles a wakeup source, it must follow the protocol for handling

106 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR CP R24-11

Bootloader

SS Bootloader

Application

<span id="page-106-0"></span>**7.11.3 Handling Errors during Startup and Shutdown**

dThe ECU Manager module shall ignore all types of errors that occur during initializa-

Initialization is a configuration issue (see [EcuMDriverInitListZero](#page-212-2) , [EcuM-](#page-211-1)[DriverInitListOne](#page-211-1) and [EcuMDriverRestartList](#page-213-1) ) and therefore cannot be

BSW modules are responsible themselves for reporting errors occurring during their initialization directly to the DEM module or the DET module, as specified in their SWSs. The ECU Manager module does not report the errors. The BSW module is also responsible for taking any special measures to react to errors occurring during their ini-

dIn the unrecoverable error situations defined in the first column in [\[SWS\\_EcuM\\_04037\]](#page-106-2), the ECU Manager module shall call the [EcuM\\_ErrorHook](#page-142-5)

**Error Hook Errors Type of Error Related Error Code Error Value**

Clarification to [\[SWS\\_EcuM\\_04033\]](#page-106-4): EcuM shall assume that the [EcuM\\_ErrorHook](#page-142-5)

107 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ECUM\_E\_RAM\_CHECK\_FAILED Assigned by Im-

ECUM\_E\_CONFIGURATION\_DATA\_INCONSISTENT Assigned by Im-

ECUM\_E\_OS\_CALL\_FAILED Assigned by Im-

plementation

plementation

plementation

callout with the parameter value set to the corresponding related error code.c

<span id="page-106-3"></span>**[SWS\_EcuM\_02980]**

standardized.

tialization.

<span id="page-106-1"></span>**7.12 ErrorHook**

<span id="page-106-4"></span>**[SWS\_EcuM\_04033]**

<span id="page-106-2"></span>**[SWS\_EcuM\_04037]**

The RAM check during wakeup

Postbuild configuration data is

Error code which is used to report issues from Os calls

will not return (integrator's code).

d

c

failed

inconsistent

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-24-5)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-24-6)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-24-5)

tion, e.g. values returned by init functionsc

Clarification to [\[SWS\\_EcuM\\_04033\]](#page-106-4): In case a Dem error is needed, it is integrator's responsibility to define a strategy to handle it (e.g.: As EcuM does not directly call Dem,

dIf an OS function call returns an error code (other than E\_OK), the EcuM shall call

Section "Error Handling" of the document [\[1\]](#page-17-3) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five

Based on this foundation, the following section specifies particular errors arranged in

The EcuM has an additional handling of errors (see chapter [7.12](#page-106-1) ErrorHook).

<span id="page-107-2"></span>**[SWS\_EcuM\_04032] Definiton of development errors in module EcuM** *Upstream requirements:* [SRS\\_BSW\\_00327,](#page-23-5) [SRS\\_BSW\\_00337,](#page-23-6) [SRS\\_BSW\\_00385](#page-24-6)

*Type of error Related error code Error value* Multiple requests by the same user were detected ECUM\_E\_MULTIPLE\_RUN\_REQUESTS Assigned by

A service was called prior to initialization ECUM\_E\_UNINIT Assigned by

The initialization failed ECUM\_E\_INIT\_FAILED Assigned by

A parameter was invalid (unspecific) ECUM\_E\_INVALID\_PAR Assigned by

5

108 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ECUM\_E\_SERVICE\_DISABLED Assigned by

ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE Assigned by

ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE Assigned by

[EcuM\\_ErrorHook](#page-142-5) with error code ECUM\_E\_OS\_CALL\_FAILED.c

set the Dem error after a reset recovery).

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-24-6)

error types which may occur in BSW modules.

<span id="page-107-0"></span>**7.13 Error classification**

the respective subsections below.

<span id="page-107-1"></span>**7.13.1 Development Errors**

A function was called which was disabled by

An unknown wakeup source was passed as a

A state, passed as an argument to a service, was

out of range (specific parameter test)

d

configuration

parameter to an API

<span id="page-107-3"></span>**[SWS\_EcuM\_04139]**

AUTOSAR CP R24-11

Implementation

Implementation

Implementation

Implementation

Implementation

Implementation

Implementation

ECUM\_E\_MISMATCHED\_RUN\_RELEASE Assinged by

ECUM\_E\_WAKEUP\_TIMEOUT Assigned by

4 *Type of error Related error code Error value* A invalid pointer was passed as an argument ECUM\_E\_PARAM\_POINTER Assigned by

<span id="page-108-4"></span>**[SWS\_EcuM\_91003] Definiton of runtime errors in module EcuM**

*Upstream requirements:* [SRS\\_BSW\\_00452,](#page-24-3) [SRS\\_BSW\\_00385,](#page-24-6) [SRS\\_BSW\\_00327](#page-23-5)

*Type of error Related error code Error value*

109 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

A previous matching request for the provided user

After a wake up, no wake up event was set in the given time (see EcuMCheckWakeupTimeout)

<span id="page-108-1"></span>**7.13.3 Transient Faults**

There are no transient faults.

<span id="page-108-2"></span>**7.13.4 Production Errors**

There are no production errors.

<span id="page-108-3"></span>**7.13.5 Extended Production Errors**

There are no extended production errors.

<span id="page-108-0"></span>**7.13.2 Runtime Errors**

was not found

c

d

c

AUTOSAR CP R24-11

Implementation

Implementation

Implementation

This section lists all types imported by the ECU Manager module from the correspond-

<span id="page-109-2"></span>**[SWS\_EcuM\_02810] Definition of imported datatypes of module EcuM**

ComStack\_Types.h PNCHandleType

Mcu.h Mcu\_ConfigType Mcu.h Mcu\_ModeType

Mcu.h Mcu\_ResetType

Os.h AppModeType Os.h CoreIdType

Os.h StatusType

Std\_Types.h Std\_VersionInfoType

5

110 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-109-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-23-7)

*Module Header File Imported Type* Adc Adc.h Adc\_ConfigType BswM BswM.h BswM\_ConfigType Can Can.h Can\_ConfigType CanTrcv CanTrcv.h CanTrcv\_ConfigType Comtype ComStack\_Types.h NetworkHandleType

Dem Dem.h Dem\_ConfigType Det Det.h Det\_ConfigType Eth Eth.h Eth\_ConfigType EthSwt EthSwt.h EthSwt\_ConfigType EthTrcv EthTrcv.h EthTrcv\_ConfigType Fls Fls.h Fls\_ConfigType Fr Fr.h Fr\_ConfigType FrTrcv FrTrcv.h FrTrcv\_ConfigType Gpt Gpt.h Gpt\_ConfigType Icu Icu.h Icu\_ConfigType

IoHwAb IoHwAb.h IoHwAb{Init\_Id}\_ConfigType

Lin Lin.h Lin\_ConfigType LinTrcv LinTrcv.h LinTrcv\_ConfigType

Ocu Ocu.h Ocu\_ConfigType

Port Port.h Port\_ConfigType Pwm Pwm.h Pwm\_ConfigType SchM Rte\_PBcfg.h SchM\_ConfigType Spi Spi.h Spi\_ConfigType Std Std\_Types.h Std\_ReturnType

<span id="page-109-1"></span>**8.1 Imported Types**

ing AUTOSAR modules.

d

Mcu

Os

4

dECUM\_E\_EARLIER\_ACTIVE and ECUM\_E\_PAST shall be of type Std\_ReturnType

*Comment* The content of this structure depends on the post-build configuration of

*Module Header File Imported Type* Wdg Wdg.h Wdg\_ConfigType

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

• ECUM\_E\_EARLIER\_ACTIVE = 3

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-24-7)

<span id="page-110-5"></span>-

configuration.

*Name* EcuM\_ConfigType

*Kind* Structure

*Available via* EcuM.h

<span id="page-110-2"></span>**[SWS\_EcuM\_02801]**

<span id="page-110-3"></span>**[SWS\_EcuM\_04038] Definition of datatype EcuM\_ConfigType**

EcuM. *Description* A pointer to such a structure shall be provided to the ECU State Manager initialization routine for

dThe structure defined by type EcuM\_ConfigType shall hold the post-build configuration parameters for the ECU Manager module as well as pointers to all ConfigType

111 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

structures of modules that are initialized by the ECU Manager module.c

*Type* –

*Upstream requirements:* [SRS\\_BSW\\_00414,](#page-24-7) [SRS\\_BSW\\_00438](#page-24-8)

and represent the following values

• ECUM\_E\_PAST = 4

<span id="page-110-0"></span>**8.2 Type definitions**

<span id="page-110-1"></span>**8.2.1 EcuM\_ConfigType**

c

c

d

c

*Elements*

<span id="page-110-4"></span>**[SWS\_EcuM\_03019]**

The ECU Manager module Configuration Tool must generate the structure defined by the EcuM\_ConfigType type specifically for a given set of basic software modules that comprise the ECU configuration. The set of basic software modules is derived from

dThe structure defined in the EcuM\_ConfigType type shall contain an additional postbuild configuration variant identifier (uint8/uint16/uint32 depending on algorithm to

dThe structure defined by the EcuM\_ConfigType type shall contain an additional hash code that is tested against the configuration parameter [EcuMConfigConsistency-](#page-207-0)

For each given ECU configuration, the ECU Manager module Configuration Tool must generate an instance of this structure that is filled with the post-build configuration parameters of the ECU Manager module as well as pointers to instances of configuration structures for the modules mentioned above. The pointers are derived from the corre-

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

*Range* 0 Unknown status. Init Value.

5

112 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

1 Status requested from EcuM

the corresponding EcuM parameters

*Upstream requirements:* [SRS\\_BSW\\_00414,](#page-24-7) [SRS\\_BSW\\_00438](#page-24-8)

See also Chapter [7.3.4](#page-41-0) Checking Configuration Consistency.

*Upstream requirements:* [SRS\\_BSW\\_00414,](#page-24-7) [SRS\\_BSW\\_00438](#page-24-8)

[Hash](#page-207-0) for checking consistency of the configuration data.c

See also section [7.3.4](#page-41-0) Checking Configuration Consistency.

<span id="page-111-3"></span>**[SWS\_EcuM\_04120] Definition of datatype EcuM\_RunStatusType**

[00011](#page-26-9)

ECUM\_RUNSTATUS\_

ECUM\_RUNSTATUS\_ REQUESTED

UNKNOWN

<span id="page-111-1"></span>**[SWS\_EcuM\_02794]**

compute the identifier).c

<span id="page-111-2"></span>**[SWS\_EcuM\_02795]**

sponding EcuM parameters.

<span id="page-111-0"></span>**8.2.2 EcuM\_RunStatusType**

*Name* EcuM\_RunStatusType

*Kind* Type *Derived from* uint8

d

2 Status released from EcuM.

<span id="page-112-3"></span>0x01 Power cycle (bit 0)

0x02 Hardware reset (bit 1).

0x04 Internal reset of µC (bit 2)

0x08 Reset by internal watchdog (bit 3)

0x10 Reset by external watchdog (bit

hardware

If the Mcu driver cannot

distinguish between a power cycle and a reset reason, then this shall be the default wakeup source.

The internal reset typically only resets the µC core but not peripherals or memory controllers. The exact behavior is hardware specific. This source may also indicate an unhandled exception.

4), if detection supported by

4

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

dThe ECU Manager module shall inform BswM about the state of the Run Request

5

113 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-112-1"></span>**[SWS\_EcuM\_04040] Definition of datatype EcuM\_WakeupSourceType**

ECUM\_RUNSTATUS\_

*Description* Result of the Run Request Protocol sent to BswM

[00011](#page-26-9)

Protocol as listed in the EcuM\_RunStatusType.c

<span id="page-112-0"></span>**8.2.3 EcuM\_WakeupSourceType**

*Upstream requirements:* [SRS\\_BSW\\_00375](#page-23-2)

*Name* EcuM\_WakeupSourceType

POWER

ECUM\_WKSOURCE\_

ECUM\_WKSOURCE\_ RESET (default)

ECUM\_WKSOURCE\_ INTERNAL\_RESET

ECUM\_WKSOURCE\_ INTERNAL\_WDG

ECUM\_WKSOURCE\_ EXTERNAL\_WDG

*Kind* Type *Derived from* uint32

RELEASED

*Available via* EcuM.h

<span id="page-112-2"></span>**[SWS\_EcuM\_04121]**

c

d

*Range*

4 *Description* EcuM\_WakeupSourceType defines a bitfield with 5 pre-defined positions (see Range). The bitfield

In WAKEUP, all bits cleared indicates that no wakeup source is known.

dAdditional wakeup sources (to the pre-defined sources) shall be assigned individually to bitfield positions 5 to 31 by configuration. The bit assignment shall be done by the

dThe EcuMWakeupSourceId (see ECUC\_EcuM\_00151) field in the EcuMWakeup Source container shall define the position corresponding to that wakeup source in all

ECUM\_WKSTATUS\_NONE 0 No pending wakeup event was

114 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

detected

therefore

but not yet validated

validated and has expired

<span id="page-113-4"></span>1 The wakeup event was detected

3 The wakeup event has not been

2 The wakeup event is valid

<span id="page-113-2"></span>**[SWS\_EcuM\_04041] Definition of datatype EcuM\_WakeupStatusType**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

In STARTUP, all bits cleared indicates that no reason for restart or reset is known. In this case,

provides one bit for each wakeup source.

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

*Available via* EcuM.h

<span id="page-113-1"></span>**[SWS\_EcuM\_02165]**

configuration tool.c

<span id="page-113-3"></span>**[SWS\_EcuM\_02166]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

<span id="page-113-0"></span>**8.2.4 EcuM\_WakeupStatusType**

*Name* EcuM\_WakeupStatusType

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

instances the EcuM\_WakeupSourceType bitfield.c

ECUM\_WKSTATUS\_

ECUM\_WKSTATUS\_ VALIDATED

ECUM\_WKSTATUS\_

*Description* The type describes the possible states of a wakeup source.

PENDING

EXPIRED

c

d

c

*Range*

ECUM\_WKSOURCE\_RESET shall be assumed.

PerformReset

PerformReset

NOTE: This declaration has to be changed to a mode. The name has to be changed.

<span id="page-114-4"></span>ECUM\_RESET\_MCU 0 Microcontroller reset via Mcu\_

ECUM\_RESET\_WDG 1 Watchdog reset via WdgM\_

*Description* This type describes the reset mechanisms supported by the ECU State Manager. It can be

*Upstream requirements:* [SRS\\_BSW\\_00331,](#page-23-8) [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_00008,](#page-25-5) [SRS\\_ModeMgm\\_00011](#page-26-9)

> <span id="page-114-5"></span>ECUM\_SUBSTATE\_MASK 0x0f – ECUM\_STATE\_STARTUP 0x10 – ECUM\_STATE\_RUN 0x32 – ECUM\_STATE\_POST\_RUN 0x33 –

> ECUM\_STATE\_SLEEP 0x50 –

115 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

0x40 –

ECUM\_RESET\_IO 2 Reset by toggeling an I/O line.

<span id="page-114-3"></span>**[SWS\_EcuM\_04044] Definition of datatype EcuM\_ResetType**

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

extended by configuration.

<span id="page-114-2"></span>**[SWS\_EcuM\_91005] Definition of datatype EcuM\_StateType**

<span id="page-114-0"></span>**8.2.5 EcuM\_ResetType**

*Name* EcuM\_ResetType

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

<span id="page-114-1"></span>**8.2.6 EcuM\_StateType**

*Name* EcuM\_StateType

ECUM\_STATE\_ SHUTDOWN

*Description* ECU State Manager states.

*Kind* Type *Derived from* uint8

*Available via* EcuM.h

d

c

d

c

*Range*

*Range*

<span id="page-115-3"></span>**[SWS\_EcuM\_02664]**

<span id="page-115-1"></span>**8.3.1 General**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-23-8)

This is a list of functions provided for upper layer modules.

<span id="page-115-4"></span>**[SWS\_EcuM\_02813] Definition of API function EcuM\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

116 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-115-0"></span>**8.3 Function Definitions**

<span id="page-115-2"></span>**8.3.1.1 EcuM\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-24-9)

*Syntax* void EcuM\_GetVersionInfo (

*Description* Returns the version information of this module.

)

*Service Name* EcuM\_GetVersionInfo

*Service ID [hex]* 0x00

*Return value* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

dThe ECU Manager module shall define all states as listed in the EcuM\_StateType.c

<span id="page-116-0"></span>**8.3.2 Initialization and Shutdown Sequences**

*Syntax* Std\_ReturnType EcuM\_GoDownHaltPoll (

<span id="page-116-6"></span>[EcuM\\_UserType](#page-174-3) UserID

*Return value* Std\_ReturnType E\_NOT\_OK: The request was not accepted.

the previously selected shutdown target.

<span id="page-116-3"></span>**[SWS\_EcuM\_02811] Definition of API function EcuM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00358,](#page-23-10) [SRS\\_BSW\\_00414,](#page-24-7) [SRS\\_BSW\\_00101](#page-23-11)

5

117 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-116-4"></span>**[SWS\_EcuM\_91002] Definition of API function EcuM\_GoDownHaltPoll**

*Upstream requirements:* [SRS\\_ModeMgm\\_00002,](#page-24-2) [SRS\\_ModeMgm\\_00006,](#page-25-0) [SRS\\_BSW\\_00359](#page-23-9)

*Parameters (in)* UserID Id of the user calling this API. Only configured users are allowed

return. *Description* Instructs the ECU State Manager module to go into a sleep mode, Reset or OFF depending on

to call this function.

E\_OK: If the ShutdownTargetType is SLEEP the call successfully

If the ShutdownTargetType is RESET or OFF this call will not

returns, the ECU has left the sleep again.

<span id="page-116-1"></span>**8.3.2.1 EcuM\_GoDownHaltPoll**

*Service Name* EcuM\_GoDownHaltPoll

*Service ID [hex]* 0x2c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*Service Name* EcuM\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Service ID [hex]* 0x01

*Syntax* void EcuM\_Init (

<span id="page-116-5"></span>void )

<span id="page-116-2"></span>**8.3.2.2 EcuM\_Init**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

d

c

d

4

*Description* Initializes the ECU state manager and carries out the startup procedure. The function will never

dCaveats of EcuM\_StartupTwo: This function must be called from a task, which is started directly as a consequence of StartOS. I.e. either the EcuM\_StartupTwo function must be called from an autostart task or the EcuM\_StartupTwo function must be called

Clarification to [\[SWS\\_EcuM\\_02806\]](#page-117-2) : The OS offers different mechanisms to activate a task on startup. Normally EcuM\_StartupTwo would be configured as an autostart

The integrator can configure the OS to activate the EcuM\_StartupTwo task by any mechanism, as long as it is started immediately after StartOS is called. The task can

118 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

return (it calls StartOS)

<span id="page-117-1"></span>**[SWS\_EcuM\_02838] Definition of API function EcuM\_StartupTwo**

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00359](#page-23-9)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

<span id="page-117-0"></span>**8.3.2.3 EcuM\_StartupTwo**

*Service Name* EcuM\_StartupTwo

*Service ID [hex]* 0x1a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

<span id="page-117-2"></span>**[SWS\_EcuM\_02806]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EcuM\_StartupTwo (

<span id="page-117-3"></span>void )

*Description* This function implements the STARTUP II state.

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

from a task, which is explicitly started.c

task in the default application mode.

c

d

c

also be activated from within another task and this other task could be an autostart

Starting EcuM\_StartupTwo as an autostart task is an implicit activation. The other

*Description* Typically called from the shutdown hook, this function takes over execution control and will carry

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

5

119 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-118-3"></span>**[SWS\_EcuM\_02812] Definition of API function EcuM\_Shutdown**

task.

d

c

d

mechanisms would be an explicit activation.

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

<span id="page-118-5"></span>void )

out GO OFF II activities.

<span id="page-118-4"></span>**[SWS\_EcuM\_04122] Definition of API function EcuM\_SetState**

<span id="page-118-6"></span>[EcuM\\_StateType](#page-114-5) state

[00011](#page-26-9)

<span id="page-118-0"></span>**8.3.2.4 EcuM\_Shutdown**

*Service Name* EcuM\_Shutdown

*Service ID [hex]* 0x02

*Available via* EcuM.h

<span id="page-118-1"></span>**8.3.3 State Management**

<span id="page-118-2"></span>**8.3.3.1 EcuM\_SetState**

*Service Name* EcuM\_SetState

*Syntax* void EcuM\_SetState (

)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void EcuM\_Shutdown (

4

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_BSW\\_00350,](#page-23-12)

dThe EcuM\_SetState function shall set the EcuM State to the value of the State pa-

If the State parameter is not a valid value, the EcuM\_SetState function shall not change the State and if [EcuMDevErrorDetect](#page-203-1) is enabled, the EcuM\_SetState function shall

additionally report an ECUM\_E\_STATE\_PAR\_OUT\_OF\_RANGE to Det.c

<span id="page-119-2"></span>**[SWS\_EcuM\_04124] Definition of API function EcuM\_RequestRUN**

*Service ID [hex]* 0x2b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

<span id="page-119-0"></span>**8.3.3.2 EcuM\_RequestRUN**

*Upstream requirements:* [SRS\\_ModeMgm\\_00010](#page-26-7)

)

*Reentrancy* Reentrant for different users

*Syntax* Std\_ReturnType EcuM\_RequestRUN (

<span id="page-119-3"></span>[EcuM\\_UserType](#page-174-3) user

*Parameters (in)* user ID of the entity requesting the RUN state.

*Return value* Std\_ReturnType E\_OK: The request was accepted by EcuM.

state manager at configuration time.

*Description* Places a request for the RUN state. Requests can be placed by every user made known to the

120 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

E\_NOT\_OK: The request was not accepted by EcuM

*Service Name* EcuM\_RequestRUN

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*Sync/Async* Synchronous

<span id="page-119-1"></span>**[SWS\_EcuM\_04123]**

c

rameter.

d

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)* state State indicated by BswM.

*Description* Function called by BswM to notify about State Switch.

[SRS\\_BSW\\_00386](#page-24-5)

Requests of EcuM\_RequestRUN cannot be nested, i.e. one user can only place one

dAn implementation must track requests for each user known on the ECU. Run re-

dIf [EcuMDevErrorDetect](#page-203-1) is enabled and there are multiple requests by the same user detected by [EcuM\\_RequestRUN](#page-119-3) the function shall report

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) , [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

<span id="page-120-2"></span>**[SWS\_EcuM\_04127] Definition of API function EcuM\_ReleaseRUN**

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009](#page-26-8)

<span id="page-120-4"></span>[EcuM\\_UserType](#page-174-3) user

*Parameters (in)* user ID of the entity releasing the RUN state.

*Return value* Std\_ReturnType E\_OK: The release request was accepted by EcuM

intended for implementing AUTOSAR ports.

*Description* Releases a RUN request previously done with a call to EcuM\_RequestRUN. The service is

121 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

E\_NOT\_OK: The release request was not accepted by EcuM

request but not more.

<span id="page-120-3"></span>**[SWS\_EcuM\_04126]**

<span id="page-120-1"></span>**[SWS\_EcuM\_03024]**

quests are specific to the user.c

<span id="page-120-0"></span>**8.3.3.3 EcuM\_ReleaseRUN**

*Service Name* EcuM\_ReleaseRUN

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EcuM\_ReleaseRUN (

)

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_00010](#page-26-7)

ECUM\_E\_MULTIPLE\_RUN\_REQUESTS to Det.c

<span id="page-121-1"></span>**[SWS\_EcuM\_03023]**

d

c

ECUM\_E\_MISMATCHED\_RUN\_RELEASE to Det.c

about user IDs and their generation.

<span id="page-121-0"></span>**8.3.3.4 EcuM\_RequestPOST\_RUN**

*Upstream requirements:* [SRS\\_ModeMgm\\_00009](#page-26-8)

*Syntax* Std\_ReturnType EcuM\_RequestPOST\_RUN ( [EcuM\\_UserType](#page-174-3) user

*Service Name* EcuM\_RequestPOST\_RUN

<span id="page-121-4"></span>)

ECUM\_E\_MULTIPLE\_RUN\_REQUESTS to Det.c

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-121-2"></span>**[SWS\_EcuM\_03025]**

M\_RequestPOST\_RUN.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) , [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

<span id="page-121-3"></span>**[SWS\_EcuM\_04128] Definition of API function EcuM\_RequestPOST\_RUN**

*Parameters (in)* user ID of the entity requesting the POST RUN state.

*Description* Places a request for the POST RUN state. Requests can be placed by every user made known

*Upstream requirements:* [SRS\\_ModeMgm\\_00009,](#page-26-8) , [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

dIf [EcuMDevErrorDetect](#page-203-1) is enabled and there are multiple requests by the same user detected by [EcuM\\_RequestPOST\\_RUN](#page-121-4) the function shall report

All requirements of [8.3.3.2](#page-119-0) EcuM\_RequestRUN apply accordingly to the function Ecu

122 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

E\_NOT\_OK: The request was not accepted by EcuM

to the state manager at configuration time. Requests for RUN and POST RUN must be tracked independently (in other words: two independent variables). The service is intended for

*Return value* Std\_ReturnType E\_OK: The request was accepted by EcuM

implementing AUTOSAR ports.

dIf [EcuMDevErrorDetect](#page-203-1) is enabled and [EcuM\\_ReleaseRUN](#page-120-4) did not find a previous matching request for the provided user, the function shall report

Configuration of EcuM\_ReleaseRUN: Refer to EcuM\_UserType for more information

E\_NOT\_OK: The release request was not accepted by EcuM

Configuration of EcuM\_RequestPOST\_RUN: Refer to EcuM\_UserType for more infor-

<span id="page-122-2"></span>**[SWS\_EcuM\_04129] Definition of API function EcuM\_ReleasePOST\_RUN**

*Parameters (in)* user ID of the entity releasing the POST RUN state.

*Return value* Std\_ReturnType E\_OK: The release request was accepted by EcuM

service is intended for implementing AUTOSAR ports.

*Upstream requirements:* [SRS\\_ModeMgm\\_00009,](#page-26-8) , [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

dIf [EcuMDevErrorDetect](#page-203-1) is enabled, and [EcuM\\_ReleasePOST\\_RUN](#page-122-3) did not find a previous matching request for the provided user, the function shall report

Configuration of EcuM\_ReleasePOST\_RUN: Refer to EcuM\_UserType for more infor-

123 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Description* Releases a POST RUN request previously done with a call to EcuM\_RequestPOST\_RUN. The

*Upstream requirements:* [SRS\\_ModeMgm\\_00011,](#page-26-9) [SRS\\_ModeMgm\\_00009](#page-26-8)

*Syntax* Std\_ReturnType EcuM\_ReleasePOST\_RUN ( [EcuM\\_UserType](#page-174-3) user

mation about user IDs and their generation.

<span id="page-122-0"></span>**8.3.3.5 EcuM\_ReleasePOST\_RUN**

*Service Name* EcuM\_ReleasePOST\_RUN

<span id="page-122-3"></span>)

ECUM\_E\_MISMATCHED\_RUN\_RELEASE to Det.c

mation about user IDs and their generation.

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-122-1"></span>**[SWS\_EcuM\_03026]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

<span id="page-123-0"></span>**8.3.4 Shutdown Management**

d

c

<span id="page-123-1"></span>**8.3.4.1 EcuM\_SelectShutdownTarget**

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

*Service Name* EcuM\_SelectShutdownTarget

)

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

tainer (see ECUC\_EcuM\_00181) are allowed as parameters.c

of the shutdownTarget parameter.c

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-123-2"></span>**[SWS\_EcuM\_00624]**

<span id="page-123-3"></span>**[SWS\_EcuM\_02185]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EcuM\_SelectShutdownTarget (

*Parameters (in)* shutdownTarget The selected shutdown target.

*Return value* Std\_ReturnType E\_OK: The new shutdown target was set

part of the ECU Manager Module port interface.

<span id="page-123-4"></span>**[SWS\_EcuM\_02822] Definition of API function EcuM\_SelectShutdownTarget**

<span id="page-123-5"></span>[EcuM\\_ShutdownTargetType](#page-176-2) shutdownTarget, [EcuM\\_ShutdownModeType](#page-176-3) shutdownMode

*Description* EcuM\_SelectShutdownTarget selects the shutdown target. EcuM\_SelectShutdownTarget is

dThe EcuM\_SelectShutdownTarget function shall set the shutdown target to the value

dThe parameter mode of the function EcuM\_SelectShutdownTarget shall be the identifier of a sleep or reset mode. The mode parameter shall only be used if the target parameter equals ECUM\_SHUTDOWN\_TARGET\_SLEEP or ECUM\_SHUTDOWN\_TAR-GET\_RESET. In all other cases, it shall be ignored. Only sleep or reset modes that are defined at configuration time and are stored in the EcuMCommonConfiguration con-

124 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

shutdownMode The identfier of a sleep mode (if target is ECUM\_SHUTDOWN\_

TARGET\_SLEEP) or a reset mechanism (if target is ECUM\_ SHUTDOWN\_TARGET\_RESET) as defined by configuration.

E\_NOT\_OK: The new shutdown target was not set

<span id="page-124-1"></span>**[SWS\_EcuM\_02585]**

always the last value set.

*Service ID [hex]* 0x09

*Available via* EcuM.h

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

c

<span id="page-124-0"></span>**8.3.4.2 EcuM\_GetShutdownTarget**

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

*Syntax* Std\_ReturnType EcuM\_GetShutdownTarget (

*Return value* Std\_ReturnType E\_OK: The service has succeeded

interface.

*Service Name* EcuM\_GetShutdownTarget

)

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

value for later use in the SHUTDOWN or SLEEP phase.c

dEcuM\_SelectShutdownTarget shall not initiate any setup activities but only store the

Implementation hint: The ECU Manager module does not define any mechanism to resolve conflicts arising from requests from different sources. The shutdown target is

<span id="page-124-2"></span>**[SWS\_EcuM\_02824] Definition of API function EcuM\_GetShutdownTarget**

<span id="page-124-3"></span>[EcuM\\_ShutdownTargetType\\*](#page-176-2) shutdownTarget, [EcuM\\_ShutdownModeType\\*](#page-176-3) shutdownMode

shutdownTarget One of these values is returned: ECUM\_SHUTDOWN\_TARGET\_

SHUTDOWN\_TARGET\_OFF

being passed

*Description* EcuM\_GetShutdownTarget returns the currently selected shutdown target as set by EcuM\_

125 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

shutdownMode If the out parameter "shutdownTarget" is ECUM\_SHUTDOWN\_

SelectShutdownTarget. EcuM\_GetShutdownTarget is part of the ECU Manager Module port

configured reset modes was actually chosen.

SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_

TARGET\_SLEEP, sleepMode tells which of the configured sleep modes was actually chosen. If "shutdownTarget" is ECUM\_ SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

<span id="page-125-1"></span>**[SWS\_EcuM\_02788]**

<span id="page-125-0"></span>**8.3.4.3 EcuM\_GetLastShutdownTarget**

*Upstream requirements:* [SRS\\_ModeMgm\\_00012](#page-26-1)

*Service Name* EcuM\_GetLastShutdownTarget

)

*Service ID [hex]* 0x08

*Available via* EcuM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

<span id="page-125-3"></span>**[SWS\_EcuM\_02156]**

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* Std\_ReturnType EcuM\_GetLastShutdownTarget (

*Return value* Std\_ReturnType E\_OK: The service has succeeded

get shall always return the same value until the next shutdown.c

Det.c

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_00023,](#page-27-0) [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

dIf the pointer to the shutdownMode parameter is NULL, EcuM\_GetShutdownTarget shall simply ignore the shutdownMode parameter. If [EcuMDevErrorDetect](#page-203-1) is enabled, [EcuM\\_GetShutdownTarget](#page-124-3) shall report the ECUM\_E\_PARAM\_POINTER to

<span id="page-125-2"></span>**[SWS\_EcuM\_02825] Definition of API function EcuM\_GetLastShutdownTarget**

<span id="page-125-4"></span>[EcuM\\_ShutdownTargetType\\*](#page-176-2) shutdownTarget, [EcuM\\_ShutdownModeType\\*](#page-176-3) shutdownMode

shutdownTarget One of these values is returned: ECUM\_SHUTDOWN\_TARGET\_

SHUTDOWN\_TARGET\_OFF

being passed

EcuM\_GetLastShutdownTarget is part of the ECU Manager Module port interface.

*Description* EcuM\_GetLastShutdownTarget returns the shutdown target of the previous shutdown process.

dEcuM\_GetLastShutdownTarget shall return the ECU state from which the last wakeup or power up occurred in the shutdownTarget parameter. EcuM\_GetLastShutdownTar-

126 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

shutdownMode If the out parameter "shutdownTarget" is ECUM\_SHUTDOWN\_

configured reset modes was actually chosen.

SLEEP ECUM\_SHUTDOWN\_TARGET\_RESET ECUM\_

TARGET\_SLEEP, sleepMode tells which of the configured sleep modes was actually chosen. If "shutdownTarget" is ECUM\_ SHUTDOWN\_TARGET\_RESET, sleepMode tells which of the

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

<span id="page-126-3"></span>**[SWS\_EcuM\_02336]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

is set in late shutdown phase for use during the next startup.

*Syntax* Std\_ReturnType EcuM\_SelectShutdownCause (

[EcuM\\_ShutdownCauseType](#page-175-3) target

sleep modes was actually chosen.

modes was actually chosen.c

<span id="page-126-1"></span>**[SWS\_EcuM\_02337]**

<span id="page-126-2"></span>**[SWS\_EcuM\_02157]**

d

shall be clearly documented.c

Rationale for [\[SWS\\_EcuM\\_02157\]](#page-126-2)

<span id="page-126-0"></span>**8.3.4.4 EcuM\_SelectShutdownCause**

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

*Service Name* EcuM\_SelectShutdownCause

)

*Service ID [hex]* 0x1b

*Sync/Async* Synchronous

dIf the call of GetLastShutdownTarget() passes ECU\_STATE\_SLEEP in the parameter shutdownTarget, in the parameter shutdownMode it returns which of the configured

If the call of GetLastShutdownTarget() passes ECU\_STATE\_RESET in the parameter shutdownTarget, in the parameter sleepMode it returns which of the configured reset

dIf the pointer to the shutdownMode parameter is NULL, EcuM\_GetLastShutdownTarget shall simply ignore the shutdownMode parameter and return the last shutdown target regardless of whether it was SLEEP or not. If [EcuMDevErrorDetect](#page-203-1) is enabled, EcuM\_GetLastShutdownTarget shall report the ECUM\_E\_PARAM\_POINTER to Det.c

dEcuM\_GetLastShutdownTarget may return a shutdown target in a STARTUP phase that set late in a previous SHUTDOWN phase. If so, implementation specific limitations

The [EcuM\\_GetLastShutdownTarget](#page-125-4) function is intended primarily for use in the ECU STARTUP or RUN states. To simplify implementation, it is acceptable if the value

<span id="page-126-4"></span>**[SWS\_EcuM\_04050] Definition of API function EcuM\_SelectShutdownCause**

<span id="page-126-5"></span>5

127 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00023,](#page-27-0) [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

E\_NOT\_OK: The new shutdown cause was not set

E\_NOT\_OK: The service has failed, e.g. due to NULL pointer

4

*Description* EcuM\_SelectShutdownCause elects the cause for a shutdown. EcuM\_SelectShutdownCause

*Parameters (in)* target The selected shutdown cause.

*Return value* Std\_ReturnType E\_OK: The new shutdown cause was set

is part of the ECU Manager Module port interface.

<span id="page-127-1"></span>**[SWS\_EcuM\_04051] Definition of API function EcuM\_GetShutdownCause**

<span id="page-127-2"></span>[EcuM\\_ShutdownCauseType\\*](#page-175-3) shutdownCause

being passed

ShutdownCause. EcuM\_GetShutdownCause is part of the ECU Manager Module port

*Description* EcuM\_GetShutdownCause returns the selected shutdown cause as set by EcuM\_Select

128 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Parameters (out)* shutdownCause The selected cause of the next shutdown. *Return value* Std\_ReturnType E\_OK: The service has succeeded

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-127-0"></span>**8.3.4.5 EcuM\_GetShutdownCause**

*Upstream requirements:* [SRS\\_ModeMgm\\_00023](#page-27-0)

*Syntax* Std\_ReturnType EcuM\_GetShutdownCause (

*Service Name* EcuM\_GetShutdownCause

*Service ID [hex]* 0x1c

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

interface.

c

d

c

<span id="page-128-0"></span>**8.3.5 Wakeup Handling**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

d

<span id="page-128-1"></span>**8.3.5.1 EcuM\_CheckWakeup**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_CheckWakeup (

)

*Parameters (in)* wakeupSource –

interrupt.

<span id="page-128-2"></span>**8.3.5.2 EcuM\_GetPendingWakeupEvents**

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Service Name* EcuM\_GetPendingWakeupEvents

*Reentrancy* Non-Reentrant, Non-Interruptible

<span id="page-128-5"></span>void )

*Service Name* EcuM\_CheckWakeup

<span id="page-128-3"></span>**[SWS\_EcuM\_91007] Definition of API function EcuM\_CheckWakeup**

<span id="page-128-6"></span>[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

*Description* This function can be called to check the given wakeup sources. It will pass the argument to the

<span id="page-128-4"></span>**[SWS\_EcuM\_02827] Definition of API function EcuM\_GetPendingWakeupEvents**

5

129 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Syntax* [EcuM\\_WakeupSourceType](#page-112-3) EcuM\_GetPendingWakeupEvents (

integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same

4

d[EcuM\\_GetPendingWakeupEvents](#page-128-5) shall return wakeup events which have been set to pending but not yet validated as bits set in a [EcuM\\_WakeupSourceType](#page-112-3) bitmask.c

d[EcuM\\_GetPendingWakeupEvents](#page-128-5) shall be callable from interrupt context, from OS

dCaveat of [EcuM\\_GetPendingWakeupEvents](#page-128-5): This function only returns the wakeup

<span id="page-129-3"></span>**[SWS\_EcuM\_02828] Definition of API function EcuM\_ClearWakeupEvent**

<span id="page-129-5"></span>[EcuM\\_WakeupSourceType](#page-112-3) sources

5

130 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

All wakeup events

*Return value* [EcuM\\_WakeupSource](#page-112-3)

*Available via* EcuM.h

<span id="page-129-2"></span>**[SWS\_EcuM\_01156]**

<span id="page-129-1"></span>**[SWS\_EcuM\_02172]**

<span id="page-129-4"></span>**[SWS\_EcuM\_03003]**

context and an OS-free context.c

<span id="page-129-0"></span>**8.3.5.3 EcuM\_ClearWakeupEvent**

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00004](#page-25-3)

*Syntax* void EcuM\_ClearWakeupEvent (

*Service Name* EcuM\_ClearWakeupEvent

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

)

*Reentrancy* Non-Reentrant, Non-Interruptible

*Parameters (in)* sources Events to be cleared

events with status ECUM\_WKSTATUS\_PENDING.c

c

d

[Type](#page-112-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00005,](#page-25-2) [SRS\\_BSW\\_00375](#page-23-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00005,](#page-25-2) [SRS\\_BSW\\_00333](#page-23-13)

*Description* Gets pending wakeup events.

4

dEcuM\_ClearWakeupEvent clears all pending events passed as a bit set in the sources in parameter (EcuM\_WakeupSourceType bitmask) from the internal pending wakeup events variable, the internal validated events variable and the internal expired events

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004,](#page-25-3) [SRS\\_BSW\\_00333](#page-23-13)

dEcuM\_ClearWakeupEvent shall be callable from interrupt context, from OS context

Integration note: The clearing of wakeup sources shall take place during ECU shutdown prior to the call of Dem\_Shutdown() and NvM\_WriteAll(). This can be achieved by configuring BswMRules in the BswM module containing BswMActions of type BswMUserCallout with their BswMUserCalloutFunction parameter set to "EcuM\_Clear WakeupEvents(<sources>)". Hereby <sources> needs to be derived from the Ecu MWakeupSourceIds in the EcuM configuration. These BswMRules must then be configured in a way that they get triggered during ECU shutdown prior to the call of Dem\_

<span id="page-130-3"></span>**[SWS\_EcuM\_02830] Definition of API function EcuM\_GetValidatedWakeup**

<span id="page-130-4"></span>5

131 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Syntax* [EcuM\\_WakeupSourceType](#page-112-3) EcuM\_GetValidatedWakeupEvents (

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

*Description* Clears wakeup events.

*Available via* EcuM.h

<span id="page-130-2"></span>**[SWS\_EcuM\_02683]**

<span id="page-130-1"></span>**[SWS\_EcuM\_02807]**

and an OS-free context.c

Shutdown() and NvM\_WriteAll().

<span id="page-130-0"></span>**8.3.5.4 EcuM\_GetValidatedWakeupEvents**

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Service Name* EcuM\_GetValidatedWakeupEvents

void )

c

variable.c

**Events**

d

4

d[EcuM\\_GetValidatedWakeupEvents](#page-130-4) shall return wakeup events which have been set to validated in the internal validated events variable as bits set in a [EcuM\\_Wake-](#page-112-3)

d[EcuM\\_GetValidatedWakeupEvents](#page-130-4) shall be callable from interrupt context, from

<span id="page-131-3"></span>**[SWS\_EcuM\_02831] Definition of API function EcuM\_GetExpiredWakeupEvents**

<span id="page-131-4"></span>5

132 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Syntax* [EcuM\\_WakeupSourceType](#page-112-3) EcuM\_GetExpiredWakeupEvents (

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

*Upstream requirements:* [SRS\\_ModeMgm\\_00005,](#page-25-2) [SRS\\_BSW\\_00333](#page-23-13)

All wakeup events

*Service ID [hex]* 0x15

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-131-2"></span>**[SWS\_EcuM\_02533]**

<span id="page-131-1"></span>**[SWS\_EcuM\_02532]**

OS context and an OS-free context.c

<span id="page-131-0"></span>**8.3.5.5 EcuM\_GetExpiredWakeupEvents**

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Service Name* EcuM\_GetExpiredWakeupEvents

*Reentrancy* Non-Reentrant, Non-Interruptible

*Service ID [hex]* 0x19

*Parameters (in)* None

*Sync/Async* Synchronous

void )

[upSourceType](#page-112-3) bitmask.c

c

d

*Sync/Async* Synchronous

*Reentrancy* Non-Reentrant, Non-Interruptible

[Type](#page-112-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Description* Gets validated wakeup events.

*Return value* [EcuM\\_WakeupSource](#page-112-3)

All wakeup events: Returns all events that have been set and for which validation has failed. Events which do not need validation

must never be reported by this function.

4

d[EcuM\\_GetExpiredWakeupEvents](#page-131-4) shall return wakeup events which have been set to validated in the internal expired events variable as bits set in a [EcuM\\_Wakeup-](#page-112-3)

d[EcuM\\_GetExpiredWakeupEvents](#page-131-4) shall be callable from interrupt context, from OS

<span id="page-132-4"></span>**[SWS\_EcuM\_04054] Definition of API function EcuM\_SetRelWakeupAlarm**

*Parameters (in)* user The user that wants to set the wakeup alarm.

5

133 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

*Upstream requirements:* [SRS\\_ModeMgm\\_00005,](#page-25-2) [SRS\\_BSW\\_00333](#page-23-13)

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-132-3"></span>**[SWS\_EcuM\_04076]**

[SourceType](#page-112-3) bitmask.c

<span id="page-132-2"></span>**[SWS\_EcuM\_02589]**

<span id="page-132-0"></span>**8.3.6 Alarm Clock**

d

context and an OS-free context.c

<span id="page-132-1"></span>**8.3.6.1 EcuM\_SetRelWakeupAlarm**

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Syntax* Std\_ReturnType EcuM\_SetRelWakeupAlarm ( [EcuM\\_UserType](#page-174-3) user, [EcuM\\_TimeType](#page-175-4) time

*Service Name* EcuM\_SetRelWakeupAlarm

<span id="page-132-5"></span>)

*Service ID [hex]* 0x22

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

*Return value* [EcuM\\_WakeupSource](#page-112-3)

[Type](#page-112-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00005](#page-25-2)

*Description* Gets expired wakeup events.

4 time Relative time from now in seconds.

*Description* EcuM\_SetRelWakeupAlarm sets a user's wakeup alarm relative to the current point in time.

dIf the relative time from now is earlier than the current wakeup time, [EcuM\\_SetRel-](#page-132-5)

dIf the relative time from now is later than the current wakeup time, [EcuM\\_SetRel-](#page-132-5)[WakeupAlarm](#page-132-5) shall not update the wakeup time and shall return ECUM\_E\_EARLIER\_

<span id="page-133-3"></span>**[SWS\_EcuM\_04057] Definition of API function EcuM\_SetAbsWakeupAlarm**

*Parameters (in)* user The user that wants to set the wakeup alarm.

time Absolute time in seconds. Note that, absolute alarms use knowledge of the current time.

5

134 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

E\_NOT\_OK: The service failed

EcuM\_SetRelWakeupAlarm is part of the ECU Manager Module port interface.

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set

*Return value* Std\_ReturnType E\_OK: The service has succeeded

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

[WakeupAlarm](#page-132-5) shall update the wakeup time.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

<span id="page-133-0"></span>**8.3.6.2 EcuM\_SetAbsWakeupAlarm**

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Syntax* Std\_ReturnType EcuM\_SetAbsWakeupAlarm ( [EcuM\\_UserType](#page-174-3) user, [EcuM\\_TimeType](#page-175-4) time

*Service Name* EcuM\_SetAbsWakeupAlarm

<span id="page-133-4"></span>)

*Service ID [hex]* 0x23

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-133-1"></span>**[SWS\_EcuM\_04055]**

<span id="page-133-2"></span>**[SWS\_EcuM\_04056]**

ACTIVE.c

d

c

4

*Description* EcuM\_SetAbsWakeupAlarm sets the user's wakeup alarm to an absolute point in time. EcuM\_ SetAbsWakeupAlarm is part of the ECU Manager Module port interface.

dIf the time parameter is earlier than the current wakeup time, [EcuM\\_SetAbsWakeu-](#page-133-4)

dIf the time parameter is later than the current wakeup time, [EcuM\\_SetAbsWakeu](#page-133-4)[pAlarm](#page-133-4) shall not update the wakeup time and shall return ECUM\_E\_EARLIER\_AC-

dIf the time parameter is earlier than now, [EcuM\\_SetAbsWakeupAlarm](#page-133-4) shall not up-

<span id="page-134-4"></span>**[SWS\_EcuM\_04061] Definition of API function EcuM\_AbortWakeupAlarm**

<span id="page-134-5"></span>5

135 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

E\_NOT\_OK: The service failed

ECUM\_E\_EARLIER\_ACTIVE: An earlier alarm is already set ECUM\_E\_PAST: The given point in time has already passed

*Return value* Std\_ReturnType E\_OK: The service has succeeded

*Parameters (out)* None

*Available via* EcuM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Service Name* EcuM\_AbortWakeupAlarm

*Service ID [hex]* 0x24

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

<span id="page-134-0"></span>**8.3.6.3 EcuM\_AbortWakeupAlarm**

date the wakeup time and shall return ECUM\_E\_PAST.c

*Syntax* Std\_ReturnType EcuM\_AbortWakeupAlarm ( [EcuM\\_UserType](#page-174-3) user

[pAlarm](#page-133-4) shall update the wakeup time.c

<span id="page-134-1"></span>**[SWS\_EcuM\_04058]**

<span id="page-134-2"></span>**[SWS\_EcuM\_04059]**

<span id="page-134-3"></span>**[SWS\_EcuM\_04060]**

TIVE.c

d

c

4

*Description* Ecum\_AbortWakeupAlarm aborts the wakeup alarm previously set by this user. EcuM\_Abort WakeupAlarm is part of the ECU Manager Module port interface.

E\_NOT\_OK: The service failed

ECUM\_E\_NOT\_ACTIVE: No owned alarm found

E\_NOT\_OK: time points to NULL or the module is not initialized

*Parameters (in)* user The user that wants to cancel the wakeup alarm.

<span id="page-135-1"></span>**[SWS\_EcuM\_04062] Definition of API function EcuM\_GetCurrentTime**

*Parameters (out)* time Absolute time in seconds since battery connect.

*Description* EcuM\_GetCurrentTime returns the current value of the EcuM clock (i.e. the time since battery

136 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

connect). EcuM\_GetCurrentTime is part of the ECU Manager Module port interface.

*Return value* Std\_ReturnType E\_OK: The service has succeeded

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-135-0"></span>**8.3.6.4 EcuM\_GetCurrentTime**

*Upstream requirements:* [SRS\\_ModeMgm\\_00015](#page-26-10)

*Syntax* Std\_ReturnType EcuM\_GetCurrentTime (

<span id="page-135-2"></span>[EcuM\\_TimeType\\*](#page-175-4) time

*Return value* Std\_ReturnType E\_OK: The service has succeeded

*Service Name* EcuM\_GetCurrentTime

*Service ID [hex]* 0x25

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

c

d

c

<span id="page-136-0"></span>**8.3.6.5 EcuM\_GetWakeupTime**

d

c

d

*Upstream requirements:* [SRS\\_ModeMgm\\_00017](#page-26-3)

*Syntax* Std\_ReturnType EcuM\_GetWakeupTime (

<span id="page-136-5"></span>[EcuM\\_TimeType\\*](#page-175-4) time

*Return value* Std\_ReturnType E\_OK: The service has succeeded

<span id="page-136-2"></span>**[SWS\_EcuM\_04064] Definition of API function EcuM\_SetClock**

<span id="page-136-4"></span>[EcuM\\_UserType](#page-174-3) user, [EcuM\\_TimeType](#page-175-4) time

*Parameters (in)* user User that wants to set the clock

*Upstream requirements:* [SRS\\_ModeMgm\\_00014](#page-26-5)

*Syntax* Std\_ReturnType EcuM\_SetClock (

)

Module port interface.

*Service Name* EcuM\_GetWakeupTime

*Service ID [hex]* 0x26

*Available via* EcuM.h

<span id="page-136-1"></span>**8.3.6.6 EcuM\_SetClock**

*Service Name* EcuM\_SetClock

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

<span id="page-136-3"></span>**[SWS\_EcuM\_04063] Definition of API function EcuM\_GetWakeupTime**

*Parameters (out)* time Absolute time in seconds for next wakeup. 0xFFFFFFFF means

*Description* EcuM\_GetWakeupTime returns the current value of the master alarm clock (the minimum

no active alarm.

time Absolute time in seconds since battery connect.

5

137 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

absolute time of all user alarm clocks). EcuM\_GetWakeupTime is part of the ECU Manager

E\_NOT\_OK: time points to NULL or the module is not initialized

4

*Description* EcuM\_SetClock sets the EcuM clock time to the provided value. This API is useful for testing

E\_NOT\_OK: The service failed

the alarm services; Alarms that take days to expire can be tested. EcuM\_SetClock is part of the

E\_NOT\_OK: The new boot target was not accepted by EcuM

*Return value* Std\_ReturnType E\_OK: The service has succeeded

ECU Manager Module port interface.

<span id="page-137-3"></span>**[SWS\_EcuM\_02835] Definition of API function EcuM\_SelectBootTarget**

*Return value* Std\_ReturnType E\_OK: The new boot target was accepted by EcuM

*Description* EcuM\_SelectBootTarget selects a boot target. EcuM\_SelectBootTarget is part of the ECU

dThe service [EcuM\\_SelectBootTarget](#page-137-4) shall store the selected target in a way that

Explanation for [\[SWS\\_EcuM\\_02247\]](#page-137-2): This may mean format AND location. The implementer must ensure that the boot target information is placed at a safe location which

138 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-137-4"></span>[EcuM\\_BootTargetType](#page-175-5) target

*Available via* EcuM.h

<span id="page-137-0"></span>**8.3.7 Miscellaneous**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EcuM.h

<span id="page-137-2"></span>**[SWS\_EcuM\_02247]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-137-1"></span>**8.3.7.1 EcuM\_SelectBootTarget**

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

*Syntax* Std\_ReturnType EcuM\_SelectBootTarget (

*Parameters (in)* target The selected boot target.

Manager Module port interface.

*Service Name* EcuM\_SelectBootTarget

)

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

then can be evaluated by the boot manager after a reset.

is compatible with the boot loader.c

c

d

c

<span id="page-138-2"></span>**[SWS\_EcuM\_03000]**

(boot management).c

d

c

<span id="page-138-0"></span>**8.3.7.2 EcuM\_GetBootTarget**

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

)

*Syntax* Std\_ReturnType EcuM\_GetBootTarget (

*Service Name* EcuM\_GetBootTarget

*Service ID [hex]* 0x13

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

dCaveat for the function [EcuM\\_SelectBootTarget](#page-137-4): This service may depend on the boot loader used. This service is only intended for use by SW-C's related to diagnostics

<span id="page-138-1"></span>**[SWS\_EcuM\_02836] Definition of API function EcuM\_GetBootTarget**

<span id="page-138-3"></span>[EcuM\\_BootTargetType](#page-175-5) \* target

*Parameters (out)* target The currently selected boot target. *Return value* Std\_ReturnType E\_OK: The service always succeeds.

*Description* EcuM\_GetBootTarget returns the current boot target - see EcuM\_SelectBootTarget. EcuM\_Get BootTarget is part of the ECU Manager Module port interface.

139 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-139-0"></span>**8.4 Callback Definitions**

<span id="page-139-2"></span>**8.4.1.1 EcuM\_SetWakeupEvent**

*Service Name* EcuM\_SetWakeupEvent

*Description* Sets the wakeup event.

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

<span id="page-139-4"></span>**[SWS\_EcuM\_01117]**

wakeup events variable.c

<span id="page-139-5"></span>**[SWS\_EcuM\_02707]**

*Wakeup Validation Timeout*.c

*Sync/Async* Synchronous

*Syntax* void EcuM\_SetWakeupEvent (

)

*Reentrancy* Non-Reentrant, Non-Interruptible

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

See section [7.6.4.3](#page-69-0) Wakeup Validation Timeout.

*Parameters (in)* sources Value to be set

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00360](#page-23-14)

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

d[EcuM\\_SetWakeupEvent](#page-139-6) sets (OR-operation) all events passed as a bit set in the sources in parameter ([EcuM\\_WakeupSourceType](#page-112-3) bitmask) in the internal pending

d[EcuM\\_SetWakeupEvent](#page-139-6) shall start the wakeup validation timeout timer according to

140 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

d

c

<span id="page-139-1"></span>**8.4.1 Callbacks from Wakeup Sources**

<span id="page-139-3"></span>**[SWS\_EcuM\_02826] Definition of callback function EcuM\_SetWakeupEvent**

<span id="page-139-6"></span>[EcuM\\_WakeupSourceType](#page-112-3) sources

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00360](#page-23-14)

<span id="page-140-2"></span>**[SWS\_EcuM\_02867]**

<span id="page-140-1"></span>**[SWS\_EcuM\_02171]**

and an OS-free context.c

<span id="page-140-4"></span>**[SWS\_EcuM\_04138]**

instead.c

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00333](#page-23-13)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

<span id="page-140-0"></span>**8.4.1.2 EcuM\_ValidateWakeupEvent**

*Service Name* EcuM\_ValidateWakeupEvent

)

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void EcuM\_ValidateWakeupEvent (

been validated.

are not associated to the selected sleep mode.c

dIf [EcuMDevErrorDetect](#page-203-1) is enabled, and parameter "sources" contains an unknown (unconfigured) wakeup source, [EcuM\\_SetWakeupEvent](#page-139-6) shall not update its internal variable and shall report the ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE to the Det

d[EcuM\\_SetWakeupEvent](#page-139-6) must be callable from interrupt context, from OS context

d[EcuM\\_SetWakeupEvent](#page-139-6) shall ignore all events passed in the sources parameter that

<span id="page-140-3"></span>**[SWS\_EcuM\_02829] Definition of callback function EcuM\_ValidateWakeupEvent**

*Description* After wakeup, the ECU State Manager will stop the process during the WAKEUP VALIDATION

141 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

state/sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00359,](#page-23-9) [SRS\\_BSW\\_00360](#page-23-14)

<span id="page-140-5"></span>[EcuM\\_WakeupSourceType](#page-112-3) sources

*Parameters (in)* sources Events that have been validated

<span id="page-141-5"></span>**[SWS\_EcuM\_04078]**

wakeup events variable.c

<span id="page-141-6"></span>**[SWS\_EcuM\_04079]**

<span id="page-141-2"></span>**[SWS\_EcuM\_02645]**

<span id="page-141-1"></span>**[SWS\_EcuM\_02868]**

<span id="page-141-0"></span>**[SWS\_EcuM\_02345]**

<span id="page-141-3"></span>**[SWS\_EcuM\_02790]**

<span id="page-141-4"></span>**[SWS\_EcuM\_02791]**

text.c

wakeup source is configured.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

d[EcuM\\_ValidateWakeupEvent](#page-140-5) sets (OR-operation) all events passed as a bit set in the sources in parameter (EcuM\_WakeupSourceType bitmask) in the internal validated

dEcuMValidateWakeupEvent shall invoke BswM\_EcuM\_CurrentWakeup with its

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall invoke ComM\_EcuM\_WakeUpIndication for each wakeup event if the EcuMComMChannelRef parameter (see ECUC\_Ecu M\_00101) in the EcuMWakeupSource configuration container for the corresponding

dIf [EcuMDevErrorDetect](#page-203-1) is enabled and the sources parameter contains an unknown (unconfigured) wakeup source, [EcuM\\_ValidateWakeupEvent](#page-140-5) shall ignore

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall be callable from interrupt context and task con-

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall return without effect for all sources except communication channels when called while the ECU Manager module is in the RUN state.c

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall have full effect in any ECU Phase for those sources that correspond to a communication channel (see [\[SWS\\_EcuM\\_02645\]](#page-141-2)).c

142 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00350,](#page-23-12) [SRS\\_BSW\\_00386](#page-24-5)

the call and report the ECUM\_E\_UNKNOWN\_WAKEUP\_SOURCE to Det.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_BSW\\_00333](#page-23-13)

See also section [7.6.3](#page-64-0) Internal Representation of Wakeup States.

sources parameter and state value ECUM\_WKSTATUS\_VALIDATED.c

<span id="page-142-3"></span>**[SWS\_EcuM\_04140]**

<span id="page-142-0"></span>**8.5 Callout Definitions**

integration code.

d

c

<span id="page-142-1"></span>**8.5.1 Generic Callouts**

<span id="page-142-2"></span>**8.5.1.1 EcuM\_ErrorHook**

*Service Name* EcuM\_ErrorHook

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

Class of [EcuM\\_ErrorHook](#page-142-5): Mandatory

*Upstream requirements:* [SRS\\_ModeMgm\\_00020](#page-27-4)

*Syntax* void EcuM\_ErrorHook (

)

<span id="page-142-5"></span>uint16 reason

*Parameters (in)* reason Reason for calling the error hook

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

container for the corresponding wakeup source is configured.c

d[EcuM\\_ValidateWakeupEvent](#page-140-5) shall invoke ComM\_EcuM\_PNCWakeUpIndication for each wakeup event and for every referenced PNC if at least one EcuMComMPN-CRef parameter (see ECUC\_EcuM\_00228) in the EcuMWakeupSource configuration

Callouts are code fragments that must be added to the ECU Manager module during ECU integration. The content of most callouts is hand-written code. The ECU Manager module configuration tool generates a default implementation for some callouts which is edited manually by the integrator. Conceptually, these callouts belong to the ECU

<span id="page-142-4"></span>**[SWS\_EcuM\_02904] Definition of configurable interface EcuM\_ErrorHook**

*Description* The ECU State Manager will call the error hook if fatal errors occur. In this situation it is not

The ECU Manager module can invoke [EcuM\\_ErrorHook](#page-142-5): in all phases

modality how the ECU is stopped, i.e. reset, halt, restart, safe state etc.

143 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

possible to continue processing and the ECU must be stopped. The integrator may choose the

[EcuM\\_ErrorHook](#page-142-5) is integration code and the vendor is free to define additional individual error codes to be passed as the reason parameter. These codes shall not conflict with the development and production error codes as defined in the table in

<span id="page-143-2"></span>**[SWS\_EcuM\_04085] Definition of configurable interface EcuM\_AL\_SetPro-**

*Description* If the configuration parameter EcuMSetProgrammableInterrupts is set to true, this callout Ecu

144 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

M\_AL\_SetProgrammableInterrupts is executed and shall set the interrupts on ECUs with

[\[SWS\\_EcuM\\_04037\]](#page-106-2).

**grammableInterrupts**

*Service ID [hex]* 0x4A

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

d

c

<span id="page-143-0"></span>**8.5.2 Callouts from the STARTUP Phase**

<span id="page-143-1"></span>**8.5.2.1 EcuM\_AL\_SetProgrammableInterrupts**

*Service Name* EcuM\_AL\_SetProgrammableInterrupts

<span id="page-143-3"></span>void )

*Upstream requirements:* [SRS\\_BSW\\_00439,](#page-24-10) [SRS\\_ModeMgm\\_00001](#page-24-0)

*Syntax* void EcuM\_AL\_SetProgrammableInterrupts (

programmable interrupts.

<span id="page-144-0"></span>**8.5.2.2 EcuM\_AL\_DriverInitZero**

*Service Name* EcuM\_AL\_DriverInitZero

*Service ID [hex]* 0x31

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-144-1"></span>**8.5.2.3 EcuM\_DeterminePbConfiguration**

*Service Name* EcuM\_DeterminePbConfiguration

*Service ID [hex]* 0x32

void )

*Syntax* void EcuM\_AL\_DriverInitZero ( void )

d

c

**figuration**

d

<span id="page-144-2"></span>**[SWS\_EcuM\_02905] Definition of configurable interface EcuM\_AL\_DriverInitZero** *Upstream requirements:* [SRS\\_BSW\\_00359,](#page-23-9) [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00020](#page-27-4)

*Description* This callout shall provide driver initialization and other hardware-related startup activities for

The ECU Manager module invokes [EcuM\\_AL\\_DriverInitZero](#page-144-4) early in the PreOS

The ECU Manager module configuration tool must generate a default implementation of the [EcuM\\_AL\\_DriverInitZero](#page-144-4) callout ([\[SWS\\_EcuM\\_02905\]](#page-144-2)) from the sequence of modules defined in the EcuMDriverInitListZero configuration container (see ECUC\_

<span id="page-144-3"></span>**[SWS\_EcuM\_02906] Definition of configurable interface EcuM\_DeterminePbCon-**

<span id="page-144-5"></span>5

145 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

configurable modules may be used.

Sequence (see section [7.3.2](#page-35-1) Activities in StartPreOS Sequence)

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-23-9) [SRS\\_ModeMgm\\_00001](#page-24-0)

*Syntax* [const EcuM\\_ConfigType\\*](#page-110-5) EcuM\_DeterminePbConfiguration (

EcuM\_00114). See also [\[SWS\\_EcuM\\_02559\]](#page-44-1) and [\[SWS\\_EcuM\\_02730\]](#page-44-2).

<span id="page-144-4"></span>loading the post-build configuration data. Beware: Here only pre-compile and link-time

pointers to all other BSW module post-build configurations.

post-build configuration shall be used in the remainder of the startup process. It shall load this configuration data into a piece of memory that is accessible by all BSW modules and shall return a pointer to the EcuM post-build configuration as a base for all BSW module post-build

4

*Return value* [const EcuM\\_ConfigType\\*](#page-110-5) Pointer to the EcuM post-build configuration which contains

*Description* This callout should evaluate some condition, like port pin or NVRAM value, to determine which

The ECU Manager module invokes [EcuM\\_DeterminePbConfiguration](#page-144-5) early in the

<span id="page-145-1"></span>**[SWS\_EcuM\_02907] Definition of configurable interface EcuM\_AL\_DriverInitOne** *Upstream requirements:* [SRS\\_BSW\\_00101,](#page-23-11) [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00020](#page-27-4)

*Description* This callout shall provide driver initialization and other hardware-related startup activities in

The ECU Manager module invokes EcuM\_AL\_DriverInitOne in the PreOS Sequence

The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitOne callout from the sequence of modules defined in the

146 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

PreOS Sequence (see section [7.3.2](#page-35-1) Activities in StartPreOS Sequence)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-145-0"></span>**8.5.2.4 EcuM\_AL\_DriverInitOne**

*Service Name* EcuM\_AL\_DriverInitOne

*Service ID [hex]* 0x33

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Syntax* void EcuM\_AL\_DriverInitOne ( void )

<span id="page-145-2"></span>case of a power on reset.

(see section [7.3.2](#page-35-1) Activities in StartPreOS Sequence)

c

d

c

configrations.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

EcuMDriverInitListOne configuration container (see ECUC\_EcuM\_00111). See also

Besides driver initialization, the following initialization sequences should be considered in this block: MCU initialization according to AUTOSAR\_SWS\_Mcu\_Driver chapter 9.1.

<span id="page-146-3"></span>**[SWS\_EcuM\_04137] Definition of configurable interface EcuM\_LoopDetection**

*Description* If the configuration parameter EcuMResetLoopDetection is set to true, this callout EcuM\_Loop

<span id="page-146-4"></span>**[SWS\_EcuM\_02916] Definition of configurable interface EcuM\_OnGoOffOne**

5

147 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-146-5"></span>Detection is called on every startup.

*Upstream requirements:* [SRS\\_ModeMgm\\_00011,](#page-26-9) [SRS\\_ModeMgm\\_00020](#page-27-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_BSW\\_00359,](#page-23-9) [SRS\\_BSW\\_00416](#page-24-1)

[\[SWS\\_EcuM\\_02559\]](#page-44-1) and [\[SWS\\_EcuM\\_02730\]](#page-44-2).

<span id="page-146-0"></span>**8.5.2.5 EcuM\_LoopDetection**

*Service Name* EcuM\_LoopDetection

*Service ID [hex]* 0x4B *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM\_Externals.h

<span id="page-146-2"></span>**8.5.3.1 EcuM\_OnGoOffOne**

*Service Name* EcuM\_OnGoOffOne

*Service ID [hex]* 0x3C

*Syntax* void EcuM\_OnGoOffOne (

void )

<span id="page-146-1"></span>**8.5.3 Callouts from the SHUTDOWN Phase**

*Syntax* void EcuM\_LoopDetection ( void )

d

c

d

4

*Description* This call allows the system designer to notify that the GO OFF I state is about to be entered.

The ECU Manager module invokes EcuM\_OnGoOffOne on entry to the OffPreOS Se-

<span id="page-147-1"></span>**[SWS\_EcuM\_02917] Definition of configurable interface EcuM\_OnGoOffTwo**

*Description* This call allows the system designer to notify that the GO OFF II state is about to be entered.

The ECU Manager module invokes EcuM\_OnGoOffTwo on entry to the OffPostOS

148 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Sequence (see section [7.4.2](#page-50-0) Activities in the OffPostOS Sequence).

quence (see section [7.4.1](#page-47-0) Activities in the OffPreOS Sequence).

*Upstream requirements:* [SRS\\_ModeMgm\\_00011,](#page-26-9) [SRS\\_ModeMgm\\_00020](#page-27-4)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-147-0"></span>**8.5.3.2 EcuM\_OnGoOffTwo**

*Service Name* EcuM\_OnGoOffTwo

*Available via* EcuM\_Externals.h

*Service ID [hex]* 0x3D *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void EcuM\_OnGoOffTwo (

<span id="page-147-2"></span>void )

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

d

c

<span id="page-148-0"></span>**8.5.3.3 EcuM\_AL\_SwitchOff**

d

c

Reset().

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

*Syntax* void EcuM\_AL\_SwitchOff ( void )

*Service Name* EcuM\_AL\_SwitchOff

*Available via* EcuM\_Externals.h

*Service ID [hex]* 0x3E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-148-1"></span>**[SWS\_EcuM\_02920] Definition of configurable interface EcuM\_AL\_SwitchOff**

*Description* This callout shall take the code for shutting off the power supply of the ECU. If the ECU cannot

The ECU Manager module invokes EcuM\_AL\_SwitchOff as the last activity in the Off

Note: In some cases of HW/SW concurrency, it may happen that during the power down in EcuM\_AL\_SwitchOff (endless loop) some hardware (e.g. a CAN transceiver) switches on the ECU again. In this case the ECU may be in a deadlock until the hardware watchdog resets the ECU. To reduce the time until the hardware watchdog fixes this deadlock, the integrator code in EcuM\_AL\_SwitchOff as last action can limit the endless loop and after a sufficient long time reset the ECU using Mcu\_Perform

149 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-148-2"></span>unpower itself, a reset may be an adequate reaction.

PostOS Sequence (see section [7.4.2](#page-50-0) Activities in the OffPostOS Sequence).

<span id="page-149-0"></span>**8.5.3.4 EcuM\_AL\_Reset**

*Service Name* EcuM\_AL\_Reset

*Available via* EcuM\_Externals.h

<span id="page-149-1"></span>**8.5.4 Callouts from the SLEEP Phase**

<span id="page-149-2"></span>**8.5.4.1 EcuM\_EnableWakeupSources**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Service Name* EcuM\_EnableWakeupSources

)

*Parameters (in)* wakeupSource –

*Service ID [hex]* 0x3F

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EcuM\_EnableWakeupSources (

*Service ID [hex]* 0x4C *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void EcuM\_AL\_Reset (

)

d

c

**Sources**

d

*Upstream requirements:* [SRS\\_ModeMgm\\_00006](#page-25-0)

<span id="page-149-4"></span>**[SWS\_EcuM\_04065] Definition of configurable interface EcuM\_AL\_Reset**

<span id="page-149-3"></span>**[SWS\_EcuM\_02918] Definition of configurable interface EcuM\_EnableWakeup**

5

150 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-149-6"></span>[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

<span id="page-149-5"></span>[EcuM\\_ResetType](#page-114-4) reset

*Parameters (in)* reset Type of reset to be performed.

*Description* This callout shall take the code for resetting the ECU.

4 *Description* The ECU Manager Module calls EcuM\_EnableWakeupSource to allow the system designer to

The ECU Manager module invokes EcuM\_EnableWakeupSources in the GoSleep Se-

dThe ECU Manager module shall derive the wakeup sources to be enabled (and used as the wakeupSource parameter) from the EcuMWakeupSource (see ECUC\_

<span id="page-150-2"></span>**[SWS\_EcuM\_02919] Definition of configurable interface EcuM\_GenerateRam**

The ECU Manager module invokes EcuM\_GenerateRamHash: in the Halt Sequence just before putting the ECU physically to sleep (see section [7.5.2](#page-55-0) Activities in the Halt

151 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

adjust their source accordingly.

quence (see section [7.5.1](#page-54-0) Activities in the GoSleep Sequence)

EcuM\_00152) bitfield configured for the current sleep mode.c

*Available via* EcuM\_Externals.h

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_00011](#page-26-9)

*Syntax* void EcuM\_GenerateRamHash ( void )

<span id="page-150-3"></span>*Service Name* EcuM\_GenerateRamHash

*Description* see EcuM\_CheckRamHash

*Available via* EcuM\_Externals.h

*Service ID [hex]* 0x40

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-150-0"></span>**8.5.4.2 EcuM\_GenerateRamHash**

<span id="page-150-1"></span>**[SWS\_EcuM\_02546]**

c

**Hash**

d

c

Sequence).

notify wakeup sources defined in the wakeupSource bitfield that SLEEP will be entered and to

<span id="page-151-0"></span>**8.5.4.3 EcuM\_SleepActivity**

*Service Name* EcuM\_SleepActivity

*Service ID [hex]* 0x41

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

(i.e. clock is reduced).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Syntax* void EcuM\_SleepActivity ( void )

d

c

<span id="page-151-1"></span>**[SWS\_EcuM\_02928] Definition of configurable interface EcuM\_SleepActivity**

*Description* This callout is invoked periodically in all reduced clock sleep modes. It is explicitely allowed to

The ECU Manager module invokes EcuM\_SleepActivity periodically during the Poll Sequence (see section [7.5.3](#page-56-0) Activities in the Poll Sequence) if the MCU is not halted

Note: If called from the Poll sequence the EcuMcalls this callout functions in a blocking loop at maximum frequency. The callout implementation must ensure by other means if callout code shall be executed with a lower period. The integrator may choose any method to control this, e.g. with the help of OS counters, OS alarms, or Gpt timers.

152 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

end of the sleep state to the ECU State Manager.

<span id="page-151-2"></span>poll wakeup sources from this callout and to call wakeup notification functions to indicate the

*Upstream requirements:* [SRS\\_ModeMgm\\_00002,](#page-24-2) [SRS\\_ModeMgm\\_00020](#page-27-4)

<span id="page-152-0"></span>**8.5.4.4 EcuM\_StartCheckWakeup**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_StartCheckWakeup (

*Service Name* EcuM\_StartCheckWakeup

*Service ID [hex]* 0x4F

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-152-1"></span>**8.5.4.5 EcuM\_CheckWakeupHook**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_CheckWakeupHook (

)

*Parameters (in)* wakeupSource –

*Service Name* EcuM\_CheckWakeupHook

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

**Wakeup**

d

c

**Hook**

d

<span id="page-152-2"></span>**[SWS\_EcuM\_04096] Definition of configurable interface EcuM\_StartCheck**

<span id="page-152-5"></span>[EcuM\\_WakeupSourceType](#page-112-3) WakeupSource

*Parameters (in)* WakeupSource For this wakeup source the corresponding CheckWakeupTimer

*Description* This API is called by the ECU Firmware to start the CheckWakeupTimer for the corresponding

<span id="page-152-3"></span>**[SWS\_EcuM\_91006] Definition of configurable interface EcuM\_CheckWakeup**

5

153 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-152-4"></span>[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

shall be started.

WakeupSource. If EcuMCheckWakeupTimeout > 0 the CheckWakeupTimer for the Wakeup Source is started. If EcuMCheckWakeupTimeout <= 0 the API call is ignored by the EcuM.

4

Note: The callout function EcuM\_CheckWakeupHook was named EcuM\_CheckWakeup in former specifications of the EcuM (was SWS\_EcuM\_02929). For R21-11 the previous callout EcuM\_CheckWakeup was changed to a real function of the EcuM (with the same name), which now calls the callout

Note: The [EcuM\\_CheckWakeupHook](#page-152-4) function is implemented by the integrator code to call the corresponding <driver module >\_CheckWakeup of the given wakeup source. Within the callout [EcuM\\_CheckWakeupHook](#page-152-4) the following functions may be called in

• Call [EcuM\\_StartCheckWakeup](#page-152-5) with the given wakeup source to start the CheckWakeupTimer. A running CheckWakeupTimer shall prevent a shutdown of the ECU before the wakeup sources has been checked by the corresponding

• Call <driver module>\_CheckWakeup of the driver module (e.g. CanTrcv) which is

dIf [EcuM\\_SetWakeupEvent](#page-139-6) is called by the driver module for the corresponding

<span id="page-153-1"></span>**[SWS\_EcuM\_02921] Definition of configurable interface EcuM\_CheckRamHash**

<span id="page-153-3"></span>5

154 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Description* This callout is called by the EcuM to poll a wakeup source.

driver module (e.g. CanTrcv) for a pending wakeup.

wakeup source, then the CheckWakeupTimer shall be cancelled.c

assigned to the given wakeup source

*Upstream requirements:* [SRS\\_ModeMgm\\_00018](#page-26-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_00001](#page-24-0)

*Syntax* uint8 EcuM\_CheckRamHash ( void )

*Service Name* EcuM\_CheckRamHash

*Service ID [hex]* 0x43

*Sync/Async* Synchronous

<span id="page-153-0"></span>**8.5.4.6 EcuM\_CheckRamHash**

*Available via* EcuM\_Externals.h

EcuM\_CheckWakeupHook.

the given order:

<span id="page-153-2"></span>**[SWS\_EcuM\_04098]**

d

c

4

*Description* This callout is intended to provide a RAM integrity test. The goal of this test is to ensure that

M(s): this API will be called by the Master-EcuM only.

Sequence (see section [7.5.5](#page-58-1) Activities in the WakeupRestart Sequence)

[ErrorHook](#page-142-5) with the parameter ECUM\_E\_RAM\_CHECK\_FAILED .c

See also section [7.5.2](#page-55-0) Activities in the Halt Sequence.

The ECU Manager module invokes EcuM\_CheckRamHash early in the WakeupRestart

dWhen the RAM check fails on wakeup the ECU Manager module shall invoke [EcuM\\_-](#page-142-5)

<span id="page-154-2"></span>**[SWS\_EcuM\_02922] Definition of configurable interface EcuM\_DisableWakeup**

<span id="page-154-3"></span>5

155 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

else: RAM integrity test passed

after a long SLEEP duration, RAM contents is still consistent. The check does not need to be exhaustive since this would consume quite some processing time during wakeups. A well designed check will execute quickly and detect RAM integrity defects with a sufficient probability. This specification does not make any assumption about the algorithm chosen for a particular ECU. The areas of RAM which will be checked have to be chosen carefully. It depends on the check algorithm itself and the task structure. Stack contents of the task executing the RAM check e.g. very likely cannot be checked. It is good practice to have the hash generation and checking in the same task and that this task is not preemptible and that there is only little activity between hash generation and hash check. The RAM check itself is provided by the system designer. In case of applied multi core and existence of Satellite-Ecu

*Return value* uint8 0: RAM integrity test failed

*Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-24-5)

<span id="page-154-0"></span>**8.5.4.7 EcuM\_DisableWakeupSources**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Service Name* EcuM\_DisableWakeupSources

)

*Service ID [hex]* 0x44

*Sync/Async* Synchronous

*Syntax* void EcuM\_DisableWakeupSources (

<span id="page-154-1"></span>**[SWS\_EcuM\_02987]**

**Sources**

d

c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

4

*Description* The ECU Manager Module calls EcuM\_DisableWakeupSources to set the wakeup source(s)

The ECU Manager module invokes EcuM\_DisableWakeupSources in the Wakeup

dThe ECU Manager module shall derive the wakeup sources to be disabled (and used as the wakeupSource parameter) from the internal pending events variable (NOT operation). The integration code used for this callout must determine which wakeup sources

<span id="page-155-1"></span>**[SWS\_EcuM\_02923] Definition of configurable interface EcuM\_AL\_DriverRestart** *Upstream requirements:* [SRS\\_BSW\\_00101,](#page-23-11) [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00020](#page-27-4)

*Description* This callout shall provide driver initialization and other hardware-related startup activities in the

156 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Restart Sequence (see section [7.5.5](#page-58-1) Activities in the WakeupRestart Sequence)

*Upstream requirements:* [SRS\\_ModeMgm\\_00003,](#page-25-1) [SRS\\_ModeMgm\\_00004](#page-25-3)

defined in the wakeupSource bitfield so that they are not able to wake the ECU up.

*Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-155-0"></span>**8.5.4.8 EcuM\_AL\_DriverRestart**

*Service Name* EcuM\_AL\_DriverRestart

*Service ID [hex]* 0x45

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

*Syntax* void EcuM\_AL\_DriverRestart ( void )

<span id="page-155-3"></span>wakeup case.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-155-2"></span>**[SWS\_EcuM\_04084]**

must be disabled.c

c

d

c

*Parameters (in)* wakeupSource –

The ECU Manager module invokes EcuM\_EcuM\_AL\_DriverRestart in the Wakeup

The ECU Manager module Configuration Tool shall generate a default implementation of the EcuM\_AL\_DriverRestart callout from the sequence of modules defined in the EcuMDriverRestartList configuration container (see ECUC\_EcuM\_00115). See also

<span id="page-156-2"></span>**[SWS\_EcuM\_02924] Definition of configurable interface EcuM\_StartWakeup**

<span id="page-156-3"></span>[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

*Description* The callout shall start the given wakeup source(s) so that they are ready to perform wakeup

The EcuM Manager module invokes EcuM\_StartWakeupSources in the WakeupValidation Sequence (see section [7.6.4](#page-65-0) Activities in the WakeupValidation Sequence).

157 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Restart Sequence (see section [7.5.5](#page-58-1) Activities in the WakeupRestart Sequence)

[\[SWS\\_EcuM\\_02561\]](#page-45-0), [\[SWS\\_EcuM\\_02559\]](#page-44-1) and [\[SWS\\_EcuM\\_02730\]](#page-44-2).

<span id="page-156-0"></span>**8.5.5 Callouts from the UP Phase**

**Sources**

d

c

<span id="page-156-1"></span>**8.5.5.1 EcuM\_StartWakeupSources**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_StartWakeupSources (

*Service Name* EcuM\_StartWakeupSources

)

*Parameters (in)* wakeupSource –

validation.

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-157-0"></span>**8.5.5.2 EcuM\_CheckValidation**

d

c

**Sources**

d

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_CheckValidation (

)

*Parameters (in)* wakeupSource –

*Service Name* EcuM\_CheckValidation

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EcuM\_Externals.h

<span id="page-157-1"></span>**8.5.5.3 EcuM\_StopWakeupSources**

*Upstream requirements:* [SRS\\_ModeMgm\\_00003](#page-25-1)

*Syntax* void EcuM\_StopWakeupSources (

*Service Name* EcuM\_StopWakeupSources

)

*Parameters (in)* wakeupSource –

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-157-2"></span>**[SWS\_EcuM\_02925] Definition of configurable interface EcuM\_CheckValidation**

[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

*Description* This callout is called by the EcuM to validate a wakeup source. If a valid wakeup has been

The EcuM Manager module invokes EcuM\_CheckValidation in the WakeupValidation

<span id="page-157-3"></span>**[SWS\_EcuM\_02926] Definition of configurable interface EcuM\_StopWakeup**

5

158 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Sequence (see section [7.6.4](#page-65-0) Activities in the WakeupValidation Sequence).

<span id="page-157-4"></span>[EcuM\\_WakeupSourceType](#page-112-3) wakeupSource

detected, it shall be reported to EcuM via EcuM\_ValidateWakeupEvent().

4

The EcuM Manager module invokes EcuM\_StopWakeupSources in the WakeupValidation Sequence (see section [7.6.4](#page-65-0) Activities in the WakeupValidation Sequence).

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-158-2"></span>**[SWS\_EcuM\_02837] Definition of scheduled function EcuM\_MainFunction**

*Description* The purpose of this service is to implement all activities of the ECU State Manager while the

• The function will perform wakeup validation (see 7.8 Wakeup Validation Protocol).

• As a rule of thumb, the period of this function should be approximately half as

EcuM\_MainFunction should not be called from tasks that may invoke runnable entities.

159 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Description* The callout shall stop the given wakeup source(s) after unsuccessful wakeup validation.

*Return value* None

c

d

c

*Available via* EcuM\_Externals.h

<span id="page-158-0"></span>**8.6 Scheduled Functions**

<span id="page-158-1"></span>**8.6.1 EcuM\_MainFunction**

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-23-15)

*Syntax* void EcuM\_MainFunction ( void )

<span id="page-158-3"></span>OS is up and running.

long as the shortest validation timeout.

To determine the period, the system designer should consider:

The shortest validation timeout typically should limit the period.

*Service Name* EcuM\_MainFunction

*Service ID [hex]* 0x18

*Available via* SchM\_EcuM.h

<span id="page-159-0"></span>**8.7 Expected Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-23-7)

the module.

**M**

d

c

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-159-1"></span>**[SWS\_EcuM\_02858] Definition of mandatory interfaces required by module Ecu**

BswM\_EcuM\_CurrentWakeup BswM\_EcuM.h Function called by EcuM to indicate the current state

of a wakeup source.

partial network cluster.

channel.

if supported.

that core.

called.

wakeup source shall be started.

wakeup source shall be stopped.

events reported by BSW-modules.

Scheduler part of the RTE of the core on which it is called. This service releases all system resources allocated by the Basic Software Scheduler part on

system resources used by the Basic Software Scheduler part of the RTE for the core on which it is

BswM\_Deinit BswM.h Deinitializes the BSW Mode Manager.

BswM\_Init BswM.h Initializes the BSW Mode Manager.

CanSM\_StartWakeupSource CanSM.h This function shall be called by EcuM when a

CanSM\_StopWakeupSource CanSM.h This function shall be called by EcuM when a

ComM\_EcuM\_PNCWakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

ComM\_EcuM\_WakeUpIndication ComM\_EcuM.h Notification of a wake up on the corresponding

Dem\_PreInit Dem.h Initializes the internal states necessary to process

Mcu\_GetResetReason Mcu.h The service reads the reset type from the hardware,

SchM\_Deinit Rte\_Main.h SchM\_Deinit is used to finalize Basic Software

SchM\_Init Rte\_Main.h SchM\_Init is intended to allocate and initialize

160 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Dem\_Init Dem.h Initializes or reinitializes this module.

Mcu\_Init Mcu.h This service initializes the MCU driver. Mcu\_PerformReset Mcu.h The service performs a microcontroller reset. Mcu\_SetMode Mcu.h This service activates the MCU power modes.

Dem\_Shutdown Dem.h Shuts down this module.

GetResource Os.h –

ReleaseResource Os.h –

ShutdownOS Os.h – StartOS Os.h –

software or is a part of the IO Hardware Abstraction.

shut down. Allowed at TASK level and ISR level and also internally by the OS. The function will never return. The function will force other cores into a

OS(). The function starts the core specified by the parameter CoreID. The OUT parameter allows the caller to check whether the operation was successful or not. If a core is started by means of this function StartOS shall be called on the core.

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-160-1"></span>**[SWS\_EcuM\_02859] Definition of optional interfaces requested by module EcuM**

Adc\_Init Adc.h Initializes the ADC hardware units and driver.

Det\_Init Det.h Service to initialize the Default Error Tracer. Det\_ReportError Det.h Service to report development errors.

Can\_Init Can.h This function initializes the module. CanTrcv\_Init CanTrcv.h Initializes the CanTrcv module.

Eth\_Init Eth.h Initializes the Ethernet Driver EthSwt\_Init EthSwt.h Initializes the Ethernet Switch Driver EthTrcv\_Init EthTrcv.h Initializes the Ethernet Transceiver Driver

Fls\_Init Fls.h Initializes the Flash Driver.

Gpt\_Init Gpt.h Initializes the GPT driver. Icu\_Init Icu.h This function initializes the driver.

Lin\_Init Lin.h Initializes the LIN module.

Ocu\_Init Ocu.h Service for OCU initialization. Port\_Init Port.h Initializes the Port Driver module. Pwm\_Init Pwm.h Service for PWM initialization.

Spi\_Init Spi.h Service for SPI initialization.

Wdg\_Init Wdg.h Initializes the module.

FrTrcv\_Init FrTrcv.h This service initializes the FrTrcv.

GetCoreID Os.h The function returns a unique core identifier.

IoHwAb\_Init<Init\_Id> IoHwAb.h Initializes either all the IO Hardware Abstraction

LinTrcv\_Init LinTrcv.h Initializes the Lin Transceiver Driver module.

ShutdownAllCores Os.h After this service the OS on all AUTOSAR cores is

StartCore Os.h It is not supported to call this function after Start

WdgM\_PerformReset WdgM.h Instructs the Watchdog Manager to cause a

161 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

shutdown.

watchdog reset.

Fr\_Init Fr.h Initializes the Fr.

*API Function Header File Description*

<span id="page-160-0"></span>**8.7.1 Optional Interfaces**

of the module.

d

c

<span id="page-161-0"></span>**8.7.2 Configurable interfaces**

**M\_<x>**

d

c

<span id="page-161-1"></span>**8.7.2.1 Callbacks from the STARTUP phase**

*Service Name* EcuM\_AL\_DriverInitBswM\_<x>

*Service ID [hex]* 0x28

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EcuM.h

<span id="page-161-3"></span>**[SWS\_EcuM\_04114]**

ager module over the VFB.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EcuM\_AL\_DriverInitBswM\_<x> ( void )

ECUC\_EcuM\_00226). See also [\[SWS\\_EcuM\\_04142\]](#page-46-2).

<span id="page-161-2"></span>**8.8 Specification of the Port Interfaces**

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00020](#page-27-4)

<span id="page-161-4"></span>**[SWS\_EcuM\_91001] Definition of callback function EcuM\_AL\_DriverInitBsw**

*Description* This callback shall provide BSW module initializations to be called by the BSW Mode Manager.

The EcuM\_AL\_DriverInitBswM\_<x> callbacks are called by the BSW Mode Manager during initialization. The ECU Manager module configuration tool must generate a default implementation of the EcuM\_AL\_DriverInitBswM\_<x> callbacks from the sequence of modules defined in the EcuMDriverInitListBswM configuration container (see

dEcuM\_AL\_DriverInitBswM\_<x> is generated for every configured EcuMDriverInitList BswM. The name of the generated functions shall be EcuM\_AL\_DriverInitBswM\_<x>, where <x> represents the short name of the EcuMDriverInitListBswM container.c

This chapter specifies the port interfaces and ports needed to access the ECU Man-

162 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* [SRS\\_ModeMgm\\_00001,](#page-24-0) [SRS\\_ModeMgm\\_00020](#page-27-4)

<span id="page-162-0"></span>**8.8.1 Ports and Port Interface for EcuM\_ShutdownTarget Interface**

The EcuM\_ShutdownTarget client-server interface allows an SW-C to select a shutdown target which will be respected during the next shutdown phase. Note that the ECU Manager module does not offer a port interface to allow a SW-C to initiate shut-

<span id="page-162-3"></span>**[SWS\_EcuM\_03011] Definition of ClientServerInterface EcuM\_ShutdownTarget**

<span id="page-162-6"></span><span id="page-162-5"></span><span id="page-162-4"></span>1 E\_NOT\_OK Operation failed

*Comment* The shutdown target of the previous shutdown

*Comment* The sleep mode (if target is ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the

reset mechanism (if target is ECUM\_SHUTDOWN\_TARGET\_RESET) of the

*Upstream requirements:* [SRS\\_ModeMgm\\_00012,](#page-26-1) [SRS\\_ModeMgm\\_00023](#page-27-0)

*Comment* A SW-C can select a shutdown target using this interface

*Comment* Returns the shutdown target of the previous shutdown

shutdownTarget

*Direction* OUT

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

*Variation* – shutdownMode

*Possible Errors* 0 E\_OK Operation successful

*Type* [EcuM\\_ShutdownTargetType](#page-176-2)

*Type* [EcuM\\_ShutdownModeType](#page-176-3)

shutdown

*Comment* Returns the selected shutdown cause as set by the operation SelectShutdownCause.

5

163 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-162-1"></span>**8.8.1.1 General Approach**

<span id="page-162-2"></span>**8.8.1.2 Service Interfaces**

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Operation* GetShutdownCause

*Mapped to API* [EcuM\\_GetShutdownCause](#page-127-2)

*Parameters*

*Name* EcuM\_ShutdownTarget

*Operation* GetLastShutdownTarget

*Mapped to API* [EcuM\\_GetLastShutdownTarget](#page-125-4)

down, however.

d

4

*Comment* The selected cause of the next shutdown

*Comment* Returns the currently selected shutdown target for the next shutdown as set by the operation

*Comment* The shutdown target of the next shutdown

*Comment* The sleep mode (if target is ECUM\_SHUTDOWN\_TARGET\_SLEEP) or the

reset mechanism (if target is ECUM\_SHUTDOWN\_TARGET\_RESET) of the

*Type* [EcuM\\_ShutdownCauseType](#page-175-3)

*Type* [EcuM\\_ShutdownTargetType](#page-176-2)

*Type* [EcuM\\_ShutdownModeType](#page-176-3)

shutdown

*Type* [EcuM\\_ShutdownCauseType](#page-175-3)

*Comment* The selected shutdown cause

*Comment* The SW-C selects the cause corresponding to the next shutdown target

*Type* [EcuM\\_ShutdownTargetType](#page-176-2)

5

164 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Variation* –

*Parameters*

*Parameters*

*Operation* SelectShutdownCause

*Operation* SelectShutdownTarget

*Mapped to API* [EcuM\\_SelectShutdownTarget](#page-123-5)

*Mapped to API* [EcuM\\_SelectShutdownCause](#page-126-5)

*Operation* GetShutdownTarget

*Mapped to API* [EcuM\\_GetShutdownTarget](#page-124-3)

*Parameters*

*Parameters*

shutdownCause

*Direction* OUT

SelectShutdownTarget.

shutdownTarget

*Direction* OUT

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

shutdownCause

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

shutdownTarget

*Direction* IN

*Variation* – shutdownMode

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

4

dThe shutdownMode parameter shall determine the specific sleep or reset mode (see ECUC\_EcuM\_00132) relevant to SelectShutdownTarget, GetShutdownTarget and GetLastShutdownTarget. The ECU Manager module shall only use the shutdown Mode parameter is if the shutdownTarget parameter is equal to ECUM\_SHUTDOWN\_ TARGET\_SLEEP or ECUM\_SHUTDOWN\_TARGET\_RESET, otherwise it shall be ig-

A SW-C that wants to select a boot target must require the client-server interface Ecu

<span id="page-164-4"></span>**[SWS\_EcuM\_03012] Definition of ClientServerInterface EcuM\_BootTarget**

*Comment* A SW-C that wants to select a boot target must use the client-server interface EcuM\_Boot

<span id="page-164-5"></span>5

165 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Comment* The identfier of a sleep mode (if shutdownTarget is ECUM\_SHUTDOWN\_

TARGET\_SLEEP) or a reset mechanism (if shutdownTarget is ECUM\_ SHUTDOWN\_TARGET\_RESET) as defined by configuration.

*Comment* The selected shutdown cause

*Type* [EcuM\\_ShutdownModeType](#page-176-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00012,](#page-26-1) [SRS\\_ModeMgm\\_00023](#page-27-0)

*Variation* – shutdownMode

*Direction* IN

*Variation* –

<span id="page-164-0"></span>**8.8.2 Port Interface for EcuM\_BootTarget Interface**

[E\\_NOT\\_OK](#page-162-5)

*Possible Errors* [E\\_OK](#page-162-4)

<span id="page-164-3"></span>**[SWS\_EcuM\_02979]**

<span id="page-164-1"></span>**8.8.2.1 General Approach**

<span id="page-164-2"></span>**8.8.2.2 Service Interfaces**

*Name* EcuM\_BootTarget

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

Target.

c

nored.c

M\_BootTarget.

d

<span id="page-165-3"></span><span id="page-165-2"></span>4

1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Type* [EcuM\\_BootTargetType](#page-175-5)

*Type* [EcuM\\_BootTargetType](#page-175-5)

*Comment* The selected boot target

A SW-C that wants to use an alarm clock must require the client-server interface Ecu M\_AlarmClock. The EcuM\_AlarmClock interface uses port-defined argument values to identify the user that manages its alarm clock. See [SWS\_Rte\_1350] in the Specifi-

166 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Comment* The currently selected boot target

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-165-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-165-2)

<span id="page-165-1"></span>**8.8.3.1 General Approach**

*Operation* SelectBootTarget *Comment* Selects a boot target *Mapped to API* [EcuM\\_SelectBootTarget](#page-137-4)

*Parameters*

*Parameters*

c

*Operation* GetBootTarget

*Mapped to API* [EcuM\\_GetBootTarget](#page-138-3)

*Comment* Returns the current boot target

target

target

*Direction* OUT

*Variation* –

*Direction* IN

*Variation* –

<span id="page-165-0"></span>**8.8.3 Port Interface for EcuM\_AlarmClock Interface**

cation of RTE [\[2\]](#page-17-4) for a description of port-defined argument values.

[E\\_NOT\\_OK](#page-165-3)

<span id="page-166-6"></span><span id="page-166-4"></span><span id="page-166-3"></span>An earlier alarm is already set

<span id="page-166-0"></span>**8.8.3.2 Service Interfaces**

*Name* EcuM\_AlarmClock

*Operation* AbortWakeupAlarm

*Operation* SetAbsWakeupAlarm

*Mapped to API* [EcuM\\_SetAbsWakeupAlarm](#page-133-4)

time

*Mapped to API* [EcuM\\_AbortWakeupAlarm](#page-134-5)

*IsService* true

*Variation* – *Possible Errors* [E\\_OK](#page-166-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-166-2)

*Operation* SetClock

*Variation* –

*Parameters*

*Mapped to API* [EcuM\\_SetClock](#page-136-4)

*Parameters*

*Possible Errors*

<span id="page-166-7"></span>Clock.

d

<span id="page-166-1"></span>**[SWS\_EcuM\_04105] Definition of ClientServerInterface EcuM\_AlarmClock**

*Comment* A SW-C that wants to use an alarm clock must use the client-server interface EcuM\_Alarm

<span id="page-166-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

5 ECUM\_E\_NOT\_ACTIVE No active alarm found

4 ECUM\_E\_PAST The desired point in time has already passed

*Comment* Absolute time in seconds. Note that, absolute alarms use knowledge of the

*Upstream requirements:* [SRS\\_ModeMgm\\_00016,](#page-26-4) [SRS\\_ModeMgm\\_00014](#page-26-5)

*Variation* {ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == True

<span id="page-166-5"></span>3 ECUM\_E\_EARLIER\_ ACTIVE

*Comment* Aborts the wakeup alarm previously set by this user

[ECUM\\_E\\_NOT\\_ACTIVE](#page-166-4)

*Comment* Sets the user's wakeup alarm to an absolute point in time

*Direction* IN

*Variation* –

[ECUM\\_E\\_PAST](#page-166-6)

*Comment* Sets the EcuM clock time to the provided value

*Direction* IN

time

[E\\_NOT\\_OK](#page-166-3)

*Type* [EcuM\\_TimeType](#page-175-4)

[ECUM\\_E\\_EARLIER\\_ACTIVE](#page-166-5)

*Type* [EcuM\\_TimeType](#page-175-4)

5

167 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

current time

[E\\_NOT\\_OK](#page-166-3)

4 *Comment* Absolute time in seconds since battery connect

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-166-3)

<span id="page-167-0"></span>**8.8.4 Port Interface for EcuM\_Time Interface**

*Comment* Sets a user's wakeup alarm relative to the current point in time

*Type* [EcuM\\_TimeType](#page-175-4)

[ECUM\\_E\\_EARLIER\\_ACTIVE](#page-166-5)

The EcuM\_Time service does not have any specific data types.

<span id="page-167-4"></span>**[SWS\_EcuM\_04109] Definition of ClientServerInterface EcuM\_Time**

*Upstream requirements:* [SRS\\_ModeMgm\\_00015,](#page-26-10) [SRS\\_ModeMgm\\_00017](#page-26-3)

*Comment* Relative time from now in seconds

A SW-C that wants to use the time functionality of the EucM must require the client-

<span id="page-167-5"></span>5

168 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[E\\_NOT\\_OK](#page-166-3)

*Possible Errors* [E\\_OK](#page-166-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-166-2)

<span id="page-167-1"></span>**8.8.4.1 General Approach**

server interface EcuM\_Time.

<span id="page-167-3"></span>**8.8.4.3 Service Interfaces**

*Name* EcuM\_Time

*Comment* – *IsService* true

<span id="page-167-2"></span>**8.8.4.2 Data Types**

*Parameters*

c

d

*Operation* SetRelWakeupAlarm

*Mapped to API* [EcuM\\_SetRelWakeupAlarm](#page-132-5)

time

<span id="page-168-3"></span><span id="page-168-2"></span>4

1 E\_NOT\_OK Operation failed

*Comment* Returns the current value of the EcuM clock (i.e. the time in seconds since battery connect)

*Comment* Absolute time in seconds since battery connect

*Comment* Returns the current value of the master alarm clock (the minimum absolute time of all user

*Comment* Absolute time in seconds for next wakeup. 0xFFFFFFFF means no active

*Possible Errors* 0 E\_OK Operation successful

*Type* [EcuM\\_TimeType](#page-175-4)

*Type* [EcuM\\_TimeType](#page-175-4)

alarm.

*Direction* OUT

*Variation* –

<span id="page-168-0"></span>**8.8.5 Port Interface for EcuM\_StateRequest Interface**

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009](#page-26-8)

tionalities when the container EcuMModeHandling (see 10.2.1) is available:

dThe ECU State Manager module shall provide System Services for the following func-

169 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[E\\_NOT\\_OK](#page-168-3)

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-168-3)

alarm clocks)

*Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-168-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-168-2)

<span id="page-168-1"></span>**[SWS\_EcuM\_04130]**

• requesting RUN

• releasing RUN

• requesting POST\_RUN

• releasing POST\_RUN

*Operation* GetWakeupTime

*Mapped to API* [EcuM\\_GetWakeupTime](#page-136-5)

time

*Parameters*

*Parameters*

c

*Operation* GetCurrentTime

*Mapped to API* [EcuM\\_GetCurrentTime](#page-135-2)

time

c

d

<span id="page-169-0"></span>**8.8.5.1 General Approach**

<span id="page-169-1"></span>**8.8.5.2 Data Types**

<span id="page-169-2"></span>**8.8.5.3 Service Interfaces**

*Name* EcuM\_StateRequest

*Operation* ReleasePOSTRUN

*Operation* ReleaseRUN

*Mapped to API* [EcuM\\_ReleaseRUN](#page-120-4)

*Mapped to API* [EcuM\\_ReleasePOST\\_RUN](#page-122-3)

*IsService* true *Variation* –

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-169-4)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-169-4)

No data types are needed for this interface.

<span id="page-169-6"></span>[00011](#page-26-9)

*Comment* Interface to request a specific ECU state

[E\\_NOT\\_OK](#page-169-5)

[E\\_NOT\\_OK](#page-169-5)

*Possible Errors* 0 E\_OK Operation successful

A SW-C which needs to keep the ECU alive or needs to execute any operations before the ECU is shut down shall require the client-server interface EcuM\_StateRequest. This interface uses port-defined argument values to identify the user that requests

modes. See [SWS\_Rte\_1350] for a description of port-defined argument values.

<span id="page-169-3"></span>**[SWS\_EcuM\_04131] Definition of ClientServerInterface EcuM\_StateRequest** *Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

<span id="page-169-5"></span><span id="page-169-4"></span>1 E\_NOT\_OK Operation failed

170 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Operation* RequestPOSTRUN

*Operation* RequestRUN

<span id="page-170-1"></span>**8.8.6.1 General Approach**

<span id="page-170-2"></span>**[SWS\_EcuM\_04132]**

• STARTUP

• POST\_RUN

• SHUTDOWN

<span id="page-170-3"></span>**[SWS\_EcuM\_04133]**

mode change occurs.

• RUN

• SLEEP

c

*Mapped to API* [EcuM\\_RequestRUN](#page-119-3)

*Mapped to API* [EcuM\\_RequestPOST\\_RUN](#page-121-4)

[E\\_NOT\\_OK](#page-169-5)

[E\\_NOT\\_OK](#page-169-5)

<span id="page-170-0"></span>**8.8.6 Port Interface for EcuM\_CurrentMode Interface**

tions modes are completely handled by the application itself.

*Upstream requirements:* [SRS\\_ModeMgm\\_00021](#page-27-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_00008,](#page-25-5) [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_-](#page-26-8)

dThe mode port of the ECU State Manager module shall declare the following modes:

This definition is a simplified view of ECU Modes that applications do need to know. It does not restrict or limit in any way how application modes could be defined. Applica-

dMode changes shall be notified to SW-Cs through the RTE mode ports when the

171 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[00009,](#page-26-8) [SRS\\_ModeMgm\\_00011](#page-26-9)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-169-4)

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-169-4)

c

This specification assumes that the port name is currentMode and that the direct API

where mode is the new mode to be notified. The value range is specified by the previ-

A SW-C which wants to be notified of mode changes should require the mode switch

The mode declaration group EcuM\_Mode represents the modes of the ECU State

*Upstream requirements:* [SRS\\_ModeMgm\\_00008,](#page-25-5) [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_-](#page-26-8) [00009,](#page-26-8) [SRS\\_ModeMgm\\_00011,](#page-26-9) [SRS\\_BSW\\_00307](#page-23-16)

> <span id="page-171-3"></span>POST\_RUN – RUN – SHUTDOWN – SLEEP –

> <span id="page-171-2"></span>STARTUP –

172 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-171-1"></span>**[SWS\_EcuM\_04107] Definition of ModeDeclarationGroup EcuM\_Mode**

of RTE will be used. Under these conditions mode changes signaled by invoking

Rte\_StatusType Rte\_Switch\_currentMode\_currentMode(

ous requirement. The return value shall be ignored.

Manager module that will be notified to the SW-Cs.

{ STARTUP, RUN, POST\_RUN, SLEEP, SHUTDOWN }

ModeDeclarationGroup EcuM\_Mode {

*Name* EcuM\_Mode

*Initial mode* [STARTUP](#page-171-2)

*On transition value* –

*Description* –

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER

Rte\_ModeType\_EcuM\_Mode mode)

interface EcuM\_CurrentMode.c

<span id="page-171-0"></span>**8.8.6.2 Data Types**

initialMode = STARTUP

};

d

*Modes*

c

<span id="page-172-0"></span>**8.8.6.3 Service Interfaces**

*Name* EcuM\_CurrentMode

*IsService* true *Variation* –

*Comment* Interface to read the current ECU mode

<span id="page-172-1"></span>**8.8.7 Definition of the ECU Manager Service**

required these ECU Manager module ports from the RTE.

*Upstream requirements:* [SRS\\_ModeMgm\\_00012,](#page-26-1) [SRS\\_ModeMgm\\_00023](#page-27-0)

*Kind* ProvidedPort *Interface* [EcuM\\_ShutdownTarget](#page-162-6)

MFlexUser.SHORT-NAME)}

does not depend on these definitions.

The EcuM provides the following ports:

*Name* ShutdownTarget\_{UserName}

target.

**module EcuM**

d

c

d

c

<span id="page-172-2"></span>**[SWS\_EcuM\_04108] Definition of ModeSwitchInterface EcuM\_CurrentMode**

<span id="page-172-4"></span>[00009,](#page-26-8) [SRS\\_ModeMgm\\_00011](#page-26-9)

*ModeGroup* currentMode [EcuM\\_Mode](#page-171-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00008,](#page-25-5) [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_-](#page-26-8)

This section provides guidance on the definition of the ECU Manager module Service. Note that these definitions can only be completed during ECU configuration (since certain ECU Manager module configuration parameters determine the number of ports provided by the ECU Manager module service). Also note a SW-C's implementation

In an AUTOSAR system, there are ports both above and below the RTE. The ECU Manager module service description defines ports provided to the RTE and the descriptions of every SW-C that uses this service must contain "service ports" which

<span id="page-172-3"></span>**[SWS\_EcuM\_04111] Definition of Port ShutdownTarget\_{UserName} provided by**

*Description* Provides an interface to SW-Cs to select a new shutdown target and query the current shutdown

*Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

173 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-173-2"></span>**[SWS\_EcuM\_04110] Definition of Port BootTarget\_{UserName} provided by mod-**

*Description* Provides an interface to SW-Cs to select a new boot target and query the current boot target. *Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

<span id="page-173-1"></span>**[SWS\_EcuM\_03017] Definition of Port AlarmClock\_{UserName} provided by**

*Description* Provides to SW-Cs an alarm clock. The EcuM\_AlarmClock port uses port-defined argument values

174 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMAlarm

*Argument Value(s) Value* {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUser Config/EcuMFlexUser.value)}

**ule EcuM**

d

c

d

c

d

c

*Name* time

*Variation* –

**module EcuM**

*Upstream requirements:* [SRS\\_ModeMgm\\_00022](#page-27-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00016](#page-26-4)

*Port Defined Type* [EcuM\\_UserType](#page-174-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00015](#page-26-10)

Clock.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [EcuM\\_Time](#page-167-5)

*Description* Provides the EcuM's time service to SWCs

*Name* AlarmClock\_{UserName}

*Kind* ProvidedPort *Interface* [EcuM\\_BootTarget](#page-164-5)

*Kind* ProvidedPort *Interface* [EcuM\\_AlarmClock](#page-166-7)

*Variation* {ecuc(EcuM/EcuMFlexGeneral/EcuMAlarmClockPresent)} == true

to identify the user that manages its alarm clock.

<span id="page-173-0"></span>**[SWS\_EcuM\_04113] Definition of Port time provided by module EcuM**

MFlexUser.SHORT-NAME)}

*Name* BootTarget\_{UserName}

<span id="page-174-2"></span>**[SWS\_EcuM\_04135] Definition of Port StateRequest\_{UserName} provided by**

*Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

*Description* Provides an interface to SW-Cs to request state changes of the ECU state. The port uses

*Argument Value(s) Value* {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUser Config/EcuMFlexUser.value)} *Variation* UserName = {ecuc(EcuM/EcuMConfiguration/EcuMFlexConfiguration/EcuMFlexUserConfig/Ecu

<span id="page-174-1"></span>**[SWS\_EcuM\_04112] Definition of Port currentMode provided by module EcuM** *Upstream requirements:* [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8) [SRS\\_ModeMgm\\_-](#page-26-9)

<span id="page-174-0"></span>**[SWS\_EcuM\_91004] Definition of ImplementationDataType EcuM\_UserType**

*Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00010,](#page-26-7) [SRS\\_ModeMgm\\_00009,](#page-26-8)

175 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

port-defined argument values to identify the user.

[00011](#page-26-9)

*Kind* ProvidedPort *Interface* [EcuM\\_StateRequest](#page-169-6)

MFlexUser.SHORT-NAME)}

[00011](#page-26-9)

*Kind* ProvidedPort *Interface* [EcuM\\_CurrentMode](#page-172-4)

<span id="page-174-3"></span>[SRS\\_ModeMgm\\_00011](#page-26-9)

*Name* currentMode

The EcuM provides the following types:

*Name* EcuM\_UserType

*Available via* Rte\_EcuM\_Type.h

*Description* Unique value for each user.

*Kind* Type *Derived from* uint8

*Variation* –

*Description* – *Variation* –

*Name* StateRequest\_{UserName}

*Port Defined Type* [EcuM\\_UserType](#page-174-3)

**module EcuM**

d

c

d

c

d

c

<span id="page-175-1"></span>**[SWS\_EcuM\_04102] Definition of ImplementationDataType EcuM\_TimeType** *Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00015,](#page-26-10) [SRS\\_ModeMgm\\_00016](#page-26-4)

<span id="page-175-2"></span>**[SWS\_EcuM\_91008] Definition of ImplementationDataType EcuM\_BootTarget**

*Description* This type represents the boot targets the ECU Manager module can be configured with. The default boot target is ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER.

<span id="page-175-0"></span>**[SWS\_EcuM\_04045] Definition of ImplementationDataType EcuM\_Shutdown**

5

176 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Range* 0 No cause was set.

<span id="page-175-5"></span>0 The ECU will boot into the

1 The ECU will boot into the OEM

2 The ECU will boot into the system

<span id="page-175-3"></span>1 ECU state machine entered a

state for shutdown

application

bootloader

supplier bootloader

*Description* This data type represents the time of the ECU Manager module.

*Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00022](#page-27-3)

ECUM\_BOOT\_TARGET\_

ECUM\_BOOT\_TARGET\_ OEM\_BOOTLOADER

ECUM\_BOOT\_TARGET\_ SYS\_BOOTLOADER

*Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00023](#page-27-0)

d

c

d

c

d

**CauseType**

**Type**

*Range*

<span id="page-175-4"></span>*Name* EcuM\_TimeType

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_BootTargetType

APP

*Kind* Type *Derived from* uint8

*Variation* –

*Kind* Type *Derived from* uint8

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_ShutdownCauseType

STATE

ECUM\_CAUSE\_ UNKNOWN

ECUM\_CAUSE\_ECU\_

*Kind* Type *Derived from* uint32

*Variation* –

failure

4

*Description* This type describes the cause for a shutdown by the ECU State Manager. It can be extended by

<span id="page-176-0"></span>**[SWS\_EcuM\_04101] Definition of ImplementationDataType EcuM\_Shutdown**

<span id="page-176-3"></span>{256 + ecuc(EcuM/Ecu MConfiguration/EcuMFlex Configuration/EcuMReset Mode.EcuMResetModeId)}

{ecuc(EcuM/ Ecu MConfiguration/Ecu MCommonConfiguration/ EcuMSleepMode.Ecu MSleepModeId)}

<span id="page-176-1"></span>**[SWS\_EcuM\_04136] Definition of ImplementationDataType EcuM\_ShutdownTar-**

5

177 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-176-2"></span>0x1 –

*Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00012,](#page-26-1) [SRS\\_ModeMgm\\_00023](#page-27-0)

*Upstream requirements:* [SRS\\_BSW\\_00307,](#page-23-16) [SRS\\_ModeMgm\\_00012,](#page-26-1) [SRS\\_ModeMgm\\_00023](#page-27-0)

*Range* Configured Reset Modes

configuration.

*Variation* –

*Kind* Type *Derived from* uint16

*Variation* –

*Kind* Type *Derived from* uint8

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_ShutdownTargetType

c

d

c

d

**getType**

**ModeType**

*Available via* Rte\_EcuM\_Type.h

*Name* EcuM\_ShutdownModeType

{ecuc(EcuM/Ecu MConfiguration/EcuMFlex Configuration/EcuMReset Mode.SHORT-NAME)}

{ecuc(EcuM/Ecu MConfiguration/Ecu MCommonConfiguration/

Mode.SHORT-NAME)}

ECUM\_SHUTDOWN\_ TARGET\_SLEEP

ECUM\_SHUTDOWN\_ TARGET\_RESET

*Range* 0x0 –

*Description* This data type represents the modes of the ECU Manager module.

EcuMSleep

ECUM\_CAUSE\_WDGM 2 Watchdog Manager detected a

ECUM\_CAUSE\_DCM 3 Diagnostic Communication

AUTOSAR CP R24-11

Manager requests a shutdown due to a service request

Configured Sleep Modes

4

dIn the case of a MultiCore ECU, the EcuM AUTOSAR service (Standardized

Although the EcuM service interfaces are available on every core (see section 7.9 Multi Core for details), the EcuC allows the provided ports to be bound to the interface on a particular partition, and therefore to a particular core (see the Specification of ECU Configuration [5]) and only that port will be visible to the VFB. In the case of Multi-Core, this should be bound to the master core. SW-Cs and CDDs on the ECU that need to access EcuM Services can access the master core via the IOC as generated by the

dIn the case of a MultiCore ECU, the EcuM C-API Interfaces (Standardized Interfaces) which are used by other BSW modules shall be offered in every partition a EcuM runs

The C-API interfaces which are used by other BSW module to communicate with the EcuM are offered by every EcuM instance because every EcuM instance can do some independent actions. If BSW modules want to use the EcuM but are inside partitions that contain no own EcuM instance. These modules can use the SchM functions to

178 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

0x2 –

ECUM\_SHUTDOWN\_ TARGET\_OFF

AUTOSAR Interfaces) may be offered on one or more cores.c

*Description* – *Variation* –

<span id="page-177-0"></span>**[SWS\_EcuM\_04094]**

<span id="page-177-1"></span>**[SWS\_EcuM\_04095]**

cross partition boundaries.

c

RTE.

in.c

*Available via* Rte\_EcuM\_Type.h

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-24-4)

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-24-4)

Sequence charts showing the behavior of the ECU Manager module in various states are contained in the flow of the specification text. The following list shows all sequence

The Wake-up Sequences show how a number of modules cooperate to put the ECU into a sleep state to be able to wake up and startup the ECU when a wake up event

The General Purpose Timer (GPT) is one of the possible wake up sources. Usually the GPT is started before the ECU is put to sleep and the hardware timer causes an interrupt when it expires. The interrupt wakes the microcontroller, and executes the interrupt handler in the GPT module. It informs the ECU State Manager module that a GPT wake up has occurred. In order to distinguish different GPT channels that caused the wake up, the integrator can assign a different wake up source identifier to each

179 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

GPT channel. Figure [9.1](#page-179-0) shows the corresponding sequence of calls.

<span id="page-178-0"></span>**9 Sequence Charts**

charts presented in this specification.

• Figure [7.3](#page-35-3) - STARTUP Phase

• Figure [7.4](#page-38-0) - StartPreOS Sequence

• Figure [7.5](#page-41-2) - StartPostOS Sequence

• Figure [7.7](#page-46-4) - SHUTDOWN Phase

• Figure [7.8](#page-49-0) - OffPreOS Sequence

• Figure [7.9](#page-51-2) - OffPostOS Sequence

• Figure [7.11](#page-54-4) - GoSleep Sequence

• Figure [7.14](#page-60-1) - WakeupRestart Sequence

• Figure [7.16](#page-66-0) - The WakeupValidation Sequence

• Figure [7.10](#page-53-0) - SLEEP Phase

• Figure [7.12](#page-56-2) - Halt Sequence

• Figure [7.13](#page-57-1) - Poll Sequence

<span id="page-178-2"></span>**9.2 Wakeup Sequences**

<span id="page-178-3"></span>**9.2.1 GPT Wakeup Sequences**

has occurred.

<span id="page-178-1"></span>**9.1 State Sequences**

«module» Gpt

Integration Code «Peripheral»

 

HALT

 

 

 

 -  -

«module» Os

-

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

ReleaseResource()

GPT for wake ups as shown in Figure [9.2](#page-180-0) .

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

EcuM\_DisableWakeupSources()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

 

Gpt\_StartTimer(Gpt\_ChannelType, Gpt\_ValueType)

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

 

"#

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

<span id="page-179-0"></span> 

**Figure 9.1: GPT wake up by interrupt**

If the GPT hardware is capable of latching timer overruns, it is also possible to poll the

180 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Gpt\_DisableWakeup()

Gpt\_DisableWakeup(Gpt\_ChannelType)

Gpt\_SetMode(Gpt\_ModeType)

 

 

!

 - !

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

SLEEP

WAKEUP I

«module» Mcu

AUTOSAR CP R24-11

   -

Return from interrupt()

Wakeup interrupt()

!

GPT Hardware

«module» Gpt

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Os

Integration Code «module»

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

EnableAllInterrupts()

DisableAllInterrupts()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

SLEEP

loop WHILE no pending/validated events

EcuM\_SleepActivity()

opt Wakeup detected

WAKEUP I

 -

Gpt\_CheckWakeup(EcuM\_WakeupSourceType)

Gpt\_SetMode(Gpt\_ModeType)

Gpt\_EnableWakeup(Gpt\_ChannelType)

Gpt\_StartTimer(Gpt\_ChannelType, Gpt\_ValueType)

" -  -

**Figure 9.2: GPT wake up by polling**

181 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Gpt\_DisableWakeup(Gpt\_ChannelType)

Gpt\_SetMode(Gpt\_ModeType)

<span id="page-180-0"></span> 

 

 

-

-

«module» Mcu

 

 

 -

 -- 

 

 - ! 

 --

 

<span id="page-181-0"></span>**9.2.2 ICU Wakeup Sequences**

The Input Capture Unit (ICU) is another wake up source. In contrast to GPT, the ICU driver is not itself the wake up source. It is just the module that processes the wake up interrupt. Therefore, only the driver of the wake up source can tell if it was responsible for that wake up. This makes it necessary for [EcuM\\_CheckWakeupHook](#page-152-4) to ask the module that is the actual wake up source. In order to know which module to ask, the ICU has to pass the identifier of the wake up source to [EcuM\\_CheckWakeup](#page-128-6). For shared interrupts the integration code may have to check multiple wake up sources within [EcuM\\_CheckWakeupHook](#page-152-4). To this end, the ICU has to pass the identifiers of all wake up sources that may have caused this interrupt to [EcuM\\_CheckWakeup](#page-128-6). Note that, EcuM\_WakeupSourceType (see [8.2.3](#page-112-0) EcuM\_WakeupSourceType) contains one bit for each wake up source, so that multiple wake up sources can be passed in one call. Figure [9.3](#page-182-0) shows the resulting sequence of calls. Since the ICU is only responsible for processing the wake up interrupt, polling the ICU is not sensible. For polling the wake

182 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

up sources have to be checked directly as shown in Figure 38.

Wakeup Source

 - -

 - - - --

«module» EcuM

GOSLEEP

SLEEP

DisableAllInterrupts()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

activate PLL()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

<Module>\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

WAKEUP I

Integration Code «module»

«module» Mcu

HALT

 - - -

 - - --

> -! -

  --

Icu\_EnableWakeup(Icu\_ChannelType)

-

Icu\_DisableWakeup(Icu\_ChannelType)

-

-

<span id="page-182-0"></span>--- - - --

**Figure 9.3: ICU wake up by interrupt**

183 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 -

 

«module» Os

AUTOSAR CP R24-11


 

-

Wakeup interrupt()

Return from interrupt()

" #

«Peripheral» ICU Hardware

> -

«module» Icu

<span id="page-183-0"></span>**9.2.3 CAN Wakeup Sequences**

code of [EcuM\\_CheckWakeupHook](#page-152-4).

to configure them with different wake up sources.

Wakeup() was called with.

ager module.

On CAN a wake up can be detected by the transceiver or the communication controller using either an interrupt or polling. Wake up source identifiers should be shared between transceiver and controller as the ECU State Manager module only needs to know the network that has woken up and passes that on to the Communication Man-

In interrupt case or in shared interrupt case it is not clear which specific wake up source (CAN controller, CAN transceiver, LIN controller etc.) detected the wake up. Therefore the integrator has to assign the derived wakeupSource of EcuM\_ CheckWakeup(wakeupSource), which could stand for a shared interrupt or just for an interrupt channel, to specific wake up sources which are passed to CanIf\_Check Wakeup(WakeupSource). So here the parameters wakeupSource from EcuM\_Check Wakeup() could be different to WakeupSource of CanIf\_CheckWakeup or they could equal. It depends on the hardware topology and the implementation in the integrator

During CanIf\_CheckWakeup(WakeupSource) the CAN Interface module (CanIf) will check if any device (CAN communication controller or transceiver) is configured with the value of "WakeupSource". If this is the case, the device is checked for wake up via the corresponding device driver module. If the device detected a wake up, the device driver informs EcuM via EcuM\_SetWakeupEvent(sources). The parameter "sources" is set to the configured value at the device. Thus it is set to the value CanIf\_Check

Multiple devices might be configured with the same wake up source value. But if devices are connected to different bus medium and they are wake-able, it makes sense

The following CAN Wake-up Sequences are partly optional, because there is no specification for the "Integration Code". Thus it is implementation specific if e.g. during Ecu

184 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

M\_CheckWakeup() the CanIf is called to check the wake up source.


 -

!

Wakeup interrupt()

Return from interrupt()

CanTrcv\_CheckWakeup(uint8): Std\_ReturnType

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

-

-

  --

 - --

> - - - 
> --

 - -

«module» Mcu

 - - -

Icu\_EnableWakeup(Icu\_ChannelType)

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

HALT

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

activate PLL()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

CanIf\_CheckWakeup(EcuM\_WakeupSourceType): Std\_ReturnType

<span id="page-184-0"></span>--- - - --

Icu\_DisableWakeup(Icu\_ChannelType)

CanIf\_SetTrcvWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

 -

**Figure 9.4: CAN transceiver wake up by interrupt**

185 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 

CanTrcv\_SetWakeupMode(uint8, CanTrcv\_TrcvWakeupModeType)

«module» Os

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

GetResource(uint8)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION

ReleaseResource(uint8)

EnableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode()

AUTOSAR CP R24-11

«Peripheral» CanController

«Peripheral» ETH Hardware (PHY)

 --

Figure [9.4](#page-184-0) shows the CAN transceiver wakeup via interrupt. The interrupt is usually

A CAN controller wakeup by interrupt works similar to the GPT wakeup. Here the interrupt handler and the CheckWakeup functionality are both encapsulated in the CAN

> «module» CanIf

«module» Can

«module» Icu

-

 

<span id="page-185-0"></span>%  \$ 

**Figure 9.5: CAN controller wake up by interrupt**

186 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

handled by the ICU Driver as described in Chapter [9.2.2.](#page-181-0)

«module» Mcu

HALT

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

CanIf\_CheckWakeup(Std\_ReturnType, EcuM\_WakeupSourceType)

Driver module, as shown in Figure [9.5](#page-185-0) .

«module» Os

Integration Code

Mcu\_SetMode (Mcu\_ModeType)

DisableAllInterrupts()

GetResource(uint8)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

DisableAllInterrupts()

ReleaseResource(uint8)

EnableAllInterrupts()

Mcu\_SetMode()

Activate PLL()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

AUTOSAR CP R24-11

«Peripheral» CanController

«Peripheral» ETH Hardware (PHY)

«module» CanTrcv

 !    " 

  # \$    %  &

Can\_CheckWakeup(Std\_ReturnType, uint8)

Return from interrupt()

Wakeup interrupt()

Wake up by polling is possible both for CAN transceiver and controller. The ECU State Manager module will regularly check the CAN Interface module, which in turn asks either the CAN Driver module or the CAN Transceiver Driver module depending on the wake up source parameter passed to the CAN Interface module, as shown in Figure

187 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[9.6](#page-187-0) .

«module» CanTrcv

 

«module» Can

 

 

CanTrcv\_CheckWakeup(Std\_ReturnType, uint8)

Can\_CheckWakeup(Std\_ReturnType, uint8)

«module» CanIf

 --

 -

 

   ! "

«module» Icu

  -

 

 

 

  -

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

 

 -

 

<span id="page-187-0"></span>**Figure 9.6: CAN controller or transceiver wake up by polling**

After the detection of a wake up event from the CAN transceiver or controller by either interrupt or polling, the wake up event can be validated (see [\[SWS\\_EcuM\\_02566\]](#page-67-1)).

188 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

  
 -

  -

«module» Mcu

 - -  -

#
\$

CanIf\_CheckWakeup(EcuM\_WakeupSourceType):

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

«module» Os

-

«module» Integration Code

loop WHILE no pending/validated events

EcuM\_SleepActivity()

DisableAllInterrupts()

GetResource(uint8)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode (Mcu\_ModeType)

[CAN Controller]

[CAN Transceiver]

opt Wakeup Detected

opt Wakeup Detected

alt WakeupSource parameter of CanIf\_CheckWakeup()

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

Std\_ReturnType

EcuM

GOSLEEP

SLEEP

WAKEUP I

WAKEUP VALIDATION

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode (Mcu\_ModeType)

EnableAllInterrupts()

Mcu\_SetMode()

DisableAllInterrupts()

ReleaseResource(uint8)

AUTOSAR CP R24-11

«Peripheral» CanController

«Peripheral» ETH Hardware (PHY)

This is done by switching on the corresponding CAN transceiver and controller in EcuM\_StartWakeupSources (see [\[SWS\\_EcuM\\_02924\]](#page-156-2)). It depends on the used CAN transceivers and controllers, which function calls in Integrator Code EcuM\_Start WakeupSource are necessary. In Figure [9.7](#page-189-0) e.g. the needed function calls to start and

Note that, although controller and transceiver are switched on, no CAN message will

Only when the corresponding PDU channel modes of the CanIf are set to "Online", it

The CanIf recognizes the successful reception of at least one message and records it as a successful validation. During validation the ECU State Manager module regularly checks the CanIf in Integrator Code EcuM\_CheckValidation (see

The ECU State Manager module will, after successful validation, continue the normal

Otherwise, it will shutdown the CAN controller and transceiver in EcuM\_StopWakeup

189 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

startup of the CAN network via the Communication Manager module.

Sources (see [\[SWS\\_EcuM\\_02926\]](#page-157-3)) and go back to sleep.

The resulting sequence is shown in Figure [9.7](#page-189-0) .

stop the wake up sources from CAN state manager module are mentioned.

be forwarded by the CAN interface module (CanIf) to any upper layer module.

will forward CAN messages.

[\[SWS\\_EcuM\\_02925\]](#page-157-2)).

«module» Icu

loop Validate Wakeup Event

NetworkHandleType)

«module» EcuM

WAKEUP VALIDATION

alt Check Validation Result [SUCCESSFUL VALIDATION]

EcuM\_CheckValidation(EcuM\_WakeupSourceType)

Stop validation timeout()

CanSM\_StartWakeupSource(Std\_ReturnType,

Start validation timeout()

EcuM\_StartWakeupSources(EcuM\_WakeupSourceType)

[NO VALIDATION YET]

[VALIDATION TIMEOUT]

NetworkHandleType)

CanSM\_StopWakeupSource(Std\_ReturnType,

EcuM\_StopWakeupSources(EcuM\_WakeupSourceType)

Detect validation timeout()

GOSLEEP

-

EcuM\_ValidateWakeupEvent(EcuM\_WakeupSourceType)

<span id="page-189-0"></span>**Figure 9.7: CAN wake up validation**

190 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Integration Code «module»

«module» CanSM

Mcu

 

CanIf\_CheckValidation(EcuM\_WakeupSourceType)

 

 

 
-

 

 - 

AUTOSAR CP R24-11

«module» CanIf

<span id="page-190-0"></span>**9.2.4 LIN Wakeup Sequences**

handled by the ICU Driver as described in Chapter [9.2.2](#page-181-0) .

Figure [9.8](#page-191-0) shows the LIN transceiver wakeup via interrupt. The interrupt is usually

191 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» LinTrcv

«module» LinIf

«module» Icu

«module» Mcu

HALT

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

Activate PLL()

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

 

<span id="page-191-0"></span>)  \$ 

**Figure 9.8: LIN transceiver wake up by interrupt**

As shown in Figure [9.9](#page-192-0) , the LIN controller wake up by interrupt works similar to the CAN controller wake up by interrupt. In both cases the Driver module encapsulates the

192 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» Os

Icu\_EnableWakeup(Icu\_ChannelType)

Integration Code

DisableAllInterrupts()

GetResource(uint8)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

interrupt handler.

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Icu\_DisableWakeup(Icu\_ChannelType)

ReleaseResource(uint8)

EnableAllInterrupts()

DisableAllInterrupts()

EnableAllInterrupts()

«module» Lin

LinTrcv\_CheckWakeup(uint8)

Wakeup interrupt()

Return from interrupt()

  ! # \$% % 
  

 % &    ' 

 % ( \$    ) # \*

     !"#" 

AUTOSAR CP R24-11

«Peripher... Lin Transceiver Hardware

«module» LinTrcv

 
 ! 

 - -

 -

Wakeup interrupt()

Return from interrupt()

«module» LinIf

 

 &- --

 -\* -

 -!-

> - - - --

«module» Icu

 - - - 

-- -

 !-

'()  !--

 -

 !-

 -- - -

-

 - - -

«module» Mcu

HALT

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

--- - - --

",-

-

-

LinIf\_CheckWakeup(EcuM\_WakeupSourceType) Lin\_CheckWakeup(uint8)

 '() 

" -

<span id="page-192-0"></span>\$ -

 -

-

 # 
# ! -

%-

**Figure 9.9: LIN controller wake up by interrupt**

Wake up by polling is possible for LIN transceiver and controller. The ECU State Manager module will regularly check the LIN Interface module, which in turn asks either the LIN Driver module or the LIN Transceiver Driver module, as shown in Figure [9.10](#page-193-1) .

193 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 

  #

«module» Os

«module» Integration Code

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

Activate PLL()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

EnableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

EnableAllInterrupts()

DisableAllInterrupts()

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

EcuM

GOSLEEP

SLEEP

WAKEUP I

«module» Lin

AUTOSAR CP R24-11

+


# 
-

 - 

«Peripheral» LinController/UART

«module» Lin

 -

 

#

Lin\_CheckWakeup(uint8)

 - -

LinTrcv\_CheckWakeup(uint8)

\*

# -

 

«module» LinIf

   -

 - 

 -

 

> -

# -

 -( -

«module» Icu

 - 

 

 

' -

 

 -

%& #-

«module» Mcu

-

-

!" -

 

LinIf\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

# -

«module» Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

EcuM

GOSLEEP

SLEEP

GetResource(uint8)

loop WHILE no pending/validated events

alt WakeupSource parameter of LinIf\_CheckWakeup()

WAKEUP I

ReleaseResource(uint8)

\$ 

Note that LIN does not require wakeup validation.

<span id="page-193-0"></span>**9.2.5 FlexRay Wakeup Sequences**

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

<span id="page-193-1"></span> 

 

 

**Figure 9.10: LIN controller or transceiver wake up by polling**

For FlexRay a wake up is only possible via the FlexRay transceivers. There are two transceivers for the two different channels in a FlexRay cluster. They are treated as belonging to one network and thus, there should be only one wake up source identifier configured for both channels. Figure [9.11](#page-194-0) shows the FlexRay transceiver wakeup via

194 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» Os

AUTOSAR CP R24-11

«module» LinTrcv

 

«Peripheral» Lin Transceiver Hardware

«Peripheral» FlexRay Controller

 

interrupt. The interrupt is usually handled by the ICU Driver as described in Chapter

«module» FrIf

«module» Fr

  -

FrTrcv\_CheckWakeupByTransceiver(uint8)

# " \$    %   & %     #" ' (

 !

Wakeup interrupt()

Return from interrupt()

 -

«module» FrTrcv

«module» Icu

[9.2.2.](#page-181-0)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

opt Wakeup detected

Integration Code

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

«module» Os

«module» Mcu

Icu\_EnableWakeup(Icu\_ChannelType)

HALT

FrIf\_CheckWakeupByTransceiver(uint8, Fr\_ChannelType)

activate PLL()

EcuM\_CheckWakup(EcuM\_WakeupSourceType)

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Mcu\_SetMode(Mcu\_ModeType)

Mcu\_SetMode()

DisableAllInterrupts()

EnableAllInterrupts()

EnableAllInterrupts()

Icu\_DisableWakeup(Icu\_ChannelType)

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

-

EcuM\_SetWakeupEvent() EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

 

<span id="page-194-0"></span> "   

**Figure 9.11: FlexRay transceiver wake up by interrupt**

195 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR CP R24-11

«Peripheral» FlexRay Transceiver Hardware

«Periphe... FlexRay Controller

«module» FrTrcv

«module» Fr

 

 !  ! 

FrTrcv\_CheckWakeupByTransceiver(uint8)

 &

 \$
"% -

 \$
"% -

 

 

Note that in [EcuM\\_CheckWakeupHook](#page-152-4) there need to be two separate calls to FrIf\_

«module» Icu

 

 

 -

" -  -

 

**Figure 9.12: FlexRay transceiver wake up by polling**

196 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 

 -- 

 

 -

# -

 --

 ! 

«module» FrIf

WakeupByTransceiver, one for each FlexRay channel.

-

 -

-

-

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

FrIf\_CheckWakeupByTransceiver(uint8, Fr\_ChannelType)

«module» Os

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(RES\_AUTOSAR\_ECUM\_<core#>)

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

loop WHILE no pending/validated events

EcuM\_SleepActivity()

EnableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

EnableAllInterrupts()

DisableAllInterrupts()

ReleaseResource(RES\_AUTOSAR\_ECUM\_<core#>)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

SLEEP

WAKEUP I

opt Wakeup detected

«module» Mcu

AUTOSAR CP R24-11

«Peripheral» FlexRay Transceiver Hardware

<span id="page-196-0"></span>**9.2.6 Ethernet Wakeup Sequence**

signed to the same PNCs

asynchronously in the EthTrcv\_MainFunction.

On a Ethernet switched network with OA TC10 compliant Ethernet hardware a wake up can be detected by the used Ethernet hardware (PHY). For Ethernet ECUs which maintain a Ethernet Switch (host ECU), it is recommended to use polling on demand to check a wake-up notified by the Ethernet hardware. Because checking all affected EthSwtPort could be time comsuming and not acceptable for a check within the interrupt. Thus, an interrupt signals that at least one of the Ethernet switch ports detect an wake-up. In the context of the interrupt the affected EthTrcv are signaled to be checked

Each EthTrcv should have its own wakeup source to distinguish on which EthSwtPort the wakeup arrived. Wakeup sources could be shared if the EthSwtPort are e.g. as-

The following Ethernet Wake-up Sequences are partly optional, because there is no specification for the "Integration Code". Thus it is implementation specific if e.g. during

197 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[EcuM\\_CheckWakeupHook](#page-152-4) the EthIf is called to check the wake up source.

«module» EthTrcv

«module» Eth

 "&'\$("%)'\*+'),-.',-'/"0-/1 "

«module» EthSwt

  -

 -

!

 -

Wakeup interrupt()

 - 

loop over all affected Ethernet switches

Std\_ReturnType

EthSwt\_SwitchCheckWakeup(uint8):

Return from interrupt()

«module» Icu

 

 -

 

 

 

 

-

"  


EthIf

«module» Mcu

HALT

«module» Os

 --

Mcu\_SetMode(Mcu\_ModeType)

Std\_ReturnType

EcuM\_CheckWakeupHook(EcuM\_WakeupSourceType)

 

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

GetResource(uint8)

DisableAllInterrupts()

EcuM\_StartCheckWakeup()

-

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

activate PLL()

EthIf\_CheckWakeup(EcuM\_WakeupSourceType):

"2

 - 

!

**Figure 9.13: Passive wakeup of a host ecu (ECU that maintain a Ethernet switch) (part 1)**

198 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

 "#\$%

 ")! -

 

 

«module» EcuM

GOSLEEP

SLEEP

Integration Code

loop over all affected EthSwitchPorts

EthTrcv\_CheckWakeup(uint8): Std\_ReturnType

 "  
 2 -

 "# -

AUTOSAR CP R24-11

 

«Periph... ETH Hardware (PHY)

«module» EthSwt

«module» Eth

loop over the Ethernet hardware which is signaled to be checked

Mcu\_SetMode(Mcu\_ModeType)

«module» Os

-

Mcu\_SetMode()

Integration Code

EnableAllInterrupts()

«module» Icu

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

«module» EthIf

«module» Mcu

 

HALT

 

**Figure 9.14: Passive wakeup of a host ecu (ECU that maintain a Ethernet switch) (part 2)**

A single Ethernet ECU (ECU which do NOT maintain a Ethernet switch) could choose how to detect a wakeup either by interrupt or by polling. The difference to a host ECU

199 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

is, that not the high amount of Ethernet switch ports has to be checked.

[Wakeup detected]

«module» EcuM

[wake up detected]

DisableAllInterrupts()

WAKEUP I

[no wake up detected]

DisableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

ReleaseResource(uint8)

EnableAllInterrupts()

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

WAKEUP VALIDATION

Sleep

alt

AUTOSAR CP R24-11

EthTrcv

«Periph... ETH Hardware (PHY)

MainFunction()

«module» EthTrcv

«module» EthSwt

  -

 -

 

Return from interrupt()

EthTrcv\_CheckWakeup(uint8): Std\_ReturnType

Wakeup interrupt()

«module» Icu

 

 

 

«module» EthIf

 

-

Eth

«module» Mcu

HALT

EthIf\_CheckWakeup(EcuM\_WakeupSourceType): Std\_ReturnType

«module» Os

-

Mcu\_SetMode(Mcu\_ModeType)

activate PLL()

EcuM\_CheckWakeup(EcuM\_WakeupSourceType)

EcuM\_CheckWakeupHook (EcuM\_WakeupSourceType)

EcuM\_StartCheckWakeup()

**switch) (part 1)**

DisableAllInterrupts()

GetResource(uint8)

"#

-

 

!

**Figure 9.15: Passive wakeup of a single ECU (ECU which do not maintain a Ethernet**

200 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuM\_SetWakeupEvent(EcuM\_WakeupSourceType)

Icu\_EnableWakeup(Icu\_ChannelType)

 

!

 - 

Integration Code

EcuM\_EnableWakeupSources(EcuM\_WakeupSourceType)

«module» EcuM

GOSLEEP

SLEEP

AUTOSAR CP R24-11

«Periphe... ETH Hardware (PHY)

«module» Icu

 

«module» Mcu

 

Integration Code

EnableAllInterrupts()

ReleaseResource(uint8)

DisableAllInterrupts()

EnableAllInterrupts()

Mcu\_SetMode(Mcu\_ModeType)

EcuM\_DisableWakeupSources(EcuM\_WakeupSourceType)

Icu\_DisableWakeup(Icu\_ChannelType)

**Figure 9.16: Passive wakeup of a single ECU (ECU which do not maintain a Ethernet**

201 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

«module» Os

-

Mcu\_SetMode()

«module» EcuM

WAKEUP I

WAKEUP VALIDATION

**switch) (part 2)**

AUTOSAR CP R24-11

«module» EthIf

<span id="page-201-0"></span>**10 Configuration specification**

of the parameters describe Chapters 7 and Chapter 8.

tainers.

module ECU Manager.

In general, this chapter defines configuration parameters and their clustering into con-

Chapters 10.1 and 10.2 specify the structure (containers) and the parameters of the

The following chapters summarize all configuration parameters. The detailed meanings

The following containers contain various references to initialization structures of BSW modules. NULL shall be a valid reference meaning 'no configuration data available' but

202 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

Chapter 10.3 specifies published information of the module ECU State Manager.

<span id="page-201-1"></span>**10.1 Common Containers and configuration parameters**

only if the implementation of the initialized BSW module supports this.

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+reference

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+subContainer

<span id="page-202-0"></span>**10.1.1 EcuM**

EcuM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> EcuMConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> > EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-202-1"></span>**Figure 10.1: EcuM configuration overview**

[EcuMConfiguration](#page-205-1) 1 This container contains the configuration (parameters) of the

[EcuMFlexGeneral](#page-225-2) 0..1 This container holds the general, pre-compile configuration

[EcuMGeneral](#page-203-2) 1 This container holds the general, pre-compile configuration

parameters.

203 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

ECU State Manager.

parameters for the EcuMFlex.

Only applicable if EcuMFlex is implemented.

EcuMGeneral: EcucParamConfContainerDef

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**[ECUC\_EcuM\_00225] Definition of EcucModuleDef EcuM** d

**Description** Configuration of the EcuM (ECU State Manager) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** EcuM

**Post-Build Variant Support** true

**Included Containers**

c

+container

+container

EcuMDevErrorDetect: EcucBooleanParamDef defaultValue = false

EcuMMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF

+parameter

<span id="page-203-2"></span>+parameter

**Figure 10.2: EcuMGeneral configuration overview**

**[ECUC\_EcuM\_00116] Definition of EcucParamConfContainerDef EcuMGeneral** d

<span id="page-203-3"></span>**[ECUC\_EcuM\_00108] Definition of EcucBooleanParamDef EcuMDevErrorDetect**

<span id="page-203-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

204 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Description** This container holds the general, pre-compile configuration parameters.

[EcuMDevErrorDetect](#page-203-1) 1 [\[ECUC\\_EcuM\\_00108\]](#page-203-3) [EcuMMainFunctionPeriod](#page-204-0) 1 [\[ECUC\\_EcuM\\_00121\]](#page-204-1) [EcuMVersionInfoApi](#page-204-2) 1 [\[ECUC\\_EcuM\\_00149\]](#page-204-3)

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

+parameter

EcuMVersionInfoApi: EcucBooleanParamDef defaultValue = false

<span id="page-203-0"></span>**10.1.2 EcuMGeneral**

**Container Name** EcuMGeneral **Parent Container** [EcuM](#page-202-1)

**Parameter Name** EcuMDevErrorDetect **Parent Container** [EcuMGeneral](#page-203-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

EcuMGeneral: EcucParamConfContainerDef

4

<span id="page-204-1"></span>**[ECUC\_EcuM\_00121] Definition of EcucFloatParamDef EcuMMainFunctionPe-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-204-3"></span>**[ECUC\_EcuM\_00149] Definition of EcucBooleanParamDef EcuMVersionInfoApi**

<span id="page-204-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

205 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Description** This parameter defines the schedule period of EcuM\_MainFunction.

<span id="page-204-0"></span>Unit: [s]

**Scope / Dependency** scope: local

**Parameter Name** EcuMMainFunctionPeriod

**Parent Container** [EcuMGeneral](#page-203-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EcuMVersionInfoApi **Parent Container** [EcuMGeneral](#page-203-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Switches the version info API on or off

c

c

d

c

**riod** d

OsAppMode: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

OsResource: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

EcuMDefaultShutdownTarget: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

EcuMDefaultAppMode: EcucReferenceDef

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

+subContainer

+destination

+subContainer

+destination

+subContainer

+subContainer

EcuMDriverInitListOne: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EcuMOSResource: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+subContainer

+parameter

+reference

+subContainer

+subContainer

+parameter

**Container Name** EcuMConfiguration

**Parent Container** [EcuM](#page-202-1)

**Configuration Parameters**

EcuMDriverRestartList: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> EcuMDriverInitListZero: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +subContainer

<span id="page-205-1"></span>EcuMIgnoreWakeupEvValOffPreOS: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: EcuMConfiguration configuration overview**

**[ECUC\_EcuM\_00103] Definition of EcucParamConfContainerDef EcuMConfigu-**

**Description** This container contains the configuration (parameters) of the ECU State Manager.

206 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

EcuMConfigConsistencyHash: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-205-0"></span>**10.1.3 EcuMConfiguration**

EcuMConfiguration: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**ration** d

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**No Included Parameters**

**Container Name Multiplicity Scope / Dependency**

<span id="page-206-0"></span>**10.1.4 EcuMCommonConfiguration**

**Container Name** EcuMCommonConfiguration

<span id="page-206-1"></span>Manager.

**Container Name Multiplicity Scope / Dependency**

[EcuMDriverInitListOne](#page-211-1) 0..1 Container for Init Block I.

**Parameter Name Multiplicity ECUC ID**

[EcuMConfigConsistencyHash](#page-207-0) 0..1 [\[ECUC\\_EcuM\\_00102\]](#page-207-1) [EcuMIgnoreWakeupEvValOffPreOS](#page-208-0) 1 [\[ECUC\\_EcuM\\_00230\]](#page-208-1) [EcuMDefaultAppMode](#page-208-2) 1 [\[ECUC\\_EcuM\\_00104\]](#page-208-3) [EcuMOSResource](#page-208-4) 1..\* [\[ECUC\\_EcuM\\_00183\]](#page-208-5)

**Parent Container** [EcuMConfiguration](#page-205-1)

[EcuMCommonConfiguration](#page-206-1) 1 This container contains the common configuration (parameters)

[EcuMFlexConfiguration](#page-229-0) 0..1 This container contains the configuration (parameters) of the Ecu MFlex.

**[ECUC\_EcuM\_00181] Definition of EcucParamConfContainerDef EcuMCommon**

**Description** This container contains the common configuration (parameters) of the ECU State

[EcuMDefaultShutdownTarget](#page-209-1) 1 This container describes the default shutdown target to be

5

207 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

of the ECU State Manager.

Only applicable if EcuMFlex is implemented.

selected by EcuM. The actual shutdown target may be overridden by the EcuM\_SelectShutdownTarget service.

so these modules require no OS support.

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in the list order. All modules in this list are initialized before the OS is started and

**Included Containers**

**Configuration** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

This container holds a list of modules to be initialized. Each module in the list will be called for initialization in the list order. All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules may not use post-build configuration.

The names of these containers specify the symbolic names of

4

[EcuMSleepMode](#page-216-1) 1..256 These containers describe the configured sleep modes.

[EcuMWakeupSource](#page-219-1) 1..32 These containers describe the configured wakeup sources.

<span id="page-207-1"></span>**[ECUC\_EcuM\_00102] Definition of EcucIntegerParamDef EcuMConfigConsis-**

**Description** In the pre-compile and link-time configuration phase a hash value is generated across

of the entire configuration.

can be omitted.

<span id="page-207-0"></span>all pre-compile and link-time parameters of all BSW modules.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

208 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

In the post-build phase a hash value is generated across all pre-compile and link-time parameters, except for parameters located in EcucParamConfContainerDef instances or subContainers which have been introduced at post-build configuration time. This hash value is compared against each other and allows checking the consistency

Note: In systems which do not make use of post-build configurations this parameter

the different sleep modes.

**Container Name Multiplicity Scope / Dependency** [EcuMDriverInitListZero](#page-212-2) 0..1 Container for Init Block 0.

[EcuMDriverRestartList](#page-213-1) 0..1 List of modules to be initialized.

**Parameter Name** EcuMConfigConsistencyHash **Parent Container** [EcuMCommonConfiguration](#page-206-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Included Containers**

c

**tencyHash** d

<span id="page-208-1"></span>**[ECUC\_EcuM\_00230] Definition of EcucBooleanParamDef EcuMIgnoreWakeup**

<span id="page-208-0"></span>true: only wakeup events which do not need validation shall be considered

<span id="page-208-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-208-3"></span>**[ECUC\_EcuM\_00104] Definition of EcucReferenceDef EcuMDefaultAppMode** d

**Description** The default application mode loaded when the ECU comes out of reset.

**Link time** –

<span id="page-208-5"></span>**[ECUC\_EcuM\_00183] Definition of EcucReferenceDef EcuMOSResource** d

**Description** This parameter is a reference to a OS resource which is used to bring the ECU into

5

209 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

In case of multi core each core shall have an own OsResource.

false: wakeup events which do not need validation and pending wakeup events that

**Description** Defines the wakeup events that must be considered in OffPreOS

need validation.

**EvValOffPreOS** d

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EcuMOSResource

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parent Container** [EcuMCommonConfiguration](#page-206-1)

**Type** Reference to OsResource

<span id="page-208-4"></span>sleep mode.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Value Configuration Class**

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMIgnoreWakeupEvValOffPreOS **Parent Container** [EcuMCommonConfiguration](#page-206-1)

**Type** EcucBooleanParamDef

**Parameter Name** EcuMDefaultAppMode **Parent Container** [EcuMCommonConfiguration](#page-206-1)

**Type** Reference to OsAppMode

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

+destination

<span id="page-209-1"></span>actual shutdown target may be overridden by the EcuM\_SelectShutdownTarget service.

+literal

+literal

+literal

EcuMResetMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMShutdownTargetSleep: EcucEnumerationLiteralDef

EcuMShutdownTargetOff: EcucEnumerationLiteralDef

EcuMShutdownTargetReset: EcucEnumerationLiteralDef

4

EcuMDefaultShutdownTarget: EcucEnumerationParamDef

+parameter

+reference

**Parameter Name Multiplicity ECUC ID**

[EcuMDefaultShutdownTarget](#page-210-1) 1 [\[ECUC\\_EcuM\\_00107\]](#page-210-2) [EcuMDefaultResetModeRef](#page-210-0) 1 [\[ECUC\\_EcuM\\_00205\]](#page-210-3) [EcuMDefaultSleepModeRef](#page-211-2) 1 [\[ECUC\\_EcuM\\_00106\]](#page-211-3)

**Container Name** EcuMDefaultShutdownTarget **Parent Container** [EcuMCommonConfiguration](#page-206-1)

+reference

EcuMDefaultSleepModeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcuMDefaultResetModeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.4: EcuMDefaultShutdownTarget configuration overview**

<span id="page-209-2"></span>**[ECUC\_EcuM\_00105] Definition of EcucParamConfContainerDef EcuMDefault**

**Description** This container describes the default shutdown target to be selected by EcuM. The

210 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**ShutdownTarget** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency** scope: local

<span id="page-209-0"></span>**10.1.5 EcuMDefaultShutdownTarget**

EcuMDefaultShutdownTarget: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-210-2"></span>**[ECUC\_EcuM\_00107] Definition of EcucEnumerationParamDef EcuMDefault**

**Description** This parameter describes the state part of the default shutdown target selected when

**Link time** –

<span id="page-210-3"></span>**[ECUC\_EcuM\_00205] Definition of EcucReferenceDef EcuMDefaultResetMode**

**Description** If EcuMDefaultShutdownTarget is EcuMShutdownTargetReset, this parameter selects

**Link time** –

**Link time** –

211 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-210-0"></span>the default reset mode. Otherwise this parameter may be ignored.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

EcuMDefaultSleepModeRef selects the specific sleep mode.

the ECU comes out of reset. If EcuMShutdownTargetSleep is selected, the parameter

EcuMShutdownTargetOff Corresponds to ECUM\_SHUTDOWN\_TARGET\_

EcuMShutdownTargetReset Corresponds to ECUM\_SHUTDOWN\_TARGET\_

EcuMShutdownTargetSleep Corresponds to ECUM\_SHUTDOWN\_TARGET\_

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-210-1"></span>OFF in EcuM\_ShutdownTargetType.

RESET in EcuM\_ShutdownTargetType. This literal is only be applicable for EcuMFlex.

SLEEP in EcuM\_ShutdownTargetType.

c

**Range**

c

c

**Ref** d

**ShutdownTarget** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EcuMDefaultResetModeRef **Parent Container** [EcuMDefaultShutdownTarget](#page-209-1)

**Type** Symbolic name reference to [EcuMResetMode](#page-236-1)

**Value Configuration Class**

**Parameter Name** EcuMDefaultShutdownTarget **Parent Container** [EcuMDefaultShutdownTarget](#page-209-1)

**Type** EcucEnumerationParamDef

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

+subContainer

+subContainer

<span id="page-211-1"></span>This container holds a list of modules to be initialized. Each module in the list will be

All modules in this list are initialized before the OS is started and so these modules

<span id="page-211-3"></span>**[ECUC\_EcuM\_00106] Definition of EcucReferenceDef EcuMDefaultSleepMode**

**Description** If EcuMDefaultShutdownTarget is EcuMShutdownTargetSleep, this parameter selects

**Link time** –

**Link time** –

EcuMDriverInitListOne: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.5: EcuMInitLists configuration overview**

**[ECUC\_EcuM\_00111] Definition of EcucParamConfContainerDef EcuMDriverInit**

called for initialization in the list order.

**Link time** –

5

212 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

require no OS support.

**Multiplicity Configuration Class Pre-compile time** X All Variants

+subContainer

+subContainer

EcuMDriverInitListZero: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-211-2"></span>the default sleep mode. Otherwise this parameter may be ignored.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** EcuMDefaultSleepModeRef **Parent Container** [EcuMDefaultShutdownTarget](#page-209-1)

**Type** Symbolic name reference to [EcuMSleepMode](#page-216-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-211-0"></span>**10.1.6 EcuMDriverInitListOne**

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** EcuMDriverInitListOne **Parent Container** [EcuMCommonConfiguration](#page-206-1) **Description** Container for Init Block I.

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

**ListOne** d

4

**Post-build time** –

[EcuMDriverInitItem](#page-214-0) 1..\* These containers describe the entries in a driver init list.

**[ECUC\_EcuM\_00114] Definition of EcucParamConfContainerDef EcuMDriverInit**

**Pre-compile time** X All Variants

called for initialization in the list order.

**Link time** –

**Post-build time** –

[EcuMDriverInitItem](#page-214-0) 1..\* These containers describe the entries in a driver init list.

**[ECUC\_EcuM\_00115] Definition of EcucParamConfContainerDef EcuMDriver**

213 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

configuration.

**Container Name Multiplicity Scope / Dependency**

<span id="page-212-2"></span>This container holds a list of modules to be initialized. Each module in the list will be

All modules in this list are initialized before the post-build configuration has been loaded and the OS is initialized. Therefore, these modules may not use post-build

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**No Included Parameters**

<span id="page-212-0"></span>**10.1.7 EcuMDriverInitListZero**

**Post-Build Variant Multiplicity** false

<span id="page-212-1"></span>**10.1.8 EcuMDriverRestartList**

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**RestartList** d

c

**Container Name** EcuMDriverInitListZero **Parent Container** [EcuMCommonConfiguration](#page-206-1) **Description** Container for Init Block 0.

**Included Containers**

c

**ListZero** d

ARElement

POSTBUILD\_PTR: EcucEnumerationLiteralDef

NULL\_PTR: EcucEnumerationLiteralDef

VOID: EcucEnumerationLiteralDef

> EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucModuleConfigurationValues

EcuMModuleRef: EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+literal

+literal

+destination

+ ecucDefEdition: RevisionLabelString [0..1]

+ postBuildVariantUsed: Boolean [0..1]

<span id="page-213-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[EcuMDriverInitItem](#page-214-0) 1..\* These containers describe the entries in a driver init list.

EcuMModuleService: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+parameter

EcuMModuleParameter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +literal

EcuMEcucCoreDefinitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: EcuMDriverInitItem configuration overview**

214 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Container Name** EcuMDriverRestartList **Parent Container** [EcuMCommonConfiguration](#page-206-1) **Description** List of modules to be initialized.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false

<span id="page-213-0"></span>**10.1.9 EcuMDriverInitItem**

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**[ECUC\_EcuM\_00110] Definition of EcucParamConfContainerDef EcuMDriverInit**

**Parent Container** [EcuMDriverInitListBswM,](#page-234-0) [EcuMDriverInitListOne,](#page-211-1) [EcuMDriverInitListZero,](#page-212-2) [EcuMDriver](#page-213-1)

**Pre-compile time** X All Variants

<span id="page-214-0"></span>**Attributes:** requiresIndex=true

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[EcuMModuleParameter](#page-214-1) 1 [\[ECUC\\_EcuM\\_00224\]](#page-214-2) [EcuMModuleService](#page-215-0) 0..1 [\[ECUC\\_EcuM\\_00124\]](#page-215-2) [EcuMEcucCoreDefinitionRef](#page-215-1) 0..1 [\[ECUC\\_EcuM\\_00229\]](#page-215-3) [EcuMModuleRef](#page-216-2) 1 [\[ECUC\\_EcuM\\_00223\]](#page-216-3)

<span id="page-214-2"></span>**[ECUC\_EcuM\_00224] Definition of EcucEnumerationParamDef EcuMModulePa-**

NULL\_PTR If NULL\_PTR is configured EcuM expects as

POSTBUILD\_PTR If POSTBUILD\_PTR is configured EcuM expects

VOID If VOID is configured EcuM expects as prototype:

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

215 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-214-1"></span>prototype: void <Mip>\_<EcuMModule Service>(const <Mip>\_ConfigType\* <Mip>\_ Config). EcuM shall call this function with NULL Pointer: <Mip>\_<EcuMModuleService>(NULL).

as prototype: void <Mip>\_<EcuMModule Service>(const <Mip>\_ConfigType\* <Mip>\_ Config). EcuM shall call this function with a valid pointer, see TPS\_ECUC\_08011 for details.

void <Mip>\_<EcuMModuleService>(void). EcuM will call <Mip>\_<EcuMModuleService>().

**Description** Definition of the function prototype and the parameter passed to the function.

**Item** d

**Container Name** EcuMDriverInitItem

**Parameter Name** EcuMModuleParameter **Parent Container** [EcuMDriverInitItem](#page-214-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**rameter** d

**Range**

[RestartList](#page-213-1) **Description** These containers describe the entries in a driver init list.

4

<span id="page-215-2"></span>**[ECUC\_EcuM\_00124] Definition of EcucStringParamDef EcuMModuleService** d

**Description** The service to be called to initialize that module, e.g. Init, PreInit, Start etc. If nothing is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-215-0"></span>defined "Init" is taken by default.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-215-3"></span>**[ECUC\_EcuM\_00229] Definition of EcucReferenceDef EcuMEcucCoreDefinition**

<span id="page-215-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference denotes the core the EcuM AUTOSAR services shall be offered on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

216 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Scope / Dependency** scope: local

**Parameter Name** EcuMModuleService **Parent Container** [EcuMDriverInitItem](#page-214-0)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EcuMEcucCoreDefinitionRef

**Type** Reference to EcucCoreDefinition

**Parent Container** [EcuMDriverInitItem](#page-214-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**Ref** d

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

<span id="page-216-1"></span>The names of these containers specify the symbolic names of the different sleep

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

<span id="page-216-3"></span>**[ECUC\_EcuM\_00223] Definition of EcucForeignReferenceDef EcuMModuleRef** d

**Description** Foreign reference to the configuration of a module instance which shall be initialized by

**Pre-compile time** X All Variants

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

**Post-build time** –

EcuMSleepModeMcuModeRef: EcucReferenceDef requiresSymbolicNameValue = true

symbolicNameValue = true

EcuMSleepModeId: EcucIntegerParamDef max = 255 min = 0

EcuMWakeupSourceMask: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

**Description** These containers describe the configured sleep modes.

modes.

+reference

+parameter

+parameter

EcuMSleepModeSuspend: EcucBooleanParamDef

requiresSymbolicNameValue = true

**Figure 10.7: EcuMSleepMode configuration overview**

**[ECUC\_EcuM\_00131] Definition of EcucParamConfContainerDef EcuMSleep**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

217 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Parameter Name** EcuMModuleRef **Parent Container** [EcuMDriverInitItem](#page-214-0)

**Multiplicity** 1

<span id="page-216-0"></span>**10.1.10 EcuMSleepMode**

**Value Configuration Class**

c

**Mode** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

EcuMSleepMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**Container Name** EcuMSleepMode

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Parent Container** [EcuMCommonConfiguration](#page-206-1)

<span id="page-216-2"></span>EcuM

4

<span id="page-217-1"></span>**[ECUC\_EcuM\_00132] Definition of EcucIntegerParamDef EcuMSleepModeId** d

**Description** This ID identifies this sleep mode in services like EcuM\_SelectShutdownTarget.

**Link time** –

**Post-build time** –

<span id="page-217-3"></span>**[ECUC\_EcuM\_00136] Definition of EcucBooleanParamDef EcuMSleepModeSus-**

**Description** Flag, which is set true, if the CPU is suspended, halted, or powered off in the sleep

**Link time** –

**Post-build time** –

218 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

<span id="page-217-2"></span>mode. If the CPU keeps running in this sleep mode, then this flag must be set to false.

<span id="page-217-0"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parameter Name Multiplicity ECUC ID**

[EcuMSleepModeId](#page-217-0) 1 [\[ECUC\\_EcuM\\_00132\]](#page-217-1) [EcuMSleepModeSuspend](#page-217-2) 1 [\[ECUC\\_EcuM\\_00136\]](#page-217-3) [EcuMSleepModeMcuModeRef](#page-218-1) 1 [\[ECUC\\_EcuM\\_00133\]](#page-218-2) [EcuMWakeupSourceMask](#page-218-0) 1..\* [\[ECUC\\_EcuM\\_00152\]](#page-218-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** EcuMSleepModeId **Parent Container** [EcuMSleepMode](#page-216-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EcuMSleepModeSuspend

**Type** EcucBooleanParamDef

**Parent Container** [EcuMSleepMode](#page-216-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**pend** d

<span id="page-218-2"></span>**[ECUC\_EcuM\_00133] Definition of EcucReferenceDef EcuMSleepModeMcuMode**

**Description** This parameter is a reference to the corresponding MCU mode for this sleep mode.

**Link time** –

**Post-build time** –

<span id="page-218-3"></span>**[ECUC\_EcuM\_00152] Definition of EcucReferenceDef EcuMWakeupSourceMask**

**Description** These parameters are references to the wakeup sources that shall be enabled for this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

219 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-218-1"></span>**Pre-compile time** X All Variants

**Parameter Name** EcuMSleepModeMcuModeRef

**Type** Symbolic name reference to McuModeSettingConf

<span id="page-218-0"></span>sleep mode.

**Type** Symbolic name reference to [EcuMWakeupSource](#page-219-1)

**Parent Container** [EcuMSleepMode](#page-216-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMWakeupSourceMask

**Parent Container** [EcuMSleepMode](#page-216-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

d

c

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

McuResetReasonConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

<span id="page-219-0"></span>**10.1.11 EcuMWakeupSource**

**Source** d

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

> EcuMValidationTimeout: EcucFloatParamDef

symbolicNameValue = true

EcuMWakeupSourceId: EcucIntegerParamDef

EcuMResetReasonRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

EcuMWakeupSourcePolling: EcucBooleanParamDef

EcuMCheckWakeupTimeout: EcucFloatParamDef

EcuMComMPNCRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

**Figure 10.8: EcuMWakeupSource configuration overview**

**[ECUC\_EcuM\_00150] Definition of EcucParamConfContainerDef EcuMWakeup**

<span id="page-219-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

min = 0.0 max = 10.0 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0.0

EcuMComMChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

+reference

**Description** These containers describe the configured wakeup sources.

**Link time** –

220 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Container Name** EcuMWakeupSource **Parent Container** [EcuMCommonConfiguration](#page-206-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

min = 5 max = 31

**Included Parameters**

**No Included Containers**

**Parameter Name** EcuMCheckWakeupTimeout **Parent Container** [EcuMWakeupSource](#page-219-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 10] **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**out** d

**Parameter Name Multiplicity ECUC ID**

[EcuMCheckWakeupTimeout](#page-220-0) 0..1 [\[ECUC\\_EcuM\\_00208\]](#page-220-1) [EcuMValidationTimeout](#page-221-0) 0..1 [\[ECUC\\_EcuM\\_00148\]](#page-221-2) [EcuMWakeupSourceId](#page-221-1) 1 [\[ECUC\\_EcuM\\_00151\]](#page-221-3) [EcuMWakeupSourcePolling](#page-222-0) 1 [\[ECUC\\_EcuM\\_00153\]](#page-222-1) [EcuMComMChannelRef](#page-222-2) 0..\* [\[ECUC\\_EcuM\\_00101\]](#page-222-3) [EcuMComMPNCRef](#page-222-4) 0..\* [\[ECUC\\_EcuM\\_00228\]](#page-222-5) [EcuMResetReasonRef](#page-223-0) 0..\* [\[ECUC\\_EcuM\\_00128\]](#page-223-1)

<span id="page-220-1"></span>**[ECUC\_EcuM\_00208] Definition of EcucFloatParamDef EcuMCheckWakeupTime-**

**Description** This Parameter is the initial Value for the Time of the EcuM to delay shut down of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

221 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

The unit is in seconds.

<span id="page-220-0"></span>ECU if the check of the Wakeup Source is done asynchronously (CheckWakeupTimer).

<span id="page-221-2"></span>**[ECUC\_EcuM\_00148] Definition of EcucFloatParamDef EcuMValidationTimeout**

<span id="page-221-0"></span>validation of a wakeup event) can be defined for each wakeup source independently.

When the timeout is not instantiated, there is no validation routine and the ECU

**Description** The validation timeout (period for which the ECU State Manager will wait for the

Manager shall not validate the wakeup source.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The timeout is specified in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-221-3"></span>**[ECUC\_EcuM\_00151] Definition of EcucIntegerParamDef EcuMWakeupSourceId**

**Description** This parameter defines the identifier of this wakeup source. The first five bits are

**Link time** –

**Post-build time** –

222 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-221-1"></span>reserved values from the EcuM\_WakeupSourceType.

**Pre-compile time** X All Variants

d

c

d

c

**Parameter Name** EcuMValidationTimeout **Parent Container** [EcuMWakeupSource](#page-219-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMWakeupSourceId **Parent Container** [EcuMWakeupSource](#page-219-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 5 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-222-1"></span>**[ECUC\_EcuM\_00153] Definition of EcucBooleanParamDef EcuMWakeupSource**

<span id="page-222-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter could reference multiple Networks (channels) defined in the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-222-5"></span>**[ECUC\_EcuM\_00228] Definition of EcucReferenceDef EcuMComMPNCRef** d

**Description** This is a reference to a one or more PNC's defined in the Communication Manager.

5

223 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

communication channel.

**Type** Symbolic name reference to ComMChannel

<span id="page-222-3"></span>**[ECUC\_EcuM\_00101] Definition of EcucReferenceDef EcuMComMChannelRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-222-2"></span>Communication Manager. No reference indicates that the wakeup source is not a

<span id="page-222-4"></span>No reference indicates that the wakeup source is not assigned to a partial network.

**Description** This parameter describes if the wakeup source needs polling.

**Polling** d

c

c

**Parameter Name** EcuMWakeupSourcePolling **Parent Container** [EcuMWakeupSource](#page-219-1)

**Type** EcucBooleanParamDef

**Parameter Name** EcuMComMChannelRef **Parent Container** [EcuMWakeupSource](#page-219-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMComMPNCRef **Parent Container** [EcuMWakeupSource](#page-219-1)

**Type** Symbolic name reference to ComMPnc

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-223-1"></span>**[ECUC\_EcuM\_00128] Definition of EcucReferenceDef EcuMResetReasonRef** d

**Description** This parameter describes the mapping of reset reasons detected by the MCU driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

224 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-223-0"></span>into wakeup sources.

**Type** Symbolic name reference to McuResetReasonConf

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EcuMResetReasonRef **Parent Container** [EcuMWakeupSource](#page-219-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

EcuMCommonConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+destination

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32

<span id="page-224-0"></span>**10.2 EcuM-Flex Containers and configuration parameters**

EcuMGeneral: EcucParamConfContainerDef

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EcuMConfiguration: EcucParamConfContainerDef

**Figure 10.9: EcuMFlex configuration overview**

EcuMResetLoopDetection: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMAlarmClockPresent: EcucBooleanParamDef

EcuMAlarmWakeupSource: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcuMSetProgrammableInterrupts: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

+parameter

EcuMModeHandling: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: EcuMFlexGeneral configuration overview**

**[ECUC\_EcuM\_00168] Definition of EcucParamConfContainerDef EcuMFlexGen-**

225 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

+container

EcuM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-224-1"></span>**10.2.1 EcuMFlexGeneral**

**eral** d

EcuMFlexGeneral: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** EcuMFlexGeneral

**Parameter Name** EcuMAlarmClockPresent **Parent Container** [EcuMFlexGeneral](#page-225-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMModeHandling **Parent Container** [EcuMFlexGeneral](#page-225-2)

**Multiplicity** 0..1

**Description** If false, Run Request Protocol is not performed.

**Value Configuration Class**

<span id="page-225-2"></span>MFlex.

**Description** This container holds the general, pre-compile configuration parameters for the Ecu

Only applicable if EcuMFlex is implemented.

**Link time** –

**Post-build time** –

[EcuMAlarmClockPresent](#page-225-0) 1 [\[ECUC\\_EcuM\\_00199\]](#page-225-3) [EcuMModeHandling](#page-225-1) 0..1 [\[ECUC\\_EcuM\\_00221\]](#page-225-4) [EcuMResetLoopDetection](#page-226-0) 0..1 [\[ECUC\\_EcuM\\_00171\]](#page-226-1) [EcuMSetProgrammableInterrupts](#page-226-2) 0..1 [\[ECUC\\_EcuM\\_00210\]](#page-226-3) [EcuMAlarmWakeupSource](#page-227-0) 0..1 [\[ECUC\\_EcuM\\_00200\]](#page-227-1)

**Description** This flag indicates whether the optional AlarmClock feature is present.

**Link time** –

**Post-build time** –

<span id="page-225-4"></span>**[ECUC\_EcuM\_00221] Definition of EcucBooleanParamDef EcuMModeHandling** d

<span id="page-225-1"></span>5

226 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-225-3"></span>**[ECUC\_EcuM\_00199] Definition of EcucBooleanParamDef EcuMAlarmClock**

<span id="page-225-0"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

**Parent Container** [EcuM](#page-202-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Present** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-226-1"></span>**[ECUC\_EcuM\_00171] Definition of EcucBooleanParamDef EcuMResetLoopDe-**

**Description** If false, no reset loop detection is performed. If this configuration parameter exists and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** If this configuration parameter exists and is to true, the callout "EcuM\_AL\_Set

<span id="page-226-3"></span>**[ECUC\_EcuM\_00210] Definition of EcucBooleanParamDef EcuMSetPro-**

<span id="page-226-2"></span>5

227 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

(during StartPreOS).

<span id="page-226-0"></span>is set to true, the callout "EcuM\_LoopDetection" is called during startup of EcuM

ProgrammableInterrupts" is called during startup of EcuM (during StartPreOS).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMResetLoopDetection

**Type** EcucBooleanParamDef

**Parent Container** [EcuMFlexGeneral](#page-225-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMSetProgrammableInterrupts

**Parent Container** [EcuMFlexGeneral](#page-225-2)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**grammableInterrupts** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**tection** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-227-1"></span>**[ECUC\_EcuM\_00200] Definition of EcucReferenceDef EcuMAlarmWakeupSource**

**Description** This parameter describes the reference to the EcuMWakeupSource being used for the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

228 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-227-0"></span>EcuM AlarmClock.

**Type** Symbolic name reference to [EcuMWakeupSource](#page-219-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMAlarmWakeupSource

**Parent Container** [EcuMFlexGeneral](#page-225-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

EcuMResetModeId: EcucIntegerParamDef

symbolicNameValue = true

EcuMShutdownCauseId: EcucIntegerParamDef

symbolicNameValue = true

McuModeSettingConf: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcuMAlarmClockId: EcucIntegerParamDef

symbolicNameValue = true

EcuMAlarmClockTimeOut: EcucFloatParamDef

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcuMGoDownAllowedUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

+destination

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+subContainer

+destination

+destination

+reference

+destination

+destination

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

+subContainer

+reference

+subContainer

EcuMAlarmClockUser: EcucReferenceDef requiresSymbolicNameValue = true

+reference

EcuMSetClockAllowedUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

+reference

EcuMGoDownAllowedUsers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.11: EcuMFlexConfiguration configuration overview**

**[ECUC\_EcuM\_00167] Definition of EcucParamConfContainerDef EcuMFlexCon-**

229 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

+subContainer

**figuration** d

+subContainer

EcuMSetClockAllowedUsers: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-228-0"></span>**10.2.2 EcuMFlexConfiguration**

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

The name of these conatiners allows giving a symbolic name to

to a software component or another appropriate entity in the

are allowed to call the EcuM\_GoDownHaltPoll API (only applies in the case that the previously set shutdown target is TARGET\_

name of these containers allows one of the following symbolic

causes. The name of these containers allows to give one of the following symbolic names to the different shut down causes: • ECUM\_CAUSE\_ECU\_STATE - ECU state machine entered a

• ECUM\_CAUSE\_DCM - Dcm requests shutdown (split into

• ECUM\_CAUSE\_WDGM - WdgM detected failure,

system which uses the EcuMFlex Interfaces.

names to be given to the different reset modes:

are allowed to call the EcuM\_SetClock API.

**Container Name** EcuMFlexConfiguration **Parent Container** [EcuMConfiguration](#page-205-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** This container contains the configuration (parameters) of the EcuMFlex.

<span id="page-229-0"></span>Only applicable if EcuMFlex is implemented.

**Link time** –

**Post-build time** –

[EcuMNormalMcuModeRef](#page-230-1) 1 [\[ECUC\\_EcuM\\_00204\]](#page-230-2) [EcuMPartitionRef](#page-230-3) 0..\* [\[ECUC\\_EcuM\\_00217\]](#page-230-4)

[EcuMAlarmClock](#page-231-0) 0..\* These containers describe the configured alarm clocks.

[EcuMDriverInitListBswM](#page-234-0) 0..\* This container holds a list of modules to be initialized by the Bsw M. [EcuMFlexUserConfig](#page-233-0) 1..256 These containers describe the identifiers that are needed to refer

[EcuMGoDownAllowedUsers](#page-235-1) 0..1 This container describes the collection of allowed users which

[EcuMResetMode](#page-236-1) 1..256 These containers describe the configured reset modes. The

[EcuMSetClockAllowedUsers](#page-238-0) 0..1 This container describes the collection of allowed users which

[EcuMShutdownCause](#page-237-1) 1..256 These containers describe the configured shut down or reset

230 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

one alarm clock.

RESET or TARGET\_OFF).

• ECUM\_RESET\_MCU • ECUM\_RESET\_WDG • ECUM\_RESET\_IO.

state for shutdown,

UDS services?),

• and values from configuration.

<span id="page-230-2"></span>**[ECUC\_EcuM\_00204] Definition of EcucReferenceDef EcuMNormalMcuModeRef**

**Description** This parameter is a reference to the normal MCU mode to be restored after a sleep.

**Link time** –

<span id="page-230-3"></span>**Post-build time** –

<span id="page-230-4"></span>**[ECUC\_EcuM\_00217] Definition of EcucReferenceDef EcuMPartitionRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_EcuM\_00184] Definition of EcucParamConfContainerDef EcuMAlarm**

231 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Description** Reference denotes the partition a EcuM shall run inside. Please note that in case of a multicore ECU this reference is mandatory.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-230-1"></span>**Pre-compile time** X All Variants

**Parameter Name** EcuMNormalMcuModeRef **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Type** Symbolic name reference to McuModeSettingConf

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EcuMPartitionRef **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

<span id="page-230-0"></span>**10.2.3 EcuMAlarmClock**

**Value Configuration Class**

d

c

c

**Clock** d

<span id="page-231-0"></span>The name of these conatiners allows giving a symbolic name to one alarm clock.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[EcuMAlarmClockId](#page-231-1) 1 [\[ECUC\\_EcuM\\_00186\]](#page-231-2) [EcuMAlarmClockTimeOut](#page-231-3) 1 [\[ECUC\\_EcuM\\_00188\]](#page-231-4) [EcuMAlarmClockUser](#page-232-1) 1 [\[ECUC\\_EcuM\\_00195\]](#page-232-2)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This parameter allows to define a timeout for this alarm clock.

<span id="page-231-4"></span>**[ECUC\_EcuM\_00188] Definition of EcucFloatParamDef EcuMAlarmClockTime**

<span id="page-231-3"></span>5

232 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-231-2"></span>**[ECUC\_EcuM\_00186] Definition of EcucIntegerParamDef EcuMAlarmClockId** d

<span id="page-231-1"></span>**Pre-compile time** X All Variants

**Container Name** EcuMAlarmClock **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Parameter Name** EcuMAlarmClockId **Parent Container** [EcuMAlarmClock](#page-231-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. INF]

**Parameter Name** EcuMAlarmClockTimeOut **Parent Container** [EcuMAlarmClock](#page-231-0)

**Type** EcucFloatParamDef

**Description** This ID identifies this alarmclock.

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Out** d

**Description** These containers describe the configured alarm clocks.

**Parameter Name Multiplicity ECUC ID**

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Link time** –

**Post-build time** –

<span id="page-232-2"></span>**[ECUC\_EcuM\_00195] Definition of EcucReferenceDef EcuMAlarmClockUser** d

**Link time** –

**Post-build time** –

EcuMFlexUser: EcucIntegerParamDef

symbolicNameValue = true

EcuMFlexEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

**Figure 10.12: EcuMFlexUserConfig configuration overview**

**[ECUC\_EcuM\_00201] Definition of EcucParamConfContainerDef EcuMFlexUser**

233 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

min = 0 max = 255

+parameter

**Description** This parameter allows an alarm to be assigned to a user.

**Type** Symbolic name reference to [EcuMFlexUserConfig](#page-233-0)

**Pre-compile time** X All Variants

<span id="page-232-1"></span>**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-232-0"></span>**10.2.4 EcuMDriverInitListBswM**

EcuMFlexUserConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**Scope / Dependency** scope: local

**Parameter Name** EcuMAlarmClockUser **Parent Container** [EcuMAlarmClock](#page-231-0)

**Value Configuration Class**

c

c

**Config** d

**Container Name** EcuMFlexUserConfig **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Post-Build Variant Multiplicity** false

**Parameter Name** EcuMFlexUser **Parent Container** [EcuMFlexUserConfig](#page-233-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Parameter Name** EcuMFlexEcucPartitionRef **Parent Container** [EcuMFlexUserConfig](#page-233-0)

**Type** Reference to EcucPartition

**Description** Parameter used to identify one user.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**Description** These containers describe the identifiers that are needed to refer to a software

**Link time** –

**Post-build time** –

[EcuMFlexUser](#page-233-1) 1 [\[ECUC\\_EcuM\\_00146\]](#page-233-2) [EcuMFlexEcucPartitionRef](#page-233-3) 0..1 [\[ECUC\\_EcuM\\_00203\]](#page-233-4)

<span id="page-233-2"></span>**[ECUC\_EcuM\_00146] Definition of EcucIntegerParamDef EcuMFlexUser** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Denotes in which "EcucPartition" the user of the EcuM is executed.

<span id="page-233-4"></span>**[ECUC\_EcuM\_00203] Definition of EcucReferenceDef EcuMFlexEcucPartitionRef**

<span id="page-233-3"></span>5

234 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-233-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Interfaces.

**Parameter Name Multiplicity ECUC ID**

<span id="page-233-0"></span>component or another appropriate entity in the system which uses the EcuMFlex

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

EcuMDriverInitItem: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

EcuMEcucCoreDefinitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container holds a list of modules to be initialized by the BswM.

+reference

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+reference

+destination

**Figure 10.13: EcuMFlexDriverInitListBswM configuration overview**

**[ECUC\_EcuM\_00226] Definition of EcucParamConfContainerDef EcuMDriverInit**

<span id="page-234-0"></span>5

235 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

+parameter

+parameter

EcuMModuleService: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

EcucModuleConfigurationValues

EcuMModuleRef: EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

+ implementationConfigVariant: EcucConfigurationVariantEnum [0..1]

+literal

+literal

+literal

+ ecucDefEdition: RevisionLabelString [0..1]

+ postBuildVariantUsed: Boolean [0..1]

EcuMModuleParameter: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucCoreDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

+subContainer

**Container Name** EcuMDriverInitListBswM **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

EcuMFlexConfiguration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcuMDriverInitListBswM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**ListBswM** d

c

AUTOSAR CP R24-11

ARElement

POSTBUILD\_PTR: EcucEnumerationLiteralDef

NULL\_PTR: EcucEnumerationLiteralDef

VOID: EcucEnumerationLiteralDef

4

**Link time** –

**Post-build time** –

[EcuMDriverInitItem](#page-214-0) 1..\* These containers describe the entries in a driver init list.

**[ECUC\_EcuM\_00206] Definition of EcucParamConfContainerDef EcuMGoDown**

**Description** This container describes the collection of allowed users which are allowed to call the

target is TARGET\_RESET or TARGET\_OFF).

**Link time** –

**Post-build time** –

[EcuMGoDownAllowedUserRef](#page-235-2) 1..\* [\[ECUC\\_EcuM\\_00207\]](#page-235-3)

<span id="page-235-3"></span>**[ECUC\_EcuM\_00207] Definition of EcucReferenceDef EcuMGoDownAllowed**

<span id="page-235-2"></span>5

236 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

<span id="page-235-1"></span>EcuM\_GoDownHaltPoll API (only applies in the case that the previously set shutdown

**Container Name Multiplicity Scope / Dependency**

<span id="page-235-0"></span>**10.2.5 EcuMGoDownAllowedUsers**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**UserRef** d

**Container Name** EcuMGoDownAllowedUsers **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Parameter Name** EcuMGoDownAllowedUserRef **Parent Container** [EcuMGoDownAllowedUsers](#page-235-1) **Description** This references an allowed user.

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**AllowedUsers** d

c

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_EcuM\_00172] Definition of EcucParamConfContainerDef EcuMReset**

**Description** These containers describe the configured reset modes. The name of these containers

**Link time** –

**Post-build time** –

[EcuMResetModeId](#page-237-2) 1 [\[ECUC\\_EcuM\\_00173\]](#page-237-3)

237 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

• ECUM\_RESET\_MCU • ECUM\_RESET\_WDG • ECUM\_RESET\_IO.

**Parameter Name Multiplicity ECUC ID**

<span id="page-236-1"></span>allows one of the following symbolic names to be given to the different reset modes:

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to [EcuMFlexUserConfig](#page-233-0)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** EcuMResetMode **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

<span id="page-236-0"></span>**10.2.6 EcuMResetMode**

**Value Configuration Class**

c

**Mode** d

<span id="page-237-3"></span>**[ECUC\_EcuM\_00173] Definition of EcucIntegerParamDef EcuMResetModeId** d

**Description** This ID identifies this reset mode in services like EcuM\_SelectShutdownTarget.

**Link time** –

**Post-build time** –

**[ECUC\_EcuM\_00175] Definition of EcucParamConfContainerDef EcuMShutdown**

**Description** These containers describe the configured shut down or reset causes. The name of

• and values from configuration.

**Link time** –

**Post-build time** –

[EcuMShutdownCauseId](#page-238-1) 1 [\[ECUC\\_EcuM\\_00176\]](#page-238-2)

238 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

• ECUM\_CAUSE\_WDGM - WdgM detected failure,

**Pre-compile time** X All Variants

shut down causes:

**Parameter Name Multiplicity ECUC ID**

<span id="page-237-1"></span>these containers allows to give one of the following symbolic names to the different

• ECUM\_CAUSE\_ECU\_STATE - ECU state machine entered a state for shutdown,

• ECUM\_CAUSE\_DCM - Dcm requests shutdown (split into UDS services?),

<span id="page-237-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parameter Name** EcuMResetModeId **Parent Container** [EcuMResetMode](#page-236-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Cause** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-237-0"></span>**10.2.7 EcuMSetClockAllowedUsers**

**Container Name** EcuMShutdownCause **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-238-2"></span>**[ECUC\_EcuM\_00176] Definition of EcucIntegerParamDef EcuMShutdownCause**

<span id="page-238-1"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**[ECUC\_EcuM\_00197] Definition of EcucParamConfContainerDef EcuMSetClock**

**Description** This container describes the collection of allowed users which are allowed to call the

**Link time** –

**Post-build time** –

[EcuMSetClockAllowedUserRef](#page-238-3) 1..\* [\[ECUC\\_EcuM\\_00198\]](#page-238-4)

<span id="page-238-4"></span>**[ECUC\_EcuM\_00198] Definition of EcucReferenceDef EcuMSetClockAllowed**

**Description** These parameters describe the references to the users which are allowed to call the

<span id="page-238-3"></span>5

239 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

<span id="page-238-0"></span>EcuM\_SetClock API.

**Parameter Name Multiplicity ECUC ID**

EcuM\_SetClock API.

**Id** d

c

**Parameter Name** EcuMShutdownCauseId **Parent Container** [EcuMShutdownCause](#page-237-1)

**Multiplicity** 1

**Value Configuration Class**

**AllowedUsers** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**UserRef** d

**Container Name** EcuMSetClockAllowedUsers **Parent Container** [EcuMFlexConfiguration](#page-229-0)

**Parameter Name** EcuMSetClockAllowedUserRef **Parent Container** [EcuMSetClockAllowedUsers](#page-238-0)

**Multiplicity** 1..\*

**Description** This ID identifies this shut down cause.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Currently there exists no published information except the ones specified in SWS BSW

240 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to [EcuMFlexUserConfig](#page-233-0)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-239-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

General.

<span id="page-240-0"></span>**A Not applicable requirements**

09279

dThese requirements are not applicable to this specification.c

241 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

*Upstream requirements:* SRS\_BSW\_00167, SRS\_BSW\_00406, SRS\_BSW\_00437, SRS\_BSW\_-

00168, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00450, SRS\_BSW\_00170, SRS\_BSW\_- 00345, SRS\_BSW\_00369, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00389, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_- 00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00419, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_- 00471, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00490, SRS\_BSW\_00492, SRS\_ModeMgm\_00049, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09071, SRS\_ModeMgm\_09078, SRS\_ModeMgm\_- 09080, SRS\_ModeMgm\_09081, SRS\_ModeMgm\_09083, SRS\_- ModeMgm\_09084, SRS\_ModeMgm\_09085, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_09090, SRS\_ModeMgm\_- 09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_- ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09132, SRS\_ModeMgm\_09133, SRS\_ModeMgm\_- 09141, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_09149, SRS\_- ModeMgm\_09155, SRS\_ModeMgm\_09156, SRS\_ModeMgm\_09157, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_- 09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09162, SRS\_- ModeMgm\_09163, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09174, SRS\_ModeMgm\_- 09175, SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_- ModeMgm\_09178, SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09183, SRS\_ModeMgm\_- 09184, SRS\_ModeMgm\_09207, SRS\_ModeMgm\_09220, SRS\_- ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226, SRS\_ModeMgm\_- 09228, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09230, SRS\_- ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09233, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_- 09243, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09246, SRS\_- ModeMgm\_09247, SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09249, SRS\_ModeMgm\_09250, SRS\_ModeMgm\_09251, SRS\_ModeMgm\_- 09253, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_09256, SRS\_- ModeMgm\_09257, SRS\_ModeMgm\_09258, SRS\_ModeMgm\_09259, SRS\_ModeMgm\_09260, SRS\_ModeMgm\_09261, SRS\_ModeMgm\_- 09262, SRS\_ModeMgm\_09263, SRS\_ModeMgm\_09265, SRS\_- ModeMgm\_09266, SRS\_ModeMgm\_09267, SRS\_ModeMgm\_09268, SRS\_ModeMgm\_09269, SRS\_ModeMgm\_09278, SRS\_ModeMgm\_-

<span id="page-240-1"></span>**[SWS\_EcuM\_NA\_00000]**

<span id="page-241-0"></span>**B Change history of AUTOSAR traceable items**

[\[SWS\\_EcuM\\_04152\]](#page-47-2) [\[SWS\\_EcuM\\_91006\]](#page-152-3) [\[SWS\\_EcuM\\_91007\]](#page-128-3)

**AUTOSAR Release R21-11**

<span id="page-241-2"></span>**B.1.1 Added Specification Items in R21-11**

<span id="page-241-3"></span>**B.1.2 Changed Specification Items in R21-11**

<span id="page-241-4"></span>**B.1.3 Deleted Specification Items in R21-11**

**AUTOSAR Release R22-11**

<span id="page-241-6"></span>**B.2.1 Added Specification Items in R22-11**

<span id="page-241-7"></span>**B.2.2 Changed Specification Items in R22-11**

[SWS\_EcuM\_04125]

none

<span id="page-241-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_EcuM\\_04148\]](#page-60-0) [\[SWS\\_EcuM\\_04149\]](#page-61-3) [\[SWS\\_EcuM\\_04150\]](#page-61-2) [\[SWS\\_EcuM\\_04151\]](#page-47-1)

[\[SWS\\_EcuM\\_02337\]](#page-126-1) [\[SWS\\_EcuM\\_02788\]](#page-125-1) [\[SWS\\_EcuM\\_02810\]](#page-109-2) [\[SWS\\_EcuM\\_02858\]](#page-159-1) [\[SWS\\_EcuM\\_02867\]](#page-140-2) [\[SWS\\_EcuM\\_02868\]](#page-141-1) [\[SWS\\_EcuM\\_02904\]](#page-142-4) [\[SWS\\_EcuM\\_02987\]](#page-154-1) [\[SWS\\_EcuM\\_03011\]](#page-162-3) [\[SWS\\_EcuM\\_03012\]](#page-164-4) [\[SWS\\_EcuM\\_03020\]](#page-57-0) [\[SWS\\_EcuM\\_03023\]](#page-121-1) [\[SWS\\_EcuM\\_03024\]](#page-120-1) [\[SWS\\_EcuM\\_03025\]](#page-121-2) [\[SWS\\_EcuM\\_03026\]](#page-122-1) [\[SWS\\_EcuM\\_04033\]](#page-106-4) [\[SWS\\_EcuM\\_04091\]](#page-62-1) [\[SWS\\_EcuM\\_04098\]](#page-153-2) [\[SWS\\_EcuM\\_04105\]](#page-166-1) [\[SWS\\_EcuM\\_04109\]](#page-167-4) [\[SWS\\_EcuM\\_04117\]](#page-103-0) [\[SWS\\_EcuM\\_04119\]](#page-104-1) [\[SWS\\_EcuM\\_04123\]](#page-119-1) [\[SWS\\_EcuM\\_04124\]](#page-119-2) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04139\]](#page-107-3) [\[SWS\\_EcuM\\_04144\]](#page-104-2) [\[SWS\\_EcuM\\_91003\]](#page-108-4)

[SWS\_EcuM\_02927] [SWS\_EcuM\_02929] [SWS\_EcuM\_03009] [SWS\_EcuM\_04080]

<span id="page-241-5"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_EcuM\\_02810\]](#page-109-2) [\[SWS\\_EcuM\\_02811\]](#page-116-3) [\[SWS\\_EcuM\\_02812\]](#page-118-3) [\[SWS\\_EcuM\\_02813\]](#page-115-4) [\[SWS\\_EcuM\\_02822\]](#page-123-4) [\[SWS\\_EcuM\\_02824\]](#page-124-2) [\[SWS\\_EcuM\\_02825\]](#page-125-2) [\[SWS\\_EcuM\\_02826\]](#page-139-3) [\[SWS\\_EcuM\\_02827\]](#page-128-4) [\[SWS\\_EcuM\\_02828\]](#page-129-3) [\[SWS\\_EcuM\\_02829\]](#page-140-3) [\[SWS\\_EcuM\\_02830\]](#page-130-3) [\[SWS\\_EcuM\\_02831\]](#page-131-3) [\[SWS\\_EcuM\\_02835\]](#page-137-3) [\[SWS\\_EcuM\\_02836\]](#page-138-1) [\[SWS\\_EcuM\\_02837\]](#page-158-2) [\[SWS\\_EcuM\\_02838\]](#page-117-1) [\[SWS\\_EcuM\\_02858\]](#page-159-1) [\[SWS\\_EcuM\\_02859\]](#page-160-1) [\[SWS\\_EcuM\\_02904\]](#page-142-4) [\[SWS\\_EcuM\\_02905\]](#page-144-2) [\[SWS\\_EcuM\\_02906\]](#page-144-3) [\[SWS\\_EcuM\\_02907\]](#page-145-1) [\[SWS\\_EcuM\\_02916\]](#page-146-4)

242 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[\[SWS\\_EcuM\\_02917\]](#page-147-1) [\[SWS\\_EcuM\\_02918\]](#page-149-3) [\[SWS\\_EcuM\\_02919\]](#page-150-2) [\[SWS\\_EcuM\\_02920\]](#page-148-1) [\[SWS\\_EcuM\\_02921\]](#page-153-1) [\[SWS\\_EcuM\\_02922\]](#page-154-2) [\[SWS\\_EcuM\\_02923\]](#page-155-1) [\[SWS\\_EcuM\\_02924\]](#page-156-2) [\[SWS\\_EcuM\\_02925\]](#page-157-2) [\[SWS\\_EcuM\\_02926\]](#page-157-3) [\[SWS\\_EcuM\\_02928\]](#page-151-1) [\[SWS\\_EcuM\\_03011\]](#page-162-3) [\[SWS\\_EcuM\\_03012\]](#page-164-4) [\[SWS\\_EcuM\\_03017\]](#page-173-1) [\[SWS\\_EcuM\\_04032\]](#page-107-2) [\[SWS\\_EcuM\\_04038\]](#page-110-3) [\[SWS\\_EcuM\\_04040\]](#page-112-1) [\[SWS\\_EcuM\\_04041\]](#page-113-2) [\[SWS\\_EcuM\\_04044\]](#page-114-3) [\[SWS\\_EcuM\\_04045\]](#page-175-0) [\[SWS\\_EcuM\\_04050\]](#page-126-4) [\[SWS\\_EcuM\\_04051\]](#page-127-1) [\[SWS\\_EcuM\\_04054\]](#page-132-4) [\[SWS\\_EcuM\\_04057\]](#page-133-3) [\[SWS\\_EcuM\\_04061\]](#page-134-4) [\[SWS\\_EcuM\\_04062\]](#page-135-1) [\[SWS\\_EcuM\\_04063\]](#page-136-3) [\[SWS\\_EcuM\\_04064\]](#page-136-2) [\[SWS\\_EcuM\\_04065\]](#page-149-4) [\[SWS\\_EcuM\\_04085\]](#page-143-2) [\[SWS\\_EcuM\\_04091\]](#page-62-1) [\[SWS\\_EcuM\\_04096\]](#page-152-2) [\[SWS\\_EcuM\\_04101\]](#page-176-0) [\[SWS\\_EcuM\\_04102\]](#page-175-1) [\[SWS\\_EcuM\\_04105\]](#page-166-1) [\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2) [\[SWS\\_EcuM\\_04109\]](#page-167-4) [\[SWS\\_EcuM\\_04110\]](#page-173-2) [\[SWS\\_EcuM\\_04111\]](#page-172-3) [\[SWS\\_EcuM\\_04112\]](#page-174-1) [\[SWS\\_EcuM\\_04113\]](#page-173-0) [\[SWS\\_EcuM\\_04120\]](#page-111-3) [\[SWS\\_EcuM\\_04122\]](#page-118-4) [\[SWS\\_EcuM\\_04124\]](#page-119-2) [\[SWS\\_EcuM\\_04127\]](#page-120-2) [\[SWS\\_EcuM\\_04128\]](#page-121-3) [\[SWS\\_EcuM\\_04129\]](#page-122-2) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04135\]](#page-174-2) [\[SWS\\_EcuM\\_04136\]](#page-176-1) [\[SWS\\_EcuM\\_04137\]](#page-146-3) [\[SWS\\_EcuM\\_91001\]](#page-161-4) [\[SWS\\_EcuM\\_91002\]](#page-116-4) [\[SWS\\_EcuM\\_91003\]](#page-108-4) [\[SWS\\_EcuM\\_91004\]](#page-174-0) [\[SWS\\_EcuM\\_91005\]](#page-114-2) [\[SWS\\_EcuM\\_91006\]](#page-152-3) [\[SWS\\_EcuM\\_91007\]](#page-128-3) [\[SWS\\_EcuM\\_91008\]](#page-175-2)

<span id="page-242-1"></span>**B.3 Traceable item history of this document according to**

243 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

[\[SWS\\_EcuM\\_NA\\_00000\]](#page-240-1)

none

none

<span id="page-242-0"></span>**B.2.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-242-2"></span>**B.3.1 Added Specification Items in R23-11**

<span id="page-242-3"></span>**B.3.2 Changed Specification Items in R23-11**

<span id="page-242-4"></span>**B.3.3 Deleted Specification Items in R23-11**

[\[SWS\\_EcuM\\_02932\]](#page-40-1) [\[SWS\\_EcuM\\_03021\]](#page-47-3) [\[SWS\\_EcuM\\_04033\]](#page-106-4)

[\[SWS\\_EcuM\\_02934\]](#page-40-2) [\[SWS\\_EcuM\\_04037\]](#page-106-2)

<span id="page-243-0"></span>**B.4 Traceable item history of this document according to**

[\[ECUC\\_EcuM\\_00105\]](#page-209-2) [\[ECUC\\_EcuM\\_00106\]](#page-211-3) [\[ECUC\\_EcuM\\_00205\]](#page-210-3) [\[SWS\\_EcuM\\_-](#page-123-2) [00624\]](#page-123-2) [\[SWS\\_EcuM\\_01117\]](#page-139-4) [\[SWS\\_EcuM\\_01156\]](#page-129-2) [\[SWS\\_EcuM\\_02156\]](#page-125-3) [\[SWS\\_-](#page-126-2) [EcuM\\_02157\]](#page-126-2) [\[SWS\\_EcuM\\_02165\]](#page-113-1) [\[SWS\\_EcuM\\_02166\]](#page-113-3) [\[SWS\\_EcuM\\_02171\]](#page-140-1) [\[SWS\\_EcuM\\_02172\]](#page-129-1) [\[SWS\\_EcuM\\_02181\]](#page-39-1) [\[SWS\\_EcuM\\_02185\]](#page-123-3) [\[SWS\\_EcuM\\_02188\]](#page-73-2) [\[SWS\\_EcuM\\_02247\]](#page-137-2) [\[SWS\\_EcuM\\_02336\]](#page-126-3) [\[SWS\\_EcuM\\_02337\]](#page-126-1) [\[SWS\\_EcuM\\_02345\]](#page-141-0) [\[SWS\\_EcuM\\_02389\]](#page-54-1) [\[SWS\\_EcuM\\_02411\]](#page-35-2) [\[SWS\\_EcuM\\_02479\]](#page-68-2) [\[SWS\\_EcuM\\_02496\]](#page-69-1) [\[SWS\\_EcuM\\_02532\]](#page-131-1) [\[SWS\\_EcuM\\_02533\]](#page-131-2) [\[SWS\\_EcuM\\_02539\]](#page-59-0) [\[SWS\\_EcuM\\_02546\]](#page-150-1) [\[SWS\\_EcuM\\_02559\]](#page-44-1) [\[SWS\\_EcuM\\_02561\]](#page-45-0) [\[SWS\\_EcuM\\_02562\]](#page-45-1) [\[SWS\\_EcuM\\_02565\]](#page-67-0) [\[SWS\\_EcuM\\_02566\]](#page-67-1) [\[SWS\\_EcuM\\_02572\]](#page-70-2) [\[SWS\\_EcuM\\_02585\]](#page-124-1) [\[SWS\\_EcuM\\_02589\]](#page-132-2) [\[SWS\\_EcuM\\_02601\]](#page-71-2) [\[SWS\\_EcuM\\_02603\]](#page-39-0) [\[SWS\\_EcuM\\_02623\]](#page-36-0) [\[SWS\\_EcuM\\_02625\]](#page-71-3) [\[SWS\\_EcuM\\_02645\]](#page-141-2) [\[SWS\\_EcuM\\_02683\]](#page-130-2) [\[SWS\\_EcuM\\_02684\]](#page-37-0) [\[SWS\\_EcuM\\_02707\]](#page-139-5) [\[SWS\\_EcuM\\_02709\]](#page-69-2) [\[SWS\\_EcuM\\_02710\]](#page-69-3) [\[SWS\\_EcuM\\_02712\]](#page-69-4) [\[SWS\\_EcuM\\_02730\]](#page-44-2) [\[SWS\\_EcuM\\_02756\]](#page-46-3) [\[SWS\\_EcuM\\_02788\]](#page-125-1) [\[SWS\\_EcuM\\_02790\]](#page-141-3) [\[SWS\\_EcuM\\_02791\]](#page-141-4) [\[SWS\\_EcuM\\_02794\]](#page-111-1) [\[SWS\\_EcuM\\_02795\]](#page-111-2) [\[SWS\\_EcuM\\_02796\]](#page-42-0) [\[SWS\\_EcuM\\_02798\]](#page-43-1) [\[SWS\\_EcuM\\_02799\]](#page-43-2) [\[SWS\\_EcuM\\_02801\]](#page-110-2) [\[SWS\\_EcuM\\_02806\]](#page-117-2) [\[SWS\\_EcuM\\_02807\]](#page-130-1) [\[SWS\\_EcuM\\_02810\]](#page-109-2) [\[SWS\\_EcuM\\_02812\]](#page-118-3) [\[SWS\\_EcuM\\_02813\]](#page-115-4) [\[SWS\\_EcuM\\_02822\]](#page-123-4) [\[SWS\\_EcuM\\_02824\]](#page-124-2) [\[SWS\\_EcuM\\_02825\]](#page-125-2) [\[SWS\\_EcuM\\_02826\]](#page-139-3) [\[SWS\\_EcuM\\_02827\]](#page-128-4) [\[SWS\\_EcuM\\_02828\]](#page-129-3) [\[SWS\\_EcuM\\_02829\]](#page-140-3) [\[SWS\\_EcuM\\_02830\]](#page-130-3) [\[SWS\\_EcuM\\_02831\]](#page-131-3) [\[SWS\\_EcuM\\_02835\]](#page-137-3) [\[SWS\\_EcuM\\_02836\]](#page-138-1) [\[SWS\\_EcuM\\_02837\]](#page-158-2) [\[SWS\\_EcuM\\_02838\]](#page-117-1) [\[SWS\\_EcuM\\_02858\]](#page-159-1) [\[SWS\\_EcuM\\_02863\]](#page-55-1) [\[SWS\\_EcuM\\_02867\]](#page-140-2) [\[SWS\\_EcuM\\_02868\]](#page-141-1) [\[SWS\\_EcuM\\_02904\]](#page-142-4) [\[SWS\\_EcuM\\_02905\]](#page-144-2) [\[SWS\\_EcuM\\_02906\]](#page-144-3) [\[SWS\\_EcuM\\_02907\]](#page-145-1) [\[SWS\\_EcuM\\_02916\]](#page-146-4) [\[SWS\\_EcuM\\_02917\]](#page-147-1) [\[SWS\\_EcuM\\_02918\]](#page-149-3) [\[SWS\\_EcuM\\_02919\]](#page-150-2) [\[SWS\\_EcuM\\_02920\]](#page-148-1) [\[SWS\\_EcuM\\_02921\]](#page-153-1) [\[SWS\\_EcuM\\_02922\]](#page-154-2) [\[SWS\\_EcuM\\_02923\]](#page-155-1) [\[SWS\\_EcuM\\_02924\]](#page-156-2) [\[SWS\\_EcuM\\_02925\]](#page-157-2) [\[SWS\\_EcuM\\_02926\]](#page-157-3) [\[SWS\\_EcuM\\_02928\]](#page-151-1) [\[SWS\\_EcuM\\_02932\]](#page-40-1) [\[SWS\\_EcuM\\_02934\]](#page-40-2) [\[SWS\\_EcuM\\_02947\]](#page-44-3) [\[SWS\\_EcuM\\_02951\]](#page-54-2) [\[SWS\\_EcuM\\_02952\]](#page-48-0) [\[SWS\\_EcuM\\_02953\]](#page-48-1) [\[SWS\\_EcuM\\_02957\]](#page-73-3) [\[SWS\\_EcuM\\_02958\]](#page-73-4) [\[SWS\\_EcuM\\_02960\]](#page-55-2) [\[SWS\\_EcuM\\_02961\]](#page-56-1) [\[SWS\\_EcuM\\_02963\]](#page-58-3) [\[SWS\\_EcuM\\_02975\]](#page-68-3) [\[SWS\\_EcuM\\_02976\]](#page-69-5) [\[SWS\\_EcuM\\_02979\]](#page-164-3) [\[SWS\\_EcuM\\_02990\]](#page-21-3) [\[SWS\\_EcuM\\_03000\]](#page-138-2) [\[SWS\\_EcuM\\_03003\]](#page-129-4) [\[SWS\\_EcuM\\_03010\]](#page-54-3) [\[SWS\\_EcuM\\_03011\]](#page-162-3) [\[SWS\\_EcuM\\_03012\]](#page-164-4) [\[SWS\\_EcuM\\_03017\]](#page-173-1) [\[SWS\\_EcuM\\_03019\]](#page-110-4) [\[SWS\\_EcuM\\_03020\]](#page-57-0) [\[SWS\\_EcuM\\_03021\]](#page-47-3) [\[SWS\\_EcuM\\_03022\]](#page-32-3) [\[SWS\\_EcuM\\_03023\]](#page-121-1) [\[SWS\\_EcuM\\_03024\]](#page-120-1) [\[SWS\\_EcuM\\_03025\]](#page-121-2) [\[SWS\\_EcuM\\_03026\]](#page-122-1) [\[SWS\\_EcuM\\_04001\]](#page-58-2) [\[SWS\\_EcuM\\_04002\]](#page-61-4) [\[SWS\\_EcuM\\_04003\]](#page-63-0) [\[SWS\\_EcuM\\_04004\]](#page-69-6) [\[SWS\\_EcuM\\_04005\]](#page-73-6) [\[SWS\\_EcuM\\_04006\]](#page-74-1) [\[SWS\\_EcuM\\_04007\]](#page-74-2) [\[SWS\\_EcuM\\_04008\]](#page-74-3) [\[SWS\\_EcuM\\_04009\]](#page-77-2) [\[SWS\\_EcuM\\_04010\]](#page-77-3) [\[SWS\\_EcuM\\_04014\]](#page-83-1) [\[SWS\\_EcuM\\_04015\]](#page-83-2) [\[SWS\\_EcuM\\_04016\]](#page-85-2) [\[SWS\\_EcuM\\_04017\]](#page-86-0) [\[SWS\\_EcuM\\_04018\]](#page-86-1) [\[SWS\\_EcuM\\_04020\]](#page-90-0) [\[SWS\\_EcuM\\_04022\]](#page-91-1) [\[SWS\\_EcuM\\_04023\]](#page-93-1) [\[SWS\\_EcuM\\_04024\]](#page-93-2)

244 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

**AUTOSAR Release R24-11**

<span id="page-243-1"></span>**B.4.1 Added Specification Items in R24-11**

<span id="page-243-2"></span>**B.4.2 Changed Specification Items in R24-11**

none

[\[SWS\\_EcuM\\_04025\]](#page-95-0) [\[SWS\\_EcuM\\_04026\]](#page-96-0) [\[SWS\\_EcuM\\_04027\]](#page-97-1) [\[SWS\\_EcuM\\_04028\]](#page-97-2) [\[SWS\\_EcuM\\_04029\]](#page-98-0) [\[SWS\\_EcuM\\_04030\]](#page-99-0) [\[SWS\\_EcuM\\_04032\]](#page-107-2) [\[SWS\\_EcuM\\_04038\]](#page-110-3) [\[SWS\\_EcuM\\_04040\]](#page-112-1) [\[SWS\\_EcuM\\_04041\]](#page-113-2) [\[SWS\\_EcuM\\_04044\]](#page-114-3) [\[SWS\\_EcuM\\_04045\]](#page-175-0) [\[SWS\\_EcuM\\_04050\]](#page-126-4) [\[SWS\\_EcuM\\_04051\]](#page-127-1) [\[SWS\\_EcuM\\_04054\]](#page-132-4) [\[SWS\\_EcuM\\_04055\]](#page-133-1) [\[SWS\\_EcuM\\_04056\]](#page-133-2) [\[SWS\\_EcuM\\_04057\]](#page-133-3) [\[SWS\\_EcuM\\_04058\]](#page-134-1) [\[SWS\\_EcuM\\_04059\]](#page-134-2) [\[SWS\\_EcuM\\_04060\]](#page-134-3) [\[SWS\\_EcuM\\_04061\]](#page-134-4) [\[SWS\\_EcuM\\_04062\]](#page-135-1) [\[SWS\\_EcuM\\_04063\]](#page-136-3) [\[SWS\\_EcuM\\_04064\]](#page-136-2) [\[SWS\\_EcuM\\_04065\]](#page-149-4) [\[SWS\\_EcuM\\_04066\]](#page-59-1) [\[SWS\\_EcuM\\_04069\]](#page-75-1) [\[SWS\\_EcuM\\_04070\]](#page-76-4) [\[SWS\\_EcuM\\_04071\]](#page-76-5) [\[SWS\\_EcuM\\_04072\]](#page-76-6) [\[SWS\\_EcuM\\_04073\]](#page-76-3) [\[SWS\\_EcuM\\_04074\]](#page-51-0) [\[SWS\\_EcuM\\_04075\]](#page-51-1) [\[SWS\\_EcuM\\_04076\]](#page-132-3) [\[SWS\\_EcuM\\_04078\]](#page-141-5) [\[SWS\\_EcuM\\_04079\]](#page-141-6) [\[SWS\\_EcuM\\_04081\]](#page-67-2) [\[SWS\\_EcuM\\_04082\]](#page-67-3) [\[SWS\\_EcuM\\_04084\]](#page-155-2) [\[SWS\\_EcuM\\_04085\]](#page-143-2) [\[SWS\\_EcuM\\_04086\]](#page-75-2) [\[SWS\\_EcuM\\_04087\]](#page-75-3) [\[SWS\\_EcuM\\_04088\]](#page-75-4) [\[SWS\\_EcuM\\_04089\]](#page-76-2) [\[SWS\\_EcuM\\_04091\]](#page-62-1) [\[SWS\\_EcuM\\_04092\]](#page-73-5) [\[SWS\\_EcuM\\_04093\]](#page-83-3) [\[SWS\\_EcuM\\_04096\]](#page-152-2) [\[SWS\\_EcuM\\_04098\]](#page-153-2) [\[SWS\\_EcuM\\_04101\]](#page-176-0) [\[SWS\\_EcuM\\_04102\]](#page-175-1) [\[SWS\\_EcuM\\_04105\]](#page-166-1) [\[SWS\\_EcuM\\_04107\]](#page-171-1) [\[SWS\\_EcuM\\_04108\]](#page-172-2) [\[SWS\\_EcuM\\_04109\]](#page-167-4) [\[SWS\\_EcuM\\_04110\]](#page-173-2) [\[SWS\\_EcuM\\_04111\]](#page-172-3) [\[SWS\\_EcuM\\_04112\]](#page-174-1) [\[SWS\\_EcuM\\_04113\]](#page-173-0) [\[SWS\\_EcuM\\_04114\]](#page-161-3) [\[SWS\\_EcuM\\_04115\]](#page-103-2) [\[SWS\\_EcuM\\_04116\]](#page-103-1) [\[SWS\\_EcuM\\_04117\]](#page-103-0) [\[SWS\\_EcuM\\_04118\]](#page-104-0) [\[SWS\\_EcuM\\_04119\]](#page-104-1) [\[SWS\\_EcuM\\_04120\]](#page-111-3) [\[SWS\\_EcuM\\_04121\]](#page-112-2) [\[SWS\\_EcuM\\_04122\]](#page-118-4) [\[SWS\\_EcuM\\_04123\]](#page-119-1) [\[SWS\\_EcuM\\_04124\]](#page-119-2) [\[SWS\\_EcuM\\_04126\]](#page-120-3) [\[SWS\\_EcuM\\_04127\]](#page-120-2) [\[SWS\\_EcuM\\_04128\]](#page-121-3) [\[SWS\\_EcuM\\_04129\]](#page-122-2) [\[SWS\\_EcuM\\_04130\]](#page-168-1) [\[SWS\\_EcuM\\_04131\]](#page-169-3) [\[SWS\\_EcuM\\_04132\]](#page-170-2) [\[SWS\\_EcuM\\_04133\]](#page-170-3) [\[SWS\\_EcuM\\_04135\]](#page-174-2) [\[SWS\\_EcuM\\_04136\]](#page-176-1) [\[SWS\\_EcuM\\_04137\]](#page-146-3) [\[SWS\\_EcuM\\_04138\]](#page-140-4) [\[SWS\\_EcuM\\_04139\]](#page-107-3) [\[SWS\\_EcuM\\_04140\]](#page-142-3) [\[SWS\\_EcuM\\_04142\]](#page-46-2) [\[SWS\\_EcuM\\_04143\]](#page-105-3) [\[SWS\\_EcuM\\_04144\]](#page-104-2) [\[SWS\\_EcuM\\_04145\]](#page-85-1) [\[SWS\\_EcuM\\_04146\]](#page-82-4) [\[SWS\\_EcuM\\_04147\]](#page-70-3) [\[SWS\\_EcuM\\_04148\]](#page-60-0) [\[SWS\\_EcuM\\_04149\]](#page-61-3) [\[SWS\\_EcuM\\_04150\]](#page-61-2) [\[SWS\\_EcuM\\_04151\]](#page-47-1) [\[SWS\\_EcuM\\_04152\]](#page-47-2) [\[SWS\\_EcuM\\_91001\]](#page-161-4) [\[SWS\\_EcuM\\_91002\]](#page-116-4) [\[SWS\\_EcuM\\_91003\]](#page-108-4) [\[SWS\\_EcuM\\_91004\]](#page-174-0) [\[SWS\\_EcuM\\_91005\]](#page-114-2) [\[SWS\\_EcuM\\_91006\]](#page-152-3) [\[SWS\\_EcuM\\_91007\]](#page-128-3) [\[SWS\\_EcuM\\_91008\]](#page-175-2)

245 of 245 Document ID 78: AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-244-0"></span>**B.4.3 Deleted Specification Items in R24-11**

none