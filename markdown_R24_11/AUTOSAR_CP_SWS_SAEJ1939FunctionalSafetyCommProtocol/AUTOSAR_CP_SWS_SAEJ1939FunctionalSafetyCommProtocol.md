AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

Specification of a Functional

Handler for SAE J1939

• Initial Release

**Document Change History**

1 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

Safety Communication Protocol

**Document Title**

2024-11-27 R24-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1106

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[1 Introduction and Functional Overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related Documentation](#page-10-0) 11

[4 Constraints and Assumptions](#page-12-0) 13

[5 Dependencies to Other Modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional Specification](#page-16-0) 17

[8 API Specification](#page-25-0) 26

3 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

[8.1 API Parameter Checking](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2 Imported Types](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3 Type Definitions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 J1939Fscp\\_ConfigType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Module Handling](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Initialization](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Timing Related Functionality](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [7.3 Message Handling](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Message Transmission](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Message Reception](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.3 Timing Supervision](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4 Error Classification](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.1 Development Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.2 Runtime Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.3 Production Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.4 Extended Production Errors](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25 [7.5 Security Events](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related Specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to Car Domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code File Structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header File Structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Functional Safety Communication Protocol](#page-4-1) . . . . . . . . . . . . . . . . . 5 [1.1.1 Functional Safety for Non-Segmented SAE J1939 Messages](#page-4-2) . 5 [1.1.1.1 Example 1](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.1.2 SAE J1939 Functional Safety Protocol BSW Module](#page-6-1) . . . . . . 7 [1.2 SAE J1939 Terminology](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[8.4 Function Definitions](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.4.1 J1939Fscp\\_Init](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.2 J1939Fscp\\_DeInit](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.3 J1939Fscp\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.4.4 J1939Fscp\\_Transmit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5 Callback Notifications](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5.1 J1939Fscp\\_RxIndication](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.5.2 J1939Fscp\\_TxConfirmation](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [8.6 Scheduled Functions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.1 J1939Fscp\\_MainFunction](#page-31-1) . . . . . . . . . . . . . . . . . . . . . 32 [8.7 Expected Interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7.1 Mandatory Interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7.2 Optional Interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[9 Sequence Diagrams](#page-34-0) 35

[10 Configuration Specification](#page-36-0) 37

[A Not applicable requirements](#page-58-0) 59

[B Change History of AUTOSAR Traceable Items](#page-59-0) 60

4 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

[lease R24-11](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [B.1.1 Added Specification Items in R24-11](#page-59-2) . . . . . . . . . . . . . . . 60 [B.1.2 Changed Specification Items in R24-11](#page-59-3) . . . . . . . . . . . . . 60 [B.1.3 Deleted Specification Items in R24-11](#page-60-0) . . . . . . . . . . . . . . 61 [B.1.4 Added Constraints in R24-11](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 [B.1.5 Changed Constraints in R24-11](#page-60-2) . . . . . . . . . . . . . . . . . 61 [B.1.6 Deleted Constraints in R24-11](#page-60-3) . . . . . . . . . . . . . . . . . . 61

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-59-1)

[10.1 Containers and configuration parameters](#page-36-1) . . . . . . . . . . . . . . . . . . 37 [10.1.1 J1939Fscp](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.2 J1939FscpGeneral](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.3 J1939FscpConfigSet](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [10.1.4 J1939FscpRxChannel](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [10.1.5 J1939FscpRxPg](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.6 J1939FscpSdgRxPdu](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [10.1.7 J1939FscpSdmRxPdu](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [10.1.8 J1939FscpShmRxPdu](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [10.1.9 J1939FscpTxChannel](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.10 J1939FscpTxPg](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.1.11 J1939FscpSdgTxPdu](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [10.1.12 J1939FscpSdmTxPdu](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [10.1.13 J1939FscpShmTxPdu](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 Configuration Constraints](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58

[9.1 Message Transmission](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [9.2 Message Reception](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.3 Signal Group Transformation](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-4-0"></span>**1 Introduction and Functional Overview**

the service layer and its location is shown in [Figure](#page-4-3) [1.1.](#page-4-3)

[cation Protocol](#page-8-2).

System Template].

[SAE J1939-76](#page-9-5) specification.

This specification describes the functionality, API, and the configuration of the AU-TOSAR [Basic Software](#page-8-1) Module [SAE J1939 Functional Safety Communi-](#page-8-2)

This module provides services for initialization, [Safety Data Group](#page-9-0) ([SDG](#page-9-1)) operations, [Safety Header Message](#page-9-2)/[Safety Data Message](#page-9-3) processing, time supervision between producer and consumer application [SWCs](#page-9-4), and error management per

Please note: Throughout this specification, the abbreviation [SDG](#page-9-1) refers to an [SAE](#page-9-5) [J1939-76](#page-9-5) [Safety Data Group](#page-9-0) in the remainder of this document, please don't confuse this abbreviation with the special data group described in the [\[1,](#page-10-2) CP TPS

The [SAE J1939 Functional Safety Communication Protocol](#page-8-2) belongs to

<span id="page-4-3"></span>**Figure 1.1: J1939 Functional Safety Communication Protocol**

The [E2E](#page-8-3) PROFILE\_76 has been introduced for [E2E](#page-8-3) protection of [J1939](#page-9-6) messages. A

[SAE J1939-76](#page-9-5) defines a message that allows applications to satisfy functional safety requirements depending on the level of functional safety needed. This message is the [Safety Header Message](#page-9-2) ([SHM](#page-9-7), [PGN](#page-8-5) = 0x0E00), and it is paired with an ordinary [SAE J1939](#page-9-6) message that requires functional safety coverage, referred to as the

5 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

description of this new profile is provided in the [E2E Protocol](#page-8-4).

<span id="page-4-1"></span>**1.1 Functional Safety Communication Protocol**

<span id="page-4-2"></span>**1.1.1 Functional Safety for Non-Segmented SAE J1939 Messages**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[Safety Data Message](#page-9-3) ([SDM](#page-9-8)). The [SDM](#page-9-8) can have at maximum 8 bytes of data. The [SHM](#page-9-7) includes the sequence number, CRC, and enough information from the CAN ID to associate it with the [SDM](#page-9-8). Together, the [SHM](#page-9-7) and [SDM](#page-9-8) are referred to as the [Safety](#page-9-0)

The transmission of the [SHM](#page-9-7) precedes the transmission of the associated [SDM](#page-9-8). The [SDM](#page-9-8) must be transmitted within a specified duration ([SRVT](#page-9-9)) of the transmission of the associated [SHM](#page-9-7). Network nodes that receive the [SDG](#page-9-1) will validate the data in the [SHM](#page-9-7) before using the data in the [SDM](#page-9-8). Network nodes that are not interested in checking the

The [SDM](#page-9-8) message corresponds to the J1939ProtectedIPdu in the [\[1,](#page-10-2) CP TPS System Template], which contains the payload of the specific [PGN](#page-8-5) that requires protection. The ISignalIPdu linked to a J1939ProtectedIPdu in the [\[1,](#page-10-2) CP TPS System Template] corresponds to the [J1939-76](#page-9-5) [SDG](#page-9-1), and contains both, the parts of the [SHM](#page-9-7) provided by the upper layer of [SAE J1939 Functional Safety Communi](#page-8-2)[cation Protocol](#page-8-2) (more specifically: the [E2E](#page-8-3) protection layers) and the payload of the [SDM](#page-9-8) provided by the application. After derivation, the [SDG](#page-9-1) is represented by a ComIPdu that is referenced by [J1939FscpSdgRxPdu](#page-45-1).[J1939FscpSdgRxPduRef](#page-46-1) or

[Figure](#page-5-0) [1.2](#page-5-0) shows the layout of the ISignalIPdu or ComIPdu, and how it maps to the

<span id="page-5-0"></span>**Figure 1.2: ComIPdu Layout**

[PGN](#page-8-5) protection is performed by using the [E2E Transformer](#page-8-6), which in the case of CAN signals requires the introduction of ISignalGroups to represent [SAE J1939](#page-9-6) messages. Additionally, the [COM Based Transformer](#page-8-7) is required for serialization which is the first in the transformation chain. The following is an example of how the [I-PDU](#page-8-8) layout of [J1939](#page-9-6) [PG](#page-8-9) EEC1 must be modeled for [E2E](#page-8-3) protection to meet the [SAE](#page-9-5)

The [PGN](#page-8-5) must be modeled as an ISignalGroup which is mapped to a data element of a Sender-Receiver interface of data type implementation record. In this case, the

6 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

functional safety for the [SDM](#page-9-8) can ignore the [SHM](#page-9-7) and still process the [SDM](#page-9-8).

[J1939FscpSdgTxPdu](#page-52-1).[J1939FscpSdgTxPduRef](#page-53-0) via a global Pdu.

[Data Group](#page-9-0) ([SDG](#page-9-1)).

[SDG](#page-9-1).

[J1939-76](#page-9-5) specification.

See [Section](#page-6-0) [1.1.1.1](#page-6-0) for an example.

transformer chain must follow this order:

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

(bits)

Please note that [CRC](#page-8-10) calculation is performed by the [CRC Library](#page-8-11), which is called by the [E2E Library](#page-8-12), which in turn is used by the [E2E Transformer](#page-8-6). For [SAE](#page-9-5)

[J1939-76](#page-9-5), [CRC](#page-8-10) calculation uses the whole message (8 bytes or less).

Byte # SP Label SP Length

1 Engine Torque Mode 4

 Driver's Demand Engine - Percent Torque 8 Actual Engine - Percent Torque 8 4-5 Engine Speed 16 Source Address of Controlling Device for Engine Control 8 Engine Starter Mode 4

8 Engine Demand - Percent Torque 8 **Table 1.1: EEC1 IPdu Signal Layout**

<span id="page-6-1"></span>**1.1.2 SAE J1939 Functional Safety Protocol BSW Module**

<span id="page-6-2"></span>**1.2 SAE J1939 Terminology**

• 'I-PDU' replaces '[parameter group](#page-8-13)'

AUTOSAR:

Actual Engine - Percent Torque (Fractional) 4

reserved 4

The [SAE J1939 Functional Safety Communication Protocol](#page-8-2) handles transmitting and receiving [SDGs](#page-9-1) (both [SHMs](#page-9-7) and [SDMs](#page-9-8)). For transmitted messages that require functional safety protection, the [SAE J1939 Functional Safety](#page-8-2) [Communication Protocol](#page-8-2) determines the values of the data fields in the [SHM](#page-9-7) for the associated [SDM](#page-9-8). For received [SDGs](#page-9-1), the [SAE J1939 Functional Safety](#page-8-2) [Communication Protocol](#page-8-2) validates the data fields in the [SHM](#page-9-7) of a received [SDG](#page-9-1) and reports the status to the data fields in the [SDM](#page-9-8). In other words, the module splits

The terminology of [J1939](#page-9-6) differs noticeably from the usual AUTOSAR terminology. For consistency reasons, this introduction used the terms of the [J1939](#page-9-6) specification, while the remainder of this specification will use terms that are more common within

7 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

the [SDG](#page-9-1) during transmission and combines the [SHM](#page-9-7) and [SDM](#page-9-8) during reception.

The PGN F004 (EEC1) defines the following signals:

1. [COM Based Transformer](#page-8-7)

2. [E2E Transformer](#page-8-6)

<span id="page-6-0"></span>**1.1.1.1 Example 1**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

• 'ISignalIPdu' describes the data of the [SDG](#page-9-1) ([SHM](#page-9-7) + [SDM](#page-9-8))

• 'ISignalGroup' describes the set of [parameters](#page-8-14) that need to be protected

8 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

• 'J1939ProtectedIPdu' describes the data of the [SDM](#page-9-8)

• 'ISignal' describes a single [parameter](#page-8-14)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

<span id="page-8-37"></span><span id="page-8-35"></span>CanIf CAN Interface, see [\[5,](#page-10-6) CP SWS CAN Interface] COM Communication module, see [\[6,](#page-10-7) CP SWS COM]

CrcLib CRC Library, see [\[8,](#page-10-9) CP SWS CRC Library]

E2ELib E2E Library, see [\[11,](#page-10-12) CP SWS E2E Library] E2EProtocol E2E Protocol, see [\[12,](#page-10-13) FO PRS E2E Protocol] E2EXf E2E Transformer, see [\[13,](#page-10-14) CP SWS E2E Transformer] EcuM ECU State Manager, see [\[14,](#page-10-15) CP SWS ECU State Manager] EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-8-5) J1939Fscp [SAE J1939](#page-9-6) Functional Safety Communication Protocol (this module)

<span id="page-8-10"></span>CRC Cyclic Redundancy Check, a very common check sum

<span id="page-8-17"></span>Default Error Tracer] DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-8-5)

MetaDataItem A single item of [meta data](#page-8-24) of defined type and size

<span id="page-8-24"></span><span id="page-8-23"></span><span id="page-8-2"></span>physical unit

known as I-PDU

<span id="page-8-31"></span>PduR PDU Router, see [\[15,](#page-10-16) CP SWS PDU Router]

<span id="page-8-27"></span>PDU2 [J1939](#page-9-6) PDU Type 2, this kind of [PG](#page-8-9) can only be sent as broadcast

<span id="page-8-30"></span>layout ([PDU1](#page-8-26)/[PDU2](#page-8-27)) of the [PGN](#page-8-5)

PRI Priority, part of the 29 bit identifier of [SAE J1939](#page-9-6) messages

<span id="page-8-28"></span><span id="page-8-21"></span>SA Source Address, part of the 29 bit identifier of [SAE J1939](#page-9-6) messages SAE Society of Automotive Engineers (in charge of [J1939](#page-9-6) specification)

ComXf COM Based Transformer, see [\[7,](#page-10-8) CP SWS COM Based Transformer]

cluded in the [\[2,](#page-10-3) AUTOSAR Glossary].

<span id="page-8-40"></span>BSW Basic Software (module)

Acronym / Abbreviation Description

The glossary below includes terms and acronyms and abbreviations relevant to the [SAE](#page-8-2) [J1939 Functional Safety Communication Protocol](#page-8-2) module that are not in-

<span id="page-8-39"></span>CAN ID CAN identifier according to [\[3,](#page-10-4) ISO 11898] with 11 or 29 bits, the latter being defined by [\[4,](#page-10-5)

<span id="page-8-20"></span>DA Destination Address, part of the 29 bit [CAN identifier](#page-8-22) of [SAE J1939](#page-9-6) messages DEM Diagnostic Event Manager, stores DTCs containing diagnostic events and test results, and

<span id="page-8-33"></span>DET Default Error Tracer, supports development and runtime error reporting, see [\[10,](#page-10-11) CP SWS

<span id="page-8-3"></span>E2E End-to-End protection, a safety concept which can be used to achieve higher (A)SIL levels

<span id="page-8-29"></span><span id="page-8-16"></span>MetaData Meta data transferred alongside a PDU, consisting of a set of [meta data items](#page-8-23)

<span id="page-8-14"></span>Parameter Parameter, [SAE J1939](#page-9-6) term for a signal, including defined scale, limits, offset, and

<span id="page-8-13"></span>Parameter Group A Parameter Group is a message of the [SAE J1939](#page-9-6) application layer. Each Parameter

<span id="page-8-26"></span>PDU1 [J1939](#page-9-6) PDU Type 1, this kind of [PG](#page-8-9) can be sent to a specific [destination address](#page-8-25)

<span id="page-8-19"></span>PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-8-5) which further identifies [PDU2](#page-8-27) [PG](#page-8-9) which

<span id="page-8-5"></span>PGN Parameter Group Number, unique identifier (18 bits: [EDP](#page-8-16), [DP](#page-8-17), [PDUF](#page-8-18), [PDUS](#page-8-19)) of an [SAE](#page-9-6)

5

9 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-8-9"></span>cannot have a [destination address](#page-8-25) PG [Parameter Group](#page-8-13), [SAE J1939](#page-9-6) term for a specific message layout

<span id="page-8-18"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-8-5) which identifies the [PG](#page-8-9) and determines the

<span id="page-8-8"></span>PDU Protocol Data Unit, a message transferred between the layers of the AUTOSAR stack, also

Group contains several [Parameters](#page-8-14) (signals), and is uniquely identified by the [PGN](#page-8-5).

[J1939](#page-9-6) [Parameter Group](#page-8-13) that is contained in the payload of many [J1939](#page-9-6) protocol

<span id="page-8-38"></span><span id="page-8-15"></span>messages and in the 29bit [CAN identifier](#page-8-22) of [SAE J1939](#page-9-6) messages.

<span id="page-8-36"></span><span id="page-8-34"></span><span id="page-8-22"></span><span id="page-8-7"></span><span id="page-8-1"></span>SAE J1939-21] to consist of [Priority](#page-8-15), [EDP](#page-8-16), [DP](#page-8-17), [PDUF](#page-8-18), [PDUS](#page-8-19)/[DA](#page-8-20), and [SA](#page-8-21).

<span id="page-8-32"></span><span id="page-8-25"></span><span id="page-8-12"></span><span id="page-8-11"></span><span id="page-8-6"></span><span id="page-8-4"></span>associated information, see [\[9,](#page-10-10) CP SWS Diagnostic Event Manager]

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

<span id="page-9-6"></span>SAE J1939 Serial control and communications standard for heavy duty vehicle networks created by the

<span id="page-9-5"></span>SAE J1939-76 Functional safety communications protocol layer created by the [SAE](#page-8-28), see [\[17,](#page-10-18) SAE

<span id="page-9-9"></span>SRVT Safety-Relevant Validation Time, which passes between the [SHM](#page-9-7) and the [SDM](#page-9-8) of an [SDG](#page-9-1)

**Table 2.1: Acronyms and Abbreviations**

10 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-9-1"></span>SDG [SAE J1939-76](#page-9-5) Safety Data Group, consisting of an [SHM](#page-9-7) followed by an [SDM](#page-9-8)

<span id="page-9-10"></span><span id="page-9-0"></span>[SAE](#page-8-28), see [\[16,](#page-10-17) SAE J1939]

<span id="page-9-8"></span><span id="page-9-7"></span>SDM [SAE J1939-76](#page-9-5) Safety Data Message, part of an [SDG](#page-9-1) SHM [SAE J1939-76](#page-9-5) Safety Header Message, part of an [SDG](#page-9-1)

<span id="page-9-4"></span>SW-C AUTOSAR Software Component (of the Application)

<span id="page-9-11"></span>J1939-76] SchM Basic Software Schedule Manager, part of the RTE

SAE J1939-21 Data link layer for CAN 2.0 created by the [SAE](#page-8-28), see [\[4,](#page-10-5) SAE J1939-21]

SNA Signal Not Available, all bits set to 1 in [SAE J1939](#page-9-6) [PGs](#page-8-9)/[Parameters](#page-8-14) SPN Suspect Parameter Number, unique identifier of an [SAE J1939](#page-9-6) [Parameter](#page-8-14)

<span id="page-9-3"></span><span id="page-9-2"></span>according to [SAE J1939-76](#page-9-5)

Acronym / Abbreviation Description

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-10-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-6"></span>[4] SAE J1939-21 Data Link Layer

[5] Specification of CAN Interface

<span id="page-10-7"></span>[6] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-10-9"></span>[8] Specification of CRC Routines

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-10-8"></span>[7] Specification of COM Based Transformer

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-10-11"></span>[10] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_E2ELibrary

AUTOSAR\_FO\_PRS\_E2EProtocol

<span id="page-10-14"></span>[13] Specification of Module E2E Transformer AUTOSAR\_CP\_SWS\_E2ETransformer

AUTOSAR\_CP\_SWS\_ECUStateManager

[18] General Specification of Basic Software Modules

<span id="page-10-19"></span>[17] SAE J1939-76 Functional Safety Communications Protocol

<span id="page-10-15"></span>[14] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-13"></span>[12] E2E Protocol Specification

<span id="page-10-16"></span>[15] Specification of PDU Router

<span id="page-10-10"></span>[9] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_COMBasedTransformer

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-10-12"></span>[11] Specification of SW-C End-to-End Communication Protection Library

<span id="page-10-18"></span><span id="page-10-17"></span>[16] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

11 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-10-2"></span>[1] System Template

<span id="page-10-3"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-10-5"></span><span id="page-10-4"></span>[3] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-11-1"></span>[19] Layered Software Architecture

AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-5"></span>[23] Specification of Standard Types

<span id="page-11-6"></span>[24] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-11-0"></span>**3.2 Related Specification**

[munication Protocol](#page-8-2).

[Protocol](#page-8-2).

<span id="page-11-4"></span>[22] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-2"></span>[20] Requirements on BSW Modules for SAE J1939

<span id="page-11-3"></span>[21] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on [Basic Software](#page-8-1) modules [\[18,](#page-10-19) CP SWS BSW General], which is also valid for [SAE J1939 Functional Safety Com-](#page-8-2)

Thus, the specification [\[18,](#page-10-19) CP SWS BSW General] shall be considered as additional and required specification for [SAE J1939 Functional Safety Communication](#page-8-2)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-12-0"></span>**4 Constraints and Assumptions**

and 4.4 "SAE J1939 PG Constraints" of [SAE J1939-76](#page-9-5).

[tional Safety Communication Protocol](#page-8-2):

vised directly by the application.

<span id="page-12-2"></span>**4.2 Applicability to Car Domains**

construction vehicles. It is not used in passenger cars.

The [SAE J1939 Functional Safety Communication Protocol](#page-8-2) is specified in accordance with [SAE J1939-76](#page-9-5), which is able to satisfy the functional safety standards IEC 61508-2:2010 (up to SIL 3) and the industrial safety communication standard IEC 61784-3:2016. It is up to the system designer to perform the analysis and determine if the [SAE J1939 Functional Safety Communication Protocol](#page-8-2), the [E2E](#page-8-3) protection layers and their integration into the AUTOSAR architecture satisfy the functional safety goals. Some limitations are described in sections 4.3 "Limitations"

Please note that due to the architecture of AUTOSAR, the [SAE J1939 Functional](#page-8-2) [Safety Communication Protocol](#page-8-2) can only detect a subset of the IEC 61784- 3 Communication Errors listed in table A1 in appendix A.1 "Qualitative Analysis" of [SAE J1939-76](#page-9-5). The majority of the communication errors are detected by the [E2E](#page-8-3) protection layers, and only these can be reported directly to the application alongside

The following communication errors are detected directly by the [SAE J1939 Func-](#page-8-2)

**Unacceptable Delay** is detected only for the [SRVT](#page-9-9), and is reported via runtime error

**Addressing** may be reported via runtime errors [J1939FSCP\\_E\\_UNKNOWN\\_PGN](#page-24-5),

An AUTOSAR ECU may also entirely ignore the [SHM](#page-9-7) by configuring the [SDM](#page-9-8) as ordinary

[J1939](#page-9-6) is developed by the [SAE](#page-8-28) as a standard for heavy-duty on-highway, farming, and

13 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

[J1939FSCP\\_E\\_TIMEOUT\\_RX\\_SRVT](#page-24-4). The SCT has to be measured and super-

[J1939FSCP\\_E\\_NO\\_SDM\\_RECEIVED](#page-24-6), or [J1939FSCP\\_E\\_NO\\_SHM\\_RECEIVED](#page-24-7), or may result in silently dropping a message, depending on the actually observed

<span id="page-12-1"></span>**4.1 Limitations**

the data as overlayed errors.

problem.

communication message.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-13-0"></span>**5 Dependencies to Other Modules**

[face](#page-8-36) ([CanIf](#page-8-37)).

General].

General].

<span id="page-13-1"></span>**5.1 File Structure**

<span id="page-13-2"></span>**5.1.1 Code File Structure**

<span id="page-13-3"></span>**5.1.2 Header File Structure**

The [\[19,](#page-11-1) EXP Layered Software Architecture] shows an overview of the neighboring modules of the [SAE J1939 Functional Safety Communication Protocol](#page-8-2).

The [SAE J1939 Functional Safety Communication Protocol](#page-8-2) module [\(](#page-8-29) [J1939Fscp](#page-8-29)) has direct interfaces and/or configuration dependencies towards the [PDU](#page-8-30) [Router](#page-8-30) ([PduR](#page-8-31)) and the [Default Error Tracer](#page-8-32) ([DET](#page-8-33)). Besides these, there are also indirect dependencies towards the [Communication](#page-8-34) ([COM](#page-8-35)) and the [CAN Inter-](#page-8-36)

The [SAE J1939 Functional Safety Communication Protocol](#page-8-2) module in-

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[18,](#page-10-19) SWS BSW

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[18,](#page-10-19) SWS BSW

14 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

cludes header files of the [PDU Router](#page-8-30) and the [Default Error Tracer](#page-8-32).

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[\[CP\\_SWS\\_J1939Fscp\\_00006\]](#page-18-2) [\[CP\\_SWS\\_J1939Fscp\\_00008\]](#page-18-3)

[\[CP\\_SWS\\_J1939Fscp\\_90013\]](#page-24-8)

[\[CP\\_SWS\\_J1939Fscp\\_00007\]](#page-18-4)

[\[CP\\_SWS\\_J1939Fscp\\_90013\]](#page-24-8)

[\[CP\\_SWS\\_J1939Fscp\\_00002\]](#page-25-3) [\[CP\\_SWS\\_J1939Fscp\\_00027\]](#page-29-2)

[\[CP\\_SWS\\_J1939Fscp\\_90007\]](#page-28-1)

[\[CP\\_SWS\\_J1939Fscp\\_90012\]](#page-23-3) [\[CP\\_SWS\\_J1939Fscp\\_90013\]](#page-24-8)

[\[CP\\_SWS\\_J1939Fscp\\_00013\]](#page-23-4)

[\[CP\\_SWS\\_J1939Fscp\\_00014\]](#page-19-3) [\[CP\\_SWS\\_J1939Fscp\\_00028\]](#page-20-0)

[\[CP\\_SWS\\_J1939Fscp\\_00010\]](#page-19-4) [\[CP\\_SWS\\_J1939Fscp\\_00011\]](#page-20-1) [\[CP\\_SWS\\_J1939Fscp\\_00014\]](#page-19-3) [\[CP\\_SWS\\_J1939Fscp\\_00015\]](#page-20-2) [\[CP\\_SWS\\_J1939Fscp\\_00016\]](#page-20-3) [\[CP\\_SWS\\_J1939Fscp\\_00017\]](#page-21-1) [\[CP\\_SWS\\_J1939Fscp\\_00027\]](#page-29-2) [\[CP\\_SWS\\_J1939Fscp\\_00028\]](#page-20-0)

[\[CP\\_SWS\\_J1939Fscp\\_00005\]](#page-18-5) [\[CP\\_SWS\\_J1939Fscp\\_00012\]](#page-21-2) [\[CP\\_SWS\\_J1939Fscp\\_00020\]](#page-22-0) [\[CP\\_SWS\\_J1939Fscp\\_00021\]](#page-21-3) [\[CP\\_SWS\\_J1939Fscp\\_00022\]](#page-22-1) [\[CP\\_SWS\\_J1939Fscp\\_00023\]](#page-22-2) [\[CP\\_SWS\\_J1939Fscp\\_00024\]](#page-22-3) [\[CP\\_SWS\\_J1939Fscp\\_00025\]](#page-22-4) [\[CP\\_SWS\\_J1939Fscp\\_00026\]](#page-22-5)

The following tables reference the requirements specified in [\[20,](#page-11-2) RS SAE J1939] (Requirements on BSW Modules for SAE J1939) and [\[21,](#page-11-3) RS BSW General] and links to

<span id="page-14-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

configuration and conditions for

function to read out the version information of a dedicated module

detecting an error

implementation

<span id="page-14-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[CP\\_SWS\\_J1939Fscp\\_90012\]](#page-23-3)

<span id="page-14-9"></span><span id="page-14-8"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_J1939Fscp\\_90012\]](#page-23-3) **[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_J1939Fscp\\_90012\]](#page-23-3)

<span id="page-14-11"></span><span id="page-14-6"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[CP\\_SWS\\_J1939Fscp\\_90013\]](#page-24-8) **[SRS\_BSW\_00478]** Timing limits of main functions [\[CP\\_SWS\\_J1939Fscp\\_00001\]](#page-32-3)

<span id="page-14-1"></span>**[SRS\_J1939\_00057]** SDG Transmission [\[CP\\_SWS\\_J1939Fscp\\_00003\]](#page-17-0)

<span id="page-14-2"></span>**[SRS\_J1939\_00058]** SDG Reception [\[CP\\_SWS\\_J1939Fscp\\_00004\]](#page-17-1)

5

15 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-14-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-4"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-14-10"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-14-5"></span>**[SRS\_J1939\_00049]** J1939 Modules shall support Meta Data

<span id="page-14-12"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

the fulfillment of these.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[\[CP\\_SWS\\_J1939Fscp\\_00009\]](#page-19-5) [\[CP\\_SWS\\_J1939Fscp\\_00011\]](#page-20-1) [\[CP\\_SWS\\_J1939Fscp\\_00013\]](#page-23-4) [\[CP\\_SWS\\_J1939Fscp\\_00015\]](#page-20-2) [\[CP\\_SWS\\_J1939Fscp\\_00016\]](#page-20-3) [\[CP\\_SWS\\_J1939Fscp\\_00017\]](#page-21-1) [\[CP\\_SWS\\_J1939Fscp\\_00018\]](#page-21-4)

[\[CP\\_SWS\\_J1939Fscp\\_00009\]](#page-19-5) [\[CP\\_SWS\\_J1939Fscp\\_00012\]](#page-21-2) [\[CP\\_SWS\\_J1939Fscp\\_00013\]](#page-23-4) [\[CP\\_SWS\\_J1939Fscp\\_00021\]](#page-21-3) [\[CP\\_SWS\\_J1939Fscp\\_00022\]](#page-22-1)

[\[CP\\_SWS\\_J1939Fscp\\_00025\]](#page-22-4)

4

**Table 6.1: Requirements Tracing**

16 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[SRS\_J1939\_00059]** Transmission Timeout Monitoring [\[CP\\_SWS\\_J1939Fscp\\_00003\]](#page-17-0)

<span id="page-15-1"></span>**[SRS\_J1939\_00060]** Reception Timeout Monitoring [\[CP\\_SWS\\_J1939Fscp\\_00004\]](#page-17-1)

<span id="page-15-3"></span>**[SRS\_J1939\_00061]** Ignoring unknown SHMs [\[CP\\_SWS\\_J1939Fscp\\_00012\]](#page-21-2)

<span id="page-15-7"></span><span id="page-15-6"></span><span id="page-15-5"></span><span id="page-15-4"></span><span id="page-15-2"></span>**[SRS\_J1939\_00062]** SDG with Invalid Length [\[CP\\_SWS\\_J1939Fscp\\_00027\]](#page-29-2) **[SRS\_J1939\_00063]** SRVT Timeout during Transmission [\[CP\\_SWS\\_J1939Fscp\\_00018\]](#page-21-4) **[SRS\_J1939\_00064]** SRVT Timeout during Reception [\[CP\\_SWS\\_J1939Fscp\\_00022\]](#page-22-1) **[SRS\_J1939\_00065]** Reception of Consecutive SHMs [\[CP\\_SWS\\_J1939Fscp\\_00023\]](#page-22-2) **[SRS\_J1939\_00066]** Reception of Consecutive SDMs [\[CP\\_SWS\\_J1939Fscp\\_00024\]](#page-22-3)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

This chapter defines the behavior of the [J1939 Functional Safety Communica](#page-8-2)[tion Protocol](#page-8-2) module ([J1939Fscp](#page-8-29)). The API of the module is defined in [Chapter](#page-25-0)

The [J1939Fscp](#page-8-29) is responsible for processing the transmission request from the application (through [COM](#page-8-35) and [PduR](#page-8-31)) of the [SDG](#page-9-1) (derived from an ISignalIPdu), extract the [SHM](#page-9-7) (automatically derived) and [SDM](#page-9-8) (derived from the J1939ProtectedIPdu), and ensure these [PDUs](#page-8-8) are transmitted within the correct time separation ([SRVT](#page-9-9)) between [SHM](#page-9-7) and [SDM](#page-9-8), per [SAE J1939-76](#page-9-5). The transmission path is shown in [Figure](#page-16-2) [7.1.](#page-16-2)

<span id="page-16-2"></span>**Figure 7.1: Transmission Path for SDG Processing**

Prior the transmission of the [SHM](#page-9-7) and [SDM](#page-9-8) messages, [E2E](#page-8-3) protection calculations are performed by the [E2E Library](#page-8-12). The [J1939Fscp](#page-8-29) uses the result from the [E2E Li](#page-8-12)[brary](#page-8-12) and makes sure the [SHM](#page-9-7) is properly formatted and passed to the lower layers.

Similarly, on the reception side, the [J1939Fscp](#page-8-29) receives the [SHM](#page-9-7) and [SDM](#page-9-8), assembles the [SDG](#page-9-1), and passes it to the upper layers for further processing. The reception path is

17 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-16-0"></span>**7 Functional Specification**

<span id="page-16-1"></span>**7.1 Overview**

shown in [Figure](#page-17-2) [7.2.](#page-17-2)

[8,](#page-25-0) while the configuration is defined in [Chapter](#page-36-0) [10.](#page-36-0)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-17-2"></span>**Figure 7.2: Reception Path for SDG Processing**

The [SDG](#page-9-1) exchanged with the upper layers contains the protection data for the [SHM](#page-9-7) followed by the [PGN](#page-8-5) data for the the [SDM](#page-9-8) (see [Figure](#page-5-0) [1.2\)](#page-5-0). The protection data contains exactly 5 bytes, consisting of 1 byte for the sequence number followed by 4 bytes of the [CRC](#page-8-10) in little endian byte order. The [PGN](#page-8-5) data contains the data provided by the

dDuring message transmission, the [J1939Fscp](#page-8-29) shall ensure that the time separation ([SRVT](#page-9-9)) between [SHM](#page-9-7) and [SDM](#page-9-8) meets the timing requirements per [SAE J1939-76](#page-9-5).c

dDuring message reception, the [J1939Fscp](#page-8-29) shall ensure that the time separation [\(](#page-9-9) [SRVT](#page-9-9)) between [SHM](#page-9-7) and [SDM](#page-9-8) meets the timing requirements per [SAE J1939-76](#page-9-5).c

18 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

application, and may consist of 1 to 8 bytes.

*Status:* DRAFT

*Status:* DRAFT

<span id="page-17-0"></span>**[CP\_SWS\_J1939Fscp\_00003] SRVT Transmission Monitoring**

*Upstream requirements:* [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00059](#page-15-0)

<span id="page-17-1"></span>**[CP\_SWS\_J1939Fscp\_00004] SRVT Reception Monitoring**

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00060](#page-15-1)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-18-5"></span>**[CP\_SWS\_J1939Fscp\_00005] Reception of the Same PGN from Multiple Sources**

dThe [J1939Fscp](#page-8-29) shall be capable to handle receiving [SDMs](#page-9-8) from multiple [source](#page-8-38) [addresses](#page-8-38) (same [PGN](#page-8-5), e.g., TSC1), and shall ensure that [SRVT](#page-9-9) requirements are

This section contains description of auxiliary functionality of the [J1939Fscp](#page-8-29).

The [J1939Fscp](#page-8-29) is initialized via [J1939Fscp\\_Init](#page-27-2), and de-initialized via [J1939Fscp\\_DeInit](#page-27-3). Except for [J1939Fscp\\_GetVersionInfo](#page-28-2) and [J1939Fscp\\_Init](#page-27-2), the API functions of the [J1939Fscp](#page-8-29) may only be called af-

dA call to [J1939Fscp\\_Init](#page-27-2) initializes all internal variables and sets the [J1939Fscp](#page-8-29)

dA call to [J1939Fscp\\_DeInit](#page-27-3) sets the [J1939Fscp](#page-8-29) back to the uninitialized state.c

dWhen [J1939Fscp\\_Init](#page-27-2) is called in initialized state, the [J1939Fscp](#page-8-29) shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939FSCP\\_E\\_REINIT](#page-23-5) if [DET](#page-8-33) reporting is enabled (see

19 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

*Status:* DRAFT

met for all of the received [SDMs](#page-9-8).c

<span id="page-18-0"></span>**7.2 Module Handling**

<span id="page-18-1"></span>**7.2.1 Initialization**

*Upstream requirements:* [SRS\\_J1939\\_00058](#page-14-2)

ter the module has been properly initialized.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-14-3)

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-14-4)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-14-3)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[J1939FscpDevErrorDetect](#page-40-0)).c

to the initialized state.c

<span id="page-18-2"></span>**[CP\_SWS\_J1939Fscp\_00006] Module Initialization**

<span id="page-18-4"></span>**[CP\_SWS\_J1939Fscp\_00007] Module Shutdown**

<span id="page-18-3"></span>**[CP\_SWS\_J1939Fscp\_00008] Re-initialization**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

To be able to measure times, the [J1939Fscp](#page-8-29) is triggered cyclically via the

dThe [J1939Fscp](#page-8-29) shall use the [J1939Fscp\\_MainFunction](#page-31-2) for timing related pur-

The [PduR](#page-8-31) calls [J1939Fscp\\_Transmit](#page-29-3) to initiate the transmission of each [SDG](#page-9-1). After transmission of the corresponding [SHM](#page-9-7) and [SDM](#page-9-8), the [J1939Fscp](#page-8-29) reports the failure or success back to [PduR](#page-8-31) with PduR\_J1939FscpTxConfirmation. See also [Figure](#page-16-2) [7.1](#page-16-2)

<span id="page-19-4"></span>**[CP\_SWS\_J1939Fscp\_00010] SDG Decomposition and SHM Transmission**

[J1939Fscp](#page-8-29) shall call PduR\_J1939FscpTransmit to transmit the [SHM](#page-9-7).c

<span id="page-19-3"></span>**[CP\_SWS\_J1939Fscp\_00014] SHM Composition: CAN ID**

*Upstream requirements:* [SRS\\_J1939\\_00049,](#page-14-5) [SRS\\_J1939\\_00057](#page-14-1)

as variable by a CanIfTxPduCfg.CanIfTxPduCanIdMask.c

dWhen [J1939Fscp\\_Transmit](#page-29-3) is called, the [J1939Fscp](#page-8-29) shall split the provided [SDG](#page-9-1) data into the [SHM](#page-9-7) parts and the [SDM](#page-9-8). The [SDM](#page-9-8) data shall be stored, while the [SHM](#page-9-7) shall be constructed as described in [\[CP\\_SWS\\_J1939Fscp\\_00014\]](#page-19-3). Finally, the

dThe [J1939Fscp](#page-8-29) shall construct the [SHM](#page-9-7) from the [SDG](#page-9-1) data provided via [J1939Fscp\\_Transmit](#page-29-3) and the [CAN ID](#page-8-39) parts that are reflected in the [SHM](#page-9-7) layout. The [CAN ID](#page-8-39) parts shall be taken from the CanIfTxPduCfg.CanIfTxPduCanId that is referenced indirectly via the global [PDU](#page-8-8) by [J1939FscpSdmTxPduRef](#page-55-1), and from the MetaDataItem of type CAN\_ID\_32, if parts of the CanIfTxPduCanId are declared

20 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-19-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-19-5"></span>**[CP\_SWS\_J1939Fscp\_00009] Main Function Usage**

*Upstream requirements:* [SRS\\_J1939\\_00059,](#page-15-0) [SRS\\_J1939\\_00060](#page-15-1)

[J1939Fscp\\_MainFunction](#page-31-2).

*Status:* DRAFT

<span id="page-19-1"></span>**7.3 Message Handling**

<span id="page-19-2"></span>**7.3.1 Message Transmission**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_J1939\\_00057](#page-14-1)

poses.c

and [Figure](#page-34-2) [9.1.](#page-34-2)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-20-0"></span>**[CP\_SWS\_J1939Fscp\_00028] SHM Composition: Priority**

dFor the transmission of the [SHM](#page-9-7), the [J1939Fscp](#page-8-29) shall determine the [Priority](#page-8-15) in

2. A value lower or equal to the [Priority](#page-8-15) provided via a MetaDataItem of type CAN\_ID\_32 of the global [PDU](#page-8-8) referenced via [J1939FscpSdgTxPduRef](#page-53-0) if that

3. A value lower or equal to the [Priority](#page-8-15) configured for the [CAN ID](#page-8-39) of the [SDM](#page-9-8)

Please refer to [\[17,](#page-10-18) SAE J1939-76] section 6.1 "Safety Header Message Definition" for

dWhen [J1939Fscp\\_TxConfirmation](#page-30-2) is called for the successful transmission of the [SHM](#page-9-7), the [J1939Fscp](#page-8-29) shall start the [SRVT](#page-9-9) timer with [J1939FscpTxSrvt](#page-52-2) and call

dWhen PduR\_J1939FscpTransmit returns an error for the [SDM](#page-9-8) transmission, and the [SRVT](#page-9-9) timer is not yet expired, the [J1939Fscp](#page-8-29) shall retry the transmission of the

dWhen [J1939Fscp\\_TxConfirmation](#page-30-2) is called for the successful transmission of the [SDM](#page-9-8), the [J1939Fscp](#page-8-29) shall stop the [SRVT](#page-9-9) timer and call PduR\_- J1939FscpTxConfirmation to notify the [PduR](#page-8-31) of the successful transmission of

21 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

1. The value of [J1939FscpShmTxPriority](#page-51-0), if this is configured.

*Upstream requirements:* [SRS\\_J1939\\_00049,](#page-14-5) [SRS\\_J1939\\_00057](#page-14-1)

<span id="page-20-1"></span>**[CP\_SWS\_J1939Fscp\_00011] SDM Transmission**

<span id="page-20-2"></span>**[CP\_SWS\_J1939Fscp\_00015] SDM Retry**

*Upstream requirements:* [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00059](#page-15-0)

PduR\_J1939FscpTransmit to transmit the stored [SDM](#page-9-8).c

*Upstream requirements:* [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00059](#page-15-0)

<span id="page-20-3"></span>**[CP\_SWS\_J1939Fscp\_00016] Successful SDG Confirmation**

*Upstream requirements:* [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00059](#page-15-0)

*Status:* DRAFT

the following way:

is available.

otherwise.

the layout of the [SHM](#page-9-7).

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

c

[SDM](#page-9-8).c

the [SDG](#page-9-1).c

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-21-1"></span>**[CP\_SWS\_J1939Fscp\_00017] Failed SDG Confirmation**

*Upstream requirements:* [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00059](#page-15-0)

*Upstream requirements:* [SRS\\_J1939\\_00059,](#page-15-0) [SRS\\_J1939\\_00063](#page-15-2)

error [J1939FSCP\\_E\\_TIMEOUT\\_TX\\_SRVT](#page-24-9) to the [DET](#page-8-33).c

[SHM](#page-9-7) and [SDM](#page-9-8) [PDUs](#page-8-8). See also [Figure](#page-17-2) [7.2](#page-17-2) and [Figure](#page-35-2) [9.2.](#page-35-2)

<span id="page-21-2"></span>**[CP\_SWS\_J1939Fscp\_00012] SHM Reception**

<span id="page-21-3"></span>**[CP\_SWS\_J1939Fscp\_00021] SDM Reception**

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00060](#page-15-1)

J1939FscpRxIndication to forward the [SDG](#page-9-1) to the [PduR](#page-8-31).c

E\_NOT\_OK to notify the [PduR](#page-8-31) of the failed transmission of the [SDG](#page-9-1).c

<span id="page-21-4"></span>**[CP\_SWS\_J1939Fscp\_00018] SRVT Timeout During Transmission**

dWhen PduR\_J1939FscpTransmit returns an error for the [SHM](#page-9-7) transmission or receives a negative transmission confirmation for either [SHM](#page-9-7) or [SDM](#page-9-8), or when the [SRVT](#page-9-9) timer expires, the [J1939Fscp](#page-8-29) shall call PduR\_J1939FscpTxConfirmation with

dWhen the [SRVT](#page-9-9) timer expires, the [J1939Fscp](#page-8-29) shall additionally report the runtime

The [PduR](#page-8-31) calls [J1939Fscp\\_RxIndication](#page-30-3) to notify [J1939Fscp](#page-8-29) of the reception of

dWhen [J1939Fscp\\_RxIndication](#page-30-3) is called for an [SHM](#page-9-7), the [J1939Fscp](#page-8-29) shall compare the received [SDG](#page-9-1) [PGN](#page-8-5) against the configured [SDMs](#page-9-8). If a suitable [SDM](#page-9-8) is found, the [J1939Fscp](#page-8-29) shall store the [SA](#page-8-21) and [DA](#page-8-20) (the latter only if the [PGN](#page-8-5) is of type [PDU1](#page-8-26)), the [CRC](#page-8-10) and the sequence number, and start the [SRVT](#page-9-9) timer with [J1939FscpRxSrvt](#page-44-0).c

Please refer to [\[17,](#page-10-18) SAE J1939-76] section 6.1 "Safety Header Message Definition" for

dWhen [J1939Fscp\\_RxIndication](#page-30-3) is called for an [SDM](#page-9-8) that matches the data stored from a previous [SHM](#page-9-7) reception, the [J1939Fscp](#page-8-29) shall stop the [SRVT](#page-9-9) timer, assemble the [SDG](#page-9-1) data as described in [\[CP\\_SWS\\_J1939Fscp\\_00026\]](#page-22-5), and call PduR\_-

22 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00060,](#page-15-1) [SRS\\_J1939\\_00061](#page-15-3)

*Status:* DRAFT

*Status:* DRAFT

<span id="page-21-0"></span>**7.3.2 Message Reception**

*Status:* DRAFT

*Status:* DRAFT

the layout of the [SHM](#page-9-7).

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-22-5"></span>**[CP\_SWS\_J1939Fscp\_00026] SDG Composition**

<span id="page-22-4"></span>**[CP\_SWS\_J1939Fscp\_00025] Unknown PGN**

<span id="page-22-2"></span>**[CP\_SWS\_J1939Fscp\_00023] Missing SDM**

<span id="page-22-3"></span>**[CP\_SWS\_J1939Fscp\_00024] Missing SHM**

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00061](#page-15-3)

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00065](#page-15-5)

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00066](#page-15-6)

dThe [J1939Fscp](#page-8-29) shall construct the [SDG](#page-9-1) data from the received [SHM](#page-9-7) and [SDM](#page-9-8) by placing the sequence number in the first byte, the [CRC](#page-8-10) in the following five bytes, and the [SDM](#page-9-8) data in the remaining bytes of the [PDU](#page-8-8) referenced via [J1939FscpSdgRxPduRef](#page-46-1).c

dWhen the [SRVT](#page-9-9) timer expires, the [J1939Fscp](#page-8-29) shall stop the [SDGs](#page-9-1) reception and

dWhen [J1939Fscp\\_RxIndication](#page-30-3) is called for an [SHM](#page-9-7) where the received [SDG](#page-9-1) [PGN](#page-8-5) does not match any configured [SDMs](#page-9-8), the [J1939Fscp](#page-8-29) shall report the runtime error

dWhen [J1939Fscp\\_RxIndication](#page-30-3) is called for an [SHM](#page-9-7) which matches the data stored from a previous [SHM](#page-9-7) reception, the [J1939Fscp](#page-8-29) shall stop the [SDGs](#page-9-1) reception, report the runtime error [J1939FSCP\\_E\\_NO\\_SDM\\_RECEIVED](#page-24-6) to the [DET](#page-8-33), and start a

dWhen [J1939Fscp\\_RxIndication](#page-30-3) is called for an [SDM](#page-9-8) which does not match the data stored from a previous [SHM](#page-9-7) reception, the [J1939Fscp](#page-8-29) shall report the runtime error [J1939FSCP\\_E\\_NO\\_SHM\\_RECEIVED](#page-24-7) to the [DET](#page-8-33) and drop the received [SDM](#page-9-8).c

dThe number of [SDGs](#page-9-1) bound to the same [J1939FscpRxPg](#page-43-1) that can be handled in

23 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-22-0"></span>**[CP\_SWS\_J1939Fscp\_00020] Receiving Parallel SDGs with Same PGN**

parallel by the [J1939Fscp](#page-8-29) shall be limitied by [J1939FscpRxInstances](#page-44-1).c

<span id="page-22-1"></span>**[CP\_SWS\_J1939Fscp\_00022] SRVT Timeout During Reception**

*Upstream requirements:* [SRS\\_J1939\\_00058,](#page-14-2) [SRS\\_J1939\\_00060,](#page-15-1) [SRS\\_J1939\\_00064](#page-15-4)

report the runtime error [J1939FSCP\\_E\\_TIMEOUT\\_RX\\_SRVT](#page-24-4) to the [DET](#page-8-33).c

[J1939FSCP\\_E\\_UNKNOWN\\_PGN](#page-24-5) to the [DET](#page-8-33) and drop the received [SHM](#page-9-7).c

new [SDGs](#page-9-1) reception as described in [\[CP\\_SWS\\_J1939Fscp\\_00012\]](#page-21-2).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_J1939\\_00058](#page-14-2)

*Upstream requirements:* [SRS\\_J1939\\_00058](#page-14-2)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

[J1939Fscp](#page-8-29) monitors the [SRVT](#page-9-9) on transmission and reception side, the effects are

dThe [J1939Fscp](#page-8-29) shall use [J1939Fscp\\_MainFunction](#page-31-2) that is triggered with the configured [J1939FscpMainFunctionPeriod](#page-40-1) to monitor the maximum time separation ([SRVT](#page-9-9)) between the [SHM](#page-9-7) and [SDM](#page-9-8) messages in accordance with the [SAE J1939-](#page-9-5)

The section 7.2 "Error Handling" of the [\[18,](#page-10-19) SWS BSW General] describes the error handling of the [Basic Software](#page-8-1) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

<span id="page-23-3"></span>**[CP\_SWS\_J1939Fscp\_90012] Definiton of development errors in module**

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-14-7) [SRS\\_BSW\\_00337,](#page-14-8) [SRS\\_BSW\\_00385,](#page-14-9) [SRS\\_BSW\\_-](#page-14-10)

*Type of error Related error code Error value*

J1939Fscp\_Init was called twice J1939FSCP\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939FSCP\_E\_PARAM\_POINTER 0x04 An API service was called with a wrong PDU ID J1939FSCP\_E\_INVALID\_PDU\_SDU\_ID 0x05

24 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-23-8"></span>J1939FSCP\_E\_UNINIT 0x01

<span id="page-23-9"></span><span id="page-23-7"></span><span id="page-23-5"></span>J1939FSCP\_E\_INIT\_FAILED 0x03

<span id="page-23-10"></span><span id="page-23-6"></span>J1939FSCP\_E\_INVALID\_SIZE 0x06

scheme consisting of five error types which may occur in [BSW](#page-8-40) modules.

*Upstream requirements:* [SRS\\_BSW\\_00478,](#page-14-6) [SRS\\_J1939\\_00059,](#page-15-0) [SRS\\_J1939\\_00060](#page-15-1)

<span id="page-23-0"></span>**7.3.3 Timing Supervision**

*Status:* DRAFT

<span id="page-23-1"></span>**7.4 Error Classification**

spective subsections below.

<span id="page-23-2"></span>**7.4.1 Development Errors**

*Status:* DRAFT

An API was called while the module was

J1939Fscp\_Init was called with an invalid

An API service was called with a wrong PDU

[00441](#page-14-10)

**J1939Fscp**

uninitialized

length

c

configuration pointer

d

[-76](#page-9-5) specification.c

described in the corresponding sections above.

<span id="page-23-4"></span>**[CP\_SWS\_J1939Fscp\_00013] SRVT Timeout Monitoring**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-24-5"></span>J1939FSCP\_E\_UNKNOWN\_PGN 0x01

<span id="page-24-7"></span>J1939FSCP\_E\_NO\_SHM\_RECEIVED 0x02

<span id="page-24-9"></span><span id="page-24-6"></span><span id="page-24-4"></span>J1939FSCP\_E\_NO\_SDM\_RECEIVED 0x03

<span id="page-24-8"></span>**[CP\_SWS\_J1939Fscp\_90013] Definiton of runtime errors in module J1939Fscp**

*Upstream requirements:* [SRS\\_BSW\\_00327,](#page-14-7) [SRS\\_BSW\\_00452,](#page-14-11) [SRS\\_BSW\\_00385,](#page-14-9) [SRS\\_BSW\\_-](#page-14-10)

*Type of error Related error code Error value*

SRVT of SDG reception has timed out J1939FSCP\_E\_TIMEOUT\_RX\_SRVT 0x04 SRVT of SDG transmission has timed out J1939FSCP\_E\_TIMEOUT\_TX\_SRVT 0x05

<span id="page-24-0"></span>**7.4.2 Runtime Errors**

d

c

PGN

no SHM PDU in between

no SDM PDU in between

<span id="page-24-1"></span>**7.4.3 Production Errors**

<span id="page-24-3"></span>**7.5 Security Events**

<span id="page-24-2"></span>**7.4.4 Extended Production Errors**

*Status:* DRAFT

An SHM message was received with an unknown

Two consecutive SDM PDUs were received with

Two consecutive SHM PDUs were received with

[00441](#page-14-10)

The [J1939Fscp](#page-8-29) module does not define production errors.

The [J1939Fscp](#page-8-29) module does not report security events.

The [J1939Fscp](#page-8-29) module does not define extended production errors.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

The [J1939Fscp](#page-8-29) performs parameter checks for all called APIs. It reports the development error [J1939FSCP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-23-6) when a check of a PDU/SDU ID

dIf development error detection is enabled via [J1939FscpDevErrorDetect](#page-40-0), the [J1939Fscp](#page-8-29) shall check PduIdType parameters of its API functions against the configured IDs, and shall report the development error [J1939FSCP\\_E\\_INVALID\\_PDU\\_-](#page-23-6)

[J1939FSCP\\_E\\_PARAM\\_POINTER](#page-23-7) shall be reported as specified in [\[18,](#page-10-19) SWS BSW

[J1939FSCP\\_E\\_UNINIT](#page-23-8) shall be reported as specified in [\[18,](#page-10-19) SWS BSW General] by

In this section, all types used by the [J1939Fscp](#page-8-29) are listed together with the defining

<span id="page-25-4"></span>**[CP\_SWS\_J1939Fscp\_90001] Definition of imported datatypes of module**

fails and [J1939FSCP\\_E\\_PARAM\\_POINTER](#page-23-7) when a call provides a NULL pointer.

<span id="page-25-0"></span>**8 API Specification**

*Status:* DRAFT

General] by [SWS\_BSW\_00212].

[SWS\_BSW\_00243].

module:

**J1939Fscp**

Comtype

d

c

*Status:* DRAFT

<span id="page-25-2"></span>**8.2 Imported Types**

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-14-12)

<span id="page-25-1"></span>**8.1 API Parameter Checking**

<span id="page-25-3"></span>**[CP\_SWS\_J1939Fscp\_00002] Invalid PDU IDs**

[SDU\\_ID](#page-23-6) when an unknown ID is provided by the call.c

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

The types that are declared in ComStack\_Types.h are defined in [\[22,](#page-11-4) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[23,](#page-11-5)

<span id="page-26-4"></span>**[CP\_SWS\_J1939Fscp\_90004] Definition of datatype J1939Fscp\_ConfigType**

*Description* This is the base type for the configuration of the J1939 Functional Safety Communication Protocol.

27 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

A pointer to an instance of this structure will be used in the initialization of the J1939 Functional

The content of this structure is not standardized and depends on the configuration of the module.

SWS Standard Types].

*Status:* DRAFT

d

c

*Elements*

<span id="page-26-0"></span>**8.3 Type Definitions**

*Kind* Structure

*Available via* J1939Fscp.h

<span id="page-26-2"></span>**8.4 Function Definitions**

<span id="page-26-1"></span>**8.3.1 J1939Fscp\_ConfigType**

*Name* J1939Fscp\_ConfigType (draft)

<span id="page-26-3"></span>implementation specific *Type* –

*Comment* –

Safety Communication Protocol.

See chapter 10 Configuration. **Tags:** atp.Status=draft

This is a list of functions provided for upper layer modules.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-27-4"></span>**[CP\_SWS\_J1939Fscp\_90005] Definition of API function J1939Fscp\_Init**

<span id="page-27-2"></span>[const J1939Fscp\\_ConfigType\\*](#page-26-3) configPtr

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Functional Safety Communication Protocol.

[J1939FSCP\\_E\\_INIT\\_FAILED](#page-23-9) shall be reported as specified in [\[18,](#page-10-19) SWS BSW Gen-

<span id="page-27-5"></span>**[CP\_SWS\_J1939Fscp\_90006] Definition of API function J1939Fscp\_DeInit**

<span id="page-27-3"></span>5

28 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Tags:** atp.Status=draft

<span id="page-27-0"></span>**8.4.1 J1939Fscp\_Init**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Fscp.h

See [Section](#page-18-1) [7.2.1](#page-18-1) for details.

eral] by [SWS\_BSW\_00050].

<span id="page-27-1"></span>**8.4.2 J1939Fscp\_DeInit**

*Service ID [hex]* 0x02

*Parameters (in)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Status:* DRAFT

See [Section](#page-25-1) [8.1](#page-25-1) for parameter checks.

*Service Name* J1939Fscp\_DeInit (draft) *Syntax* void J1939Fscp\_DeInit ( void )

*Service Name* J1939Fscp\_Init (draft) *Syntax* void J1939Fscp\_Init (

)

*Status:* DRAFT

d

c

d

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

*Description* This function resets the J1939 Functional Safety Communication Protocol to the uninitialized

<span id="page-28-1"></span>**[CP\_SWS\_J1939Fscp\_90007] Definition of API function J1939Fscp\_GetVersion**

<span id="page-28-2"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See subsection 8.3.4 "Get Version Information" of [\[18,](#page-10-19) SWS BSW General] for details.

29 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

The module ID of the [J1939Fscp](#page-8-29) is also defined in [\[18,](#page-10-19) SWS BSW General].

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Fscp.h

See [Section](#page-18-1) [7.2.1](#page-18-1) for details.

<span id="page-28-0"></span>**8.4.3 J1939Fscp\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* J1939Fscp.h

See [Section](#page-25-1) [8.1](#page-25-1) for parameter checks.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-14-13)

*Service Name* J1939Fscp\_GetVersionInfo (draft) *Syntax* void J1939Fscp\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

c

**Info**

d

c

state.

**Tags:** atp.Status=draft

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-29-5"></span>**[CP\_SWS\_J1939Fscp\_90010] Definition of API function J1939Fscp\_Transmit**

<span id="page-29-4"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-29-0"></span>**8.4.4 J1939Fscp\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* J1939Fscp.h

See [Section](#page-19-2) [7.3.1](#page-19-2) for details.

*Status:* DRAFT

[J1939FSCP\\_E\\_INVALID\\_SIZE](#page-23-10).c

<span id="page-29-1"></span>**8.5 Callback Notifications**

See [Section](#page-25-1) [8.1](#page-25-1) for parameter checks.

*Service Name* J1939Fscp\_Transmit (draft)

)

*Description* Requests transmission of a PDU.

**Tags:** atp.Status=draft

<span id="page-29-2"></span>**[CP\_SWS\_J1939Fscp\_00027] Invalid PDU length**

This is a list of functions provided for other modules.

*Syntax* Std\_ReturnType J1939Fscp\_Transmit (

<span id="page-29-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-14-12) [SRS\\_J1939\\_00057,](#page-14-1) [SRS\\_J1939\\_00062](#page-15-7)

dIf development error detection is enabled via [J1939FscpDevErrorDetect](#page-40-0), the [J1939Fscp](#page-8-29) shall check that [PduInfoPtr](#page-29-4)->SduLength does not exceed 13 and matches the configured length of the [SDM](#page-9-8), and otherwise report the development error

30 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

*Status:* DRAFT

d

c

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-30-4"></span>**[CP\_SWS\_J1939Fscp\_90009] Definition of callback function J1939Fscp\_RxIndi-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-30-0"></span>**8.5.1 J1939Fscp\_RxIndication**

*Service Name* J1939Fscp\_RxIndication (draft) *Syntax* void J1939Fscp\_RxIndication (

)

<span id="page-30-3"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

See [Section](#page-18-1) [7.2.1](#page-18-1) for error handling and [Section](#page-25-1) [8.1](#page-25-1) for parameter checks.

<span id="page-30-5"></span>**[CP\_SWS\_J1939Fscp\_90011] Definition of callback function J1939Fscp\_TxCon-**

<span id="page-30-2"></span>5

31 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**cation**

d

c

**firmation**

d

*Status:* DRAFT

*Service ID [hex]* 0x40

*Status:* DRAFT

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Fscp.h

See [Section](#page-21-0) [7.3.2](#page-21-0) for details.

<span id="page-30-1"></span>**8.5.2 J1939Fscp\_TxConfirmation**

*Service Name* J1939Fscp\_TxConfirmation (draft) *Syntax* void J1939Fscp\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Sync/Async* Synchronous

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

See [Section](#page-18-1) [7.2.1](#page-18-1) for error handling and [Section](#page-25-1) [8.1](#page-25-1) for parameter checks.

This function is directly called by the [Basic Software Scheduler](#page-9-10) ([SchM](#page-9-11), see [\[24,](#page-11-6)

<span id="page-31-3"></span>**[CP\_SWS\_J1939Fscp\_90008] Definition of scheduled function J1939Fscp\_Main**

*Description* Main function of the J1939 Functional Safety Communication Protocol. Used for scheduling

32 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-31-2"></span>purposes and timeout supervision.

**Tags:** atp.Status=draft

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

*Sync/Async* Synchronous

*Available via* J1939Fscp.h

See [Section](#page-19-2) [7.3.1](#page-19-2) for details.

<span id="page-31-0"></span>**8.6 Scheduled Functions**

<span id="page-31-1"></span>**8.6.1 J1939Fscp\_MainFunction**

*Service Name* J1939Fscp\_MainFunction (draft) *Syntax* void J1939Fscp\_MainFunction ( void )

c

SWS RTE]).

**Function**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x04

*Available via* SchM\_J1939Fscp.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

been configured then this callout shall be called.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-32-3"></span>**[CP\_SWS\_J1939Fscp\_00001] Main Function Period**

configuration parameter [J1939FscpMainFunctionPeriod](#page-40-1).c

In this section all interfaces required from other modules are listed.

*API Function Header File Description*

dThe frequency of invocations of [J1939Fscp\\_MainFunction](#page-31-2) is determined by the

This section defines all interfaces that are required to fulfill the core functionality of the

<span id="page-32-4"></span>**[CP\_SWS\_J1939Fscp\_90002] Definition of mandatory interfaces required by**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces that are required to fulfill an optional functionality of

33 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

*Status:* DRAFT

See [Section](#page-23-0) [7.3.3](#page-23-0) for details.

<span id="page-32-0"></span>**8.7 Expected Interfaces**

<span id="page-32-1"></span>**8.7.1 Mandatory Interfaces**

module.

d

c

the module.

**module J1939Fscp**

<span id="page-32-2"></span>**8.7.2 Optional Interfaces**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-14-6)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

communication interface module.

transmit a PDU.

confirms the transmission of a PDU, or the failure to

<span id="page-33-0"></span>**[CP\_SWS\_J1939Fscp\_90003] Definition of optional interfaces requested by mod-**

Det\_ReportError Det.h Service to report development errors.

PduR\_J1939FscpTransmit PduR\_J1939Fscp.h Requests transmission of a PDU.

PduR\_J1939FscpRxIndication PduR\_J1939Fscp.h Indication of a received PDU from a lower layer

PduR\_J1939FscpTxConfirmation PduR\_J1939Fscp.h The lower layer communication interface module

34 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

*API Function Header File Description*

**ule J1939Fscp** *Status:* DRAFT

d

c

AUTOSAR CP R24-11

«module» CanIf (from CanIf)

Communication Protocol Handler for SAE J1939

«module» J1939Fscp (from J1939Fscp)

-

-

CanIf\_Transmit(SHM)

PduR\_CanIfTxConfirmation(SDM)

PduR\_CanIfTxConfirmation(SHM)

CanIf\_Transmit(SDM)

PduR\_CanIfTxConfirmation(SHM)

PduR\_CanIfTxConfirmation(SDM)

PduR\_J1939FscpTransmit(SHM)

J1939Fscp\_Transmit()

J1939Fscp\_Transmit()

PduR\_J1939FscpTransmit(SHM)

<span id="page-34-2"></span>J1939Fscp\_TxConfirmation(SDM)

**Figure 9.1: Transmission of J1939Fscp Messages**

35 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

PduR\_J1939FscpTxConfirmation()

PduR\_J1939FscpTxConfirmation()

J1939Fscp\_TxConfirmation(SDM)

PduR\_J1939FscpTransmit(SDM)

J1939Fscp\_TxConfirmation(SHM)

PduR\_J1939FscpTransmit(SDM) J1939Fscp\_TxConfirmation(SHM)  

 

 

<span id="page-34-0"></span>**9 Sequence Diagrams**

<span id="page-34-1"></span>**9.1 Message Transmission**

PduR\_ComTransmit()

Com\_TxConfirmation()

«module» Com (from Com)

«module» PduR (from PduR)

AUTOSAR CP R24-11

«module» CanIf (from CanIf)

Communication Protocol Handler for SAE J1939

«module» J1939Fscp (from J1939Fscp)

PduR\_CanIfRxIndication(SHM)

PduR\_CanIfRxIndication(SHM)

PduR\_CanIfRxIndication(SDM)

PduR\_CanIfRxIndication(SDM)

E2E (from E2E)

Crc\_CalculateCRC32P76()

E2E\_P76Protect()

Com\_SendSignalGroupArray()

**Figure 9.3: Transformation of Signal Groups for J1939Fscp Transmission**

36 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

-

-

-

-

<span id="page-35-2"></span>J1939Fscp\_RxIndication(SDM)

**Figure 9.2: Reception of J1939Fscp Messages**

«module» E2EXf (from E2EXf)

PduR\_J1939FscpRxIndication()

PduR\_J1939FscpRxIndication()

J1939Fscp\_RxIndication(SDM)

J1939Fscp\_RxIndication(SHM)

 

 

«module» Crc (from Crc)

 

«module» Com (from Com)

<span id="page-35-0"></span>**9.2 Message Reception**

Com\_RxIndication()

<span id="page-35-1"></span>**9.3 Signal Group Transformation**

«module» Rte (from Rte)

Rte\_Write\_<p>\_<o>()

«module» ComXf (from ComXf)

E2EXf\_<transformerId>()

ComXf\_<transformerId>()

Application SWC «module»

«module» Com (from Com)

«module» PduR (from PduR)

J1939FscpRxChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939FscpTxChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

J1939FscpDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939FscpVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939FscpMainFunctionPeriod: EcucFloatParamDef

> min = 0 max = INF

+subContainer

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-36-0"></span>**10 Configuration Specification**

10.3 "Published Information" in [\[21,](#page-11-3) CP SWS BSW General].

<span id="page-36-1"></span>**10.1 Containers and configuration parameters**

[J1939Fscp](#page-8-29).

J1939Fscp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[18,](#page-10-19) SWS BSW General]. For details about published information of the [J1939Fscp](#page-8-29), refer to the section

The [Section](#page-36-1) [10.1](#page-36-1) specifies the structure (containers) and the parameters of the module

The following subsections summarize all configuration parameters of the [J1939Fscp](#page-8-29).

Some of these containers and parameters are derived from classes and attributes of the [\[1,](#page-10-2) CP TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939FscpGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Module Configuration**

+parameter

+parameter

+parameter

**Figure 10.2: General Configuration**

37 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

[J1939Fscp](#page-8-29). [Section](#page-57-0) [10.2](#page-57-0) specifies some constraints on the configuration.

The detailed meaning of the parameters is described in chapters [7](#page-16-0) and [8.](#page-25-0)

+container

+container

J1939FscpGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

J1939FscpSdgRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpSdmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

J1939FscpRxInstances: EcucIntegerParamDef

J1939FscpRxSrvt: EcucFloatParamDef

min = 0 max = 64009

+destination

+parameter

+parameter

min = 0 max = INF

Communication Protocol Handler for SAE J1939

+subContainer

+subContainer

J1939FscpRxPg: EcucParamConfContainerDef

J1939FscpRxChannelComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.3: Configuration of Rx Channels**

J1939FscpSdgRxPduId: EcucIntegerParamDef

J1939FscpSdgRxPduRef: EcucReferenceDef

J1939FscpShmRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

+parameter

+reference

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939FscpShmRxPduRef: EcucReferenceDef

J1939FscpSdmRxPduId: EcucIntegerParamDef

J1939FscpSdmRxPduRef: EcucReferenceDef

**Figure 10.4: Configuration of Rx PDUs**

38 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

J1939FscpShmRxPdu: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

J1939FscpRxChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939FscpShmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpSdmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpSdgRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

J1939FscpSdgTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpSdmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> J1939FscpTxSrvt: EcucFloatParamDef

J1939FscpShmTxPriority: EcucIntegerParamDef

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

min = 0 max = INF

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

Communication Protocol Handler for SAE J1939

+subContainer

+subContainer

+parameter

+parameter

J1939FscpTxPg: EcucParamConfContainerDef

J1939FscpTxChannelComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.5: Configuration of Tx Channels**

J1939FscpSdgTxPduId: EcucIntegerParamDef

J1939FscpShmTxPduId: EcucIntegerParamDef

J1939FscpSdgTxPduRef: EcucReferenceDef

J1939FscpShmTxPduRef: EcucReferenceDef

J1939FscpSdmTxPduId: EcucIntegerParamDef

J1939FscpSdmTxPduRef: EcucReferenceDef

**Figure 10.6: Configuration of Tx PDUs**

39 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+reference

+parameter

+parameter

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference +destination

J1939FscpShmTxPdu: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

J1939FscpTxChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939FscpSdgTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpShmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939FscpSdmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-39-3"></span>SHM and SDM messages for E2E protected communication according to SAE

<span id="page-39-0"></span>**10.1.1 J1939Fscp**

*Status:* DRAFT

**Included Containers**

<span id="page-39-1"></span>**10.1.2 J1939FscpGeneral**

<span id="page-39-2"></span>**Container Name** J1939FscpGeneral **Parent Container** [J1939Fscp](#page-39-3)

**Module Name** J1939Fscp

d

c

**General**

d

c

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-39-4"></span>**[ECUC\_J1939Fscp\_00001] Definition of EcucModuleDef J1939Fscp**

J1939-76.

**Container Name Multiplicity Scope / Dependency**

**Description** The J1939 Functional Safety Communication Protocol covers the handling of

[J1939FscpConfigSet](#page-41-1) 1 Configuration parameters and sub containers of the J1939Fscp module.

[J1939FscpGeneral](#page-39-2) 1 General configuration parameters of the J1939Fscp module.

<span id="page-39-5"></span>**[ECUC\_J1939Fscp\_00002] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** General configuration parameters of the J1939Fscp module. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[J1939FscpDevErrorDetect](#page-40-0) 1 [\[ECUC\\_J1939Fscp\\_00006\]](#page-40-2) [J1939FscpMainFunctionPeriod](#page-40-1) 1 [\[ECUC\\_J1939Fscp\\_00008\]](#page-40-3) [J1939FscpVersionInfoApi](#page-41-2) 1 [\[ECUC\\_J1939Fscp\\_00007\]](#page-41-3)

40 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-40-2"></span>**[ECUC\_J1939Fscp\_00006] Definition of EcucBooleanParamDef J1939FscpDev**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-40-3"></span>**[ECUC\_J1939Fscp\_00008] Definition of EcucFloatParamDef J1939FscpMain**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

41 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**ErrorDetect**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**FunctionPeriod** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939FscpDevErrorDetect **Parent Container** [J1939FscpGeneral](#page-39-2)

**Type** EcucBooleanParamDef

**Parameter Name** J1939FscpMainFunctionPeriod

**Description** Execution cycle of J1939Fscp\_MainFunction.

<span id="page-40-1"></span>**Tags:** atp.Status=draft

**Parent Container** [J1939FscpGeneral](#page-39-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Enables/disables the development error detection.

<span id="page-40-0"></span>**Tags:** atp.Status=draft

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-41-3"></span>**[ECUC\_J1939Fscp\_00007] Definition of EcucBooleanParamDef J1939FscpVer-**

**Description** Enables/disables the function J1939Fscp\_GetVersionInfo() to get major, minor and

**Link time** –

**Post-build time** –

<span id="page-41-4"></span>**[ECUC\_J1939Fscp\_00003] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Configuration parameters and sub containers of the J1939Fscp module.

[J1939FscpRxChannel](#page-42-1) 0..\* Physical CAN channel used for reception by J1939Fscp.

[J1939FscpTxChannel](#page-49-1) 0..\* Physical CAN channel used for transmission by J1939Fscp.

42 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-41-1"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

<span id="page-41-2"></span>patch version information. **Tags:** atp.Status=draft

**sionInfoApi**

d

c

d

c

**ConfigSet**

*Status:* DRAFT

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-41-0"></span>**10.1.3 J1939FscpConfigSet**

**Container Name** J1939FscpConfigSet

**Parent Container** [J1939Fscp](#page-39-3)

**Parameter Name** J1939FscpVersionInfoApi **Parent Container** [J1939FscpGeneral](#page-39-2)

**Type** EcucBooleanParamDef

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-42-4"></span>**[ECUC\_J1939Fscp\_00004] Definition of EcucParamConfContainerDef J1939Fscp**

<span id="page-42-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PG. This PDU consumes a meta data item of type CAN\_ID\_32.

<span id="page-42-0"></span>**10.1.4 J1939FscpRxChannel**

**Post-Build Variant Multiplicity** true

**nelComMNetworkHandleRef**

**Multiplicity** 1

**Parent Container** [J1939FscpRxChannel](#page-42-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

**Container Name** J1939FscpRxChannel **Parent Container** [J1939FscpConfigSet](#page-41-1)

**Description** Physical CAN channel used for reception by J1939Fscp. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939FscpRxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Tags:** atp.Status=draft

[J1939FscpRxChannelComMNetworkHandleRef](#page-42-2) 1 [\[ECUC\\_J1939Fscp\\_00021\]](#page-42-3)

[J1939FscpRxPg](#page-43-1) 1..\* Contains the configuration of the received SDM and of the upper layer PDU.

[J1939FscpShmRxPdu](#page-48-0) 1 Contains the configuration of the PDU used to receive the SHM

<span id="page-42-3"></span>**[ECUC\_J1939Fscp\_00021] Definition of EcucReferenceDef J1939FscpRxChan-**

**Description** Reference to the ComMChannel which corresponds to the J1939FscpRxChannel. This

<span id="page-42-2"></span>5

43 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

parameter is useful for the validation of the J1939Fscp configuration.

**RxChannel**

d

*Status:* DRAFT

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

<span id="page-43-2"></span>**[ECUC\_J1939Fscp\_00012] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Contains the configuration of the received SDM and of the upper layer PDU.

[J1939FscpRxInstances](#page-44-1) 1 [\[ECUC\\_J1939Fscp\\_00020\]](#page-44-2) [J1939FscpRxSrvt](#page-44-0) 1 [\[ECUC\\_J1939Fscp\\_00019\]](#page-44-3)

[J1939FscpSdgRxPdu](#page-45-1) 1 Contains the configuration of the PDU used to forward the

[J1939FscpSdmRxPdu](#page-46-2) 1 Contains the configuration of the PDU used to receive the SDM

ID\_32.

44 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-43-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

data item of type CAN\_ID\_32. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

received SDG to the upper layer. This PDU can produce a meta

PG. This PDU can consume a meta data item of type CAN\_

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** J1939FscpRxPg **Parent Container** [J1939FscpRxChannel](#page-42-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Value Configuration Class**

<span id="page-43-0"></span>**10.1.5 J1939FscpRxPg**

c

**RxPg**

d

*Status:* DRAFT

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-44-2"></span>**[ECUC\_J1939Fscp\_00020] Definition of EcucIntegerParamDef J1939FscpRxIn-**

**Description** Configures the maximum number of SDGs that can be received in parallel with the

**Post-build time** –

<span id="page-44-3"></span>**[ECUC\_J1939Fscp\_00019] Definition of EcucFloatParamDef J1939FscpRxSrvt**

**Description** This parameter sets the maximum for the Safety-Relevant Validation Time (SRVT\_

45 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Tags:** atp.Status=draft

J1939FscpSdgRxPdu. **Tags:** atp.Status=draft

<span id="page-44-1"></span>same PGN. This parameter is only relevant if MetaData is configured for the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-44-0"></span>Maximum), which is used to determine a timeout of the corresponding SDM message after reception of an SHM message. After this timeout, the whole SDG is dropped.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**stances**

d

c

d

c

*Status:* DRAFT

**Parameter Name** J1939FscpRxInstances **Parent Container** [J1939FscpRxPg](#page-43-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 64009

**Scope / Dependency** scope: local

**Parameter Name** J1939FscpRxSrvt **Parent Container** [J1939FscpRxPg](#page-43-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-45-4"></span>**[ECUC\_J1939Fscp\_00013] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Contains the configuration of the PDU used to forward the received SDG to the upper

[J1939FscpSdgRxPduId](#page-45-2) 1 [\[ECUC\\_J1939Fscp\\_00014\]](#page-45-3) [J1939FscpSdgRxPduRef](#page-46-1) 1 [\[ECUC\\_J1939Fscp\\_00015\]](#page-46-3)

<span id="page-45-3"></span>**[ECUC\_J1939Fscp\_00014] Definition of EcucIntegerParamDef J1939FscpSdgRx**

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-45-1"></span>layer. This PDU can produce a meta data item of type CAN\_ID\_32.

<span id="page-45-0"></span>**10.1.6 J1939FscpSdgRxPdu**

**Container Name** J1939FscpSdgRxPdu **Parent Container** [J1939FscpRxPg](#page-43-1)

**Parameter Name** J1939FscpSdgRxPduId **Parent Container** [J1939FscpSdgRxPdu](#page-45-1)

**Description** The PDU identifier used for RxIndication to PduR.

withAuto = true

<span id="page-45-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

46 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**SdgRxPdu**

d

c

d

c

**PduId**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-46-3"></span>**[ECUC\_J1939Fscp\_00015] Definition of EcucReferenceDef J1939FscpSdgRxPdu**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Ref**

d

c

d

c

**SdmRxPdu**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Parameter Name** J1939FscpSdgRxPduRef **Parent Container** [J1939FscpSdgRxPdu](#page-45-1) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-46-0"></span>**10.1.7 J1939FscpSdmRxPdu**

**Container Name** J1939FscpSdmRxPdu **Parent Container** [J1939FscpRxPg](#page-43-1)

<span id="page-46-1"></span>**Tags:** atp.Status=draft

**Post-build time** –

<span id="page-46-4"></span>**[ECUC\_J1939Fscp\_00016] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Contains the configuration of the PDU used to receive the SDM PG. This PDU can consume a meta data item of type CAN\_ID\_32.

[J1939FscpSdmRxPduId](#page-47-1) 1 [\[ECUC\\_J1939Fscp\\_00017\]](#page-47-2) [J1939FscpSdmRxPduRef](#page-47-3) 1 [\[ECUC\\_J1939Fscp\\_00018\]](#page-47-4)

47 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-46-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

AUTOSAR CP R24-11

<span id="page-47-1"></span>Communication Protocol Handler for SAE J1939

<span id="page-47-2"></span>**[ECUC\_J1939Fscp\_00017] Definition of EcucIntegerParamDef J1939FscpSdmRx**

<span id="page-47-4"></span>**[ECUC\_J1939Fscp\_00018] Definition of EcucReferenceDef J1939FscpSdmRx**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**PduId**

d

c

d

c

d

**ShmRxPdu**

*Status:* DRAFT

**PduRef**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939FscpSdmRxPduRef **Parent Container** [J1939FscpSdmRxPdu](#page-46-2) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.1.8 J1939FscpShmRxPdu**

**Parameter Name** J1939FscpSdmRxPduId **Parent Container** [J1939FscpSdmRxPdu](#page-46-2)

**Description** The PDU identifier used for RxIndication from PduR. **Tags:** atp.Status=draft

withAuto = true

<span id="page-47-3"></span>**Tags:** atp.Status=draft

**Post-build time** –

<span id="page-47-5"></span>**[ECUC\_J1939Fscp\_00009] Definition of EcucParamConfContainerDef J1939Fscp**

48 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

AUTOSAR CP R24-11

<span id="page-48-0"></span>Communication Protocol Handler for SAE J1939

**Container Name** J1939FscpShmRxPdu **Parent Container** [J1939FscpRxChannel](#page-42-1)

**Parameter Name** J1939FscpShmRxPduId **Parent Container** [J1939FscpShmRxPdu](#page-48-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

c

d

c

**PduId**

**Description** Contains the configuration of the PDU used to receive the SHM PG. This PDU consumes a meta data item of type CAN\_ID\_32.

[J1939FscpShmRxPduId](#page-48-1) 1 [\[ECUC\\_J1939Fscp\\_00010\]](#page-48-2) [J1939FscpShmRxPduRef](#page-49-2) 1 [\[ECUC\\_J1939Fscp\\_00011\]](#page-49-3)

<span id="page-48-2"></span>**[ECUC\_J1939Fscp\_00010] Definition of EcucIntegerParamDef J1939FscpShmRx**

<span id="page-48-1"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for RxIndication from PduR. **Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-49-3"></span>**[ECUC\_J1939Fscp\_00011] Definition of EcucReferenceDef J1939FscpShmRx**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-49-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**PduRef**

d

c

d

**TxChannel**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Parameter Name** J1939FscpShmRxPduRef **Parent Container** [J1939FscpShmRxPdu](#page-48-0) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-49-0"></span>**10.1.9 J1939FscpTxChannel**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** J1939FscpTxChannel **Parent Container** [J1939FscpConfigSet](#page-41-1)

<span id="page-49-2"></span>**Tags:** atp.Status=draft

**Description** Physical CAN channel used for transmission by J1939Fscp. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[J1939FscpTxChannelComMNetworkHandleRef](#page-50-1) 1 [\[ECUC\\_J1939Fscp\\_00035\]](#page-50-2)

50 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Post-build time** –

<span id="page-49-4"></span>**[ECUC\_J1939Fscp\_00005] Definition of EcucParamConfContainerDef J1939Fscp**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Included Containers**

**ComMNetworkHandleRef**

**Multiplicity** 1

<span id="page-50-0"></span>**10.1.10 J1939FscpTxPg**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

c

d

c

**TxPg**

d

*Status:* DRAFT

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939FscpTxChannelComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Tags:** atp.Status=draft

**Parent Container** [J1939FscpTxChannel](#page-49-1)

[J1939FscpShmTxPdu](#page-56-0) 1 Contains the configuration of the PDU used to transmit the SHM

[J1939FscpTxPg](#page-51-1) 1..\* Contains the configuration of the transmitted SDM and of the

<span id="page-50-2"></span>**[ECUC\_J1939Fscp\_00035] Definition of EcucReferenceDef J1939FscpTxChannel**

**Description** Reference to the ComMChannel which corresponds to the J1939FscpTxChannel. This

**Post-build time** –

<span id="page-50-3"></span>**[ECUC\_J1939Fscp\_00025] Definition of EcucParamConfContainerDef J1939Fscp**

51 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

parameter is useful for the validation of the J1939Fscp configuration.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-50-1"></span>VARIANT-POST-BUILD

**Tags:** atp.Status=draft

upper layer PDU. **Tags:** atp.Status=draft

AUTOSAR CP R24-11

<span id="page-51-1"></span>Communication Protocol Handler for SAE J1939

transmitted SDG from the upper layer. This PDU can consume a

PG. This PDU can produce a meta data item of type CAN\_

**Container Name** J1939FscpTxPg **Parent Container** [J1939FscpTxChannel](#page-49-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**Priority**

*Status:* DRAFT

**Description** Contains the configuration of the transmitted SDM and of the upper layer PDU.

[J1939FscpShmTxPriority](#page-51-0) 0..1 [\[ECUC\\_J1939Fscp\\_00033\]](#page-51-2) [J1939FscpTxSrvt](#page-52-2) 1 [\[ECUC\\_J1939Fscp\\_00032\]](#page-52-3)

[J1939FscpSdgTxPdu](#page-52-1) 1 Contains the configuration of the PDU used to accept the

[J1939FscpSdmTxPdu](#page-54-1) 1 Contains the configuration of the PDU used to transmit the SDM

ID\_32.

<span id="page-51-2"></span>**[ECUC\_J1939Fscp\_00033] Definition of EcucIntegerParamDef J1939FscpShmTx**

**Description** Configures the priority to be used for transmission of the SHM message. This

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

52 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

J1939FscpSdgTxPdu. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

meta data item of type CAN\_ID\_32.

<span id="page-51-0"></span>parameter can be used to override the priority provided with MetaData from the

**Link time** X VARIANT-LINK-TIME

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** J1939FscpShmTxPriority

**Type** EcucIntegerParamDef

**Parent Container** [J1939FscpTxPg](#page-51-1)

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

<span id="page-52-3"></span>**[ECUC\_J1939Fscp\_00032] Definition of EcucFloatParamDef J1939FscpTxSrvt**

**Description** This parameter sets the maximum for the Safety-Relevant Validation Time (SRVT\_

the SDM is dropped. **Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**SdgTxPdu**

*Status:* DRAFT

**Configuration Parameters**

**Scope / Dependency** scope: local

**Parameter Name** J1939FscpTxSrvt **Parent Container** [J1939FscpTxPg](#page-51-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-52-0"></span>**10.1.11 J1939FscpSdgTxPdu**

**Container Name** J1939FscpSdgTxPdu **Parent Container** [J1939FscpTxPg](#page-51-1)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-2"></span>Maximum), which is used to determine a time limit for the transmission of the corresponding SDM message after transmission of an SHM message. After this time,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-52-4"></span>**[ECUC\_J1939Fscp\_00026] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Contains the configuration of the PDU used to accept the transmitted SDG from the

53 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Tags:** atp.Status=draft

<span id="page-52-1"></span>upper layer. This PDU can consume a meta data item of type CAN\_ID\_32.

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** J1939FscpSdgTxPduId **Parent Container** [J1939FscpSdgTxPdu](#page-52-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939FscpSdgTxPduRef **Parent Container** [J1939FscpSdgTxPdu](#page-52-1) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Description** The PDU identifier used for Transmit from PduR.

withAuto = true

<span id="page-53-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

54 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-53-1"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_J1939Fscp\_00028] Definition of EcucReferenceDef J1939FscpSdgTxPdu**

c

d

c

**Ref**

d

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** false

**PduId**

**Parameter Name Multiplicity ECUC ID**

[J1939FscpSdgTxPduId](#page-53-1) 1 [\[ECUC\\_J1939Fscp\\_00027\]](#page-53-2) [J1939FscpSdgTxPduRef](#page-53-0) 1 [\[ECUC\\_J1939Fscp\\_00028\]](#page-53-3)

<span id="page-53-2"></span>**[ECUC\_J1939Fscp\_00027] Definition of EcucIntegerParamDef J1939FscpSdgTx**

**Pre-compile time** X All Variants

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

<span id="page-54-4"></span>**[ECUC\_J1939Fscp\_00029] Definition of EcucParamConfContainerDef J1939Fscp**

**Description** Contains the configuration of the PDU used to transmit the SDM PG. This PDU can produce a meta data item of type CAN\_ID\_32.

[J1939FscpSdmTxPduId](#page-54-2) 1 [\[ECUC\\_J1939Fscp\\_00030\]](#page-54-3) [J1939FscpSdmTxPduRef](#page-55-1) 1 [\[ECUC\\_J1939Fscp\\_00031\]](#page-55-2)

<span id="page-54-3"></span>**[ECUC\_J1939Fscp\_00030] Definition of EcucIntegerParamDef J1939FscpSdmTx**

<span id="page-54-2"></span>5

55 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-54-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for TxConfirmation to PduR. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-54-0"></span>**10.1.12 J1939FscpSdmTxPdu**

**Container Name** J1939FscpSdmTxPdu **Parent Container** [J1939FscpTxPg](#page-51-1)

**Parameter Name** J1939FscpSdmTxPduId **Parent Container** [J1939FscpSdmTxPdu](#page-54-1)

c

d

c

d

**PduId**

**SdmTxPdu**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Link time** X VARIANT-LINK-TIME,

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

4

<span id="page-55-2"></span>**[ECUC\_J1939Fscp\_00031] Definition of EcucReferenceDef J1939FscpSdmTx**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

withAuto = true

<span id="page-55-1"></span>**Tags:** atp.Status=draft

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_J1939Fscp\_00022] Definition of EcucParamConfContainerDef J1939Fscp**

56 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939FscpSdmTxPduRef **Parent Container** [J1939FscpSdmTxPdu](#page-54-1) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-55-0"></span>**10.1.13 J1939FscpShmTxPdu**

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

d

c

d

**ShmTxPdu**

*Status:* DRAFT

**PduRef**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

AUTOSAR CP R24-11

<span id="page-56-0"></span>Communication Protocol Handler for SAE J1939

**Container Name** J1939FscpShmTxPdu **Parent Container** [J1939FscpTxChannel](#page-49-1)

**Parameter Name** J1939FscpShmTxPduId **Parent Container** [J1939FscpShmTxPdu](#page-56-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

c

d

c

**PduId**

**Description** Contains the configuration of the PDU used to transmit the SHM PG. This PDU produces a meta data item of type CAN\_ID\_32.

[J1939FscpShmTxPduId](#page-56-1) 1 [\[ECUC\\_J1939Fscp\\_00023\]](#page-56-2) [J1939FscpShmTxPduRef](#page-57-1) 1 [\[ECUC\\_J1939Fscp\\_00024\]](#page-57-2)

<span id="page-56-2"></span>**[ECUC\_J1939Fscp\_00023] Definition of EcucIntegerParamDef J1939FscpShmTx**

<span id="page-56-1"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** The PDU identifier used for TxConfirmation to PduR. **Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

VARIANT-POST-BUILD

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-57-2"></span>**[ECUC\_J1939Fscp\_00024] Definition of EcucReferenceDef J1939FscpShmTx**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**PduRef**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

MetaDataType.c

*Status:* DRAFT

MetaDataType.c

[J1939FscpTxSrvt](#page-52-2).c

**Post-Build Variant Value** false

**Parameter Name** J1939FscpShmTxPduRef **Parent Container** [J1939FscpShmTxPdu](#page-56-0) **Description** Reference to the global PDU.

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-57-0"></span>**10.2 Configuration Constraints**

<span id="page-57-1"></span>**Tags:** atp.Status=draft

This section lists constraints on the configuration of the [J1939Fscp](#page-8-29).

<span id="page-57-3"></span>**[CP\_SWS\_J1939Fscp\_CONSTR\_00001] Timing Constraints**

**Post-build time** –

dThe [J1939FscpMainFunctionPeriod](#page-40-1) shall be configured such that the cycle time is small enough to cope with all configured values for [J1939FscpRxSrvt](#page-44-0) and

<span id="page-57-4"></span>**[CP\_SWS\_J1939Fscp\_CONSTR\_00002] MetaData Transmission Constraint**

<span id="page-57-5"></span>**[CP\_SWS\_J1939Fscp\_CONSTR\_00003] MetaData Reception Constraint**

dThe two global Pdus that are referenced as [J1939FscpSdgTxPduRef](#page-53-0) and [J1939FscpSdmTxPduRef](#page-55-1) shall both refer to the same MetaDataType, or to no

dThe two global Pdus that are referenced as [J1939FscpSdgRxPduRef](#page-46-1) and [J1939FscpSdmRxPduRef](#page-47-3) shall both refer to the same MetaDataType, or to no

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-58-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Status:* DRAFT

*Upstream requirements:* SRS\_BSW\_00168

**cation**

**[CP\_SWS\_J1939Fscp\_NA\_00001] Requirements Not Applicable to this Specifi-**

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-59-0"></span>**B Change History of AUTOSAR Traceable Items**

links in the document.

[\[ECUC\\_J1939Fscp\\_00035\]](#page-50-2)

none

<span id="page-59-3"></span>**B.1.2 Changed Specification Items in R24-11**

**TOSAR Release R24-11**

<span id="page-59-2"></span>**B.1.1 Added Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-59-1"></span>**B.1 Traceable Item History of this Document According to AU-**

[\[CP\\_SWS\\_J1939Fscp\\_00001\]](#page-32-3) [\[CP\\_SWS\\_J1939Fscp\\_00002\]](#page-25-3) [\[CP\\_SWS\\_-](#page-17-0) [J1939Fscp\\_00003\]](#page-17-0) [\[CP\\_SWS\\_J1939Fscp\\_00004\]](#page-17-1) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-18-5) [00005\]](#page-18-5) [\[CP\\_SWS\\_J1939Fscp\\_00006\]](#page-18-2) [\[CP\\_SWS\\_J1939Fscp\\_00007\]](#page-18-4) [\[CP\\_-](#page-18-3) [SWS\\_J1939Fscp\\_00008\]](#page-18-3) [\[CP\\_SWS\\_J1939Fscp\\_00009\]](#page-19-5) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-19-4) [00010\]](#page-19-4) [\[CP\\_SWS\\_J1939Fscp\\_00011\]](#page-20-1) [\[CP\\_SWS\\_J1939Fscp\\_00012\]](#page-21-2) [\[CP\\_-](#page-23-4) [SWS\\_J1939Fscp\\_00013\]](#page-23-4) [\[CP\\_SWS\\_J1939Fscp\\_00014\]](#page-19-3) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-20-2) [00015\]](#page-20-2) [\[CP\\_SWS\\_J1939Fscp\\_00016\]](#page-20-3) [\[CP\\_SWS\\_J1939Fscp\\_00017\]](#page-21-1) [\[CP\\_-](#page-21-4) [SWS\\_J1939Fscp\\_00018\]](#page-21-4) [\[CP\\_SWS\\_J1939Fscp\\_00020\]](#page-22-0) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-21-3) [00021\]](#page-21-3) [\[CP\\_SWS\\_J1939Fscp\\_00022\]](#page-22-1) [\[CP\\_SWS\\_J1939Fscp\\_00023\]](#page-22-2) [\[CP\\_-](#page-22-3) [SWS\\_J1939Fscp\\_00024\]](#page-22-3) [\[CP\\_SWS\\_J1939Fscp\\_00025\]](#page-22-4) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-22-5) [00026\]](#page-22-5) [\[CP\\_SWS\\_J1939Fscp\\_00027\]](#page-29-2) [\[CP\\_SWS\\_J1939Fscp\\_00028\]](#page-20-0) [\[CP\\_-](#page-25-4) [SWS\\_J1939Fscp\\_90001\]](#page-25-4) [\[CP\\_SWS\\_J1939Fscp\\_90002\]](#page-32-4) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-33-0) [90003\]](#page-33-0) [\[CP\\_SWS\\_J1939Fscp\\_90004\]](#page-26-4) [\[CP\\_SWS\\_J1939Fscp\\_90005\]](#page-27-4) [\[CP\\_-](#page-27-5) [SWS\\_J1939Fscp\\_90006\]](#page-27-5) [\[CP\\_SWS\\_J1939Fscp\\_90007\]](#page-28-1) [\[CP\\_SWS\\_J1939Fscp\\_-](#page-31-3) [90008\]](#page-31-3) [\[CP\\_SWS\\_J1939Fscp\\_90009\]](#page-30-4) [\[CP\\_SWS\\_J1939Fscp\\_90010\]](#page-29-5) [\[CP\\_SWS\\_-](#page-30-5) [J1939Fscp\\_90011\]](#page-30-5) [\[CP\\_SWS\\_J1939Fscp\\_90012\]](#page-23-3) [\[CP\\_SWS\\_J1939Fscp\\_90013\]](#page-24-8) [\[ECUC\\_J1939Fscp\\_00001\]](#page-39-4) [\[ECUC\\_J1939Fscp\\_00002\]](#page-39-5) [\[ECUC\\_J1939Fscp\\_00003\]](#page-41-4) [\[ECUC\\_J1939Fscp\\_00004\]](#page-42-4) [\[ECUC\\_J1939Fscp\\_00005\]](#page-49-4) [\[ECUC\\_J1939Fscp\\_00006\]](#page-40-2) [\[ECUC\\_J1939Fscp\\_00007\]](#page-41-3) [\[ECUC\\_J1939Fscp\\_00008\]](#page-40-3) [\[ECUC\\_J1939Fscp\\_00009\]](#page-47-5) [\[ECUC\\_J1939Fscp\\_00010\]](#page-48-2) [\[ECUC\\_J1939Fscp\\_00011\]](#page-49-3) [\[ECUC\\_J1939Fscp\\_00012\]](#page-43-2) [\[ECUC\\_J1939Fscp\\_00013\]](#page-45-4) [\[ECUC\\_J1939Fscp\\_00014\]](#page-45-3) [\[ECUC\\_J1939Fscp\\_00015\]](#page-46-3) [\[ECUC\\_J1939Fscp\\_00016\]](#page-46-4) [\[ECUC\\_J1939Fscp\\_00017\]](#page-47-2) [\[ECUC\\_J1939Fscp\\_00018\]](#page-47-4) [\[ECUC\\_J1939Fscp\\_00019\]](#page-44-3) [\[ECUC\\_J1939Fscp\\_00020\]](#page-44-2) [\[ECUC\\_J1939Fscp\\_00021\]](#page-42-3) [\[ECUC\\_J1939Fscp\\_00022\]](#page-55-3) [\[ECUC\\_J1939Fscp\\_00023\]](#page-56-2) [\[ECUC\\_J1939Fscp\\_00024\]](#page-57-2) [\[ECUC\\_J1939Fscp\\_00025\]](#page-50-3) [\[ECUC\\_J1939Fscp\\_00026\]](#page-52-4) [\[ECUC\\_J1939Fscp\\_00027\]](#page-53-2) [\[ECUC\\_J1939Fscp\\_00028\]](#page-53-3) [\[ECUC\\_J1939Fscp\\_00029\]](#page-54-4) [\[ECUC\\_J1939Fscp\\_00030\]](#page-54-3) [\[ECUC\\_J1939Fscp\\_00031\]](#page-55-2) [\[ECUC\\_J1939Fscp\\_00032\]](#page-52-3) [\[ECUC\\_J1939Fscp\\_00033\]](#page-51-2)

AUTOSAR CP R24-11

Communication Protocol Handler for SAE J1939

<span id="page-60-0"></span>**B.1.3 Deleted Specification Items in R24-11**

[\[CP\\_SWS\\_J1939Fscp\\_CONSTR\\_00001\]](#page-57-3) [\[CP\\_SWS\\_J1939Fscp\\_CONSTR\\_00002\]](#page-57-4)

61 of 61 Document ID 1106: AUTOSAR\_CP\_SWS\_SAEJ1939FunctionalSafetyCommProtocol

<span id="page-60-1"></span>**B.1.4 Added Constraints in R24-11**

[\[CP\\_SWS\\_J1939Fscp\\_CONSTR\\_00003\]](#page-57-5)

<span id="page-60-2"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-60-3"></span>**B.1.6 Deleted Constraints in R24-11**

none

none

none