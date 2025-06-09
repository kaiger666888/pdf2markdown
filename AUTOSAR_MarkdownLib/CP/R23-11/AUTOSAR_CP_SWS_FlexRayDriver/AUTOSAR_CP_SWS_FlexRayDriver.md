• Remove all HandleId configuration

• Changed Kind and Derived from of

• Reworked chapter ["Error Classification"](#page-23-0)

• Changed exposure of [Fr\\_ConfigType](#page-29-0)

• Changed Document Status from Final to

• Enhanced multi core usage support

• Enhanced multi core usage (DRAFT)

• Supports BusMirror concept

• Removed references to HIS

• Renamed "default error" to "development error"

• minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

parameters

[Fr\\_ConfigType](#page-29-0)

• No content changes

published

• Editorial changes

• Changed SWS\_Fr\_00602 to [\[SWS\\_Fr\\_NA\\_00602\]](#page-109-0)

**Document Title** Specification of FlexRay Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

5

1 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Document Identification No** 26

• Added TX conflict detectionsupport

• Changed development errors to default

• Removed obsolete configuration

• Improved description of ["Extended](#page-25-0)

• Removed NULL\_PTR Det check for

FrBufferReconfig into 3 config

[FrReconfigLPduSupport](#page-89-1) and [FrDisableLPduSupport](#page-87-0).

• Replaced Dem events by genuine

• Removed integrator requirement for

FR\_E\_INV\_FRAMELIST\_SIZE

• Removed chapter(s) on change

extended production errors.

• Clarifications and corrections of existing

• Reclassification of production errors to

• Small corrections and clarification on

• New service for reading the FlexRay configuration parameters at runtime

• Update of configuration parameters according to the FlexRay Protocol

parameters [FrPrepareLPduSupport](#page-89-0),

• Editorial changes

errors

parameters

[Fr\\_Init](#page-35-0)().

[Production Errors"](#page-25-0)

uppercase letters

Fr\_GeneralTypes.h

• Added new DET error

• Editorial changes

documentation

requirements

existing features

Specification 3.0

• Splitted config parameter

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Added support for FlexRay Protocol 3.0

• Added receive-FIFO support including

• New services to retrieve diagnostic- and status information (clock correction, sync frame tables, aggregated channel status,

• Added transmission cancelation support.

• Added dynamic frame length support for

• Added API service for coldstart control

• Document meta information extended

[Fr\\_POCStatusType](#page-32-0) according to FlexRay Protocol Specification 2.1

Fr\_ReceiveRxLSdu() and related API

• Added new API function Fr\_StopMTS()

• Added reference to BSW Scheduler

• Reworked API function DET and DEM

5

• Reworked DET error codes

• Removed relative timer support

• Legal disclaimer revised

• Legal disclaimer revised

• Added NM-Vector Support

dynamic FlexRay segment

• Small layout adaptations made

• Renamed members of

• Renamed API function Fr\_TransmitTxLSdu(), Fr\_CheckTxLSduStatus(),

• Added new API function [Fr\\_PrepareLPdu](#page-56-0)()

types.

SWS

5

3 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

reporting

compliant FlexRay controllers

Message-ID filtering

slot status)

4

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

4

• Updated traceability table

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

4

Administration • Second release

Administration • Initial release

4 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

[8 API specification](#page-27-0) 28

6 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[8.1 Imported types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Macro definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 Configuration parameter index macros](#page-27-3) . . . . . . . . . . . . . 28 [8.3 Type definitions](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 Fr\\_ConfigType](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.2 Fr\\_POCStateType](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.3 Fr\\_SlotModeType](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 Fr\\_ErrorModeType](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.5 Fr\\_WakeupStatusType](#page-31-1) . . . . . . . . . . . . . . . . . . . . . 32 [8.3.6 Fr\\_StartupStateType](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33

[7.1 General description](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Implementation Requirements](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Indexing Scheme](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 POC state machine control](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5 FIFO support and message ID filtering](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.6 Configuration description](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7 Error Classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.7.1 Development Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.2 Runtime Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.3 Transient Faults](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.4 Production Errors](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.5 Extended Production Errors](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [7.8 Security Events](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.2 Header file structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[8.3.7 Fr\\_POCStatusType](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.8 Fr\\_TxLPduStatusType](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.9 Fr\\_RxLPduStatusType](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.10 Fr\\_ChannelType](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.11 Fr\\_SlotAssignmentType](#page-34-2) . . . . . . . . . . . . . . . . . . . . . 35 [8.4 Function definitions](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.1 Fr\\_Init](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.2 Fr\\_ControllerInit](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.3 Fr\\_StartCommunication](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [8.4.4 Fr\\_AllowColdstart](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.4.5 Fr\\_AllSlots](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.4.6 Fr\\_HaltCommunication](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [8.4.7 Fr\\_AbortCommunication](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [8.4.8 Fr\\_SendWUP](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4.9 Fr\\_SetWakeupChannel](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [8.4.10 Fr\\_GetPOCStatus](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.4.11 Fr\\_TransmitTxLPdu](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.4.12 Fr\\_CancelTxLPdu](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.4.13 Fr\\_ReceiveRxLPdu](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.4.14 Fr\\_CheckTxLPduStatus](#page-54-0) . . . . . . . . . . . . . . . . . . . . . 55 [8.4.15 Fr\\_PrepareLPdu](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.16 Fr\\_ReconfigLPdu](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.4.17 Fr\\_DisableLPdu](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.18 Fr\\_GetGlobalTime](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.4.19 Fr\\_GetNmVector](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.4.20 Fr\\_GetNumOfStartupFrames](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.4.21 Fr\\_GetChannelStatus](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.22 Fr\\_GetClockCorrection](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [8.4.23 Fr\\_GetSyncFrameList](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.24 Fr\\_GetWakeupRxStatus](#page-71-0) . . . . . . . . . . . . . . . . . . . . . 72 [8.4.25 Fr\\_SetAbsoluteTimer](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [8.4.26 Fr\\_CancelAbsoluteTimer](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [8.4.27 Fr\\_EnableAbsoluteTimerIRQ](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.4.28 Fr\\_AckAbsoluteTimerIRQ](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [8.4.29 Fr\\_DisableAbsoluteTimerIRQ](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [8.4.30 Fr\\_GetAbsoluteTimerIRQStatus](#page-78-0) . . . . . . . . . . . . . . . . 79 [8.4.31 Fr\\_GetVersionInfo](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.32 Fr\\_ReadCCConfig](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.5 Callback notifications](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6 Scheduled functions](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.7 Expected interfaces](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.1 Mandatory interfaces](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.2 Optional interfaces](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.7.3 Configurable interfaces](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [8.8 Service Interfaces](#page-84-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

[9 Sequence diagrams](#page-85-0) 86

7 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[10 Configuration specification](#page-86-0) 87

[A Not applicable requirements](#page-109-1) 110

8 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[10.1 How to read this chapter](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2 Containers and configuration parameters](#page-86-2) . . . . . . . . . . . . . . . . . 87 [10.2.1 Fr](#page-86-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.2 FrGeneral](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.3 FrController](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.4 FrAbsoluteTimer](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.5 FrControllerDemEventParameterRefs](#page-103-1) . . . . . . . . . . . . . 104 [10.2.6 FrFifo](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.7 FrRange](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.8 FrMultipleConfiguration](#page-107-1) . . . . . . . . . . . . . . . . . . . . . 108 [10.3 Published Information](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109

<span id="page-8-0"></span>**1 Introduction and functional overview**

fications are pointed out as footnotes or remarks where applicable.

TOSAR Basic Software module FlexRay Driver (Fr).

in the context of the FrIf.

used to access a particular CC.

to Fr module specific configuration data structures.

CCs using one or several FlexRay Drivers.

This specification describes the functionality, API and the configuration for the AU-

The FlexRay Driver abstracts the hardware related implementation details of specific FlexRay Communication Controllers (CC). This specification basically relies on FlexRay CCs compliant to the FlexRay specification [\[1\]](#page-12-3). Additionally older FlexRay controllers compliant to FlexRay specification [\[2\]](#page-12-4) are supported by this specification. Different behaviours in this SWS resulting from the different supported FlexRay speci-

All supported features of a FlexRay controller are encapsulated within the Fr module and shall be accessed via this uniform interface only. The APIs provide abstract functional operations that are mapped to a sequence of hardware accesses depending on the actual implemented Fr module. Thus, the FlexRay Interface (FrIf), as the user of the Fr module, is independent of the underlying FlexRay CC hardware. The Fr module doesn't have a main-function or an ISR. All Fr module API functions are executed only

A single Fr module supports only a single type of FlexRay CC hardware implementation. The Fr supports multiple FlexRay CCs of this single hardware implementation. The FlexRay Driver's prefix is uniquely assigned per Fr module to allow usage of different FlexRay Drivers, the names of which are separated by namespace. The FrIf can access different FlexRay CC hardware implementations using different FlexRay Drivers. The FrIf configuration determines which driver from among different types is

The configuration of the Fr module shall be done at system configuration time, with the Fr module's specific configuration being generated by a Module Configuration Generator (MCG), which translates the parameters out of the ECU configuration parameters

[Figure](#page-9-0) [1.1](#page-9-0) depicts the basic structure of the FlexRay stack. One FrIf accesses several

9 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-9-0"></span>**Figure 1.1: FlexRay stack module overview**

10 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

API Application Programming Interface AUTOSAR Automotove Open Systems Architecture

DEM/Dem Autosar Module: Diagnostic Event Manager DET/Det Autosar Module: Default Error Tracer

FrTp Autosar Module: FlexRay Transport Protocol FrTrcv Autosar Module: FlexRay Transceiver Driver

MISRA Motor Industry Software Reliability Association

POC Protocol Operation Control (see [\[1\]](#page-12-3) for details)

SchM Autosar Module: Schedule Manager SRS System Requirements Specification

POCState Actual CC internal state of the POC. This state might differ from vPOC!State in

vPOC Data structure provided from the CC to the host at the CHI, which contains the

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

11 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

actual POC status of the CC (see [\[1\]](#page-12-3) for details).

certain cases, e.g., after FREEZE command invocation (see [\[1\]](#page-12-3) for details).

LPdu Datalink layer Protocol Datagram Unit MCAL Microcontroller Abstraction Layer

**Abbreviation / Acronym: Description:**

BSW Basic Software

ID/Id Identifier

ECU Electronic Control Unit

MCG Module Configuration Generator CC Communication Controller CHI Controller Host Interface FIFO First In First Out buffer

Fr Autosar Module: FlexRay Driver FrIf Autosar Module: FlexRay Interface

ISR Interrupt Service Routine

NIT FlexRay Network Idle Time

MCU Microcontroller Unit

n/a Not Applicable OS Operating System PLL Phase Locked Loop

SW SoftWare

SW-C SoftWare Component

XML Extensible Markup Language

Driver module that are not included in the [\[3,](#page-12-5) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the FlexRay

**Term: Description:**

absolute timer An absolute timer is set to and triggered by an absolute global time of a FlexRay

channel, cycle for transmission or reception.

buffer A buffer in the context of the Fr SWS describes a hardware transmit/receive

Macrotick The macrotick represents the smallest unit of the global synchronized time of a

Synchronized A FlexRay CC is considered synchronized, to the FlexRay cluster connected to, as long as the following condition holds true:

> (vPOC!State == NORMAL\_PASSIVE)) **Table 2.2: Terms used in the scope of this Document**

12 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

cluster A communication system of multiple nodes connected to each other.

FlexRay cluster.

cluster. The FlexRay global time consists of a cycle and a macrotick offset

resource, part of the FlexRay controller that is mapped to a FlexRay slot,

((!vPOC!Freeze) && (vPOC!State == NORMAL\_ACTIVE) ||

<span id="page-12-0"></span>**3 Related documentation**

<https://www.iso.org>

<span id="page-12-5"></span>[3] Glossary

<http://www.flexray.com/>

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-7"></span>[5] Specification of Standard Types

<span id="page-12-8"></span>[6] Specification of FlexRay Interface

<span id="page-12-2"></span>**3.2 Related specification**

quired specification for FlexRay Driver.

also valid for FlexRay Driver.

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-12-6"></span>[4] General Specification of Basic Software Modules

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-12-4"></span>[2] FlexRay Communications System Protocol Specification V2.1

<span id="page-12-3"></span>[1] ISO 17458-1:2013, Road vehicles - FlexRay communication system

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-12-6), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

the synchronized operation of several ECUs within a car.

**[SWS\_Fr\_00449]** dIn the dynamic segment of each FlexRay Communication Cycle, a transmit/receive buffer of a FlexRay Communication Controller shall be used only one particular LPdu. This limits the reconfiguration possibilities and thus restricts the number of transmittable (sent and received) LPdus per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive buffers connected to one cluster. This limitation results from the unpredictability of the time of transmission of an LPdu within the dynamic segment. Because of that a point in time for the reconfiguration of a certain buffer for multiple usages within the dynamic segment cannot be

The FlexRay Communication stack can be used wherever high data rates and fault tolerant communication (in conjunction with [\[1\]](#page-12-3)) are required. Furthermore it enables

14 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-13-1"></span>**4.1 Limitations**

predetermined.c*()*

<span id="page-14-0"></span>**5 Dependencies to other modules**

Modules that use Fr module:

Modules used by the Fr module:

Other Module dependencies:

<span id="page-14-1"></span>**5.1 File structure**

sented in this section.

<span id="page-14-2"></span>**5.1.1 Code file structure**

<span id="page-14-3"></span>**5.1.2 Header file structure**

quired by the Fr module's environment.c*()*

specification.c*[\(SRS\\_BSW\\_00346,](#page-15-1) [SRS\\_BSW\\_00380\)](#page-15-2)*

in a uniform and abstract way.

data consistency when required.c*()*

This chapter lists the modules interacting with the Fr module.

• The EcuM initializes the Fr module by calling Fr\_Init.

• The FrIf is the only user of the Fr module (except initialization by EcuM). It uses the Fr module(s) to access possibly different FlexRay Communication Controllers

• **[SWS\_Fr\_00453]** dThe Fr module shall use the BSW Scheduler mechanisms for

• **[SWS\_Fr\_00454]** dOn certain systems the CC might share resources with other components (e.g., the MCU), and might depend on their configurations. If those resources are within the scope of the other modules (e.g., PLL configuration, memory mapping), then the Fr module doesn't configure those components but

requires that their initialization precede the Fr module's initialization.c*()*

This section gives an overview about the files and their relations required for a proper implementation of the Fr module. Please note that the file structure is not completely specified but the implementation shall use at least the files and the file structure pre-

<span id="page-14-4"></span>**[SWS\_Fr\_00116]** dThe code file structure shall not be completely defined within this

**[SWS\_Fr\_00464]** dThe file Fr.h shall contain all types and function prototypes re-

**[SWS\_Fr\_00117]** dFr\_GeneralTypes.h shall contain all types and constants that

15 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

are shared among the AUTOSAR FlexRay modules Fr, FrIf and FrTrcv.c*()*

[\[SWS\\_Fr\\_00080\]](#page-22-1)

[\[SWS\\_Fr\\_00102\]](#page-18-3)

[\[SWS\\_Fr\\_00080\]](#page-22-1)

[\[SWS\\_Fr\\_00014\]](#page-41-1)

[\[SWS\\_Fr\\_00097\]](#page-18-4)

[\[SWS\\_Fr\\_00027\]](#page-23-1)

[\[SWS\\_Fr\\_00116\]](#page-14-4)

[\[SWS\\_Fr\\_00076\]](#page-18-5)

[\[SWS\\_Fr\\_00099\]](#page-27-5)

[\[SWS\\_Fr\\_00099\]](#page-27-5)

[\[SWS\\_Fr\\_00032\]](#page-35-3)

[\[SWS\\_Fr\\_00080\]](#page-22-1)

[\[SWS\\_Fr\\_00080\]](#page-22-1)

[\[SWS\\_Fr\\_00116\]](#page-14-4)

[\[SWS\\_Fr\\_00032\]](#page-35-3)

[\[SWS\\_Fr\\_00070\]](#page-80-2)

5

16 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[\[SWS\\_Fr\\_00027\]](#page-23-1) [\[SWS\\_Fr\\_00032\]](#page-35-3)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-6"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-5"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-15-7"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-15-18"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-15-4"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-15-10"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-15-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-15-3"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-15-13"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-15-14"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-15-16"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-8"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

identification

separate c-files

implementation

post-build configuration

function to read out the version information of a dedicated module

<span id="page-15-9"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-15-2"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-15-17"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-19"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-11"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

meta data

even mixed

**Requirement Description Satisfied by**

version and identification information

shall not define global data in their header files, but in the C file

provide an XML file that contains the

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

Modules shall provide at least a basic

instances of BSW drivers shall be in

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

provide a readable module vendor

module identifier in the header file and in the module XML description

stored in memory shall be placed into

constants shall be placed and organized in a standard type header

pre-compile configuration

set of module files

<span id="page-15-15"></span><span id="page-15-12"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Fr\\_00077\]](#page-29-3) **[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_Fr\\_00098\]](#page-27-4)

[\[SWS\\_Fr\\_00070\]](#page-80-2) [\[SWS\\_Fr\\_00340\]](#page-80-3)

[\[SWS\\_Fr\\_00512\]](#page-34-3) [\[SWS\\_Fr\\_00514\]](#page-34-4)

[\[SWS\\_Fr\\_00596\]](#page-21-4) [\[SWS\\_Fr\\_00597\]](#page-22-2)

[\[SWS\\_Fr\\_00033\]](#page-73-1) [\[SWS\\_Fr\\_00095\]](#page-74-1)

[\[SWS\\_Fr\\_00465\]](#page-18-7) [\[SWS\\_Fr\\_00466\]](#page-18-8)

[\[SWS\\_Fr\\_00505\]](#page-30-2) [\[SWS\\_Fr\\_00506\]](#page-30-3) [\[SWS\\_Fr\\_00507\]](#page-31-2) [\[SWS\\_Fr\\_00508\]](#page-31-3) [\[SWS\\_Fr\\_00509\]](#page-32-3) [\[SWS\\_Fr\\_00511\]](#page-33-1)

[\[SWS\\_Fr\\_00005\]](#page-19-2) [\[SWS\\_Fr\\_00092\]](#page-47-1) [\[SWS\\_Fr\\_00093\]](#page-50-1)

[\[SWS\\_Fr\\_00593\]](#page-21-1) [\[SWS\\_Fr\\_00594\]](#page-21-2) [\[SWS\\_Fr\\_00595\]](#page-21-3)

[\[SWS\\_Fr\\_00005\]](#page-19-2) [\[SWS\\_Fr\\_00092\]](#page-47-1) [\[SWS\\_Fr\\_00093\]](#page-50-1) [\[SWS\\_Fr\\_00094\]](#page-54-1) [\[SWS\\_Fr\\_00440\]](#page-48-0) [\[SWS\\_Fr\\_00441\]](#page-51-0)

[\[SWS\\_Fr\\_00148\]](#page-36-3) [\[SWS\\_Fr\\_00524\]](#page-57-1) [\[SWS\\_Fr\\_00539\]](#page-59-1)

[\[SWS\\_Fr\\_00075\]](#page-19-1)

[\[SWS\\_Fr\\_00032\]](#page-35-3)

[\[SWS\\_Fr\\_00137\]](#page-36-1)

[\[SWS\\_Fr\\_00094\]](#page-54-1)

[\[SWS\\_Fr\\_00593\]](#page-21-1)

[\[SWS\\_Fr\\_00017\]](#page-36-2)

[\[SWS\\_Fr\\_00148\]](#page-36-3)

[\[SWS\\_Fr\\_00042\]](#page-61-1)

[\[SWS\\_Fr\\_00610\]](#page-49-1)

[\[SWS\\_Fr\\_00034\]](#page-75-1)

[\[SWS\\_Fr\\_00035\]](#page-77-1)

[\[SWS\\_Fr\\_00036\]](#page-76-1)

[\[SWS\\_Fr\\_00106\]](#page-18-6)

[\[SWS\\_Fr\\_00480\]](#page-22-3)

[\[SWS\\_Fr\\_00467\]](#page-19-3)

4

**Requirement Description Satisfied by**

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

<span id="page-16-20"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-16-2"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-16-10"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-16-11"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-16-9"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-16-6"></span>**[SRS\_Fr\_05005]** The CC Hardware FIFO Mechanism

shall be supported

Features shall be provided

Parameters shall be available

Transmit/Receive Buffers shall be

shall be independent of the CC

Driver shall be defined at system

Implementation shall be provided

communicate with at least four Flex Ray CCs of the same type

5

17 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

CC's transmit/receive buffers

buffers' configuration

<span id="page-16-4"></span>**[SRS\_Fr\_05003]** Slot/Cycle Multiplexing shall be supported

<span id="page-16-7"></span>**[SRS\_Fr\_05006]** Abstraction of FlexRay-Specific

<span id="page-16-12"></span>**[SRS\_Fr\_05011]** Initialization of the Low-Level

<span id="page-16-14"></span>**[SRS\_Fr\_05012]** Initialization of the FlexRay CC

<span id="page-16-15"></span>**[SRS\_Fr\_05019]** FlexRay Global Time shall be provided

<span id="page-16-16"></span>**[SRS\_Fr\_05044]** CC's Absolute Timer shall be provided

<span id="page-16-17"></span>**[SRS\_Fr\_05046]** Absolute Alarms of a CC shall be enabled

<span id="page-16-19"></span>**[SRS\_Fr\_05047]** Absolute Alarms of a CC shall be disabled

<span id="page-16-18"></span>**[SRS\_Fr\_05048]** Absolute Alarms of a CC shall be acknowledged

<span id="page-16-1"></span>**[SRS\_Fr\_05055]** Timer Interrupts during Shutdown

<span id="page-16-8"></span>**[SRS\_Fr\_05058]** The configuration of the FlexRay

<span id="page-16-13"></span>**[SRS\_Fr\_05059]** The Driver shall be configure the

<span id="page-16-0"></span>**[SRS\_Fr\_05064]** Abstraction of FlexRay CC-specific

<span id="page-16-3"></span>**[SRS\_Fr\_05065]** The FlexRay Driver shall be able to

shall be avoided

configuration time.

available

<span id="page-16-5"></span>**[SRS\_Fr\_05024]** The software interface of the Driver

4

[\[SWS\\_Fr\\_00044\]](#page-61-2)

[\[SWS\\_Fr\\_00107\]](#page-56-2)

[\[SWS\\_Fr\\_00010\]](#page-38-1)

[\[SWS\\_Fr\\_00011\]](#page-42-1)

[\[SWS\\_Fr\\_00014\]](#page-41-1)

[\[SWS\\_Fr\\_00017\]](#page-36-2)

[\[SWS\\_Fr\\_00012\]](#page-46-1)

[\[SWS\\_Fr\\_00108\]](#page-78-1)

[\[SWS\\_Fr\\_00152\]](#page-37-0)

[\[SWS\\_Fr\\_00009\]](#page-43-1) [\[SWS\\_Fr\\_00091\]](#page-44-1)

[\[SWS\\_Fr\\_00034\]](#page-75-1) [\[SWS\\_Fr\\_00035\]](#page-77-1) [\[SWS\\_Fr\\_00036\]](#page-76-1)

**Requirement Description Satisfied by**

error if the FlexRay Time Services function is called after the communication of the CC is Out of

Active Mode shall be reconfigurable

software interface to start-up a

specific FlexRay CC

be aborted when wanted

specific channel of a CC

services to handle interrupts of a Flex Ray Communication Controller.

**Table 6.1: RequirementsTracing**

18 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

shall be halted when wanted

<span id="page-17-8"></span>**[SRS\_Fr\_05072]** The FlexRay Driver shall raise an

Sync

<span id="page-17-2"></span>**[SRS\_Fr\_05109]** The FlexRay Driver shall provide a

<span id="page-17-4"></span>**[SRS\_Fr\_05114]** A FlexRay CC Communication shall

<span id="page-17-3"></span>**[SRS\_Fr\_05115]** The FlexRay CC Communication

<span id="page-17-0"></span>**[SRS\_Fr\_05116]** Initialization of FlexRay CC shall be available

<span id="page-17-5"></span>**[SRS\_Fr\_05117]** A Wake-Up Pattern shall be sent on a

<span id="page-17-6"></span>**[SRS\_Fr\_05120]** FlexRay CC POC Status shall be provided

<span id="page-17-9"></span>**[SRS\_Fr\_05125]** The FlexRay Driver shall provide

<span id="page-17-1"></span>**[SRS\_Fr\_05169]** Timer Interrupts during Start-up shall be avoided

<span id="page-17-7"></span>**[SRS\_Fr\_05106]** The Buffer of a specific CC in Normal

<span id="page-18-0"></span>**7 Functional specification**

CC specific hardware accesses.c*[\(SRS\\_Fr\\_05064\)](#page-16-0)*

<span id="page-18-2"></span>**7.2 Implementation Requirements**

<span id="page-18-7"></span>**[SWS\_Fr\_00465]** dA single Fr module offers a uniform way to use features of FlexRay CCs independent of the CC implementation, thus hiding the actual hardware imple-

<span id="page-18-8"></span>**[SWS\_Fr\_00466]** dThe Fr module maps abstract functional requests to sequences of

This chapter lists requirements that shall be fulfilled by Fr module implementations.

<span id="page-18-5"></span>**[SWS\_Fr\_00076]** dThe Fr module's implementer shall replace all prefixes Fr within the Fr specification by a vendor specific prefix Fr\_<Vendor Id>\_<Vendor specific name> during implementation to allow the usage of different FlexRay Drivers within one build system. The Fr module's implementer shall apply this rule to all prefixes within filenames, Fr module specific datatypes, Fr module specific constants, Fr module

<span id="page-18-4"></span>**[SWS\_Fr\_00097]** dThe Fr module shall implement the API functions specified by the Fr SWS as real C-code functions and shall not implement the API functions as macros.c

**[SWS\_Fr\_00479]** dThe rationale of [\[SWS\\_Fr\\_00097\]](#page-18-4) is to allow object code module

<span id="page-18-3"></span>**[SWS\_Fr\_00102]** dNone of the Fr module's header files shall define global variables.c

<span id="page-18-6"></span>**[SWS\_Fr\_00106]** dThe Fr module or the underlying hardware or both shall stop

• The Fr module's environment shall call all LPdu-based services ([Fr\\_Trans](#page-47-2)[mitTxLPdu](#page-47-2)(), [Fr\\_ReceiveRxLPdu](#page-50-2)(), [Fr\\_CheckTxLPduStatus](#page-54-2)(), [Fr\\_Pre](#page-56-0)[pareLPdu](#page-56-0)()) synchronous to the FlexRay global time (at predefined determined

• The Fr module's environment may call all non LPdu-based services at any time

19 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

mentation (registers, buffers, etc.) from upper layers.c*[\(SRS\\_Fr\\_05064\)](#page-16-0)*

A detailed description for all API services can be found in [chapter](#page-27-0) [8.](#page-27-0)

specific global variables and API functions.c*[\(SRS\\_BSW\\_00347\)](#page-15-3)*

FlexRay timers in case of loss of synchronization.c*[\(SRS\\_Fr\\_05055\)](#page-16-1)*

points in time) in case of proper system operation.

independent from the FlexRay global time.

<span id="page-18-1"></span>**7.1 General description**

*[\(SRS\\_BSW\\_00342\)](#page-15-4)*

*[\(SRS\\_BSW\\_00308\)](#page-15-5)*

The implementation may assume that

integration.c*()*

<span id="page-19-0"></span>**7.3 Indexing Scheme**

The following Fr resources are available:

channel indices (Fr\_ChnlIdx).c*()*

[Figure](#page-19-4) [7.1.](#page-19-4)

*[BSW\\_00413\)](#page-16-2)*

Fr\_ChnlIdx>.c*()*

corresponding CC.c*()*

Fr\_LPduIdx>.c*()*

ceive}.c*()*

Users of the Fr identify Fr resources by using an indexing scheme as depicted in

<span id="page-19-4"></span>**Figure 7.1: FlexRay Driver indexing scheme**

<span id="page-19-1"></span>**[SWS\_Fr\_00075]** dCCs are identified via controller indices (Fr\_CtrlIdx).c*[\(SRS\\_-](#page-16-2)*

<span id="page-19-3"></span>**[SWS\_Fr\_00467]** dEach driver's CCs are identified by controller indices 0 to (n-1)

**[SWS\_Fr\_00344]** dFor each FlexRay CC the connected channels are identified by

**[SWS\_Fr\_00468]** dA dedicated type that holds the enumerations FR\_CHANNEL\_A,

**[SWS\_Fr\_00469]** dChannel indices are only valid within a tuple <Fr\_CtrlIdx,

<span id="page-19-2"></span>**[SWS\_Fr\_00005]** dEach FlexRay frame processed by Fr API functions is identified by

**[SWS\_Fr\_00470]** dEach LPdu carries the LSdu. Each controller's LPdus are identified by LPdu indices from 0 to (n-1) where n is the number of LPdus processed by the

**[SWS\_Fr\_00471]** dLPdu indices are only valid within a tuple <Fr\_CtrlIdx,

**[SWS\_Fr\_00472]** dAn Fr\_LPduIdx uniquely identifies the following parameters of a FlexRay frame as a key: {Slot ID, Channel, cycle repetition, base cycle, transmit/re-

20 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

where n is the number of CCs controlled by the particular Fr.c*[\(SRS\\_Fr\\_05065\)](#page-16-3)*

FR\_CHANNEL\_B or FR\_CHANNEL\_AB represents the channel index.c*()*

an LPdu index (Fr\_LPduIdx).c*[\(SRS\\_Fr\\_05003,](#page-16-4) [SRS\\_Fr\\_05024\)](#page-16-5)*

**[SWS\_Fr\_00345]** dEach FlexRay CC contains absolute timers. Absolute FlexRay

**[SWS\_Fr\_00473]** dEach CC's absolute timers are identified by absolute timer indices from 0 to (n-1), where n is the number of absolute timers controlled by the particular

**[SWS\_Fr\_00474]** dAbsolute timer indices are only valid within a tuple <Fr\_CtrlIdx,

The FlexRay Driver numbering scheme [\(Figure](#page-19-4) [7.1\)](#page-19-4) assigns indices to these items on a per-driver basis. Note that only the FlexRay CCs handled by one specific Fr module (i.e., the FlexRay CCs of type A in the example given) are being assigned indices within the context of this Fr module. All other CCs (e.g., the FlexRay CC of type B) are not handled by this Fr module and thus no indices have been assigned to these FlexRay

**[SWS\_Fr\_00477]** dSince a FlexRay CC is condition-based, it internally maintains a state machine, the Protocol Operation Control (POC) state machine. The state transitions are driven both by hardware related events as well as by commands passed by

**[SWS\_Fr\_00478]** dThe CHI commands driving the POC state machine are incorporated into several Fr module API functions. API functions affecting the POC state of a

**[SWS\_Fr\_00438]** dAll API functions other than those listed above shall not change the POC state of the FlexRay CC. Figure 3 shows the POC states of the FlexRay CC and

• certain transitions (marked with \*)) are performed by the invocation of a single

• certain transitions might be implicitly performed by the FlexRay CC without exter-

21 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

the transitions applicable to the Fr module API functions. Note that

API function call (Fr\_ControllerInit()).

nal command invocation (dotted arrow)

timers are identified via absolute timer indices (Fr\_AbsTimerIdx).c*()*

CC.c*()*

Fr\_AbsTimerIdx>.c*()*

FlexRay CC are:

c*()*

• Fr\_SendWUP()

CCs within the context of this Fr module.

<span id="page-20-0"></span>**7.4 POC state machine control**

the host at the CHI (see [\[1\]](#page-12-3) for details).c*()*

• Fr\_StartCommunication()

• Fr\_HaltCommunication()

• Fr\_AbortCommunication()

• Fr\_ControllerInit()

• certain transitions specified cannot be performed by the current Fr module API

**Figure 7.2: FlexRay Driver POC State Machine Control**

To efficiently support reception in certain use-cases, FlexRay controllers might support receive-FIFOs. The receive-FIFOs accept FlexRay frames based on a set of configured filter criterias which match FlexRay specific properties such as frameID, cycle, channel,

<span id="page-21-1"></span>**[SWS\_Fr\_00593]** dThe hardware receive-FIFO shall be used if the FIFO filter-criterias as configured can be applied to the hardware FIFO.c*[\(SRS\\_Fr\\_05005,](#page-16-6) [SRS\\_Fr\\_05006\)](#page-16-7)*

<span id="page-21-2"></span>**[SWS\_Fr\_00594]** dAll LPdus (as configured within FrIf) matching a receive-FIFO's

<span id="page-21-3"></span>**[SWS\_Fr\_00595]** dNo specific buffers shall be assigned to LPdus that are assigned to

<span id="page-21-4"></span>**[SWS\_Fr\_00596]** dIf Fr\_ReceiveRxLPdu() is called for an LPdu assigned to the receive FIFO, the service Fr\_ReceiveRxPdu() consumes the first valid frame out of the

22 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

filter-criteria shall be assigned to the respective receive-FIFO.c*[\(SRS\\_Fr\\_05005\)](#page-16-6)*

<span id="page-21-0"></span>**7.5 FIFO support and message ID filtering**

a receive-FIFO.c*[\(SRS\\_Fr\\_05005\)](#page-16-6)*

as well as protocol add-ons like the message ID, in hardware.

(not drawn in Figure 3 - compare to [\[5\]](#page-12-7)).

c*()*

respective FIFO and returns it as received frame. There is no receive-FIFO specific

Hint: This restricted implementation of the receive-FIFO covers a very typical use-case

• All received (L)Pdus assigned to the FIFO shall be processed by a single upper

• The upper layer does not care about the specific assignment of (L)Pdus to

<span id="page-22-2"></span>**[SWS\_Fr\_00597]** dLPdus received via the FIFO shall be returned in the same order

<span id="page-22-1"></span>**[SWS\_Fr\_00080]** dThe Fr module shall provide an XML file that contains the data, which is required for the SW identification and configuration parameters. This file shall describe vendor specific configuration parameters if applicable.c*[\(SRS\\_BSW\\_00003,](#page-15-6)*

<span id="page-22-3"></span>**[SWS\_Fr\_00480]** dA driver MCG reads the ECU configuration parameters of the Fr and the FrIf modules. While cluster related configuration parameters are contained in the FrIf module's configuration, CC related configuration parameters are contained in the Fr module's configuration. The Fr module's specific configuration tool shall read both ECU module configurations to derive the configuration parameters for all FlexRay

**[SWS\_Fr\_00481]** dAll frame transmission/reception related configuration parameters are located only in the FrIf module description (within configuration containers 'FrIfLPdu' and 'FrIfFrameTriggering'). The Fr must be able to handle all transmission/reception requests of all related LPdus. The LPdus within the FrIf configuration contain both an LPduIdx which is passed to the Fr API as well as a link to a frame triggering that holds the link of the LPdu to the FlexRay network (assignment to Slot,

The CC configuration parameters related to frame transmission and reception shall be

**[SWS\_Fr\_00482]** dFor optimization purposes the Fr MCG shall read the FrIf job list for detecting the points in time certain actions on the Fr will be synchronously invoked by

**[SWS\_Fr\_00483]** dBased on those invocation times the Fr MCG might decide certain resource alignment optimizations for transmission and reception (share buffers among

23 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

derived from the communication matrix the CC is mapped to within the FrIf.c*()*

API, thus keeping the upper layers unaffected.c*[\(SRS\\_Fr\\_05005\)](#page-16-6)*

as they were received on the FlexRay network.c*[\(SRS\\_Fr\\_05005\)](#page-16-6)*

*[SRS\\_BSW\\_00334,](#page-15-7) [SRS\\_BSW\\_00374,](#page-15-8) [SRS\\_BSW\\_00379\)](#page-15-9)*

CCs mapped to the Fr module.c*[\(SRS\\_Fr\\_05058\)](#page-16-8)*

the FrIf (see [\[6\]](#page-12-8) for the FrIf configuration parameters).c*()*

(FrTp):

layer module.

channel, cycle).

different LPdus).c*()*

FlexRay FrameTriggerings.

<span id="page-22-0"></span>**7.6 Configuration description**

.c*()*

**[SWS\_Fr\_00003]** dIf the FrIf job list contains dedicated buffer reconfiguration entries that allow for optimization, then the Fr module's MCG may decide to share one buffer

**[SWS\_Fr\_00624]** dIf an LPdu is dynamically reconfigurable ('FrIfReconfigurable' set to true) the MCG shall decide to assign a single exclusive hardware message buffer

**[SWS\_Fr\_00484]** dThe Fr MCG shall have knowledge about the capabilities of the CC

**[SWS\_Fr\_00485]** dIf an Fr MCG is unable to map all required communication opera-

**[SWS\_Fr\_00486]** dThe number of supported FlexRay CCs is defined at configuration

**[SWS\_Fr\_00487]** dThe MCG shall ensure the consistency of the generated configura-

<span id="page-23-1"></span>**[SWS\_Fr\_00027]** dThe Fr module shall support the pre-compile-time and post-build-

An assignment of those configuration classes to configuration parameters can be found

Hint: The description of the software configuration itself is not part of this specification

A detailed description of all Fr related configuration parameters is specified in [chapter](#page-86-0) [10](#page-86-0) of this document. Additionally the configuration parameters of the FrIf (see

Section "Error Handling" of the document [\[4\]](#page-12-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-23-2"></span><sup>1</sup>This can result from either from running out of resources (e.g. buffers) or the mapping of the configuration to the particular device is not supported (e.g. configuration features supported in [\[1\]](#page-12-3), but the

24 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

and the corresponding driver, therefore this tool is called driver dependent.c*()*

tions to the available resources, then it has to report that conflict[1](#page-23-2)

time configuration classes.c*[\(SRS\\_BSW\\_00345,](#page-15-10) [SRS\\_BSW\\_00404\)](#page-15-11)*

chapter 10 of [\[6\]](#page-12-8)) shall be evaluated for Fr module configuration.

for several LPdus within the static segment.c*()*

to those LPdus.c*()*

time.c*()*

tion.c*()*

in [chapter](#page-86-0) [10.](#page-86-0)

BSW modules.

device is compliant to [\[2\]](#page-12-4)).

but very implementation specific.

<span id="page-23-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-24-0"></span>**7.7.1 Development Errors**

parameter timer index exceeds number of

invalid value passed as parameter Fr\_Config

<span id="page-24-1"></span>**7.7.2 Runtime Errors**

<span id="page-24-2"></span>**7.7.3 Transient Faults**

There are no transient faults.

<span id="page-24-3"></span>**7.7.4 Production Errors**

There are no production errors.

available timers

ParamIdx

c*()*

c*()*

**[SWS\_Fr\_91003] Definiton of development errors in module Fr** d

*Type of error Related error code Error value*

invalid pointer in parameter list FR\_E\_PARAM\_POINTER 0x02 parameter offset exceeds bounds FR\_E\_INV\_OFFSET 0x03 invalid controller index FR\_E\_INV\_CTRL\_IDX 0x04 invalid channel index FR\_E\_INV\_CHNL\_IDX 0x05 parameter cycle exceeds 63 FR\_E\_INV\_CYCLE 0x06 Fr module was not initialized FR\_E\_INIT\_FAILED 0x08 Payload length parameter has an invalid value FR\_E\_INV\_LENGTH 0x0A invalid LPdu index FR\_E\_INV\_LPDU\_IDX 0x0B invalid FlexRay header CRC FR\_E\_INV\_HEADERCRC 0x0C

invalid framelist size value FR\_E\_INV\_FRAMELIST\_SIZE 0x0E

*Type of error Related error code Error value* Fr CC is not in the expected POC state FR\_E\_INV\_POCSTATE 0x09

25 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**[SWS\_Fr\_91004] Definiton of runtime errors in module Fr** d

FR\_E\_INV\_TIMER\_IDX 0x01

FR\_E\_INV\_CONFIG\_IDX 0x0D

registers of the FlexRay controller might detect a missbehavior of the device compared to the device

For details see requirements: [\[SWS\\_Fr\\_00147\]](#page-37-1), [\[SWS\\_Fr\\_00176\]](#page-38-2), [\[SWS\\_Fr\\_00181\]](#page-39-1), [\[SWS\\_Fr\\_00520\]](#page-40-1), [\[SWS\\_Fr\\_00186\]](#page-42-2), [\[SWS\\_Fr\\_00190\]](#page-43-2), [\[SWS\\_Fr\\_00195\]](#page-44-2), [\[SWS\\_Fr\\_00201\]](#page-45-0), [\[SWS\\_Fr\\_00216\]](#page-46-2), [\[SWS\\_Fr\\_00223\]](#page-48-1), [\[SWS\\_Fr\\_00613\]](#page-50-3), [\[SWS\\_Fr\\_00232\]](#page-52-0), [\[SWS\\_Fr\\_00243\]](#page-55-0), [\[SWS\\_Fr\\_00248\]](#page-56-3), [\[SWS\\_Fr\\_00529\]](#page-58-0), [\[SWS\\_Fr\\_00543\]](#page-60-0), [\[SWS\\_Fr\\_00255\]](#page-61-3), [\[SWS\\_Fr\\_00261\]](#page-63-0), [\[SWS\\_Fr\\_00552\]](#page-64-1), [\[SWS\\_Fr\\_00560\]](#page-66-0), [\[SWS\\_Fr\\_00568\]](#page-68-0), [\[SWS\\_Fr\\_00580\]](#page-70-0), [\[SWS\\_Fr\\_00589\]](#page-72-0), [\[SWS\\_Fr\\_00272\]](#page-73-2), [\[SWS\\_Fr\\_00286\]](#page-75-2), [\[SWS\\_Fr\\_00297\]](#page-76-2), [\[SWS\\_Fr\\_00308\]](#page-77-2), [\[SWS\\_Fr\\_00319\]](#page-78-2), [\[SWS\\_Fr\\_00331\]](#page-79-0), [\[SWS\\_Fr\\_00652\]](#page-81-0)

controller initialization (function Fr\_ControllerInit()) the proper operation

of the hardware registers is successfully verified.

For details see requirements:

[\[SWS\\_Fr\\_00598\]](#page-37-2)

<span id="page-25-0"></span>**7.7.5 Extended Production Errors**

*Error Name:* FR\_E\_CTRL\_TESTRESULT [\_<Fr\_CtrlIdx>]

*Long Description:* This extended production error indicates hardware errors of the FlexRay

*Secondary Parameters:* In case of successful device operation verification (function Fr\_ControllerInit())

*Long Description:* This production error indicates Flexray protocol communication errors on the network for a particular LPdu.

5

26 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

In case of an error always report FAIL. *Time Required:* If a FlexRay Controller hardware error occurs it shall be immediately reported as

report PASS.

error.

*Error Name:* FR\_E\_LPDU\_SLOTSTATUS [\_<LPduIdx>] *Short Description:* FlexRay Protocol communication error

*Monitor Frequency:* continuous

c*()*

**[SWS\_Fr\_00600]** d

communication controller. Please note that this extended production error does

Pass During FlexRay communication

Fail Every API function accessing hardware

specification.

not address Flexray protocol errors detected on the network.

*Short Description:* FlexRay Controller hardware error

**[SWS\_Fr\_00498]** d

*Detection Criteria:*

least one of the following FlexRay

For details see requirements: [\[SWS\\_Fr\\_00605\]](#page-52-1), [\[SWS\\_Fr\\_00606\]](#page-55-1)

For details see requirements: [\[SWS\\_Fr\\_00627\]](#page-53-0), [\[SWS\\_Fr\\_00629\]](#page-55-2)

none one of the following FlexRay

protocol errors active: • vSS!SyntaxError • vSS!ContentError • vSS!Bviolation

protocol errors active: • vSS!SyntaxError • vSS!ContentError • vSS!Bviolation

4

*Secondary Parameters:* Detection of production error events is active only during ongoing FlexRay

*Time Required:* The time for detecting an evident FlexRay protocol error in a particular slot

protocol configuration parameters.

27 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

communication.

*Monitor Frequency:* continuous

The module does not report security events.

<span id="page-26-0"></span>**7.8 Security Events**

*Detection Criteria:*

c*()*

Fail Each time FlexRay slot status with at

Pass Each time FlexRay slot status with

strongly depends on the period of the actual FlexRay slot and thus on the FlexRay

<span id="page-27-0"></span>**8 API specification**

<span id="page-27-1"></span>**8.1 Imported types**

*[00307\)](#page-15-12)*

[8.4.32\)](#page-80-1).

<span id="page-27-4"></span>**[SWS\_Fr\_00098]** dAll API functions or global variables, whether they are specified or not shall follow the naming scheme Fr\_<name>, where the first letter of each word in <name> is written uppercase and the remainder of the word lowercase.c*[\(SRS\\_BSW\\_-](#page-15-12)*

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-27-3"></span>**8.2.1 Configuration parameter index macros**

c*[\(SRS\\_BSW\\_00348,](#page-15-13) [SRS\\_BSW\\_00353\)](#page-15-14)*

<span id="page-27-2"></span>**8.2 Macro definitions**

<span id="page-27-5"></span>**[SWS\_Fr\_00099] Definition of imported datatypes of module Fr** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

The following table lists macros which list symbolic names that can be passed into API function [Fr\\_ReadCCConfig](#page-80-4)() as parameter Fr\_ConfigParamIdx (see [subsection](#page-80-1)

Each macro (index) uniquely identifies a configuration parameter which value can be

**Macro name: Value: Mapps to configuration parameter:**

read out of the controller's configuration using [Fr\\_ReadCCConfig](#page-80-4)().

FR\_CIDX\_GDCYCLE 0 FrIfGdCycle FR\_CIDX\_PMICROPERCYCLE 1 FrPMicroPerCycle FR\_CIDX\_PDLISTENTIMEOUT 2 FrPdListenTimeout FR\_CIDX\_GMACROPERCYCLE 3 FrIfGMacroPerCycle FR\_CIDX\_GDMACROTICK 4 FrIfGdMacrotick FR\_CIDX\_GNUMBEROFMINISLOTS 5 FrIfGNumberOfMinislots FR\_CIDX\_GNUMBEROFSTATICSLOTS 6 FrIfGNumberOfStaticSlots

FR\_CIDX\_GDNIT 7 FrIfGdNit FR\_CIDX\_GDSTATICSLOT 8 FrIfGdStaticSlot

FR\_CIDX\_GDWAKEUPRXWINDOW 9 FrIfGdWakeupRxWindow

5

28 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Length

4 **Macro name: Value: Mapps to configuration parameter:**

FR\_CIDX\_GMAXWITHOUTCLOCKCORRECTFATAL 20 FrIfGMaxWithoutClockCorrectFatal FR\_CIDX\_GMAXWITHOUTCLOCKCORRECTPASSIVE 21 FrIfGMaxWithoutClockCorrectPassive FR\_CIDX\_GNETWORKMANAGEMENTVECTORLENGTH 22 FrIfGNetworkManagementVector-

FR\_CIDX\_GPAYLOADLENGTHSTATIC 23 FrIfGPayloadLengthStatic FR\_CIDX\_GSYNCFRAMEIDCOUNTMAX 24 FrIfGSyncFrameIDCountMax FR\_CIDX\_GDACTIONPOINTOFFSET 25 FrIfGdActionPointOffset

FR\_CIDX\_GDCASRXLOWMAX 27 FrIfGdCasRxLowMax FR\_CIDX\_GDDYNAMICSLOTIDLEPHASE 28 FrIfGdDynamicSlotIdlePhase FR\_CIDX\_GDMINISLOTACTIONPOINTOFFSET 29 FrIfGdMiniSlotActionPointOffset

FR\_CIDX\_GDSAMPLECLOCKPERIOD 31 FrIfGdSampleClockPeriod FR\_CIDX\_GDSYMBOLWINDOW 32 FrIfGdSymbolWindow

FR\_CIDX\_GDTSSTRANSMITTER 34 FrIfGdTssTransmitter FR\_CIDX\_GDWAKEUPRXIDLE 35 FrIfGdWakeupRxIdle FR\_CIDX\_GDWAKEUPRXLOW 36 FrIfGdWakeupRxLow FR\_CIDX\_GDWAKEUPTXACTIVE 37 FrIfGdWakeupTxActive FR\_CIDX\_GDWAKEUPTXIDLE 38 FrIfGdWakeupTxIdle FR\_CIDX\_PALLOWPASSIVETOACTIVE 39 FrPAllowPassiveToActive

FR\_CIDX\_GDSYMBOLWINDOWACTIONPOINTOFFSET 33 FrIfGdSymbolWindowActionPointOffset

5

29 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

FR\_CIDX\_GDBIT 26 FrIfGdBit

FR\_CIDX\_GDMINISLOT 30 FrIfGdMinislot

FR\_CIDX\_PCHANNELS 40 FrPChannels

FR\_CIDX\_PCLUSTERDRIFTDAMPING 41 FrPClusterDriftDamping FR\_CIDX\_PDECODINGCORRECTION 42 FrPDecodingCorrection FR\_CIDX\_PDELAYCOMPENSATIONA 43 FrPDelayCompensationA FR\_CIDX\_PDELAYCOMPENSATIONB 44 FrPDelayCompensationB FR\_CIDX\_PMACROINITIALOFFSETA 45 FrPMacroInitialOffsetA FR\_CIDX\_PMACROINITIALOFFSETB 46 FrPMacroInitialOffsetB FR\_CIDX\_PMICROINITIALOFFSETA 47 FrPMicroInitialOffsetA FR\_CIDX\_PMICROINITIALOFFSETB 48 FrPMicroInitialOffsetB FR\_CIDX\_PPAYLOADLENGTHDYNMAX 49 FrPPayloadLengthDynMax FR\_CIDX\_PSAMPLESPERMICROTICK 50 FrPSamplesPerMicrotick FR\_CIDX\_PWAKEUPCHANNEL 51 FrPWakeupChannel FR\_CIDX\_PWAKEUPPATTERN 52 FrPWakeupPattern FR\_CIDX\_PDMICROTICK 53 FrPdMicrotick FR\_CIDX\_GDIGNOREAFTERTX 54 FrIfGdIgnoreAfterTx

FR\_CIDX\_PKEYSLOTID 10 FrPKeySlotId FR\_CIDX\_PLATESTTX 11 FrPLatestTx

FR\_CIDX\_POFFSETCORRECTIONOUT 12 FrPOffsetCorrectionOut FR\_CIDX\_POFFSETCORRECTIONSTART 13 FrPOffsetCorrectionStart FR\_CIDX\_PRATECORRECTIONOUT 14 FrPRateCorrectionOut FR\_CIDX\_PSECONDKEYSLOTID 15 FrPSecondKeySlotId FR\_CIDX\_PDACCEPTEDSTARTUPRANGE 16 FrPdAcceptedStartupRange FR\_CIDX\_GCOLDSTARTATTEMPTS 17 FrIfGColdStartAttempts FR\_CIDX\_GCYCLECOUNTMAX 18 FrIfGCycleCountMax FR\_CIDX\_GLISTENNOISE 19 FrIfGListenNoise

4 **Macro name: Value: Mapps to configuration parameter:**

**[SWS\_Fr\_00499]** dThe content of Fr\_GeneralTypes.h shall be protected by a

**[SWS\_Fr\_00500]** dIf different FlexRay drivers are used, only one instance of this file has to be included in the source tree. For implementation all Fr\_GeneralTypes.h

<span id="page-29-3"></span>**[SWS\_Fr\_00077]** dAll types whether they are specified or implementation dependant shall follow the naming scheme Fr\_<name>Type, where the first letter of each word in <name> is written uppercase and the remainder of the word is written lowercase.c

related types in the documents mentioned before shall be considered.c*()*

*Description* This type contains the implementation-specific post build configuration structure.

**[SWS\_Fr\_00648]** dRules of [\[SWS\\_Fr\\_00076\]](#page-18-5) shall be applied to Fr\_ConfigType.c*()*

30 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**[SWS\_Fr\_91001] Definition of datatype Fr\_ConfigType** d

FR\_CIDX\_PALLOWHALTDUETOCLOCK 55 FrPAllowHaltDueToClock FR\_CIDX\_PEXTERNALSYNC 56 FrPExternalSync FR\_CIDX\_PFALLBACKINTERNAL 57 FrPFallBackInternal FR\_CIDX\_PKEYSLOTONLYENABLED 58 FrPKeySlotOnlyEnabled FR\_CIDX\_PKEYSLOTUSEDFORSTARTUP 59 FrPKeySlotUsedForStartup FR\_CIDX\_PKEYSLOTUSEDFORSYNC 60 FrPKeySlotUsedForSync FR\_CIDX\_PNMVECTOREARLYUPDATE 61 FrPNmVectorEarlyUpdate FR\_CIDX\_PTWOKEYSLOTMODE 62 FrPTwoKeySlotMode

<span id="page-29-1"></span>**8.3 Type definitions**

*[\(SRS\\_BSW\\_00305\)](#page-15-15)*

<span id="page-29-2"></span>**8.3.1 Fr\_ConfigType**

*Available via* Fr.h

c*()*

<span id="page-29-0"></span>*Name* Fr\_ConfigType *Kind* Structure

FR\_GENERAL\_TYPES define.c*()*

<span id="page-30-0"></span>**8.3.2 Fr\_POCStateType**

*Range*

*Name* Fr\_POCStateType *Kind* Enumeration

<span id="page-30-2"></span>**[SWS\_Fr\_00505] Definition of datatype Fr\_POCStateType** d

FR\_POCSTATE\_DEFAULT\_

FR\_POCSTATE\_NORMAL\_

FR\_POCSTATE\_NORMAL\_

<span id="page-30-3"></span>**[SWS\_Fr\_00506] Definition of datatype Fr\_SlotModeType** d

FR\_SLOTMODE\_ALL\_

PENDING

[1](#page-30-4)

[12].

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

CONFIG

ACTIVE

PASSIVE

[12].

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

*Range*

in [\[2\]](#page-12-4).

<span id="page-30-1"></span>**8.3.3 Fr\_SlotModeType**

*Name* Fr\_SlotModeType *Kind* Enumeration

<span id="page-30-6"></span>FR\_POCSTATE\_CONFIG 0x00 Represents literal CONFIG of formal type

FR\_POCSTATE\_HALT 0x02 Represents literal HALT of formal type

FR\_POCSTATE\_READY 0x05 Represents literal READY of formal type

FR\_POCSTATE\_STARTUP 0x06 Represents literal STARTUP of formal type

FR\_POCSTATE\_WAKEUP 0x07 Represents literal WAKEUP of formal type

<span id="page-30-5"></span>FR\_SLOTMODE\_KEYSLOT 0x00 Represents literal KEYSLOT of formal type

FR\_SLOTMODE\_ALL 0x02 Represents literal ALL of formal type

*Description* This formal definition refers to the description of type T\_SlotMode in chapter 2.2.1.3 POC status of

<span id="page-30-4"></span><sup>1</sup>For FlexRay 2.1 Rev A compliant FlexRay controllers see literal SINGLESLOT instead of KEYSLOT

31 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

*Description* This formal definition refers to the description of type T\_POCState in chapter 2.2.1.3 POC status of

definition T\_POCState.

definition T\_POCState.

0x03 Represents literal NORMAL\_ACTIVE of

0x04 Represents literal NORMAL\_PASSIVE of

definition T\_POCState.

definition T\_POCState.

definition T\_POCState.

definition T\_SlotMode.

0x01 Represents literal ALL\_PENDING of formal type definition T\_SlotMode.

definition T\_SlotMode.

formal type definition T\_POCState.

formal type definition T\_POCState.

formal type definition T\_POCState.

0x01 Represents literal DEFAULT\_CONFIG of

<span id="page-31-0"></span>**8.3.4 Fr\_ErrorModeType**

*Range*

*Range*

*Name* Fr\_ErrorModeType *Kind* Enumeration

*Available via* Fr\_GeneralTypes.h

<span id="page-31-1"></span>**8.3.5 Fr\_WakeupStatusType**

*Name* Fr\_WakeupStatusType

*Kind* Enumeration

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

<span id="page-31-2"></span>**[SWS\_Fr\_00507] Definition of datatype Fr\_ErrorModeType** d

<span id="page-31-3"></span>**[SWS\_Fr\_00508] Definition of datatype Fr\_WakeupStatusType** d

FR\_WAKEUP\_RECEIVED\_

FR\_WAKEUP\_RECEIVED\_

FR\_WAKEUP\_COLLISION\_

FR\_WAKEUP\_COLLISION\_

FR\_WAKEUP\_COLLISION\_

HEADER

HEADER

UNKNOWN

FR\_WAKEUP\_ TRANSMITTED

status of [12].

WUP

WUP

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

FR\_ERRORMODE\_

FR\_ERRORMODE\_ COMM\_HALT

PASSIVE

of [12].

<span id="page-31-4"></span>FR\_ERRORMODE\_ACTIVE 0x00 Represents literal ACTIVE of formal type

FR\_WAKEUP\_UNDEFINED 0x00 Represents literal UNDEFINED of formal type

*Description* This formal definition refers to the description of type T\_ErrorMode in chapter 2.2.1.3 POC status

*Description* This formal definition refers to the description of type T\_WakeupStatus in chapter 2.2.1.3 POC

32 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

definition T\_ErrorMode.

0x01 Represents literal PASSIVE of formal type definition T\_ErrorMode.

0x02 Represents literal COMM\_HALT of formal type definition T\_ErrorMode.

definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

of formal type definition T\_WakeupStatus.

<span id="page-31-5"></span>0x01 Represents literal RECEIVED\_HEADER of

0x02 Represents literal RECEIVED\_WUP of formal type definition T\_WakeupStatus.

0x03 Represents literal COLLISION\_HEADER of

0x05 Represents literal COLLISION\_UNKNOWN

0x06 Represents literal TRANSMITTED of formal type definition T\_WakeupStatus.

0x04 Represents literal COLLISION\_WUP of

<span id="page-32-4"></span>0x00 Represents literal UNDEFINED of formal type definition T\_StartupState.

0x01 Represents literal COLDSTART\_LISTEN of

definition T\_StartupState.

definition T\_StartupState.

definition T\_StartupState.

0x06 Represents literal INTEGRATION\_LISTEN of

0x07 Represents literal INITIALIZE\_SCHEDULE of

definition T\_StartupState.

0x0a Represents literal EXTERNAL\_STARTUP of

0x09 Represents literal COLDSTART\_GAP of

0x03 Represents literal COLDSTART\_JOIN of

0x02 Represents literal INTEGRATION\_

0x04 Represents literal COLDSTART\_

0x05 Represents literal COLDSTART\_

0x08 Represents literal INTEGRATION\_

formal type definition T\_StartupState.

COLDSTART\_CHECK of formal type

formal type definition T\_StartupState.

COLLISION\_RESOLUTION of formal type

CONSISTENCY\_CHECK of formal type

formal type definition T\_StartupState.

formal type definition T\_StartupState.

CONSISTENCY\_CHECK of formal type

formal type definition T\_StartupState.

formal type definition T\_StartupState.

<span id="page-32-1"></span>**8.3.6 Fr\_StartupStateType**

*Range*

*Name* Fr\_StartupStateType *Kind* Enumeration

> FR\_STARTUP\_ UNDEFINED

FR\_STARTUP\_ COLDSTART\_LISTEN

FR\_STARTUP\_ INTEGRATION\_ COLDSTART\_CHECK

FR\_STARTUP\_ COLDSTART\_JOIN

FR\_STARTUP\_

RESOLUTION

FR\_STARTUP\_ COLDSTART\_

FR\_STARTUP\_ INTEGRATION\_LISTEN

SCHEDULE

FR\_STARTUP\_ INTEGRATION\_ CONSISTENCY\_CHECK

FR\_STARTUP\_ COLDSTART\_GAP

FR\_STARTUP\_ EXTERNAL\_STARTUP

of [12].

FlexRay 2.1 compliant FlexRay controllers.

**[SWS\_Fr\_00510] Definition of datatype Fr\_POCStatusType** d

*Type* boolean

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

<span id="page-32-2"></span>**8.3.7 Fr\_POCStatusType**

*Kind* Structure *Elements* CHIHaltRequest

*Name* Fr\_POCStatusType

COLDSTART\_COLLISION\_

CONSISTENCY\_CHECK

FR\_STARTUP\_INITIALIZE\_

*Description* This formal definition refers to the description of type T\_StartupState in chapter 2.2.1.3 POC status

Note: Fr\_StartupStateType contains the superset of FlexRay 2.1 and FlexRay 3.0 specification. Thus state FR\_STARTUP\_EXTERNAL\_STARTUP cannot be reached on

<span id="page-32-0"></span>5

33 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-32-3"></span>**[SWS\_Fr\_00509] Definition of datatype Fr\_StartupStateType** d

4

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Type* boolean *Comment* –

<span id="page-33-1"></span>**[SWS\_Fr\_00511] Definition of datatype Fr\_TxLPduStatusType** d

*Description* These values are used to determine whether a LPdu has been transmitted or not.

*Type* boolean *Comment* –

*Type* boolean *Comment* –

*Type* [Fr\\_ErrorModeType](#page-31-4)

*Type* [Fr\\_SlotModeType](#page-30-5)

*Type* [Fr\\_StartupStateType](#page-32-4)

*Type* [Fr\\_POCStateType](#page-30-6)

*Type* [Fr\\_WakeupStatusType](#page-31-5)

*Description* This formal definition refers to the description of type T\_POCStatus in chapter 2.2.1.3 POC status

FR\_TRANSMITTED 0x00 LPdu has been transmitted

FR\_NOT\_TRANSMITTED 0x02 LPdu has not been transmitted

34 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-33-2"></span>0x01 A transmission conflict has occurred.

ColdstartNoise

ErrorMode

Freeze

SlotMode

StartupState

WakeupStatus

CHIReadyRequest

FR\_TRANSMITTED\_

CONFLICT

State

of [12].

*Available via* Fr\_GeneralTypes.h

<span id="page-33-0"></span>**8.3.8 Fr\_TxLPduStatusType**

*Name* Fr\_TxLPduStatusType

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

*Kind* Enumeration

c*()*

*Range*

<span id="page-34-7"></span>0x02 LPdu has been received. More instances of

this LPdu are available (FIFO usage).

<span id="page-34-0"></span>**8.3.9 Fr\_RxLPduStatusType**

*Name* Fr\_RxLPduStatusType

*Available via* Fr\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

*Variation* –

c*[\(SRS\\_BSW\\_00441\)](#page-16-9)*

<span id="page-34-1"></span>**8.3.10 Fr\_ChannelType**

*Name* Fr\_ChannelType *Kind* Enumeration

*Available via* Fr\_GeneralTypes.h

<span id="page-34-2"></span>**8.3.11 Fr\_SlotAssignmentType**

*Name* Fr\_SlotAssignmentType

<span id="page-34-6"></span>Cycle

SlotId

channelId

*Kind* Structure

*Elements*

*Kind* Enumeration

*Range*

*Range*

<span id="page-34-3"></span>**[SWS\_Fr\_00512] Definition of datatype Fr\_RxLPduStatusType** d

*Description* These values are used to determine if a LPdu has been received or not.

<span id="page-34-4"></span>**[SWS\_Fr\_00514] Definition of ImplementationDataType Fr\_ChannelType** d

<span id="page-34-5"></span>FR\_CHANNEL\_A 0x01 Refers to channel A of a CC. FR\_CHANNEL\_B 0x02 Refers to channel B of a CC.

*Comment* Cycle in which the frame is transmitted / received.

5

35 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

FR\_CHANNEL\_AB 0x03 Refers to both channels (A and B) of a CC.

FR\_RECEIVED\_MORE\_ DATA\_AVAILABLE

*Description* The values are used to reference channels on a CC.

**[SWS\_Fr\_91002] Definition of datatype Fr\_SlotAssignmentType** d

*Comment* Slot ID of the frame.

*Comment* Channel of the frame.

*Type* [Fr\\_ChannelType](#page-34-5)

*Type* uint8

*Type* uint16

FR\_RECEIVED 0x00 LPdu has been received FR\_NOT\_RECEIVED 0x01 LPdu has not been received

4 *Description* This structure contains information about the assignment of a FlexRay frame to a cycle and a slot

During specification of the API functions the following guidelines were applied:

• The API functions of the Fr module shall have the return type Std\_ReturnType

• If an API function of the Fr module has the return type Std\_ReturnType, and if the function performs its service successfully, then it shall return E\_OK otherwise

• If the Fr module's environment is passing input parameters by a reference, then the Fr SWS shall use the const qualifier (const type \*) to guarantee that it

• For output parameters, a memory address to store the parameter is passed as

• If API functions of the Fr module successfully finish (return E\_OK), then all output

• If API functions of the Fr module erroneously finish (return E\_NOT\_OK), then no output parameter shall be written. Output parameters shall keep their original

ID.

*Available via* Fr\_GeneralTypes.h

<span id="page-35-1"></span>**8.4 Function definitions**

or void (no return code).

doesn't change the input parameter.

parameters shall be written with with valid values.

<span id="page-35-3"></span>**[SWS\_Fr\_00032] Definition of API function Fr\_Init** d

<span id="page-35-0"></span>[const Fr\\_ConfigType\\*](#page-29-0) Fr\_ConfigPtr

*Parameters (in)* Fr\_ConfigPtr Address to an Fr dependant configuration structure that contains

5

36 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

all information for operating the Fr subsequently.

E\_NOT\_OK.

an argument.

values in this case.

*Service Name* Fr\_Init

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Fr\_Init (

)

<span id="page-35-2"></span>**8.4.1 Fr\_Init**

c*()*

4

<span id="page-36-1"></span>**[SWS\_Fr\_00137]** dThe function [Fr\\_Init](#page-35-0)() shall internally store the configuration address to enable subsequent API calls to access the configuration.c*[\(SRS\\_BSW\\_00438\)](#page-16-11)*

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

<span id="page-36-3"></span>**[SWS\_Fr\_00148]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall perform the following

2. Configure all FlexRay cluster and node configuration parameters (e.g., cycle

3. Configure all transmit/receive resources (e.g., buffer initialization) according to

CC post condition for the function [Fr\\_ControllerInit](#page-36-4)(): CC Fr\_CtrlIdx shall be

37 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

the frame triggering configuration parameters contained in the FrIf.

E\_NOT\_OK: API call aborted due to errors.

c*[\(SRS\\_BSW\\_00358,](#page-15-16) [SRS\\_BSW\\_00404,](#page-15-11) [SRS\\_BSW\\_00405,](#page-15-17) [SRS\\_BSW\\_00414\)](#page-16-10)*

*Return value* None

*Available via* Fr.h

<span id="page-36-0"></span>**8.4.2 Fr\_ControllerInit**

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

*Service Name* Fr\_ControllerInit

*Sync/Async* Synchronous

*Description* Initializes the Fr.

CC precondition for the function [Fr\\_Init](#page-35-0)(): None.

*Syntax* Std\_ReturnType Fr\_ControllerInit (

)

*Reentrancy* Non Reentrant for the same device

*Description* Initialzes a FlexRay CC.

c*[\(SRS\\_Fr\\_05116,](#page-17-0) [SRS\\_Fr\\_05011\)](#page-16-12)*

tasks on FlexRay CC Fr\_CtrIdx:

length, macrotick duration).

4. Switch CC into 'POC:ready'

c*[\(SRS\\_Fr\\_05059,](#page-16-13) [SRS\\_Fr\\_05012\)](#page-16-14)*

left in POCState 'POC:ready'.

5. Return E\_OK.

<span id="page-36-4"></span>uint8 Fr\_CtrlIdx

<span id="page-36-2"></span>**[SWS\_Fr\_00017] Definition of API function Fr\_ControllerInit** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

1. Switch CC into 'POC:config' (from any other POCState).

**[SWS\_Fr\_00149]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall ensure that no trans-

**[SWS\_Fr\_00150]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall ensure that no recep-

**[SWS\_Fr\_00151]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall ensure that no inter-

<span id="page-37-0"></span>**[SWS\_Fr\_00152]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall ensure that all timers

**[SWS\_Fr\_00153]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall ensure that all inter-

**[SWS\_Fr\_00515]** dThe function [Fr\\_ControllerInit](#page-36-4)() shall disable all LPdus which are dynamically reconfigurable (see [Fr\\_ReconfigLPdu](#page-57-2)(), [Fr\\_DisableLPdu](#page-59-2)()).c*()*

<span id="page-37-1"></span>**[SWS\_Fr\_00147]** dIf the function [Fr\\_ControllerInit](#page-36-4)() detects errors while testing the CC (CC test), then it shall repeat the test procedure a configurable number ( FrCtrlTestCount) of times. If all tests fail, then it calls Dem\_SetEventStatus() ( FR\_E\_CTRL\_TESTRESULT, DEM\_EVENT\_STATUS\_FAILED) and returns E\_NOT\_OK.c

**[SWS\_Fr\_00647]** dThe CC test as described in [\[SWS\\_Fr\\_00147\]](#page-37-1) shall verify (read back and compare to reference values held in the configuration) that the node and

<span id="page-37-2"></span>**[SWS\_Fr\_00598]** dIf the function [Fr\\_ControllerInit](#page-36-4)() passes the CC test within a number of configurable (FrCtrlTestCount) times, then it calls Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00143]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_ControllerInit](#page-36-4)() is called before the successful initialization of Fr, then the function [Fr\\_ControllerInit](#page-36-4)() shall raise the development error

**[SWS\_Fr\_00144]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ControllerInit](#page-36-4)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_ControllerInit](#page-36-4)()

38 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

cluster FlexRay parameters were written properly into the FlexRay CC.c*()*

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

mission requests are pending.c*()*

tion indications are pending.c*()*

are disabled.c*[\(SRS\\_Fr\\_05169\)](#page-17-1)*

DEM\_EVENT\_STATUS\_PASSED).c*()*

FR\_E\_INIT\_FAILED.c*()*

rupts are pending.c*()*

rupts are disabled.c*()*

*()*

<span id="page-38-0"></span>**8.4.3 Fr\_StartCommunication**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

the FlexRay CC.

error FR\_E\_INIT\_FAILED.c*()*

2. Return E\_OK.

c*()*

c*[\(SRS\\_Fr\\_05109\)](#page-17-2)*

*Sync/Async* Asynchronous

*Service Name* Fr\_StartCommunication

*Description* Starts communication.

lowing tasks on FlexRay CC Fr\_CtrIdx:

<span id="page-38-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_StartCommunication ( uint8 Fr\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

[cation](#page-38-3)() when CC Fr\_CtrlIdx is in POCState 'POC:ready'.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

<span id="page-38-1"></span>**[SWS\_Fr\_00010] Definition of API function Fr\_StartCommunication** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Note: The Fr module's environment shall only call the function [Fr\\_StartCommuni-](#page-38-3)

**[SWS\_Fr\_00177]** dThe function [Fr\\_StartCommunication](#page-38-3)() shall perform the fol-

1. Invoke the CC CHI command 'RUN', which initiates the startup procedure within

The function call of [Fr\\_StartCommunication](#page-38-3)() changes the CC POCState to POC:startup which is a transitional state. In the case when communication startup succeeds, the CC wil change the POCState to 'POC:normal active' or 'POC:normal passive'. It is not guaranteed that the FlexRay CC will reside in the 'POC:normal active' or 'POC:normal passive' state after a call of the function [Fr\\_StartCommunication](#page-38-3)().

<span id="page-38-2"></span>**[SWS\_Fr\_00176]** dIf the function [Fr\\_StartCommunication](#page-38-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00173]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_StartCommunication](#page-38-3)() is called before successful initialization of the Fr, then the function [Fr\\_StartCommunication](#page-38-3)() shall raise the development

**[SWS\_Fr\_00174]** dIf development error detection for the Fr module is enabled, and the function [Fr\\_StartCommunication](#page-38-3)() shall check the validity of the parameter

39 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

E\_NOT\_OK: API call aborted due to errors.

Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_StartCommunica-](#page-38-3)

**[SWS\_Fr\_00175]** dThe function [Fr\\_StartCommunication](#page-38-3)() shall check whether the CC Fr\_CtrlIdx's POCState is in POC:ready. If the POCState is not POC:ready, then the function [Fr\\_StartCommunication](#page-38-3)() shall raise the runtime er-

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Note: The Fr Module's environment shall only call the function [Fr\\_AllowColdstart](#page-39-2)()

**[SWS\_Fr\_00182]** dThe function [Fr\\_AllowColdstart](#page-39-2)() shall perform the following

<span id="page-39-1"></span>**[SWS\_Fr\_00181]** dIf the function [Fr\\_AllowColdstart](#page-39-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00178]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_AllowColdstart](#page-39-2)() is called before the successful initialization of Fr, then the function [Fr\\_AllowColdstart](#page-39-2)() shall raise the development error

40 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

E\_NOT\_OK: API call aborted due to errors.

[tion](#page-38-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Fr\_00114] Definition of API function Fr\_AllowColdstart** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

when the CC Fr\_CtrlIdx is in POCState 'POC:ready or POC:startup.

*Description* Invokes the CC CHI command 'ALLOW\_COLDSTART'.

1. Invoke the CC CHI command 'ALLOW\_COLDSTART'.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType Fr\_AllowColdstart (

<span id="page-39-2"></span>uint8 Fr\_CtrlIdx

ror FR\_E\_INV\_POCSTATE.c*()*

<span id="page-39-0"></span>**8.4.4 Fr\_AllowColdstart**

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

tasks on FlexRay CC Fr\_CtrIdx:

c*()*

c*()*

*Service Name* Fr\_AllowColdstart

*Sync/Async* Asynchronous

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_Fr\_00179]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_AllowColdstart](#page-39-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_AllowColdstart](#page-39-2)()

**[SWS\_Fr\_00180]** dThe function [Fr\\_AllowColdstart](#page-39-2)() shall check the CC Fr\_CtrlIdx's POCState. If the POCState is POC:default config, POC:config, or POC:halt, then the function [Fr\\_AllowColdstart](#page-39-2)() shall raise the runtime error

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Note: The Fr module's environment shall only call the function [Fr\\_AllSlots](#page-40-2)() when

**[SWS\_Fr\_00518]** dThe function [Fr\\_AllSlots](#page-40-2)() shall perform the following tasks on

1. Invoke the CC CHI command 'ALL\_SLOTS', which requests a switch from key slot only mode to all slots transmission mode at the beginning of the next com-

Note: The function [Fr\\_AllSlots](#page-40-2)() requests to switch from key slot only mode to all

<span id="page-40-1"></span>**[SWS\_Fr\_00520]** dIf the function [Fr\\_AllSlots](#page-40-2)() is able to and detects a hardware error while performing the requested functionality,

41 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

slots transmission mode at the beginning of the next communication cycle.

E\_NOT\_OK: API call aborted due to errors.

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Fr\_00516] Definition of API function Fr\_AllSlots** d

<span id="page-40-2"></span>uint8 Fr\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC Fr\_CtrlIdx is synchronous to the FlexRay global time.

*Syntax* Std\_ReturnType Fr\_AllSlots (

)

*Reentrancy* Non Reentrant for the same device

*Description* Invokes the CC CHI command 'ALL\_SLOTS'.

FR\_E\_INV\_POCSTATE.c*()*

*Service Name* Fr\_AllSlots

*Sync/Async* Asynchronous

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

FlexRay CC Fr\_CtrIdx:

munication cycle.

2. Return E\_OK.

c*()*

c*()*

<span id="page-40-0"></span>**8.4.5 Fr\_AllSlots**

then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00521]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_AllSlots](#page-40-2)() is called before the successful initialization of Fr, then the function [Fr\\_AllSlots](#page-40-2)() shall raise the development error FR\_E\_INIT\_FAILED.c*()*

**[SWS\_Fr\_00522]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_AllSlots](#page-40-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_AllSlots](#page-40-2)() shall raise the development

**[SWS\_Fr\_00523]** dThe function [Fr\\_AllSlots](#page-40-2)() shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function [Fr\\_AllSlots](#page-40-2)() shall

<span id="page-41-1"></span>**[SWS\_Fr\_00014] Definition of API function Fr\_HaltCommunication** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Invokes the CC CHI command 'DEFERRED\_HALT'.

1. Invoke the CC CHI command 'DEFERRED\_HALT'[2](#page-41-3)

<span id="page-41-3"></span>Invoke the command 'HALT' for FlexRay Controllers compliant to [\[2\]](#page-12-4).

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Note: The Fr module's environment shall only call the function [Fr\\_HaltCommunica-](#page-41-2)

**[SWS\_Fr\_00187]** dThe function [Fr\\_HaltCommunication](#page-41-2)() shall perform the follow-

42 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[tion](#page-41-2)() when CC Fr\_CtrlIdx is synchronous to the FlexRay global time.

E\_NOT\_OK: API call aborted due to errors.

.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

raise the runtime error FR\_E\_INV\_POCSTATE.c*()*

*Syntax* Std\_ReturnType Fr\_HaltCommunication ( uint8 Fr\_CtrlIdx

error FR\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-41-0"></span>**8.4.6 Fr\_HaltCommunication**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

2. Return E\_OK.

c*()*

2

*Sync/Async* Asynchronous

*Service Name* Fr\_HaltCommunication

c*[\(SRS\\_BSW\\_00336,](#page-15-18) [SRS\\_Fr\\_05115\)](#page-17-3)*

ing tasks on FlexRay CC Fr\_CtrIdx:

<span id="page-41-2"></span>)

*Reentrancy* Non Reentrant for the same device

Note: The function [Fr\\_HaltCommunication](#page-41-2)() requests the halt state which shall be reached by the end of the current FlexRay communication cycle but might not be

<span id="page-42-2"></span>**[SWS\_Fr\_00186]** dIf the function [Fr\\_HaltCommunication](#page-41-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00183]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_HaltCommunication](#page-41-2)() is called before the successful initialization of Fr, then the function [Fr\\_HaltCommunication](#page-41-2)() shall raise the development error

**[SWS\_Fr\_00184]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_HaltCommunication](#page-41-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_HaltCommunica-](#page-41-2)

**[SWS\_Fr\_00185]** dThe function [Fr\\_HaltCommunication](#page-41-2)() shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function [Fr\\_HaltCommuni-](#page-41-2)

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

[tion](#page-41-2)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

[cation](#page-41-2)() shall raise the runtime error FR\_E\_INV\_POCSTATE.c*()*

*Syntax* Std\_ReturnType Fr\_AbortCommunication ( uint8 Fr\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

<span id="page-42-1"></span>**[SWS\_Fr\_00011] Definition of API function Fr\_AbortCommunication** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

**[SWS\_Fr\_00191]** dThe function [Fr\\_AbortCommunication](#page-42-3)() shall perform the fol-

43 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

• Invoke the CC CHI command 'FREEZE', which immediately aborts communication (if active) and changes to the POC:halt state from any previous POCState.

E\_NOT\_OK: API call aborted due to errors.

reached immediately.

FR\_E\_INIT\_FAILED.c*()*

<span id="page-42-0"></span>**8.4.7 Fr\_AbortCommunication**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05114\)](#page-17-4)*

*Sync/Async* Synchronous

*Service Name* Fr\_AbortCommunication

<span id="page-42-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Description* Invokes the CC CHI command 'FREEZE'.

lowing tasks on FlexRay CC Fr\_CtrIdx:

Note: The function [Fr\\_AbortCommunication](#page-42-3)() leaves the CC Fr\_CtrlIdx in POC-

<span id="page-43-2"></span>**[SWS\_Fr\_00190]** dIf the function [Fr\\_AbortCommunication](#page-42-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00188]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_AbortCommunication](#page-42-3)() is called before the successful initialization of Fr, then the function [Fr\\_AbortCommunication](#page-42-3)() shall raise the development error

**[SWS\_Fr\_00189]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_AbortCommunication](#page-42-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_AbortCommunica-](#page-42-3)

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Note: The Fr module's environment shall only call [Fr\\_SendWUP](#page-43-3)() when CC

**[SWS\_Fr\_00196]** dThe function [Fr\\_SendWUP](#page-43-3)() shall perform the following tasks on

1. Invoke the CC CHI command 'WAKEUP', which initiates the wakeup transmission

44 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

E\_NOT\_OK: API call aborted due to errors.

• Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

<span id="page-43-0"></span>**8.4.8 Fr\_SendWUP**

*Service Name* Fr\_SendWUP

*Sync/Async* Asynchronous

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

FlexRay CC Fr\_CtrIdx:

c*[\(SRS\\_Fr\\_05117\)](#page-17-5)*

*Syntax* Std\_ReturnType Fr\_SendWUP (

*Reentrancy* Non Reentrant for the same device

*Description* Invokes the CC CHI command 'WAKEUP'.

procedure on the configured FlexRay channel.

Fr\_CtrlIdx is in POCState 'POC:ready'.

)

State POC:halt (vPOC!Freeze is set).

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

[tion](#page-42-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-43-1"></span>**[SWS\_Fr\_00009] Definition of API function Fr\_SendWUP** d

<span id="page-43-3"></span>uint8 Fr\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

c*()*

Note: The function [Fr\\_SendWUP](#page-43-3)() changes the CC Fr\_CtrlIdx POCState to POC:wakeup, which is a transitional state. After wakeup procedure completion, the

Note: Sending a wakeup pattern does not necessarily cause all cluster nodes to be awoken afterwards. The function [Fr\\_SendWUP](#page-43-3)() just invokes the wakeup symbol trans-

<span id="page-44-2"></span>**[SWS\_Fr\_00195]** dIf the function [Fr\\_SendWUP](#page-43-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00192]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_SendWUP](#page-43-3)() is called before the successful initialization of Fr, then the function [Fr\\_SendWUP](#page-43-3)() shall raise the development error FR\_E\_INIT\_FAILED.c*()*

**[SWS\_Fr\_00193]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SendWUP](#page-43-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_SendWUP](#page-43-3)() shall raise the development

**[SWS\_Fr\_00194]** dThe function [Fr\\_SendWUP](#page-43-3)() shall check whether the CC Fr\_CtrlIdx's POCState is POC:ready. If the POCState is not POC:ready, then the

function [Fr\\_SendWUP](#page-43-3)() shall raise the runtime error FR\_E\_INV\_POCSTATE.c*()*

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

CHANNEL\_B.

5

45 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_ChnlIdx Index of FlexRay channel within the context of the FlexRay CC

Fr\_CtrlIdx. Valid values are FR\_CHANNEL\_A and FR\_

<span id="page-44-1"></span>**[SWS\_Fr\_00091] Definition of API function Fr\_SetWakeupChannel** d

<span id="page-44-3"></span>[Fr\\_ChannelType](#page-34-5) Fr\_ChnlIdx

2. Return E\_OK.

CC will reach POC:ready again.

error FR\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-44-0"></span>**8.4.9 Fr\_SetWakeupChannel**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* Fr\_SetWakeupChannel

)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_SetWakeupChannel ( uint8 Fr\_CtrlIdx,

mission procedure on a certain FlexRay CC.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

c*()*

4

**[SWS\_Fr\_00202]** dThe function [Fr\\_SetWakeupChannel](#page-44-3)() shall perform the following

1. Change the CC's POCState to POC:config by invoking the CHI command 'CON-

3. Change the CC's POCState to POC:ready again by invoking the CHI command

<span id="page-45-0"></span>**[SWS\_Fr\_00201]** dIf the function [Fr\\_SetWakeupChannel](#page-44-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00197]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_SetWakeupChannel](#page-44-3)() is called before the successful initialization of Fr, then the function [Fr\\_SetWakeupChannel](#page-44-3)() shall raise the development error

**[SWS\_Fr\_00198]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetWakeupChannel](#page-44-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_SetWakeupChannel](#page-44-3)()

**[SWS\_Fr\_00199]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetWakeupChannel](#page-44-3)() shall check the validity of the parameter Fr\_ChnlIdx. If Fr\_ChnlIdx is invalid, then the function [Fr\\_SetWakeupChannel](#page-44-3)()

**[SWS\_Fr\_00200]** dThe function [Fr\\_SetWakeupChannel](#page-44-3)() shall check whether the CC Fr\_CtrlIdx's POCState is POC:ready. If the POCState is not 'POC:ready', then the function [Fr\\_SetWakeupChannel](#page-44-3)() shall raise the runtime error

46 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

2. Configure the wakeup channel according to parameter Fr\_ChnlIdx.

E\_NOT\_OK: API call aborted due to errors.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Sets a wakeup channel.

tasks on FlexRay CC Fr\_CtrIdx:

'CONFIG\_COMPLETE'.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

shall raise the development error FR\_E\_INV\_CHNL\_IDX.c*()*

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05117\)](#page-17-5)*

FIG'.

4. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

FR\_E\_INV\_POCSTATE.c*()*

c*()*

<span id="page-46-0"></span>**8.4.10 Fr\_GetPOCStatus**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05120\)](#page-17-6)*

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

opment error FR\_E\_INV\_CTRL\_IDX.c*()*

c*()*

*Sync/Async* Synchronous

*Description* Gets the POC status.

tasks on FlexRay CC Fr\_CtrIdx:

*Service Name* Fr\_GetPOCStatus

*Syntax* Std\_ReturnType Fr\_GetPOCStatus (

)

*Reentrancy* Non Reentrant for the same device

<span id="page-46-1"></span>**[SWS\_Fr\_00012] Definition of API function Fr\_GetPOCStatus** d

*Parameters (out)* Fr\_POCStatusPtr Address the output value is stored to. *Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_GetPOCStatus](#page-46-3)(): None.

the result to parameter Fr\_POCStatusPtr.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

[Fr\\_POCStatusType\\*](#page-32-0) Fr\_POCStatusPtr

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

**[SWS\_Fr\_00217]** dThe function [Fr\\_GetPOCStatus](#page-46-3)() shall perform the following

1. Query the CC's actual POC status by reading the CHI variable 'vPOC' and write

<span id="page-46-2"></span>**[SWS\_Fr\_00216]** dIf the function [Fr\\_GetPOCStatus](#page-46-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00213]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetPOCStatus](#page-46-3)() is called before the successful initialization of Fr, then the function [Fr\\_GetPOCStatus](#page-46-3)() shall raise the development error

**[SWS\_Fr\_00214]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetPOCStatus](#page-46-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetPOCStatus](#page-46-3)() shall raise the devel-

**[SWS\_Fr\_00215]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetPOCStatus](#page-46-3)() shall check whether the parameter Fr\_POCStatusPtr

47 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

E\_NOT\_OK: API call aborted due to errors.

<span id="page-46-3"></span>uint8 Fr\_CtrlIdx,

is a NULL pointer (NULL\_PTR). If Fr\_POCStatusPtr is a NULL pointer, then the function [Fr\\_GetPOCStatus](#page-46-3)() shall raise the development error FR\_E\_PARAM\_POINTER.c

[Fr\\_SlotAssignmentType\\*](#page-34-6) Fr\_SlotAssignmentPtr

*Parameters (out)* Fr\_SlotAssignmentPtr This reference points to the memory location where the actual

**[SWS\_Fr\_00224]** dThe function [Fr\\_TransmitTxLPdu](#page-47-2)() shall perform the following

1. Figure out the physical resource (e.g., a buffer) mapped to the transmission of

2. If [FrExtendedLPduReporting](#page-88-0) is enabled and Fr\_SlotAssignment is not a NULL pointer, copy expected cycle and slot ID of the transmitted frame to

3. If the transmit Lpdu supports dynamic payload length (configuration parameter FrIfAllowDynamicLSduLength is set to true), then the transmission resource shall be reconfigured to match the payload length Fr\_LsduLength

48 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_TransmitTxLPdu](#page-47-2)(): None.

the FlexRay frame identified by Fr\_LPduIdx.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver. Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame.

Fr\_LSduPtr This reference points to a buffer where the assembled LSdu to be transmitted within this LPdu is stored at.

E\_NOT\_OK: API call aborted due to errors.

cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

Fr\_LSduLength Determines the length of the data (in Bytes) to be transmitted.

required by the caller.

<span id="page-47-1"></span>**[SWS\_Fr\_00092] Definition of API function Fr\_TransmitTxLPdu** d

*()*

<span id="page-47-0"></span>**8.4.11 Fr\_TransmitTxLPdu**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05003,](#page-16-4) [SRS\\_Fr\\_05024\)](#page-16-5)*

tasks on FlexRay CC Fr\_CtrIdx:

Fr\_SlotAssignment.

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* Fr\_TransmitTxLPdu

)

*Reentrancy* Non Reentrant for the same device

*Description* Transmits data on the FlexRay network.

*Syntax* Std\_ReturnType Fr\_TransmitTxLPdu (

<span id="page-47-2"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx, const uint8\* Fr\_LSduPtr, uint8 Fr\_LSduLength,

passed to the API. Note that the dynamic payload length is only applicable to

4. Copy Fr\_LsduLength bytes from address Fr\_LsduPtr into the FlexRay CC's

<span id="page-48-0"></span>**[SWS\_Fr\_00440]** dIf a transmit resource is shared between more than 1 Lpdu (using the reconfiguration mechanism of [Fr\\_PrepareLPdu](#page-56-0)), then the function [Fr\\_Trans](#page-47-2)[mitTxLPdu](#page-47-2)() must ensure that the transmit resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a transmit operation ([Fr\\_Trans](#page-47-2)[mitTxLPdu](#page-47-2)()) is called for a particular Fr\_LpduIdx and the Lpdu shares a single buffer with another Lpdu, then it shall check at the time of service invocation whether

The function [Fr\\_TransmitTxLPdu](#page-47-2)() shall return E\_NOT\_OK and abort the function

**[SWS\_Fr\_00225]** dThe Fr module shall ensure that the payload data is transmitted on the FlexRay network in the same byte order as was passed by the parameter Fr\_LsduPtr in the function [Fr\\_TransmitTxLPdu](#page-47-2)(). (first byte = lowest address,

<span id="page-48-1"></span>**[SWS\_Fr\_00223]** dIf the function [Fr\\_TransmitTxLPdu](#page-47-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00218]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_TransmitTxLPdu](#page-47-2)() is called before the successful initialization of Fr, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall raise the development error

**[SWS\_Fr\_00219]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_TransmitTxLPdu](#page-47-2)()

**[SWS\_Fr\_00220]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_TransmitTxLPdu](#page-47-2)()

**[SWS\_Fr\_00221]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall check the validity of the parameter Fr\_LsduLength. If Fr\_LsduLength is invalid, then the function [Fr\\_Transmit-](#page-47-2)

49 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

frames within the dynamic FlexRay segment.

5. Return E\_OK.

last byte = highest address).c*()*

FR\_E\_INIT\_FAILED.c*()*

c*()*

transmission resource and then activate it for transmission.

the buffer is configured according to the Lpdu to be processed.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

shall raise the development error FR\_E\_INV\_LPDU\_IDX.c*()*

[TxLPdu](#page-47-2)() shall raise the development error FR\_E\_INV\_LENGTH.c*()*

execution if a wrong buffer configuration is detected.c*[\(SRS\\_Fr\\_05024\)](#page-16-5)*

**[SWS\_Fr\_00222]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall check whether the parameter Fr\_LsduPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduPtr is a NULL pointer, then the function [Fr\\_TransmitTxLPdu](#page-47-2)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Description* Cancels the already pending transmission of a LPdu contained in a controllers physical transmit

**[SWS\_Fr\_00611]** dThe function [Fr\\_CancelTxLPdu](#page-49-2)() shall perform the following

• Figure out the physical resource (e.g., a buffer) mapped to the transmission of

• If the physical resource figured out is actively pending for transmission, then the transmit request of this particular resource shall be terminated and E\_OK returned. If no transmission is pending E\_NOT\_OK shall be returned, indicating

**[SWS\_Fr\_00612]** dIf a transmit resource is shared between more than 1 Lpdu (using reconfiguration mechanism of [Fr\\_PrepareLPdu](#page-56-0)()), then the function [Fr\\_Can](#page-49-2)[celTxLPdu](#page-49-2)() must ensure that the transmit resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a cancel transmit operation ([Fr\\_-](#page-49-2) [CancelTxLPdu](#page-49-2)()) is called for a particular Fr\_LpduIdx and the Lpdu shares a single buffer with another Lpdu, then it shall check at the time of service invocation that the

50 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

E\_NOT\_OK: API call aborted due to errors.

<span id="page-49-1"></span>**[SWS\_Fr\_00610] Definition of API function Fr\_CancelTxLPdu** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

resource (e.g. message buffer).

CC precondition for the function [Fr\\_CancelTxLPdu](#page-49-2)(): None.

the FlexRay frame identified by Fr\_LpduIdx.

buffer is configured according to the Lpdu to be processed.

that no such cancelation took place.

<span id="page-49-2"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

<span id="page-49-0"></span>**8.4.12 Fr\_CancelTxLPdu**

*Service ID [hex]* 0x2d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

c*[\(SRS\\_Fr\\_05024\)](#page-16-5)*

c*()*

*Sync/Async* Synchronous

*Service Name* Fr\_CancelTxLPdu

*Syntax* Std\_ReturnType Fr\_CancelTxLPdu (

)

*Reentrancy* Non Reentrant for the same device

The function [Fr\\_CancelTxLPdu](#page-49-2)() shall return E\_NOT\_OK and abort the function exe-

<span id="page-50-3"></span>**[SWS\_Fr\_00613]** dIf the function [Fr\\_CancelTxLPdu](#page-49-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00614]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_CancelTxLPdu](#page-49-2)() is called before the successful initialization of Fr, then the function [Fr\\_CancelTxLPdu](#page-49-2)() shall raise the development error

**[SWS\_Fr\_00615]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CancelTxLPdu](#page-49-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_CancelTxLPdu](#page-49-2)() shall raise the devel-

**[SWS\_Fr\_00616]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CancelTxLPdu](#page-49-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_CancelTxLPdu](#page-49-2)() shall raise the devel-

<span id="page-50-1"></span>**[SWS\_Fr\_00093] Definition of API function Fr\_ReceiveRxLPdu** d

uint8\* Fr\_LSduLengthPtr,

[Fr\\_RxLPduStatusType\\*](#page-34-7) Fr\_LPduStatusPtr,

[Fr\\_SlotAssignmentType\\*](#page-34-6) Fr\_SlotAssignmentPtr

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame.

the LPdu shall be stored

shall be stored.

5

51 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_LSduPtr This reference points to the buffer where the LSdu to be received

Fr\_LPduStatusPtr This reference points to the memory location where the status of

Fr\_LSduLengthPtr This reference points to the memory location where the length of

number of bytes copied to Fr\_LSduPtr.

the LSdu (in bytes) shall be stored. This length represents the

cution if a wrong configuration is detected.c*()*

opment error FR\_E\_INV\_CTRL\_IDX.c*()*

opment error FR\_E\_INV\_LPDU\_IDX.c*()*

<span id="page-50-0"></span>**8.4.13 Fr\_ReceiveRxLPdu**

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Parameters (out)*

*Sync/Async* Synchronous

*Service Name* Fr\_ReceiveRxLPdu

)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_ReceiveRxLPdu (

<span id="page-50-2"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx, uint8\* Fr\_LSduPtr,

FR\_E\_INIT\_FAILED.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

4

**[SWS\_Fr\_00233]** dThe function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall perform the following

1. Figure out the physical resource (e.g., a buffer, a receive-FIFO) mapped to the

2. Figure out whether a new FlexRay frame instance has been received within the receive resource as figured in bullet 1. If the receive resource is a FIFO, then

3. If [FrExtendedLPduReporting](#page-88-0) is enabled and Fr\_SlotAssignment is not a NULL pointer and a new FlexRay frame has been accepted, copy cycle and slot

4. If a new FlexRay frame has been accepted, then copy the received payload data to address Fr\_LsduPtr, store the number of bytes copied to Fr\_LsduLengthPtr and store the status FR\_RECEIVED to Fr\_RxLPduStatusPtr. If a FIFO is used as received resource and the FIFO is not empty, then store the status FR\_RECEIVED\_MORE\_DATA\_AVAILABLE to

5. If no new frame has been accepted, then do not copy any payload data to Fr\_LsduPtr, write 0 to the parameter Fr\_LsduLengthPtr and store the sta-

<span id="page-51-0"></span>**[SWS\_Fr\_00441]** dIf a receive resource is shared between more than 1 LPdus (using reconfiguration mechanism of [Fr\\_PrepareLPdu](#page-56-0)()), then the function [Fr\\_Re](#page-50-2)[ceiveRxLPdu](#page-50-2)() must ensure that the receive resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a receive operation ([Fr\\_Re](#page-50-2)[ceiveRxLPdu](#page-50-2)()) is called for a particular Fr\_LPduIdx and the LPdu shares a single buffer with another LPdu, then it shall check that at the time of service invocation the

The function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall return E\_NOT\_OK and abort the function ex-

52 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_ReceiveRxLPdu](#page-50-2)(): None.

reception of the FlexRay frame as identified by Fr\_LpduIdx.

*Description* Receives data from the FlexRay network.

consume the first element out of the FIFO.

ID of the frame to Fr\_SlotAssignment.

tus FR\_NOT\_RECEIVED to Fr\_RxLPduStatusPtr.

buffer is configured according to the Lpdu to be processed.

ecution if a wrong buffer configuration is detected.c*[\(SRS\\_Fr\\_05024\)](#page-16-5)*

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05003,](#page-16-4) [SRS\\_Fr\\_05024\)](#page-16-5)*

tasks on FlexRay CC Fr\_CtrIdx:

Fr\_RxLPduStatusPtr.

6. Return E\_OK.

c*()*

Fr\_SlotAssignmentPtr This reference points to the memory location where the actual

E\_NOT\_OK: API call aborted due to errors.

required by the caller.

cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

**[SWS\_Fr\_00234]** dThe function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall ensure that the payload data is copied to Fr\_LSduPtr in the same byte order as it was received on the FlexRay

**[SWS\_Fr\_00604]** dIf stringent check is disabled by configuration parameter ([Fr-](#page-89-2)[RxStringentCheck](#page-89-2) is false), then received data is accepted if the SlotStatus shows a valid frame (vSS!ValidFrame). Otherwise FR\_NOT\_RECEIVED is written to

**[SWS\_Fr\_00603]** dIf stringent check is enabled by configuration parameter ([Fr-](#page-89-2)[RxStringentCheck](#page-89-2) is true), then received data is accepted only if the SlotStatus shows a valid frame (vSS!ValidFrame) and there was no single SlotStatus error bit set (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation). Otherwise FR\_NOT\_RECEIVED

**[SWS\_Fr\_00236]** dThe function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall ensure that

**[SWS\_Fr\_00237]** dThe function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall ensure that the function

**[SWS\_Fr\_00645]** dIf stringent length check is enabled by configuration parameter [\(](#page-89-3) [FrRxStringentLengthCheck](#page-89-3) is true), then received data is accepted only if the received payload length exactly matches the expected payload length as provided by configuration parameter FrIfLSduLength. Otherwise FR\_NOT\_RECEIVED is written

**[SWS\_Fr\_00239]** dThe function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall ensure that the number of payload bytes copied to Fr\_LsduPtr, and therefore the payload length stored to Fr\_LSduLengthPtr are limited both by the received payload length as well as by the

• the partly reception of large FlexRay frames (e.g., enables local resource opti-

• the reception of short FlexRay frames. (e.g., frames with dynamic payload

<span id="page-52-0"></span>**[SWS\_Fr\_00232]** dIf the function [Fr\\_ReceiveRxLPdu](#page-50-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

<span id="page-52-1"></span>**[SWS\_Fr\_00605]** dIf the optional configuration parameter FrIfDemFT-SlotStatusRef exists and a single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus() (FR\_E\_LPDU\_SLOTSTATUS,

53 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

to Fr\_RxLPduStatusPtr and 0 is written to Fr\_LSduLengthPtr .c*()*

configuration parameter FrIfLSduLength configured in the FrIf.

mizations, support for transparent frame extensions).

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

DEM\_EVENT\_STATUS\_FAILED).c*()*

is written to Fr\_RxLPduStatusPtr and 0 is written to Fr\_LsduLengthPtr.c*()*

bus. (first byte = lowest address, last byte = highest address).c*()*

Fr\_RxLPduStatusPtr and 0 is written to Fr\_LSduLengthPtr.c*()*

FR\_RECEIVED is returned only for non-Nullframes.c*()*

returns FR\_RECEIVED only once per received frame.c*()*

This enables

c*()*

length).

<span id="page-53-0"></span>**[SWS\_Fr\_00627]** dIf the optional configuration parameter FrIfDemFTSlot-StatusRef exists and no single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus() (FR\_E\_LPDU\_SLOTSTATUS,

**[SWS\_Fr\_00628]** dDem\_SetEventStatus() shall only be called if the optional con-

**[SWS\_Fr\_00226]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_ReceiveRxLPdu](#page-50-2)() is called before the successful initialization of Fr, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the development error

**[SWS\_Fr\_00227]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the de-

**[SWS\_Fr\_00228]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the de-

**[SWS\_Fr\_00229]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall check whether the parameter Fr\_LsduPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduPtr is a NULL pointer, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

**[SWS\_Fr\_00230]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall check whether the parameter Fr\_RxLPduStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_RxLPduStatusPtr is a NULL pointer, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the development

**[SWS\_Fr\_00231]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall check whether the parameter Fr\_LsduLengthPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduLengthPtr is a NULL pointer, then the function [Fr\\_ReceiveRxLPdu](#page-50-2)() shall raise the development

54 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

figuration parameter FrIfDemFTSlotStatusRef exists.c*()*

DEM\_EVENT\_STATUS\_PASSED).c*()*

velopment error FR\_E\_INV\_CTRL\_IDX.c*()*

velopment error FR\_E\_INV\_LPDU\_IDX.c*()*

error FR\_E\_PARAM\_POINTER.c*()*

error FR\_E\_PARAM\_POINTER.c*()*

FR\_E\_INIT\_FAILED.c*()*

<span id="page-54-0"></span>**8.4.14 Fr\_CheckTxLPduStatus**

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05003,](#page-16-4) [SRS\\_Fr\\_05024\)](#page-16-5)*

ing tasks on FlexRay CC Fr\_CtrIdx:

Fr\_SlotAssignment.

whether a transmission resource is empty or not.

*Sync/Async* Synchronous

*Service Name* Fr\_CheckTxLPduStatus

)

*Reentrancy* Non Reentrant for the same device

*Description* Checks the transmit status of the LSdu.

<span id="page-54-1"></span>**[SWS\_Fr\_00094] Definition of API function Fr\_CheckTxLPduStatus** d

<span id="page-54-2"></span>[Fr\\_TxLPduStatusType\\*](#page-33-2) Fr\_TxLPduStatusPtr, [Fr\\_SlotAssignmentType\\*](#page-34-6) Fr\_SlotAssignmentPtr

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Parameters (out)* Fr\_TxLPduStatusPtr This reference is used to store the transmit status of the LPdu

**[SWS\_Fr\_00244]** dThe function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall perform the follow-

1. Figure out the physical resource (e.g., a buffer) mapped to the transmission of

2. Check whether the transmission resource as figured in bullet 1 is pending for transmission[3](#page-54-3) and if a TX conflict (vss!TxConflict) occurred for this resource.

3. If [FrExtendedLPduReporting](#page-88-0) is enabled and Fr\_SlotAssignment is not a NULL pointer, copy cycle and slot ID of the checked frame to

4. If a transmission request is pending, then store the status

5. If no transmission request is pending and no TX conflict occurred, then store the

6. If no transmission request is pending and a TX conflict occurred, then store the

<span id="page-54-3"></span><sup>3</sup>The returned status does not check whether a transmission has been really performed, but returns

55 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

status FR\_TRANSMITTED\_CONFLICT to Fr\_TxLPduStatusPtr.

*Return value* Std\_ReturnType\* E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_CheckTxLPduStatus](#page-54-2)(): None.

the FlexRay frame identified by Fr\_LpduIdx.

FR\_NOT\_TRANSMITTED to Fr\_TxLPduStatusPtr.

status FR\_TRANSMITTED to Fr\_TxLPduStatusPtr.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

required by the caller.

Fr\_SlotAssignmentPtr This reference points to the memory location where the actual

E\_NOT\_OK: API call aborted due to errors.

cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

*Syntax* Std\_ReturnType\* Fr\_CheckTxLPduStatus ( uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx,

<span id="page-55-0"></span>**[SWS\_Fr\_00243]** dIf the function [Fr\\_CheckTxLPduStatus](#page-54-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

<span id="page-55-1"></span>**[SWS\_Fr\_00606]** dIf the optional configuration parameter FrIfDemFT-SlotStatusRef exists and a single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus() (FR\_E\_LPDU\_SLOTSTATUS,

<span id="page-55-2"></span>**[SWS\_Fr\_00629]** dIf the optional configuration parameter FrIfDemFTSlot-StatusRef exists and no single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus() (FR\_E\_LPDU\_SLOTSTATUS,

**[SWS\_Fr\_00630]** dDem\_SetEventStatus() shall be called only if the optional con-

**[SWS\_Fr\_00240]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_CheckTxLPduStatus](#page-54-2)() is called before the successful initialization of Fr, then the function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall raise the development error

**[SWS\_Fr\_00241]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_CheckTxLPduSta-](#page-54-2)

**[SWS\_Fr\_00242]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_CheckTxLPduSta-](#page-54-2)

**[SWS\_Fr\_00343]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall check whether the parameter Fr\_TxLPduStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_TxLPduStatusPtr is a NULL pointer, then the function [Fr\\_CheckTxLPduStatus](#page-54-2)() shall raise the develop-

56 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

figuration parameter FrIfDemFTSlotStatusRef exists.c*()*

[tus](#page-54-2)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

[tus](#page-54-2)() shall raise the development error FR\_E\_INV\_LPDU\_IDX.c*()*

7. Return E\_OK.

DEM\_EVENT\_STATUS\_FAILED).c*()*

DEM\_EVENT\_STATUS\_PASSED).c*()*

ment error FR\_E\_PARAM\_POINTER.c*()*

FR\_E\_INIT\_FAILED.c*()*

c*()*

<span id="page-56-1"></span>**8.4.15 Fr\_PrepareLPdu**

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

reconfiguration feature[4](#page-56-4)

3. Return E\_OK.

assignment of the related LPdu.

c*()*

<span id="page-56-4"></span>4

c*[\(SRS\\_Fr\\_05106\)](#page-17-7)*

*Sync/Async* Synchronous

*Description* Prepares a LPdu.

*Service Name* Fr\_PrepareLPdu

<span id="page-56-2"></span>**[SWS\_Fr\_00107] Definition of API function Fr\_PrepareLPdu** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_PrepareLPdu](#page-56-0)(): None.

FlexRay frame identified by Fr\_LpduIdx.

.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

**[SWS\_Fr\_00249]** dThe function [Fr\\_PrepareLPdu](#page-56-0)() shall perform the following tasks

1. Figure out the physical resource (e.g., a buffer) mapped to the processing of the

2. Configure the physical resource (a buffer) appropriate for Fr\_LpduIdx operation (SlotId, Cycle filter, payload length, header CRC, etc.) if the MCG uses the

**[SWS\_Fr\_00250]** dThe function [Fr\\_PrepareLPdu](#page-56-0)() shall be pre compile time config-

<span id="page-56-3"></span>**[SWS\_Fr\_00248]** dIf the function [Fr\\_PrepareLPdu](#page-56-0)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

If the MCG decides to save message buffers using message buffer reconfiguration it assigns two different LPdus ( A and B) a single message buffer X. Each LPdu is linked to a (different) FrameTriggering configuration which contains the slot/cycle/channel assignment. Depending whether LPdu A or B is passed to [Fr\\_PrepareLPdu](#page-56-0)(), the message buffer X is configured according to the slot/cycle/channel

57 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

urable On/Off by the configuration parameter: [FrPrepareLPduSupport](#page-89-0).c*()*

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

E\_NOT\_OK: API call aborted due to errors.

<span id="page-56-0"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

*Syntax* Std\_ReturnType Fr\_PrepareLPdu (

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_Fr\_00245]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_PrepareLPdu](#page-56-0)() is called before the successful initialization of Fr, then the function [Fr\\_PrepareLPdu](#page-56-0)() shall raise the development error

**[SWS\_Fr\_00246]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_PrepareLPdu](#page-56-0)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_PrepareLPdu](#page-56-0)() shall raise the develop-

**[SWS\_Fr\_00247]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_PrepareLPdu](#page-56-0)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_PrepareLPdu](#page-56-0)() shall raise the develop-

> Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver. Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame Fr\_FrameId FlexRay Frame ID the FrIf\_LPdu shall be configured to. Fr\_ChnlIdx FlexRay Channel the FrIf\_LPdu shall be configured to. Fr\_CycleRepetition Cycle Repetition part of the cycle filter mechanism FrIf\_LPdu shall be configured to.

Fr\_CycleOffset Cycle Offset part of the cycle filter mechanism FrIf\_LPdu shall be

E\_NOT\_OK: API call aborted due to errors.

Fr\_PayloadLength Payloadlength in units of bytes the FrIf\_LPduIdx shall be

configured to.

configured to.

5

58 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_HeaderCRC Header CRC the FrIf\_LPdu shall be configured to.

<span id="page-57-1"></span>**[SWS\_Fr\_00524] Definition of API function Fr\_ReconfigLPdu** d

[Fr\\_ChannelType](#page-34-5) Fr\_ChnlIdx, uint8 Fr\_CycleRepetition, uint8 Fr\_CycleOffset, uint8 Fr\_PayloadLength, uint16 Fr\_HeaderCRC

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

<span id="page-57-2"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx, uint16 Fr\_FrameId,

*Syntax* Std\_ReturnType Fr\_ReconfigLPdu (

)

*Reentrancy* Non Reentrant for the same device

FR\_E\_INIT\_FAILED.c*()*

ment error FR\_E\_INV\_CTRL\_IDX.c*()*

ment error FR\_E\_INV\_LPDU\_IDX.c*()*

<span id="page-57-0"></span>**8.4.16 Fr\_ReconfigLPdu**

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* Fr\_ReconfigLPdu

4 *Description* Reconfigures a given LPdu according to the parameters (FrameId, Channel, CycleRepetition, CycleOffset, PayloadLength, HeaderCRC) at runtime.

**[SWS\_Fr\_00525]** dThe function [Fr\\_ReconfigLPdu](#page-57-2)() shall perform the following

• Figure out the physical resource (e.g., a buffer) mapped to the processing of the

• Configure the physical resource (a buffer) according to the parameters given at the API. The Lpdu direction is statically associated with the Lpdu and cannot be

**[SWS\_Fr\_00526]** dWhether an Lpdu is dynamically reconfigurable is determined via the configuration parameter FrIfReconfigurable which is a property of the FrI-

**[SWS\_Fr\_00527]** dSince FlexRay supports only even number of bytes as payload length, the parameter Fr\_PayloadLength must be internally rounded to the next

**[SWS\_Fr\_00528]** dThe function [Fr\\_ReconfigLPdu](#page-57-2)() shall be pre compile time con-

<span id="page-58-0"></span>**[SWS\_Fr\_00529]** dIf the function [Fr\\_ReconfigLPdu](#page-57-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00530]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_ReconfigLPdu](#page-57-2)() is called before the successful initialization of Fr, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall raise the development error

**[SWS\_Fr\_00531]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall raise the devel-

**[SWS\_Fr\_00532]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall raise the devel-

59 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

figurable On/Off by the configuration parameter: [FrReconfigLPduSupport](#page-89-1).c*()*

CC precondition for the function [Fr\\_ReconfigLPdu](#page-57-2)(): None.

FlexRay frame as identified by Fr\_LpduIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

changed by this service.

higher even number if it is odd.c*()*

FR\_E\_INIT\_FAILED.c*()*

opment error FR\_E\_INV\_CTRL\_IDX.c*()*

opment error FR\_E\_INV\_LPDU\_IDX.c*()*

fLPdu configuration parameter container.c*()*

• Return E\_OK.

c*()*

c*[\(SRS\\_Fr\\_05059\)](#page-16-13)*

for parameter Fr\_CycleRepetition are 1, 2, 4, 5,

**[SWS\_Fr\_00533]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the validity of the parameter Fr\_ChnlIdx. If Fr\_ChnlIdx is invalid, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall raise the devel-

**[SWS\_Fr\_00534]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the validity of the parameter Fr\_CycleRepetition. If Fr\_CycleRepetition is invalid, then the function [Fr\\_Re-](#page-57-2)

**[SWS\_Fr\_00536]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the parameter Fr\_CycleOffset for being valid. If Fr\_CycleOffset is invalid, then the function [Fr\\_ReconfigLPdu](#page-57-2)()

**[SWS\_Fr\_00537]** dValid values for parameter Fr\_CycleOffset are 0 to (

**[SWS\_Fr\_00538]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the validity of the parameter Fr\_PayloadLength. If Fr\_PayloadLength is invalid, then the function [Fr\\_Re-](#page-57-2)

**[SWS\_Fr\_00634]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall check the parameter Fr\_HeaderCRC for being

5

<span id="page-59-3"></span><sup>5</sup>For FlexRay Controllers compliant to [\[2\]](#page-12-4) only cycle repetition values 1, 2, 4, 8, 16, 32 and 64 shall

<span id="page-59-4"></span><sup>6</sup>This does not mean that the CRC shall be recalculated. Instead the CRC shall be checked whether

60 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

. If Fr\_HeaderCRC is invalid, then the function [Fr\\_ReconfigLPdu](#page-57-2)() shall raise

[configLPdu](#page-57-2)() shall raise the development error FR\_E\_INV\_LENGTH.c*()*

<span id="page-59-1"></span>**[SWS\_Fr\_00539] Definition of API function Fr\_DisableLPdu** d

<span id="page-59-2"></span>uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

[configLPdu](#page-57-2)() shall raise the development error FR\_E\_INV\_CYCLE.c*()*

shall raise the development error FR\_E\_INV\_CYCLE.c*()*

the development error FR\_E\_INV\_HEADERCRC.c*()*

*Syntax* Std\_ReturnType Fr\_DisableLPdu (

)

*Reentrancy* Non Reentrant for the same device

it fits in the allowed value range (0 - 2047) or not.

opment error FR\_E\_INV\_CHNL\_IDX.c*()*

**[SWS\_Fr\_00535]** dValid values[5](#page-59-3)

Fr\_CycleRepetition - 1).c*()*

<span id="page-59-0"></span>**8.4.17 Fr\_DisableLPdu**

*Service ID [hex]* 0x26

be supported.

*Sync/Async* Synchronous

*Service Name* Fr\_DisableLPdu

valid[6](#page-59-4)

8, 10, 16, 20, 32, 40, 50 and 64.c*()*

4 *Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

**[SWS\_Fr\_00540]** dThe function [Fr\\_DisableLPdu](#page-59-2)() shall perform the following tasks

1. Figure out the physical resource (e.g., a buffer) mapped to the processing of the

2. Configure the physical resource (a buffer) in a way that it doesn't take part in the

**[SWS\_Fr\_00541]** dOnly Lpdus that can be dynamically reconfigured can be disabled

**[SWS\_Fr\_00542]** dThe function [Fr\\_DisableLPdu](#page-59-2)() shall be pre compile time config-

<span id="page-60-0"></span>**[SWS\_Fr\_00543]** dIf the function [Fr\\_DisableLPdu](#page-59-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00544]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_DisableLPdu](#page-59-2)() is called before the successful initialization of Fr, then the function [Fr\\_DisableLPdu](#page-59-2)() shall raise the development error

**[SWS\_Fr\_00545]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_DisableLPdu](#page-59-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_DisableLPdu](#page-59-2)() shall raise the develop-

**[SWS\_Fr\_00546]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_DisableLPdu](#page-59-2)() shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function [Fr\\_DisableLPdu](#page-59-2)() shall raise the develop-

61 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

urable On/Off by the configuration parameter: [FrDisableLPduSupport](#page-87-0).c*()*

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_DisableLPdu](#page-59-2)(): None.

FlexRay frame identified by Fr\_LpduIdx.

transmission/reception process.

by this service (see [Fr\\_ReconfigLPdu](#page-57-2)()).c*()*

FR\_E\_INIT\_FAILED and return E\_NOT\_OK.c*()*

ment error FR\_E\_INV\_CTRL\_IDX.c*()*

ment error FR\_E\_INV\_LPDU\_IDX.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

*Description* Disables the hardware resource of a LPdu for transmission/reception.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

3. Return E\_OK.

c*()*

c*[\(SRS\\_Fr\\_05059\)](#page-16-13)*

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

E\_NOT\_OK: API call aborted due to errors.

<span id="page-61-0"></span>**8.4.18 Fr\_GetGlobalTime**

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

around at the time-boundary).c*()*

c*[\(SRS\\_Fr\\_05019\)](#page-16-15)*

2. Return E\_OK.

c*()*

*Parameters (out)*

*Sync/Async* Synchronous

*Service Name* Fr\_GetGlobalTime

<span id="page-61-1"></span>**[SWS\_Fr\_00042] Definition of API function Fr\_GetGlobalTime** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

shall be stored.

Important Note: Fr\_GetGlobalTime may be called within an exclusive area.

Note: The Fr module's environment shall only call [Fr\\_GetGlobalTime](#page-61-4)() if the CC

**[SWS\_Fr\_00256]** dThe function [Fr\\_GetGlobalTime](#page-61-4)() shall perform the following

1. Read the current global FlexRay time and write it to the output parameters

**[SWS\_Fr\_00257]** dThe function [Fr\\_GetGlobalTime](#page-61-4)() shall ensure that the time information is consistent and valid. This means that the values returned of both parameters (Fr\_CyclePtr and Fr\_MacrotickPtr) must be taken from a single point in time. The resulting global time shall always strictly increase over time (until it wraps

<span id="page-61-2"></span>**[SWS\_Fr\_00044]** dThe function [Fr\\_GetGlobalTime](#page-61-4)() shall ensure that the time information is valid and up to date (synchronized CC), - otherwise the output parameters

<span id="page-61-3"></span>**[SWS\_Fr\_00255]** dIf the function [Fr\\_GetGlobalTime](#page-61-4)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

62 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_CyclePtr Address where the current FlexRay communication cycle value

E\_NOT\_OK: API call aborted due to errors.

Fr\_MacroTickPtr Address where the current macrotick value shall be stored.

*Syntax* Std\_ReturnType Fr\_GetGlobalTime (

)

*Reentrancy* Non Reentrant for the same device

*Description* Gets the current global FlexRay time.

Fr\_CtrlIdx is synchronous to FlexRay global time.

Fr\_CyclePtr and Fr\_MacrotickPtr.

shall not be written and E\_NOT\_OK returned.c*[\(SRS\\_Fr\\_05072\)](#page-17-8)*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

<span id="page-61-4"></span>uint8 Fr\_CtrlIdx, uint8\* Fr\_CyclePtr, uint16\* Fr\_MacroTickPtr

**[SWS\_Fr\_00251]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetGlobalTime](#page-61-4)() is called before the successful initialization of Fr, then the function [Fr\\_GetGlobalTime](#page-61-4)() shall raise the development error

**[SWS\_Fr\_00252]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetGlobalTime](#page-61-4)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetGlobalTime](#page-61-4)() shall raise the de-

**[SWS\_Fr\_00253]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetGlobalTime](#page-61-4)() shall check whether the parameter Fr\_CyclePtr is a NULL pointer (NULL\_PTR). If Fr\_CyclePtr is a NULL pointer, the function [Fr\\_-](#page-61-4) [GetGlobalTime](#page-61-4)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

**[SWS\_Fr\_00254]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetGlobalTime](#page-61-4)() shall check whether the parameter Fr\_MacroTickPtr is a NULL pointer (NULL\_PTR). If Fr\_MacroTickPtr is a NULL pointer, the function [Fr\\_GetGlobalTime](#page-61-4)() shall raise the development error

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Parameters (out)* Fr\_NmVectorPtr Address where the NmVector of the last communication cycle

Note: The Fr module's environment shall only call the function [Fr\\_GetNmVector](#page-62-1)()

Note: The NM-Vector will be updated at a defined point in time (see [\[1\]](#page-12-3)). At this point of time the service [Fr\\_GetNmVector](#page-62-1)() shall not be called, in order to ensure a consistent

63 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

shall be stored.

E\_NOT\_OK: API call aborted due to errors.

**[SWS\_Fr\_00113] Definition of API function Fr\_GetNmVector** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

when the CC Fr\_CtrlIdx is synchronous to FlexRay global time.

*Description* Gets the network management vector of the last communication cycle.

<span id="page-62-1"></span>uint8 Fr\_CtrlIdx, uint8\* Fr\_NmVectorPtr

FR\_E\_INIT\_FAILED.c*()*

FR\_E\_PARAM\_POINTER.c*()*

<span id="page-62-0"></span>**8.4.19 Fr\_GetNmVector**

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* Fr.h

NM-Vector value.

c*()*

*Sync/Async* Synchronous

*Service Name* Fr\_GetNmVector

*Syntax* Std\_ReturnType Fr\_GetNmVector (

)

*Reentrancy* Non Reentrant for the same device

velopment error FR\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Fr\_00262]** dThe function [Fr\\_GetNmVector](#page-62-1)() shall perform the following tasks

1. Read the current accrued network management vector out of the FlexRay CC and then write it to the output parameter Fr\_NmVectorPtr. The number of bytes written to the output parameter is constant and is known at configuration time (FrIf configuration parameter FrIfGNetworkManagementVectorLength).

**[SWS\_Fr\_00263]** dThe function [Fr\\_GetNmVector](#page-62-1)() shall ensure that the FlexRay CC is synchronous to global time when the data is read - otherwise the output parameters

**[SWS\_Fr\_00264]** dThe function [Fr\\_GetNmVector](#page-62-1)() shall ensure that the payload data is copied to Fr\_NmVectorPtr in the same byte order as they were received

<span id="page-63-0"></span>**[SWS\_Fr\_00261]** dIf the function [Fr\\_GetNmVector](#page-62-1)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00258]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetNmVector](#page-62-1)() is called before the successful initialization of Fr, then the function [Fr\\_GetNmVector](#page-62-1)() shall raise the development error

**[SWS\_Fr\_00259]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetNmVector](#page-62-1)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetNmVector](#page-62-1)() shall raise the develop-

**[SWS\_Fr\_00260]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetNmVector](#page-62-1)() shall check whether the parameter Fr\_NmVectorPtr is a NULL pointer (NULL\_PTR). If Fr\_NmVectorPtr is a NULL pointer, then the function [Fr\\_GetNmVector](#page-62-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

64 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

on the FlexRay bus. (first byte = lowest address, last byte = highest address).c*()*

on FlexRay CC Fr\_CtrIdx:

shall not be written and E\_NOT\_OK returned.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

ment error FR\_E\_INV\_CTRL\_IDX.c*()*

c*()*

Address where the number of startup frames seen within the last

even/odd cycle pair shall be stored.

E\_NOT\_OK: API call aborted due to errors.

<span id="page-64-0"></span>**8.4.20 Fr\_GetNumOfStartupFrames**

*Service Name* Fr\_GetNumOfStartupFrames

)

*Reentrancy* Non Reentrant for the same device

[12] for details.

following tasks on FlexRay CC Fr\_CtrIdx:

*Parameters (out)* Fr\_NumOfStartupFrames Ptr

*Service ID [hex]* 0x27

*Parameters (inout)* None

*Available via* Fr.h

2. Return E\_OK.

sume 2 startup frames available.c*()*

c*()* [7](#page-64-2)

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Fr\_GetNumOfStartupFrames ( uint8 Fr\_CtrlIdx,

**[SWS\_Fr\_00547] Definition of API function Fr\_GetNumOfStartupFrames** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Description* Gets the current number of startup frames seen on the cluster. See variable vStartupPairs of

Note: The Fr module's environment shall only call [Fr\\_GetNumOfStartupFrames](#page-64-3)() if

**[SWS\_Fr\_00549]** dThe function [Fr\\_GetNumOfStartupFrames](#page-64-3)() shall perform the

1. Read the number of aligned startup frame pairs received or transmitted during the previous double cycle, aggregated across both channels and write it to the

<span id="page-64-4"></span>**[SWS\_Fr\_00550]** dIf the hardware doesn't support accumulating the number of startupframes, (FlexRay 2.1 Rev A compliant hardware), then the driver shall always as-

**[SWS\_Fr\_00551]** dThe function [Fr\\_GetNumOfStartupFrames](#page-64-3)() shall ensure that the information is valid and up to date (synchronized CC) - otherwise the output pa-

<span id="page-64-1"></span>**[SWS\_Fr\_00552]** dIf the function [Fr\\_GetNumOfStartupFrames](#page-64-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

<span id="page-64-2"></span><sup>7</sup>FlexRay 2.1 Rev A compliant controllers do not support vStartupPairs. See [\[SWS\\_Fr\\_00550\]](#page-64-4)

65 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-64-3"></span>uint8\* Fr\_NumOfStartupFramesPtr

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

the CC Fr\_CtrlIdx is synchronous to FlexRay global time.

output parameter Fr\_NumOfStartupFramesPtr.

rameters shall not be written and E\_NOT\_OK returned.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

for FlexRay 2.1 Rev A controllers implementation constraints.

**[SWS\_Fr\_00553]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetNumOfStartupFrames](#page-64-3)() is called before the successful initialization of Fr, then the function [Fr\\_GetNumOfStartupFrames](#page-64-3)() shall raise the devel-

**[SWS\_Fr\_00554]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetNumOfStartupFrames](#page-64-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetNumOfStar-](#page-64-3)

**[SWS\_Fr\_00555]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetNumOfStartupFrames](#page-64-3)() shall check whether the parameter Fr\_NumOfStartupFramesPtr is a NULL pointer (NULL\_PTR). If Fr\_NumOfStartupFramesPtr is a NULL pointer, then the function [Fr\\_GetNumOf-](#page-64-3)[StartupFrames](#page-64-3)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

[tupFrames](#page-64-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Fr\_00556] Definition of API function Fr\_GetChannelStatus** d

<span id="page-65-1"></span>uint16\* Fr\_ChannelAStatusPtr, uint16\* Fr\_ChannelBStatusPtr

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

stored.

stored.

Note: The Fr module's environment shall only call [Fr\\_GetChannelStatus](#page-65-1)() if the CC

**[SWS\_Fr\_00558]** dThe function [Fr\\_GetChannelStatus](#page-65-1)() shall perform the following

1. Read the aggregated channel status, NIT status, symbol window status and write it to the output parameter Fr\_ChannelAStatusPtr/ Fr\_ChannelBStatusPtr. The value of \*Fr\_ChannelAStatusPtr/

66 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_ChannelAStatusPtr Address where the bitcoded channel A status information shall be

Fr\_ChannelBStatusPtr Address where the bitcoded channel B status information shall be

E\_NOT\_OK: API call aborted due to errors.

*Syntax* Std\_ReturnType Fr\_GetChannelStatus ( uint8 Fr\_CtrlIdx,

opment error FR\_E\_INIT\_FAILED.c*()*

<span id="page-65-0"></span>**8.4.21 Fr\_GetChannelStatus**

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

*Parameters (out)*

c*()*

*Sync/Async* Synchronous

*Service Name* Fr\_GetChannelStatus

)

*Reentrancy* Non Reentrant for the same device

*Description* Gets the channel status information.

Fr\_CtrlIdx is synchronous to FlexRay global time.

\*Fr\_ChannelBStatusPtr is bitcoded with the following meaning (Bit 0 =

**Bit 0** Channel A/B aggregated channel status vSS!ValidFrame

**Bit 1** Channel A/B aggregated channel status vSS!SyntaxError

**Bit 2** Channel A/B aggregated channel status vSS!ContentError

**Bit 4** Channel A/B aggregated channel status vSS!Bviolation

**Bit 5** Channel A/B aggregated channel status vSS!TxConflict

**Bit 8** Channel A/B symbol window status data vSS!ValidMTS

**Bit 9** Channel A/B symbol window status data vSS!SyntaxError

**Bit 10** Channel A/B symbol window status data vSS!Bviolation

**Bit 11** Channel A/B symbol window status data vSS!TxConflict

2. Reset the aggregated channel status information within the FlexRay controller.

**[SWS\_Fr\_00559]** dThe function [Fr\\_GetChannelStatus](#page-65-1)() shall ensure that the information is valid and up to date (synchronized CC) - otherwise the output parameters

<span id="page-66-0"></span>**[SWS\_Fr\_00560]** dIf the function [Fr\\_GetChannelStatus](#page-65-1)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00561]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetChannelStatus](#page-65-1)() is called before the successful initialization of Fr, then the function [Fr\\_GetChannelStatus](#page-65-1)() shall raise the development error

<span id="page-66-1"></span><sup>8</sup>Bit 5 and Bit 11 shall be set to 0 for FlexRay 2.1 compliant controllers, since vSS!TxConflict is not

67 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Bit 12** Channel A/B NIT status data vSS!SyntaxError

**Bit 13** Channel A/B NIT status data vSS!Bviolation

**Bit 3** Channel A/B aggregated channel status additional communication

LSB, Bit 15 = MSB)[8](#page-66-1)

**Bit 6** Not used (0)

**Bit 7** Not used (0)

**Bit 14** Not used (0)

**Bit 15** Not used (0)

shall not be written and E\_NOT\_OK returned.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

3. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

supported on this hardware.

c*()*

:

**[SWS\_Fr\_00562]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetChannelStatus](#page-65-1)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetChannelStatus](#page-65-1)()

**[SWS\_Fr\_00563]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetChannelStatus](#page-65-1)() shall check whether the parameter Fr\_ChannelAStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAStatusPtr is a NULL pointer, then the function [Fr\\_GetChan-](#page-65-1)

**[SWS\_Fr\_00607]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetChannelStatus](#page-65-1)() shall check whether the parameter Fr\_ChannelBStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBStatusPtr is a NULL pointer, then the function [Fr\\_GetChan-](#page-65-1)

[nelStatus](#page-65-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

[nelStatus](#page-65-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

**[SWS\_Fr\_00564] Definition of API function Fr\_GetClockCorrection** d

<span id="page-67-3"></span>sint16\* Fr\_RateCorrectionPtr, sint32\* Fr\_OffsetCorrectionPtr

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

OffsetCorrection of [12] for details.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Parameters (out)* Fr\_RateCorrectionPtr Address where the current rate correction value shall be stored.

*Description* Gets the current clock correction values. See variables vInterimRateCorrection and vInterim

**[SWS\_Fr\_00566]** dThe function [Fr\\_GetClockCorrection](#page-67-3)() shall perform the fol-

<span id="page-67-2"></span><span id="page-67-1"></span><sup>9</sup>vInterimRate Correction maps to vRateCorrection for FlexRay 2.1 compliant controllers, see [\[2\]](#page-12-4) <sup>10</sup>vInterimOffsetCorrection maps to vOffsetCorrection for FlexRay 2.1 compliant controllers, see [\[2\]](#page-12-4)

68 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_OffsetCorrectionPtr Address where the current offset correction value shall be stored.

E\_NOT\_OK: API call aborted due to errors.

*Syntax* Std\_ReturnType Fr\_GetClockCorrection ( uint8 Fr\_CtrlIdx,

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-67-0"></span>**8.4.22 Fr\_GetClockCorrection**

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Available via* Fr.h

c*()* [9](#page-67-1)[10](#page-67-2)

*Sync/Async* Synchronous

*Service Name* Fr\_GetClockCorrection

)

*Reentrancy* Non Reentrant for the same device

lowing tasks on FlexRay CC Fr\_CtrIdx:

1. Read the rate correction value (vInterimRateCorrection[11](#page-68-1)) and write it as signed integer to the output parameter Fr\_RateCorrectionPtr. Read the offset correction value (vInterimOffsetCorrection[12](#page-68-2)) and write it as signed integer to the

<span id="page-68-0"></span>**[SWS\_Fr\_00568]** dIf the function [Fr\\_GetClockCorrection](#page-67-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00569]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetClockCorrection](#page-67-3)() is called before the successful initialization of Fr, then the function [Fr\\_GetClockCorrection](#page-67-3)() shall raise the development error

**[SWS\_Fr\_00570]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetClockCorrection](#page-67-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetClockCorrec-](#page-67-3)

**[SWS\_Fr\_00571]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetClockCorrection](#page-67-3)() shall check whether the parameter Fr\_RateCorrectionPtr is a NULL pointer (NULL\_PTR). If Fr\_RateCorrectionPtr is a NULL pointer, then the function [Fr\\_GetClockCor-](#page-67-3)

**[SWS\_Fr\_00572]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetClockCorrection](#page-67-3)() shall check whether the parameter Fr\_OffsetCorrectionPtr is a NULL pointer (NULL\_PTR). If Fr\_OffsetCorrectionPtr is a NULL pointer, then the function [Fr\\_GetClock-](#page-67-3)

<span id="page-68-2"></span><span id="page-68-1"></span><sup>11</sup>vInterimRate Correction maps to vRateCorrection for FlexRay 2.1 compliant controllers, see [\[2\]](#page-12-4) <sup>12</sup>vInterimOffsetCorrection maps to vOffsetCorrection for FlexRay 2.1 compliant controllers, see [\[2\]](#page-12-4)

69 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

output parameter Fr\_OffsetCorrectionPtr

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

[tion](#page-67-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

[rection](#page-67-3)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

[Correction](#page-67-3)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

c*()*

<span id="page-69-0"></span>**8.4.23 Fr\_GetSyncFrameList**

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

Fr\_ChannelAEvenListPtr.

c*()*

*Parameters (out)*

*Sync/Async* Synchronous

*Service Name* Fr\_GetSyncFrameList

)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_GetSyncFrameList ( uint8 Fr\_CtrlIdx, uint8 Fr\_ListSize,

**[SWS\_Fr\_00573] Definition of API function Fr\_GetSyncFrameList** d

<span id="page-69-1"></span>uint16\* Fr\_ChannelAEvenListPtr, uint16\* Fr\_ChannelBEvenListPtr, uint16\* Fr\_ChannelAOddListPtr, uint16\* Fr\_ChannelBOddListPtr

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_ListSize Size of the arrays passed via parameters: Fr\_ChannelAEvenList

Fr\_ChannelAEvenListPtr Address the list of syncframes on channel A within the even

syncframe has been seen. Fr\_ChannelBEvenListPtr Address the list of syncframes on channel B within the even

syncframe has been seen. Fr\_ChannelAOddListPtr Address the list of syncframes on channel A within the odd

syncframe has been seen.

syncframe has been seen.

odd communication cycle. See variables vsSyncIdListA and vsSyncIdListB of [12] for details.

*Description* Gets a list of syncframes received or transmitted on channel A and channel B via the even and

**[SWS\_Fr\_00575]** dThe function [Fr\\_GetSyncFrameList](#page-69-1)() shall perform the following

1. Read the list of syncframes received in the last even communication cycle on channel A and write it as array to the memory location

70 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

E\_NOT\_OK: API call aborted due to errors.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

Fr\_ChannelBOddListPtr Address the list of syncframes on channel B within the odd

into those arrays than granted by this parameter.

Ptr Fr\_ChannelBEvenListPtr Fr\_ChannelAOddListPtr Fr\_Channel BOddListPtr. The service must ensure to not write more entries

communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

2. Read the list of syncframes received in the last even communication cycle on channel B and write it as array to the memory location

3. Read the list of syncframes received in the last odd communication cycle on channel A and write it as array to the memory location Fr\_ChannelAOddListPtr.

4. Read the list of syncframes received in the last odd communication cycle on channel B and write it as array to the memory location Fr\_ChannelBOddListPtr.

**[SWS\_Fr\_00576]** dThe size of the array written to Fr\_ChannelAEvenListPtr, Fr\_ChannelBEvenListPtr, Fr\_ChannelAOddListPtr and Fr\_ChannelBOddListPtr shall be limited to Fr\_ListSize (array elements 0

**[SWS\_Fr\_00577]** dUnused array elements shall be set to 0, indicating no valid sync

<span id="page-70-0"></span>**[SWS\_Fr\_00580]** dIf the function [Fr\\_GetSyncFrameList](#page-69-1)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00581]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetSyncFrameList](#page-69-1)() is called before the successful initialization of Fr, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall raise the development error

**[SWS\_Fr\_00582]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetSyncFrameList](#page-69-1)()

**[SWS\_Fr\_00667]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check the validity of the parameter Fr\_ListSize. If Fr\_ListSize is larger than 15, then the function [Fr\\_Get-](#page-69-1)[SyncFrameList](#page-69-1)() shall raise the development error FR\_E\_INV\_FRAMELIST\_SIZE.c

**[SWS\_Fr\_00583]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check whether the parameter Fr\_ChannelAEvenListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAEvenListPtr is a NULL pointer, then the function [Fr\\_Get-](#page-69-1)[SyncFrameList](#page-69-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c

71 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**[SWS\_Fr\_00578]** dA maximum number of 15 syncframes shall be supported.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

Fr\_ChannelBEvenListPtr.

5. Return E\_OK.

to (Fr\_ListSize - 1)).c*()*

FR\_E\_INIT\_FAILED.c*()*

c*()*

frame.c*()*

*()*

*()*

**[SWS\_Fr\_00584]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check whether the parameter Fr\_ChannelBEvenListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBEvenListPtr is a NULL pointer, then the function [Fr\\_Get-](#page-69-1)[SyncFrameList](#page-69-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c

**[SWS\_Fr\_00585]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check whether the parameter Fr\_ChannelAOddListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAOddListPtr is a NULL pointer, then the function [Fr\\_Get-](#page-69-1)[SyncFrameList](#page-69-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c

**[SWS\_Fr\_00586]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetSyncFrameList](#page-69-1)() shall check whether the parameter Fr\_ChannelBOddListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBOddListPtr is a NULL pointer, then the function [Fr\\_Get-](#page-69-1)[SyncFrameList](#page-69-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c

**[SWS\_Fr\_00587] Definition of API function Fr\_GetWakeupRxStatus** d

<span id="page-71-1"></span>uint8\* Fr\_WakeupRxStatusPtr

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Gets the wakeup received information from the FlexRay controller.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Parameters (out)* Fr\_WakeupRxStatusPtr Address where bitcoded wakeup reception status shall be stored.

**[SWS\_Fr\_00588]** dThe function [Fr\\_GetWakeupRxStatus](#page-71-1)() shall perform the follow-

1. Read the wakeup pattern received indicators for channel A and channel B and write it to the output parameter Fr\_WakeupRxStatusPtr. The value of

72 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Bit 0: Wakeup received on channel A indicator Bit 1: Wakeup

received on channel B indicator Bit 2-7: Unused

E\_NOT\_OK: API call aborted due to errors.

*()*

*()*

*()*

<span id="page-71-0"></span>**8.4.24 Fr\_GetWakeupRxStatus**

*Service ID [hex]* 0x2b

*Parameters (inout)* None

*Available via* Fr.h

ing tasks on FlexRay CC Fr\_CtrIdx:

c*()*

*Sync/Async* Synchronous

*Service Name* Fr\_GetWakeupRxStatus

)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_GetWakeupRxStatus ( uint8 Fr\_CtrlIdx,

\*Fr\_WakeupRxStatusPtr is bitcoded with the following meaning (Bit 0 = LSB,

2. Reset the wakeup received indication status information within the FlexRay con-

<span id="page-72-0"></span>**[SWS\_Fr\_00589]** dIf the function [Fr\\_GetWakeupRxStatus](#page-71-1)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00590]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetWakeupRxStatus](#page-71-1)() is called before the successful initialization of Fr, then the function [Fr\\_GetWakeupRxStatus](#page-71-1)() shall raise the development error

**[SWS\_Fr\_00591]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetWakeupRxStatus](#page-71-1)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetWakeupRxSta-](#page-71-1)

**[SWS\_Fr\_00592]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetWakeupRxStatus](#page-71-1)() shall check whether the parameter Fr\_WakeupRxStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_WakeupRxStatusPtr is a NULL pointer, then the function [Fr\\_GetWake-](#page-71-1)

73 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[upRxStatus](#page-71-1)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

[tus](#page-71-1)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

**Bit 0** Wakeup pattern received on channel A (1), otherwise (0)

**Bit 1** Wakeup pattern received on channel B (1), otherwise (0)

Bit 7 = MSB):

**Bit 2** Not used (always 0)

**Bit 3** Not used (always 0)

**Bit 4** Not used (always 0)

**Bit 5** Not used (always 0)

**Bit 6** Not used (always 0)

**Bit 7** Not used (always 0)

troller.

c*()*

3. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

<span id="page-73-0"></span>**8.4.25 Fr\_SetAbsoluteTimer**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05044\)](#page-16-16)*

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

activation).

tasks:

c*()*

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* Fr\_SetAbsoluteTimer

<span id="page-73-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Description* Sets the absolute FlexRay timer.

eters Fr\_Cycle and Fr\_Offset.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

<span id="page-73-1"></span>**[SWS\_Fr\_00033] Definition of API function Fr\_SetAbsoluteTimer** d

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver. Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

Fr\_Offset Offset within cycle Fr\_Cycle in units of macrotick the timer shall

E\_NOT\_OK: API call aborted due to errors.

Fr\_Cycle Absolute cycle the timer shall elapse in.

elapse at.

Note: The Fr module's environment shall only call [Fr\\_SetAbsoluteTimer](#page-73-3)() when the CC Fr\_CtrlIdx is synchronous to FlexRay global time (at the moment of timer

**[SWS\_Fr\_00273]** dThe function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall perform the following

1. Program the absolute FlexRay timer Fr\_AbsTimerIdx according to the param-

<span id="page-73-2"></span>**[SWS\_Fr\_00272]** dIf the function [Fr\\_SetAbsoluteTimer](#page-73-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00267]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_SetAbsoluteTimer](#page-73-3)() is called before the successful initialization of Fr, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall raise the development error

**[SWS\_Fr\_00268]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall check the validity of the parameter

74 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

*Syntax* Std\_ReturnType Fr\_SetAbsoluteTimer ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx, uint8 Fr\_Cycle, uint16 Fr\_Offset

Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)()

**[SWS\_Fr\_00269]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_SetAbso-](#page-73-3)

**[SWS\_Fr\_00270]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall check the validity of the parameter Fr\_Cycle. If Fr\_Cycle is invalid, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall

**[SWS\_Fr\_00271]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall check the validity of the parameter Fr\_Offset. If Fr\_Offset is invalid, then the function [Fr\\_SetAbsoluteTimer](#page-73-3)()

**[SWS\_Fr\_00436]** dThe function [Fr\\_SetAbsoluteTimer](#page-73-3)() shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function [Fr\\_SetAbsolute-](#page-73-3)

[luteTimer](#page-73-3)() shall raise the development error FR\_E\_INV\_TIMER\_IDX.c*()*

shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

raise the development error FR\_E\_INV\_CYCLE.c*()*

<span id="page-74-0"></span>**8.4.26 Fr\_CancelAbsoluteTimer**

*Service Name* Fr\_CancelAbsoluteTimer

*Description* Stops an absolute timer.

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05044\)](#page-16-16)*

lowing tasks:

*Sync/Async* Synchronous

<span id="page-74-2"></span>)

*Reentrancy* Non Reentrant for the same device

shall raise the development error FR\_E\_INV\_OFFSET.c*()*

*Syntax* Std\_ReturnType Fr\_CancelAbsoluteTimer ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_CancelAbsoluteTimer](#page-74-2)(): None.

[Timer](#page-73-3)() shall raise the runtime error FR\_E\_INV\_POCSTATE.c*()*

<span id="page-74-1"></span>**[SWS\_Fr\_00095] Definition of API function Fr\_CancelAbsoluteTimer** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

**[SWS\_Fr\_00287]** dThe function [Fr\\_CancelAbsoluteTimer](#page-74-2)() shall perform the fol-

75 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

1. Stop the absolute timer Fr\_AbsTimerIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

<span id="page-75-2"></span>**[SWS\_Fr\_00286]** dIf the function [Fr\\_CancelAbsoluteTimer](#page-74-2)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00283]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_CancelAbsoluteTimer](#page-74-2)() is called before the successful initialization of Fr, then the function [Fr\\_CancelAbsoluteTimer](#page-74-2)() shall raise the development

**[SWS\_Fr\_00284]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CancelAbsoluteTimer](#page-74-2)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_CancelAbsolute-](#page-74-2)

**[SWS\_Fr\_00285]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_CancelAbsoluteTimer](#page-74-2)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_CancelAb-](#page-74-2)

[soluteTimer](#page-74-2)() shall raise the development error FR\_E\_INV\_TIMER\_IDX.c*()*

<span id="page-75-1"></span>**[SWS\_Fr\_00034] Definition of API function Fr\_EnableAbsoluteTimerIRQ** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

[Timer](#page-74-2)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

2. Return E\_OK.

error FR\_E\_INIT\_FAILED.c*()*

<span id="page-75-0"></span>**8.4.27 Fr\_EnableAbsoluteTimerIRQ**

*Service Name* Fr\_EnableAbsoluteTimerIRQ

<span id="page-75-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Description* Enables the interrupt line of an absolute timer.

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05125,](#page-17-9) [SRS\\_Fr\\_05046\)](#page-16-17)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Fr\_EnableAbsoluteTimerIRQ ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CC precondition for the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)(): None.

76 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

c*()*

**[SWS\_Fr\_00298]** dThe function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() shall perform the

<span id="page-76-2"></span>**[SWS\_Fr\_00297]** dIf the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00294]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() is called before the successful initialization of Fr, then the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() shall raise the

**[SWS\_Fr\_00295]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_EnableAbsolute-](#page-75-3)

**[SWS\_Fr\_00296]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_EnableAbsoluteTimerIRQ](#page-75-3)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_EnableAb](#page-75-3)[soluteTimerIRQ](#page-75-3)() shall raise the development error FR\_E\_INV\_TIMER\_IDX.c*()*

[TimerIRQ](#page-75-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-76-1"></span>**[SWS\_Fr\_00036] Definition of API function Fr\_AckAbsoluteTimerIRQ** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

77 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

1. Enable the interrupt line related to timer Fr\_AbsTimerIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

development error FR\_E\_INIT\_FAILED.c*()*

<span id="page-76-0"></span>**8.4.28 Fr\_AckAbsoluteTimerIRQ**

*Service Name* Fr\_AckAbsoluteTimerIRQ

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05125,](#page-17-9) [SRS\\_Fr\\_05048\)](#page-16-18)*

*Sync/Async* Synchronous

<span id="page-76-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType Fr\_AckAbsoluteTimerIRQ ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Resets the interrupt condition of an absolute timer.

following tasks:

c*()*

2. Return E\_OK.

CC precondition for the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)(): None.

1. Reset the interrupt condition of absolute timer Fr\_AbsTimerIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

lowing tasks:

c*()*

2. Return E\_OK.

error FR\_E\_INIT\_FAILED.c*()*

<span id="page-77-0"></span>**8.4.29 Fr\_DisableAbsoluteTimerIRQ**

*Service Name* Fr\_DisableAbsoluteTimerIRQ

<span id="page-77-3"></span>)

*Reentrancy* Non Reentrant for the same device

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Fr\_DisableAbsoluteTimerIRQ ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

**[SWS\_Fr\_00309]** dThe function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() shall perform the fol-

<span id="page-77-2"></span>**[SWS\_Fr\_00308]** dIf the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00305]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() is called before the successful initialization of Fr, then the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() shall raise the development

**[SWS\_Fr\_00306]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_AckAbsolute-](#page-76-3)

**[SWS\_Fr\_00307]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_AckAbsoluteTimerIRQ](#page-76-3)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_AckAbso-](#page-76-3)

[luteTimerIRQ](#page-76-3)() shall raise the development error FR\_E\_INV\_TIMER\_IDX.c*()*

<span id="page-77-1"></span>**[SWS\_Fr\_00035] Definition of API function Fr\_DisableAbsoluteTimerIRQ** d

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

5

78 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

[TimerIRQ](#page-76-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

4

**[SWS\_Fr\_00320]** dThe function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() shall perform

<span id="page-78-2"></span>**[SWS\_Fr\_00319]** dIf the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00316]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() is called before the successful initialization of Fr, then the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() shall raise the

**[SWS\_Fr\_00317]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_DisableAbsolute-](#page-77-3)

**[SWS\_Fr\_00318]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_DisableAb](#page-77-3)[soluteTimerIRQ](#page-77-3)() shall raise the development error FR\_E\_INV\_TIMER\_IDX.c*()*

<span id="page-78-1"></span>**[SWS\_Fr\_00108] Definition of API function Fr\_GetAbsoluteTimerIRQStatus** d

<span id="page-78-3"></span>5

79 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[TimerIRQ](#page-77-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

CC precondition for the function [Fr\\_DisableAbsoluteTimerIRQ](#page-77-3)(): None.

1. Disable the interrupt line related to absolute timer Fr\_AbsTimerIdx.

E\_NOT\_OK: API call aborted due to errors.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Disables the interrupt line of an absolute timer.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

development error FR\_E\_INIT\_FAILED.c*()*

<span id="page-78-0"></span>**8.4.30 Fr\_GetAbsoluteTimerIRQStatus**

*Service Name* Fr\_GetAbsoluteTimerIRQStatus

)

*Syntax* Std\_ReturnType Fr\_GetAbsoluteTimerIRQStatus ( uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx, boolean\* Fr\_IRQStatusPtr

*Available via* Fr.h

the following tasks:

2. Return E\_OK.

c*()*

c*[\(SRS\\_Fr\\_05125,](#page-17-9) [SRS\\_Fr\\_05047\)](#page-16-19)*

4

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

CC precondition for the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)(): None.

**[SWS\_Fr\_00332]** dThe function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall perform

1. Check whether the interrupt of absolute timer Fr\_AbsTimerIdx is pending. Write TRUE to output parameter Fr\_IRQStatusPtr in case the interrupt is pend-

<span id="page-79-0"></span>**[SWS\_Fr\_00331]** dIf the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00327]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() is called before the successful initialization of Fr, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall raise

**[SWS\_Fr\_00328]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_GetAbsolute-](#page-78-3)[TimerIRQStatus](#page-78-3)() shall raise the development error FR\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Fr\_00329]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall raise the development error

**[SWS\_Fr\_00330]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall check whether the parameter Fr\_IRQStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_IRQStatusPtr is a

80 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

*Parameters (out)* Fr\_IRQStatusPtr Address the output value is stored to. *Return value* Std\_ReturnType E\_OK: API call finished successfully.

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Available via* Fr.h

c*[\(SRS\\_Fr\\_05125\)](#page-17-9)*

the following tasks:

2. Return E\_OK.

FR\_E\_INV\_TIMER\_IDX.c*()*

c*()*

ing, FALSE otherwise.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant for the same device

*Description* Gets IRQ status of an absolute timer.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

the development error FR\_E\_INIT\_FAILED.c*()*

NULL pointer, then the function [Fr\\_GetAbsoluteTimerIRQStatus](#page-78-3)() shall raise the

<span id="page-80-2"></span>**[SWS\_Fr\_00070] Definition of API function Fr\_GetVersionInfo** d

<span id="page-80-5"></span>Std\_VersionInfoType\* VersioninfoPtr

*Parameters (out)* VersioninfoPtr Pointer to where to store the version information of this module.

<span id="page-80-3"></span>**[SWS\_Fr\_00340]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_GetVersionInfo](#page-80-5)() shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function [Fr\\_GetVersionInfo](#page-80-5)() shall raise the development error

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

5

81 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_ConfigParamIdx Index that identifies the configuration parameter to read. See

macros FR\_CIDX\_<config\_parameter\_name>.

development error FR\_E\_PARAM\_POINTER.c*()*

<span id="page-80-0"></span>**8.4.31 Fr\_GetVersionInfo**

*Service ID [hex]* 0x1b

*Return value* None

*Available via* Fr.h

<span id="page-80-1"></span>**8.4.32 Fr\_ReadCCConfig**

*Service ID [hex]* 0x2e

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* Fr\_ReadCCConfig

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Fr\_GetVersionInfo

*Syntax* void Fr\_GetVersionInfo (

)

c*[\(SRS\\_BSW\\_00407,](#page-15-19) [SRS\\_BSW\\_00411\)](#page-16-20)*

*Description* Returns the version information of this module.

FR\_E\_PARAM\_POINTER and return.c*[\(SRS\\_BSW\\_00411\)](#page-16-20)*

*Syntax* Std\_ReturnType Fr\_ReadCCConfig (

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_Fr\_00651] Definition of API function Fr\_ReadCCConfig** d

<span id="page-80-4"></span>uint8 Fr\_CtrlIdx, uint8 Fr\_ConfigParamIdx, uint32\* Fr\_ConfigParamValuePtr

4

*Description* Reads a FlexRay protocol configuration parameter for a particular FlexRay controller out of the

1. Read the value of the configuration parameter requested by Fr\_ConfigParamIdx from the configuration and write it to output param-

<span id="page-81-0"></span>**[SWS\_Fr\_00652]** dIf the function [Fr\\_ReadCCConfig](#page-80-4)() is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus() (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00653]** dIf development error detection for the Fr module is enabled, and if the function [Fr\\_ReadCCConfig](#page-80-4)() is called before the successful initialization of Fr, then the function [Fr\\_ReadCCConfig](#page-80-4)() shall raise the development error

**[SWS\_Fr\_00654]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReadCCConfig](#page-80-4)() shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function [Fr\\_ReadCCConfig](#page-80-4)() shall raise the devel-

**[SWS\_Fr\_00655]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReadCCConfig](#page-80-4)() shall check the validity of the parameter Fr\_ConfigParamIdx. If Fr\_ConfigParamIdx is invalid, then the function [Fr\\_-](#page-80-4) [ReadCCConfig](#page-80-4)() shall raise the development error FR\_E\_INV\_CONFIG\_IDX.c*()* [13](#page-81-1)

**[SWS\_Fr\_00656]** dIf development error detection for the Fr module is enabled, then the function [Fr\\_ReadCCConfig](#page-80-4)() shall check whether the parameter Fr\_ConfigParamValuePtr is a NULL pointer (NULL\_PTR). If Fr\_ConfigParamValuePtr is a NULL pointer, then the function [Fr\\_ReadCC-](#page-80-4)

Configuration parameters values are specified as integer, float, enumeration or boolean. In order to map those values to the output parameter of type uint32, the

<span id="page-81-1"></span><sup>13</sup>Valid values are listed in [subsection](#page-27-3) [8.2.1](#page-27-3) ["Configuration parameter index macros"](#page-27-3) and and in requirements [\[SWS\\_Fr\\_00662\]](#page-82-0), [\[SWS\\_Fr\\_00663\]](#page-82-1), [\[SWS\\_Fr\\_00664\]](#page-82-2), [\[SWS\\_Fr\\_00665\]](#page-82-3),

82 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

[Config](#page-80-4)() shall raise the development error FR\_E\_PARAM\_POINTER.c*()*

following generic rules for conversion shall be applied for integer and float:

• **[SWS\_Fr\_00658]** dintegers are mapped 1 to 1.c*()*

E\_NOT\_OK: API call aborted due to errors.

*Parameters (out)* Fr\_ConfigParamValuePtr Address the output value is stored to. *Return value* Std\_ReturnType E\_OK: API call finished successfully.

The function [Fr\\_ReadCCConfig](#page-80-4)() shall perform the following tasks:

module's configuration.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK.c*()*

eter \*Fr\_ConfigParamValuePtr.

*Available via* Fr.h

2. Return E\_OK.

FR\_E\_INIT\_FAILED.c*()*

[\[SWS\\_Fr\\_00666\]](#page-83-4).

opment error FR\_E\_INV\_CTRL\_IDX.c*()*

c*()*

• **[SWS\_Fr\_00659]** dfloats (units of seconds) are converted to units of nanosec-

For configuration parameters specified as enumeration type, the following mappings

<span id="page-82-0"></span>**[SWS\_Fr\_00662]** dIf parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PCHANNELS ([FrPChannels](#page-92-0)) then the value stored at

<span id="page-82-1"></span>**[SWS\_Fr\_00663]** dIf parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PSAMPLESPERMICROTICK ([FrPSamplesPerMicrotick](#page-100-0)) then the value stored at Fr\_ConfigParamValuePtr shall be interpreted as the following

<span id="page-82-2"></span>**[SWS\_Fr\_00664]** dIf parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PWAKEUPCHANNEL ([FrPWakeupChannel](#page-101-0)) then the value stored at

<span id="page-82-3"></span>**[SWS\_Fr\_00665]** dIf parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PDMICROTICK ([FrPdMicrotick](#page-94-0)) then the value stored at

83 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Fr\_ConfigParamValuePtr shall be interpreted as the following literals

Fr\_ConfigParamValuePtr shall be interpreted as the following literals

onds (with nanosecond granularity) and converted to uint32.c*()*

Fr\_ConfigParamValuePtr shall be interpreted as the following literals

shall be applied:

**0** FR\_CHANNEL\_A

**1** FR\_CHANNEL\_B

**2** FR\_CHANNEL\_AB

c*()*

literals

c*()*

c*()*

**0** T12\_5NS

**1** T25NS

**2** T50NS

**3** T100NS

**4** T200NS

**0** N1SAMPLES

**1** N2SAMPLES

**2** N4SAMPLES

**0** FR\_CHANNEL\_A

**1** FR\_CHANNEL\_B

• **[SWS\_Fr\_00661]** dbooleans shall output 1 for true and 0 for false.c*()*

<span id="page-83-4"></span>**[SWS\_Fr\_00666]** dIf parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_GDSAMPLECLOCKPERIOD (FrIfGdSampleClockPeriod) then the value stored at Fr\_ConfigParamValuePtr shall be interpreted as the following

The FlexRay driver, which is executed in the context of the FlexRay Interface has no

This chapter defines all interfaces that are required to fulfill the core functionality of the

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

84 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

In this chapter all interfaces required from other modules are listed.

**[SWS\_Fr\_00390] Definition of mandatory interfaces in module Fr** d

*API Function Header File Description*

c*()*

literals

**0** T12\_5NS

**1** T25NS

**2** T50NS

<span id="page-83-0"></span>**8.5 Callback notifications**

<span id="page-83-1"></span>**8.6 Scheduled functions**

<span id="page-83-2"></span>**8.7 Expected interfaces**

<span id="page-83-3"></span>**8.7.1 Mandatory interfaces**

module.

c*()*

function to be scheduled.

The FlexRay Driver does not call any callbacks.

c*()*

<span id="page-84-0"></span>**8.7.2 Optional interfaces**

accessing the CC hardware.

<span id="page-84-1"></span>**8.7.3 Configurable interfaces**

<span id="page-84-2"></span>**8.8 Service Interfaces**

No service interfaces provided.

the module.

c*()*

This chapter defines all interfaces that are required to fulfill an optional functionality of

SchM\_Enter\_Fr <none> Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_Fr <none> Invokes the SchM\_Exit function to exit an exclusive

Further optional interfaces might be accessed in case the Fr uses other modules for

85 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

local exclusive area.

area.

**[SWS\_Fr\_00391] Definition of optional interfaces in module Fr** d

There are no configurable interfaces related to the FlexRay Driver.

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-85-0"></span>**9 Sequence diagrams**

The usage of the driver is depicted in the Sequence diagrams of the FlexRay Interface.

86 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-86-0"></span>**10 Configuration specification**

<span id="page-86-1"></span>**10.1 How to read this chapter**

FlexRay Driver.

SWS\_BSWGeneral.

<span id="page-86-3"></span>**10.2.1 Fr**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-86-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-86-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_Fr\_00670]** dThe Flexray Driver module shall reject configurations with partition

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-86-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-108-0) specifies published information of the module FlexRay Driver.

mappings which are not supported by the implementation.c*()*

<span id="page-86-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the Fr (FlexRay driver) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[FrGeneral](#page-87-2) 1 General configuration (parameters) of the FlexRay Driver

module. [FrMultipleConfiguration](#page-107-2) 1 This container contains the configuration parameters and sub

87 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-86-4"></span>containers of the AUTOSAR Fr module.

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-27-0)

**SWS Item [ECUC\_Fr\_00456]**

**Module Name** Fr

**Post-Build Variant Support** true

<span id="page-87-1"></span>**10.2.2 FrGeneral**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_Fr\_00455] Parameter Name** FrDisableLPduSupport

**Type** EcucBooleanParamDef

**Description** Enables or disabled API function Fr\_DisableLPdu.

**Value Configuration Class Pre-compile time** X All Variants

**SWS Item [ECUC\_Fr\_00393] Parameter Name** FrDevErrorDetect **Parent Container** [FrGeneral](#page-87-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fr\_00392]**

**SWS Item [ECUC\_Fr\_00001] Parameter Name** FrCtrlTestCount **Parent Container** [FrGeneral](#page-87-2)

**Type** EcucIntegerParamDef

**Description** General configuration (parameters) of the FlexRay Driver module.

<span id="page-87-2"></span>during controller initialization.

**Description** Maxmimum number of iterations the FlexRay controller hardware test is performed

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-87-0"></span>**Post-build time** –

**Link time** –

5

88 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

**Container Name** FrGeneral **Parent Container** [Fr](#page-86-4)

<span id="page-88-0"></span>4

**Description** Enables or disables reporting of actual cycle and slot ID by Fr\_TransmitTxLPdu, Fr\_ ReceiveRxLPdu, and Fr\_CheckTxLPduStatus.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the maximum number of communication controllers that the driver

**Link time** –

**Post-build time** –

89 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

have the Id 0.

supports.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrIndex **Parent Container** [FrGeneral](#page-87-2)

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Range** 1 .. 256 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00394] Parameter Name** FrNumCtrlSupported

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00439]**

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00459] Parameter Name** FrExtendedLPduReporting

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fr\_00453] Parameter Name** FrPrepareLPduSupport

**Type** EcucBooleanParamDef

**Description** Enables or disables API function Fr\_PrepareLPdu.

**Description** Enables or disabled API function Fr\_ReconfigLPdu.

<span id="page-89-2"></span>error occurred.

<span id="page-89-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-89-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** If stringent check is enabled (true), received frames are accepted only if no slot status

**Link time** –

**Post-build time** –

**Description** If stringent check is enabled (true), received frames are accepted only if the received payload length matches the configured payload length.

<span id="page-89-3"></span>5

90 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Pre-compile time** X All Variants

**Parent Container** [FrGeneral](#page-87-2)

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrGeneral](#page-87-2)

**Multiplicity** 1

**Default value** false

**SWS Item [ECUC\_Fr\_00016] Parameter Name** FrRxStringentLengthCheck

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fr\_00002] Parameter Name** FrRxStringentCheck

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00454] Parameter Name** FrReconfigLPduSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Flexray driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Fr\_CONSTR\_00001]** dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.

91 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

available in this partition. The Flexray driver will operate as an independent instance in

**Description** Enables/disables the existence of the Fr\_GetVersionInfo API.

each of the partitions.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

(see FrEcucPartitionRef)c*()*

**SWS Item [ECUC\_Fr\_00457] Parameter Name** FrEcucPartitionRef **Parent Container** [FrGeneral](#page-87-2)

**Type** Reference to EcucPartition

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00396] Parameter Name** FrVersionInfoApi **Parent Container** [FrGeneral](#page-87-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-91-0"></span>**10.2.3 FrController**

**Configuration Parameters**

**Value Configuration Class**

<span id="page-91-1"></span>**SWS Item [ECUC\_Fr\_00083] Container Name** FrController

**SWS Item [ECUC\_Fr\_00400]**

**Parameter Name** FrCtrlIdx **Parent Container** [FrController](#page-91-1)

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Range** 0 .. 31

**SWS Item [ECUC\_Fr\_00403] Parameter Name** FrPAllowPassiveToActive

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00402] Parameter Name** FrPAllowHaltDueToClock

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Parent Container** [FrMultipleConfiguration](#page-107-2)

**Description** Configuration of the individual controller.

**Description** Determines index of CC within Fr.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Boolean flag that controls the transition to the POC:halt state due to a clock

**Link time** –

**Description** Number of consecutive even/odd cycle pairs that must have valid clock correction terms

5

92 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

POC:normal passive to POC:normal active

withAuto = true

**Pre-compile time** X All Variants

POC:normal passive state (self healing would still be possible)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

before the CC will be allowed to transition from the POC:normal passive state to POC:normal active state. If set to zero, the CC is not allowed to transition from

synchronization errors. If set to true, the CC is allowed to transition to POC:halt. If set to false, the CC will not transition to the POC:halt state but will enter or remain in the

4

**Link time** –

**Description** Channels to which the node is connected. Implementation Type: Fr\_ChannelType

**Link time** –

**Description** Local cluster drift damping factor used for rate correction [Microticks]. Remark: Upper limit 10 for FlexRay Protocol 3.0 compliance.

**Link time** –

**Description** Expanded range of measured clock deviation allowed for startup frames during

5

93 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

FR\_CHANNEL\_A Cluster uses channel A FR\_CHANNEL\_AB Cluster uses channel A and B

FR\_CHANNEL\_B Cluster uses channel B

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

integration [Microticks]. Remark: Upper limit 1875 for FlexRay Protocol 2.1 Rev A compliance. Remark: Lower limit 29 for FlexRay Protocol 3.0 compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-92-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 20 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Range** 0 .. 2743 **Default value** –

**SWS Item [ECUC\_Fr\_00428]**

**Type** EcucIntegerParamDef

**Parameter Name** FrPdAcceptedStartupRange

**SWS Item [ECUC\_Fr\_00405] Parameter Name** FrPClusterDriftDamping

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00404] Parameter Name** FrPChannels **Parent Container** [FrController](#page-91-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

**Description** Value used by the receiver to calculate the difference between primary time reference

**Link time** –

**Description** Value used to compensate for reception delays on the indicated channel. This covers

**Link time** –

**Description** Value used to compensate for reception delays on the indicated channel. This covers

5

94 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

point and secondary time reference point [Microticks]. Remark: Lower limit 14 for Flex Ray Protocol 2.1 Rev. A compliance. Upper limit 136 for FlexRay Protocol 3.0

assumed propagation delay up to cPropagationDelayMax for microticks in the range of 0.0125us to 0.05us [Microticks]. Remark: Lower limit 4 for FlexRay Protocol 3.0 compliance. Remark: Upper limit 200 for FlexRay Protocol 2.1 Rev A compliance.

assumed propagation delay up to cPropagationDelayMax for microticks in the range of 0.0125us to 0.05us [Microticks]. Remark: Lower limit 4 for FlexRay Protocol 3.0 compliance. Remark: Upper limit 200 for FlexRay Protocol 2.1 Rev A compliance.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 12 .. 143 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 211 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**SWS Item [ECUC\_Fr\_00408] Parameter Name** FrPDelayCompensationB

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00407] Parameter Name** FrPDelayCompensationA

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00406] Parameter Name** FrPDecodingCorrection

**Type** EcucIntegerParamDef

compliance.

**Value Configuration Class**

4

**Link time** –

**Description** Value for the startup listen timeout and wakeup listen timeout. Although this is a node

**Link time** –

**Description** Duration of a microtick. Remark: Allowed range T12\_5NS, T25NS, T50NS for FlexRay

T100NS 100 ns T12\_5NS 12.5 ns T200NS 200 ns T25NS 25 ns

T50NS 50 ns

**Link time** –

5

95 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

<span id="page-94-0"></span>Protocol 3.0 compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

local parameter, the real time equivalent of this value should be the same for all nodes in the cluster [Microticks]. Remark: Lower limit 1926 for FlexRay Protocol 3.0 compliance. Upper limit 1283846 for FlexRay Protocol 2.1 Rev. A compliance.

**Range** 0 .. 211 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00448] Parameter Name** FrPExternalSync **Parent Container** [FrController](#page-91-1)

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00431] Parameter Name** FrPdMicrotick **Parent Container** [FrController](#page-91-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00429] Parameter Name** FrPdListenTimeout **Parent Container** [FrController](#page-91-1)

**Type** EcucIntegerParamDef **Range** 1284 .. 2567692

**Value Configuration Class**

4 **Description** Flag indicating whether the node is externally synchronized (operating as time gateway sink in an TT-E cluster) or locally synchronized.

**Link time** –

**Description** Flag indicating whether a time gateway sink node will switch to local clock operation

**Link time** –

**Description** ID of the key slot, i.e., the slot used to transmit the startup frame, sync frame, or

specific which value to configure.

**Link time** –

96 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

'false' for FlexRay Protocol 2.1 Rev. A compliance.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00411] Parameter Name** FrPKeySlotId **Parent Container** [FrController](#page-91-1)

**Type** EcucIntegerParamDef

slot.

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00447] Parameter Name** FrPFallBackInternal **Parent Container** [FrController](#page-91-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Type** EcucBooleanParamDef

If FrPExternalSync is set to 'true' then FrPTwoKeySlotMode must also be set to 'true'.

when synchronization with the time gateway source node is lost (FrPFallBackInternal = true) or will instead go to POC:ready (FrPFallBackInternal =false). Remarks: Set to

designated key slot frame. If this parameter is set to zero the node does not have a key

For Fr3.0: if the value is not provided in System Description it shall be configured to 0. For Fr2.1: if the value is not provided in System Description it is driver implementation

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Remarks: Set to 'false' for FlexRay Protocol 2.1 Rev. A compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Fr\_00425] Parameter Name** FrPKeySlotOnlyEnabled

**Type** EcucBooleanParamDef

Enabled.

**Description** Flag indicating whether or not the node shall enter key slot only mode following startup.

**Link time** –

**Description** Flag indicating whether the key slot is used to transmit a startup frame. If FrPKeySlot

UsedForStartup must also be set to true.

**Link time** –

**Description** Flag indicating whether the key slot is used to transmit a sync frame. If FrPKeySlot

UsedForStartup must also be set to true.

**Link time** –

97 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter pSingleSlot

UsedForStartup is set to true then FrPKeySlotUsedForSync must also be set to true. If FrPTwoKeySlotMode is set to true then both FrPKeySlotUsedForSync and FrPKeySlot

UsedForStartup is set to true then FrPKeySlotUsedForSync must also be set to true. If FrPTwoKeySlotMode is set to true then both FrPKeySlotUsedForSync and FrPKeySlot

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00413] Parameter Name** FrPKeySlotUsedForSync

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00412] Parameter Name** FrPKeySlotUsedForStartup

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00414] Parameter Name** FrPLatestTx **Parent Container** [FrController](#page-91-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7988 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 68 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 68 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00416] Parameter Name** FrPMacroInitialOffsetB

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00415] Parameter Name** FrPMacroInitialOffsetA

**Type** EcucIntegerParamDef

**Description** Number of the last minislot in which a frame transmission can start in the dynamic

**Link time** –

**Description** Integer number of macroticks between the static slot boundary and the following

**Link time** –

**Description** Integer number of macroticks between the static slot boundary and the following

**Link time** –

98 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

macrotick duration [Macroticks].

macrotick duration [Macroticks].

segment. Remark: Upper limit 7980 for FlexRay Protocol 2.1 Rev A compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

macrotick boundary of the secondary time reference point based on the nominal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

macrotick boundary of the secondary time reference point based on the nominal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Fr\_00417] Parameter Name** FrPMicroInitialOffsetA

**Type** EcucIntegerParamDef

**Description** Number of microticks between the secondary time reference point and the macrotick

**Link time** –

**Description** Number of microticks between the secondary time reference point and the macrotick

**Link time** –

**Description** Nominal number of microticks in the communication cycle of the local node. If nodes

FlexRay Protocol 2.1 Rev A compliance.

**Link time** –

99 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

each channel [Microticks].

each channel [Microticks].

boundary immediately following the secondary time reference point. The parameter depends on FrPDelayCompensationA and therefore it has to be set independently for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

boundary immediately following the secondary time reference point. The parameter depends on FrPDelayCompensationB and therefore it has to be set independently for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

have different microtick durations this number will differ from node to node [Microticks]. Remark: Lower limit 960 for FlexRay Protocol 3.0 compliance. Upper limit 640000 for

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 239 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 239 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00419] Parameter Name** FrPMicroPerCycle **Parent Container** [FrController](#page-91-1)

**Type** EcucIntegerParamDef **Range** 640 .. 1280000

**SWS Item [ECUC\_Fr\_00418] Parameter Name** FrPMicroInitialOffsetB

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00444] Parameter Name** FrPNmVectorEarlyUpdate

**Type** EcucBooleanParamDef

**Description** Flag indicating when the update of the Network Management Vector in the CHI shall

**Link time** –

**Description** Magnitude of the maximum permissible offset correction value [Microticks]. Remark:

for FlexRay Protocol 3.0 compliance.

**Link time** –

**Description** Start of the offset correction phase within the NIT, expressed as the number of

FlexRay Protocol 2.1 Rev A compliance.

**Link time** –

100 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

compliance.

take place. If FrPNmVectorEarlyUpdate is set to false, the update shall take place after the NIT. If FrPNmVectorEarlyUpdate is set to true, the update shall take place after the end of the static segment. Remarks: Set to 'false' for FlexRay Protocol 2.1 Rev. A

Upper limit 15567 for FlexRay Protocol 2.1 Rev A compliance. Remark: Lower limit 15

macroticks from the start of cycle [Macroticks]. Remark: This parameter maps to Flex Ray Protocol 2.1 Rev. A parameter gOffsetCorrectionStart. Remark: Lower limit 9 for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Range** 13 .. 16082

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Range** 7 .. 15999

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00450] Parameter Name** FrPOffsetCorrectionStart

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00421] Parameter Name** FrPOffsetCorrectionOut

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00422] Parameter Name** FrPPayloadLengthDynMax

**Type** EcucIntegerParamDef

**Description** Maximum payload length for dynamic frames [16 bit words].

**Link time** –

**Description** Magnitude of the maximum permissible rate correction value and the maximum drift

1923 for FlexRay Protocol 2.1 Rev A compliance.

**Link time** –

**Description** Number of samples per microtick. Remark: Allowed range N1SAMPLES, N2SAMPLES

N1SAMPLES 1 sample N2SAMPLES 2 samples

N4SAMPLES 4 samples

101 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Link time** –

<span id="page-100-0"></span>for FlexRay Protocol 3.0 compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

offset between two nodes operating with unsynchronized clocks for one communication cycle [Microticks]. Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter pdMaxDrift. Lower limit 3 for FlexRay Protocol 3.0 compliance. Upper limit

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 3846 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Fr\_00424] Parameter Name** FrPSamplesPerMicrotick

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Fr\_00423] Parameter Name** FrPRateCorrectionOut

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00445] Parameter Name** FrPSecondKeySlotId

**Type** EcucIntegerParamDef

compliance.

compliance.

**Description** ID of the second key slot, in which a second startup frame shall be sent when operating

**Link time** –

**Description** Flag indicating whether node operates as a coldstart node in a TT-E or TT-L cluster. If p

**Link time** –

**Description** Channel used by the node to send a wakeup pattern. FrPWakeupChannel must be

FR\_CHANNEL\_B –

**Link time** –

102 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

as a coldstart node in a TT-L or TT-D cluster. If this parameter is set to zero the node does not have a second key slot. Remark: Set to 0 for FlexRay Protocol 2.1 Rev A

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-0"></span>selected from among the channels configured by FrPChannels.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

TwoKeySlotMode is set to true then both pKeySlotUsedForSync and pKeySlotUsedFor Startup must also be set to true. If pExternalSync is set to true then pTwoKeySlotMode must also be set to true. Remark: Set to false for FlexRay Protocol 2.1 Rev A

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00426] Parameter Name** FrPWakeupChannel

**Type** EcucEnumerationParamDef

**Range** FR\_CHANNEL\_A –

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_Fr\_00446] Parameter Name** FrPTwoKeySlotMode

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fr\_00427] Parameter Name** FrPWakeupPattern **Parent Container** [FrController](#page-91-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrController](#page-91-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[Refs](#page-103-3)

tionRef.c*()*

[FrControllerDemEventParameter](#page-103-3)

**SWS Item [ECUC\_Fr\_00458] Parameter Name** FrCtrlEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Description** Number of repetitions of the wakeup symbol that are combined to form a wakeup

FlexRay Protocol 2.1 Rev A compliance.

**Link time** –

**Description** Maps one single Flexray controller to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[FrAbsoluteTimer](#page-103-2) 1..\* Specifies the absolute timer configuration parameters of the Fr.

[FrFifo](#page-104-1) 0..\* One First In First Out (FIFO) queued receive structure, defining

criteria.

**[SWS\_Fr\_CONSTR\_00002]** dThe ECUC partitions referenced by FrCtrlEcucPartitionRef shall be a subset of the ECUC partitions referenced by FrEcucParti-

103 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

pattern when the node enters the POC:wakeup send state. Remark: Lower limit 2 for

referenced is a subset of the ECUC partitions where the Flexray driver is mapped to.

0..1 Container for the references to DemEventParameter elements

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

the admittance criteria to the FIFO, and mandating the ability to admit messages into the FIFO based on Message Id filtering

can be extended by vendor-specific error references.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**[SWS\_Fr\_CONSTR\_00003]** dFrController and FrTrcvChannel of one commu-

**[SWS\_Fr\_CONSTR\_00004]** dIf FrEcucPartitionRef references one or more ECUC partitions, FrCtrlEcucPartitionRef shall have a multiplicity of one and ref-

nication channel shall all reference the same ECUC partition.c*()*

**Description** Specifies the absolute timer configuration parameters of the Fr.

**Description** Contains the index of an absolute timer contained in Fr on a certain FlexRay CC.

**Link time** –

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

104 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

vendor-specific error references.

<span id="page-103-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

withAuto = true

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

erence one of these ECUC partitions as well.c*()*

<span id="page-103-2"></span>**SWS Item [ECUC\_Fr\_00432] Container Name** FrAbsoluteTimer **Parent Container** [FrController](#page-91-1)

**SWS Item [ECUC\_Fr\_00433] Parameter Name** FrAbsTimerIdx **Parent Container** [FrAbsoluteTimer](#page-103-2)

<span id="page-103-0"></span>**10.2.4 FrAbsoluteTimer**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-103-1"></span>**10.2.5 FrControllerDemEventParameterRefs**

**Container Name** FrControllerDemEventParameterRefs

**SWS Item [ECUC\_Fr\_00452]**

**Parent Container** [FrController](#page-91-1)

**SWS Item [ECUC\_Fr\_00005]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00009]**

**SWS Item [ECUC\_Fr\_00006] Parameter Name** FrAdmitWithoutMessageId

**Type** EcucBooleanParamDef

**Container Name** FrFifo **Parent Container** [FrController](#page-91-1)

**Parent Container** [FrFifo](#page-104-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

<span id="page-104-0"></span>**10.2.6 FrFifo**

**Parameter Name** FR\_E\_CTRL\_TESTRESULT

**Parent Container** [FrControllerDemEventParameterRefs](#page-103-3)

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to DEM event Id that is reported for FlexRay controller hardware test failure.

**Link time** –

**Link time** –

**Description** One First In First Out (FIFO) queued receive structure, defining the admittance criteria

**Description** Determines whether or not frames received in the dynamic segment that don't contain a message ID will be admitted into the FIFO.

**Link time** –

105 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

Message Id filtering criteria.

If this parameter is not configured, no event reporting happens.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-104-1"></span>to the FIFO, and mandating the ability to admit messages into the FIFO based on

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

FR\_CHANNEL\_A Frames received on channel A FR\_CHANNEL\_AB Frames received on channel A and B

FR\_CHANNEL\_B Frames received on channel B

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

1,2,4,5,8,10,16,20,32,40,50,64. Remark: Values 1,2,4,8,16,32,64 are valid only for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

FlexRay Protocol 2.1 Rev A compliance.

**Link time** –

106 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Description** FIFO cycle counter acceptance criteria. Valid values are

**SWS Item [ECUC\_Fr\_00007] Parameter Name** FrBaseCycle **Parent Container** [FrFifo](#page-104-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrFifo](#page-104-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fr\_00008] Parameter Name** FrCycleRepetition

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Fr\_00449] Parameter Name** FrChannels **Parent Container** [FrFifo](#page-104-1)

**Description** FIFO channel admittance criteria.

**Type** EcucEnumerationParamDef

**Description** FIFO cycle counter acceptance criteria.

**SWS Item [ECUC\_Fr\_00010] Parameter Name** FrFifoDepth **Parent Container** [FrFifo](#page-104-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 2048 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FrFifo](#page-104-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Fr\_00012] Parameter Name** FrMsgIdMatch

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00011] Parameter Name** FrMsgIdMask **Parent Container** [FrFifo](#page-104-1)

**Type** EcucIntegerParamDef

the FIFO.

**Description** FrFifoDepth configures the maximum number of rx-frames which can be contained in

**Link time** –

**Link time** –

**Link time** –

107 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Description** FIFO message identifier acceptance criteria (Mask filter).

**Description** FIFO message identifier acceptance criteria (Match filter).

**Container Name Multiplicity Scope / Dependency**

[FrRange](#page-107-3) 1..\* FIFO Frame Id range acceptance criteria.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-107-0"></span>**10.2.7 FrRange**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-107-1"></span>**10.2.8 FrMultipleConfiguration**

**Parent Container** [Fr](#page-86-4)

**SWS Item [ECUC\_Fr\_00397] Container Name** FrMultipleConfiguration

**SWS Item [ECUC\_Fr\_00015] Parameter Name** FrRangeMin **Parent Container** [FrRange](#page-107-3)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Fr\_00013]**

**SWS Item [ECUC\_Fr\_00014] Parameter Name** FrRangeMax **Parent Container** [FrRange](#page-107-3)

**Type** EcucIntegerParamDef

**Description** FIFO Frame Id range acceptance criteria.

**Description** Last FrameId of this range that will be accepted by the FIFO.

**Description** First FrameId of this range that will be accepted by the FIFO.

**Link time** –

**Link time** –

<span id="page-107-2"></span>5

108 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-107-3"></span>**Container Name** FrRange **Parent Container** [FrFifo](#page-104-1)

4

**Description** This container contains the configuration parameters and sub containers of the

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

109 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver

AUTOSAR Fr module.

[FrController](#page-91-1) 1..\* Container to hold multiple configuration sets.

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

<span id="page-108-0"></span>**10.3 Published Information**

**Included Containers**

<span id="page-109-1"></span>**A Not applicable requirements**

*SRS\_Fr\_05053, SRS\_Fr\_05052)*

<span id="page-109-0"></span>**[SWS\_Fr\_NA\_00602]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00306, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_- BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_- BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00373, SRS\_- BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00386, SRS\_BSW\_00410, SRS\_- BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_- BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_- BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_- BSW\_00447, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00005, SRS\_- BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_- BSW\_00172, SRS\_Fr\_05000, SRS\_Fr\_05001, SRS\_Fr\_05002, SRS\_Fr\_05033,*

110 of 110 Document ID 26: AUTOSAR\_CP\_SWS\_FlexRayDriver