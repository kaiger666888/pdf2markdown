**Document Title** Specification of LIN Driver

**Document Change History**

• Clarification of configuration data structure for multicore support

• LIN\_E\_TIMEOUT removed as

• Clarification of Lin\_CheckWakeup return

• Clarification of configuration parameter

• Cleanup of Error classification chapter

• Header file for EcuM\_CheckWakeup

• MCALMulticoreDistribution (CONC\_639)

• Changed Document Status from Final to

LinChannelWakeupSupport

• Modified SWS\_Lin\_00266, Lin\_GeneralTypes removed

• Misleading note regarding Lin\_CheckWakeup removed

• Editorial Changes

Production Error

• Editorial Changes

• Editorial changes

values

changed

• Editorial change

published

5

1 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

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

**Document Identification No** 72

• LIN Slave support (CONC\_634)

as DRAFT

modification)

• Header file cleanup

editorial changes

upon initialization

clean up

• Updated tracing information

• Removed chapter 'Variants'

• MCALMulticoreDistribution (CONC\_639)

• Replace references to LIN 2.1 by ISO 17987:2016 (with no functional

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications /

• Resolve inconsistency on channel state

• Chapter 6 "Requirements traceability"

• Dependency on Module DET listed in Chapter 5 is linked to SWS\_Lin\_00048

• Reference to DET are named as "Default" Error Tracer instead of "Development" Error Tracer

instead of SWS\_Lin\_00052

SWS\_Lin\_00268

5

2 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

• Replaced SWS\_Lin\_00064 with

4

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

• Removed SWS\_Lin\_00243.

• Modified SWS\_Lin\_00237,

SWS\_Lin\_00260.

• Updated Figure 7-1.

from chapter 6.

• Removed references to

See chapter 8.3.2.5

SWS item ID) to chapter 8:

• Lin\_FrameCsModelType

• Lin\_FrameResponseType

• Removed chapter(s) on change

• Lin\_FrameDlType

• Lin\_FramePidType

• Lin\_PduType

• Lin\_StatusType

• Editorial changes

documentation

5

3 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

SWS\_Lin\_00058, SWS\_Lin\_00266, SWS\_Lin\_00255, SWS\_Lin\_00256, SWS\_Lin\_00258, SWS\_Lin\_00259,

SWS\_Lin\_00073 and SWS\_Lin\_00034

• Removed outdated SWS\_Lin\_00109, SWS\_Lin\_00136 and SWS\_Lin\_00132.

• Import of SWS\_Lin\_184 from R3.2.2

• Wake-up LIN Functionality updated

• New API Lin\_WakeupInternal added.

• Added the following type definition (with

4

AUTOSAR Release Management

AUTOSAR Release Management

2014-03-31 4.1.3

2013-10-31 4.1.2

• Specified LIN\_E\_TIMEOUT as

• Revised configuration container LinDemEventParamterRefs

• Shifted all types used by other modules

production error

to Lin\_GeneralTypes.h

• Some minor updates

• Changed error reporting

• Corrected call of Lin\_Init

• Remove instance ID from Lin\_GetVersionInfo API

• Correct naming of "WakeUp" to

• Further maintenance for R4.0.2: see

• Support of advanced LIN controllers (combination of Lin\_SendHeader and Lin\_SendResponse to Lin\_SendFrame)

• Integrating LIN channel initialization in

• Further maintenance for R4.0: see

• Tables generated in Chapter 8 and 10

• Document meta information extended

• Small layout adaptations made

LIN module initialization

• Legal disclaimer revised

• Legal disclaimer revised

• Editorial Changes

pointer error)

"Wakeup"

chapter 12

chapter 11

• Improved wake-up handling

• Introduce Lin\_GeneralTypes.h

• Add missing DET error code (NULL

4

Administration

Administration

Administration

Administration

Administration

Administration

5

4 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• Lin Transceiver Wake Up validation

• Incorporate Feedback from Validator2

• Updated Chapter 10.2 according to the Specification of ECU Configuration

function added

Parameters

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

4

Administration • Initial release

5 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms, abbreviations and glossary](#page-11-0) 12

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-20-0) 21

7 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[7.1 General Requirements](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Version Check](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1 Requirements](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 LIN driver and Channel Initialization](#page-21-2) . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 Background & Rationale](#page-21-3) . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2 Requirements](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3 State diagrams](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4 Frame processing](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.1 Background & Rationale](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [7.4.2 Requirements](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.2.1 LIN Master specific](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [7.4.2.2 LIN Slave specific](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [7.4.2.3 Common](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.3 Data Consistency](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.3.1 Transmit Data Consistency:](#page-28-2) . . . . . . . . . . . . . . . 29 [7.4.3.2 Receive Data Consistency:](#page-28-3) . . . . . . . . . . . . . . . 29 [7.4.4 Data byte mapping](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5 Sleep and wake-up functionality](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.1 Background & Rationale](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.5.2 Requirements](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 File structure](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.1 Code file structure](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.2 Header file structure](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Scope](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Architectural overview](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Acronyms and abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Glossary](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.3 LIN hardware unit classification](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.6 Error Classification](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.1 Development Errors](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.2 Runtime Errors](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.3 Production Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.3.1 LIN\\_E\\_TIMEOUT](#page-32-3) . . . . . . . . . . . . . . . . . . . . . 33 [7.6.4 Extended Production Errors](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.7 Security Events](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[8 API specification](#page-34-0) 35

[8.1 Imported types](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2 Type definitions](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.1 Lin\\_ConfigType](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.2 Lin\\_FramePidType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.3 Lin\\_FrameCsModelType](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36 [8.2.4 Lin\\_FrameResponseType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.2.5 Lin\\_FrameDlType](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.6 Lin\\_PduType](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.7 Lin\\_StatusType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.8 Lin\\_SlaveErrorType](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3 Function definitions](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.1 Services affecting the complete LIN hardware unit](#page-39-1) . . . . . . . 40 [8.3.1.1 Lin\\_Init](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.1.2 Lin\\_CheckWakeup](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.3 Lin\\_GetVersionInfo](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [8.3.2 Services affecting a single LIN channel](#page-43-0) . . . . . . . . . . . . . 44 [8.3.2.1 Lin\\_SendFrame](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.2.2 Lin\\_GoToSleep](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.2.3 Lin\\_GoToSleepInternal](#page-46-0) . . . . . . . . . . . . . . . . . . 47 [8.3.2.4 Lin\\_Wakeup](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2.5 Lin\\_WakeupInternal](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.3.2.6 Lin\\_GetStatus](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50

[8.4 Callback notifications](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.5 Scheduled functions](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6 Expected interfaces](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.1 Mandatory interfaces](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.2 Optional interfaces](#page-51-4) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.3 Configurable interfaces](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53

[9 Sequence diagrams](#page-53-0) 54

[10 Configuration specification](#page-55-0) 56

8 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[10.1 How to read this chapter](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 Containers and configuration parameters](#page-55-2) . . . . . . . . . . . . . . . . . . 56 [10.2.1 Lin](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[9.1 Receiving a LIN Frame](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.1.1 LIN Master](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.1.2 LIN Slave](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

[10.2.2 LinGeneral](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.3 LinChannel](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.4 LinGlobalConfig](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2.5 LinDemEventParameterRefs](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [10.3 Published Information](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[lease R24-11](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [B.1.1 Added Constraints in R24-11](#page-67-2) . . . . . . . . . . . . . . . . . . . 68 [B.1.2 Changed Constraints in R24-11](#page-67-3) . . . . . . . . . . . . . . . . . 68 [B.1.3 Deleted Constraints in R24-11](#page-67-4) . . . . . . . . . . . . . . . . . . 68 [B.1.4 Added Specification Items in R24-11](#page-67-5) . . . . . . . . . . . . . . . 68 [B.1.5 Changed Specification Items in R24-11](#page-67-6) . . . . . . . . . . . . . 68 [B.1.6 Deleted Specification Items in R24-11](#page-68-0) . . . . . . . . . . . . . . 69

[lease R23-11](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [B.2.1 Added Constraints in R23-11](#page-68-2) . . . . . . . . . . . . . . . . . . . 69 [B.2.2 Changed Constraints in R23-11](#page-68-3) . . . . . . . . . . . . . . . . . 69 [B.2.3 Deleted Constraints in R23-11](#page-68-4) . . . . . . . . . . . . . . . . . . 69 [B.2.4 Added Specification Items in R23-11](#page-69-0) . . . . . . . . . . . . . . . 70 [B.2.5 Changed Specification Items in R23-11](#page-72-0) . . . . . . . . . . . . . 73 [B.2.6 Deleted Specification Items in R23-11](#page-73-0) . . . . . . . . . . . . . . 74

[A Not applicable requirements](#page-66-0) 67

[B Change history of AUTOSAR traceable items](#page-67-0) 68

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-67-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-68-1)

9 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module LIN driver.

implementation (i.e. the LIN driver).

*Upstream requirements:* [SRS\\_Lin\\_01547](#page-19-0)

<span id="page-9-2"></span>**1.2 Architectural overview**

<span id="page-9-1"></span>**1.1 Scope**

LIN functionality again.

<span id="page-9-3"></span>**[SWS\_Lin\_00063]**

scope.c

hardware unit.

This specification specifies the functionality, API and the configuration of the AUTOSAR

The base for this document is the ISO 17987 specifications [\[1\]](#page-14-3). It is assumed that the reader is familiar with this specification. This document will not describe ISO 17987

The LIN driver applies to ISO 17987 master and slave nodes. The LIN implementation in AUTOSAR deviates from the ISO 17987 specifications as described in this specification of LIN driver, but there will be no change in the behavior on the LIN bus. It is the intention to be able to reuse all existing LIN nodes together with the AUTOSAR LIN

dIt is intended to support the complete range of LIN hardware from a simple SCI/UART to a complex LIN hardware controller. Using a SW-UART implementation is out of the

The LIN driver is part of the microcontroller abstraction layer (MCAL), performs the hardware access and offers a hardware independent API to the upper layer. The only

A LIN driver can support more than one channel. This means that the LIN driver can handle one or more LIN channels as long as they are belonging to the same LIN

In the example below three different LIN drivers are connected to the LIN interface.

10 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

For a closer description of the LIN hardware unit, see chapter [2.3.](#page-12-1)

upper layer, which has access to the LIN driver, is the LIN Interface.

However, one LIN driver is the most common configuration.

**Figure 1.1: Overview LIN Software Architecture Layering**

11 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-11-0"></span>**2 Acronyms, abbreviations and glossary**

AUTOSAR Automotive Open System Architecture

LIN Local Interconnect Network (as defined by [\[1\]](#page-14-3))

PDU Protocol Data Unit. Consists of Identifier, data length and Data (SDU)

**Table 2.1: Acronyms used in the scope of this Document**

**Table 2.2: Abbreviations used in the scope of this Document**

12 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

SDU Service Data Unit. Data that is transported inside the PDU

therefore are not contained in the AUTOSAR glossary must appear here.

Acronyms, abbreviations and definitions that have a local scope for the LIN driver and

<span id="page-11-1"></span>**2.1 Acronyms and abbreviations**

**Acronym: Description:**

COM Communication ECU Electronic Control Unit EcuM ECU Manager

DEM Diagnostic Event Manager DET Default Error Tracer ISR Interrupt Service Routine

MCU Micro Controller Unit OS Operating System

PLL Phase-Locked Loop RAM Random Access Memory

RX Reception

SW Software

**Abbreviation: Description:** Id Identifier

MCAL MicroController Abstraction Layer

PID Protected ID (as defined by [\[1\]](#page-14-3))

SCI Serial Communication Interface

SPAL Standard Peripheral Abstraction Layer SRS Software Requirement Specification

UART Universal Asynchronous Receiver Transmitter

SFR Special Function Register

SWS Software Specification TP Transport Layer TX Transmission

XML Extensible Markup Language

Besides AUTOSAR terminology this document also uses terms defined in the ISO

LIN channel The LIN channel entity interlinks the ECUs of a LIN cluster physically: An ECU is

cluster through one channel only.

LIN frame As defined by [\[1\]](#page-14-3): "All information is sent packed as frames; a frame consist of the header and a response." LIN frame processor Frame processing implies the complete LIN frame handling. Implementation

LIN hardware unit A LIN hardware unit may drive one or multiple LIN channels to control one or

LIN header As defined by [\[1\]](#page-14-3): "A header is the first part of a frame; it is always sent by the

LIN node As defined by [\[1\]](#page-14-3): "Loosely speaking, a node is an ECU. However, a single ECU may be connected to multiple LIN clusters." LIN response As defined by [\[1\]](#page-14-3): "A LIN frame consists of a header and a response. Also called

**Table 2.3: Glossary used in the scope of this Document**

The following figure shows a classification of different LIN hardware types connected

13 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

multiple LIN clusters.

a Frame response."

The on-chip LIN hardware unit combines one or several LIN channels.

part of a LIN cluster if it contains one LIN controller that is connected to one LIN channel of the LIN cluster. An ECU is allowed to connect to a particular LIN

hardware which is capable to connect to several LIN clusters is treated as several

could be achieved as software emulated solution or with a dedicated LIN

enumeration This can be in "C" programming language an enum or a #define.

LIN cluster As defined by [\[1\]](#page-14-3): "A cluster is the LIN bus wire plus all the nodes." LIN controller A dedicated LIN hardware with a build Frame processing state machine. A

LIN controllers.

controller.

master."

<span id="page-12-1"></span>**2.3 LIN hardware unit classification**

to multiple LIN physical channels:

17987 specifications [\[1\]](#page-14-3), e.g. LIN frame, header and message.

**Glossary: Description:**

<span id="page-12-0"></span>**2.2 Glossary**

**Figure 2.1: LIN hardware unit classification**

14 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-14-0"></span>**3 Related documentation**

<https://www.iso.org>

<span id="page-14-5"></span>[3] Specification of LIN Interface

<span id="page-14-6"></span>[4] Specification of MCU Driver

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_LINInterface

AUTOSAR\_CP\_SWS\_MCUDriver

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-14-10"></span>[8] General Requirements on Basic Software Modules

SWS\_BSWGeneral], which is also valid for LIN Driver.

<span id="page-14-8"></span>[6] Specification of Diagnostic Event Manager

<span id="page-14-7"></span>[5] Specification of Default Error Tracer

<span id="page-14-9"></span>[7] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-14-11"></span>[9] Requirements on LIN

AUTOSAR\_CP\_RS\_LIN

<span id="page-14-2"></span>**3.2 Related specification**

quired specification for LIN Driver.

<span id="page-14-3"></span>[1] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-14-4)

Thus, the specification SWS\_BSWGeneral shall be considered as additional and re-

15 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-15-0"></span>**4 Constraints and assumptions**

channels is equal to the number of LIN clusters.

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-18-1)

tion>\_<Vendor Id>\_<Vendor specific name>.c

<span id="page-15-2"></span>**4.2 Applicability to car domains**

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

dOne LIN driver provides access to one LIN hardware unit type (simple UART or dedi-

<span id="page-15-5"></span>**[SWS\_Lin\_00201]** dFor different LIN hardware units a separate LIN driver needs to be implemented. It is up to the implementer to adapt the driver to the different instances

<span id="page-15-4"></span>**[SWS\_Lin\_00177]** dIn case several LIN driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be modified such that no two definitions with the same name are generated. The name shall be extended according to [\[SRS\\_BSW\\_00347\]](#page-18-1) with a Vendor Id (needed to distinguish LIN drivers from different vendors) and a Vendor specific name (needed to distinguish different hardware units implemented by one Vendor): <Module abbrevia-

The LIN Interface is responsible for calling the correct function. The necessary information shall be given in an XML file during configuration. See [\[3,](#page-14-5) Specification of LIN

16 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Interface] for description how the LIN Interface handles several LIN drivers.

This specification is applicable to all car domains, where LIN is used.

cated LIN hardware) that may consist of several LIN channels.c

<span id="page-15-1"></span>**4.1 Limitations**

**Driver scope**

<span id="page-15-3"></span>**[SWS\_Lin\_00045]**

of similar LIN channels.c

<span id="page-16-0"></span>**5 Dependencies to other modules**

The hardware of the internal LIN hardware unit depends on the system clock, prescaler(s) and PLL. Hence, the length of the LIN bit timing depends on the clock

The LIN driver module will not take care of setting the registers that configure the clock, prescaler(s) and PLL (e.g. switching on/off the PLL) in its init functions. The

The Port driver configures the port pins used for the LIN driver as input or output. Hence, the Port driver has to be initialized prior to the use of LIN functions. Otherwise,

In development mode, the Lin module reports development error through the Det\_-

The Lin module reports production errors to the Diagnostic Event Manager. (see

The LIN driver uses interrupts and therefore there is a dependency on the OS, which

The LIN Interface [\[3,](#page-14-5) Specification of LIN Interface] is the only user of the LIN driver

<span id="page-16-3"></span>**[SWS\_Lin\_00268]** dThe code file structure shall not be defined within this specifica-

17 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Module MCU** [\[4,](#page-14-6) Specification of MCU Driver]

LIN driver functions will exhibit undefined behavior.

**OS** [\[7,](#page-14-9) Specification of Operating System]

configures the interrupt sources.

**Module DET** [\[5,](#page-14-7) Specification of Default Error Tracer]

ReportError function of module DET. (see [\[SWS\\_Lin\\_00048\]](#page-32-4))

**Module DEM** [\[6,](#page-14-8) Specification of Diagnostic Event Manager]

settings made in module MCU.

MCU module must do this.

**Module Port**

[\[SWS\\_Lin\\_00058\]](#page-33-2))

**LIN driver Users**

<span id="page-16-1"></span>**5.1 File structure**

<span id="page-16-2"></span>**5.1.1 Code file structure**

services.

tion.c

<span id="page-17-0"></span>**5.1.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00302](#page-18-2)

LIN driver internally, are declared in Lin.c.c

dThe file Lin.h only contains external declarations of constants, global data, type

<span id="page-17-2"></span>**[SWS\_Lin\_00207]** dConstants, global data types and functions that are only used by

18 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

definitions and services that are specified in [\[3,](#page-14-5) Specification of LIN Interface].c

<span id="page-17-1"></span>**[SWS\_Lin\_00054]**

<span id="page-18-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[8\]](#page-14-10) and [\[9\]](#page-14-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Lin\\_00006\]](#page-39-3)

[\[SWS\\_Lin\\_00029\]](#page-55-3)

[\[SWS\\_Lin\\_00155\]](#page-20-2)

[\[SWS\\_Lin\\_00039\]](#page-55-4)

[\[SWS\\_Lin\\_00054\]](#page-17-1)

[\[SWS\\_Lin\\_00055\]](#page-20-3)

[\[SWS\\_Lin\\_00055\]](#page-20-3)

[\[SWS\\_Lin\\_00055\]](#page-20-3)

[\[SWS\\_Lin\\_00048\]](#page-32-4)

[\[SWS\\_Lin\\_00013\]](#page-22-1)

[\[SWS\\_Lin\\_00045\]](#page-15-3)

[\[SWS\\_Lin\\_00098\]](#page-41-1)

[\[SWS\\_Lin\\_00013\]](#page-22-1)

[\[SWS\\_Lin\\_00011\]](#page-21-5) [\[SWS\\_Lin\\_00013\]](#page-22-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

Modules shall only export information

<span id="page-18-15"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-18-17"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

modules

plausibility checks

needed by other modules

shall be compiler and platform

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

Modules shall check passed API

<span id="page-18-12"></span><span id="page-18-11"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Lin\\_00048\]](#page-32-4) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Lin\\_00048\]](#page-32-4)

instances of BSW drivers shall be in

<span id="page-18-13"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Lin\\_00048\]](#page-32-4)

<span id="page-18-14"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Lin\\_00006\]](#page-39-3)

5

19 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

post-build configuration

parameters for validity

pre-compile configuration

<span id="page-18-6"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-18-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-18-2"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-18-3"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-18-4"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-18-5"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-18-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-18-8"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-18-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-18-1"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-18-16"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-18-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

independent

configuration

4

[\[SWS\\_Lin\\_00001\]](#page-42-1)

[\[SWS\\_Lin\\_00005\]](#page-20-4)

[\[SWS\\_Lin\\_00032\]](#page-30-2)

[\[SWS\\_Lin\\_00053\]](#page-28-4)

[\[SWS\\_Lin\\_00063\]](#page-9-3)

[\[SWS\\_Lin\\_00275\]](#page-27-2)

[\[SWS\\_Lin\\_00033\]](#page-31-1)

[\[SWS\\_Lin\\_00098\]](#page-41-1)

[\[SWS\\_Lin\\_00011\]](#page-21-5)

[\[SWS\\_Lin\\_00011\]](#page-21-5)

[\[SWS\\_Lin\\_00005\]](#page-20-4)

[\[SWS\\_Lin\\_00005\]](#page-20-4)

[\[SWS\\_Lin\\_00273\]](#page-26-3)

**Table 6.1: Requirements Tracing**

20 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[\[SWS\\_Lin\\_00024\]](#page-25-2) [\[SWS\\_Lin\\_00025\]](#page-26-1) [\[SWS\\_Lin\\_00274\]](#page-27-0) [\[SWS\\_Lin\\_00283\]](#page-27-1)

[\[SWS\\_Lin\\_00025\]](#page-26-1) [\[SWS\\_Lin\\_00053\]](#page-28-4) [\[SWS\\_Lin\\_00060\]](#page-29-2) [\[SWS\\_Lin\\_00283\]](#page-27-1)

[\[SWS\\_Lin\\_00024\]](#page-25-2) [\[SWS\\_Lin\\_00274\]](#page-27-0)

[\[SWS\\_Lin\\_00008\]](#page-40-0) [\[SWS\\_Lin\\_00190\]](#page-40-1)

[\[SWS\\_Lin\\_00033\]](#page-31-1) [\[SWS\\_Lin\\_00266\]](#page-45-0)

[\[SWS\\_Lin\\_00017\]](#page-25-3) [\[SWS\\_Lin\\_00272\]](#page-26-2)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

LIN driver to directly copy up to 8 byte directly from/to the frame buffers.

shall be applicable for LIN master

the LIN hardware to a reduced power

operation mode if needed

for error events on the bus.

UART and LIN optimized HW

to retrieve transmit / receive

more than one LIN channel

back to the running mode

notification for wake-up events

initialization of each LIN channel

selection of configuration sets.

be reused as far as possible

to sleep-mode, this channel shall go

<span id="page-19-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-19-8"></span>**[SRS\_Lin\_01503]** An API shall exist that enables the

<span id="page-19-2"></span>**[SRS\_Lin\_01504]** The usage of AUTOSAR architecture

<span id="page-19-9"></span>**[SRS\_Lin\_01522]** LIN-SDU shall be copied consistently for transfer

nodes

<span id="page-19-11"></span>**[SRS\_Lin\_01524]** The LIN Driver shall be able to put

<span id="page-19-10"></span>**[SRS\_Lin\_01526]** The LIN Driver shall provide a status

<span id="page-19-0"></span>**[SRS\_Lin\_01547]** The LIN Driver shall support standard

<span id="page-19-7"></span>**[SRS\_Lin\_01555]** The LIN driver shall have an interface

<span id="page-19-14"></span>**[SRS\_Lin\_01556]** One LIN driver shall be able to handle

<span id="page-19-12"></span>**[SRS\_Lin\_01560]** If a wakeup occurs during transition

<span id="page-19-15"></span>**[SRS\_Lin\_01563]** The LIN Driver shall provide a

<span id="page-19-13"></span>**[SRS\_Lin\_01566]** Transition to sleep-mode shall be handled

<span id="page-19-4"></span>**[SRS\_Lin\_01572]** The LIN Driver shall support the

separately

<span id="page-19-5"></span>**[SRS\_Lin\_01573]** The LIN Driver shall support dynamic

<span id="page-19-1"></span>**[SRS\_Lin\_01576]** The ISO 17987 specifications shall

<span id="page-19-3"></span>**[SRS\_Lin\_01577]** It shall be compatible to LIN protocol specification

Datalinklayer

<span id="page-19-6"></span>**[SRS\_Lin\_01578]** It shall be compatible to LIN

notifications.

implementation

<span id="page-20-0"></span>**7 Functional specification**

and exiting from that state is included.

<span id="page-20-1"></span>**7.1 General Requirements**

17987 LIN Master and Slave nodes.c

*Upstream requirements:* [SRS\\_BSW\\_00164](#page-18-6)

(if not done automatically by hardware).c

tended for the node.

sources.

<span id="page-20-4"></span>**[SWS\_Lin\_00005]**

<span id="page-20-3"></span>**[SWS\_Lin\_00055]**

<span id="page-20-2"></span>**[SWS\_Lin\_00155]**

needed.c

abled.c

[\[2,](#page-14-4) SWS\_BSWGeneral].c

The LIN driver module is required to manage the hardware dependent aspects of com-

This includes accepting header data for transmission onto the bus, response frame data to transmit, the retrieval of header information and of response frame data in-

The need for sleep mode management of both the node and of the cluster exists. This implies the ability to detect and generate a 'wake-up' pulse as defined in the ISO 17987 specifications. If the underlying hardware supports a low-power mode then entering

The Lin module is a Basic Software Module that has direct access to hardware re-

dThe Lin module shall conform to the ISO 17987 specifications [\[1\]](#page-14-3). This applies to ISO

dThe Lin module shall fulfill all design and implementation guidelines as described in

dThe Lin module shall implement the ISRs for all LIN hardware unit interrupts that are

<span id="page-20-5"></span>**[SWS\_Lin\_00156]** dThe Lin module shall ensure that all unused interrupts are dis-

<span id="page-20-6"></span>**[SWS\_Lin\_00157]** dThe Lin module shall reset the interrupt flag at the end of the ISR

21 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

*Upstream requirements:* [SRS\\_Lin\\_01576,](#page-19-1) [SRS\\_Lin\\_01504,](#page-19-2) [SRS\\_Lin\\_01577](#page-19-3)

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-18-3) [SRS\\_BSW\\_00308,](#page-18-4) [SRS\\_BSW\\_00309](#page-18-5)

munication via any LIN cluster attached to the node the driver resides in.

The Lin module shall not configure the interrupt (i.e. priority) nor set the vector table

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-14-4) SWS\_BSWGeneral].

Before communication can be started on a LIN bus, both the LIN driver and the relevant

The driver initialization (see [Lin\\_Init](#page-39-4)) handles all aspects of initialization that are of relevance to all channels present in the LIN hardware unit. This may include any static variables or hardware register settings common to all LIN channels that are available. Additionally each channel must also be initialized according to the configuration supplied. This will for example include (but is not limited to) the baud rate over the bus.

<span id="page-21-6"></span>**[SWS\_Lin\_00225]** dThere must be at least one statically defined configuration set available for the LIN driver. When the EcuM invokes the initialization function, it has to

The Lin module shall not initialize or configure LIN channels, which are not used.

The Lin module shall allow the environment to select between different static configu-

dThe Lin module's configuration shall include a data communication rate set as defined

22 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

provide a specific pointer to the configuration that it wishes to use.c

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-18-7) [SRS\\_Lin\\_01572,](#page-19-4) [SRS\\_Lin\\_01573](#page-19-5)

<span id="page-21-2"></span>**7.3 LIN driver and Channel Initialization**

entry.

<span id="page-21-0"></span>**7.2 Version Check**

<span id="page-21-3"></span>**7.3.1 Background & Rationale**

LIN channel must be initialized.

<span id="page-21-4"></span>**7.3.2 Requirements**

ration data at runtime.

by static configuration data.c

<span id="page-21-5"></span>**[SWS\_Lin\_00011]**

<span id="page-21-1"></span>**7.2.1 Requirements**

for each channel

<span id="page-22-1"></span>**[SWS\_Lin\_00013]**

bytes (see [Lin\\_PduType](#page-37-2)).c

LIN\_CH\_SLEEP\_PENDING

Lin\_GoToSleep

<span id="page-22-0"></span>**7.3.3 State diagrams**

*Upstream requirements:* [SRS\\_BSW\\_00345,](#page-18-8) [SRS\\_BSW\\_00404,](#page-18-9) [SRS\\_BSW\\_00405](#page-18-7)

as hardware specific data structures in ROM (see [Lin\\_ConfigType](#page-34-4)).c

response data is check-summed) (see [Lin\\_PduType](#page-37-2)).c

The LIN driver has a state machine that is shown in Figure [7.1.](#page-22-2)

dThe Lin module's configuration data, intended for hardware registers, shall be stored

<span id="page-22-3"></span>**[SWS\_Lin\_00014]** dEach LIN PID shall be associated with a checksum model (either 'enhanced' where the PID is included in the checksum, or 'classic' where only the

<span id="page-22-4"></span>**[SWS\_Lin\_00015]** dEach LIN PID shall be associated with a response data length in

Reset

LIN\_UNINIT

LIN\_INIT

Lin\_Init

Lin\_GetStatus

Master only

LIN\_CH\_OPERATIONAL LIN\_CH\_SLEEP

<span id="page-22-2"></span>Lin\_WakeupInternal

**Figure 7.1: Lin driver states**

23 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Lin\_GoToSleepInternal

Lin\_Wakeup

**Module State Meaning / Activities in the state**

**Channel State Meaning / Activities in the state**

LIN\_UNINIT to LIN\_INIT when the function [Lin\\_Init](#page-39-4) is called.c

state. This requirement is only applicable for LIN master nodes.c

LIN driver shall directly enter the LIN\_CH\_SLEEP state.c

power operation mode (if supported by HW).c

to LIN\_UNINIT.c

for LIN master nodes.c

time.

LIN\_UNINIT The state LIN\_UNINIT means that the Lin module has not

LIN\_INIT The LIN\_INIT state indicates that the LIN driver has been

LIN\_CH\_OPERATIONAL The individual channel has been initialized (using at least

LIN\_CH\_SLEEP The detection of a 'wake-up' pulse is enabled. The LIN

<span id="page-23-0"></span>**[SWS\_Lin\_00145]** dReset -> LIN\_UNINIT: After reset, the Lin module shall set its state

<span id="page-23-1"></span>**[SWS\_Lin\_00146]** dLIN\_UNINIT -> LIN\_INIT: The Lin module shall transition from

The LIN module's environment shall call the function [Lin\\_Init](#page-39-4) only once during run-

<span id="page-23-2"></span>**[SWS\_Lin\_00171]** dOn entering the state LIN\_INIT, the Lin module shall set each channel into state LIN\_CH\_SLEEP, enable bus monitoring for a wake-up request on that channel if external wake-up detection is supported by configuration parameter [LinChannelWakeupSupport](#page-61-0), and optionally set the LIN hardware unit to reduced

<span id="page-23-3"></span>**[SWS\_Lin\_00263]** dLIN\_CH\_OPERATIONAL -> LIN\_CH\_SLEEP\_PENDING through Lin\_GoToSleep: If a go to sleep is requested by the LIN interface, the Lin module shall ensure that the rest of the LIN cluster goes to sleep also. This is achieved by issuing a go-to-sleep-command on the bus before entering the LIN\_CH\_SLEEP\_PENDING

<span id="page-23-4"></span>**[SWS\_Lin\_00264]** dLIN\_CH\_SLEEP\_PENDING -> LIN\_CH\_SLEEP: When [Lin\\_-](#page-49-1) [GetStatus](#page-49-1) is called, the LIN driver shall directly enter the LIN\_CH\_SLEEP state, even if the go-to-sleep-command has not yet been sent. This requirement is only applicable

<span id="page-23-5"></span>**[SWS\_Lin\_00265]** dLIN\_CH\_OPERATIONAL -> LIN\_CH\_SLEEP through [Lin\\_Go-](#page-46-1)[ToSleepInternal](#page-46-1): If an internal go to sleep is requested by the LIN interface, the

24 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

in the LIN cluster.

provided by the hardware.

been initialized yet and cannot be used.

initialized, making each available channel ready for service.

one statically configured data set) and is able to participate

hardware is into a low power mode if such a mode is

<span id="page-24-3"></span>**[SWS\_Lin\_00174]** dLIN\_CH\_SLEEP -> LIN\_CH\_OPERATIONAL through [Lin\\_-](#page-47-1) [Wakeup](#page-47-1): If a LIN channel is in the state LIN\_CH\_SLEEP, the function [Lin\\_Wakeup](#page-47-1)

<span id="page-24-5"></span>**[SWS\_Lin\_00261]** dLIN\_CH\_SLEEP -> LIN\_CH\_OPERATIONAL through [Lin\\_-](#page-48-1) [WakeupInternal](#page-48-1): If a LIN channel is in the state LIN\_CH\_SLEEP, the function [Lin\\_-](#page-48-1) [WakeupInternal](#page-48-1) shall put the LIN channel into the state LIN\_CH\_OPERATIONAL.c

<span id="page-24-2"></span>**[SWS\_Lin\_00209]** d[Lin\\_Wakeup](#page-47-1): During the state transition from LIN\_CH\_SLEEP to LIN\_CH\_OPERATIONAL the LIN Driver shall ensure that the rest of the cluster is awake. This is achieved by issuing a wake-up request, forcing the bus to the dominant

<span id="page-24-4"></span>**[SWS\_Lin\_00184]** dA mode switch request to the current mode is allowed and shall

A LIN frame is composed of two parts, the LIN header and the LIN response.

LIN header and can be transmitted by either the master or one of the slaves [\[1\]](#page-14-3).

master is not able to communicate with LIN 2.0 or newer slaves.

be available latest before the next frame will be sent.

must always use the classic (response data only) checksum model [\[1\]](#page-14-3).

The LIN header is always transmitted by the LIN master node and indicates the start of frame, including the LIN PID. The LIN response is transmitted on the bus after the

The driver must also be able to access data concerning the checksum model and data length for each LIN PID. LIN 2.0 and newer versions have a different checksum model compared to LIN 1.3, but the LIN master must be able to communicate with all slave node types (LIN 1.3, LIN 2.0, LIN 2.1, LIN 2.2 and ISO 17987). However, a LIN 1.3

The checksum is a part of the response, and may or may not include the PID depending upon the checksum model for the PID in question. The LIN ID's 60 (0x3c) to 63 (0x3f)

The LIN driver module works with LIN frames as its basic building block. From the LIN driver module point of view, the frame handling significantly differs depending on the

• For a LIN master node, the LIN interface layer requests a particular frame to be sent during one of its scheduler time-slots. Any response from the frame should

25 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

shall put the LIN channel into the state LIN\_CH\_OPERATIONAL.c

state for 250 µs to 5 ms.c

<span id="page-24-0"></span>**7.4 Frame processing**

implemented node type:

<span id="page-24-1"></span>**7.4.1 Background & Rationale**

not lead to an error, even if DET is enabled.c

In the case that the master is also responsible for sending the frame response, an indication (PduInfoPtr->Drc= LIN\_FRAMERESPONSE\_TX) will be given at

• A LIN slave node waits for the reception of a LIN header. A received LIN header is indicated to the LIN interface that evaluates the PID and returns information about the response. In the case that the slave is responsible for sending the

The LIN driver module must be able to retrieve data from the response and make it available to the LIN interface module. It must retrieve all data from the response

<span id="page-25-4"></span>**[SWS\_Lin\_00016]** dThe LIN driver shall interpret the supplied identifier as PID. The identifier is then transmitted as-supplied within the LIN header (see [Lin\\_Send-](#page-43-2)

dThe LIN driver shall be able to send a LIN header. This is composed of the break field, synch byte field, and protected identifier byte field as detailed in [\[1\]](#page-14-3) (see [Lin\\_-](#page-43-2)

<span id="page-25-5"></span>**[SWS\_Lin\_00018]** dThe LIN driver shall be able to send a LIN header and response.c

<span id="page-25-6"></span>**[SWS\_Lin\_00021]** dThe LIN driver shall abort the current frame transmission if a new frame transmission is requested by the LIN interface (see [Lin\\_SendFrame](#page-43-2)), also if an

<span id="page-25-7"></span>**[SWS\_Lin\_00022]** dThe function [Lin\\_GetStatus](#page-49-1) shall return the status of the cur-

dThe LIN driver shall make received data available to the LIN interface module. After successful reception of a whole LIN frame, the received data shall be prepared for

26 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

ongoing transmission may be still in progress or unsuccessfully completed.c

frame response, the transmission data is also directly provided.

Following requirements are only appicable for LIN master nodes.

the same time as the request to send the frame.

without blocking.

[Frame](#page-43-2)).c

<span id="page-25-3"></span>**[SWS\_Lin\_00017]**

[SendFrame](#page-43-2)).c

<span id="page-25-2"></span>**[SWS\_Lin\_00024]**

<span id="page-25-0"></span>**7.4.2 Requirements**

<span id="page-25-1"></span>**7.4.2.1 LIN Master specific**

*Upstream requirements:* [SRS\\_Lin\\_01578](#page-19-6)

rent frame transmission request for the channel.c

*Upstream requirements:* [SRS\\_Lin\\_01555,](#page-19-7) [SRS\\_Lin\\_01503](#page-19-8)

function call of the LIN interface (see [Lin\\_GetStatus](#page-49-1)).c

<span id="page-26-1"></span>**[SWS\_Lin\_00025]**

[Lin\\_SendFrame](#page-43-2)).c

<span id="page-26-2"></span>**[SWS\_Lin\_00272]**

<span id="page-26-0"></span>**7.4.2.2 LIN Slave specific**

*Upstream requirements:* [SRS\\_Lin\\_01578](#page-19-6)

comply with the callback interface.

header (e.g incomplete LIN header).c

*Upstream requirements:* [SRS\\_Lin\\_01578](#page-19-6)

<span id="page-26-3"></span>**[SWS\_Lin\_00273]**

of LIN response.c

*Upstream requirements:* [SRS\\_Lin\\_01522,](#page-19-9) [SRS\\_Lin\\_01503](#page-19-8)

Following requirements are only appicable for LIN Slave nodes.

byte field, and protected identifier byte field as detailed in [\[1\]](#page-14-3).c

dThe LIN driver shall send response data as provided by the LIN interface module (see

dThe LIN driver shall be able to receive a LIN header at any time in LIN\_CH\_OPERATIONAL state. The header is composed of the break field, synch

<span id="page-26-5"></span>**[SWS\_Lin\_00280]** dOn LIN header reception, the LIN driver shall call the header indication callback function LinIf\_HeaderIndication with PduPtr->Pid set to the received PID value and PduPtr->SduPtr set to the (hardware or shadow) buffer of the

Note: If the LIN hardware unit provides the ID (frame identifier without parity bits) instead of the PID, the LIN driver is responsible to calculate the PID from the ID to

<span id="page-26-4"></span>**[SWS\_Lin\_00271]** dIf the LIN hardware unit cannot detect invalid PIDs, the LIN driver shall not evaluate the PID value (i.e. it shall not verify parity bits in software). The LIN

<span id="page-26-6"></span>**[SWS\_Lin\_00281]** dWhile waiting for a new LIN header, the LIN driver shall call the error indication callback function LinIf\_LinErrorIndication with error parameter LIN\_ERR\_HEADER when it detects bus events that do not comply to a valid LIN

<span id="page-26-7"></span>**[SWS\_Lin\_00282]** dAfter the call of LinIf\_HeaderIndication when the return value is E\_OK, the LIN driver shall evaluate the PduPtr->Drc to determine the type

27 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

LIN driver, to which the slave response shall be written by the upper layer.c

driver shall provide the PID as-received to the LIN interface module.c

dThe LIN driver shall be able to send, receive or ignore a LIN response.c

<span id="page-27-5"></span>**[SWS\_Lin\_00284]** dIf the LIN response is going to be received (LIN\_FRAMERESPONSE\_RX), the LIN driver shall evaluate the Cs and Dl members in parameter PduPtr (after the call of LinIf\_HeaderIndication with return value

dAfter successful reception of a LIN response, the LIN driver shall directly make the received data available to the LIN interface module by calling the Rx indication callback function LinIf\_RxIndication with the Lin\_SduPtr parameter set to the reception

dIf the LIN response is going to be transmitted (LIN\_FRAMERESPONSE\_TX), the LIN driver shall evaluate the Cs, Dl and SduPtr members in parameter PduPtr (after the call of LinIf\_HeaderIndication with return value E\_OK) to setup and transmit the

<span id="page-27-7"></span>**[SWS\_Lin\_00286]** dIf the return value of LinIf\_HeaderIndication is E\_NOT\_OK or the returned PduPtr->Drc is LIN\_FRAMERESPONSE\_IGNORE, the LIN driver shall

dAfter successful transmission of a LIN response, the transmission shall be directly confirmed to the LIN Interface module by calling the Tx confirmation callback function

<span id="page-27-3"></span>**[SWS\_Lin\_00276]** dThe LIN driver shall not report any events to the LIN interface

<span id="page-27-4"></span>**[SWS\_Lin\_00277]** dThe LIN driver shall detect communication errors during response transmission and response reception. Once an error is detected, the current frame handling shall be aborted and the error indication callback function LinIf\_Lin-

<span id="page-27-6"></span>**[SWS\_Lin\_00285]** dThe handling of each relevant (i.e. not ignored) LIN response must be completed by a call to either LinIf\_RxIndication, LinIf\_TxConfirmation or LinIf\_LinErrorIndication, latest before a new LIN header reception is

28 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

module if the LIN response is ignored until the reception of a new LIN header.c

E\_OK) to configure the LIN response reception.c

*Upstream requirements:* [SRS\\_Lin\\_01555,](#page-19-7) [SRS\\_Lin\\_01503](#page-19-8)

*Upstream requirements:* [SRS\\_Lin\\_01503,](#page-19-8) [SRS\\_Lin\\_01522](#page-19-9)

<span id="page-27-0"></span>**[SWS\_Lin\_00274]**

<span id="page-27-1"></span>**[SWS\_Lin\_00283]**

LIN response.c

ignore the response.c

*Upstream requirements:* [SRS\\_Lin\\_01555](#page-19-7)

ErrorIndication shall be called.c

indicated by a call of LinIf\_HeaderIndication.c

LinIf\_TxConfirmation.c

<span id="page-27-2"></span>**[SWS\_Lin\_00275]**

data.c

<span id="page-28-5"></span>**[SWS\_Lin\_00019]** dThe LIN driver shall be able to calculate either a 'classic' or an 'enhanced' checksum depending upon the checksum model for the current LIN PDU.c

<span id="page-28-6"></span>**[SWS\_Lin\_00026]** dIf the LIN hardware unit cannot queue the bytes for transmission or reception (e.g. simple UART implementation), the LIN driver shall provide a temporary

<span id="page-28-7"></span>**[SWS\_Lin\_00027]** dThe LIN driver shall initiate transmission without blocking, including the check of the next byte transmission only upon successful reception of the pre-

<span id="page-28-8"></span>**[SWS\_Lin\_00028]** dThe LIN driver shall receive data without blocking.c

dThe LIN driver shall directly copy the data from the upper layer buffers.c

<span id="page-28-9"></span>**[SWS\_Lin\_00210]** dFor LIN Master nodes, the upper layer of the LIN Driver has to

For LIN Slave nodes, the upper layer of the LIN Driver has to keep the buffer data

For the LIN response reception the bytes of the SDU buffer shall be allocated in increasingly consecutive address order. The LIN frame data length information defines

29 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-28-0"></span>**7.4.2.3 Common**

communication buffer.c

vious one (receive-back).c

<span id="page-28-1"></span>**7.4.3 Data Consistency**

<span id="page-28-4"></span>**[SWS\_Lin\_00053]**

<span id="page-28-2"></span>**7.4.3.1 Transmit Data Consistency:**

*Upstream requirements:* [SRS\\_Lin\\_01522,](#page-19-9) [SRS\\_Lin\\_01526](#page-19-10)

keep the buffer data consistent until return of function call.

Following is applicable for LIN master and LIN slave nodes:

consistent until end of response transmission.c

<span id="page-28-3"></span>**7.4.3.2 Receive Data Consistency:**

the minimum SDU buffer length.

<span id="page-29-2"></span>**[SWS\_Lin\_00060]**

rupted by itself.

*Upstream requirements:* [SRS\\_Lin\\_01522](#page-19-9)

LIN channel state has changed.c

<span id="page-29-0"></span>**7.4.4 Data byte mapping**

**7.4.3.2.1 Receive data consistency (Master only)**

<span id="page-29-1"></span>**7.5 Sleep and wake-up functionality**

1. Internal (Top-Down) wake-up

2. External (Bottom-Up) wake-up

[ChannelWakeupSupport](#page-61-0):

dThe complete LIN frame receive processing (including copying to destination layer) can be implemented in an ISR. The received data shall be consistent until either next

As long as it is guaranteed that neither the ISRs nor [Lin\\_GetStatus](#page-49-1) (Master only) can be interrupted by itself, the LIN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in exactly one function that is never inter-

<span id="page-29-4"></span>**[SWS\_Lin\_00211]** dThe complete LIN frame receive processing (including copying to destination layer) can be implemented in the [Lin\\_GetStatus](#page-49-1) function. The received data shall be consistent until either next LIN frame has been received successfully or

<span id="page-29-3"></span>**[SWS\_Lin\_00096]** dData mapping between memory and the LIN frame is defined in a way that the array element 0 is containing the LSB (the data byte to send/receive first) and the array element (n-1) is containing the MSB (the data byte to send/receive last).c

There are two different possibilities to wake-up a LIN hardware channel:

The upper layer requests a wake-up through a call to [Lin\\_Wakeup](#page-47-1).

A bus wake-up event is detected and forwarded to the upper layer through the [Lin\\_CheckWakeup](#page-41-2) API which has to be called by module LinIf. After a successful validation of the wake-up source, [Lin\\_WakeupInternal](#page-48-1) is also called.

The selection of the wake-up modes is controlled by configuration parameter [Lin-](#page-61-0)

30 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

LIN frame has been received successfully or LIN channel state has changed.c

• Both internal and external wake-up modes are supported by a LIN hardware

• Only internal wake-up mode is supported by a LIN hardware channel having

The LIN Master node can be awakened either by a wake-up signal generated by one of the slaves, or by a request from the higher layer (LIN interface) (see [\[SWS\\_Lin\\_00209\]](#page-24-2)). The LIN interface controls the message schedule table and so must be able to instruct the LIN driver to put the hardware unit to sleep, or to wake it

For this purpose, the LIN driver provides functions to put the LIN channel into its

The LIN slave can be awakened either by a wake-up signal generated by the master node or any other slave node on the same channel, or by a request from the higher

The LIN Interface detects the conditions to enter sleep mode and instructs the LIN driver to put the hardware unit to sleep, or to wake it up (see [SWS\_LinIf\_00296],

For this purpose, the LIN driver provides a function to put the LIN channel into its LIN\_CH\_SLEEP state (see [Lin\\_GoToSleep](#page-45-1) / [Lin\\_GoToSleepInternal](#page-46-1)). Because the slave node cannot transmit a go-to-sleep-command, the function [Lin\\_-](#page-45-1)

Upon sleep or wake-up the master must communicate the status change with the rest

dWhen the LIN channel enters sleep mode, it shall perform the transition to low-power mode of the LIN hardware unit (if available) (see [Lin\\_GoToSleep](#page-45-1) / [Lin\\_GoToSleep-](#page-46-1)

31 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

LIN\_CH\_SLEEP state (see [Lin\\_GoToSleep](#page-45-1) / [Lin\\_GoToSleepInternal](#page-46-1)).

channel having [LinChannelWakeupSupport](#page-61-0) = TRUE

[LinChannelWakeupSupport](#page-61-0) = FALSE.

Following is applicable for LIN master nodes only:

up (see [SWS\_LinIf\_00296], [SWS\_LinIf\_00488]).

Following is applicable for LIN slave nodes only:

layer (LIN interface) (see [\[SWS\\_Lin\\_00209\]](#page-24-2)).

[GoToSleep](#page-45-1) is not applicable for slave nodes.

*Upstream requirements:* [SRS\\_Lin\\_01524](#page-19-11)

Following is applicable for LIN master and LIN slave nodes:

[SWS\_LinIf\_00488]).

of the network.

<span id="page-30-1"></span>**7.5.2 Requirements**

<span id="page-30-2"></span>**[SWS\_Lin\_00032]**

[Internal](#page-46-1)).c

<span id="page-30-0"></span>**7.5.1 Background & Rationale**

<span id="page-31-1"></span>**[SWS\_Lin\_00033]**

(see [Lin\\_Wakeup](#page-47-1))c

given LIN channel.

BSW modules.

<span id="page-31-0"></span>**7.6 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_Lin\\_01560,](#page-19-12) [SRS\\_Lin\\_01566](#page-19-13)

to the LIN bus. (see [Lin\\_WakeupInternal](#page-48-1))c

dEach LIN channel shall be able to accept a sleep request independently of the other

<span id="page-31-2"></span>**[SWS\_Lin\_00037]** dWhen a LIN channel is in LIN\_CH\_SLEEP state and wake-up detection is supported by configuration parameter [LinChannelWakeupSupport](#page-61-0), the

<span id="page-31-3"></span>**[SWS\_Lin\_00043]** dLin\_Wakeup: If the LIN driver receives a wake-up request from the LIN interface, the requested channel shall send a wake-up pulse to the LIN bus.

<span id="page-31-4"></span>**[SWS\_Lin\_00262]** dLin\_WakeupInternal: If the LIN driver receives an internal wakeup request from the LIN interface, the requested channel shall send no wake-up pulse

For LIN Master nodes, the function [Lin\\_GetStatus](#page-49-1) returns the current state of a

Section "Error Handling" of the document [\[2\]](#page-14-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

32 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

LIN hardware unit shall monitor the bus for a wake-up request on that channel.c

channel states (see [Lin\\_GoToSleep](#page-45-1) / [Lin\\_GoToSleepInternal](#page-46-1)).c

<span id="page-32-0"></span>**7.6.1 Development Errors**

API service used with an invalid or inactive

<span id="page-32-1"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-32-2"></span>**7.6.3 Production Errors**

<span id="page-32-3"></span>**7.6.3.1 LIN\_E\_TIMEOUT**

*Recommended DTC:* -

*Error Name:* LIN\_E\_TIMEOUT

occurs.

<span id="page-32-5"></span>**[SWS\_Lin\_00290]** d

channel parameter

d

c

<span id="page-32-4"></span>**[SWS\_Lin\_00048] Definiton of development errors in module Lin**

[00385](#page-18-13)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-18-10) [SRS\\_BSW\\_00327,](#page-18-11) [SRS\\_BSW\\_00337,](#page-18-12) [SRS\\_BSW\\_-](#page-18-13)

*Type of error Related error code Error value* API service used without module initialization LIN\_E\_UNINIT 0x00

*Short Description:* This error is reported when time out caused by hardware error

*Long Description:* If a change to the LIN hardware control registers results in the

be communicated to the rest of the system.

5

33 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

need to wait for a status change, this shall be protected by a configurable time out mechanism. If such a time out is detected the LIN\_E\_TIMEOUT error shall be raised. This situation should only arise in the event of a LIN hardware unit fault and should

API service called with invalid configuration pointer LIN\_E\_INVALID\_POINTER 0x03 Invalid state transition for the current state LIN\_E\_STATE\_TRANSITION 0x04 API service called with a NULL pointer LIN\_E\_PARAM\_POINTER 0x05

LIN\_E\_INVALID\_CHANNEL 0x02

4

*Detection Criteria:*

*Secondary Parameters:*

c

*Time Required:* 1s

*MIL illumination:* -

the LIN\_E\_TIMEOUT error.c

<span id="page-33-1"></span>**7.7 Security Events**

*Monitor Frequency:* once-per-trip

<span id="page-33-0"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

Hardware.

elapsed (Fail detection).

<span id="page-33-2"></span>**[SWS\_Lin\_00058]** dThe only production error that can be reported by the LIN driver is

34 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Fail A LIN hardware control register has changed and

Pass A LIN hardware control register has changed and

time (see LinTimeoutDuration).

The LIN\_E\_TIMEOUT is only used (Fail/Pass detection is active) if a change in the LIN hardware control registers does not immediately result in a status change, but it needs some time and time is measureable. For such hardware, it means, the timeout mechanism is started whenever the LIN hardware register is changed. The timeout mechanism is stopped and reset, when the status change is successfully done (Pass detection) or the configured time (see LinTimeoutDuration) has

the configured time (see LinTimeoutDuration) has elapsed without a status change of the LIN

the status change is done within the configured

<span id="page-34-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Comtype ComStack\_Types.h NetworkHandleType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Icu Icu.h Icu\_ChannelType Std Std\_Types.h Std\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

types in the documents mentioned before shall be considered.c

<span id="page-34-6"></span>**[SWS\_Lin\_00227] Definition of datatype Lin\_ConfigType** d

*Type* –

<span id="page-34-4"></span>Hardware and Implementation dependent structure

specific 5

35 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

*Comment* The contents of the initialization data structure are LIN hardware

<span id="page-34-5"></span>**[SWS\_Lin\_00226] Definition of imported datatypes of module Lin** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-34-7"></span>**[SWS\_Lin\_00245]** dThe content of Lin\_GeneralTypes.h shall be protected by a

<span id="page-34-8"></span>**[SWS\_Lin\_00246]** dIf different LIN drivers are used, only one instance of this file has to be included in the source tree. For implementation all Lin\_GeneralTypes.h related

<span id="page-34-1"></span>**8.1 Imported types**

<span id="page-34-2"></span>**8.2 Type definitions**

<span id="page-34-3"></span>**8.2.1 Lin\_ConfigType**

*Elements*

*Name* Lin\_ConfigType *Kind* Structure

LIN\_GENERAL\_TYPES define.c

c

together with its two parity bits.

4 *Description* This is the type of the external data structure containing the overall initialization data for the LIN

hardware channels.

<span id="page-35-5"></span>**[SWS\_Lin\_00228] Definition of datatype Lin\_FramePidType** d

*Description* Represents all valid protected identifier used by Lin\_SendFrame().

<span id="page-35-4"></span>**[SWS\_Lin\_00229] Definition of datatype Lin\_FrameCsModelType** d

*Range* LIN\_ENHANCED\_CS 0x0 Enhanced checksum model

*Description* This type is used to specify the Checksum model to be used for the LIN Frame.

<span id="page-35-3"></span>LIN\_CLASSIC\_CS 0x1 Classic checksum model

36 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

*Range* 0...0xFE – The LIN identifier (0...0x3F)

*Available via* Lin.h

<span id="page-35-0"></span>**8.2.2 Lin\_FramePidType**

*Kind* Type *Derived from* uint8

<span id="page-35-2"></span>*Name* Lin\_FramePidType

*Available via* Lin\_GeneralTypes.h

<span id="page-35-1"></span>**8.2.3 Lin\_FrameCsModelType**

*Name* Lin\_FrameCsModelType

*Available via* Lin\_GeneralTypes.h

*Kind* Enumeration

c

c

c

driver and the SFR settings affecting the LIN channels. A pointer to such a structure is provided to the LIN driver initialization routine for configuration of the driver, LIN hardware unit and LIN

<span id="page-36-2"></span>0x0 Response is generated from this node

0x1 Response is generated from another node and is relevant for this node.

0x2 Response is generated from another node and is irrelevant for this node

<span id="page-36-0"></span>**8.2.4 Lin\_FrameResponseType**

*Name* Lin\_FrameResponseType

TX

RX

<-> LIN\_FRAMERESPONSE\_IGNORE

<span id="page-36-1"></span>**8.2.5 Lin\_FrameDlType**

*Kind* Type *Derived from* uint8

<span id="page-36-3"></span>*Name* Lin\_FrameDlType

*Available via* Lin\_GeneralTypes.h

*Available via* Lin\_GeneralTypes.h

IGNORE

of the LIN frame.

LIN\_FRAMERESPONSE\_

LIN\_FRAMERESPONSE\_

LIN\_FRAMERESPONSE\_

<span id="page-36-5"></span>**[SWS\_Lin\_00231] Definition of datatype Lin\_FrameDlType** d

*Description* This type is used to specify the number of SDU data bytes to copy.

*Kind* Enumeration

*Range*

c

c

<span id="page-36-4"></span>**[SWS\_Lin\_00230] Definition of datatype Lin\_FrameResponseType** d

*Description* This type is used to specify whether the frame processor is required to transmit the response part

Note: For LIN master nodes, the mapping to the previous definition is as follows: LIN\_MASTER\_RESPONSE <-> LIN\_FRAMERESPONSE\_TX LIN\_SLAVE\_RESPONSE <-> LIN\_FRAMERESPONSE\_RX LIN\_SLAVE\_TO\_SLAVE

*Range* 1...8 – Data length of a LIN Frame

37 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-37-0"></span>**8.2.6 Lin\_PduType**

*Elements*

c

*Range*

*Name* Lin\_PduType *Kind* Structure

<span id="page-37-2"></span>Pid

Cs

Drc

Dl

*Available via* Lin\_GeneralTypes.h

- Section [8.2.2](#page-35-0) for [Lin\\_FramePidType](#page-35-2)

- Section [8.2.5](#page-36-1) for [Lin\\_FrameDlType](#page-36-3)

<span id="page-37-1"></span>**8.2.7 Lin\_StatusType**

*Name* Lin\_StatusType *Kind* Enumeration

- Section [8.2.3](#page-35-1) for [Lin\\_FrameCsModelType](#page-35-3) - Section [8.2.4](#page-36-0) for [Lin\\_FrameResponseType](#page-36-2)

SduPtr

<span id="page-37-7"></span>**[SWS\_Lin\_00232] Definition of datatype Lin\_PduType** d

*Comment* –

*Comment* –

*Comment* –

*Comment* –

*Comment* –

Interface to the LIN driver.

Description for each element of [Lin\\_PduType](#page-37-2) is given in:

<span id="page-37-6"></span>**[SWS\_Lin\_00233] Definition of datatype Lin\_StatusType** d

*Type* uint8\*

*Type* [Lin\\_FramePidType](#page-35-2)

*Type* [Lin\\_FrameCsModelType](#page-35-3)

*Type* [Lin\\_FrameResponseType](#page-36-2)

*Description* This Type is used to provide PID, checksum model, data length and SDU pointer from the LIN

<span id="page-37-4"></span><span id="page-37-3"></span>LIN\_NOT\_OK 0x0 LIN frame operation return value.

5

38 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-37-5"></span>LIN\_TX\_OK 0x1 LIN frame operation return value. Successful

transmission.

Development or production error occurred

*Type* [Lin\\_FrameDlType](#page-36-3)

transmission (Header or Response).

• Mismatch between sent and read back

• Mismatch between sent and read back

reception: at least one response byte has been received, but the checksum byte has

response byte has been received so far.

operation; in this state wake-up detection

from slave nodes is enabled.

operation; the related LIN channel is ready to transmit next header. No data from previous frame available (e.g. after initialization)

header transmission such as:

• Identifier parity error or • Physical bus error

response transmission such as:

<span id="page-38-2"></span>4

<span id="page-38-1"></span>LIN\_TX\_BUSY 0x2 LIN frame operation return value. Ongoing

LIN\_TX\_HEADER\_ERROR 0x3 LIN frame operation return value. Erroneous

<span id="page-38-3"></span>LIN\_TX\_ERROR 0x4 LIN frame operation return value. Erroneous

<span id="page-38-4"></span>LIN\_RX\_OK 0x5 LIN frame operation return value. Reception

<span id="page-38-5"></span>LIN\_RX\_BUSY 0x6 LIN frame operation return value. Ongoing

<span id="page-38-6"></span>LIN\_RX\_ERROR 0x7 LIN frame operation return value. Erroneous

<span id="page-38-7"></span>LIN\_RX\_NO\_RESPONSE 0x8 LIN frame operation return value. No

<span id="page-38-8"></span>LIN\_OPERATIONAL 0x9 LIN channel state return value. Normal

<span id="page-38-9"></span>LIN\_CH\_SLEEP 0xA LIN channel state return value. Sleep state

*Description* LIN operation states for a LIN channel or frame, as returned by the API service Lin\_GetStatus().

LIN\_ERR\_RESP\_STOPBIT 0x1 Framing error in response 5

39 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-38-10"></span>**[SWS\_Lin\_91140] Definition of datatype Lin\_SlaveErrorType** d

*Range* LIN\_ERR\_HEADER 0x0 Error in header

*Available via* Lin\_GeneralTypes.h

<span id="page-38-0"></span>**8.2.8 Lin\_SlaveErrorType**

*Name* Lin\_SlaveErrorType *Kind* Enumeration

c

data

data

• Physical bus error

of correct response.

not been received.

• Framing error • Overrun error • Checksum error or • Short response

response reception such as:

4 LIN\_ERR\_RESP\_CHKSUM 0x2 Checksum error

LIN\_ERR\_INC\_RESP 0x5 Incomplete response *Description* This type represents the slave error types that are detected during header reception and response

LIN\_ERR\_NO\_RESP 0x4 No response

transmission / reception.

This is a list of functions provided for upper layer modules.

<span id="page-39-1"></span>**8.3.1 Services affecting the complete LIN hardware unit**

<span id="page-39-4"></span>[const Lin\\_ConfigType\\*](#page-34-4) Config

*Parameters (in)* Config Pointer to LIN driver configuration set.

<span id="page-39-5"></span>**[SWS\_Lin\_00084]** dThe function Lin\_Init shall initialize the Lin module (i.e. static variables, including flags and LIN HW Unit global hardware settings), as well as the LIN

40 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-39-3"></span>**[SWS\_Lin\_00006] Definition of API function Lin\_Init** *Upstream requirements:* [SRS\\_BSW\\_00406,](#page-18-14) [SRS\\_BSW\\_00101](#page-18-15)

*Available via* Lin\_GeneralTypes.h

<span id="page-39-0"></span>**8.3 Function definitions**

<span id="page-39-2"></span>**8.3.1.1 Lin\_Init**

*Service Name* Lin\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Lin.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Lin\_Init (

)

*Description* Initializes the LIN module.

c

d

c

channels.c

LIN\_ERR\_RESP\_DATABIT 0x3 Monitoring error of transmitted data bit in

response

Different sets of static configuration may have been configured.

common to all channels available on the LIN hardware unit.c

module before having called Lin\_Init except Lin\_GetVersionInfo.c

configuration set pointed to by the parameter Config.c

*Upstream requirements:* [SRS\\_Lin\\_01556](#page-19-14)

*Upstream requirements:* [SRS\\_Lin\\_01556](#page-19-14)

error LIN\_E\_INVALID\_POINTER.c

error LIN\_E\_STATE\_TRANSITION.c

<span id="page-40-0"></span>**[SWS\_Lin\_00008]**

<span id="page-40-1"></span>**[SWS\_Lin\_00190]**

<span id="page-40-6"></span>**[SWS\_Lin\_00150]** dThe function Lin\_Init shall initialize the module according to the

dThe function Lin\_Init shall invoke initializations for relevant hardware register settings

dThe function Lin\_Init shall also invoke initializations for LIN channel specific settings.c

<span id="page-40-5"></span>**[SWS\_Lin\_00106]** dThe Lin module's environment shall not call any function of the Lin

<span id="page-40-3"></span>**[SWS\_Lin\_00099]** dIf development error detection for the Lin module is enabled: the function Lin\_Init shall check the parameter Config for being within the allowed range. If Config is not in the allowed range, the function Lin\_Init shall raise the development

<span id="page-40-4"></span>**[SWS\_Lin\_00105]** dIf development error detection for the Lin module is enabled: the function Lin\_Init shall check the Lin driver for being in the state LIN\_UNINIT. If the Lin driver is not in the state LIN\_UNINIT, the function Lin\_Init shall raise the development

<span id="page-40-2"></span>**[SWS\_Lin\_00097]** dIf a change to the LIN hardware control registers results in the need to wait for a status change, this shall be protected by a configurable time out mechanism (LinTimeoutDuration). If such a time out is detected the LIN\_E\_TIMEOUT error shall be raised to DEM. This situation should only arise in the event of a LIN

A LIN\_E\_TIMEOUT will affect the complete LIN stack in a way that the LIN driver must

41 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

hardware unit fault, and should be communicated to the rest of the system.c

be re-initialized or the LIN functionality must be switched off.

<span id="page-41-0"></span>**8.3.1.2 Lin\_CheckWakeup**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

<span id="page-41-1"></span>**[SWS\_Lin\_00098]**

E\_NOT\_OK.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Lin\_CheckWakeup

*Syntax* Std\_ReturnType Lin\_CheckWakeup ( uint8 Channel

*Parameters (in)* Channel LIN channel to be addressed

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-18-16) [SRS\\_Lin\\_01563](#page-19-15)

face module via LinIf\_WakeupConfirmation callback function.c

Lin\_CheckWakeup shall raise the development error LIN\_E\_UNINIT.c

*Return value* Std\_ReturnType E\_OK: API call has been accepted

*Description* This function checks if a wakeup has occurred on the addressed LIN channel.

There are two methods in which wake up detection shall happen, one is from LIN

dThe function Lin\_CheckWakeup shall evaluate the wakeup on the addressed LIN channel. When a wake-up event on the addressed LIN channel (e.g. RxD pin has constant low level) is detected, the function Lin\_CheckWakeup shall notify the ECU State Manager module immediately via the EcuM\_SetWakeupEvent and the Lin Inter-

<span id="page-41-5"></span>**[SWS\_Lin\_00251]** dIf development error detection for the LIN module is enabled: if the channel parameter is invalid, the function Lin\_CheckWakeup shall raise the development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is disabled) return

<span id="page-41-3"></span>**[SWS\_Lin\_00107]** dIf development error detection for the LIN module is enabled: if the function Lin\_CheckWakeup is called before the LIN module was initialized, the function

42 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

controller hardware [Micro peripheral device] and/or another from LinTranceiver.

E\_NOT\_OK: API call has not been accepted

<span id="page-41-2"></span>)

<span id="page-41-4"></span>**[SWS\_Lin\_00160] Definition of API function Lin\_CheckWakeup** d

<span id="page-42-0"></span>**8.3.1.3 Lin\_GetVersionInfo**

*Service ID [hex]* 0x01

*Return value* None

*Available via* Lin.h

<span id="page-42-1"></span>**[SWS\_Lin\_00001]**

of:

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Lin\_GetVersionInfo

*Syntax* void Lin\_GetVersionInfo (

*Description* Returns the version information of this module.

therefore not required in this API.

)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-19-16)

ule. The version information includes:

• Two bytes for the vendor ID

• Two byte for the module ID

error LIN\_E\_PARAM\_POINTER.c

<span id="page-42-2"></span>**[SWS\_Lin\_00161] Definition of API function Lin\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where is stored the version information of this module.

dThe function Lin\_GetVersionInfo shall return the version information of the LIN mod-

• Three bytes version number The numbering shall be vendor specific; it consists

**–** The AUTOSAR specification version number shall not be included. The AU-TOSAR specification version number is checked during compile time and

**–** The major, the minor and the patch version number of the module.

<span id="page-42-3"></span>**[SWS\_Lin\_00248]** dIf development error detection for the LIN module is enabled: If the parameter versioninfo is a NULL pointer, the function Lin\_GetVersionInfo shall raise the

43 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-43-0"></span>**8.3.2 Services affecting a single LIN channel**

*Syntax* Std\_ReturnType Lin\_SendFrame (

)

after using the function Lin\_SendFrame().c

corresponding response is valid or not.c

<span id="page-43-2"></span>uint8 Channel,

*Parameters (in)* Channel LIN channel to be addressed

Note: This service is only applicable for LIN master node (available only if the ECU has

PduInfoPtr Pointer to PDU containing the PID, checksum model, response type, Dl and SDU data pointer

or production error occurred.

(master response, slave response, slave-to-slave communication) is provided by the PduInfoPtr.

E\_NOT\_OK: Send command has not been accepted, development

<span id="page-43-3"></span>**[SWS\_Lin\_00191] Definition of API function Lin\_SendFrame** d

[const Lin\\_PduType\\*](#page-37-2) PduInfoPtr

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Return value* Std\_ReturnType E\_OK: Send command has been accepted.

Only used for LIN master nodes.

*Description* Sends a LIN header and a LIN response, if necessary. The direction of the frame response

<span id="page-43-4"></span>**[SWS\_Lin\_00192]** dThe function Lin\_SendFrame shall send the header part (Break Field, Synch Byte Field and PID Field) and, depending on the direction of the frame response, a complete LIN response part of a LIN frame on the addressed LIN channel.c

<span id="page-43-5"></span>**[SWS\_Lin\_00193]** dIn case of receiving data the LIN Interface has to wait for the corresponding response part of the LIN frame by polling with the function Lin\_GetStatus()

<span id="page-43-6"></span>**[SWS\_Lin\_00194]** dThe Lin module's environment shall only call Lin\_SendFrame on a channel which is in state LIN\_CH\_OPERATIONAL or in one of the sub-states of

<span id="page-43-7"></span>**[SWS\_Lin\_00239]** dIn case of errors during header transmission, it is up to the implementer how to handle these errors (stop/continue transmission) and to decide if the

44 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-43-1"></span>**8.3.2.1 Lin\_SendFrame**

any LIN master channel).

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

LIN\_CH\_OPERATIONAL.c

c

*Service Name* Lin\_SendFrame

*Sync/Async* Asynchronous

<span id="page-44-5"></span>**[SWS\_Lin\_00240]** dIn case of response transmission errors, the ISO 17987 specifications describe within the frame processor state machine how to handle such errors. It is stated that a mismatch between sent and readback data shall be detected not later than after the completion of the byte field containing the mismatch. Furthermore, ISO

<span id="page-44-1"></span>**[SWS\_Lin\_00195]** dIf development error detection for the LIN module is enabled: if the function Lin\_SendFrame is called before the LIN module was initialized, the function Lin\_SendFrame shall raise the development error LIN\_E\_UNINIT otherwise (if DET is

<span id="page-44-2"></span>**[SWS\_Lin\_00197]** dIf development error detection for the LIN module is enabled: if the channel parameter is invalid, the function Lin\_SendFrame shall raise the development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-44-3"></span>**[SWS\_Lin\_00198]** dIf development error detection for the LIN module is enabled: the function Lin\_SendFrame shall check the parameter PduInfoPtr for not being a NULL pointer. If PduInfoPtr is a NULL pointer, the function Lin\_SendFrame shall raise the development error LIN\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

<span id="page-44-4"></span>**[SWS\_Lin\_00199]** dIf development error detection for the LIN module is enabled: if the LIN channel state-machine is in the state LIN\_CH\_SLEEP, the function Lin\_SendFrame shall raise the development error LIN\_E\_STATE\_TRANSITION otherwise (if DET is

<span id="page-44-6"></span>**[SWS\_Lin\_00287]** dThe function Lin\_SendFrame is only available if the Lin module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration parameters

Note: This service is only applicable for LIN master node (available only if the ECU has

45 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

17987 specifications specify that the transmission shall be aborted.c

disabled) return E\_NOT\_OK.c

disabled) return E\_NOT\_OK.c

<span id="page-44-0"></span>**8.3.2.2 Lin\_GoToSleep**

any LIN master channel).

E\_NOT\_OK.c

LinNodeType.c

E\_NOT\_OK: Sleep command has not been accepted,

development or production error occurred

<span id="page-45-2"></span>**[SWS\_Lin\_00166] Definition of API function Lin\_GoToSleep** d

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Return value* Std\_ReturnType E\_OK: Sleep command has been accepted

*Description* The service instructs the driver to transmit a go-to-sleep-command on the addressed LIN

<span id="page-45-3"></span>**[SWS\_Lin\_00089]** dThe function Lin\_GoToSleep shall send a go-to-sleep-command

dThe function Lin\_GoToSleep shall set the channel state to LIN\_CH\_SLEEP\_PENDING, even in case of an erroneous transmission of the

<span id="page-45-4"></span>**[SWS\_Lin\_00220]** dIf external wake-up detection is supported by configuration parameter LinChannelWakeupSupport, then the function Lin\_GoToSleep shall enable bus monitoring for a wake-up request on that channel, even in case of an erroneous trans-

<span id="page-45-5"></span>**[SWS\_Lin\_00221]** dThe function Lin\_GoToSleep shall optionally set the LIN hardware unit to reduced power operation mode (if supported by HW), even in case of an erro-

<span id="page-45-6"></span>**[SWS\_Lin\_00255]** dThe LIN channel shall enter the state LIN\_CH\_SLEEP the next time Lin\_GetStatus is called, independent of the success of the transmission of the

46 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

*Parameters (in)* Channel LIN channel to be addressed

Only used for LIN master nodes.

on the addressed LIN channel as defined in LIN Specification 2.1.c

*Service Name* Lin\_GoToSleep

*Sync/Async* Asynchronous

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

<span id="page-45-0"></span>**[SWS\_Lin\_00266]**

go-to-sleep-command.c

c

*Syntax* Std\_ReturnType Lin\_GoToSleep (

channel.

*Upstream requirements:* [SRS\\_Lin\\_01566](#page-19-13)

mission of the go-to-sleep command.c

goto-sleep-command on the bus.c

neous transmission of the go-to-sleep-command.c

)

<span id="page-45-1"></span>uint8 Channel

<span id="page-46-3"></span>**[SWS\_Lin\_00074]** dThe function Lin\_GoToSleep shall terminate ongoing frame transmission of prior transmission requests, even if the transmission is unsuccessfully com-

<span id="page-46-5"></span>**[SWS\_Lin\_00129]** dIf development error detection for the LIN module is enabled: if the function Lin\_GoToSleep is called before the LIN module was initialized, the function

<span id="page-46-6"></span>**[SWS\_Lin\_00131]** dIf development error detection for the LIN module is enabled: the function Lin\_GoToSleep shall raise the development error LIN\_E\_INVALID\_CHANNEL

<span id="page-46-7"></span>**[SWS\_Lin\_00288]** dThe function Lin\_GotoSleep is only available if the Lin module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration parameters

<span id="page-46-2"></span>**[SWS\_Lin\_00167] Definition of API function Lin\_GoToSleepInternal** d

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Return value* Std\_ReturnType E\_OK: Command has been accepted

*Description* Sets the channel state to LIN\_CH\_SLEEP, enables the wake-up detection and optionally sets

<span id="page-46-4"></span>**[SWS\_Lin\_00095]** dThe function Lin\_GoToSleepInternal shall set the channel state to

47 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

the LIN hardware unit to reduced power operation mode (if supported by HW).

E\_NOT\_OK: Command has not been accepted, development or production error occurred

*Parameters (in)* Channel LIN channel to be addressed

*Syntax* Std\_ReturnType Lin\_GoToSleepInternal ( uint8 Channel

Lin\_GoToSleep shall raise the development error LIN\_E\_UNINIT.c

if the channel parameter is invalid.c

<span id="page-46-0"></span>**8.3.2.3 Lin\_GoToSleepInternal**

*Service Name* Lin\_GoToSleepInternal

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

LIN\_CH\_SLEEP.c

c

*Sync/Async* Synchronous

<span id="page-46-1"></span>)

pleted.c

LinNodeType.c

<span id="page-47-7"></span>**[SWS\_Lin\_00222]** dIf external wake-up detection is supported by configuration parameter LinChannelWakeupSupport, then the function Lin\_GoToSleepInternal shall enable

<span id="page-47-8"></span>**[SWS\_Lin\_00223]** dThe function Lin\_GoToSleepInternal shall optionally set the LIN

<span id="page-47-3"></span>**[SWS\_Lin\_00133]** dIf development error detection for the LIN module is enabled: if the function Lin\_GoToSleepInternal is called before the LIN module was initialized, the function Lin\_GoToSleepInternal shall raise the development error LIN\_E\_UNINIT.c

<span id="page-47-4"></span>**[SWS\_Lin\_00135]** dIf development error detection for the LIN module is enabled: the function Lin\_GoToSleepInternal shall raise the development error

hardware unit to reduced power operation mode (if supported by HW).c

LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid.c

<span id="page-47-2"></span>**[SWS\_Lin\_00169] Definition of API function Lin\_Wakeup** d

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Return value* Std\_ReturnType E\_OK: Wake-up request has been accepted

*Description* Generates a wake up pulse and sets the channel state to LIN\_CH\_OPERATIONAL.

<span id="page-47-5"></span>**[SWS\_Lin\_00137]** dIf development error detection for the LIN module is enabled: if the function Lin\_Wakeup is called before the LIN module was initialized, the function

<span id="page-47-6"></span>**[SWS\_Lin\_00139]** dIf development error detection for the LIN module is enabled: the function Lin\_Wakeup shall raise the development error LIN\_E\_INVALID\_CHANNEL if

48 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

E\_NOT\_OK: Wake-up request has not been accepted,

development or production error occurred

*Parameters (in)* Channel LIN channel to be addressed

Lin\_Wakeup shall raise the development error LIN\_E\_UNINIT.c

the channel parameter is invalid or the channel is inactive.c

<span id="page-47-1"></span>uint8 Channel

<span id="page-47-0"></span>**8.3.2.4 Lin\_Wakeup**

*Service Name* Lin\_Wakeup

*Sync/Async* Asynchronous

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

c

*Syntax* Std\_ReturnType Lin\_Wakeup (

)

bus monitoring for a wake-up request on that channel.c

<span id="page-48-3"></span>**[SWS\_Lin\_00140]** dIf development error detection for the LIN module is enabled: the function Lin\_Wakeup shall raise the development error LIN\_E\_STATE\_TRANSITION if

Note: The Lin driver's environment shall only call Lin\_Wakeup when the LIN channel is

the LIN channel state-machine is not in the state LIN\_CH\_SLEEP.c

<span id="page-48-2"></span>**[SWS\_Lin\_00256] Definition of API function Lin\_WakeupInternal** d

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Return value* Std\_ReturnType E\_OK: Wake-up request has been accepted

to state LIN\_CH\_OPERATIONAL without generating a wake up pulse.c

*Description* Sets the channel state to LIN\_CH\_OPERATIONAL without generating a wake up pulse.

<span id="page-48-4"></span>**[SWS\_Lin\_00257]** dThe function Lin\_WakeupInternal sets the addressed LIN channel

<span id="page-48-5"></span>**[SWS\_Lin\_00258]** dIf development error detection for the LIN module is enabled: if the function Lin\_WakeupInternal is called before the LIN module was initialized, the

<span id="page-48-6"></span>**[SWS\_Lin\_00259]** dIf development error detection for the LIN module is enabled: the function Lin\_WakeupInternal shall raise the development error LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid or the channel is in-

<span id="page-48-7"></span>**[SWS\_Lin\_00260]** dIf development error detection for the LIN module is enabled: the function Lin\_WakeupInternal shall raise the development error LIN\_E\_STATE\_TRANSITION if the LIN channel state-machine is not in the state

49 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

function Lin\_WakeupInternal shall raise the development error LIN\_E\_UNINIT.c

E\_NOT\_OK: Wake-up request has not been accepted,

development or production error occurred

*Parameters (in)* Channel LIN channel to be addressed

in state LIN\_CH\_SLEEP.

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Lin.h

c

active.c

LIN\_CH\_SLEEP.c

*Sync/Async* Asynchronous

<span id="page-48-0"></span>**8.3.2.5 Lin\_WakeupInternal**

*Service Name* Lin\_WakeupInternal

<span id="page-48-1"></span>)

*Syntax* Std\_ReturnType Lin\_WakeupInternal ( uint8 Channel

Note: The Lin driver's environment shall only call Lin\_WakeupInternal when the LIN

Note: This service is only applicable for LIN master node (available only if the ECU has

<span id="page-49-2"></span>**[SWS\_Lin\_00168] Definition of API function Lin\_GetStatus** d

const uint8\*\* Lin\_SduPtr

*Reentrancy* Non Reentrant for the same Channel. Reentrant for different Channel.

*Parameters (out)* Lin\_SduPtr Pointer to pointer to a shadow buffer or memory mapped LIN

as:

far

<span id="page-49-3"></span>**[SWS\_Lin\_00091]** dThe function Lin\_GetStatus shall return the current transmission,

50 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

- Physical bus error

- Framing error - Overrun error

*Return value* [Lin\\_StatusType](#page-37-3) [LIN\\_NOT\\_OK](#page-37-4): Development or production error occurred

Hardware receive buffer where the current SDU is stored.

[LIN\\_TX\\_BUSY](#page-38-1): Ongoing transmission (Header or Response) [LIN\\_TX\\_HEADER\\_ERROR](#page-38-2): Erroneous header transmission such

[LIN\\_TX\\_ERROR](#page-38-3): Erroneous response transmission such as:

[LIN\\_RX\\_BUSY](#page-38-5): Ongoing reception: at least one response byte has been received, but the checksum byte has not been received [LIN\\_RX\\_ERROR](#page-38-6): Erroneous response reception such as:

[LIN\\_RX\\_NO\\_RESPONSE](#page-38-7): No response byte has been received so

[LIN\\_OPERATIONAL](#page-38-8): Normal operation; the related LIN channel is woken up from the [LIN\\_CH\\_SLEEP](#page-38-9) and no data has been sent. [LIN\\_CH\\_SLEEP](#page-38-9): Sleep state operation; in this state wake-up

[LIN\\_TX\\_OK](#page-37-5): Successful transmission

- Mismatch between sent and read back data - Identifier parity error or Physical bus error

- Mismatch between sent and read back data

[LIN\\_RX\\_OK](#page-38-4): Reception of correct response

- Checksum error or Short response

detection from slave nodes is enabled.

<span id="page-49-1"></span>uint8 Channel,

*Parameters (in)* Channel LIN channel to be checked

*Syntax* [Lin\\_StatusType](#page-37-3) Lin\_GetStatus (

)

*Description* Gets the status of the LIN driver.

reception or operation status of the LIN driver.c

*Available via* Lin.h

c

Only used for LIN master nodes.

channel is in state LIN\_CH\_SLEEP.

<span id="page-49-0"></span>**8.3.2.6 Lin\_GetStatus**

any LIN master channel).

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Service Name* Lin\_GetStatus

*Sync/Async* Synchronous

<span id="page-50-4"></span>**[SWS\_Lin\_00200]** dThe return states LIN\_TX\_OK, LIN\_TX\_BUSY, LIN\_TX\_HEADER\_ERROR, LIN\_TX\_ERROR, LIN\_RX\_OK, LIN\_RX\_BUSY, LIN\_RX\_ERROR , LIN\_RX\_NO\_RESPONSE and LIN\_OPERATIONAL are sub-

<span id="page-50-0"></span>**[SWS\_Lin\_00092]** dIf a SDU has been successfully received, the function Lin\_GetStatus shall store the SDU in a shadow buffer or memory mapped LIN Hardware receive buffer referenced by Lin\_SduPtr. The buffer will only be valid and must

• A Master Response Type frame is send and LIN header as well as LIN response

• A Slave to Slave Response Type frame is send and the LIN header of the frame

<span id="page-50-1"></span>**[SWS\_Lin\_00141]** dIf development error detection for the LIN module is enabled: if the function Lin\_GetStatus is called before the LIN module was initialized, the function Lin\_GetStatus shall raise the development error LIN\_E\_UNINIT otherwise (if DET is

<span id="page-50-2"></span>**[SWS\_Lin\_00143]** dIf development error detection for the LIN module is enabled: if the channel parameter is invalid or the channel is inactive, the function Lin\_GetStatus shall raise the development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is disabled)

<span id="page-50-3"></span>**[SWS\_Lin\_00144]** dIf development error detection for the LIN module is enabled: the function Lin\_GetStatus shall check the parameter Lin\_SduPtr for not being a NULL pointer. If Lin\_SduPtr is a NULL pointer, the function Lin\_GetStatus shall raise the development error LIN\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

<span id="page-50-6"></span>**[SWS\_Lin\_00289]** dThe function Lin\_GetStatus is only available if the Lin module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration parameters

51 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-50-5"></span>**[SWS\_Lin\_00238]** dThe function Lin\_GetStatus shall return LIN\_TX\_OK, when

states of the channel state LIN\_CH\_OPERATIONAL.c

be read until the next [Lin\\_SendFrame](#page-43-2) function call.c

of the frame are transmitted successfully or

is transmitted successfully.

disabled) return LIN\_NOT\_OK.c

return LIN\_NOT\_OK.c

LIN\_NOT\_OK.c

LinNodeType.c

c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

function to report the wake up source after the successful wakeup detection during CheckWakeup

or after power on by bus.

<span id="page-51-0"></span>**8.4 Callback notifications**

<span id="page-51-1"></span>**8.5 Scheduled functions**

<span id="page-51-2"></span>**8.6 Expected interfaces**

<span id="page-51-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-51-4"></span>**8.6.2 Optional interfaces**

of the module.

the module.

c

There are no callback functions within the LIN driver.

There are no scheduled functions within the LIN driver.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-51-5"></span>**[SWS\_Lin\_00234] Definition of mandatory interfaces required by module Lin** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

LinIf\_WakeupConfirmation LinIf.h The LIN Driver or LIN Transceiver Driver will call this

This section defines all interfaces, which are required to fulfill an optional functionality

52 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

received LIN header. This function is only applicable for LIN slave nodes (available only if the ECU has

detected error event during header or response processing. This function is only applicable for LIN slave nodes (available only if the ECU has any LIN

successfully received response and provides the reception data to the LIN Interface. This function is only applicable for LIN slave nodes (available only if

successfully transmitted response. This function is only applicable for LIN slave nodes (available only if

the ECU has any LIN slave channel).

the ECU has any LIN slave channel).

<span id="page-52-2"></span>**[SWS\_Lin\_00235] Definition of optional interfaces requested by module Lin** d

EcuM\_CheckWakeup EcuM.h This function can be called to check the given

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

LinIf\_HeaderIndication LinIf.h The LIN Driver will call this function to report a

LinIf\_LinErrorIndication LinIf.h The LIN Driver will call this function to report a

LinIf\_RxIndication LinIf.h The LIN Driver will call this function to report a

LinIf\_TxConfirmation LinIf.h The LIN Driver will call this function to report a

<span id="page-52-1"></span>**[SWS\_Lin\_00176]** dThe Lin module shall invoke the callback function EcuM\_Check Wakeup from within the wake-up ISR of the corresponding LIN channel when a valid

A wake-up ISR can only be raised if supported by the LIN hardware (with or without Icu; up to the LIN driver implementation and the LIN hardware design). Therefore, Ecu M\_CheckWakeup is supported if at least for one channel wake-up is supported (see

There is no configurable target for the LIN driver. The LIN driver always reports to LIN

53 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

channel.

any LIN slave channel).

slave channel).

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c

Restrictions:

interface.

LIN wake-up pulse has been detected.c

<span id="page-52-0"></span>**8.6.3 Configurable interfaces**

configuration parameter [LinChannelWakeupSupport](#page-61-0)).

> «Peripheral» LinController/UART

<span id="page-53-0"></span>**9 Sequence diagrams**

found in [\[3,](#page-14-5) LIN Interface Specification].

User «module»

Lin\_GetStatus(Lin\_StatusType, uint8, const uint8\*\*\*)

Lin\_GetStatus()

Lin\_GetStatus()

Lin\_GetStatus(Lin\_StatusType, uint8, const uint8\*\*\*)

loop Per received byte

<span id="page-53-1"></span>**9.1 Receiving a LIN Frame**

<span id="page-53-2"></span>**9.1.1 LIN Master**

alt Hardware support [Hardware LIN Controller]

[Simple UART]

Complete sequence diagrams for transmission, reception and error handling can be

Lin

[Complete frame for this ECU has been received]:Set flag()

Copy byte from UART Hardware to buffer()

Check Flag()

**Figure 9.1: LIN Frame Receiving Sequence Chart for LIN Master**

54 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[If HW Buffer is not accessible from COM]:Copy Data from Hardware to frame

buffer in RAM()

Interrupt()

Interrupt()

Interrupt()

[Complete frame for this ECU has been received]:Set flag()

**Figure 9.2: LIN Frame Receiving Sequence Chart for LIN Slave**

55 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Copy byte from UART Hardware to buffer()

[If HW Buffer is not accessible from COM]:Copy Data from Hardware to

Interrupt()

frame buffer in RAM()

«Peripheral» LinController/UART

<span id="page-54-0"></span>**9.1.2 LIN Slave**

User

alt Hardware support [Hardware LIN Controller]

[Simple UART]

loop Per received byte

opt Last byte received

LinIf\_RxIndication(Lin\_SduPtr)

LinIf\_RxIndication(Lin\_SduPtr)

«module» Lin

<span id="page-55-0"></span>**10 Configuration specification**

<span id="page-55-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-18-17)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-18-18)

constraints cannot be given in the standard.c

mappings which are not supported by the implementation.c

LIN Driver.

SWS\_BSWGeneral].

<span id="page-55-3"></span>**[SWS\_Lin\_00029]**

<span id="page-55-4"></span>**[SWS\_Lin\_00039]**

etc.)c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-55-1) describes fundamentals.

Chapter [10.2](#page-55-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2,](#page-14-4)

The following chapters summarize all configuration parameters. The detailed meanings

dValues that can be configured are hardware dependent. Therefore, the rules and

<span id="page-55-5"></span>**[SWS\_Lin\_00224]** dThe configuration tool is responsible to do a static configuration checking, also regarding dependencies between modules (e.g. Port driver, MCU driver

<span id="page-55-6"></span>**[SWS\_Lin\_00269]** dThe Lin Driver module shall reject configurations with partition

56 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

Chapter [10.3](#page-65-0) specifies published information of the module LIN Driver.

<span id="page-55-2"></span>**10.2 Containers and configuration parameters**

The described parameters are inputs for the LIN driver configurator.

dThe code configurator of the LIN driver is LIN hardware Unit specific.c

of the parameters describe Chapter [7](#page-20-0) and Chapter [8.](#page-34-0)

> LinChannelBaudRate: EcucIntegerParamDef max = 20000 min = 1000

+parameter

McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from MCU)

+destination

Lin: EcucModuleDef

upperMultiplicity = \* lowerMultiplicity = 1

+parameter +parameter

LinChannelId: EcucIntegerParamDef

> LinNodeType: EcucEnumerationParamDef

> > +literal

**[ECUC\_Lin\_00190] Definition of EcucModuleDef Lin** d

**Description** Configuration of the Lin (LIN driver) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

+parameter

SLAVE: EcucEnumerationLiteralDef

LinChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

<span id="page-56-1"></span>**Figure 10.1: Configuration structure for the LIN driver**

57 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

min = 0 max = 65535 withAuto = true symbolicNameValue = true LinChannel: EcucParamConfContainerDef

+subContainer

LinGlobalConfig: EcucParamConfContainerDef

+container

LinChannelWakeupSupport: EcucBooleanParamDef

EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32 (from EcuM)

+destination

+reference

LinChannelEcuMWakeupSource: LinClockRef: EcucReferenceDef

+reference

upperMultiplicity = \* lowerMultiplicity = 0

LinDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+reference

LIN\_E\_TIMEOUT: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

(from Dem)

MASTER: EcucEnumerationLiteralDef

**Module Name** Lin

**Post-Build Variant Support** true

+destination

+literal

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

<span id="page-56-0"></span>**10.2.1 Lin**

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Included Containers**

<span id="page-57-0"></span>**10.2.2 LinGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-57-1"></span>**Container Name** LinGeneral **Parent Container** [Lin](#page-56-1)

**Parameter Name** LinDevErrorDetect **Parent Container** [LinGeneral](#page-57-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

c

**Container Name Multiplicity Scope / Dependency**

[LinDemEventParameterRefs](#page-64-1) 0..1 Container for the references to DemEventParameter elements

[LinGeneral](#page-57-1) 1 This container contains the parameters related to each LIN

**[ECUC\_Lin\_00183] Definition of EcucParamConfContainerDef LinGeneral** d

**Description** This container contains the parameters related to each LIN Driver Unit.

[LinDevErrorDetect](#page-57-2) 1 [\[ECUC\\_Lin\\_00066\]](#page-57-3) [LinIndex](#page-58-0) 1 [\[ECUC\\_Lin\\_00179\]](#page-58-1) [LinTimeoutDuration](#page-58-2) 1 [\[ECUC\\_Lin\\_00093\]](#page-58-3) [LinVersionInfoApi](#page-59-1) 1 [\[ECUC\\_Lin\\_00067\]](#page-59-2) [LinEcucPartitionRef](#page-59-3) 0..\* [\[ECUC\\_Lin\\_00192\]](#page-59-4)

<span id="page-57-3"></span>**[ECUC\_Lin\_00066] Definition of EcucBooleanParamDef LinDevErrorDetect** d

<span id="page-57-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

58 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

Driver Unit. [LinGlobalConfig](#page-63-1) 1 This container contains the global configuration parameter of the Lin driver.

4

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

<span id="page-58-3"></span>**[ECUC\_Lin\_00093] Definition of EcucIntegerParamDef LinTimeoutDuration** d

**Description** Specifies the maximum number of loops for blocking function until a timeout is raised in

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

59 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-58-2"></span>short term wait loops

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-58-1"></span>**[ECUC\_Lin\_00179] Definition of EcucIntegerParamDef LinIndex** d

<span id="page-58-0"></span>have the Id 0.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinIndex **Parent Container** [LinGeneral](#page-57-1)

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinTimeoutDuration **Parent Container** [LinGeneral](#page-57-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-59-2"></span>**[ECUC\_Lin\_00067] Definition of EcucBooleanParamDef LinVersionInfoApi** d

**Link time** –

**Post-build time** –

<span id="page-59-4"></span>**[ECUC\_Lin\_00192] Definition of EcucReferenceDef LinEcucPartitionRef** d

**Description** Maps the Lin driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-59-5"></span>**Post-build time** –

**[ECUC\_Lin\_00069] Definition of EcucParamConfContainerDef LinChannel** d

**Description** This container contains the configuration (parameters) of the LIN Controller(s).

60 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-59-3"></span>available in this partition.

<span id="page-59-1"></span>**Pre-compile time** X All Variants

**Description** Switches the Lin\_GetVersionInfo function ON or OFF.

**Parameter Name** LinVersionInfoApi **Parent Container** [LinGeneral](#page-57-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinEcucPartitionRef **Parent Container** [LinGeneral](#page-57-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Container Name** LinChannel **Parent Container** [LinGlobalConfig](#page-63-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-59-0"></span>**10.2.3 LinChannel**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** LinChannelBaudRate

**Type** EcucIntegerParamDef

**Description** Specifies the baud rate of the LIN channel

<span id="page-60-2"></span>SWS.

**Parent Container** [LinChannel](#page-59-5)

**Range** 1000 .. 20000

**Scope / Dependency** scope: local

**Parameter Name** LinChannelId **Parent Container** [LinChannel](#page-59-5)

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

[LinChannelBaudRate](#page-60-0) 1 [\[ECUC\\_Lin\\_00180\]](#page-60-1) [LinChannelId](#page-60-2) 1 [\[ECUC\\_Lin\\_00181\]](#page-60-3) [LinChannelWakeupSupport](#page-61-0) 1 [\[ECUC\\_Lin\\_00182\]](#page-61-1) [LinNodeType](#page-61-2) 1 [\[ECUC\\_Lin\\_00191\]](#page-61-3) [LinChannelEcucPartitionRef](#page-62-0) 0..1 [\[ECUC\\_Lin\\_00193\]](#page-62-1) [LinChannelEcuMWakeupSource](#page-62-2) 0..1 [\[ECUC\\_Lin\\_00185\]](#page-62-3) [LinClockRef](#page-63-2) 1 [\[ECUC\\_Lin\\_00094\]](#page-63-3)

<span id="page-60-1"></span>**[ECUC\_Lin\_00180] Definition of EcucIntegerParamDef LinChannelBaudRate** d

**Link time** –

<span id="page-60-3"></span>**[ECUC\_Lin\_00181] Definition of EcucIntegerParamDef LinChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

61 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Description** Identifies the LIN channel. Replaces LIN\_CHANNEL\_INDEX\_NAME from the LIN

**Pre-compile time** X All Variants

<span id="page-60-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-61-1"></span>**[ECUC\_Lin\_00182] Definition of EcucBooleanParamDef LinChannelWakeupSup-**

**Pre-compile time** X All Variants

**Description** Specifies if the LIN hardware channel supports wake up functionality

**Link time** –

**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_Lin\_00191] Definition of EcucEnumerationParamDef LinNodeType** d

<span id="page-61-2"></span>SLAVE Slave node

62 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-61-0"></span>withAuto = true

dependency: Implicit from each CommunicationConnector on the ECU representing a LIN channel. Increase the LinChannelId for each LIN channel created on the same CommunicationController, for each CommunicationController start indexing at zero.

**Scope / Dependency** scope: local

**Parameter Name** LinChannelWakeupSupport

**Type** EcucBooleanParamDef

**Parent Container** [LinChannel](#page-59-5)

**Scope / Dependency** scope: local

**Parameter Name** LinNodeType **Parent Container** [LinChannel](#page-59-5)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Specifies the LIN node type of this channel.

**Range** MASTER Master node

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**port** d

<span id="page-62-1"></span>**[ECUC\_Lin\_00193] Definition of EcucReferenceDef LinChannelEcucPartitionRef**

**Description** Maps one single Lin channel to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_Lin\_00185] Definition of EcucReferenceDef LinChannelEcuMWakeup**

**Description** This parameter contains a reference to the Wakeup Source for this channel as defined

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: LinChannelWakeupSupport

63 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-62-2"></span>in the ECU State Manager. This reference is only needed if LinChannelWakeup

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-62-0"></span>referenced is a subset of the ECUC partitions where the Lin driver is mapped to.

**Parameter Name** LinChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Parameter Name** LinChannelEcuMWakeupSource

Support is true.

**Type** Symbolic name reference to EcuMWakeupSource

**Parent Container** [LinChannel](#page-59-5)

**Scope / Dependency** scope: ECU

**Parent Container** [LinChannel](#page-59-5)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

c

**Source** d

<span id="page-63-3"></span>**[ECUC\_Lin\_00094] Definition of EcucReferenceDef LinClockRef** d

<span id="page-63-2"></span>configuration.

**Type** Reference to McuClockReferencePoint

**Description** Reference to the LIN clock source configuration, which is set in the MCU driver

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: LIN clock source configuration in MCU Driver

The configuration parameter LinChannelWakeupSupport can be ignored during valida-

<span id="page-63-4"></span>**[SWS\_Lin\_CONSTR\_00278]** dThe ECUC partitions referenced by LinChannelEcuc-PartitionRef shall be a subset of the ECUC partitions referenced by LinEcucPartition-

<span id="page-63-6"></span>**[SWS\_Lin\_CONSTR\_00291]** dIf LinEcucPartitionRef references one or more ECUC partitions, LinChannelEcucPartitionRef shall have a multiplicity of one and reference

<span id="page-63-5"></span>**[SWS\_Lin\_CONSTR\_00279]** dLinChannel and LinTrcvChannel of one communication

**[ECUC\_Lin\_00184] Definition of EcucParamConfContainerDef LinGlobalConfig** d

64 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Description** This container contains the global configuration parameter of the Lin driver.

**Parameter Name** LinClockRef **Parent Container** [LinChannel](#page-59-5)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

one of these ECUC partitions as well.c

<span id="page-63-1"></span>**Container Name** LinGlobalConfig

<span id="page-63-0"></span>**10.2.4 LinGlobalConfig**

**Parent Container** [Lin](#page-56-1)

**Configuration Parameters**

**No Included Parameters**

channel shall all reference the same ECUC partition.c

**Value Configuration Class**

tion of wakeup signal.

c

Ref.c

**Included Containers**

**rameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

<span id="page-64-0"></span>**10.2.5 LinDemEventParameterRefs**

**Parameter Name** LIN\_E\_TIMEOUT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [LinDemEventParameterRefs](#page-64-1)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [Lin](#page-56-1)

**Container Name** LinDemEventParameterRefs

[LinChannel](#page-59-5) 1..\* This container contains the configuration (parameters) of the LIN Controller(s).

**[ECUC\_Lin\_00188] Definition of EcucParamConfContainerDef LinDemEventPa-**

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

[LIN\\_E\\_TIMEOUT](#page-64-2) 0..1 [\[ECUC\\_Lin\\_00189\]](#page-64-3)

<span id="page-64-3"></span>**[ECUC\_Lin\_00189] Definition of EcucReferenceDef LIN\_E\_TIMEOUT** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Timeout caused by hardware error" has occurred.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

65 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-64-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-64-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

4

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-14-4) SWS\_BSWGeneral].

66 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Scope / Dependency** scope: local

<span id="page-65-0"></span>**10.3 Published Information**

c

<span id="page-66-0"></span>**A Not applicable requirements**

SRS\_Lin\_01597 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00383, SRS\_BSW\_-

67 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_- 00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00168, SRS\_Lin\_01551, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01570, SRS\_Lin\_01564, SRS\_Lin\_01546, SRS\_Lin\_01561, SRS\_Lin\_01549, SRS\_Lin\_01571, SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01502, SRS\_Lin\_01558, SRS\_Lin\_01523, SRS\_Lin\_01540, SRS\_Lin\_01545, SRS\_Lin\_01534, SRS\_Lin\_01574, SRS\_Lin\_01539, SRS\_Lin\_01544, SRS\_Lin\_01590, SRS\_Lin\_01594, SRS\_Lin\_01595, SRS\_Lin\_01596,

<span id="page-66-1"></span>**[SWS\_Lin\_NA\_00999]**

<span id="page-67-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-67-2"></span>**B.1.1 Added Constraints in R24-11**

<span id="page-67-3"></span>**B.1.2 Changed Constraints in R24-11**

<span id="page-67-4"></span>**B.1.3 Deleted Constraints in R24-11**

<span id="page-67-5"></span>**B.1.4 Added Specification Items in R24-11**

<span id="page-67-6"></span>**B.1.5 Changed Specification Items in R24-11**

[\[ECUC\\_Lin\\_00192\]](#page-59-4) Definition of EcucReferenceDef LinEcucPartitionRef

[\[SWS\\_Lin\\_00167\]](#page-46-2) Definition of API function Lin\_GoToSleepInternal

[\[SWS\\_Lin\\_00166\]](#page-45-2) Definition of API function Lin\_GoToSleep

[\[SWS\\_Lin\\_00168\]](#page-49-2) Definition of API function Lin\_GetStatus [\[SWS\\_Lin\\_00169\]](#page-47-2) Definition of API function Lin\_Wakeup [\[SWS\\_Lin\\_00191\]](#page-43-3) Definition of API function Lin\_SendFrame [\[SWS\\_Lin\\_00229\]](#page-35-4) Definition of datatype Lin\_FrameCsModelType [\[SWS\\_Lin\\_00230\]](#page-36-4) Definition of datatype Lin\_FrameResponseType

**Number Heading**

**Number Heading**

[SWS\_Lin\_- CONSTR\_- 00270]

none

none

none

<span id="page-67-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Deleted Constraints in R24-11**

5

68 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

4

**Table B.2: Changed Specification Items in R24-11**

<span id="page-68-1"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.3: Added Constraints in R23-11**

69 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Number Heading**

none

[\[SWS\\_Lin\\_00233\]](#page-37-6) Definition of datatype Lin\_StatusType

<span id="page-68-0"></span>**B.1.6 Deleted Specification Items in R24-11**

**TOSAR Release R23-11**

<span id="page-68-2"></span>**B.2.1 Added Constraints in R23-11**

<span id="page-68-3"></span>**B.2.2 Changed Constraints in R23-11**

<span id="page-68-4"></span>**B.2.3 Deleted Constraints in R23-11**

**Number Heading**

[SWS\_Lin\_- CONSTR\_- 00270] [\[SWS\\_Lin\\_-](#page-63-4) [CONSTR\\_-](#page-63-4) [00278\]](#page-63-4) [\[SWS\\_Lin\\_-](#page-63-5) [CONSTR\\_-](#page-63-5) [00279\]](#page-63-5) [\[SWS\\_Lin\\_-](#page-63-6) [CONSTR\\_-](#page-63-6) [00291\]](#page-63-6)

none

none

[\[SWS\\_Lin\\_00256\]](#page-48-2) Definition of API function Lin\_WakeupInternal [\[SWS\\_Lin\\_91140\]](#page-38-10) Definition of datatype Lin\_SlaveErrorType

<span id="page-69-0"></span>**B.2.4 Added Specification Items in R23-11**

[\[SWS\\_Lin\\_00006\]](#page-39-3) Definition of API function Lin\_Init

[\[SWS\\_Lin\\_00048\]](#page-32-4) Definiton of development errors in module Lin

5

70 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Number Heading**

[\[SWS\\_Lin\\_00001\]](#page-42-1) [\[SWS\\_Lin\\_00005\]](#page-20-4)

[\[SWS\\_Lin\\_00008\]](#page-40-0) [\[SWS\\_Lin\\_00011\]](#page-21-5) [\[SWS\\_Lin\\_00013\]](#page-22-1) [\[SWS\\_Lin\\_00014\]](#page-22-3) [\[SWS\\_Lin\\_00015\]](#page-22-4) [\[SWS\\_Lin\\_00016\]](#page-25-4) [\[SWS\\_Lin\\_00017\]](#page-25-3) [\[SWS\\_Lin\\_00018\]](#page-25-5) [\[SWS\\_Lin\\_00019\]](#page-28-5) [\[SWS\\_Lin\\_00021\]](#page-25-6) [\[SWS\\_Lin\\_00022\]](#page-25-7) [\[SWS\\_Lin\\_00024\]](#page-25-2) [\[SWS\\_Lin\\_00025\]](#page-26-1) [\[SWS\\_Lin\\_00026\]](#page-28-6) [\[SWS\\_Lin\\_00027\]](#page-28-7) [\[SWS\\_Lin\\_00028\]](#page-28-8) [\[SWS\\_Lin\\_00029\]](#page-55-3) [\[SWS\\_Lin\\_00032\]](#page-30-2) [\[SWS\\_Lin\\_00033\]](#page-31-1) [\[SWS\\_Lin\\_00037\]](#page-31-2) [\[SWS\\_Lin\\_00039\]](#page-55-4) [\[SWS\\_Lin\\_00043\]](#page-31-3) [\[SWS\\_Lin\\_00045\]](#page-15-3)

[\[SWS\\_Lin\\_00053\]](#page-28-4) [\[SWS\\_Lin\\_00054\]](#page-17-1) [\[SWS\\_Lin\\_00055\]](#page-20-3) [\[SWS\\_Lin\\_00058\]](#page-33-2) [\[SWS\\_Lin\\_00060\]](#page-29-2) [\[SWS\\_Lin\\_00063\]](#page-9-3) [\[SWS\\_Lin\\_00074\]](#page-46-3) [\[SWS\\_Lin\\_00084\]](#page-39-5) [\[SWS\\_Lin\\_00089\]](#page-45-3)

4

[\[SWS\\_Lin\\_00160\]](#page-41-4) Definition of API function Lin\_CheckWakeup [\[SWS\\_Lin\\_00161\]](#page-42-2) Definition of API function Lin\_GetVersionInfo [\[SWS\\_Lin\\_00166\]](#page-45-2) Definition of API function Lin\_GoToSleep

[\[SWS\\_Lin\\_00167\]](#page-46-2) Definition of API function Lin\_GoToSleepInternal

[\[SWS\\_Lin\\_00168\]](#page-49-2) Definition of API function Lin\_GetStatus [\[SWS\\_Lin\\_00169\]](#page-47-2) Definition of API function Lin\_Wakeup

[\[SWS\\_Lin\\_00191\]](#page-43-3) Definition of API function Lin\_SendFrame

5

71 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

**Number Heading**

[\[SWS\\_Lin\\_00091\]](#page-49-3) [\[SWS\\_Lin\\_00092\]](#page-50-0) [\[SWS\\_Lin\\_00095\]](#page-46-4) [\[SWS\\_Lin\\_00096\]](#page-29-3) [\[SWS\\_Lin\\_00097\]](#page-40-2) [\[SWS\\_Lin\\_00098\]](#page-41-1) [\[SWS\\_Lin\\_00099\]](#page-40-3) [\[SWS\\_Lin\\_00105\]](#page-40-4) [\[SWS\\_Lin\\_00106\]](#page-40-5) [\[SWS\\_Lin\\_00107\]](#page-41-3) [\[SWS\\_Lin\\_00129\]](#page-46-5) [\[SWS\\_Lin\\_00131\]](#page-46-6) [\[SWS\\_Lin\\_00133\]](#page-47-3) [\[SWS\\_Lin\\_00135\]](#page-47-4) [\[SWS\\_Lin\\_00137\]](#page-47-5) [\[SWS\\_Lin\\_00139\]](#page-47-6) [\[SWS\\_Lin\\_00140\]](#page-48-3) [\[SWS\\_Lin\\_00141\]](#page-50-1) [\[SWS\\_Lin\\_00143\]](#page-50-2) [\[SWS\\_Lin\\_00144\]](#page-50-3) [\[SWS\\_Lin\\_00145\]](#page-23-0) [\[SWS\\_Lin\\_00146\]](#page-23-1) [\[SWS\\_Lin\\_00150\]](#page-40-6) [\[SWS\\_Lin\\_00155\]](#page-20-2) [\[SWS\\_Lin\\_00156\]](#page-20-5) [\[SWS\\_Lin\\_00157\]](#page-20-6)

[\[SWS\\_Lin\\_00171\]](#page-23-2) [\[SWS\\_Lin\\_00174\]](#page-24-3) [\[SWS\\_Lin\\_00176\]](#page-52-1) [\[SWS\\_Lin\\_00177\]](#page-15-4) [\[SWS\\_Lin\\_00184\]](#page-24-4) [\[SWS\\_Lin\\_00190\]](#page-40-1)

4

[\[SWS\\_Lin\\_00226\]](#page-34-5) Definition of imported datatypes of module Lin

[\[SWS\\_Lin\\_00229\]](#page-35-4) Definition of datatype Lin\_FrameCsModelType [\[SWS\\_Lin\\_00230\]](#page-36-4) Definition of datatype Lin\_FrameResponseType

[\[SWS\\_Lin\\_00234\]](#page-51-5) Definition of mandatory interfaces in module Lin [\[SWS\\_Lin\\_00235\]](#page-52-2) Definition of optional interfaces in module Lin

[\[SWS\\_Lin\\_00256\]](#page-48-2) Definition of API function Lin\_WakeupInternal

5

72 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[\[SWS\\_Lin\\_00227\]](#page-34-6) Definition of datatype Lin\_ConfigType [\[SWS\\_Lin\\_00228\]](#page-35-5) Definition of datatype Lin\_FramePidType

[\[SWS\\_Lin\\_00231\]](#page-36-5) Definition of datatype Lin\_FrameDlType [\[SWS\\_Lin\\_00232\]](#page-37-7) Definition of datatype Lin\_PduType [\[SWS\\_Lin\\_00233\]](#page-37-6) Definition of datatype Lin\_StatusType

**Number Heading**

[\[SWS\\_Lin\\_00192\]](#page-43-4) [\[SWS\\_Lin\\_00193\]](#page-43-5) [\[SWS\\_Lin\\_00194\]](#page-43-6) [\[SWS\\_Lin\\_00195\]](#page-44-1) [\[SWS\\_Lin\\_00197\]](#page-44-2) [\[SWS\\_Lin\\_00198\]](#page-44-3) [\[SWS\\_Lin\\_00199\]](#page-44-4) [\[SWS\\_Lin\\_00200\]](#page-50-4) [\[SWS\\_Lin\\_00201\]](#page-15-5) [\[SWS\\_Lin\\_00207\]](#page-17-2) [\[SWS\\_Lin\\_00209\]](#page-24-2) [\[SWS\\_Lin\\_00210\]](#page-28-9) [\[SWS\\_Lin\\_00211\]](#page-29-4) [\[SWS\\_Lin\\_00220\]](#page-45-4) [\[SWS\\_Lin\\_00221\]](#page-45-5) [\[SWS\\_Lin\\_00222\]](#page-47-7) [\[SWS\\_Lin\\_00223\]](#page-47-8) [\[SWS\\_Lin\\_00224\]](#page-55-5) [\[SWS\\_Lin\\_00225\]](#page-21-6)

[\[SWS\\_Lin\\_00238\]](#page-50-5) [\[SWS\\_Lin\\_00239\]](#page-43-7) [\[SWS\\_Lin\\_00240\]](#page-44-5) [\[SWS\\_Lin\\_00245\]](#page-34-7) [\[SWS\\_Lin\\_00246\]](#page-34-8) [\[SWS\\_Lin\\_00248\]](#page-42-3) [\[SWS\\_Lin\\_00251\]](#page-41-5) [\[SWS\\_Lin\\_00255\]](#page-45-6)

[\[SWS\\_Lin\\_00257\]](#page-48-4)

4

**Number Heading**

[\[SWS\\_Lin\\_91140\]](#page-38-10) Definition of datatype Lin\_SlaveErrorType

<span id="page-72-0"></span>**B.2.5 Changed Specification Items in R23-11**

**Table B.4: Added Specification Items in R23-11**

73 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

[\[SWS\\_Lin\\_00258\]](#page-48-5) [\[SWS\\_Lin\\_00259\]](#page-48-6) [\[SWS\\_Lin\\_00260\]](#page-48-7) [\[SWS\\_Lin\\_00261\]](#page-24-5) [\[SWS\\_Lin\\_00262\]](#page-31-4) [\[SWS\\_Lin\\_00263\]](#page-23-3) [\[SWS\\_Lin\\_00264\]](#page-23-4) [\[SWS\\_Lin\\_00265\]](#page-23-5) [\[SWS\\_Lin\\_00266\]](#page-45-0) [\[SWS\\_Lin\\_00268\]](#page-16-3) [\[SWS\\_Lin\\_00269\]](#page-55-6) [\[SWS\\_Lin\\_00271\]](#page-26-4) [\[SWS\\_Lin\\_00272\]](#page-26-2) [\[SWS\\_Lin\\_00273\]](#page-26-3) [\[SWS\\_Lin\\_00274\]](#page-27-0) [\[SWS\\_Lin\\_00275\]](#page-27-2) [\[SWS\\_Lin\\_00276\]](#page-27-3) [\[SWS\\_Lin\\_00277\]](#page-27-4) [\[SWS\\_Lin\\_00280\]](#page-26-5) [\[SWS\\_Lin\\_00281\]](#page-26-6) [\[SWS\\_Lin\\_00282\]](#page-26-7) [\[SWS\\_Lin\\_00283\]](#page-27-1) [\[SWS\\_Lin\\_00284\]](#page-27-5) [\[SWS\\_Lin\\_00285\]](#page-27-6) [\[SWS\\_Lin\\_00286\]](#page-27-7) [\[SWS\\_Lin\\_00287\]](#page-44-6) [\[SWS\\_Lin\\_00288\]](#page-46-7) [\[SWS\\_Lin\\_00289\]](#page-50-6) [\[SWS\\_Lin\\_00290\]](#page-32-5)

[\[SWS\\_Lin\\_NA\\_-](#page-66-1)

[00999\]](#page-66-1)

none

<span id="page-73-0"></span>**B.2.6 Deleted Specification Items in R23-11**

74 of 74 Document ID 72: AUTOSAR\_CP\_SWS\_LINDriver

none