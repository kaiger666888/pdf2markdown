**Document Title** Specification of TTCAN Interface

**Document Change History**

• No content changes

• No content changes

• No content changes

Final to published

• Header File Cleanup

• Editorial changes

• Remove CCMSM • Dem API update • Editorial changes

• Fixed error section • Editorial changes

• Updated disclaimer • Editorial changes

description

1 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

• Changed Document Status from

• Replace Can\_ReturnType with Std\_ReturnType overlay

• Improved extended production error

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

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

• Adapted description of exported TTCAN EcuC containers

• Updated scope of parameters • Formal update for traceability

• Aligned to General Documents

<User\_TriggerTransmit>

<User\_TriggerTransmit>

ComStack harmonization • Described behaviour of negative

function with generated artifact from

• Adapted Production Error

• Editorial changes

• Editorial changes

analysis

• Updated

Administration • Initial Release

2 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Specification

return value of

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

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

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-20-0) 21

4 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 CanIf\\_TTTimeType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 CanIf\\_TTMasterSlaveModeType](#page-21-0) . . . . . . . . . . . . . . . . 22 [8.2.3 CanIf\\_TTSyncModeEnumType](#page-21-1) . . . . . . . . . . . . . . . . . 22 [8.2.4 CanIf\\_TTMasterStateType](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [8.2.5 CanIf\\_TTErrorLevelEnumType](#page-22-1) . . . . . . . . . . . . . . . . . 23 [8.2.6 CanIf\\_TTErrorLevelType](#page-22-2) . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 CanIf\\_TTSevereErrorEnumType](#page-23-0) . . . . . . . . . . . . . . . . 24 [8.2.8 CanIf\\_TTTimeSourceType](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [8.2.9 CanIf\\_TTEventEnumType](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25

[7.1 General Functionality](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 TTCAN Interface State Machine](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 TTCAN Job List](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 TTCAN Job List Execution Function](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.5 Data communication via TTCAN](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.6 TTCAN Controller mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7 Error classification](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7.1 Development Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7.2 Runtime Errors](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.3 Transient Faults](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.4 Production Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.5 Extended Production Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . 20

[5.1 Additional TTCAN specific dependencies to other modules](#page-12-1) . . . . . . . 13 [5.1.1 AUTOSAR Operating System](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.1.2 AUTOSAR PDU router](#page-12-3) . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Upper Protocol Layers](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 TTCAN Driver](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[8.2.10 CanIf\\_TTTimingErrorIRQType](#page-24-1) . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 CanIf\\_TTGetControllerTime](#page-24-3) . . . . . . . . . . . . . . . . . . 25 [8.3.2 CanIf\\_TTGetMasterState](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 CanIf\\_TTGetNTUActual](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 CanIf\\_TTGetErrorLevel](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 CanIf\\_TTSetNextIsGap](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 CanIf\\_TTSetEndOfGap](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.7 CanIf\\_TTSetTimeCommand](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [8.3.8 CanIf\\_TTGlobalTimePreset](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [8.3.9 CanIf\\_TTSetExtClockSyncCommand](#page-31-0) . . . . . . . . . . . . . 32 [8.3.10 CanIf\\_TTSetNTUAdjust](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.4 Optional Function definitions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.1 CanIf\\_TTJobListExec\\_<Controller>](#page-33-1) . . . . . . . . . . . . . . 34 [8.4.2 CanIf\\_TTGetSyncQuality](#page-33-2) . . . . . . . . . . . . . . . . . . . . 34 [8.4.3 CanIf\\_TTSetTimeMark](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.4.4 CanIf\\_TTCancelTimeMark](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.4.5 CanIf\\_TTAckTimeMark](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.4.6 CanIf\\_TTEnableTimeMarkIRQ](#page-37-0) . . . . . . . . . . . . . . . . . 38 [8.4.7 CanIf\\_TTDisableTimeMarkIRQ](#page-37-1) . . . . . . . . . . . . . . . . . 38 [8.4.8 CanIf\\_TTGetTimeMarkIRQStatus](#page-38-0) . . . . . . . . . . . . . . . 39 [8.5 Scheduled Functions](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6 Callback Notifications](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.1 CanIf\\_TTApplWatchdogError](#page-39-2) . . . . . . . . . . . . . . . . . . 40 [8.6.2 CanIf\\_TTTimingError](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.3 CanIf\\_TTSevereError](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.4 CanIf\\_TTGap](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.5 CanIf\\_TTStartOfCycle](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.6 CanIf\\_TTTimeDisc](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.7 CanIf\\_TTMasterStateChange](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [8.7 Expected interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.7.1 Mandatory interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . 45 [8.7.2 Optional Interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.7.3 Configurable Interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.7.3.1 <User\\_TriggerTransmit>](#page-46-1) . . . . . . . . . . . . . . . . 47

[9 Sequence diagrams](#page-48-0) 49

[10 Configuration specification](#page-51-0) 52

5 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

[10.1 Containers and configuration parameters](#page-51-1) . . . . . . . . . . . . . . . . . 52 [10.1.1 CanIfTTGeneral](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.2 CanIfTTDemEventParameterRefs](#page-53-0) . . . . . . . . . . . . . . . 54 [10.1.3 CanIfTTTxFrameTriggering](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [10.1.4 CanIfTTRxFrameTriggering](#page-55-0) . . . . . . . . . . . . . . . . . . . 56

[9.1 Transmission with JobList \(TriggerTransmit with decoupled buffer access\)](#page-48-1) 49 [9.2 Reception with Joblist](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.3 Job List Execution Function](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51

[10.2 Published information](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[A Not applicable requirements](#page-58-0) 59

6 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-6-0"></span>**1 Introduction and functional overview**

[TTCAN Driver](#page-8-2) for the upper communication layers.

ment).

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module TTCAN Interface (called "'TtcanIf"' in this docu-

The base for this document is [\[1,](#page-10-3) ISO 11898-4]. It is assumed that the reader is familiar with this specification. This document will not describe TTCAN functionality again.

[TtcanIf](#page-8-1) is located in the communication hardware abstraction under the communication service layers (i.e. TTCAN State Manager, TTCAN Network Management, TTCAN Transport Protocol, PDU Router). It represents the interface to the services of the

[TtcanIf](#page-8-1) is an extension of the [\[2,](#page-10-4) CAN Interface module (CanIf)] so this document

**Figure 1.1: AUTOSAR TTCAN Layer Model (see [\[3\]](#page-10-5))**

7 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

shall only provide information and specifications which differ from [CanIf](#page-8-3).

Messages, which are configured for [Exclusive Time Windows](#page-8-4), will be transmitted periodically with every [Tx\\_Trigger](#page-9-0) configured for this message ([Continuous](#page-8-5)

Messages, which are configured for [Arbitrating Time Windows](#page-8-6), will be transmit-

[TtcanIf](#page-8-1) consists of all TTCAN hardware independent tasks, which belong to the TTCAN communication device drivers of the corresponding ECU. This functionality is implemented once in [TtcanIf](#page-8-1), so that underlying TTCAN device drivers only focus

[TtcanIf](#page-8-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: transmit request processing, transmit confirmation / receive indication / error notification and start / stop of a [TTCAN Controller](#page-8-8) and thus waking up / participating on a network. Its data processing and notification API is based on CAN [L-PDUs](#page-8-9), whereas the APIs for control

In case of transmit requests [TtcanIf](#page-8-1) completes the [L-PDU](#page-8-9) transmission with corresponding parameters and relays the CAN [L-PDU](#page-8-9) via the appropriate [TTCAN Driver](#page-8-2) to the [TTCAN Controller](#page-8-8). At reception [TtcanIf](#page-8-1) distributes the received [L-PDUs](#page-8-9) to the upper layer. The assignment between receive [L-PDU](#page-8-9) and upper layer is statically configured. At transmit confirmation [TtcanIf](#page-8-1) is responsible for the notification of

[TtcanIf](#page-8-1) provides TTCAN communication abstracted access to the lower layer services for control and supervision of the TTCAN network. [TtcanIf](#page-8-1) forwards the status change requests from the CAN State Manager downwards to the lower layer TTCAN device drivers, and upwards the lower layer events are forwarded by [TtcanIf](#page-8-1) to e.g.

8 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

on access and control of the corresponding specific TTCAN hardware device.

and mode handling provide a [TTCAN Controller](#page-8-8) related view.

upper layers about successful transmission.

the corresponding NM module.

ted only once per Transmit Request ([Single Shot](#page-8-7)).

[Transmission](#page-8-5)).

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

not included in the [\[4,](#page-10-6) AUTOSAR glossary].

<span id="page-8-19"></span><span id="page-8-6"></span>Arbitrating Time Window See [\[1,](#page-10-3) ISO 11898-4] Basic Cycle See [\[1,](#page-10-3) ISO 11898-4] BSW Basic Software CanIf CAN Interface

Cycle Time See [\[1,](#page-10-3) ISO 11898-4] Dem Diagnostic Event Manager

<span id="page-8-12"></span>ISR Interrupt Service Routine

<span id="page-8-13"></span>Local Time See [\[1,](#page-10-3) ISO 11898-4] Matrix Cycle See [\[1,](#page-10-3) ISO 11898-4]

NTU See [\[1,](#page-10-3) ISO 11898-4]

Reference Message See [\[1,](#page-10-3) ISO 11898-4] SDU Service Data Unit

System Matrix See [\[1,](#page-10-3) ISO 11898-4] Time Gap See [\[1,](#page-10-3) ISO 11898-4] Time Master See [\[1,](#page-10-3) ISO 11898-4] Time Window See [\[1,](#page-10-3) ISO 11898-4] Transmission Column See [\[1,](#page-10-3) ISO 11898-4]

<span id="page-8-15"></span>CanNm CAN Network Management

<span id="page-8-14"></span>PduR PDU Router

<span id="page-8-11"></span>JLEF (TTCAN) Job List Execution Function

MCAL Microcontroller Abstraction Layer

<span id="page-8-22"></span>OS (AUTOSAR) Operating System

<span id="page-8-16"></span><span id="page-8-10"></span><span id="page-8-4"></span>DLL Data Link Layer EcuM ECU Manager Exclusive Time Window See [\[1,](#page-10-3) ISO 11898-4] Gap See [\[1,](#page-10-3) ISO 11898-4] Global Time See [\[1,](#page-10-3) ISO 11898-4]

**Abbreviation / Acronym: Description:**

<span id="page-8-20"></span>"'at system configuration

time"'

The glossary below includes acronyms and abbreviations relevant to [TtcanIf](#page-8-1) that are

<span id="page-8-18"></span><span id="page-8-3"></span>Communication Job A TTCAN Communication Job defines the specific communication

<span id="page-8-8"></span><span id="page-8-5"></span>Continuous Transmission Contrary to [Single Shot](#page-8-7) a message will be transmitted cyclically even without a new transmit request. Controller A (TTCAN-)Controller is a CPU on-chip or external standalone

DLC Data Length Code (part of [L-PDU](#page-8-9) that describes the SDU length)

<span id="page-8-21"></span>Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN

<span id="page-8-17"></span>Job List A TTCAN Job List is a list of (maybe different) Communication

<span id="page-8-7"></span>Single Shot A message will be transmitted only once contrary to [Continuous](#page-8-5)

9 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-8-9"></span>L-PDU Protocol Data Unit for the [Data Link Layer](#page-8-10) ([DLL](#page-8-10))

[Transmission](#page-8-5).

<span id="page-8-2"></span><span id="page-8-1"></span>TtcanDrv CAN Driver module with enabled TTCAN functionality TtcanIf CAN Interface module with enabled TTCAN functionality

RAM of the CAN hardware unit / [CAN Controller](#page-8-8).

Jobs sorted according to their respective execution start time.

channel.

before the first execution of [TtcanIf](#page-8-1) code.

operation and the assigned execution time.

static configuration parameters stored in [TtcanIf](#page-8-1); may be defined after compilation of the code of [TtcanIf](#page-8-1), but have to be defined

hardware device. One Controller is connected to one physical

<span id="page-9-3"></span><span id="page-9-2"></span>CanSM CAN State Manager CanTp CAN Transport Protocol TX Transmission or transmit Tx\_Trigger See [\[1,](#page-10-3) ISO 11898-4]

10 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-9-1"></span><span id="page-9-0"></span>UL Upper layer

<span id="page-10-0"></span>**3 Related documentation**

triggered communication

<span id="page-10-4"></span>[2] Specification of CAN Interface

<span id="page-10-5"></span>[3] Layered Software Architecture

AUTOSAR\_TR\_Glossary

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for [TtcanIf](#page-8-1).

AUTOSAR\_SWS\_CANInterface

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-7"></span>[5] General Specification of Basic Software Modules

General], which is also valid for TTCAN Interface.

document.

**References**

<span id="page-10-6"></span>[4] Glossary

All documents of the referenced CAN Interface document [\[2\]](#page-10-4) are also valid for this

<span id="page-10-3"></span>[1] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-10-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

The constraints and assumptions of [TtcanIf](#page-8-1) are the same as for [CanIf](#page-8-3) [\[2\]](#page-10-4).

12 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-2"></span>**5.1.1 AUTOSAR Operating System**

[TTCAN Controller](#page-8-8).

specific. Refer to [section](#page-15-3) [7.3.](#page-15-3)

<span id="page-12-3"></span>**5.1.2 AUTOSAR PDU router**

<span id="page-12-4"></span>**5.1.3 Upper Protocol Layers**

BSW module.

[8.5\)](#page-39-0).

<span id="page-12-5"></span>**5.1.4 TTCAN Driver**

<span id="page-12-1"></span>**5.1 Additional TTCAN specific dependencies to other modules**

cies described in the referenced [CanIf](#page-8-3) [\[2\]](#page-10-4) also apply for [TtcanIf](#page-8-1).

received data synchronoulsy to the [TTCAN Local Time](#page-8-13).

resented by the [PduR](#page-8-14), [CanNm](#page-8-15), [CanTp](#page-9-2), [CanSM](#page-9-3), and [EcuM](#page-8-16).

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are additional required by [TtcanIf](#page-8-1) from other modules. The dependen-

It's possible to use dedicated [Job List Execution Functions](#page-8-11) ([JLEF](#page-8-11)) for each

Whether the optional [JLEF](#page-8-11) runs in a task concept or in an [ISR](#page-8-12) is implementation

Additional to the data access through [CanIf](#page-8-3), as described in [\[2\]](#page-10-4), [TtcanIf](#page-8-1) can call a [JLEF](#page-8-11) synchronously to the [TTCAN Local Time](#page-8-13). This shall ensure the request for data to be sent occur synchronously to the [TTCAN Local Time](#page-8-13). Within the [JLEF](#page-8-11) [TtcanIf](#page-8-1) calls the callback function <UL\_TriggerTransmit> of [PduR](#page-8-14) in order to start the copy operation of PDU data. Additionally the [JLEF](#page-8-11) can be used to read out

Inside the AUTOSAR BSW architecture the [Upper Layers](#page-9-1) ([UL](#page-9-1)) of [TtcanIf](#page-8-1) are rep-

If the respective upper layer BSW module does not operate synchronously to the [TTCAN Local Time](#page-8-13), all occurrences are asynchronous to the code execution of this

[TtcanIf](#page-8-1) provides additional notification services used by [TtcanDrv](#page-8-2) (refer to [section](#page-39-0)

13 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

transceiver Driver(s) and Upper Layers

<span id="page-13-3"></span>**[SRS\_Can\_01121]** CAN Interface shall be the interface layer

<span id="page-13-4"></span>**[SRS\_Can\_01131]** The CAN Interface module shall provide the

possibility to have polling and callback notification mechanism in parallel

<span id="page-13-1"></span>**[SRS\_TtCan\_41010]** A Job List shall be configurable. [\[SWS\\_TtCanIf\\_00002\]](#page-15-4)

14 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_TtCanIf\\_00007\]](#page-16-1)

between the underlying CAN Driver(s) and CAN

AUTOSAR CP R21-11

[\[SWS\\_TtCanIf\\_00008\]](#page-19-4) [\[SWS\\_TtCanIf\\_00145\]](#page-16-2)

[\[SWS\\_TtCanIf\\_00065\]](#page-24-4) [\[SWS\\_TtCanIf\\_00067\]](#page-25-1) [\[SWS\\_TtCanIf\\_00069\]](#page-26-1) [\[SWS\\_TtCanIf\\_00070\]](#page-27-1) [\[SWS\\_TtCanIf\\_00072\]](#page-28-1) [\[SWS\\_TtCanIf\\_00073\]](#page-29-1) [\[SWS\\_TtCanIf\\_00074\]](#page-30-2) [\[SWS\\_TtCanIf\\_00075\]](#page-30-3) [\[SWS\\_TtCanIf\\_00076\]](#page-31-1) [\[SWS\\_TtCanIf\\_00077\]](#page-32-1) [\[SWS\\_TtCanIf\\_00080\]](#page-33-3) [\[SWS\\_TtCanIf\\_00082\]](#page-34-1) [\[SWS\\_TtCanIf\\_00083\]](#page-35-1) [\[SWS\\_TtCanIf\\_00084\]](#page-36-1) [\[SWS\\_TtCanIf\\_00085\]](#page-37-2) [\[SWS\\_TtCanIf\\_00086\]](#page-37-3) [\[SWS\\_TtCanIf\\_00087\]](#page-38-1) [\[SWS\\_TtCanIf\\_00101\]](#page-25-2) [\[SWS\\_TtCanIf\\_00102\]](#page-26-2) [\[SWS\\_TtCanIf\\_00103\]](#page-27-2) [\[SWS\\_TtCanIf\\_00104\]](#page-28-2) [\[SWS\\_TtCanIf\\_00105\]](#page-29-2) [\[SWS\\_TtCanIf\\_00106\]](#page-29-3) [\[SWS\\_TtCanIf\\_00107\]](#page-30-4) [\[SWS\\_TtCanIf\\_00108\]](#page-31-2) [\[SWS\\_TtCanIf\\_00109\]](#page-32-2) [\[SWS\\_TtCanIf\\_00110\]](#page-32-3) [\[SWS\\_TtCanIf\\_00112\]](#page-34-2) [\[SWS\\_TtCanIf\\_00113\]](#page-35-2) [\[SWS\\_TtCanIf\\_00114\]](#page-36-2) [\[SWS\\_TtCanIf\\_00115\]](#page-36-3) [\[SWS\\_TtCanIf\\_00116\]](#page-37-4) [\[SWS\\_TtCanIf\\_00117\]](#page-38-2) [\[SWS\\_TtCanIf\\_00119\]](#page-39-3)

[\[SWS\\_TtCanIf\\_00089\]](#page-39-4) [\[SWS\\_TtCanIf\\_00090\]](#page-40-1) [\[SWS\\_TtCanIf\\_00091\]](#page-42-2) [\[SWS\\_TtCanIf\\_00092\]](#page-42-3) [\[SWS\\_TtCanIf\\_00093\]](#page-43-1) [\[SWS\\_TtCanIf\\_00094\]](#page-44-3)

[\[SWS\\_TtCanIf\\_00141\]](#page-18-3) [\[SWS\\_TtCanIf\\_00143\]](#page-15-5)

<span id="page-14-0"></span>**[SRS\_TtCan\_41011]** If a Job List is available (see SRS\_Tt

<span id="page-14-1"></span>**[SRS\_TtCan\_41013]** An occurred severe error (S3) shall be

of CAN SRS)

Job List Execution Function.

Can\_41010) it shall be executed by a separate

processed as a BusOff (see SRS\_Can\_01029

15 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

AUTOSAR CP R21-11

[\[SWS\\_TtCanIf\\_00004\]](#page-16-3) [\[SWS\\_TtCanIf\\_00006\]](#page-16-4) [\[SWS\\_TtCanIf\\_00007\]](#page-16-1) [\[SWS\\_TtCanIf\\_00032\]](#page-33-4) [\[SWS\\_TtCanIf\\_00033\]](#page-33-5) [\[SWS\\_TtCanIf\\_00079\]](#page-33-6) [\[SWS\\_TtCanIf\\_00145\]](#page-16-2)

[\[SWS\\_TtCanIf\\_00120\]](#page-18-4) [\[SWS\\_TtCanIf\\_00121\]](#page-18-5) [\[SWS\\_TtCanIf\\_00122\]](#page-41-1)

<span id="page-15-0"></span>**7 Functional specification**

Time-triggered CAN is a higher level protocol layer additional to the CAN protocol itself,

This functional specification only provide specifications, which are additional to the CAN stack, to realize the mode Time Triggered CAN (TTCAN). Nevertheless the im-

**Figure 7.1: Exemplary Startup of TTCAN**

A [TTCAN Job List](#page-8-17) is a list of [Communication Jobs](#page-8-18) sorted according to their re-

The [TTCAN Job List](#page-8-17) shall be used if a synchronized copy operation into the [Con](#page-8-8)[troller](#page-8-8) is required and/or a synchronized readout of the [Controller](#page-8-8) (optional feature) shall be realized. Otherwise the normal CAN procedure without a [Job List](#page-8-17) can

<span id="page-15-4"></span>**[SWS\_TtCanIf\_00002]** dThe Copy Operation into/from the [TTCAN Controller](#page-8-8) shall

<span id="page-15-5"></span>**[SWS\_TtCanIf\_00143]** dFor each [Controller](#page-8-8) that is controlled by [TtcanIf](#page-8-1) one dedicated [Job List](#page-8-17) and one dedicated [JLEF](#page-8-11) (refer to [section](#page-15-3) [7.3\)](#page-15-3) shall be used. It's possible to mixture both variants, with and without the usage of a [Job List](#page-8-17).c*[\(SRS\\_-](#page-13-1)*

16 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

be scheduled within a [Job List](#page-8-17).c*[\(SRS\\_TtCan\\_41010\)](#page-13-1)*

which remains unchanged within the time-triggered communication.

plementation shall provide the Standard CAN mode anyway.

<span id="page-15-2"></span>**7.2 TTCAN Interface State Machine**

[TtcanIf](#page-8-1) use the same states as [CanIf](#page-8-3).

<span id="page-15-3"></span>**7.3 TTCAN Job List**

spective execution start time.

be used.

*[TtCan\\_41010\)](#page-13-1)*

<span id="page-15-1"></span>**7.1 General Functionality**

<span id="page-16-0"></span>**7.4 TTCAN Job List Execution Function**

The execution of [JLEF](#page-8-11) is implementation specific.

• CanIf\_TTJobListExec\_0() for Controller # 0

• CanIf\_TTJobListExec\_1() for Controller # 1

• CanIf\_TTJobListExec\_2() for Controller # 2

• CanIf\_TTJobListExec\_3() for Controller # 3

• ... and so on, if more than 4 [Controllers](#page-8-8) are supported.

PASSED) shall be called.c*[\(SRS\\_TtCan\\_41011,](#page-14-0) [SRS\\_BSW\\_00337\)](#page-13-2)*

Exemplary the JLEF performs the following steps:

• If the cycle time cannot be retrieved

EVENT\_STATUS\_FAILED)

• If it is false, continue with step 3.

(b) Terminate the execution of [JLEF](#page-8-11).

• Otherwise, the JLEF continues with step 2.

2. Check whether the JLEF was called by start of new Basic cycle.

**–** Otherwise terminate execution of [JLEF](#page-8-11).

*[41011\)](#page-14-0)*

c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

*[SRS\\_BSW\\_00337\)](#page-13-2)*

().

<span id="page-16-3"></span>**[SWS\_TtCanIf\_00004]** dIf a [Job List](#page-8-17) is used, the [TTCAN Job List Execution](#page-8-11) [Function](#page-8-11) ([JLEF](#page-8-11)) shall execute the [Communication Jobs](#page-8-18) of the [Job List](#page-8-17) synchronously to the Controller time (i.e. at well-defined points in time).c*[\(SRS\\_TtCan\\_-](#page-14-0)*

<span id="page-16-4"></span>**[SWS\_TtCanIf\_00006]** dThe API names of the JLEF shall obey the following pattern:

<span id="page-16-1"></span>**[SWS\_TtCanIf\_00007]** dIf the [JLEF](#page-8-11) lost synchronisation to the [Local Time](#page-8-13) of the [TTCAN Controller](#page-8-8) then the function Dem\_SetEventStatus(CANIF\_TT\_E\_- JLE\_SYNC, DEM\_EVENT\_STATUS\_FAILED) shall be called.c*[\(SRS\\_TtCan\\_41011,](#page-14-0)*

<span id="page-16-2"></span>**[SWS\_TtCanIf\_00145]** dIf the [JLEF](#page-8-11) was executed successfully, then the function Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STATUS\_-

1. Retrieve the cycle time of the Controller by calling Can\_TTGetControllerTime

• Otherwise check whether the next job is scheduled for this Basic cycle.

invoke the [JLEF](#page-8-11) again and terminate the execution of [JLEF](#page-8-11)

17 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**–** If it is TRUE, set the interrupt timer to the next job's start time in order to

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_-

3. If the cycle Time delay compared to the job start time is larger than a maximum delay (configuration parameter [CanIfTTMaxIsrDelay](#page-52-0)), the execution of the [Job List](#page-8-17) is considered to be asynchronous to the local time and thus the fol-

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_-

(b) Add some 'safety margin' (i.e. some timespan which takes jitter into account)

(c) Search the [Job List](#page-8-17) for the subsequent job, i.e. that job with an invocation

(d) Search for the next [Job List](#page-8-17) entry, which is valid for the current [Basic](#page-8-19) [Cycle](#page-8-19). If the end of the [Job List](#page-8-17) is reached, wrap around to the next [Basic Cycle](#page-8-19) and continue the search for that respective [Basic Cycle](#page-8-19).

• Schedule next job, exemplary by using the time mark interrupt

4. Retrieve the sorted list of Communication Operations of the current Job pointed to by the current job pointer and execute the retrieved communication operations

5. Search for the next [Job List](#page-8-17) entry, which is valid for the current [Basic Cycle](#page-8-19). If the end of the [Job List](#page-8-17) is reached, wrap around to the next [Basic Cycle](#page-8-19)

6. If the next job is scheduled for this Basic cycle set the interrupt timer to this job's

7. Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STA-

TTCAN is a deterministic time driven communication system. Each datum that should be transmitted or received has to be scheduled [at system configuration time](#page-8-20).

A detailed description of Synchronization, Transmission Triggering, Reception Trigger-

18 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

ing, Initialization and Failure handling can be found in [\[1,](#page-10-3) ISO 11898-4].

time greater than the current [Local Time](#page-8-13) + safety margin.

(e) If the next job is scheduled for this [Basic Cycle](#page-8-19):

and continue the search for that respective [Basic Cycle](#page-8-19).

• Otherwise disable timer interrupt

(f) Terminate the execution of [JLEF](#page-8-11).

in the configured order.

TUS\_PASSED)

8. Terminate the execution of [JLEF](#page-8-11).

Additional TTCAN specific requirements:

<span id="page-17-0"></span>**7.5 Data communication via TTCAN**

Otherwise, the [JLEF](#page-8-11) continues with step 4.

start time Otherwise disable timer interrupt

lowing actions are performed:

STATUS\_FAILED)

<span id="page-18-3"></span>**[SWS\_TtCanIf\_00141]** dIf a [Job List](#page-8-17) is configured for a Tx L-PDU (see [CanIfT-](#page-52-1)[TJoblist](#page-52-1)), a function call of CanIf\_Transmit() (see *SWS\_CanIf\_00318*) shall not directly call Can\_Write(). The information that a call of CanIf\_Transmit() occurred has to be buffered within [TtcanIf](#page-8-1) until the data is transmitted by the [Job](#page-8-17)

Note: The kind of buffering the information of [\[SWS\\_TtCanIf\\_00141\]](#page-18-3) is implementation

Rationale for [\[SWS\\_TtCanIf\\_00141\]](#page-18-3): A [Job List](#page-8-17) needs to be configured for [HW Ob](#page-8-21)[jects](#page-8-21) which transmit in *BasicCAN* mode, where one [HW Object](#page-8-21) can be used to serve different time slots within the TTCAN system matrix. In this case a [Job List](#page-8-17) has to take care, which message is available in the [HW Object](#page-8-21) at the correct time. A

This chapter corresponds to the chapter "'CAN Controller mode"' of the [\[2,](#page-10-4) CAN Inter-

<span id="page-18-4"></span>**[SWS\_TtCanIf\_00120]** dIf a CanIf Controller mode state machine is either in state CAN\_CS\_STARTED, CAN\_CS\_STOPPED or CAN\_CS\_SLEEP when function CanIf\_TT-SevereError() is called, then [CanIf](#page-8-3) shall call the function CanSM\_Controller-BusOff() for the CAN Network assigned to parameter [Controller](#page-8-8) of CanIf\_TT-

<span id="page-18-5"></span>**[SWS\_TtCanIf\_00121]** dIf a CanIf Controller mode state machine is in state CAN\_CS\_- STARTED when the function CanIf\_TTSevereError(ControllerId, CanIf\_- TTSevereError) is called with parameter ControllerId referencing that CanIf Controller mode state machine, then [CanIf](#page-8-3) shall call Can\_SetControllerMode (Controller, CAN\_CS\_STOPPED) and [CanIf](#page-8-3) shall call CanSM\_ControllerBu-

These APIs are mapped to a BusOff API of [CanSM](#page-9-3), because, they indicate a severe error of the [TTCAN Controller](#page-8-8). The handling and recovery of such an error is equal

19 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_Write() call directly after CanIf\_Transmit() can violate this.

[List](#page-8-17).c*[\(SRS\\_TtCan\\_41010\)](#page-13-1)*

<span id="page-18-0"></span>**7.6 TTCAN Controller mode**

SevereError().c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

<span id="page-18-1"></span>**7.7 Error classification**

<span id="page-18-2"></span>**7.7.1 Development Errors**

There are no development errors.

sOff(ControllerId) of [CanSM](#page-9-3).c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

specific.

face SWS].

to BusOff.

<span id="page-19-0"></span>**7.7.2 Runtime Errors**

<span id="page-19-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-19-2"></span>**7.7.4 Production Errors**

*[\(SRS\\_BSW\\_00337\)](#page-13-2)*

There are no production errors.

*Secondary Parameters:* -

<span id="page-19-3"></span>**7.7.5 Extended Production Errors**

<span id="page-19-5"></span>*Error Name:* CANIF\_TT\_E\_JLE\_SYNC *Short Description:* Lost Synchronization

<span id="page-19-4"></span>**[SWS\_TtCanIf\_00008]** dExtended Production Errors of [TtcanIf](#page-8-1) are defined in [7.1.](#page-19-5)c

*Long Description:* [Job List Execution Function](#page-8-11) lost synchronization to the [TTCAN](#page-8-13)

*Detection Criteria:* Fail If the [JLEF](#page-8-11) lost synchronization to the [Local Time](#page-8-13) of the [TTCAN](#page-8-8)

**Table 7.1: Definition of Extended Production Errors**

20 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

than a maximum delay

Pass [JLEF](#page-8-11) was executed without synchronization loss

[Controller](#page-8-8) (see [\[SWS\\_TtCanIf\\_00007\]](#page-16-1)), e.g.: • If the cycle time cannot be retrieved

• If the cycle time delay compared to the job start time is larger

[Local Time](#page-8-13).

*Time Required:* depends on cause (e.g. [CanIfTTMaxIsrDelay](#page-52-0))

*Monitor Frequency:* continuous (see [\[SWS\\_TtCanIf\\_00007\]](#page-16-1))

<span id="page-20-0"></span>**8 API specification**

<span id="page-20-1"></span>**8.1 Imported types**

**[SWS\_TtCanIf\_00124]** d

Can

ComStack\_Types

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 CanIf\_TTTimeType**

**[SWS\_TtCanIf\_00059]** d

c*()*

**Additional TTCAN specific imported types**

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

Note: PduIdType is missing as of ComStack\_Types.

**Additional TTCAN specific type definitions**

In the following sections, the TTCAN specific APIs and types are described.

Can\_GeneralTypes.h Can\_IdType

Ttcan.h Can\_TTTURType Ttcan.h Can\_TTTimeSourceType

Ttcan.h Can\_TTTimeType ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType

21 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Ttcan.h Can\_TTErrorLevelEnumType Ttcan.h Can\_TTErrorLevelType

Ttcan.h Can\_TTMasterSlaveModeType Ttcan.h Can\_TTMasterStateType Ttcan.h Can\_TTSyncModeEnumType

<span id="page-21-2"></span>– Master-Slave Mode: Backup master

– Master-Slave Mode: Current master

<span id="page-21-3"></span>– Sync mode: Synchronizing

CANIF\_TT\_MASTER\_OFF – Master-Slave Mode: Master off

CANIF\_TT\_SLAVE – Master-Slave Mode: Slave

CANIF\_TT\_IN\_GAP – Sync mode: In\_Gap CANIF\_TT\_IN\_SCHEDULE – Sync mode: In\_Schedule CANIF\_TT\_SYNC\_OFF – Sync mode: Sync\_Off

22 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Name* CanIf\_TTTimeType

<span id="page-21-0"></span>**8.2.2 CanIf\_TTMasterSlaveModeType**

*Name* CanIf\_TTMasterSlaveModeType

MASTER

MASTER

CANIF\_TT\_BACKUP\_

CANIF\_TT\_CURRENT\_

*Description* 16 bit value representing time values of TTCAN, e.g. cycle, local or global time

*Kind* Type *Derived from* uint16

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00096]** d

*Kind* Enumeration

*Description* Master-Slave Mode

<span id="page-21-1"></span>**8.2.3 CanIf\_TTSyncModeEnumType**

*Name* CanIf\_TTSyncModeEnumType

CANIF\_TT\_ SYNCHRONIZING

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00097]** d

*Kind* Enumeration

*Description* Sync mode *Available via* TtcanIf.h

c*()*

*Range*

c*()*

*Range*

c*()*

<span id="page-22-0"></span>**8.2.4 CanIf\_TTMasterStateType**

*Name* CanIf\_TTMasterStateType

masterSlaveMode

refTriggerOffset

syncMode

<span id="page-22-1"></span>**8.2.5 CanIf\_TTErrorLevelEnumType**

*Name* CanIf\_TTErrorLevelEnumType

*Comment* –

*Comment* –

*Type* uint8

*Type* [CanIf\\_TTMasterSlaveModeType](#page-21-2)

*Comment* current value of ref trigger offset

*Type* [CanIf\\_TTSyncModeEnumType](#page-21-3)

*Description* Master state type including sync mode, master-slave mode and current ref trigger offset

<span id="page-22-3"></span>CANIF\_TT\_ERROR\_S0 – Error level S0: No Error CANIF\_TT\_ERROR\_S1 – Error level S1: Warning CANIF\_TT\_ERROR\_S2 – Error level S2: Error

CANIF\_TT\_ERROR\_S3 – Error level S3: Fatal Error

*Type* [CanIf\\_TTErrorLevelEnumType](#page-22-3)

<span id="page-22-4"></span>5

23 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**[SWS\_TtCanIf\_00060]** d

*Kind* Structure

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00098]** d

*Kind* Enumeration

*Description* Error level (S0-S3)

<span id="page-22-2"></span>**8.2.6 CanIf\_TTErrorLevelType**

*Name* CanIf\_TTErrorLevelType

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00061]** d

*Kind* Structure *Elements* errorLevel

*Elements*

c*()*

*Range*

c*()*

4

*Comment* Max value of message status count (0-7)

*Comment* Min value of message status count (0-7)

– Event: see ISO11898-4

– Event: see ISO 11898-4

CANIF\_TT\_CYCLE\_TIME – Time source: Cycle Time CANIF\_TT\_GLOBAL\_TIME – Time source: Global Time CANIF\_TT\_LOCAL\_TIME – Time source: Local Time

CANIF\_TT\_UNDEFINED – Time source: Undefined

24 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

– Event: Watch Trigger reached

*Comment* Error Level (S0-S3)

*Description* TTCAN error level including min and max values of message status count

maxMessageStatusCount *Type* uint8

minMessageStatusCount *Type* uint8

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00137]** d

*Kind* Enumeration

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00063]** d

*Kind* Enumeration

*Available via* TtcanIf.h

<span id="page-23-0"></span>**8.2.7 CanIf\_TTSevereErrorEnumType**

*Name* CanIf\_TTSevereErrorEnumType

ERROR

*Description* Event that causes a severe error

<span id="page-23-1"></span>**8.2.8 CanIf\_TTTimeSourceType**

*Name* CanIf\_TTTimeSourceType

*Description* Time source of time values in TTCAN

CANIF\_TT\_CONFIG\_

CANIF\_TT\_WATCH\_ TRIGGER\_REACHED

CANIF\_TT\_APPL\_ WATCHDOG

c*()*

*Range*

c*()*

*Range*

c*()*

<span id="page-24-5"></span>– Event: Error Level changed

– Event: Tx Overflow

– Event: Tx Underflow

– Event: Init Watch Trigger reached

<span id="page-24-0"></span>**8.2.9 CanIf\_TTEventEnumType**

*Name* CanIf\_TTEventEnumType

CANIF\_TT\_ERROR\_ LEVEL\_CHANGED

TRIGGER

CANIF\_TT\_TX\_ OVERFLOW

CANIF\_TT\_TX\_ UNDERFLOW

*Description* Event that causes a Timing/Error IRQ

<span id="page-24-1"></span>**8.2.10 CanIf\_TTTimingErrorIRQType**

*Name* CanIf\_TTTimingErrorIRQType

errorLevel

event

CANIF\_TT\_INIT\_WATCH\_

CANIF\_TT\_NO\_ERROR – No error

*Type* [CanIf\\_TTErrorLevelType](#page-22-4) *Comment* Current error level

*Type* [CanIf\\_TTEventEnumType](#page-24-5)

*Comment* Event that caused the IRQ

*Description* Combines all events that are reported by CanIf\_TTTimingError (event indication and error level)

25 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

CANIF\_TT\_SYNC\_FAILED – Event: Sync failed

**[SWS\_TtCanIf\_00099]** d

*Range*

c*()*

*Elements*

c*()*

*Kind* Enumeration

*Available via* TtcanIf.h

**[SWS\_TtCanIf\_00064]** d

*Kind* Structure

*Available via* TtcanIf.h

<span id="page-24-2"></span>**8.3 Function definitions**

<span id="page-24-3"></span>**8.3.1 CanIf\_TTGetControllerTime**

<span id="page-24-4"></span>**[SWS\_TtCanIf\_00065]** d

**Additional TTCAN specific function definitions**

*Service Name* CanIf\_TTGetControllerTime

**)**

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

is a NULL pointer.c*()*

<span id="page-25-1"></span>**[SWS\_TtCanIf\_00067]** d

<span id="page-25-0"></span>**8.3.2 CanIf\_TTGetMasterState**

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGetControllerTime **(** uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

Det\_ReportError service of the DET module.c*()*

has to be initialized before this API service may be called.c*()*

uint8**\*** CanIf\_TTCycleCount

<span id="page-25-3"></span>CanIf\_TTTimeType**\*** CanIf\_TTGlobalTime, CanIf\_TTTimeType**\*** CanIf\_TTLocalTime, CanIf\_TTTimeType**\*** CanIf\_TTCycleTime,

*Parameters (in)* ControllerId Controller from which the time information shall be retrieved

CanIf\_TTGlobalTime Address to store return value: Global time CanIf\_TTLocalTime Address to store return value: Local time CanIf\_TTCycleTime Address to store return value: Cycle time

*Description* Gets the current values for the global, local and cycle time and the cycle count of the controller

<span id="page-25-2"></span>**[SWS\_TtCanIf\_00101]** dThe function [CanIf\\_TTGetControllerTime\(\)](#page-25-3) shall call Can\_TTGetControllerTime(Controller, Can\_TTGlobalTime, CanTT-LocalTime, Can\_TTCycleTime, Can\_TTCycleCount).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00010]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetController-](#page-25-3)[Time\(\)](#page-25-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetController-](#page-25-3)[Time\(\)](#page-25-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00011]** dCaveats of [CanIf\\_TTGetControllerTime\(\)](#page-25-3): [TtcanIf](#page-8-1)

**[SWS\_TtCanIf\_00066]** dIf development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetControllerTime\(\)](#page-25-3) shall raise the error CANIF\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if one of the parameter CanIf\_TTCycle-Count, CanIf\_TTGlobalTime, CanIf\_TTLocalTime and CanIf\_TTCycleTime

26 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

CanIf\_TTCycleCount Address to store return value: Cycle count value

E\_NOT\_OK: Development error occurred

*Service Name* CanIf\_TTGetMasterState

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

NULL pointer.c*()*

<span id="page-26-0"></span>**8.3.3 CanIf\_TTGetNTUActual**

*Service Name* CanIf\_TTGetNTUActual

<span id="page-26-1"></span>**[SWS\_TtCanIf\_00069]** d

*[01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**)**

portError service of the DET module.c*()*

to be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTGetMasterState **(** uint8 ControllerId,

<span id="page-26-3"></span>CanIf\_TTMasterStateType**\*** CanIf\_TTMasterState

controller

*Description* Gets the master state. The master state includes the sync mode (sync\_off, synchronizing, in\_

<span id="page-26-2"></span>**[SWS\_TtCanIf\_00102]** dThe function [CanIf\\_TTGetMasterState\(\)](#page-26-3) shall call Can\_TTGetMasterState(Controller, Can\_TTMasterState).c*[\(SRS\\_Can\\_-](#page-13-3)*

**[SWS\_TtCanIf\_00012]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetMasterState](#page-26-3) [\(\)](#page-26-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetMasterState\(\)](#page-26-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_Re-

**[SWS\_TtCanIf\_00013]** dCaveats of [CanIf\\_TTGetMasterState\(\)](#page-26-3): [TtcanIf](#page-8-1) has

**[SWS\_TtCanIf\_00068]** dIf development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetMasterState\(\)](#page-26-3) shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter CanIf\_TTMasterState is a

<span id="page-26-4"></span>5

27 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master)

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Parameters (out)* CanIf\_TTMasterState Address to store return value: Master state

and the current value for ref trigger offset.

*Return value* Std\_ReturnType E\_OK: Function successful

4

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

in microseconds

E\_NOT\_OK: Development error occurred

*Parameters (out)* CanIf\_TTNTUAct Address to store return value: Actual value of NTU. Value is given

*Description* Gets the actual value of NTU (network time unit). Together with the local oscillator period, the actual value of NTU can be derived from the actual value of TUR.

<span id="page-27-2"></span>**[SWS\_TtCanIf\_00103]** dThe function [CanIf\\_TTGetNTUActual\(\)](#page-26-4) shall call Can\_-

**[SWS\_TtCanIf\_00014]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetNTUActual\(\)](#page-26-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), the function [CanIf\\_TTGetNTUActual\(\)](#page-26-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

**[SWS\_TtCanIf\_00015]** dCaveats of [CanIf\\_TTGetNTUActual\(\)](#page-26-4): [TtcanIf](#page-8-1) has to

<span id="page-27-3"></span>CanIf\_TTErrorLevelType**\*** CanIf\_TTErrorLevel

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

5

28 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller from which the error level shall be retrieved

TTGetNTUActual(Controller, Can\_TTTURAct).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Syntax* Std\_ReturnType CanIf\_TTGetNTUActual **(**

**)**

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* TtcanIf.h

service of the DET module.c*()*

<span id="page-27-0"></span>**8.3.4 CanIf\_TTGetErrorLevel**

*Service Name* CanIf\_TTGetErrorLevel

**)**

<span id="page-27-1"></span>**[SWS\_TtCanIf\_00070]** d

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8 ControllerId, float32 CanIf\_TTNTUAct

*Return value* Std\_ReturnType E\_OK: Function successful

be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTGetErrorLevel **(** uint8 ControllerId,

4

*Description* Gets the error level. This includes the severity of the error level (S0-S3) and the minimum and

<span id="page-28-2"></span>**[SWS\_TtCanIf\_00104]** dThe function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall call Can\_- TTGetErrorLevel(Controller, Can\_TTErrorLevel).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00016]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), the function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

**[SWS\_TtCanIf\_00017]** dCaveats of [CanIf\\_TTGetErrorLevel\(\)](#page-27-3): [TtcanIf](#page-8-1) has to

**[SWS\_TtCanIf\_00071]** dIf development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter CanIf\_TTErrorLevel is a NULL

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

29 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

E\_NOT\_OK: Development error occurred

*Parameters (out)* CanIf\_TTErrorLevel Address to store return value: Error level

maximum value of the message status count.

*Return value* Std\_ReturnType E\_OK: Function successful

be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTSetNextIsGap **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Available via* TtcanIf.h

service of the DET module.c*()*

<span id="page-28-0"></span>**8.3.5 CanIf\_TTSetNextIsGap**

*Service Name* CanIf\_TTSetNextIsGap

<span id="page-28-3"></span>**)**

*Description* Sets the "Next\_is\_Gap" bit.

<span id="page-28-1"></span>**[SWS\_TtCanIf\_00072]** d

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

pointer.c*()*

<span id="page-29-2"></span>**[SWS\_TtCanIf\_00105]** dThe function [CanIf\\_TTSetNextIsGap\(\)](#page-28-3) shall call Can\_-

**[SWS\_TtCanIf\_00018]** dIf parameter [Controller](#page-8-8) of CanIf\_TTSetNextIsGap() has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), the function [CanIf\\_TTSetNextIsGap\(\)](#page-28-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

**[SWS\_TtCanIf\_00019]** dCaveats of [CanIf\\_TTSetNextIsGap\(\)](#page-28-3): [TtcanIf](#page-8-1) has to

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

<span id="page-29-3"></span>**[SWS\_TtCanIf\_00106]** dThe function [CanIf\\_TTSetEndOfGap\(\)](#page-29-4) shall call Can\_-

**[SWS\_TtCanIf\_00020]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetEndOfGap\(\)](#page-29-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetEndOfGap\(\)](#page-29-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportEr-

**[SWS\_TtCanIf\_00021]** dCaveats of [CanIf\\_TTSetEndOfGap\(\)](#page-29-4): [TtcanIf](#page-8-1) has to be

30 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

TTSetNextIsGap(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTSetEndOfGap **(**

<span id="page-29-4"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

TTSetNextIsGap(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

initialized before this API service may be called.c*()*

service of the DET module.c*()*

<span id="page-29-0"></span>**8.3.6 CanIf\_TTSetEndOfGap**

*Service Name* CanIf\_TTSetEndOfGap

*Description* Signals the end of a gap.

ror service of the DET module.c*()*

**)**

<span id="page-29-1"></span>**[SWS\_TtCanIf\_00073]** d

*Service ID [hex]* 0x38

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-0"></span>**8.3.7 CanIf\_TTSetTimeCommand**

*Service Name* CanIf\_TTSetTimeCommand

<span id="page-30-5"></span>**)**

preset"

portError service of the DET module.c*()*

<span id="page-30-1"></span>**8.3.8 CanIf\_TTGlobalTimePreset**

*Service Name* CanIf\_TTGlobalTimePreset

**)**

<span id="page-30-3"></span>**[SWS\_TtCanIf\_00075]** d

*Service ID [hex]* 0x3a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

to be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTGlobalTimePreset **(** uint8 ControllerId,

*Syntax* Std\_ReturnType CanIf\_TTSetTimeCommand **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

Can\_TTSetTimeCommand(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Adjusts the global time at the beginning of the next basic cycle by the amount of "global time

<span id="page-30-4"></span>**[SWS\_TtCanIf\_00107]** dThe function [CanIf\\_TTSetTimeCommand\(\)](#page-30-5) shall call

**[SWS\_TtCanIf\_00022]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeCommand](#page-30-5) [\(\)](#page-30-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetTimeCommand\(\)](#page-30-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_Re-

**[SWS\_TtCanIf\_00023]** dCaveats of [CanIf\\_TTSetTimeCommand\(\)](#page-30-5): [TtcanIf](#page-8-1) has

<span id="page-30-6"></span>CanIf\_TTTimeType CanIf\_TTGlobalTimePreset

5

31 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller

E\_NOT\_OK: Development error occurred

<span id="page-30-2"></span>**[SWS\_TtCanIf\_00074]** d

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

<span id="page-31-2"></span>**[SWS\_TtCanIf\_00108]** dThe function [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6) shall call

**[SWS\_TtCanIf\_00024]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGlobalTimePre](#page-30-6)[set\(\)](#page-30-6) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGlobalTimePre](#page-30-6)[set\(\)](#page-30-6) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00025]** dCaveats of [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6): [TtcanIf](#page-8-1)

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Adjusts the NTU (network time unit) according to the value given by "NTU adjust". Together

32 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-31-3"></span>controller

with the local oscillator period, "TUR adjust" can be derived from "NTU adjust".

E\_NOT\_OK: Development error occurred

Can\_TTGlobalTimePreset(Controller, Can\_TTGlobalTimePreset).c

CanIf\_TTGlobalTime

*Return value* Std\_ReturnType E\_OK: Function successful

Preset

*Description* Sets the value of "global time preset".

Det\_ReportError service of the DET module.c*()*

<span id="page-31-0"></span>**8.3.9 CanIf\_TTSetExtClockSyncCommand**

*Service Name* CanIf\_TTSetExtClockSyncCommand

**)**

has to be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTSetExtClockSyncCommand **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

<span id="page-31-1"></span>**[SWS\_TtCanIf\_00076]** d

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant controller

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

New value for "global time preset"

E\_NOT\_OK: Development error occurred

<span id="page-32-2"></span>**[SWS\_TtCanIf\_00109]** dThe function [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3) shall call Can\_TTSetExtClockSyncCommand(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00026]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSe](#page-31-3)[tExtClockSyncCommand\(\)](#page-31-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00027]** dCaveats of [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3):

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

CanIf\_TTNTUAdjust New value for "NTU adjust". Value is given in microseconds.

E\_NOT\_OK: Development error occurred

controller

*Description* Sets the value of "NTU adjust". Together with the local oscillator period, "TUR adjust" can be

<span id="page-32-3"></span>**[SWS\_TtCanIf\_00110]** dThe function [CanIf\\_TTSetNTUAdjust\(\)](#page-32-4) shall call Can\_-

**[SWS\_TtCanIf\_00028]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetNTUAdjust\(\)](#page-32-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), the function [CanIf\\_TTSetNTUAdjust\(\)](#page-32-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

**[SWS\_TtCanIf\_00029]** dCaveats of [CanIf\\_TTSetNTUAdjust\(\)](#page-32-4): [TtcanIf](#page-8-1) has to

33 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

TTSetNTUAdjust(Controller, Can\_TTNTUAdjust).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

[TtcanIf](#page-8-1) has to be initialized before this API service may be called.c*()*

module.c*()*

<span id="page-32-0"></span>**8.3.10 CanIf\_TTSetNTUAdjust**

*Service Name* CanIf\_TTSetNTUAdjust

**)**

*Syntax* Std\_ReturnType CanIf\_TTSetNTUAdjust **(**

<span id="page-32-4"></span>uint8 ControllerId, float32 CanIf\_TTNTUAdjust

*Return value* Std\_ReturnType E\_OK: Function successful

derived from "NTU adjust".

be initialized before this API service may be called.c*()*

<span id="page-32-1"></span>**[SWS\_TtCanIf\_00077]** d

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

service of the DET module.c*()*

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-33-0"></span>**8.4 Optional Function definitions**

<span id="page-33-1"></span>**8.4.1 CanIf\_TTJobListExec\_<Controller>**

*Service Name* CanIf\_TTJobListExec\_<Controller>

void **)**

<span id="page-33-6"></span>**[SWS\_TtCanIf\_00079]** d

*Service ID [hex]* 0x50

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TtcanIf.h

[troller](#page-8-8).c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

<span id="page-33-2"></span>**8.4.2 CanIf\_TTGetSyncQuality**

<span id="page-33-3"></span>**[SWS\_TtCanIf\_00080]** d

c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

*[41011\)](#page-14-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Additional optional TTCAN specific function definitions**

*Syntax* void CanIf\_TTJobListExec\_<Controller> **(**

*Description* Processes the job list of the TTCAN controller <Controller>.

<span id="page-33-4"></span>**[SWS\_TtCanIf\_00032]** dThe function CanIf\_TTJobListExec\_<Controller>() shall exist once per [TTCAN Controller](#page-8-8), which use a [Job List](#page-8-17).c*[\(SRS\\_TtCan\\_-](#page-14-0)*

<span id="page-33-5"></span>**[SWS\_TtCanIf\_00033]** dThe function name of each instance of CanIf\_TTJobListExec\_<Controller>() shall contain the index of the respective [TTCAN Con-](#page-8-8)

**[SWS\_TtCanIf\_00034]** dCaveats of CanIf\_TTJobListExec\_<Controller>():

For each [TTCAN Controller](#page-8-8) (identified by index Controller), the execution of CanIf\_TTJobListExec\_<Controller>() can either run in a regular OS task or it

34 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

is registered in the [AUTOSAR OS](#page-8-22) as [ISR](#page-8-12), triggered by the [TTCAN Controller](#page-8-8).

TtcanIf has to be initialized before this API service may be called.c*()*

*Service Name* CanIf\_TTGetSyncQuality

**)**

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGetSyncQuality **(** uint8 ControllerId,

CanIf\_TTGlobalTime

*Return value* Std\_ReturnType E\_OK: Function successful

Phase

*Description* Gets the synchronization quality.

alTimePhase).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

portError service of the DET module.c*()*

<span id="page-34-0"></span>**8.4.3 CanIf\_TTSetTimeMark**

<span id="page-34-1"></span>**[SWS\_TtCanIf\_00082]** d

to be initialized before this API service may be called.c*()*

and CanIf\_GlobalTimePhase is a NULL pointer.c*()*

<span id="page-34-3"></span>boolean**\*** CanIf\_TTClockSpeed, boolean**\*** CanIf\_TTGlobalTimePhase

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller

<span id="page-34-2"></span>**[SWS\_TtCanIf\_00112]** dThe function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall call Can\_TTGetSyncQuality(Controller, Can\_TTClockSpeed, Can\_TTGlob-

**[SWS\_TtCanIf\_00035]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGetSyncQuality](#page-34-3) [\(\)](#page-34-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_Re-

**[SWS\_TtCanIf\_00036]** dCaveats of [CanIf\\_TTGetSyncQuality\(\)](#page-34-3): TtcanIf has

**[SWS\_TtCanIf\_00081]** dIf development error detection for TtcanIf is enabled: The function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if one of the parameter CanIf\_ClockSpeed

35 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

CanIf\_TTClockSpeed Address to store return value: True if the synchronization

phase with the time master.

E\_NOT\_OK: Development error occurred

deviation is smaller than the "Synchronization deviation limit"

Address to store return value: True if the the global time is in

*Service Name* CanIf\_TTSetTimeMark

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

ror service of the DET module.c*()*

<span id="page-35-0"></span>**8.4.4 CanIf\_TTCancelTimeMark**

*Service Name* CanIf\_TTCancelTimeMark

**)**

<span id="page-35-1"></span>**[SWS\_TtCanIf\_00083]** d

*Service ID [hex]* 0x49

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTCancelTimeMark **(** uint8 ControllerId

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**)**

*Syntax* Std\_ReturnType CanIf\_TTSetTimeMark **(**

<span id="page-35-3"></span>uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

*Description* Sets a new value for the time mark for the given time source.

CanIf\_TTTimeType CanIf\_TTTimeMark, CanIf\_TTTimeSourceType CanIf\_TTTimeSource

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

E\_NOT\_OK: Development error occurred

CanIf\_TTTimeSource Defines the time source for the time mark to be set.

controller CanIf\_TTTimeMark Gives the value of the time mark to be set.

<span id="page-35-2"></span>**[SWS\_TtCanIf\_00113]** dThe function [CanIf\\_TTSetTimeMark\(\)](#page-35-3) shall call Can\_- TTSetTimeMark(Controller, Can\_TTTimeMark, Can\_TTTimeSource).c

**[SWS\_TtCanIf\_00037]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeMark\(\)](#page-35-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetTimeMark\(\)](#page-35-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportEr-

**[SWS\_TtCanIf\_00038]** dCaveats of [CanIf\\_TTSetTimeMark\(\)](#page-35-3): TtcanIf has to be

<span id="page-35-4"></span>5

36 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

4

<span id="page-36-2"></span>**[SWS\_TtCanIf\_00114]** dThe function [CanIf\\_TTCancelTimeMark\(\)](#page-35-4) shall call

**[SWS\_TtCanIf\_00039]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTCancelTimeMark](#page-35-4) [\(\)](#page-35-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTCancelTimeMark\(\)](#page-35-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_Re-

**[SWS\_TtCanIf\_00040]** dCaveats of [CanIf\\_TTCancelTimeMark\(\)](#page-35-4): TtcanIf has

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* Acknowledges the time mark interrupt by resetting the flag in the interrupt vector register.

<span id="page-36-3"></span>**[SWS\_TtCanIf\_00115]** dThe function [CanIf\\_TTAckTimeMark\(\)](#page-36-4) shall call Can\_-

37 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller

E\_NOT\_OK: Development error occurred

controller

E\_NOT\_OK: Development error occurred

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Function successful

Can\_TTCancelTimeMark(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Description* Cancels the time mark.

portError service of the DET module.c*()*

<span id="page-36-0"></span>**8.4.5 CanIf\_TTAckTimeMark**

*Service Name* CanIf\_TTAckTimeMark

**)**

<span id="page-36-1"></span>**[SWS\_TtCanIf\_00084]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

to be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTAckTimeMark **(**

<span id="page-36-4"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

TTAckTimeMark(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00041]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTAckTimeMark\(\)](#page-36-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTAckTimeMark\(\)](#page-36-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportEr-

**[SWS\_TtCanIf\_00042]** dCaveats of [CanIf\\_TTAckTimeMark\(\)](#page-36-4): TtcanIf has to be

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-37-5"></span>controller

<span id="page-37-4"></span>**[SWS\_TtCanIf\_00116]** dThe function [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-5) shall call

**[SWS\_TtCanIf\_00043]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTEnable-](#page-37-5)[TimeMarkIRQ\(\)](#page-37-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTEnable-](#page-37-5)[TimeMarkIRQ\(\)](#page-37-5) shall report development error code CANIF\_E\_PARAM\_CON-

**[SWS\_TtCanIf\_00044]** dCaveats of [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-5): TtcanIf

38 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

ror service of the DET module.c*()*

<span id="page-37-0"></span>**8.4.6 CanIf\_TTEnableTimeMarkIRQ**

*Service Name* CanIf\_TTEnableTimeMarkIRQ

**)**

*Description* Enables the time mark interrupt.

<span id="page-37-1"></span>**8.4.7 CanIf\_TTDisableTimeMarkIRQ**

<span id="page-37-3"></span>**[SWS\_TtCanIf\_00086]** d

<span id="page-37-2"></span>**[SWS\_TtCanIf\_00085]** d

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTEnableTimeMarkIRQ **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

Can\_TTEnableTimeMarkIRQ(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

TROLLER to the Det\_ReportError service of the DET module.c*()*

has to be initialized before this API service may be called.c*()*

*Service Name* CanIf\_TTDisableTimeMarkIRQ

**)**

*Description* Disables the time mark interrupt.

<span id="page-38-0"></span>**8.4.8 CanIf\_TTGetTimeMarkIRQStatus**

*Service Name* CanIf\_TTGetTimeMarkIRQStatus

**)**

<span id="page-38-1"></span>**[SWS\_TtCanIf\_00087]** d

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTDisableTimeMarkIRQ **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-38-3"></span>controller

<span id="page-38-2"></span>**[SWS\_TtCanIf\_00117]** dThe function [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-3) shall call

**[SWS\_TtCanIf\_00045]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTDisable-](#page-38-3)[TimeMarkIRQ\(\)](#page-38-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTDisable-](#page-38-3)[TimeMarkIRQ\(\)](#page-38-3) shall report development error code CANIF\_E\_PARAM\_CON-

**[SWS\_TtCanIf\_00046]** dCaveats of [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-3): TtcanIf

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-38-4"></span>controller

*Parameters (out)* CanIf\_TTIRQStatus Address to store return value: True if the timer for the time mark is pending. 5

39 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_TTDisableTimeMarkIRQ(Controller).c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

TROLLER to the Det\_ReportError service of the DET module.c*()*

has to be initialized before this API service may be called.c*()*

*Syntax* Std\_ReturnType CanIf\_TTGetTimeMarkIRQStatus **(** uint8 ControllerId, boolean**\*** CanIf\_TTIRQStatus

E\_NOT\_OK: Development error occurred

4

<span id="page-39-3"></span>**[SWS\_TtCanIf\_00119]** dThe function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-38-4) shall call Can\_TTGetTimeMarkIRQStatus(Controller, Can\_TTIRQStatus).c

**[SWS\_TtCanIf\_00047]** dIf parameter [Controller](#page-8-8) of [CanIf\\_TTGet-](#page-38-4)[TimeMarkIRQStatus\(\)](#page-38-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_-](#page-38-4) [TTGetTimeMarkIRQStatus\(\)](#page-38-4) shall report development error code CANIF\_- E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET module.c

**[SWS\_TtCanIf\_00048]** dCaveats of [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-38-4):

**[SWS\_TtCanIf\_00088]** dIf development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-38-4) shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter CanIf\_IRQStatus is

The callback notification specified within this chapter will be called by the CAN Driver

40 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

TtcanIf has to be initialized before this API service may be called.c*()*

E\_NOT\_OK: Development error occurred

*Return value* Std\_ReturnType E\_OK: Function successful

*Description* Gets the IRQ status of the time mark.

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

a NULL pointer.c*()*

<span id="page-39-0"></span>**8.5 Scheduled Functions**

<span id="page-39-1"></span>**8.6 Callback Notifications**

<span id="page-39-2"></span>**8.6.1 CanIf\_TTApplWatchdogError**

<span id="page-39-4"></span>**[SWS\_TtCanIf\_00089]** d

**Additional TTCAN specific function definitions**

[TtcanIf](#page-8-1) has no additional scheduled functions.

This is a list of functions provided for other modules.

**Additional TTCAN specific callback notifications**

module either in context of a main function or an interrupt.

*()*

<span id="page-40-2"></span>controller for which the application watchdog error shall be

E\_NOT\_OK: Development error occurred

*Service Name* CanIf\_TTApplWatchdogError

**)**

*Service ID [hex]* 0x5b

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-40-0"></span>**8.6.2 CanIf\_TTTimingError**

*Service Name* CanIf\_TTTimingError

**)**

<span id="page-40-1"></span>**[SWS\_TtCanIf\_00090]** d

*Service ID [hex]* 0x5c

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTApplWatchdogError **(** uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Description* Reports an application watchdog error.

the Det\_ReportError service of the DET module.c*()*

*Syntax* Std\_ReturnType CanIf\_TTTimingError **(**

<span id="page-40-3"></span>uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

CanIf\_TTTimingErrorIRQ Type of timing error.

5

41 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

reported.

**[SWS\_TtCanIf\_00050]** dIf parameter ControllerId of [CanIf\\_TTApplWatch](#page-40-2)[dogError\(\)](#page-40-2) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTApplWatch](#page-40-2)[dogError\(\)](#page-40-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to

CanIf\_TTTimingErrorIRQType CanIf\_TTTimingErrorIRQ

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller for which the timing error shall be reported.

E\_NOT\_OK: Development error occurred

4

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S1 or S2 (see [\[1,](#page-10-3) ISO 11898-4]) have been detected in the corresponding

**[SWS\_TtCanIf\_00051]** dIf parameter ControllerId of [CanIf\\_TTTimingError\(\)](#page-40-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), then the function [CanIf\\_TTTimingError\(\)](#page-40-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

CanIf\_TTSevereErrorEnumType CanIf\_TTSevereError

42 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller at which the severe error occured

*Description* Reports one of the following errors:

*Available via* TtcanIf.h

service of the DET module.c*()*

<span id="page-41-0"></span>**8.6.3 CanIf\_TTSevereError**

*Service Name* CanIf\_TTSevereError

*Syntax* void CanIf\_TTSevereError **(**

*Description* Reports one of the following errors:

**)**

<span id="page-41-2"></span>uint8 ControllerId,

CanIf\_TTSevereError type of severe error

• failed to serve appl. watchdog

• watch trigger reached

• config error

<span id="page-41-1"></span>**[SWS\_TtCanIf\_00122]** d

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* TtcanIf.h

c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

controller.

• Change of error level • Tx overflow / underflow • Synchronization failed • Init watch trigger

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S3 (severe error, see [\[1,](#page-10-3) ISO 11898-4]) has been detected in the corresponding

**[SWS\_TtCanIf\_00123]** dIf parameter ControllerId of [CanIf\\_TTSevereError\(\)](#page-41-2) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_- ERROR\_DETECT equals ON), then the function [CanIf\\_TTSevereError\(\)](#page-41-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError

controller.

service of the DET module.c*()*

<span id="page-42-0"></span>**8.6.4 CanIf\_TTGap**

<span id="page-42-2"></span>**[SWS\_TtCanIf\_00091]** d

*Service ID [hex]* 0x5d

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-42-1"></span>**8.6.5 CanIf\_TTStartOfCycle**

<span id="page-42-3"></span>**[SWS\_TtCanIf\_00092]** d

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

module.c*()*

*Service Name* CanIf\_TTGap

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_TTGap **(**

**)**

*Description* Reports the occurrence of a gap.

<span id="page-42-4"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

**[SWS\_TtCanIf\_00052]** dIf parameter ControllerId of [CanIf\\_TTGap\(\)](#page-42-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_- DETECT equals ON), then the function [CanIf\\_TTGap\(\)](#page-42-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

43 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller for which the gap shall be reported.

E\_NOT\_OK: Development error occurred

*Service Name* CanIf\_TTStartOfCycle

*Service ID [hex]* 0x5e

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-43-0"></span>**8.6.6 CanIf\_TTTimeDisc**

*Service Name* CanIf\_TTTimeDisc

<span id="page-43-1"></span>**[SWS\_TtCanIf\_00093]** d

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**)**

*Description* Reports the start of a basic cycle.

ReportError service of the DET module.c*()*

*Syntax* Std\_ReturnType CanIf\_TTTimeDisc **(**

**)**

*Description* Reports a time discontinuity.

<span id="page-43-3"></span>uint8 ControllerId

*Return value* Std\_ReturnType E\_OK: Function successful

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

44 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Syntax* Std\_ReturnType CanIf\_TTStartOfCycle **(**

<span id="page-43-2"></span>uint8 ControllerId, uint8 CanIf\_TTCycleCount

*Return value* Std\_ReturnType E\_OK: Function successful

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

CanIf\_TTCycleCount Cycle count value for the cycle that is started

**[SWS\_TtCanIf\_00053]** dIf parameter ControllerId of [CanIf\\_TTStartOfCycle](#page-43-2) [\(\)](#page-43-2) has an invalid value and if development error detection is enabled (i.e. CANIF\_- DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTStartOfCycle\(\)](#page-43-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_-

controller for which the start of cycle shall be reported.

controller for which the time discontinuity shall be reported.

E\_NOT\_OK: Development error occurred

E\_NOT\_OK: Development error occurred

**[SWS\_TtCanIf\_00054]** dIf parameter ControllerId of [CanIf\\_TTTimeDisc\(\)](#page-43-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ER-ROR\_DETECT equals ON), then the function [CanIf\\_TTTimeDisc\(\)](#page-43-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service

<span id="page-44-4"></span>CanIf\_TTMasterStateType CanIf\_TTMasterState

**[SWS\_TtCanIf\_00055]** dIf parameter ControllerId of [CanIf\\_TTMasterState-](#page-44-4)[Change\(\)](#page-44-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTMasterStat](#page-44-4)[eChange\(\)](#page-44-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

CanIf\_TTMasterState Master state including sync mode, master-slave mode and current ref trigger offset

E\_NOT\_OK: Development error occurred

controller for which the master state change shall be reported.

of the DET module.c*()*

<span id="page-44-3"></span>**[SWS\_TtCanIf\_00094]** d

*Service ID [hex]* 0x60

*Parameters (inout)* None *Parameters (out)* None

*Available via* TtcanIf.h

<span id="page-44-1"></span>**8.7 Expected interfaces**

<span id="page-44-2"></span>**8.7.1 Mandatory interfaces**

**[SWS\_TtCanIf\_00056]** d

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-44-0"></span>**8.6.7 CanIf\_TTMasterStateChange**

*Service Name* CanIf\_TTMasterStateChange

**)**

*Syntax* Std\_ReturnType CanIf\_TTMasterStateChange **(** uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Function successful

the Det\_ReportError service of the DET module.c*()*

**Additional TTCAN specific mandatory interfaces**

*Description* Reports change of the master state between potential and current master.

In this chapter defines all interfaces, required from other modules are listed.

45 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

cycle time and the cycle count of the controller

value of the message status count.

value for ref trigger offset.

TUR.

"NTU adjust".

from "NTU adjust".

error level (S0-S3) and the minimum and maximum

the sync mode (sync\_off, synchronizing, in\_gap, in\_ schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master) and the current

Together with the local oscillator period, the actual value of NTU can be derived from the actual value of

value given by "NTU adjust". Together with the local oscillator period, "TUR adjust" can be derived from

local oscillator period, "TUR adjust" can be derived

basic cycle by the amount of "global time preset"

the flag in the interrupt vector register.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

*API Function Header File Description*

Can\_TTGetControllerTime Ttcan.h Gets the current values for the global, local and

Can\_TTGetErrorLevel Ttcan.h Gets the error level. This includes the severity of the

Can\_TTGetMasterState Ttcan.h Gets the master state. The master state includes

Can\_TTGetNTUActual Ttcan.h Gets the actual value of NTU (network time unit).

Can\_TTSetExtClockSyncCommand Ttcan.h Adjusts the NTU (network time unit) according to the

Can\_TTSetNTUAdjust Ttcan.h Sets the value of "NTU adjust". Together with the

Can\_TTSetTimeCommand Ttcan.h Adjusts the global time at the beginning of the next

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

This chapter defines all interfaces which are required to fulfill an optional functionality

Can\_TTAckTimeMark Ttcan.h Acknowledges the time mark interrupt by resetting

5

46 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_TTGlobalTimePreset Ttcan.h Sets the value of "global time preset".

Can\_TTSetEndOfGap Ttcan.h Signals the end of a gap.

Can\_TTSetNextIsGap Ttcan.h Sets the "Next\_is\_Gap" bit.

c*()*

<span id="page-45-0"></span>**8.7.2 Optional Interfaces**

**[SWS\_TtCanIf\_00057]** d

of the module.

**Additional TTCAN specific optional interfaces**

*API Function Header File Description*

Can\_TTCancelTimeMark Ttcan.h Cancels the time mark.

Can\_TTDisableTimeMarkIRQ Ttcan.h Disables the time mark interrupt. Can\_TTEnableTimeMarkIRQ Ttcan.h Enables the time mark interrupt.

the pointer of the CanID, the DLC and the Data of

the message in the requested HRH.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

Can\_TTReceive Ttcan.h Reads received data from the controller by returning

Can\_TTSetTimeMark Ttcan.h Sets a new value for the time mark for the given time

This chapter lists all interfaces where the target API service of any upper layer, which require one or more of these mentioned interfaces to be called has to be set up by static configuration of TtcanIf. The target function is usually a call-back function. The

names of these kinds of interfaces are not fixed because they are configurable.

source.

*API Function Header File Description*

**Additional TTCAN specific configurable interfaces**

*Syntax* Std\_ReturnType <User\_TriggerTransmit> **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

47 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

c*()*

<span id="page-46-0"></span>**8.7.3 Configurable Interfaces**

<span id="page-46-1"></span>**8.7.3.1 <User\_TriggerTransmit>**

*Service Name* <User\_TriggerTransmit>

*Sync/Async* Synchronous

*Parameters (out)* None

*Available via* <none>

**)**

**[SWS\_TtCanIf\_00058]** d

Can\_TTGetSyncQuality Ttcan.h Gets the synchronization quality. Can\_TTGetTimeMarkIRQStatus Ttcan.h Gets the IRQ status of the time mark.

When calling the [PduR](#page-8-14), this function has to be named <User\_TriggerTransmit>

This API service of an upper layer BSW module <User\_> (e.g. [PduR](#page-8-14)) is called by [TtcanIf](#page-8-1) to request from this upper layer BSW module that the PDU with index Tx-PduId has to be copied to the location in a temporary L-SDU buffer of [TtcanIf](#page-8-1) to

<span id="page-47-0"></span>**[SWS\_TtCanIf\_00144]** dIf during [JLEF](#page-8-11) <User\_TriggerTransmit>() returns E\_-

Note for [\[SWS\\_TtCanIf\\_00144\]](#page-47-0): See [Figure](#page-48-2) [9.1.](#page-48-2) It shows only the case when <User\_-

Reason for [\[SWS\\_TtCanIf\\_00144\]](#page-47-0): It is possible that e.g. the PDU is not available in COM module. This may be due to a stopped PDU group in COM module. Caveats of <User\_TriggerTransmit>(): This API service is called during the execution of the

48 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

NOT\_OK, [TtcanIf](#page-8-1) shall not call Can\_Write() afterwards.c*()*

c*()*

().

[TTCAN JLEF](#page-8-11).

which this part of PduInfoPtr points.

TriggerTransmit>() returns E\_OK.

«module» Can

Set TtcanIf\_SduPtr to a temporary L-SDU buffer in the TtcanIf()

 

Can\_Write(Std\_ReturnType, Can\_HwHandleType, const Can\_PduType\*)

Can\_Write()

<span id="page-48-0"></span>**9 Sequence diagrams**

**buffer access)**

Copy PDU to location \*TtcanIf\_SduPtr()

PduInfoType\*)

Interrupt Service Routine

CanIf\_Transmit(return, PduIdType, const PduInfoType\*)

CanIf\_Transmit()

<UL\_TriggerTransmit>()

<UL\_TriggerTransmit>(Std\_ReturnType,

CAN Interface.

CanIf User

The following sequence diagrams show the interactions of [TtcanIf](#page-8-1) additional to the

<span id="page-48-1"></span>**9.1 Transmission with JobList (TriggerTransmit with decoupled**

TtcanIf\_JobListExec\_<Controller>()

<span id="page-48-2"></span>**Figure 9.1: CAN Interface Time Triggered transmission with [Job List](#page-8-17)**

49 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

CanIf\_TTJobListExec\_<Controller>()

«module» CanIf

> - 
> -

AUTOSAR CP R21-11

Copy L-SDU into hardware buffer

«module» Can

«module» CanIf

> --

assignment

Software filtering (optional) and L-PDU

Can\_TTReceive(uint8, uint8, Can\_IdType\*, uint8\*, uint8\*)

Can\_TTReceive()

[CAN L-PDU ID was found]: DLC Check (optional)

<span id="page-49-0"></span>**9.2 Reception with Joblist**

CanIf User

Interrupt Service Routine

> --

<User\_RxIndication>()

<User\_RxIndication>(PduIdType, const PduInfoType\*)

-

-

  -

CanIf\_TTJobListExec\_<Controller>()

CanIf\_TTJobListExec\_<Controller>()

-

-

Copy\_Data() Copy\_Data()

**Figure 9.2: CAN Interface Time Triggered reception with [Job List](#page-8-17)**

50 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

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

<span id="page-50-0"></span>**9.3 Job List Execution Function**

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

Can\_TTSetTimeMark(uint8, Can\_TTTimeType, Can\_TTTimeSourceType): Std\_ReturnType

> Can\_TTCancelTimeMark (uint8): Std\_ReturnType

> > (uint8)

CanIf\_TTCancelTimeMark

**Figure 9.3: CAN Interface Time Triggered [Job List Execution Function](#page-8-11) ([JLEF](#page-8-11))**

51 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Ttcan\_SetTimeMark()

Get current joblist entry, check invocation time with current cycle time and execute joblist operation()

Get invocation time of next job and store respective values for the time mark()

Can\_TTGetControllerTime()

[YES]

[NO]

CanIf\_TTJobListExec\_<Controller>()

 

 

Get invocation time for first job in this basic cycle and store respective values for the time mark()

Can\_TTSetTimeMark

 

()

defaultValue = FALSE

min = 0 max = 0xFFFF

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

<span id="page-51-3"></span>DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+parameter

+parameter

+subContainer

CanIfTTMaxIsrDelay: EcucIntegerParamDef

CanIfTTDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CANIF\_TT\_E\_JLE\_SYNC: EcucReferenceDef

+reference

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

<span id="page-51-0"></span>**10 Configuration specification**

[section](#page-57-0) [10.2](#page-57-0) specifies published information of [TtcanIf](#page-8-1).

**Additional TTCAN specific configuration parameters**

+subContainer

+parameter

<span id="page-51-1"></span>**10.1 Containers and configuration parameters**

SWS\_BSWGeneral].

CanIfPrivateCfg:

face SWS, ECUC\_CanIf\_00675].

**SWS Item** [ECUC\_CanIf\_00005] **Container Name** CanIfTTGeneral

<span id="page-51-2"></span>**10.1.1 CanIfTTGeneral**

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[5,](#page-10-7) chapter 10.1 "Introduction to configuration specification" in

[section](#page-51-1) [10.1](#page-51-1) specifies the structure (containers) and the parameters of [TtcanIf](#page-8-1).

EcucParamConfContainerDef CanIfTTJoblist: EcucBooleanParamDef

CanIfTTGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfSupportTTCAN: EcucBooleanParamDef defaultValue = FALSE

**Figure 10.1: CAN Interface Time Triggered Private Configuration**

The parameter CanIfSupportTTCAN is described in Specification of [\[2,](#page-10-4) CAN Inter-

52 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Parent Container** CanIfPrivateCfg

**Parent Container** [CanIfTTGeneral](#page-51-3)

**Type** EcucBooleanParamDef

false

**Name** CanIfTTMaxIsrDelay [ECUC\_CanIf\_00127]

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTTGeneral](#page-51-3)

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-52-1"></span>and used.

**Name** CanIfTTJoblist [ECUC\_CanIf\_00126]

CanIfSupportTTCAN.

**Description** CanIfTTGeneral is specified in the SWS TTCAN Interface and defines if and in which way TTCAN is supported.

**Description** Defines whether TTCAN is processed via a joblist. TRUE: Joblist is used. FALSE: No joblist is used.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-52-0"></span>dependency: CanIfSupportTTCAN

**Description** Defines the maximum delay for the execution of the joblist execution

by parameter CanIfTTJobList.

dependency: CanIfTTJobList

53 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675),

This parameter is only configurable if TTCAN is enabled by parameter

function JLEF. This parameter is only configurable if a joblist is enabled

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

<span id="page-53-1"></span>shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

errors are provided in this container and can be extended by

synchronization to the local time of the TTCAN controller.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

54 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Included Containers**

[CanIfTTDemEvent](#page-53-1) [ParameterRefs](#page-53-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-53-0"></span>**10.1.2 CanIfTTDemEventParameterRefs**

**SWS Item** [ECUC\_CanIf\_00835]

**Parent Container** [CanIfTTGeneral](#page-51-3)

**Configuration Parameters**

**Multiplicity** 0..1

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

**Container Name** CanIfTTDemEventParameterRefs

**Parent Container** [CanIfTTDemEventParameterRefs](#page-53-1)

true

true

**Description** Container for the references to DemEventParameter elements which

vendor-specific error references.

**Description** Reference to configured DEM event to report that the JLEF lost

**Name** CANIF\_TT\_E\_JLE\_SYNC [ECUC\_CanIf\_00836]

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

CanIfTTTxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

symbolicNameValue = true

max = 63 min = 0

<span id="page-54-0"></span>**10.1.3 CanIfTTTxFrameTriggering**

**SWS Item** [ECUC\_CanIf\_00142] **Container Name** CanIfTTTxFrameTriggering

**Parent Container** [CanIfTTTxFrameTriggering](#page-54-1)

**Type** EcucIntegerParamDef

true

true

**Parent Container** CanIfTxPduCfg

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Range** 0 .. 65535

CanIfTTTxFrameTriggering: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

CanIfTTTxJoblistTimeMark: EcucIntegerParamDef

**Figure 10.2: CAN Interface Time Triggered Transmit PDU Configuration**

**Description** CanIfTTTxFrameTriggering is specified in the SWS TTCAN Interface

**Description** Defines the point in time, when the joblist execution funciton (JLEF)

and a joblist is used.

**Name** CanIfTTTxJoblistTimeMark [ECUC\_CanIf\_00132]

parameter CanIfTTJobList.

and defines Frame trigger for TTCAN transmission.

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675),

shall be called for the referenced tx frame trigger. Value is given in cycle time. This parameter is only configurable if a joblist is enabled by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

55 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

+parameter +parameter

<span id="page-54-1"></span>min = 0 max = 0xFFFF lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTTRxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

+parameter

symbolicNameValue = true

max = 63 min = 0

**Pre-compile time** X VARIANT-PRE-COMPILE

Trigger of a hardware object in the TTCAN Driver Module, which is referred via plain CAN parameter CANIF\_HTH\_HANDLETYPE\_REF. This parameter is only configurable if a joblist is enabled by parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CanIfTTJoblist

**Name** CanIfTTTxHwObjectTriggerIdRef [ECUC\_CanIf\_00128]

dependency: CanIfTTJoblist

CanIfTTRxFrameTriggering: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanTTRxJoblistTimeMark: EcucIntegerParamDef

**Figure 10.3: CAN Interface Time Triggered Receive PDU Configuration**

56 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

min = 0 max = 0xFFFF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

CanIfTTJobList.

**Type** Reference to CanTTHardwareObjectTrigger

true

**Description** This parameter refers to a particular TTCAN hardware transmit object

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-55-0"></span>**10.1.4 CanIfTTRxFrameTriggering**

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Parent Container** [CanIfTTTxFrameTriggering](#page-54-1)

**Class**

**SWS Item** [ECUC\_CanIf\_00003] **Container Name** CanIfTTRxFrameTriggering

**Parent Container** [CanIfTTRxFrameTriggering](#page-56-0)

**Type** EcucIntegerParamDef

true

true

**Description** CanIfTTRxFrameTriggering is specified in the SWS TTCAN Interface

and a joblist is used for reception.

**Description** Defines the point in time, when the joblist execution funciton (JLEF)

**Name** CanTTRxJoblistTimeMark [ECUC\_CanIf\_00136]

CanIfTTJobList.

<span id="page-56-0"></span>and defines Frame trigger for TTCAN reception.

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675),

shall be called for the referenced rx trigger. Value is given in cycle time. This parameter is only configurable if a joblist is enabled by parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Trigger of a hardware object in the TTCAN Driver Module, which is referred via plain CAN parameter CANIF\_HRH\_HANDLETYPE\_REF. This parameter is only configurable if a joblist is enabled by parameter

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CanIfTTJoblist

**Name** CanIfTTRxHwObjectTriggerIdRef [ECUC\_CanIf\_00133]

CanIfTTJobList.

**Type** Reference to CanTTHardwareObjectTrigger

true

**Description** This parameter refers to a particular TTCAN hardware receive object

57 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Parent Container** CanIfRxPduCfg

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Parent Container** [CanIfTTRxFrameTriggering](#page-56-0)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CanIfTTJoblist

For details refer to the [\[5,](#page-10-7) chapter 10.1 "Published Information" in SWS\_BSWGeneral]

58 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-57-0"></span>**10.2 Published information**

**Class**

<span id="page-58-0"></span>**A Not applicable requirements**

*()*

**[SWS\_TtCanIf\_99999]** dThese requirements are not applicable to this specification.c

59 of 59 Document ID 433: AUTOSAR\_SWS\_TTCANInterface