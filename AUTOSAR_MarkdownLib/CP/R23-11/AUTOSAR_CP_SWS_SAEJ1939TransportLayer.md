• Changed document name to include

• Added information about automatic

handle IDs to configuration

• Fixed not applicable SWS items

• Improved structure of error sections

• Changed Document Status from Final to

• Replaced error descriptions with

• Changed header file structure

• Clarifications of timeouts

• Fixed reference to protocol type

• Harmonized [J1939TP\\_E\\_UNINIT](#page-33-0)

• Added references to ComMChannels to

**Document Title** Specification of a Transport Layer

**Document Change History**

"CP"

configuration

• No content changes

generated tables

published

5

1 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• No content changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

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

• Support for dynamic CAN IDs via

• TP API improvements and fixes

• Adapted to new BSW General

• Support for variable block size and retry

• NotifResultType replaced by

• Removed obsolete configuration

• Clarification on concurrent connections

• Support of link time configuration variant

4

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

MetaData

channel configuration

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

2 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• API changes: [CancelTransmit,](#page-39-0)

• Removed duplicate requirement

[\[SWS\\_J1939Tp\\_00125\]](#page-19-0) and [SWS\_J1939Tp\_00189]

• Fixed service API IDs

• Clarified requirements

J1939TP0099

[CancelReceive,](#page-40-0) and [ChangeParameter](#page-41-0) were changed to synchronous behavior

4

Administration • Initial release

3 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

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

5 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[7.1 Basic Principles of SAE J1939](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Basic Functionality of J1939Tp](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Initialization and Shutdown](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Communication with the Lower Layer](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 Transmission Confirmation](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.4.2 Reception Indication](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Internal Behavior](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1 Session Handling](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1.1 Close Transmission](#page-21-5) . . . . . . . . . . . . . . . . . . . . 22 [7.5.1.2 Abort Transmission](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.3 Close Reception](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.4 Abort Reception](#page-22-2) . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1.5 Abort CMDT Connection](#page-22-3) . . . . . . . . . . . . . . . . . 23 [7.5.2 N-SDU Reception](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.3 N-SDU Transmission](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5.4 Data Flow on the CAN Bus](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.5.4.1 Data Flow using Direct Transmission](#page-25-1) . . . . . . . . . . 26 [7.5.4.2 Data Flow using CMDT](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.5.4.3 Data Flow using BAM](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [7.5.5 N-SDU Buffer Management](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [7.5.6 Relationship between N-SDU and N-PDU in J1939Tp](#page-31-0) . . . . . 32 [7.5.7 Concurrent Connections](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.5.8 N-PDU Padding](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.5.9 Handling of Unexpected N-PDU Arrivals](#page-33-1) . . . . . . . . . . . . . 34 [7.6 Error Classification](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[3.1 Input Documents & Related Standards and Norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related Specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to Automotive Domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14

[5.1 File Structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code File Structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.2 Header File Structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.6.1 Development Errors](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6.2 Runtime Errors](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6.3 Transient Faults](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6.4 Production Errors](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6.5 Extended Production Errors](#page-34-3) . . . . . . . . . . . . . . . . . . . . 35

[8 API Specification](#page-35-0) 36

[9 Sequence Diagrams](#page-45-0) 46

[10 Configuration Specification](#page-51-0) 52

6 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[10.1 Containers and Configuration Parameters](#page-51-1) . . . . . . . . . . . . . . . . . 52 [10.1.1 J1939Tp](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.1.2 J1939TpGeneral](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.1.3 J1939TpConfiguration](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [10.1.4 J1939TpRxChannel](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.1.5 J1939TpRxCmNPdu](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.1.6 J1939TpRxDtNPdu](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.1.7 J1939TpRxPg](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.1.8 J1939TpRxDirectNPdu](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [10.1.9 J1939TpRxNSdu](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[9.1 Reception of Direct PG](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Reception via BAM](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Reception via CMDT](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [9.4 Transmission of Direct PG](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.5 Transmission via BAM](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.6 Transmission via CMDT](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.7 Handling of Retry during CMDT Transmission](#page-49-0) . . . . . . . . . . . . . . . 50

[8.1 API Parameter Checking](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2 Imported Types](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3 Type Definitions](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4 Function Definitions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.1 J1939Tp\\_Init](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.2 J1939Tp\\_Shutdown](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4.3 J1939Tp\\_GetVersionInfo](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [8.4.4 J1939Tp\\_Transmit](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.4.5 J1939Tp\\_CancelTransmit](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [8.4.6 J1939Tp\\_CancelReceive](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [8.4.7 J1939Tp\\_ChangeParameter](#page-41-1) . . . . . . . . . . . . . . . . . . . 42 [8.5 Callback Notifications](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5.1 J1939Tp\\_RxIndication](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.5.2 J1939Tp\\_TxConfirmation](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.6 Scheduled Functions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.1 J1939Tp\\_MainFunction](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44 [8.7 Expected Interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7.1 Mandatory Interfaces](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7.2 Optional Interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45

[10.1.10 J1939TpTxFcNPdu](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.1.11 J1939TpTxChannel](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [10.1.12 J1939TpRxFcNPdu](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.1.13 J1939TpTxCmNPdu](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.14 J1939TpTxDtNPdu](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.1.15 J1939TpTxPg](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.16 J1939TpTxDirectNPdu](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.17 J1939TpTxNSdu](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 80

[A Not Applicable Requirements](#page-81-0) 82

7 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

[Transport Layer](#page-9-3) module are used synonymously in this document.

and transport layer, which includes two [transport protocol](#page-9-5) variants:

[CMDT](#page-9-8) ([Connection Mode Data Transfer](#page-9-9)) for point-to-point connections.

[BAM](#page-9-6) ([Broadcast Announce Message](#page-9-7)) for broadcast messages, and

also the original [\[2,](#page-11-3) SAE J1939-21] specification document.

shown in the following figure:

[Interface](#page-9-11).

This specification describes the functionality, the API, and the configuration of the AUTOSAR [Basic Software](#page-9-1) module [J1939Tp](#page-9-2), which implements a transport layer for AUTOSAR which is compatible to [\[1,](#page-11-2) SAE J1939]. The terms [J1939Tp](#page-9-2) and [J1939](#page-9-3)

SAE J1939 has a broad acceptance in the truck domain, and consists of several documents describing the layers of the communication protocol from the physical layer to [diagnostics](#page-9-4) and the application layer. [\[2,](#page-11-3) SAE J1939-21] describes the data link

This specification defines how the [transport protocol](#page-9-5) of [\[2,](#page-11-3) SAE J1939-21] can be implemented in the AUTOSAR architecture. It only describes those parts of the implementation that are relevant to the AUTOSAR architecture. Protocol specific details like exact timings are not part of this specification. Therefore, to be able to implement the [J1939 Transport Layer](#page-9-3) module, the reader of this specification needs to read

The module [J1939Tp](#page-9-2) interfaces to the [PDU Router](#page-9-10) and the [CAN Interface](#page-9-11), as

**Figure 1.1: AUTOSAR Communication Stack**

The purpose of [J1939Tp](#page-9-2) is to segment and reassemble J1939 [PGNs](#page-10-0) (N-SDUs) that are longer than 8 bytes. The segmented messages are sent and received via the [CAN](#page-9-11)

8 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

The [PDU Router](#page-9-10) ([PduR](#page-9-12)) deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols (e.g. CAN or J1939, segmented via transport layer or directly). At run-time, the [PduR](#page-9-12) decides where to route I-PDUs based on the I-PDU (L-SDU or N-SDU) identifier. In the same way, the [CanIf](#page-9-13) uses the L-SDU (I-PDU or N-PDU) identifier to decide whether a received message must be processed by one of

[J1939Tp](#page-9-2) supports fixed and variable size N-SDUs (I-PDUs) with more than 8 bytes. I-PDUs that do not exceed 8 bytes are exchanged directly between [PduR](#page-9-12) and [CanIf](#page-9-13).

Fixed size N-SDUs are always segmented by the [J1939Tp](#page-9-2), while variable size N-SDUs are only segmented when they exceed 8 bytes. [J1939Tp](#page-9-2) forwards variable size N-SDUs with an actual size of 8bytes or less and a configured maximum size of more than 8 bytes directly to the [CanIf](#page-9-13). The [transport protocol](#page-9-5) variant ([BAM](#page-9-6) or [CMDT](#page-9-8)) is chosen based on received N-PDUs when a large N-SDU is received, and on the

[J1939Tp](#page-9-2) supports handling of N-PDUs and N-SDUs with variable [SA](#page-10-1), [DA](#page-9-14), and Priority. In this case, the N-PDUs and N-SDUs will contain parts of the CAN ID in the MetaData.

9 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

the available transport layer modules or may be forwarded directly to the [PduR](#page-9-12).

configuration and the actual DA when a large N-SDU is transmitted.

• Segmentation and direct transmission of data in transmit direction

• Reassembling and direct reception of data in receive direction

• Detection of errors during segmentation or reassembly

In summary, [J1939Tp](#page-9-2) provides the following functionality:

• Control of data flow

• Timeout supervision

<span id="page-9-0"></span>**2 Glossary, Acronyms, and Abbreviations**

identified by the [SPN](#page-10-2).

<span id="page-9-34"></span><span id="page-9-31"></span><span id="page-9-29"></span><span id="page-9-20"></span><span id="page-9-11"></span><span id="page-9-9"></span><span id="page-9-1"></span>[transport protocol](#page-9-5)

<span id="page-9-24"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-10-0)

MetaDataItem A single item of [meta data](#page-9-18) of defined type and size

N-SDU of [J1939Tp](#page-9-2)

<span id="page-9-23"></span>EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-10-0)

<span id="page-9-22"></span>PDU2 J1939 PDU Type 2, this kind of [PG](#page-9-19) can only be sent as broadcast

<span id="page-9-35"></span><span id="page-9-18"></span><span id="page-9-17"></span><span id="page-9-10"></span><span id="page-9-3"></span>layout ([PDU1](#page-9-21)/[PDU2](#page-9-22)) of the [PGN](#page-10-0)

<span id="page-9-36"></span>cannot have a [destination address](#page-9-20)

Glossary].

Glossary Term Explanation

Acronym / Abbreviation Description

<span id="page-9-27"></span><span id="page-9-13"></span>CanIf CAN Interface CanTp CAN Transport Layer

<span id="page-9-33"></span>BSW Basic Software (module)

<span id="page-9-32"></span>EcuM ECU State Manager

<span id="page-9-12"></span>PduR PDU Router

<span id="page-9-28"></span>FrTp FlexRay Transport Layer

The glossary below includes terms and acronyms and abbreviations relevant to the [SAE J1939 Transport Layer](#page-9-3) module that are not included in the [\[3,](#page-11-4) AUTOSAR

Address Claiming Address Claiming forms the network management of SAE J1939 defined in the standard

<span id="page-9-16"></span>Parameter A parameter is a signal of the SAE J1939 application layer. Parameters are uniquely

<span id="page-9-15"></span>Parameter Group A Parameter Group is a message of the SAE J1939 application layer. Each Parameter

<span id="page-9-4"></span>SAE J1939 Diagnostics The SAE J1939 diagnostic layer is defined in the standard document [\[5,](#page-11-6) SAE J1939-73].

<span id="page-9-5"></span>extended to support OBD for emission relevant values. SAE J1939 Transport Protocol The SAE J1939 transport protocol is used for the segmented transmission of messages

<span id="page-9-6"></span>BAM Broadcast Announce Message, broadcast variant of [SAE J1939 transport protocol](#page-9-5)

<span id="page-9-8"></span>CMDT Connection Mode Data Transfer, a.k.a. [RTS](#page-10-3)/[CTS](#page-10-4), peer-to-peer variant of [SAE J1939](#page-9-5)

<span id="page-9-37"></span><span id="page-9-2"></span>J1939Tp SAE J1939 Transport Layer, implementing the [SAE J1939 Transport Protocol](#page-9-5) MetaData Meta data transferred alongside a PDU, consisting of a set of [meta data items](#page-9-17)

<span id="page-9-21"></span>PDU1 J1939 PDU Type 1, this kind of [PG](#page-9-19) can be sent to a specific [destination address](#page-9-20)

<span id="page-9-25"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-10-0) which identifies the [PG](#page-9-19) and determines the

<span id="page-9-26"></span>PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-10-0) which further identifies [PDU2](#page-9-22) [PG](#page-9-19) which do

<span id="page-9-19"></span>PG [Parameter Group](#page-9-15), SAE J1939 term for a specific message layout, corresponds to an

5

10 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-9-30"></span><span id="page-9-14"></span>DA Destination Address, part of the 29 bit identifier of SAE J1939 messages DET Default Error Tracer, supports development and runtime error reporting

<span id="page-9-7"></span>standard document ([\[2,](#page-11-3) SAE J1939-21]).

on the exchange of AddressClaimed messages ([PGN](#page-10-0) = 0x0EE00).

document [\[4,](#page-11-5) SAE J1939-81]. Address claiming assigns a temporary 8-bit identifier to each ECU connected to one J1939 network. Within this network, the 8-bit identifier is unique. The 8-bit identifier is used as source and target address of [Parameter Groups](#page-9-15) (messages) transferred via the J1939 network. The address claiming procedure is based

Group contains several [Parameters](#page-9-16) (signals), and is uniquely identified by the [PGN](#page-10-0).

with more than 8 bytes of data. The transport protocol is defined in the network layer

The J1939 diagnostics is functionally similar to the UDS diagnostics, and has recently been

4

<span id="page-10-10"></span><span id="page-10-7"></span>messages and in the 29bit CAN identifier of SAE J1939 messages.

<span id="page-10-9"></span>J1939 [Parameter Group](#page-9-15) that is contained in the payload of many J1939 protocol

<span id="page-10-0"></span>PGN Parameter Group Number, unique identifier (18 bits: [EDP](#page-9-23), [DP](#page-9-24), [PDUF](#page-9-25), [PDUS](#page-9-26)) of an SAE

<span id="page-10-11"></span><span id="page-10-6"></span>TP.CM Connection Management message ([PGN](#page-10-0) = 0x0EC00) used by [SAE J1939 transport](#page-9-5) [protocol](#page-9-5), corresponds to an N-PDU of [J1939Tp](#page-9-2) TP.CM\_BAM [Broadcast Announce Message](#page-9-7), variant of [TP.CM](#page-10-6) that initiates a [BAM](#page-9-6) transmission TP.CM\_CTS [Connection Mode](#page-9-9) Clear To Send, variant of [TP.CM](#page-10-6) that is used for handshake during

<span id="page-10-12"></span><span id="page-10-4"></span>TP.CM\_EndOfMsgAck End Of Message Acknowledge, variant of [TP.CM](#page-10-6) that acknowledges correct reception of a

<span id="page-10-3"></span>TP.CM\_RTS [Connection Mode](#page-9-9) Request To Send, variant of [TP.CM](#page-10-6) that initiates a [CMDT](#page-9-8) transmission

<span id="page-10-14"></span>TP.DT Data Transfer message ([PGN](#page-10-0) = 0x0EB00) used by [SAE J1939 transport protocol](#page-9-5),

11 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-10-1"></span>SA Source Address, part of the 29 bit identifier of SAE J1939 messages

<span id="page-10-16"></span><span id="page-10-2"></span>SNA Signal Not Available, all bits set to 1 in SAE J1939 [PGs](#page-9-19)/[Parameters](#page-9-16) SPN Suspect Parameter Number, unique identifier of an SAE J1939 [Parameter](#page-9-16)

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

<span id="page-11-13"></span>[12] Specification of CAN Interface

<span id="page-11-9"></span>[8] Specification of Default Error Tracer

<span id="page-11-10"></span>[9] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-11-15"></span>[14] Requirements on BSW Modules for SAE J1939

<span id="page-11-16"></span>[15] General Requirements on Basic Software Modules

<span id="page-11-14"></span>[13] Specification of CAN Transport Layer

AUTOSAR\_CP\_SRS\_SAEJ1939

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_TPS\_ECUConfiguration

12 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-11-17"></span>[16] List of Basic Software Modules

<span id="page-11-19"></span>[18] Specification of ECU Configuration

<span id="page-11-18"></span>[17] System Template

<span id="page-11-6"></span><span id="page-11-5"></span>[4] SAE J1939-81 Network Management

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-7"></span>[5] SAE J1939-73 Application Layer – Diagnostics

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

[6] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-4"></span>[3] Glossary

<span id="page-11-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-11-3"></span><span id="page-11-2"></span>[1] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

AUTOSAR provides a General Specification on [Basic Software](#page-9-1) modules [\[6,](#page-11-7) SWS

Thus, the specification [\[6,](#page-11-7) SWS BSW General] shall be considered as additional and

13 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

BSW General], which is also valid for [SAE J1939 Transport Layer](#page-9-3).

required specification for [SAE J1939 Transport Layer](#page-9-3).

<span id="page-12-0"></span>**3.2 Related Specification**

<span id="page-13-0"></span>**4 Constraints and Assumptions**

needed for time triggered bus architectures.

signed to operate in a J1939 network.

<span id="page-13-2"></span>**4.2 Applicability to Automotive Domains**

The AUTOSAR architecture contains several communication system specific transport layers ([J1939Tp](#page-9-2), [CanTp](#page-9-27), [FrTp](#page-9-28), etc.). All of these modules need to have identical APIs, with the exception of API functions for which the [PduR](#page-9-12) has separate configuration

The [J1939Tp](#page-9-2) module does not implement the TriggerTransmit API, because it is only

The [J1939 Transport Layer](#page-9-3) supports the implementation of ECUs that are de-

14 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-13-1"></span>**4.1 Limitations**

abilities.

<span id="page-14-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Transport Layer](#page-9-3).

[\[13,](#page-11-14) SWS CAN Transport Layer]).

bytes of data.

[PduR](#page-9-12) and [CanIf](#page-9-13).

<span id="page-14-1"></span>**5.1 File Structure**

code, source code (generated or static), or both.

The [\[7,](#page-11-8) EXP Layered Software Architecture] shows an overview of the neighboring

Besides the standard modules [Default Error Tracer](#page-9-29) ([DET](#page-9-30), [\[8,](#page-11-9) SWS Default Error Tracer]), [ECU State Manager](#page-9-31) ([EcuM](#page-9-32), [\[9,](#page-11-10) SWS ECU State Manager]), and [Ba](#page-10-7)[sic Software Scheduler](#page-10-7) ([SchM](#page-10-8), [\[10,](#page-11-11) SWS RTE]), which have interfaces to all [BSW](#page-9-33) modules, [J1939Tp](#page-9-2) only interacts with the [PDU Router](#page-9-10) ([PduR](#page-9-12), [\[11,](#page-11-12) SWS PDU Router]) and the [CAN Interface](#page-9-11) ([CanIf](#page-9-13), [\[12,](#page-11-13) SWS CAN Interface]). The interfaces of [J1939Tp](#page-9-2) are similar to the interfaces of [CAN Transport Layer](#page-9-34) ([CanTp](#page-9-27),

The figure below shows the interactions between [J1939Tp](#page-9-2), [PduR](#page-9-12), and [CanIf](#page-9-13).

**Figure 5.1: J1939 Transport Layer interactions**

The [J1939Tp](#page-9-2)'s upper interface offers the [PduR](#page-9-12) module access to transmitted and received N-SDUs corresponding to J1939 [PGs](#page-9-19) with a maximum length of more than 8

J1939 [PGs](#page-9-19) with a maximum length of 8 bytes or less are exchanged directly between

AUTOSAR specifies that an ECU can be created from modules provided as object

15 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Depending on the configurability requirements of the OEM,

The file hierarchy defined in this section allows the separation of platform, compiler, and implementation specific definitions and declarations from general definitions, as

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[6,](#page-11-7) SWS BSW

**[SWS\_J1939Tp\_00007]** dInternally used data types and functions shall be defined

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[6,](#page-11-7) SWS BSW

16 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

This prevents visibility of these symbols outside of the [J1939Tp](#page-9-2) module.

suppliers may deliver the [J1939Tp](#page-9-2) module as object code or source code.

well as the separation of source code and configuration.

<span id="page-15-0"></span>**5.1.1 Code File Structure**

<span id="page-15-1"></span>**5.1.2 Header File Structure**

locally in the implementation source files.c*()*

General].

General].

[\[SWS\\_J1939Tp\\_00087\]](#page-36-2)

[\[SWS\\_J1939Tp\\_00084\]](#page-51-2)

[\[SWS\\_J1939Tp\\_00125\]](#page-19-0)

[\[SWS\\_J1939Tp\\_00188\]](#page-35-4)

[\[SWS\\_J1939Tp\\_00093\]](#page-37-1)

[\[SWS\\_J1939Tp\\_00096\]](#page-38-2)

[\[SWS\\_J1939Tp\\_00087\]](#page-36-2)

[\[SWS\\_J1939Tp\\_00104\]](#page-43-4)

[\[SWS\\_J1939Tp\\_00187\]](#page-37-2)

[\[SWS\\_J1939Tp\\_00187\]](#page-37-2)

[\[SWS\\_J1939Tp\\_00023\]](#page-20-2)

[\[SWS\\_J1939Tp\\_00110\]](#page-42-1) [\[SWS\\_J1939Tp\\_00114\]](#page-42-2)

[\[SWS\\_J1939Tp\\_00108\]](#page-41-4) [\[SWS\\_J1939Tp\\_00112\]](#page-42-3)

[\[SWS\\_J1939Tp\\_00108\]](#page-41-4) [\[SWS\\_J1939Tp\\_00112\]](#page-42-3)

The following tables reference the requirements specified in [\[14,](#page-11-15) SRS SAE J1939] (Requirements on [BSW](#page-9-33) Modules for SAE J1939) and [\[15,](#page-11-16) SRS BSW General] and links

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

Modules shall check passed API

<span id="page-16-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_J1939Tp\\_00115\]](#page-33-4)

specified if it is called from interrupt

<span id="page-16-2"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_J1939Tp\\_00019\]](#page-20-1)

<span id="page-16-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_J1939Tp\\_00115\]](#page-33-4)

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-16-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_J1939Tp\\_00115\]](#page-33-4)

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

5

17 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-16-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-16"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-16-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-16-13"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-16-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-16-14"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

possible

<span id="page-16-15"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-16-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-16-10"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-16-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-3"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

have parameters

context or not

plausibility checks

pre-compile-time

parameters for validity

<span id="page-16-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

to the fulfillment of these.

[\[SWS\\_J1939Tp\\_00089\]](#page-38-3)

[\[SWS\\_J1939Tp\\_00187\]](#page-37-2)

[\[SWS\\_J1939Tp\\_00187\]](#page-37-2)

[\[SWS\\_J1939Tp\\_00023\]](#page-20-2)

[\[SWS\\_J1939Tp\\_00125\]](#page-19-0)

[\[SWS\\_J1939Tp\\_00024\]](#page-36-3)

[\[SWS\\_J1939Tp\\_00023\]](#page-20-2)

[\[SWS\\_J1939Tp\\_00155\]](#page-19-2)

[\[SWS\\_J1939Tp\\_00155\]](#page-19-2)

[\[SWS\\_J1939Tp\\_00123\]](#page-28-0)

[\[SWS\\_J1939Tp\\_00068\]](#page-32-2)

[\[SWS\\_J1939Tp\\_00062\]](#page-32-3)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-3)

[\[SWS\\_J1939Tp\\_00157\]](#page-21-6)

[\[SWS\\_J1939Tp\\_00019\]](#page-20-1) [\[SWS\\_J1939Tp\\_00115\]](#page-33-4)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-3) [\[SWS\\_J1939Tp\\_00121\]](#page-29-1)

[\[SWS\\_J1939Tp\\_00018\]](#page-19-3) [\[SWS\\_J1939Tp\\_00064\]](#page-33-5)

4

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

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

**Table 6.1: RequirementsTracing**

18 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939 specifications

shall handle unexpected PDUs according to the SAE J1939

shall be configurable to support only transport protocol variant BAM

<span id="page-17-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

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

implementation

This chapter describes the functionality of the [SAE J1939 Transport Layer](#page-9-3). It explains the services provided to the upper and lower layers and the internal behavior

The SAE J1939 standard defines a set of [Parameter Groups](#page-9-15) ([PGs](#page-9-19)), each containing signals with defined content and semantics. The following information is provided for

• [Parameter Group Number](#page-10-9) ([PGN](#page-10-0)): 18 bit value containing the following fields:

[PGNs](#page-10-0) with [PDU Format](#page-9-35) < 240 ([PDU1](#page-9-21) format) identify point-to-point messages, while [PGNs](#page-10-0) with [PDU Format](#page-9-35) >= 240 ([PDU2](#page-9-22) format) identify broadcast messages. The [PDU](#page-9-36) [Specific](#page-9-36) field is only relevant for broadcast messages ([PDU2](#page-9-22) format); it is always

J1939 uses 29-bit CAN identifiers to identify each message. The CAN identifier contains a 3-bit-priority, the [PGN](#page-10-0), the [Source Address](#page-10-10) ([SA](#page-10-1)), and the [Destination Ad-](#page-9-20)

Usually, an ECU has just one node address, which is used as [DA](#page-9-14) in received messages and as [SA](#page-10-1) in transmitted messages. However, a single ECU can also implement several different J1939 nodes at once, each with its own node address. In this case, the ECU accepts any of these node addresses as [DA](#page-9-14) and sends with any of the defined node

The [SAE J1939 Transport Layer](#page-9-3) uses two special point-to-point messages identified by [PGNs](#page-10-0) of [PDU1](#page-9-21) format to transport segmented messages, both with a fixed length of 8 bytes. These messages are called transport frames in the context of this

[TP.CM](#page-10-6) is used for connection management. The first byte of the payload identifies its

19 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• Payload length type: maximal number of bytes, fixed or variable size.

**–** 2 bit data page information ([EDP](#page-9-23) and [DP](#page-9-24))

<span id="page-18-0"></span>**7 Functional Specification**

<span id="page-18-1"></span>**7.1 Basic Principles of SAE J1939**

**–** 8 bit [PDU Format](#page-9-35) ([PDUF](#page-9-25))

**–** 8 bit [PDU Specific](#page-9-36) ([PDUS](#page-9-26))

zero for point-to-point messages ([PDU1](#page-9-21) format).

[dress](#page-9-20) ([DA](#page-9-14), only for point-to-point messages).

role, which may be one of the following:

[TP.CM\\_BAM](#page-10-11) is used to initiate a [BAM](#page-9-6) transfer.

[TP.CM\\_RTS](#page-10-3) is transmitted to initiate a [CMDT](#page-9-8) transfer.

[TP.CM\\_CTS](#page-10-4) is used for flow control during a [CMDT](#page-9-8) transfer.

of [J1939Tp](#page-9-2).

each [PG](#page-9-19):

addresses as [SA](#page-10-1).

document.

[TP.CM\\_EndOfMsgAck](#page-10-12) indicates the end of a [CMDT](#page-9-8) transfer.

[BAM](#page-9-6) and [CMDT](#page-9-8) transfers.

neighboring modules.

being fixed or variable.

frames as specified in [\[2,](#page-11-3) SAE J1939-21].

*[00022,](#page-17-0) [SRS\\_J1939\\_00023,](#page-17-1) [SRS\\_J1939\\_00040\)](#page-17-2)*

<span id="page-19-1"></span>**7.2 Basic Functionality of J1939Tp**

See [Figure](#page-20-3) [7.1](#page-20-3) for the [J1939Tp](#page-9-2) module states.

[PDU Router](#page-9-10) to [CAN Interface](#page-9-11) would be possible.

• [BAM](#page-9-6) for broadcast transmission

• [CMDT](#page-9-8) for point-to-point transmission

c*[\(SRS\\_J1939\\_00019,](#page-17-3) [SRS\\_J1939\\_00020\)](#page-17-4)*

[CMDT](#page-9-8).c*[\(SRS\\_BSW\\_00171,](#page-16-1) [SRS\\_J1939\\_00001\)](#page-17-5)*

[TP.Conn\\_Abort](#page-10-13) indicates an error and terminates the [CMDT](#page-9-8) transfer.

transport frames is always set to 0xFF to create a broadcast connection.

modify its current module state but shall simply report the error event.c*()*

[TP.DT](#page-10-14) contains a sequence number in the first byte and 7 bytes of data, used for both

A single [TP.CM](#page-10-6) or [TP.DT](#page-10-14) frame, identified by a certain CAN Identifier, is used for different [PGs](#page-9-19). The [PGN](#page-10-0) of the transported [PG](#page-9-19) is contained in the payload of the [TP.CM](#page-10-6)

The [destination address](#page-9-20) ([DA](#page-9-14)) of [CMDT](#page-9-8) related transport frames contains a valid node address and thus allows a point-to-point connection, while the [DA](#page-9-14) of [BAM](#page-9-6) related

<span id="page-19-3"></span>**[SWS\_J1939Tp\_00018]** dThe [J1939Tp](#page-9-2) module shall follow the recommendations of [\[2,](#page-11-3) SAE J1939-21] if they are not explicitly excluded in this document.c*[\(SRS\\_J1939\\_-](#page-17-0)*

This section describes aspects of the functionality of [J1939Tp](#page-9-2) that are not related to

**[SWS\_J1939Tp\_00071]** dOn errors and exceptions, the [J1939Tp](#page-9-2) module shall not

To assure a unique [PDU Router](#page-9-10) handling of all J1939 [PGs](#page-9-19) which is independent of the Payload Length type (variable or fixed), the [J1939Tp](#page-9-2) is used for the transmission of all [Parameter Groups](#page-9-15) that are longer than 8 Bytes, independent of their length

This means that [PGs](#page-9-19) with variable length that have a configured maximum size of more than 8 bytes but do not exceed 8 bytes at run-time shall be transported using [J1939Tp](#page-9-2) even though no segmentation is necessary and a direct transmission from

<span id="page-19-2"></span>**[SWS\_J1939Tp\_00155]** dThe [J1939 Transport Layer](#page-9-3) shall implement the follow-

<span id="page-19-0"></span>**[SWS\_J1939Tp\_00125]** dThe [J1939 Transport Layer](#page-9-3) shall be configurable to either use both [BAM](#page-9-6) and [CMDT](#page-9-8) [transport protocol](#page-9-5) variants, or only [BAM](#page-9-6), or only

20 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

ing two [J1939 transport protocol](#page-9-5) variants defined in [\[2,](#page-11-3) SAE J1939-21]:

**[SWS\_J1939Tp\_00198]** dThe [J1939 Transport Layer](#page-9-3) shall use [meta data](#page-9-17) [items](#page-9-17) of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8 of

**[SWS\_J1939Tp\_00231]** dThe [J1939 Transport Layer](#page-9-3) module shall support several connections for the same [PGN](#page-10-0) in parallel as long as they can be received or trans-

**[SWS\_J1939Tp\_00233]** dIf several receiving connections are configured with identical [PGNs](#page-10-0) and matching channel parameters, the [J1939Tp](#page-9-2) shall allocate an arbitrary free

Note: This scenario is typically only useful if all of these similar connections are con-

The following figure summarizes all the requirements concerning initialization and shut

**Figure 7.1: J1939 Transport Layer life cycle**

<span id="page-20-1"></span>**[SWS\_J1939Tp\_00019]** dThe [J1939Tp](#page-9-2) module shall have two global states,

**[SWS\_J1939Tp\_00020]** dThe [J1939Tp](#page-9-2) module shall be in the J1939TP\_OFF state

In the state J1939TP\_OFF, the [J1939Tp](#page-9-2) allows for an update of the post build config-

<span id="page-20-2"></span>**[SWS\_J1939Tp\_00023]** dThe [J1939Tp](#page-9-2) module shall perform segmentation and reassembly tasks only when the [J1939Tp](#page-9-2) is in the J1939TP\_ON state.c*[\(SRS\\_BSW\\_-](#page-16-3)*

**[SWS\_J1939Tp\_00076]** dThe global state (see [\[SWS\\_J1939Tp\\_00019\]](#page-20-1)) shall be used

21 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

to check if the module has been initialized before calling an API.c*()*

EcuM: J1939Tp\_Shutdown

PowerDown

PowerDown

J1939Tp\_OFF

<span id="page-20-3"></span>J1939Tp\_ON

J1939TP\_ON and J1939TP\_OFF.c*[\(SRS\\_BSW\\_00335,](#page-16-2) [SRS\\_BSW\\_00441\)](#page-17-6)*

all N-SDUs, and [meta data items](#page-9-17) of type CAN\_ID\_32 for all N-PDUs.c*()*

For the definition of connections see [subsection](#page-32-0) [7.5.7.](#page-32-0)

figured to end up at the same upper layer module.

PowerUp

*[00406,](#page-16-3) [SRS\\_BSW\\_00450,](#page-17-7) [SRS\\_J1939\\_00011\)](#page-17-8)*

EcuM: J1939Tp\_Init (without error)

connection with matching parameters.c*()*

<span id="page-20-0"></span>**7.3 Initialization and Shutdown**

Initial

mitted independently.c*()*

down:

after power up.c*()*

uration.

<span id="page-21-0"></span>**7.4 Communication with the Lower Layer**

[J1939Tp](#page-9-2).c*[\(SRS\\_J1939\\_00042\)](#page-17-9)*

<span id="page-21-1"></span>**7.4.1 Transmission Confirmation**

in this case.

<span id="page-21-2"></span>**7.4.2 Reception Indication**

context if configured so).

<span id="page-21-3"></span>**7.5 Internal Behavior**

<span id="page-21-4"></span>**7.5.1 Session Handling**

<span id="page-21-5"></span>**7.5.1.1 Close Transmission**

transfer is successfully processed.c*()*

<span id="page-21-6"></span>**[SWS\_J1939Tp\_00157]** dAll service interfaces provided to the lower layer shall be independent of the internal communication configuration and implementation of the

**[SWS\_J1939Tp\_00041]** d[J1939Tp](#page-9-2) shall send the transport frames [TP.CM](#page-10-6) and [TP.DT](#page-10-14)

The transmission confirmation [J1939Tp\\_TxConfirmation\(\)](#page-42-4) is called by [CanIf](#page-9-13) to

**[SWS\_J1939Tp\_00035]** dWhen [J1939Tp\\_TxConfirmation\(\)](#page-42-4) is called with [re](#page-42-5)[sult](#page-42-5) E\_NOT\_OK, the [J1939Tp](#page-9-2) module shall abort the corresponding session.c*()*

For transmitting sessions, the session abort is defined in [\[SWS\\_J1939Tp\\_00032\]](#page-22-5), while [\[SWS\\_J1939Tp\\_00031\]](#page-22-6) defines the behavior in case of a receiving session. The [J1939Tp](#page-9-2) shall not try to send an abort frame (as defined by [\[SWS\\_J1939Tp\\_00097\]](#page-22-7))

The [J1939Tp](#page-9-2) module shall provide a [J1939Tp\\_RxIndication\(\)](#page-41-5) API to allow the [CanIf](#page-9-13) to notify that a new N-PDU has been received (see [\[SWS\\_J1939Tp\\_00108\]](#page-41-4)).

[CanIf](#page-9-13) shall perform the Reception Indication according to its configuration (i.e. in ISR

<span id="page-21-7"></span>**[SWS\_J1939Tp\_00119]** dWhen the transport transmission session is successfully completed, the [J1939Tp](#page-9-2) module shall call a notification service of the upper layer, PduR\_J1939TpTxConfirmation(), with the result E\_OK, to notify that the N-SDU

22 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

and direct frames using the service function CanIf\_Transmit().c*()*

notify [J1939Tp](#page-9-2) of successful or failed transmission of an N-PDU.

<span id="page-22-5"></span>**[SWS\_J1939Tp\_00032]** dAn Abort Transmission feature shall indicate the upper layer that the transmission of a given N-SDU has been aborted. It uses the callback function

**[SWS\_J1939Tp\_00118]** dA close connection feature shall indicate the upper layer that the transport reception session is completed. It uses the PduR\_J1939TpRxIndication() with E\_OK to indicate that the N-SDU reception is

<span id="page-22-6"></span>**[SWS\_J1939Tp\_00031]** dAn Abort Reception feature shall indicate the upper layer that the reception of a given N-SDU has been aborted. It uses the

<span id="page-22-7"></span>**[SWS\_J1939Tp\_00097]** dAn Abort [CMDT](#page-9-8) Connection feature shall indicate to the other ECU participating in the concerned connection that the current [CMDT](#page-9-8) session (transmission or reception) cannot be completed successfully. A [TP.Conn\\_Abort](#page-10-13) abort message shall be transmitted to the other ECU via CAN as specified by [\[2,](#page-11-3) SAE J1939-

Sending a [TP.Conn\\_Abort](#page-10-13) is necessary every time an error happens after [TP.CM\\_-](#page-10-4) [CTS](#page-10-4) has been successfully sent or received, and is advisable already after transmission or reception of [TP.CM\\_RTS](#page-10-3). The connection abort reason of the [TP.Conn\\_Abort](#page-10-13) shall

Reception of an N-SDU is always initiated by the reception of a [TP.CM](#page-10-6) message. In

<span id="page-22-8"></span>**[SWS\_J1939Tp\_00043]** dDepending on the control byte of the initializing [TP.CM](#page-10-6) frame ([TP.CM\\_BAM](#page-10-11) or [TP.CM\\_RTS](#page-10-3)), the [J1939Tp](#page-9-2) module shall use the variant [BAM](#page-9-6) or [CMDT](#page-9-8)

<span id="page-22-9"></span>**[SWS\_J1939Tp\_00038]** dWhen receiving an N-PDU containing a [TP.CM\\_-](#page-10-11) [BAM](#page-10-11) or a [TP.CM\\_RTS](#page-10-3) the [J1939Tp](#page-9-2) module shall first notify the upper

23 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

case of [CMDT](#page-9-8), this is a [TP.CM\\_RTS](#page-10-3), in case of [BAM](#page-9-6) a [TP.CM\\_BAM](#page-10-11).

of the [J1939 transport protocol](#page-9-5) to handle the data reception.c*()*

PduR\_J1939TpTxConfirmation() with E\_NOT\_OK.c*()*

PduR\_J1939TpRxIndication() with state E\_NOT\_OK.c*()*

<span id="page-22-0"></span>**7.5.1.2 Abort Transmission**

<span id="page-22-1"></span>**7.5.1.3 Close Reception**

successfully processed.c*()*

<span id="page-22-2"></span>**7.5.1.4 Abort Reception**

21].c*()*

<span id="page-22-3"></span>**7.5.1.5 Abort CMDT Connection**

be set according to [\[2,](#page-11-3) SAE J1939-21].

<span id="page-22-4"></span>**7.5.2 N-SDU Reception**

layer ([PDU Router](#page-9-10)) before processing the frame reassembly. It uses the

PduR\_J1939TpStartOfReception() function with the following parameters:

• depending on the configured [meta data items](#page-9-17): the [SA](#page-10-1), [DA](#page-9-14) and Priority,

• a pointer to a location where the upper layer stores its currently available buffer

**[SWS\_J1939Tp\_00162]** dAfter the reception of an N-PDU containing a [TP.DT](#page-10-14) frame, the function PduR\_J1939TpCopyRxData() shall be called with the following param-

• a pointer to a location where the upper layer stores its currently available buffer

**[SWS\_J1939Tp\_00173]** dThe [J1939Tp](#page-9-2) module shall abort the reception silently if any

• The PduR\_J1939TpStartOfReception() function returns

• the protocol chosen in [\[SWS\\_J1939Tp\\_00043\]](#page-22-8) does not match the transport protocol configured for the transported [PGN](#page-10-0) (see [J1939TpRxProtocolType](#page-62-0)) or

• the [SA](#page-10-1)/[DA](#page-9-14) of N-PDUs with [MetaData](#page-9-37) do not match the configured [SA](#page-10-1)/[DA](#page-9-14) (see

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7), and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support another).c

**[SWS\_J1939Tp\_00040]** dThe [J1939Tp](#page-9-2) module shall abort the reception like indicated

• the PduR\_J1939TpCopyRxData() function returns BUFREQ\_E\_NOT\_OK, or

24 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• The value returned by PduR\_J1939TpStartOfReception() via bufferSizePtr is smaller than the total data length of the N-SDU when received via the direct

• the Identifier of the corresponding N-SDU,

• the total Data Length (after reassembly) and

• the Identifier of the corresponding N-SDU,

BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL or

In case of a [BAM](#page-9-6) connection, no further activity is required.

in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6) if any of the following conditions occurs:

• PduInfoPtr with max. 7 bytes of data,

of the following conditions occurs:

[J1939TpRxSa](#page-63-0)/[J1939TpRxDa](#page-61-0)).

size.

size.

c*()*

eters:

c*()*

*()*

N-PDU,

• the [J1939Tp\\_CancelReceive\(\)](#page-40-0) function is called.

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7), and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support another) after the call to PduR\_J1939TpStartOfReception(), and to 2 (System resources were needed for another task so this connection managed session was terminated) in

The upper layer ([PDU Router](#page-9-10)) asks for the transmission of an N-SDU by calling [J1939Tp\\_Transmit\(\)](#page-38-4). The parameters of [J1939Tp\\_Transmit\(\)](#page-38-4) describe the Identifier of the N-SDU (NSduId) and a reference to a PduInfoType that indicates the full length of the N-SDU to transmit (full Tx N-SDU data length) and a pointer to the payload N-SDU, which may contain [MetaData](#page-9-37) with [SA](#page-10-1), [DA](#page-9-14) and Priority depending on

**[SWS\_J1939Tp\_00039]** dWhen configured, the [transport protocol](#page-9-5) variant [\(](#page-9-6) [BAM](#page-9-6)/[CMDT](#page-9-8), see [J1939TpTxProtocolType](#page-72-0)) and the [SA](#page-10-1)/[DA](#page-9-14) (see [J1939TpTxSa](#page-73-0)[/](#page-71-0) [J1939TpTxDa](#page-71-0)) shall be used for transmission. For N-SDUs with [MetaData](#page-9-37), these parameters are optional. If [SA](#page-10-1) or [DA](#page-9-14) is not configured, the value provided via the [MetaData](#page-9-37) shall be used. If the [transport protocol](#page-9-5) is not configured, it shall be

**[SWS\_J1939Tp\_00045]** dThe function [J1939Tp\\_Transmit\(\)](#page-38-4) shall use the NSduId and the SduLength provided in the PduInfoType structure. It shall not use the payload

**[SWS\_J1939Tp\_00047]** dAfter a transmission request from the upper layer, the

**[SWS\_J1939Tp\_00046]** dFor each [TP.DT](#page-10-14) frame to be sent, the [J1939Tp](#page-9-2) module shall

• a pointer to a location where the upper layer stores its currently available data.

25 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

previously call PduR\_J1939TpCopyTxData() with the following parameters:

• PduInfoType structure with up to 7 bytes as SduLength,

chosen based on the actual [DA](#page-9-14): [BAM](#page-9-6) when [DA](#page-9-14) is 0xFF, [CMDT](#page-9-8) otherwise.c*()*

In case of a [BAM](#page-9-6) connection, no further activity is required.

the other two cases.c*()*

<span id="page-24-0"></span>**7.5.3 N-SDU Transmission**

the [meta data](#page-9-18) configuration of the N-SDU.

of N-SDUs, only the contained [MetaData](#page-9-37).c*()*

• For [CMDT](#page-9-8): a [TP.CM\\_RTS](#page-10-3) frame

• For [BAM](#page-9-6): a [TP.CM\\_BAM](#page-10-11) frame

• the retry parameter, and

c*()*

[J1939Tp](#page-9-2) module shall initiate the transmission by sending:

• the Identifier of the corresponding N-SDU,

**[SWS\_J1939Tp\_00228]** dWhen PduR\_J1939TpCopyTxData() returns BUFREQ\_E\_BUSY, the [J1939Tp](#page-9-2) shall retry the call to PduR\_J1939TpCopyTxData

**[SWS\_J1939Tp\_00218]** dIf [J1939TpTxRetrySupport](#page-73-1) is disabled, the parameter retry of PduR\_J1939TpCopyTxData() shall always be set to the NULL\_PTR.c*()*

**[SWS\_J1939Tp\_00219]** dFor [BAM](#page-9-6) transmissions, the parameter retry of

**[SWS\_J1939Tp\_00220]** dIf [J1939TpTxRetrySupport](#page-73-1) is enabled, a valid RetryInfoType struct shall be provided via the parameter retry of

See [subsubsection](#page-26-0) [7.5.4.2](#page-26-0) for a description how the [J1939 Transport Layer](#page-9-3) mod-

**[SWS\_J1939Tp\_00048]** dThe [J1939Tp](#page-9-2) module shall abort the transmission session

In case of a [CMDT](#page-9-8) connection, a [CMDT](#page-9-8) [Connection Abort](#page-10-15) shall be performed as described in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7), and the connection abort reason shall be set to 2 (System resources were needed for another task so this connection managed

The following figure shows an example of direct message transmission between two ECUs using [J1939Tp](#page-9-2). This is the only case of transmission of a [J1939Tp](#page-9-2) N-SDU using no [TP.CM](#page-10-6) or [TP.DT](#page-10-14) frame. The [SA](#page-10-1) is always included in the CAN identifier. Depending on the [PDU Format](#page-9-35) of the [PGN](#page-10-0), the CAN Identifier might contain the [DA](#page-9-14).

**Figure 7.2: Example of direct data flow for PGs of variable length** <= **8 Bytes**

26 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• The upper Layer returns the PduR\_J1939TpCopyTxData() function call with

like specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-5) if any of the following conditions occur:

PduR\_J1939TpCopyTxData() shall always be set to the NULL\_PTR.c*()*

PduR\_J1939TpCopyTxData() during [CMDT](#page-9-8) transmissions.c*()*

• the [J1939Tp\\_CancelTransmit\(\)](#page-39-0) function is called.

ule uses the RetryInfoType during [CMDT](#page-9-8) transmission.

BUFREQ\_E\_NOT\_OK or

session was terminated).c*()*

<span id="page-25-0"></span>**7.5.4 Data Flow on the CAN Bus**

<span id="page-25-1"></span>**7.5.4.1 Data Flow using Direct Transmission**

() until the data is available or a timeout occurs.c*()*

c*()*

The following figure shows an example of segmented message transmission between two ECUs using [CMDT](#page-9-8) as [transport protocol](#page-9-5) variant. The [CMDT](#page-9-8) [transport](#page-9-5) [protocol](#page-9-5) variant is used for peer-to-peer communication (i.e. 1 to 1 communication, like physical addressing in UDS diagnostics). In the example, the transmitted [PG](#page-9-19) has a

**Figure 7.3: Example of data flow without error using CMDT as transport protocol variant**

The [J1939 transport protocol](#page-9-5) uses the initial sequence of [RTS](#page-10-3) and [CTS](#page-10-4) to de-

**[SWS\_J1939Tp\_00165]** dIf [J1939TpTxDynamicBlockCalculation](#page-71-1) is enabled, after [J1939Tp\\_Transmit\(\)](#page-38-4) has been called, the [J1939Tp](#page-9-2) shall call PduR\_J1939TpCopyTxData() once with info->SduLength set to 0 and retry set to NULL\_PTR to obtain the available amount of data via availableDataPtr.c*()*

**[SWS\_J1939Tp\_00207]** dIf [J1939TpTxDynamicBlockCalculation](#page-71-1) and [J1939TpTxMaxPacketsPerBlock](#page-72-1) are enabled, the [J1939Tp](#page-9-2) shall compare the available amount of data returned by PduR\_J1939TpCopyTxData() to [J1939TpTxMaxPacketsPerBlock](#page-72-1) and use use the smaller of these two values to

calculate the maximum number of packets field of the [TP.CM\\_RTS](#page-10-3) message.c*()*

number of packets field of the [TP.CM\\_RTS](#page-10-3) message.c*()*

of packets field of the [TP.CM\\_RTS](#page-10-3) message.c*()*

**[SWS\_J1939Tp\_00208]** dIf [J1939TpTxDynamicBlockCalculation](#page-71-1) is enabled but [J1939TpTxMaxPacketsPerBlock](#page-72-1) is disabled, the [J1939Tp](#page-9-2) shall use the available amount of data returned by PduR\_J1939TpCopyTxData() to calculate the maximum

**[SWS\_J1939Tp\_00209]** dIf [J1939TpTxDynamicBlockCalculation](#page-71-1) is disabled, the [J1939Tp](#page-9-2) shall use [J1939TpTxMaxPacketsPerBlock](#page-72-1) for the maximum number

27 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

total length of 16 bytes, which corresponds to 3 blocks of 7 bytes.

<span id="page-26-0"></span>**7.5.4.2 Data Flow using CMDT**

termine the number of packets per block.

<span id="page-27-1"></span>**[SWS\_J1939Tp\_00210]** dIf [J1939TpRxDynamicBlockCalculation](#page-61-1) and [J1939TpRxPacketsPerBlock](#page-62-1) are enabled, the [J1939Tp](#page-9-2) shall compare the value returned by PduR\_J1939TpStartOfReception() for the available buffer size to [J1939TpRxPacketsPerBlock](#page-62-1) and use the lower value to calculate the number of

<span id="page-27-2"></span>**[SWS\_J1939Tp\_00211]** dIf [J1939TpRxDynamicBlockCalculation](#page-61-1) is enabled but [J1939TpRxPacketsPerBlock](#page-62-1) is disabled, the [J1939Tp](#page-9-2) shall use the value returned by PduR\_J1939TpStartOfReception() for the available buffer size to calculate the

**[SWS\_J1939Tp\_00226]** dAfter reception of the [TP.CM\\_RTS](#page-10-3) and after reception of the last N-PDU of a block, if the reported buffer size is large enough for the next block, the [J1939Tp](#page-9-2) shall transmit a [TP.CM\\_CTS](#page-10-4) message requesting the next block. The number of packets requested by [TP.CM\\_CTS](#page-10-4) shall be constant during the complete reception of one N-SDU, only in the last [TP.CM\\_CTS](#page-10-4) this number shall be reduced to

<span id="page-27-0"></span>**[SWS\_J1939Tp\_00227]** dWhen there is not enough buffer reported by PduR\_J1939TpStartOfReception() or PduR\_J1939TpCopyRxData() for the reception of a complete block, the [J1939Tp](#page-9-2) shall call PduR\_J1939TpCopyRxData () with info->SduLength set to 0 until the buffer is large enough for one block, or a

Please note: A timeout can be a timeout of an expected message (e.g. T1) or a timeout

**[SWS\_J1939Tp\_00229]** dWhile monitoring the buffer state as defined by [\[SWS\\_J1939Tp\\_00227\]](#page-27-0), the [J1939Tp](#page-9-2) shall send [TP.CM\\_CTS](#page-10-4) wait frames (number of packets set to 0, see also [\[2,](#page-11-3) SAE J1939-21]) according to the timing

**[SWS\_J1939Tp\_00212]** dIf [J1939TpRxRetrySupport](#page-63-1) is enabled, the [J1939Tp](#page-9-2) shall adapt the value returned by PduR\_J1939TpStartOfReception() for the available buffer size according to [J1939TpRxDynamicBufferRatio](#page-61-2) before using it to calculate the number of packets field of the [TP.CM\\_CTS](#page-10-4) message as specified in

**[SWS\_J1939Tp\_00213]** dIf [J1939TpRxDynamicBlockCalculation](#page-61-1) is disabled, the [J1939Tp](#page-9-2) shall use [J1939TpRxPacketsPerBlock](#page-62-1) to calculate the number of

**[SWS\_J1939Tp\_00217]** dIf [J1939TpTxRetrySupport](#page-73-1) is enabled, the [J1939Tp](#page-9-2)

28 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

• TpDataState set to TP\_CONFPENDING for the following calls.

• TpDataState set to TP\_DATACONF for the first call after reception of a [TP.-](#page-10-4)

packets field of the [TP.CM\\_CTS](#page-10-4) message.c*()*

the number of remaining packets.c*()*

during transmission of a message (e.g. Tr).

requirements defined in [\[2,](#page-11-3) SAE J1939-21].c*()*

packets field of the [TP.CM\\_CTS](#page-10-4) message.c*()*

shall call PduR\_J1939TpCopyTxData() with

[CM\\_CTS](#page-10-4), and

c*()*

[\[SWS\\_J1939Tp\\_00210\]](#page-27-1) and [\[SWS\\_J1939Tp\\_00211\]](#page-27-2).c*()*

timeout occurs.c*()*

number of packets field of the [TP.CM\\_CTS](#page-10-4) message.c*()*

**[SWS\_J1939Tp\_00195]** dIf a [TP.CM\\_CTS](#page-10-4) wait frame (number of packets set to 0, see also [\[2,](#page-11-3) SAE J1939-21]) is received, the [J1939Tp](#page-9-2) shall wait for another [TP.CM\\_CTS](#page-10-4)

**[SWS\_J1939Tp\_00223]** dWhen the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame that requests data beyond the current position or preceding the position where the last [TP.-](#page-10-4) [CM\\_CTS](#page-10-4) was received, it shall abort the transmission using the mechanisms described by [\[SWS\\_J1939Tp\\_00032\]](#page-22-5) and [\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with reason 255 ([SNA](#page-10-16)).c*()*

**[SWS\_J1939Tp\_00221]** dIf [J1939TpTxRetrySupport](#page-73-1) is enabled, when the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame requesting already sent data, it shall call PduR\_J1939TpCopyTxData() with TpDataState set to TP\_DATARETRY and

The number of bytes that need to be retransmitted is calculated from the position of the

**[SWS\_J1939Tp\_00194]** dIf [J1939TpTxRetrySupport](#page-73-1) is disabled, when the [J1939Tp](#page-9-2) receives a [TP.CM\\_CTS](#page-10-4) frame requesting already sent data, it shall abort the transmission using the mechanisms described by [\[SWS\\_J1939Tp\\_00032\]](#page-22-5) and

**[SWS\_J1939Tp\_00222]** dIf [J1939TpRxRetrySupport](#page-63-1) is enabled, when a sequence error occurs during reception, the [J1939Tp](#page-9-2) module shall, after the last [TP.DT](#page-10-14) message of the block was received, send a [TP.CM\\_CTS](#page-10-4) frame requesting the packages

**[SWS\_J1939Tp\_00232]** dThe content of a [TP.DT](#page-10-14) message with a sequence error and of the [TP.DT](#page-10-14) messages following a sequence error in the same block shall be

Note: This means that for such messages PduR\_J1939TpCopyRxData() shall not

**[SWS\_J1939Tp\_00216]** dIf [J1939TpRxRetrySupport](#page-63-1) is disabled, when a sequence error occurs during reception, the [J1939Tp](#page-9-2) module shall abort the reception session

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with connection abort reason 255 ([SNA](#page-10-16)).

<span id="page-28-0"></span>**[SWS\_J1939Tp\_00123]** d[J1939Tp](#page-9-2) shall implement all [CMDT](#page-9-8) related timing constraints (Tr, Th, T1, T2, T3, T4) as described in [\[2,](#page-11-3) SAE J1939-21]. They supervise the [CMDT](#page-9-8)

**[SWS\_J1939Tp\_00100]** dIf a timeout occurs during [CMDT](#page-9-8) transmission (see [\[2,](#page-11-3) SAE J1939-21] for details) then the [J1939Tp](#page-9-2) module shall abort the transmission session

29 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

TxTpDataCnt set to the number of bytes to be retransmitted.c*()*

requested package relative to the current package.

[\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with reason 255 (unassigned).c*()*

• as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6) and

• as specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-5) and

data flow.c*[\(SRS\\_J1939\\_00022\)](#page-17-0)*

that follow the last correctly received package of the current block.c*()*

frame.c*()*

discarded.c*()*

be called.

c*()*

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with connection abort reason 3 (a timeout occurred and this is the connection abort to close the session) when the timeout

**[SWS\_J1939Tp\_00159]** dIf a timeout occurs during reception (see [\[2,](#page-11-3) SAE J1939-21]

• as specified in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with connection abort reason 3 (A timeout

**[SWS\_J1939Tp\_00098]** dIf a [TP.Conn\\_Abort](#page-10-13) frame is received after a [TP.CM\\_RTS](#page-10-3) frame has been successfully sent by the ECU, the transmission shall be aborted like indicated in [\[SWS\\_J1939Tp\\_00032\]](#page-22-5). No transmission of [TP.Conn\\_Abort](#page-10-13) is neces-

**[SWS\_J1939Tp\_00163]** dIf a [TP.Conn\\_Abort](#page-10-13) frame is received after a [TP.CM\\_-](#page-10-3) [RTS](#page-10-3) frame has been received, the reception shall be aborted like indicated in

<span id="page-29-1"></span>**[SWS\_J1939Tp\_00121]** d[J1939Tp](#page-9-2) shall implement the [BAM](#page-9-6) related timing constraints (50ms, Tr, T1) as described in [\[2,](#page-11-3) SAE J1939-21]. They supervise the [BAM](#page-9-6) data flow.c

**[SWS\_J1939Tp\_00160]** dIf a timeout occurs during the [BAM](#page-9-6) reception, the [J1939Tp](#page-9-2) module shall abort the reception session as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6).c*()*

**[SWS\_J1939Tp\_00192]** dAfter a sequence error, [J1939Tp](#page-9-2) shall abort [BAM](#page-9-6) connec-

The following figure shows an example of segmented message transmission between two ECUs using [BAM](#page-9-6) as [transport protocol](#page-9-5) variant according to [\[2,](#page-11-3) SAE J1939- 21]. The [BAM](#page-9-6) [transport protocol](#page-9-5) variant is used for a broadcast communication (i.e. 1 to n communication, like functional addressing in UDS diagnostics). In the example, the transmitted [PG](#page-9-19) has a total length of 3 blocks of 7 bytes that have to be

30 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[\[SWS\\_J1939Tp\\_00031\]](#page-22-6). No transmission of [TP.Conn\\_Abort](#page-10-13) is necessary.c*()*

occurred after successful transmission of the [TP.CM\\_RTS](#page-10-3) frame.

for details) then the [J1939Tp](#page-9-2) module shall abort the reception session

occurred and this is the connection abort to close the session).

• as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6) and

c*()*

c*()*

sary.c*()*

<span id="page-29-0"></span>**7.5.4.3 Data Flow using BAM**

tions as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6).c*()*

*[\(SRS\\_J1939\\_00022\)](#page-17-0)*

successively transmitted.

**Figure 7.4: Example of data flow using BAM as transport protocol variant**

[J1939Tp](#page-9-2) shall have no internal PDU buffers. It requests data for sending directly from the upper layers via PduR\_J1939TpCopyTxData() and provides received data

To guarantee data consistency, the complete buffer of the upper layers must be locked

Data transmission is initialized when the [PduR](#page-9-12) calls [J1939Tp\\_Transmit\(\)](#page-38-4) and is active after [J1939Tp](#page-9-2) executed this call successfully until [J1939Tp](#page-9-2) calls

J1939Tp\_Transmit PduR\_J1939TpTxConfirmation

**Figure 7.5: Tx Buffer locking**

Data reception is initialized when [J1939Tp](#page-9-2) calls PduR\_J1939TpStartOfReception () and is active after the [PduR](#page-9-12) executed this call successfully until [J1939Tp](#page-9-2) calls

31 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

LOCK

UNLOCK

directly to the upper layers via PduR\_J1939TpCopyRxData().

=> E\_OK

during the whole data transmission or reception.

PduR\_J1939TpTxConfirmation():

PduR\_J1939TpRxIndication():

<span id="page-30-0"></span>**7.5.5 N-SDU Buffer Management**

UNLOCK

**Figure 7.6: Rx Buffer locking**

This subsection describes the relation that exists between an N-SDU and the set of N-PDUs that is required to transport the N-SDU data, as shown in the following figure.

**Figure 7.7: Relation between N-SDU and N-PDU**

The N-PDUs as well as the N-SDU may use [MetaData](#page-9-37). In that case, the N-SDU stands for a certain [PGN](#page-10-0), and the N-PDUs stand for [TP.CM](#page-10-6), [TP.DT](#page-10-14), and direct [PG](#page-9-19),

**[SWS\_J1939Tp\_00057]** dDuring reception, the N-SDU is identified by a combination of the [PGN](#page-10-0) included in the payload of [TP.CM](#page-10-6) and, when the N-SDU has no [MetaData](#page-9-37), from the addressing information implicitly encoded in the NPduIds or explicitly provided

**[SWS\_J1939Tp\_00199]** dDuring transmission, the relevant set of N-PDUs is identified by the configured [SA](#page-10-1)/[DA](#page-9-14) of N-SDUs without [MetaData](#page-9-37), or by the [SA](#page-10-1)/[DA](#page-9-14) explicitly

32 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

PduR\_J1939TpStartOfReception PduR\_J1939TpRxIndication

=> E\_OK

<span id="page-31-0"></span>**7.5.6 Relationship between N-SDU and N-PDU in J1939Tp**

regardless of source and/or [destination addresses](#page-9-20).

via the [MetaData](#page-9-37) of the N-PDUs.c*()*

provided in the [MetaData](#page-9-37) by the upper layer.c*()*

LOCK

Connections only concern internal [J1939Tp](#page-9-2) purposes. They are transparent for the

A [J1939Tp](#page-9-2) connection is characterized by its direction (Receiving /Sending) and its type ([BAM](#page-9-6) / [CMDT](#page-9-8) / Direct). A [J1939Tp](#page-9-2) connection of type [BAM](#page-9-6) or [CMDT](#page-9-8) uses the

The CAN-Identifier corresponding to those transport specific frames is the same for all

**[SWS\_J1939Tp\_00120]** dThe [J1939Tp](#page-9-2) shall be able to handle connections in parallel for all N-SDUs that do not interfere in the usage of [TP.DT](#page-10-14) frames with the same [SA](#page-10-1) and [DA](#page-9-14). For channels with defined [SA](#page-10-1)/[DA](#page-9-14) and protocol type, only one TP connection and one direct connection for each [PG](#page-9-19) can be open at any time. For channels with variable [SA](#page-10-1)/[DA](#page-9-14), the maximum number of parallel connections is limited by the number

[J1939Tp](#page-9-2) shall only support concurrent connections as described in subsection 5.10.5 of [\[2,](#page-11-3) SAE J1939-21]. Note that one AUTOSAR ECU can represent several J1939 nodes and thus may have more than one address (used as [SA](#page-10-1) or [DA](#page-9-14)) assigned to it.

<span id="page-32-3"></span>**[SWS\_J1939Tp\_00062]** dEach connection shall be independent of the other connec-

This means that a connection shall use its own resources, such as timer or state ma-

**[SWS\_J1939Tp\_00200]** dThe [J1939 Transport Layer](#page-9-3) module shall send [TP.DT](#page-10-14)

<span id="page-32-2"></span>**[SWS\_J1939Tp\_00068]** dAccording to [\[2,](#page-11-3) SAE J1939-21], all unused data bytes within the last [TP.DT](#page-10-14) frame or the direct frame shall be set to 0xFF ([SNA](#page-10-16)).c*[\(SRS\\_J1939\\_-](#page-17-11)*

33 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

frames always with 8 bytes according to [\[2,](#page-11-3) SAE J1939-21].c*()*

upper and lower layers of [J1939Tp](#page-9-2) but influence the handling of [J1939Tp](#page-9-2).

<span id="page-32-0"></span>**7.5.7 Concurrent Connections**

following transport related frames:

J1939 [PGs](#page-9-19) longer than 8 bytes:

• sent from a given [SA](#page-10-1) - in the [BAM](#page-9-6) case

of N-SDUs assigned to this channel.c*()*

tions.c*[\(SRS\\_J1939\\_00025\)](#page-17-10)*

<span id="page-32-1"></span>**7.5.8 N-PDU Padding**

chine.

*[00024\)](#page-17-11)*

• sent from a given [SA](#page-10-1) to a given [DA](#page-9-14) - in the [CMDT](#page-9-8) case

This reduces the possibility for [J1939Tp](#page-9-2) to process concurrent connections.

• control ([TP.CM](#page-10-6))

• data ([TP.DT](#page-10-14))

<span id="page-33-1"></span>**7.5.9 Handling of Unexpected N-PDU Arrivals**

*()*

[\[SWS\\_J1939Tp\\_00038\]](#page-22-9).c*()*

<span id="page-33-2"></span>**7.6 Error Classification**

spective subsections below.

<span id="page-33-3"></span>**7.6.1 Development Errors**

J1939Tp\_Init() was called with an invalid

configuration pointer

correspond to a currently active connection.c*[\(SRS\\_J1939\\_00023\)](#page-17-1)*

<span id="page-33-5"></span>**[SWS\_J1939Tp\_00064]** dThe [J1939Tp](#page-9-2) shall ignore unexpected N-PDUs that do not

**[SWS\_J1939Tp\_00224]** dIf [J1939TpTxRetrySupport](#page-73-1) is disabled, when a [TP.CM\\_-](#page-10-4) [CTS](#page-10-4) is received while [TP.DT](#page-10-14) messages are being transmitted, [J1939Tp](#page-9-2) shall abort the connection as specified in [\[SWS\\_J1939Tp\\_00032\]](#page-22-5) and in [\[SWS\\_J1939Tp\\_00097\]](#page-22-7) with connection abort reason 4 ([CTS](#page-10-4) messages received when data transfer is in progress).c

**[SWS\_J1939Tp\_00225]** dWhen a [TP.CM\\_RTS](#page-10-3) is received for a currently active connection, the [J1939Tp](#page-9-2) shall stop this connection as specified in [\[SWS\\_J1939Tp\\_00031\]](#page-22-6) and start a new connection as described in

The section 7.2 "Error Handling" of the [\[6,](#page-11-7) SWS BSW General] describes the error handling of the [Basic Software](#page-9-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

<span id="page-33-4"></span>**[SWS\_J1939Tp\_00115] Definiton of development errors in module J1939Tp** d

*Type of error Related error code Error value* API service used in state J1939TP\_OFF J1939TP\_E\_UNINIT 0x01 J1939Tp\_Init() called in state J1939TP\_ON. J1939TP\_E\_REINIT 0x02

API service called with null pointer. J1939TP\_E\_PARAM\_POINTER 0x10 API service called with wrong ID. J1939TP\_E\_INVALID\_PDU\_SDU\_ID 0x11

c*[\(SRS\\_BSW\\_00327,](#page-16-4) [SRS\\_BSW\\_00337,](#page-16-5) [SRS\\_BSW\\_00385,](#page-16-6) [SRS\\_BSW\\_00441\)](#page-17-6)*

34 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-33-9"></span><span id="page-33-8"></span><span id="page-33-7"></span><span id="page-33-6"></span><span id="page-33-0"></span>J1939TP\_E\_INIT\_FAILED 0x03

scheme consisting of five error types which may occur in [BSW](#page-9-33) modules.

J1939TP\_E\_TIMEOUT\_T1 0x30

J1939TP\_E\_TIMEOUT\_T2 0x31

J1939TP\_E\_TIMEOUT\_T3 0x32

J1939TP\_E\_TIMEOUT\_T4 0x33

J1939TP\_E\_TIMEOUT\_TR 0x34

J1939TP\_E\_TIMEOUT\_TH 0x35

J1939TP\_E\_INVALID\_TMS 0x40

J1939TP\_E\_INVALID\_TNOP 0x41

J1939TP\_E\_INVALID\_MNOP 0x42

J1939TP\_E\_INVALID\_NOP 0x44

J1939TP\_E\_INVALID\_NPN 0x45

J1939TP\_E\_INVALID\_CAR 0x46

J1939TP\_E\_INVALID\_SN 0x47

**[SWS\_J1939Tp\_00234] Definiton of runtime errors in module J1939Tp** d

Unexpected PGN in received TP.CM frame. J1939TP\_E\_INVALID\_PGN 0x43

35 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

*Type of error Related error code Error value*

<span id="page-34-0"></span>**7.6.2 Runtime Errors**

Timeout occurred on receiver side after reception of an intermediate TP.DT frame of a block.

Timeout occurred on receiver side after transmission of a TP.CM/CTS frame.

Timeout occurred on transmitter side after transmission of the last TP.DT frame of a block.

Timeout occurred on transmitter side after reception of a TP.CM/CTS(0) frame.

frame.

CTS(0) frame.

TP.CM/RTS frame.

message size".

TP.CM/CTS frame.

TP.CM/CTS frame.

frame.

c*()*

received TP.CM/RTS frame.

received TP.Conn\_Abort frame.

<span id="page-34-1"></span>**7.6.3 Transient Faults**

There are no transient faults.

<span id="page-34-2"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-34-3"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

Timeout occurred on transmitter or receiver side while trying to send the next TP.DT or TP.CM

Timeout occurred on receiver side while trying to send the next TP.CM/CTS frame after a TP.CM/

Invalid value for "total message size" in received

Value for "total number of packets" in received TP.CM/RTS frame does not match the "total

Invalid value for "maximum number of packets" in

Invalid value for "number of packets" in received

Invalid value for "next packet number" in received

Invalid value for "connection abort reason" in

Unexpected serial number in received TP.DT

[J1939TP\\_E\\_PARAM\\_POINTER](#page-33-6) shall be reported as specified in [\[6,](#page-11-7) SWS BSW Gen-

<span id="page-35-4"></span>**[SWS\_J1939Tp\_00188]** dIf development error detection for the [J1939Tp](#page-9-2) is enabled via [J1939TpDevErrorDetect](#page-58-2), all APIs using a SDU- or PDU-Identifier shall check the input Identifier and raise the development error [J1939TP\\_E\\_INVALID\\_PDU\\_-](#page-33-7) [SDU\\_ID](#page-33-7) in case the API has been called for a not configured PDU or SDU.c*[\(SRS\\_-](#page-16-7)*

This section lists all externally defined types that are used by [J1939Tp](#page-9-2). These types are included from the headers corresponding to the module names listed in the table

**[SWS\_J1939Tp\_00230] Definition of imported datatypes of module J1939Tp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

**[SWS\_J1939Tp\_00175] Definition of datatype J1939Tp\_ConfigType** d

<span id="page-35-5"></span>5

36 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

This section lists the types defined by [J1939Tp](#page-9-2).

<span id="page-35-0"></span>**8 API Specification**

eral] by [SWS\_BSW\_00212].

<span id="page-35-2"></span>**8.2 Imported Types**

<span id="page-35-3"></span>**8.3 Type Definitions**

*Kind* Structure

*Name* J1939Tp\_ConfigType

*Elements* implementation specific

*[BSW\\_00323\)](#page-16-7)*

below.

c*()*

ComStack\_Types

<span id="page-35-1"></span>**8.1 API Parameter Checking**

4

The [J1939Tp\\_ConfigType](#page-35-5) defines a structure that contains configuration parameters [J1939Tp](#page-9-2) uses at run time. It is provided as an argument to [J1939Tp\\_Init\(\)](#page-36-4)

specific.

*Comment* The content of the initialization data structure is implementation

*Type* –

*Available via* J1939Tp.h

<span id="page-36-0"></span>**8.4 Function Definitions**

*Service Name* J1939Tp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

*[00010\)](#page-17-12)*

*Syntax* void J1939Tp\_Init (

<span id="page-36-5"></span>)

c*[\(SRS\\_BSW\\_00101,](#page-16-8) [SRS\\_BSW\\_00358\)](#page-16-9)*

J1939TP\_ON after successful initialization.c*()*

*Description* This function initializes the J1939Tp module.

[\(\)](#page-36-4) before using the [J1939Tp](#page-9-2) module for further processing.

<span id="page-36-1"></span>**8.4.1 J1939Tp\_Init**

c*()*

[.](#page-36-4)

*Description* Data structure containing post-build configuration data of J1939-TP.

This section defines a list of functions provided for upper layer modules.

<span id="page-36-2"></span>**[SWS\_J1939Tp\_00087] Definition of API function J1939Tp\_Init** d

*Parameters (in)* ConfigPtr Pointer to configuration data structure.

<span id="page-36-4"></span>[const J1939Tp\\_ConfigType\\*](#page-35-5) ConfigPtr

After power up, [J1939Tp](#page-9-2) is in a state called J1939TP\_OFF. In this state, [J1939Tp](#page-9-2) is not yet configured, and therefore cannot perform any communication task. The [J1939Tp](#page-9-2) module's environment (usually the ECU Manager) will call [J1939Tp\\_Init](#page-36-4)

<span id="page-36-3"></span>**[SWS\_J1939Tp\_00024]** dThe function [J1939Tp\\_Init\(\)](#page-36-4) shall initialize all global variables of the module and reset all [transport protocol](#page-9-5) connections.c*[\(SRS\\_J1939\\_-](#page-17-12)*

**[SWS\_J1939Tp\_00022]** d[J1939Tp\\_Init\(\)](#page-36-4) shall change to the internal state

37 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**[SWS\_J1939Tp\_00026]** dIf called when the [J1939Tp](#page-9-2) module is in the global state J1939TP\_ON, the function [J1939Tp\\_Init\(\)](#page-36-4) shall raise the development error

<span id="page-37-2"></span>**[SWS\_J1939Tp\_00187]** dThe provided [ConfigPtr](#page-36-5) shall only be used, when postbuild configuration is enabled, or when different configuration variants must be supported. Otherwise, the parameters should be accessed directly to avoid indirection via the [ConfigPtr](#page-36-5).c*[\(SRS\\_BSW\\_00400,](#page-16-10) [SRS\\_BSW\\_00405,](#page-16-11) [SRS\\_BSW\\_00414,](#page-17-13) [SRS\\_-](#page-17-14)*

The structure of type [J1939Tp\\_ConfigType](#page-35-5) pointed to by the [ConfigPtr](#page-36-5) contains post-build parameters of the [J1939Tp](#page-9-2) module. In link time or pre-compile configured environments, the structure may contain a set of post-build parameters that differ between several configuration variants. It is expected that link time and pre-compile

[J1939Tp\\_Init\(\)](#page-36-4) has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a

[J1939TP\\_E\\_INIT\\_FAILED](#page-33-9) shall be reported as specified in [\[6,](#page-11-7) SWS BSW General]

To close down communication, the state handling (usually the ECU Manager) calls

**[SWS\_J1939Tp\_00094]** d[J1939Tp\\_Shutdown\(\)](#page-37-3) shall close all pending [transport](#page-9-5) [protocol](#page-9-5) connections, free all resources and set the [J1939Tp](#page-9-2) module into the global

38 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

parameters may not change for different configuration variants.

hardware error occurs, it will be reported via the error manager modules.

<span id="page-37-1"></span>**[SWS\_J1939Tp\_00093] Definition of API function J1939Tp\_Shutdown** d

[J1939TP\\_E\\_REINIT](#page-33-8) and do nothing.c*()*

*[BSW\\_00438\)](#page-17-14)*

by [SWS\_BSW\_00050].

<span id="page-37-0"></span>**8.4.2 J1939Tp\_Shutdown**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

c*[\(SRS\\_BSW\\_00336\)](#page-16-12)*

[J1939Tp\\_Shutdown\(\)](#page-37-3).

state J1939TP\_OFF state.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-37-3"></span>*Service Name* J1939Tp\_Shutdown

*Syntax* void J1939Tp\_Shutdown ( void )

*Description* This function is used to shutdown the J1939Tp module.

**[SWS\_J1939Tp\_00095]** d[J1939Tp\\_Shutdown\(\)](#page-37-3) shall not raise a notification about

<span id="page-38-3"></span>**[SWS\_J1939Tp\_00089] Definition of API function J1939Tp\_GetVersionInfo** d

*Parameters (out)* VersionInfo Pointer to the location where the version information of J1939Tp

See subsection 8.3.4 "Get Version Information" of [\[6,](#page-11-7) SWS BSW General] for details. The module ID of the [J1939 Transport Layer](#page-9-3) is defined in [\[16,](#page-11-17) TR BSW Module

Note that the function [J1939Tp\\_GetVersionInfo\(\)](#page-38-5) may be called in global state

**[SWS\_J1939Tp\_00235]** dThe [J1939Tp\\_GetVersionInfo\(\)](#page-38-5) API shall only be avail-

5

39 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-38-2"></span>**[SWS\_J1939Tp\_00096] Definition of API function J1939Tp\_Transmit** d

const PduInfoType\* PduInfoPtr

shall be stored.

<span id="page-38-5"></span>Std\_VersionInfoType\* VersionInfo

the pending frame transmission or reception.c*()*

*Syntax* void J1939Tp\_GetVersionInfo (

*Description* Returns the version information of J1939Tp.

J1939TP\_OFF, i.e. before initialization of the [J1939Tp](#page-9-2) module.

able when [J1939TpVersionInfoApi](#page-59-0) is enabled.c*()*

*Syntax* Std\_ReturnType J1939Tp\_Transmit (

)

<span id="page-38-4"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

<span id="page-38-0"></span>**8.4.3 J1939Tp\_GetVersionInfo**

*Service ID [hex]* 0x03

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-17-15)*

List].

*Available via* J1939Tp.h

<span id="page-38-1"></span>**8.4.4 J1939Tp\_Transmit**

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

*Service Name* J1939Tp\_Transmit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* J1939Tp\_GetVersionInfo

)

E\_NOT\_OK: Transmit request has not been accepted.

4

As described in [\[SWS\\_J1939Tp\\_00119\]](#page-21-7) and [\[SWS\\_J1939Tp\\_00032\]](#page-22-5), the [J1939Tp](#page-9-2) module will notify the upper layer by calling the PduR\_J1939TpTxConfirmation()

**[SWS\_J1939Tp\_00101]** dThe function [J1939Tp\\_Transmit\(\)](#page-38-4) shall reject a request, if the [J1939Tp\\_Transmit\(\)](#page-38-4) service is called for an N-SDU identifier that is being

**[SWS\_J1939Tp\_00030]** dThe function [J1939Tp\\_Transmit\(\)](#page-38-4) shall reject the transmit request and return the status value E\_NOT\_OK if the transmission needs a [trans-](#page-9-5)

The term channel refers to a communication relation with identical [SA](#page-10-1) and [DA](#page-9-14). See also

**[SWS\_J1939Tp\_00177] Definition of API function J1939Tp\_CancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

40 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

E\_NOT\_OK: Cancellation was rejected by the destination module.

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

c*[\(SRS\\_BSW\\_00357\)](#page-16-13)*

*Description* Requests transmission of a PDU.

callback when the transmit request has been completed.

[port protocol](#page-9-5) and the channel is occupied.c*()*

<span id="page-39-1"></span>**8.4.5 J1939Tp\_CancelTransmit**

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

c*()*

*Sync/Async* Synchronous

*Service Name* J1939Tp\_CancelTransmit

<span id="page-39-2"></span><span id="page-39-0"></span>)

module.

used in a currently running [J1939 Transport Layer](#page-9-3) session.c*()*

[subsection](#page-32-0) [7.5.7](#page-32-0) for further information on concurrent connections.

*Syntax* Std\_ReturnType J1939Tp\_CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Cancellation was rejected by the destination module.

**[SWS\_J1939Tp\_00203]** d[J1939Tp\\_CancelTransmit\(\)](#page-39-0) shall return E\_NOT\_OK if [TxPduId](#page-39-2) is invalid, if [TxPduId](#page-39-2) is currently not active, if currently a direct frame is transmitted, if the last [TP.DT](#page-10-14) frame has already been transmitted during [BAM](#page-9-6) transmission, or if the [TP.CM\\_EOMAck](#page-10-12) frame has already been received during [CMDT](#page-9-8) transmission.c

**[SWS\_J1939Tp\_00214]** dThe [J1939Tp\\_CancelTransmit\(\)](#page-39-0) API shall only be avail-

**[SWS\_J1939Tp\_00176] Definition of API function J1939Tp\_CancelReceive** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

**[SWS\_J1939Tp\_00204]** d[J1939Tp\\_CancelReceive\(\)](#page-40-0) shall return E\_NOT\_OK if [RxPduId](#page-40-2) is invalid, if [RxPduId](#page-40-2) is currently not active, if currently a direct frame is received, if the last [TP.DT](#page-10-14) frame has already been received during [BAM](#page-9-6) reception, or if

**[SWS\_J1939Tp\_00215]** dThe [J1939Tp\\_CancelReceive\(\)](#page-40-0) API shall only be avail-

41 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

the [TP.CM\\_EOMAck](#page-10-12) frame has already been sent during [CMDT](#page-9-8) reception.c*()*

able when [J1939TpCancellationSupport](#page-58-3) is enabled.c*()*

able when [J1939TpCancellationSupport](#page-58-3) is enabled.c*()*

*Syntax* Std\_ReturnType J1939Tp\_CancelReceive ( PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

<span id="page-40-1"></span>**8.4.6 J1939Tp\_CancelReceive**

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* J1939Tp\_CancelReceive

<span id="page-40-2"></span><span id="page-40-0"></span>)

module.

*()*

c*()*

**[SWS\_J1939Tp\_00180] Definition of API function J1939Tp\_ChangeParameter** d

<span id="page-41-6"></span>id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

<span id="page-41-7"></span>parameter ID of the parameter that shall be changed.

<span id="page-41-8"></span>value The new value of the parameter.

**[SWS\_J1939Tp\_00206]** d[J1939Tp\\_ChangeParameter\(\)](#page-41-0) shall return E\_NOT\_OK if

<span id="page-41-4"></span>**[SWS\_J1939Tp\_00108] Definition of callback function J1939Tp\_RxIndication** d

5

42 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

[id](#page-41-6) is invalid, if [parameter](#page-41-7) is not TP\_BS, or if [value](#page-41-8) is larger than 255.c*()*

<span id="page-41-1"></span>**8.4.7 J1939Tp\_ChangeParameter**

*Service Name* J1939Tp\_ChangeParameter

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Tp.h

<span id="page-41-2"></span>**8.5 Callback Notifications**

<span id="page-41-3"></span>**8.5.1 J1939Tp\_RxIndication**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Service Name* J1939Tp\_RxIndication

*Syntax* void J1939Tp\_RxIndication (

)

<span id="page-41-5"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

This is a list of functions provided for other modules.

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType J1939Tp\_ChangeParameter ( PduIdType id,

uint16 value

<span id="page-41-0"></span>TPParameterType parameter,

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

The [J1939Tp](#page-9-2) module provides the [J1939Tp\\_RxIndication\(\)](#page-41-5) API to allow the

<span id="page-42-1"></span>**[SWS\_J1939Tp\_00110]** dThe function [J1939Tp\\_RxIndication\(\)](#page-41-5) shall be callable in interrupt context (it could be called from the CAN receive interrupt).c*[\(SRS\\_BSW\\_-](#page-16-16)*

<span id="page-42-3"></span>**[SWS\_J1939Tp\_00112] Definition of callback function J1939Tp\_TxConfirmation**

<span id="page-42-5"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

The [J1939Tp](#page-9-2) module implements the [J1939Tp\\_TxConfirmation\(\)](#page-42-4) API to allow the [CanIf](#page-9-13) module to confirm that a TP related frame ([TP.CM](#page-10-6), [TP.DT](#page-10-14)) or direct frame

<span id="page-42-2"></span>**[SWS\_J1939Tp\_00114]** dThe function [J1939Tp\\_TxConfirmation\(\)](#page-42-4) shall be callable in interrupt context (it could be called from the CAN transmit interrupt).c*[\(SRS\\_-](#page-16-16)*

43 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

*Description* Indication of a received PDU from a lower layer communication interface module.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

*[00333\)](#page-16-16)*

d

c*[\(SRS\\_BSW\\_00359,](#page-16-14) [SRS\\_BSW\\_00360\)](#page-16-15)*

<span id="page-42-0"></span>**8.5.2 J1939Tp\_TxConfirmation**

*Service Name* J1939Tp\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Tp.h

*[BSW\\_00333\)](#page-16-16)*

c*[\(SRS\\_BSW\\_00359,](#page-16-14) [SRS\\_BSW\\_00360\)](#page-16-15)*

*Sync/Async* Synchronous

)

*Syntax* void J1939Tp\_TxConfirmation (

<span id="page-42-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

has been successfully transmitted to the J1939 network.

[CanIf](#page-9-13) to notify that a new N-PDU has been received.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

The Basic Software Scheduler directly calls the functions listed in this section. Scheduled functions shall have no return value and no parameter, and need not be reentrant.

<span id="page-43-4"></span>**[SWS\_J1939Tp\_00104] Definition of scheduled function J1939Tp\_MainFunction**

*Description* Main function of the J1939Tp. Used for scheduling purposes and timeout supervision.

In this section all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_J1939Tp\_00106]** dThe calling frequency of the function [J1939Tp\\_-](#page-43-5) [MainFunction\(\)](#page-43-5) is determined by the configuration parameter

This subsection defines all interfaces, which are required to fulfill the core functionality

**[SWS\_J1939Tp\_00116] Definition of mandatory interfaces in module J1939Tp** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_J1939TpCopyRxData PduR\_J1939Tp.h This function is called to provide the received data of

5

44 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

been configured then this callout shall be called.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

<span id="page-43-0"></span>**8.6 Scheduled Functions**

<span id="page-43-1"></span>**8.6.1 J1939Tp\_MainFunction**

*Service ID [hex]* 0x04

c*[\(SRS\\_BSW\\_00373\)](#page-16-17)*

<span id="page-43-5"></span>*Service Name* J1939Tp\_MainFunction

*Available via* SchM\_J1939Tp.h

[J1939TpMainFunctionPeriod](#page-59-1).c*()*

<span id="page-43-2"></span>**8.7 Expected Interfaces**

<span id="page-43-3"></span>**8.7.1 Mandatory Interfaces**

of the module.

*Syntax* void J1939Tp\_MainFunction ( void )

d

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

45 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**[SWS\_J1939Tp\_00060] Definition of optional interfaces in module J1939Tp** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

c*()*

c*()*

<span id="page-44-0"></span>**8.7.2 Optional Interfaces**

of the module.

«module» CanIf

-

 

The following sequence diagrams shall give an impression of the way the [J1939](#page-9-3) [Transport Layer](#page-9-3) module shall behave and interoperate with other [BSW](#page-9-33) modules.

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [CAN Interface](#page-9-11) and the [PDU Router](#page-9-10) during reception of a direct [PG](#page-9-19),

**Figure 9.1: Reception of Direct PG**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [CAN Interface](#page-9-11) and the [PDU Router](#page-9-10) during reception of a [PG](#page-9-19) via [BAM](#page-9-6),

46 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

i.e. an N-SDU that is larger than 8 bytes and is sent to the whole network.

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» J1939Tp

They are not complete and not binding for the implementation.

i.e. an N-SDU with dynamic length that is not larger than 8 bytes.

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

PduR\_J1939TpStartOfReception()

<span id="page-45-0"></span>**9 Sequence Diagrams**

<span id="page-45-1"></span>**9.1 Reception of Direct PG**

«module» PduR

<span id="page-45-2"></span>**9.2 Reception via BAM**

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» J1939Tp

**Figure 9.2: Reception via BAM**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [CAN Interface](#page-9-11) and the [PDU Router](#page-9-10) during reception of a [PG](#page-9-19) via [CMDT](#page-9-8), i.e. an N-SDU that is larger than 8 bytes and is sent directly to the receiving node.

47 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

«module» PduR

loop for Each Packet

opt Last Packet [YES]

<span id="page-46-0"></span>**9.3 Reception via CMDT**

PduR\_J1939TpRxIndication()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpStartOfReception()

AUTOSAR CP R23-11

-

-

 

«module» CanIf

«module» J1939Tp

 

**Figure 9.3: Reception via CMDT**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) and the [CAN Interface](#page-9-11) during transmission of a direct

48 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[PG](#page-9-19), i.e. an N-SDU with dynamic length that is not larger than 8 bytes.

 

J1939Tp\_MainFunction()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_TxConfirmation()

CanIf\_Transmit()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» PduR

loop while Buffer too small for configured PacketsPerBlock

PduR\_J1939TpCopyRxData()

PduR\_J1939TpStartOfReception()

loop for Each Block

[YES]

opt Timer Th expired

loop for Each Packet

[YES]

opt Last Packet of last Block

<span id="page-47-0"></span>**9.4 Transmission of Direct PG**

PduR\_J1939TpRxIndication()

PduR\_J1939TpCopyRxData()

«module» CanIf

-

-

-

-

-

AUTOSAR CP R23-11

J1939Tp\_TxConfirmation() J1939Tp\_TxConfirmation()

J1939Tp\_TxConfirmation()

CanIf\_Transmit()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_MainFunction()

CanIf\_Transmit()

«module» J1939Tp

**Figure 9.4: Transmission of Direct PG**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) and the [CAN Interface](#page-9-11) during transmission of a [PG](#page-9-19) via

**Figure 9.5: Transmission via BAM**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) mod[u](#page-9-8)le with the [PDU Router](#page-9-10) and the [CAN Interface](#page-9-11) during transmission of a [PG](#page-9-19) via

49 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[BAM](#page-9-6), i.e. an N-SDU that is larger than 8 bytes and is sent to the whole network.

«module» J1939Tp

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

PduR\_J1939TpTxConfirmation()

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

J1939Tp\_Transmit()

PduR\_J1939TpTxConfirmation()

<span id="page-48-0"></span>**9.5 Transmission via BAM**

«module» PduR

loop for Each Packet

[YES]

opt Timer 50ms expired

opt Last Packet [YES]

<span id="page-48-1"></span>**9.6 Transmission via CMDT**

«module» PduR

«module» CanIf

AUTOSAR CP R23-11

-

«module» CanIf

-

-

 

 

J1939Tp\_TxConfirmation()

J1939Tp\_RxIndication()

CanIf\_Transmit()

J1939Tp\_RxIndication()

CanIf\_Transmit()

[CMDT](#page-9-8), i.e. an N-SDU that is larger than 8 bytes and is sent directly to the receiving

**Figure 9.6: Transmission via CMDT**

The following diagram shows the interaction of the [J1939 Transport Layer](#page-9-3) module with the [PDU Router](#page-9-10) in the sender and the receiver node during transmission of

50 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

«module» J1939Tp

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

PduR\_J1939TpTxConfirmation()

<span id="page-49-0"></span>**9.7 Handling of Retry during CMDT Transmission**

a [PG](#page-9-19) via [CMDT](#page-9-8) when a retry is performed because some data is lost.

node.

«module» PduR

loop for Each Block

loop for Each Packet

AUTOSAR CP R23-11

«module» CanIf

-

-

-

-

 

 

PduR\_J1939TpStartOfReception()

«module» :J1939Tp

  !

«module» J1939Tp

-

-

"-

 

TP.CM\_CTS()

TP.DT()

TP.EOMACK()

**Figure 9.7: Retry Handling**

51 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

TP.DT()

TP.CM\_CTS()

TP.CM\_RTS()

 

##\$

 %&

«module» PduR

loop for Each Block

loop for Each Packet

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

PduR\_J1939TpTxConfirmation()

alt TP.DT lost [NO] [YES]

AUTOSAR CP R23-11

«module» :PduR

"

PduR\_J1939TpCopyRxData()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

<span id="page-51-0"></span>**10 Configuration Specification**

<span id="page-51-1"></span>**10.1 Containers and Configuration Parameters**

ings of the parameters is described in chapters [7](#page-18-0) and [8.](#page-35-0)

+container

+container

are specified.

*[BSW\\_00167\)](#page-16-18)*

[J1939Tp](#page-9-2):

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[6,](#page-11-7) SWS BSW General]. For details about published information of the [J1939 Transport Layer](#page-9-3) module, refer to the section 10.3 "Published Information" in [\[6,](#page-11-7) SWS BSW General].

In [section](#page-51-1) [10.1,](#page-51-1) the structure (containers) and the parameters of the module [J1939Tp](#page-9-2)

<span id="page-51-2"></span>**[SWS\_J1939Tp\_00084]** dThe consistency of the configuration must be checked by the configuration tool at configuration time. Configuration rules and constraints for plausibility checks will be performed where possible, during configuration time.c*[\(SRS\\_-](#page-16-18)*

The following subsections summarize all configuration parameters. The detailed mean-

Some of these containers and parameters are derived from classes and attributes of the [\[17,](#page-11-18) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

EcucParamConfContainerDef +subContainer

J1939TpConfiguration:

J1939TpGeneral: EcucParamConfContainerDef

**Figure 10.1: Module Configuration**

52 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R23-11

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

J1939TpDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939TpMainFunctionPeriod: EcucFloatParamDef

+parameter

+parameter

min = 0 max = INF

**Figure 10.2: General Parameters**

53 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

+parameter

+parameter

J1939TpGeneral: EcucParamConfContainerDef

+container

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R23-11

J1939TpVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939TpCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+literal

+literal

J1939TpRxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false J1939TpRxCancellationSupport:

+parameter

J1939TpRxDynamicBufferRatio: defaultValue = false

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 16

+parameter

EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

J1939TpRxPacketsPerBlock: EcucIntegerParamDef

+parameter

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EcucParamConfContainerDef

+subContainer

J1939TpRxCmNPdu: EcucParamConfContainerDef

J1939TpRxSa: EcucIntegerParamDef

J1939TpRxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

EcucIntegerParamDef

min = 0 max = 100 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 80

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

J1939TpRxDtNPdu:

+subContainer

**Figure 10.3: Configuration of Rx Channel - Part 1**

54 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R23-11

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

J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpRxPgDynLength: EcucBooleanParamDef

J1939TpRxDirectNPduRef: EcucReferenceDef

+destination

J1939TpRxDirectNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

J1939TpRxCmNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+reference

J1939TpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

J1939TpRxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+subContainer

J1939TpRxChannelComMNetworkHandleRef: EcucReferenceDef

**Figure 10.4: Configuration of Rx Channel - Part 2**

55 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

+subContainer

J1939TpRxDtNPdu: EcucParamConfContainerDef

J1939TpRxCmNPdu: EcucParamConfContainerDef AUTOSAR CP R23-11

J1939TpRxNSduRef: EcucReferenceDef

J1939TpRxNSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

J1939TP\_PROTOCOL\_CMDT: EcucEnumerationLiteralDef

+literal

+literal

J1939TP\_PROTOCOL\_BAM: EcucEnumerationLiteralDef

J1939TpTxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> J1939TpTxDa: EcucIntegerParamDef

J1939TpTxMaxPacketsPerBlock: EcucIntegerParamDef

J1939TpTxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpTxCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpTxDynamicBlockCalculation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> J1939TpTxSa: EcucIntegerParamDef

**Figure 10.5: Configuration of Tx Channel - Part 1**

56 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 255

> max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

AUTOSAR CP R23-11

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxDtNPdu: EcucParamConfContainerDef

+subContainer

+subContainer +subContainer

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

J1939TpTxCmNPduTxConfId: EcucIntegerParamDef

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939TpTxCmNPduRef: EcucReferenceDef

J1939TpTxDtNPduTxConfId: EcucIntegerParamDef

> J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+reference

+parameter

+reference

J1939TpRxFcNPduRef: EcucReferenceDef

+destination

J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDirectNPduTxConfId: EcucIntegerParamDef

J1939TpTxDirectNPduRef: EcucReferenceDef

J1939TpTxNSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

+parameter

J1939TpTxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

**Figure 10.6: Configuration of Tx Channel - Part 2**

57 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

J1939TpTxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpTxPgDynLength: EcucBooleanParamDef

J1939TpTxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpTxChannelComMNetworkHandleRef: EcucReferenceDef

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

J1939TpTxDtNPdu: EcucParamConfContainerDef

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpTxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

+destination

+destination

+destination

Shared Pdu for bidirectional CMDT channels

+destination

+destination

+destination

+destination

+destination

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

As the [SAE J1939 Transport Layer](#page-9-3) has interfaces to the [PDU Router](#page-9-10), the configuration needs to reference the "global PDUs" (EcucPduCollection.Pdu) of the

> J1939TpRxCmNPduRef: EcucReferenceDef

J1939TpRxNSduRef: EcucReferenceDef

+reference

+reference

+reference

+reference

J1939TpRxDtNPduRef: EcucReferenceDef

+reference +destination

J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxDirectNPduRef: EcucReferenceDef

J1939TpTxCmNPduRef: EcucReferenceDef

+reference

+reference

+reference

+reference

+reference

Shared Pdu for bidirectional CMDT channels

> J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduRef: EcucReferenceDef

J1939TpTxDirectNPduRef: EcucReferenceDef

**Figure 10.7: References to PDUs**

58 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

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

<span id="page-58-5"></span>containers of the J1939Tp module that define the communication

<span id="page-58-0"></span>**10.1.1 J1939Tp**

**Included Containers**

<span id="page-58-1"></span>**10.1.2 J1939TpGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Tp\_00033]**

**SWS Item [ECUC\_J1939Tp\_00174] Parameter Name** J1939TpCancellationSupport

**Type** EcucBooleanParamDef

**Container Name** J1939TpGeneral **Parent Container** [J1939Tp](#page-58-5)

**Parent Container** [J1939TpGeneral](#page-58-4)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00042] Parameter Name** J1939TpDevErrorDetect **Parent Container** [J1939TpGeneral](#page-58-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Tp\_00127]**

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the J1939Tp (J1939 Transport Protocol) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939TpConfiguration](#page-60-2) 1 This container contains the configuration parameters and sub

paths. [J1939TpGeneral](#page-58-4) 1 This container describes the general configuration parameters of

**Description** This container describes the general configuration parameters of the J1939Tp module.

**Description** Enable transmit and receive cancellation. The APIs J1939Tp\_CancelTransmit() and

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-58-2"></span>5

59 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-58-3"></span>J1939Tp\_CancelReceive() will only be available when this parameter is enabled.

<span id="page-58-4"></span>the J1939Tp module.

**Module Name** J1939Tp

**Post-Build Variant Support** true

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-59-1"></span>configuration value shall be equal to the value in the ScheduleManager module.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Allow to configure the time for the MainFunction (in seconds). Please note: This

**Link time** –

**Post-build time** –

**Description** The function J1939Tp\_GetVersionInfo is configurable (On/Off) by this configuration

**Link time** –

**Post-build time** –

60 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Description** Switches the development error detection and notification on or off.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939TpGeneral](#page-58-4)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00051] Parameter Name** J1939TpVersionInfoApi **Parent Container** [J1939TpGeneral](#page-58-4)

**Type** EcucBooleanParamDef

<span id="page-59-0"></span>parameter.

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Tp\_00044] Parameter Name** J1939TpMainFunctionPeriod

module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all

module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all

possible source and destination addresses.

possible source and destination addresses.

<span id="page-60-3"></span>referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and

<span id="page-60-0"></span>**10.1.3 J1939TpConfiguration**

**Parent Container** [J1939Tp](#page-58-5)

<span id="page-60-1"></span>**10.1.4 J1939TpRxChannel**

**Configuration Parameters**

**SWS Item [ECUC\_J1939Tp\_00053] Container Name** J1939TpRxChannel **Parent Container** [J1939TpConfiguration](#page-60-2)

**SWS Item [ECUC\_J1939Tp\_00186] Parameter Name** J1939TpRxCancellationSupport

**Parent Container** [J1939TpRxChannel](#page-60-3)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_J1939Tp\_00052] Container Name** J1939TpConfiguration

**Container Name Multiplicity Scope / Dependency**

**Description** This container contains the configuration parameters and sub containers of the

[J1939TpRxChannel](#page-60-3) 0..\* This container describes a reception channel of the J1939Tp

[J1939TpTxChannel](#page-70-1) 0..\* This container describes a transmission channel of the J1939Tp

**Description** This container describes a reception channel of the J1939Tp module. A channel

**Description** Enable receive cancellation using the API J1939Tp\_CancelReceive() for this channel.

**Link time** –

**Post-build time** –

5

61 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

destination addresses.

<span id="page-60-2"></span>J1939Tp module that define the communication paths.

4

**Description** Destination address (DA) of this channel. This parameter is only required for channels

**Description** Enable dynamic calculation of "number of packets that can be sent" value in TP.CM\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-61-2"></span>5

62 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PduR\_J1939TpCopyRxData.

<span id="page-61-0"></span>with fixed DA which use N-PDUs with MetaData containing the DA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-61-1"></span>CTS, based on the size of buffers in upper layers reported via StartOfReception and

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** J1939TpRxDa **Parent Container** [J1939TpRxChannel](#page-60-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00188] Parameter Name** J1939TpRxDynamicBufferRatio

**Parent Container** [J1939TpRxChannel](#page-60-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Tp\_00187]**

**Parent Container** [J1939TpRxChannel](#page-60-3)

**Type** EcucBooleanParamDef

**Parameter Name** J1939TpRxDynamicBlockCalculation

**SWS Item [ECUC\_J1939Tp\_00178]**

**Type** EcucIntegerParamDef

applicable when "J1939TpRxRetrySupport" and "J1939TpRxDynamicBlockCalculation"

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable when "J1939TpRxRetrySupport" and "J1939TpRx

before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_ CTS frame, and is thus only relevant for reception of messages via CMDT. When J1939TpRxDynamicBlockCalculation is enabled, this parameter specifies a maximum for the calculated value. For further details on this parameter value see SAE J1939/21.

**Description** Percentage of available buffer that shall be used for retry. This parameter is only

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-62-1"></span>DynamicBlockCalculation" are enabled

**Description** Number of TP.DT frames the receiving J1939Tp module allows the sender to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Protocol type used by this channel. This parameter is only required for channels with

<span id="page-62-0"></span>5

63 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

fixed destination address.

are enabled.

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 80 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00189] Parameter Name** J1939TpRxPacketsPerBlock

**Parent Container** [J1939TpRxChannel](#page-60-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 16 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_J1939Tp\_00029] Parameter Name** J1939TpRxProtocolType **Parent Container** [J1939TpRxChannel](#page-60-3)

**Type** EcucEnumerationParamDef

**Type** EcucIntegerParamDef

J1939TP\_PROTOCOL\_BAM J1939 transport protocol type BAM (Broadcast

Announce Message).

the DtNPdu, and the FcNPdu.

and the DtNPdu.

J1939TP\_PROTOCOL\_CMDT J1939 transport protocol type CMDT (Connection Mode Data Transfer).

This protocol uses two N-PDUs: The CmNPdu

This protocol uses three N-PDUs: The CmNPdu,

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enable support for triggering repetition of failed transmission using TP.CM\_CTS with a

<span id="page-63-1"></span>packet number that has already been sent. Retransmission is triggered when a

sequence number is missing or a timeout occurs during reception.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Source address (SA) of this channel. This parameter is only required for channels with

5

64 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-63-0"></span>fixed SA which use N-PDUs with MetaData containing the SA.

**Range**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpRxSa **Parent Container** [J1939TpRxChannel](#page-60-3)

**Multiplicity** 0..1

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_J1939Tp\_00179]**

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Tp\_00185] Parameter Name** J1939TpRxRetrySupport **Parent Container** [J1939TpRxChannel](#page-60-3)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU consumes a meta data item of type

protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU consumes a

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU produces a meta data item of type

Please note: This sub container is only required when J1939Tp RxProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is

meta data item of type CAN\_ID\_32.

4

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

**Pre-compile time** X All Variants

channel index ComMChannelId.

**Link time** –

**Post-build time** –

[J1939TpRxCmNPdu](#page-64-1) 1 This N-PDU represents the TP.CM frame of a J1939 transport

[J1939TpRxDtNPdu](#page-65-1) 1 This N-PDU represents the TP.DT frame of a J1939 transport

[J1939TpTxFcNPdu](#page-69-1) 0..1 This N-PDU represents the TP.CM frame that is used in reverse

<span id="page-64-1"></span>5

65 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

[J1939TpRxPg](#page-66-1) 1..\* Parameter group received by the J1939 transport layer.

CAN\_ID\_32.

CAN\_ID\_32.

not configured at all.

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

<span id="page-64-0"></span>**10.1.5 J1939TpRxCmNPdu**

**SWS Item [ECUC\_J1939Tp\_00128] Container Name** J1939TpRxCmNPdu **Parent Container** [J1939TpRxChannel](#page-60-3)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00194]**

**Parent Container** [J1939TpRxChannel](#page-60-3)

**Parameter Name** J1939TpRxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU consumes a meta data item of type CAN\_ID\_32.

4 **Description** This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-65-1"></span>is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU

**Description** This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT

consumes a meta data item of type CAN\_ID\_32.

66 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-65-0"></span>**10.1.6 J1939TpRxDtNPdu**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00158] Parameter Name** J1939TpRxCmNPduRef **Parent Container** [J1939TpRxCmNPdu](#page-64-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00117] Container Name** J1939TpRxDtNPdu **Parent Container** [J1939TpRxChannel](#page-60-3)

**SWS Item [ECUC\_J1939Tp\_00129] Parameter Name** J1939TpRxCmNPduId **Parent Container** [J1939TpRxCmNPdu](#page-64-1)

**Description** The N-PDU identifier used for communication with CanIf.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**SWS Item [ECUC\_J1939Tp\_00133] Parameter Name** J1939TpRxDtNPduId **Parent Container** [J1939TpRxDtNPdu](#page-65-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-66-0"></span>**10.1.7 J1939TpRxPg**

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00134] Parameter Name** J1939TpRxDtNPduRef **Parent Container** [J1939TpRxDtNPdu](#page-65-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00050]**

**SWS Item [ECUC\_J1939Tp\_00066] Parameter Name** J1939TpRxPgDynLength

**Container Name** J1939TpRxPg **Parent Container** [J1939TpRxChannel](#page-60-3)

**Parent Container** [J1939TpRxPg](#page-66-1)

**Multiplicity** 1

**Description** The N-PDU identifier used for communication with CanIf.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Description** Parameter group received by the J1939 transport layer.

required.

**Description** This flag is set to TRUE when the N-SDU refers to a PGN with variable length.

5

67 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-66-1"></span>Please note: When this attribute is TRUE, the sub container J1939TpRxDirectNPdu is

dynamic length PGN when it has a length of less that 8 bytes. This N-PDU consumes a meta data item of type CAN\_ID\_32. Please note: This sub container is only necessary when

reception of a specific N-SDU. This N-SDU produces meta data

items of type SOURCE\_ADDRESS\_16, TARGET\_

J1939TpRxPgDynLength is TRUE.

ADDRESS\_16, and PRIORITY\_8.

<span id="page-67-1"></span>has a length of less that 8 bytes. This N-PDU consumes a meta data item of type

Please note: This sub container is only necessary when J1939TpRxPgDynLength is

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[J1939TpRxDirectNPdu](#page-67-1) 0..1 This N-PDU represents the short frame that is used for a

[J1939TpRxNSdu](#page-68-1) 1..\* This container describes the parameters that are relevant for the

**Description** This N-PDU represents the short frame that is used for a dynamic length PGN when it

68 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Tp\_00065] Parameter Name** J1939TpRxPgPGN **Parent Container** [J1939TpRxPg](#page-66-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Scope / Dependency** scope: local

<span id="page-67-0"></span>**10.1.8 J1939TpRxDirectNPdu**

**Parent Container** [J1939TpRxPg](#page-66-1)

**Configuration Parameters**

**SWS Item [ECUC\_J1939Tp\_00130] Container Name** J1939TpRxDirectNPdu

CAN\_ID\_32.

TRUE.

**Description** PGN of the referenced N-SDUs.

**Container Name Multiplicity Scope / Dependency**

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

**Value Configuration Class**

**Scope / Dependency**

**SWS Item [ECUC\_J1939Tp\_00131] Parameter Name** J1939TpRxDirectNPduId **Parent Container** [J1939TpRxDirectNPdu](#page-67-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-68-0"></span>**10.1.9 J1939TpRxNSdu**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00132] Parameter Name** J1939TpRxDirectNPduRef **Parent Container** [J1939TpRxDirectNPdu](#page-67-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00063]**

**SWS Item [ECUC\_J1939Tp\_00184] Parameter Name** J1939TpRxNSduId **Parent Container** [J1939TpRxNSdu](#page-68-1)

**Container Name** J1939TpRxNSdu **Parent Container** [J1939TpRxPg](#page-66-1)

**Description** The N-PDU identifier used for communication with CanIf.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-68-1"></span>N-SDU. This N-SDU produces meta data items of type SOURCE\_ADDRESS\_16,

**Description** This container describes the parameters that are relevant for the reception of a specific

TARGET\_ADDRESS\_16, and PRIORITY\_8.

**Description** This is a unique identifier for a received N-SDU. This Id is used in the CancelReceive

5

69 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

and ChangeParameter API call.

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-69-1"></span>transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU produces a meta data item of type CAN\_ID\_32.

Please note: This sub container is only required when J1939TpRxProtocolType is

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

**Description** This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

withAuto = true

**Description** Reference to the Pdu object representing the N-SDU.

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00069] Parameter Name** J1939TpRxNSduRef **Parent Container** [J1939TpRxNSdu](#page-68-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-69-0"></span>**10.1.10 J1939TpTxFcNPdu**

**SWS Item [ECUC\_J1939Tp\_00135] Container Name** J1939TpTxFcNPdu **Parent Container** [J1939TpRxChannel](#page-60-3)

**SWS Item [ECUC\_J1939Tp\_00168] Parameter Name** J1939TpTxFcNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

70 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Parent Container** [J1939TpTxFcNPdu](#page-69-1)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** –

**Range** 0 .. 65535

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

Ref of the corresponding J1939TpTxChannel.

**Description** This container describes a transmission channel of the J1939Tp module. A channel

**Description** Enable transmit cancellation using the API J1939Tp\_CancelTransmit() for this channel.

5

71 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

destination addresses.

**Multiplicity Configuration Class Pre-compile time** X All Variants

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X All Variants

Please note: When two channels have identical but exchanged source and destination addresses, the Pdu referenced by this parameter is shared with J1939TpTxCmNPdu

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-70-1"></span>referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-70-0"></span>**10.1.11 J1939TpTxChannel**

**SWS Item [ECUC\_J1939Tp\_00059] Container Name** J1939TpTxChannel **Parent Container** [J1939TpConfiguration](#page-60-2)

**SWS Item [ECUC\_J1939Tp\_00192] Parameter Name** J1939TpTxCancellationSupport

**Parent Container** [J1939TpTxChannel](#page-70-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00136] Parameter Name** J1939TpTxFcNPduRef **Parent Container** [J1939TpTxFcNPdu](#page-69-1)

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Destination address (DA) of this channel. This parameter is only required for channels

**Description** Enable dynamic calculation of "maximum number of packets that can be sent" value in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

72 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-71-0"></span>with fixed DA which use N-PDUs with MetaData containing the DA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-71-1"></span>TP.CM\_RTS, based on the available amount of data in upper layers reported via PduR\_

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxDa **Parent Container** [J1939TpTxChannel](#page-70-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Tp\_00191]**

**Parent Container** [J1939TpTxChannel](#page-70-1)

**Type** EcucBooleanParamDef

**Parameter Name** J1939TpTxDynamicBlockCalculation

J1939TpCopyTxData.

**SWS Item [ECUC\_J1939Tp\_00180]**

**Type** EcucIntegerParamDef

<span id="page-72-1"></span>before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_ RTS frame, and is thus only relevant for transmission of messages via CMDT. When J1939TpTxDynamicBlockCalculation is enabled, this parameter specifies a maximum for the calculated value. For further details on this parameter value see SAE J1939/21.

J1939TP\_PROTOCOL\_BAM J1939 transport protocol type BAM (Broadcast

Announce Message).

the DtNPdu, and the FcNPdu.

and the DtNPdu.

J1939TP\_PROTOCOL\_CMDT J1939 transport protocol type CMDT (Connection Mode Data Transfer).

This protocol uses two N-PDUs: The CmNPdu

This protocol uses three N-PDUs: The CmNPdu,

**SWS Item [ECUC\_J1939Tp\_00190] Parameter Name** J1939TpTxMaxPacketsPerBlock

**Description** Maximum number of TP.DT frames the transmitting J1939Tp module is ready to send

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Protocol type used by this channel. This parameter is only required for channels with

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

73 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-72-0"></span>fixed destination address.

**Parent Container** [J1939TpTxChannel](#page-70-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 255 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_J1939Tp\_00137] Parameter Name** J1939TpTxProtocolType **Parent Container** [J1939TpTxChannel](#page-70-1)

**Type** EcucEnumerationParamDef

<span id="page-73-1"></span>number that has already been sent. Retransmission is handled via the retry feature of

**SWS Item [ECUC\_J1939Tp\_00193] Parameter Name** J1939TpTxRetrySupport **Parent Container** [J1939TpTxChannel](#page-70-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxSa **Parent Container** [J1939TpTxChannel](#page-70-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 253 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_J1939Tp\_00195]**

**Parent Container** [J1939TpTxChannel](#page-70-1)

**Parameter Name** J1939TpTxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Value Configuration Class Pre-compile time** X All Variants

**SWS Item [ECUC\_J1939Tp\_00181]**

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Enable support for repetition of failed transmission using TP.CM\_CTS with a packet

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Source address (SA) of this channel. This parameter is only required for channels with

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

5

74 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

channel index ComMChannelId.

**Link time** –

<span id="page-73-0"></span>fixed SA which use N-PDUs with MetaData containing the SA.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PduR\_J1939TpCopyTxData.

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU consumes a meta data item of type

Please note: This sub container is only required when J1939Tp TxProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is

protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU produces a meta data item of type

protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU produces a meta

4

[J1939TpRxFcNPdu](#page-74-1) 0..1 This N-PDU represents the TP.CM frame that is used in reverse

[J1939TpTxCmNPdu](#page-75-1) 1 This N-PDU represents the TP.CM frame of a J1939 transport

[J1939TpTxDtNPdu](#page-76-1) 1 This N-PDU represents the TP.DT frame of a J1939 transport

[J1939TpTxPg](#page-77-1) 1..\* Parameter group transmitted by the J1939 transport layer.

**Description** This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

CAN\_ID\_32.

CAN\_ID\_32.

not configured at all.

data item of type CAN\_ID\_32.

<span id="page-74-1"></span>transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-PDU consumes a meta data item of type CAN\_ID\_32. Please note: This sub container is only required when J1939TpTxProtocolType is

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-74-0"></span>**10.1.12 J1939TpRxFcNPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_J1939Tp\_00144] Container Name** J1939TpRxFcNPdu **Parent Container** [J1939TpTxChannel](#page-70-1)

**SWS Item [ECUC\_J1939Tp\_00145] Parameter Name** J1939TpRxFcNPduId **Parent Container** [J1939TpRxFcNPdu](#page-74-1)

**Description** The N-PDU identifier used for communication with CanIf.

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

75 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

Please note: When two channels have identical but exchanged source and destination addresses, the Pdu referenced by this parameter is shared with J1939TpRxCmNPdu

<span id="page-75-1"></span>is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

Ref of the corresponding J1939TpRxChannel.

**Description** This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM

**Pre-compile time** X All Variants

**Post-build time** –

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-75-0"></span>**10.1.13 J1939TpTxCmNPdu**

**SWS Item [ECUC\_J1939Tp\_00138] Container Name** J1939TpTxCmNPdu **Parent Container** [J1939TpTxChannel](#page-70-1)

**SWS Item [ECUC\_J1939Tp\_00170] Parameter Name** J1939TpTxCmNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

76 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Parent Container** [J1939TpTxCmNPdu](#page-75-1)

**SWS Item [ECUC\_J1939Tp\_00146] Parameter Name** J1939TpRxFcNPduRef **Parent Container** [J1939TpRxFcNPdu](#page-74-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-76-1"></span>is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU

**Description** This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT

produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**SWS Item [ECUC\_J1939Tp\_00139] Parameter Name** J1939TpTxCmNPduRef **Parent Container** [J1939TpTxCmNPdu](#page-75-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-76-0"></span>**10.1.14 J1939TpTxDtNPdu**

**SWS Item [ECUC\_J1939Tp\_00142] Container Name** J1939TpTxDtNPdu **Parent Container** [J1939TpTxChannel](#page-70-1)

**SWS Item [ECUC\_J1939Tp\_00171] Parameter Name** J1939TpTxDtNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

77 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Parent Container** [J1939TpTxDtNPdu](#page-76-1)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00143] Parameter Name** J1939TpTxDtNPduRef **Parent Container** [J1939TpTxDtNPdu](#page-76-1)

**Description** Reference to the Pdu object representing the N-PDU.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-77-1"></span>Please note: When this attribute is TRUE, the sub container J1939TpTxDirectNPdu is

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00070]**

**SWS Item [ECUC\_J1939Tp\_00148] Parameter Name** J1939TpTxPgDynLength

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Tp\_00150] Parameter Name** J1939TpTxPgPGN **Parent Container** [J1939TpTxPg](#page-77-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Description** PGN of the referenced N-SDUs.

**Description** Parameter group transmitted by the J1939 transport layer.

required.

**Description** This flag is set to TRUE when the N-SDU refers to a PGN with variable length.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

78 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name** J1939TpTxPg **Parent Container** [J1939TpTxChannel](#page-70-1)

**Parent Container** [J1939TpTxPg](#page-77-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-77-0"></span>**10.1.15 J1939TpTxPg**

**Configuration Parameters**

dynamic length PGN when it has a length of less that 8 bytes. This N-PDU produces a meta data item of type CAN\_ID\_32. Please note: This sub container is only necessary when

transmission of a specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_

J1939TpTxPgDynLength is TRUE.

ADDRESS\_16, and PRIORITY\_8.

<span id="page-78-1"></span>has a length of less that 8 bytes. This N-PDU produces a meta data item of type CAN\_

Please note: This sub container is only necessary when J1939TpTxPgDynLength is

4

[J1939TpTxDirectNPdu](#page-78-1) 0..1 This N-PDU represents the short frame that is used for a

[J1939TpTxNSdu](#page-79-1) 1..\* This container describes the parameters that are relevant for the

**Description** This N-PDU represents the short frame that is used for a dynamic length PGN when it

**Scope / Dependency** scope: local

<span id="page-78-0"></span>**10.1.16 J1939TpTxDirectNPdu**

**Parent Container** [J1939TpTxPg](#page-77-1)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00141] Parameter Name** J1939TpTxDirectNPduRef **Parent Container** [J1939TpTxDirectNPdu](#page-78-1)

**SWS Item [ECUC\_J1939Tp\_00140] Container Name** J1939TpTxDirectNPdu

**SWS Item [ECUC\_J1939Tp\_00169] Parameter Name** J1939TpTxDirectNPduTxConfId

**Parent Container** [J1939TpTxDirectNPdu](#page-78-1)

ID\_32.

TRUE.

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

withAuto = true

**Description** Reference to the Pdu object representing the N-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

79 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

4

**Description** This container describes the parameters that are relevant for the transmission of a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-79-1"></span>specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

80 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Tp\_00147]**

**SWS Item [ECUC\_J1939Tp\_00149] Parameter Name** J1939TpTxNSduId **Parent Container** [J1939TpTxNSdu](#page-79-1)

**Description** The N-SDU identifier used for communication with PduR.

withAuto = true

**Description** Reference to the Pdu object representing the N-SDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Container Name** J1939TpTxNSdu **Parent Container** [J1939TpTxPg](#page-77-1)

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Tp\_00151] Parameter Name** J1939TpTxNSduRef **Parent Container** [J1939TpTxNSdu](#page-79-1)

**Type** Reference to Pdu

<span id="page-79-0"></span>**10.1.17 J1939TpTxNSdu**

4

81 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

**Scope / Dependency** scope: local

**No Included Containers**

<span id="page-81-0"></span>**A Not Applicable Requirements**

*00440, SRS\_BSW\_00447, SRS\_BSW\_00449, SRS\_BSW\_00453)*

**[SWS\_J1939Tp\_NA]** dThese requirements are not applicable to this specification.c*(SRS\_J1939\_NA, SRS\_J1939\_00005, SRS\_J1939\_00007, SRS\_J1939\_- 00008, SRS\_J1939\_00009, SRS\_J1939\_00012, SRS\_J1939\_00013, SRS\_J1939\_- 00014, SRS\_J1939\_00015, SRS\_J1939\_00016, SRS\_J1939\_00017, SRS\_J1939\_- 00026, SRS\_J1939\_00027, SRS\_J1939\_00028, SRS\_J1939\_00029, SRS\_J1939\_- 00030, SRS\_J1939\_00031, SRS\_J1939\_00032, SRS\_J1939\_00033, SRS\_J1939\_- 00034, SRS\_J1939\_00035, SRS\_J1939\_00036, SRS\_J1939\_00037, SRS\_J1939\_- 00050, SRS\_J1939\_00051, SRS\_BSW\_00005, SRS\_BSW\_00161, SRS\_BSW\_- 00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_- 00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00347, SRS\_BSW\_- 00375, SRS\_BSW\_00377, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_- 00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00423, SRS\_BSW\_- 00427, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_-*

82 of 82 Document ID 425: AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer