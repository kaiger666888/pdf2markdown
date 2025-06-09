• Replaced upper communication layers

• Extended Production Errors integrate

• Changed Document Status from Final to

<User\_TriggerTransmit>

**Document Title** Specification of TTCAN Interface

**Document Change History**

by LSduR

• Editorial changes

table into requirement.

• Rework of Chapter

• Editorial changes

• No content changes

• No content changes

• No content changes

• Header File Cleanup

• Editorial changes

5

1 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

• Replace Can\_ReturnType with Std\_ReturnType overlay

published

• Fix Service IDs

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 433

4

• Remove CCMSM

• Dem API update

• Editorial changes

• Fixed error section

• Editorial changes

• Updated disclaimer

• Editorial changes

EcuC containers

• Editorial changes

• Editorial changes

• Updated scope of parameters

• Aligned to General Documents

ComStack harmonization

• Formal update for traceability analysis

• Adapted Production Error Specification

• Updated <User\_TriggerTransmit> function with generated artifact from

• Described behaviour of negative return value of <User\_TriggerTransmit>

description

• Improved extended production error

• Adapted description of exported TTCAN

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration • Initial Release

2 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-20-0) 21

4 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 CanIf\\_TTTimeType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.2 CanIf\\_TTMasterSlaveModeType](#page-21-1) . . . . . . . . . . . . . . . . . 22 [8.2.3 CanIf\\_TTSyncModeEnumType](#page-21-2) . . . . . . . . . . . . . . . . . . 22 [8.2.4 CanIf\\_TTMasterStateType](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [8.2.5 CanIf\\_TTErrorLevelEnumType](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [8.2.6 CanIf\\_TTErrorLevelType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [8.2.7 CanIf\\_TTSevereErrorEnumType](#page-23-1) . . . . . . . . . . . . . . . . . 24 [8.2.8 CanIf\\_TTTimeSourceType](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [8.2.9 CanIf\\_TTEventEnumType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [8.2.10 CanIf\\_TTTimingErrorIRQType](#page-25-0) . . . . . . . . . . . . . . . . . . 26

[7.1 General Functionality](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 TTCAN Interface State Machine](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 TTCAN Job List](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 TTCAN Job List Execution Function](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Data communication via TTCAN](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.6 TTCAN Controller mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7 Error classification](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7.1 Development Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7.2 Runtime Errors](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.3 Production Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.4 Extended Production Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20

[5.1 Additional TTCAN specific dependencies to other modules](#page-12-1) . . . . . . . . 13 [5.1.1 AUTOSAR Operating System](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [5.1.2 AUTOSAR L-SDU Router](#page-12-3) . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Upper Protocol Layers](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 TTCAN Driver](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.3 Function definitions](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.1 CanIf\\_TTGetControllerTime](#page-25-2) . . . . . . . . . . . . . . . . . . . 26 [8.3.2 CanIf\\_TTGetMasterState](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.3.3 CanIf\\_TTGetNTUActual](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.4 CanIf\\_TTGetErrorLevel](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.5 CanIf\\_TTSetNextIsGap](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.6 CanIf\\_TTSetEndOfGap](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.7 CanIf\\_TTSetTimeCommand](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [8.3.8 CanIf\\_TTGlobalTimePreset](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [8.3.9 CanIf\\_TTSetExtClockSyncCommand](#page-34-0) . . . . . . . . . . . . . . 35 [8.3.10 CanIf\\_TTSetNTUAdjust](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [8.4 Optional Function definitions](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.1 CanIf\\_TTJobListExec\\_<Controller>](#page-36-0) . . . . . . . . . . . . . . . 37 [8.4.2 CanIf\\_TTGetSyncQuality](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [8.4.3 CanIf\\_TTSetTimeMark](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.4 CanIf\\_TTCancelTimeMark](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [8.4.5 CanIf\\_TTAckTimeMark](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.4.6 CanIf\\_TTEnableTimeMarkIRQ](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [8.4.7 CanIf\\_TTDisableTimeMarkIRQ](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [8.4.8 CanIf\\_TTGetTimeMarkIRQStatus](#page-43-0) . . . . . . . . . . . . . . . . 44 [8.5 Scheduled Functions](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6 Callback Notifications](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.1 CanIf\\_TTApplWatchdogError](#page-44-2) . . . . . . . . . . . . . . . . . . . 45 [8.6.2 CanIf\\_TTTimingError](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3 CanIf\\_TTSevereError](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6.4 CanIf\\_TTGap](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.6.5 CanIf\\_TTStartOfCycle](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.6.6 CanIf\\_TTTimeDisc](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.6.7 CanIf\\_TTMasterStateChange](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [8.7 Expected interfaces](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.7.1 Mandatory interfaces](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.7.2 Optional Interfaces](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51

[9 Sequence diagrams](#page-52-0) 53

[10 Configuration specification](#page-55-0) 56

[A Not applicable requirements](#page-63-0) 64

5 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

[10.1 Containers and configuration parameters](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [10.1.1 CanIfTTGeneral](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.1.2 CanIfTTDemEventParameterRefs](#page-57-0) . . . . . . . . . . . . . . . . 58 [10.1.3 CanIfTTTxFrameTriggering](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [10.1.4 CanIfTTRxFrameTriggering](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [10.2 Published information](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[9.1 Transmission with JobList \(TriggerTransmit with decoupled buffer access\)](#page-52-1) 53 [9.2 Reception with Joblist](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.3 Job List Execution Function](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55

[B Change History](#page-64-0) 65

[R22-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.1.1 Added Specification Items in R22-11](#page-64-2) . . . . . . . . . . . . . . . 65 [B.1.2 Changed Specification Items in R22-11](#page-64-3) . . . . . . . . . . . . . 65 [B.1.3 Deleted Specification Items in R22-11](#page-64-4) . . . . . . . . . . . . . . 65 [B.1.4 Added Constraints in R22-11](#page-64-5) . . . . . . . . . . . . . . . . . . . 65 [B.1.5 Changed Constraints in R22-11](#page-64-6) . . . . . . . . . . . . . . . . . 65 [B.1.6 Deleted Constraints in R22-11](#page-64-7) . . . . . . . . . . . . . . . . . . 65

[R23-11](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.2.1 Added Specification Items in R23-11](#page-65-1) . . . . . . . . . . . . . . . 66 [B.2.2 Changed Specification Items in R23-11](#page-65-2) . . . . . . . . . . . . . 66 [B.2.3 Deleted Specification Items in R23-11](#page-65-3) . . . . . . . . . . . . . . 66

[R24-11](#page-65-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.3.1 Added Specification Items in R24-11](#page-65-5) . . . . . . . . . . . . . . . 66 [B.3.2 Changed Specification Items in R24-11](#page-65-6) . . . . . . . . . . . . . 66 [B.3.3 Deleted Specification Items in R24-11](#page-66-0) . . . . . . . . . . . . . . 67

[B.1 Change History of this document according to AUTOSAR Release](#page-64-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-65-0)

[B.3 Change History of this document according to AUTOSAR Release](#page-65-4)

6 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-6-0"></span>**1 Introduction and functional overview**

ment).

per communication layers.

[Transmission](#page-8-5)).

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module TTCAN Interface (called "'TtcanIf"' in this docu-

The base for this document is [\[1,](#page-10-3) ISO 11898-4]. It is assumed that the reader is familiar with this specification. This document will not describe TTCAN functionality again.

[TtcanIf](#page-9-0) is located in the communication hardware abstraction below the [L-SDU](#page-8-1) [Router](#page-8-1). [TtcanIf](#page-9-0) interact with he communication service layers (i.e. TTCAN State Manager, TTCAN Network Management, TTCANTransport Protocol) via the [L-SDU](#page-8-1) [Router](#page-8-1). It represents the interface to the services of the [TTCAN Driver](#page-8-2) for the up-

[TtcanIf](#page-9-0) is an extension of the [\[2,](#page-10-4) CAN Interface module (CanIf)] so this document

**Figure 1.1: AUTOSAR TTCAN Layered Architecture**

Messages, which are configured for [Exclusive Time Windows](#page-8-4), will be transmitted periodically with every [Tx\\_Trigger](#page-9-1) configured for this message ([Continuous](#page-8-5)

7 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

shall only provide information and specifications which differ from [CanIf](#page-8-3).

Messages, which are configured for [Arbitrating Time Windows](#page-8-6), will be transmit-

[TtcanIf](#page-9-0) consists of all TTCAN hardware independent tasks, which belong to the TTCAN communication device drivers of the corresponding ECU. This functionality is implemented once in [TtcanIf](#page-9-0), so that underlying TTCAN device drivers only focus

[TtcanIf](#page-9-0) fulfils main control flow and data flow requirements of the [L-SDU Router](#page-8-1) and upper layer communication modules of the AUTOSAR COM stack: transmit request processing, transmit confirmation / receive indication / error notification and start / stop of a [TTCAN Controller](#page-8-8) and thus waking up / participating on a network. Its data processing and notification API is based on CAN [L-PDUs](#page-8-9), whereas the APIs for

In case of transmit requests [TtcanIf](#page-9-0) completes the [L-PDU](#page-8-9) transmission with corresponding parameters and relays the CAN [L-PDU](#page-8-9) via the appropriate [TTCAN Driver](#page-8-2) to the [TTCAN Controller](#page-8-8). At reception [TtcanIf](#page-9-0) forwards the received [L-PDUs](#page-8-9) to the [L-SDU Router](#page-8-1). The [L-SDU Router](#page-8-1) forwards the [L-PDUs](#page-8-9) to the according upper layer. The assignment between receive [L-PDU](#page-8-9) and upper layer is statically configured. At transmit confirmation [TtcanIf](#page-9-0) is responsible for the notification of upper layers via the [L-SDU Router](#page-8-1). A transmit confirmation could indicate successful or a

[TtcanIf](#page-9-0) provides TTCAN communication abstracted access to the lower layer services for control and supervision of the TTCAN network. [TtcanIf](#page-9-0) forwards the status change requests from the CAN State Manager downwards to the lower layer TTCAN device drivers, and upwards the lower layer events are forwarded by [TtcanIf](#page-9-0) to e.g.

8 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

on access and control of the corresponding specific TTCAN hardware device.

control and mode handling provide a [TTCAN Controller](#page-8-8) related view.

ted only once per Transmit Request ([Single Shot](#page-8-7)).

unsuccessful transmission.

the corresponding NM module.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

not included in the [\[3,](#page-10-5) AUTOSAR glossary].

<span id="page-8-17"></span><span id="page-8-6"></span>Arbitrating Time Window See [\[1,](#page-10-3) ISO 11898-4] Basic Cycle See [\[1,](#page-10-3) ISO 11898-4] BSW Basic Software CanIf CAN Interface

Cycle Time See [\[1,](#page-10-3) ISO 11898-4] Dem Diagnostic Event Manager

<span id="page-8-12"></span>ISR Interrupt Service Routine

<span id="page-8-13"></span>Local Time See [\[1,](#page-10-3) ISO 11898-4] Matrix Cycle See [\[1,](#page-10-3) ISO 11898-4]

NTU See [\[1,](#page-10-3) ISO 11898-4]

Reference Message See [\[1,](#page-10-3) ISO 11898-4] SDU Service Data Unit

System Matrix See [\[1,](#page-10-3) ISO 11898-4] Time Gap See [\[1,](#page-10-3) ISO 11898-4] Time Master See [\[1,](#page-10-3) ISO 11898-4] Time Window See [\[1,](#page-10-3) ISO 11898-4] Transmission Column See [\[1,](#page-10-3) ISO 11898-4]

<span id="page-8-11"></span>JLEF (TTCAN) Job List Execution Function

MCAL Microcontroller Abstraction Layer

<span id="page-8-20"></span>OS (AUTOSAR) Operating System

purposes.

[Transmission](#page-8-5).

<span id="page-8-2"></span>TtcanDrv CAN Driver module with enabled TTCAN functionality

<span id="page-8-14"></span><span id="page-8-10"></span><span id="page-8-4"></span>DLL Data Link Layer EcuM ECU Manager Exclusive Time Window See [\[1,](#page-10-3) ISO 11898-4] Gap See [\[1,](#page-10-3) ISO 11898-4] Global Time See [\[1,](#page-10-3) ISO 11898-4]

**Abbreviation / Acronym: Description:**

<span id="page-8-18"></span>"'at system configuration

time"'

The glossary below includes acronyms and abbreviations relevant to [TtcanIf](#page-9-0) that are

<span id="page-8-16"></span><span id="page-8-3"></span>Communication Job A TTCAN Communication Job defines the specific communication

<span id="page-8-8"></span><span id="page-8-5"></span>Continuous Transmission Contrary to [Single Shot](#page-8-7) a message will be transmitted cyclically even without a new transmit request. Controller A (TTCAN-)Controller is a CPU on-chip or external standalone

DLC Data Length Code (part of [L-PDU](#page-8-9) that describes the SDU length)

<span id="page-8-19"></span>Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN

<span id="page-8-15"></span>Job List A TTCAN Job List is a list of (maybe different) Communication

<span id="page-8-1"></span>L-SDU Router Module that transfers L-SDUs from one module to another module.

<span id="page-8-7"></span>Single Shot A message will be transmitted only once contrary to [Continuous](#page-8-5)

9 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-8-9"></span>L-PDU Protocol Data Unit for the [Data Link Layer](#page-8-10) ([DLL](#page-8-10))

RAM of the CAN hardware unit / [CAN Controller](#page-8-8).

Jobs sorted according to their respective execution start time.

The L-SDU Router module can be utilized for internal routing

channel.

before the first execution of [TtcanIf](#page-9-0) code.

operation and the assigned execution time.

static configuration parameters stored in [TtcanIf](#page-9-0); may be defined after compilation of the code of [TtcanIf](#page-9-0), but have to be defined

hardware device. One Controller is connected to one physical

<span id="page-9-0"></span>TtcanIf CAN Interface module with enabled TTCAN functionality

10 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-9-3"></span>CanNm CAN Network Management

<span id="page-9-4"></span>CanSM CAN State Manager CanTp CAN Transport Protocol TX Transmission or transmit Tx\_Trigger See [\[1,](#page-10-3) ISO 11898-4]

<span id="page-9-2"></span><span id="page-9-1"></span>UL Upper layer

<span id="page-10-0"></span>**3 Related documentation**

triggered communication

<span id="page-10-4"></span>[2] Specification of CAN Interface

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for [TtcanIf](#page-9-0).

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for TTCAN Interface.

[4] Specification of Linklayer Sdu Routing Module

<span id="page-10-6"></span>[5] General Specification of Basic Software Modules

document.

<span id="page-10-5"></span>[3] Glossary

All documents of the referenced CAN Interface document [\[2\]](#page-10-4) are also valid for this

<span id="page-10-3"></span>[1] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-10-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

The constraints and assumptions of [TtcanIf](#page-9-0) are the same as for [CanIf](#page-8-3) [\[2\]](#page-10-4).

12 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-2"></span>**5.1.1 AUTOSAR Operating System**

[TTCAN Controller](#page-8-8).

specific. Refer to [Section](#page-15-0) [7.4.](#page-15-0)

<span id="page-12-3"></span>**5.1.2 AUTOSAR L-SDU Router**

<span id="page-12-4"></span>**5.1.3 Upper Protocol Layers**

BSW module.

[8.6\)](#page-44-1).

<span id="page-12-5"></span>**5.1.4 TTCAN Driver**

resented by the [LSduR](#page-8-1), [CanNm](#page-9-3), [CanSM](#page-9-4), and [EcuM](#page-8-14).

<span id="page-12-1"></span>**5.1 Additional TTCAN specific dependencies to other modules**

cies described in the referenced [CanIf](#page-8-3) [\[2\]](#page-10-4) also apply for [TtcanIf](#page-9-0).

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are additional required by [TtcanIf](#page-9-0) from other modules. The dependen-

It's possible to use dedicated [Job List Execution Functions](#page-8-11) ([JLEF](#page-8-11)) for each

Whether the optional [JLEF](#page-8-11) runs in a task concept or in an [ISR](#page-8-12) is implementation

Additional to the data access through [CanIf](#page-8-3), as described in [\[2\]](#page-10-4), [TtcanIf](#page-9-0) can call a [JLEF](#page-8-11) synchronously to the [TTCAN Local Time](#page-8-13). This shall ensure the request for data to be sent occur synchronously to the [TTCAN Local Time](#page-8-13). Within the [JLEF](#page-8-11) [TtcanIf](#page-9-0) calls the callback function LSduR\_TTCanIfTriggerTransmit() of [L-](#page-8-1) [-SDU Router](#page-8-1) in order to start the copy operation of PDU data. Additionally the [JLEF](#page-8-11) can be used to read out received data synchronoulsy to the [TTCAN Local Time](#page-8-13).

Inside the AUTOSAR BSW architecture the [Upper Layers](#page-9-2) ([UL](#page-9-2)) of [TtcanIf](#page-9-0) are rep-

If the respective upper layer BSW module does not operate synchronously to the [TTCAN Local Time](#page-8-13), all occurrences are asynchronous to the code execution of this

[TtcanIf](#page-9-0) provides additional notification services used by [TtcanDrv](#page-8-2) (refer to [Section](#page-44-1)

13 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-5"></span>**[SRS\_Can\_01121]** CAN Interface shall be the interface

<span id="page-13-6"></span>**[SRS\_Can\_01131]** The CAN Interface module shall

in parallel

<span id="page-13-2"></span>**[SRS\_TtCan\_41011]** If a Job List is available (see SRS\_Tt

<span id="page-13-4"></span>**[SRS\_TtCan\_41013]** An occurred severe error (S3) shall

**Requirement Description Satisfied by**

layer between the underlying CAN Driver(s) and CAN transceiver Driver(s) and Upper Layers

provide the possibility to have polling and callback notification mechanism

Can\_41010) it shall be executed by a separate Job List Execution Function.

be processed as a BusOff (see SRS\_

Can\_01029 of CAN SRS)

<span id="page-13-1"></span>**[SRS\_TtCan\_41010]** A Job List shall be configurable. [\[SWS\\_TtCanIf\\_00002\]](#page-14-4) [\[SWS\\_TtCanIf\\_00141\]](#page-17-1)

**Table 6.1: Requirements Tracing**

14 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-13-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_TtCanIf\\_00007\]](#page-15-1) [\[SWS\\_TtCanIf\\_00008\]](#page-19-3)

[\[SWS\\_TtCanIf\\_00145\]](#page-16-0)

[\[SWS\\_TtCanIf\\_00143\]](#page-15-2)

[\[SWS\\_TtCanIf\\_00145\]](#page-16-0)

[\[SWS\\_TtCanIf\\_00122\]](#page-46-1)

[\[SWS\\_TtCanIf\\_00065\]](#page-25-3) [\[SWS\\_TtCanIf\\_00067\]](#page-27-1) [\[SWS\\_TtCanIf\\_00069\]](#page-28-1) [\[SWS\\_TtCanIf\\_00070\]](#page-29-1) [\[SWS\\_TtCanIf\\_00072\]](#page-30-1) [\[SWS\\_TtCanIf\\_00073\]](#page-31-1) [\[SWS\\_TtCanIf\\_00074\]](#page-32-1) [\[SWS\\_TtCanIf\\_00075\]](#page-33-1) [\[SWS\\_TtCanIf\\_00076\]](#page-34-1) [\[SWS\\_TtCanIf\\_00077\]](#page-35-2) [\[SWS\\_TtCanIf\\_00080\]](#page-37-1) [\[SWS\\_TtCanIf\\_00082\]](#page-38-1) [\[SWS\\_TtCanIf\\_00083\]](#page-39-1) [\[SWS\\_TtCanIf\\_00084\]](#page-40-1) [\[SWS\\_TtCanIf\\_00085\]](#page-41-1) [\[SWS\\_TtCanIf\\_00086\]](#page-42-1) [\[SWS\\_TtCanIf\\_00087\]](#page-43-1) [\[SWS\\_TtCanIf\\_00101\]](#page-26-0) [\[SWS\\_TtCanIf\\_00102\]](#page-27-2) [\[SWS\\_TtCanIf\\_00103\]](#page-28-2) [\[SWS\\_TtCanIf\\_00104\]](#page-29-2) [\[SWS\\_TtCanIf\\_00105\]](#page-30-2) [\[SWS\\_TtCanIf\\_00106\]](#page-31-2) [\[SWS\\_TtCanIf\\_00107\]](#page-32-2) [\[SWS\\_TtCanIf\\_00108\]](#page-33-2) [\[SWS\\_TtCanIf\\_00109\]](#page-34-2) [\[SWS\\_TtCanIf\\_00110\]](#page-35-3) [\[SWS\\_TtCanIf\\_00112\]](#page-37-2) [\[SWS\\_TtCanIf\\_00113\]](#page-38-2) [\[SWS\\_TtCanIf\\_00114\]](#page-39-2) [\[SWS\\_TtCanIf\\_00115\]](#page-40-2) [\[SWS\\_TtCanIf\\_00116\]](#page-41-2) [\[SWS\\_TtCanIf\\_00117\]](#page-42-2) [\[SWS\\_TtCanIf\\_00119\]](#page-43-2)

[\[SWS\\_TtCanIf\\_00089\]](#page-44-3) [\[SWS\\_TtCanIf\\_00090\]](#page-45-1) [\[SWS\\_TtCanIf\\_00091\]](#page-47-2) [\[SWS\\_TtCanIf\\_00092\]](#page-47-3) [\[SWS\\_TtCanIf\\_00093\]](#page-48-1) [\[SWS\\_TtCanIf\\_00094\]](#page-49-3)

[\[SWS\\_TtCanIf\\_00004\]](#page-15-3) [\[SWS\\_TtCanIf\\_00006\]](#page-15-4) [\[SWS\\_TtCanIf\\_00007\]](#page-15-1) [\[SWS\\_TtCanIf\\_00032\]](#page-36-1) [\[SWS\\_TtCanIf\\_00033\]](#page-36-2) [\[SWS\\_TtCanIf\\_00079\]](#page-36-3)

[\[SWS\\_TtCanIf\\_00120\]](#page-18-3) [\[SWS\\_TtCanIf\\_00121\]](#page-18-4)

<span id="page-14-0"></span>**7 Functional specification**

Time-triggered CAN is a higher level protocol layer additional to the CAN protocol itself,

This functional specification only provide specifications, which are additional to the CAN stack, to realize the mode Time Triggered CAN (TTCAN). Nevertheless the im-

**Figure 7.1: Exemplary Startup of TTCAN**

A [TTCAN Job List](#page-8-15) is a list of [Communication Jobs](#page-8-16) sorted according to their re-

The [TTCAN Job List](#page-8-15) shall be used if a synchronized copy operation into the [Con](#page-8-8)[troller](#page-8-8) is required and/or a synchronized readout of the [Controller](#page-8-8) (optional feature) shall be realized. Otherwise the normal CAN procedure without a [Job List](#page-8-15) can

dThe Copy Operation into/from the [TTCAN Controller](#page-8-8) shall be scheduled within a

15 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

which remains unchanged within the time-triggered communication.

plementation shall provide the Standard CAN mode anyway.

<span id="page-14-2"></span>**7.2 TTCAN Interface State Machine**

[TtcanIf](#page-9-0) use the same states as [CanIf](#page-8-3).

<span id="page-14-3"></span>**7.3 TTCAN Job List**

spective execution start time.

<span id="page-14-4"></span>**[SWS\_TtCanIf\_00002]**

*Upstream requirements:* [SRS\\_TtCan\\_41010](#page-13-1)

be used.

[Job List](#page-8-15).c

<span id="page-14-1"></span>**7.1 General Functionality**

<span id="page-15-2"></span>**[SWS\_TtCanIf\_00143]**

<span id="page-15-3"></span>**[SWS\_TtCanIf\_00004]**

<span id="page-15-4"></span>**[SWS\_TtCanIf\_00006]**

<span id="page-15-1"></span>**[SWS\_TtCanIf\_00007]**

TUS\_FAILED) shall be called.c

c

*Upstream requirements:* [SRS\\_TtCan\\_41010](#page-13-1)

*Upstream requirements:* [SRS\\_TtCan\\_41011](#page-13-2)

time (i.e. at well-defined points in time).c

*Upstream requirements:* [SRS\\_TtCan\\_41011](#page-13-2)

The execution of [JLEF](#page-8-11) is implementation specific.

dThe API names of the JLEF shall obey the following pattern:

• [CanIf\\_TTJobListExec\\_0\(\)](#page-36-4) for Controller # 0

• [CanIf\\_TTJobListExec\\_1\(\)](#page-36-4) for Controller # 1

• [CanIf\\_TTJobListExec\\_2\(\)](#page-36-4) for Controller # 2

• [CanIf\\_TTJobListExec\\_3\(\)](#page-36-4) for Controller # 3

*Upstream requirements:* [SRS\\_TtCan\\_41011,](#page-13-2) [SRS\\_BSW\\_00337](#page-13-3)

• ... and so on, if more than 4 [Controllers](#page-8-8) are supported.

dIf the [JLEF](#page-8-11) lost synchronisation to the [Local Time](#page-8-13) of the [TTCAN Controller](#page-8-8) then the function Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STA-

16 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-15-0"></span>**7.4 TTCAN Job List Execution Function**

without the usage of a [Job List](#page-8-15).c

dFor each [Controller](#page-8-8) that is controlled by [TtcanIf](#page-9-0) one dedicated [Job List](#page-8-15) and one dedicated [JLEF](#page-8-11) shall be used. It's possible to mixture both variants, with and

Note for [\[SWS\\_TtCanIf\\_00143\]](#page-15-2): See [Section](#page-15-0) [7.4](#page-15-0) ["TTCAN Job List Execution Function"](#page-15-0).

dIf a [Job List](#page-8-15) is used, the [TTCAN Job List Execution Function](#page-8-11) ([JLEF](#page-8-11)) shall execute the [Communication Jobs](#page-8-16) of the [Job List](#page-8-15) synchronously to the Controller

<span id="page-16-0"></span>**[SWS\_TtCanIf\_00145]**

().

*Upstream requirements:* [SRS\\_TtCan\\_41011,](#page-13-2) [SRS\\_BSW\\_00337](#page-13-3)

Exemplary the JLEF performs the following steps:

• If the cycle time cannot be retrieved

EVENT\_STATUS\_FAILED)

• If it is false, continue with step 3.

lowing actions are performed:

STATUS\_FAILED)

(b) Terminate the execution of [JLEF](#page-8-11).

• Otherwise, the JLEF continues with step 2.

2. Check whether the JLEF was called by start of new Basic cycle.

**–** Otherwise terminate execution of [JLEF](#page-8-11).

dIf the [JLEF](#page-8-11) was executed successfully, then the function Dem\_SetEventStatus

1. Retrieve the cycle time of the Controller by calling Can\_TTGetControllerTime

• Otherwise check whether the next job is scheduled for this Basic cycle.

invoke the [JLEF](#page-8-11) again and terminate the execution of [JLEF](#page-8-11)

3. If the cycle Time delay compared to the job start time is larger than a maximum delay (configuration parameter [CanIfTTMaxIsrDelay](#page-57-1)), the execution of the [Job List](#page-8-15) is considered to be asynchronous to the local time and thus the fol-

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_-

(b) Add some 'safety margin' (i.e. some timespan which takes jitter into account)

(c) Search the [Job List](#page-8-15) for the subsequent job, i.e. that job with an invocation

(d) Search for the next [Job List](#page-8-15) entry, which is valid for the current [Basic](#page-8-17) [Cycle](#page-8-17). If the end of the [Job List](#page-8-15) is reached, wrap around to the next [Basic Cycle](#page-8-17) and continue the search for that respective [Basic Cycle](#page-8-17).

• Schedule next job, exemplary by using the time mark interrupt

17 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

time greater than the current [Local Time](#page-8-13) + safety margin.

(e) If the next job is scheduled for this [Basic Cycle](#page-8-17):

• Otherwise disable timer interrupt

(f) Terminate the execution of [JLEF](#page-8-11).

**–** If it is TRUE, set the interrupt timer to the next job's start time in order to

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_-

(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STATUS\_PASSED) shall be called.c

Otherwise, the [JLEF](#page-8-11) continues with step 4.

start time Otherwise disable timer interrupt

in the configured order.

TUS\_PASSED)

<span id="page-17-1"></span>**[SWS\_TtCanIf\_00141]**

specific.

mit().

8. Terminate the execution of [JLEF](#page-8-11).

Additional TTCAN specific requirements:

*Upstream requirements:* [SRS\\_TtCan\\_41010](#page-13-1)

<span id="page-17-0"></span>**7.5 Data communication via TTCAN**

4. Retrieve the sorted list of Communication Operations of the current Job pointed to by the current job pointer and execute the retrieved communication operations

5. Search for the next [Job List](#page-8-15) entry, which is valid for the current [Basic Cycle](#page-8-17). If the end of the [Job List](#page-8-15) is reached, wrap around to the next [Basic Cycle](#page-8-17)

6. If the next job is scheduled for this Basic cycle set the interrupt timer to this job's

7. Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STA-

TTCAN is a deterministic time driven communication system. Each datum that should be transmitted or received has to be scheduled [at system configuration time](#page-8-18).

A detailed description of Synchronization, Transmission Triggering, Reception Trigger-

dIf a [Job List](#page-8-15) is configured for a Tx L-PDU (see [CanIfTTJoblist](#page-56-1)), a function call of CanIf\_Transmit() (see *SWS\_CanIf\_00318*) shall not directly call Can\_Write (). The information that a call of CanIf\_Transmit() occurred has to be buffered

Note: The kind of buffering the information of [\[SWS\\_TtCanIf\\_00141\]](#page-17-1) is implementation

Rationale for [\[SWS\\_TtCanIf\\_00141\]](#page-17-1): A [Job List](#page-8-15) needs to be configured for [HW Ob](#page-8-19)[jects](#page-8-19) which transmit in *BasicCAN* mode, where one [HW Object](#page-8-19) can be used to serve different time slots within the TTCAN system matrix. In this case a [Job List](#page-8-15) has to take care, which message is available in the [HW Object](#page-8-19) at the correct time. A

The following is an [TtcanIf](#page-9-0) specific extension to LSduR\_TTCanIfTriggerTrans-

18 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

ing, Initialization and Failure handling can be found in [\[1,](#page-10-3) ISO 11898-4].

within [TtcanIf](#page-9-0) until the data is transmitted by the [Job List](#page-8-15).c

Can\_Write() call directly after CanIf\_Transmit() can violate this.

and continue the search for that respective [Basic Cycle](#page-8-17).

<span id="page-18-5"></span>**[SWS\_TtCanIf\_00144]** dIf during [JLEF](#page-8-11) LSduR\_TTCanIfTriggerTransmit() re-

Note for [\[SWS\\_TtCanIf\\_00144\]](#page-18-5): See [Figure](#page-52-2) [9.1.](#page-52-2) It shows only the case when LSduR\_-

Reason for [\[SWS\\_TtCanIf\\_00144\]](#page-18-5): It is possible that e.g. the PDU is not available in COM module. This may be due to a stopped PDU group in COM module. Caveats of LSduR\_TTCanIfTriggerTransmit(): This API service is called during the execu-

This chapter corresponds to the chapter "'CAN Controller mode"' of the [\[2,](#page-10-4) CAN Inter-

dIf a CanIf Controller mode state machine is either in state CAN\_CS\_STARTED, CAN\_- CS\_STOPPED or CAN\_CS\_SLEEP when function [CanIf\\_TTSevereError\(\)](#page-46-2) is called, then [CanIf](#page-8-3) shall call the function CanSM\_ControllerBusOff() for the CAN Net-

dIf a CanIf Controller mode state machine is in state CAN\_CS\_STARTED when the function [CanIf\\_TTSevereError\(ControllerId, CanIf\\_TTSevereError\)](#page-46-2) is called with parameter [ControllerId](#page-46-3) referencing that CanIf Controller mode state machine, then [CanIf](#page-8-3) shall call Can\_SetControllerMode(Controller, CAN\_- CS\_STOPPED) and [CanIf](#page-8-3) shall call CanSM\_ControllerBusOff(ControllerId)

These APIs are mapped to a BusOff API of [CanSM](#page-9-4), because, they indicate a severe error of the [TTCAN Controller](#page-8-8). The handling and recovery of such an error is equal

19 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

work assigned to parameter [Controller](#page-8-8) of [CanIf\\_TTSevereError\(\)](#page-46-2).c

turns E\_NOT\_OK, [TtcanIf](#page-9-0) shall not call Can\_Write() afterwards.c

TTCanIfTriggerTransmit() returns E\_OK.

tion of the [TTCAN JLEF](#page-8-11).

<span id="page-18-3"></span>**[SWS\_TtCanIf\_00120]**

<span id="page-18-4"></span>**[SWS\_TtCanIf\_00121]**

<span id="page-18-1"></span>**7.7 Error classification**

<span id="page-18-2"></span>**7.7.1 Development Errors**

There are no development errors.

face SWS].

of [CanSM](#page-9-4).c

to BusOff.

<span id="page-18-0"></span>**7.6 TTCAN Controller mode**

*Upstream requirements:* [SRS\\_TtCan\\_41013](#page-13-4)

*Upstream requirements:* [SRS\\_TtCan\\_41013](#page-13-4)

<span id="page-19-0"></span>**7.7.2 Runtime Errors**

There are no runtime errors.

<span id="page-19-1"></span>**7.7.3 Production Errors**

d

c

There are no production errors.

*Secondary Parameters:* -

<span id="page-19-2"></span>**7.7.4 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-13-3)

*Error Name:* [CANIF\\_TT\\_E\\_JLE\\_SYNC](#page-19-4) *Short Description:* Lost Synchronization

<span id="page-19-3"></span>**[SWS\_TtCanIf\_00008] Definition of Extended Production Errors**

<span id="page-19-4"></span>[Local Time](#page-8-13).

*Time Required:* depends on cause (e.g. [CanIfTTMaxIsrDelay](#page-57-1))

20 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

*Monitor Frequency:* continuous (see [\[SWS\\_TtCanIf\\_00007\]](#page-15-1))

*Long Description:* [Job List Execution Function](#page-8-11) lost synchronization to the [TTCAN](#page-8-13)

*Detection Criteria:* Fail If the [JLEF](#page-8-11) lost synchronization to the [Local Time](#page-8-13) of the [TTCAN](#page-8-8)

than a maximum delay

Pass [JLEF](#page-8-11) was executed without synchronization loss

[Controller](#page-8-8) (see [\[SWS\\_TtCanIf\\_00007\]](#page-15-1)), e.g.: • If the cycle time cannot be retrieved

• If the cycle time delay compared to the job start time is larger

<span id="page-20-0"></span>**8 API specification**

<span id="page-20-1"></span>**8.1 Imported types**

Can

Comtype

c

**Additional TTCAN specific imported types**

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

Note: PduIdType is missing as of ComStack\_Types.

**Additional TTCAN specific type definitions**

<span id="page-20-2"></span>**8.2 Type definitions**

In the following sections, the TTCAN specific APIs and types are described.

<span id="page-20-3"></span>**[SWS\_TtCanIf\_00124] Definition of imported datatypes of module CanIf** d

Ttcan.h Can\_TTErrorLevelEnumType Ttcan.h Can\_TTErrorLevelType

Ttcan.h Can\_TTMasterSlaveModeType Ttcan.h Can\_TTMasterStateType Ttcan.h Can\_TTSyncModeEnumType

Can\_GeneralTypes.h Can\_IdType

Ttcan.h Can\_TTTURType Ttcan.h Can\_TTTimeSourceType

Ttcan.h Can\_TTTimeType ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType

21 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-21-0"></span>**8.2.1 CanIf\_TTTimeType**

*Kind* Type *Derived from* uint16

*Available via* TtcanIf.h

c

*Range*

c

*Range*

<span id="page-21-5"></span>*Name* CanIf\_TTTimeType

<span id="page-21-1"></span>**8.2.2 CanIf\_TTMasterSlaveModeType**

*Name* CanIf\_TTMasterSlaveModeType

MASTER

MASTER

CANIF\_TT\_BACKUP\_

CANIF\_TT\_CURRENT\_

*Kind* Enumeration

*Description* Master-Slave Mode

<span id="page-21-2"></span>**8.2.3 CanIf\_TTSyncModeEnumType**

*Name* CanIf\_TTSyncModeEnumType

CANIF\_TT\_ SYNCHRONIZING

*Kind* Enumeration

*Description* Sync mode

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00059] Definition of datatype CanIf\_TTTimeType** d

*Description* 16 bit value representing time values of TTCAN, e.g. cycle, local or global time

**[SWS\_TtCanIf\_00096] Definition of datatype CanIf\_TTMasterSlaveModeType** d

CANIF\_TT\_MASTER\_OFF – Master-Slave Mode: Master off

CANIF\_TT\_SLAVE – Master-Slave Mode: Slave

**[SWS\_TtCanIf\_00097] Definition of datatype CanIf\_TTSyncModeEnumType** d

CANIF\_TT\_IN\_GAP – Sync mode: In\_Gap CANIF\_TT\_IN\_SCHEDULE – Sync mode: In\_Schedule CANIF\_TT\_SYNC\_OFF – Sync mode: Sync\_Off

5

22 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-21-3"></span>– Master-Slave Mode: Backup master

– Master-Slave Mode: Current master

<span id="page-21-4"></span>– Sync mode: Synchronizing

4

**[SWS\_TtCanIf\_00060] Definition of datatype CanIf\_TTMasterStateType** d

*Type* [CanIf\\_TTMasterSlaveModeType](#page-21-3)

*Comment* current value of ref trigger offset

*Type* [CanIf\\_TTSyncModeEnumType](#page-21-4)

*Description* Master state type including sync mode, master-slave mode and current ref trigger offset

**[SWS\_TtCanIf\_00098] Definition of datatype CanIf\_TTErrorLevelEnumType** d

<span id="page-22-2"></span>CANIF\_TT\_ERROR\_S0 – Error level S0: No Error CANIF\_TT\_ERROR\_S1 – Error level S1: Warning CANIF\_TT\_ERROR\_S2 – Error level S2: Error

CANIF\_TT\_ERROR\_S3 – Error level S3: Fatal Error

23 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

*Available via* TtcanIf.h

<span id="page-22-0"></span>**8.2.4 CanIf\_TTMasterStateType**

*Name* CanIf\_TTMasterStateType

<span id="page-22-3"></span>masterSlaveMode

refTriggerOffset

syncMode

<span id="page-22-1"></span>**8.2.5 CanIf\_TTErrorLevelEnumType**

*Name* CanIf\_TTErrorLevelEnumType

*Kind* Enumeration

*Description* Error level (S0-S3)

*Available via* TtcanIf.h

*Comment* –

*Comment* –

*Type* uint8

*Kind* Structure

*Available via* TtcanIf.h

*Elements*

c

*Range*

c

c

<span id="page-23-0"></span>**8.2.6 CanIf\_TTErrorLevelType**

*Name* CanIf\_TTErrorLevelType

<span id="page-23-2"></span>errorLevel

<span id="page-23-1"></span>**8.2.7 CanIf\_TTSevereErrorEnumType**

*Name* CanIf\_TTSevereErrorEnumType

ERROR

*Description* Event that causes a severe error

CANIF\_TT\_CONFIG\_

CANIF\_TT\_WATCH\_ TRIGGER\_REACHED

CANIF\_TT\_APPL\_ WATCHDOG

*Kind* Enumeration

*Available via* TtcanIf.h

maxMessageStatusCount *Type* uint8

minMessageStatusCount *Type* uint8

*Kind* Structure

*Available via* TtcanIf.h

*Elements*

c

*Range*

c

**[SWS\_TtCanIf\_00061] Definition of datatype CanIf\_TTErrorLevelType** d

*Type* [CanIf\\_TTErrorLevelEnumType](#page-22-2)

*Comment* Max value of message status count (0-7)

*Comment* Min value of message status count (0-7)

**[SWS\_TtCanIf\_00137] Definition of datatype CanIf\_TTSevereErrorEnumType** d

24 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-23-3"></span>– Event: see ISO11898-4

– Event: see ISO 11898-4

– Event: Watch Trigger reached

*Comment* Error Level (S0-S3)

*Description* TTCAN error level including min and max values of message status count

<span id="page-24-0"></span>**8.2.8 CanIf\_TTTimeSourceType**

*Name* CanIf\_TTTimeSourceType

*Description* Time source of time values in TTCAN

*Kind* Enumeration

*Available via* TtcanIf.h

<span id="page-24-1"></span>**8.2.9 CanIf\_TTEventEnumType**

*Name* CanIf\_TTEventEnumType

CANIF\_TT\_ERROR\_ LEVEL\_CHANGED

TRIGGER

CANIF\_TT\_TX\_ OVERFLOW

CANIF\_TT\_TX\_ UNDERFLOW

*Description* Event that causes a Timing/Error IRQ

CANIF\_TT\_INIT\_WATCH\_

*Kind* Enumeration

*Available via* TtcanIf.h

*Range*

c

*Range*

c

**[SWS\_TtCanIf\_00063] Definition of datatype CanIf\_TTTimeSourceType** d

**[SWS\_TtCanIf\_00099] Definition of datatype CanIf\_TTEventEnumType** d

CANIF\_TT\_NO\_ERROR – No error

CANIF\_TT\_SYNC\_FAILED – Event: Sync failed

25 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-24-3"></span>CANIF\_TT\_CYCLE\_TIME – Time source: Cycle Time CANIF\_TT\_GLOBAL\_TIME – Time source: Global Time CANIF\_TT\_LOCAL\_TIME – Time source: Local Time

CANIF\_TT\_UNDEFINED – Time source: Undefined

<span id="page-24-2"></span>– Event: Error Level changed

– Event: Tx Overflow

– Event: Tx Underflow

– Event: Init Watch Trigger reached

<span id="page-25-0"></span>**8.2.10 CanIf\_TTTimingErrorIRQType**

*Name* CanIf\_TTTimingErrorIRQType

<span id="page-25-8"></span>errorLevel

event

*Kind* Structure

*Available via* TtcanIf.h

<span id="page-25-1"></span>**8.3 Function definitions**

<span id="page-25-2"></span>**8.3.1 CanIf\_TTGetControllerTime**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetControllerTime

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGetControllerTime ( uint8 ControllerId,

uint8\* CanIf\_TTCycleCount

**Additional TTCAN specific function definitions**

*Elements*

c

d

**[SWS\_TtCanIf\_00064] Definition of datatype CanIf\_TTTimingErrorIRQType** d

*Type* [CanIf\\_TTErrorLevelType](#page-23-2) *Comment* Current error level

*Type* [CanIf\\_TTEventEnumType](#page-24-2)

*Comment* Event that caused the IRQ

*Description* Combines all events that are reported by CanIf\_TTTimingError (event indication and error level)

<span id="page-25-3"></span>**[SWS\_TtCanIf\_00065] Definition of API function CanIf\_TTGetControllerTime**

<span id="page-25-4"></span>[CanIf\\_TTTimeType\\*](#page-21-5) CanIf\_TTGlobalTime, [CanIf\\_TTTimeType\\*](#page-21-5) CanIf\_TTLocalTime, [CanIf\\_TTTimeType\\*](#page-21-5) CanIf\_TTCycleTime,

*Parameters (in)* ControllerId Controller from which the time information shall be retrieved

<span id="page-25-6"></span><span id="page-25-5"></span>CanIf\_TTGlobalTime Address to store return value: Global time CanIf\_TTLocalTime Address to store return value: Local time

<span id="page-25-7"></span>CanIf\_TTCycleTime Address to store return value: Cycle time 5

26 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-26-1"></span>4

*Description* Gets the current values for the global, local and cycle time and the cycle count of the controller

dThe function [CanIf\\_TTGetControllerTime\(\)](#page-25-4) shall call Can\_TTGetControllerTime(Controller, Can\_TTGlobalTime, CanTTLocalTime, Can\_-

<span id="page-26-2"></span>**[SWS\_TtCanIf\_00010]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetController-](#page-25-4)[Time\(\)](#page-25-4) has an invalid value and if development error detection is enabled (see Can-IfDevErrorDetect), the function [CanIf\\_TTGetControllerTime\(\)](#page-25-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportEr-

**[SWS\_TtCanIf\_00011]** dCaveats of [CanIf\\_TTGetControllerTime\(\)](#page-25-4): [TtcanIf](#page-9-0)

**[SWS\_TtCanIf\_00066]** dIf development error detection for [TtcanIf](#page-9-0) is enabled: The function [CanIf\\_TTGetControllerTime\(\)](#page-25-4) shall raise the error CANIF\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if one of the parameter [CanIf\\_TTCycle-](#page-26-1)[Count](#page-26-1), [CanIf\\_TTGlobalTime](#page-25-5), [CanIf\\_TTLocalTime](#page-25-6) and [CanIf\\_TTCycleTime](#page-25-7)

27 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

*Return value* Std\_ReturnType E\_OK: Function successful

has to be initialized before this API service may be called.c

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

TTCycleTime, Can\_TTCycleCount).c

ror service of the DET module.c

is a NULL pointer.c

<span id="page-26-0"></span>**[SWS\_TtCanIf\_00101]**

c

CanIf\_TTCycleCount Address to store return value: Cycle count value

E\_NOT\_OK: Development error occurred

<span id="page-27-0"></span>**8.3.2 CanIf\_TTGetMasterState**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetMasterState

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

(Controller, Can\_TTMasterState).c

to be initialized before this API service may be called.c

<span id="page-27-2"></span>**[SWS\_TtCanIf\_00102]**

vice of the DET module.c

NULL pointer.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTGetMasterState ( uint8 ControllerId,

<span id="page-27-1"></span>**[SWS\_TtCanIf\_00067] Definition of API function CanIf\_TTGetMasterState**

<span id="page-27-3"></span>[CanIf\\_TTMasterStateType\\*](#page-22-3) CanIf\_TTMasterState

<span id="page-27-4"></span>controller

*Description* Gets the master state. The master state includes the sync mode (sync\_off, synchronizing, in\_

dThe function [CanIf\\_TTGetMasterState\(\)](#page-27-3) shall call Can\_TTGetMasterState

<span id="page-27-5"></span>**[SWS\_TtCanIf\_00012]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetMasterState](#page-27-3) [\(\)](#page-27-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTGetMasterState\(\)](#page-27-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError ser-

**[SWS\_TtCanIf\_00013]** dCaveats of [CanIf\\_TTGetMasterState\(\)](#page-27-3): [TtcanIf](#page-9-0) has

**[SWS\_TtCanIf\_00068]** dIf development error detection for [TtcanIf](#page-9-0) is enabled: The function [CanIf\\_TTGetMasterState\(\)](#page-27-3) shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter [CanIf\\_TTMasterState](#page-27-4) is a

28 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master)

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Parameters (out)* CanIf\_TTMasterState Address to store return value: Master state

and the current value for ref trigger offset.

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-28-0"></span>**8.3.3 CanIf\_TTGetNTUActual**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetNTUActual

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

be initialized before this API service may be called.c

troller, Can\_TTTURAct).c

<span id="page-28-2"></span>**[SWS\_TtCanIf\_00103]**

the DET module.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTGetNTUActual (

<span id="page-28-3"></span>uint8 ControllerId, float32 CanIf\_TTNTUAct

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-28-1"></span>**[SWS\_TtCanIf\_00069] Definition of API function CanIf\_TTGetNTUActual**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

in microseconds

E\_NOT\_OK: Development error occurred

*Parameters (out)* CanIf\_TTNTUAct Address to store return value: Actual value of NTU. Value is given

*Description* Gets the actual value of NTU (network time unit). Together with the local oscillator period, the actual value of NTU can be derived from the actual value of TUR.

dThe function [CanIf\\_TTGetNTUActual\(\)](#page-28-3) shall call Can\_TTGetNTUActual(Con-

<span id="page-28-4"></span>**[SWS\_TtCanIf\_00014]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetNTUActual\(\)](#page-28-3) has an invalid value and if development error detection is enabled (see CanIfDev-ErrorDetect), the function [CanIf\\_TTGetNTUActual\(\)](#page-28-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00015]** dCaveats of [CanIf\\_TTGetNTUActual\(\)](#page-28-3): [TtcanIf](#page-9-0) has to

29 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-29-0"></span>**8.3.4 CanIf\_TTGetErrorLevel**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetErrorLevel

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

(Controller, Can\_TTErrorLevel).c

be initialized before this API service may be called.c

<span id="page-29-2"></span>**[SWS\_TtCanIf\_00104]**

the DET module.c

pointer.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTGetErrorLevel ( uint8 ControllerId,

<span id="page-29-1"></span>**[SWS\_TtCanIf\_00070] Definition of API function CanIf\_TTGetErrorLevel**

<span id="page-29-3"></span>[CanIf\\_TTErrorLevelType\\*](#page-23-2) CanIf\_TTErrorLevel

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Gets the error level. This includes the severity of the error level (S0-S3) and the minimum and

dThe function [CanIf\\_TTGetErrorLevel\(\)](#page-29-3) shall call Can\_TTGetErrorLevel

<span id="page-29-5"></span>**[SWS\_TtCanIf\_00016]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetErrorLevel\(\)](#page-29-3) has an invalid value and if development error detection is enabled (see CanIfDev-ErrorDetect), the function [CanIf\\_TTGetErrorLevel\(\)](#page-29-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00017]** dCaveats of [CanIf\\_TTGetErrorLevel\(\)](#page-29-3): [TtcanIf](#page-9-0) has to

**[SWS\_TtCanIf\_00071]** dIf development error detection for [TtcanIf](#page-9-0) is enabled: The function [CanIf\\_TTGetErrorLevel\(\)](#page-29-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter [CanIf\\_TTErrorLevel](#page-29-4) is a NULL

30 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

*Parameters (out)* CanIf\_TTErrorLevel Address to store return value: Error level

maximum value of the message status count.

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-29-4"></span>controller from which the error level shall be retrieved

E\_NOT\_OK: Development error occurred

<span id="page-30-0"></span>**8.3.5 CanIf\_TTSetNextIsGap**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTSetNextIsGap

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-30-2"></span>**[SWS\_TtCanIf\_00105]**

troller).c

the DET module.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-3"></span>)

*Description* Sets the "Next\_is\_Gap" bit.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

be initialized before this API service may be called.c

*Syntax* Std\_ReturnType CanIf\_TTSetNextIsGap ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-30-1"></span>**[SWS\_TtCanIf\_00072] Definition of API function CanIf\_TTSetNextIsGap**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

dThe function [CanIf\\_TTSetNextIsGap\(\)](#page-30-3) shall call Can\_TTSetNextIsGap(Con-

<span id="page-30-4"></span>**[SWS\_TtCanIf\_00018]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetNextIsGap\(\)](#page-30-3) has an invalid value and if development error detection is enabled (see CanIfDev-ErrorDetect), the function [CanIf\\_TTSetNextIsGap\(\)](#page-30-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00019]** dCaveats of [CanIf\\_TTSetNextIsGap\(\)](#page-30-3): [TtcanIf](#page-9-0) has to

31 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-31-0"></span>**8.3.6 CanIf\_TTSetEndOfGap**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTSetEndOfGap

*Description* Signals the end of a gap.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

initialized before this API service may be called.c

*Service ID [hex]* 0x38

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-31-2"></span>**[SWS\_TtCanIf\_00106]**

troller).c

the DET module.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTSetEndOfGap (

<span id="page-31-3"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-31-1"></span>**[SWS\_TtCanIf\_00073] Definition of API function CanIf\_TTSetEndOfGap**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

dThe function [CanIf\\_TTSetEndOfGap\(\)](#page-31-3) shall call Can\_TTSetNextIsGap(Con-

<span id="page-31-4"></span>**[SWS\_TtCanIf\_00020]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetEndOfGap\(\)](#page-31-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTSetEndOfGap\(\)](#page-31-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00021]** dCaveats of [CanIf\\_TTSetEndOfGap\(\)](#page-31-3): [TtcanIf](#page-9-0) has to be

32 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-32-0"></span>**8.3.7 CanIf\_TTSetTimeCommand**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTSetTimeCommand

)

preset"

to be initialized before this API service may be called.c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-32-2"></span>**[SWS\_TtCanIf\_00107]**

vice of the DET module.c

(Controller).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTSetTimeCommand ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

d

c

<span id="page-32-1"></span>**[SWS\_TtCanIf\_00074] Definition of API function CanIf\_TTSetTimeCommand**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Adjusts the global time at the beginning of the next basic cycle by the amount of "global time

dThe function [CanIf\\_TTSetTimeCommand\(\)](#page-32-3) shall call Can\_TTSetTimeCommand

<span id="page-32-4"></span>**[SWS\_TtCanIf\_00022]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeCommand](#page-32-3) [\(\)](#page-32-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTSetTimeCommand\(\)](#page-32-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError ser-

**[SWS\_TtCanIf\_00023]** dCaveats of [CanIf\\_TTSetTimeCommand\(\)](#page-32-3): [TtcanIf](#page-9-0) has

33 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-32-3"></span>controller

E\_NOT\_OK: Development error occurred

<span id="page-33-0"></span>**8.3.8 CanIf\_TTGlobalTimePreset**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGlobalTimePreset

)

Preset

*Description* Sets the value of "global time preset".

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

ror service of the DET module.c

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-33-2"></span>**[SWS\_TtCanIf\_00108]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGlobalTimePreset ( uint8 ControllerId,

CanIf\_TTGlobalTime

*Return value* Std\_ReturnType E\_OK: Function successful

reset(Controller, Can\_TTGlobalTimePreset).c

has to be initialized before this API service may be called.c

d

c

<span id="page-33-1"></span>**[SWS\_TtCanIf\_00075] Definition of API function CanIf\_TTGlobalTimePreset**

<span id="page-33-3"></span>[CanIf\\_TTTimeType](#page-21-5) CanIf\_TTGlobalTimePreset

controller

dThe function [CanIf\\_TTGlobalTimePreset\(\)](#page-33-3) shall call Can\_TTGlobalTimeP-

<span id="page-33-4"></span>**[SWS\_TtCanIf\_00024]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGlobalTimePre](#page-33-3)[set\(\)](#page-33-3) has an invalid value and if development error detection is enabled (see Can-IfDevErrorDetect), the function [CanIf\\_TTGlobalTimePreset\(\)](#page-33-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportEr-

**[SWS\_TtCanIf\_00025]** dCaveats of [CanIf\\_TTGlobalTimePreset\(\)](#page-33-3): [TtcanIf](#page-9-0)

34 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

New value for "global time preset"

E\_NOT\_OK: Development error occurred

<span id="page-34-0"></span>**8.3.9 CanIf\_TTSetExtClockSyncCommand**

*Service Name* CanIf\_TTSetExtClockSyncCommand

)

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

tExtClockSyncCommand(Controller).c

to the Det\_ReportError service of the DET module.c

<span id="page-34-2"></span>**[SWS\_TtCanIf\_00109]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTSetExtClockSyncCommand ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

**mand**

d

c

<span id="page-34-1"></span>**[SWS\_TtCanIf\_00076] Definition of API function CanIf\_TTSetExtClockSyncCom-**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Adjusts the NTU (network time unit) according to the value given by "NTU adjust". Together

dThe function [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-34-3) shall call Can\_TTSe-

<span id="page-34-4"></span>**[SWS\_TtCanIf\_00026]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSe](#page-34-3)[tExtClockSyncCommand\(\)](#page-34-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTSetExtClockSync-](#page-34-3)[Command\(\)](#page-34-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID

**[SWS\_TtCanIf\_00027]** dCaveats of [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-34-3):

35 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

[TtcanIf](#page-9-0) has to be initialized before this API service may be called.c

<span id="page-34-3"></span>controller

with the local oscillator period, "TUR adjust" can be derived from "NTU adjust".

E\_NOT\_OK: Development error occurred

<span id="page-35-0"></span>**8.3.10 CanIf\_TTSetNTUAdjust**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTSetNTUAdjust

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

be initialized before this API service may be called.c

**Additional optional TTCAN specific function definitions**

<span id="page-35-1"></span>**8.4 Optional Function definitions**

troller, Can\_TTNTUAdjust).c

<span id="page-35-3"></span>**[SWS\_TtCanIf\_00110]**

the DET module.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTSetNTUAdjust (

<span id="page-35-4"></span>uint8 ControllerId, float32 CanIf\_TTNTUAdjust

*Return value* Std\_ReturnType E\_OK: Function successful

derived from "NTU adjust".

<span id="page-35-2"></span>**[SWS\_TtCanIf\_00077] Definition of API function CanIf\_TTSetNTUAdjust**

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

CanIf\_TTNTUAdjust New value for "NTU adjust". Value is given in microseconds.

E\_NOT\_OK: Development error occurred

controller

*Description* Sets the value of "NTU adjust". Together with the local oscillator period, "TUR adjust" can be

dThe function [CanIf\\_TTSetNTUAdjust\(\)](#page-35-4) shall call Can\_TTSetNTUAdjust(Con-

<span id="page-35-5"></span>**[SWS\_TtCanIf\_00028]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetNTUAdjust\(\)](#page-35-4) has an invalid value and if development error detection is enabled (see CanIfDev-ErrorDetect), the function [CanIf\\_TTSetNTUAdjust\(\)](#page-35-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00029]** dCaveats of [CanIf\\_TTSetNTUAdjust\(\)](#page-35-4): [TtcanIf](#page-9-0) has to

36 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-36-0"></span>**8.4.1 CanIf\_TTJobListExec\_<Controller>**

*Upstream requirements:* [SRS\\_TtCan\\_41011](#page-13-2)

*Service Name* CanIf\_TTJobListExec\_<Controller>

<span id="page-36-4"></span>void )

*Syntax* void CanIf\_TTJobListExec\_<Controller> (

*Description* Processes the job list of the TTCAN controller <Controller>.

shall contain the index of the respective [TTCAN Controller](#page-8-8).c

[TtcanIf](#page-9-0) has to be initialized before this API service may be called.c

**Exec\_<Controller>**

*Service ID [hex]* 0x66

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_TtCan\\_41011](#page-13-2)

*Upstream requirements:* [SRS\\_TtCan\\_41011](#page-13-2)

[TTCAN Controller](#page-8-8), which use a [Job List](#page-8-15).c

<span id="page-36-1"></span>**[SWS\_TtCanIf\_00032]**

<span id="page-36-2"></span>**[SWS\_TtCanIf\_00033]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

<span id="page-36-3"></span>**[SWS\_TtCanIf\_00079] Definition of API function CanIf\_TTJobList**

dThe function [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-36-4) shall exist once per

dThe function name of each instance of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-36-4)

**[SWS\_TtCanIf\_00034]** dCaveats of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-36-4):

For each [TTCAN Controller](#page-8-8) (identified by index Controller), the execution of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-36-4) can either run in a regular OS task or it

37 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

is registered in the [AUTOSAR OS](#page-8-20) as [ISR](#page-8-12), triggered by the [TTCAN Controller](#page-8-8).

<span id="page-37-0"></span>**8.4.2 CanIf\_TTGetSyncQuality**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetSyncQuality

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* TtcanIf.h

<span id="page-37-2"></span>**[SWS\_TtCanIf\_00112]**

vice of the DET module.c

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTGetSyncQuality ( uint8 ControllerId,

CanIf\_TTGlobalTime

to be initialized before this API service may be called.c

and [CanIf\\_TTGlobalTimePhase](#page-37-5) is a NULL pointer.c

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-37-5"></span>Phase

*Description* Gets the synchronization quality.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

<span id="page-37-1"></span>**[SWS\_TtCanIf\_00080] Definition of API function CanIf\_TTGetSyncQuality**

<span id="page-37-3"></span>boolean\* CanIf\_TTClockSpeed, boolean\* CanIf\_TTGlobalTimePhase

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

dThe function [CanIf\\_TTGetSyncQuality\(\)](#page-37-3) shall call Can\_TTGetSyncQuality

<span id="page-37-6"></span>**[SWS\_TtCanIf\_00035]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetSyncQuality](#page-37-3) [\(\)](#page-37-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTGetSyncQuality\(\)](#page-37-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError ser-

**[SWS\_TtCanIf\_00036]** dCaveats of [CanIf\\_TTGetSyncQuality\(\)](#page-37-3): [TtcanIf](#page-9-0) has

<span id="page-37-7"></span>**[SWS\_TtCanIf\_00081]** dIf development error detection for [TtcanIf](#page-9-0) is enabled: The function [CanIf\\_TTGetSyncQuality\(\)](#page-37-3) shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if one of the parameter [CanIf\\_TTClockSpeed](#page-37-4)

38 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

(Controller, Can\_TTClockSpeed, Can\_TTGlobalTimePhase).c

CanIf\_TTClockSpeed Address to store return value: True if the synchronization

phase with the time master.

E\_NOT\_OK: Development error occurred

<span id="page-37-4"></span>deviation is smaller than the "Synchronization deviation limit"

Address to store return value: True if the the global time is in

<span id="page-38-0"></span>**8.4.3 CanIf\_TTSetTimeMark**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTSetTimeMark

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

<span id="page-38-2"></span>**[SWS\_TtCanIf\_00113]**

the DET module.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTSetTimeMark (

<span id="page-38-3"></span>uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

troller, Can\_TTTimeMark, Can\_TTTimeSource).c

initialized before this API service may be called.c

*Description* Sets a new value for the time mark for the given time source.

<span id="page-38-1"></span>**[SWS\_TtCanIf\_00082] Definition of API function CanIf\_TTSetTimeMark**

[CanIf\\_TTTimeType](#page-21-5) CanIf\_TTTimeMark, [CanIf\\_TTTimeSourceType](#page-24-3) CanIf\_TTTimeSource

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

E\_NOT\_OK: Development error occurred

CanIf\_TTTimeSource Defines the time source for the time mark to be set.

controller CanIf\_TTTimeMark Gives the value of the time mark to be set.

dThe function [CanIf\\_TTSetTimeMark\(\)](#page-38-3) shall call Can\_TTSetTimeMark(Con-

<span id="page-38-4"></span>**[SWS\_TtCanIf\_00037]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeMark\(\)](#page-38-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTSetTimeMark\(\)](#page-38-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00038]** dCaveats of [CanIf\\_TTSetTimeMark\(\)](#page-38-3): [TtcanIf](#page-9-0) has to be

39 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-39-0"></span>**8.4.4 CanIf\_TTCancelTimeMark**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTCancelTimeMark

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-39-2"></span>**[SWS\_TtCanIf\_00114]**

vice of the DET module.c

(Controller).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Cancels the time mark.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

<span id="page-39-3"></span>)

*Syntax* Std\_ReturnType CanIf\_TTCancelTimeMark ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

to be initialized before this API service may be called.c

<span id="page-39-1"></span>**[SWS\_TtCanIf\_00083] Definition of API function CanIf\_TTCancelTimeMark**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

dThe function [CanIf\\_TTCancelTimeMark\(\)](#page-39-3) shall call Can\_TTCancelTimeMark

<span id="page-39-4"></span>**[SWS\_TtCanIf\_00039]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTCancelTimeMark](#page-39-3) [\(\)](#page-39-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTCancelTimeMark\(\)](#page-39-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError ser-

**[SWS\_TtCanIf\_00040]** dCaveats of [CanIf\\_TTCancelTimeMark\(\)](#page-39-3): [TtcanIf](#page-9-0) has

40 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-40-0"></span>**8.4.5 CanIf\_TTAckTimeMark**

d

c

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTAckTimeMark

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

initialized before this API service may be called.c

<span id="page-40-2"></span>**[SWS\_TtCanIf\_00115]**

troller).c

the DET module.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_TTAckTimeMark (

<span id="page-40-3"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

<span id="page-40-1"></span>**[SWS\_TtCanIf\_00084] Definition of API function CanIf\_TTAckTimeMark**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Acknowledges the time mark interrupt by resetting the flag in the interrupt vector register.

dThe function [CanIf\\_TTAckTimeMark\(\)](#page-40-3) shall call Can\_TTAckTimeMark(Con-

<span id="page-40-4"></span>**[SWS\_TtCanIf\_00041]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTAckTimeMark\(\)](#page-40-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTAckTimeMark\(\)](#page-40-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

**[SWS\_TtCanIf\_00042]** dCaveats of [CanIf\\_TTAckTimeMark\(\)](#page-40-3): [TtcanIf](#page-9-0) has to be

41 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

controller

E\_NOT\_OK: Development error occurred

<span id="page-41-0"></span>**8.4.6 CanIf\_TTEnableTimeMarkIRQ**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTEnableTimeMarkIRQ

)

*Description* Enables the time mark interrupt.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

Det\_ReportError service of the DET module.c

has to be initialized before this API service may be called.c

TimeMarkIRQ(Controller).c

*Service ID [hex]* 0x63

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-41-2"></span>**[SWS\_TtCanIf\_00116]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTEnableTimeMarkIRQ ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

d

c

<span id="page-41-1"></span>**[SWS\_TtCanIf\_00085] Definition of API function CanIf\_TTEnableTimeMarkIRQ**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-41-3"></span>controller

dThe function [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-41-3) shall call Can\_TTEnable-

<span id="page-41-4"></span>**[SWS\_TtCanIf\_00043]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTEnable-](#page-41-3)[TimeMarkIRQ\(\)](#page-41-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-41-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the

**[SWS\_TtCanIf\_00044]** dCaveats of [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-41-3): [TtcanIf](#page-9-0)

42 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-42-0"></span>**8.4.7 CanIf\_TTDisableTimeMarkIRQ**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTDisableTimeMarkIRQ

)

*Description* Disables the time mark interrupt.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

Det\_ReportError service of the DET module.c

has to be initialized before this API service may be called.c

TimeMarkIRQ(Controller).c

*Service ID [hex]* 0x64

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-42-2"></span>**[SWS\_TtCanIf\_00117]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTDisableTimeMarkIRQ ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

d

c

<span id="page-42-1"></span>**[SWS\_TtCanIf\_00086] Definition of API function CanIf\_TTDisableTimeMarkIRQ**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-42-3"></span>controller

dThe function [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-42-3) shall call Can\_TTDisable-

<span id="page-42-4"></span>**[SWS\_TtCanIf\_00045]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTDisable-](#page-42-3)[TimeMarkIRQ\(\)](#page-42-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTDisableTimeMarkIRQ](#page-42-3) [\(\)](#page-42-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the

**[SWS\_TtCanIf\_00046]** dCaveats of [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-42-3): [TtcanIf](#page-9-0)

43 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-43-0"></span>**8.4.8 CanIf\_TTGetTimeMarkIRQStatus**

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

*Service Name* CanIf\_TTGetTimeMarkIRQStatus

)

*Service ID [hex]* 0x65

*Parameters (inout)* None

*Available via* TtcanIf.h

<span id="page-43-2"></span>**[SWS\_TtCanIf\_00119]**

is a NULL pointer.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGetTimeMarkIRQStatus ( uint8 ControllerId, boolean\* CanIf\_TTIRQStatus

*Return value* Std\_ReturnType E\_OK: Function successful

TimeMarkIRQStatus(Controller, Can\_TTIRQStatus).c

the Det\_ReportError service of the DET module.c

*Description* Gets the IRQ status of the time mark.

*Upstream requirements:* [SRS\\_Can\\_01121](#page-13-5)

d

c

<span id="page-43-1"></span>**[SWS\_TtCanIf\_00087] Definition of API function CanIf\_TTGetTimeMarkIRQStatus**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-43-4"></span><span id="page-43-3"></span>controller

E\_NOT\_OK: Development error occurred

*Parameters (out)* CanIf\_TTIRQStatus Address to store return value: True if the timer for the time mark is pending.

dThe function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-43-3) shall call Can\_TTGet-

<span id="page-43-5"></span>**[SWS\_TtCanIf\_00047]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGet-](#page-43-3)[TimeMarkIRQStatus\(\)](#page-43-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), the function [CanIf\\_TTGetTimeMarkIRQS](#page-43-3)[tatus\(\)](#page-43-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to

**[SWS\_TtCanIf\_00048]** dCaveats of [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-43-3):

<span id="page-43-6"></span>**[SWS\_TtCanIf\_00088]** dIf development error detection for [TtcanIf](#page-9-0) is enabled: The function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-43-3) shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter [CanIf\\_TTIRQStatus](#page-43-4)

44 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

[TtcanIf](#page-9-0) has to be initialized before this API service may be called.c

<span id="page-44-0"></span>**8.5 Scheduled Functions**

<span id="page-44-1"></span>**8.6 Callback Notifications**

<span id="page-44-2"></span>**8.6.1 CanIf\_TTApplWatchdogError**

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

*Service Name* CanIf\_TTApplWatchdogError

<span id="page-44-4"></span>)

*Service ID [hex]* 0x5b

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**ror**

d

c

**Additional TTCAN specific function definitions**

[TtcanIf](#page-9-0) has no additional scheduled functions.

This is a list of functions provided for other modules.

**Additional TTCAN specific callback notifications**

module either in context of a main function or an interrupt.

*Syntax* Std\_ReturnType CanIf\_TTApplWatchdogError ( uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Description* Reports an application watchdog error.

Det\_ReportError service of the DET module.c

The callback notification specified within this chapter will be called by the CAN Driver

<span id="page-44-3"></span>**[SWS\_TtCanIf\_00089] Definition of callback function CanIf\_TTApplWatchdogEr-**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

reported.

<span id="page-44-6"></span>**[SWS\_TtCanIf\_00050]** dIf parameter [ControllerId](#page-44-4) of [CanIf\\_TTApplWatch](#page-44-5)[dogError\(\)](#page-44-5) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTApplWatchdogError](#page-44-5) [\(\)](#page-44-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the

45 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-44-5"></span>controller for which the application watchdog error shall be

E\_NOT\_OK: Development error occurred

<span id="page-45-0"></span>**8.6.2 CanIf\_TTTimingError**

d

c

controller.

the DET module.c

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

*Service Name* CanIf\_TTTimingError

*Service ID [hex]* 0x5c

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Description* Reports one of the following errors:

*Syntax* Std\_ReturnType CanIf\_TTTimingError (

<span id="page-45-3"></span>uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

• Change of error level • Tx overflow / underflow • Synchronization failed • Init watch trigger

<span id="page-45-1"></span>**[SWS\_TtCanIf\_00090] Definition of callback function CanIf\_TTTimingError**

CanIf\_TTTimingErrorIRQ Type of timing error.

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S1 or S2 (see [\[1,](#page-10-3) ISO 11898-4]) have been detected in the corresponding

<span id="page-45-4"></span>**[SWS\_TtCanIf\_00051]** dIf parameter [ControllerId](#page-45-2) of [CanIf\\_TTTimingError\(\)](#page-45-3) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTTimingError\(\)](#page-45-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

46 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

[CanIf\\_TTTimingErrorIRQType](#page-25-8) CanIf\_TTTimingErrorIRQ

<span id="page-45-2"></span>ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller for which the timing error shall be reported.

E\_NOT\_OK: Development error occurred

<span id="page-46-0"></span>**8.6.3 CanIf\_TTSevereError**

d

c

controller.

the DET module.c

*Upstream requirements:* [SRS\\_TtCan\\_41013](#page-13-4)

*Syntax* void CanIf\_TTSevereError (

*Description* Reports one of the following errors:

• config error

)

<span id="page-46-2"></span>uint8 ControllerId,

• failed to serve appl. watchdog

• watch trigger reached

*Service Name* CanIf\_TTSevereError

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TtcanIf.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-46-1"></span>**[SWS\_TtCanIf\_00122] Definition of callback function CanIf\_TTSevereError**

CanIf\_TTSevereError type of severe error

[CanIf\\_TTSevereErrorEnumType](#page-23-3) CanIf\_TTSevereError

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S3 (severe error, see [\[1,](#page-10-3) ISO 11898-4]) has been detected in the corresponding

<span id="page-46-4"></span>**[SWS\_TtCanIf\_00123]** dIf parameter [ControllerId](#page-46-3) of [CanIf\\_TTSevereError\(\)](#page-46-2) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTSevereError\(\)](#page-46-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of

47 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-46-3"></span>ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller at which the severe error occured

<span id="page-47-0"></span>**8.6.4 CanIf\_TTGap**

d

c

d

module.c

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

*Syntax* Std\_ReturnType CanIf\_TTGap (

<span id="page-47-4"></span>)

*Description* Reports the occurrence of a gap.

<span id="page-47-5"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Service Name* CanIf\_TTGap

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x5d

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-47-1"></span>**8.6.5 CanIf\_TTStartOfCycle**

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

*Service Name* CanIf\_TTStartOfCycle

*Service ID [hex]* 0x5e

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType CanIf\_TTStartOfCycle (

<span id="page-47-6"></span>uint8 ControllerId, uint8 CanIf\_TTCycleCount

<span id="page-47-2"></span>**[SWS\_TtCanIf\_00091] Definition of callback function CanIf\_TTGap**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-47-7"></span>**[SWS\_TtCanIf\_00052]** dIf parameter [ControllerId](#page-47-4) of [CanIf\\_TTGap\(\)](#page-47-5) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTGap\(\)](#page-47-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

<span id="page-47-3"></span>**[SWS\_TtCanIf\_00092] Definition of callback function CanIf\_TTStartOfCycle**

5

48 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

controller for which the gap shall be reported.

E\_NOT\_OK: Development error occurred

4

<span id="page-48-5"></span>**[SWS\_TtCanIf\_00053]** dIf parameter [ControllerId](#page-48-2) of [CanIf\\_TTStartOfCycle](#page-47-6) [\(\)](#page-47-6) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTStartOfCycle\(\)](#page-47-6) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError ser-

<span id="page-48-1"></span>**[SWS\_TtCanIf\_00093] Definition of callback function CanIf\_TTTimeDisc**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-48-6"></span>**[SWS\_TtCanIf\_00054]** dIf parameter [ControllerId](#page-48-3) of [CanIf\\_TTTimeDisc\(\)](#page-48-4) has an invalid value and if development error detection is enabled (see CanIfDevEr-

49 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

*Return value* Std\_ReturnType E\_OK: Function successful

*Description* Reports the start of a basic cycle.

<span id="page-48-2"></span>ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

E\_NOT\_OK: Development error occurred

CanIf\_TTCycleCount Cycle count value for the cycle that is started

controller for which the start of cycle shall be reported.

controller for which the time discontinuity shall be reported.

E\_NOT\_OK: Development error occurred

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

vice of the DET module.c

<span id="page-48-0"></span>**8.6.6 CanIf\_TTTimeDisc**

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

<span id="page-48-3"></span>)

*Description* Reports a time discontinuity.

*Syntax* Std\_ReturnType CanIf\_TTTimeDisc (

<span id="page-48-4"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Service Name* CanIf\_TTTimeDisc

*Parameters (in)*

c

d

c

rorDetect), then the function [CanIf\\_TTTimeDisc\(\)](#page-48-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

<span id="page-49-3"></span>**[SWS\_TtCanIf\_00094] Definition of callback function CanIf\_TTMasterState**

<span id="page-49-5"></span>[CanIf\\_TTMasterStateType](#page-22-3) CanIf\_TTMasterState

<span id="page-49-6"></span>**[SWS\_TtCanIf\_00055]** dIf parameter [ControllerId](#page-49-4) of [CanIf\\_TTMasterStat](#page-49-5)[eChange\(\)](#page-49-5) has an invalid value and if development error detection is enabled (see CanIfDevErrorDetect), then the function [CanIf\\_TTMasterStateChange](#page-49-5) [\(\)](#page-49-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the

50 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-49-4"></span>ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

CanIf\_TTMasterState Master state including sync mode, master-slave mode and current ref trigger offset

E\_NOT\_OK: Development error occurred

controller for which the master state change shall be reported.

DET module.c

**Change**

d

c

<span id="page-49-0"></span>**8.6.7 CanIf\_TTMasterStateChange**

*Upstream requirements:* [SRS\\_Can\\_01131](#page-13-6)

*Service Name* CanIf\_TTMasterStateChange

)

*Service ID [hex]* 0x60

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-49-1"></span>**8.7 Expected interfaces**

<span id="page-49-2"></span>**8.7.1 Mandatory interfaces**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTMasterStateChange ( uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

Det\_ReportError service of the DET module.c

**Additional TTCAN specific mandatory interfaces**

*Description* Reports change of the master state between potential and current master.

cycle time and the cycle count of the controller

value of the message status count.

value for ref trigger offset.

TUR.

"NTU adjust".

from "NTU adjust".

changing PduInfoPtr.

error level (S0-S3) and the minimum and maximum

the sync mode (sync\_off, synchronizing, in\_gap, in\_ schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master) and the current

Together with the local oscillator period, the actual value of NTU can be derived from the actual value of

value given by "NTU adjust". Together with the local oscillator period, "TUR adjust" can be derived from

local oscillator period, "TUR adjust" can be derived

basic cycle by the amount of "global time preset"

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

In this chapter defines all interfaces, required from other modules are listed.

*API Function Header File Description*

**If** d

c

<span id="page-50-0"></span>**8.7.2 Optional Interfaces**

of the module.

**Additional TTCAN specific optional interfaces**

<span id="page-50-1"></span>**[SWS\_TtCanIf\_00056] Definition of mandatory interfaces required by module Can**

Can\_TTGetControllerTime Ttcan.h Gets the current values for the global, local and

Can\_TTGetErrorLevel Ttcan.h Gets the error level. This includes the severity of the

Can\_TTGetMasterState Ttcan.h Gets the master state. The master state includes

Can\_TTGetNTUActual Ttcan.h Gets the actual value of NTU (network time unit).

Can\_TTSetExtClockSyncCommand Ttcan.h Adjusts the NTU (network time unit) according to the

Can\_TTSetNTUAdjust Ttcan.h Sets the value of "NTU adjust". Together with the

Can\_TTSetTimeCommand Ttcan.h Adjusts the global time at the beginning of the next

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

LSduR\_TTCanIfTriggerTransmit (draft) LSduR\_TTCanIf.h Within this API, the upper layer module (called

This chapter defines all interfaces which are required to fulfill an optional functionality

51 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

Can\_TTGlobalTimePreset Ttcan.h Sets the value of "global time preset".

Can\_TTSetEndOfGap Ttcan.h Signals the end of a gap.

Can\_TTSetNextIsGap Ttcan.h Sets the "Next\_is\_Gap" bit.

the flag in the interrupt vector register.

the message in the requested HRH.

the pointer of the CanID, the DLC and the Data of

**[SWS\_TtCanIf\_00057] Definition of optional interfaces requested by module Can**

Can\_TTAckTimeMark Ttcan.h Acknowledges the time mark interrupt by resetting

Can\_TTReceive Ttcan.h Reads received data from the controller by returning

Can\_TTSetTimeMark Ttcan.h Sets a new value for the time mark for the given time

52 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

source.

*API Function Header File Description*

Can\_TTCancelTimeMark Ttcan.h Cancels the time mark.

Can\_TTDisableTimeMarkIRQ Ttcan.h Disables the time mark interrupt. Can\_TTEnableTimeMarkIRQ Ttcan.h Enables the time mark interrupt. Can\_TTGetSyncQuality Ttcan.h Gets the synchronization quality. Can\_TTGetTimeMarkIRQStatus Ttcan.h Gets the IRQ status of the time mark.

**If** d

c

«module» Can

 

Copy L-SDU into hardware buffer for transmission()

Set TtcanIf\_SduPtr to a temporary L-SDU buffer in the TtcanIf()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

<span id="page-52-0"></span>**9 Sequence diagrams**

**buffer access)**

Copy PDU to location \*TtcanIf\_SduPtr()

«module» LSduR

Interrupt Service Routine

CanIf\_Transmit()

LSduR\_TTCanIfTriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

CanIf\_Transmit(return, PduIdType, const PduInfoType\*)

CAN Interface.

The following sequence diagrams show the interactions of [TtcanIf](#page-9-0) additional to the

<span id="page-52-1"></span>**9.1 Transmission with JobList (TriggerTransmit with decoupled**

CanIf\_TTJobListExec\_<Controller>()

TtcanIf\_JobListExec\_<Controller>()

<span id="page-52-2"></span>**Figure 9.1: CAN Interface Time Triggered transmission with [Job List](#page-8-15)**

53 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

«module» CanIf

> - 
> -

const Can\_PduType\*)

«module» Can

«module» CanIf

> --

assignment

Software filtering (optional) and L-PDU

Can\_TTReceive()

[CAN L-PDU ID was found]: DLC Check (optional)

Can\_TTReceive(uint8, uint8, Can\_IdType\*, uint8\*, uint8\*)

<span id="page-53-0"></span>**9.2 Reception with Joblist**

«module» LSduR

Interrupt Service Routine

> --

LSduR\_TTCanIfRxIndication(PduIdType, const PduInfoType\*)

LSduR\_TTCanIfRxIndication(PduIdType, const PduInfoType\*)

-

-

  -

CanIf\_TTJobListExec\_<Controller>()

CanIf\_TTJobListExec\_<Controller>()

-

-

Copy\_Data()

**Figure 9.2: CAN Interface Time Triggered reception with [Job List](#page-8-15)**

54 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

Copy\_Data()

- -- -

- -

# -# - 

 
-!-

! -

Read current time from controller hardware()

> -!- -

 
- -

Cancel time mark()

 
-!-

 

Set timer for invocation of next job (time mark interrupt)

 -

"

«module» Can

> - - 
> -!-

- 
- - -#

 

Set timer for invocation of next job (time mark interrupt)

<span id="page-54-0"></span>**9.3 Job List Execution Function**

CanIf\_TTJobListExec\_<Controller>()

loop over all job list entries (for this basic cycle)

CanIf\_TTJobListExec\_<Controller>()

CanIf\_TTJobListExec\_<Controller>()

Interrupt Service Routine

> ! -# - 
> - ! -#

«module» CanIf

> - 
> -

\$ -!

Can\_TTSetTimeMark(uint8, Can\_TTTimeType, Can\_TTTimeSourceType): Std\_ReturnType

--

- 
-

- 
- -

Can\_TTGetControllerTime(uint8, Can\_TTTimeType\*\*, Can\_TTTimeType\*\*, Can\_TTTimeType\*\*, uint8\*\*): Std\_ReturnType

alt Time mark for next job in current basic cycle?

[YES]

[NO]

CanIf\_TTJobListExec\_<Controller>()

 

 

Get invocation time for first job in this basic cycle and store respective values for the time mark()

Can\_TTSetTimeMark

CanIf\_TTCancelTimeMark(uint8)

**Figure 9.3: CAN Interface Time Triggered [Job List Execution Function](#page-8-11) ([JLEF](#page-8-11))**

55 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

Can\_TTCancelTimeMark(uint8): Std\_ReturnType

Ttcan\_SetTimeMark()

Can\_TTSetTimeMark(uint8, Can\_TTTimeType, Can\_TTTimeSourceType): Std\_ReturnType

Get invocation time of next job and store respective values for the time mark()

Get current joblist entry, check invocation time with current cycle time and execute joblist operation()

Can\_TTGetControllerTime()

 

()

defaultValue = FALSE

min = 0 max = 0xFFFF

+parameter

+parameter

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

CanIfTTMaxIsrDelay: EcucIntegerParamDef

CanIfTTDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CANIF\_TT\_E\_JLE\_SYNC: EcucReferenceDef

+reference

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

<span id="page-55-0"></span>**10 Configuration specification**

[Section](#page-62-0) [10.2](#page-62-0) specifies published information of [TtcanIf](#page-9-0).

**Additional TTCAN specific configuration parameters**

+subContainer

+parameter

<span id="page-55-1"></span>**10.1 Containers and configuration parameters**

SWS\_BSWGeneral].

CanIfPrivateCfg:

face SWS, ECUC\_CanIf\_00675].

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[5,](#page-10-6) chapter 10.1 "Introduction to configuration specification" in

[Section](#page-55-1) [10.1](#page-55-1) specifies the structure (containers) and the parameters of [TtcanIf](#page-9-0).

EcucParamConfContainerDef CanIfTTJoblist: EcucBooleanParamDef

CanIfTTGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfSupportTTCAN: EcucBooleanParamDef defaultValue = FALSE

**Figure 10.1: CAN Interface Time Triggered Private Configuration**

The parameter CanIfSupportTTCAN is described in Specification of [\[2,](#page-10-4) CAN Inter-

56 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

**[ECUC\_CanIf\_00005] Definition of EcucParamConfContainerDef CanIfTTGeneral**

**Description** CanIfTTGeneral is specified in the SWS TTCAN Interface and defines if and in which

[CanIfTTDemEventParameterRefs](#page-57-3) 0..1 Container for the references to DemEventParameter elements

<span id="page-56-2"></span>**[ECUC\_CanIf\_00126] Definition of EcucBooleanParamDef CanIfTTJoblist** d

**Link time** –

**Post-build time** –

57 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

dependency: CanIfSupportTTCAN

**Description** Defines whether TTCAN is processed via a joblist. TRUE: Joblist is used. FALSE: No

**Pre-compile time** X All Variants

This container is only included and valid if TTCAN is supported by the controller,

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

This parameter is only configurable if TTCAN is enabled by parameter CanIfSupport

enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675), and used.

<span id="page-56-3"></span>way TTCAN is supported.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-56-1"></span>joblist is used.

TTCAN.

[CanIfTTJoblist](#page-56-1) 1 [\[ECUC\\_CanIf\\_00126\]](#page-56-2) [CanIfTTMaxIsrDelay](#page-57-1) 1 [\[ECUC\\_CanIf\\_00127\]](#page-57-2)

<span id="page-56-0"></span>**10.1.1 CanIfTTGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** CanIfTTGeneral **Parent Container** CanIfPrivateCfg

**Parameter Name** CanIfTTJoblist **Parent Container** [CanIfTTGeneral](#page-56-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

c

<span id="page-57-2"></span>**[ECUC\_CanIf\_00127] Definition of EcucIntegerParamDef CanIfTTMaxIsrDelay** d

**Description** Defines the maximum delay for the execution of the joblist execution function JLEF.

dependency: CanIfTTJobList

**[ECUC\_CanIf\_00835] Definition of EcucParamConfContainerDef CanIfTTDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

58 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

vendor-specific error references.

[CANIF\\_TT\\_E\\_JLE\\_SYNC](#page-58-1) 0..1 [\[ECUC\\_CanIf\\_00836\]](#page-58-2)

**Parameter Name Multiplicity ECUC ID**

<span id="page-57-1"></span>This parameter is only configurable if a joblist is enabled by parameter CanIfTTJobList.

<span id="page-57-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanIfTTMaxIsrDelay **Parent Container** [CanIfTTGeneral](#page-56-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**EventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-57-0"></span>**10.1.2 CanIfTTDemEventParameterRefs**

**Parent Container** [CanIfTTGeneral](#page-56-3)

**Container Name** CanIfTTDemEventParameterRefs

CanIfTTTxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

min = 0 max = 63 withAuto = true symbolicNameValue = true

+parameter

<span id="page-58-2"></span>**[ECUC\_CanIf\_00836] Definition of EcucReferenceDef CANIF\_TT\_E\_JLE\_SYNC** d

**Description** Reference to configured DEM event to report that the JLEF lost synchronization to the

CanIfTTTxFrameTriggering: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfTTTxJoblistTimeMark: EcucIntegerParamDef

**Figure 10.2: CAN Interface Time Triggered Transmit PDU Configuration**

**[ECUC\_CanIf\_00142] Definition of EcucParamConfContainerDef CanIfTTTx**

59 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

min = 0 max = 0xFFFF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-1"></span>local time of the TTCAN controller.

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

+subContainer

**Parameter Name** CANIF\_TT\_E\_JLE\_SYNC **Parent Container** [CanIfTTDemEventParameterRefs](#page-57-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.1.3 CanIfTTTxFrameTriggering**

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Value Configuration Class**

**FrameTriggering** d

c

**Container Name** CanIfTTTxFrameTriggering

**Parameter Name** CanIfTTTxJoblistTimeMark **Parent Container** [CanIfTTTxFrameTriggering](#page-59-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** CanIfTTTxFrameTriggering is specified in the SWS TTCAN Interface and defines Frame trigger for TTCAN transmission.

**Parameter Name Multiplicity ECUC ID**

[CanIfTTTxJoblistTimeMark](#page-59-0) 0..1 [\[ECUC\\_CanIf\\_00132\]](#page-59-1) [CanIfTTTxHwObjectTriggerIdRef](#page-60-1) 1 [\[ECUC\\_CanIf\\_00128\]](#page-60-2)

<span id="page-59-1"></span>**[ECUC\_CanIf\_00132] Definition of EcucIntegerParamDef CanIfTTTxJoblistTime**

**Description** Defines the point in time, when the joblist execution funciton (JLEF) shall be called for

dependency: CanIfTTJoblist

60 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

configurable if a joblist is enabled by parameter CanIfTTJobList.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-59-2"></span>This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a joblist is used.

<span id="page-59-0"></span>the referenced tx frame trigger. Value is given in cycle time. This parameter is only

**Parent Container** CanIfTxPduCfg

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Mark** d

CanIfTTRxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

+parameter

min = 0 max = 63 withAuto = true symbolicNameValue = true

<span id="page-60-2"></span>**[ECUC\_CanIf\_00128] Definition of EcucReferenceDef CanIfTTTxHwObjectTrigger**

**Description** This parameter refers to a particular TTCAN hardware transmit object Trigger of a

dependency: CanIfTTJoblist

joblist is enabled by parameter CanIfTTJobList.

CanIfTTRxFrameTriggering: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanTTRxJoblistTimeMark: EcucIntegerParamDef

**Figure 10.3: CAN Interface Time Triggered Receive PDU Configuration**

**[ECUC\_CanIf\_00003] Definition of EcucParamConfContainerDef CanIfTTRx**

61 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

min = 0 max = 0xFFFF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-60-1"></span>hardware object in the TTCAN Driver Module, which is referred via plain CAN parameter CANIF\_HTH\_HANDLETYPE\_REF. This parameter is only configurable if a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanIfTTTxHwObjectTriggerIdRef **Parent Container** [CanIfTTTxFrameTriggering](#page-59-2)

**Type** Reference to CanTTHardwareObjectTrigger

+subContainer

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-60-0"></span>**10.1.4 CanIfTTRxFrameTriggering**

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Value Configuration Class**

**FrameTriggering** d

**IdRef** d

c

**Container Name** CanIfTTRxFrameTriggering

**Parameter Name** CanTTRxJoblistTimeMark **Parent Container** [CanIfTTRxFrameTriggering](#page-61-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

reception.

**Parameter Name Multiplicity ECUC ID**

[CanTTRxJoblistTimeMark](#page-61-0) 0..1 [\[ECUC\\_CanIf\\_00136\]](#page-61-1) [CanIfTTRxHwObjectTriggerIdRef](#page-62-1) 1 [\[ECUC\\_CanIf\\_00133\]](#page-62-2)

<span id="page-61-1"></span>**[ECUC\_CanIf\_00136] Definition of EcucIntegerParamDef CanTTRxJoblistTime**

**Description** Defines the point in time, when the joblist execution funciton (JLEF) shall be called for

dependency: CanIfTTJoblist

62 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-61-0"></span>the referenced rx trigger. Value is given in cycle time. This parameter is only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

configurable if a joblist is enabled by parameter CanIfTTJobList.

**Description** CanIfTTRxFrameTriggering is specified in the SWS TTCAN Interface and defines Frame trigger for TTCAN reception.

> <span id="page-61-2"></span>This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a joblist is used for

**Parent Container** CanIfRxPduCfg

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Mark** d

<span id="page-62-2"></span>**[ECUC\_CanIf\_00133] Definition of EcucReferenceDef CanIfTTRxHwObjectTrig-**

**Description** This parameter refers to a particular TTCAN hardware receive object Trigger of a

dependency: CanIfTTJoblist

joblist is enabled by parameter CanIfTTJobList.

For details refer to the [\[5,](#page-10-6) chapter 10.1 "Published Information" in SWS\_BSWGeneral]

63 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-62-1"></span>hardware object in the TTCAN Driver Module, which is referred via plain CAN parameter CANIF\_HRH\_HANDLETYPE\_REF. This parameter is only configurable if a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanIfTTRxHwObjectTriggerIdRef **Parent Container** [CanIfTTRxFrameTriggering](#page-61-2)

**Type** Reference to CanTTHardwareObjectTrigger

**gerIdRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-62-0"></span>**10.2 Published information**

**Value Configuration Class**

c

<span id="page-63-0"></span>**A Not applicable requirements**

**[SWS\_TtCanIf\_99999]** dThese requirements are not applicable to this specification.c

64 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

<span id="page-64-0"></span>**B Change History**

**lease R22-11**

none

none

none

none

none

<span id="page-64-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-64-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-64-4"></span>**B.1.3 Deleted Specification Items in R22-11**

**Number Heading**

<span id="page-64-5"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-64-6"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-64-7"></span>**B.1.6 Deleted Constraints in R22-11**

[SWS\_TtCanIf\_00058]

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-64-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

**Table B.1: Deleted Specification Items in R22-11**

65 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

specification items do not appear as hyperlinks in the document.

<span id="page-65-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

**Table B.2: Changed Specification Items in R23-11**

<span id="page-65-4"></span>**B.3 Change History of this document according to AUTOSAR Re-**

5

66 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

**lease R23-11**

[\[SWS\\_TtCanIf\\_00008\]](#page-19-3)

**lease R24-11**

[\[SWS\\_TtCanIf\\_00010\]](#page-26-2) [\[SWS\\_TtCanIf\\_00012\]](#page-27-5) [\[SWS\\_TtCanIf\\_00014\]](#page-28-4) [\[SWS\\_TtCanIf\\_00016\]](#page-29-5) [\[SWS\\_TtCanIf\\_00018\]](#page-30-4) [\[SWS\\_TtCanIf\\_00020\]](#page-31-4) [\[SWS\\_TtCanIf\\_00022\]](#page-32-4) [\[SWS\\_TtCanIf\\_00024\]](#page-33-4)

none

none

none

<span id="page-65-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-65-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-65-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-65-5"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-65-6"></span>**B.3.2 Changed Specification Items in R24-11**

**Number Heading**

**Number Heading**

4

[\[SWS\\_TtCanIf\\_00056\]](#page-50-1) Definition of mandatory interfaces required by module CanIf [\[SWS\\_TtCanIf\\_00079\]](#page-36-3) Definition of API function CanIf\_TTJobListExec\_<Controller>

[\[SWS\\_TtCanIf\\_00083\]](#page-39-1) Definition of API function CanIf\_TTCancelTimeMark [\[SWS\\_TtCanIf\\_00085\]](#page-41-1) Definition of API function CanIf\_TTEnableTimeMarkIRQ [\[SWS\\_TtCanIf\\_00086\]](#page-42-1) Definition of API function CanIf\_TTDisableTimeMarkIRQ [\[SWS\\_TtCanIf\\_00087\]](#page-43-1) Definition of API function CanIf\_TTGetTimeMarkIRQStatus

[\[SWS\\_TtCanIf\\_00124\]](#page-20-3) Definition of imported datatypes of module CanIf

**Table B.3: Changed Specification Items in R24-11**

67 of 67 Document ID 433: AUTOSAR\_CP\_SWS\_TTCANInterface

**Number Heading**

[\[SWS\\_TtCanIf\\_00026\]](#page-34-4) [\[SWS\\_TtCanIf\\_00028\]](#page-35-5) [\[SWS\\_TtCanIf\\_00035\]](#page-37-6) [\[SWS\\_TtCanIf\\_00037\]](#page-38-4) [\[SWS\\_TtCanIf\\_00039\]](#page-39-4) [\[SWS\\_TtCanIf\\_00041\]](#page-40-4) [\[SWS\\_TtCanIf\\_00043\]](#page-41-4) [\[SWS\\_TtCanIf\\_00045\]](#page-42-4) [\[SWS\\_TtCanIf\\_00047\]](#page-43-5) [\[SWS\\_TtCanIf\\_00050\]](#page-44-6) [\[SWS\\_TtCanIf\\_00051\]](#page-45-4) [\[SWS\\_TtCanIf\\_00052\]](#page-47-7) [\[SWS\\_TtCanIf\\_00053\]](#page-48-5) [\[SWS\\_TtCanIf\\_00054\]](#page-48-6) [\[SWS\\_TtCanIf\\_00055\]](#page-49-6)

[\[SWS\\_TtCanIf\\_00081\]](#page-37-7)

[\[SWS\\_TtCanIf\\_00088\]](#page-43-6) [\[SWS\\_TtCanIf\\_00123\]](#page-46-4)

[\[SWS\\_TtCanIf\\_00144\]](#page-18-5)

none

<span id="page-66-0"></span>**B.3.3 Deleted Specification Items in R24-11**