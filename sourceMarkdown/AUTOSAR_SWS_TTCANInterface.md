**Document Title** Specification of TTCAN Interface

**Document Change History**

• Header File Cleanup

• Editorial changes

• Remove CCMSM • Dem API update • Editorial changes

• Fixed error section • Editorial changes

• Updated disclaimer • Editorial changes

• Editorial changes

• Editorial changes

description

• Replace Can\_ReturnType with Std\_ReturnType overlay

• Improved extended production error

• Adapted description of exported TTCAN EcuC containers

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 433

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 60

• Updated scope of parameters • Formal update for traceability

• Aligned to General Documents

[<User\\_TriggerTransmit>](#page-47-0)

[<User\\_TriggerTransmit>](#page-47-0)

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

ComStack harmonization • Described behaviour of negative

function with generated artifact from

• Adapted Production Error

analysis

• Updated

Administration • Initial Release

— AUTOSAR CONFIDENTIAL —

Specification

return value of

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 60

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 60

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-20-0) 21

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 CanIf\\_TTTimeType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 CanIf\\_TTMasterSlaveModeType](#page-21-0) . . . . . . . . . . . . . . . . 22 [8.2.3 CanIf\\_TTSyncModeEnumType](#page-21-1) . . . . . . . . . . . . . . . . . 22 [8.2.4 CanIf\\_TTMasterStateType](#page-21-2) . . . . . . . . . . . . . . . . . . . 22 [8.2.5 CanIf\\_TTErrorLevelEnumType](#page-22-0) . . . . . . . . . . . . . . . . . 23 [8.2.6 CanIf\\_TTErrorLevelType](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 CanIf\\_TTSevereErrorEnumType](#page-23-0) . . . . . . . . . . . . . . . . 24 [8.2.8 CanIf\\_TTTimeSourceType](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [8.2.9 CanIf\\_TTEventEnumType](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24

[7.1 General Functionality](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 TTCAN Interface State Machine](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 TTCAN Job List](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 TTCAN Job List Execution Function](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.5 Data communication via TTCAN](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.6 TTCAN Controller mode](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.7 Error classification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.1 Development Errors](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.2 Runtime Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.3 Transient Faults](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.4 Production Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7.5 Extended Production Errors](#page-19-5) . . . . . . . . . . . . . . . . . . . 20

[5.1 Additional TTCAN specific dependencies to other modules](#page-12-1) . . . . . . . 13 [5.1.1 AUTOSAR Operating System](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.1.2 AUTOSAR PDU router](#page-12-3) . . . . . . . . . . . . . . . . . . . . . 13 [5.1.3 Upper Protocol Layers](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.4 TTCAN Driver](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

4 of 60

[8.2.10 CanIf\\_TTTimingErrorIRQType](#page-24-0) . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 CanIf\\_TTGetControllerTime](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [8.3.2 CanIf\\_TTGetMasterState](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [8.3.3 CanIf\\_TTGetNTUActual](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 CanIf\\_TTGetErrorLevel](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.3.5 CanIf\\_TTSetNextIsGap](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [8.3.6 CanIf\\_TTSetEndOfGap](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.7 CanIf\\_TTSetTimeCommand](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [8.3.8 CanIf\\_TTGlobalTimePreset](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 [8.3.9 CanIf\\_TTSetExtClockSyncCommand](#page-31-0) . . . . . . . . . . . . . 32 [8.3.10 CanIf\\_TTSetNTUAdjust](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.4 Optional Function definitions](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.1 CanIf\\_TTJobListExec\\_<Controller>](#page-33-1) . . . . . . . . . . . . . . 34 [8.4.2 CanIf\\_TTGetSyncQuality](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [8.4.3 CanIf\\_TTSetTimeMark](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [8.4.4 CanIf\\_TTCancelTimeMark](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [8.4.5 CanIf\\_TTAckTimeMark](#page-36-1) . . . . . . . . . . . . . . . . . . . . . 37 [8.4.6 CanIf\\_TTEnableTimeMarkIRQ](#page-37-0) . . . . . . . . . . . . . . . . . 38 [8.4.7 CanIf\\_TTDisableTimeMarkIRQ](#page-38-0) . . . . . . . . . . . . . . . . . 39 [8.4.8 CanIf\\_TTGetTimeMarkIRQStatus](#page-39-0) . . . . . . . . . . . . . . . 40 [8.5 Scheduled Functions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6 Callback Notifications](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.1 CanIf\\_TTApplWatchdogError](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [8.6.2 CanIf\\_TTTimingError](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.3 CanIf\\_TTSevereError](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.4 CanIf\\_TTGap](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.5 CanIf\\_TTStartOfCycle](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.6 CanIf\\_TTTimeDisc](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.7 CanIf\\_TTMasterStateChange](#page-44-1) . . . . . . . . . . . . . . . . . . 45 [8.7 Expected interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.7.1 Mandatory interfaces](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [8.7.2 Optional Interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.7.3 Configurable Interfaces](#page-47-1) . . . . . . . . . . . . . . . . . . . . . 48 [8.7.3.1 <User\\_TriggerTransmit>](#page-47-2) . . . . . . . . . . . . . . . . 48

[9 Sequence diagrams](#page-49-0) 50

[10 Configuration specification](#page-52-0) 53

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

5 of 60

[10.1 Containers and configuration parameters](#page-52-1) . . . . . . . . . . . . . . . . . 53 [10.1.1 CanIfTTGeneral](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.1.2 CanIfTTDemEventParameterRefs](#page-54-0) . . . . . . . . . . . . . . . 55 [10.1.3 CanIfTTTxFrameTriggering](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [10.1.4 CanIfTTRxFrameTriggering](#page-56-0) . . . . . . . . . . . . . . . . . . . 57

[9.1 Transmission with JobList \(TriggerTransmit with decoupled buffer access\)](#page-49-1) 50 [9.2 Reception with Joblist](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.3 Job List Execution Function](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52

[10.2 Published information](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

[A Not applicable requirements](#page-59-0) 60

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

6 of 60

<span id="page-6-0"></span>**1 Introduction and functional overview**

[TTCAN Driver](#page-8-2) for the upper communication layers.

ment).

7 of 60

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module TTCAN Interface (called "'TtcanIf"' in this docu-

The base for this document is [\[1,](#page-10-3) ISO 11898-4]. It is assumed that the reader is familiar with this specification. This document will not describe TTCAN functionality again.

[TtcanIf](#page-8-1) is located in the communication hardware abstraction under the communication service layers (i.e. TTCAN State Manager, TTCAN Network Management, TTCAN Transport Protocol, PDU Router). It represents the interface to the services of the

[TtcanIf](#page-8-1) is an extension of the [\[2,](#page-10-4) CAN Interface module (CanIf)] so this document

**Figure 1.1: AUTOSAR TTCAN Layer Model (see [\[3\]](#page-10-5))**

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

shall only provide information and specifications which differ from [CanIf](#page-8-3).

Messages, which are configured for [Exclusive Time Windows](#page-8-4), will be transmitted periodically with every [Tx\\_Trigger](#page-9-0) configured for this message ([Continuous](#page-8-5)

Messages, which are configured for [Arbitrating Time Windows](#page-8-6), will be transmit-

[TtcanIf](#page-8-1) consists of all TTCAN hardware independent tasks, which belong to the TTCAN communication device drivers of the corresponding ECU. This functionality is implemented once in [TtcanIf](#page-8-1), so that underlying TTCAN device drivers only focus

[TtcanIf](#page-8-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: transmit request processing, transmit confirmation / receive indication / error notification and start / stop of a [TTCAN Controller](#page-8-8) and thus waking up / participating on a network. Its data processing and notification API is based on CAN [L-PDUs](#page-8-9), whereas the APIs for control

In case of transmit requests [TtcanIf](#page-8-1) completes the [L-PDU](#page-8-9) transmission with corresponding parameters and relays the CAN [L-PDU](#page-8-9) via the appropriate [TTCAN Driver](#page-8-2) to the [TTCAN Controller](#page-8-8). At reception [TtcanIf](#page-8-1) distributes the received [L-PDUs](#page-8-9) to the upper layer. The assignment between receive [L-PDU](#page-8-9) and upper layer is statically configured. At transmit confirmation [TtcanIf](#page-8-1) is responsible for the notification of

[TtcanIf](#page-8-1) provides TTCAN communication abstracted access to the lower layer services for control and supervision of the TTCAN network. [TtcanIf](#page-8-1) forwards the status change requests from the CAN State Manager downwards to the lower layer TTCAN device drivers, and upwards the lower layer events are forwarded by [TtcanIf](#page-8-1) to e.g.

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

on access and control of the corresponding specific TTCAN hardware device.

and mode handling provide a [TTCAN Controller](#page-8-8) related view.

upper layers about successful transmission.

the corresponding NM module.

8 of 60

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

9 of 60

The glossary below includes acronyms and abbreviations relevant to [TtcanIf](#page-8-1) that are

<span id="page-8-18"></span><span id="page-8-3"></span>Communication Job A TTCAN Communication Job defines the specific communication

<span id="page-8-8"></span><span id="page-8-5"></span>Continuous Transmission Contrary to [Single Shot](#page-8-7) a message will be transmitted cyclically even without a new transmit request. Controller A (TTCAN-)Controller is a CPU on-chip or external standalone

DLC Data Length Code (part of [L-PDU](#page-8-9) that describes the SDU length)

<span id="page-8-21"></span>Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN

<span id="page-8-17"></span>Job List A TTCAN Job List is a list of (maybe different) Communication

<span id="page-8-7"></span>Single Shot A message will be transmitted only once contrary to [Continuous](#page-8-5)

— AUTOSAR CONFIDENTIAL —

<span id="page-8-9"></span>L-PDU Protocol Data Unit for the [Data Link Layer](#page-8-10) ([DLL](#page-8-10))

[Transmission](#page-8-5).

<span id="page-8-2"></span><span id="page-8-1"></span>TtcanDrv CAN Driver module with enabled TTCAN functionality TtcanIf CAN Interface module with enabled TTCAN functionality

RAM of the CAN hardware unit / [CAN Controller](#page-8-8).

Jobs sorted according to their respective execution start time.

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

channel.

before the first execution of [TtcanIf](#page-8-1) code.

operation and the assigned execution time.

static configuration parameters stored in [TtcanIf](#page-8-1); may be defined after compilation of the code of [TtcanIf](#page-8-1), but have to be defined

hardware device. One Controller is connected to one physical

<span id="page-9-3"></span><span id="page-9-2"></span>CanSM CAN State Manager CanTp CAN Transport Protocol TX Transmission or transmit Tx\_Trigger See [\[1,](#page-10-3) ISO 11898-4]

<span id="page-9-1"></span><span id="page-9-0"></span>UL Upper layer

10 of 60

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-10-0"></span>**3 Related documentation**

document.

**Bibliography**

<span id="page-10-6"></span>[4] Glossary

11 of 60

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

All documents of the referenced CAN Interface document [\[2\]](#page-10-4) are also valid for this

<span id="page-10-3"></span>[1] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-10-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

12 of 60

The constraints and assumptions of [TtcanIf](#page-8-1) are the same as for [CanIf](#page-8-3) [\[2\]](#page-10-4).

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-2"></span>**5.1.1 AUTOSAR Operating System**

[TTCAN Controller](#page-8-8).

specific. Refer to [section](#page-15-3) [7.3.](#page-15-3)

<span id="page-12-3"></span>**5.1.2 AUTOSAR PDU router**

<span id="page-12-4"></span>**5.1.3 Upper Protocol Layers**

BSW module.

[tion](#page-40-0) [8.5\)](#page-40-0).

13 of 60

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

[TtcanIf](#page-8-1) provides additional notification services used by [TtcanDrv](#page-8-2) (refer to [sec-](#page-40-0)

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

> [\[SWS\\_TtCanIf\\_00008\]](#page-19-6) [\[SWS\\_TtCanIf\\_00145\]](#page-16-2)

> [\[SWS\\_TtCanIf\\_00065\]](#page-24-3) [\[SWS\\_TtCanIf\\_00067\]](#page-25-1) [\[SWS\\_TtCanIf\\_00069\]](#page-26-1) [\[SWS\\_TtCanIf\\_00070\]](#page-27-1) [\[SWS\\_TtCanIf\\_00072\]](#page-28-1) [\[SWS\\_TtCanIf\\_00073\]](#page-29-1) [\[SWS\\_TtCanIf\\_00074\]](#page-30-2) [\[SWS\\_TtCanIf\\_00075\]](#page-30-3) [\[SWS\\_TtCanIf\\_00076\]](#page-31-1) [\[SWS\\_TtCanIf\\_00077\]](#page-32-1) [\[SWS\\_TtCanIf\\_00080\]](#page-34-1) [\[SWS\\_TtCanIf\\_00082\]](#page-35-1) [\[SWS\\_TtCanIf\\_00083\]](#page-36-2) [\[SWS\\_TtCanIf\\_00084\]](#page-36-3) [\[SWS\\_TtCanIf\\_00085\]](#page-37-1) [\[SWS\\_TtCanIf\\_00086\]](#page-38-1) [\[SWS\\_TtCanIf\\_00087\]](#page-39-1) [\[SWS\\_TtCanIf\\_00101\]](#page-25-2) [\[SWS\\_TtCanIf\\_00102\]](#page-26-2) [\[SWS\\_TtCanIf\\_00103\]](#page-27-2) [\[SWS\\_TtCanIf\\_00104\]](#page-28-2) [\[SWS\\_TtCanIf\\_00105\]](#page-28-3) [\[SWS\\_TtCanIf\\_00106\]](#page-29-2) [\[SWS\\_TtCanIf\\_00107\]](#page-30-4) [\[SWS\\_TtCanIf\\_00108\]](#page-31-2) [\[SWS\\_TtCanIf\\_00109\]](#page-32-2) [\[SWS\\_TtCanIf\\_00110\]](#page-33-2) [\[SWS\\_TtCanIf\\_00112\]](#page-34-2) [\[SWS\\_TtCanIf\\_00113\]](#page-35-2) [\[SWS\\_TtCanIf\\_00114\]](#page-36-4) [\[SWS\\_TtCanIf\\_00115\]](#page-37-2) [\[SWS\\_TtCanIf\\_00116\]](#page-38-2) [\[SWS\\_TtCanIf\\_00117\]](#page-38-3) [\[SWS\\_TtCanIf\\_00119\]](#page-39-2)

> [\[SWS\\_TtCanIf\\_00089\]](#page-40-3) [\[SWS\\_TtCanIf\\_00090\]](#page-41-2) [\[SWS\\_TtCanIf\\_00091\]](#page-42-1) [\[SWS\\_TtCanIf\\_00092\]](#page-43-1) [\[SWS\\_TtCanIf\\_00093\]](#page-44-2) [\[SWS\\_TtCanIf\\_00094\]](#page-44-3)

> [\[SWS\\_TtCanIf\\_00141\]](#page-18-1) [\[SWS\\_TtCanIf\\_00143\]](#page-15-5)

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

transceiver Driver(s) and Upper Layers

<span id="page-13-3"></span>**[SRS\_Can\_01121]** CAN Interface shall be the interface layer

<span id="page-13-4"></span>**[SRS\_Can\_01131]** The CAN Interface module shall provide the

14 of 60

possibility to have polling and callback notification mechanism in parallel

<span id="page-13-1"></span>**[SRS\_TtCan\_41010]** A Job List shall be configurable. [\[SWS\\_TtCanIf\\_00002\]](#page-15-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_TtCanIf\\_00007\]](#page-16-1)

between the underlying CAN Driver(s) and CAN

> [\[SWS\\_TtCanIf\\_00004\]](#page-16-3) [\[SWS\\_TtCanIf\\_00006\]](#page-16-4) [\[SWS\\_TtCanIf\\_00007\]](#page-16-1) [\[SWS\\_TtCanIf\\_00032\]](#page-33-3) [\[SWS\\_TtCanIf\\_00033\]](#page-33-4) [\[SWS\\_TtCanIf\\_00079\]](#page-33-5) [\[SWS\\_TtCanIf\\_00145\]](#page-16-2)

> [\[SWS\\_TtCanIf\\_00120\]](#page-18-2) [\[SWS\\_TtCanIf\\_00121\]](#page-18-3) [\[SWS\\_TtCanIf\\_00122\]](#page-41-3)

<span id="page-14-0"></span>**[SRS\_TtCan\_41011]** If a Job List is available (see SRS\_Tt

<span id="page-14-1"></span>**[SRS\_TtCan\_41013]** An occurred severe error (S3) shall be

of CAN SRS)

15 of 60

Job List Execution Function.

Can\_41010) it shall be executed by a separate

processed as a BusOff (see SRS\_Can\_01029

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-15-0"></span>**7 Functional specification**

Time-triggered CAN is a higher level protocol layer additional to the CAN protocol itself,

This functional specification only provide specifications, which are additional to the CAN stack, to realize the mode Time Triggered CAN (TTCAN). Nevertheless the im-

**Figure 7.1: Exemplary Startup of TTCAN**

A [TTCAN Job List](#page-8-17) is a list of [Communication Jobs](#page-8-18) sorted according to their re-

The [TTCAN Job List](#page-8-17) shall be used if a synchronized copy operation into the [Con](#page-8-8)[troller](#page-8-8) is required and/or a synchronized readout of the [Controller](#page-8-8) (optional feature) shall be realized. Otherwise the normal CAN procedure without a [Job List](#page-8-17) can

**[SWS\_TtCanIf\_00002]** d The Copy Operation into/from the [TTCAN Controller](#page-8-8) shall

<span id="page-15-5"></span>**[SWS\_TtCanIf\_00143]** d For each [Controller](#page-8-8) that is controlled by [TtcanIf](#page-8-1) one dedicated [Job List](#page-8-17) and one dedicated [JLEF](#page-8-11) (refer to [section](#page-15-3) [7.3\)](#page-15-3) shall be used. It's possible to mixture both variants, with and without the usage of a [Job List](#page-8-17). c

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

be scheduled within a [Job List](#page-8-17). c*[\(SRS\\_TtCan\\_41010\)](#page-13-1)*

which remains unchanged within the time-triggered communication.

plementation shall provide the Standard CAN mode anyway.

<span id="page-15-2"></span>**7.2 TTCAN Interface State Machine**

[TtcanIf](#page-8-1) use the same states as [CanIf](#page-8-3).

<span id="page-15-3"></span>**7.3 TTCAN Job List**

spective execution start time.

<span id="page-15-4"></span>be used.

16 of 60

*[\(SRS\\_TtCan\\_41010\)](#page-13-1)*

<span id="page-15-1"></span>**7.1 General Functionality**

<span id="page-16-0"></span>**7.4 TTCAN Job List Execution Function**

<span id="page-16-4"></span>The execution of [JLEF](#page-8-11) is implementation specific.

• CanIf\_TTJobListExec\_0() for Controller # 0

• CanIf\_TTJobListExec\_1() for Controller # 1

• CanIf\_TTJobListExec\_2() for Controller # 2

• CanIf\_TTJobListExec\_3() for Controller # 3

Exemplary the JLEF performs the following steps:

• If the cycle time cannot be retrieved

DEM\_EVENT\_STATUS\_FAILED)

• Otherwise, the JLEF continues with step 2.

2. Check whether the JLEF was called by start of new Basic cycle.

(b) Terminate the execution of [JLEF](#page-8-11).

• If it is false, continue with step 3.

Can\_TTGetControllerTime().

• ... and so on, if more than 4 [Controllers](#page-8-8) are supported.

*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

<span id="page-16-1"></span>c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

<span id="page-16-2"></span>*[SRS\\_BSW\\_00337\)](#page-13-2)*

*[SRS\\_BSW\\_00337\)](#page-13-2)*

17 of 60

<span id="page-16-3"></span>**[SWS\_TtCanIf\_00004]** d If a [Job List](#page-8-17) is used, the [TTCAN Job List Exe](#page-8-11)[cution Function](#page-8-11) ([JLEF](#page-8-11)) shall execute the [Communication Jobs](#page-8-18) of the [Job](#page-8-17) [List](#page-8-17) synchronously to the Controller time (i.e. at well-defined points in time). c

**[SWS\_TtCanIf\_00006]** d The API names of the JLEF shall obey the following pattern:

**[SWS\_TtCanIf\_00007]** d If the [JLEF](#page-8-11) lost synchronisation to the [Local Time](#page-8-13) of the [TTCAN Controller](#page-8-8) then the function Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STATUS\_FAILED) shall be called. c*[\(SRS\\_TtCan\\_41011,](#page-14-0)*

**[SWS\_TtCanIf\_00145]** d If the [JLEF](#page-8-11) was executed successfully, then the function Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC, DEM\_EVENT\_STATUS\_PASSED) shall be called. c*[\(SRS\\_TtCan\\_41011,](#page-14-0)*

1. Retrieve the cycle time of the Controller by calling

• Otherwise check whether the next job is scheduled for this Basic cycle.

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC,

**–** If it is TRUE, set the interrupt timer to the next job's start time in order to

invoke the [JLEF](#page-8-11) again and terminate the execution of [JLEF](#page-8-11)

3. If the cycle Time delay compared to the job start time is larger than a maximum delay (configuration parameter [CanIfTTMaxIsrDelay](#page-53-0)), the execution of the [Job List](#page-8-17) is considered to be asynchronous to the local time and thus the

(a) Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC,

(b) Add some 'safety margin' (i.e. some timespan which takes jitter into account)

(c) Search the [Job List](#page-8-17) for the subsequent job, i.e. that job with an invocation

(d) Search for the next [Job List](#page-8-17) entry, which is valid for the current [Basic](#page-8-19) [Cycle](#page-8-19). If the end of the [Job List](#page-8-17) is reached, wrap around to the next [Basic Cycle](#page-8-19) and continue the search for that respective [Basic Cycle](#page-8-19).

• Schedule next job, exemplary by using the time mark interrupt

4. Retrieve the sorted list of Communication Operations of the current Job pointed to by the current job pointer and execute the retrieved communication operations

5. Search for the next [Job List](#page-8-17) entry, which is valid for the current [Basic Cycle](#page-8-19). If the end of the [Job List](#page-8-17) is reached, wrap around to the next [Basic Cycle](#page-8-19)

6. If the next job is scheduled for this Basic cycle set the interrupt timer to this job's

7. Call Dem\_SetEventStatus(CANIF\_TT\_E\_JLE\_SYNC,

TTCAN is a deterministic time driven communication system. Each datum that should be transmitted or received has to be scheduled [at system configuration time](#page-8-20).

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

time greater than the current [Local Time](#page-8-13) + safety margin.

(e) If the next job is scheduled for this [Basic Cycle](#page-8-19):

and continue the search for that respective [Basic Cycle](#page-8-19).

• Otherwise disable timer interrupt

(f) Terminate the execution of [JLEF](#page-8-11).

in the configured order.

Otherwise, the [JLEF](#page-8-11) continues with step 4.

start time Otherwise disable timer interrupt

DEM\_EVENT\_STATUS\_PASSED)

<span id="page-17-0"></span>**7.5 Data communication via TTCAN**

8. Terminate the execution of [JLEF](#page-8-11).

18 of 60

**–** Otherwise terminate execution of [JLEF](#page-8-11).

following actions are performed:

DEM\_EVENT\_STATUS\_FAILED)

A detailed description of Synchronization, Transmission Triggering, Reception Trigger-

**[SWS\_TtCanIf\_00141]** d If a [Job List](#page-8-17) is configured for a Tx L-PDU (see [CanI](#page-53-1)[fTTJoblist](#page-53-1)), a function call of CanIf\_Transmit() (see *SWS\_CanIf\_00318*) shall not directly call Can\_Write(). The information that a call of CanIf\_Transmit() occurred has to be buffered within [TtcanIf](#page-8-1) until the data is transmitted by the [Job](#page-8-17)

Note: The kind of buffering the information of [\[SWS\\_TtCanIf\\_00141\]](#page-18-1) is implementation

Rationale for [\[SWS\\_TtCanIf\\_00141\]](#page-18-1): A [Job List](#page-8-17) needs to be configured for [HW Ob](#page-8-21)[jects](#page-8-21) which transmit in *BasicCAN* mode, where one [HW Object](#page-8-21) can be used to serve different time slots within the TTCAN system matrix. In this case a [Job List](#page-8-17) has to take care, which message is available in the [HW Object](#page-8-21) at the correct time. A

This chapter corresponds to the chapter "'CAN Controller mode"' of the [\[2,](#page-10-4) CAN Inter-

**[SWS\_TtCanIf\_00120]** d If a CanIf Controller mode state machine is either in state CAN\_CS\_STARTED, CAN\_CS\_STOPPED or CAN\_CS\_SLEEP when function CanIf\_TTSevereError() is called, then [CanIf](#page-8-3) shall call the function CanSM\_ControllerBusOff() for the CAN Network assigned to parameter [Con-](#page-8-8)

<span id="page-18-3"></span>**[SWS\_TtCanIf\_00121]** d If a CanIf Controller mode state machine is in state CAN\_CS\_STARTED when the function CanIf\_TTSevereError(ControllerId, CanIf\_TTSevereError) is called with parameter ControllerId referencing that CanIf Controller mode state machine, then [CanIf](#page-8-3) shall call Can\_SetControllerMode(Controller, CAN\_CS\_STOPPED) and [CanIf](#page-8-3) shall call CanSM\_ControllerBusOff(ControllerId) of [CanSM](#page-9-3). c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

These APIs are mapped to a BusOff API of [CanSM](#page-9-3), because, they indicate a severe error of the [TTCAN Controller](#page-8-8). The handling and recovery of such an error is equal

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

ing, Initialization and Failure handling can be found in [\[1,](#page-10-3) ISO 11898-4].

Can\_Write() call directly after CanIf\_Transmit() can violate this.

[troller](#page-8-8) of CanIf\_TTSevereError(). c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

<span id="page-18-1"></span>Additional TTCAN specific requirements:

[List](#page-8-17). c*[\(SRS\\_TtCan\\_41010\)](#page-13-1)*

<span id="page-18-0"></span>**7.6 TTCAN Controller mode**

specific.

<span id="page-18-2"></span>face SWS].

to BusOff.

19 of 60

<span id="page-19-0"></span>**7.7 Error classification**

<span id="page-19-1"></span>**7.7.1 Development Errors**

<span id="page-19-2"></span>**7.7.2 Runtime Errors**

<span id="page-19-3"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-19-4"></span>**7.7.4 Production Errors**

c*[\(SRS\\_BSW\\_00337\)](#page-13-2)*

There are no production errors.

*Secondary Parameters:* -

20 of 60

<span id="page-19-5"></span>**7.7.5 Extended Production Errors**

<span id="page-19-7"></span>*Error Name:* CANIF\_TT\_E\_JLE\_SYNC *Short Description:* Lost Synchronization

<span id="page-19-6"></span>**[SWS\_TtCanIf\_00008]** d Extended Production Errors of [TtcanIf](#page-8-1) are defined in [7.1.](#page-19-7)

*Long Description:* [Job List Execution Function](#page-8-11) lost synchronization to the [TTCAN](#page-8-13)

*Detection Criteria:* Fail If the [JLEF](#page-8-11) lost synchronization to the [Local Time](#page-8-13) of the [TTCAN](#page-8-8)

**Table 7.1: Definition of Extended Production Errors**

— AUTOSAR CONFIDENTIAL —

than a maximum delay

Pass [JLEF](#page-8-11) was executed without synchronization loss

[Controller](#page-8-8) (see [\[SWS\\_TtCanIf\\_00007\]](#page-16-1)), e.g.: • If the cycle time cannot be retrieved

• If the cycle time delay compared to the job start time is larger

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

[Local Time](#page-8-13).

*Time Required:* depends on cause (e.g. [CanIfTTMaxIsrDelay](#page-53-0))

*Monitor Frequency:* continuous (see [\[SWS\\_TtCanIf\\_00007\]](#page-16-1))

There are no development errors.

<span id="page-20-0"></span>**8 API specification**

<span id="page-20-1"></span>**8.1 Imported types**

**[SWS\_TtCanIf\_00124]** d

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 CanIf\_TTTimeType**

*Type:* uint16

**[SWS\_TtCanIf\_00059]** d

*Available via:*

21 of 60

c*()*

**Additional TTCAN specific imported types**

*Module Header File Imported Type*

Can\_GeneralTypes Can\_GeneralTypes.h Can\_IdType ComStack\_Types ComStackTypes.h PduIdType

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types StandardTypes.h Std\_ReturnType

Note: PduIdType is missing as of ComStack\_Types.

**Additional TTCAN specific type definitions**

*Name:* CanIf\_TTTimeType

time

TtcanIf.h

Can Ttcan.h Can\_TTErrorLevelType

In the following sections, the TTCAN specific APIs and types are described.

Ttcan.h Can\_TTMasterStateType

Ttcan.h Can\_TTTimeSourceType Ttcan.h Can\_TTTimeType

Rte\_Dem\_Type.h Dem\_EventStatusType

**Table 8.1: TtcanIf\_ImportedTypes**

*Description:* 16 bit value representing time values of TTCAN, e.g. cycle, local or global

**Table 8.2: CanIf\_TTTimeType**

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Ttcan.h Can\_TTTURType

ComStackTypes.h PduInfoType

master

master

c*()*

<span id="page-21-0"></span>**8.2.2 CanIf\_TTMasterSlaveModeType**

*Name:* CanIf\_TTMasterSlaveModeType

*Range:* CANIF\_TT\_BACKUP\_MASTER – Master-Slave Mode: Backup

**Table 8.3: CanIf\_TTMasterSlaveModeType**

CANIF\_TT\_IN\_SCHEDULE – Sync mode: In\_Schedule CANIF\_TT\_SYNC\_OFF – Sync mode: Sync\_Off CANIF\_TT\_SYNCHRONIZING – Sync mode: Synchronizing

**Table 8.4: CanIf\_TTSyncModeEnumType**

— AUTOSAR CONFIDENTIAL —

masterSlaveMode –

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Range:* CANIF\_TT\_IN\_GAP – Sync mode: In\_Gap

CANIF\_TT\_CURRENT\_MASTER – Master-Slave Mode: Current

CANIF\_TT\_MASTER\_OFF – Master-Slave Mode: Master off CANIF\_TT\_SLAVE – Master-Slave Mode: Slave

**[SWS\_TtCanIf\_00096]** d

*Type:* Enumeration

*Description:* Master-Slave Mode

TtcanIf.h

<span id="page-21-1"></span>**8.2.3 CanIf\_TTSyncModeEnumType**

*Name:* CanIf\_TTSyncModeEnumType

**[SWS\_TtCanIf\_00097]** d

*Type:* Enumeration

*Description:* Sync mode

TtcanIf.h

<span id="page-21-2"></span>**8.2.4 CanIf\_TTMasterStateType**

*Name:* CanIf\_TTMasterStateType

SlaveModeType

**[SWS\_TtCanIf\_00060]** d

*Type:* Structure *Element:* CanIf\_TTMaster

*Available via:*

c*()*

22 of 60

*Available via:*

c*()*

offset

uint8 refTriggerOffset current value of ref trigger

syncMode –

*Description:* Master state type including sync mode, master-slave mode and current ref

*Range:* CANIF\_TT\_ERROR\_S0 – Error level S0: No Error

uint8 maxMessageStatus

uint8 minMessageStatus

Count

Count

**Table 8.7: CanIf\_TTErrorLevelType**

— AUTOSAR CONFIDENTIAL —

*Description:* TTCAN error level including min and max values of message status count

CANIF\_TT\_ERROR\_S1 – Error level S1: Warning CANIF\_TT\_ERROR\_S2 – Error level S2: Error CANIF\_TT\_ERROR\_S3 – Error level S3: Fatal Error

**Table 8.6: CanIf\_TTErrorLevelEnumType**

errorLevel Error Level (S0-S3)

Max value of message sta-

Min value of message sta-

tus count (0-7)

tus count (0-7)

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Table 8.5: CanIf\_TTMasterStateType**

CanIf\_TTSyncMode

EnumType

trigger offset

<span id="page-22-0"></span>**8.2.5 CanIf\_TTErrorLevelEnumType**

*Name:* CanIf\_TTErrorLevelEnumType

**[SWS\_TtCanIf\_00098]** d

*Type:* Enumeration

*Description:* Error level (S0-S3)

<span id="page-22-1"></span>**8.2.6 CanIf\_TTErrorLevelType**

*Name:* CanIf\_TTErrorLevelType

*Element:* CanIf\_TTErrorLevel EnumType

TtcanIf.h

**[SWS\_TtCanIf\_00061]** d

*Type:* Structure

TtcanIf.h

TtcanIf.h

*Available via:*

*Available via:*

*Available via:*

23 of 60

c*()*

c*()*

– Event: Watch Trigger reached

c*()*

*Available via:*

*Available via:*

c*()*

24 of 60

c*()*

<span id="page-23-0"></span>**8.2.7 CanIf\_TTSevereErrorEnumType**

*Name:* CanIf\_TTSevereErrorEnumType

*Description:* Event that causes a severe error

TtcanIf.h

<span id="page-23-1"></span>**8.2.8 CanIf\_TTTimeSourceType**

*Name:* CanIf\_TTTimeSourceType

TtcanIf.h

<span id="page-23-2"></span>**8.2.9 CanIf\_TTEventEnumType**

*Name:* CanIf\_TTEventEnumType

**[SWS\_TtCanIf\_00099]** d

*Type:* Enumeration

*Description:* Time source of time values in TTCAN

**[SWS\_TtCanIf\_00063]** d

*Type:* Enumeration

*Range:* CANIF\_TT\_CONFIG\_ERROR – Event: see ISO11898-4

CANIF\_TT\_APPL\_WATCHDOG – Event: see ISO 11898-4

**Table 8.8: CanIf\_TTSevereErrorEnumType**

*Range:* CANIF\_TT\_CYCLE\_TIME – Time source: Cycle Time

CANIF\_TT\_GLOBAL\_TIME – Time source: Global Time CANIF\_TT\_LOCAL\_TIME – Time source: Local Time CANIF\_TT\_UNDEFINED – Time source: Undefined

**Table 8.9: CanIf\_TTTimeSourceType**

*Range:* CANIF\_TT\_ERROR\_LEVEL\_CHANGED – Event: Error Level changed

CANIF\_TT\_SYNC\_FAILED – Event: Sync failed

— AUTOSAR CONFIDENTIAL —

CANIF\_TT\_NO\_ERROR – No error

CANIF\_TT\_INIT\_WATCH\_TRIGGER – Event: Init Watch Trigger reached

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

CANIF\_TT\_WATCH\_TRIGGER\_REACH

**[SWS\_TtCanIf\_00137]** d

*Type:* Enumeration

ED

CANIF\_TT\_TX\_OVERFLOW – Event: Tx Overflow CANIF\_TT\_TX\_UNDERFLOW – Event: Tx Underflow

**Table 8.10: CanIf\_TTEventEnumType**

errorLevel Current error level

event Event that caused the IRQ

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Description:* Event that causes a Timing/Error IRQ

TtcanIf.h

<span id="page-24-0"></span>**8.2.10 CanIf\_TTTimingErrorIRQType**

*Element:* CanIf\_TTErrorLevel Type

Type

<span id="page-24-1"></span>**8.3 Function definitions**

<span id="page-24-2"></span>**8.3.1 CanIf\_TTGetControllerTime**

<span id="page-24-3"></span>**[SWS\_TtCanIf\_00065]** d

*Service ID[hex]:* 0x33

25 of 60

*Sync/Async:* Synchronous

TtcanIf.h

*Name:* CanIf\_TTTimingErrorIRQType

CanIf\_TTEventEnum

indication and error level)

**Additional TTCAN specific function definitions**

*Service name:* CanIf\_TTGetControllerTime

)

*Syntax:* Std\_ReturnType CanIf\_TTGetControllerTime( uint8 ControllerId,

uint8\* CanIf\_TTCycleCount

<span id="page-24-4"></span>CanIf\_TTTimeType\* CanIf\_TTGlobalTime, CanIf\_TTTimeType\* CanIf\_TTLocalTime, CanIf\_TTTimeType\* CanIf\_TTCycleTime,

— AUTOSAR CONFIDENTIAL —

*Description:* Combines all events that are reported by CanIf\_TTTimingError (event

**Table 8.11: CanIf\_TTTimingErrorIRQType**

**[SWS\_TtCanIf\_00064]** d

*Type:* Structure

*Available via:*

*Available via:*

c*()*

c*()*

Address to store return value: Global time

E\_NOT\_OK: Development error occurred

Address to store return value: Cycle count value

*Reentrancy:* Non Reentrant

**Parameters (out):** CanIf\_TTGlobal

Time

Count

CanIf\_TTCycle

**Return value:** Std\_ReturnType E\_OK: Function successful

count of the controller

has to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGetMasterState( uint8 ControllerId,

CanIf\_TTCycleTime is a NULL pointer. c*()*

*Service name:* CanIf\_TTGetMasterState

)

<span id="page-25-0"></span>**8.3.2 CanIf\_TTGetMasterState**

<span id="page-25-1"></span>**[SWS\_TtCanIf\_00067]** d

*Service ID[hex]:* 0x34

26 of 60

**Parameters (inout):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

**Parameters (in):** ControllerId Controller from which the time information shall be retrieved

*Description:* Gets the current values for the global, local and cycle time and the cycle

**Table 8.12: CanIf\_TTGetControllerTime**

<span id="page-25-2"></span>**[SWS\_TtCanIf\_00101]** d The function [CanIf\\_TTGetControllerTime\(\)](#page-24-4) shall call Can\_TTGetControllerTime(Controller, Can\_TTGlobalTime, CanTT-LocalTime, Can\_TTCycleTime, Can\_TTCycleCount). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00010]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetControllerTime\(\)](#page-24-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetControllerTime\(\)](#page-24-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00011]** d Caveats of [CanIf\\_TTGetControllerTime\(\)](#page-24-4): [TtcanIf](#page-8-1)

**[SWS\_TtCanIf\_00066]** d If development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetControllerTime\(\)](#page-24-4) shall raise the error CANIF\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if one of the parameter CanIf\_TTCycleCount, CanIf\_TTGlobalTime, CanIf\_TTLocalTime and

CanIf\_TTMasterStateType\* CanIf\_TTMasterState

<span id="page-25-3"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

— AUTOSAR CONFIDENTIAL —

CanIf\_TTLocalTime Address to store return value: Local time CanIf\_TTCycleTime Address to store return value: Cycle time

Address to store return value: Master state

E\_NOT\_OK: Development error occurred

(sync\_off, synchronizing, in\_gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master) and the current

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (out):** CanIf\_TTMaster

State

**Return value:** Std\_ReturnType E\_OK: Function successful

value for ref trigger offset.

to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGetNTUActual( uint8 ControllerId, float32 CanIf\_TTNTUAct

CanIf\_TTMasterState is a NULL pointer. c*()*

*Service name:* CanIf\_TTGetNTUActual

)

<span id="page-26-0"></span>**8.3.3 CanIf\_TTGetNTUActual**

<span id="page-26-1"></span>**[SWS\_TtCanIf\_00069]** d

*Service ID[hex]:* 0x35

27 of 60

*Sync/Async:* Synchronous

**Parameters (inout):** None

*Available via:* TtcanIf.h

<span id="page-26-2"></span>c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

*Description:* Gets the master state. The master state includes the sync mode

**Table 8.13: CanIf\_TTGetMasterState**

**[SWS\_TtCanIf\_00102]** d The function [CanIf\\_TTGetMasterState\(\)](#page-25-3) shall call Can\_TTGetMasterState(Controller, Can\_TTMasterState). c

**[SWS\_TtCanIf\_00012]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetMasterState\(\)](#page-25-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetMasterState\(\)](#page-25-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00013]** d Caveats of [CanIf\\_TTGetMasterState\(\)](#page-25-3): [TtcanIf](#page-8-1) has

**[SWS\_TtCanIf\_00068]** d If development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetMasterState\(\)](#page-25-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter

— AUTOSAR CONFIDENTIAL —

<span id="page-26-3"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Reentrancy:* Non Reentrant

**Parameters (inout):** None

*Available via:* TtcanIf.h

<span id="page-27-0"></span>**8.3.4 CanIf\_TTGetErrorLevel**

*Service name:* CanIf\_TTGetErrorLevel

)

<span id="page-27-1"></span>**[SWS\_TtCanIf\_00070]** d

*Service ID[hex]:* 0x36

**Parameters (inout):** None

28 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Parameters (out):** CanIf\_TTNTUAct Address to store return value: Actual value of NTU.

**Table 8.14: CanIf\_TTGetNTUActual**

<span id="page-27-2"></span>**[SWS\_TtCanIf\_00103]** d The function [CanIf\\_TTGetNTUActual\(\)](#page-26-3) shall call Can\_TTGetNTUActual(Controller, Can\_TTTURAct). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00014]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetNTUActual\(\)](#page-26-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetNTUActual\(\)](#page-26-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00015]** d Caveats of [CanIf\\_TTGetNTUActual\(\)](#page-26-3): [TtcanIf](#page-8-1) has to

<span id="page-27-3"></span>CanIf\_TTErrorLevelType\* CanIf\_TTErrorLevel

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

trieved

— AUTOSAR CONFIDENTIAL —

**Parameters (out):** CanIf\_TTErrorLevel Address to store return value: Error level

**Return value:** Std\_ReturnType E\_OK: Function successful

controller from which the error level shall be re-

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

**Return value:** Std\_ReturnType E\_OK: Function successful

*Description:* Gets the actual value of NTU (network time unit).

Det\_ReportError service of the DET module. c*()*

be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGetErrorLevel( uint8 ControllerId,

derived from the actual value of TUR.

Value is given in microseconds

Together with the local oscillator period, the actual value of NTU can be

E\_NOT\_OK: Development error occurred

*Description:* Gets the error level. This includes the severity of the error level (S0-S3)

**Table 8.15: CanIf\_TTGetErrorLevel**

<span id="page-28-2"></span>**[SWS\_TtCanIf\_00104]** d The function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall call Can\_TTGetErrorLevel(Controller, Can\_TTErrorLevel). c

**[SWS\_TtCanIf\_00016]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00017]** d Caveats of [CanIf\\_TTGetErrorLevel\(\)](#page-27-3): [TtcanIf](#page-8-1) has to

**[SWS\_TtCanIf\_00071]** d If development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetErrorLevel\(\)](#page-27-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter CanIf\_TTErrorLevel is a NULL pointer.

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.16: CanIf\_TTSetNextIsGap**

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

*Available via:* TtcanIf.h

<span id="page-28-0"></span>**8.3.5 CanIf\_TTSetNextIsGap**

*Service name:* CanIf\_TTSetNextIsGap

<span id="page-28-4"></span>)

*Description:* Sets the "Next\_is\_Gap" bit.

*Syntax:* Std\_ReturnType CanIf\_TTSetNextIsGap( uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

<span id="page-28-1"></span>**[SWS\_TtCanIf\_00072]** d

*Service ID[hex]:* 0x37

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

<span id="page-28-3"></span>c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

29 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Det\_ReportError service of the DET module. c*()*

be initialized before this API service may be called. c*()*

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

c*()*

and the minimum and maximum value of the message status count.

**[SWS\_TtCanIf\_00105]** d The function [CanIf\\_TTSetNextIsGap\(\)](#page-28-4) shall call

**[SWS\_TtCanIf\_00018]** d If parameter [Controller](#page-8-8) of CanIf\_TTSetNextIsGap() has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetNextIsGap\(\)](#page-28-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00019]** d Caveats of [CanIf\\_TTSetNextIsGap\(\)](#page-28-4): [TtcanIf](#page-8-1) has to

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.17: CanIf\_TTSetEndOfGap**

<span id="page-29-2"></span>**[SWS\_TtCanIf\_00106]** d The function [CanIf\\_TTSetEndOfGap\(\)](#page-29-3) shall call

**[SWS\_TtCanIf\_00020]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTSetEndOfGap\(\)](#page-29-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetEndOfGap\(\)](#page-29-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00021]** d Caveats of [CanIf\\_TTSetEndOfGap\(\)](#page-29-3): [TtcanIf](#page-8-1) has to be

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_TTSetNextIsGap(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

Det\_ReportError service of the DET module. c*()*

be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTSetEndOfGap( uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

Can\_TTSetNextIsGap(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

Det\_ReportError service of the DET module. c*()*

initialized before this API service may be called. c*()*

<span id="page-29-0"></span>**8.3.6 CanIf\_TTSetEndOfGap**

*Service name:* CanIf\_TTSetEndOfGap

<span id="page-29-3"></span>)

*Description:* Signals the end of a gap.

<span id="page-29-1"></span>**[SWS\_TtCanIf\_00073]** d

*Service ID[hex]:* 0x38

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

30 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-30-0"></span>**8.3.7 CanIf\_TTSetTimeCommand**

*Service name:* CanIf\_TTSetTimeCommand

<span id="page-30-5"></span>)

*Syntax:* Std\_ReturnType CanIf\_TTSetTimeCommand( uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

amount of "global time preset"

Can\_TTSetTimeCommand(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGlobalTimePreset( uint8 ControllerId,

<span id="page-30-1"></span>**8.3.8 CanIf\_TTGlobalTimePreset**

*Service name:* CanIf\_TTGlobalTimePreset

)

<span id="page-30-3"></span>**[SWS\_TtCanIf\_00075]** d

*Service ID[hex]:* 0x3a

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

*Description:* Adjusts the global time at the beginning of the next basic cycle by the

**Table 8.18: CanIf\_TTSetTimeCommand**

<span id="page-30-4"></span>**[SWS\_TtCanIf\_00107]** d The function [CanIf\\_TTSetTimeCommand\(\)](#page-30-5) shall call

**[SWS\_TtCanIf\_00022]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeCommand\(\)](#page-30-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetTimeCommand\(\)](#page-30-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00023]** d Caveats of [CanIf\\_TTSetTimeCommand\(\)](#page-30-5): [TtcanIf](#page-8-1) has

CanIf\_TTTimeType CanIf\_TTGlobalTimePreset

— AUTOSAR CONFIDENTIAL —

<span id="page-30-6"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-30-2"></span>**[SWS\_TtCanIf\_00074]** d

*Service ID[hex]:* 0x39

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

31 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.19: CanIf\_TTGlobalTimePreset**

<span id="page-31-2"></span>**[SWS\_TtCanIf\_00108]** d The function [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6) shall call Can\_TTGlobalTimePreset(Controller, Can\_TTGlobalTimePreset). c

**[SWS\_TtCanIf\_00024]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00025]** d Caveats of [CanIf\\_TTGlobalTimePreset\(\)](#page-30-6): [TtcanIf](#page-8-1)

*Syntax:* Std\_ReturnType CanIf\_TTSetExtClockSyncCommand(

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

New value for "global time preset"

E\_NOT\_OK: Development error occurred

CanIf\_TTGlobal TimePreset

*Description:* Sets the value of "global time preset".

**Return value:** Std\_ReturnType E\_OK: Function successful

has to be initialized before this API service may be called. c*()*

<span id="page-31-3"></span>uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

<span id="page-31-0"></span>**8.3.9 CanIf\_TTSetExtClockSyncCommand**

)

*Service name:* CanIf\_TTSetExtClockSyncCommand

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

<span id="page-31-1"></span>**[SWS\_TtCanIf\_00076]** d

*Service ID[hex]:* 0x3b

**Parameters (inout):** None **Parameters (out):** None

32 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

module. c*()*

*Description:* Adjusts the NTU (network time unit) according to the value given by "NTU

**Table 8.20: CanIf\_TTSetExtClockSyncCommand**

<span id="page-32-2"></span>**[SWS\_TtCanIf\_00109]** d The function [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3) shall call Can\_TTSetExtClockSyncCommand(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00026]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00027]** d Caveats of [CanIf\\_TTSetExtClockSyncCommand\(\)](#page-31-3):

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller CanIf\_TTNTUAdjust New value for "NTU adjust".

**Table 8.21: CanIf\_TTSetNTUAdjust**

— AUTOSAR CONFIDENTIAL —

Value is given in microseconds.

Together with the local oscillator period, "TUR adjust" can be derived

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

[TtcanIf](#page-8-1) has to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTSetNTUAdjust( uint8 ControllerId,

**Return value:** Std\_ReturnType E\_OK: Function successful

from "NTU adjust".

<span id="page-32-3"></span>float32 CanIf\_TTNTUAdjust

Together with the local oscillator period, "TUR adjust" can be derived

adjust".

*Available via:* TtcanIf.h

<span id="page-32-0"></span>**8.3.10 CanIf\_TTSetNTUAdjust**

*Service name:* CanIf\_TTSetNTUAdjust

)

*Description:* Sets the value of "NTU adjust".

<span id="page-32-1"></span>**[SWS\_TtCanIf\_00077]** d

*Service ID[hex]:* 0x3c

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

33 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

from "NTU adjust".

<span id="page-33-2"></span>**[SWS\_TtCanIf\_00110]** d The function [CanIf\\_TTSetNTUAdjust\(\)](#page-32-3) shall call Can\_TTSetNTUAdjust(Controller, Can\_TTNTUAdjust). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00028]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTSetNTUAdjust\(\)](#page-32-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetNTUAdjust\(\)](#page-32-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00029]** d Caveats of [CanIf\\_TTSetNTUAdjust\(\)](#page-32-3): [TtcanIf](#page-8-1) has to

Det\_ReportError service of the DET module. c*()*

be initialized before this API service may be called. c*()*

**Additional optional TTCAN specific function definitions**

*Syntax:* void CanIf\_TTJobListExec\_<Controller>(

*Description:* Processes the job list of the TTCAN controller <Controller>.

**Table 8.22: CanIf\_TTJobListExec\_<Controller>**

<span id="page-33-3"></span>**[SWS\_TtCanIf\_00032]** d The function [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-33-6) shall exist once per [TTCAN Controller](#page-8-8), which use a [Job List](#page-8-17). c

<span id="page-33-4"></span>**[SWS\_TtCanIf\_00033]** d The function name of each instance of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-33-6) shall contain the index of the re-

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-33-0"></span>**8.4 Optional Function definitions**

<span id="page-33-1"></span>**8.4.1 CanIf\_TTJobListExec\_<Controller>**

*Service name:* CanIf\_TTJobListExec\_<Controller>

spective [TTCAN Controller](#page-8-8). c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

<span id="page-33-6"></span>void )

<span id="page-33-5"></span>**[SWS\_TtCanIf\_00079]** d

*Service ID[hex]:* 0x50

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Available via:* TtcanIf.h

c*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

*[\(SRS\\_TtCan\\_41011\)](#page-14-0)*

34 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

**[SWS\_TtCanIf\_00034]** d Caveats of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-33-6):

For each [TTCAN Controller](#page-8-8) (identified by index Controller), the execution of [CanIf\\_TTJobListExec\\_<Controller>\(\)](#page-33-6) can either run in a regular OS task or it

is registered in the [AUTOSAR OS](#page-8-22) as [ISR](#page-8-12), triggered by the [TTCAN Controller](#page-8-8).

TtcanIf has to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGetSyncQuality( uint8 ControllerId,

> <span id="page-34-3"></span>boolean\* CanIf\_TTClockSpeed, boolean\* CanIf\_TTGlobalTimePhase

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.23: CanIf\_TTGetSyncQuality**

<span id="page-34-2"></span>**[SWS\_TtCanIf\_00112]** d The function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall call Can\_TTGetSyncQuality(Controller, Can\_TTClockSpeed,

**[SWS\_TtCanIf\_00035]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00036]** d Caveats of [CanIf\\_TTGetSyncQuality\(\)](#page-34-3): TtcanIf has

— AUTOSAR CONFIDENTIAL —

tion deviation limit"

Address to store return value: True if the synchronization deviation is smaller than the "Synchroniza-

Address to store return value: True if the the global

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

time is in phase with the time master.

E\_NOT\_OK: Development error occurred

<span id="page-34-0"></span>**8.4.2 CanIf\_TTGetSyncQuality**

*Service name:* CanIf\_TTGetSyncQuality

)

Speed

*Description:* Gets the synchronization quality.

Can\_TTGlobalTimePhase). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

to be initialized before this API service may be called. c*()*

CanIf\_TTGlobal TimePhase

**Return value:** Std\_ReturnType E\_OK: Function successful

<span id="page-34-1"></span>**[SWS\_TtCanIf\_00080]** d

*Service ID[hex]:* 0x47

**Parameters (inout):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

35 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (out):** CanIf\_TTClock

**[SWS\_TtCanIf\_00081]** d If development error detection for TtcanIf is enabled: The function [CanIf\\_TTGetSyncQuality\(\)](#page-34-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if one of the parameter

CanIf\_ClockSpeed and CanIf\_GlobalTimePhase is a NULL pointer. c*()*

<span id="page-35-3"></span>CanIf\_TTTimeType CanIf\_TTTimeMark,

CanIf\_TTTimeSourceType CanIf\_TTTimeSource

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.24: CanIf\_TTSetTimeMark**

<span id="page-35-2"></span>**[SWS\_TtCanIf\_00113]** d The function [CanIf\\_TTSetTimeMark\(\)](#page-35-3) shall call Can\_TTSetTimeMark(Controller, Can\_TTTimeMark,

**[SWS\_TtCanIf\_00037]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTSetTimeMark\(\)](#page-35-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTSetTimeMark\(\)](#page-35-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00038]** d Caveats of [CanIf\\_TTSetTimeMark\(\)](#page-35-3): TtcanIf has to be

— AUTOSAR CONFIDENTIAL —

CanIf\_TTTimeMark Gives the value of the time mark to be set.

Defines the time source for the time mark to be set.

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-35-0"></span>**8.4.3 CanIf\_TTSetTimeMark**

*Service name:* CanIf\_TTSetTimeMark

)

CanIf\_TTTime

**Return value:** Std\_ReturnType E\_OK: Function successful

*Description:* Sets a new value for the time mark for the given time source.

Source

Can\_TTTimeSource). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

Det\_ReportError service of the DET module. c*()*

initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTSetTimeMark( uint8 ControllerId,

<span id="page-35-1"></span>**[SWS\_TtCanIf\_00082]** d

*Service ID[hex]:* 0x48

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

36 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-36-0"></span>**8.4.4 CanIf\_TTCancelTimeMark**

*Service name:* CanIf\_TTCancelTimeMark

<span id="page-36-5"></span>)

*Description:* Cancels the time mark.

*Syntax:* Std\_ReturnType CanIf\_TTCancelTimeMark( uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

Can\_TTCancelTimeMark(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTAckTimeMark( uint8 ControllerId

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.25: CanIf\_TTCancelTimeMark**

<span id="page-36-4"></span>**[SWS\_TtCanIf\_00114]** d The function [CanIf\\_TTCancelTimeMark\(\)](#page-36-5) shall call

**[SWS\_TtCanIf\_00039]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTCancelTimeMark\(\)](#page-36-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTCancelTimeMark\(\)](#page-36-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00040]** d Caveats of [CanIf\\_TTCancelTimeMark\(\)](#page-36-5): TtcanIf has

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

<span id="page-36-2"></span>**[SWS\_TtCanIf\_00083]** d

*Service ID[hex]:* 0x49

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

<span id="page-36-1"></span>**8.4.5 CanIf\_TTAckTimeMark**

*Service name:* CanIf\_TTAckTimeMark

<span id="page-36-6"></span>)

<span id="page-36-3"></span>**[SWS\_TtCanIf\_00084]** d

*Service ID[hex]:* 0x4a

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

37 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

E\_NOT\_OK: Development error occurred

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

*Description:* Acknowledges the time mark interrupt by resetting the flag in the interrupt

**Table 8.26: CanIf\_TTAckTimeMark**

<span id="page-37-2"></span>**[SWS\_TtCanIf\_00115]** d The function [CanIf\\_TTAckTimeMark\(\)](#page-36-6) shall call

**[SWS\_TtCanIf\_00041]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTAckTimeMark\(\)](#page-36-6) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTAckTimeMark\(\)](#page-36-6) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**[SWS\_TtCanIf\_00042]** d Caveats of [CanIf\\_TTAckTimeMark\(\)](#page-36-6): TtcanIf has to be

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.27: CanIf\_TTEnableTimeMarkIRQ**

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Return value:** Std\_ReturnType E\_OK: Function successful

Can\_TTAckTimeMark(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

Det\_ReportError service of the DET module. c*()*

initialized before this API service may be called. c*()*

*Service name:* CanIf\_TTEnableTimeMarkIRQ

*Description:* Enables the time mark interrupt.

)

*Syntax:* Std\_ReturnType CanIf\_TTEnableTimeMarkIRQ(

<span id="page-37-3"></span>uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

<span id="page-37-0"></span>**8.4.6 CanIf\_TTEnableTimeMarkIRQ**

<span id="page-37-1"></span>**[SWS\_TtCanIf\_00085]** d

*Service ID[hex]:* 0x4b

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

38 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

vector register.

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

<span id="page-38-2"></span>**[SWS\_TtCanIf\_00116]** d The function [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-3) shall call

**[SWS\_TtCanIf\_00043]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00044]** d Caveats of [CanIf\\_TTEnableTimeMarkIRQ\(\)](#page-37-3): TtcanIf

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Table 8.28: CanIf\_TTDisableTimeMarkIRQ**

<span id="page-38-3"></span>**[SWS\_TtCanIf\_00117]** d The function [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-4) shall call

**[SWS\_TtCanIf\_00045]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_TTEnableTimeMarkIRQ(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

has to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTDisableTimeMarkIRQ(

<span id="page-38-4"></span>uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

Can\_TTDisableTimeMarkIRQ(Controller). c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

<span id="page-38-0"></span>**8.4.7 CanIf\_TTDisableTimeMarkIRQ**

*Service name:* CanIf\_TTDisableTimeMarkIRQ

*Description:* Disables the time mark interrupt.

)

<span id="page-38-1"></span>**[SWS\_TtCanIf\_00086]** d

*Service ID[hex]:* 0x4c

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

39 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

**[SWS\_TtCanIf\_00046]** d Caveats of [CanIf\\_TTDisableTimeMarkIRQ\(\)](#page-38-4): TtcanIf

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN controller

**Parameters (out):** CanIf\_TTIRQStatus Address to store return value: True if the timer for

**Table 8.29: CanIf\_TTGetTimeMarkIRQStatus**

<span id="page-39-2"></span>**[SWS\_TtCanIf\_00119]** d The function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-39-3) shall call Can\_TTGetTimeMarkIRQStatus(Controller, Can\_TTIRQStatus). c

**[SWS\_TtCanIf\_00047]** d If parameter [Controller](#page-8-8) of [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-39-3) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), the function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-39-3) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**[SWS\_TtCanIf\_00048]** d Caveats of [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-39-3):

**[SWS\_TtCanIf\_00088]** d If development error detection for [TtcanIf](#page-8-1) is enabled: The function [CanIf\\_TTGetTimeMarkIRQStatus\(\)](#page-39-3) shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter

— AUTOSAR CONFIDENTIAL —

TtcanIf has to be initialized before this API service may be called. c*()*

CanIf\_IRQStatus is a NULL pointer. c*()*

the time mark is pending.

E\_NOT\_OK: Development error occurred

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

has to be initialized before this API service may be called. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTGetTimeMarkIRQStatus(

boolean\* CanIf\_TTIRQStatus

<span id="page-39-3"></span>uint8 ControllerId,

**Return value:** Std\_ReturnType E\_OK: Function successful

*Description:* Gets the IRQ status of the time mark.

<span id="page-39-0"></span>**8.4.8 CanIf\_TTGetTimeMarkIRQStatus**

)

*Service name:* CanIf\_TTGetTimeMarkIRQStatus

<span id="page-39-1"></span>**[SWS\_TtCanIf\_00087]** d

*Service ID[hex]:* 0x4d

**Parameters (inout):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01121\)](#page-13-3)*

*[\(SRS\\_Can\\_01121\)](#page-13-3)*

module. c*()*

40 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-40-0"></span>**8.5 Scheduled Functions**

<span id="page-40-1"></span>**8.6 Callback Notifications**

<span id="page-40-2"></span>**8.6.1 CanIf\_TTApplWatchdogError**

*Service name:* CanIf\_TTApplWatchdogError

)

<span id="page-40-3"></span>**[SWS\_TtCanIf\_00089]** d

*Service ID[hex]:* 0x5b

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

module. c*()*

41 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Additional TTCAN specific function definitions**

[TtcanIf](#page-8-1) has no additional scheduled functions.

This is a list of functions provided for other modules.

**Additional TTCAN specific callback notifications**

module either in context of a main function or an interrupt.

*Syntax:* Std\_ReturnType CanIf\_TTApplWatchdogError(

uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

*Description:* Reports an application watchdog error.

The callback notification specified within this chapter will be called by the CAN Driver

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

**Table 8.30: CanIf\_TTApplWatchdogError**

**[SWS\_TtCanIf\_00050]** d If parameter ControllerId of [CanIf\\_TTApplWatchdogError\(\)](#page-40-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTApplWatchdogError\(\)](#page-40-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

— AUTOSAR CONFIDENTIAL —

shall be reported.

<span id="page-40-4"></span>controller for which the application watchdog error

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

controller for which the timing error shall be re-

E\_NOT\_OK: Development error occurred

<span id="page-41-0"></span>**8.6.2 CanIf\_TTTimingError**

*Service name:* CanIf\_TTTimingError

)

*Syntax:* Std\_ReturnType CanIf\_TTTimingError( uint8 ControllerId,

> CanIf\_TTTiming ErrorIRQ

*Description:* Reports one of the following errors:

**Return value:** Std\_ReturnType E\_OK: Function successful

- Change of error level - Tx overflow / underflow - Synchronization failed - Init watch trigger

<span id="page-41-4"></span>CanIf\_TTTimingErrorIRQType CanIf\_TTTimingErrorIRQ

Type of timing error.

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

ported.

**Table 8.31: CanIf\_TTTimingError**

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S1 or S2 (see [\[1,](#page-10-3) ISO 11898-4]) have been detected in the corresponding

**[SWS\_TtCanIf\_00051]** d If parameter ControllerId of [CanIf\\_TTTimingError\(\)](#page-41-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTTimingError\(\)](#page-41-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

— AUTOSAR CONFIDENTIAL —

<span id="page-41-5"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-41-2"></span>**[SWS\_TtCanIf\_00090]** d

*Service ID[hex]:* 0x5c

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

<span id="page-41-1"></span>**8.6.3 CanIf\_TTSevereError**

*Service name:* CanIf\_TTSevereError

<span id="page-41-3"></span>**[SWS\_TtCanIf\_00122]** d

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

controller.

module. c*()*

42 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CanIf\_TTSevereError(

CanIf\_TTSevere

*Description:* Reports one of the following errors:

- config error

- failed to serve appl. watchdog

- watch trigger reached

Error

)

*Service ID[hex]:* 0x5c

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Available via:* TtcanIf.h

c*[\(SRS\\_TtCan\\_41013\)](#page-14-1)*

controller.

module. c*()*

43 of 60

<span id="page-42-0"></span>**8.6.4 CanIf\_TTGap**

<span id="page-42-1"></span>**[SWS\_TtCanIf\_00091]** d

*Service ID[hex]:* 0x5d

*Service name:* CanIf\_TTGap

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType CanIf\_TTGap(

)

<span id="page-42-2"></span>uint8 ControllerId

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

uint8 ControllerId,

CanIf\_TTSevereErrorEnumType CanIf\_TTSevereError

type of severe error

controller at which the severe error occured

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

**Table 8.32: CanIf\_TTSevereError**

Note: This callback service is called by the CAN Driver module (supporting TTCAN) and implemented in the CAN Interface module (supporting TTCAN). It is called if error level S3 (severe error, see [\[1,](#page-10-3) ISO 11898-4]) has been detected in the corresponding

**[SWS\_TtCanIf\_00123]** d If parameter ControllerId of [CanIf\\_TTSevereError\(\)](#page-41-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTSevereError\(\)](#page-41-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller for which the gap shall be reported.

E\_NOT\_OK: Development error occurred

controller for which the start of cycle shall be re-

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Cycle count value for the cycle that is started

E\_NOT\_OK: Development error occurred

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

**Table 8.33: CanIf\_TTGap**

**[SWS\_TtCanIf\_00052]** d If parameter ControllerId of [CanIf\\_TTGap\(\)](#page-42-2) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTGap\(\)](#page-42-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

ported.

**Table 8.34: CanIf\_TTStartOfCycle**

— AUTOSAR CONFIDENTIAL —

**Return value:** Std\_ReturnType E\_OK: Function successful

*Description:* Reports the occurrence of a gap.

Det\_ReportError service of the DET module. c*()*

*Syntax:* Std\_ReturnType CanIf\_TTStartOfCycle( uint8 ControllerId, uint8 CanIf\_TTCycleCount

CanIf\_TTCycle

**Return value:** Std\_ReturnType E\_OK: Function successful

Count

*Description:* Reports the start of a basic cycle.

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

<span id="page-43-0"></span>**8.6.5 CanIf\_TTStartOfCycle**

*Service name:* CanIf\_TTStartOfCycle

<span id="page-43-2"></span>)

<span id="page-43-1"></span>**[SWS\_TtCanIf\_00092]** d

*Service ID[hex]:* 0x5e

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

44 of 60

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

controller for which the time discontinuity shall be

<span id="page-44-5"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

E\_NOT\_OK: Development error occurred

**[SWS\_TtCanIf\_00053]** d If parameter ControllerId of [CanIf\\_TTStartOfCycle\(\)](#page-43-2) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTStartOfCycle\(\)](#page-43-2) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

reported.

**Table 8.35: CanIf\_TTTimeDisc**

**[SWS\_TtCanIf\_00054]** d If parameter ControllerId of [CanIf\\_TTTimeDisc\(\)](#page-44-4) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTTimeDisc\(\)](#page-44-4) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the

CanIf\_TTMasterStateType CanIf\_TTMasterState

— AUTOSAR CONFIDENTIAL —

module. c*()*

<span id="page-44-0"></span>**8.6.6 CanIf\_TTTimeDisc**

*Service name:* CanIf\_TTTimeDisc

<span id="page-44-4"></span>)

*Description:* Reports a time discontinuity.

Det\_ReportError service of the DET module. c*()*

*Service name:* CanIf\_TTMasterStateChange

)

*Syntax:* Std\_ReturnType CanIf\_TTMasterStateChange( uint8 ControllerId,

<span id="page-44-1"></span>**8.6.7 CanIf\_TTMasterStateChange**

<span id="page-44-3"></span>**[SWS\_TtCanIf\_00094]** d

*Service ID[hex]:* 0x60

45 of 60

*Syntax:* Std\_ReturnType CanIf\_TTTimeDisc( uint8 ControllerId

**Return value:** Std\_ReturnType E\_OK: Function successful

<span id="page-44-2"></span>**[SWS\_TtCanIf\_00093]** d

*Service ID[hex]:* 0x5f

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

global, local and cycle time and the

the severity of the error level (S0- S3) and the minimum and maximum value of the message status count.

cycle count of the controller

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

controller for which the master state change shall be

Master state including sync mode, master-slave

mode and current ref trigger offset

E\_NOT\_OK: Development error occurred

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None

*Available via:* TtcanIf.h

<span id="page-45-0"></span>**8.7 Expected interfaces**

<span id="page-45-1"></span>**8.7.1 Mandatory interfaces**

**[SWS\_TtCanIf\_00056]** d

**Additional TTCAN specific mandatory interfaces**

In this chapter defines all interfaces, required from other modules are listed.

Can\_TTGetControllerTime Ttcan.h Gets the current values for the

Can\_TTGetErrorLevel Ttcan.h Gets the error level. This includes

— AUTOSAR CONFIDENTIAL —

*API function Header File Description*

c*[\(SRS\\_Can\\_01131\)](#page-13-4)*

module. c*()*

46 of 60

CanIf\_TTMaster

**Return value:** Std\_ReturnType E\_OK: Function successful

State

ter.

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description:* Reports change of the master state between potential and current mas-

**Table 8.36: CanIf\_TTMasterStateChange**

**[SWS\_TtCanIf\_00055]** d If parameter ControllerId of [CanIf\\_TTMasterStateChange\(\)](#page-44-5) has an invalid value and if development error detection is enabled (i.e. CANIF\_DEV\_ERROR\_DETECT equals ON), then the function [CanIf\\_TTMasterStateChange\(\)](#page-44-5) shall report development error code CANIF\_E\_PARAM\_CONTROLLER to the Det\_ReportError service of the DET

reported.

ter state includes the sync mode (sync\_off, synchronizing, in\_gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master) and the current

Together with the local oscillator period, the actual value of NTU can be derived from the actual value of

according to the value given by

Together with the local oscillator period, "TUR adjust" can be derived

Together with the local oscillator period, "TUR adjust" can be derived

ning of the next basic cycle by the amount of "global time preset"

to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ig-

value for ref trigger offset.

work time unit).

"NTU adjust".

from "NTU adjust".

from "NTU adjust".

nore the return value.

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

TUR.

set".

Can\_TTGetMasterState Ttcan.h Gets the master state. The mas-

Can\_TTGetNTUActual Ttcan.h Gets the actual value of NTU (net-

Can\_TTGlobalTimePreset Ttcan.h Sets the value of "global time pre-

Can\_TTSetExtClockSyncCommand Ttcan.h Adjusts the NTU (network time unit)

Can\_TTSetTimeCommand Ttcan.h Adjusts the global time at the begin-

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules

**Table 8.37: TtcanIf Mandatory Interfaces**

This chapter defines all interfaces which are required to fulfill an optional functionality

— AUTOSAR CONFIDENTIAL —

c*()*

<span id="page-46-0"></span>**8.7.2 Optional Interfaces**

**[SWS\_TtCanIf\_00057]** d

of the module.

47 of 60

**Additional TTCAN specific optional interfaces**

*API function Header File Description*

Can\_TTSetEndOfGap Ttcan.h Signals the end of a gap.

Can\_TTSetNextIsGap Ttcan.h Sets the "Next\_is\_Gap" bit. Can\_TTSetNTUAdjust Ttcan.h Sets the value of "NTU adjust".

rupt by resetting the flag in the inter-

troller by returning the pointer of the CanID, the DLC and the Data of the message in the requested HRH.

for the given time source.

<span id="page-47-0"></span>the SDU data shall be copied, and the available

On return, the service will indicate the length of the

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

rupt vector register.

mark.

Can\_TTAckTimeMark Ttcan.h Acknowledges the time mark inter-

Can\_TTDisableTimeMarkIRQ Ttcan.h Disables the time mark interrupt. Can\_TTEnableTimeMarkIRQ Ttcan.h Enables the time mark interrupt. Can\_TTGetSyncQuality Ttcan.h Gets the synchronization quality. Can\_TTGetTimeMarkIRQStatus Ttcan.h Gets the IRQ status of the time

Can\_TTReceive Ttcan.h Reads received data from the con-

Can\_TTSetTimeMark Ttcan.h Sets a new value for the time mark

**Table 8.38: TtcanIf Optional Interfaces**

This chapter lists all interfaces where the target API service of any upper layer, which require one or more of these mentioned interfaces to be called has to be set up by static configuration of TtcanIf. The target function is usually a call-back function. The

names of these kinds of interfaces are not fixed because they are configurable.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**Parameters (in):** TxPduId ID of the SDU that is requested to be transmitted. **Parameters (inout):** PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where

— AUTOSAR CONFIDENTIAL —

buffer size in SduLengh.

copied SDU data in SduLength.

*Syntax:* Std\_ReturnType <User\_TriggerTransmit>( PduIdType TxPduId, PduInfoType\* PduInfoPtr

c*()*

<span id="page-47-1"></span>**8.7.3 Configurable Interfaces**

<span id="page-47-2"></span>**8.7.3.1 <User\_TriggerTransmit>**

*Sync/Async:* Synchronous

**Parameters (out):** None

48 of 60

*Service name:* <User\_TriggerTransmit>

)

**[SWS\_TtCanIf\_00058]** d

**Additional TTCAN specific configurable interfaces**

Can\_TTCancelTimeMark Ttcan.h Cancels the time mark.

**Return value:** Std\_ReturnType E\_OK: SDU has been copied and SduLength indi-

*Description:* Within this API, the upper layer module (called module) shall check

**Table 8.39: <User\_TriggerTransmit>**

When calling the [PduR](#page-8-14), this function has to be named

This API service of an upper layer BSW module <User\_> (e.g. [PduR](#page-8-14)) is called by [TtcanIf](#page-8-1) to request from this upper layer BSW module that the PDU with index Tx-PduId has to be copied to the location in a temporary L-SDU buffer of [TtcanIf](#page-8-1) to

<span id="page-48-0"></span>**[SWS\_TtCanIf\_00144]** d If during [JLEF](#page-8-11) [<User\\_TriggerTransmit>\(\)](#page-47-0) returns E\_NOT\_OK, [TtcanIf](#page-8-1) shall not call Can\_Write() afterwards (see [Figure](#page-49-2) [9.1\)](#page-49-2). [Figure](#page-49-2) [9.1](#page-49-2) shows only the case when [<User\\_TriggerTransmit>\(\)](#page-47-0) returns E\_OK.

Reason for [\[SWS\\_TtCanIf\\_00144\]](#page-48-0): It is possible that e.g. the PDU is not available in COM module. This may be due to a stopped PDU group in COM module. Caveats of [<User\\_TriggerTransmit>\(\)](#page-47-0): This API service is called during the execution of the

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

PduInfoPtr.

*Available via:* <none>

[<User\\_TriggerTransmit>\(\)](#page-47-0).

which this part of PduInfoPtr points.

c*()*

c*()*

[TTCAN JLEF](#page-8-11).

49 of 60

cates the number of copied bytes.

pointer or point to invalid data.

whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL

> «module» Can

Set TtcanIf\_SduPtr to a temporary L-SDU buffer in the TtcanIf()

Copy L-SDU into hardwa

 

Can\_Write()

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

Can\_Write(Std\_ReturnType, Can\_HwHandleType, const Can\_PduType\*)

<span id="page-49-0"></span>**9 Sequence diagrams**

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

50 of 60

The following sequence diagrams show the interactions of [TtcanIf](#page-8-1) additional to the

<span id="page-49-1"></span>**9.1 Transmission with JobList (TriggerTransmit with decoupled**

TtcanIf\_JobListExec\_<Controller>()

<span id="page-49-2"></span>**Figure 9.1: CAN Interface Time Triggered transmission with [Job List](#page-8-17)**

— AUTOSAR CONFIDENTIAL —

CanIf\_TTJobListExec\_<Controller>()

«module» CanIf

> - 
> -

> «module» Can

«module» CanIf

-

assignment

-

Can\_TTReceive(uint8, uint8, Can\_IdType\*, uint8\*, uint8\*)

Software filtering (optional) and L-PDU

Can\_TTReceive()

[CAN L-PDU ID was found]: DLC Check (optional)

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

<span id="page-50-0"></span>**9.2 Reception with Joblist**

CanIf User

51 of 60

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

Copy\_Data()

Copy\_Data()

**Figure 9.2: CAN Interface Time Triggered reception with [Job List](#page-8-17)**

— AUTOSAR CONFIDENTIAL —

<span id="page-51-0"></span>**9.3 Job List Execution Function**

**Figure 9.3: CAN Interface Time Triggered [Job List Execution Function](#page-8-11) ([JLEF](#page-8-11))**

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

52 of 60

defaultValue = FALSE

min = 0 max = 0xFFFF

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+parameter

<span id="page-52-3"></span>Document ID 433: AUTOSAR\_SWS\_TTCANInterface

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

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

<span id="page-52-0"></span>**10 Configuration specification**

[section](#page-58-0) [10.2](#page-58-0) specifies published information of [TtcanIf](#page-8-1).

**Additional TTCAN specific configuration parameters**

+subContainer

+parameter

<span id="page-52-1"></span>**10.1 Containers and configuration parameters**

SWS\_BSWGeneral].

CanIfPrivateCfg:

face SWS, ECUC\_CanIf\_00675].

**SWS Item** [ECUC\_CanIf\_00005] **Container Name** CanIfTTGeneral

<span id="page-52-2"></span>**10.1.1 CanIfTTGeneral**

53 of 60

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[5,](#page-10-7) chapter 10.1 "Introduction to configuration specification" in

[section](#page-52-1) [10.1](#page-52-1) specifies the structure (containers) and the parameters of [TtcanIf](#page-8-1).

EcucParamConfContainerDef CanIfTTJoblist: EcucBooleanParamDef

CanIfTTGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfSupportTTCAN: EcucBooleanParamDef defaultValue = FALSE

**Figure 10.1: CAN Interface Time Triggered Private Configuration**

The parameter CanIfSupportTTCAN is described in Specification of [\[2,](#page-10-4) CAN Inter-

— AUTOSAR CONFIDENTIAL —

**Description** CanIfTTGeneral is specified in the SWS TTCAN Interface and defines if and in which way TTCAN is supported.

**Description** Defines whether TTCAN is processed via a joblist. TRUE: Joblist is used. FALSE: No joblist is used.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-53-0"></span>dependency: CanIfSupportTTCAN

**Description** Defines the maximum delay for the execution of the joblist execution

by parameter CanIfTTJobList.

dependency: CanIfTTJobList

— AUTOSAR CONFIDENTIAL —

<span id="page-53-1"></span>and used.

**Name** CanIfTTJoblist [ECUC\_CanIf\_00126]

CanIfSupportTTCAN.

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTTGeneral](#page-52-3)

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

54 of 60

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanIfTTGeneral](#page-52-3)

**Type** EcucBooleanParamDef

false

**Name** CanIfTTMaxIsrDelay [ECUC\_CanIf\_00127]

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675),

This parameter is only configurable if TTCAN is enabled by parameter

function JLEF. This parameter is only configurable if a joblist is enabled

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

<span id="page-54-1"></span>shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

errors are provided in this container and can be extended by

synchronization to the local time of the TTCAN controller.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Included Containers**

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

55 of 60

[CanIfTTDemEvent](#page-54-1) [ParameterRefs](#page-54-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-54-0"></span>**10.1.2 CanIfTTDemEventParameterRefs**

**SWS Item** [ECUC\_CanIf\_00835]

**Container Name** CanIfTTDemEventParameterRefs

**Parent Container** [CanIfTTDemEventParameterRefs](#page-54-1)

true

true

**Description** Container for the references to DemEventParameter elements which

vendor-specific error references.

**Description** Reference to configured DEM event to report that the JLEF lost

**Name** CANIF\_TT\_E\_JLE\_SYNC [ECUC\_CanIf\_00836]

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

> CanIfTTTxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

symbolicNameValue = true

max = 63 min = 0

<span id="page-55-0"></span>**10.1.3 CanIfTTTxFrameTriggering**

**SWS Item** [ECUC\_CanIf\_00142] **Container Name** CanIfTTTxFrameTriggering

**Parent Container** [CanIfTTTxFrameTriggering](#page-55-1)

**Type** EcucIntegerParamDef

true

true

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

56 of 60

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

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

+parameter +parameter

<span id="page-55-1"></span>min = 0 max = 0xFFFF lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfTTRxHwObjectTriggerIdRef: EcucReferenceDef

+reference

CanTTHardwareObjectTrigger: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

CanTTHardwareObjectTriggerId: EcucIntegerParamDef

+parameter

symbolicNameValue = true

max = 63 min = 0

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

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

— AUTOSAR CONFIDENTIAL —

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

<span id="page-56-0"></span>**10.1.4 CanIfTTRxFrameTriggering**

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

57 of 60

**Parent Container** [CanIfTTTxFrameTriggering](#page-55-1)

**Class**

**SWS Item** [ECUC\_CanIf\_00003] **Container Name** CanIfTTRxFrameTriggering

**Parent Container** [CanIfTTRxFrameTriggering](#page-57-0)

**Type** EcucIntegerParamDef

true

true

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

58 of 60

**Parent Container** [CanIfTTRxFrameTriggering](#page-57-0)

**Description** CanIfTTRxFrameTriggering is specified in the SWS TTCAN Interface

and a joblist is used for reception.

**Description** Defines the point in time, when the joblist execution funciton (JLEF)

**Name** CanTTRxJoblistTimeMark [ECUC\_CanIf\_00136]

CanIfTTJobList.

<span id="page-57-0"></span>and defines Frame trigger for TTCAN reception.

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_CanIf\_00675),

shall be called for the referenced rx trigger. Value is given in cycle time. This parameter is only configurable if a joblist is enabled by parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Trigger of a hardware object in the TTCAN Driver Module, which is referred via plain CAN parameter CANIF\_HRH\_HANDLETYPE\_REF. This parameter is only configurable if a joblist is enabled by parameter

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CanIfTTJoblist

**Name** CanIfTTRxHwObjectTriggerIdRef [ECUC\_CanIf\_00133]

CanIfTTJobList.

**Type** Reference to CanTTHardwareObjectTrigger

true

**Description** This parameter refers to a particular TTCAN hardware receive object

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CanIfTTJoblist

For details refer to the [\[5,](#page-10-7) chapter 10.1 "Published Information" in SWS\_BSWGeneral]

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.2 Published information**

**Class**

59 of 60

<span id="page-59-0"></span>**A Not applicable requirements**

*()*

60 of 60

**[SWS\_TtCanIf\_99999]** d These requirements are not applicable to this specification. c

— AUTOSAR CONFIDENTIAL —

Document ID 433: AUTOSAR\_SWS\_TTCANInterface