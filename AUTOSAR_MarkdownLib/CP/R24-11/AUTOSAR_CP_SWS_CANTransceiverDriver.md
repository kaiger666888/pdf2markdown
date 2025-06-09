**Document Title** Specification of CAN Transceiver Driver

**Document Change History**

• Editorial changes

• Editorial changes

CanTrcv\_Init

Faults.

is added.

5

1 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

• Editorial changes

• Added support for CanXL

• Modeling of Development

that specify a return value.

• CanTrcv Operation Mode Inconsistencies corrected.

• Updated state machine behavior for

Errors,Runtime Errors, and Transient

• SOME/IP transformation props miss-ing

• Clean up of APIs with return type void,

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 71

• Sequence diagram De-Initialization (SPI Synchronous) and De-Initialization (SPI Asynchronous)split into different pages

• Minor correction in CanTrcv initializa-tion

• Changed Document Status from Fi-nal

• Removed DET reporting behavior for the APIs CanTrcv\_MainFunctionDiagnostics and CanTrcv\_MainFunction during

• Editorial changes 'Runtime errors'added

• CanTrcv\_DeInit API added in state

• CanTrcvGetVersionInfo renamed to

• Minor corrections in the MainFunction

• Revised the configuration of CAN

• Clarification regarding the wakeup

• Revised naming convention for

• Removed chapter(s) on change

• Revised configuration for SPI inter-face.

• Removed 'Timing' row from sched-uled

• Minor corrections in wait state

• Updated Configuration class for configuration parameters

functionality.

to published

uninitialized state.

machine diagram

• Added CanTrcv\_DeInit API

• Sequence diagram updated

CanTrcvVersionInfoApi

periods

Transceiver.

func-tionality.

transceiver driver

functions API table.

• Editorial changes

doc-umentation

5

2 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

sources.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Updated sequence diagrams

SWS\_BSWGeneral

pa-rameter handling

diagram modified

mode are allowed

APIs

• Reworked according to the new

• Updated Baud rate configuration

• Added support for Partial Networking

• Implemented Production error concept

• Added support to detect that power-on was caused by CAN communication

• Reentrancy attribute is corrected for

• Optional Interfaces Table is corrected

• CanTrcv state names changed and state

• Usage of SBCs are no longer restricted

CanIf\_TrcvModeIndication after each mode switch request, when the requested mode has been reached

CanTrcv\_CheckWakeup() periodical-ly to

NOT\_SUPPORTED wakeup modes are

• Sleep Wait Count added: Wait count for

• Mode switch requests to the current

• CanTrvc driver has to invoke

• Wakeup event reporting: In R4.0,CanTrcv stores wakeup events.CanIf invokes function

check for wakeup events.

available in CanTrcv.

• Legal disclaimer revised

5

3 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

• Wakeup modes: In R4.0, wakeup through interrupt mechanism is not supported. Only POLLING and

transitioning into sleep mode (CanTrcvSleepWaitCount) added.

• Corrections in few requirements

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2013-03-15 4.1.1

2011-12-22 4.0.3

2009-12-18 4.0.1

2010-02-02 3.1.4

• Legal disclaimer revised

CanIf\_TrcvWakeupByBus to CanIf\_SetWakeupEvent

EUP\_MODE has been added

• Output parameter in the API's CanTrcv\_GetOpMode,

CanTrcv\_GetBusWuReason and CanTrcv\_GetVersionInfo is changed to

• API CanTrcv\_CB\_WakeupByBus has

• Document meta information extended

• CAN transceiver driver is below CAN interface.All API access from higher layers are routed through CAN interface.

• One CAN transceiver driver used per CAN transceiver hardware type. For different CAN transceiver hardware types different CAN transceiver drivers are used. One CAN transceiver driver supports all CAN transceiver hardware

• Small layout adaptations made

CANTRCV\_E\_PARAM\_TRCV\_WAK

• Changed API name

• New error code

pointer type.

been modified

of same type

• Initial release

4 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2008-08-13 3.1.1.

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-05-16 2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracability](#page-14-0) 15

[7 Functional specification](#page-18-0) 19

[8 API specification](#page-28-0) 29

6 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[8.1 Imported types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Type definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[7.1 CAN transceiver driver operation modes](#page-18-1) . . . . . . . . . . . . . . . . . 19 [7.1.1 Operation mode switching](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [7.2 CAN transceiver hardware operation modes](#page-19-1) . . . . . . . . . . . . . . . 20 [7.2.1 Example for temporary "Go-To-Sleep" mode](#page-20-0) . . . . . . . . . 21 [7.2.2 Example for "PowerOn/ListenOnly" mode](#page-20-1) . . . . . . . . . . . 21 [7.3 CAN transceiver wake up types](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Enabling/Disabling wakeup notification](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.5 CAN transceiver wake up modes](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [7.6 Error Classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 Development Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Runtime Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.3 Production Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.4 Extended Production Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [7.7 Preconditions for driver initialization](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.8 Instance concept](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.9 Wait states](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.10 Transceivers with selective wakeup functionality](#page-26-0) . . . . . . . . . . . . . 27 [7.11 CAN XL Extension](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.12 Security Events](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Goal of CAN Transceiver Driver](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Explicitly uncovered CAN transceiver functionality](#page-9-1) . . . . . . . . . . . . 10 [1.3 Single wire CAN transceivers according SAE J2411](#page-9-2) . . . . . . . . . . . 10

**Contents**

[8.3 Function definitions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.1 CanTrcv\\_Init](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.2 CanTrcv\\_SetOpMode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.3 CanTrcv\\_GetOpMode](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.4 CanTrcv\\_GetBusWuReason](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [8.3.5 CanTrcv\\_VersionInfo](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.6 CanTrcv\\_ SetWakeupMode](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [8.3.7 CanTrcv\\_GetTrcvSystemData](#page-40-0) . . . . . . . . . . . . . . . . . 41 [8.3.8 CanTrcv\\_ClearTrcvWufFlag](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [8.3.9 CanTrcv\\_ReadTrcvTimeoutFlag](#page-43-0) . . . . . . . . . . . . . . . . 44 [8.3.10 CanTrcv\\_ClearTrcvTimeoutFlag](#page-44-0) . . . . . . . . . . . . . . . . 45 [8.3.11 CanTrcv\\_ReadTrcvSilenceFlag](#page-44-1) . . . . . . . . . . . . . . . . . 45 [8.3.12 CanTrcv\\_CheckWakeup](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [8.3.13 CanTrcv\\_SetPNActivationState](#page-46-0) . . . . . . . . . . . . . . . . . 47 [8.3.14 CanTrcv\\_CheckWakeFlag](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [8.3.15 CanTrcv\\_DeInit](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.4 Scheduled functions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.4.1 CanTrcv\\_MainFunction](#page-49-1) . . . . . . . . . . . . . . . . . . . . . 50 [8.4.2 CanTrcv\\_MainFunctionDiagnostics](#page-50-0) . . . . . . . . . . . . . . . 51 [8.5 Callback notifications](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6 Expected interfaces](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.1 Mandatory interfaces](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.2 Optional interfaces](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.3 Configurable interfaces](#page-53-0) . . . . . . . . . . . . . . . . . . . . . 54

[9 Sequence diagrams](#page-54-0) 55

[10 Configuration specification](#page-60-0) 61

7 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[10.1 How to read this chapter](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2 Containers and configuration parameters](#page-60-2) . . . . . . . . . . . . . . . . . 61 [10.2.1 CanTrcv](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.2 CanTrcvGeneral](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.2.3 CanTrcvConfigSet](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.4 CanTrcvChannel](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.5 CanTrcvAccess](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.6 CanTrcvDioAccess](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.2.7 CanTrcvDioChannelAccess](#page-78-1) . . . . . . . . . . . . . . . . . . . 79 [10.2.8 CanTrcvSpiAccess](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . 80 [10.2.9 CanTrcvSpiSequence](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [10.2.10 CanTrcvDemEventParameterRefs](#page-82-0) . . . . . . . . . . . . . . . 83 [10.2.11 CanTrcvPartialNetwork](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [10.2.12 CanTrcvPnFrameDataMaskSpec](#page-88-0) . . . . . . . . . . . . . . . . 89 [10.3 Published Information](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91

[9.1 Wake up with valid validation](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . 55 [9.2 Interaction with DIO module](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.3 De-Initialization \(SPI Synchronous\)](#page-56-0) . . . . . . . . . . . . . . . . . . . . 57 [9.4 De-Initialization \(SPI Asynchronous\)](#page-58-0) . . . . . . . . . . . . . . . . . . . 59

[A Not applicable requirements](#page-91-0) 92

[B Change History](#page-92-0) 93

[R23-11](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [B.1.1 Added Specification Items in R23-11](#page-92-2) . . . . . . . . . . . . . . 93 [B.1.2 Changed Specification Items in R23-11](#page-98-0) . . . . . . . . . . . . 99 [B.1.3 Deleted Specification Items in R23-11](#page-98-1) . . . . . . . . . . . . . 99 [B.1.4 Added Constraints in R23-11](#page-98-2) . . . . . . . . . . . . . . . . . . 99 [B.1.5 Changed Constraints in R23-11](#page-98-3) . . . . . . . . . . . . . . . . 99 [B.1.6 Deleted Constraints in R23-11](#page-98-4) . . . . . . . . . . . . . . . . . 99

[R24-11](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [B.2.1 Added Specification Items in R24-11](#page-99-1) . . . . . . . . . . . . . . 100 [B.2.2 Changed Specification Items in R24-11](#page-99-2) . . . . . . . . . . . . 100 [B.2.3 Deleted Specification Items in R24-11](#page-99-3) . . . . . . . . . . . . . 100 [B.2.4 Added Constraints in R24-11](#page-99-4) . . . . . . . . . . . . . . . . . . 100 [B.2.5 Changed Constraints in R24-11](#page-100-0) . . . . . . . . . . . . . . . . 101 [B.2.6 Deleted Constraints in R24-11](#page-100-1) . . . . . . . . . . . . . . . . . 101

[B.1 Change History of this document according to AUTOSAR Release](#page-92-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-99-0)

8 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

This specification describes the functionality, APIs and configuration of CAN Transceiver Driver module. The CAN Transceiver Driver module is responsible for han-

The CAN Transceiver is a hardware device, which adapts the signal levels that are used on the CAN bus to the logical (digital) signal levels recognised by a microcontroller.

In addition, the transceivers are able to detect electrical malfunctions like wiring issues, ground offsets or transmission of long dominant signals. Depending on the interfacing with the microcontroller, they flag the detected error summarized by a single port pin

Some transceivers support power supply control and wake up via the CAN bus. Differ-

Within the automotive environment, there are mainly three different CAN bus physics used. These are ISO11898 for high-speed CAN (up to 1Mbits/s), ISO11519 for low-

Latest developments include System Basis Chips (SBCs) where power supply control and advanced watchdogs are implemented in addition to CAN. These are enclosed in

**Figure 1.1: CAN Network Block Diagram**

9 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

ent wake up/sleep and power supply concepts are usual on the market.

speed CAN (up to 125Kbits/s) and SAE J2411 for single-wire CAN.

one housing and controlled through single interface (e.g. via SPI).

dling the CAN transceiver hardware chips on an ECU.

<span id="page-8-0"></span>**1 Introduction**

or very detailed by SPI.

<span id="page-9-0"></span>**1.1 Goal of CAN Transceiver Driver**

error detection capability for diagnostics.

supported.

cable to most current and future CAN transceiver devices.

using APIs of MCAL layer to access the CAN transceiver hardware.

<span id="page-9-1"></span>**1.2 Explicitly uncovered CAN transceiver functionality**

<span id="page-9-2"></span>**1.3 Single wire CAN transceivers according SAE J2411**

Single wire CAN according SAE J2411 is not supported by AUTOSAR.

The target of this document is to specify the interfaces and behavior which are appli-

The CAN transceiver driver abstracts the CAN transceiver hardware. It offers a hardware independent interface to the higher layers. It abstracts from the ECU layout by

Some CAN bus transceivers offer additional functionality, for example, ECU self test or

ECU self test and error detection are not defined within AUTOSAR and requiring such functionality would lock out most currently used transceiver hardware chips. Therefore, features like "ground shift detection", "selective wake up", "slope control" are not

10 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

ComM Communication Manager DEM Diagnostic Event Manager DET Default Error Tracer

EcuM ECU State Manager

ISR Interrupt Service Routine

Port Port module (SPAL module)

SPAL Standard Peripheral Abstraction Layer

API Application Programming Interface

n/a Not Applicable

SPI Channel

SPI Job

SPI Sequence

DIO Digital Input Output (SPAL module)

**Abbreviation: Description:**

The glossary below includes acronyms and abbreviations relevant to the CAN

EB Externally Buffered channels. Buffers containing data to transfer are outside the

IB Internally Buffered channels. Buffers containing data to transfer are inside the

MCAL The MCAL, Microcontroller Abstraction Layer, is defined in AUTOSAR Layered Software Architecture [\[2\]](#page-11-4)

SBC System Basis Chip; a device, which integrates e.g. CAN and/or LIN transceiver, watchdog and power control.

CAN Channel A physical channel which is connected to a CAN network from a CAN controller through a CAN transceiver.

**Table 2.1: Abbreviations used in the scope of this Document**

11 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

A channel is a software exchange medium for data that are defined with the same criteria: configuration parameters, number of data elements with same size and data pointers (source & destination) or location. See specification of SPI

A sequence is a number of consecutive jobs to be transmitted. A sequence depends on a static configuration. See specification of SPI driver for more details.

assigned priority. See specification of SPI driver for more details.

A job is composed of one or several channels with the same chip select. A job is considered to be atomic and therefore cannot be interrupted. A job has also an

SPI Handler/Driver.

SPI Handler/Driver.

driver for more details.

Transceiver Driver module that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-4"></span>[2] Layered Software Architecture

<span id="page-11-6"></span>[4] Specification of CAN Interface

<span id="page-11-2"></span>**3.2 Related specification**

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CANXLTransceiverDriver

General], which is also valid for CAN Transceiver Driver.

quired specification for CAN Transceiver Driver.

AUTOSAR provides a *General Specification on Basic Software modules* [\[3,](#page-11-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-11-8"></span>[6] Specification of ECU State Manager

<span id="page-11-7"></span>[5] Specification of CAN XL Transceiver Driver

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-12-0"></span>**4 Constraints and assumptions**

dThe CAN bus transceiver hardware shall provide the functionality and an interface which can be mapped to the operation mode model of the AUTOSAR CAN transceiver

This driver might be applicable in all car domains using CAN for communication.

13 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-12-1"></span>**4.1 Limitations**

driver.c

<span id="page-12-3"></span>**[SWS\_CanTrcv\_00098]**

See also Chapter [\[7\]](#page-18-0).

*Upstream requirements:* [SRS\\_BSW\\_00172](#page-14-1)

<span id="page-12-2"></span>**4.2 Applicability to car domains**

<span id="page-13-0"></span>**5 Dependencies to other modules**

CanIf All CAN transceiver drivers are arranged below CanIf.

driver is steered independently.

DET DET gets development error information from CAN transceiver driver. DEM DEM gets production error information from CAN transceiver driver. DIO DIO module is used to access CAN transceiver device connected via ports.

SPI SPI module is used to access CAN transceiver device connected via SPI.

ComM ComM steers CAN transceiver driver communication modes via CanIf. Each CAN transceiver

dThe naming convention prescribed by AUTOSAR is applied to all files of the CanTrcv

CanTrcv.c SWS\_CanTrcv\_00069 The implementation general c file. It does not contain

The CanTrcv module consists of these files.

14 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanTrcv.h SWS\_CanTrcv\_00052 It contains only information relevant for other BSW

interrupt routines.

modules (API). Differences in API depending in

configuration are encapsulated.

EcuM EcuM gets information about wake up events from CAN transceiver driver via CanIf.

Module Dependencies

<span id="page-13-1"></span>**5.1 File structure**

<span id="page-13-3"></span>**[SWS\_CanTrcv\_00064]**

<span id="page-13-4"></span>**[SWS\_CanTrcv\_00065]** d

module.c

c

*Upstream requirements:* [SRS\\_BSW\\_00300](#page-14-2)

File name Requirements Description

<span id="page-13-2"></span>**5.1.1 Code file structure**

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2) [\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00098\]](#page-12-3) [\[SWS\\_CanTrcv\\_00099\]](#page-25-3)

[\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00008\]](#page-38-2) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3)

[\[SWS\\_CanTrcv\\_00206\]](#page-50-1) [\[SWS\\_CanTrcv\\_00227\]](#page-50-2)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2)

[\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00064\]](#page-13-3)

[\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00227\]](#page-50-2)

[\[SWS\\_CanTrcv\\_91001\]](#page-48-1)

[\[SWS\\_CanTrcv\\_00228\]](#page-24-2)

[\[SWS\\_CanTrcv\\_00112\]](#page-49-3)

[\[SWS\\_CanTrcv\\_00016\]](#page-25-4)

[\[SWS\\_CanTrcv\\_00050\]](#page-23-3)

[\[SWS\\_CanTrcv\\_00002\]](#page-33-1)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2)

[\[SWS\\_CanTrcv\\_91005\]](#page-49-4)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00008\]](#page-38-2) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2) [\[SWS\\_CanTrcv\\_91004\]](#page-48-2)

<span id="page-14-0"></span>**6 Requirements Tracability**

<span id="page-14-11"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-14"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-14-1"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-14-2"></span>**[SRS\_BSW\_00300]** Unique Name of Basic Software Modules

<span id="page-14-17"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-14-13"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

information

<span id="page-14-6"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-14-15"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

unit

<span id="page-14-7"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-14-12"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-14-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-10"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-14-5"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

for human beings

pre-compile-time

used in the system

<span id="page-14-3"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Basic SW module shall be readable

component that is not required in the ECU shall be configurable at

inside the Basic Software Modules shall be compatible with the strategy

strictly separate error and status

configuration of Basic SW modules shall be preferably in physical time

instances of BSW drivers shall be in

Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

development errors.

<span id="page-14-8"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1)

<span id="page-14-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_CanTrcv\\_00050\]](#page-23-3) [\[SWS\\_CanTrcv\\_00206\]](#page-50-1)

<span id="page-14-16"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CanTrcv\\_00206\]](#page-50-1) [\[SWS\\_CanTrcv\\_00227\]](#page-50-2)

5

15 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1)

[\[SWS\\_CanTrcv\\_00227\]](#page-50-2) [\[SWS\\_CanTrcv\\_00228\]](#page-24-2)

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0)

[\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00008\]](#page-38-2) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00007\]](#page-36-1)

[\[SWS\\_CanTrcv\\_00050\]](#page-23-3)

[\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00008\]](#page-38-2)

[\[SWS\\_CanTrcv\\_00008\]](#page-38-2)

[\[SWS\\_CanTrcv\\_00016\]](#page-25-4)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2)

[\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

4

<span id="page-15-8"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanTrcv\\_00050\]](#page-23-3) [\[SWS\\_CanTrcv\\_00206\]](#page-50-1)

<span id="page-15-1"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1)

<span id="page-15-3"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1)

<span id="page-15-4"></span>**[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1)

<span id="page-15-12"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1)

**Requirement Description Satisfied by**

a module specific types

detecting an error

within the module

configuration and conditions for

configuration parameters that are defined for the same object

specifications shall specify the scope of the configuration parameters

specifications shall list all configuration parameter dependencies

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

functions shall not be allowed to enter

5

16 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-15-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-15-14"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-15-13"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-15-9"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-15-0"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

<span id="page-15-2"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

<span id="page-15-5"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-15-7"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-15-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-6"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

<span id="page-15-16"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-15-10"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-15-18"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-15-11"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

implementation

specific naming rule

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0) [\[SWS\\_CanTrcv\\_00091\]](#page-22-1) [\[SWS\\_CanTrcv\\_00093\]](#page-39-0) [\[SWS\\_CanTrcv\\_00095\]](#page-39-1)

[\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00055\]](#page-18-2)

[\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00055\]](#page-18-2)

[\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00055\]](#page-18-2)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_91001\]](#page-48-1) [\[SWS\\_CanTrcv\\_91002\]](#page-48-3)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00090\]](#page-22-0)

[\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00016\]](#page-25-4)

[\[SWS\\_CanTrcv\\_00007\]](#page-36-1)

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2)

[\[SWS\\_CanTrcv\\_00005\]](#page-35-1)

[\[SWS\\_CanTrcv\\_00007\]](#page-36-1)

[\[SWS\\_CanTrcv\\_00007\]](#page-36-1)

[\[SWS\\_CanTrcv\\_91003\]](#page-48-4)

4

**Requirement Description Satisfied by**

of schedulable objects

template shall provide means to model the defined trigger conditions

processing function(s) has to be executed in a specific order or

shall offer configuration parameters that are needed to configure the driver for a given bus and the supported notifications

support the configuration for more

configuration of one notification to an upper layer for change notification for

provide an API to initialize the driver

support an API to send the addressed transceiver into its Standby mode

support an API to send the addressed transceiver into its Sleep mode

support an API to send the addressed transceiver into its Normal mode

support an API to read out the current operation mode of the transceiver of a specified bus within the ECU

support an API to read out the reason of the last wakeup of a specified bus

the appropriate callback function of EcuM in case a wakeup by bus event

support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible

the control communication to the transceiver and the reaction of the transceiver for correctness

5

17 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

support the compile time

"wakeup by bus" events

<span id="page-16-3"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-16-14"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-16-4"></span>**[SRS\_Can\_01090]** The bus transceiver driver package

<span id="page-16-5"></span>**[SRS\_Can\_01091]** The CAN bus transceiver driver shall

<span id="page-16-11"></span>**[SRS\_Can\_01095]** The bus transceiver driver shall

<span id="page-16-6"></span>**[SRS\_Can\_01096]** The bus transceiver driver shall

<span id="page-16-0"></span>**[SRS\_Can\_01098]** The bus transceiver driver shall

<span id="page-16-1"></span>**[SRS\_Can\_01099]** The bus transceiver driver shall

<span id="page-16-2"></span>**[SRS\_Can\_01100]** The bus transceiver driver shall

<span id="page-16-10"></span>**[SRS\_Can\_01101]** The bus transceiver driver shall

<span id="page-16-12"></span>**[SRS\_Can\_01103]** The bus transceiver driver shall

<span id="page-16-13"></span>**[SRS\_Can\_01106]** The bus transceiver driver shall call

<span id="page-16-9"></span>**[SRS\_Can\_01108]** The bus transceiver driver shall

is detected

<span id="page-16-8"></span>**[SRS\_Can\_01109]** The bus transceiver driver shall check

within the ECU

internally

<span id="page-16-7"></span>**[SRS\_Can\_01097]** CAN Bus Transceiver driver API shall be synchronous

than one bus

[\[SWS\\_CanTrcv\\_00001\]](#page-31-2) [\[SWS\\_CanTrcv\\_00002\]](#page-33-1) [\[SWS\\_CanTrcv\\_00005\]](#page-35-1) [\[SWS\\_CanTrcv\\_00007\]](#page-36-1) [\[SWS\\_CanTrcv\\_00009\]](#page-38-3) [\[SWS\\_CanTrcv\\_00013\]](#page-49-2)

[\[SWS\\_CanTrcv\\_00009\]](#page-38-3)

[\[SWS\\_CanTrcv\\_00214\]](#page-41-1)

4

**Table 6.1: Requirements Tracing**

18 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Requirement Description Satisfied by**

requirements internally

handle the transceiver specific timing

support an API to enable and disable the wakeup notification for each bus

provide an API for clearing the WUF bit in the tranceiver hardware

<span id="page-17-0"></span>**[SRS\_Can\_01110]** CAN Bus Transceiver driver shall

<span id="page-17-1"></span>**[SRS\_Can\_01115]** The bus transceiver driver shall

<span id="page-17-2"></span>**[SRS\_Can\_01157]** The bus transceiver driver shall

separately

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-2"></span>**[SWS\_CanTrcv\_00055]**

for each configured transceiver.c

-- 

\$ 


 ! 
"#

CanTrcv\_DeInit() 3(a)

3(b)

CanTrcv\_Init() [CFG1]


%

<span id="page-18-1"></span>**7.1 CAN transceiver driver operation modes**

*Upstream requirements:* [SRS\\_Can\\_01098,](#page-16-0) [SRS\\_Can\\_01099,](#page-16-1) [SRS\\_Can\\_01100](#page-16-2)

Power on Power off

dThe CanTrcv module shall implement the state diagram shown below, independently

POWER\_ON

ACTIVE

CANTRCV\_TRCVMODE\_SLEEP CANTRCV\_TRCVMODE\_NORMAL

CanTrcv\_Init() [CFG2]

1(c)

CanTrcv\_DeInit()

CANTRCV\_TRCVMODE\_STANDBY

**Figure 7.1: CanTrcv State Machine**

The main idea intended by this diagram, is to support a lot of up to now available CAN bus transceivers in a generic view. Depending on the CAN transceiver hardware, the model may have one or two states more than necessary for a given CAN transceiver hardware but this will clearly decouple the ComM and EcuM from the used hardware.

<span id="page-18-3"></span>**[SWS\_CanTrcv\_00148]** dThe function [CanTrcv\\_Init](#page-31-3) causes a state change to either CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE \_STANDBY. This depends on the configuration and is independently configurable for each transceiver.c

19 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

2(a)

1(b)

1(a)

2(b)

CANTRCV\_NORMAL

and Port driver configuration. CAN transceiver driver is not initialized and

supply, ECU is fully powered. The CAN transceiver driver detects no further

CANTRCV\_TRCVMODE\_SLEEP is only valid from this mode. A wake up by

responsibility to handle power supply. A wake up by bus or by a local wake up

Depending on configuration CAN transceiver driver enters the state CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE\_STANDBY.

hardware controls ECU power supply. A transition to

bus or by a local wake up event is possible.

State Description

<span id="page-19-0"></span>**7.1.1 Operation mode switching**

Specification of Can Interface].c

haviour are explained in this chapter.

shall not lead to an error, even if DET is enabled.c

ACTIVE.

POWER\_ON ECU is fully powered.

NOT\_ACTIVE State of CAN transceiver hardware depends on ECU hardware and on Dio

CANTRCV\_TRCVMODE\_NORMAL Full bus communication. If CAN transceiver hardware controls ECU power

wake up information. CANTRCV\_TRCVMODE\_STANDBY No communication is possible. ECU is still powered if CAN transceiver

CANTRCV\_TRCVMODE\_SLEEP No communication is possible. ECU may be unpowered depending on

If a CAN transceiver driver covers more than one CAN transceiver (configured as channels), all transceivers (channels) are either in the state NOT\_ACTIVE or in the state

event is possible.

A mode switch is requested with a call to the function [CanTrcv\\_SetOpMode](#page-33-2).

<span id="page-19-3"></span>**[SWS\_CanTrcv\_00161]** dA mode switch request to the current mode is allowed and

<span id="page-19-2"></span>**[SWS\_CanTrcv\_00158]** dThe CanTrcv module shall invoke the callback function CanIf\_TrcvModeIndication, for each mode switch request with call to [CanTrcv\\_SetOpMode](#page-33-2), after the requested mode has been reached referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId. See see [\[4,](#page-11-6)

The CAN transceiver hardware may support more mode transitions than shown in the state diagram above. The dependencies and the recommended implementations be-

It is implementation specific to decide which CAN transceiver hardware state is covered by which CAN transceiver driver software state. An implementation has to guarantee

20 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

In state ACTIVE, each transceiver may be in a different sub state.

<span id="page-19-1"></span>**7.2 CAN transceiver hardware operation modes**

therefore not active. ACTIVE The function [CanTrcv\\_Init](#page-31-3) has been called. It carries CAN transceiver driver to active state.

that the whole functionality of the described CAN transceiver driver software state is

The mode often referred to as "Go-to-sleep" is a temporary mode when switching from Normal to Sleep. The driver encapsulates such a temporary mode within one of the CAN transceiver driver software states. In addition, the CAN transceiver driver switches first from Normal to Standby and then with an additional API call from Standby to Sleep.

The mode often referred to as "PowerOn" or "ListenOnly" is a mode where the CAN transceiver hardware is only able to receive messages but not able to send messages. Also, transmission of the acknowledge bit during reception of a message is suppressed. This mode is not supported because it is outside of the CAN standard

realized by the implementation.

<span id="page-20-0"></span>**7.2.1 Example for temporary "Go-To-Sleep" mode**

<span id="page-20-1"></span>**7.2.2 Example for "PowerOn/ListenOnly" mode**

and not supported by all CAN transceiver hardware chips.

There are three different scenarios which are often called wake up:

• Parts of ECU including CAN transceiver hardware are powered.

In terms of AUTOSAR, this is kept as a cold start and NOT as a wake up.

• Parts of ECU including CAN transceiver hardware are powered.

21 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

• The considered CAN transceiver is in STANDBY mode.

• A wake up event on CAN bus is detected by CAN transceiver hardware.

• The considered CAN transceiver is in SLEEP mode.

• The CAN transceiver hardware causes powering of MCU.

<span id="page-20-2"></span>**7.3 CAN transceiver wake up types**

**Scenario 1:**

**Scenario 2:**

• MCU is not powered.

• MCU is in low power mode.

• A wake up event on CAN bus is detected by CAN transceiver hardware.

• At least parts of ECU including CAN transceiver hardware are powered.

• The CAN transceiver hardware either causes a SW interrupt for waking up or is

<span id="page-21-2"></span>**[SWS\_CanTrcv\_00171]** dCanTrcv driver shall use the following APIs provided by ICU

CanTrcv driver shall enable/disable ICU channels only if reference is configured for the

<span id="page-21-3"></span>**[SWS\_CanTrcv\_00172]** dIt shall enable the ICU channels when the transceiver transi-

<span id="page-21-4"></span>**[SWS\_CanTrcv\_00173]** dIt shall disable the ICU channels when the transceiver tran-

22 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanTrcv driver shall ensure the following to avoid the loss of wakeup events:

• A wake up event on CAN is detected by CAN transceiver hardware.

• The considered CAN transceiver is in STANDBY mode.

In terms of AUTOSAR, this is kept as a wake up of the CAN channel.

<span id="page-21-0"></span>**7.4 Enabling/Disabling wakeup notification**

driver, to enable and disable the wakeup event notification:

tions to the Standby mode (CANTRCV\_STANDBY).c

sitions to the Normal mode (CANTRCV\_NORMAL).c

<span id="page-21-1"></span>**7.5 CAN transceiver wake up modes**

CAN transceiver driver offers two wake up modes:

In terms of AUTOSAR, this is kept as a wake up of the CAN channel and of the MCU.

• The CAN transceiver hardware causes a SW interrupt for waking up.

**Scenario 3:**

• MCU is in full power mode.

polled cyclically for wake up events.

• Icu\_EnableNotification

• Icu\_DisableNotification

parameter [CanTrcvIcuChannelRef](#page-73-0).c

*Upstream requirements:* [SRS\\_BSW\\_00388,](#page-15-0) [SRS\\_BSW\\_00389,](#page-15-1) [SRS\\_BSW\\_00390,](#page-15-2) [SRS\\_BSW\\_-](#page-15-3)

In mode NOT\_SUPPORTED, no wake ups are generated by CAN transceiver driver.

*Upstream requirements:* [SRS\\_BSW\\_00388,](#page-15-0) [SRS\\_BSW\\_00389,](#page-15-1) [SRS\\_BSW\\_00390,](#page-15-2) [SRS\\_BSW\\_-](#page-15-3)

In mode POLLING, wake ups generated by CAN transceiver driver may cause CAN channel wake ups. In this mode, no MCU wake ups are possible. This mode presumes a support by used CAN transceiver hardware type. Wake up mode POLLING requires function [CanTrcv\\_CheckWakeup](#page-45-1) and main function [CanTrcv\\_MainFunction](#page-49-5) to be

The main function [CanTrcv\\_MainFunction](#page-49-5) shall be called by BSW scheduler and

The selection of the wake up mode is done by the configuration parameter [CanTr](#page-65-0)[cvWakeUpSupport](#page-65-0). The support of wake ups may be switched on and off for each CAN transceiver individually by the configuration parameter [CanTrcvWakeup-](#page-72-0)

Note: In both modes the function [CanTrcv\\_CheckWakeup](#page-45-1) shall be present, but the functionality shall be based on the configured wakeup mode (NOT\_SUPPORTED OR

If a CAN transceiver needs a specific state transition (e.g. Sleep -> Normal) initiated by the software after detection of a wake-up, this may be accomplished by the CanTrcv module, during the execution of [CanTrcv\\_CheckWakeup](#page-45-1). This behaviour is imple-

It has to be assured by configuration of modules, which are involved in wake-up process (EcuM, CanIf, ICU etc. . .) that [CanTrcv\\_CheckWakeup](#page-45-1) is called, when a transceiver

23 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[00392,](#page-15-3) [SRS\\_BSW\\_00393,](#page-15-4) [SRS\\_BSW\\_00394,](#page-15-5) [SRS\\_BSW\\_00408,](#page-15-6) [SRS\\_BSW\\_00425,](#page-16-3) [SRS\\_BSW\\_00160,](#page-14-3) [SRS\\_BSW\\_00172,](#page-14-1) [SRS\\_Can\\_-](#page-16-4)

[00392,](#page-15-3) [SRS\\_BSW\\_00393,](#page-15-4) [SRS\\_BSW\\_00394,](#page-15-5) [SRS\\_BSW\\_00395,](#page-15-7) [SRS\\_BSW\\_00408,](#page-15-6) [SRS\\_BSW\\_00160,](#page-14-3) [SRS\\_BSW\\_00172,](#page-14-1) [SRS\\_Can\\_-](#page-16-4)

<span id="page-22-0"></span>**[SWS\_CanTrcv\_00090]**

dNOT\_SUPPORTED modec

<span id="page-22-1"></span>**[SWS\_CanTrcv\_00091]**

dPOLLING modec

present in source code.

[ByBusUsed](#page-72-0).

POLLING).

Implementation Hint:

mentation specific.

needs a specific state transition.

[CanTrcv\\_CheckWakeup](#page-45-1) by CanIf.

[01090](#page-16-4)

[01090](#page-16-4)

This mode is supported by all CAN transceiver hardware types.

Section "Error Handling" of the document [\[3\]](#page-11-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-23-3"></span>**[SWS\_CanTrcv\_00050] Definiton of development errors in module CanTrcv**

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-14-4) [SRS\\_BSW\\_00350,](#page-14-5) [SRS\\_BSW\\_00385,](#page-15-8) [SRS\\_BSW\\_-](#page-15-9)

*Type of error Related error code Error value*

API called with null pointer parameter CANTRCV\_E\_PARAM\_POINTER 0x02 API service used without initialization CANTRCV\_E\_UNINIT 0x11

<span id="page-23-12"></span>**[SWS\_CanTrcv\_91006] Definiton of runtime errors in module CanTrcv** d

*Type of error Related error code Error value* No/incorrect communication to transceiver. CANTRCV\_E\_NO\_TRCV\_CONTROL 0x26

24 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-23-10"></span><span id="page-23-8"></span>CANTRCV\_E\_INVALID\_TRANSCEIVER 0x01

<span id="page-23-7"></span><span id="page-23-6"></span>CANTRCV\_E\_TRCV\_NOT\_STANDBY 0x21

<span id="page-23-5"></span>CANTRCV\_E\_TRCV\_NOT\_NORMAL 0x22

<span id="page-23-11"></span>CANTRCV\_E\_PARAM\_TRCV\_WAKEUP\_MODE 0x23

<span id="page-23-9"></span>CANTRCV\_E\_PARAM\_TRCV\_OPMODE 0x24

<span id="page-23-4"></span>CANTRCV\_E\_INIT\_FAILED 0x27

<span id="page-23-0"></span>**7.6 Error Classification**

the respective subsections below.

[00386](#page-15-9)

<span id="page-23-1"></span>**7.6.1 Development Errors**

API called with wrong parameter for the CAN

API service called in wrong transceiver operation

API service called in wrong transceiver operation

API service called with invalid parameter for Trcv

API service called with invalid parameter for Op

Module initialization has failed, e.g. CanTrcv\_Init() called with an invalid pointer in postbuild.

mode (STANDBY expected)

mode (NORMAL expected)

<span id="page-23-2"></span>**7.6.2 Runtime Errors**

BSW modules.

d

transceiver

WakeupMode

Mode

c

c

<span id="page-24-0"></span>**7.6.3 Production Errors**

<span id="page-24-2"></span>**[SWS\_CanTrcv\_00228]**

*Detection Criteria:*

*Secondary Parameters:*

hardware.c

c

*Time Required:* N/A

*Monitor Frequency:* continuous

d

There are no production errors.

<span id="page-24-1"></span>**7.6.4 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-14-6) [SRS\\_BSW\\_00385](#page-15-8)

*Error Name:* CANTRCV\_E\_BUS\_ERROR

N/A

*Short Description:* A CAN bus error occured during communication,

communication.

*Long Description:* This Extended Production Error shall be issued when a bus

failure is detected by the transceiver during the CAN

STATUS\_FAILED.

STATUS\_PASSED.

<span id="page-24-3"></span>**[SWS\_CanTrcv\_00229]** dThe extended production error CANTRCV\_E\_BUS\_ERROR (value assigned by DEM) shall be detectable by the CAN tranceiver module when Bus Error (BUSERR) flag is set, depending on whether it is configured and supported by

25 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

Fail When the flag corresponding to bus failure is set,

Pass When the flag corresponding to bus failure is not

Dem\_SetEventStatus shall be reported with parameters EventId as CANTRCV\_E\_BUS\_ ERROR and EventStatus as DEM\_EVENT\_

[\[SWS\\_CanTrcv\\_00206\]](#page-50-1), [\[SWS\\_CanTrcv\\_00229\]](#page-24-3)

set, Dem\_SetEventStatus shall be reported with parameters EventId as CANTRCV\_E\_BUS\_ ERROR and EventStatus as DEM\_EVENT\_

[\[SWS\\_CanTrcv\\_00227\]](#page-50-2), [\[SWS\\_CanTrcv\\_00229\]](#page-24-3)

<span id="page-25-0"></span>**7.7 Preconditions for driver initialization**

before the CAN bus transceiver driver is initialized.

dThe environment of the CanTrcv module shall make sure that all necessary BSW drivers (used by the CanTrcv module) have been initialized and are usable before

The CAN bus transceiver driver uses drivers for Spi and Dio to control the CAN bus transceiver hardware. Thus, these drivers must be available and ready to operate

The CAN transceiver driver may have timing requirements for the initialization sequence and the access to the transceiver device which must be fulfilled by these used

1. The call of the CAN bus transceiver driver initialization has to be performed very early after power up to be able to read all necessary information out of the

2. The runtime of the used underlying services is very short and synchronous to enable the driver to keep his own timing requirements limited by the used hardware

3. The runtime of the driver may be enlarged due to some hardware devices configuring the port pin level to be valid for e.g. 50µs before changing it again to reach

dFor each different CAN transceiver hardware type, an ECU has one CAN transceiver driver instance. One instance serves all CAN transceiver hardware of same type.c

For changing operation modes, the CAN transceiver hardware may have to perform

26 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

transceiver hardware in time for all other users within the ECU.

*Upstream requirements:* [SRS\\_BSW\\_00347,](#page-14-7) [SRS\\_BSW\\_00413,](#page-15-10) [SRS\\_Can\\_01091](#page-16-5)

<span id="page-25-3"></span>**[SWS\_CanTrcv\_00099]**

[CanTrcv\\_Init](#page-31-3) is called.c

underlying drivers.

device.

*Upstream requirements:* [SRS\\_BSW\\_00172](#page-14-1)

The timing requirements might be that

a specific state (e.g. sleep).

<span id="page-25-1"></span>**7.8 Instance concept**

<span id="page-25-4"></span>**[SWS\_CanTrcv\_00016]**

<span id="page-25-2"></span>**7.9 Wait states**

wait states.

<span id="page-26-5"></span>**[SWS\_CanTrcv\_00230]** dThe CAN Tranceiver Driver shall use the Time service

This section describes requirements for CAN transceivers with selective wakeup func-

Partial Networking is a state in a CAN system where some nodes are in low power mode while other nodes are communicating. This reduces the power consumption by the entire network. Nodes in the low-power modes are woken up by pre-defined

Transceivers which support selective wakeup can be woken up by Wake Up Frame/ Frames (WUF), in addition to the wakeup by Wake Up Pattern (WUP) offered by normal

<span id="page-26-1"></span>**[SWS\_CanTrcv\_00174]** dIf selective wakeup is supported by the transceiver hardware,

<span id="page-26-2"></span>**[SWS\_CanTrcv\_00175]** dThe configuration container for selective wakeup functional-

<span id="page-26-3"></span>**[SWS\_CanTrcv\_00177]** dIf selective wakeup is supported, CAN transceivers shall be configured to wake up on a particular CAN frame or a group of CAN frames using the parameters [CanTrcvPnFrameCanId](#page-85-0), [CanTrcvPnFrameCanIdMask](#page-86-0) and

<span id="page-26-4"></span>**[SWS\_CanTrcv\_00178]** dIf the transceiver has the ability to identify bus failures (and distinguish between bus failures and other hardware failures), it shall be indicated using the configuration parameter [CanTrcvBusErrFlag](#page-84-0) for bus diagnostic purposes.c

27 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

it shall be indicated with the configuration parameter [CanTrcvHwPnSupport](#page-70-0).c

ity (CanTrcvPartialNetwork) and for the following APIs:

• [CanTrcv\\_GetTrcvSystemData](#page-40-1),

• [CanTrcv\\_ClearTrcvWufFlag](#page-41-2),

• [CanTrcv\\_ReadTrcvTimeoutFlag](#page-43-1),

• [CanTrcv\\_ReadTrcvSilenceFlag](#page-44-3)

[CanTrcvPnFrameDataMask](#page-89-0).c

Note:

• [CanTrcv\\_ClearTrcvTimeoutFlag](#page-44-2) and

shall exist only if CanTrcvHwPnSupport = TRUE.c

Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.c

<span id="page-26-0"></span>**7.10 Transceivers with selective wakeup functionality**

tionality.

wakeup frames.

transceivers.

For CAN transceivers supporting selective wakeup functionality, detection of wakeup frames is possible during Normal mode (CANTRCV\_TRCVMODE\_NORMAL). Detected wakeup frames are signaled by the transceiver WUF flag. This ensures that

The CAN XL Transceiver Driver is implemented as an extension for the existing CAN Transceiver Driver (see [\[5,](#page-11-7) Specification of Can XL]), non CAN XL hardware will still

The CAN XL Transceiver Driver is an extension of CAN Transceiver Driver and introduces an additional API to support Ethernet interface and provides a mode interface to CAN XL Transceiver Driver (see [\[5,](#page-11-7) Specification of Can XL] for further details).

28 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

no wakeup frame is lost during a transition to Standby mode

(CANTRCV\_TRCVMODE\_STANDBY).

use basic CAN Transceiver Driver implementation.

The module does not report security events.

<span id="page-27-0"></span>**7.11 CAN XL Extension**

<span id="page-27-1"></span>**7.12 Security Events**

<span id="page-28-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

<span id="page-28-4"></span>**[SWS\_CanTrcv\_00084] Definition of imported datatypes of module CanTrcv** d

Rte\_Dem\_Type.h Dem\_EventStatusType Dio.h Dio\_ChannelGroupType Dio.h Dio\_ChannelType Dio.h Dio\_LevelType Dio.h Dio\_PortLevelType

Dio.h Dio\_PortType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

<span id="page-28-5"></span>**[SWS\_CanTrcv\_00209] Definition of datatype CanTrcv\_ConfigType** d

*Description* This is the type of the external data structure containing the overall initialization data for the CAN

29 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

transceiver driver and settings affecting all transceivers. Furthermore it contains pointers to transceiver configuration structures. The contents of the initialization data structure are CAN

Std\_Types.h Std\_VersionInfoType

EcuM EcuM.h EcuM\_WakeupSourceType

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-28-3"></span>Implementation specific *Type* –

*Comment* –

transceiver hardware specific.

<span id="page-28-1"></span>**8.1 Imported types**

Dio

Spi

c

<span id="page-28-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* CanTrcv.h

*Elements*

c

*Name* CanTrcv\_ConfigType

<span id="page-29-6"></span>**[SWS\_CanTrcv\_00210] Definition of datatype CanTrcv\_PNActivationType** d

*Description* Datatype used for describing whether PN wakeup functionality in CanTrcv is enabled or disabled.

<span id="page-29-7"></span>**[SWS\_CanTrcv\_00211] Definition of datatype CanTrcv\_TrcvFlagStateType** d

*Range* CANTRCV\_FLAG\_SET – The flag is set in the transceiver hardware.

<span id="page-29-4"></span>**[SWS\_CanTrcv\_00163] Definition of datatype CanTrcv\_TrcvModeType** d

<span id="page-29-5"></span>**[SWS\_CanTrcv\_00164] Definition of datatype CanTrcv\_TrcvWakeupModeType** d

5

30 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-29-3"></span>PN\_ENABLED – PN wakeup functionality in CanTrcv is

PN\_DISABLED – PN wakeup functionality in CanTrcv is

enabled.

disabled.

<span id="page-29-2"></span>– The flag is cleared in the transceiver hardware.

<span id="page-29-0"></span>– Transceiver mode SLEEP

– Transceiver mode STANDBY

0x00 Transceiver mode NORMAL

<span id="page-29-1"></span>0x00 The notification for wakeup events is enabled on the addressed transceiver.

0x01 The notification for wakeup events is disabled on the addressed transceiver.

0x02 A stored wakeup event is cleared on the addressed transceiver.

*Name* CanTrcv\_PNActivationType

*Name* CanTrcv\_TrcvFlagStateType

*Name* CanTrcv\_TrcvModeType

*Available via* Can\_GeneralTypes.h

*Kind* Enumeration

SLEEP

STANDBY

NORMAL

*Name* CanTrcv\_TrcvWakeupModeType

ENABLE

DISABLE

CLEAR

*Kind* Enumeration

CANTRCV\_FLAG\_ CLEARED

*Description* Provides the state of a flag in the transceiver hardware.

CANTRCV\_TRCVMODE\_

CANTRCV\_TRCVMODE\_

CANTRCV\_TRCVMODE\_

*Description* Operating modes of the CAN Transceiver Driver.

CANTRCV\_WUMODE\_

CANTRCV\_WUMODE\_

CANTRCV\_WUMODE\_

*Kind* Enumeration

*Available via* CanTrcv.h

*Kind* Enumeration

*Available via* CanTrcv.h

*Range*

c

c

*Range*

c

*Range*

detected. This value may only be reported when error was reported to DEM before.

network has caused the wake up of the ECU.

network has woken up by the ECU via a

up" is due to an ECU reset after power on.

event at one of the transceiver's pins (not at

up of the ECU was caused by a HW related

information for the wake up reason.

<span id="page-30-0"></span>0x01 The transceiver does not support any

0x03 The transceiver has detected, that the

the CAN bus).

device failure.

request to NORMAL mode.

up" is due to an ECU reset.

0x05 The transceiver has detected, that the "wake

0x07 The transceiver has detected, that the wake

4 *Description* This type shall be used to control the CAN transceiver concerning wake up events and wake up

<span id="page-30-1"></span>**[SWS\_CanTrcv\_00165] Definition of datatype CanTrcv\_TrcvWakeupReasonType**

CANTRCV\_WU\_ERROR 0x00 Due to an error wake up reason was not

CANTRCV\_WU\_BY\_BUS 0x02 The transceiver has detected, that the

CANTRCV\_WU\_RESET 0x04 The transceiver has detected, that the "wake

CANTRCV\_WU\_BY\_PIN 0x06 The transceiver has detected a wake-up

notifications.

*Name* CanTrcv\_TrcvWakeupReasonType

CANTRCV\_WU\_NOT\_ SUPPORTED

CANTRCV\_WU\_POWER\_

CANTRCV\_WU\_BY\_

*Description* This type denotes the wake up reason detected by the CAN transceiver in detail.

31 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CANTRCV\_WU\_ INTERNALLY

ON

SYSERR

*Available via* Can\_GeneralTypes.h

*Available via* Can\_GeneralTypes.h

*Kind* Enumeration

c

d

c

*Range*

<span id="page-31-0"></span>**8.3 Function definitions**

*Service Name* CanTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTrcv.h

driver configuration.

transceiver driver.

*Syntax* void CanTrcv\_Init (

<span id="page-31-4"></span>)

*Description* Initializes the CanTrcv module.

sequence of the AUTOSAR stack also.c

See also requirement [\[SWS\\_CanTrcv\\_00099\]](#page-25-3).

referenced in [CanTrcvWakeupSourceRef](#page-74-0).c

<span id="page-31-2"></span>**[SWS\_CanTrcv\_00001] Definition of API function CanTrcv\_Init**

*Parameters (in)* ConfigPtr Pointer to driver configuration.

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00358,](#page-14-9) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_-](#page-15-11)

<span id="page-31-6"></span>**[SWS\_CanTrcv\_00180]** dThe function [CanTrcv\\_Init](#page-31-3) shall initialize all the connected CAN transceivers based on their initialization sequences and configuration (provided by parameter [ConfigPtr](#page-31-4)). Meanwhile, it shall support the configuration

Note that in the time span between power up and the call to [CanTrcv\\_Init](#page-31-3), the CAN transceiver hardware may be in a different state. This depends on hardware and SPAL

The initialization sequence after reset (e.g. power up) is a critical phase for the CAN

<span id="page-31-5"></span>**[SWS\_CanTrcv\_00167]** dIf supported by hardware, [CanTrcv\\_Init](#page-31-3) shall validate whether there has been a wake up due to transceiver activity and if TRUE, reporting shall be done to EcuM via API EcuM\_SetWakeupEvent with the wakeup source

32 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

This API shall store the wake up event, if any, during initialization time.

<span id="page-31-3"></span>[const CanTrcv\\_ConfigType\\*](#page-28-3) ConfigPtr

[00414,](#page-15-11) [SRS\\_BSW\\_00101,](#page-14-11) [SRS\\_BSW\\_00172,](#page-14-1) [SRS\\_Can\\_01096,](#page-16-6) [SRS\\_-](#page-16-7) [Can\\_01097,](#page-16-7) [SRS\\_Can\\_01109,](#page-16-8) [SRS\\_Can\\_01110,](#page-17-0) [SRS\\_Can\\_01108](#page-16-9)

<span id="page-31-1"></span>**8.3.1 CanTrcv\_Init**

d

c

<span id="page-32-3"></span>**[SWS\_CanTrcv\_00181]** dIf selective wakeup is enabled and supported by hardware: POR and SYSERR flags of the transceiver status shall be checked by [CanTrcv\\_Init](#page-31-3)

<span id="page-32-4"></span>**[SWS\_CanTrcv\_00182]** dIf the POR flag or SYSERR flag is set, transceiver shall be re-configured for selective wakeup functionality by running the configuration sequence.

If the POR flag or SYSERR flag is not set, the configuration stored in the transceiver

<span id="page-32-0"></span>**[SWS\_CanTrcv\_00183]** dIf the POR flag is set, wakeup shall be reported to EcuM through API EcuM\_SetWakeupEvent with a wakeup source value, which has a "1" at the bit position according to the symbolic name value referred by [CanTrcvPorWake-](#page-73-1)

<span id="page-32-1"></span>**[SWS\_CanTrcv\_00184]** dIf the SYSERR flag is set, wakeup shall be reported to EcuM through API EcuM\_SetWakeupEvent with a wakeup source value, which has a "1" at the bit position according to the symbolic name value referred by [CanTrcvSyser-](#page-74-1)

<span id="page-32-2"></span>**[SWS\_CanTrcv\_00113]** dIf there is no/incorrect communication towards the transceiver, the function [CanTrcv\\_Init](#page-31-3) shall report the runtime error code

For Eg., there are different transceiver types and different access ways (port connection, SPI). This runtime error should be signalled if you detect any miscommunication with your hardware. Depending on connection type and depending on your transceiver

<span id="page-32-5"></span>**[SWS\_CanTrcv\_00226]** dIn order to implement the AUTOSAR Partial Networking mechanism CAN transceivers shall support the definition of a data mask for the Wake Up Frame (the configuration structure of [CanTrcvPnFrameDataMask](#page-89-0) is mandatory).c

33 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

hardware you may not run in situations where you have to signal this error.c

memory will be still valid and re-configuration is not necessary.c

[CANTRCV\\_E\\_NO\\_TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer.

[upSourceRef](#page-73-1), and "0" on all others.c

[rWakeupSourceRef](#page-74-1), and "0" on all others.c

API.c

<span id="page-33-0"></span>**8.3.2 CanTrcv\_SetOpMode**

*Service Name* CanTrcv\_SetOpMode

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

CANTRCV\_TRCVMODE\_SLEEP.c

CANTRCV\_TRCVMODE\_NORMAL.

*Sync/Async* Asynchronous

)

*Reentrancy* Reentrant for different transceivers

d

c

<span id="page-33-1"></span>**[SWS\_CanTrcv\_00002] Definition of API function CanTrcv\_SetOpMode**

[SRS\\_Can\\_01108](#page-16-9)

<span id="page-33-2"></span>uint8 Transceiver,

*Description* Sets the mode of the Transceiver to the value OpMode.

[CanTrcv\\_TrcvModeType](#page-29-0) OpMode

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

*Return value* Std\_ReturnType E\_OK: will be returned if the request for transceiver mode change

<span id="page-33-5"></span>**[SWS\_CanTrcv\_00102]** dThe function [CanTrcv\\_SetOpMode](#page-33-2) shall switch the internal state of [Transceiver](#page-33-3) to the value of the parameter OpMode, which can be CANTRCV\_TRCVMODE\_NORMAL, CANTRCV\_TRCVMODE\_STANDBY or

Note: The user of the CanTrcv module may call the function [CanTrcv\\_SetOpMode](#page-33-2) with [OpMode](#page-33-4) = CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_NORMAL, if the Transceiver is in mode

Note: The user of the CanTrcv module may call the function [CanTrcv\\_SetOpMode](#page-33-2) with [OpMode](#page-33-4) = CANTRCV\_TRCVMODE\_SLEEP, CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_NORMAL, if

This API is applicable to each transceiver with each value for parameter [CanTrcv\\_-](#page-33-2) [SetOpMode](#page-33-2), regardless of whether the transceiver hardware supports these modes or

34 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

the Transceiver is in mode CANTRCV\_TRCVMODE\_STANDBY.

not. This is to simplify the view of the CanIf to the assigned bus.

<span id="page-33-4"></span><span id="page-33-3"></span>OpMode This parameter contains the desired operating mode

has been accepted.

allowed range.

E\_NOT\_OK: will be returned if the request for transceiver mode change has not been accepted or any parameter is out of the

*Syntax* Std\_ReturnType CanTrcv\_SetOpMode (

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_-](#page-15-12)

[00406,](#page-15-12) [SRS\\_Can\\_01091,](#page-16-5) [SRS\\_Can\\_01097,](#page-16-7) [SRS\\_Can\\_01098,](#page-16-0) [SRS\\_-](#page-16-1) [Can\\_01099,](#page-16-1) [SRS\\_Can\\_01100,](#page-16-2) [SRS\\_Can\\_01109,](#page-16-8) [SRS\\_Can\\_01110,](#page-17-0)

<span id="page-34-0"></span>**[SWS\_CanTrcv\_00105]** dIf the requested mode is not supported by the underlying transceiver hardware, the function [CanTrcv\\_SetOpMode](#page-33-2) shall return E\_NOT\_OK.c

<span id="page-34-5"></span>**[SWS\_CanTrcv\_00186]** dIf selective wakeup is supported by hardware: the flags POR and SYSERR of the transceiver status shall be checked by [CanTrcv\\_SetOpMode](#page-33-2)

<span id="page-34-6"></span>**[SWS\_CanTrcv\_00187]** dIf the POR flag is set, transceiver shall be re-initialized to run

<span id="page-34-7"></span>**[SWS\_CanTrcv\_00188]** dIf the SYSERR flag is NOT set and the requested mode is CANTRCV\_NORMAL, transceiver shall call the API CanIf\_ConfirmPnAvailability for the corresponding abstract CanIf TransceiverId. CanIf\_ConfirmPnAvailability informs CanNm (through CanIf and CanSm) that selective wakeup is en-

<span id="page-34-1"></span>**[SWS\_CanTrcv\_00114]** dIf there is no/incorrect communication to the [Transceiver](#page-33-3), the function [CanTrcv\\_SetOpMode](#page-33-2) shall report runtime error code [CANTRCV\\_E\\_NO\\_-](#page-23-4)

<span id="page-34-2"></span>**[SWS\_CanTrcv\_00120]** dIf development error detection for the module CanTrcv is en-

If the function [CanTrcv\\_SetOpMode](#page-33-2) is called with [OpMode](#page-33-4) = CANTRCV\_TRCVMODE\_STANDBY, and the Transceiver is not in mode CANTRCV\_TRCVMODE\_NORMAL or CANTRCV\_TRCVMODE\_STANDBY, the function [CanTrcv\\_SetOpMode](#page-33-2) shall raise the development error [CANTRCV\\_E\\_-](#page-23-5)

<span id="page-34-3"></span>**[SWS\_CanTrcv\_00121]** dIf development error detection for the module CanTrcv is en-

If the function [CanTrcv\\_SetOpMode](#page-33-2) is called with [OpMode](#page-33-4) = CANTRCV\_TRCVMODE\_SLEEP, and the Transceiver is not in mode CANTRCV\_TRCVMODE\_STANDBY or CANTRCV\_TRCVMODE\_SLEEP, the function [CanTrcv\\_SetOpMode](#page-33-2) shall raise the development error [CANTRCV\\_E\\_-](#page-23-6)

<span id="page-34-4"></span>**[SWS\_CanTrcv\_00122]** dIf development error detection for the module CanTrcv is en-

35 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer and return E\_NOT\_OK.c

[TRCV\\_NOT\\_NORMAL](#page-23-5) otherwise (if DET is disabled) return E\_NOT\_OK.c

[TRCV\\_NOT\\_STANDBY](#page-23-6) otherwise (if DET is disabled) return E\_NOT\_OK.c

The number of supported busses is set up in the configuration phase.

the transceiver's configuration sequence.c

API.c

abled.c

abled:

abled:

abled:

If called before the CanTrcv module has been initialized, the function [CanTrcv\\_Se](#page-33-2)[tOpMode](#page-33-2) shall raise the development error [CANTRCV\\_E\\_UNINIT](#page-23-7) otherwise (if DET is

<span id="page-35-7"></span>**[SWS\_CanTrcv\_00123]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [Transceiver](#page-33-3) number, the function [CanTrcv\\_SetOp-](#page-33-2)[Mode](#page-33-2) shall raise the development error [CANTRCV\\_E\\_INVALID\\_TRANSCEIVER](#page-23-8) other-

<span id="page-35-5"></span>**[SWS\_CanTrcv\_00087]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [OpMode](#page-33-4), the function [CanTrcv\\_SetOpMode](#page-33-2) shall raise the development error [CANTRCV\\_E\\_PARAM\\_TRCV\\_OPMODE](#page-23-9) otherwise (if DET is dis-

<span id="page-35-1"></span>**[SWS\_CanTrcv\_00005] Definition of API function CanTrcv\_GetOpMode**

[Can\\_01109,](#page-16-8) [SRS\\_Can\\_01110](#page-17-0)

[CanTrcv\\_TrcvModeType\\*](#page-29-0) OpMode

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

*Parameters (out)* OpMode Pointer to operation mode of the bus the API is applied to. *Return value* Std\_ReturnType E\_OK: will be returned if the operation mode was detected.

detected.

<span id="page-35-6"></span>**[SWS\_CanTrcv\_00106]** dThe function [CanTrcv\\_GetOpMode](#page-35-2) shall collect the actual

36 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_00377,](#page-15-13) [SRS\\_BSW\\_-](#page-15-12)

[00406,](#page-15-12) [SRS\\_Can\\_01091,](#page-16-5) [SRS\\_Can\\_01097,](#page-16-7) [SRS\\_Can\\_01101,](#page-16-10) [SRS\\_-](#page-16-8)

<span id="page-35-4"></span>E\_NOT\_OK: will be returned if the operation mode was not

disabled) return E\_NOT\_OK.c

abled) return E\_NOT\_OK.c

<span id="page-35-0"></span>**8.3.3 CanTrcv\_GetOpMode**

*Service Name* CanTrcv\_GetOpMode

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* CanTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-35-3"></span>)

*Syntax* Std\_ReturnType CanTrcv\_GetOpMode (

<span id="page-35-2"></span>uint8 Transceiver,

*Description* Gets the mode of the Transceiver and returns it in OpMode.

state of the CAN transceiver driver in the out parameter OpMode.c

d

c

wise (if DET is disabled) return E\_NOT\_OK.c

See function [CanTrcv\\_Init](#page-31-3) for the provided state after the CAN transceiver driver

<span id="page-36-4"></span>**[SWS\_CanTrcv\_00115]** dIf there is no/incorrect communication to the transceiver, the function [CanTrcv\\_GetOpMode](#page-35-2) shall report the runtime error code [CANTRCV\\_E\\_NO\\_-](#page-23-4)

<span id="page-36-5"></span>**[SWS\_CanTrcv\_00124]** dIf development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function [CanTrcv\\_GetOpMode](#page-35-2) shall raise the development error [CANTRCV\\_E\\_UNINIT](#page-23-7) oth-

<span id="page-36-6"></span>**[SWS\_CanTrcv\_00129]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [Transceiver](#page-35-3) number, the function [CanTrcv\\_GetOp-](#page-35-2)[Mode](#page-35-2) shall raise the development error [CANTRCV\\_E\\_INVALID\\_TRANSCEIVER](#page-23-8) other-

<span id="page-36-7"></span>**[SWS\_CanTrcv\_00132]** dIf development error detection for the module CanTrcv is enabled: If called with [OpMode](#page-35-4) = NULL, the function [CanTrcv\\_GetOpMode](#page-35-2) shall raise the development error [CANTRCV\\_E\\_PARAM\\_POINTER](#page-23-10) otherwise (if DET is disabled)

<span id="page-36-1"></span>**[SWS\_CanTrcv\_00007] Definition of API function CanTrcv\_GetBusWuReason** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_00375,](#page-15-14) [SRS\\_BSW\\_-](#page-15-13)

<span id="page-36-2"></span>[CanTrcv\\_TrcvWakeupReasonType\\*](#page-30-0) reason

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

5

37 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[SRS\\_Can\\_01110](#page-17-0)

*Syntax* Std\_ReturnType CanTrcv\_GetBusWuReason ( uint8 Transceiver,

[00377,](#page-15-13) [SRS\\_BSW\\_00406,](#page-15-12) [SRS\\_Can\\_01091,](#page-16-5) [SRS\\_Can\\_01095,](#page-16-11) [SRS\\_-](#page-16-7) [Can\\_01097,](#page-16-7) [SRS\\_Can\\_01103,](#page-16-12) [SRS\\_Can\\_01106,](#page-16-13) [SRS\\_Can\\_01109,](#page-16-8)

The number of supported busses is statically set in the configuration phase.

[TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer and return E\_NOT\_OK.c

initialization till the first operation mode change request.

erwise (if DET is disabled) return E\_NOT\_OK.c

wise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-36-0"></span>**8.3.4 CanTrcv\_GetBusWuReason**

*Service Name* CanTrcv\_GetBusWuReason

<span id="page-36-3"></span>)

*Service ID [hex]* 0x03

*Sync/Async* Synchronous *Reentrancy* Reentrant

return E\_NOT\_OK.c

d

<span id="page-37-0"></span>E\_NOT\_OK: will be returned if no wake up reason is available or if

the service request failed due to development errors.

4

<span id="page-37-1"></span>**[SWS\_CanTrcv\_00107]** dThe function [CanTrcv\\_GetBusWuReason](#page-36-2) shall collect the reason for the wake up that the CAN transceiver has detected in the parameter Rea-

The ability to detect and differentiate the possible wake up reasons depends strongly

Be aware if more than one bus is available, each bus may report a different wake up reason. E.g. if an ECU has CAN, a wake up by CAN may occur and the incoming data

The CAN transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls

<span id="page-37-2"></span>**[SWS\_CanTrcv\_00116]** dIf there is no/incorrect communication to the transceiver, the function [CanTrcv\\_GetBusWuReason](#page-36-2) shall report the runtime error code [CANTRCV\\_-](#page-23-4)

<span id="page-37-3"></span>**[SWS\_CanTrcv\_00125]** dIf development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function [CanTrcv\\_GetBusWuReason](#page-36-2) shall raise development error [CANTRCV\\_E\\_UNINIT](#page-23-7) oth-

<span id="page-37-4"></span>**[SWS\_CanTrcv\_00130]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [Transceiver](#page-36-3) number, the function [CanTrcv\\_Get-](#page-36-2)[BusWuReason](#page-36-2) shall raise development error [CANTRCV\\_E\\_INVALID\\_TRANSCEIVER](#page-23-8)

<span id="page-37-5"></span>**[SWS\_CanTrcv\_00133]** dIf development error detection for the module CanTrcv is enabled: If called with [reason](#page-37-0) = NULL, the function [CanTrcv\\_GetBusWuReason](#page-36-2) shall raise the development error [CANTRCV\\_E\\_PARAM\\_POINTER](#page-23-10) otherwise (if DET is dis-

38 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

The number of supported busses is statically set in the configuration phase.

[E\\_NO\\_TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer and return E\_NOT\_OK.c

*Parameters (out)* reason Pointer to wake up reason of the bus the API is applied to. *Return value* Std\_ReturnType E\_OK: will be returned if the transceiver wakeup reason was provided.

*Description* Gets the wakeup reason for the Transceiver and returns it in parameter Reason.

*Parameters (inout)* None

*Available via* CanTrcv.h

on the CAN transceiver hardware.

may cause an internal wake up for another CAN bus.

erwise (if DET is disabled) return E\_NOT\_OK.c

otherwise (if DET is disabled) return E\_NOT\_OK.c

abled) return E\_NOT\_OK.c

the power supply and the other is just powered or un-powered.

c

son.c

<span id="page-38-0"></span>**8.3.5 CanTrcv\_VersionInfo**

*Service ID [hex]* 0x04

*Return value* None

*Available via* CanTrcv.h

<span id="page-38-1"></span>**8.3.6 CanTrcv\_ SetWakeupMode**

*Service Name* CanTrcv\_SetWakeupMode

)

*Reentrancy* Reentrant for different transceivers

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* CanTrcv\_GetVersionInfo

)

*Syntax* void CanTrcv\_GetVersionInfo (

d

c

d

<span id="page-38-2"></span>**[SWS\_CanTrcv\_00008] Definition of API function CanTrcv\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to version information of this module.

<span id="page-38-3"></span>**[SWS\_CanTrcv\_00009] Definition of API function CanTrcv\_SetWakeupMode**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_00406,](#page-15-12) [SRS\\_Can\\_-](#page-16-5)

<span id="page-38-4"></span>[CanTrcv\\_TrcvWakeupModeType](#page-29-1) TrcvWakeupMode

<span id="page-38-6"></span><span id="page-38-5"></span>TrcvWakeupMode Requested transceiver wakeup mode

5

39 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

[01091,](#page-16-5) [SRS\\_Can\\_01097,](#page-16-7) [SRS\\_Can\\_01109,](#page-16-8) [SRS\\_Can\\_01110,](#page-17-0) [SRS\\_-](#page-17-1)

*Description* Gets the version of the module and returns it in VersionInfo.

[Can\\_01115](#page-17-1)

*Syntax* Std\_ReturnType CanTrcv\_SetWakeupMode ( uint8 Transceiver,

[00407,](#page-15-15) [SRS\\_BSW\\_00411](#page-15-16)

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_00406,](#page-15-12) [SRS\\_BSW\\_-](#page-15-15)

E\_NOT\_OK: Will be returned, if the wakeup state change has failed or the parameter is out of the allowed range. The previous

4 *Return value* Std\_ReturnType E\_OK: Will be returned, if the wakeup state has been changed to

*Description* Enables, disables or clears wake-up events of the Transceiver according to TrcvWakeupMode.

<span id="page-39-3"></span>**[SWS\_CanTrcv\_00111]** dEnabled: If the function [CanTrcv\\_SetWakeupMode](#page-38-4) is called with [TrcvWakeupMode](#page-38-5) = CANTRCV\_ WUMODE\_ENABLE and if the CanTrcv module has a stored wakeup event pending for the addressed bus, the CanTrcv module

*Upstream requirements:* [SRS\\_BSW\\_00388,](#page-15-0) [SRS\\_BSW\\_00389,](#page-15-1) [SRS\\_BSW\\_00390,](#page-15-2) [SRS\\_BSW\\_-](#page-15-3)

dDisabled: If the function [CanTrcv\\_SetWakeupMode](#page-38-4) is called with [TrcvWakeup-](#page-38-5)[Mode](#page-38-5) = CANTRCV\_ WUMODE\_DISABLE, the wakeup events are disabled on the addressed transceiver. It is required by the transceiver device and the transceiver driver to detect the wakeup events and store it internally, in order to raise the wakeup events

<span id="page-39-2"></span>**[SWS\_CanTrcv\_00094]** dClear: If the function [CanTrcv\\_SetWakeupMode](#page-38-4) is called with [TrcvWakeupMode](#page-38-5) = CANTRCV\_ WUMODE\_CLEAR, then a stored wakeup

<span id="page-39-4"></span>**[SWS\_CanTrcv\_00150]** dClearing of wakeup events have to be used when the wake up notification is disabled to clear all stored wake up events under control of the higher

*Upstream requirements:* [SRS\\_BSW\\_00388,](#page-15-0) [SRS\\_BSW\\_00389,](#page-15-1) [SRS\\_BSW\\_00390,](#page-15-2) [SRS\\_BSW\\_-](#page-15-3)

dThe implementation can enable, disable or clear wake up events from the last communication cycle. It is very important not to lose wake up events during the disabled

40 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

The number of supported busses is statically set in the configuration phase.

[SRS\\_BSW\\_00408,](#page-15-6) [SRS\\_BSW\\_00160,](#page-14-3) [SRS\\_Can\\_01090](#page-16-4)

[SRS\\_BSW\\_00408,](#page-15-6) [SRS\\_BSW\\_00160,](#page-14-3) [SRS\\_Can\\_01090](#page-16-4)

*Available via* CanTrcv.h

<span id="page-39-0"></span>**[SWS\_CanTrcv\_00093]**

shall update its wakeup event as 'present'.c

when the wakeup mode is enabled again.c

event is cleared on the addressed [Transceiver](#page-38-6).c

c

layer.c

period.c

<span id="page-39-1"></span>**[SWS\_CanTrcv\_00095]**

the requested mode.

state has not been changed.

[00392,](#page-15-3) [SRS\\_BSW\\_00393,](#page-15-4) [SRS\\_BSW\\_00394,](#page-15-5) [SRS\\_BSW\\_00395,](#page-15-7)

[00392,](#page-15-3) [SRS\\_BSW\\_00393,](#page-15-4) [SRS\\_BSW\\_00394,](#page-15-5) [SRS\\_BSW\\_00395,](#page-15-7)

<span id="page-40-5"></span>**[SWS\_CanTrcv\_00117]** dIf there is no/incorrect communication to the transceiver, the function [CanTrcv\\_SetWakeupMode](#page-38-4) shall report the runtime error code [CANTRCV\\_-](#page-23-4)

<span id="page-40-6"></span>**[SWS\_CanTrcv\_00127]** dIf development error detection for the module CanTrcv is enabled: If called before the CanTrcv has been initialized, the function [CanTrcv\\_Set-](#page-38-4)[WakeupMode](#page-38-4) shall raise development error [CANTRCV\\_E\\_UNINIT](#page-23-7) otherwise (if DET is

<span id="page-40-7"></span>**[SWS\_CanTrcv\_00131]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [Transceiver](#page-38-6) number, the function [CanTrcv\\_Set-](#page-38-4)[WakeupMode](#page-38-4) shall raise development error [CANTRCV\\_E\\_INVALID\\_TRANSCEIVER](#page-23-8)

<span id="page-40-4"></span>**[SWS\_CanTrcv\_00089]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [TrcvWakeupMode](#page-38-5), the function [CanTrcv\\_SetWake](#page-38-4)[upMode](#page-38-4) shall raise the development error [CANTRCV\\_E\\_PARAM\\_TRCV\\_WAKEUP\\_MODE](#page-23-11)

<span id="page-40-8"></span>**[SWS\_CanTrcv\_00213] Definition of API function CanTrcv\_GetTrcvSystemData** d

[E\\_NO\\_TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer and return E\_NOT\_OK.c

disabled) return E\_NOT\_OK.c

otherwise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-40-0"></span>**8.3.7 CanTrcv\_GetTrcvSystemData**

*Service Name* CanTrcv\_GetTrcvSystemData

<span id="page-40-2"></span><span id="page-40-1"></span>)

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* CanTrcv.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

*Syntax* Std\_ReturnType CanTrcv\_GetTrcvSystemData ( uint8 Transceiver, uint32\* TrcvSysData

*Parameters (in)* Transceiver CAN transceiver ID.

*Parameters (out)* TrcvSysData Configuration/Status data of the transceiver.

*Return value* Std\_ReturnType E\_OK: will be returned if the transceiver status is successfully read.

*Description* Reads the transceiver configuration/status data and returns it through parameter TrcvSysData. This API shall exist only if CanTrcvHwPnSupport = TRUE.

41 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-40-3"></span>E\_NOT\_OK: will be returned if the transceiver status data is not

available or a development error occurs.

<span id="page-41-3"></span>**[SWS\_CanTrcv\_00189]** dThe function [CanTrcv\\_GetTrcvSystemData](#page-40-1) shall read the configuration/status of the CAN [Transceiver](#page-40-2) and store the read data in the out

Hint: This API can be invoked through diagnostic services or during initialization to

Note: Currently an agreement on the parameter set for the transceiver HW specification has not been reached. For this reason, the diagnostic data is now returned as a uint32 (as stored in the transceiver registers). When a definitive and standard parameter set

<span id="page-41-4"></span>**[SWS\_CanTrcv\_00190]** dIf there is no/incorrect communication to the transceiver, the function [CanTrcv\\_GetTrcvSystemData](#page-40-1) shall report the runtime error code [CANTRCV\\_E\\_NO\\_TRCV\\_CONTROL](#page-23-4) to the default Error Tracer and return E\_NOT\_OK.c

<span id="page-41-5"></span>**[SWS\_CanTrcv\_00191]** dIf development error detection is enabled for the CanTrcv module: if called before the CanTrcv has been initialized, the function [CanTrcv\\_-](#page-40-1) [GetTrcvSystemData](#page-40-1) shall raise development error [CANTRCV\\_E\\_UNINIT](#page-23-7) otherwise

<span id="page-41-6"></span>**[SWS\_CanTrcv\_00192]** dIf development error detection is enabled for the CanTrcv module: if called with an invalid transceiver ID for parameter [Transceiver](#page-40-2), function [CanTrcv\\_GetTrcvSystemData](#page-40-1) shall raise the development error [CANTRCV\\_E\\_IN-](#page-23-8)

<span id="page-41-7"></span>**[SWS\_CanTrcv\_00193]** dIf development error detection is enabled for the CanTrcv module: if called with NULL pointer for parameter [TrcvSysData](#page-40-3), function [CanTrcv\\_-](#page-40-1) [GetTrcvSystemData](#page-40-1) shall raise the development error [CANTRCV\\_E\\_PARAM\\_-](#page-23-10)

<span id="page-41-1"></span>**[SWS\_CanTrcv\_00214] Definition of API function CanTrcv\_ClearTrcvWufFlag**

<span id="page-41-2"></span>5

42 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[VALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

[POINTER](#page-23-10) otherwise (if DET is disabled) return E\_NOT\_OK.c

*Syntax* Std\_ReturnType CanTrcv\_ClearTrcvWufFlag ( uint8 Transceiver

is defined, a data structure may be defined for abstracting the diagnostic data.c

parameter [TrcvSysData](#page-40-3). If this is successful, E\_OK shall be returned.

determine the transceiver status and its availability.

(if DET is disabled) return E\_NOT\_OK.c

<span id="page-41-0"></span>**8.3.8 CanTrcv\_ClearTrcvWufFlag**

*Upstream requirements:* [SRS\\_Can\\_01157](#page-17-2)

*Service Name* CanTrcv\_ClearTrcvWufFlag

)

d

<span id="page-42-0"></span>E\_NOT\_OK: will be returned if the WUF flag has not been cleared

or a development error occurs.

4

*Return value* Std\_ReturnType E\_OK: will be returned if the WUF flag has been cleared.

*Description* Clears the WUF flag in the transceiver hardware. This API shall exist only if CanTrcvHwPn

<span id="page-42-1"></span>**[SWS\_CanTrcv\_00194]** dThe function [CanTrcv\\_ClearTrcvWufFlag](#page-41-2) shall clear the

This API shall be used by the CanSM module for ensuring that no frame wakeup event

The CAN transceiver shall be shall be put into Standby mode (CANTRCV\_STANDBY)

If a system error (SYSERR, e.g. configuration error) occurs while selective wakeup functionality is being enabled, transceiver will disable the functionality. [Transceiver](#page-42-0)

In case of any other hardware error (e.g. frame detection error), transceiver will wake

<span id="page-42-2"></span>**[SWS\_CanTrcv\_00195]** dCanTrcv shall inform CanIf that the wakeup flag has been cleared for the requested [Transceiver](#page-42-0), through the callback notification CanIf\_- ClearTrcvWufFlagIndication referring to the corresponding CAN transceiver

<span id="page-42-3"></span>**[SWS\_CanTrcv\_00196]** dIf there is no/incorrect communication to the transceiver, the function [CanTrcv\\_ClearTrcvWufFlag](#page-41-2) shall report the runtime error [CANTRCV\\_E\\_-](#page-23-4)

<span id="page-42-4"></span>**[SWS\_CanTrcv\_00197]** dIf development error detection is enabled for the CanTrcv module: if called before the CanTrcv has been initialized, the function [CanTrcv\\_-](#page-41-2) [ClearTrcvWufFlag](#page-41-2) shall raise development error [CANTRCV\\_E\\_UNINIT](#page-23-7) otherwise

43 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[NO\\_TRCV\\_CONTROL](#page-23-4) to the Default Error Tracer and return E\_NOT\_OK.c

wakeup flag in the CAN transceiver. If successful, E\_OK shall be returned.

is lost, during entering a low-power mode. This API clears the WUF flag.

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

Implementation Hints:

after clearing of the WUF flag.

with the abstract CanIf TransceiverId.c

(if DET is disabled) return E\_NOT\_OK.c

c

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different transceivers

*Parameters (in)* Transceiver CAN Transceiver ID.

Support = TRUE.

will wake up on the next CAN wake pattern (WUP).

up if the error counter inside the transceiver overflows.c

<span id="page-43-4"></span>**[SWS\_CanTrcv\_00198]** dIf development error detection is enabled for the CanTrcv module: if called with an invalid transceiver ID for parameter [Transceiver](#page-42-0), function [CanTrcv\\_ClearTrcvWufFlag](#page-41-2) shall raise the development error [CANTRCV\\_E\\_IN-](#page-23-8)

<span id="page-43-7"></span>**[SWS\_CanTrcv\_00215] Definition of API function CanTrcv\_ReadTrcvTimeoutFlag**

<span id="page-43-1"></span>[CanTrcv\\_TrcvFlagStateType\\*](#page-29-2) FlagState

*Return value* Std\_ReturnType E\_OK: Will be returned, if status of the timeout flag is

success-fully read.

be read. *Description* Reads the status of the timeout flag from the transceiver hardware. This API shall exist only if

<span id="page-43-5"></span>**[SWS\_CanTrcv\_00199]** dIf development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID [Transceiver](#page-43-2), the function [CanTrcv\\_ReadTrcvTimeoutFlag](#page-43-1) shall raise the development error [CANTRCV\\_E\\_-](#page-23-8)

<span id="page-43-6"></span>**[SWS\_CanTrcv\_00200]** dIf development error detection is enabled for the module CanTrcv: If called with [FlagState](#page-43-3) = NULL, the function [CanTrcv\\_ReadTrcvTime](#page-43-1)[outFlag](#page-43-1) shall raise the development error [CANTRCV\\_E\\_PARAM\\_POINTER](#page-23-10) otherwise

44 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[INVALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

E\_NOT\_OK: Will be returned, if status of the timeout flag could not

[VALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-43-0"></span>**8.3.9 CanTrcv\_ReadTrcvTimeoutFlag**

*Service Name* CanTrcv\_ReadTrcvTimeoutFlag

<span id="page-43-2"></span>)

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* CanTrcv.h

(if DET is disabled) return E\_NOT\_OK.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanTrcv\_ReadTrcvTimeoutFlag ( uint8 Transceiver,

*Parameters (in)* Transceiver CAN transceiver ID.

*Parameters (out)* FlagState State of the timeout flag.

<span id="page-43-3"></span>CanTrcvHwPnSupport = TRUE.

d

c

E\_NOT\_OK: Will be returned, if the timeout flag could not be

<span id="page-44-0"></span>**8.3.10 CanTrcv\_ClearTrcvTimeoutFlag**

*Service Name* CanTrcv\_ClearTrcvTimeoutFlag

<span id="page-44-4"></span><span id="page-44-2"></span>)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

<span id="page-44-1"></span>**8.3.11 CanTrcv\_ReadTrcvSilenceFlag**

*Service Name* CanTrcv\_ReadTrcvSilenceFlag

<span id="page-44-5"></span>)

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanTrcv\_ReadTrcvSilenceFlag ( uint8 Transceiver,

*Parameters (in)* Transceiver CAN transceiver ID.

*Parameters (out)* FlagState State of the silence flag.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanTrcv\_ClearTrcvTimeoutFlag ( uint8 Transceiver

*Parameters (in)* Transceiver CAN transceiver ID.

TrcvHwPnSupport = TRUE.

d

c

d

<span id="page-44-8"></span>**[SWS\_CanTrcv\_00216] Definition of API function CanTrcv\_ClearTrcvTimeoutFlag**

*Return value* Std\_ReturnType E\_OK: Will be returned, if the timeout flag is successfully cleared.

cleared. *Description* Clears the status of the timeout flag in the transceiver hardware. This API shall exist only if Can

<span id="page-44-7"></span>**[SWS\_CanTrcv\_00201]** dIf development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID [Transceiver](#page-44-4), the function [CanTrcv\\_ClearTrcvTimeoutFlag](#page-44-2) shall raise the development error [CANTRCV\\_-](#page-23-8)

<span id="page-44-9"></span>**[SWS\_CanTrcv\_00217] Definition of API function CanTrcv\_ReadTrcvSilenceFlag**

<span id="page-44-6"></span>5

45 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-44-3"></span>[CanTrcv\\_TrcvFlagStateType\\*](#page-29-2) FlagState

[E\\_INVALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

E\_NOT\_OK: Will be returned, if status of the silence flag could not

4 *Return value* Std\_ReturnType E\_OK: Will be returned, if status of the silence flag is success-fully read.

be read. *Description* Reads the status of the silence flag from the transceiver hardware. This API shall exist only if

<span id="page-45-5"></span>**[SWS\_CanTrcv\_00202]** dIf development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID [Transceiver](#page-44-5), the function [CanTrcv\\_ReadTrcvSilenceFlag](#page-44-3) shall raise the development error [CANTRCV\\_E\\_-](#page-23-8)

<span id="page-45-6"></span>**[SWS\_CanTrcv\_00203]** dIf development error detection is enabled for the module CanTrcv: If called with [FlagState](#page-44-6) = NULL, the function [CanTrcv\\_ReadTrcvSi](#page-44-3)[lenceFlag](#page-44-3) shall raise the development error [CANTRCV\\_E\\_PARAM\\_POINTER](#page-23-10) other-

[INVALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-45-3"></span>**[SWS\_CanTrcv\_00143] Definition of API function CanTrcv\_CheckWakeup** d

*Parameters (in)* Transceiver CAN transceiver to which API call has to be applied.

*Description* Service is called by underlying CANIF in case a wake up interrupt is detected.

<span id="page-45-4"></span>**[SWS\_CanTrcv\_00144]** dIf development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function [CanTrcv\\_CheckWakeup](#page-45-1) shall raise the development error [CANTRCV\\_E\\_UNINIT](#page-23-7) oth-

46 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

E\_NOT\_OK: API call has not been accepted

*Return value* Std\_ReturnType E\_OK: API call has been accepted

CanTrcvHwPnSupport = TRUE.

*Available via* CanTrcv.h

wise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-45-0"></span>**8.3.12 CanTrcv\_CheckWakeup**

*Service Name* CanTrcv\_CheckWakeup

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-45-2"></span><span id="page-45-1"></span>)

erwise (if DET is disabled) return E\_NOT\_OK.c

*Syntax* Std\_ReturnType CanTrcv\_CheckWakeup ( uint8 Transceiver

c

<span id="page-46-2"></span><span id="page-46-1"></span>enabled. PN\_DIABLED: PN wakeup functionality in CanTrcv shall

E\_NOT\_OK: Will be returned, if the PN configuration change has failed. The previous configuration has not been changed.

<span id="page-46-3"></span>**[SWS\_CanTrcv\_00145]** dIf development error detection for the module CanTrcv is enabled: If called with an invalid [Transceiver](#page-45-2) number, the function [CanTrcv\\_Check-](#page-45-1)[Wakeup](#page-45-1) shall raise the development error [CANTRCV\\_E\\_INVALID\\_TRANSCEIVER](#page-23-8) oth-

<span id="page-46-4"></span>**[SWS\_CanTrcv\_00146]** dIf supported by hardware, [CanTrcv\\_CheckWakeup](#page-45-1) shall validate whether there has been a wake up due to transceiver activity and if TRUE, reporting shall be done to EcuM via API EcuM\_SetWakeupEvent with the wakeup

<span id="page-46-5"></span>**[SWS\_CanTrcv\_00219] Definition of API function CanTrcv\_SetPNActivationState**

[CanTrcv\\_PNActivationType](#page-29-3) ActivationState

*Parameters (in)* ActivationState PN\_ENABLED: PN wakeup functionality in CanTrcv shall be

*Return value* Std\_ReturnType E\_OK: Will be returned, if the PN has been changed to the

*Description* The API configures the wake-up of the transceiver for Standby and Sleep Mode: Either the

<span id="page-46-6"></span>**[SWS\_CanTrcv\_00220]** dIf development error detection for the module CanTrcv is enabled: If called before the CanTrcv module has been initialized, the function [CanTrcv\\_SetPNActivationState](#page-46-1) shall raise the development error [CANTRCV\\_-](#page-23-7)

<span id="page-46-7"></span>**[SWS\_CanTrcv\_00221]** dCanTrcv shall enable the PN wakeup functionality when function [CanTrcv\\_SetPNActivationState](#page-46-1) is called with [ActivationState](#page-46-2)=

47 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

be disabled.

requested configuration.

CAN transceiver is woken up by a remote wake-up pattern (standard CAN wake-up) or by the

erwise (if DET is disabled) return E\_NOT\_OK.c

source referenced in [CanTrcvWakeupSourceRef](#page-74-0).c

<span id="page-46-0"></span>**8.3.13 CanTrcv\_SetPNActivationState**

*Service Name* CanTrcv\_SetPNActivationState

)

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

PN\_ENABLED and return E\_OK.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanTrcv\_SetPNActivationState (

configured remote wake-up frame.

[E\\_UNINIT](#page-23-7) otherwise (if DET is disabled) return E\_NOT\_OK.c

d

c

<span id="page-47-3"></span>**[SWS\_CanTrcv\_00222]** dCanTrcv shall disable the PN wakeup functionality when function [CanTrcv\\_SetPNActivationState](#page-46-1) is called with [ActivationState](#page-46-2)=

<span id="page-47-4"></span>**[SWS\_CanTrcv\_00223] Definition of API function CanTrcv\_CheckWakeFlag** d

*Return value* Std\_ReturnType E\_OK: Will be returned, if the request for checking the wakeup

<span id="page-47-5"></span>**[SWS\_CanTrcv\_00224]** dCanTrcv shall inform the CanIf with the callback notification CanIf\_CheckTrcvWakeFlagIndication, that the wake flag of the CAN

<span id="page-47-6"></span>**[SWS\_CanTrcv\_00225]** dIf development error detection is enabled for the module CanTrcv: If called with an invalid transceiver ID [Transceiver](#page-47-1), the function [CanTrcv\\_CheckWakeFlag](#page-47-2) shall raise the development error [CANTRCV\\_E\\_IN-](#page-23-8)

48 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

*Description* Requests to check the status of the wakeup flag from the transceiver hardware.

Transceiver with the corresponding TransceiverId has been checked.c

[VALID\\_TRANSCEIVER](#page-23-8) otherwise (if DET is disabled) return E\_NOT\_OK.c

flag has been accepted.

wakeup flag has not been accepted.

E\_NOT\_OK: Will be returned, if the request for checking the

PN\_DISABLED and return E\_OKc

<span id="page-47-0"></span>**8.3.14 CanTrcv\_CheckWakeFlag**

*Service Name* CanTrcv\_CheckWakeFlag

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTrcv.h

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-47-2"></span><span id="page-47-1"></span>)

*Syntax* Std\_ReturnType CanTrcv\_CheckWakeFlag ( uint8 Transceiver

*Parameters (in)* Transceiver CAN transceiver ID.

<span id="page-48-0"></span>**8.3.15 CanTrcv\_DeInit**

*Service Name* CanTrcv\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTrcv.h

<span id="page-48-3"></span>**[SWS\_CanTrcv\_91002]**

<span id="page-48-4"></span>**[SWS\_CanTrcv\_91003]**

<span id="page-48-2"></span>**[SWS\_CanTrcv\_91004]**

NOT\_ACTIVE.c

*Syntax* void CanTrcv\_DeInit (

<span id="page-48-5"></span>void )

*Description* De-initializes the CanTrcv module.

*Upstream requirements:* [SRS\\_Can\\_01108](#page-16-9)

*Upstream requirements:* [SRS\\_Can\\_01108](#page-16-9)

with a new configuration sequence

code to the Default Error Tracer.

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-14-10)

based on their de-initialization sequences.c

d

c

<span id="page-48-1"></span>**[SWS\_CanTrcv\_91001] Definition of API function CanTrcv\_DeInit**

dThe function [CanTrcv\\_DeInit](#page-48-5) shall de-initialize all the connected CAN transceivers

dThe function [CanTrcv\\_DeInit](#page-48-5) shall set the CAN transceiver hardware to the state

In the state NOT\_ACTIVE, the CAN transceiver hardware allows to be re-configured

dIf there is no/incorrect communication towards the transceiver, the function [CanTrcv\\_DeInit](#page-48-5) shall report the runtime error [CANTRCV\\_E\\_NO\\_TRCV\\_CONTROL](#page-23-4)

For Eg., there are different transceiver types and different access ways (port connection, SPI). This runtime error should be signaled if you detect any miscommunication

49 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

*Upstream requirements:* [SRS\\_Can\\_01108,](#page-16-9) [SRS\\_BSW\\_00336](#page-14-13)

with your hardware. Depending on connection type and depending on your transceiver

dIf development error detection for the CanTrcv module is enabled: The function [CanTrcv\\_DeInit](#page-48-5) shall raise the error [CANTRCV\\_E\\_TRCV\\_NOT\\_-](#page-23-6) [STANDBY](#page-23-6) if the transceiver is not in mode CANTRCV\_TRCVMODE\_STANDBY

This chaper lists all functions provided by the CanTrcv module and called directly by

<span id="page-49-2"></span>**[SWS\_CanTrcv\_00013] Definition of scheduled function CanTrcv\_MainFunction** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-14-8) [SRS\\_BSW\\_00369,](#page-14-10) [SRS\\_BSW\\_00373,](#page-15-17) [SRS\\_BSW\\_-](#page-15-12)

The CAN bus transceiver driver may have cyclic jobs like polling for wake up events (if

dThe [CanTrcv\\_MainFunction](#page-49-5) shall scan all busses in STANDBY and SLEEP for

50 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[00406,](#page-15-12) [SRS\\_BSW\\_00424,](#page-15-18) [SRS\\_BSW\\_00428,](#page-16-14) [SRS\\_BSW\\_00171,](#page-14-14) [SRS\\_BSW\\_00172,](#page-14-1) [SRS\\_Can\\_01097,](#page-16-7) [SRS\\_Can\\_01109,](#page-16-8) [SRS\\_Can\\_-](#page-17-0)

hardware you may not run in situations where you have to signal this error.c

<span id="page-49-4"></span>**[SWS\_CanTrcv\_91005]**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-14-10)

or CANTRCV\_TRCVMODE\_SLEEP.c

<span id="page-49-0"></span>**8.4 Scheduled functions**

<span id="page-49-1"></span>**8.4.1 CanTrcv\_MainFunction**

d

c

configured).

wake up events.

the Basic Software Module Scheduler.

*Service Name* CanTrcv\_MainFunction

*Available via* SchM\_CanTrcv.h

*Upstream requirements:* [SRS\\_BSW\\_00343](#page-14-15)

*Service ID [hex]* 0x06

<span id="page-49-3"></span>**[SWS\_CanTrcv\_00112]**

<span id="page-49-5"></span>[01110](#page-17-0)

*Description* Service to scan all busses for wake up events and perform these event.

*Syntax* void CanTrcv\_MainFunction ( void )

This function shall set a wake-up event flag to perform these events.c

See configuration parameter [CanTrcvWakeUpSupport](#page-65-0).

*Syntax* void CanTrcv\_MainFunctionDiagnostics (

<span id="page-50-0"></span>**8.4.2 CanTrcv\_MainFunctionDiagnostics**

*Service Name* CanTrcv\_MainFunctionDiagnostics

<span id="page-50-3"></span>void )

[tics](#page-50-3) shall exist only if CanTrcvBusErrFlag = TRUE.c

[00331](#page-14-17)

EventStatus as DEM\_EVENT\_STATUS\_FAILED.c

[00331](#page-14-17)

Software Scheduler.

**Diagnostics** d

c

*Service ID [hex]* 0x08

errors accordingly.c

<span id="page-50-1"></span>**[SWS\_CanTrcv\_00206]**

<span id="page-50-2"></span>**[SWS\_CanTrcv\_00227]**

*Available via* SchM\_CanTrcv.h

According to [\[SRS\\_BSW\\_00424\]](#page-15-18), main processing functions shall be allocated by basic tasks. No special call order to be kept. This function is directly called by Basic

<span id="page-50-6"></span>**[SWS\_CanTrcv\_00218] Definition of scheduled function CanTrcv\_MainFunction**

*Description* Reads the transceiver diagnostic status periodically and sets product/development accordingly.

<span id="page-50-4"></span>**[SWS\_CanTrcv\_00204]** dThe cyclic function [CanTrcv\\_MainFunctionDiagnos](#page-50-3)[tics](#page-50-3) shall read the transceiver status periodically and report production/development

<span id="page-50-5"></span>**[SWS\_CanTrcv\_00205]** dThe cyclic function [CanTrcv\\_MainFunctionDiagnos-](#page-50-3)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-16) [SRS\\_BSW\\_00385,](#page-15-8) [SRS\\_BSW\\_00327,](#page-14-4) [SRS\\_BSW\\_-](#page-14-17)

dIf configured and supported by hardware: if the BUSERR flag reported from BSW is set, function [CanTrcv\\_MainFunctionDiagnostics](#page-50-3) shall call the API Dem\_SetEventStatus with parameters EventId as CANTRCV\_E\_BUS\_ERROR and

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-14-16) [SRS\\_BSW\\_00385,](#page-15-8) [SRS\\_BSW\\_00327,](#page-14-4) [SRS\\_BSW\\_-](#page-14-17)

dIf configured and supported by hardware: if the BUSERR flag reported from BSW is reset, function [CanTrcv\\_MainFunctionDiagnostics](#page-50-3) shall call the API

51 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

referring to the corresponding CAN transceiver with

been configured then this callout shall be called.

the abstract CanIf TransceiverId.

Dem\_SetEventStatus with parameters EventId as CANTRCV\_E\_BUS\_ERROR and

Since the CanTrcv is a driver module, it doesn't provide any callback functions for lower

This chapter lists all functions the module CanTrcv requires from other modules.

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-51-4"></span>**[SWS\_CanTrcv\_00085] Definition of mandatory interfaces required by module**

CanIf\_TrcvModeIndication CanIf.h This service indicates a transceiver state transition

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

52 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

*API Function Header File Description*

EventStatus as DEM\_EVENT\_STATUS\_PASSED.c

<span id="page-51-0"></span>**8.5 Callback notifications**

<span id="page-51-1"></span>**8.6 Expected interfaces**

<span id="page-51-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-51-3"></span>**8.6.2 Optional interfaces**

of the module.

layer modules.

the module.

**CanTrcv** d

c

transceiver's wake-up flag has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with the asynchronous transceiver communication.

cleared the WufFlag referring to the corresponding CAN transceiver with the abstract CanIf Transceiver

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

in PN communication mode referring to the corresponding CAN transceiver with the abstract

<span id="page-52-0"></span>**[SWS\_CanTrcv\_00086] Definition of optional interfaces requested by module Can**

CanIf\_CheckTrcvWakeFlagIndication CanIf.h This service indicates that the check of the

CanIf\_ClearTrcvWufFlagIndication CanIf.h This service indicates that the transceiver has

CanIf\_ConfirmPnAvailability CanIf.h This service indicates that the transceiver is running

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportError Det.h Service to report development errors.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

Dio\_WritePort Dio.h Service to set a value of the port.

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

the asynchronous transceiver communication.

instances of the container [CanTrcvSpiSequence](#page-80-1).

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel. Dio\_ReadChannelGroup Dio.h This Service reads a subset of the adjoining bits of a

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Dio\_WriteChannelGroup Dio.h Service to set a subset of the adjoining bits of a port

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

Check of the transceiver's wake-up flag has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with

1. The interfaces of the SPI module are used by the CanTrcv module if there are

53 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

Id.

port.

channel.

module status.

parameter.

CanIf TransceiverId.

to a specified level.

*API Function Header File Description*

**Trcv** d

c

2. The interfaces of the DIO module are used by the CanTrcv module if there are

Note: If the Can transceiver is controlled via Dio/Spi, the Dio/Spi interfaces are required to fulfill the core functionality of the module. Which interfaces are needed exactly shall

54 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

instances of the container [CanTrcvDioAccess](#page-78-2).

There are no configurable interfaces for CAN transceiver driver.

not be detailed further in this specification

<span id="page-53-0"></span>**8.6.3 Configurable interfaces**

<span id="page-54-0"></span>**9 Sequence diagrams**

<span id="page-54-1"></span>**9.1 Wake up with valid validation**

transitions.

The focus of the following diagrams is on the interaction between the CAN transceiver driver and the BSW modules CanIf, ComM, EcuM and Dio. Depending on the CAN transceiver hardware, one or more calls to Dio\_WriteChannels may be necessary.

Depending on the transceiver hardware, there may be a need of wait states for some

55 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

For all wakeup related sequence diagrams please refer to chapter 9 of [\[6\]](#page-11-8).

«module» Dio

<span id="page-55-0"></span>**9.2 Interaction with DIO module**

ComM\_EcuM\_WakeUpIndication()

«module» ComM

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

CanSM\_RequestComMode()

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_SLEEP)

CanSM\_RequestComMode()

CanIf\_SetTrcvMode()

CanSM\_RequestComMode(COMM\_NO\_COMMUNICATION)

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_STANDBY)

CanIf\_SetTrcvMode()

**Figure 9.1: CanTrcv Dio Interaction**

56 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanIf\_SetTrcvMode()

CanIf\_SetTrcvMode(CANIF\_TRCV\_MODE\_NORMAL)

«module» CanSM

CanSM\_RequestComMode(COMM\_FULL\_COMMUNICATION)

«module» CanIf

«module» CanTrcv

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_NORMAL)

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_STANDBY)

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

CanTrcv\_SetOpMode()

«module» EcuM

EcuM\_AL\_SwitchOff()

EcuM\_AL\_SwitchOff()

Integration Code

AUTOSAR CP R24-11

«Peripheral» ETH Hardware (PHY)

-

set/reset HW ports()

alt

set/reset HW ports()

[Start CAN Network]

alt

-

set/reset HW ports()

set/reset HW ports()

- -

set/reset HW ports()

set/reset HW ports()

 
  -


" -

% & "

-

Dio\_WriteChannel()

CanTrcv\_SetOpMode()

CanTrcv\_SetOpMode(CANIF\_TRCV\_MODE\_SLEEP)

CanTrcv\_SetOpMode()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType, Dio\_LevelType)

- -

 -

-

" -

 -

-

[Stop & Sleep CAN Network]

 -

 

 - 

 -

 !

 
" -

''(

 " -#\$

#\$

% & "

«module» Can

Ctrl == STARTED

«module» CanTrcv

Trcv == NORMAL

CanTrcv\_ClearTrcvWufFlag(Transceiver)

- 

Spi\_SyncTransmit(Sequence)

CanIf\_ClearTrcvWufFlagIndication(TransceiverId)

Can\_SetControllerMode(Controller, CAN\_T\_STOP)

CanSM\_TransceiverModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

CanIf\_SetTrcvMode(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

CanIf\_SetControllerMode(ControllerId, CAN\_CS\_STOPPED)

CanSM\_ClearTrcvWufFlagIndication(Transceiver)

CanTrcv\_SetOpMode(Transceiver, CANIF\_TRCV\_MODE\_STANDBY): Std\_ReturnType

Spi\_SyncTransmit(Sequence)

CanIf\_TrcvModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

«module» CanIf

CanSM\_MainFunction()

CanIf\_ClearTrcvWufFlag(TransceiverId)

<span id="page-56-0"></span>**9.3 De-Initialization (SPI Synchronous)**

«module» CanSM

CanSM mode == SilentCom

«module» EcuM

CanSM\_RequestComMode(NetworkA, NoCom)

«module» ComM

ComM state == NoCom

&' \$ 

 " # \$ 

# ! %

 ! \*

-

 % 
" &' ( )!

 

   

! #\*) !

 

 

 ! 

 % 

 

 

 

 

!"""

  
 "

**Figure 9.2: CanTrcv Deinit SPI synchronous I**

57 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

" # , 

 \$

 <sup>+</sup>

! %

In CanSM buffered CtrlMode = CAN\_CS\_STOPPED

alt CanSM\_ClearTrcvWufFlagIndication() was called

AUTOSAR CP R24-11

«module» Can

«module» CanTrcv

:CAN\_OK / CAN\_NOT\_OK Can\_SetControllerMode(Controller, CAN\_T\_SLEEP)

 

 #\$%

 #\$% -

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

 

 

Read Wake Flag via Spi\_SyncTransmit()

 &' "  !  

(

 #\$%

 1  ( 

Clear Wake Flag via Spi\_SyncTransmit()

 

 ) \*+,

 !  - ./ 0&

«module» CanIf

alt CanSM\_TransceiverModeIndication was called with TransceiverMode == STANDBY

- - 

CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP)

--

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

**Figure 9.3: CanTrcv Deinit SPI synchronous II**

58 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanIf\_CheckTrcvWakeFlag(TransceiverId)

 

!" 

 

CanTrcv\_CheckWakeFlag(Transceiver)

«module» EcuM

 " ) 

 -

«module» CanSM

 2 ) 2" -

 2
3 22 
3-

:E\_OK / E\_NOT\_OK

 "(

 - 4 -

In CanSM buffered CtrlMode = CANIF\_CS\_SLEEP if E\_OK has been returned

[optional]:EcuM\_SetWakeupEvent(WuSourcePin)

EcuM\_SetWakeupEvent(WuSourceBus)

«module» ComM

"(

 " ) 3

 ! 

alt Wakeup Source [bus (priority\_high)]

[pin (prio\_medium)]

[no wakeup (prio\_low)]

[E\_OK]

[E\_NOT\_OK]

[E\_NOT\_OK]

[E\_OK]

alt return value of SetCtrlMode (SLEEP)

ComM\_CanSM\_ModeIndication(NetworkA, NoCom)

ComM\_BusSM\_ModeIndication(NetworkA, NoCom)

alt return value of SetCtrlMode (SLEEP)

AUTOSAR CP R24-11

«module» Can

Spi\_AsyncTransmit(Sequence)

Trcv == NORMAL Ctrl == STARTED

CanTrcv\_ClearTrcvWufFlag(Transceiver)

CanIf\_ClearTrcvWufFlagIndication(TransceiverId)

CanIf\_SetTrcvMode(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

CanSM\_TransceiverModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

Can\_SetControllerMode(Controller, CAN\_T\_STOP)

" -

" -

CanIf\_TrcvModeIndication(TransceiverId, CANIF\_TRCV\_MODE\_STANDBY)

Spi\_AsyncTransmit(Sequence)

CanTrcv\_SetOpMode(Transceiver, CANIF\_TRCV\_MODE\_STANDBY): Std\_ReturnType

«module» CanTrcv

«module» CanIf

CanSM\_MainFunction()

CanSM\_MainFunction()

CanIf\_ClearTrcvWufFlag(TransceiverId)

CanSM\_ClearTrcvWufFlagIndication(Transceiver)

CanIf\_SetControllerMode(ControllerId, CAN\_CS\_STOPPED)

<span id="page-58-0"></span>**9.4 De-Initialization (SPI Asynchronous)**

«module» CanSM

CanSM mode == SilentCom

alt CanSM\_ClearTrcvWufFlagIndication() was called

In CanSM buffered CtrlMode = CAN\_CS\_STOPPED

In CanSM buffered Trcv Mode = CANIF\_TRCV\_MODE\_STANDBY

& "
"

&(

**Figure 9.4: CanTrcv Deinit SPI asynchronous I**

59 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

«module» EcuM

 

 

CanSM\_RequestComMode(NetworkA, NoCom)

& "'

 \*

«module» ComM

ComM state == NoCom

 

!
" 

+),- (

) " .' \$ 

" . & . 

%

 \* .
(((

\$ " ( ) " / " "

 !
# \$

 % 
" \$" " 
"" 

- 

% "( ) "  AUTOSAR CP R24-11

«module» Can

Read Wake Flag via Spi\_AsyncTransmit()

 

&' "  !  

!  - ./ 0&  1  ( 

(

Clear Wake Flag via Spi\_AsyncTransmit()

 #\$%  

 

 ) 
 \*+,

 

«module» CanTrcv

CanTrcv\_CheckWakeFlag(Transceiver)

Can\_SetControllerMode(Controller, CAN\_T\_SLEEP)

 #\$%

 #\$% -

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

CanIf\_CheckTrcvWakeFlagIndication(TransceiverId)

 --

:CAN\_OK / CAN\_NOT\_OK

 

!" 

«module» CanIf

alt CanSM\_TransceiverModeIndication was called with TransceiverMode == STANDBY

CanIf\_SetControllerMode(ControllerId, CANIF\_CS\_SLEEP)

- - 

 

CanIf\_CheckTrcvWakeFlag(TransceiverId)

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

**Figure 9.5: CanTrcv Deinit SPI asynchronous II**

60 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanSM\_CheckTransceiverWakeFlagIndication(Transceiver)

«module» EcuM

 " ) 

 -

 ! 

«module» CanSM

 2 ) 2" -

 2
3 22 3 -

:E\_OK / E\_NOT\_OK

 "(

 - 4 -

In CanSM buffered CtrlMode = CANIF\_CS\_SLEEP if E\_OK has been returned

[optional]:EcuM\_SetWakeupEvent(WuSourcePin)

EcuM\_SetWakeupEvent(WuSourceBus)

«module» ComM

"(

 " ) 3

alt Wakeup Source [bus (priority\_high)]

[pin (prio\_medium)]

[no wakeup (prio\_low)]

[E\_OK]

[E\_NOT\_OK]

[E\_OK]

[E\_NOT\_OK]

alt return value of SetCtrlMode (SLEEP)

alt return value of SetCtrlMode (SLEEP)

ComM\_BusSM\_ModeIndication(NetworkA, NoCom)

ComM\_CanSM\_ModeIndication(NetworkA, NoCom)

AUTOSAR CP R24-11

<span id="page-60-0"></span>**10 Configuration specification**

<span id="page-60-1"></span>**10.1 How to read this chapter**

**Module Name** CanTrcv

**Post-Build Variant Support** true

CanTrcv.

<span id="page-60-3"></span>**10.2.1 CanTrcv**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-60-1) describes fundamentals.

Chapter [10.2](#page-60-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-11-5).

<span id="page-60-5"></span>**[SWS\_CanTrcv\_00231]** dThe Can Transceiver Driver module shall reject configura-

The following chapters summarize all configuration parameters. The detailed meanings

tions with partition mappings which are not supported by the implementation.c

<span id="page-60-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_CanTrcv\_00192] Definition of EcucModuleDef CanTrcv** d

**Description** Configuration of the CanTrcv (CAN Transceiver driver) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanTrcvConfigSet](#page-67-1) 1 This container contains the configuration parameters and sub

61 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[CanTrcvGeneral](#page-61-1) 1 Container gives CAN transceiver driver basic information.

<span id="page-60-4"></span>containers of the AUTOSAR CanTrcv module.

of the parameters are described in preceding chapters.

**Container Name Multiplicity Scope / Dependency**

Chapter [10.3](#page-90-0) specifies published information of the module CanTrcv.

CanTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanTrcvPartialNetwork: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

CanTrcv: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

CanTrcvConfigSet: EcucParamConfContainerDef

+container

<span id="page-61-0"></span>**10.2.2 CanTrcvGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** CanTrcvGeneral **Parent Container** [CanTrcv](#page-60-4)

**eral** d

CanTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

CanTrcvSPICommTimeout: EcucIntegerParamDef

**Figure 10.1: Overview of Can Tranceiver Configuration Containers**

**[ECUC\_CanTrcv\_00090] Definition of EcucParamConfContainerDef CanTrcvGen-**

min = 0 max = 100 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1 CanTrcvSPICommRetries: EcucIntegerParamDef

<span id="page-61-1"></span>min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Description** Container gives CAN transceiver driver basic information.

**Parameter Name Multiplicity ECUC ID**

[CanTrcvDevErrorDetect](#page-62-0) 1 [\[ECUC\\_CanTrcv\\_00152\]](#page-62-1) [CanTrcvIndex](#page-62-2) 1 [\[ECUC\\_CanTrcv\\_00184\]](#page-62-3) [CanTrcvMainFunctionDiagnosticsPeriod](#page-63-0) 0..1 [\[ECUC\\_CanTrcv\\_00187\]](#page-63-1) [CanTrcvMainFunctionPeriod](#page-63-2) 0..1 [\[ECUC\\_CanTrcv\\_00186\]](#page-63-3) [CanTrcvTimerType](#page-64-0) 0..1 [\[ECUC\\_CanTrcv\\_00190\]](#page-64-1) [CanTrcvVersionInfoApi](#page-64-2) 1 [\[ECUC\\_CanTrcv\\_00153\]](#page-64-3) [CanTrcvWaitTime](#page-64-4) 0..1 [\[ECUC\\_CanTrcv\\_00191\]](#page-64-5) [CanTrcvWakeUpSupport](#page-65-0) 1 [\[ECUC\\_CanTrcv\\_00154\]](#page-65-1) [CanTrcvEcucPartitionRef](#page-65-2) 0..\* [\[ECUC\\_CanTrcv\\_00193\]](#page-65-3)

62 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

+parameter

+subContainer

CanTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-62-1"></span>**[ECUC\_CanTrcv\_00152] Definition of EcucBooleanParamDef CanTrcvDevError**

<span id="page-62-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_CanTrcv\_00184] Definition of EcucIntegerParamDef CanTrcvIndex** d

**Link time** –

**Post-build time** –

63 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-62-2"></span>have the Id 0.

withAuto = true

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**No Included Containers**

**Parameter Name** CanTrcvDevErrorDetect **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvIndex **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**Detect** d

<span id="page-63-1"></span>**[ECUC\_CanTrcv\_00187] Definition of EcucFloatParamDef CanTrcvMainFunction**

<span id="page-63-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter describes the period for cyclic call to CanTrcv\_MainFunction Diagnostics. Unit is seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-63-3"></span>**[ECUC\_CanTrcv\_00186] Definition of EcucFloatParamDef CanTrcvMainFunction**

**Description** This parameter describes the period for cyclic call to CanTrcv\_MainFunction. Unit is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

64 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CanTrcvMainFunctionDiagnosticsPeriod

**Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Period** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvMainFunctionPeriod

<span id="page-63-2"></span>seconds.

**Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**DiagnosticsPeriod** d

<span id="page-64-1"></span>**[ECUC\_CanTrcv\_00190] Definition of EcucEnumerationParamDef CanTrcvTimer**

<span id="page-64-0"></span>Timer\_1us16bit 16 bit 1us timer

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-64-3"></span>**[ECUC\_CanTrcv\_00153] Definition of EcucBooleanParamDef CanTrcvVersionInfo**

**Description** Switches version information API on and off. If switched off, function need not be

**Link time** –

**Post-build time** –

<span id="page-64-5"></span>**[ECUC\_CanTrcv\_00191] Definition of EcucFloatParamDef CanTrcvWaitTime** d

<span id="page-64-4"></span>5

65 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

<span id="page-64-2"></span>present in compiled code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** d

c

c

**Api** d

**Parameter Name** CanTrcvTimerType **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvVersionInfoApi **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvWaitTime **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Description** Wait time for transceiver state changes in seconds.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Type of the Time Service Predefined Timer.

**Range** None None

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-65-1"></span>**[ECUC\_CanTrcv\_00154] Definition of EcucEnumerationParamDef CanTrcvWake**

**Description** Informs whether wake up is supported by polling or not supported. In case no wake up

**Pre-compile time** X All Variants

be invoked by the scheduler.

CANTRCV\_WAKEUP\_BY\_

CANTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

dependency: CanTrcvWakeupByBusUsed

<span id="page-65-3"></span>**[ECUC\_CanTrcv\_00193] Definition of EcucReferenceDef CanTrcvEcucPartition**

**Description** Maps the CAN transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition.

<span id="page-65-2"></span>5

66 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

POLLING **Range** Wake up by polling

SUPPORTED

<span id="page-65-0"></span>is supported by the hardware, setting has to be NOT\_SUPPORTED. Only in the case of wake up supported by polling, function CanTrcv\_MainFunction has to be present and to

Wake up is not supported

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** [0 .. 2.55E-4]

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvWakeUpSupport

**Type** EcucEnumerationParamDef

**Parent Container** [CanTrcvGeneral](#page-61-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..\*

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvEcucPartitionRef **Parent Container** [CanTrcvGeneral](#page-61-1)

**Type** Reference to EcucPartition

**Value Configuration Class**

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**UpSupport** d

CANTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

CANTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

CanTrcvIndex: EcucIntegerParamDef min = 0 max = 255

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

> CanTrcvWaitTime: EcucFloatParamDef min = 0 max = 0.000255 lowerMultiplicity = 0 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+parameter

+literal

+literal

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CanTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanTrcvWakeUpSupport: EcucEnumerationParamDef

CanTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucFloatParamDef

CanTrcvTimerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTrcvMainFunctionDiagnosticsPeriod: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2: Overview of CanTrcvGeneral Container**

67 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

CanTrcvMainFunctionPeriod: withAuto = true

+literal

+literal

+parameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

CanTrcvGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-67-4"></span>**[ECUC\_CanTrcv\_00173] Definition of EcucParamConfContainerDef CanTrcvCon-**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-67-1"></span>AUTOSAR CanTrcv module.

[CanTrcvSPICommRetries](#page-67-2) 0..1 [\[ECUC\\_CanTrcv\\_00175\]](#page-67-3) [CanTrcvSPICommTimeout](#page-68-1) 0..1 [\[ECUC\\_CanTrcv\\_00174\]](#page-68-2)

[CanTrcvChannel](#page-68-3) 1..\* Container gives CAN transceiver driver information about a

<span id="page-67-3"></span>**[ECUC\_CanTrcv\_00175] Definition of EcucIntegerParamDef CanTrcvSPIComm**

**Description** Indicates the maximum number of communication retries in case of a failed SPI

expected to succeed at first try).

CanTrcvSpiSequence.

single CAN transceiver (channel).

<span id="page-67-2"></span>communication (applies both to timed out communication and to errors/NACK in the response data). If configured value is '0', no retry is allowed (communication is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

68 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

dependency: This parameter exists only if atleast one SPI Sequence is referenced in

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanTrcvSPICommRetries **Parent Container** [CanTrcvConfigSet](#page-67-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-67-0"></span>**10.2.3 CanTrcvConfigSet**

**Container Name** CanTrcvConfigSet

**Parent Container** [CanTrcv](#page-60-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Retries** d

**figSet** d

<span id="page-68-2"></span>**[ECUC\_CanTrcv\_00174] Definition of EcucIntegerParamDef CanTrcvSPIComm**

**Description** Indicates the maximum time allowed to the CanTrcv for replying (either positively or

executed at the best of the SPI HW capacity.

**[ECUC\_CanTrcv\_00143] Definition of EcucParamConfContainerDef CanTrcv**

**Description** Container gives CAN transceiver driver information about a single CAN transceiver

**Link time** –

**Post-build time** –

[CanTrcvChannelId](#page-69-0) 1 [\[ECUC\\_CanTrcv\\_00155\]](#page-69-1) [CanTrcvChannelUsed](#page-70-1) 1 [\[ECUC\\_CanTrcv\\_00096\]](#page-70-2) [CanTrcvControlsPowerSupply](#page-70-3) 1 [\[ECUC\\_CanTrcv\\_00097\]](#page-70-4) [CanTrcvHwPnSupport](#page-70-0) 1 [\[ECUC\\_CanTrcv\\_00160\]](#page-70-5) [CanTrcvInitState](#page-71-0) 1 [\[ECUC\\_CanTrcv\\_00146\]](#page-71-1)

5

69 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Pre-compile time** X All Variants

CanTrcvSpiSequence.

<span id="page-68-3"></span>(channel).

**Parameter Name Multiplicity ECUC ID**

<span id="page-68-1"></span>negatively) to a SPI command. Timeout is configured in milliseconds. Timeout value of '0' means that no specific timeout is to be used by CanTrcv and the communication is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter exists only if atleast one SPI Sequence is referenced in

**Timeout** d

**Parameter Name** CanTrcvSPICommTimeout **Parent Container** [CanTrcvConfigSet](#page-67-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

<span id="page-68-0"></span>**10.2.4 CanTrcvChannel**

c

**Channel** d

**Range** 0 .. 100 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** CanTrcvChannel **Parent Container** [CanTrcvConfigSet](#page-67-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

4

[CanTrcvAccess](#page-77-1) 1 Container gives CanTrcv Driver information about access to a

[CanTrcvDemEventParameterRefs](#page-82-1) 0..1 Container for the references to DemEventParameter elements

[CanTrcvPartialNetwork](#page-83-1) 0..1 Container gives CAN transceiver driver information about the

CanXLTrcvChannel 0..1 This container is specified in the SWS CAN XL Transceiver

<span id="page-69-1"></span>**[ECUC\_CanTrcv\_00155] Definition of EcucIntegerParamDef CanTrcvChannelId** d

**Pre-compile time** X All Variants

single CAN transceiver.

<span id="page-69-0"></span>extended CanXLTrcv API.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

Driver and represents a CAN XL transceiver channel. If this container is present, the CAN transceiver will provide the

can be extended by vendor-specific error references.

configuration of Partial Networking functionality.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanTrcvChannelId **Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Unique identifier of the CAN Transceiver Channel.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

70 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[CanTrcvMaxBaudrate](#page-71-2) 1 [\[ECUC\\_CanTrcv\\_00147\]](#page-71-3) [CanTrcvWakeupByBusUsed](#page-72-0) 0..1 [\[ECUC\\_CanTrcv\\_00148\]](#page-72-1) [CanTrcvChannelEcucPartitionRef](#page-72-2) 0..1 [\[ECUC\\_CanTrcv\\_00194\]](#page-72-3) [CanTrcvIcuChannelRef](#page-73-0) 0..1 [\[ECUC\\_CanTrcv\\_00185\]](#page-73-2) [CanTrcvPorWakeupSourceRef](#page-73-1) 0..1 [\[ECUC\\_CanTrcv\\_00181\]](#page-73-3) [CanTrcvSyserrWakeupSourceRef](#page-74-1) 0..1 [\[ECUC\\_CanTrcv\\_00182\]](#page-74-2) [CanTrcvWakeupSourceRef](#page-74-0) 0..1 [\[ECUC\\_CanTrcv\\_00177\]](#page-74-3)

**Included Parameters**

**Included Containers**

c

c

<span id="page-70-2"></span>**[ECUC\_CanTrcv\_00096] Definition of EcucBooleanParamDef CanTrcvChannel**

<span id="page-70-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-70-4"></span>**[ECUC\_CanTrcv\_00097] Definition of EcucBooleanParamDef CanTrcvControls**

**Description** Is ECU power supply controlled by this transceiver? TRUE = Controlled by transceiver. FALSE = Not controlled by transceiver.

**Link time** –

**Post-build time** –

**Description** Indicates whether the HW supports the selective wake-up function

<span id="page-70-5"></span>**[ECUC\_CanTrcv\_00160] Definition of EcucBooleanParamDef CanTrcvHwPnSup-**

wakeup functionality is not available in transceiver

5

71 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-70-0"></span>TRUE = Selective wakeup feature is supported by the transceiver FALSE = Selective

<span id="page-70-3"></span>**Pre-compile time** X All Variants

**Used** d

c

c

**port** d

**Parameter Name** CanTrcvChannelUsed **Parent Container** [CanTrcvChannel](#page-68-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanTrcvControlsPowerSupply

**Parent Container** [CanTrcvChannel](#page-68-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanTrcvHwPnSupport **Parent Container** [CanTrcvChannel](#page-68-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**PowerSupply** d

**Description** Shall the related CAN transceiver channel be used?

Standby operation mode

<span id="page-71-2"></span>transceiver hardware type. Only used for validation purposes. This value can be used

4

<span id="page-71-1"></span>**[ECUC\_CanTrcv\_00146] Definition of EcucEnumerationParamDef CanTrcvInit**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-71-3"></span>**[ECUC\_CanTrcv\_00147] Definition of EcucIntegerParamDef CanTrcvMaxBau-**

**Pre-compile time** X All Variants

**Description** Indicates the data transfer rate in kbps. Maximum data transfer rate in kbps for

**Link time** –

**Post-build time** –

72 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

by configuration tools.

**Link time** –

**Post-build time** –

<span id="page-71-0"></span>dependency: CanTrcvWakeUpSupport

**Value Configuration Class**

c

c

c

**drate** d

**State** d

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvInitState **Parent Container** [CanTrcvChannel](#page-68-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvMaxBaudrate **Parent Container** [CanTrcvChannel](#page-68-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 20000

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** State of CAN transceiver after call to CanTrcv\_Init.

STANDBY

**Range** CANTRCV\_OP\_MODE\_SLEEP Sleep operation mode CANTRCV\_OP\_MODE\_

**Pre-compile time** X All Variants

<span id="page-72-1"></span>**[ECUC\_CanTrcv\_00148] Definition of EcucBooleanParamDef CanTrcvWakeupBy**

**Description** Is wake up by bus supported? If CAN transceiver hardware does not support wake up

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: CanTrcvWakeUpSupport

<span id="page-72-3"></span>**[ECUC\_CanTrcv\_00194] Definition of EcucReferenceDef CanTrcvChannelEcuc**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maps the CAN transceiver channel to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

73 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

driver is mapped to.

<span id="page-72-0"></span>by bus value is always FALSE. If CAN transceiver hardware supports wake up by bus value is TRUE or FALSE depending whether it is used or not. TRUE = Is used. FALSE

<span id="page-72-2"></span>partition referenced is a subset of the ECUC partitions where the CAN transceiver

**BusUsed** d

**Parameter Name** CanTrcvWakeupByBusUsed

**Type** EcucBooleanParamDef

= Is not used.

**Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**PartitionRef** d

c

c

<span id="page-73-2"></span>**[ECUC\_CanTrcv\_00185] Definition of EcucReferenceDef CanTrcvIcuChannelRef**

<span id="page-73-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the IcuChannel to enable/disable the interrupts for wakeups.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-73-3"></span>**[ECUC\_CanTrcv\_00181] Definition of EcucReferenceDef CanTrcvPorWakeup**

**Description** Symbolic name reference to specify the wakeup sources that should be used in the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

74 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[\[SWS\\_CanTrcv\\_00184\]](#page-32-1).

**Type** Symbolic name reference to EcuMWakeupSource

<span id="page-73-1"></span>calls to EcuM\_SetWakeupEvent as specified in [\[SWS\\_CanTrcv\\_00183\]](#page-32-0) and

This reference is mandatory if the HW supports POR or SYSERR flags

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

d

c

c

**Parameter Name** CanTrcvIcuChannelRef **Parent Container** [CanTrcvChannel](#page-68-3)

**Type** Symbolic name reference to IcuChannel

**Parameter Name** CanTrcvPorWakeupSourceRef

**Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**SourceRef** d

<span id="page-74-2"></span>**[ECUC\_CanTrcv\_00182] Definition of EcucReferenceDef CanTrcvSyserrWakeup**

**Description** Symbolic name reference to specify the wakeup sources that should be used in the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-74-3"></span>**[ECUC\_CanTrcv\_00177] Definition of EcucReferenceDef CanTrcvWakeupSource**

<span id="page-74-0"></span>This reference is only needed if CanTrcvWakeupByBusUsed is true.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: CanTrcvWakeupByBusUsed

<span id="page-74-4"></span>**[SWS\_CanTrcv\_00233]** dThe ECUC partitions referenced by [CanTrcvEcucParti](#page-65-2)[tionRef](#page-65-2). shall be a subset of the ECUC partitions referenced by [CanTrcvEcucPar-](#page-65-2)

75 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

[\[SWS\\_CanTrcv\\_00184\]](#page-32-1)

**Type** Symbolic name reference to EcuMWakeupSource

<span id="page-74-1"></span>calls to EcuM\_SetWakeupEvent as specified in [\[SWS\\_CanTrcv\\_00183\]](#page-32-0) and

This reference is mandatory if the HW supports POR or SYSERR flags

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CanTrcvSyserrWakeupSourceRef

**Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanTrcvWakeupSourceRef

**Description** Reference to a wakeup source in the EcuM configuration.

**Type** Symbolic name reference to EcuMWakeupSource

**Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

[titionRef](#page-65-2).c

**Ref** d

**SourceRef** d

<span id="page-75-1"></span>**[SWS\_CanTrcv\_CONSTR\_00235]** dIf [CanTrcvEcucPartitionRef](#page-65-2) references one or more ECUC partitions, [CanTrcvEcucPartitionRef](#page-65-2) shall have a multiplicity of

<span id="page-75-0"></span>**[SWS\_CanTrcv\_00234]** d[CanTrcvChannel](#page-68-3) and CanController of one communica-

76 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

one and reference one of these ECUC partitions as well.c

tion channel shall all reference the same ECUC partition.c

CanTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanTrcvWakeupByBusUsed: EcucBooleanParamDef

CanTrcvMaxBaudrate: EcucIntegerParamDef

CanTrcvPartialNetwork: EcucParamConfContainerDef

CanTrcvInitState: EcucEnumerationParamDef

CanTrcvChannelId: EcucIntegerParamDef

max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+subContainer

+reference

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CanTrcvWakeupSourceRef: EcucReferenceDef

CanTrcvPorWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CanTrcvSyserrWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CanTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CanTrcvDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.3: Overview of CanTrcvChannel Container**

77 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

min = 0 max = 20000

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+subContainer

+destination

+reference

CANTRCV\_OP\_MODE\_STANDBY: EcucEnumerationLiteralDef

CanTrcvControlsPowerSupply: EcucBooleanParamDef

CanTrcvAccess: EcucChoiceContainerDef

EcuMWakeupSource: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 32

+destination

+destination

+destination

+reference

+destination

+subContainer

+subContainer

+parameter

+parameter

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CANTRCV\_E\_BUS\_ERROR: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

defaultValue = false

upperMultiplicity = 1 lowerMultiplicity = 1

CanXLTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CANTRCV\_OP\_MODE\_SLEEP: EcucEnumerationLiteralDef

CanTrcvChannelUsed: EcucBooleanParamDef

defaultValue = true

+literal

+literal

<span id="page-77-1"></span>accessing ports and port pins. In addition relation between CAN transceiver hardware pin names and Dio port access information is given. If a CAN transceiver hardware has no Dio interface,

> CanTrcvSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

CanTrcvSpiAccessSynchronous: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

accessing Spi. If a CAN transceiver hardware has no Spi

interface, there is no instance of this container.

+parameter

+reference

there is no instance of this container.

**[ECUC\_CanTrcv\_00101] Definition of EcucChoiceContainerDef CanTrcvAccess** d

**Description** Container gives CanTrcv Driver information about access to a single CAN transceiver.

[CanTrcvDioAccess](#page-78-2) 0..1 Container gives CAN transceiver driver information about

[CanTrcvSpiAccess](#page-80-2) 0..1 Container gives CAN transceiver driver information about

CanTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+reference

CanTrcvSpiAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CanTrcvHardwareInterfaceName: EcucStringParamDef

> > CanTrcvDioSymNameRef: EcucChoiceReferenceDef

**Figure 10.4: Overview of CanTrcvAccess Container**

78 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-77-0"></span>**10.2.5 CanTrcvAccess**

**No Included Parameters**

**Container Choices**

c

**Choice Container Name** CanTrcvAccess **Parent Container** [CanTrcvChannel](#page-68-3)

> CanTrcvDioAccess: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

CanTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CanTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

+choice

**[ECUC\_CanTrcv\_00145] Definition of EcucParamConfContainerDef CanTrcvDio**

**Description** Container gives CAN transceiver driver information about accessing ports and port

[CanTrcvDioChannelAccess](#page-78-3) 1..\* Container gives DIO channel access by single Can transceiver channel.

**[ECUC\_CanTrcv\_00157] Definition of EcucParamConfContainerDef CanTrcvDio**

**Description** Container gives DIO channel access by single Can transceiver channel.

[CanTrcvHardwareInterfaceName](#page-79-1) 1 [\[ECUC\\_CanTrcv\\_00150\]](#page-79-2) [CanTrcvDioSymNameRef](#page-79-3) 1 [\[ECUC\\_CanTrcv\\_00149\]](#page-79-4)

79 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

is no instance of this container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-78-2"></span>pins. In addition relation between CAN transceiver hardware pin names and Dio port access information is given. If a CAN transceiver hardware has no Dio interface, there

<span id="page-78-0"></span>**10.2.6 CanTrcvDioAccess**

**Container Name** CanTrcvDioAccess **Parent Container** [CanTrcvAccess](#page-77-1)

<span id="page-78-1"></span>**10.2.7 CanTrcvDioChannelAccess**

<span id="page-78-3"></span>**Container Name** CanTrcvDioChannelAccess **Parent Container** [CanTrcvDioAccess](#page-78-2)

**Access** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ChannelAccess** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-79-2"></span>**[ECUC\_CanTrcv\_00150] Definition of EcucStringParamDef CanTrcvHardwareIn-**

**Description** CAN transceiver hardware interface name. It is typically the name of a pin. From a Dio

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-79-4"></span>**[ECUC\_CanTrcv\_00149] Definition of EcucChoiceReferenceDef CanTrcvDioSym**

**Description** Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This reference

**Pre-compile time** X All Variants

<span id="page-79-3"></span>replaces the CANTRCV\_DIO\_PORT\_SYM\_NAME, CANTRCV\_DIO\_CHANNEL\_ SYM\_NAME and CANTRCV\_DIO\_GROUP\_SYM\_NAME references in the Can Trcv

<span id="page-79-1"></span>point of view it is either a port, a single channel or a channel group. Depending on this

CHANNEL\_SYMBOLIC\_NAME or CANTRCV\_DIO\_CHANNEL\_GROUP\_SYMBOLIC\_ NAME shall reference a Dio configuration. The CAN transceiver driver implementation description shall list up this name for the appropriate CAN transceiver hardware.

fact either CANTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or CANTRCV\_DIO\_

**terfaceName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

c

**Access** d

**Post-Build Variant Value** false

<span id="page-79-0"></span>**10.2.8 CanTrcvSpiAccess**

**Value Configuration Class**

c

**NameRef** d

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvDioSymNameRef **Parent Container** [CanTrcvDioChannelAccess](#page-78-3)

SWS.

**Type** Choice reference to [ DioChannel, DioChannelGroup, DioPort ]

**Link time** –

**Post-build time** –

**[ECUC\_CanTrcv\_00183] Definition of EcucParamConfContainerDef CanTrcvSpi**

80 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Parameter Name** CanTrcvHardwareInterfaceName **Parent Container** [CanTrcvDioChannelAccess](#page-78-3)

**Container Name** CanTrcvSpiAccess **Parent Container** [CanTrcvAccess](#page-77-1)

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**No Included Parameters**

<span id="page-80-0"></span>**10.2.9 CanTrcvSpiSequence**

**Container Name** CanTrcvSpiSequence **Parent Container** [CanTrcvSpiAccess](#page-80-2)

**Included Containers**

c

**Sequence** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** Container gives CAN transceiver driver information about accessing Spi. If a CAN

[CanTrcvSpiSequence](#page-80-1) 1..\* Container gives CAN transceiver driver information about one

**[ECUC\_CanTrcv\_00144] Definition of EcucParamConfContainerDef CanTrcvSpi**

**Description** Container gives CAN transceiver driver information about one SPI sequence. One SPI

81 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

[CanTrcvSpiAccessSynchronous](#page-81-0) 0..1 [\[ECUC\\_CanTrcv\\_00176\]](#page-81-1) [CanTrcvSpiSequenceName](#page-81-2) 0..\* [\[ECUC\\_CanTrcv\\_00151\]](#page-81-3)

has no SPI interface, there is no instance of this container.

<span id="page-80-2"></span>transceiver hardware has no Spi interface, there is no instance of this container.

SPI sequence. One SPI sequence used by CAN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. CAN transceiver driver may use one sequence to access n CAN transceiver hardwares chips of the same type or n sequences are used to access one single CAN transceiver hardware chip. If a CAN transceiver hardware has no

SPI interface, there is no instance of this container.

<span id="page-80-1"></span>sequence used by CAN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. CAN transceiver driver may use one sequence to access n CAN transceiver hardwares chips of the same type or n sequences are used to access one single CAN transceiver hardware chip. If a CAN transceiver hardware

<span id="page-81-1"></span>**[ECUC\_CanTrcv\_00176] Definition of EcucBooleanParamDef CanTrcvSpiAccess**

<span id="page-81-0"></span>true: SPI access is synchronous. false: SPI access is asynchronous.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter is used to define whether the access to the Spi sequence is synchronous or asynchronous.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-81-3"></span>**[ECUC\_CanTrcv\_00151] Definition of EcucReferenceDef CanTrcvSpiSequence**

<span id="page-81-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

82 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

dependency: SpiSequence

**Synchronous** d

**Parameter Name** CanTrcvSpiAccessSynchronous

**Parent Container** [CanTrcvSpiSequence](#page-80-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanTrcvSpiSequenceName **Parent Container** [CanTrcvSpiSequence](#page-80-1)

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Name** d

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

+destination

+destination

+destination

<span id="page-82-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

+destination

DioChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

CanTrcvSpiSequenceName: EcucReferenceDef

requiresSymbolicNameValue = true

**Figure 10.5: CanTrcv References to Dio and Spi**

**[ECUC\_CanTrcv\_00188] Definition of EcucParamConfContainerDef CanTrcvDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

83 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

vendor-specific error references.

[CANTRCV\\_E\\_BUS\\_ERROR](#page-83-2) 0..1 [\[ECUC\\_CanTrcv\\_00189\]](#page-83-3)

**Parameter Name Multiplicity ECUC ID**

CanTrcvDioSymNameRef: EcucChoiceReferenceDef

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+reference

<span id="page-82-0"></span>**10.2.10 CanTrcvDemEventParameterRefs**

**Container Name** CanTrcvDemEventParameterRefs

**Parent Container** [CanTrcvChannel](#page-68-3)

CanTrcvDioAccess: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**EventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

CanTrcvSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-83-3"></span>**[ECUC\_CanTrcv\_00189] Definition of EcucReferenceDef CANTRCV\_E\_BUS\_ER-**

**Description** Reference to the DemEventParameter which shall be issued when bus error has

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_CanTrcv\_00161] Definition of EcucParamConfContainerDef CanTrcvPar-**

**Description** Container gives CAN transceiver driver information about the configuration of Partial

84 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-83-1"></span>Networking functionality.

**Parameter Name Multiplicity ECUC ID**

[CanTrcvBaudRate](#page-84-1) 1 [\[ECUC\\_CanTrcv\\_00169\]](#page-84-2) [CanTrcvBusErrFlag](#page-84-0) 1 [\[ECUC\\_CanTrcv\\_00171\]](#page-84-3) [CanTrcvPnCanIdIsExtended](#page-85-1) 1 [\[ECUC\\_CanTrcv\\_00164\]](#page-85-2) [CanTrcvPnEnabled](#page-85-3) 1 [\[ECUC\\_CanTrcv\\_00172\]](#page-85-4) [CanTrcvPnFrameCanId](#page-85-0) 1 [\[ECUC\\_CanTrcv\\_00163\]](#page-85-5) [CanTrcvPnFrameCanIdMask](#page-86-0) 1 [\[ECUC\\_CanTrcv\\_00162\]](#page-86-1) [CanTrcvPnFrameDlc](#page-86-2) 1 [\[ECUC\\_CanTrcv\\_00168\]](#page-86-3) [CanTrcvPowerOnFlag](#page-87-0) 1 [\[ECUC\\_CanTrcv\\_00170\]](#page-87-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CANTRCV\_E\_BUS\_ERROR **Parent Container** [CanTrcvDemEventParameterRefs](#page-82-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-83-0"></span>**10.2.11 CanTrcvPartialNetwork**

**Container Name** CanTrcvPartialNetwork **Parent Container** [CanTrcvChannel](#page-68-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-83-2"></span>occurred.

**Type** Symbolic name reference to DemEventParameter

dependency: DEM

**ROR** d

c

**tialNetwork** d

**Configuration Parameters**

**Included Parameters**

in order to determine if the transceiver must be woken up by the

<span id="page-84-1"></span>received Wake-up Frame (WUF).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Although WUF with DLC=0 is technically possible, it is explicitly not

<span id="page-84-0"></span>bus failure is detected by the transceiver. TRUE = Supported by transceiver and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Included Containers**

c

c

d

c

**Container Name Multiplicity Scope / Dependency**

**Description** Indicates the data transfer rate in kbps.

wanted.

**Parameter Name** CanTrcvBaudRate **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 12000

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvBusErrFlag **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

[CanTrcvPnFrameDataMaskSpec](#page-89-1) 0..8 Defines data payload mask to be used on the received payload

<span id="page-84-2"></span>**[ECUC\_CanTrcv\_00169] Definition of EcucIntegerParamDef CanTrcvBaudRate** d

<span id="page-84-3"></span>**[ECUC\_CanTrcv\_00171] Definition of EcucBooleanParamDef CanTrcvBusErrFlag**

**Description** Indicates if the Bus Error (BUSERR) flag is managed by the BSW. This flag is set if a

managed by BSW. FALSE = Not managed by BSW.

85 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-85-2"></span>**[ECUC\_CanTrcv\_00164] Definition of EcucBooleanParamDef CanTrcvPnCanIdIs**

**Description** Indicates whether extended or standard ID is used. TRUE = Extended Can identifier is used. FALSE = Standard Can identifier is used

<span id="page-85-4"></span>**[ECUC\_CanTrcv\_00172] Definition of EcucBooleanParamDef CanTrcvPnEnabled**

<span id="page-85-5"></span>**[ECUC\_CanTrcv\_00163] Definition of EcucIntegerParamDef CanTrcvPnFrame**

<span id="page-85-0"></span>5

86 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Description** Indicates whether the selective wake-up function is enabled or disabled in HW.

<span id="page-85-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-85-3"></span>TRUE = Selective wakeup feature is enabled in the transceiver hardware FALSE =

Selective wakeup feature is disabled in the transceiver hardware

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Extended** d

**Parameter Name** CanTrcvPnCanIdIsExtended **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**CanId** d

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvPnEnabled **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanTrcvPnFrameCanId **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** CAN ID of the Wake-up Frame (WUF).

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

4

<span id="page-86-1"></span>**[ECUC\_CanTrcv\_00162] Definition of EcucIntegerParamDef CanTrcvPnFrame**

<span id="page-86-3"></span>**[ECUC\_CanTrcv\_00168] Definition of EcucIntegerParamDef CanTrcvPnFrameDlc**

87 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Description** ID Mask for the selective activation of the transceiver. It is used to enableFrame Wake-up (WUF) on a group of IDs.

**Value Configuration Class**

**CanIdMask** d

c

c

d

c

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 8 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvPnFrameDlc **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucIntegerParamDef

**Description** Data Length of the Wake-up Frame (WUF).

**Value Configuration Class**

**Parameter Name** CanTrcvPnFrameCanIdMask **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-86-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-86-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-87-1"></span>**[ECUC\_CanTrcv\_00170] Definition of EcucBooleanParamDef CanTrcvPowerOn**

**Description** Description: Indicates if the Power On Reset (POR) flag is available and is managed by

88 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

TRUE = Supported by Hardware. FALSE = Not supported by Hardware

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-87-0"></span>the transceiver.

**Flag** d

c

**Parameter Name** CanTrcvPowerOnFlag **Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

CanTrcvPnFrameCanIdMask: EcucIntegerParamDef

CanTrcvPnFrameCanId: EcucIntegerParamDef

CanTrcvPnCanIdIsExtended: EcucBooleanParamDef defaultValue = false

CanTrcvPnFrameDataMaskSpec: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 8

> CanTrcvPnFrameDlc: EcucIntegerParamDef

CanTrcvBaudRate: EcucIntegerParamDef

CanTrcvPowerOnFlag: EcucBooleanParamDef defaultValue = false

CanTrcvBusErrFlag: EcucBooleanParamDef defaultValue = false

CanTrcvPnEnabled: EcucBooleanParamDef defaultValue = false

**Figure 10.6: CanTrcv Partial Network**

**[ECUC\_CanTrcv\_00165] Definition of EcucParamConfContainerDef CanTrcvPn**

89 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

min = 0 max = 8

min = 0 max = 12000

+parameter

+parameter

<span id="page-88-0"></span>**10.2.12 CanTrcvPnFrameDataMaskSpec**

**FrameDataMaskSpec** d

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 4294967295

+parameter

+parameter

+subContainer

+parameter

+parameter

CanTrcvPartialNetwork: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

CanTrcvPnFrameDataMask: EcucIntegerParamDef

CanTrcvPnFrameDataMaskIndex: EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 7

+parameter

+parameter

**Container Name** CanTrcvPnFrameDataMaskSpec

**Parameter Name Multiplicity ECUC ID**

[CanTrcvPnFrameDataMask](#page-89-0) 1 [\[ECUC\\_CanTrcv\\_00166\]](#page-89-2) [CanTrcvPnFrameDataMaskIndex](#page-89-3) 1 [\[ECUC\\_CanTrcv\\_00167\]](#page-89-4)

**Description** Defines data payload mask to be used on the received payload in order to determine if

<span id="page-89-2"></span>**[ECUC\_CanTrcv\_00166] Definition of EcucIntegerParamDef CanTrcvPnFrame**

**Description** Defines the n byte (Byte0 = LSB) of the data payload mask to be used on the received

<span id="page-89-4"></span>**[ECUC\_CanTrcv\_00167] Definition of EcucIntegerParamDef CanTrcvPnFrame**

<span id="page-89-3"></span>5

90 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

Wake-up Frame (WUF).

<span id="page-89-0"></span>payload in order to determine if the transceiver must be woken up by the received

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-1"></span>the transceiver must be woken up by the received Wake-up Frame (WUF).

**Parent Container** [CanTrcvPartialNetwork](#page-83-1)

**Parameter Name** CanTrcvPnFrameDataMask **Parent Container** [CanTrcvPnFrameDataMaskSpec](#page-89-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**DataMaskIndex** d

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTrcvPnFrameDataMaskIndex **Parent Container** [CanTrcvPnFrameDataMaskSpec](#page-89-1)

**Type** EcucIntegerParamDef

**Description** holds the position n in frame of the mask-part

**DataMask** d

c

c

4

For details refer to the [\[3,](#page-11-5) chapter 10.3 "Published Information" in SWS\_BSWGeneral].

91 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Value Configuration Class**

c

**Scope / Dependency** scope: local

<span id="page-90-0"></span>**10.3 Published Information**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-91-0"></span>**A Not applicable requirements**

01138

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_-

92 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_- 00330, SRS\_BSW\_00333, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_- 00378, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_- 00404, SRS\_BSW\_00405, SRS\_BSW\_00410, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_- 00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_- 00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_Can\_01107, SRS\_Can\_-

<span id="page-91-1"></span>**[SWS\_CanTrcv\_NA\_00999]**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-92-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

Definition of API function CanTrcv\_Init

Definition of API function CanTrcv\_SetOpMode

Definition of API function CanTrcv\_GetOpMode

Definition of API function CanTrcv\_GetBusWuReason

Definition of API function CanTrcv\_GetVersionInfo

Definition of API function CanTrcv\_SetWakeupMode

Definiton of development errors in module CanTrcv

Definition of imported datatypes of module CanTrcv

Definition of mandatory interfaces in module CanTrcv

Definition of optional interfaces in module CanTrcv 5

93 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

Definition of scheduled function CanTrcv\_MainFunction

specification items do not appear as hyperlinks in the document.

<span id="page-92-0"></span>**B Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_CanTrcv\\_-](#page-31-2)

[\[SWS\\_CanTrcv\\_-](#page-33-1)

[\[SWS\\_CanTrcv\\_-](#page-35-1)

[\[SWS\\_CanTrcv\\_-](#page-36-1)

[\[SWS\\_CanTrcv\\_-](#page-38-2)

[\[SWS\\_CanTrcv\\_-](#page-38-3)

[\[SWS\\_CanTrcv\\_-](#page-49-2)

[\[SWS\\_CanTrcv\\_-](#page-25-4)

[\[SWS\\_CanTrcv\\_-](#page-23-3)

[\[SWS\\_CanTrcv\\_-](#page-18-2)

[\[SWS\\_CanTrcv\\_-](#page-13-3)

[\[SWS\\_CanTrcv\\_-](#page-13-4)

[\[SWS\\_CanTrcv\\_-](#page-28-4)

[\[SWS\\_CanTrcv\\_-](#page-51-4)

[\[SWS\\_CanTrcv\\_-](#page-52-0)

[00001\]](#page-31-2)

[00002\]](#page-33-1)

[00005\]](#page-35-1)

[00007\]](#page-36-1)

[00008\]](#page-38-2)

[00009\]](#page-38-3)

[00013\]](#page-49-2)

[00016\]](#page-25-4)

[00050\]](#page-23-3)

[00055\]](#page-18-2)

[00064\]](#page-13-3)

[00065\]](#page-13-4)

[00084\]](#page-28-4)

[00085\]](#page-51-4)

[00086\]](#page-52-0)

<span id="page-92-2"></span>**B.1.1 Added Specification Items in R23-11**

4

5

94 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Number Heading**

[\[SWS\\_CanTrcv\\_-](#page-35-5)

[\[SWS\\_CanTrcv\\_-](#page-40-4)

[\[SWS\\_CanTrcv\\_-](#page-22-0)

[\[SWS\\_CanTrcv\\_-](#page-22-1)

[\[SWS\\_CanTrcv\\_-](#page-39-0)

[\[SWS\\_CanTrcv\\_-](#page-39-2)

[\[SWS\\_CanTrcv\\_-](#page-39-1)

[\[SWS\\_CanTrcv\\_-](#page-12-3)

[\[SWS\\_CanTrcv\\_-](#page-25-3)

[\[SWS\\_CanTrcv\\_-](#page-33-5)

[\[SWS\\_CanTrcv\\_-](#page-34-0)

[\[SWS\\_CanTrcv\\_-](#page-35-6)

[\[SWS\\_CanTrcv\\_-](#page-37-1)

[\[SWS\\_CanTrcv\\_-](#page-39-3)

[\[SWS\\_CanTrcv\\_-](#page-49-3)

[\[SWS\\_CanTrcv\\_-](#page-32-2)

[\[SWS\\_CanTrcv\\_-](#page-34-1)

[\[SWS\\_CanTrcv\\_-](#page-36-4)

[\[SWS\\_CanTrcv\\_-](#page-37-2)

[\[SWS\\_CanTrcv\\_-](#page-40-5)

[\[SWS\\_CanTrcv\\_-](#page-34-2)

[\[SWS\\_CanTrcv\\_-](#page-34-3)

[00087\]](#page-35-5)

[00089\]](#page-40-4)

[00090\]](#page-22-0)

[00091\]](#page-22-1)

[00093\]](#page-39-0)

[00094\]](#page-39-2)

[00095\]](#page-39-1)

[00098\]](#page-12-3)

[00099\]](#page-25-3)

[00102\]](#page-33-5)

[00105\]](#page-34-0)

[00106\]](#page-35-6)

[00107\]](#page-37-1)

[00111\]](#page-39-3)

[00112\]](#page-49-3)

[00113\]](#page-32-2)

[00114\]](#page-34-1)

[00115\]](#page-36-4)

[00116\]](#page-37-2)

[00117\]](#page-40-5)

[00120\]](#page-34-2)

[00121\]](#page-34-3)

4

Definition of API function CanTrcv\_CheckWakeup

Definition of datatype CanTrcv\_TrcvModeType

Definition of datatype CanTrcv\_TrcvWakeupModeType

Definition of datatype CanTrcv\_TrcvWakeupReasonType

5

95 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Number Heading**

[\[SWS\\_CanTrcv\\_-](#page-34-4)

[\[SWS\\_CanTrcv\\_-](#page-35-7)

[\[SWS\\_CanTrcv\\_-](#page-36-5)

[\[SWS\\_CanTrcv\\_-](#page-37-3)

[\[SWS\\_CanTrcv\\_-](#page-40-6)

[\[SWS\\_CanTrcv\\_-](#page-36-6)

[\[SWS\\_CanTrcv\\_-](#page-37-4)

[\[SWS\\_CanTrcv\\_-](#page-40-7)

[\[SWS\\_CanTrcv\\_-](#page-36-7)

[\[SWS\\_CanTrcv\\_-](#page-37-5)

[\[SWS\\_CanTrcv\\_-](#page-45-3)

[\[SWS\\_CanTrcv\\_-](#page-45-4)

[\[SWS\\_CanTrcv\\_-](#page-46-3)

[\[SWS\\_CanTrcv\\_-](#page-46-4)

[\[SWS\\_CanTrcv\\_-](#page-18-3)

[\[SWS\\_CanTrcv\\_-](#page-39-4)

[\[SWS\\_CanTrcv\\_-](#page-19-2)

[\[SWS\\_CanTrcv\\_-](#page-19-3)

[\[SWS\\_CanTrcv\\_-](#page-29-4)

[\[SWS\\_CanTrcv\\_-](#page-29-5)

[\[SWS\\_CanTrcv\\_-](#page-30-1)

[\[SWS\\_CanTrcv\\_-](#page-31-5)

[00122\]](#page-34-4)

[00123\]](#page-35-7)

[00124\]](#page-36-5)

[00125\]](#page-37-3)

[00127\]](#page-40-6)

[00129\]](#page-36-6)

[00130\]](#page-37-4)

[00131\]](#page-40-7)

[00132\]](#page-36-7)

[00133\]](#page-37-5)

[00143\]](#page-45-3)

[00144\]](#page-45-4)

[00145\]](#page-46-3)

[00146\]](#page-46-4)

[00148\]](#page-18-3)

[00150\]](#page-39-4)

[00158\]](#page-19-2)

[00161\]](#page-19-3)

[00163\]](#page-29-4)

[00164\]](#page-29-5)

[00165\]](#page-30-1)

[00167\]](#page-31-5)

4

5

96 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Number Heading**

[SWS\_CanTrcv\_-

[\[SWS\\_CanTrcv\\_-](#page-21-2)

[\[SWS\\_CanTrcv\\_-](#page-21-3)

[\[SWS\\_CanTrcv\\_-](#page-21-4)

[\[SWS\\_CanTrcv\\_-](#page-26-1)

[\[SWS\\_CanTrcv\\_-](#page-26-2)

[\[SWS\\_CanTrcv\\_-](#page-26-3)

[\[SWS\\_CanTrcv\\_-](#page-26-4)

[\[SWS\\_CanTrcv\\_-](#page-31-6)

[\[SWS\\_CanTrcv\\_-](#page-32-3)

[\[SWS\\_CanTrcv\\_-](#page-32-4)

[\[SWS\\_CanTrcv\\_-](#page-32-0)

[\[SWS\\_CanTrcv\\_-](#page-32-1)

[\[SWS\\_CanTrcv\\_-](#page-34-5)

[\[SWS\\_CanTrcv\\_-](#page-34-6)

[\[SWS\\_CanTrcv\\_-](#page-34-7)

[\[SWS\\_CanTrcv\\_-](#page-41-3)

[\[SWS\\_CanTrcv\\_-](#page-41-4)

[\[SWS\\_CanTrcv\\_-](#page-41-5)

[\[SWS\\_CanTrcv\\_-](#page-41-6)

[\[SWS\\_CanTrcv\\_-](#page-41-7)

[\[SWS\\_CanTrcv\\_-](#page-42-1)

00168]

[00171\]](#page-21-2)

[00172\]](#page-21-3)

[00173\]](#page-21-4)

[00174\]](#page-26-1)

[00175\]](#page-26-2)

[00177\]](#page-26-3)

[00178\]](#page-26-4)

[00180\]](#page-31-6)

[00181\]](#page-32-3)

[00182\]](#page-32-4)

[00183\]](#page-32-0)

[00184\]](#page-32-1)

[00186\]](#page-34-5)

[00187\]](#page-34-6)

[00188\]](#page-34-7)

[00189\]](#page-41-3)

[00190\]](#page-41-4)

[00191\]](#page-41-5)

[00192\]](#page-41-6)

[00193\]](#page-41-7)

[00194\]](#page-42-1)

4

Definition of datatype CanTrcv\_ConfigType

Definition of datatype CanTrcv\_PNActivationType

Definition of datatype CanTrcv\_TrcvFlagStateType

Definition of API function CanTrcv\_GetTrcvSystemData

Definition of API function CanTrcv\_ClearTrcvWufFlag

Definition of API function CanTrcv\_ReadTrcvTimeoutFlag

Definition of API function CanTrcv\_ClearTrcvTimeoutFlag

Definition of API function CanTrcv\_ReadTrcvSilenceFlag

Definition of API function CanTrcv\_SetPNActivationState

5

97 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

Definition of scheduled function CanTrcv\_MainFunctionDiagnostics

**Number Heading**

[\[SWS\\_CanTrcv\\_-](#page-42-2)

[\[SWS\\_CanTrcv\\_-](#page-42-3)

[\[SWS\\_CanTrcv\\_-](#page-42-4)

[\[SWS\\_CanTrcv\\_-](#page-43-4)

[\[SWS\\_CanTrcv\\_-](#page-43-5)

[\[SWS\\_CanTrcv\\_-](#page-43-6)

[\[SWS\\_CanTrcv\\_-](#page-44-7)

[\[SWS\\_CanTrcv\\_-](#page-45-5)

[\[SWS\\_CanTrcv\\_-](#page-45-6)

[\[SWS\\_CanTrcv\\_-](#page-50-4)

[\[SWS\\_CanTrcv\\_-](#page-50-5)

[\[SWS\\_CanTrcv\\_-](#page-50-1)

[\[SWS\\_CanTrcv\\_-](#page-28-5)

[\[SWS\\_CanTrcv\\_-](#page-29-6)

[\[SWS\\_CanTrcv\\_-](#page-29-7)

[\[SWS\\_CanTrcv\\_-](#page-40-8)

[\[SWS\\_CanTrcv\\_-](#page-41-1)

[\[SWS\\_CanTrcv\\_-](#page-43-7)

[\[SWS\\_CanTrcv\\_-](#page-44-8)

[\[SWS\\_CanTrcv\\_-](#page-44-9)

[\[SWS\\_CanTrcv\\_-](#page-50-6)

[\[SWS\\_CanTrcv\\_-](#page-46-5)

[00195\]](#page-42-2)

[00196\]](#page-42-3)

[00197\]](#page-42-4)

[00198\]](#page-43-4)

[00199\]](#page-43-5)

[00200\]](#page-43-6)

[00201\]](#page-44-7)

[00202\]](#page-45-5)

[00203\]](#page-45-6)

[00204\]](#page-50-4)

[00205\]](#page-50-5)

[00206\]](#page-50-1)

[00209\]](#page-28-5)

[00210\]](#page-29-6)

[00211\]](#page-29-7)

[00213\]](#page-40-8)

[00214\]](#page-41-1)

[00215\]](#page-43-7)

[00216\]](#page-44-8)

[00217\]](#page-44-9)

[00218\]](#page-50-6)

[00219\]](#page-46-5)

4

Definition of API function CanTrcv\_CheckWakeFlag

Definition of API function CanTrcv\_DeInit

Definiton of runtime errors in module CanTrcv

**Table B.1: Added Specification Items in R23-11**

98 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**Number Heading**

[\[SWS\\_CanTrcv\\_-](#page-46-6)

[\[SWS\\_CanTrcv\\_-](#page-46-7)

[\[SWS\\_CanTrcv\\_-](#page-47-3)

[\[SWS\\_CanTrcv\\_-](#page-47-4)

[\[SWS\\_CanTrcv\\_-](#page-47-5)

[\[SWS\\_CanTrcv\\_-](#page-47-6)

[\[SWS\\_CanTrcv\\_-](#page-32-5)

[\[SWS\\_CanTrcv\\_-](#page-50-2)

[\[SWS\\_CanTrcv\\_-](#page-24-2)

[\[SWS\\_CanTrcv\\_-](#page-24-3)

[\[SWS\\_CanTrcv\\_-](#page-26-5)

[\[SWS\\_CanTrcv\\_-](#page-60-5)

[\[SWS\\_CanTrcv\\_-](#page-74-4)

[\[SWS\\_CanTrcv\\_-](#page-75-0)

[\[SWS\\_CanTrcv\\_-](#page-48-1)

[\[SWS\\_CanTrcv\\_-](#page-48-3)

[\[SWS\\_CanTrcv\\_-](#page-48-4)

[\[SWS\\_CanTrcv\\_-](#page-48-2)

[\[SWS\\_CanTrcv\\_-](#page-49-4)

[\[SWS\\_CanTrcv\\_-](#page-23-12)

[\[SWS\\_CanTrcv\\_NA\\_-](#page-91-1)

[00220\]](#page-46-6)

[00221\]](#page-46-7)

[00222\]](#page-47-3)

[00223\]](#page-47-4)

[00224\]](#page-47-5)

[00225\]](#page-47-6)

[00226\]](#page-32-5)

[00227\]](#page-50-2)

[00228\]](#page-24-2)

[00229\]](#page-24-3)

[00230\]](#page-26-5)

[00231\]](#page-60-5)

[00233\]](#page-74-4)

[00234\]](#page-75-0)

[91001\]](#page-48-1)

[91002\]](#page-48-3)

[91003\]](#page-48-4)

[91004\]](#page-48-2)

[91005\]](#page-49-4)

[91006\]](#page-23-12)

[00999\]](#page-91-1)

<span id="page-98-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-98-1"></span>**B.1.3 Deleted Specification Items in R23-11**

**Table B.2: Added Constraints in R23-11**

99 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-98-2"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-98-3"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-98-4"></span>**B.1.6 Deleted Constraints in R23-11**

**Number Heading**

none

none

[\[SWS\\_-](#page-75-1) [CanTrcv\\_-](#page-75-1) [CONSTR\\_-](#page-75-1) [00235\]](#page-75-1)

none

none

<span id="page-99-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

Definition of EcucParamConfContainerDef CanTrcvConfigSet

Definition of EcucIntegerParamDef CanTrcvSPICommTimeout

Definition of EcucIntegerParamDef CanTrcvSPICommRetries

Definition of mandatory interfaces required by module CanTrcv

Definition of optional interfaces requested by module CanTrcv

Definition of EcucReferenceDef CanTrcvEcucPartitionRef

Definition of API function CanTrcv\_SetWakeupMode

Definiton of development errors in module CanTrcv

Definiton of runtime errors in module CanTrcv

**Table B.3: Changed Specification Items in R24-11**

**Table B.4: Deleted Specification Items in R24-11**

100 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

**lease R24-11**

**Number Heading**

[\[ECUC\\_CanTrcv\\_-](#page-67-4)

[\[ECUC\\_CanTrcv\\_-](#page-68-2)

[\[ECUC\\_CanTrcv\\_-](#page-67-3)

[\[ECUC\\_CanTrcv\\_-](#page-65-3)

[\[SWS\\_CanTrcv\\_-](#page-38-3)

[\[SWS\\_CanTrcv\\_-](#page-23-3)

[\[SWS\\_CanTrcv\\_-](#page-51-4)

[\[SWS\\_CanTrcv\\_-](#page-52-0)

[\[SWS\\_CanTrcv\\_-](#page-23-12)

[SWS\_CanTrcv\_-

00168]

none

[00173\]](#page-67-4)

[00174\]](#page-68-2)

[00175\]](#page-67-3)

[00193\]](#page-65-3)

[00009\]](#page-38-3)

[00050\]](#page-23-3)

[00085\]](#page-51-4)

[00086\]](#page-52-0)

[91006\]](#page-23-12)

none

<span id="page-99-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-99-2"></span>**B.2.2 Changed Specification Items in R24-11**

<span id="page-99-3"></span>**B.2.3 Deleted Specification Items in R24-11**

**Number Heading**

<span id="page-99-4"></span>**B.2.4 Added Constraints in R24-11**

<span id="page-100-0"></span>**B.2.5 Changed Constraints in R24-11**

<span id="page-100-1"></span>**B.2.6 Deleted Constraints in R24-11**

101 of 101 Document ID 71: AUTOSAR\_CP\_SWS\_CANTransceiverDriver

none

none