AUTOSAR Transport Layer

• Changed lower layer to LSduR

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

published

8.

5

1 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

• Chapter 7.7 Error detection removed

• Chapter 7.8 Error notification removed

• [\[SWS\\_FrArTp\\_00291\]](#page-54-0) moved to Chapter

• Changed Document Status from Final to

• [SWS\_FrArTp\_00292] removed as it is

covered by BSW General

<span id="page-0-0"></span>**Document Title** Specification of FlexRay

**Document Change History**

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

**Document Identification No** 601

Layer

• Chapters Runtime Errors, and Transient

• Meta Data handling has been introduced

• Requirements about handling negative TxConfirmations has been added.

Ecuc.postBuildVariantValue to false for FrApTpSduRxId and FrArTpSduTxId

• Clarification regarding NULL pointer

• Removed obsolete ECU configuration

• Clarified meaning of FrArTpTc

• Clarified requirements for sending

• Harmonization of API descriptions

• Revised routing path const correctness

• Retry of FrIf\_Transmit mechanism has been removed in case this API

• Removed FRARTP prefix for fields of FrTp frames and used camel case notation consistently for EcuC

• Removed NotifyResultType from ComStackTypes and replaced by Std\_ReturnType in the APIs

• Removed chapter(s) on change

• Removed the 'Timing' row from the API table(s) of chapter 'Scheduled Functions'

Faults have been established

• Changed attribute

handling

elements

FC(OVFLW)

parameters

• Editorial changes

documentation

5

2 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

returns E\_NOT\_OK

• Development Error Tracer has been replaced by Default Error Tracer

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

Layer

• Organization of PDUs in PDU pools

connections at runtime

connections

• Dynamic assignment of Tx N-PDUs to

• Reserved Tx N-PDUs for high priority

• TP API improvements and fixes

• Adapted to new BSW General

FrTp\_ParameterValueType, FrTp\_ChangeResultType, FrTp\_CancelResultType,

• Added parameter configPtr to

Com Stack API functions

• Adapted service IDs of standardized

• Added new TP layer status to Table 3

attributes Synchronicity and Reentrancy

• Corrected inconsistencies of the

for FrTp\_CancelTransmitRequest, FrTp\_CancelReceiveRequest and FrTp\_ChangeParameterRequest APIs

• Added information about selection of

• Updated FrTp\_ChangeParameter API

• Use parameter PduInfoType in callback

FlexRay TP Protocol Engine

• Added support for TP receive

• Added FRTP222, FRTP223

• Legal disclaimer revised

• Legal disclaimer revised

• Modified FRTP195

RxIndication

cancelation

syntax

• Adapted to the 4.x TP API

• Removed private types

FrTp\_PduInfoType

[FrArTp\\_Init](#page-56-0)

4

Administration

Administration

Administration

Administration

Administration

5

3 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Layer

• Clarified the role and purpose of the

with respect to the PDU Router.

• Small layout adaptations made

• "Revision Information" added

• Correction in Interaction Diagram

• Added BSW00435 due to WP112

• Changing API FrTp\_Transmit

• Several wording corrections

• Legal disclaimer revised

Release 2.0 SWS Template.

• Various descriptions adapted in Chapter

• Adaptiation of chapter 5.4.2 to new SRS

• Document structure adapted to common

• "Advice for users" revised

• Document meta information extended

PduR\_FrTpChangeParameterConfirmation()

PduR\_FrTpCancelTransmitConfirmation()

4

functions

and

10

decision

Requirement

Administration

Administration

Administration

Administration

Administration • Initial Release

4 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Layer

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Layer

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-18-0) 19

[7.1 Overview](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Extensions of ISO 15765-2](#page-18-2) . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Connections](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Channels](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4 PDU Pools](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.5 Active Connections](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Protocol Processes](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 1:1 Connections](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1.1 1:1 Connection in a channel without Acknowledgement](#page-20-2) 21

[7.2.1.2 1:1 Connection in a channel with Acknowledgement](#page-22-0)

[7.2.1.3 1:1 Connection in a channel with Acknowledgement](#page-24-0)

[7.2.2 1:n Connections](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 Frame Layout](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.1 General](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.2 Single Frames \(SF-x\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.2.1 ISO 15765-2 Single Frame \(SF-I\)](#page-30-0) . . . . . . . . . . . 31 [7.3.2.2 Extended Single Frame \(SF-E\)](#page-31-0) . . . . . . . . . . . . 32 [7.3.3 First Frames \(FF-x\)](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.3.1 First Frame ISO 15765-2 \(FF-I\)](#page-32-1) . . . . . . . . . . . . 33 [7.3.3.2 First Frame Extended \(FF-E\)](#page-33-0) . . . . . . . . . . . . . 34

6 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[without Retry](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23

[with Retry](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 PDU Router](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 Linklayer SDU Router](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 ECU State Manager](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 File structure](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4.1 Code file structure](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4.2 Design Rules](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Contents**

Layer

[7.3.4 Consecutive Frames](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.5 Flow Control \(FC\)](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.6 Acknowledgement Frame \(AF\)](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.3.7 Error Handling of the FT Field](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.3.8 Addressing Errors](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4 Further Principles of Working](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.4.1 Decision of Segmentation](#page-41-2) . . . . . . . . . . . . . . . . . . . . 42 [7.4.2 Scheduling of PDUs during Transmission](#page-42-0) . . . . . . . . . . . 43 [7.4.3 Detection of Receiving Connection](#page-42-1) . . . . . . . . . . . . . . . 43 [7.4.4 Single Frame Handling during Reception](#page-43-0) . . . . . . . . . . . 44 [7.4.5 Addressing with Meta Data](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [7.4.6 Sending and Receiving within the same connection](#page-44-0) . . . . . 45 [7.4.7 Behavior on Timeouts and Errors](#page-44-1) . . . . . . . . . . . . . . . 45 [7.4.7.1 Handling of negative TxConfirmations](#page-44-2) . . . . . . . . 45 [7.4.7.2 No Acknowledgement configured for the Channel](#page-45-0) . . 46

[7.4.7.3 Acknowledgement without Retry configured for the](#page-45-1)

[7.4.7.4 Acknowledgement with Retry configured for the](#page-46-0)

[7.4.8 Transmit Cancellation](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [7.4.9 Receive Cancellation](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.4.10 Parameter Changing](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4.11 Data Handling, Block Size and WAIT-Frames](#page-48-1) . . . . . . . . . 49 [7.4.11.1 Unsegmented Transfer](#page-49-0) . . . . . . . . . . . . . . . . . 50 [7.4.11.2 Segmented Transfer](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [7.4.11.3 Buffer Locking](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [7.4.11.4 Data Bytes in First Frames](#page-52-0) . . . . . . . . . . . . . . . 53 [7.4.12 Ignored Frames](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.5 Buffer Access Modes in the FlexRay Interface](#page-52-2) . . . . . . . . . . . . . . 53 [7.6 Error Classification](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.1 Development Errors](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.2 Runtime Errors](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.3 Production Errors](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6.4 Extended Production Errors](#page-53-4) . . . . . . . . . . . . . . . . . . . 54 [7.7 Security Events](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[8 API specification](#page-54-1) 55

7 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[8.1 Imported types](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2 Type definitions](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3 Function definitions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1 Standard functions](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1.1 FrArTp\\_GetVersionInfo](#page-55-2) . . . . . . . . . . . . . . . . . 56 [8.3.2 Initialization and Shutdown](#page-56-1) . . . . . . . . . . . . . . . . . . . 57 [8.3.2.1 FrArTp\\_Init](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.2.2 FrArTp\\_Shutdown](#page-56-3) . . . . . . . . . . . . . . . . . . . 57 [8.3.3 Normal Operation](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58

[Channel](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . 46

[Channel](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47

Layer

[8.3.3.1 FrArTp\\_Transmit](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [8.3.3.2 FrArTp\\_CancelTransmit](#page-58-0) . . . . . . . . . . . . . . . . 59 [8.3.3.3 FrArTp\\_CancelReceive](#page-58-1) . . . . . . . . . . . . . . . . 59 [8.3.3.4 FrArTp\\_ChangeParameter](#page-59-0) . . . . . . . . . . . . . . . 60

[8.4 Callback notifications](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.4.1 FrArTp\\_TriggerTransmit](#page-59-2) . . . . . . . . . . . . . . . . . . . . . 60 [8.4.2 FrArTp\\_RxIndication](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.4.3 FrArTp\\_TxConfirmation](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [8.5 Scheduled functions](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.5.1 FrArTp\\_MainFunction](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . 62 [8.6 Expected interfaces](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.1 Mandatory interfaces](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.2 Optional interfaces](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.7 Service Interfaces](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[9 Sequence diagrams](#page-64-0) 65

[9.1 N-SDU Transmission](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.1.1 Unsegmented N-SDU Transmission](#page-64-2) . . . . . . . . . . . . . . 65 [9.1.2 Segmented N-SDU Transmission without Retry](#page-65-0) . . . . . . . . 66 [9.1.3 Segmented N-SDU Transmission with Retry](#page-66-0) . . . . . . . . . 67 [9.1.3.1 N-PDU Transmission during N-SDU Transmission](#page-67-0) . . 68 [9.1.4 N-PDU Data Copying during N-SDU Transmission](#page-67-1) . . . . . . 68 [9.1.4.1 Transmit Cancellation](#page-68-0) . . . . . . . . . . . . . . . . . 69

[9.2 N-SDU Reception](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.2.1 Unsegmented N-SDU Reception](#page-68-2) . . . . . . . . . . . . . . . . 69 [9.2.2 N-PDU Data Copying during Unsegmented N-SDU Reception](#page-69-0) 70 [9.2.3 Segmented N-SDU Reception](#page-70-0) . . . . . . . . . . . . . . . . . 71 [9.2.4 Wait for Buffer during Segmented N-SDU Reception](#page-71-0) . . . . . 72 [9.2.5 N-PDU Data Copying during Segmented N-SDU Reception](#page-72-0) . 73 [9.2.6 N-PDU Transmission during N-SDU Reception](#page-72-1) . . . . . . . . 73 [9.2.7 Receive Cancellation](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74

[10 Configuration specification](#page-74-0) 75

8 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[10.1 How to read this chapter](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2 Containers and configuration parameters](#page-74-2) . . . . . . . . . . . . . . . . . 75 [10.2.1 FrArTp](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.2 FrArTpGeneral](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.2.3 FrArTpChannel](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2.4 FrArTpPdu](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.5 FrArTpConnection](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.6 FrArTpTxSdu](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.7 FrArTpRxSdu](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.2.8 FrArTpMultipleConfig](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . 99 [10.3 Published Information](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [10.4 Important Issues on Configuration](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100 [10.4.1 Start and Stop of the Timing Parameters](#page-99-2) . . . . . . . . . . . 100 [10.4.2 How to get an ISO 15765-2 compliant Channel / Connection](#page-100-0) 101

Layer

[10.4.3 Dependencies among the Parameters](#page-100-1) . . . . . . . . . . . . . 101 [10.4.4 Timing Constraints](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102

[10.4.6 Configuration Requirements on the FlexRay Interface](#page-102-0) . . . . 103

[Transport Layer](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . 102

[10.4.5 Configuration Requirements on the FlexRay AUTOSAR](#page-101-1)

[A Not applicable requirements](#page-103-0) 104

9 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Layer

<span id="page-9-0"></span>**1 Introduction and functional overview**

whether a transport protocol has to be used or not.

I/O Drivers

Driver for FlexRay Transceiver

IPDU Multiplexer

Communication

Secure Onboard

External FlexRay Controller (e.g. MFR 4200)

L-SDU.

This specification describes the functionality, API and the configuration for the AU-

The FlexRay AUTOSAR Transport Layer module resides between the PDU Router [\[1\]](#page-12-3) and Linklayer SDU Router [\[2\]](#page-12-4), which in turn connects to the FlexRay Interface [\[3\]](#page-12-5) (see Figure [1.1,](#page-9-1) according to [\[4\]](#page-12-6)). The main purpose of FlexRay AUTOSAR Transport Layer module is segmentation and reassembly of messages that do not fit in a single FlexRay

The PDU Router deploys I-PDUs of AUTOSAR COM or DCM to different communication protocols. The routing through a network system type (e.g. CAN, LIN and FlexRay) depends on the I-PDU identifier. The PDU-Router is also in charge of determining

The FlexRay Interface (FrIf) provides mechanisms to access a FlexRay bus channel regardless of its location (µC internal/external). It abstracts from the location of FlexRay controllers (on chip / onboard), the ECU hardware layout and the number of FlexRay drivers. The FrIf is in charge to route received PDUs via LSduR to the FlexRay AU-

TOSAR Transport Layer module, the PDU Router, the FlexRay NM and the XCP.

Communication Services

Diagnostic Log

and Trace

Communication Hardware Abstraction

FlexRay Interface

L-SDU Router

Driver for external FlexRay Controller

**Host µC** Internal FlexRay Controller

DIO Driver SPIHandlerDriver

External FlexRay Transceiver (e.g. TJA 1080)

<span id="page-9-1"></span>**Figure 1.1: AUTOSAR FlexRay Layered Architecture**

10 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

FlexRay AUTOSAR Transport Protocol

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

PDU Router

Communication Drivers

FlexRay State Manager

FlexRay NM

Generic NM Interface

**Data lines**

**Control/status lines**

Driver for internal FlexRay Controller

TOSAR Basic Software module FlexRay AUTOSAR Transport Layer (FrArTp).

Layer

Among others, the FlexRay AUTOSAR Transport Layer includes the following features:

• Configurable to be compliant to ISO 15765-2 regarding frame layout and se-

This specification supports only the AUTOSAR FlexRay transport protocol derived from ISO 15765-2, which was used as standard in AUTOSAR release 3.x and below. Since AUTOSAR release 4.0, the standard FlexRay transport layer [\[5\]](#page-12-7) is compatible to ISO 10681-2. For AUTOSAR release 3.2, a back port of the ISO 10681-2 compliant FlexRay transport layer has been created as a separate document named FlexRay ISO Transport Layer. Thus, both in AUTOSAR release 3.2 and 4.0, users must be cautious in

It is an AUTOSAR decision to base the specification of Basic Software modules on existing standards. The FlexRay AUTOSAR Transport Layer specification is based on the international standard ISO 15765-2 [\[6\]](#page-12-8) (Diagnostics on CAN), which is the most

The basic idea is to have an ISO 15765-2 [\[6\]](#page-12-8) compliant Transport Layer, which allows by the means of static configuration to add one or more optional features (like acknowledgement) per channel independently of each other. Of course, by adding such a

Additionally, the features are deactivatable at compile time. Even if they are compiled

The rationale behind some of the provided features is the usage of this transport layer

Since addressing within ISO 15765-2 [\[6\]](#page-12-8) is specific for the CAN bus system (CAN identifier), it is obvious that another approach is taken within FlexRay AUTOSAR Transport

Although FlexRay transport protocol is at first set to vehicle diagnostic systems, it has been developed to also deal with requirements from other FlexRay based systems

11 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

choosing which specification to use for FlexRay Transport Layer.

feature the compliance to [\[6\]](#page-12-8) gets lost for this particular channel.

not only for diagnostic purposes but also for Inter-ECU communication.

in, they are still deactivatable by static configuration.

• Segmentation of data in send direction

• Collection of data in receive direction

• Acknowledgement (and Retry)

• 2 or 4 Bytes address information

• Transfer of up to 2<sup>32</sup>-1 Bytes payload

• 1:1 and 1:n connections

• Control of data flow

• Detection of errors

quences

common in automotive area.

needing a transport layer protocol.

Layer.

Layer

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

**Acronym: Description:**

**Abbreviation: Description:**

FC Flow Control FF First Frame Fr FlexRay

FrIf FlexRay Interface

AF Acknowledgement Frame CF Consecutive Frame COM AUTOSAR COM module

PCI Protocol Control Information

FrTp FlexRay Transport Layer LSduR Linklayer SDU Router NM Network Management PDU Protocol Data Unit PduR PDU Router SDU Service Data Unit SF Single Frame

XCP Universal Calibration Protocol

FrIsoTp FlexRay ISO Transport Layer (ISO 10681-2)

ule that are not included in the [\[7,](#page-12-9) AUTOSAR glossary].

Frame Synonymous for N-PDU or L-SDU.

Message Synonymous for N-SDU or I-PDU.

The glossary below includes acronyms and abbreviations relevant to the FrArTp mod-

Channel A channel hosts a group of connections sharing the properties configurable by the parameters in section [10.2.](#page-74-2) Connection Communication path between two nodes (1:1) or one node and the network

I-PDU PDU of the AUTOSAR COM module; corresponds to an N-SDU of the FlexRay

L-SDU This is the SDU of the FlexRay Interface. It represents the same entity as the

L-SDU ID Unique identifier of an L-SDU; used by the LSduR to interact with the FlexRay

N-PDU This is a PDU of the FlexRay AUTOSAR Transport Layer, which is given to the

N-SDU This is the SDU of the FlexRay AUTOSAR Transport Layer. In the AUTOSAR

N-SDU ID Unique identifier of an SDU; used by upper layers such as the PDU Router to interact with the FlexRay Transport Layer.

PDU pool Set of FlexRay N-PDUs that share the same size and same addressing type. **Table 2.1: Acronyms used in the scope of this Document**

FrArTp FlexRay AUTOSAR Transport Layer (derived from ISO 15765-2)

**Table 2.2: Abbreviations used in the scope of this Document**

12 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Transport Layer.

Interface.

(1:n), characterized by the parameters in section [10.2.](#page-74-2)

N-PDU, but from the FlexRay Interface's point of view.

protocol control information and the payload (N-SDU).

architecture, it is a set of data exchanged with the PDU Router.

FlexRay Interface via LSduR for Sending. It consists of address information,

Layer

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-12-5"></span>[3] Specification of FlexRay Interface

– Part2: Network layer services

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_FlexRay

<span id="page-12-11"></span>[9] Requirements on FlexRay

<http://www.flexray.com/>

<span id="page-12-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-12-9"></span>[7] Glossary

<span id="page-12-6"></span>[4] Layered Software Architecture

<span id="page-12-4"></span>[2] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-12-7"></span>[5] Specification of FlexRay ISO Transport Layer

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-12-10"></span>[8] General Specification of Basic Software Modules

<span id="page-12-12"></span>[10] General Requirements on Basic Software Modules

<span id="page-12-13"></span>[11] FlexRay Communications System Protocol Specification V2.1

General], which is also valid for FlexRay AUTOSAR Transport Layer.

quired specification for FlexRay AUTOSAR Transport Layer.

<span id="page-12-8"></span>[6] ISO 15765-2 – Road vehicles – Diagnostics on Controller Area Networks (CAN)

AUTOSAR provides a General Specification on Basic Software modules [\[8,](#page-12-10) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-12-3"></span>[1] Specification of PDU Router

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

Layer

<span id="page-13-0"></span>**4 Constraints and assumptions**

klayer SDU Router and a single upper PDU Router.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

AUTOSAR architecture defines protocol specific transport layer (CanTp, LinTp, Fr[Ar]Tp, etc.). The FlexRay AUTOSAR Transport Layer covers only FlexRay trans-

The FlexRay AUTOSAR Transport Layer has an interface to a single underlying Lin-

The FlexRay AUTOSAR Transport Layer can always be used for applications if the

14 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-13-1"></span>**4.1 Limitations**

port protocol specifics.

FlexRay protocol was used.

Layer

<span id="page-14-0"></span>**5 Dependencies to other modules**

the interactions.

<span id="page-14-1"></span>**5.1 PDU Router**

port Layer module:

• **PduR\_FrArTpStartOfReception**

• **PduR\_FrArTpCopyRxData**

• **PduR\_FrArTpRxIndication**

This section sets out relations between the FlexRay AUTOSAR Transport Layer module (FrArTp) and other AUTOSAR Basic Software modules. It contains brief descriptions of the services of the FrArTp that are called by other modules and of the services of other modules that are called by the FrArTp. The following picture gives a brief overview of

**Figure 5.1: FrArTp interactions**

The following services of the PDU Router are called by the FlexRay AUTOSAR Trans-

By this API service, the FlexRay AUTOSAR Transport Layer module informs the upper layer (e.g. DCM via PDU Router) that a new message is being received.

By this API service, the FlexRay AUTOSAR Transport Layer module provides the

data of one received segmented message part (N-PDU) to the upper layer.

15 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Layer

By this API service, the FlexRay AUTOSAR Transport Layer module indicates the

By this API service, the FlexRay AUTOSAR Transport Layer module asks the upper layer (e.g. DCM via PDU Router) of the message to provide data for the

By this API service, the FlexRay AUTOSAR Transport Layer module confirms the (un)successful sending of the complete message (N-SDU) to the actual sender

By this API service, the sending of a message (N-SDU) is cancelled. This service

By this API service, the receiving of a message (N-SDU) is cancelled. This ser-

By this API service, the STmin and BS values of a connection can be changed.

The following services of the Linklayer SDU Router are called by the FlexRay AU-

The following services of the FlexRay AUTOSAR Transport Layer module are called by

16 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

By this API service, the sending of a frame (N-PDU) is triggered. Depending on configuration on the FlexRay Interface, the N-PDU is sent immediately or after

The following services of the FlexRay AUTOSAR Transport Layer module are called by

By this API service, the sending of a message (N-SDU) is triggered.

completed (un)successful reception of a message (N-SDU).

• **PduR\_FrArTpCopyTxData**

• **PduR\_FrArTpTxConfirmation**

(e.g. DCM).

• [FrArTp\\_Transmit](#page-57-2)

• [FrArTp\\_CancelTransmit](#page-58-2)

is optional (per channel).

• [FrArTp\\_CancelReceive](#page-58-3)

vice is optional (per channel).

• [FrArTp\\_ChangeParameter](#page-59-3)

<span id="page-15-0"></span>**5.2 Linklayer SDU Router**

TOSAR Transport Layer module:

the Linklayer SDU Router:

• LSduR\_FrArTpTransmit

• [FrArTp\\_RxIndication](#page-60-1)

the call of [FrArTp\\_TriggerTransmit](#page-59-4).

the PDU Router:

next segmented message part (N-PDU).

Layer

By this API service, the FlexRay Interface indicates via Linklayer SDU Router the reception of an FrArTp frame (N-PDU, please do not mistake this with a FlexRay

By this API service, the FlexRay Interface confirms via Linklayer SDU Router the (un)successful sending of the frame containing the N-PDU over the FlexRay

By this API service, the FlexRay Interface, via Linklayer SDU Router, makes the FrArTp to copy the N-PDU into the buffer provided by the FlexRay Interface. The FlexRay interface then can start sending the FlexRay frame containing the N-

By this API service, all global variables are initialized and each connection is set

By this API service, all pending transport connections are closed, resources are

For details, refer to the section 5.1.6 "Code file structure" in CP\_SWS\_BSWGeneral.

dThe source code of the FrArTp shall not be processor and compiler dependent.c

17 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

frame) to the FrArTp. The FrArTp then processes this frame.

The following services of the FrArTp are called by the ECU State Manager:

• [FrArTp\\_TxConfirmation](#page-61-3)

• [FrArTp\\_TriggerTransmit](#page-59-4)

<span id="page-16-0"></span>**5.3 ECU State Manager**

• [FrArTp\\_Init](#page-56-0)

<span id="page-16-1"></span>**5.4 File structure**

<span id="page-16-3"></span>**5.4.2 Design Rules**

<span id="page-16-4"></span>**[SWS\_FrArTp\_00213]**

*Upstream requirements:* [SRS\\_BSW\\_00006](#page-17-1)

<span id="page-16-2"></span>**5.4.1 Code file structure**

into the idle state.

• [FrArTp\\_Shutdown](#page-56-4)

freed and the module is stopped.

network.

PDU.

Layer

[\[SWS\\_FrArTp\\_00201\]](#page-18-4)

[\[SWS\\_FrArTp\\_00213\]](#page-16-4)

[\[SWS\\_FrArTp\\_00147\]](#page-56-5)

[\[SWS\\_FrArTp\\_00291\]](#page-54-0)

[\[SWS\\_FrArTp\\_00148\]](#page-56-6)

[\[SWS\\_FrArTp\\_00215\]](#page-55-3)

[\[SWS\\_FrArTp\\_00149\]](#page-57-3)

[\[SWS\\_FrArTp\\_00147\]](#page-56-5)

[\[SWS\\_FrArTp\\_00179\]](#page-53-6)

[\[SWS\\_FrArTp\\_00104\]](#page-48-2)

[\[SWS\\_FrArTp\\_00099\]](#page-46-2)

[\[SWS\\_FrArTp\\_00180\]](#page-101-2) [\[SWS\\_FrArTp\\_00181\]](#page-101-3)

[\[SWS\\_FrArTp\\_00149\]](#page-57-3) [\[SWS\\_FrArTp\\_00154\]](#page-59-5)

The following tables reference the requirements specified in [\[9\]](#page-12-11) and [\[10\]](#page-12-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

above the µC Abstraction Layer (MCAL) shall not be processor and

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Modules shall check passed API

<span id="page-17-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FrArTp\\_00179\]](#page-53-6)

Modules shall not return specific development error codes via the API

Modules shall apply a naming rule for enabling/disabling the existence of

implementation shall be independent of the network configuration

services shall not be operational before initializing the module.

support per connection the ISO 10681-2 / ISO 15765-2 service N\_

shal be provided at any time

**Table 6.1: Requirements Tracing**

18 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

parameters for validity

compiler dependent.

<span id="page-17-2"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-17-1"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-17-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-17-14"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-17-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-17-12"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-17-8"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-17-13"></span>**[SRS\_Fr\_05075]** The FlexRay Transport Layer

<span id="page-17-6"></span>**[SRS\_Fr\_05089]** The FlexRay Transport Layer

the API

<span id="page-17-10"></span>**[SRS\_Fr\_05088]** FlexRay Transport Layer's variables

<span id="page-17-4"></span>**[SRS\_Fr\_05090]** The FlexRay Transport Layer shall

<span id="page-17-3"></span>**[SRS\_Fr\_05093]** A cancellation service of transmission

shall be initialized

ChangeParameter

<span id="page-17-11"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

configuration

<span id="page-17-0"></span>**6 Requirements Tracing**

Layer

<span id="page-18-0"></span>**7 Functional specification**

capabilities for PDU pools and connections.c

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-17-2)

<span id="page-18-2"></span>**7.1.1 Extensions of ISO 15765-2**

• Transmission cancellation

• Up to 2<sup>32</sup>-1 Byte message length

2 will be marked as Not compliant to ISO 15765-2.

<span id="page-18-4"></span>**[SWS\_FrArTp\_00201]**

to the same version.c

<span id="page-18-1"></span>**7.1 Overview**

and post-compile time:

<span id="page-18-3"></span>**7.1.2 Connections**

c

The FlexRay AUTOSAR Transport Layer module (FrArTp) offers services for segmentation, transmission with flow control, and reassembly of messages (N-SDUs). Its main purpose is to transfer messages that may or may not fit in a single FlexRay frame.

**[SWS\_FrArTp\_00192]** dThe FlexRay AUTOSAR Transport Layer provides full duplex

dThe FrArTp shall perform a preprocessor-check if its source and header files belong

**[SWS\_FrArTp\_00009]** dBeside the features according to ISO 15765-2 (7 byte data per frame, 4 kByte message length, unsegmented 1:n connections, multiple logical channels concurrently, flow control, service request confirmation) it allows to configure independently of each other the following features for a specific channel at both pre-

For the rest of this document, sections or features that are not compliant to ISO 15765-

Connections are used to transfer data from one sender to one (1:1) or more (1:n) receivers. Connections with one sender and one receiver are bi-directional; data can be transferred in both directions. To transport parts of a possibly much larger message,

19 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

• Acknowledgement (with or without Retry) for 1:1 connections

• Segmented 1:n connections (without flow control)

Layer

connections use FlexRay PDUs that are grouped into PDU pools. Connections may specify a number of prioritized PDUs that must be reserved for exclusive use as long

A Channel is used to group several connections with similar properties and to manage access to the transport PDUs. Consequently, the channel itself carries all relevant properties, like addressing type, timing and handshake parameters, and acknowledgement and retry capability, and the transport PDUs of at most one received and one

A PDU pool is a conceptional element, which groups the transport PDUs of several channels. The PDUs in a PDU pool need to have identical PDU sizes and addressing type. For a specific ECU, a PDU pool is either received or transmitted. The PDUs in a PDU pool may be used by one or more channels. To ensure the pool semantics in a configuration, channels must reference either all PDUs of a Pool, or none. It must also be ensured that no two connections assigned to the same PDU pool have identical addresses. The PDUs of a PDU pool are evenly distributed to all open connections at runtime, but only after all PDU required by open connections with prioritized PDUs

The maximum number of concurrently active connections is configurable separately for each channel via [FrArTpConcurrentConnections](#page-83-0). This number can range from one connection at a time to all connections of the channel. For each active connection, two separate state machines are required, because connections can be bi-directional. These state machines belong to the channel, and are therefore associated with the

State machines are assigned to connections at runtime when a new data-transmission is requested, or when frames of an incoming connection are received. When the maximum number of state machines is reached, further transmission requests or new in-

For each state machine, a RAM buffer will be needed to store the content of the next to-be-transmitted frame(s) until enough data is available, and until the frame has been

20 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

coming connections must be rejected or ignored, respectively.

transferred to FrIf via [FrArTp\\_TriggerTransmit](#page-59-4).

as the connection is active.

<span id="page-19-0"></span>**7.1.3 Channels**

transmitted PDU pool.

<span id="page-19-1"></span>**7.1.4 PDU Pools**

have been assigned.

<span id="page-19-2"></span>**7.1.5 Active Connections**

PDU pool used by this channel.

Layer

There are, as will be shown later on, different types of First Frames and Single Frames, but in the sequence diagrams, always FF or SF will be used, regardless of the concrete

This type of connections exists between two nodes and is bidirectional. Within the

When a message does not exceed the possible amount of payload for a SF (which can be derived from the N-PDU length, [FrArTpAdrType](#page-83-1) and [FrArTpLm](#page-84-0)), there is no

<span id="page-20-3"></span>**Figure 7.1: Unsegmented 1:1 transfer without acknowledgement**

The sending Transport Layer packs the payload (N-SDU) into an N-PDU and sends it

In case a message does not fit into an SF, it needs to be split up into several parts and flow control is applied to control the data flow taking into account the needs of the

21 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

to the receiving Transport Layer. This is done via a Single Frame (SF).

In this case, the transfer takes place as shown in Figure [7.2:](#page-21-0)

FlexRay AUTOSAR Transport Layer, the following subtypes are possible.

<span id="page-20-2"></span>**7.2.1.1 1:1 Connection in a channel without Acknowledgement**

<span id="page-20-0"></span>**7.2 Protocol Processes**

<span id="page-20-1"></span>**7.2.1 1:1 Connections**

**Unsegmented Transfer**

**Segmented Transfer**

receiver.

need to segment this message.

The transfer takes place as illustrated in Figure [7.1:](#page-20-3)

sub type.

Layer

<span id="page-21-0"></span>**Figure 7.2: Segmented 1:1 transfer without acknowledgement**

The transfer starts with sending a First Frame (FF) from the sender to the receiver. This frame contains the length of the whole message (e.g. 1000 Byte) and even the

The receiving peer reacts to the reception of a FF with sending of a Flow Control frame (FC) back to the sender. This FC frame contains the value of three parameters: FS,BS

The sender shall abort the transfer, because the receiver has not enough buffer

There shall be a statically defined upper limit ([FrArTpMaxWft](#page-86-0)) for the number of allowed WT's. If this number has been reached, the transmission shall be aborted and

BS specifies the block size. This is the number of Consecutive Frames (CF) the sender is allowed to send between two FC Frames. The possible range is from 0x00 to 0xFF, whereas 0x00 states that no more FC Frames will be transmitted by the receiver, i.e.

22 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

within PduR\_FrArTpTxConfirmation, the result E\_NOT\_OK shall be returned.

FS states the flow status. The possible values are:

The sender can continue transmitting the message

The sender shall wait for another FC frame.

space for the whole message available.

the whole message shall be sent in one big block.

first data bytes.

and STmin.

• **WT:** Wait

• **CTS:** Clear To Send

• **OVFLW:** Overflow

Layer

STmin defines the minimum gap between two CFs in milliseconds or microseconds. The valid values range from 0x00 to 0x7F and from 0xF1 to 0xF9. The range from 0x00 to 0x7F specifies the minimum gap in milliseconds (0ms .. 127ms), the one from 0xF1 to 0xF9 defines the gap in microseconds (100 µs, 200 µs, .. 900 µs). The supported values of STmin are restricted by the placement of N-PDUs in FlexRay cycles, and are

The alternating transmission of CF blocks and a FC frame lasts, until the whole mes-

The STmin parameter can be changed during runtime by using the respective API call.

This section is Not compliant to ISO 15765-2 and describes how a simple acknowl-

This is mostly done like in section Unsegmented Transfer of section [7.2.1.1,](#page-20-2) except that there is an additional Acknowledge Frame (AF) which is sent from the receiver to the

<span id="page-22-1"></span>**Figure 7.3: Unsegmented 1:1 transfer with Acknowledgement without Retry**

The AF contains among others the field ACK, which has two possible values, Positive Acknowledgement (POS\_ACK) or Negative Acknowledgement (NEG\_ACK). Thus, the sender is informed about the (un)successful reception of a message by the receiving peer. If the FS field of an AF frame (see section [7.3.6\)](#page-37-0) contains the value WT, another

23 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-22-0"></span>**7.2.1.2 1:1 Connection in a channel with Acknowledgement without Retry**

subject to the jitter created by the placement of N-PDUs in the slots of a cycle.

sage is sent.

edgement mechanism looks like.

sender. This is illustrated in Figure [7.3:](#page-22-1)

AF, up to [FrArTpMaxRn](#page-86-1), will arrive.

**Unsegmented Transfer**

Layer

This is done very similar to section Segmented Transfer of section [7.2.1.1.](#page-20-2) There are

The first difference is the transmission of an AF after the last block, because this one has to be acknowledged as well. This frame is similar to an ordinary Flow Control frame but contains additionally the ACK parameter (for positive or negative acknowledgement) and the sequence number of the first faulty frame of the transmitted block.

The second difference is the transmission of an AF with a negative acknowledgement after a block in which an error occurred. This AF also contains the sequence number

The third difference is, that the block size shall be in the range from 1 to 16 (due to the

<span id="page-23-0"></span>**Figure 7.4: Segmented 1:1 transfer with Acknowledgement without Retry**

Obviously, the acknowledgement is done on a "per block" basis, depending on the

In case of a negative acknowledgement after a block (in that case instead of an FC frame an AF with a negative acknowledgement is sent to the sender and the receiver aborts the reception and indicates an appropriate result to its upper layer (PduR\_FrArTpRxIndication) the sender aborts the transmission and informs its upper

24 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Segmented Transfer**

only three differences:

current block size.

layer (PduR\_FrArTpTxConfirmation).

of the first faulty or missing frame.

4 bit sequence number, see section [7.3.4\)](#page-34-0)

The procedure can be seen in Figure [7.4:](#page-23-0)

Layer

<span id="page-24-0"></span>**7.2.1.3 1:1 Connection in a channel with Acknowledgement with Retry**

This section is quite similar to the corresponding one in section [7.2.1.2.](#page-22-0) The only difference is that in case of a negative acknowledgement the frame is retransmitted.

<span id="page-24-1"></span>**Figure 7.5: Unsegmented 1:1 transfer, Acknowledgement with Retry configured, Positive**

<span id="page-24-2"></span>**Figure 7.6: Unsegmented 1:1 transfer, Acknowledgement with Retry configured, Nega-**

If in Figure [7.6](#page-24-2) the second try of sending the message also failed, there would be a

In order to prevent infinite retransmissions in the case of a permanent failure, an upper limit ([FrArTpMaxRn](#page-86-1)) has to be defined. If the number of retries has reached this value, the transmission of the corresponding message shall be stopped and within PduR\_FrArTpTxConfirmation and PduR\_FrArTpRxIndication, an adequate result (see

25 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

This section is Not compliant to ISO 15765-2

This behavior is depicted in Figure [7.5](#page-24-1) and Figure [7.6:](#page-24-2)

**Unsegmented Transfer**

**Acknowledgement**

**tive Acknowledgement**

third one and so on.

section 8.2.1) shall be returned.

Layer

Compared to the segmented transfer in section [7.2.1.2,](#page-22-0) the difference is the Retry

In the case a negative acknowledge arrives at the sender, this also contains the sequence number of the first faulty frame in the currently transmitted block. Now the sender transmits, starting with the stated sequence number, all remaining frames of

In order to prevent infinite retransmissions in case of a permanent failure, the parame-

<span id="page-25-0"></span>**Figure 7.7: Segmented 1:1 transfer with Acknowledgement with Retry**

If the retry starts with a lower sequence number than requested, this shall be tolerated, i.e. all frames until the requested shall be ignored and errors within the ignored frames shall be ignored, too. If it starts with a higher number than requested, this shall lead to

When using the Retry mechanism, the FlexRay AUTOSAR Transport Layer module

26 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

transfers blocks using the Alternating Block Mechanism. This works as follows:

another negative acknowledgement after the block end.

**Alternating Block Mechanism**

The Retry mechanism is shown in Figure [7.7](#page-25-0) for the case of a block size of 4:

mechanism and, coming with it, the alternating block mechanism.

**Segmented Transfer**

The Retry mechanism works as follows:

ter [FrArTpMaxRn](#page-86-1) limits the retry attempts.

the just transmitted block again.

Layer

The first block is transferred using normal CF frames. The second block is transferred using CF2 frames, the third one with CF frames and so on. When a retry occurs, a CF block is again transferred with CF frames and, of course, a CF2 block is retried with

This mechanism ensures correct behavior in case at the block end an FC frame is lost, especially if it is an FC with flow status CTS, by allowing the detection of the

In the case of 1:n connections (1 sender, multiple receivers) there is no further distinction in subtypes (with or without acknowledgement). The reason for this is that the size of the receiving group is often not known a priori, so it is not possible to apply flow control or acknowledgement mechanisms to 1:n connections. Therefore, the only

This is exactly the same like in the section Unsegmented Transfer of section [7.2.1.1.](#page-20-2)

The only difference is the multiple receivers instead of one. Thus, the procedure looks

**Figure 7.8: Unsegmented 1:n transfer**

27 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

distinction made is between unsegmented and segmented transfer.

1:n connections are unidirectional by nature.

CF2 frames.

unnecessary retries.

<span id="page-26-0"></span>**7.2.2 1:n Connections**

**Unsegmented Transfer**

like the following:

Layer

One sender sends its message to a group of receivers.

transfer only consists of a FF and the number of necessary CFs.

Since no flow control or acknowledgement is possible in this case, a segmented 1:n

**Figure 7.9: Segmented 1:n transfer**

When an error occurs, the reception will be terminated, and the appropriate result will

The distance of consecutive CFs is defined by the configuration parameter [FrArTp-](#page-87-0)

As seen in section [7.2](#page-20-0) there are different types of frames. A detailed explanation of all

28 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[StMinGrpSeg](#page-87-0), similar to [FrArTpStMin](#page-87-1) for segmented 1:1 connections.

**Segmented Transfer**

Not compliant to ISO 15765-2

be given within PduR\_FrArTpRxIndication().

The general structure of a frame is shown in [7.1:](#page-0-0)

<span id="page-27-0"></span>**7.3 Frame Layout**

the types follows below.

<span id="page-27-1"></span>**7.3.1 General**

Layer

**Address Information Protocol Control Information Data (Payload)**

the remaining space (bits) in the N-PDU shall be set to 0.c

1 Byte Addressing Not compliant to ISO 15765-2

2 Byte Addressing Not compliant to ISO 15765-2

(PCI) varies from frame type to frame type.

table (the mentioned bytes and nibbles regard to the PCI):

cal" or for "Functional" addressing.

addressable.

**Table 7.1: Structure of a FlexRay AUTOSAR transport protocol frame**

It is common to all frames that they are headed by address information. Depending on static configuration (per channel), in a way whether 1 Byte or 2 Byte addressing is used, this address information consists of 1 Byte for Target Address and 1 Byte for Source Address or 2 Bytes for Target address and 2 Bytes for Source Address. Since it depends on the interpretation of the address information, it is not further specified whether this address information is utilized for the in automotive area so called "Physi-

**[SWS\_FrArTp\_00255]** dWhen the FrArTp frame does not require the whole length of its N-PDU (in a SingleFrame, a FirstFrame, or the last ConsecutiveFrame in a transfer),

> **Target Adress (8 Bit) Source Address (8 Bit) Table 7.2: Address header for 1 Byte addressing**

For both target and source address 1 Byte is provided, so up to 256 receivers are

**Target Adress (16 Bit) Source Address (16 Bit) Table 7.3: Address header for 2 Byte addressing**

As seen in Table [7.1,](#page-0-0) frames generally consist of the address information, protocol control information and the data. The length and content of the protocol control information

Before explaining the details of each frame, a short overview is given by the following

29 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Looking at this scheme it is possible to address up to 65536 different receivers.

Layer

**5th Byte**

**[SWS\_FrArTp\_00021] Overview of the different frames format** d

**2nd Byte** **3rd Byte**

YES SF-I 0x0 DL data ISO 15765-2

YES FF-I 0x1 DL data ISO 15765-2 First

YES CF 0x2 SN data ISO 15765-2

NO CF2 0x6 SN data Consecutive

FC 0x3 FS BS STmin – – (ISO 15765-2)

In case a protocol value transmitted over the bus consists of more than 1 Byte (e.g. Source Address and Target Address when using 2-Byte addressing), the endianness

**[SWS\_FrArTp\_00022]** dAn SF is sent when a message does not exceed the available amount of payload of this frame type or if ISO 15765-2 [\[6\]](#page-12-8) compliance is required. To be compliant with ISO 15765-2 [\[6\]](#page-12-8) on the one hand and to allow using the possibilities of FlexRay on the other hand, there are two types of Single Frames. In ISO 15765-2 [\[6\]](#page-12-8) compliant channels only SF-I is allowed, in non ISO 15765-2 compliant channels (i.e.

30 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**4th Byte**

DL data Extended Single

DL Extended First

/ SN (4 Bit)

**ISO 15765-2**

YES / NO

**Endianness**

<span id="page-29-0"></span>**7.3.2 Single Frames (SF-x)**

c

**Name**

**1st Nibble**

NO SF-E 0x4 Res

NO FF-E 0x5 Res

**2nd Nibble**

(0x0)

(0x0)

NO AF 0x7 FS BS STmin ACK (4 Bit)

shall be Most Significant Byte first, Least Significant Byte last.

**Note**: Unused bytes in this table shall be set to 0x00.

[FrArTpLm](#page-84-0) = [FRARTP\\_L4G](#page-84-1)) only SF-E is allowed.c

Layer

AUTOSAR CP R24-11

**Description**

Single Frame

Frame

Frame

Frame

Consecutive Frame

Frame used in Retry Channels

Flow Control Frame

– Acknowledgement Frame

<span id="page-30-0"></span>**7.3.2.1 ISO 15765-2 Single Frame (SF-I)**

PduInfoType struct in the configuration.

configuration and the addressing mode.c

shall be sent back to the sender in the cases above.

type.c

0x0.c

this length.c

**Error Handling**

**[SWS\_FrArTp\_00023]** dIn an SF-I the PCI consists of only one byte. This byte is divided in two parts, called FT (Frame Type) and DL (Data Length). Both parts are 4 Bit long. The FT field is common to every frame type because it identifies the respective

An SF-I looks as follows see Table [7.4](#page-0-0) (address information header is not depicted)

**Table 7.4: Single Frame ISO 15765-2**

**[SWS\_FrArTp\_00024]** dFor ISO 15765-2 Single Frames the FT field shall be set to

**[SWS\_FrArTp\_00025]** dThe DL field states the amount of the actual data bytes, according to ISO 15765-2 the values 0x1 - 0x7 (0x6 in [FRARTP\\_ISO6](#page-84-2) mode) are valid, so in an ISO 15765-2 compliant connection the size of the associated N-PDU has to be, depending on the addressing mode, 10 (9) or 12 (11) Bytes long, since the SF has

Including address information, the length of an SF-I reaches from 4 Byte (1 Byte payload, 1 Byte addressing) to 12 Bytes. The actual frame length can be derived considering the addressing mode and looking in the length statement of the corresponding

**[SWS\_FrArTp\_00028] DL field** dIncoming SF-I frames with an invalid DL value of 0x0 or higher than 0x7 (0x6 in [FRARTP\\_ISO6](#page-84-2) mode) shall be ignored. This shall also be done if a value arrives which is higher than the amount of payload that can be derived from the length statement of the corresponding PduInfoType struct in the

If acknowledgement is configured, additionally an AF with a negative acknowledgement

31 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**FT (4 Bit) DL (4 Bit) Data (1 - 7 Byte)**

Layer

<span id="page-31-0"></span>**7.3.2.2 Extended Single Frame (SF-E)**

254 Bytes for an unsegmented transfer.c

An SF-E looks as depicted in the Table [7.5](#page-0-0)

corresponding PduInfoType struct.

shall be sent back to the sender.c

set to 0x0.c

**Error Handling**

ignored.

nibble.

This section is Not compliant to ISO 15765-2.

**[SWS\_FrArTp\_00029]** dAn SF-E allows using the whole possible FlexRay payload of

**FT (4 Bit) Res (4 Bit) DL (8 Bit) Data (Length Depending on**

**Table 7.5: Single Frame Extended**

**[SWS\_FrArTp\_00030]** dThe PCI of an SF-E consists of two bytes. The FT field is 4 Bit long; for an SF-E, it shall be set to 0x4. The following nibble is reserved; it shall be

**[SWS\_FrArTp\_00031]** dThe next byte is the DL field and states the amount of payload contained in the SF-E. Depending on the configuration of the addressing mode (1 Byte or 2 Byte) and the length of the associated N-PDU, all values except 0x00 and above

The minimum length of such a frame is 5 Byte (1 Byte addressing, 1 Byte payload), the maximum is 254 Byte (FlexRay limit according to [\[11\]](#page-12-13)). The actual frame length can be derived considering the addressing mode and looking in the length statement of the

**[SWS\_FrArTp\_00286] DL field** dIf this field contains the value 0x00 or, depending on the addressing mode, a value higher than 0xFA or higher than 0xF8, the SF-E shall be

If acknowledgement is configured, additionally an AF with a negative acknowledgement

**[SWS\_FrArTp\_00287] General** dIf messages longer than allowed by ISO 15765-2 are not configured ([FrArTpLm](#page-84-0)) for the corresponding channel, this frame shall be ignored. This shall also be done if a value arrives which is higher than the amount of payload that can be derived from the length statement of the corresponding PduInfoType struct and the addressing mode or if a value different from 0x0 arrives in the reserved

32 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

0xFA (1 Byte addressing) or above 0xF8 (2 Byte addressing) are valid here.c

Layer

AUTOSAR CP R24-11

**configuration)**

If acknowledgement is configured, additionally an AF with a negative acknowledgement

**[SWS\_FrArTp\_00034]** dThe FrArTp takes the decision whether a message has to be segmented based on the message length, the possibility (depending on per channel configuration) to use SF-E frames and the size of the assigned N-PDU. Therefore, to

**[SWS\_FrArTp\_00035]** dTo enable compliance with ISO 15765-2 on the one hand and to allow messages longer than 2<sup>12</sup>-1 Byte on the other hand, there are several types of

**[SWS\_FrArTp\_00036]** dIt can be statically per channel configured, whether a First

**[SWS\_FrArTp\_00237]** dIn an FF-I the PCI consists of 2 Bytes. As in an SF, the FT

**FT (4 Bit) DL (12 Bit) Data (Length Depending on configuration) Table 7.6: First Frame ISO 15765-2**

**[SWS\_FrArTp\_00299]** dThe DL field contains the length of the whole message. Due

33 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

to the 12 bit length of this field, messages up to 2<sup>12</sup>-1 Bytes can be transferred.c

shall be sent back to the sender in the cases above.c

If a message does not fit into a SF, it has to be segmented.

start the transfer of such a long message, a First Frame is used.c

Frame can also start a segmented message in a 1:n connection.c

**[SWS\_FrArTp\_00037]** dFor a FF-I, the FT field shall be set to 0x1.c

<span id="page-32-0"></span>**7.3.3 First Frames (FF-x)**

First Frames.c

Not compliant to ISO 15765-2

**Note**: See section [7.4.1](#page-41-2) for more details.

<span id="page-32-1"></span>**7.3.3.1 First Frame ISO 15765-2 (FF-I)**

field is 4 Bit long, the DL field 12 Bit.c

An FF-I looks as depicted in the Table [7.6](#page-0-0)

Layer

The overall length of a First Frame including address information lasts (depending on

This maximum on its part depends on the use case (e.g. for communication with CAN for which full ISO 15765-2 compliance is necessary, it will be 10 or 12 (9 or 11 in [FRARTP\\_ISO6](#page-84-2) mode)) as well as on the size of the associated N-PDU. The actual amount of payload of an FF-I can be derived by considering the addressing type (1 or 2 Byte) and e.g. looking in the length designation of the corresponding PduInfoType

**[SWS\_FrArTp\_00039] DL field** dIncoming FF-I frames with DL = 0x000 shall be ignored. Moreover, if the DL value is lower than the possible (from the PDU size, the addressing type and the channel specific Long Messages switch derivable) payload of

If acknowledgment is configured, in all the cases above additionally an AF with a neg-

**[SWS\_FrArTp\_00238]** dIn an FF-E, the PCI consists of 5 Bytes. The FT field is 4 Bit

**FT (4 Bit) Res (4 Bit) DL (32 Bit) Data (Length Depending on**

**Table 7.7: First Frame Extended**

**[SWS\_FrArTp\_00054]** dThe DL field is 4 Byte long, so it allows transporting up to 2<sup>32</sup>-1

34 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

the per channel configuration) from 4 Byte to a connection specific maximum.

struct.

bytes.c

**Error Handling**

a SF, the frame shall also be ignored.

<span id="page-33-0"></span>**7.3.3.2 First Frame Extended (FF-E)**

This section is Not compliant to ISO 15765-2.

long, 4 Bits are reserved, the DL field 32 Bit.c

**[SWS\_FrArTp\_00055]** dThe FT field is set to 0x5.c

**[SWS\_FrArTp\_00056]** dThe Res field (reserved) is set to 0x0.c

An FF-E looks as depicted in the Table [7.7](#page-0-0)

ative acknowledgement shall be sent back to the sender.c

Layer

AUTOSAR CP R24-11

**configuration)**

The overall length of an FF-E reaches from 7 Byte to a connection specific maximum,

**[SWS\_FrArTp\_00057] DL field** dIf the FR\_DL value is lower than the possible (from the PDU size and the addressing type derivable) payload of an SF, the frame shall be

If acknowledgement is configured for the corresponding channel, an AF with a negative

**[SWS\_FrArTp\_00058]** dIf no error occurred, an FF-x is followed by Consecutive

**[SWS\_FrArTp\_00059]** dIf configured for the specific channel, a Consecutive Frame

**[SWS\_FrArTp\_00239]** dThe PCI of a Consecutive Frame consists of one byte, which

Consecutive Frames consist of one byte PCI and the payload as depicted in the Table

**[SWS\_FrArTp\_00060]** dThe FT field again states the frame type, for a CF it shall be set to 0x2, for a CF2 it shall be 0x6 (CF2 frames are Not compliant to ISO 15765-2).c

**[SWS\_FrArTp\_00061]** dThe SN (Sequence Number) field gives the current sequence number of the Consecutive Frame. Please note that the SN of the CF that immediately follows the FF-x is set to 1 and then incremented with each frame until it wraps around

35 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**FT (4 Bit) SN (4 Bit) Data (Length Depending on configuration) Table 7.8: Consecutive Frame**

which depends on the size of the associated N-PDU.

acknowledgement shall be sent back to the sender.c

Frames until the whole message is transmitted.c

**Error Handling**

<span id="page-34-0"></span>**7.3.4 Consecutive Frames**

Not compliant to ISO 15765-2

is divided in two 4-bit parts.c

[7.8](#page-0-0)

to 0 and so on.c

can also appear in a 1:n connection.c

ignored.

Layer

The overall length of a Consecutive Frame including address information ranges (depending on the per connection configuration) from 4 Byte to a connection specific maximum. This maximum depends on the use case (e.g. for communication with CAN for which full ISO 15765-2 compliance is necessary it will be 10 or 12 (9 or 11 in

The receiving peer can derive the actual data length by looking in the associated

**[SWS\_FrArTp\_00063] SN field** dIf no acknowledgement is configured, then in case of a wrong SN, i.e. after SN x does not follow SN x+1, the transfer shall be aborted and within PduR\_FrArTpRxIndication the result E\_NOT\_OK shall be returned.If acknowledgment is configured, after the block end, a negative acknowledgement shall take place and then the transfer shall be aborted as described above.If Retry is configured too, then the transfer shall not be aborted but the Retry shall take place (up to [FrArTp-](#page-86-1)

**[SWS\_FrArTp\_00064]** dA Flow Control frame is used in segmented 1:1 connections. Thus, it cannot appear in a 1:n connection. It allows the receiver to send information to the sender. It is sent after reception of an FF-x and after the last CF of a block if no

Flow Control Frames consist of FT, FS, BS, and STmin fields as depicted in the [Table](#page-0-0)

**Table 7.9: Flow Control Frame Layout**

**[SWS\_FrArTp\_00065]** dA Flow Control frame only consists of Protocol Control Infor-

**[SWS\_FrArTp\_00066]** dAs usual, the FT field states the frame type, thus for Flow

**[SWS\_FrArTp\_00067]** dThe FS field may contains the following three flow status val-

36 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**FT (4 Bit) FS (4 Bit) BS (8 Bit) STmin (8 Bit)**

[FRARTP\\_ISO6](#page-84-2) mode) as well as on the size of the associated PDU.

PduInfoType struct und considering the addressing mode.

**Error Handling**

[MaxRn](#page-86-1) times).c

error occurred.c

[7.9](#page-0-0)

mation.c

ues:

control frames, it shall be set to 0x3.c

<span id="page-35-0"></span>**7.3.5 Flow Control (FC)**

Layer

• **CTS (value 0x0):** Clear To Send

• **OVFLW (value 0x2):** Overflow

• **WT (value 0x1):** Wait

values 0x01 - 0x10 are valid.c

the slots of a cycle.c

**Error Handling**

c

The sender can continue transmitting the message.

The sender shall wait for another FC frame (and therefore restart its timer [FrArTpTimeoutBs](#page-90-0)). If the number of consecutive Flow Control frames with FS = WT reaches a per channel defined maximum, the transfer shall be aborted.

The transfer shall be aborted, because the receiver has not enough buffer for the whole message available (according to the value of the DL field of the FF-x)

**[SWS\_FrArTp\_00068]** dBS states the block size (the number of CFs between the Flow Control frames). If no acknowledgement is configured, all values from 0x00 to 0xFF are valid whereas 0x00 indicates that no more flow control shall take place and the rest of the pending message will be transmitted within one big block. Otherwise, only the

**[SWS\_FrArTp\_00069]** dThe last byte contains STmin, which defines the minimum gap between two CFs. The valid values range from 0x00 to 0x7F and from 0xF1 to 0xF9. The range from 0x00 to 0x7F specifies the minimum gap in milliseconds (0ms .. 127ms), the one from 0xF1 to 0xF9 defines the gap in microseconds (100 µs, 200 µs, .. 900µs). The supported values of STmin are restricted by the placement of N-PDUs in FlexRay cycles, and are subject to the jitter created by the placement of N-PDUs in

Depending on addressing configuration, a Flow Control frame is 5 or 7 byte long.

**[SWS\_FrArTp\_00285] FS field** dIf acknowledgment with Retry is configured, instead

**[SWS\_FrArTp\_00244] BS field** dAll values are valid if no acknowledgement is configured. Otherwise, only the values from 0x1 to 0x10 are valid. If no Retry is configured in the latter case, the transfer shall be aborted and PduR\_FrArTpTxConfirmation shall

37 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

of abortion of the transfer, the frame shall be ignored.c

be called with E\_NOT\_OK, otherwise the frame shall be ignored.c

Layer

**[SWS\_FrArTp\_00245] STmin field** dThe invalid values of this parameter range from 0x80 to 0xF0 and from 0xFA to 0xFF. If such a value is received, the value 0x7F shall

**[SWS\_FrArTp\_00072]** dIf acknowledgement is configured, every block of CFs is in the case of a positive acknowledgement acknowledged by an FC frame (as it is in unacknowledged connections). Additionally an SF-x, the last block of CFs is acknowledged by an AF in 1:1 connections, and, in the case of a negative acknowledgement, also

Acknowledgement Frames consist of FT, FS, BS, STmin, ACK, and SN fields as de-

**FT (4 Bit) FS (4 Bit) BS (8 Bit) STmin (8 Bit) ACK (4 Bit) SN (4 Bit) Table 7.10: Acknowledgement Frame Layout**

**[SWS\_FrArTp\_00073]** dAn Acknowledgement frame only consists of Protocol Control

**[SWS\_FrArTp\_00075]** dBS field can only be set to the values 0x01 to 0x10 due to the

**[SWS\_FrArTp\_00077]** dACK field gives the type of the acknowledgement, Positive

**[SWS\_FrArTp\_00078]** dSN field contains the number of the first faulty CF within the

38 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

other blocks. This frame type cannot appear in a 1:n connection.

Information. This frame is identified by the value 0x7 of the FT field.c

**[SWS\_FrArTp\_00074]** dFS field is the same as in an FC frame.c

**[SWS\_FrArTp\_00076]** dSTmin is the same as in FC frames.c

Depending on addressing type, this frame is 6 or 8 Byte long.

(0x0) or Negative (0x1). All other values are reserved.c

4 Bit Sequence Number counter in a CF.c

last block. All values are valid.c

This type of frame looks similar to an FC frame but it has an additional byte.c

be taken instead.c

picted in the [Table](#page-0-0) [7.10](#page-0-0)

<span id="page-37-0"></span>**7.3.6 Acknowledgement Frame (AF)**

This section is Not compliant to ISO 15765-2.

Layer

The following only holds if an AF arrives when it is expected. Otherwise, see section

**[SWS\_FrArTp\_00284] FS field** dIn a segmented transfer, all values higher than 0x2 shall lead to the abortion of the transfer and PduR\_FrArTpTxConfirmation shall be

If additionally Retry is configured, such values shall not lead to the abortion of the

**[SWS\_FrArTp\_00251] FS field with Acknowledgement** dIn case an AF with negative acknowledgement and FS = OVFLW arrives in an unsegmented acknowledged transfer or at the end of an segmented acknowledged transfer at the sender, regardless of Retry being configured or not, the transfer shall be aborted and PduR\_FrArTpTxConfirmation

**[SWS\_FrArTp\_00246] BS field** dThe value 0x00 and all values higher than 0x10 shall cause the abortion of the transfer and PduR\_FrArTpTxConfirmation shall be called with

If additionally Retry is configured, such values shall not lead to the abortion of the

**[SWS\_FrArTp\_00247] STmin field** dThe invalid values of this parameter range from 0x80 to 0xF0 and from 0xFA to 0xFF. If such a value is received, the value 0x7F shall

**[SWS\_FrArTp\_00248] ACK field** dValues higher than 0x1 are invalid and shall cause the abortion of the transfer and PduR\_FrArTpTxConfirmation shall be called with the

If additionally Retry is configured, such values shall not lead to the abortion of the

**[SWS\_FrArTp\_00249] SN field** dIf a frame arrives that contains an SN of a CF that has not been transmitted within the block, e.g. block size is 10 and this field has value 12, the transfer shall be aborted and PduR\_FrArTpTxConfirmation shall be called with

If additionally Retry is configured, the transfer shall not be aborted. Instead, the frame

39 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Error Handling**

called with the result E\_NOT\_OK.

transfer. Instead, the frame shall be ignored.c

shall be called with the result E\_NOT\_OK.c

transfer. Instead, the frame shall be ignored.c

transfer. Instead, the frame shall be ignored.c

the result E\_NOT\_OK.

be taken instead.c

result E\_NOT\_OK.

the result E\_NOT\_OK.

shall be ignored.c

[7.3.7.](#page-39-0)

Layer

**ACK = 0x1 Meaning /**

NO X Negative

**Appearance**

Acknowledge after SF or after block end in Segmented Transfer

Acknowledge after SF (if currently no Receive buffer is available)

Acknowledge after SF (if no Receive buffer is available)

**[SWS\_FrArTp\_00250] General** dIf for the channel no acknowledgement is configured,

In an unsegmented acknowledged transfer, the expected value for the fields BS,

For a better understanding, the following table depicts the possible combinations (and

**Leads to Retry (if configured)**

their meaning) of the FS and ACK field in an Acknowledgment Frame:

**FS = WT** – – NO X Negative

**FS = OVFLW** – – NO X Negative

channel/connection. Thus, a detailed description is given below.

**Table 7.11: Possible combinations of FS and ACK field**

Not every frame type is accepted at any point in time and in any configuration of a

**[SWS\_FrArTp\_00082]** dA value of the FR\_FT field higher than 0x7 shall always be

40 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

this frame type shall be ignored.

**FS = CTS** X Positive

<span id="page-39-0"></span>**7.3.7 Error Handling of the FT Field**

**Possible combinations of FS and ACK field in Acknowledgement Frames**

ignored.c

STmin, and SN is 0x0. Other values shall be tolerated.c

**Appearance**

Acknowledge after SF or after end of Segmented Transfer

**ACK = 0x0 Meaning /**

Layer

AUTOSAR CP R24-11

**Leads to Retry (if configured)**

YES

NO

NO

If reception is in progress within the connection, see corresponding cell below. Otherwise, ignore it.

If awaited then process, otherwise

ignore

<span id="page-40-0"></span>**[SWS\_FrArTp\_00083] FT Error Handling in ISO 15765-2 compliant channels/con-**

If reception is in progress within the connection, see corresponding cell below. Otherwise, process the FF-I as start of a new

Terminate the current reception, report a PduR\_FrArTpRxIndication with the result E\_NOT\_OK and process the FF-I as the start of a new reception.

Process the FF-I as the start of a new reception

**[SWS\_FrArTp\_00283] SF-x, FF-x, CF/CF2 and FC frames** dThe behavior shall be as

Regarding CF and CF2 frames there is a special error handling in case Retry is con-

If the sender starts a block with another frame than expected, i.e. CF instead of CF2 or CF2 instead of CF, then the sender is doing a Retry that has not been requested by the receiver (maybe because of losing the FC-CTS frame on the bus). Therefore, the receiver always has to remember the old block size and send another FC-CTS at the end of this retransmitted block. Errors in the unnecessarily retransmitted block shall be

**[SWS\_FrArTp\_00252] AF frame** dIf no acknowledgement is activated, this frame shall be ignored. Otherwise, on the receiver side or in idle state, these frames shall be

On the sender side, the behavior in case of an incoming AF shall be the following:

• **[SWS\_FrArTp\_00269]** dIf an AF arrives when it is expected, the action is as described in section 7.2.1.3 and in section error handling of section 7.3.6.c

41 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

reception.

**SF-I FF-I (1:1) CF (1:1) FC Other**

**nections** d

**TP Layer Status**

**Segmented Transmit within this connection in progress**

**Segmented Receive within this connection in progress**

c

ignored.c

ignored, too.c

If reception is in progress within the connection, see corresponding cell below. Otherwise, process the SF-I as start of a new

Terminate the current reception, report a PduR\_FrArTpRxIndication with the result E\_NOT\_OK and process the SF-I as the start of a new reception.

start of a new reception

Otherwise, the behavior is explained below:

figured (otherwise CF2 frames are ignored):

depicted in [\[SWS\\_FrArTp\\_00083\]](#page-40-0) (also for 1:n connections).

The ignoring of an FF-E shall be according to the value of [FrArTpLm](#page-84-0).

reception.

**Idle** Process the SF-I as the

Layer

Ignore

Ignore

AUTOSAR CP R24-11

If awaited then process, otherwise ignore it.

If transmission is in progress within the connection, see

corresponding cell above. Otherwise ignore it

Ignore Ignore Ignore

• **[SWS\_FrArTp\_00270]** dIf a non-faulty AF with positive acknowledgement arrives

• **[SWS\_FrArTp\_00271]** dIf a non-faulty AF with negative acknowledgement arrives during a block, it shall be processed depending on the activation of the Retry mechanism. If no Retry is configured the transfer shall be aborted. Otherwise, the AF shall be processed, i.e. starting with the stated sequence number

• **[SWS\_FrArTp\_00272]** dIf a faulty AF arrives during a block, it shall be ignored.c

**[SWS\_FrArTp\_00086] FF-x and CF frames** dIf not explicitly configured by the parameter [FrArTpGrpSeg](#page-84-3) for the particular channel, a FF-x or CF in a 1:n connection shall

**[SWS\_FrArTp\_00087] FC and AF frames** dThese frame types are not allowed to

As mentioned earlier in this specification, there are several factors influencing the decision of the FlexRay AUTOSAR Transport Layer module to segment a message (N-

N-PDU length, [FrArTpLm](#page-84-0), [FrArTpAdrType](#page-83-1), [FrArTpMultRec](#page-95-0), [FrArTpGrpSeg](#page-84-3), and

**[SWS\_FrArTp\_00091]** dThe amount of bytes of an N-PDU that is usable for payload, i.e. for the N-SDU, depends on the length of the PCI of the used frames, i.e. if two or

42 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

appear in 1:n connections; thus, they shall be ignored in that case.c

<span id="page-41-1"></span>**7.4 Further Principles of Working**

The values of the following parameters play a role hereby:

the length of the to-be-transmitted message (N-SDU).

<span id="page-41-2"></span>**7.4.1 Decision of Segmentation**

during a block, it shall be ignored.c

the Retry shall take place.c

<span id="page-41-0"></span>**7.3.8 Addressing Errors**

**SF-x frame**

No restrictions.

be ignored.c

SDU) or not.

Layer

four bytes ([FrArTpAdrType](#page-83-1)) are needed to state to address information. The frames that are allowed to be utilized, and the payload they can carry depend on the value of [FrArTpLm](#page-84-0) (e.g. SF-E is allowed or not, SF-I can carry 7 or 6 bytes etc.). In case the connection is a 1:n connection ([FrArTpMultRec](#page-95-0)), the parameter [FrArTpGrpSeg](#page-84-3)

With all this information and the length of the to-be-transmitted N-SDU, the FrArTp can

PDUs of a PDU pool must be assigned to all active connections in a way that no

**[SWS\_FrArTp\_00256]** dTo achieve an even distribution of PDUs to all currently transmitting and/or receiving connections associated with a PDU pool, the PDUs of this pool shall be assigned to active connections using round robin scheduling. A connection that is currently receiving and transmitting may claim two PDUs in one round of the

**[SWS\_FrArTp\_00257]** dThe scheduling shall be executed in the context of the main function, and shall start with the connection where the scheduling stopped in the pre-

**[SWS\_FrArTp\_00258]** dEach PDU assignment cycle shall start with the prioritized PDUs. In this phase, PDUs are only assigned to active connections with prioritized PDUs, until their needs are satisfied. Afterwards, PDU assignment continues for all

**[SWS\_FrArTp\_00259]** dIt must be ensured that the last PDU of a PDU pool within a

**[SWS\_FrArTp\_00260]** dIf not all PDUs of the pool are used, the positions of the un-

When an SF-x or FF-x frame is received, the N-PDU-ID is used to identify the relevant pool. Because a PDU pool may only be used by channels with identical addressing type, the address information can be extracted from the N-PDU, by which the receiving

43 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

connection freezes, while connections with prioritized PDUs are served first.

states whether segmentation is allowed or not.

decide whether it has to segment the N-SDU or not.c

<span id="page-42-0"></span>**7.4.2 Scheduling of PDUs during Transmission**

assignment: one for the FC, and one for an SF/FF/CF.c

FlexRay cycle is always used by the scheduling.c

<span id="page-42-1"></span>**7.4.3 Detection of Receiving Connection**

used PDUs are not relevant; gaps are allowed in any place.c

vious cycle.c

active connections.c

Layer

connection can be identified, because no two connections using the same PDU pool

**[SWS\_FrArTp\_00261]** dIf the receiving connection is not active, and all state machines

**[SWS\_FrArTp\_00262]** dNo state machine shall be used for the reception of an SFx. When the corresponding connection is free, the single frame shall be forwarded immediately by calling PduR\_FrArTpStartOfReception and, upon successful return of

The behavior in case of unsuccessful reception is described in [\[SWS\\_FrArTp\\_00298\]](#page-49-1)

**[SWS\_FrArTp\_00401]** dDuring transmission, the FrArTp shall use addressing information provided by the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16 as local address and remote address of the transmitted

**[SWS\_FrArTp\_00402]** dDuring reception, the FrArTp shall forward addressing information received as remote address and local address in the N-PDU to the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16, and

**[SWS\_FrArTp\_00403]** dIf [FrArTpLa](#page-94-0) and/or [FrArTpRa](#page-95-1) are configured for a transmitted N-SDU, they are used even when the addressing information is provided by the upper layer. If not, the address information in the N-PDU shall be set according to the

**[SWS\_FrArTp\_00404]** dIf [FrArTpLa](#page-94-0) and/or [FrArTpRa](#page-95-1) are not configured for a received N-SDU, any received addressing information can be assigned to this N-SDU. N-SDUs with configured [FrArTpLa](#page-94-0) and/or [FrArTpRa](#page-95-1) shall be preferred during recep-

44 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

shall use the same address information when transmitting flow control N-PDUs.c

this function, PduRFrArTpCopyRxData and PduR\_FrArTpRxIndication.c

of the associated channel are in use, the incoming message shall be ignored.c

<span id="page-43-0"></span>**7.4.4 Single Frame Handling during Reception**

N-PDUs and to identify received flow control N-PDUs.c

tion over those without these configuration parameters.c

have identical addresses.

and [\[SWS\\_FrArTp\\_00289\]](#page-49-2).

<span id="page-43-1"></span>**7.4.5 Addressing with Meta Data**

provided address information.c

Layer

<span id="page-44-0"></span>**7.4.6 Sending and Receiving within the same connection**

frame = [FrArTpRa](#page-95-1), Target Address of TP frame = [FrArTpLa](#page-94-0)).

<span id="page-44-1"></span>**7.4.7 Behavior on Timeouts and Errors**

FrArTpTransmit returns E\_NOT\_OKc

<span id="page-44-2"></span>**7.4.7.1 Handling of negative TxConfirmations**

and receiving.c

sponding channel.c

returned.c

shall be returned.c

**[SWS\_FrArTp\_00094]** dThe FrArTp shall be implemented to support both sending and receiving within one connection. So the same connection can be utilized for sending

To explain it more in detail, imagine a connection being in idle state. If now the call [FrArTp\\_Transmit](#page-57-2) occurs, the local peer becomes the sender in this connection (Source Address of TP frame = [FrArTpLa](#page-94-0), Target Address of TP frame = [FrArTpRa](#page-95-1)). Otherwise, if an [FrArTp\\_RxIndication](#page-60-1) occurred for an N-PDU which is mapped on the N-SDU of this connection, it would become the receiver (Source Address of TP

This feature is intended for connections in which sometimes one peer has to send data

**[SWS\_FrArTp\_00095]** dThe behavior in case a timeout occurs depends on the value of [FrArTpAckType](#page-82-0), i.e. what kind of acknowledgement is configured for the corre-

**[SWS\_FrArTp\_00302]** dThe FrArTp shall abort the connection when LSduR\_-

**[SWS\_FrArTp\_00410]** dIf the API [FrArTp\\_TxConfirmation](#page-61-3) called with result E\_- NOT\_OK for an ongoing reception process, the reception of the SDU shall be terminated immediately and within PduR\_FrArTpRxIndication the result E\_NOT\_OK shall be

**[SWS\_FrArTp\_00411]** dIf the API [FrArTp\\_TxConfirmation](#page-61-3) called with result E\_- NOT\_OK for an ongoing transmission process, the transmission of the SDU shall be terminated immediately and within PduR\_FrArTpTxConfirmation the result E\_NOT\_OK

45 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

and sometimes the other in order not to need two connections in this case.

Layer

<span id="page-45-0"></span>**7.4.7.2 No Acknowledgement configured for the Channel**

• **[SWS\_FrArTp\_00282]** dIf the AS timer ([FrArTpTimeoutAs](#page-90-1)) expires, depending on the value of [FrArTpMaxAs](#page-85-0), sending shall be retried (because of still remaining attempts) or the transmission shall be aborted, and within

• **[SWS\_FrArTp\_00263]** dIf the AR timer ([FrArTpTimeoutAr](#page-89-0)) expires, depending on the value of [FrArTpMaxAr](#page-84-4), sending shall be retried (because of still remaining attempts) or the transmission shall be aborted, and within

• **[SWS\_FrArTp\_00264]** dIf the BS timer ([FrArTpTimeoutBs](#page-90-0)) expires, the transmission shall be aborted, and within PduR\_FrArTpTxConfirmation the result E\_-

• **[SWS\_FrArTp\_00265]** dIf the CR timer ([FrArTpTimeoutCr](#page-90-2)) expires, the transmission shall be aborted, and within PduR\_FrArTpRxIndication, the result E\_- NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this error shall be reported at the block end in PduR\_FrArTpRxIndication.c

• **[SWS\_FrArTp\_00281]** dIn case of a timeout of timer AS, AR or BS, the behavior

• **[SWS\_FrArTp\_00266]** dIf the CR timer ([FrArTpTimeoutCr](#page-90-2)) expires, an AF with negative acknowledgement shall be sent, the transmission shall be aborted, and within PduR\_FrArTpRxIndication, the result E\_NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this error shall be re-

46 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

PduR\_FrArTpTxConfirmation the result E\_NOT\_OK shall be returned.c

PduR\_FrArTpRxIndication the result E\_NOT\_OK shall be returned.c

<span id="page-45-1"></span>**7.4.7.3 Acknowledgement without Retry configured for the Channel**

In this case, the behavior shall be as described in [\[6\]](#page-12-8), i.e.:

NOT\_OK shall be returned.c

This section is Not compliant to ISO 15765-2.

shall be as mentioned in section 7.4.7.2.c

ported at the block end in PduR\_FrArTpRxIndication.c

In this case, the behavior is the following:

Layer

<span id="page-46-0"></span>**7.4.7.4 Acknowledgement with Retry configured for the Channel**

• **[SWS\_FrArTp\_00280]** dIn case of a timeout of timer AS or AR, the behavior shall

• **[SWS\_FrArTp\_00267]** dIf the BS timer ([FrArTpTimeoutBs](#page-90-0)) expires, the sender shall retransmit the whole block up to [FrArTpMaxRn](#page-86-1) times. After that, the transmission shall be aborted, and within PduR\_FrArTpTxConfirmation the result E\_-

• **[SWS\_FrArTp\_00268]** dIf the CR timer ([FrArTpTimeoutCr](#page-90-2)) expires, the receiver shall send an AF with negative acknowledgement and the sequence number of the missed CF. This shall be done up to [FrArTpMaxRn](#page-86-1) times. After that, the transmission shall be aborted, and within PduR\_FrArTpRxIndication, the result E\_NOT\_OK shall be returned. If previously in the current block a sequence error occurred, this error shall be reported at the block end in

dThis feature can be (de)activated by static configuration (parameter [FrArTpTc](#page-88-0)).

**[SWS\_FrArTp\_00236]** dWhen a transmission is still in progress, [FrArTp\\_Cancel-](#page-58-2)[Transmit](#page-58-2) shall return E\_OK, and the transmission shall be stopped. When a connection is not active, or when the last N-PDU of a transmission without acknowledgement has already been forwarded to the FrIf, [FrArTp\\_CancelTransmit](#page-58-2) shall return E\_-

• **[SWS\_FrArTp\_00279]** dIf no transmit request is pending for the corresponding

47 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Transmit Cancellation is triggered by the call of [FrArTp\\_CancelTransmit](#page-58-2).c

The service works at the sender side of a connection as follows:

connection, there is nothing to do.c

This section is Not compliant to ISO 15765-2.

In this case, the behavior shall be the following:

be as mentioned in section 7.4.7.2.c

NOT\_OK shall be returned.c

PduR\_FrArTpRxIndication.c

*Upstream requirements:* [SRS\\_Fr\\_05093](#page-17-3)

<span id="page-46-1"></span>**7.4.8 Transmit Cancellation**

<span id="page-46-2"></span>**[SWS\_FrArTp\_00099]**

NOT\_OK.c

Layer

• **[SWS\_FrArTp\_00273]** dIf a request is pending but the transmission has not been started, the FrArTp shall immediately call PduR\_FrArTpTxConfirmation and free

• **[SWS\_FrArTp\_00274]** dIf the transmission already has been started, the FrArTp shall immediately call PduR\_FrArTpTxConfirmation, and remember that the N-PDUs that have already been allocated for this connection cannot be used again before they have been confirmed. When requested via TriggerTransmit, the pending N-PDUs shall either be transferred to the FrIf as if they had not been canceled,

**[SWS\_FrArTp\_00103]** dIf a transfer was cancelled by the call of [FrArTp\\_Cancel-](#page-58-2)

**[SWS\_FrArTp\_00224]** dIf development error detection is enabled the function [FrArTp\\_CancelReceive](#page-58-3) shall check the validity of FrArTpRxSduId parameter.c

**[SWS\_FrArTp\_00226]** dThe FrArTp shall abort the reception of the current N-SDU if

**[SWS\_FrArTp\_00227]** dThe FrArTp shall reject the request for receive cancellation by

• the FrArTp has already received the last frame of an unacknowledged connection,

• the FrArTp has already provided the final AF of an acknowledged connection.

**[SWS\_FrArTp\_00228]** dIf the [FrArTp\\_CancelReceive](#page-58-3) service has been successfully executed, the FrArTp shall call the PduR\_FrArTpRxIndication with E\_NOT\_OK.c

48 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[Transmit](#page-58-2), PduR\_FrArTpTxConfirmation shall be called with E\_NOT\_OK.c

the service [FrArTp\\_CancelReceive](#page-58-3) provides a valid FrArTpRxSduId.c

• the cancelled connection is not active, or when

the connection.c

<span id="page-47-0"></span>**7.4.9 Receive Cancellation**

returning E\_NOT\_OK when

or when

c

or E\_NOT\_OK shall be returned.c

Layer

<span id="page-48-0"></span>**7.4.10 Parameter Changing**

*Upstream requirements:* [SRS\\_Fr\\_05090](#page-17-4)

and shall lead to the return value E\_NOT\_OK.c

data chunk wise from/to the upper layer.

data for the SF or FF and following CFs.c

retry.TpDataState shall be used to handle retries.c

<span id="page-48-1"></span>**7.4.11 Data Handling, Block Size and WAIT-Frames**

dThe FrArTp also supports the optional service for changing the parameters FrArTp-MaxBs and [FrArTpStMin](#page-87-1) / [FrArTpStMinGrpSeg](#page-87-0) mentioned in [\[6\]](#page-12-8) via the API call [FrArTp\\_ChangeParameter](#page-59-3). A change is not possible during an ongoing reception

The FlexRay AUTOSAR Transport Layer does not provide message buffers, neither for sending nor for receiving. Instead, it provides received data and requests transmitted

**[SWS\_FrArTp\_00221]** dWhen a new reception is initiated by the reception of a FF or SF, the TP checks for the availability of the associated channel and then calls PduR\_FrArTpStartOfReception to inform the upper layer of the expected message size, and to retrieve information about the currently available buffer. With this call, the FrArTp provides the total size of the received data (SDU), and the data and size of the FF or SF to the upper layer. When this call succeeds, the connection is set to established, and PduR\_FrArTpCopyRxData is called to provide the payload of the frame

**[SWS\_FrArTp\_00230]** dWhen a new transmission is initiated by the call of [FrArTp\\_-](#page-57-2) [Transmit](#page-57-2), the TP checks for the availability of the associated channel, and sets the connection to established. Then the TP calls PduR\_FrArTpCopyTxData to acquire the

**[SWS\_FrArTp\_00105]** dDepending on the message length and configuration of the

**[SWS\_FrArTp\_00232]** dThe API function PduR\_FrArTpCopyTxData has a parameter named retry, which is a pointer to a structure of type RetryInfoType. When Retry is disabled, retry shall always be set to NULL. Otherwise, the different values of

49 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

FrArTp, a segmented or an unsegmented transfer will take place.c

<span id="page-48-2"></span>**[SWS\_FrArTp\_00104]**

to the upper layer.c

Layer

<span id="page-49-0"></span>**7.4.11.1 Unsegmented Transfer**

enabled.

c

c

**[SWS\_FrArTp\_00106]** dAt the sender side, this principle works as follows:

2. The FrArTp shall call PduR\_FrArTpCopyTxData in order to get all the data bytes of the SF-x. retry.TpDataState shall be set to TP\_CONFPENDING when Retry is

**[SWS\_FrArTp\_00107]** dIf PduR\_FrArTpCopyTxData for the SF-x returns BUFREQ\_- E\_BUSY, the call shall be repeated until [FrArTpTimeCs](#page-89-1) expires. When the return value is BUFREQ\_E\_NOT\_OK or after [FrArTpTimeCs](#page-89-1) expired, the transfer shall be

**[SWS\_FrArTp\_00233]** dIf Retry is enabled, the SF-x shall be sent again after reception of a negative AF. The FrArTp shall finish the transfer after reception of a positive AF by

**[SWS\_FrArTp\_00108]** dAt the receiver side, the principle works as follows:

3. The FrArTp shall call PduR\_FrArTpCopyRxData to forward SF data.

shall abort the transfer and call PduR\_FrArTpRxIndication with E\_NOT\_OK.c

2. The FrArTp shall call PduR\_FrArTpStartOfReception to prepare reception.

<span id="page-49-1"></span>**[SWS\_FrArTp\_00298]** dIf PduR\_FrArTpStartOfReception for the SF-x returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the transfer shall be aborted immediately

<span id="page-49-2"></span>**[SWS\_FrArTp\_00289]** dIf the available buffer reported by PduR\_FrArTpStartOfReception is too small for the SF-x, or if PduR\_FrArTpCopyRxData for the SF-x returns BUFREQ\_E\_NOT\_OK, the FrArTp

**[SWS\_FrArTp\_00253]** dIf acknowledgement is configured: In case of failing to copy the received data (either BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL was returned, or the available buffer is too small), an AF with a negative acknowledgement and FS =

50 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

1. The PDU Router calls the service [FrArTp\\_Transmit](#page-57-2).

aborted by calling PduR\_FrArTpTxConfirmation with E\_NOT\_OK.c

the call to PduR\_FrArTpTxConfirmation with E\_OK.c

without calling PduR\_FrArTpRxIndication.c

OVFLW is sent back to the sender.c

1. LSduR calls the service [FrArTp\\_RxIndication](#page-60-1).

Layer

<span id="page-50-0"></span>**7.4.11.2 Segmented Transfer**

the FF and following CFs.

PduR\_FrArTpTxConfirmation with E\_OK .c

PduR\_FrArTpTxConfirmation with E\_NOT\_OK.c

1. LSduR calls the service [FrArTp\\_RxIndication](#page-60-1).

TP\_CONFPENDING.c

[FrArTpTimeCs](#page-89-1) expires.c

c

c

[rameter](#page-59-3).c

**[SWS\_FrArTp\_00110]** dAt the sender side, this principle works as follows:

2. The FrArTp shall call PduR\_FrArTpCopyTxData in order to get the data bytes of

**[SWS\_FrArTp\_00111]** dWhen Retry is enabled, the TP sends the FF-x without data. After reception of an FC, the data for the first CF is acquired with retry.TpDataState set to TP\_DATACONF. For the following CFs, retry.TpDataState shall be set to

**[SWS\_FrArTp\_00234]** dWhen Retry is enabled, after reception of a negative AF, the last block must be retransmitted. To achieve this, the data for the first CF of the block is acquired with retry.TpDataState set to TP\_DATARETRY while retry.TxTpDataCnt contains the size of the previously sent block in bytes. The buffer of the last block in the upper layer is only freed after reception of a positive AF by the call to

**[SWS\_FrArTp\_00296]** dIf PduR\_FrArTpCopyTxData for the FF-x (Retry not configured) or any of the CFs returns BUFREQ\_E\_BUSY, the call shall be repeated until

**[SWS\_FrArTp\_00293]** dIf PduR\_FrArTpCopyTxData returns BUFREQ\_E\_NOT\_OK or when [FrArTpTimeCs](#page-89-1) expired, the transfer shall be aborted by calling

**[SWS\_FrArTp\_00114]** dAt the receiver side, this principle works as follows:

2. The FrArTp shall call PduR\_FrArTpStartOfReception to prepare reception.

3. The FrArTp shall call PduR\_FrArTpCopyRxData to forward FF and CF data.

**[SWS\_FrArTp\_00115]** dThe block size used during reception is constant. The value is configured via FrArTpMaxBs, and can be changed via the API [FrArTp\\_ChangePa-](#page-59-3)

51 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

1. The PDU Router calls the service [FrArTp\\_Transmit](#page-57-2).

Layer

**[SWS\_FrArTp\_00294]** dIf Retry is not enabled, and PduR\_FrArTpStartOfReception returns an available buffer size that is too small for the FF-x, FrArTp shall abort the

**[SWS\_FrArTp\_00300]** dIf Retry is enabled, and PduR\_FrArTpStartOfReception returns an available buffer size that is too small for the first block, FrArTp shall call PduR\_FrArTpCopyRxData with info.SduLength equal to 0 until the available buffer is large enough for the first block. The calls shall be repeated until [FrArTpTimeBr](#page-88-1) ex-

**[SWS\_FrArTp\_00297]** dIf PduR\_FrArTpCopyRxData for the FF-x (Retry not enabled) or for the last CF of a block (independent of Retry configuration) returns an available buffer size that is not large enough for the next block, PduR\_FrArTpCopyRxData shall be called repeatedly with info.SduLength equal to 0 until the available buffer is large

**[SWS\_FrArTp\_00301]** dWhen [FrArTpTimeBr](#page-88-1) expires during calls to PduR\_FrArTpCopyRxData with info.SduLength equal to 0, a WAIT frame (FC frame with FS = WT) shall be sent, and the retry phase shall start again, but at most

**[SWS\_FrArTp\_00295]** dIf PduR\_FrArTpCopyRxData returns BUFREQ\_E\_NOT\_- OK, or when [FrArTpMaxWft](#page-86-0) expired, the transfer shall be aborted and

**[SWS\_FrArTp\_00117]** dIn case of failing to copy the received data, the remaining CFs of the current block shall be discarded. When the failure occured in the last block, and acknowledgement is enabled, an AF with a negative acknowledgement and FS = OVFLW shall be sent back to the sender. Otherwise, an FC with FS = OVFLW shall be sent back, but only if the initial call to PduR\_FrTpStartOfReception returned BUFREQ\_-

At the sender side, the originator of the transmission (e.g. DCM or COM) shall not change the buffer after a successful Transmit call until the connection is closed by a call to TxConfirmation. When a cyclic buffer is used, the data in this buffer must be kept until it is explicitly freed by PduR\_FrArTpCopyTxData with retry.TpDataState set

At the receiver side, the module that provides the receive buffer (e.g. DCM or COM) shall not change this buffer after a successful call to StartOfReception until the connection is closed by a call to PduR\_FrArTpRxIndication. When a cyclic buffer is used,

52 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

transfer and call PduR\_FrArTpRxIndication with E\_NOT\_OK.c

enough. The calls shall be repeated until [FrArTpTimeBr](#page-88-1) expires.c

PduR\_FrArTpRxIndication shall be called with E\_NOT\_OK.c

pires.c

[FrArTpMaxWft](#page-86-0) times.c

<span id="page-51-0"></span>**7.4.11.3 Buffer Locking**

to TP\_DATACONF.

E\_OVFL.c

Layer

it may assume that all data provided via PduR\_FrArTpCopyRxData is valid and may be

**[SWS\_FrArTp\_00120]** dIf acknowledgement with Retry is configured for the corresponding channel, no payload is sent within an FF-x if a segmented transfer takes

This is necessary to retain backwards compatibility to the AUTOSAR release 3 FrTp

**[SWS\_FrArTp\_00121]** dIf acknowledgment without Retry (or no acknowledgement) is

**[SWS\_FrArTp\_00139]** dThroughout this specification, many times the ignoring of frames is mentioned. Please note that an ignored frame does never affect a timer,

**[SWS\_FrArTp\_00140]** dThe only exception is at the receiver side when retry is configured and due to an erroneous frame an AF with negative acknowledgement is sent and therefore it is waited for the retry frame(s). In this case, the timer CR will be reset

**[SWS\_FrArTp\_00187]** dThe FrArTp shall be implemented being able to work both with N-PDUs configured (in the FlexRay Interface) for Immediate Buffer Access and for Decoupled Buffer Access, i.e. it shall reuse its channel specific temporary buffers, in case the local peer is the sender, not before the TxConfirmation for the respective

In the receiving case, from FrArTp's point of view, there is no difference between an N-PDU being configured for Decoupled Buffer Access or Immediate Buffer Access.c

53 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-52-2"></span>**7.5 Buffer Access Modes in the FlexRay Interface**

discarded immediately.

place.c

on bus level.

<span id="page-52-0"></span>**7.4.11.4 Data Bytes in First Frames**

configured, there are data bytes within an FF-x.c

i.e. never causes the restarting of a timer.c

Not compliant to ISO 15765-2

<span id="page-52-1"></span>**7.4.12 Ignored Frames**

by the erroneous frame.c

PDU pool has arrived.

Layer

Section "Error Handling" of the document [\[8\]](#page-12-10) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-53-6"></span>**[SWS\_FrArTp\_00179] Definiton of development errors in module FrArTp**

<span id="page-53-7"></span>API service called while module is not initialized FRARTP\_E\_UNINIT 0x1 API service called with invalid pointer FRARTP\_E\_PARAM\_POINTER 0x2 API service called with invalid SDU or PDU ID FRARTP\_E\_INVALID\_PDU\_SDU\_ID 0x3 Invalid configuration set selection FRARTP\_E\_INIT\_FAILED 0x4

*Type of error Related error code Error value*

54 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-17-5) [SRS\\_Fr\\_05089](#page-17-6)

<span id="page-53-0"></span>**7.6 Error Classification**

the respective subsections below.

<span id="page-53-1"></span>**7.6.1 Development Errors**

<span id="page-53-2"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

<span id="page-53-3"></span>**7.6.3 Production Errors**

<span id="page-53-5"></span>**7.7 Security Events**

There are no production errors.

<span id="page-53-4"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

BSW modules.

d

c

Layer

<span id="page-54-1"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-17-7)

dIf development error detection is enabled, all APIs with a parameter containing an SDU or a PDU identifier shall check the identifier and raise the development error [FRARTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-53-7) when the identifier has not been configured.c

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-54-4"></span>implementation specific *Type* –

*Comment* –

**[SWS\_FrArTp\_00141] Definition of imported datatypes of module FrArTp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

**[SWS\_FrArTp\_00288] Definition of datatype FrArTp\_ConfigType** d

5

55 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

<span id="page-54-0"></span>**[SWS\_FrArTp\_00291]**

<span id="page-54-2"></span>**8.1 Imported types**

<span id="page-54-3"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

*Name* FrArTp\_ConfigType

Comtype

c

Layer

4

The outline of the structure is defined in chapter 10 Configuration Specification.

A pointer to an instance of this structure will be used in the initialization of the FlexRay Transport

*Description* This is the base type for the configuration of the FlexRay Transport Protocol.

<span id="page-55-3"></span>**[SWS\_FrArTp\_00215] Definition of API function FrArTp\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

56 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Protocol.

This is a list of functions provided for upper layer modules.

*Available via* FrArTp.h

<span id="page-55-0"></span>**8.3 Function definitions**

<span id="page-55-1"></span>**8.3.1 Standard functions**

<span id="page-55-2"></span>**8.3.1.1 FrArTp\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00411](#page-17-8)

*Service Name* FrArTp\_GetVersionInfo

*Service ID [hex]* 0x27

*Return value* None

*Available via* FrArTp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void FrArTp\_GetVersionInfo (

)

*Description* Returns the version information.

c

d

c

Layer

<span id="page-56-1"></span>**8.3.2 Initialization and Shutdown**

<span id="page-56-5"></span>**[SWS\_FrArTp\_00147] Definition of API function FrArTp\_Init**

<span id="page-56-0"></span>[const FrArTp\\_ConfigType\\*](#page-54-4) configPtr

*Parameters (in)* configPtr Pointer to FlexRay Transport Protocol configuration.

*Description* This service initializes all global variables of the FlexRay AUTOSAR Transport Layer and sets

Please note: The call of this service is mandatory before using the FrArTp for further

5

57 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-56-6"></span>**[SWS\_FrArTp\_00148] Definition of API function FrArTp\_Shutdown**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-17-9) [SRS\\_Fr\\_05088](#page-17-10)

all states to idle.

<span id="page-56-2"></span>**8.3.2.1 FrArTp\_Init**

*Service Name* FrArTp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrArTp.h

<span id="page-56-3"></span>**8.3.2.2 FrArTp\_Shutdown**

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-17-11)

*Syntax* void FrArTp\_Shutdown (

<span id="page-56-4"></span>void )

*Service Name* FrArTp\_Shutdown

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrArTp\_Init (

)

d

c

d

processing.

Layer

4

*Description* This service closes all pending transport protocol connections by simply stopping operation,

frees all resources and stops the FrArTp Module

<span id="page-57-3"></span>**[SWS\_FrArTp\_00149] Definition of API function FrArTp\_Transmit**

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

58 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-17-12) [SRS\\_Fr\\_05075](#page-17-13)

*Syntax* Std\_ReturnType FrArTp\_Transmit (

)

*Description* Requests transmission of a PDU.

<span id="page-57-2"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Parameters (out)* None *Return value* None

*Available via* FrArTp.h

<span id="page-57-0"></span>**8.3.3 Normal Operation**

<span id="page-57-1"></span>**8.3.3.1 FrArTp\_Transmit**

*Service Name* FrArTp\_Transmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrArTp.h

*Sync/Async* Synchronous

c

d

c

Layer

E\_NOT\_OK: Cancellation was rejected by the destination module.

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-58-0"></span>**8.3.3.2 FrArTp\_CancelTransmit**

*Service Name* FrArTp\_CancelTransmit

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrArTp.h

<span id="page-58-1"></span>**8.3.3.3 FrArTp\_CancelReceive**

*Service Name* FrArTp\_CancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrArTp.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-58-3"></span>)

module.

c

c

*Sync/Async* Synchronous

<span id="page-58-2"></span>)

module.

*Syntax* Std\_ReturnType FrArTp\_CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduR\_FrArTpTxConfirmation will be called with E\_NOT\_OK.

*Syntax* Std\_ReturnType FrArTp\_CancelReceive ( PduIdType RxPduId

**[SWS\_FrArTp\_00150] Definition of API function FrArTp\_CancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

Please note: When a transfer is successfully cancelled, the function

**[SWS\_FrArTp\_00229] Definition of API function FrArTp\_CancelReceive** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

59 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

Layer

<span id="page-59-0"></span>**8.3.3.4 FrArTp\_ChangeParameter**

*Service Name* FrArTp\_ChangeParameter

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrArTp.h

during an ongoing reception.

<span id="page-59-1"></span>**8.4 Callback notifications**

<span id="page-59-2"></span>**8.4.1 FrArTp\_TriggerTransmit**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-17-12)

*Service Name* FrArTp\_TriggerTransmit

)

This is a list of functions provided for other modules.

*Syntax* Std\_ReturnType FrArTp\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Parameters (in)*

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType FrArTp\_ChangeParameter ( PduIdType id,

uint16 value

<span id="page-59-3"></span>TPParameterType parameter,

**[SWS\_FrArTp\_00151] Definition of API function FrArTp\_ChangeParameter** d

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

Caveats: According to ISO 15765-2 [\[6\]](#page-12-8), it is not possible to change a parameter value

<span id="page-59-5"></span>**[SWS\_FrArTp\_00154] Definition of callback function FrArTp\_TriggerTransmit**

<span id="page-59-4"></span>5

60 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

Layer

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

**[SWS\_FrArTp\_00152] Definition of callback function FrArTp\_RxIndication** d

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Please note: This function might be called in interrupt context

<span id="page-60-1"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

61 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrArTp.h

<span id="page-60-0"></span>**8.4.2 FrArTp\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrArTp.h

*Sync/Async* Synchronous

*Service Name* FrArTp\_RxIndication

*Syntax* void FrArTp\_RxIndication (

)

c

c

*Sync/Async* Synchronous

Layer

**[SWS\_FrArTp\_00153] Definition of callback function FrArTp\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

**[SWS\_FrArTp\_00162] Definition of scheduled function FrArTp\_MainFunction** d

Please note: This function is called directly by the Basic Software Scheduler (SchM).

62 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-61-0"></span>**8.4.3 FrArTp\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrArTp.h

<span id="page-61-1"></span>**8.5 Scheduled functions**

<span id="page-61-2"></span>**8.5.1 FrArTp\_MainFunction**

*Service ID [hex]* 0x10

*Available via* SchM\_FrArTp.h

*Service Name* FrArTp\_MainFunction

*Syntax* void FrArTp\_MainFunction ( void )

*Description* Schedules the FlexRay TP. (Entry point for scheduling)

c

c

*Sync/Async* Synchronous

*Service Name* FrArTp\_TxConfirmation

*Syntax* void FrArTp\_TxConfirmation (

)

<span id="page-61-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

Layer

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

<span id="page-62-0"></span>**8.6 Expected interfaces**

<span id="page-62-1"></span>**8.6.1 Mandatory interfaces**

ality of the module.

**ArTp** d

c

<span id="page-62-2"></span>**8.6.2 Optional interfaces**

of the module.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

LSduR\_FrArTpTransmit (draft) LsduR\_FrArTp.h Requests transmission of a PDU.

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_FrArTp\_00219] Definition of mandatory interfaces required by module Fr**

PduR\_FrArTpCopyRxData PduR\_FrArTp.h This function is called to provide the received data of

PduR\_FrArTpCopyTxData PduR\_FrArTp.h This function is called to acquire the transmit data of

PduR\_FrArTpRxIndication PduR\_FrArTp.h Called after an I-PDU has been received via the TP

PduR\_FrArTpStartOfReception PduR\_FrArTp.h This function is called at the start of receiving an

PduR\_FrArTpTxConfirmation PduR\_FrArTp.h This function is called after the I-PDU has been

This section defines all interfaces, which are required to fulfill an optional functionality

63 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Layer

**[SWS\_FrArTp\_00220] Definition of optional interfaces requested by module FrAr**

64 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

**Tp** d

c

<span id="page-63-0"></span>**8.7 Service Interfaces**

No service interfaces provided.

Layer

«module» LSduR

-

-

 

FrArTp\_RxIndication()

 

Although the following sequence diagrams are quite detailed, they do not depict every

«module» FrArTp

Frame Transmit Sender

 

**Figure 9.1**

65 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

 

detail. Thus, they should be seen as an addendum to this specification.

<span id="page-64-0"></span>**9 Sequence diagrams**

<span id="page-64-1"></span>**9.1 N-SDU Transmission**

opt Retry enabled [YES]

opt Acknowledgement enabled

[NACK]

[YES]

[WT]

[OVFLW]

alt Value of FS and ACK fields

<span id="page-64-2"></span>**9.1.1 Unsegmented N-SDU Transmission**

ref

FrArTp\_Transmit()

-

-

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpTxConfirmation()

«module» PduR

Layer

«module» LSduR

<span id="page-65-0"></span>**9.1.2 Segmented N-SDU Transmission without Retry**

ref

FrArTp\_Transmit()

ref

PduR\_FrArTpTxConfirmation()

-

PduR\_FrArTpTxConfirmation()

«module» FrArTp

Frame Transmit Sender

- 

FrArTp\_RxIndication()

Frame Transmit Sender

**Figure 9.2**

66 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

- 

- 

FrArTp\_RxIndication()

«module» PduR

alt Value of FS field [FC(WT)]

loop until All blocks of the message are sent

opt Acknowledgement enabled

loop for each CF of block

[YES]

[FC(OVFLW)]

Layer

AUTOSAR CP R24-11

«module» LSduR

 

 

 

- 

- 

 -&-

> -

FrArTp\_RxIndication()

«module» FrArTp

Frame Transmit Sender

 

Frame Transmit Sender

**Figure 9.3**

67 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

" #\$% ! #-

FrArTp\_RxIndication()

 

<span id="page-66-0"></span>**9.1.3 Segmented N-SDU Transmission with Retry**

ref

FrArTp\_Transmit()

-

PduR\_FrArTpTxConfirmation()

!-

«module» PduR

alt Value of FS and ACK fields

loop until All blocks of the message are sent

opt Acknowledgement enabled

loop for each CF of block

ref

PduR\_FrArTpTxConfirmation()

-

[FC(WT)]

[FC(OVFLW)]

[AF(NACK)]

[YES]

Layer

«module» LSduR

<span id="page-67-0"></span>**9.1.3.1 N-PDU Transmission during N-SDU Transmission**

«module» FrArTp

Data Copy Sender

- 

**Figure 9.4**

 

LSduR\_FrArTpTransmit()

FrArTp\_TxConfirmation()

«module» FrArTp

> -

> -

 

FrArTp\_MainFunction()

 

FrArTp\_TriggerTransmit()

«module» PduR

opt First Frame with Retry [NO] ref

opt FrIf configured for Direct Transmit

opt LSduR\_FrArTpTransmit returned E\_NOT\_OK

- 

 

<span id="page-67-1"></span>**9.1.4 N-PDU Data Copying during N-SDU Transmission**

loop until ((Data copied) or (FRTP\_TIME\_CS elapsed))

alt Return value of PduR\_FrArTpCopyTxData

PduR\_FrArTpTxConfirmation()

PduR\_FrArTpCopyTxData()

PduR\_FrArTpTxConfirmation()

**Figure 9.5**

68 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[BUFREQ\_OK or BUFREQ\_E\_BUSY]

«module» PduR

[BUFREQ\_E\_NOT\_OK]

opt Data copied [NO]

PduR\_FrArTpTxConfirmation()

[NO]

[YES]

Layer

«module» LSduR

-

«module» FrArTp

> -

> -

- 

- 

- 

PduR\_FrArTpTxConfirmation()

FrArTp\_CancelTransmit()

**Figure 9.6**

«module» FrArTp

PduR\_FrArTpStartOfReception() FrArTp\_RxIndication()

Data Copy Receiver Unsegmented

Frame Transmit Receiver

Frame Transmit Receiver

**Figure 9.7**

69 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

 

-

-

 --

FrArTp\_CancelTransmit()

PduR\_FrArTpTxConfirmation()

FrArTp\_CancelTransmit()

FrArTp\_Transmit()

<span id="page-68-0"></span>**9.1.4.1 Transmit Cancellation**

«module» PduR

alt Last N-PDU transmitted

[YES]

[NO]

<span id="page-68-2"></span>**9.2.1 Unsegmented N-SDU Reception**

alt Return value of PduR\_FrArTpStartOfReception [BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK]

ref

ref

ref

PduR\_FrArTpRxIndication()

«module» PduR

opt Acknowledgement enabled

opt Acknowledgement enabled

[YES]

[BUFREQ\_OK]

[YES]

<span id="page-68-1"></span>**9.2 N-SDU Reception**

Layer

«module» LSduR

<span id="page-69-0"></span>**9.2.2 N-PDU Data Copying during Unsegmented N-SDU Reception**

«module» FrArTp

Frame Transmit Receiver

- 

-

FrArTp\_MainFunction()

Frame Transmit Receiver

Frame Transmit Receiver

- 

- 

- 

**Figure 9.8**

70 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

 

 

 

Decrease FRTP\_MAX\_RN()

Frame Transmit Receiver

 

 

 

 

 

«module» PduR

loop while Reported buffer size too small

opt Acknowledgement enabled

opt FRTP\_TIME\_BR elapsed

alt Acknowledgement enabled

alt FRTP\_MAX\_RN exhausted

opt Return value of PduR\_FrArTpCopyRxData

opt Acknowledgement enabled

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

PduR\_FrArTpRxIndication()

PduR\_FrArTpCopyRxData()

PduR\_FrArTpRxIndication()

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

PduR\_FrArTpCopyRxData()

ref

PduR\_FrArTpRxIndication()

ref

PduR\_FrArTpRxIndication()

ref

[YES]

[BUFREQ\_OK]

[YES]

[YES]

[YES]

[NO]

[YES]

[NO]

Layer

«module» LSduR

FrArTp\_RxIndication()

 !

«module» FrArTp

DataCopy Receiver Segmented

Wait For Buffer Receiver Segmented

Frame Transmit Receiver

<span id="page-70-0"></span>**9.2.3 Segmented N-SDU Reception**

«module» PduR

opt Acknowledgement enabled

alt Return value of PduR\_FrArTpStartOfReception [BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK]

loop until All blocks received

opt Retry enabled [NO]

[BUFREQ\_OK]

[YES]

loop for each CF of block

[YES]

[YES]

opt (Sequence Error) or (FRTP\_TIMEOUT\_CR elapsed)

ref

ref

ref

ref

ref

PduR\_FrArTpStartOfReception()

ref

PduR\_FrArTpRxIndication()

-- -- 

PduR\_FrArTpRxIndication()

 

-

Frame Transmit Receiver

DataCopy Receiver Segmented

Frame Transmit Receiver

**Figure 9.9**

71 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

-

\$

FrArTp\_RxIndication()

!

\$" !

"#!

opt Acknowledgement enabled

opt Retry enabled [YES]

alt Acknowledgement enabled

[YES]

Layer

AUTOSAR CP R24-11

"#!

«module» LSduR

-

 

-

 

 

Decrease FRTP\_MAX\_WFT ()

FrArTp\_MainFunction()

 

-

 

<span id="page-71-0"></span>**9.2.4 Wait for Buffer during Segmented N-SDU Reception**

loop until ((Buffer for one block available) or (FRTP\_MAX\_WFT exhausted))

PduR\_FrArTpCopyRxData()

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

PduR\_FrArTpRxIndication()

ref

ref

ref

PduR\_FrArTpRxIndication()

«module» FrArTp

Frame Transmit Receiver

Frame Transmit Receiver

Frame Transmit Receiver

**Figure 9.10**

72 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

Frame Transmit Receiver -

 

«module» PduR

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_OK]

[YES]

[YES]

[NO]

opt FRTP\_TIME\_BR elapsed

alt Buffer for one block available

Layer

«module» LSduR

 

«module» LSduR

<span id="page-72-0"></span>**9.2.5 N-PDU Data Copying during Segmented N-SDU Reception**

«module» FrArTp

FrArTp\_MainFunction() PduR\_FrArTpCopyRxData()

«module» PduR

alt Return value of PduR\_FrArTpCopyRxData

[BUFREQ\_OK]

[YES]

[NO]

«module» PduR

[BUFREQ\_E\_OVFL or BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_BUSY]

ref

<span id="page-72-1"></span>**9.2.6 N-PDU Transmission during N-SDU Reception**

opt LSduR\_FrArTpTransmit returned E\_NOT\_OK

- 

 

PduR\_FrArTpRxIndication()

opt FrIf configured for Direct Transmit

PduR\_FrArTpRxIndication()

- 

- 

**Figure 9.11**

«module» FrArTp

**Figure 9.12**

73 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

 

 

FrArTp\_TriggerTransmit()

LSduR\_FrArTpTransmit()

FrArTp\_TxConfirmation()

Frame Transmit Receiver

Layer

«module» FrArTp

FrArTp\_CancelReceive()

PduR\_FrArTpRxIndication() FrArTp\_CancelReceive()

PduR\_FrArTpStartOfReception()

FrArTp\_CancelReceive()

PduR\_FrArTpRxIndication()

**Figure 9.13**

74 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

- 

-

- 

-

-

 

 

 

 

 

<span id="page-73-0"></span>**9.2.7 Receive Cancellation**

«module» PduR

alt Last N-PDU received

[YES]

[NO]

Layer

<span id="page-74-0"></span>**10 Configuration specification**

<span id="page-74-1"></span>**10.1 How to read this chapter**

FrArTp.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-74-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-74-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

75 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

intend to leave Chapter [10.1](#page-74-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-99-0) specifies published information of the module FrArTp.

<span id="page-74-2"></span>**10.2 Containers and configuration parameters**

The following pictures give an overview of the configuration:

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-54-1)

Layer

FrArTpGeneral: EcucParamConfContainerDef

+container

+container

FrArTpMultipleConfig: EcucParamConfContainerDef

**Figure 10.1: FrArTp main configuration**

76 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

FrArTp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

Layer

AUTOSAR CP R24-11

FrArTpDevErrorDetect: EcucBooleanParamDef defaultValue = false FrArTpHaveAckRt: EcucBooleanParamDef

FrArTpHaveGrpSeg: EcucBooleanParamDef

FrArTpHaveTc: EcucBooleanParamDef

FrArTpHaveLm: EcucBooleanParamDef

FrArTpVersionInfoApi: EcucBooleanParamDef defaultValue = false FrArTpMainFuncCycle: EcucFloatParamDef min = 0 max = INF

FrArTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

FrArTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrArTpMaxBs: EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 0 max = 255

FrArTpTimeCs: EcucFloatParamDef

min = 0 max = 65.535

FrArTpMaxAr: EcucIntegerParamDef min = 0 max = 255

FRARTP\_ISO: EcucEnumerationLiteralDef

FRARTP\_ISO6: EcucEnumerationLiteralDef

FRARTP\_L4G: EcucEnumerationLiteralDef

FRARTP\_OB: EcucEnumerationLiteralDef

FRARTP\_TB: EcucEnumerationLiteralDef +literal

+literal

+literal

+parameter

+parameter

+literal

+literal

+literal

+literal

+literal

FRARTP\_NO: EcucEnumerationLiteralDef

FRARTP\_ACK\_WITHOUT\_RT: EcucEnumerationLiteralDef

FRARTP\_ACK\_WITH\_RT: EcucEnumerationLiteralDef

max = 255 FrArTpStMin:

+parameter

FrArTpMaxRn: max = 0.127

+parameter

EcucFloatParamDef min = 0

FrArTpMaxWft: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

FrArTpMaxAs: EcucIntegerParamDef min = 0 max = 255

FrArTpLm: EcucEnumerationParamDef

FrArTpAdrType: EcucEnumerationParamDef

FrArTpAckType: EcucEnumerationParamDef

> FrArTpTimeBr: EcucFloatParamDef

+parameter

**Figure 10.2: FrArTpChannel configuration**

77 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

+parameter

+parameter

+parameter

min = 0 max = 65.535 Layer

AUTOSAR CP R24-11

FrArTpTimeoutAs: EcucFloatParamDef

FrArTpTimeoutBs: EcucFloatParamDef

FrArTpTimeoutAr: EcucFloatParamDef

FrArTpGrpSeg: EcucBooleanParamDef

FrArTpTc: EcucBooleanParamDef defaultValue = false

FrArTpConcurrentConnections: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

FrArTpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrArTpPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FrArTpStMinGrpSeg: EcucFloatParamDef

min = 0 max = 0.127 lowerMultiplicity = 0 upperMultiplicity = 1

FrArTpTimeoutCr: EcucFloatParamDef

min = 0 max = 65.535

min = 0 max = 65.535

min = 0 max = 65.535

min = 0 max = 65.535

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

+destination

+reference

+parameter

+parameter

+reference

FrArTpSduTxId: EcucIntegerParamDef

FrArTpTxSduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

FrArTpRxSduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

FrArTpSduRxId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

FrArTpTxSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrArTpRxSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrArTpLa: EcucIntegerParamDef

FrArTpRa: EcucIntegerParamDef

FrArTpConPrioPdus: EcucIntegerParamDef

<span id="page-77-1"></span>**Figure 10.3: FrArTpConnection configuration**

78 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 FrArTpMultRec: EcucBooleanParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

+parameter

**[ECUC\_FrArTp\_00001] Definition of EcucModuleDef FrArTp** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Description** Configuration of the FrArTp (FlexRay Transport Protocol) module.

<span id="page-77-0"></span>**10.2.1 FrArTp**

**Module Name** FrArTp

**Post-Build Variant Support** true

+parameter

+parameter

+parameter

+subContainer

+subContainer

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrArTpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Layer

**Included Containers**

<span id="page-78-0"></span>**10.2.2 FrArTpGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**tect** d

**Container Name** FrArTpGeneral **Parent Container** [FrArTp](#page-77-1)

**Parameter Name** FrArTpDevErrorDetect **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

c

**eral** d

**Container Name Multiplicity Scope / Dependency**

[FrArTpGeneral](#page-78-1) 1 This container contains the general configuration (parameters) of

**[ECUC\_FrArTp\_00012] Definition of EcucParamConfContainerDef FrArTpGen-**

**Description** This container contains the general configuration (parameters) of the FlexRay TP.

<span id="page-78-3"></span>**[ECUC\_FrArTp\_00011] Definition of EcucBooleanParamDef FrArTpDevErrorDe-**

<span id="page-78-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

79 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

[FrArTpDevErrorDetect](#page-78-2) 1 [\[ECUC\\_FrArTp\\_00011\]](#page-78-3) [FrArTpHaveAckRt](#page-79-0) 1 [\[ECUC\\_FrArTp\\_00014\]](#page-79-1) [FrArTpHaveGrpSeg](#page-79-2) 1 [\[ECUC\\_FrArTp\\_00015\]](#page-79-3) [FrArTpHaveLm](#page-80-0) 1 [\[ECUC\\_FrArTp\\_00016\]](#page-80-1) [FrArTpHaveTc](#page-80-2) 1 [\[ECUC\\_FrArTp\\_00017\]](#page-80-3) [FrArTpMainFuncCycle](#page-80-4) 1 [\[ECUC\\_FrArTp\\_00020\]](#page-80-5) [FrArTpVersionInfoApi](#page-81-1) 1 [\[ECUC\\_FrArTp\\_00054\]](#page-81-2)

[FrArTpMultipleConfig](#page-98-1) 1 This container contains the configuration parameters and sub

the FlexRay TP.

<span id="page-78-1"></span>containers of the AUTOSAR FrArTp module.

Layer

4

<span id="page-79-1"></span>**[ECUC\_FrArTp\_00014] Definition of EcucBooleanParamDef FrArTpHaveAckRt** d

**Pre-compile time** X All Variants

**Description** Preprocessor switch for enabling the Acknowledgement and retry mechanisms.

**Link time** –

**Post-build time** –

**Description** Preprocessor switch for enabling segmentation of 1:n messages.

<span id="page-79-3"></span>**[ECUC\_FrArTp\_00015] Definition of EcucBooleanParamDef FrArTpHaveGrpSeg**

<span id="page-79-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

80 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Link time** –

<span id="page-79-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrArTpHaveAckRt **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FrArTpHaveGrpSeg **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

c

c

d

c

Layer

<span id="page-80-1"></span>**[ECUC\_FrArTp\_00016] Definition of EcucBooleanParamDef FrArTpHaveLm** d

**Description** Preprocessor switch for enabling the mechanism for message longer than allowed by.

**Link time** –

<span id="page-80-2"></span>**Post-build time** –

<span id="page-80-3"></span>**[ECUC\_FrArTp\_00017] Definition of EcucBooleanParamDef FrArTpHaveTc** d

**Description** Preprocessor switch for enabling Transmit Cancellation and Receive Cancellation.

**Link time** –

**Post-build time** –

<span id="page-80-5"></span>**[ECUC\_FrArTp\_00020] Definition of EcucFloatParamDef FrArTpMainFuncCycle**

**Description** This parameter contains the calling period of the TPs Main Function. The parameter is

**Link time** –

5

81 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-80-4"></span>specified in seconds.

**Pre-compile time** X All Variants

<span id="page-80-0"></span>**Pre-compile time** X All Variants

**Parameter Name** FrArTpHaveLm **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrArTpHaveTc **Parent Container** [FrArTpGeneral](#page-78-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** FrArTpMainFuncCycle **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

c

c

d

Layer

<span id="page-81-1"></span>4

<span id="page-81-2"></span>**[ECUC\_FrArTp\_00054] Definition of EcucBooleanParamDef FrArTpVersionInfo**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

All parameters within this section are global and, of course, only present once for the

**[ECUC\_FrArTp\_00005] Definition of EcucParamConfContainerDef FrArTpChan-**

**Description** This container contains the configuration (parameters) of one FlexRay TP channel.

82 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Link time** –

<span id="page-81-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**Parameter Name** FrArTpVersionInfoApi **Parent Container** [FrArTpGeneral](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-81-0"></span>**10.2.3 FrArTpChannel**

whole module.

**nel** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** FrArTpChannel **Parent Container** [FrArTpMultipleConfig](#page-98-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Preprocessor switch for enabling the Version info API.

c

c

**Api** d

Layer

**Included Parameters**

**Included Containers**

c

d

**Range**

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-82-0"></span>channel.

**Parameter Name** FrArTpAckType **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

[FrArTpPdu](#page-91-1) 1..\* Container to hold the PDU parameters.

[FrArTpConnection](#page-93-1) 1..\* This container contains the configuration (parameters) of one

<span id="page-82-1"></span>**[ECUC\_FrArTp\_00002] Definition of EcucEnumerationParamDef FrArTpAckType**

**Description** This parameter defines the type of acknowledgement which is used for the specific

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

FlexRay TP connection.

FRARTP\_ACK\_WITHOUT\_RT Acknowledgement without retry FRARTP\_ACK\_WITH\_RT Acknowledgement with retry

<span id="page-82-2"></span>FRARTP\_NO No acknowledgement

<span id="page-82-3"></span>5

83 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

A connection can only belong to one channel.

ImplementationType: PduInfoType

[FrArTpAckType](#page-82-0) 1 [\[ECUC\\_FrArTp\\_00002\]](#page-82-1) [FrArTpAdrType](#page-83-1) 1 [\[ECUC\\_FrArTp\\_00008\]](#page-83-2) [FrArTpConcurrentConnections](#page-83-0) 0..1 [\[ECUC\\_FrArTp\\_00057\]](#page-83-3) [FrArTpGrpSeg](#page-84-3) 1 [\[ECUC\\_FrArTp\\_00013\]](#page-84-5) [FrArTpLm](#page-84-0) 1 [\[ECUC\\_FrArTp\\_00019\]](#page-84-6) [FrArTpMaxAr](#page-84-4) 1 [\[ECUC\\_FrArTp\\_00021\]](#page-84-7) [FrArTpMaxAs](#page-85-0) 1 [\[ECUC\\_FrArTp\\_00022\]](#page-85-1) [FrArTpMaxBs](#page-85-2) 1 [\[ECUC\\_FrArTp\\_00023\]](#page-85-3) [FrArTpMaxRn](#page-86-1) 1 [\[ECUC\\_FrArTp\\_00026\]](#page-86-2) [FrArTpMaxWft](#page-86-0) 0..1 [\[ECUC\\_FrArTp\\_00059\]](#page-86-3) [FrArTpStMin](#page-87-1) 1 [\[ECUC\\_FrArTp\\_00042\]](#page-87-2) [FrArTpStMinGrpSeg](#page-87-0) 0..1 [\[ECUC\\_FrArTp\\_00060\]](#page-87-3) [FrArTpTc](#page-88-0) 1 [\[ECUC\\_FrArTp\\_00043\]](#page-88-2) [FrArTpTimeBr](#page-88-1) 1 [\[ECUC\\_FrArTp\\_00044\]](#page-88-3) [FrArTpTimeCs](#page-89-1) 1 [\[ECUC\\_FrArTp\\_00046\]](#page-89-2) [FrArTpTimeoutAr](#page-89-0) 1 [\[ECUC\\_FrArTp\\_00048\]](#page-89-3) [FrArTpTimeoutAs](#page-90-1) 1 [\[ECUC\\_FrArTp\\_00049\]](#page-90-3) [FrArTpTimeoutBs](#page-90-0) 1 [\[ECUC\\_FrArTp\\_00050\]](#page-90-4) [FrArTpTimeoutCr](#page-90-2) 1 [\[ECUC\\_FrArTp\\_00051\]](#page-90-5) Layer

4

<span id="page-83-2"></span>**[ECUC\_FrArTp\_00008] Definition of EcucEnumerationParamDef FrArTpAdrType**

**Description** This parameter states the addressing type this connection has. The meanings of the

<span id="page-83-5"></span><span id="page-83-4"></span>FRARTP\_TB Two Bytes

<span id="page-83-3"></span>**[ECUC\_FrArTp\_00057] Definition of EcucIntegerParamDef FrArTpConcurrent**

**Description** This parameter defines the number of connections that can be active at the same time.

**Link time** –

**Link time** –

84 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-83-0"></span>If set to 0, all configured connections can be active at the same time.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-83-1"></span>values are one byte and two byte.

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Scope / Dependency** scope: local

**Parameter Name** FrArTpAdrType **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucEnumerationParamDef

**Parameter Name** FrArTpConcurrentConnections

**Range** FRARTP\_OB One Byte

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Connections** d

c

d

c

c

Layer

<span id="page-84-5"></span>**[ECUC\_FrArTp\_00013] Definition of EcucBooleanParamDef FrArTpGrpSeg** d

**Description** Here can be specified, whether segmentation within a 1:n connection is allowed or not.

**Link time** –

<span id="page-84-6"></span>**[ECUC\_FrArTp\_00019] Definition of EcucEnumerationParamDef FrArTpLm** d

**Description** This specifies the maximum message length for the particular channel.

**Link time** –

<span id="page-84-7"></span>**[ECUC\_FrArTp\_00021] Definition of EcucIntegerParamDef FrArTpMaxAr** d

**Description** This parameter defines the maximum number of trying to send a frame when a

5

85 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-84-4"></span>TIMEOUT AR occurs.

<span id="page-84-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-8"></span><span id="page-84-0"></span>FRARTP\_ISO Up to (2\*\*12)-1 Byte message length (No FF-Ex

<span id="page-84-2"></span>FRARTP\_ISO6 As ISO, but the maximum payload length is

CAN.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-1"></span>FRARTP\_L4G SF-E allowed (SF of arbitrary length depending

or SF-E or AF shall be used and recognized)

limited to 6 byte (SF-I, FF-I, CF). This is necessary to route TP on CAN when using Extended Addressing or Mixed Addressing on

on FrArTpPduLength), up to (2\*\*32)-1 byte message length (all FF-x allowed).

**Parameter Name** FrArTpGrpSeg **Parent Container** [FrArTpChannel](#page-81-3)

**Scope / Dependency** scope: local

**Parameter Name** FrArTpLm **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpMaxAr **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Range**

c

Layer

4

**Link time** –

<span id="page-85-1"></span>**[ECUC\_FrArTp\_00022] Definition of EcucIntegerParamDef FrArTpMaxAs** d

**Description** This parameter defines the maximum number of trying to send a frame when a

**Link time** –

<span id="page-85-3"></span>**[ECUC\_FrArTp\_00023] Definition of EcucIntegerParamDef FrArTpMaxBs** d

**Link time** –

86 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Description** This parameter defines the number of consecutive CFs between two FCs (block size).

<span id="page-85-0"></span>TIMEOUT AS occurs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-85-2"></span>Valid values are 1 .. 16 when retry is activated, and 0 .. 255 otherwise.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpMaxAs **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpMaxBs **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

Layer

<span id="page-86-2"></span>**[ECUC\_FrArTp\_00026] Definition of EcucIntegerParamDef FrArTpMaxRn** d

**Description** This parameter defines the maximum number of retries (if retry is configured for the

**Link time** –

<span id="page-86-3"></span>**[ECUC\_FrArTp\_00059] Definition of EcucIntegerParamDef FrArTpMaxWft** d

**Description** This parameter defines the maximal number of wait frames to be sent for a pending

**Link time** –

**Link time** –

87 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-86-0"></span>connection.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-86-1"></span>particular channel).

**Parameter Name** FrArTpMaxRn **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpMaxWft **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

Layer

<span id="page-87-2"></span>**[ECUC\_FrArTp\_00042] Definition of EcucFloatParamDef FrArTpStMin** d

Parameter interface.

within one FlexRay cycle.

**Link time** –

<span id="page-87-3"></span>**[ECUC\_FrArTp\_00060] Definition of EcucFloatParamDef FrArTpStMinGrpSeg** d

**Description** This parameter defines the minimum amount of time between two succeeding CFs of a

Parameter interface.

pool are scheduled.

pool within one FlexRay cycle.

**Link time** –

5

88 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

scheduled.

**Description** This parameter defines the minimum amount of time between two succeeding CFs of a

<span id="page-87-1"></span>1:1 segmented transmission in seconds. Valid values are 0, 100µs, 200µs .. 900µs, 1ms, 2ms .. 127ms. The value can be changed at runtime using the FrArTp\_Change

Please note: Due to the scheduling strategies of FrArTp, FrArTpStMin can only be kept to a degree defined by the maximum temporal distance of the PDUs of a PDU pool

FrArTpStMin must be an integer multiple of the cycle length multiplied with the multiplexing factor, i.e. FrArTpStMin = n \* FrIfGdCycle \* m, where n is an integer >= 0 and m is the cycle multiplexor of those cycles where PDUs of the PDU pool are

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-87-0"></span>1:n segmented transmission in seconds. Valid values are 0, 100µs, 200µs ... 900µs, 1ms, 2ms .. 127ms. The value can be changed at runtime using the FrArTp\_Change

FrArTpStMinGrpSeg must be an integer multiple of the cycle length multiplied with the multiplexing factor, i.e. FrArTpStMinGrpSeg = n \* FrIfGdCycle \* m, where n is an integer >= 0 and m is the cycle multiplexor of those cycles where PDUs of the PDU

Please note: Due to the scheduling strategies of FrArTp, FrArTpStMinGrpSeg can only be kept to a degree defined by the maximum temporal distance of the PDUs of a PDU

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrArTpStMin **Parent Container** [FrArTpChannel](#page-81-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Type** EcucFloatParamDef

**Range** [0 .. 0.127]

**Scope / Dependency** scope: local

**Parameter Name** FrArTpStMinGrpSeg **Parent Container** [FrArTpChannel](#page-81-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** [0 .. 0.127]

**Type** EcucFloatParamDef

Layer

4

**Description** With this switch Transmit Cancellation and Receive Cancellation can be turned on or off

**Link time** –

<span id="page-88-3"></span>**[ECUC\_FrArTp\_00044] Definition of EcucFloatParamDef FrArTpTimeBr** d

bus has also to be considered).

**Link time** –

89 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

performance requirement.

**Description** This parameter defines the time in seconds between receiving the last CF of a block or an FF-x (or SF-x) and sending out an FC or AF.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-88-1"></span>It is obvious that FRARTP\_TIME\_BR + (FRARTP\_TIMEOUT\_AR \* FRARTP\_MAX\_ AR) < FRARTP\_TIMEOUT\_BS must hold (because the transmission duration on the

This parameter is defined in ISO 15765-2. It is contained in the configuration as a

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

<span id="page-88-2"></span>**[ECUC\_FrArTp\_00043] Definition of EcucBooleanParamDef FrArTpTc** d

<span id="page-88-0"></span>for this channel.

**Scope / Dependency** scope: local

**Parameter Name** FrArTpTc **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpTimeBr **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

Layer

<span id="page-89-2"></span>**[ECUC\_FrArTp\_00046] Definition of EcucFloatParamDef FrArTpTimeCs** d

has also to be considered).

performance requirement.

**Link time** –

<span id="page-89-3"></span>**[ECUC\_FrArTp\_00048] Definition of EcucFloatParamDef FrArTpTimeoutAr** d

**Link time** –

90 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Description** This parameter states the timeout in seconds between the PDU transmit request of the

FlexRay Interface on the receiver side (for FC or AF).

**Description** This parameter defines the time in seconds between the sending of two consecutive

<span id="page-89-1"></span>CFs or between reception of an FC or AF and sending of the next CF .

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-0"></span>Transport Layer to the FlexRay Interface and the corresponding confirmation of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

It is obvious that FRARTP\_TIME\_CS + (FRARTP\_TIMEOUT\_AS \* FRARTP\_MAX\_AS) < FRARTP\_TIMEOUT\_CR must hold (because the transmission duration on the bus

This parameter is defined in ISO 15765-2. It is contained in the configuration as a

**Parameter Name** FrArTpTimeCs **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpTimeoutAr **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

Layer

<span id="page-90-1"></span>first PDU of the group used in the current connection of the Transport Layer to the Flex Ray Interface and the corresponding confirmation of the FlexRay Interface (when having sent the last PDU of the group used in this connection) on the sender side

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-90-2"></span>case of retry) after receiving the last CF or after sending an FC or AF on the receiver

<span id="page-90-3"></span>**[ECUC\_FrArTp\_00049] Definition of EcucFloatParamDef FrArTpTimeoutAs** d

**Link time** –

<span id="page-90-4"></span>**[ECUC\_FrArTp\_00050] Definition of EcucFloatParamDef FrArTpTimeoutBs** d

**Description** This parameter defines the timeout in seconds for waiting for an FC or AF on the

**Link time** –

<span id="page-90-5"></span>**[ECUC\_FrArTp\_00051] Definition of EcucFloatParamDef FrArTpTimeoutCr** d

**Description** This parameter defines the timeout value in seconds for waiting for a CF or FF-x (in

5

91 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-90-0"></span>sender side in a 1:1 connection.

(SF-x, FF-x, CF).

**Description** This parameter states the timeout in seconds between the PDU transmit request for the

**Parameter Name** FrArTpTimeoutAs **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpTimeoutBs **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpTimeoutCr **Parent Container** [FrArTpChannel](#page-81-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

side.

**Value Configuration Class**

**Value Configuration Class**

c

c

Layer

4

The two parameters, FrArTpTimeBr and FrArTpTimeCs, are not software configuration parameters, they are contained in [\[6\]](#page-12-8) as performance requirements. They are just for

All parameters within this section are present for each channel and read-only. They shall be placed outside the source code of the module in order to be modifiable by a

**[ECUC\_FrArTp\_00029] Definition of EcucParamConfContainerDef FrArTpPdu** d

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-91-1"></span>ImplementationType: PduInfoType

[FrArTpPduDirection](#page-92-0) 1 [\[ECUC\\_FrArTp\\_00030\]](#page-92-1) [FrArTpPduId](#page-92-2) 1 [\[ECUC\\_FrArTp\\_00035\]](#page-92-3) [FrArTpPduRef](#page-92-4) 1 [\[ECUC\\_FrArTp\\_00036\]](#page-92-5)

92 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Performance Requirements according to ISO 15765-2**

flashing process without re-flashing the code itself.

**Description** Container to hold the PDU parameters.

**Value Configuration Class**

c

information.

<span id="page-91-0"></span>**10.2.4 FrArTpPdu**

**Container Name** FrArTpPdu **Parent Container** [FrArTpChannel](#page-81-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

Layer

<span id="page-92-1"></span>**[ECUC\_FrArTp\_00030] Definition of EcucEnumerationParamDef FrArTpPduDi-**

<span id="page-92-0"></span>FRARTP\_TX Transmitted PDU

**Link time** –

<span id="page-92-3"></span>**[ECUC\_FrArTp\_00035] Definition of EcucIntegerParamDef FrArTpPduId** d

ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-92-5"></span>**[ECUC\_FrArTp\_00036] Definition of EcucReferenceDef FrArTpPduRef** d

<span id="page-92-4"></span>5

93 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

withAuto = true

**Description** This is the identifier of the LSduR PDUs (Fr N-PDU, Fr L-SDU) in which the Transport

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-92-2"></span>Layer Frames of this channel should be transmitted. For FrArTpPduDirection == FRARTP\_RX, this parameter specifies the ID that is used by LSduR when calling FrAr Tp\_RxIndication, while for FrArTpPduDirection == FRARTP\_TX this ID is used by LSdu

R when calling FrArTp\_TxConfirmation or FrArTp\_TriggerTransmit.

**Pre-compile time** X All Variants

**rection** d

c

c

**Parameter Name** FrArTpPduDirection

**Type** EcucEnumerationParamDef

**Description** This parameter defines the direction of the PDU.

**Range** FRARTP\_RX Received PDU

**Parent Container** [FrArTpPdu](#page-91-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpPduId **Parent Container** [FrArTpPdu](#page-91-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** FrArTpPduRef **Parent Container** [FrArTpPdu](#page-91-1)

**Description** – **Multiplicity** 1

**Value Configuration Class**

Layer

4

**[ECUC\_FrArTp\_00010] Definition of EcucParamConfContainerDef FrArTpCon-**

**Description** This container contains the configuration (parameters) of one FlexRay TP connection. A connection can only belong to one channel.

**Link time** –

[FrArTpConPrioPdus](#page-94-1) 0..1 [\[ECUC\\_FrArTp\\_00058\]](#page-94-2) [FrArTpLa](#page-94-0) 0..1 [\[ECUC\\_FrArTp\\_00018\]](#page-94-3) [FrArTpMultRec](#page-95-0) 1 [\[ECUC\\_FrArTp\\_00027\]](#page-95-2) [FrArTpRa](#page-95-1) 0..1 [\[ECUC\\_FrArTp\\_00037\]](#page-95-3)

[FrArTpRxSdu](#page-97-1) 0..1 Describes the Rx N-SDU. This N-SDU can produce meta data

[FrArTpTxSdu](#page-96-1) 0..1 Describes the Tx N-SDU. This N-SDU can consume meta data

94 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

ADDRESS\_16.

ADDRESS\_16.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-93-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

items of type SOURCE\_ADDRESS\_16 and TARGET\_

items of type SOURCE\_ADDRESS\_16 and TARGET\_

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** FrArTpConnection **Parent Container** [FrArTpChannel](#page-81-3)

**Post-Build Variant Value** true

<span id="page-93-0"></span>**10.2.5 FrArTpConnection**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Value Configuration Class**

c

**nection** d

Layer

<span id="page-94-2"></span>**[ECUC\_FrArTp\_00058] Definition of EcucIntegerParamDef FrArTpConPrioPdus**

**Description** This parameter defines the number of TxNPdus to which this connection has prioritized

**Link time** –

**Link time** –

<span id="page-94-3"></span>**[ECUC\_FrArTp\_00018] Definition of EcucIntegerParamDef FrArTpLa** d

**Description** This parameter defines the Local Address for the respective connection. When the

**Link time** –

95 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

<span id="page-94-1"></span>access. It must be ensured that the number of prioritized PDUs of all connections is

smaller than the total number of TxNPdus in the associated PDU pool.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-94-0"></span>local instance is the sender, this is the Source Address within the TP frame. When the local instance is the receiver, this is the Target Address within the TP frame. Note that in case of 1 byte addressing only the values from 0x0000 - 0x00FF are valid.

If this parameter is not configured, all related Rx N-SDUs must be configured to use the

meta data item TARGET\_ADDRESS\_16, and all related Tx-N-SDUs must be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

configured to use the meta data item SOURCE\_ADDRESS\_16.

d

c

c

**Parameter Name** FrArTpConPrioPdus **Parent Container** [FrArTpConnection](#page-93-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpLa

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FrArTpConnection](#page-93-1)

**Type** EcucIntegerParamDef

Layer

<span id="page-95-0"></span>connection. Of course, if the channel to which the connection is configured has retry or acknowledgement enabled, no retry or acknowledgement will occur in case the

<span id="page-95-1"></span>local instance is the sender, this is the Target Address within the TP frame. When the local instance is the receiver, this is the Source Address within the TP frame. Note that

If this parameter is not configured, all related Rx N-SDUs must be configured to use the meta data item SOURCE\_ADDRESS\_16, and all related Tx-N-SDUs must be

in case of 1 byte addressing only the values from 0x0000 - 0x00FF are valid.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

configured to use the meta data item TARGET\_ADDRESS\_16.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-95-2"></span>**[ECUC\_FrArTp\_00027] Definition of EcucBooleanParamDef FrArTpMultRec** d

**Description** This parameter defines, whether this connection is an 1:1 ('false') or an 1:n ('true')

connection is an 1:n connection.

**Link time** –

<span id="page-95-3"></span>**[ECUC\_FrArTp\_00037] Definition of EcucIntegerParamDef FrArTpRa** d

**Description** This parameter defines the Remote Address for the respective connection. When the

**Link time** –

All parameters within this section are present for each connection and read-only. They shall be placed outside the source code of the module in order to be modifiable by a

96 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Parameter Name** FrArTpMultRec **Parent Container** [FrArTpConnection](#page-93-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrArTpRa

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

flashing process without re-flashing the code itself.

**Parent Container** [FrArTpConnection](#page-93-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

Layer

**[ECUC\_FrArTp\_00055] Definition of EcucParamConfContainerDef FrArTpTxSdu**

<span id="page-96-1"></span>SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Describes the Tx N-SDU. This N-SDU can consume meta data items of type

**Link time** –

[FrArTpSduTxId](#page-96-2) 1 [\[ECUC\\_FrArTp\\_00041\]](#page-96-3) [FrArTpTxSduRef](#page-97-2) 1 [\[ECUC\\_FrArTp\\_00052\]](#page-97-3)

<span id="page-96-3"></span>**[ECUC\_FrArTp\_00041] Definition of EcucIntegerParamDef FrArTpSduTxId** d

be seen as the identifier of a connection.

**Link time** –

**Post-build time** –

97 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

withAuto = true

ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** This is a unique identifier for a received or a to be transmitted message. With this (and

**Pre-compile time** X All Variants

<span id="page-96-2"></span>by means of e.g. a lookup table) the PDU Router can route the message appropriately without dealing with the particularities of the Transport Layer. This parameter can also

**Parameter Name Multiplicity ECUC ID**

<span id="page-96-0"></span>**10.2.6 FrArTpTxSdu**

**Container Name** FrArTpTxSdu **Parent Container** [FrArTpConnection](#page-93-1)

**Parameter Name** FrArTpSduTxId **Parent Container** [FrArTpTxSdu](#page-96-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

c

Layer

<span id="page-97-3"></span>**[ECUC\_FrArTp\_00052] Definition of EcucReferenceDef FrArTpTxSduRef** d

**Link time** –

**[ECUC\_FrArTp\_00038] Definition of EcucParamConfContainerDef FrArTpRxSdu**

**Description** Describes the Rx N-SDU. This N-SDU can produce meta data items of type SOURCE\_ ADDRESS\_16 and TARGET\_ADDRESS\_16.

98 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Link time** –

[FrArTpSduRxId](#page-98-2) 1 [\[ECUC\\_FrArTp\\_00040\]](#page-98-3) [FrArTpRxSduRef](#page-98-4) 1 [\[ECUC\\_FrArTp\\_00039\]](#page-98-5)

**Parameter Name Multiplicity ECUC ID**

<span id="page-97-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-97-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrArTpTxSduRef **Parent Container** [FrArTpTxSdu](#page-96-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** FrArTpRxSdu **Parent Container** [FrArTpConnection](#page-93-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-97-0"></span>**10.2.7 FrArTpRxSdu**

c

d

c

**Description** Reference to a PDU in the global PDU structure.

Layer

<span id="page-98-3"></span>**[ECUC\_FrArTp\_00040] Definition of EcucIntegerParamDef FrArTpSduRxId** d

<span id="page-98-2"></span>and ChangeParameter API call. ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-98-5"></span>**[ECUC\_FrArTp\_00039] Definition of EcucReferenceDef FrArTpRxSduRef** d

**Link time** –

**[ECUC\_FrArTp\_00028] Definition of EcucParamConfContainerDef FrArTpMulti-**

99 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-98-1"></span>AUTOSAR FrArTp module.

<span id="page-98-4"></span>withAuto = true

**Description** Reference to a PDU in the global PDU structure.

**Description** This is a unique identifier for a received message. This Id is used in the CancelReceive

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrArTpSduRxId **Parent Container** [FrArTpRxSdu](#page-97-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**pleConfig** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** FrArTpRxSduRef **Parent Container** [FrArTpRxSdu](#page-97-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-98-0"></span>**10.2.8 FrArTpMultipleConfig**

**Parent Container** [FrArTp](#page-77-1)

**Configuration Parameters**

**Container Name** FrArTpMultipleConfig

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

Layer

**No Included Parameters**

<span id="page-99-0"></span>**10.3 Published Information**

**Container Name Multiplicity Scope / Dependency**

<span id="page-99-1"></span>**10.4 Important Issues on Configuration**

<span id="page-99-2"></span>**10.4.1 Start and Stop of the Timing Parameters**

trol or acknowledgement is allowed in that case.c

[FrArTpChannel](#page-81-3) 1..\* This container contains the configuration (parameters) of one

For details refer to the chapter 10.3 "Published Information" in CP\_SWS\_BSWGeneral.

**[SWS\_FrArTp\_00169]** dTable 4 gives an overview when the time of each of these parameters start to run and when it is stopped. Note that if SF-x is mentioned it is

**[SWS\_FrArTp\_00170]** dFor 1:n connections only the parameters [FrArTpTimeoutAs](#page-90-1), [FrArTpTimeCs](#page-89-1) (only CF) and [FrArTpTimeoutCr](#page-90-2) (only CF) hold, since no flow con-

of the group used by the current

FF-x or last CF of a block), [FrArTp\\_RxIndication](#page-60-1) (FC or AF, both in case of FR\_FS = WAIT)

CF of a block or SF-x),

[FrArTpTimeoutAr](#page-89-0) LSduR\_FrArTpTransmit (FC or AF) [FrArTp\\_TxConfirmation](#page-61-3) (FC or

[FrArTp\\_TxConfirmation](#page-61-3) (FC or AF, both in case of FR\_FS = WAIT)

5

100 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

[FrArTp\\_TxConfirmation](#page-61-3) (FC or

meant in the case acknowledgement is configured (the same for AF).c

**Timing Parameter Start Stop**

connection)

[FrArTpTimeoutAs](#page-90-1) LSduR\_FrArTpTransmit (first PDU

[FrArTpTimeoutBs](#page-90-0) [FrArTp\\_TxConfirmation](#page-61-3) (SF-x,

[FrArTpTimeBr](#page-88-1) [FrArTp\\_RxIndication](#page-60-1) (FF-x, last

AF)

[FrArTpTimeoutCr](#page-90-2) [FrArTp\\_RxIndication](#page-60-1) (CF),

FlexRay TP channel.

**Included Containers**

c

Layer

AUTOSAR CP R24-11

[FrArTp\\_TxConfirmation](#page-61-3) (for the last PDU of the group used by the

[FrArTp\\_RxIndication](#page-60-1) (FC or AF)

LSduR\_FrArTpTransmit (FC or AF)

[FrArTp\\_RxIndication](#page-60-1) (CF or SF-x, FF-x (the latter two in case of retry))

current connection)

AF)

4

[FrArTp\\_RxIndication](#page-60-1) (FC or AF

**Table 10.1: Start and Stop of the different timeouts and times**

**[SWS\_FrArTp\_00171]** dTo achieve ISO 15765-2 [\[6\]](#page-12-8) compliance within a channel/connection, there are restrictions for some parameters. Those marked with a "\*" are only

(not after the last one))

<span id="page-100-0"></span>**10.4.2 How to get an ISO 15765-2 compliant Channel / Connection**

**Timing Parameter Start Stop**

[FrArTpTimeCs](#page-89-1) [FrArTp\\_TxConfirmation](#page-61-3) (CF),

relevant, if the features are compiled in.c

These and those are explained in the table below:

[FrArTpGrpSeg](#page-84-3) (\*) false [FrArTpTc](#page-88-0) (\*) false

**Parameter Allowed values** [FrArTpAckType](#page-82-0) (\*) '[FRARTP\\_NO](#page-82-2)'

All not mentioned parameters can have arbitrary values.

<span id="page-100-1"></span>**10.4.3 Dependencies among the Parameters**

cific and channel specific configuration parameters:

for 1:n connections.

[FrArTpLm](#page-84-0) (\*) '[FRARTP\\_ISO](#page-84-8)', '[FRARTP\\_ISO6](#page-84-2)'

N-PDU length 9 [[FrArTpAdrType](#page-83-1) == [FRARTP\\_OB](#page-83-4), [FrArTpLm](#page-84-0) ==

[FRARTP\\_ISO6](#page-84-2)],

[FRARTP\\_ISO](#page-84-8)],

[FRARTP\\_ISO6](#page-84-2)],

[FRARTP\\_ISO](#page-84-8)]

**Table 10.2: Parameter Setting for ISO 15765-2 compliance**

**[SWS\_FrArTp\_00172]** dThere are several dependencies among the connection spe-

101 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

• If [FrArTpMultRec](#page-95-0) sets the connection to be a 1:1 connection, then the value of [FrArTpGrpSeg](#page-84-3) does not play a role for this connection since it is only relevant

10 [[FrArTpAdrType](#page-83-1) == [FRARTP\\_OB](#page-83-4), [FrArTpLm](#page-84-0) ==

11 [[FrArTpAdrType](#page-83-1) == [FRARTP\\_TB](#page-83-5), [FrArTpLm](#page-84-0) ==

12 [[FrArTpAdrType](#page-83-1) == [FRARTP\\_TB](#page-83-5), [FrArTpLm](#page-84-0) ==

Layer

AUTOSAR CP R24-11

LSduR\_FrArTpTransmit (CF)

• If [FrArTpMultRec](#page-95-0) sets the connection to be a 1:n connection, then the values of [FrArTpAckType](#page-82-0), [FrArTpMaxBs](#page-85-2), and FrArTpMaxRn do not play a role for this

• If [FrArTpMultRec](#page-95-0) sets the connection to be a 1:n connection or [FrArTpAck-](#page-82-0)[Type](#page-82-0) does not activate retry ([FRARTP\\_NO](#page-82-2), [FRARTP\\_ACK\\_WITHOUT\\_RT](#page-82-3)) then the value of [FrArTpMaxBs](#page-85-2) does not play a role for this connections since it is only

relevant in 1:1 connections within channels with retry being activated.

**[SWS\_FrArTp\_00242]** dV<sup>E</sup> + [FrArTpTimeBr](#page-88-1) + ([FrArTpTimeoutAr](#page-89-0) ∗

**[SWS\_FrArTp\_00243]** dV<sup>s</sup> + [FrArTpTimeCs](#page-89-1) + ([FrArTpTimeoutAs](#page-90-1) ∗

Where V<sup>E</sup> is the time from starting the BS timer until recognition of the frame in the receiver TP and V<sup>S</sup> is the time from starting the CR timer until recognition of the frame

<span id="page-101-1"></span>**10.4.5 Configuration Requirements on the FlexRay AUTOSAR Transport Layer**

dIt has to be assured, that [FrArTpStMin](#page-87-1) < [FrArTpTimeoutCr](#page-90-2) since there will always

dThe configuration of a connection and a channel shall be, of course, the same at the sender and the receiver side. Only the values of [FrArTpLa](#page-94-0) and [FrArTpRa](#page-95-1) are

**[SWS\_FrArTp\_00275]** dIf a channel references one PDU of a certain direction (received or transmitted) that is also referenced by another channel, both channels must

102 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

connection, since they are only relevant for 1:1 connections.

The following Constraints shall hold for the Timing parameters:

F rArT pM axAr) + V<sup>S</sup> < [FrArTpTimeoutBs](#page-90-0)c

F rArT pM axAs) + V<sup>E</sup> < [FrArTpTimeoutCr](#page-90-2)c

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-17-14)

be a timeout of the latter one otherwise.c

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-17-14)

c

<span id="page-101-0"></span>**10.4.4 Timing Constraints**

in the sender TP.

<span id="page-101-2"></span>**[SWS\_FrArTp\_00180]**

<span id="page-101-3"></span>**[SWS\_FrArTp\_00181]**

swapped.c

Layer

reference exactly the same set of PDUs for this direction. This restriction ensures the

**[SWS\_FrArTp\_00276]** dAll PDUs of a PDU pool must have the same size, and all

**[SWS\_FrArTp\_00277]** dIn the set of connections that are associated with a PDU pool, no two connections have the same address information, not even with reversed ad-

**[SWS\_FrArTp\_00278]** dThe number of prioritized PDUs of all connections associated with a PDU pool must be less than the number of PDUs in the pool; otherwise, a set of

**[SWS\_FrArTp\_00174]** dIf more than one N-PDU is used for one N-SDU within a connection, the FrIf shall guarantee, that the N-PDUs (L-SDUs) are scheduled (sent over the bus) in the same order the FlexRay AUTOSAR Transport Layer uses them, i.e. in ascending order regarding the N-PDU IDs used in the FlexRay AUTOSAR Transport Layer. To simplify configuration, all PDUs of a pool shall be arranged such that they are always received in the same order in which they have been transmitted, independent

**[SWS\_FrArTp\_00175]** dFor every FrArTp L-SDU the PDU-Update/Valid Information of

This is necessary to avoid Rx-Indication at the FrArTp for in the current transfer not

**[SWS\_FrArTp\_00182]** dFor the last PDU (in temporal order) of each PDU pool, a

103 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

used N-PDUs or if e.g. in every 2nd FlexRay bus cycle an N-PDU is scheduled.

This is necessary to avoid CFs coming out of order in a segmented transfer.

channels that reference these PDUs must have the same addressing type.c

active prioritized connections can lead to timeout in other connections.c

<span id="page-102-0"></span>**10.4.6 Configuration Requirements on the FlexRay Interface**

of the current cycle in the FlexRay communication round.c

TxConfirmation shall be configured.c

the FrIf shall be activated unless this is the only PDU in a frame.c

pool semantics of referenced PDUs.c

dresses.c

Layer

<span id="page-103-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00339, SRS\_BSW\_-

104 of 104 Document ID 601: AUTOSAR\_CP\_SWS\_FlexRayARTransportLayer

00429, SRS\_BSW\_00433

dThese requirements are not applicable to this specification.c

00344, SRS\_BSW\_00375, SRS\_BSW\_00395, SRS\_BSW\_00400, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_-

**[SWS\_FrArTp\_NA\_00001]**

Layer