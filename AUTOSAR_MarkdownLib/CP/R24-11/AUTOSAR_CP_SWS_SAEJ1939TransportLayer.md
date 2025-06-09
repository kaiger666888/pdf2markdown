• Changed lower layer to LSduR

• Changed document name to include

• Added information about automatic

handle IDs to configuration

• Fixed not applicable SWS items

• Improved structure of error sections

• Changed Document Status from Final to

• Replaced error descriptions with

• Added references to ComMChannels to

**Document Title** Specification of a Transport Layer

**Document Change History**

"CP"

configuration

• No content changes

generated tables

published

5

1 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• No content changes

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

**Document Identification No** 425

for SAE J1939

• Changed header file structure

• Clarifications of timeouts

channels

timeout

• Fixed retry behavior

SA/DA/Protocol

elements

parameters

StdReturnType

protocol problems

• Editorial changes

documentation

5

2 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

channel configuration

• Fixed reference to protocol type

• Clarified reception with identical

• Introduction of runtime errors

• Improved handling of meta data

• Reliable TxConfirmation replaces

• Clarified effect of MetaData on

• Introduction of further error classes

• Harmonized with SWS BSW General

• Allow for parallel reception via TP (BAM/CMDT) and directly

• Clarified ambiguities regarding CTS

• Additional development errors for

• Connection parameters moved to

• Removed chapter(s) on change

• NotifResultType replaced by

• Removed obsolete configuration

• Clarification on concurrent connections

• Support of link time configuration variant

• Harmonized [J1939TP\\_E\\_UNINIT](#page-35-0)

4

AUTOSAR Release Management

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

2013-10-31 4.1.2

• Support for dynamic CAN IDs via

• TP API improvements and fixes

• Adapted to new BSW General

[CancelReceive](#page-43-1), and

synchronous behavior

• Fixed service API IDs

• Clarified requirements

J1939TP0099

• API changes: [CancelTransmit](#page-43-0),

• Removed duplicate requirement

[\[SWS\\_J1939Tp\\_00125\]](#page-20-0) and [SWS\_J1939Tp\_00189]

• Support for variable block size and retry

[ChangeParameter](#page-44-0) were changed to

4

Administration • Initial release

3 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

MetaData

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-7-0) 8

[2 Glossary, Acronyms, and Abbreviations](#page-9-0) 10

[3 Related Documentation](#page-11-0) 12

[4 Constraints and Assumptions](#page-13-0) 14

[5 Dependencies to Other Modules](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional Specification](#page-18-0) 19

5 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[7.1 Basic Principles of SAE J1939](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Basic Functionality of J1939Tp](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Initialization and Shutdown](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Communication with the Lower Layer](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 Transmission Confirmation](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.4.2 Reception Indication](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Internal Behavior](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1 Session Handling](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.1 Close Transmission](#page-22-3) . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.2 Abort Transmission](#page-22-4) . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.3 Close Reception](#page-22-5) . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.4 Abort Reception](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [7.5.1.5 Abort CMDT Connection](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.5.2 N-SDU Reception](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.3 N-SDU Transmission](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.4 Data Flow on the CAN Bus](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.5.4.1 Data Flow using Direct Transmission](#page-26-1) . . . . . . . . . . 27 [7.5.4.2 Data Flow using CMDT](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.5.4.3 Data Flow using BAM](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [7.5.5 N-SDU Buffer Management](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32 [7.5.6 Relationship between N-SDU and N-PDU in J1939Tp](#page-32-0) . . . . . 33 [7.5.7 Concurrent Connections](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.5.8 N-PDU Padding](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.5.9 Handling of Unexpected N-PDU Arrivals](#page-34-1) . . . . . . . . . . . . . 35 [7.6 Error Classification](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[3.1 Input Documents & Related Standards and Norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related Specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to Automotive Domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14

[5.1 File Structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.1 Code File Structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.2 Header File Structure](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.6.1 Development Errors](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6.2 Runtime Errors](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6.3 Production Errors](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.6.4 Extended Production Errors](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37

[8 API Specification](#page-37-0) 38

[9 Sequence Diagrams](#page-49-0) 50

[10 Configuration Specification](#page-54-0) 55

6 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[10.1 Containers and Configuration Parameters](#page-54-1) . . . . . . . . . . . . . . . . . 55 [10.1.1 J1939Tp](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.1.2 J1939TpGeneral](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.1.3 J1939TpConfiguration](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [10.1.4 J1939TpRxChannel](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.1.5 J1939TpRxCmNPdu](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.1.6 J1939TpRxDtNPdu](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.1.7 J1939TpRxPg](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.1.8 J1939TpRxDirectNPdu](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [10.1.9 J1939TpRxNSdu](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.10 J1939TpTxFcNPdu](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77

[9.1 Reception of Direct PG](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.2 Reception via BAM](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [9.3 Reception via CMDT](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.4 Transmission of Direct PG](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [9.5 Transmission via BAM](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.6 Transmission via CMDT](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.7 Handling of Retry during CMDT Transmission](#page-52-0) . . . . . . . . . . . . . . . 53

[8.1 API Parameter Checking](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2 Imported Types](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3 Type Definitions](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4 Function Definitions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.1 J1939Tp\\_Init](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.2 J1939Tp\\_Shutdown](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.4.3 J1939Tp\\_GetVersionInfo](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [8.4.4 J1939Tp\\_Transmit](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.4.5 J1939Tp\\_CancelTransmit](#page-43-2) . . . . . . . . . . . . . . . . . . . . . 44 [8.4.6 J1939Tp\\_CancelReceive](#page-43-3) . . . . . . . . . . . . . . . . . . . . . 44 [8.4.7 J1939Tp\\_ChangeParameter](#page-44-1) . . . . . . . . . . . . . . . . . . . 45 [8.5 Callback Notifications](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.5.1 J1939Tp\\_RxIndication](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.5.2 J1939Tp\\_TxConfirmation](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.6 Scheduled Functions](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6.1 J1939Tp\\_MainFunction](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.7 Expected Interfaces](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.7.1 Mandatory Interfaces](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.7.2 Optional Interfaces](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49

[10.1.11 J1939TpTxChannel](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.12 J1939TpRxFcNPdu](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.1.13 J1939TpTxCmNPdu](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.1.14 J1939TpTxDtNPdu](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.15 J1939TpTxPg](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.16 J1939TpTxDirectNPdu](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . 89 [10.1.17 J1939TpTxNSdu](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[A Not Applicable Requirements](#page-91-0) 92

[B Change History of AUTOSAR Traceable Items](#page-92-0) 93

7 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[lease R24-11](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [B.1.1 Added Specification Items in R24-11](#page-92-2) . . . . . . . . . . . . . . . 93 [B.1.2 Changed Specification Items in R24-11](#page-92-3) . . . . . . . . . . . . . 93 [B.1.3 Deleted Specification Items in R24-11](#page-92-4) . . . . . . . . . . . . . . 93

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-92-1)

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

[Transport Layer](#page-9-3) module are used synonymously in this document.

and transport layer, which includes two [transport protocol](#page-9-5) variants:

[CMDT](#page-9-8) ([Connection Mode Data Transfer](#page-9-9)) for point-to-point connections.

[BAM](#page-9-6) ([Broadcast Announce Message](#page-9-7)) for broadcast messages, and

also the original [\[2,](#page-11-3) SAE J1939-21] specification document.

the [L-SDU Router](#page-9-12)), as shown in the following figure:

I/O Drivers

DIO Driver

CAN Transceiver Driver

Communication

J1939Fscp

Secure Onboard

IPDU Multiplexer

This specification describes the functionality, the API, and the configuration of the AUTOSAR [Basic Software](#page-9-1) module [J1939Tp](#page-9-2), which implements a transport layer for AUTOSAR which is compatible to [\[1,](#page-11-2) SAE J1939]. The terms [J1939Tp](#page-9-2) and [J1939](#page-9-3)

SAE J1939 has a broad acceptance in the truck domain, and consists of several documents describing the layers of the communication protocol from the physical layer to [diagnostics](#page-9-4) and the application layer. [\[2,](#page-11-3) SAE J1939-21] describes the data link

This specification defines how the [transport protocol](#page-9-5) of [\[2,](#page-11-3) SAE J1939-21] can be implemented in the AUTOSAR architecture. It only describes those parts of the implementation that are relevant to the AUTOSAR architecture. Protocol specific details like exact timings are not part of this specification. Therefore, to be able to implement the [J1939 Transport Layer](#page-9-3) module, the reader of this specification needs to read

The module [J1939Tp](#page-9-2) interfaces to the [PDU Router](#page-9-10) and the [CAN Interface](#page-9-11) (via

Communication Services

Communication Hardware Abstraction

J1939 Transport Protocol

J1939 Diagnostic

Com. Manager

Diagnostic Log

and Trace

CAN Interface

L-SDU Router

Driver for ext. CAN ASIC

CAN Transport Protocol

PDU Router

Diagnostic

Com. Manager

AUTOSAR

COM

Large Data

COM

SPIHandler Driver

**µC** SPI CAN

External CAN Controller

**Figure 1.1: AUTOSAR Communication Stack**

8 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

Communication Drivers

CAN Driver

J1939 NM

CAN

State Manager

J1939

Request Manager

Generic NM Interface

The purpose of [J1939Tp](#page-9-2) is to segment and reassemble J1939 [PGNs](#page-10-0) (N-SDUs) that are longer than 8 bytes. The segmented messages are sent and received via the

The [PDU Router](#page-9-10) ([PduR](#page-9-13)) deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols (e.g. CAN or J1939, segmented via transport layer or directly). At run-time, the [PduR](#page-9-13) decides where to route I-PDUs based on the I-PDU (L-SDU or N-SDU) identifier. In the same way, the [LSduR](#page-9-14) uses the L-SDU (I-PDU or N-PDU) identifier to decide whether a received message must be processed by one of

[J1939Tp](#page-9-2) supports fixed and variable size N-SDUs (I-PDUs) with more than 8 bytes. I-PDUs that do not exceed 8 bytes are exchanged directly between [PduR](#page-9-13) and [CanIf](#page-9-15)

Fixed size N-SDUs are always segmented by the [J1939Tp](#page-9-2), while variable size N-SDUs are only segmented when they exceed 8 bytes. [J1939Tp](#page-9-2) forwards variable size N-SDUs with an actual size of 8bytes or less and a configured maximum size of more than 8 bytes directly to the [LSduR](#page-9-14). The [transport protocol](#page-9-5) variant ([BAM](#page-9-6) or [CMDT](#page-9-8)) is chosen based on received N-PDUs when a large N-SDU is received, and on the

[J1939Tp](#page-9-2) supports handling of N-PDUs and N-SDUs with variable [SA](#page-10-1), [DA](#page-9-16), and Priority. In this case, the N-PDUs and N-SDUs will contain parts of the CAN ID in the MetaData.

9 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

the available transport layer modules or may be forwarded directly to the [PduR](#page-9-13).

configuration and the actual DA when a large N-SDU is transmitted.

• Segmentation and direct transmission of data in transmit direction

• Reassembling and direct reception of data in receive direction

• Detection of errors during segmentation or reassembly

In summary, [J1939Tp](#page-9-2) provides the following functionality:

[L-SDU Router](#page-9-12).

via [LSduR](#page-9-14).

• Control of data flow

• Timeout supervision

<span id="page-9-0"></span>**2 Glossary, Acronyms, and Abbreviations**

identified by the [SPN](#page-10-2).

<span id="page-9-36"></span><span id="page-9-33"></span><span id="page-9-31"></span><span id="page-9-22"></span><span id="page-9-11"></span><span id="page-9-9"></span><span id="page-9-3"></span><span id="page-9-1"></span>[transport protocol](#page-9-5)

<span id="page-9-26"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-10-0)

MetaDataItem A single item of [meta data](#page-9-20) of defined type and size

N-SDU of [J1939Tp](#page-9-2)

<span id="page-9-25"></span>EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-10-0)

<span id="page-9-24"></span>PDU2 J1939 PDU Type 2, this kind of [PG](#page-9-21) can only be sent as broadcast

<span id="page-9-37"></span><span id="page-9-20"></span><span id="page-9-19"></span><span id="page-9-12"></span><span id="page-9-10"></span>layout ([PDU1](#page-9-23)/[PDU2](#page-9-24)) of the [PGN](#page-10-0)

<span id="page-9-38"></span>cannot have a [destination address](#page-9-22)

Glossary].

Glossary Term Explanation

Acronym / Abbreviation Description

<span id="page-9-29"></span><span id="page-9-15"></span>CanIf CAN Interface CanTp CAN Transport Layer

<span id="page-9-35"></span>BSW Basic Software (module)

<span id="page-9-34"></span>EcuM ECU State Manager

<span id="page-9-14"></span>LSduR L-SDU Router

<span id="page-9-13"></span>PduR PDU Router

<span id="page-9-30"></span>FrTp FlexRay Transport Layer

The glossary below includes terms and acronyms and abbreviations relevant to the [SAE J1939 Transport Layer](#page-9-3) module that are not included in the [\[3,](#page-11-4) AUTOSAR

Address Claiming Address Claiming forms the network management of SAE J1939 defined in the standard

<span id="page-9-18"></span>Parameter A parameter is a signal of the SAE J1939 application layer. Parameters are uniquely

<span id="page-9-17"></span>Parameter Group A Parameter Group is a message of the SAE J1939 application layer. Each Parameter

<span id="page-9-4"></span>SAE J1939 Diagnostics The SAE J1939 diagnostic layer is defined in the standard document [\[5,](#page-11-6) SAE J1939-73].

<span id="page-9-5"></span>extended to support OBD for emission relevant values. SAE J1939 Transport Protocol The SAE J1939 transport protocol is used for the segmented transmission of messages

<span id="page-9-6"></span>BAM Broadcast Announce Message, broadcast variant of [SAE J1939 transport protocol](#page-9-5)

<span id="page-9-8"></span>CMDT Connection Mode Data Transfer, a.k.a. [RTS](#page-10-3)/[CTS](#page-10-4), peer-to-peer variant of [SAE J1939](#page-9-5)

<span id="page-9-2"></span>J1939Tp SAE J1939 Transport Layer, implementing the [SAE J1939 Transport Protocol](#page-9-5)

<span id="page-9-39"></span>MetaData Meta data transferred alongside a PDU, consisting of a set of [meta data items](#page-9-19)

<span id="page-9-23"></span>PDU1 J1939 PDU Type 1, this kind of [PG](#page-9-21) can be sent to a specific [destination address](#page-9-22)

<span id="page-9-27"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-10-0) which identifies the [PG](#page-9-21) and determines the

<span id="page-9-28"></span>PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-10-0) which further identifies [PDU2](#page-9-24) [PG](#page-9-21) which do

<span id="page-9-21"></span>PG [Parameter Group](#page-9-17), SAE J1939 term for a specific message layout, corresponds to an

5

10 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-9-32"></span><span id="page-9-16"></span>DA Destination Address, part of the 29 bit identifier of SAE J1939 messages DET Default Error Tracer, supports development and runtime error reporting

<span id="page-9-7"></span>standard document ([\[2,](#page-11-3) SAE J1939-21]).

on the exchange of AddressClaimed messages ([PGN](#page-10-0) = 0x0EE00).

document [\[4,](#page-11-5) SAE J1939-81]. Address claiming assigns a temporary 8-bit identifier to each ECU connected to one J1939 network. Within this network, the 8-bit identifier is unique. The 8-bit identifier is used as source and target address of [Parameter Groups](#page-9-17) (messages) transferred via the J1939 network. The address claiming procedure is based

Group contains several [Parameters](#page-9-18) (signals), and is uniquely identified by the [PGN](#page-10-0).

with more than 8 bytes of data. The transport protocol is defined in the network layer

The J1939 diagnostics is functionally similar to the UDS diagnostics, and has recently been

4

<span id="page-10-10"></span><span id="page-10-7"></span>messages and in the 29bit CAN identifier of SAE J1939 messages.

<span id="page-10-9"></span>J1939 [Parameter Group](#page-9-17) that is contained in the payload of many J1939 protocol

<span id="page-10-0"></span>PGN Parameter Group Number, unique identifier (18 bits: [EDP](#page-9-25), [DP](#page-9-26), [PDUF](#page-9-27), [PDUS](#page-9-28)) of an SAE

<span id="page-10-11"></span><span id="page-10-6"></span>TP.CM Connection Management message ([PGN](#page-10-0) = 0x0EC00) used by [SAE J1939 transport](#page-9-5) [protocol](#page-9-5), corresponds to an N-PDU of [J1939Tp](#page-9-2) TP.CM\_BAM [Broadcast Announce Message](#page-9-7), variant of [TP.CM](#page-10-6) that initiates a [BAM](#page-9-6) transmission TP.CM\_CTS [Connection Mode](#page-9-9) Clear To Send, variant of [TP.CM](#page-10-6) that is used for handshake during

<span id="page-10-12"></span><span id="page-10-4"></span>TP.CM\_EndOfMsgAck End Of Message Acknowledge, variant of [TP.CM](#page-10-6) that acknowledges correct reception of a

<span id="page-10-3"></span>TP.CM\_RTS [Connection Mode](#page-9-9) Request To Send, variant of [TP.CM](#page-10-6) that initiates a [CMDT](#page-9-8) transmission

<span id="page-10-14"></span>TP.DT Data Transfer message ([PGN](#page-10-0) = 0x0EB00) used by [SAE J1939 transport protocol](#page-9-5),

11 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-10-1"></span>SA Source Address, part of the 29 bit identifier of SAE J1939 messages

<span id="page-10-16"></span><span id="page-10-2"></span>SNA Signal Not Available, all bits set to 1 in SAE J1939 [PGs](#page-9-21)/[Parameters](#page-9-18) SPN Suspect Parameter Number, unique identifier of an SAE J1939 [Parameter](#page-9-18)

<span id="page-10-13"></span>TP.Conn\_Abort Connection Abort, variant of [TP.CM](#page-10-6) that terminates a [CMDT](#page-9-8) transmission

corresponds to an N-PDU of [J1939Tp](#page-9-2)

<span id="page-10-8"></span>SchM Basic Software Schedule Manager, part of the [RTE](#page-10-5)

[CMDT](#page-9-8) transmission

<span id="page-10-15"></span>[CMDT](#page-9-8) transmission

Acronym / Abbreviation Description

<span id="page-10-5"></span>RTE AUTOSAR Runtime Environment

<span id="page-11-0"></span>**3 Related Documentation**

[2] SAE J1939-21 Data Link Layer

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-8"></span>[7] Layered Software Architecture

<span id="page-11-11"></span>[10] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-11-12"></span>[11] Specification of PDU Router

<span id="page-11-14"></span>[13] Specification of CAN Interface

<span id="page-11-9"></span>[8] Specification of Default Error Tracer

<span id="page-11-10"></span>[9] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-11-15"></span>[14] Specification of CAN Transport Layer

AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-19"></span>[18] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

12 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-11-18"></span>[17] System Template

<span id="page-11-6"></span><span id="page-11-5"></span>[4] SAE J1939-81 Network Management

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-7"></span>[5] SAE J1939-73 Application Layer – Diagnostics

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-11-13"></span>[12] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-11-16"></span>[15] Requirements on BSW Modules for SAE J1939

<span id="page-11-17"></span>[16] General Requirements on Basic Software Modules

[6] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-4"></span>[3] Glossary

<span id="page-11-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-11-3"></span><span id="page-11-2"></span>[1] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

AUTOSAR provides a General Specification on [Basic Software](#page-9-1) modules [\[6,](#page-11-7) SWS

Thus, the specification [\[6,](#page-11-7) SWS BSW General] shall be considered as additional and

13 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

BSW General], which is also valid for [SAE J1939 Transport Layer](#page-9-3).

required specification for [SAE J1939 Transport Layer](#page-9-3).

<span id="page-12-0"></span>**3.2 Related Specification**

<span id="page-13-0"></span>**4 Constraints and Assumptions**

needed for time triggered bus architectures.

signed to operate in a J1939 network.

<span id="page-13-2"></span>**4.2 Applicability to Automotive Domains**

The AUTOSAR architecture contains several communication system specific transport layers ([J1939Tp](#page-9-2), [CanTp](#page-9-29), [FrTp](#page-9-30), etc.). All of these modules need to have identical APIs, with the exception of API functions for which the [PduR](#page-9-13) has separate configuration

The [J1939Tp](#page-9-2) module does not implement the TriggerTransmit API, because it is only

The [J1939 Transport Layer](#page-9-3) supports the implementation of ECUs that are de-

14 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-13-1"></span>**4.1 Limitations**

abilities.

<span id="page-14-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Transport Layer](#page-9-3).

Layer]).

these interactions.

bytes of data.

[PduR](#page-9-13) and [CanIf](#page-9-15) via [LSduR](#page-9-14).

The [\[7,](#page-11-8) EXP Layered Software Architecture] shows an overview of the neighboring

Besides the standard modules [Default Error Tracer](#page-9-31) ([DET](#page-9-32), [\[8,](#page-11-9) SWS Default Error Tracer]), [ECU State Manager](#page-9-33) ([EcuM](#page-9-34), [\[9,](#page-11-10) SWS ECU State Manager]), and [Basic](#page-10-7) [Software Scheduler](#page-10-7) ([SchM](#page-10-8), [\[10,](#page-11-11) SWS RTE]), which have interfaces to all [BSW](#page-9-35) modules, [J1939Tp](#page-9-2) only interacts with the [PDU Router](#page-9-10) ([PduR](#page-9-13), [\[11,](#page-11-12) SWS PDU Router]) and the [L-SDU Router](#page-9-12) ([LSduR](#page-9-14), [\[12,](#page-11-13) SWS L-SDU Router]), and indirectly with the [CAN Interface](#page-9-11) ([CanIf](#page-9-15), [\[13,](#page-11-14) SWS CAN Interface]). The interfaces of [J1939Tp](#page-9-2) are similar to the interfaces of [CAN Transport Layer](#page-9-36) ([CanTp](#page-9-29), [\[14,](#page-11-15) SWS CAN Transport

The figure below shows the interactions between [J1939Tp](#page-9-2), [PduR](#page-9-13), and [CanIf](#page-9-15), omitting [LSduR](#page-9-14), CAN driver, and potential upper layers, which are not relevant to understand

**Figure 5.1: J1939 Transport Layer interactions**

The [J1939Tp](#page-9-2)'s upper interface offers the [PduR](#page-9-13) module access to transmitted and received N-SDUs corresponding to J1939 [PGs](#page-9-21) with a maximum length of more than 8

J1939 [PGs](#page-9-21) with a maximum length of 8 bytes or less are exchanged directly between

15 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

AUTOSAR specifies that an ECU can be created from modules provided as object

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Depending on the configurability requirements of the OEM,

The file hierarchy defined in this section allows the separation of platform, compiler, and implementation specific definitions and declarations from general definitions, as

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[6,](#page-11-7) SWS BSW

**[SWS\_J1939Tp\_00007]** dInternally used data types and functions shall be defined

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[6,](#page-11-7) SWS BSW

16 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

This prevents visibility of these symbols outside of the [J1939Tp](#page-9-2) module.

suppliers may deliver the [J1939Tp](#page-9-2) module as object code or source code.

<span id="page-15-0"></span>**5.1 File Structure**

<span id="page-15-1"></span>**5.1.1 Code File Structure**

<span id="page-15-2"></span>**5.1.2 Header File Structure**

locally in the implementation source files.c

General].

General].

code, source code (generated or static), or both.

well as the separation of source code and configuration.

[\[SWS\\_J1939Tp\\_00087\]](#page-38-2)

[\[SWS\\_J1939Tp\\_00084\]](#page-54-2)

[\[SWS\\_J1939Tp\\_00125\]](#page-20-0)

[\[SWS\\_J1939Tp\\_00188\]](#page-37-4)

[\[SWS\\_J1939Tp\\_00093\]](#page-40-1)

[\[SWS\\_J1939Tp\\_00096\]](#page-42-1)

[\[SWS\\_J1939Tp\\_00087\]](#page-38-2)

[\[SWS\\_J1939Tp\\_00104\]](#page-47-3)

[\[SWS\\_J1939Tp\\_00187\]](#page-39-0)

[\[SWS\\_J1939Tp\\_00187\]](#page-39-0)

[\[SWS\\_J1939Tp\\_00089\]](#page-41-1)

[\[SWS\\_J1939Tp\\_00110\]](#page-45-2) [\[SWS\\_J1939Tp\\_00114\]](#page-46-2)

[\[SWS\\_J1939Tp\\_00108\]](#page-45-3) [\[SWS\\_J1939Tp\\_00112\]](#page-46-3)

[\[SWS\\_J1939Tp\\_00108\]](#page-45-3) [\[SWS\\_J1939Tp\\_00112\]](#page-46-3)

The following tables reference the requirements specified in [\[15,](#page-11-16) SRS SAE J1939] (Requirements on [BSW](#page-9-35) Modules for SAE J1939) and [\[16,](#page-11-17) SRS BSW General] and links

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

Modules shall check passed API

<span id="page-16-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_J1939Tp\\_00115\]](#page-35-4)

specified if it is called from interrupt

<span id="page-16-2"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_J1939Tp\\_00019\]](#page-21-2)

<span id="page-16-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_J1939Tp\\_00115\]](#page-35-4)

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-16-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_J1939Tp\\_00115\]](#page-35-4)

multiple sets of parameters after code has been loaded and started

<span id="page-16-3"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_J1939Tp\\_00023\]](#page-21-3)

5

17 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

function to read out the version information of a dedicated module

<span id="page-16-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-17"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-16-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-16-14"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-16-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-16-15"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-16-16"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-16-18"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-16-10"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-16-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

have parameters

context or not

plausibility checks

pre-compile-time

parameters for validity

<span id="page-16-19"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

to the fulfillment of these.

[\[SWS\\_J1939Tp\\_00019\]](#page-21-2) [\[SWS\\_J1939Tp\\_00115\]](#page-35-4)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-2) [\[SWS\\_J1939Tp\\_00121\]](#page-31-2)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-2) [\[SWS\\_J1939Tp\\_00064\]](#page-34-2)

[\[SWS\\_J1939Tp\\_00187\]](#page-39-0)

[\[SWS\\_J1939Tp\\_00187\]](#page-39-0)

[\[SWS\\_J1939Tp\\_00023\]](#page-21-3)

[\[SWS\\_J1939Tp\\_00125\]](#page-20-0)

[\[SWS\\_J1939Tp\\_00024\]](#page-39-1)

[\[SWS\\_J1939Tp\\_00023\]](#page-21-3)

[\[SWS\\_J1939Tp\\_00155\]](#page-19-1)

[\[SWS\\_J1939Tp\\_00155\]](#page-19-1)

[\[SWS\\_J1939Tp\\_00123\]](#page-30-0)

[\[SWS\\_J1939Tp\\_00068\]](#page-34-3)

[\[SWS\\_J1939Tp\\_00062\]](#page-34-4)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-2)

[\[SWS\\_J1939Tp\\_00157\]](#page-21-4)

4

**Requirement Description Satisfied by**

configuration structure as single

module shall return immediately

shall implement an interface for

shall not be operational before initializing the module

shall support the transport protocol

Layer module shall support the transport protocol variant CMDT

transport protocol variants shall be

shall be able to manage connections via BAM and CMDT in parallel

Layer module shall be based on SAE

shall be independent of its internal

**Table 6.1: Requirements Tracing**

18 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939 specifications

shall handle unexpected PDUs according to the SAE J1939

shall be configurable to support only transport protocol variant BAM

<span id="page-17-13"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-17-14"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-17-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-17-7"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-17-5"></span>**[SRS\_J1939\_00001]** The J1939 Transport Layer module

<span id="page-17-12"></span>**[SRS\_J1939\_00010]** The J1939 Transport Layer module

<span id="page-17-8"></span>**[SRS\_J1939\_00011]** The J1939 Transport Layer services

<span id="page-17-3"></span>**[SRS\_J1939\_00019]** The J1939 Transport Layer module

<span id="page-17-4"></span>**[SRS\_J1939\_00020]** The AUTOSAR J1939 Transport

<span id="page-17-0"></span>**[SRS\_J1939\_00022]** The timeout values of the J1939

variant BAM

supervised

specification

<span id="page-17-1"></span>**[SRS\_J1939\_00023]** The J1939 Transport Layer module

<span id="page-17-11"></span>**[SRS\_J1939\_00024]** Unused Bytes in N-PDUs shall be padded

<span id="page-17-10"></span>**[SRS\_J1939\_00025]** The J1939 Transport Layer module

<span id="page-17-2"></span>**[SRS\_J1939\_00040]** The AUTOSAR J1939 Transport

<span id="page-17-9"></span>**[SRS\_J1939\_00042]** The J1939 Transport Layer interface

configuration

initialization

This chapter describes the functionality of the [SAE J1939 Transport Layer](#page-9-3). It explains the services provided to the upper and lower layers and the internal behavior

The SAE J1939 standard defines a set of [Parameter Groups](#page-9-17) ([PGs](#page-9-21)), each containing signals with defined content and semantics. The following information is provided for

• [Parameter Group Number](#page-10-9) ([PGN](#page-10-0)): 18 bit value containing the following fields:

[PGNs](#page-10-0) with [PDU Format](#page-9-37) < 240 ([PDU1](#page-9-23) format) identify point-to-point messages, while [PGNs](#page-10-0) with [PDU Format](#page-9-37) >= 240 ([PDU2](#page-9-24) format) identify broadcast messages. The [PDU](#page-9-38) [Specific](#page-9-38) field is only relevant for broadcast messages ([PDU2](#page-9-24) format); it is always

J1939 uses 29-bit CAN identifiers to identify each message. The CAN identifier contains a 3-bit-priority, the [PGN](#page-10-0), the [Source Address](#page-10-10) ([SA](#page-10-1)), and the [Destination Ad-](#page-9-22)

Usually, an ECU has just one node address, which is used as [DA](#page-9-16) in received messages and as [SA](#page-10-1) in transmitted messages. However, a single ECU can also implement several different J1939 nodes at once, each with its own node address. In this case, the ECU accepts any of these node addresses as [DA](#page-9-16) and sends with any of the defined node

The [SAE J1939 Transport Layer](#page-9-3) uses two special point-to-point messages identified by [PGNs](#page-10-0) of [PDU1](#page-9-23) format to transport segmented messages, both with a fixed length of 8 bytes. These messages are called transport frames in the context of this

[TP.CM](#page-10-6) is used for connection management. The first byte of the payload identifies its

19 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• Payload length type: maximal number of bytes, fixed or variable size.

**–** 2 bit data page information ([EDP](#page-9-25) and [DP](#page-9-26))

<span id="page-18-0"></span>**7 Functional Specification**

<span id="page-18-1"></span>**7.1 Basic Principles of SAE J1939**

**–** 8 bit [PDU Format](#page-9-37) ([PDUF](#page-9-27))

**–** 8 bit [PDU Specific](#page-9-38) ([PDUS](#page-9-28))

zero for point-to-point messages ([PDU1](#page-9-23) format).

[dress](#page-9-22) ([DA](#page-9-16), only for point-to-point messages).

role, which may be one of the following:

[TP.CM\\_BAM](#page-10-11) is used to initiate a [BAM](#page-9-6) transfer.

[TP.CM\\_RTS](#page-10-3) is transmitted to initiate a [CMDT](#page-9-8) transfer.

[TP.CM\\_CTS](#page-10-4) is used for flow control during a [CMDT](#page-9-8) transfer.

of [J1939Tp](#page-9-2).

each [PG](#page-9-21):

addresses as [SA](#page-10-1).

document.

[TP.CM\\_EndOfMsgAck](#page-10-12) indicates the end of a [CMDT](#page-9-8) transfer.

[BAM](#page-9-6) and [CMDT](#page-9-8) transfers.

<span id="page-19-2"></span>**[SWS\_J1939Tp\_00018]**

neighboring modules.

being fixed or variable.

<span id="page-19-1"></span>**[SWS\_J1939Tp\_00155]**

frames as specified in [\[2,](#page-11-3) SAE J1939-21].

are not explicitly excluded in this document.c

<span id="page-19-0"></span>**7.2 Basic Functionality of J1939Tp**

See [Figure](#page-20-2) [7.1](#page-20-2) for the [J1939Tp](#page-9-2) module states.

[TP.Conn\\_Abort](#page-10-13) indicates an error and terminates the [CMDT](#page-9-8) transfer.

transport frames is always set to 0xFF to create a broadcast connection.

*Upstream requirements:* [SRS\\_J1939\\_00022,](#page-17-0) [SRS\\_J1939\\_00023,](#page-17-1) [SRS\\_J1939\\_00040](#page-17-2)

[TP.DT](#page-10-14) contains a sequence number in the first byte and 7 bytes of data, used for both

A single [TP.CM](#page-10-6) or [TP.DT](#page-10-14) frame, identified by a certain CAN Identifier, is used for different [PGs](#page-9-21). The [PGN](#page-10-0) of the transported [PG](#page-9-21) is contained in the payload of the [TP.CM](#page-10-6)

The [destination address](#page-9-22) ([DA](#page-9-16)) of [CMDT](#page-9-8) related transport frames contains a valid node address and thus allows a point-to-point connection, while the [DA](#page-9-16) of [BAM](#page-9-6) related

dThe [J1939Tp](#page-9-2) module shall follow the recommendations of [\[2,](#page-11-3) SAE J1939-21] if they

This section describes aspects of the functionality of [J1939Tp](#page-9-2) that are not related to

**[SWS\_J1939Tp\_00071]** dOn errors and exceptions, the [J1939Tp](#page-9-2) module shall not

To assure a unique [PDU Router](#page-9-10) handling of all J1939 [PGs](#page-9-21) which is independent of the Payload Length type (variable or fixed), the [J1939Tp](#page-9-2) is used for the transmission of all [Parameter Groups](#page-9-17) that are longer than 8 Bytes, independent of their length

This means that [PGs](#page-9-21) with variable length that have a configured maximum size of more than 8 bytes but do not exceed 8 bytes at run-time shall be transported using [J1939Tp](#page-9-2) even though no segmentation is necessary and a direct transmission from

dThe [J1939 Transport Layer](#page-9-3) shall implement the following two [J1939 trans-](#page-9-5)

20 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[PDU Router](#page-9-10) to [CAN Interface](#page-9-11) via [L-SDU Router](#page-9-12) would be possible.

*Upstream requirements:* [SRS\\_J1939\\_00019,](#page-17-3) [SRS\\_J1939\\_00020](#page-17-4)

[port protocol](#page-9-5) variants defined in [\[2,](#page-11-3) SAE J1939-21]:

modify its current module state but shall simply report the error event.c

• [BAM](#page-9-6) for broadcast transmission

<span id="page-20-0"></span>**[SWS\_J1939Tp\_00125]**

mitted independently.c

down:

c

• [CMDT](#page-9-8) for point-to-point transmission

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-16-1) [SRS\\_J1939\\_00001](#page-17-5)

For the definition of connections see [Section](#page-33-0) [7.5.7.](#page-33-0)

figured to end up at the same upper layer module.

PowerUp

EcuM: J1939Tp\_Init (without error)

connection with matching parameters.c

<span id="page-20-1"></span>**7.3 Initialization and Shutdown**

Initial

[CMDT](#page-9-8) [transport protocol](#page-9-5) variants, or only [BAM](#page-9-6), or only [CMDT](#page-9-8).c

all N-SDUs, and [meta data items](#page-9-19) of type CAN\_ID\_32 for all N-PDUs.c

dThe [J1939 Transport Layer](#page-9-3) shall be configurable to either use both [BAM](#page-9-6) and

**[SWS\_J1939Tp\_00198]** dThe [J1939 Transport Layer](#page-9-3) shall use [meta data](#page-9-19) [items](#page-9-19) of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8 of

**[SWS\_J1939Tp\_00231]** dThe [J1939 Transport Layer](#page-9-3) module shall support several connections for the same [PGN](#page-10-0) in parallel as long as they can be received or trans-

**[SWS\_J1939Tp\_00233]** dIf several receiving connections are configured with identical [PGNs](#page-10-0) and matching channel parameters, the [J1939Tp](#page-9-2) shall allocate an arbitrary free

Note: This scenario is typically only useful if all of these similar connections are con-

The following figure summarizes all the requirements concerning initialization and shut

**Figure 7.1: J1939 Transport Layer life cycle**

21 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

EcuM: J1939Tp\_Shutdown

PowerDown

PowerDown

J1939Tp\_OFF

<span id="page-20-2"></span>J1939Tp\_ON

<span id="page-21-2"></span>**[SWS\_J1939Tp\_00019]**

<span id="page-21-3"></span>**[SWS\_J1939Tp\_00023]**

<span id="page-21-4"></span>**[SWS\_J1939Tp\_00157]**

the [J1939Tp](#page-9-2) is in the J1939TP\_ON state.c

*Upstream requirements:* [SRS\\_J1939\\_00042](#page-17-9)

<span id="page-21-1"></span>**7.4.1 Transmission Confirmation**

J1939TP\_OFF.c

after power up.c

uration.

*Upstream requirements:* [SRS\\_BSW\\_00335,](#page-16-2) [SRS\\_BSW\\_00441](#page-17-6)

dThe [J1939Tp](#page-9-2) module shall have two global states, J1939TP\_ON and

**[SWS\_J1939Tp\_00020]** dThe [J1939Tp](#page-9-2) module shall be in the J1939TP\_OFF state

In the state J1939TP\_OFF, the [J1939Tp](#page-9-2) allows for an update of the post build config-

dThe [J1939Tp](#page-9-2) module shall perform segmentation and reassembly tasks only when

**[SWS\_J1939Tp\_00076]** dThe global state (see [\[SWS\\_J1939Tp\\_00019\]](#page-21-2)) shall be used

dAll service interfaces provided to the lower layer shall be independent of the internal

<span id="page-21-5"></span>**[SWS\_J1939Tp\_00041]** d[J1939Tp](#page-9-2) shall send the transport frames [TP.CM](#page-10-6) and [TP.DT](#page-10-14)

The transmission confirmation [J1939Tp\\_TxConfirmation\(\)](#page-46-4) is called by [CanIf](#page-9-15) via

**[SWS\_J1939Tp\_00035]** dWhen [J1939Tp\\_TxConfirmation\(\)](#page-46-4) is called with [re-](#page-46-5)

22 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[sult](#page-46-5) E\_NOT\_OK, the [J1939Tp](#page-9-2) module shall abort the corresponding session.c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-16-3) [SRS\\_BSW\\_00450,](#page-17-7) [SRS\\_J1939\\_00011](#page-17-8)

to check if the module has been initialized before calling an API.c

communication configuration and implementation of the [J1939Tp](#page-9-2).c

and direct frames using the service function LSduR\_J1939NmTransmit.c

[LSduR](#page-9-14) to notify [J1939Tp](#page-9-2) of successful or failed transmission of an N-PDU.

<span id="page-21-0"></span>**7.4 Communication with the Lower Layer**

For transmitting sessions, the session abort is defined in [\[SWS\\_J1939Tp\\_00032\]](#page-22-6), while [\[SWS\\_J1939Tp\\_00031\]](#page-23-3) defines the behavior in case of a receiving session. The [J1939Tp](#page-9-2) shall not try to send an abort frame (as defined by [\[SWS\\_J1939Tp\\_00097\]](#page-23-4))

The [J1939Tp](#page-9-2) module shall provide a [J1939Tp\\_RxIndication\(\)](#page-45-4) API to allow the [CanIf](#page-9-15) to notify via the [LSduR](#page-9-14) that a new N-PDU has been received (see

[CanIf](#page-9-15) shall perform the Reception Indication according to its configuration (i.e. in ISR

<span id="page-22-7"></span>**[SWS\_J1939Tp\_00119]** dWhen the transport transmission session is successfully completed, the [J1939Tp](#page-9-2) module shall call a notification service of the upper layer, PduR\_J1939TpTxConfirmation(), with the result E\_OK, to notify that the N-SDU

<span id="page-22-6"></span>**[SWS\_J1939Tp\_00032]** dAn Abort Transmission feature shall indicate the upper layer that the transmission of a given N-SDU has been aborted. It uses the callback function

**[SWS\_J1939Tp\_00118]** dA close connection feature shall indicate the upper layer that the transport reception session is completed. It uses the PduR\_J1939TpRxIndication() with E\_OK to indicate that the N-SDU reception is

23 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

in this case.

<span id="page-22-0"></span>**7.4.2 Reception Indication**

[\[SWS\\_J1939Tp\\_00108\]](#page-45-3)).

context if configured so).

<span id="page-22-1"></span>**7.5 Internal Behavior**

<span id="page-22-2"></span>**7.5.1 Session Handling**

<span id="page-22-3"></span>**7.5.1.1 Close Transmission**

transfer is successfully processed.c

PduR\_J1939TpTxConfirmation() with E\_NOT\_OK.c

<span id="page-22-4"></span>**7.5.1.2 Abort Transmission**

<span id="page-22-5"></span>**7.5.1.3 Close Reception**

successfully processed.c

<span id="page-23-3"></span>**[SWS\_J1939Tp\_00031]** dAn Abort Reception feature shall indicate the upper layer that the reception of a given N-SDU has been aborted. It uses the

<span id="page-23-4"></span>**[SWS\_J1939Tp\_00097]** dAn Abort [CMDT](#page-9-8) Connection feature shall indicate to the other ECU participating in the concerned connection that the current [CMDT](#page-9-8) session (transmission or reception) cannot be completed successfully. A [TP.Conn\\_Abort](#page-10-13) abort message shall be transmitted to the other ECU via CAN as specified by [\[2,](#page-11-3) SAE J1939-

Sending a [TP.Conn\\_Abort](#page-10-13) is necessary every time an error happens after [TP.CM\\_-](#page-10-4) [CTS](#page-10-4) has been successfully sent or received, and is advisable already after transmission or reception of [TP.CM\\_RTS](#page-10-3). The connection abort reason of the [TP.Conn\\_Abort](#page-10-13) shall

Reception of an N-SDU is always initiated by the reception of a [TP.CM](#page-10-6) message. In

<span id="page-23-5"></span>**[SWS\_J1939Tp\_00043]** dDepending on the control byte of the initializing [TP.CM](#page-10-6) frame ([TP.CM\\_BAM](#page-10-11) or [TP.CM\\_RTS](#page-10-3)), the [J1939Tp](#page-9-2) module shall use the variant [BAM](#page-9-6) or [CMDT](#page-9-8)

<span id="page-23-6"></span>**[SWS\_J1939Tp\_00038]** dWhen receiving an N-PDU containing a [TP.CM\\_-](#page-10-11) [BAM](#page-10-11) or a [TP.CM\\_RTS](#page-10-3) the [J1939Tp](#page-9-2) module shall first notify the upper layer ([PDU Router](#page-9-10)) before processing the frame reassembly. It uses the

PduR\_J1939TpStartOfReception() function with the following parameters:

• depending on the configured [meta data items](#page-9-19): the [SA](#page-10-1), [DA](#page-9-16) and Priority,

• a pointer to a location where the upper layer stores its currently available buffer

24 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

case of [CMDT](#page-9-8), this is a [TP.CM\\_RTS](#page-10-3), in case of [BAM](#page-9-6) a [TP.CM\\_BAM](#page-10-11).

of the [J1939 transport protocol](#page-9-5) to handle the data reception.c

• the Identifier of the corresponding N-SDU,

• the total Data Length (after reassembly) and

PduR\_J1939TpRxIndication() with state E\_NOT\_OK.c

<span id="page-23-0"></span>**7.5.1.4 Abort Reception**

<span id="page-23-1"></span>**7.5.1.5 Abort CMDT Connection**

be set according to [\[2,](#page-11-3) SAE J1939-21].

<span id="page-23-2"></span>**7.5.2 N-SDU Reception**

size.

21].c

**[SWS\_J1939Tp\_00162]** dAfter the reception of an N-PDU containing a [TP.DT](#page-10-14) frame, the function PduR\_J1939TpCopyRxData() shall be called with the following param-

• a pointer to a location where the upper layer stores its currently available buffer

**[SWS\_J1939Tp\_00173]** dThe [J1939Tp](#page-9-2) module shall abort the reception silently if any

• The PduR\_J1939TpStartOfReception() function returns

• the protocol chosen in [\[SWS\\_J1939Tp\\_00043\]](#page-23-5) does not match the transport protocol configured for the transported [PGN](#page-10-0) (see [J1939TpRxProtocolType](#page-68-0)) or

• the [SA](#page-10-1)/[DA](#page-9-16) of N-PDUs with [MetaData](#page-9-39) do not match the configured [SA](#page-10-1)/[DA](#page-9-16) (see

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4), and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support another).c

**[SWS\_J1939Tp\_00040]** dThe [J1939Tp](#page-9-2) module shall abort the reception like indicated

• the PduR\_J1939TpCopyRxData() function returns BUFREQ\_E\_NOT\_OK, or

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4), and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support another) after the call to PduR\_J1939TpStartOfReception(), and to 2 (System resources

25 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• The value returned by PduR\_J1939TpStartOfReception() via bufferSizePtr is smaller than the total data length of the N-SDU when received via the direct

• the Identifier of the corresponding N-SDU,

BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL or

In case of a [BAM](#page-9-6) connection, no further activity is required.

in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3) if any of the following conditions occurs:

• the [J1939Tp\\_CancelReceive\(\)](#page-43-1) function is called.

In case of a [BAM](#page-9-6) connection, no further activity is required.

• PduInfoPtr with max. 7 bytes of data,

of the following conditions occurs:

[J1939TpRxSa](#page-69-1)/[J1939TpRxDa](#page-66-0)).

c

eters:

c

size.

N-PDU,

were needed for another task so this connection managed session was terminated) in

The upper layer ([PDU Router](#page-9-10)) asks for the transmission of an N-SDU by calling [J1939Tp\\_Transmit\(\)](#page-42-2). The parameters of [J1939Tp\\_Transmit\(\)](#page-42-2) describe the Identifier of the N-SDU (NSduId) and a reference to a PduInfoType that indicates the full length of the N-SDU to transmit (full Tx N-SDU data length) and a pointer to the payload N-SDU, which may contain [MetaData](#page-9-39) with [SA](#page-10-1), [DA](#page-9-16) and Priority depending on

**[SWS\_J1939Tp\_00039]** dWhen configured, the [transport protocol](#page-9-5) variant [\(](#page-9-6) [BAM](#page-9-6)/[CMDT](#page-9-8), see [J1939TpTxProtocolType](#page-81-0)) and the [SA](#page-10-1)/[DA](#page-9-16) (see [J1939TpTxSa](#page-82-1)[/](#page-79-0) [J1939TpTxDa](#page-79-0)) shall be used for transmission. For N-SDUs with [MetaData](#page-9-39), these parameters are optional. If [SA](#page-10-1) or [DA](#page-9-16) is not configured, the value provided via the [MetaData](#page-9-39) shall be used. If the [transport protocol](#page-9-5) is not configured, it shall be

**[SWS\_J1939Tp\_00045]** dThe function [J1939Tp\\_Transmit\(\)](#page-42-2) shall use the NSduId and the SduLength provided in the PduInfoType structure. It shall not use the payload

**[SWS\_J1939Tp\_00047]** dAfter a transmission request from the upper layer, the

**[SWS\_J1939Tp\_00046]** dFor each [TP.DT](#page-10-14) frame to be sent, the [J1939Tp](#page-9-2) module shall previously call PduR\_J1939TpCopyTxData() with the following parameters:

• a pointer to a location where the upper layer stores its currently available data.

26 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

chosen based on the actual [DA](#page-9-16): [BAM](#page-9-6) when [DA](#page-9-16) is 0xFF, [CMDT](#page-9-8) otherwise.c

the other two cases.c

<span id="page-25-0"></span>**7.5.3 N-SDU Transmission**

the [meta data](#page-9-20) configuration of the N-SDU.

of N-SDUs, only the contained [MetaData](#page-9-39).c

• For [CMDT](#page-9-8): a [TP.CM\\_RTS](#page-10-3) frame

• For [BAM](#page-9-6): a [TP.CM\\_BAM](#page-10-11) frame

• the retry parameter, and

c

c

[J1939Tp](#page-9-2) module shall initiate the transmission by sending:

• the Identifier of the corresponding N-SDU,

• PduInfoType structure with up to 7 bytes as SduLength,

**[SWS\_J1939Tp\_00228]** dWhen PduR\_J1939TpCopyTxData() returns BUFREQ\_E\_BUSY, the [J1939Tp](#page-9-2) shall retry the call to PduR\_J1939TpCopyTxData()

**[SWS\_J1939Tp\_00218]** dIf [J1939TpTxRetrySupport](#page-81-1) is disabled, the parameter retry of PduR\_J1939TpCopyTxData() shall always be set to the NULL\_PTR.c

**[SWS\_J1939Tp\_00219]** dFor [BAM](#page-9-6) transmissions, the parameter retry of

**[SWS\_J1939Tp\_00220]** dIf [J1939TpTxRetrySupport](#page-81-1) is enabled, a valid RetryInfoType struct shall be provided via the parameter retry of

See [Section](#page-27-0) [7.5.4.2](#page-27-0) for a description how the [J1939 Transport Layer](#page-9-3) module

**[SWS\_J1939Tp\_00048]** dThe [J1939Tp](#page-9-2) module shall abort the transmission session

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4), and the connection abort reason shall be set to 2 (System resources were needed for another task so this connection managed

The following figure shows an example of direct message transmission between two ECUs using [J1939Tp](#page-9-2). This is the only case of transmission of a [J1939Tp](#page-9-2) N-SDU using no [TP.CM](#page-10-6) or [TP.DT](#page-10-14) frame. The [SA](#page-10-1) is always included in the CAN identifier. Depending on the [PDU Format](#page-9-37) of the [PGN](#page-10-0), the CAN Identifier might contain the [DA](#page-9-16).

**Figure 7.2: Example of direct data flow for PGs of variable length** <= **8 Bytes**

27 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• The upper Layer returns the PduR\_J1939TpCopyTxData() function call with

like specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-6) if any of the following conditions occur:

PduR\_J1939TpCopyTxData() shall always be set to the NULL\_PTR.c

PduR\_J1939TpCopyTxData() during [CMDT](#page-9-8) transmissions.c

• the [J1939Tp\\_CancelTransmit\(\)](#page-43-0) function is called.

uses the RetryInfoType during [CMDT](#page-9-8) transmission.

BUFREQ\_E\_NOT\_OK or

<span id="page-26-0"></span>**7.5.4 Data Flow on the CAN Bus**

<span id="page-26-1"></span>**7.5.4.1 Data Flow using Direct Transmission**

session was terminated).c

until the data is available or a timeout occurs.c

The following figure shows an example of segmented message transmission between two ECUs using [CMDT](#page-9-8) as [transport protocol](#page-9-5) variant. The [CMDT](#page-9-8) [transport](#page-9-5) [protocol](#page-9-5) variant is used for peer-to-peer communication (i.e. 1 to 1 communication, like physical addressing in UDS diagnostics). In the example, the transmitted [PG](#page-9-21) has a

**Figure 7.3: Example of data flow without error using CMDT as transport protocol variant**

The [J1939 transport protocol](#page-9-5) uses the initial sequence of [RTS](#page-10-3) and [CTS](#page-10-4) to de-

**[SWS\_J1939Tp\_00165]** dIf [J1939TpTxDynamicBlockCalculation](#page-79-1) is enabled, after [J1939Tp\\_Transmit\(\)](#page-42-2) has been called, the [J1939Tp](#page-9-2) shall call PduR\_J1939TpCopyTxData() once with info->SduLength set to 0 and retry set to NULL\_PTR to obtain the available amount of data via availableDataPtr.c

**[SWS\_J1939Tp\_00207]** dIf [J1939TpTxDynamicBlockCalculation](#page-79-1) and [J1939TpTxMaxPacketsPerBlock](#page-80-0) are enabled, the [J1939Tp](#page-9-2) shall compare the available amount of data returned by PduR\_J1939TpCopyTxData() to [J1939TpTxMaxPacketsPerBlock](#page-80-0) and use use the smaller of these two values to

**[SWS\_J1939Tp\_00208]** dIf [J1939TpTxDynamicBlockCalculation](#page-79-1) is enabled but [J1939TpTxMaxPacketsPerBlock](#page-80-0) is disabled, the [J1939Tp](#page-9-2) shall use the available amount of data returned by PduR\_J1939TpCopyTxData() to calculate the maximum

28 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

calculate the maximum number of packets field of the [TP.CM\\_RTS](#page-10-3) message.c

number of packets field of the [TP.CM\\_RTS](#page-10-3) message.c

total length of 16 bytes, which corresponds to 3 blocks of 7 bytes.

<span id="page-27-0"></span>**7.5.4.2 Data Flow using CMDT**

termine the number of packets per block.

**[SWS\_J1939Tp\_00209]** dIf [J1939TpTxDynamicBlockCalculation](#page-79-1) is disabled, the [J1939Tp](#page-9-2) shall use [J1939TpTxMaxPacketsPerBlock](#page-80-0) for the maximum number

<span id="page-28-1"></span>**[SWS\_J1939Tp\_00210]** dIf [J1939TpRxDynamicBlockCalculation](#page-66-1) and [J1939TpRxPacketsPerBlock](#page-67-0) are enabled, the [J1939Tp](#page-9-2) shall compare the value returned by PduR\_J1939TpStartOfReception() for the available buffer size to [J1939TpRxPacketsPerBlock](#page-67-0) and use the lower value to calculate the number of

<span id="page-28-2"></span>**[SWS\_J1939Tp\_00211]** dIf [J1939TpRxDynamicBlockCalculation](#page-66-1) is enabled but [J1939TpRxPacketsPerBlock](#page-67-0) is disabled, the [J1939Tp](#page-9-2) shall use the value returned by PduR\_J1939TpStartOfReception() for the available buffer size to calculate the

**[SWS\_J1939Tp\_00226]** dAfter reception of the [TP.CM\\_RTS](#page-10-3) and after reception of the last N-PDU of a block, if the reported buffer size is large enough for the next block, the [J1939Tp](#page-9-2) shall transmit a [TP.CM\\_CTS](#page-10-4) message requesting the next block. The number of packets requested by [TP.CM\\_CTS](#page-10-4) shall be constant during the complete reception of one N-SDU, only in the last [TP.CM\\_CTS](#page-10-4) this number shall be reduced to

<span id="page-28-0"></span>**[SWS\_J1939Tp\_00227]** dWhen there is not enough buffer reported by PduR\_J1939TpStartOfReception() or PduR\_J1939TpCopyRxData() for the reception of a complete block, the [J1939Tp](#page-9-2) shall call PduR\_J1939TpCopyRxData() with info->SduLength set to 0 until the buffer is large enough for one block, or a

Please note: A timeout can be a timeout of an expected message (e.g. T1) or a timeout

**[SWS\_J1939Tp\_00229]** dWhile monitoring the buffer state as defined by [\[SWS\\_J1939Tp\\_00227\]](#page-28-0), the [J1939Tp](#page-9-2) shall send [TP.CM\\_CTS](#page-10-4) wait frames (number of packets set to 0, see also [\[2,](#page-11-3) SAE J1939-21]) according to the timing requirements

**[SWS\_J1939Tp\_00212]** dIf [J1939TpRxRetrySupport](#page-68-1) is enabled, the [J1939Tp](#page-9-2) shall adapt the value returned by PduR\_J1939TpStartOfReception() for the available buffer size according to [J1939TpRxDynamicBufferRatio](#page-67-1) before using it to calculate the number of packets field of the [TP.CM\\_CTS](#page-10-4) message as specified in

29 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

of packets field of the [TP.CM\\_RTS](#page-10-3) message.c

packets field of the [TP.CM\\_CTS](#page-10-4) message.c

the number of remaining packets.c

during transmission of a message (e.g. Tr).

[\[SWS\\_J1939Tp\\_00210\]](#page-28-1) and [\[SWS\\_J1939Tp\\_00211\]](#page-28-2).c

defined in [\[2,](#page-11-3) SAE J1939-21].c

timeout occurs.c

number of packets field of the [TP.CM\\_CTS](#page-10-4) message.c

**[SWS\_J1939Tp\_00213]** dIf [J1939TpRxDynamicBlockCalculation](#page-66-1) is disabled, the [J1939Tp](#page-9-2) shall use [J1939TpRxPacketsPerBlock](#page-67-0) to calculate the number of

**[SWS\_J1939Tp\_00217]** dIf [J1939TpTxRetrySupport](#page-81-1) is enabled, the [J1939Tp](#page-9-2)

**[SWS\_J1939Tp\_00195]** dIf a [TP.CM\\_CTS](#page-10-4) wait frame (number of packets set to 0, see also [\[2,](#page-11-3) SAE J1939-21]) is received, the [J1939Tp](#page-9-2) shall wait for another [TP.CM\\_CTS](#page-10-4)

**[SWS\_J1939Tp\_00223]** dWhen the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame that requests data beyond the current position or preceding the position where the last [TP.-](#page-10-4) [CM\\_CTS](#page-10-4) was received, it shall abort the transmission using the mechanisms described

by [\[SWS\\_J1939Tp\\_00032\]](#page-22-6) and [\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with reason 255 ([SNA](#page-10-16)).c

TxTpDataCnt set to the number of bytes to be retransmitted.c

requested package relative to the current package.

[\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with reason 255 (unassigned).c

that follow the last correctly received package of the current block.c

**[SWS\_J1939Tp\_00221]** dIf [J1939TpTxRetrySupport](#page-81-1) is enabled, when the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame requesting already sent data, it shall call PduR\_J1939TpCopyTxData() with TpDataState set to TP\_DATARETRY and

The number of bytes that need to be retransmitted is calculated from the position of the

**[SWS\_J1939Tp\_00194]** dIf [J1939TpTxRetrySupport](#page-81-1) is disabled, when the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame requesting already sent data, it shall abort the transmission using the mechanisms described by [\[SWS\\_J1939Tp\\_00032\]](#page-22-6) and

**[SWS\_J1939Tp\_00222]** dIf [J1939TpRxRetrySupport](#page-68-1) is enabled, when a sequence error occurs during reception, the [J1939Tp](#page-9-2) module shall, after the last [TP.DT](#page-10-14) message of the block was received, send a [TP.CM\\_CTS](#page-10-4) frame requesting the packages

**[SWS\_J1939Tp\_00232]** dThe content of a [TP.DT](#page-10-14) message with a sequence error and of the [TP.DT](#page-10-14) messages following a sequence error in the same block shall be

30 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• TpDataState set to TP\_CONFPENDING for the following calls.

• TpDataState set to TP\_DATACONF for the first call after reception of a [TP.-](#page-10-4)

packets field of the [TP.CM\\_CTS](#page-10-4) message.c

shall call PduR\_J1939TpCopyTxData() with

[CM\\_CTS](#page-10-4), and

c

frame.c

discarded.c

Note: This means that for such messages PduR\_J1939TpCopyRxData() shall not

**[SWS\_J1939Tp\_00216]** dIf [J1939TpRxRetrySupport](#page-68-1) is disabled, when a sequence error occurs during reception, the [J1939Tp](#page-9-2) module shall abort the reception

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with connection abort reason 255 ([SNA](#page-10-16)).

d[J1939Tp](#page-9-2) shall implement all [CMDT](#page-9-8) related timing constraints (Tr, Th, T1, T2, T3, T4)

**[SWS\_J1939Tp\_00100]** dIf a timeout occurs during [CMDT](#page-9-8) transmission (see [\[2,](#page-11-3) SAE J1939-21] for details) then the [J1939Tp](#page-9-2) module shall abort the transmission session

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with connection abort reason 3 (a timeout occurred and this is the connection abort to close the session) when the timeout

**[SWS\_J1939Tp\_00159]** dIf a timeout occurs during reception (see [\[2,](#page-11-3) SAE J1939-21]

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with connection abort reason 3 (A timeout

**[SWS\_J1939Tp\_00098]** dIf a [TP.Conn\\_Abort](#page-10-13) frame is received after a [TP.CM\\_RTS](#page-10-3) frame has been successfully sent by the ECU, the transmission shall be aborted like indicated in [\[SWS\\_J1939Tp\\_00032\]](#page-22-6). No transmission of [TP.Conn\\_Abort](#page-10-13) is neces-

**[SWS\_J1939Tp\_00163]** dIf a [TP.Conn\\_Abort](#page-10-13) frame is received after a [TP.CM\\_-](#page-10-3) [RTS](#page-10-3) frame has been received, the reception shall be aborted like indicated in

31 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[\[SWS\\_J1939Tp\\_00031\]](#page-23-3). No transmission of [TP.Conn\\_Abort](#page-10-13) is necessary.c

as described in [\[2,](#page-11-3) SAE J1939-21]. They supervise the [CMDT](#page-9-8) data flow.c

occurred after successful transmission of the [TP.CM\\_RTS](#page-10-3) frame.

for details) then the [J1939Tp](#page-9-2) module shall abort the reception session

occurred and this is the connection abort to close the session).

• as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3) and

• as specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-6) and

• as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3) and

be called.

session

<span id="page-30-0"></span>**[SWS\_J1939Tp\_00123]**

*Upstream requirements:* [SRS\\_J1939\\_00022](#page-17-0)

c

c

c

sary.c

<span id="page-31-0"></span>**7.5.4.3 Data Flow using BAM**

*Upstream requirements:* [SRS\\_J1939\\_00022](#page-17-0)

tions as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3).c

d[J1939Tp](#page-9-2) shall implement the [BAM](#page-9-6) related timing constraints (50ms, Tr, T1) as de-

**[SWS\_J1939Tp\_00160]** dIf a timeout occurs during the [BAM](#page-9-6) reception, the [J1939Tp](#page-9-2) module shall abort the reception session as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3).c

**[SWS\_J1939Tp\_00192]** dAfter a sequence error, [J1939Tp](#page-9-2) shall abort [BAM](#page-9-6) connec-

The following figure shows an example of segmented message transmission between two ECUs using [BAM](#page-9-6) as [transport protocol](#page-9-5) variant according to [\[2,](#page-11-3) SAE J1939- 21]. The [BAM](#page-9-6) [transport protocol](#page-9-5) variant is used for a broadcast communication (i.e. 1 to n communication, like functional addressing in UDS diagnostics). In the example, the transmitted [PG](#page-9-21) has a total length of 3 blocks of 7 bytes that have to be

**Figure 7.4: Example of data flow using BAM as transport protocol variant**

[J1939Tp](#page-9-2) shall have no internal PDU buffers. It requests data for sending directly from the upper layers via PduR\_J1939TpCopyTxData() and provides received data

To guarantee data consistency, the complete buffer of the upper layers must be locked

32 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

directly to the upper layers via PduR\_J1939TpCopyRxData().

during the whole data transmission or reception.

scribed in [\[2,](#page-11-3) SAE J1939-21]. They supervise the [BAM](#page-9-6) data flow.c

<span id="page-31-2"></span>**[SWS\_J1939Tp\_00121]**

successively transmitted.

<span id="page-31-1"></span>**7.5.5 N-SDU Buffer Management**

Data transmission is initialized when the [PduR](#page-9-13) calls [J1939Tp\\_Transmit\(\)](#page-42-2) and is active after [J1939Tp](#page-9-2) executed this call successfully until [J1939Tp](#page-9-2) calls

J1939Tp\_Transmit PduR\_J1939TpTxConfirmation

**Figure 7.5: Tx Buffer locking**

Data reception is initialized when [J1939Tp](#page-9-2) calls PduR\_J1939TpStartOfReception() and is active after the [PduR](#page-9-13) executed

LOCK

UNLOCK

**Figure 7.6: Rx Buffer locking**

This subsection describes the relation that exists between an N-SDU and the set of N-PDUs that is required to transport the N-SDU data, as shown in the following figure.

**Figure 7.7: Relation between N-SDU and N-PDU**

33 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

PduR\_J1939TpStartOfReception PduR\_J1939TpRxIndication

LOCK

UNLOCK

this call successfully until [J1939Tp](#page-9-2) calls PduR\_J1939TpRxIndication():

=> E\_OK

=> E\_OK

<span id="page-32-0"></span>**7.5.6 Relationship between N-SDU and N-PDU in J1939Tp**

PduR\_J1939TpTxConfirmation():

The N-PDUs as well as the N-SDU may use [MetaData](#page-9-39). In that case, the N-SDU stands for a certain [PGN](#page-10-0), and the N-PDUs stand for [TP.CM](#page-10-6), [TP.DT](#page-10-14), and direct [PG](#page-9-21),

**[SWS\_J1939Tp\_00057]** dDuring reception, the N-SDU is identified by a combination of the [PGN](#page-10-0) included in the payload of [TP.CM](#page-10-6) and, when the N-SDU has no [MetaData](#page-9-39), from the addressing information implicitly encoded in the NPduIds or explicitly provided

**[SWS\_J1939Tp\_00199]** dDuring transmission, the relevant set of N-PDUs is identified by the configured [SA](#page-10-1)/[DA](#page-9-16) of N-SDUs without [MetaData](#page-9-39), or by the [SA](#page-10-1)/[DA](#page-9-16) explicitly

Connections only concern internal [J1939Tp](#page-9-2) purposes. They are transparent for the

A [J1939Tp](#page-9-2) connection is characterized by its direction (Receiving /Sending) and its type ([BAM](#page-9-6) / [CMDT](#page-9-8) / Direct). A [J1939Tp](#page-9-2) connection of type [BAM](#page-9-6) or [CMDT](#page-9-8) uses the

The CAN-Identifier corresponding to those transport specific frames is the same for all

**[SWS\_J1939Tp\_00120]** dThe [J1939Tp](#page-9-2) shall be able to handle connections in parallel for all N-SDUs that do not interfere in the usage of [TP.DT](#page-10-14) frames with the same [SA](#page-10-1) and [DA](#page-9-16). For channels with defined [SA](#page-10-1)/[DA](#page-9-16) and protocol type, only one TP connection and one direct connection for each [PG](#page-9-21) can be open at any time. For channels with variable [SA](#page-10-1)/[DA](#page-9-16), the maximum number of parallel connections is limited by the number

[J1939Tp](#page-9-2) shall only support concurrent connections as described in subsection 5.10.5 of [\[2,](#page-11-3) SAE J1939-21]. Note that one AUTOSAR ECU can represent several J1939 nodes and thus may have more than one address (used as [SA](#page-10-1) or [DA](#page-9-16)) assigned to it.

34 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

upper and lower layers of [J1939Tp](#page-9-2) but influence the handling of [J1939Tp](#page-9-2).

regardless of source and/or [destination addresses](#page-9-22).

via the [MetaData](#page-9-39) of the N-PDUs.c

<span id="page-33-0"></span>**7.5.7 Concurrent Connections**

following transport related frames:

J1939 [PGs](#page-9-21) longer than 8 bytes:

of N-SDUs assigned to this channel.c

• sent from a given [SA](#page-10-1) - in the [BAM](#page-9-6) case

• sent from a given [SA](#page-10-1) to a given [DA](#page-9-16) - in the [CMDT](#page-9-8) case

This reduces the possibility for [J1939Tp](#page-9-2) to process concurrent connections.

• control ([TP.CM](#page-10-6))

• data ([TP.DT](#page-10-14))

provided in the [MetaData](#page-9-39) by the upper layer.c

<span id="page-34-4"></span>**[SWS\_J1939Tp\_00062]**

<span id="page-34-0"></span>**7.5.8 N-PDU Padding**

<span id="page-34-3"></span>**[SWS\_J1939Tp\_00068]**

<span id="page-34-2"></span>**[SWS\_J1939Tp\_00064]**

[\[SWS\\_J1939Tp\\_00038\]](#page-23-6).c

active connection.c

progress).c

chine.

*Upstream requirements:* [SRS\\_J1939\\_00025](#page-17-10)

*Upstream requirements:* [SRS\\_J1939\\_00024](#page-17-11)

*Upstream requirements:* [SRS\\_J1939\\_00023](#page-17-1)

the direct frame shall be set to 0xFF ([SNA](#page-10-16)).c

<span id="page-34-1"></span>**7.5.9 Handling of Unexpected N-PDU Arrivals**

dEach connection shall be independent of the other connections.c

frames always with 8 bytes according to [\[2,](#page-11-3) SAE J1939-21].c

This means that a connection shall use its own resources, such as timer or state ma-

**[SWS\_J1939Tp\_00200]** dThe [J1939 Transport Layer](#page-9-3) module shall send [TP.DT](#page-10-14)

dAccording to [\[2,](#page-11-3) SAE J1939-21], all unused data bytes within the last [TP.DT](#page-10-14) frame or

dThe [J1939Tp](#page-9-2) shall ignore unexpected N-PDUs that do not correspond to a currently

**[SWS\_J1939Tp\_00224]** dIf [J1939TpTxRetrySupport](#page-81-1) is disabled, when a [TP.CM\\_-](#page-10-4) [CTS](#page-10-4) is received while [TP.DT](#page-10-14) messages are being transmitted, [J1939Tp](#page-9-2) shall abort the connection as specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-6) and in [\[SWS\\_J1939Tp\\_00097\]](#page-23-4) with connection abort reason 4 ([CTS](#page-10-4) messages received when data transfer is in

**[SWS\_J1939Tp\_00225]** dWhen a [TP.CM\\_RTS](#page-10-3) is received for a currently active connection, the [J1939Tp](#page-9-2) shall stop this connection as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-23-3) and start a new connection as described in

35 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

The section 7.2 "Error Handling" of the [\[6,](#page-11-7) SWS BSW General] describes the error handling of the [Basic Software](#page-9-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

<span id="page-35-4"></span>**[SWS\_J1939Tp\_00115] Definiton of development errors in module J1939Tp**

*Type of error Related error code Error value* API service used in state J1939TP\_OFF J1939TP\_E\_UNINIT 0x01 J1939Tp\_Init() called in state J1939TP\_ON. J1939TP\_E\_REINIT 0x02

API service called with null pointer. J1939TP\_E\_PARAM\_POINTER 0x10 API service called with wrong ID. J1939TP\_E\_INVALID\_PDU\_SDU\_ID 0x11

**[SWS\_J1939Tp\_00234] Definiton of runtime errors in module J1939Tp** d

*Type of error Related error code Error value*

5

36 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-35-8"></span><span id="page-35-7"></span><span id="page-35-6"></span><span id="page-35-5"></span><span id="page-35-0"></span>J1939TP\_E\_INIT\_FAILED 0x03

J1939TP\_E\_TIMEOUT\_T1 0x30

J1939TP\_E\_TIMEOUT\_T2 0x31

J1939TP\_E\_TIMEOUT\_T3 0x32

J1939TP\_E\_TIMEOUT\_T4 0x33

J1939TP\_E\_TIMEOUT\_TR 0x34

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-16-4) [SRS\\_BSW\\_00337,](#page-16-5) [SRS\\_BSW\\_00385,](#page-16-6) [SRS\\_BSW\\_-](#page-17-6)

scheme consisting of five error types which may occur in [BSW](#page-9-35) modules.

<span id="page-35-1"></span>**7.6 Error Classification**

spective subsections below.

<span id="page-35-2"></span>**7.6.1 Development Errors**

J1939Tp\_Init() was called with an invalid

<span id="page-35-3"></span>**7.6.2 Runtime Errors**

Timeout occurred on receiver side after reception of an intermediate TP.DT frame of a block.

Timeout occurred on receiver side after transmission of a TP.CM/CTS frame.

Timeout occurred on transmitter side after transmission of the last TP.DT frame of a block.

Timeout occurred on transmitter side after reception of a TP.CM/CTS(0) frame.

Timeout occurred on transmitter or receiver side while trying to send the next TP.DT or TP.CM

configuration pointer

d

c

frame.

[00441](#page-17-6)

J1939TP\_E\_TIMEOUT\_TH 0x35

J1939TP\_E\_INVALID\_TMS 0x40

J1939TP\_E\_INVALID\_TNOP 0x41

J1939TP\_E\_INVALID\_MNOP 0x42

J1939TP\_E\_INVALID\_NOP 0x44

J1939TP\_E\_INVALID\_NPN 0x45

J1939TP\_E\_INVALID\_CAR 0x46

J1939TP\_E\_INVALID\_SN 0x47

4 *Type of error Related error code Error value*

Unexpected PGN in received TP.CM frame. J1939TP\_E\_INVALID\_PGN 0x43

37 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

Timeout occurred on receiver side while trying to send the next TP.CM/CTS frame after a TP.CM/

Invalid value for "total message size" in received

Value for "total number of packets" in received TP.CM/RTS frame does not match the "total

Invalid value for "maximum number of packets" in

Invalid value for "number of packets" in received

Invalid value for "next packet number" in received

Invalid value for "connection abort reason" in

Unexpected serial number in received TP.DT

CTS(0) frame.

TP.CM/RTS frame.

message size".

TP.CM/CTS frame.

TP.CM/CTS frame.

frame.

c

received TP.CM/RTS frame.

received TP.Conn\_Abort frame.

<span id="page-36-0"></span>**7.6.3 Production Errors**

There are no production errors.

<span id="page-36-1"></span>**7.6.4 Extended Production Errors**

There are no extended production errors.

[J1939TP\\_E\\_PARAM\\_POINTER](#page-35-5) shall be reported as specified in [\[6,](#page-11-7) SWS BSW Gen-

dIf development error detection for the [J1939Tp](#page-9-2) is enabled via [J1939TpDevErrorDetect](#page-62-0), all APIs using a SDU- or PDU-Identifier shall check the input Identifier and raise the development error [J1939TP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-35-6)

This section lists all externally defined types that are used by [J1939Tp](#page-9-2). These types are included from the headers corresponding to the module names listed in the table

**[SWS\_J1939Tp\_00230] Definition of imported datatypes of module J1939Tp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

38 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

in case the API has been called for a not configured PDU or SDU.c

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

This section lists the types defined by [J1939Tp](#page-9-2).

<span id="page-37-0"></span>**8 API Specification**

eral] by [SWS\_BSW\_00212].

<span id="page-37-4"></span>**[SWS\_J1939Tp\_00188]**

<span id="page-37-2"></span>**8.2 Imported Types**

<span id="page-37-3"></span>**8.3 Type Definitions**

below.

Comtype

c

<span id="page-37-1"></span>**8.1 API Parameter Checking**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-16-7)

**[SWS\_J1939Tp\_00175] Definition of datatype J1939Tp\_ConfigType** d

<span id="page-38-3"></span>specific.

The [J1939Tp\\_ConfigType](#page-38-3) defines a structure that contains configuration parameters [J1939Tp](#page-9-2) uses at run time. It is provided as an argument to [J1939Tp\\_Init\(\)](#page-38-4)

*Comment* The content of the initialization data structure is implementation

*Name* J1939Tp\_ConfigType

implementation specific *Type* –

*Description* Data structure containing post-build configuration data of J1939-TP.

This section defines a list of functions provided for upper layer modules.

<span id="page-38-2"></span>**[SWS\_J1939Tp\_00087] Definition of API function J1939Tp\_Init**

*Parameters (in)* ConfigPtr Pointer to configuration data structure.

<span id="page-38-4"></span>[const J1939Tp\\_ConfigType\\*](#page-38-3) ConfigPtr

39 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-16-8) [SRS\\_BSW\\_00358](#page-16-9)

*Kind* Structure

*Available via* J1939Tp.h

<span id="page-38-0"></span>**8.4 Function Definitions**

*Service Name* J1939Tp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

*Syntax* void J1939Tp\_Init (

<span id="page-38-5"></span>)

*Description* This function initializes the J1939Tp module.

<span id="page-38-1"></span>**8.4.1 J1939Tp\_Init**

*Elements*

c

[.](#page-38-4)

d

c

After power up, [J1939Tp](#page-9-2) is in a state called J1939TP\_OFF. In this state, [J1939Tp](#page-9-2) is not yet configured, and therefore cannot perform any communication task. The [J1939Tp](#page-9-2) module's environment (usually the ECU Manager) will call [J1939Tp\\_Init](#page-38-4)

dThe function [J1939Tp\\_Init\(\)](#page-38-4) shall initialize all global variables of the module and

**[SWS\_J1939Tp\_00022]** d[J1939Tp\\_Init\(\)](#page-38-4) shall change to the internal state

**[SWS\_J1939Tp\_00026]** dIf called when the [J1939Tp](#page-9-2) module is in the global state J1939TP\_ON, the function [J1939Tp\\_Init\(\)](#page-38-4) shall raise the development error

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-16-10) [SRS\\_BSW\\_00405,](#page-16-11) [SRS\\_BSW\\_00414,](#page-17-13) [SRS\\_BSW\\_-](#page-17-14)

dThe provided [ConfigPtr](#page-38-5) shall only be used, when post-build configuration is enabled, or when different configuration variants must be supported. Otherwise, the pa-

The structure of type [J1939Tp\\_ConfigType](#page-38-3) pointed to by the [ConfigPtr](#page-38-5) contains post-build parameters of the [J1939Tp](#page-9-2) module. In link time or pre-compile configured environments, the structure may contain a set of post-build parameters that differ between several configuration variants. It is expected that link time and pre-compile

[J1939Tp\\_Init\(\)](#page-38-4) has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a

[J1939TP\\_E\\_INIT\\_FAILED](#page-35-8) shall be reported as specified in [\[6,](#page-11-7) SWS BSW General]

40 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

rameters should be accessed directly to avoid indirection via the [ConfigPtr](#page-38-5).c

[\(\)](#page-38-4) before using the [J1939Tp](#page-9-2) module for further processing.

<span id="page-39-1"></span>**[SWS\_J1939Tp\_00024]**

<span id="page-39-0"></span>**[SWS\_J1939Tp\_00187]**

by [SWS\_BSW\_00050].

*Upstream requirements:* [SRS\\_J1939\\_00010](#page-17-12)

reset all [transport protocol](#page-9-5) connections.c

J1939TP\_ON after successful initialization.c

[00438](#page-17-14)

parameters may not change for different configuration variants.

hardware error occurs, it will be reported via the error manager modules.

[J1939TP\\_E\\_REINIT](#page-35-7) and do nothing.c

<span id="page-40-0"></span>**8.4.2 J1939Tp\_Shutdown**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-16-12)

*Syntax* void J1939Tp\_Shutdown ( void )

*Description* This function is used to shutdown the J1939Tp module.

To close down communication, the state handling (usually the ECU Manager) calls

**[SWS\_J1939Tp\_00094]** d[J1939Tp\\_Shutdown\(\)](#page-40-2) shall close all pending [transport](#page-9-5) [protocol](#page-9-5) connections, free all resources and set the [J1939Tp](#page-9-2) module into the global

**[SWS\_J1939Tp\_00095]** d[J1939Tp\\_Shutdown\(\)](#page-40-2) shall not raise a notification about

41 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-40-2"></span>*Service Name* J1939Tp\_Shutdown

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

[J1939Tp\\_Shutdown\(\)](#page-40-2).

state J1939TP\_OFF state.c

the pending frame transmission or reception.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-40-1"></span>**[SWS\_J1939Tp\_00093] Definition of API function J1939Tp\_Shutdown**

<span id="page-41-0"></span>**8.4.3 J1939Tp\_GetVersionInfo**

d

c

BSW General].

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-16-13)

*Service Name* J1939Tp\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* J1939Tp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

*Syntax* void J1939Tp\_GetVersionInfo (

*Description* Returns the version information of J1939Tp.

able when [J1939TpVersionInfoApi](#page-63-1) is enabled.c

J1939TP\_OFF, i.e. before initialization of the [J1939Tp](#page-9-2) module.

<span id="page-41-1"></span>**[SWS\_J1939Tp\_00089] Definition of API function J1939Tp\_GetVersionInfo**

<span id="page-41-2"></span>Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to the location where the version information of J1939Tp

See subsection 8.3.4 "Get Version Information" of [\[6,](#page-11-7) SWS BSW General] for details. The module ID of the [SAE J1939 Transport Layer](#page-9-3) is also defined in [\[6,](#page-11-7) SWS

Note that the function [J1939Tp\\_GetVersionInfo\(\)](#page-41-2) may be called in global state

**[SWS\_J1939Tp\_00235]** dThe [J1939Tp\\_GetVersionInfo\(\)](#page-41-2) API shall only be avail-

42 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

shall be stored.

<span id="page-42-0"></span>**8.4.4 J1939Tp\_Transmit**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-16-14)

)

*Description* Requests transmission of a PDU.

callback when the transmit request has been completed.

[port protocol](#page-9-5) and the channel is occupied.c

used in a currently running [J1939 Transport Layer](#page-9-3) session.c

[Section](#page-33-0) [7.5.7](#page-33-0) for further information on concurrent connections.

*Syntax* Std\_ReturnType J1939Tp\_Transmit (

<span id="page-42-2"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Service Name* J1939Tp\_Transmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

*Sync/Async* Synchronous

<span id="page-42-1"></span>**[SWS\_J1939Tp\_00096] Definition of API function J1939Tp\_Transmit**

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

As described in [\[SWS\\_J1939Tp\\_00119\]](#page-22-7) and [\[SWS\\_J1939Tp\\_00032\]](#page-22-6), the [J1939Tp](#page-9-2) module will notify the upper layer by calling the PduR\_J1939TpTxConfirmation()

**[SWS\_J1939Tp\_00101]** dThe function [J1939Tp\\_Transmit\(\)](#page-42-2) shall reject a request, if the [J1939Tp\\_Transmit\(\)](#page-42-2) service is called for an N-SDU identifier that is being

**[SWS\_J1939Tp\_00030]** dThe function [J1939Tp\\_Transmit\(\)](#page-42-2) shall reject the transmit request and return the status value E\_NOT\_OK if the transmission needs a [trans-](#page-9-5)

The term channel refers to a communication relation with identical [SA](#page-10-1) and [DA](#page-9-16). See also

43 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Cancellation was rejected by the destination module.

**[SWS\_J1939Tp\_00177] Definition of API function J1939Tp\_CancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_J1939Tp\_00203]** d[J1939Tp\\_CancelTransmit\(\)](#page-43-0) shall return E\_NOT\_OK if [TxPduId](#page-43-4) is invalid, if [TxPduId](#page-43-4) is currently not active, if currently a direct frame is transmitted, if the last [TP.DT](#page-10-14) frame has already been transmitted during [BAM](#page-9-6) transmission, or if the [TP.CM\\_EOMAck](#page-10-12) frame has already been received during [CMDT](#page-9-8) transmission.c

**[SWS\_J1939Tp\_00214]** dThe [J1939Tp\\_CancelTransmit\(\)](#page-43-0) API shall only be avail-

**[SWS\_J1939Tp\_00176] Definition of API function J1939Tp\_CancelReceive** d

5

44 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-43-2"></span>**8.4.5 J1939Tp\_CancelTransmit**

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

<span id="page-43-3"></span>**8.4.6 J1939Tp\_CancelReceive**

*Service ID [hex]* 0x4c

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* J1939Tp\_CancelReceive

<span id="page-43-5"></span><span id="page-43-1"></span>)

c

*Sync/Async* Synchronous

*Service Name* J1939Tp\_CancelTransmit

<span id="page-43-4"></span><span id="page-43-0"></span>)

module.

able when [J1939TpCancellationSupport](#page-61-1) is enabled.c

*Syntax* Std\_ReturnType J1939Tp\_CancelReceive ( PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Syntax* Std\_ReturnType J1939Tp\_CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

E\_NOT\_OK: Cancellation was rejected by the destination module.

4

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

**[SWS\_J1939Tp\_00204]** d[J1939Tp\\_CancelReceive\(\)](#page-43-1) shall return E\_NOT\_OK if [RxPduId](#page-43-5) is invalid, if [RxPduId](#page-43-5) is currently not active, if currently a direct frame is received, if the last [TP.DT](#page-10-14) frame has already been received during [BAM](#page-9-6) reception, or if

**[SWS\_J1939Tp\_00215]** dThe [J1939Tp\\_CancelReceive\(\)](#page-43-1) API shall only be avail-

**[SWS\_J1939Tp\_00180] Definition of API function J1939Tp\_ChangeParameter** d

<span id="page-44-2"></span>id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

<span id="page-44-3"></span>parameter ID of the parameter that shall be changed.

<span id="page-44-4"></span>value The new value of the parameter.

**[SWS\_J1939Tp\_00206]** d[J1939Tp\\_ChangeParameter\(\)](#page-44-0) shall return E\_NOT\_OK if

45 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

[id](#page-44-2) is invalid, if [parameter](#page-44-3) is not TP\_BS, or if [value](#page-44-4) is larger than 255.c

the [TP.CM\\_EOMAck](#page-10-12) frame has already been sent during [CMDT](#page-9-8) reception.c

able when [J1939TpCancellationSupport](#page-61-1) is enabled.c

*Syntax* Std\_ReturnType J1939Tp\_ChangeParameter ( PduIdType id,

uint16 value

<span id="page-44-0"></span>TPParameterType parameter,

*Parameters (out)* None

*Available via* J1939Tp.h

<span id="page-44-1"></span>**8.4.7 J1939Tp\_ChangeParameter**

*Service Name* J1939Tp\_ChangeParameter

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

module.

<span id="page-45-0"></span>**8.5 Callback Notifications**

<span id="page-45-1"></span>**8.5.1 J1939Tp\_RxIndication**

*Service Name* J1939Tp\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

<span id="page-45-2"></span>**[SWS\_J1939Tp\_00110]**

*Upstream requirements:* [SRS\\_BSW\\_00333](#page-16-17)

could be called from the CAN receive interrupt).c

*Sync/Async* Synchronous

*Syntax* void J1939Tp\_RxIndication (

)

d

c

This is a list of functions provided for other modules.

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-16-15) [SRS\\_BSW\\_00360](#page-16-16)

<span id="page-45-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

[CanIf](#page-9-15) to notify via the [LSduR](#page-9-14) that a new N-PDU has been received.

The [J1939Tp](#page-9-2) module provides the [J1939Tp\\_RxIndication\(\)](#page-45-4) API to allow the

dThe function [J1939Tp\\_RxIndication\(\)](#page-45-4) shall be callable in interrupt context (it

46 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-45-3"></span>**[SWS\_J1939Tp\_00108] Definition of callback function J1939Tp\_RxIndication**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-46-3"></span>**[SWS\_J1939Tp\_00112] Definition of callback function J1939Tp\_TxConfirmation**

<span id="page-46-5"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

The [J1939Tp](#page-9-2) module implements the [J1939Tp\\_TxConfirmation\(\)](#page-46-4) API to allow the [CanIf](#page-9-15) module to confirm via the [LSduR](#page-9-14) that a TP related frame ([TP.CM](#page-10-6), [TP.DT](#page-10-14))

dThe function [J1939Tp\\_TxConfirmation\(\)](#page-46-4) shall be callable in interrupt context (it

The Basic Software Scheduler directly calls the functions listed in this section. Scheduled functions shall have no return value and no parameter, and need not be reentrant.

47 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

or direct frame has been successfully transmitted to the J1939 network.

<span id="page-46-0"></span>**8.5.2 J1939Tp\_TxConfirmation**

*Service Name* J1939Tp\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

<span id="page-46-2"></span>**[SWS\_J1939Tp\_00114]**

*Upstream requirements:* [SRS\\_BSW\\_00333](#page-16-17)

<span id="page-46-1"></span>**8.6 Scheduled Functions**

could be called from the CAN transmit interrupt).c

*Sync/Async* Synchronous

)

*Syntax* void J1939Tp\_TxConfirmation (

d

c

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-16-15) [SRS\\_BSW\\_00360](#page-16-16)

<span id="page-46-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-47-3"></span>**[SWS\_J1939Tp\_00104] Definition of scheduled function J1939Tp\_MainFunction**

*Description* Main function of the J1939Tp. Used for scheduling purposes and timeout supervision.

In this section all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_J1939Tp\_00106]** dThe calling frequency of the function [J1939Tp\\_-](#page-47-4) [MainFunction\(\)](#page-47-4) is determined by the configuration parameter

This subsection defines all interfaces, which are required to fulfill the core functionality

<span id="page-47-5"></span>**[SWS\_J1939Tp\_00116] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_J1939TpCopyRxData PduR\_J1939Tp.h This function is called to provide the received data of

5

48 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

LSduR\_J1939TpTransmit (draft) LSduR\_J1939Tp.h Requests transmission of a PDU.

been configured then this callout shall be called.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-47-0"></span>**8.6.1 J1939Tp\_MainFunction**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-16-18)

<span id="page-47-4"></span>*Service Name* J1939Tp\_MainFunction

*Available via* SchM\_J1939Tp.h

[J1939TpMainFunctionPeriod](#page-62-1).c

<span id="page-47-1"></span>**8.7 Expected Interfaces**

<span id="page-47-2"></span>**8.7.1 Mandatory Interfaces**

of the module.

**J1939Tp** d

*Service ID [hex]* 0x04

*Syntax* void J1939Tp\_MainFunction ( void )

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

4

PduR\_J1939TpCopyTxData PduR\_J1939Tp.h This function is called to acquire the transmit data of

PduR\_J1939TpRxIndication PduR\_J1939Tp.h Called after an I-PDU has been received via the TP

PduR\_J1939TpStartOfReception PduR\_J1939Tp.h This function is called at the start of receiving an

PduR\_J1939TpTxConfirmation PduR\_J1939Tp.h This function is called after the I-PDU has been

This subsection defines all interfaces that are required to fulfill an optional functionality

**[SWS\_J1939Tp\_00060] Definition of optional interfaces requested by module**

49 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

c

<span id="page-48-0"></span>**8.7.2 Optional Interfaces**

of the module.

**J1939Tp** d

c

«module» LSduR

-

«module» LSduR

-

-

 

 

The following sequence diagrams shall give an impression of the way the [J1939](#page-9-3) [Transport Layer](#page-9-3) module shall behave and interoperate with other [BSW](#page-9-35) modules.

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [L-SDU Router](#page-9-12) and the [PDU Router](#page-9-10) during reception of a direct [PG](#page-9-21), i.e.

**Figure 9.1: Reception of Direct PG**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [L-SDU Router](#page-9-12) and the [PDU Router](#page-9-10) during reception of a [PG](#page-9-21) via [BAM](#page-9-6),

> «module» J1939Tp

**Figure 9.2: Reception via BAM**

50 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

i.e. an N-SDU that is larger than 8 bytes and is sent to the whole network.

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» J1939Tp

They are not complete and not binding for the implementation.

an N-SDU with dynamic length that is not larger than 8 bytes.

PduR\_J1939TpStartOfReception()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

PduR\_J1939TpStartOfReception()

<span id="page-49-0"></span>**9 Sequence Diagrams**

<span id="page-49-1"></span>**9.1 Reception of Direct PG**

«module» PduR

<span id="page-49-2"></span>**9.2 Reception via BAM**

«module» PduR

loop for Each Packet

opt Last Packet [YES]

«module» LSduR

> -

-

-

-

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [L-SDU Router](#page-9-12) and the [PDU Router](#page-9-10) during reception of a [PG](#page-9-21) via [CMDT](#page-9-8), i.e. an N-SDU that is larger than 8 bytes and is sent directly to the receiving node.

> «module» J1939Tp

> >

J1939Tp\_MainFunction()

J1939Tp\_TxConfirmation()

J1939Tp\_RxIndication()

J1939Tp\_TxConfirmation()

LSduR\_J1939TpTransmit()

LSduR\_J1939TpTransmit()

J1939Tp\_TxConfirmation()

LSduR\_J1939TpTransmit()

J1939Tp\_RxIndication()

PduR\_J1939TpCopyRxData() -

**Figure 9.3: Reception via CMDT**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) and the [L-SDU Router](#page-9-12) during transmission of a direct [PG](#page-9-21),

51 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-50-0"></span>**9.3 Reception via CMDT**

«module» PduR

loop while Buffer too small for configured PacketsPerBlock

PduR\_J1939TpStartOfReception()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

i.e. an N-SDU with dynamic length that is not larger than 8 bytes.

loop for Each Block

[YES]

opt Timer Th expired

loop for Each Packet

[YES]

opt Last Packet of last Block

<span id="page-50-1"></span>**9.4 Transmission of Direct PG**

LSduR\_J1939TpTransmit()

J1939Tp\_TxConfirmation() J1939Tp\_TxConfirmation()

LSduR\_J1939TpTransmit()

LSduR\_J1939TpTransmit()

J1939Tp\_MainFunction()

J1939Tp\_TxConfirmation()

J1939Tp\_TxConfirmation()

«module» J1939Tp

**Figure 9.4: Transmission of Direct PG**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) and the [L-SDU Router](#page-9-12) during transmission of a [PG](#page-9-21) via

[BAM](#page-9-6), i.e. an N-SDU that is larger than 8 bytes and is sent to the whole network.

«module» J1939Tp

**Figure 9.5: Transmission via BAM**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) and the [L-SDU Router](#page-9-12) during transmission of a [PG](#page-9-21) via [CMDT](#page-9-8), i.e. an N-SDU that is larger than 8 bytes and is sent directly to the receiving

52 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

PduR\_J1939TpTxConfirmation()

PduR\_J1939TpTxConfirmation()

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData() J1939Tp\_Transmit()

«module» PduR

<span id="page-51-0"></span>**9.5 Transmission via BAM**

«module» PduR

loop for Each Packet

[YES]

node.

opt Timer 50ms expired

opt Last Packet [YES]

<span id="page-51-1"></span>**9.6 Transmission via CMDT**

«module» LSduR

-

«module» LSduR

-

-

 

AUTOSAR CP R24-11

 

J1939Tp\_RxIndication()

LSduR\_J1939TpTransmit()

J1939Tp\_RxIndication()

LSduR\_J1939TpTransmit()

J1939Tp\_TxConfirmation()

«module» J1939Tp

**Figure 9.6: Transmission via CMDT**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) in the sender and the receiver node during transmission of

53 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

«module» PduR

loop for Each Block

loop for Each Packet

PduR\_J1939TpTxConfirmation()

<span id="page-52-0"></span>**9.7 Handling of Retry during CMDT Transmission**

a [PG](#page-9-21) via [CMDT](#page-9-8) when a retry is performed because some data is lost.

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

«module» LSduR

AUTOSAR CP R24-11

-

-

-

-

 

 

PduR\_J1939TpStartOfReception()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

PduR\_J1939TpCopyRxData()

«module» :J1939Tp

  !

«module» J1939Tp

-

-

PduR\_J1939TpCopyTxData()

PduR\_J1939TpTxConfirmation()

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

"-

TP.DT()

TP.CM\_CTS()

TP.EOMACK()

**Figure 9.7: Retry Handling**

54 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

 

TP.CM\_CTS()

TP.CM\_RTS()

TP.DT()

 

##\$

 %&

«module» PduR

loop for Each Block

loop for Each Packet

alt TP.DT lost [NO] [YES]

AUTOSAR CP R24-11

«module» :PduR

"

<span id="page-54-0"></span>**10 Configuration Specification**

are specified.

[J1939Tp](#page-9-2):

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-54-2"></span>**[SWS\_J1939Tp\_00084]**

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-16-19)

performed where possible, during configuration time.c

<span id="page-54-1"></span>**10.1 Containers and Configuration Parameters**

ings of the parameters is described in chapters [7](#page-18-0) and [8.](#page-37-0)

+container

+container

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[6,](#page-11-7) SWS BSW General]. For details about published information of the [J1939 Transport Layer](#page-9-3) module, refer to the section 10.3 "Published Information" in [\[6,](#page-11-7) SWS BSW General].

In [Section](#page-54-1) [10.1,](#page-54-1) the structure (containers) and the parameters of the module [J1939Tp](#page-9-2)

dThe consistency of the configuration must be checked by the configuration tool at configuration time. Configuration rules and constraints for plausibility checks will be

The following subsections summarize all configuration parameters. The detailed mean-

Some of these containers and parameters are derived from classes and attributes of the [\[17,](#page-11-18) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpGeneral: EcucParamConfContainerDef

**Figure 10.1: Module Configuration**

55 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R24-11

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939TpMainFunctionPeriod: EcucFloatParamDef

+parameter

+parameter

min = 0 max = INF

**Figure 10.2: General Parameters**

56 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

+parameter

+parameter

J1939TpGeneral: EcucParamConfContainerDef

+container

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R24-11

J1939TpVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939TpCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+literal

+literal

J1939TpRxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false J1939TpRxCancellationSupport:

+parameter

+parameter

J1939TpRxDynamicBufferRatio: defaultValue = false

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 16

EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

J1939TpRxPacketsPerBlock: EcucIntegerParamDef

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucParamConfContainerDef

+subContainer

J1939TpRxCmNPdu: EcucParamConfContainerDef

J1939TpRxSa: EcucIntegerParamDef

EcucIntegerParamDef

min = 0 max = 100 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 80

J1939TpRxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+parameter

J1939TpRxDtNPdu:

+subContainer

**Figure 10.3: Configuration of Rx Channel - Part 1**

57 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R24-11

J1939TP\_PROTOCOL\_CMDT: EcucEnumerationLiteralDef

J1939TpRxDynamicBlockCalculation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939TpRxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

J1939TpRxDa: EcucIntegerParamDef

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

J1939TP\_PROTOCOL\_BAM: EcucEnumerationLiteralDef

J1939TpRxCmNPduRef: EcucReferenceDef

J1939TpRxDtNPduId: EcucIntegerParamDef

J1939TpRxDtNPduRef: EcucReferenceDef

J1939TpTxFcNPduTxConfId: EcucIntegerParamDef

> J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpRxPgDynLength: EcucBooleanParamDef

J1939TpRxDirectNPduRef: EcucReferenceDef

+destination

J1939TpRxDirectNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939TpRxCmNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939TpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+subContainer

+reference

+parameter

+parameter

+reference

+reference

+parameter

+reference

+parameter

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

J1939TpRxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+reference

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939TpRxChannelComMNetworkHandleRef: EcucReferenceDef

**Figure 10.4: Configuration of Rx Channel - Part 2**

58 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939TpRxDtNPdu: EcucParamConfContainerDef

J1939TpRxCmNPdu: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

+subContainer

AUTOSAR CP R24-11

J1939TpRxNSduRef: EcucReferenceDef

J1939TpRxNSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

+literal

+literal

J1939TP\_PROTOCOL\_CMDT: EcucEnumerationLiteralDef

J1939TP\_PROTOCOL\_BAM: EcucEnumerationLiteralDef

J1939TpTxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

J1939TpTxDa: EcucIntegerParamDef

J1939TpTxMaxPacketsPerBlock: EcucIntegerParamDef

J1939TpTxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpTxCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpTxDynamicBlockCalculation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> J1939TpTxSa: EcucIntegerParamDef

**Figure 10.5: Configuration of Tx Channel - Part 1**

59 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 255

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

AUTOSAR CP R24-11

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxDtNPdu: EcucParamConfContainerDef

+subContainer +subContainer

J1939TpTxCmNPdu: EcucParamConfContainerDef

+parameter

+subContainer

J1939TpTxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

J1939TpTxCmNPduTxConfId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

+parameter

+parameter

+reference

J1939TpTxCmNPduRef: EcucReferenceDef

J1939TpTxDtNPduTxConfId: EcucIntegerParamDef

J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939TpRxFcNPduRef: EcucReferenceDef

+destination

J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDirectNPduTxConfId: EcucIntegerParamDef

J1939TpTxDirectNPduRef: EcucReferenceDef

J1939TpTxNSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+reference

J1939TpTxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.6: Configuration of Tx Channel - Part 2**

60 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939TpTxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+parameter

+parameter

+subContainer

+reference

+subContainer

+subContainer

J1939TpTxPgDynLength: EcucBooleanParamDef

J1939TpTxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpTxChannelComMNetworkHandleRef: EcucReferenceDef

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939TpTxDtNPdu: EcucParamConfContainerDef

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpTxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

As the [SAE J1939 Transport Layer](#page-9-3) has interfaces to the [PDU Router](#page-9-10), the configuration needs to reference the "global PDUs" (EcucPduCollection.Pdu) of the

> J1939TpRxCmNPduRef: EcucReferenceDef

J1939TpRxNSduRef: EcucReferenceDef

+reference

+reference

+reference

+reference

+reference

J1939TpRxDtNPduRef: EcucReferenceDef

J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxDirectNPduRef: EcucReferenceDef

+destination

Shared Pdu for bidirectional CMDT channels

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

J1939TpTxCmNPduRef: EcucReferenceDef

J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduRef: EcucReferenceDef

J1939TpTxDirectNPduRef: EcucReferenceDef

**Figure 10.7: References to PDUs**

61 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

+reference

**[ECUC\_J1939Tp\_00127] Definition of EcucModuleDef J1939Tp** d

+reference

+reference

+reference

+reference

Shared Pdu for bidirectional CMDT channels

[\[18,](#page-11-19) TPS ECU Configuration].

J1939TpRxCmNPdu: EcucParamConfContainerDef

J1939TpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpRxDtNPdu: EcucParamConfContainerDef

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpTxDtNPdu: EcucParamConfContainerDef

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-60-0"></span>**10.1.1 J1939Tp**

<span id="page-61-3"></span>containers of the J1939Tp module that define the communication

**Module Name** J1939Tp

**Post-Build Variant Support** true

**Included Containers**

<span id="page-61-0"></span>**10.1.2 J1939TpGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tionSupport** d

c

**Container Name** J1939TpGeneral **Parent Container** [J1939Tp](#page-61-3)

**Parameter Name** J1939TpCancellationSupport

**Parent Container** [J1939TpGeneral](#page-61-2)

c

**General** d

**Description** Configuration of the J1939Tp (J1939 Transport Protocol) module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939TpConfiguration](#page-63-2) 1 This container contains the configuration parameters and sub

paths. [J1939TpGeneral](#page-61-2) 1 This container describes the general configuration parameters of

**[ECUC\_J1939Tp\_00033] Definition of EcucParamConfContainerDef J1939Tp**

**Description** This container describes the general configuration parameters of the J1939Tp module.

<span id="page-61-4"></span>**[ECUC\_J1939Tp\_00174] Definition of EcucBooleanParamDef J1939TpCancella-**

**Description** Enable transmit and receive cancellation. The APIs J1939Tp\_CancelTransmit() and

<span id="page-61-1"></span>5

62 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939Tp\_CancelReceive() will only be available when this parameter is enabled.

**Parameter Name Multiplicity ECUC ID**

[J1939TpCancellationSupport](#page-61-1) 0..1 [\[ECUC\\_J1939Tp\\_00174\]](#page-61-4) [J1939TpDevErrorDetect](#page-62-0) 1 [\[ECUC\\_J1939Tp\\_00042\]](#page-62-2) [J1939TpMainFunctionPeriod](#page-62-1) 1 [\[ECUC\\_J1939Tp\\_00044\]](#page-62-3) [J1939TpVersionInfoApi](#page-63-1) 1 [\[ECUC\\_J1939Tp\\_00051\]](#page-63-3)

<span id="page-61-2"></span>the J1939Tp module.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-62-2"></span>**[ECUC\_J1939Tp\_00042] Definition of EcucBooleanParamDef J1939TpDevError**

<span id="page-62-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_J1939Tp\_00044] Definition of EcucFloatParamDef J1939TpMainFunction**

**Description** Allow to configure the time for the MainFunction (in seconds). Please note: This

5

63 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-62-1"></span>configuration value shall be equal to the value in the ScheduleManager module.

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpDevErrorDetect **Parent Container** [J1939TpGeneral](#page-61-2)

**Type** EcucBooleanParamDef

**Parameter Name** J1939TpMainFunctionPeriod

**Parent Container** [J1939TpGeneral](#page-61-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Period** d

**Detect** d

**Type** EcucBooleanParamDef

4

<span id="page-63-3"></span>**[ECUC\_J1939Tp\_00051] Definition of EcucBooleanParamDef J1939TpVersion**

**Description** The function J1939Tp\_GetVersionInfo is configurable (On/Off) by this configuration

**Link time** –

**Post-build time** –

**[ECUC\_J1939Tp\_00052] Definition of EcucParamConfContainerDef J1939Tp**

<span id="page-63-2"></span>J1939Tp module that define the communication paths.

64 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Description** This container contains the configuration parameters and sub containers of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**InfoApi** d

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpVersionInfoApi **Parent Container** [J1939TpGeneral](#page-61-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Configuration** d

**Configuration Parameters**

**No Included Parameters**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-63-0"></span>**10.1.3 J1939TpConfiguration**

**Parent Container** [J1939Tp](#page-61-3)

**Container Name** J1939TpConfiguration

<span id="page-63-1"></span>parameter.

**Pre-compile time** X All Variants

module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all

module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all

possible source and destination addresses.

possible source and destination addresses.

<span id="page-64-1"></span>referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and

**Included Containers**

<span id="page-64-0"></span>**10.1.4 J1939TpRxChannel**

**Container Name** J1939TpRxChannel **Parent Container** [J1939TpConfiguration](#page-63-2)

c

**Channel** d

**Configuration Parameters**

**Included Parameters**

**Container Name Multiplicity Scope / Dependency**

[J1939TpRxChannel](#page-64-1) 0..\* This container describes a reception channel of the J1939Tp

[J1939TpTxChannel](#page-78-0) 0..\* This container describes a transmission channel of the J1939Tp

**[ECUC\_J1939Tp\_00053] Definition of EcucParamConfContainerDef J1939TpRx**

**Description** This container describes a reception channel of the J1939Tp module. A channel

destination addresses.

**Parameter Name Multiplicity ECUC ID**

[J1939TpRxCancellationSupport](#page-65-0) 0..1 [\[ECUC\\_J1939Tp\\_00186\]](#page-65-1) [J1939TpRxDa](#page-66-0) 0..1 [\[ECUC\\_J1939Tp\\_00178\]](#page-66-2) [J1939TpRxDynamicBlockCalculation](#page-66-1) 0..1 [\[ECUC\\_J1939Tp\\_00187\]](#page-66-3) [J1939TpRxDynamicBufferRatio](#page-67-1) 0..1 [\[ECUC\\_J1939Tp\\_00188\]](#page-67-2) [J1939TpRxPacketsPerBlock](#page-67-0) 0..1 [\[ECUC\\_J1939Tp\\_00189\]](#page-67-3) [J1939TpRxProtocolType](#page-68-0) 0..1 [\[ECUC\\_J1939Tp\\_00029\]](#page-68-2) [J1939TpRxRetrySupport](#page-68-1) 0..1 [\[ECUC\\_J1939Tp\\_00185\]](#page-68-3) [J1939TpRxSa](#page-69-1) 0..1 [\[ECUC\\_J1939Tp\\_00179\]](#page-69-2) [J1939TpRxChannelComMNetworkHandleRef](#page-69-3) 1 [\[ECUC\\_J1939Tp\\_00194\]](#page-69-4)

65 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU consumes a meta data item of type

protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU consumes a

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU produces a meta data item of type

Please note: This sub container is only required when J1939Tp RxProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is

meta data item of type CAN\_ID\_32.

**Included Containers**

c

c

**lationSupport** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939TpRxCancellationSupport

**Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[J1939TpRxCmNPdu](#page-70-0) 1 This N-PDU represents the TP.CM frame of a J1939 transport

[J1939TpRxDtNPdu](#page-71-1) 1 This N-PDU represents the TP.DT frame of a J1939 transport

[J1939TpTxFcNPdu](#page-76-1) 0..1 This N-PDU represents the TP.CM frame that is used in reverse

<span id="page-65-1"></span>**[ECUC\_J1939Tp\_00186] Definition of EcucBooleanParamDef J1939TpRxCancel-**

**Description** Enable receive cancellation using the API J1939Tp\_CancelReceive() for this channel.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

66 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[J1939TpRxPg](#page-72-1) 1..\* Parameter group received by the J1939 transport layer.

CAN\_ID\_32.

CAN\_ID\_32.

<span id="page-65-0"></span>not configured at all.

<span id="page-66-2"></span>**[ECUC\_J1939Tp\_00178] Definition of EcucIntegerParamDef J1939TpRxDa** d

**Description** Destination address (DA) of this channel. This parameter is only required for channels

<span id="page-66-3"></span>**[ECUC\_J1939Tp\_00187] Definition of EcucBooleanParamDef J1939TpRxDy-**

**Description** Enable dynamic calculation of "number of packets that can be sent" value in TP.CM\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

67 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PduR\_J1939TpCopyRxData.

<span id="page-66-0"></span>with fixed DA which use N-PDUs with MetaData containing the DA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-1"></span>CTS, based on the size of buffers in upper layers reported via StartOfReception and

**Parameter Name** J1939TpRxDa **Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**namicBlockCalculation** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** J1939TpRxDynamicBlockCalculation

**Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucBooleanParamDef

<span id="page-67-1"></span>applicable when "J1939TpRxRetrySupport" and "J1939TpRxDynamicBlockCalculation"

<span id="page-67-2"></span>**[ECUC\_J1939Tp\_00188] Definition of EcucIntegerParamDef J1939TpRxDynamic**

**Description** Percentage of available buffer that shall be used for retry. This parameter is only

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

DynamicBlockCalculation" are enabled

<span id="page-67-3"></span>**[ECUC\_J1939Tp\_00189] Definition of EcucIntegerParamDef J1939TpRxPackets**

**Description** Number of TP.DT frames the receiving J1939Tp module allows the sender to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

68 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable when "J1939TpRxRetrySupport" and "J1939TpRx

<span id="page-67-0"></span>before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_ CTS frame, and is thus only relevant for reception of messages via CMDT. When J1939TpRxDynamicBlockCalculation is enabled, this parameter specifies a maximum for the calculated value. For further details on this parameter value see SAE J1939/21.

**BufferRatio** d

**Parameter Name** J1939TpRxDynamicBufferRatio

are enabled.

**Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**PerBlock** d

**Range** 0 .. 100 **Default value** 80 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpRxPacketsPerBlock

**Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 1 .. 255 **Default value** 16 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

J1939TP\_PROTOCOL\_BAM J1939 transport protocol type BAM (Broadcast

Announce Message).

the DtNPdu, and the FcNPdu.

and the DtNPdu.

J1939TP\_PROTOCOL\_CMDT J1939 transport protocol type CMDT (Connection Mode Data Transfer).

This protocol uses two N-PDUs: The CmNPdu

This protocol uses three N-PDUs: The CmNPdu,

<span id="page-68-2"></span>**[ECUC\_J1939Tp\_00029] Definition of EcucEnumerationParamDef J1939TpRx**

**Description** Protocol type used by this channel. This parameter is only required for channels with

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-68-3"></span>**[ECUC\_J1939Tp\_00185] Definition of EcucBooleanParamDef J1939TpRxRetry**

**Description** Enable support for triggering repetition of failed transmission using TP.CM\_CTS with a

<span id="page-68-1"></span>packet number that has already been sent. Retransmission is triggered when a

sequence number is missing or a timeout occurs during reception.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

69 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-68-0"></span>fixed destination address.

**ProtocolType** d

**Range**

c

c

**Support** d

**Parameter Name** J1939TpRxProtocolType **Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** J1939TpRxRetrySupport **Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-69-2"></span>**[ECUC\_J1939Tp\_00179] Definition of EcucIntegerParamDef J1939TpRxSa** d

**Description** Source address (SA) of this channel. This parameter is only required for channels with

<span id="page-69-4"></span>**[ECUC\_J1939Tp\_00194] Definition of EcucReferenceDef J1939TpRxChannel**

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

**Pre-compile time** X All Variants

<span id="page-69-3"></span>channel index ComMChannelId.

**Link time** –

**Post-build time** –

**[ECUC\_J1939Tp\_00128] Definition of EcucParamConfContainerDef J1939TpRx**

70 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-69-1"></span>fixed SA which use N-PDUs with MetaData containing the SA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** J1939TpRxSa **Parent Container** [J1939TpRxChannel](#page-64-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**CmNPdu** d

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939TpRxChannel](#page-64-1)

**Parameter Name** J1939TpRxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**ComMNetworkHandleRef** d

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-69-0"></span>**10.1.5 J1939TpRxCmNPdu**

**Scope / Dependency** scope: local

<span id="page-70-0"></span>is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU consumes a meta data item of type CAN\_ID\_32.

**Description** This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM

<span id="page-70-2"></span>**[ECUC\_J1939Tp\_00129] Definition of EcucIntegerParamDef J1939TpRxCmNPdu**

<span id="page-70-1"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** The N-PDU identifier used for communication with LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-70-4"></span>**[ECUC\_J1939Tp\_00158] Definition of EcucReferenceDef J1939TpRxCmNPduRef**

<span id="page-70-3"></span>5

71 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Link time** X VARIANT-LINK-TIME

[J1939TpRxCmNPduId](#page-70-1) 1 [\[ECUC\\_J1939Tp\\_00129\]](#page-70-2) [J1939TpRxCmNPduRef](#page-70-3) 1 [\[ECUC\\_J1939Tp\\_00158\]](#page-70-4)

**Container Name** J1939TpRxCmNPdu **Parent Container** [J1939TpRxChannel](#page-64-1)

**Parameter Name** J1939TpRxCmNPduId **Parent Container** [J1939TpRxCmNPdu](#page-70-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpRxCmNPduRef **Parent Container** [J1939TpRxCmNPdu](#page-70-0)

**Type** Reference to Pdu

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

d

4

**[ECUC\_J1939Tp\_00117] Definition of EcucParamConfContainerDef J1939TpRx**

**Description** This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT

consumes a meta data item of type CAN\_ID\_32.

<span id="page-71-3"></span>**[ECUC\_J1939Tp\_00133] Definition of EcucIntegerParamDef J1939TpRxDtNPdu**

<span id="page-71-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** The N-PDU identifier used for communication with LSduR.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

72 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[J1939TpRxDtNPduId](#page-71-2) 1 [\[ECUC\\_J1939Tp\\_00133\]](#page-71-3) [J1939TpRxDtNPduRef](#page-72-2) 1 [\[ECUC\\_J1939Tp\\_00134\]](#page-72-3)

<span id="page-71-1"></span>is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU

**Scope / Dependency** scope: local

**Container Name** J1939TpRxDtNPdu **Parent Container** [J1939TpRxChannel](#page-64-1)

**Parameter Name** J1939TpRxDtNPduId **Parent Container** [J1939TpRxDtNPdu](#page-71-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

<span id="page-71-0"></span>**10.1.6 J1939TpRxDtNPdu**

c

**DtNPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-72-1"></span>dynamic length PGN when it has a length of less that 8 bytes. This N-PDU consumes a meta data item of type CAN\_ID\_32. Please note: This sub container is only necessary when

reception of a specific N-SDU. This N-SDU produces meta data

items of type SOURCE\_ADDRESS\_16, TARGET\_

J1939TpRxPgDynLength is TRUE.

ADDRESS\_16, and PRIORITY\_8.

<span id="page-72-3"></span>**[ECUC\_J1939Tp\_00134] Definition of EcucReferenceDef J1939TpRxDtNPduRef**

**[ECUC\_J1939Tp\_00050] Definition of EcucParamConfContainerDef J1939TpRx**

<span id="page-72-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

d

c

**Pg** d

c

**Parameter Name** J1939TpRxDtNPduRef **Parent Container** [J1939TpRxDtNPdu](#page-71-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** J1939TpRxPg **Parent Container** [J1939TpRxChannel](#page-64-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-72-0"></span>**10.1.7 J1939TpRxPg**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Description** Reference to the Pdu object representing the N-PDU.

**Description** Parameter group received by the J1939 transport layer.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[J1939TpRxPgDynLength](#page-73-1) 1 [\[ECUC\\_J1939Tp\\_00066\]](#page-73-2) [J1939TpRxPgPGN](#page-73-3) 1 [\[ECUC\\_J1939Tp\\_00065\]](#page-73-4)

[J1939TpRxDirectNPdu](#page-74-0) 0..1 This N-PDU represents the short frame that is used for a

[J1939TpRxNSdu](#page-75-1) 1..\* This container describes the parameters that are relevant for the

73 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-73-1"></span>Please note: When this attribute is TRUE, the sub container J1939TpRxDirectNPdu is

<span id="page-73-2"></span>**[ECUC\_J1939Tp\_00066] Definition of EcucBooleanParamDef J1939TpRxPgDyn**

**Pre-compile time** X All Variants

**Description** This flag is set to TRUE when the N-SDU refers to a PGN with variable length.

**Link time** –

<span id="page-73-3"></span>**Post-build time** –

<span id="page-73-4"></span>**[ECUC\_J1939Tp\_00065] Definition of EcucIntegerParamDef J1939TpRxPgPGN** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Tp\_00130] Definition of EcucParamConfContainerDef J1939TpRx**

74 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Length** d

**Parameter Name** J1939TpRxPgDynLength

**Type** EcucBooleanParamDef

**Parameter Name** J1939TpRxPgPGN **Parent Container** [J1939TpRxPg](#page-72-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Scope / Dependency** scope: local

<span id="page-73-0"></span>**10.1.8 J1939TpRxDirectNPdu**

**Description** PGN of the referenced N-SDUs.

required.

**Parent Container** [J1939TpRxPg](#page-72-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**DirectNPdu** d

**Value Configuration Class**

**Scope / Dependency**

c

c

**Container Name** J1939TpRxDirectNPdu

**Parameter Name** J1939TpRxDirectNPduId **Parent Container** [J1939TpRxDirectNPdu](#page-74-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpRxDirectNPduRef **Parent Container** [J1939TpRxDirectNPdu](#page-74-0)

**Type** Reference to Pdu

CAN\_ID\_32.

**Parameter Name Multiplicity ECUC ID**

**Description** The N-PDU identifier used for communication with LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-74-4"></span>**[ECUC\_J1939Tp\_00132] Definition of EcucReferenceDef J1939TpRxDirectNPdu**

<span id="page-74-3"></span>5

75 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[J1939TpRxDirectNPduId](#page-74-1) 1 [\[ECUC\\_J1939Tp\\_00131\]](#page-74-2) [J1939TpRxDirectNPduRef](#page-74-3) 1 [\[ECUC\\_J1939Tp\\_00132\]](#page-74-4)

TRUE.

**Description** This N-PDU represents the short frame that is used for a dynamic length PGN when it

<span id="page-74-2"></span>**[ECUC\_J1939Tp\_00131] Definition of EcucIntegerParamDef J1939TpRxDirect**

<span id="page-74-1"></span>**Pre-compile time** X All Variants

<span id="page-74-0"></span>has a length of less that 8 bytes. This N-PDU consumes a meta data item of type

Please note: This sub container is only necessary when J1939TpRxPgDynLength is

**Parent Container** [J1939TpRxPg](#page-72-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

**NPduId** d

4

**[ECUC\_J1939Tp\_00063] Definition of EcucParamConfContainerDef J1939TpRx**

**Description** This container describes the parameters that are relevant for the reception of a specific

<span id="page-75-3"></span>**[ECUC\_J1939Tp\_00184] Definition of EcucIntegerParamDef J1939TpRxNSduId** d

**Description** This is a unique identifier for a received N-SDU. This Id is used in the CancelReceive

**Pre-compile time** X All Variants

<span id="page-75-2"></span>and ChangeParameter API call.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

76 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

TARGET\_ADDRESS\_16, and PRIORITY\_8.

[J1939TpRxNSduId](#page-75-2) 1 [\[ECUC\\_J1939Tp\\_00184\]](#page-75-3) [J1939TpRxNSduRef](#page-76-2) 1 [\[ECUC\\_J1939Tp\\_00069\]](#page-76-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-75-1"></span>N-SDU. This N-SDU produces meta data items of type SOURCE\_ADDRESS\_16,

**Value Configuration Class**

<span id="page-75-0"></span>**10.1.9 J1939TpRxNSdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**NSdu** d

**Scope / Dependency** scope: local

**Container Name** J1939TpRxNSdu **Parent Container** [J1939TpRxPg](#page-72-1)

**Parameter Name** J1939TpRxNSduId **Parent Container** [J1939TpRxNSdu](#page-75-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-76-3"></span>**[ECUC\_J1939Tp\_00069] Definition of EcucReferenceDef J1939TpRxNSduRef** d

**[ECUC\_J1939Tp\_00135] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939

**Parameter Name Multiplicity ECUC ID**

[J1939TpTxFcNPduTxConfId](#page-77-1) 1 [\[ECUC\\_J1939Tp\\_00168\]](#page-77-2) [J1939TpTxFcNPduRef](#page-77-3) 1 [\[ECUC\\_J1939Tp\\_00136\]](#page-77-4)

77 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-76-1"></span>transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU produces a meta data item of type CAN\_ID\_32.

Please note: This sub container is only required when J1939TpRxProtocolType is

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

<span id="page-76-2"></span>withAuto = true

**Description** Reference to the Pdu object representing the N-SDU.

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpRxNSduRef **Parent Container** [J1939TpRxNSdu](#page-75-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-76-0"></span>**10.1.10 J1939TpTxFcNPdu**

**Container Name** J1939TpTxFcNPdu **Parent Container** [J1939TpRxChannel](#page-64-1)

**Value Configuration Class**

c

c

**FcNPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-77-2"></span>**[ECUC\_J1939Tp\_00168] Definition of EcucIntegerParamDef J1939TpTxFcNPdu**

<span id="page-77-1"></span>**Pre-compile time** X All Variants

**TxConfId** d

**Parameter Name** J1939TpTxFcNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-77-4"></span>**[ECUC\_J1939Tp\_00136] Definition of EcucReferenceDef J1939TpTxFcNPduRef**

Ref of the corresponding J1939TpTxChannel.

**[ECUC\_J1939Tp\_00059] Definition of EcucParamConfContainerDef J1939TpTx**

78 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-77-3"></span>Please note: When two channels have identical but exchanged source and destination addresses, the Pdu referenced by this parameter is shared with J1939TpTxCmNPdu

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [J1939TpTxFcNPdu](#page-76-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-77-0"></span>**10.1.11 J1939TpTxChannel**

**Value Configuration Class**

**Value Configuration Class**

c

d

c

**Channel** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpTxFcNPduRef **Parent Container** [J1939TpTxFcNPdu](#page-76-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU consumes a meta data item of type

Please note: This sub container is only required when J1939Tp TxProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is

protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU produces a meta data item of type

protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU produces a meta

<span id="page-78-0"></span>referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and

**Container Name** J1939TpTxChannel **Parent Container** [J1939TpConfiguration](#page-63-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**lationSupport** d

**Description** This container describes a transmission channel of the J1939Tp module. A channel

destination addresses.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939TpTxCancellationSupport

**Parent Container** [J1939TpTxChannel](#page-78-0)

[J1939TpTxCancellationSupport](#page-78-1) 0..1 [\[ECUC\\_J1939Tp\\_00192\]](#page-78-2) [J1939TpTxDa](#page-79-0) 0..1 [\[ECUC\\_J1939Tp\\_00180\]](#page-79-2) [J1939TpTxDynamicBlockCalculation](#page-79-1) 0..1 [\[ECUC\\_J1939Tp\\_00191\]](#page-79-3) [J1939TpTxMaxPacketsPerBlock](#page-80-0) 0..1 [\[ECUC\\_J1939Tp\\_00190\]](#page-80-1) [J1939TpTxProtocolType](#page-81-0) 0..1 [\[ECUC\\_J1939Tp\\_00137\]](#page-81-2) [J1939TpTxRetrySupport](#page-81-1) 0..1 [\[ECUC\\_J1939Tp\\_00193\]](#page-81-3) [J1939TpTxSa](#page-82-1) 0..1 [\[ECUC\\_J1939Tp\\_00181\]](#page-82-2) [J1939TpTxChannelComMNetworkHandleRef](#page-82-3) 1 [\[ECUC\\_J1939Tp\\_00195\]](#page-82-4)

[J1939TpRxFcNPdu](#page-83-0) 0..1 This N-PDU represents the TP.CM frame that is used in reverse

[J1939TpTxCmNPdu](#page-84-1) 1 This N-PDU represents the TP.CM frame of a J1939 transport

[J1939TpTxDtNPdu](#page-85-1) 1 This N-PDU represents the TP.DT frame of a J1939 transport

[J1939TpTxPg](#page-87-1) 1..\* Parameter group transmitted by the J1939 transport layer.

<span id="page-78-2"></span>**[ECUC\_J1939Tp\_00192] Definition of EcucBooleanParamDef J1939TpTxCancel-**

**Description** Enable transmit cancellation using the API J1939Tp\_CancelTransmit() for this channel. 5

79 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

CAN\_ID\_32.

CAN\_ID\_32.

not configured at all.

<span id="page-78-1"></span>data item of type CAN\_ID\_32.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-79-2"></span>**[ECUC\_J1939Tp\_00180] Definition of EcucIntegerParamDef J1939TpTxDa** d

**Description** Destination address (DA) of this channel. This parameter is only required for channels

<span id="page-79-3"></span>**[ECUC\_J1939Tp\_00191] Definition of EcucBooleanParamDef J1939TpTxDy-**

**Description** Enable dynamic calculation of "maximum number of packets that can be sent" value in

<span id="page-79-1"></span>5

80 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-79-0"></span>with fixed DA which use N-PDUs with MetaData containing the DA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TP.CM\_RTS, based on the available amount of data in upper layers reported via PduR\_

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxDa **Parent Container** [J1939TpTxChannel](#page-78-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**namicBlockCalculation** d

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxDynamicBlockCalculation

J1939TpCopyTxData.

**Parent Container** [J1939TpTxChannel](#page-78-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucBooleanParamDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-80-1"></span>**[ECUC\_J1939Tp\_00190] Definition of EcucIntegerParamDef J1939TpTxMaxPack-**

**Description** Maximum number of TP.DT frames the transmitting J1939Tp module is ready to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

81 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-80-0"></span>before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_ RTS frame, and is thus only relevant for transmission of messages via CMDT. When J1939TpTxDynamicBlockCalculation is enabled, this parameter specifies a maximum for the calculated value. For further details on this parameter value see SAE J1939/21.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxMaxPacketsPerBlock

**Parent Container** [J1939TpTxChannel](#page-78-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 1 .. 255 **Default value** 255 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**etsPerBlock** d

c

J1939TP\_PROTOCOL\_BAM J1939 transport protocol type BAM (Broadcast

Announce Message).

the DtNPdu, and the FcNPdu.

and the DtNPdu.

J1939TP\_PROTOCOL\_CMDT J1939 transport protocol type CMDT (Connection Mode Data Transfer).

<span id="page-81-1"></span>number that has already been sent. Retransmission is handled via the retry feature of

This protocol uses two N-PDUs: The CmNPdu

This protocol uses three N-PDUs: The CmNPdu,

<span id="page-81-2"></span>**[ECUC\_J1939Tp\_00137] Definition of EcucEnumerationParamDef J1939TpTx**

**Description** Protocol type used by this channel. This parameter is only required for channels with

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-81-3"></span>**[ECUC\_J1939Tp\_00193] Definition of EcucBooleanParamDef J1939TpTxRetry**

**Description** Enable support for repetition of failed transmission using TP.CM\_CTS with a packet

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

82 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PduR\_J1939TpCopyTxData.

<span id="page-81-0"></span>fixed destination address.

**ProtocolType** d

**Range**

c

c

**Support** d

**Parameter Name** J1939TpTxProtocolType **Parent Container** [J1939TpTxChannel](#page-78-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** J1939TpTxRetrySupport **Parent Container** [J1939TpTxChannel](#page-78-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-82-2"></span>**[ECUC\_J1939Tp\_00181] Definition of EcucIntegerParamDef J1939TpTxSa** d

**Description** Source address (SA) of this channel. This parameter is only required for channels with

<span id="page-82-4"></span>**[ECUC\_J1939Tp\_00195] Definition of EcucReferenceDef J1939TpTxChannelCom**

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

**Pre-compile time** X All Variants

<span id="page-82-3"></span>channel index ComMChannelId.

**Link time** –

**Post-build time** –

**[ECUC\_J1939Tp\_00144] Definition of EcucParamConfContainerDef J1939TpRx**

83 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-82-1"></span>fixed SA which use N-PDUs with MetaData containing the SA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** J1939TpTxSa **Parent Container** [J1939TpTxChannel](#page-78-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**MNetworkHandleRef** d

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-82-0"></span>**10.1.12 J1939TpRxFcNPdu**

**Scope / Dependency** scope: local

c

c

**FcNPdu** d

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [J1939TpTxChannel](#page-78-0)

**Parameter Name** J1939TpTxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

<span id="page-83-0"></span>transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU consumes a meta data item of type CAN\_ID\_32. Please note: This sub container is only required when J1939TpTxProtocolType is

**Container Name** J1939TpRxFcNPdu **Parent Container** [J1939TpTxChannel](#page-78-0)

**Parameter Name** J1939TpRxFcNPduId **Parent Container** [J1939TpRxFcNPdu](#page-83-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

**Description** This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939

**Parameter Name Multiplicity ECUC ID**

**Description** The N-PDU identifier used for communication with LSduR.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

84 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[J1939TpRxFcNPduId](#page-83-1) 1 [\[ECUC\\_J1939Tp\\_00145\]](#page-83-2) [J1939TpRxFcNPduRef](#page-84-2) 1 [\[ECUC\\_J1939Tp\\_00146\]](#page-84-3)

<span id="page-83-2"></span>**[ECUC\_J1939Tp\_00145] Definition of EcucIntegerParamDef J1939TpRxFcNPdu**

<span id="page-83-1"></span>**Pre-compile time** X All Variants

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

<span id="page-84-2"></span>Please note: When two channels have identical but exchanged source and destination addresses, the Pdu referenced by this parameter is shared with J1939TpRxCmNPdu

<span id="page-84-1"></span>is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-3"></span>**[ECUC\_J1939Tp\_00146] Definition of EcucReferenceDef J1939TpRxFcNPduRef**

Ref of the corresponding J1939TpRxChannel.

**[ECUC\_J1939Tp\_00138] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM

85 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Parameter Name Multiplicity ECUC ID**

[J1939TpTxCmNPduTxConfId](#page-85-2) 1 [\[ECUC\\_J1939Tp\\_00170\]](#page-85-3) [J1939TpTxCmNPduRef](#page-85-4) 1 [\[ECUC\\_J1939Tp\\_00139\]](#page-85-5)

d

c

**CmNPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parameter Name** J1939TpRxFcNPduRef **Parent Container** [J1939TpRxFcNPdu](#page-83-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-84-0"></span>**10.1.13 J1939TpTxCmNPdu**

**Container Name** J1939TpTxCmNPdu **Parent Container** [J1939TpTxChannel](#page-78-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Description** Reference to the Pdu object representing the N-PDU.

<span id="page-85-3"></span>**[ECUC\_J1939Tp\_00170] Definition of EcucIntegerParamDef J1939TpTxCmNPdu**

<span id="page-85-2"></span>**Pre-compile time** X All Variants

**TxConfId** d

**Parameter Name** J1939TpTxCmNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-85-5"></span>**[ECUC\_J1939Tp\_00139] Definition of EcucReferenceDef J1939TpTxCmNPduRef**

**[ECUC\_J1939Tp\_00142] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT

produces a meta data item of type CAN\_ID\_32.

86 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-85-1"></span>is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU

<span id="page-85-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [J1939TpTxCmNPdu](#page-84-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-85-0"></span>**10.1.14 J1939TpTxDtNPdu**

**Container Name** J1939TpTxDtNPdu **Parent Container** [J1939TpTxChannel](#page-78-0)

**Value Configuration Class**

**Value Configuration Class**

c

d

c

**DtNPdu** d

**Configuration Parameters**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpTxCmNPduRef **Parent Container** [J1939TpTxCmNPdu](#page-84-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Included Parameters**

**No Included Containers**

**TxConfId** d

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Description** The N-PDU identifier used for Tx confirmation from LSduR.

<span id="page-86-2"></span>withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-86-3"></span>**[ECUC\_J1939Tp\_00143] Definition of EcucReferenceDef J1939TpTxDtNPduRef** d

87 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** J1939TpTxDtNPduTxConfId

**Parent Container** [J1939TpTxDtNPdu](#page-85-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpTxDtNPduRef **Parent Container** [J1939TpTxDtNPdu](#page-85-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

[J1939TpTxDtNPduTxConfId](#page-86-0) 1 [\[ECUC\\_J1939Tp\\_00171\]](#page-86-1) [J1939TpTxDtNPduRef](#page-86-2) 1 [\[ECUC\\_J1939Tp\\_00143\]](#page-86-3)

<span id="page-86-1"></span>**[ECUC\_J1939Tp\_00171] Definition of EcucIntegerParamDef J1939TpTxDtNPdu**

<span id="page-86-0"></span>**Pre-compile time** X All Variants

<span id="page-87-1"></span>dynamic length PGN when it has a length of less that 8 bytes. This N-PDU produces a meta data item of type CAN\_ID\_32. Please note: This sub container is only necessary when

transmission of a specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_

J1939TpTxPgDynLength is TRUE.

ADDRESS\_16, and PRIORITY\_8.

<span id="page-87-2"></span>Please note: When this attribute is TRUE, the sub container J1939TpTxDirectNPdu is

**[ECUC\_J1939Tp\_00070] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** Parameter group transmitted by the J1939 transport layer.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939TpTxPgDynLength

**Type** EcucBooleanParamDef

required.

**Parent Container** [J1939TpTxPg](#page-87-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[J1939TpTxPgDynLength](#page-87-2) 1 [\[ECUC\\_J1939Tp\\_00148\]](#page-87-3) [J1939TpTxPgPGN](#page-88-1) 1 [\[ECUC\\_J1939Tp\\_00150\]](#page-88-2)

[J1939TpTxDirectNPdu](#page-88-3) 0..1 This N-PDU represents the short frame that is used for a

[J1939TpTxNSdu](#page-89-1) 1..\* This container describes the parameters that are relevant for the

<span id="page-87-3"></span>**[ECUC\_J1939Tp\_00148] Definition of EcucBooleanParamDef J1939TpTxPgDyn**

**Pre-compile time** X All Variants

**Description** This flag is set to TRUE when the N-SDU refers to a PGN with variable length.

**Link time** –

**Post-build time** –

88 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-87-0"></span>**10.1.15 J1939TpTxPg**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** J1939TpTxPg **Parent Container** [J1939TpTxChannel](#page-78-0)

**Pg** d

c

c

**Length** d

<span id="page-88-2"></span>**[ECUC\_J1939Tp\_00150] Definition of EcucIntegerParamDef J1939TpTxPgPGN** d

<span id="page-88-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Tp\_00140] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** This N-PDU represents the short frame that is used for a dynamic length PGN when it

89 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-88-3"></span>has a length of less that 8 bytes. This N-PDU produces a meta data item of type CAN\_

Please note: This sub container is only necessary when J1939TpTxPgDynLength is

**Parameter Name** J1939TpTxPgPGN **Parent Container** [J1939TpTxPg](#page-87-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Scope / Dependency** scope: local

<span id="page-88-0"></span>**10.1.16 J1939TpTxDirectNPdu**

**Container Name** J1939TpTxDirectNPdu

ID\_32.

TRUE.

**Parameter Name Multiplicity ECUC ID**

[J1939TpTxDirectNPduTxConfId](#page-89-2) 1 [\[ECUC\\_J1939Tp\\_00169\]](#page-89-3) [J1939TpTxDirectNPduRef](#page-89-4) 1 [\[ECUC\\_J1939Tp\\_00141\]](#page-89-5)

**Parent Container** [J1939TpTxPg](#page-87-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**DirectNPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** PGN of the referenced N-SDUs.

<span id="page-89-3"></span>**[ECUC\_J1939Tp\_00169] Definition of EcucIntegerParamDef J1939TpTxDirect**

<span id="page-89-2"></span>**Pre-compile time** X All Variants

**NPduTxConfId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-89-0"></span>**10.1.17 J1939TpTxNSdu**

**Configuration Parameters**

**Value Configuration Class**

**Value Configuration Class**

c

c

**NSdu** d

**Ref** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpTxDirectNPduRef **Parent Container** [J1939TpTxDirectNPdu](#page-88-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** J1939TpTxNSdu **Parent Container** [J1939TpTxPg](#page-87-1)

**Parameter Name** J1939TpTxDirectNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-89-5"></span>**[ECUC\_J1939Tp\_00141] Definition of EcucReferenceDef J1939TpTxDirectNPdu**

**[ECUC\_J1939Tp\_00147] Definition of EcucParamConfContainerDef J1939TpTx**

**Description** This container describes the parameters that are relevant for the transmission of a

90 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-89-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-1"></span>specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8.

**Parent Container** [J1939TpTxDirectNPdu](#page-88-3)

**Included Parameters**

**No Included Containers**

**Parameter Name** J1939TpTxNSduId **Parent Container** [J1939TpTxNSdu](#page-89-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939TpTxNSduRef **Parent Container** [J1939TpTxNSdu](#page-89-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Description** The N-SDU identifier used for communication with PduR.

<span id="page-90-2"></span>withAuto = true

**Description** Reference to the Pdu object representing the N-SDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-90-3"></span>**[ECUC\_J1939Tp\_00151] Definition of EcucReferenceDef J1939TpTxNSduRef** d

91 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

[J1939TpTxNSduId](#page-90-0) 1 [\[ECUC\\_J1939Tp\\_00149\]](#page-90-1) [J1939TpTxNSduRef](#page-90-2) 1 [\[ECUC\\_J1939Tp\\_00151\]](#page-90-3)

<span id="page-90-1"></span>**[ECUC\_J1939Tp\_00149] Definition of EcucIntegerParamDef J1939TpTxNSduId** d

<span id="page-90-0"></span>**Pre-compile time** X All Variants

00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00423,

SRS\_BSW\_00427, SRS\_BSW\_00433, SRS\_BSW\_00437

<span id="page-91-0"></span>**A Not Applicable Requirements**

dThese requirements are not applicable to this specification.c

**[SWS\_J1939Tp\_NA\_00001] Requirements Not Applicable to this Specification** *Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_-

92 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-92-0"></span>**B Change History of AUTOSAR Traceable Items**

links in the document.

none

none

**AUTOSAR Release R24-11**

<span id="page-92-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-92-3"></span>**B.1.2 Changed Specification Items in R24-11**

[\[SWS\\_J1939Tp\\_00041\]](#page-21-5) [\[SWS\\_J1939Tp\\_00116\]](#page-47-5)

<span id="page-92-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-92-1"></span>**B.1 Traceable Item History of this Document According to**

93 of 93 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer