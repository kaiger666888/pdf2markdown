• Changed document name to include

• Support for dynamic address allocation

• Extended acronyms / abbreviations and

• Changed Document Status from Final to

• Support for Request/Ack routing

**Document Title** Requirements on BSW Modules

**Document Change History**

"CP"

• No content changes

• Converted to LATEX

• Improved linking of terms

• No content changes

• No content changes

• Editorial changes

• Added traceability matrix

• Support for Request2

references

published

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

2016-11-30 4.3.0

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

5

1 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

**Document Identification No** 613

for SAE J1939

• Editorial changes

• Editorial changes

• Editorial changes

documentation

J1939 Transport Layer

• Initial Release

• Removed chapter(s) on change

• Includes requirements from the late SRS

4

2 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions To Be Used](#page-6-0) 7

[3 Acronyms and Abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[4.1 General Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 Functional Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1.1 MetaData Handling](#page-9-3) . . . . . . . . . . . . . . . . . . . . 10

[4.2 Requirements for the SAE J1939 Transport Layer module](#page-10-0) . . . . . . . . 11 [4.2.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2.1 Configuration](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2.2 Initialization](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.2.3 Normal Operation](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.2.2.4 Shutdown Operation](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [4.2.2.5 Fault Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [4.2.3 Non-Functional Requirements \(Qualities\)](#page-21-0) . . . . . . . . . . . . 22 [4.3 Requirements for the SAE J1939 Request Manager](#page-23-0) . . . . . . . . . . . 24 [4.3.1 Functional Overview](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.3.2 Functional Requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [4.3.2.1 Configuration](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.2.2 Initialization](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.3.2.3 Normal Operation](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26 [4.3.2.4 Shutdown Operation](#page-27-0) . . . . . . . . . . . . . . . . . . . 28

[4.4 Requirements for the SAE J1939 Network Management](#page-29-0) . . . . . . . . . 30 [4.4.1 Functional Overview](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [4.4.2 Functional Requirements](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [4.4.2.1 Configuration](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.4.2.2 Initialization](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.4.2.3 Normal Operation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [4.4.2.4 Shutdown Operation](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [4.4.2.5 Fault Operation](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35

[5 Requirements Tracing](#page-35-0) 36

[6 References](#page-36-0) 37

[A History of Requirements](#page-37-0) 38

4 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

[lease R21-11](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [A.1.1 Added Requirements in R21-11](#page-37-2) . . . . . . . . . . . . . . . . . 38 [A.1.2 Changed Requirements in R21-11](#page-37-3) . . . . . . . . . . . . . . . . 38

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-37-1)

[2.1 Requirements Guidelines](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[A.1.3 Deleted Requirements in R21-11](#page-37-4) . . . . . . . . . . . . . . . . . 38

[lease R22-11](#page-37-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [A.2.1 Added Requirements in R22-11](#page-37-6) . . . . . . . . . . . . . . . . . 38 [A.2.2 Changed Requirements in R22-11](#page-37-7) . . . . . . . . . . . . . . . . 38 [A.2.3 Deleted Requirements in R22-11](#page-37-8) . . . . . . . . . . . . . . . . . 38

[lease R23-11](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.3.1 Added Requirements in R23-11](#page-38-1) . . . . . . . . . . . . . . . . . 39 [A.3.2 Changed Requirements in R23-11](#page-38-2) . . . . . . . . . . . . . . . . 39 [A.3.3 Deleted Requirements in R23-11](#page-38-3) . . . . . . . . . . . . . . . . . 39

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-37-5)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-38-0)

[B Not Applicable Requirements](#page-39-0) 40

5 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-5-0"></span>**1 Scope of Document**

J1939 Network Management])

tained in the [\[5,](#page-36-5) RS Diagnostics].

Transport Layer])

Manager])

This document specifies the requirements for the following BSW modules:

• [SAE J1939 Transport Layer](#page-8-0) module ([J1939Tp](#page-7-1), see [\[1,](#page-36-1) SWS SAE J1939

• [SAE J1939 Request Manager](#page-8-1) ([J1939Rm](#page-7-2), see [\[2,](#page-36-2) SWS J1939 SAE Request

• [SAE J1939 Network Management](#page-8-2) module ([J1939Nm](#page-7-3), see [\[3,](#page-36-3) SWS SAE

The requirements for the [SAE J1939 Diagnostic Communication Manager](#page-8-3) [\(](#page-7-4) [J1939Dcm](#page-7-4), see [\[4,](#page-36-4) SWS SAE J1939 Diagnostic Communication Manager]) are con-

6 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see [\[6,](#page-36-6) AUTOSAR Standardization Template], chapter Support

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see [\[6,](#page-36-6) AUTOSAR Standardization Template], chap-

7 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

There are no special guidelines for requirements for the Bus Mirroring.

<span id="page-6-0"></span>**2 Conventions To Be Used**

for Traceability.

ter Support for Traceability.

<span id="page-6-1"></span>**2.1 Requirements Guidelines**

<span id="page-7-0"></span>**3 Acronyms and Abbreviations**

are not included in the [\[7,](#page-36-7) AUTOSAR Glossary].

<span id="page-7-25"></span>AC [SAE J1939](#page-8-4) [AddressClaimed](#page-7-5) [PG](#page-7-6) BSW Basic Software (module) of AUTOSAR

<span id="page-7-3"></span><span id="page-7-2"></span>J1939Nm [SAE J1939 Network Management](#page-8-2) J1939Rm [SAE J1939 Request Manager](#page-8-1) J1939Tp [SAE J1939 Transport Layer](#page-8-0)

<span id="page-7-28"></span><span id="page-7-20"></span>CA [Controller Application](#page-7-7) DA [Destination Address](#page-7-8) DET [Default Error Tracer](#page-7-9)

<span id="page-7-21"></span>EDP [Extended Data Page](#page-7-11)

<span id="page-7-12"></span>PDU [Protocol Data Unit](#page-8-5)

<span id="page-7-24"></span><span id="page-7-17"></span><span id="page-7-6"></span>PGN [Parameter Group Number](#page-7-16)

**Abbreviation / Acronym Description**

<span id="page-7-22"></span>DP [Data Page](#page-7-10)

<span id="page-7-26"></span><span id="page-7-1"></span>MetaData [PDU](#page-7-12) [Meta Data](#page-7-13)

<span id="page-7-23"></span>PDU1 [PDU Type 1s](#page-7-14) PDU2 [PDU Type 2s](#page-8-6) PDUF [PDU Format](#page-8-7) PDUS [PDU Specific](#page-8-8) PG [Parameter Group](#page-7-15)

<span id="page-7-19"></span>SA [Source Address](#page-8-9)

**Term Description**

The glossary below includes acronyms and abbreviations relevant to [SAE J1939](#page-8-4) that

<span id="page-7-4"></span>J1939Dcm [SAE J1939 Diagnostic Communication Manager](#page-8-3)

<span id="page-7-5"></span>AddressClaimed Used to claim an address on an [SAE J1939](#page-8-4) bus ([PGN](#page-7-17) =

<span id="page-7-27"></span>Acknowledgement Used to acknowledge a [Request](#page-8-10) on an [SAE J1939](#page-8-4) bus ([PGN](#page-7-17) =

<span id="page-7-9"></span>Default Error Tracer Supports reporting of [development errors](#page-7-18) and [runtime](#page-8-11)

<span id="page-7-18"></span>Development Error An error that is surely detected during development time. This

Local Address Refers to the [source address](#page-8-9) of a transmitted [PG](#page-7-6) and the

<span id="page-7-13"></span>PDU MetaData Meta data transferred alongside a [PDU](#page-7-12). For [SAE J1939](#page-8-4), this can

N-PDU [PDU](#page-7-12) of the [SAE J1939 Transport Layer](#page-8-0), exchanged with

N-SDU SDU of the [SAE J1939 Transport Layer](#page-8-0), exchanged with

<span id="page-7-16"></span>Parameter Group Number Identifier of a [Parameter Group](#page-7-15) (18 bits, contains [EDP](#page-7-21), [DP](#page-7-22),

<span id="page-7-14"></span>PDU Type 1 This kind of [PGs](#page-7-6) can be sent to a specific [destination ad-](#page-7-8)

8 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

the CAN Interface.

the PDU Router.

[PDUF](#page-7-23), [PDUS](#page-7-24))

[dress](#page-7-8).

class of errors typically stops the ECU.

[destination address](#page-7-8) of a received [PG](#page-7-6).

be the CAN ID, the [SA](#page-7-19), the [DA](#page-7-20), or the Priority of a [PGN](#page-7-17).

<span id="page-7-7"></span>Controller Application The role of an ECU that is tied to one [source address](#page-8-9).

0x0EE00).

0x0E800).

[errors](#page-8-11).

<span id="page-7-11"></span><span id="page-7-10"></span>Data Page The most significant bit (MSB) of the 18 bit [PGN](#page-7-17). Extended Data Page The second bit (after MSB) of the 18 bit [PGN](#page-7-17).

<span id="page-7-8"></span>Destination Address The address of the receiver of a [PG](#page-7-6).

<span id="page-7-15"></span>Parameter Group A message on an [SAE J1939](#page-8-4) bus.

**Term Description**

<span id="page-8-3"></span>SAE J1939 Diagnostic Commu-

<span id="page-8-2"></span>SAE J1939 Network Manage-

nication Manager

ment

<span id="page-8-8"></span><span id="page-8-7"></span>PDU Format The middle byte of the 18 bit [PGN](#page-7-17). PDU Specific The lower byte of the 18 bit [PGN](#page-7-17).

<span id="page-8-6"></span>PDU Type 2 This kind of [PGs](#page-7-6) is always broadcast to the whole network.

<span id="page-8-5"></span>Protocol Data Unit A message transferred between the layers of the AUTOSAR stack, also known as [I-PDU](#page-7-12). Remote Address Refers to the [destination address](#page-7-8) of a transmitted [PG](#page-7-6) and

<span id="page-8-10"></span>Request / Request2 [SAE J1939](#page-8-4) [PGs](#page-7-6) used to request information from another ECU

<span id="page-8-4"></span>SAE J1939 A standard published by the SAE that describes the communica-

<span id="page-8-1"></span>SAE J1939 Request Manager The [SAE J1939](#page-8-4) Request Manager handles the requests and

<span id="page-8-0"></span>SAE J1939 Transport Layer The [SAE J1939](#page-8-4) Transport Layer module handles the [SAE](#page-8-4)

TP.CM [SAE J1939](#page-8-4) Transport Protocol Connection Management mes-

9 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

TP.DT [SAE J1939](#page-8-4) Transport Protocol Data Transfer message.

<span id="page-8-11"></span>Runtime Error An error that is only detected during run-time of an ECU.

also [\[8,](#page-36-8) SAE J1939].

73].

<span id="page-8-9"></span>Source Address The address of the transmitter of a [PG](#page-7-6).

sage.

the [source address](#page-8-9) of a received [PG](#page-7-6).

(Request [PGN](#page-7-17) = 0x0EA00, Request2 [PGN](#page-7-17) = 0x0C900).

tion of ECUs of commercial vehicles (on-road and off-road). See

The [SAE J1939](#page-8-4) Diagnostic Communication Manager handles the diagnostic messages of the [SAE J1939](#page-8-4) [Controller Ap](#page-7-7)[plications](#page-7-7) implemented by an ECU. See also [\[9,](#page-36-9) SAE J1939

The [SAE J1939](#page-8-4) Network Management module handles the address arbitration of the [SAE J1939](#page-8-4) [Controller Applica](#page-7-7)[tions](#page-7-7) implemented by an ECU. See also [\[10,](#page-36-10) SAE J1939 81].

acknowledgements of the [SAE J1939](#page-8-4) [Controller Applica](#page-7-7)[tions](#page-7-7) implemented by an ECU. See also [\[11,](#page-36-11) SAE J1939 21].

[J1939](#page-8-4) transport protocols for the [Controller Applications](#page-7-7)

implemented by an ECU. See also [\[11,](#page-36-11) SAE J1939 21].

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-4"></span>**[SRS\_J1939\_00049] J1939 Modules shall support MetaData** d

[BSW](#page-7-25) modules supporting [J1939](#page-8-4) features.

• [Request](#page-8-10) from arbitrary address.

• [Request](#page-8-10) for [AddressClaimed](#page-7-5).

• Answer to request via TP.

[PDUs](#page-7-12) with [MetaData](#page-7-26).

*Description:* The AUTOSAR [BSW](#page-7-25) modules that support the [J1939](#page-8-4) standard shall support

*Rationale:* [J1939](#page-8-4) requires a flexible approach to CAN IDs that must be reflected by all

10 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-9-1"></span>**4.1 General Requirements**

<span id="page-9-2"></span>**4.1.1 Functional Requirements**

<span id="page-9-3"></span>**4.1.1.1 MetaData Handling**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01552\)](#page-35-1)*

–

<span id="page-10-0"></span>**4.2 Requirements for the SAE J1939 Transport Layer module**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-0) [Transport Layer](#page-8-0) module, which implements the transport protocol defined by [\[11,](#page-36-11) SAE J1939-21] with the variants BAM (Broadcast Announce Message) for broadcast mode and CMDT (Connection Mode Data Transfer, also known as RTS/CTS) for point

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Transport Layer](#page-8-0) module is

**Figure 4.1: Position of the [J1939Tp](#page-7-1) in the AUTOSAR architecture**

11 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-10-1"></span>**4.2.1 Functional Overview**

to point communication.

situated.

This section describes the requirements on configurability of the module [J1939](#page-8-0)

<span id="page-11-3"></span>**[SRS\_J1939\_00001] The J1939 Transport Layer module shall be configurable to**

*Rationale:* Some networks do not use CMDT. In these cases, the CMDT protocol shall be

<span id="page-11-2"></span>**[SRS\_J1939\_00002] The J1939 Transport Layer module shall identify each N-SDU**

*Use Case:* The PDU-Router can handle all N-SDUs (FlexRay, CAN and LIN) regardless of addressing mode particularity of its underlying protocols.

12 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Transport Layer module shall identify each N-SDU with a unique

Furthermore, a symbolic name shall be assigned for each N-SDU identifier

identifier, so that the upper layer can address an N-SDU without any assumption on the addressing mode configuration of the J1939Tp.

*Use Case:* ECUs that only support cyclic transmission of DM1 and no other large

omitted completely to save resources.

value to simplify the API usage.

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01056,](#page-35-3) [RS\\_BRF\\_01024\)](#page-35-4)*

*Rationale:* Independence of upper layer from the J1939Tp configuration.

The J1939 Transport Layer module shall be configurable to support either both the transport protocol variants BAM and CMDT or only the transport protocol

<span id="page-11-0"></span>**4.2.2 Functional Requirements**

**support only transport protocol variant BAM** d

variant BAM.

message.

–

–

<span id="page-11-1"></span>**4.2.2.1 Configuration**

[Transport Layer](#page-8-0).

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

**with a unique identifier** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-12-0"></span>**[SRS\_J1939\_00043] The J1939 Transport Layer module shall support generic**

without configured CAN ID, only for transmission).

Concept 579 "Support for Heavy Duty Vehicles"

dynamic in J1939 networks.

connection (SA-DA-relation).

dynamic in J1939 networks.

*Dependencies:* [SRS\_J1939\_00049]

*Dependencies:* [SRS\_J1939\_00049]

*Rationale:* Save configuration effort and resources by using N-PDUs for more than one

*Use Case:* The SA of received frames and the DA of transmitted frames are usually very

<span id="page-12-1"></span>**[SRS\_J1939\_00044] The J1939 Transport Layer module shall support generic**

*Rationale:* Save configuration effort and resources by using N-SDUs for more than one

*Use Case:* The SA of received frames and the DA of transmitted frames are usually very

13 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

All N-SDUs of J1939 Transport Layer module shall have a fixed PGN, but DA and SA can either be handled dynamically, or be statically configured.

The N-SDUs of a generic channel may carry MetaData which transfers the actual SA/DA at runtime. These N-SDUs are called generic N-SDUs.

A channel with fixed DA/SA (either because no MetaData is used by the

channel, a channel with variable SA/DA is called a generic channel.

channel and a channel for different connections (SA-DA-relations).

N-PDUs, or because DA and SA are defined by the channel) is called a specific

The N-PDUs of a generic channel either represent specific PGs (TP.CM, TP.DT, or direct frames with fixed PGN), or are completely generic (direct frames

**channels** d

*Description:*

*Supporting Material:*

**N-SDUs** d

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

<span id="page-13-1"></span>**[SRS\_J1939\_00003] The N-PDUs used to transport a J1939Tp N-SDUs shall be**

• n=3 for BAM with dynamic length - TP.CM / TP.DT / direct,

*Use Case:* A channel that only supports BAM does not need TP.CM in reverse direction.

<span id="page-13-0"></span>**[SRS\_J1939\_00004] The J1939 Transport Layer module shall identify each N-PDU**

• n=2 for BAM with fixed length - TP.CM / TP.DT,

Each N-SDU shall have a 1:n statically configured association to N-PDUs,

• n=1 if the N-SDU Data Length <= 8 Bytes (not handled by J1939Tp),

• n=3 for CMDT with fixed length - TP.CM (Tx) / TP.CM (Rx) / TP.DT, and

Each N-PDU shall have a 1:m statically configured association to N-SDUs, where m=number of different N-SDUs (generic or specific) that use that N-PDU.

The J1939 Transport Layer module shall identify each N-PDU with a unique

Furthermore, a symbolic name may be assigned for each identifier value to

• n=4 for CMDT with dynamic length - TP.CM (Tx) / TP.CM (Rx) / TP.DT / direct.

**statically configured** d

where:

*Rationale:* Simplification of configuration.

identifier.

–

simplify the implementation.

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01056,](#page-35-3) [RS\\_BRF\\_01024\)](#page-35-4)*

*Rationale:* Independence of upper layer from the J1939Tp configuration.

*Use Case:* The CanIf can handle all N-PDUs regardless of actual upper layer module.

14 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

[SAE J1939-21]

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

**with a unique identifier** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-2"></span>**[SRS\_J1939\_00006] The properties of a J1939Tp N-SDU shall be statically con-**

• Communication direction: sender or receiver

• N-SDU Length Type: Variable/Fixed

• J1939 Parameter Group Number (PGN)

• Optionally: Transport protocol variant

• Optionally: SA and/or DA for generic channels

*Rationale:* At runtime the J1939 Transport Layer module must have all the needed information to manage a transport connection.

This section describes the requirements on the initialization phase of the module

<span id="page-14-1"></span>**[SRS\_J1939\_00010] The J1939 Transport Layer module shall implement an inter-**

transport protocol connections in a default state (Idle).

5

15 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Transport Layer module implements an interface for initialization.

This service shall initialize all global variables of the module and set all

J1939Tp N-SDU:

• unique N-SDU identifier

• Maximum N-SDU length

• Associated N-PDU identifiers

have to be used for the N-SDU.

protocol is required.

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00003]

*Use Case:* Set Transport Layer module to a defined state.

variant.

–

The configuration shall statically assign the following properties to each

The properties are required for the runtime decision which N-PDU identifiers

The effective length of the transmitted data determines whether a transport

For generic N-SDUs, the destination address determines the used protocol

**figured** d

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

<span id="page-14-0"></span>**4.2.2.2 Initialization**

**face for initialization** d

*Dependencies:* –

*Description:*

[J1939 Transport Layer](#page-8-0).

*Rationale:* Basic functionality.

4

<span id="page-15-1"></span>**[SRS\_J1939\_00011] The J1939 Transport Layer services shall not be operational**

to return an error and a development error shall be reported.

*Use Case:* To avoid usage of the module without a complete initialization - this could cause

This section describes the requirements on the "normal" functionality of the module

<span id="page-15-2"></span>**[SRS\_J1939\_00018] The AUTOSAR J1939 Transport Layer module shall support**

The number of concurrent connections supported by the AUTOSAR J1939 Transport Layer module depends on the used transport protocol and the

• If BAM is used: Only one connection shall be possible per local address

• If CMDT is used: Parallel connections from all local addresses (SA) to all

• If BAM has been used: One connection per remote node (SA) shall be

These restrictions are imposed by the way J1939 models multi packet

5

16 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

• If CMDT has been used: Parallel connections from all remote nodes (SA) to

Before using the transmission capabilities of the J1939 Transport Layer

module, it shall be initialized. If it is not initialized, the services of J1939Tp have

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01096,](#page-35-5) [RS\\_BRF\\_01136,](#page-35-6) [SRS\\_BSW\\_00101\)](#page-35-7)*

the transmission of corrupted frames.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

–

**before initializing the module** d

*Rationale:* Basic functionality.

*Dependencies:* [SRS\_J1939\_00010]

–

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01096\)](#page-35-5)*

<span id="page-15-0"></span>**4.2.2.3 Normal Operation**

[J1939 Transport Layer](#page-8-0).

**concurrent connections** d

transmitting direction. In the sending direction:

In the receiving direction:

remote nodes (DA) shall be possible.

all local addresses (DA) are possible.

communication via TP.CM and TP.DT.

(SA).

possible.

4

Transport Layer module shall allow concurrent connections.

<span id="page-16-0"></span>**[SRS\_J1939\_00019] The J1939 Transport Layer module shall support the trans-**

*Use Case:* Communication with more than one remote node at the same time.

whether BAM must be used for transmission.

*Rationale:* The transport protocol variant BAM is specified in [SAE J1939-21].

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00006], [SRS\_J1939\_00044]

variable length according to [SAE J1939-21].

whether CMDT must be used for transmission.

*Rationale:* The transport protocol variant CMDT is specified in [SAE J1939-21].

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00006], [SRS\_J1939\_00044]

[SAE J1939-21]

according to [SAE J1939-21].

An ECU must support parallel reception of N-SDUs that are issued either from different ECUs or shall be sent to different ECUs. So the AUTOSAR J1939

The J1939 Transport Layer module shall support the transport protocol variant BAM for I-PDUs with large payload (length > 8 Bytes) or variable length

During reception, the transport protocol variant is determined by the type of the

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall decide

initial TP.CM frame: BAM is used when a TP.CM\_BAM is received.

<span id="page-16-1"></span>**[SRS\_J1939\_00020] The AUTOSAR J1939 Transport Layer module shall support**

The AUTOSAR J1939 Transport Layer module shall support the transport protocol variant CMDT for I-PDUs with large payload (length > 8 Bytes) or

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall decide

initial TP.CM frame: CMDT is used when a TP.CM\_RTS is received.

17 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

During reception, the transport protocol variant is determined by the type of the

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

**port protocol variant BAM** d

*Use Case:* Transmission of DM1.

**the transport protocol variant CMDT** d

[SAE J1939-21]

*Use Case:* Transmission of DM2 after request.

[SAE J1939-21]

<span id="page-17-0"></span>**[SRS\_J1939\_00021] The J1939 Transport Layer module shall be compliant with**

*Description:* The J1939 Transport Layer module shall use the CAN Interface notification services reception notification and transmission confirmation.

*Use Case:* The J1939 Transport Layer module has to support the notification services

<span id="page-17-1"></span>**[SRS\_J1939\_00022] The timeout values of the J1939 transport protocol variants**

J1939-21] shall be supervised by the J1939 Transport Layer module.

*Description:* All the timeout values of the J1939 transport protocols specified in [SAE

*Use Case:* The J1939 Transport Layer module shall be able to abort when a timeout

*Description:* All unused bytes must be initialized to the value specified in [SAE J1939-21] for

<span id="page-17-3"></span>**[SRS\_J1939\_00025] The J1939 Transport Layer module shall be able to manage**

described in [SRS\_J1939\_00019] and [SRS\_J1939\_00020]. 5

18 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Transport Layer module shall be able to support more than one connection. Therefore it shall deal with BAM and CMDT connections in parallel. The J1939 transport protocol variant that must be used is determined as

*Rationale:* In AUTOSAR architecture, the J1939 Transport Layer module is placed between the PDU Router and the CAN Interface.

called by the CAN Interface.

*Rationale:* Timeout supervision is required by [SAE J1939-21].

<span id="page-17-2"></span>**[SRS\_J1939\_00024] Unused Bytes in N-PDUs shall be padded** d

*Rationale:* TP.DT shall always be transmitted with 8 bytes of data.

*Dependencies:* [SRS\_Can\_01003], [SRS\_Can\_01009]

**the CAN Interface module notifications** d

–

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01056\)](#page-35-3)*

occurs.

[SAE J1939-21]

TP.DT PGN (0xFF).

[SAE J1939-21]

**connections via BAM and CMDT in parallel** d

*Dependencies:* [SRS\_J1939\_00045]

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01600\)](#page-35-8)*

*Supporting Material:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Supporting Material:*

*Description:*

**shall be supervised** d

4

discernible by the TP.CM frame types and the DA (always 0xFF for BAM).

The block size values transmitted in TP.CM\_RTS and TP.CM\_CTS shall be calculated automatically. Configured values shall be interpreted as maximum

When the receiver of a CMDT connection has a timeout after transmission of TP.CM\_CTS or reception of previous TP.DT, or when a sequence error is encountered in a TP.DT, the J1939 Transport Layer module shall initiate

When triggered by the PduR, the J1939 Transport Layer module shall cancel an ongoing reception or transmission. In case of CMTD, an abort message

*Rationale:* Even though BAM and CMDT share the same TP frames, they are clearly

*Use Case:* A J1939 network supports the parallel transport of BAM and CMDT frames.

<span id="page-18-1"></span>**[SRS\_J1939\_00046] The J1939 Transport Layer module shall support automatic**

<span id="page-18-2"></span>**[SRS\_J1939\_00047] The J1939 Transport Layer module shall support retrans-**

*Use Case:* When a TP.DT frame is lost, it shall be retransmitted instead of terminating the

<span id="page-18-0"></span>**[SRS\_J1939\_00048] The J1939 Transport Layer module shall support cancella-**

5

19 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

*Use Case:* Connections may be cancelled because of changed vehicle states.

*Rationale:* The J1939 transport protocol supports completely dynamic block sizes.

*Use Case:* Use actually available buffer to reduce protocol overhead.

retransmission of the failed block. *Rationale:* To avoid loss of a complete message after protocol errors.

*Dependencies:* [SRS\_J1939\_00019], [SRS\_J1939\_00020]

[SAE J1939-21]

values.

–

**mission of lost TP.DT frames** d

connection.

[SAE J1939-21]

**tion of ongoing reception and transmission** d

shall be sent.

*Rationale:* Support complete API presented to PduR.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

**calculation of block sizes** d

4

<span id="page-19-1"></span>**[SRS\_J1939\_00038] The J1939 Transport Layer module shall provide an API to**

function to terminate, and finally initialize the module again.

20 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

de-initialized so that no operation is ongoing during initialization.

*Use Case:* Before re-initialization, the J1939 Transport Layer module should be

When the J1939 Transport Layer module needs to be re-initialized, the system is already running. It would lead to severe problems if a state variable is

initialized in the same moment in which it is updated e.g. by a callback function. And it would lead to severe overhead, if the system must be protected against

A safe workaround is to de-initialize the module first, then wait for any callback

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01640\)](#page-35-9)*

**shut down operation of the module** d

these problems.

*Rationale:* Clean handling of initialized state.

–

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01096\)](#page-35-5)*

<span id="page-19-0"></span>**4.2.2.4 Shutdown Operation**

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

<span id="page-20-1"></span>**[SRS\_J1939\_00023] The J1939 Transport Layer module shall handle unexpected**

module depends on the configured N-PDU type: • Unexpected TP.DT frames shall be ignored.

The handling of an unexpected received N-PDU by the J1939 Transport Layer

• Unexpected TP.CM\_BAM frames shall terminate an active connection and

• Unexpected TP.CM\_RTS frames shall terminate an active connection and start a new one if the PGN is the same. Otherwise they shall be answered by

• Unexpected TP.CM\_CTS and TP.CM\_EndOfMsgACK frames shall be

• Unexpected TP.Conn\_Abort frames for a different PGN shall be ignored.

The J1939 Transport Layer module shall be able to cope with invalid values in received TP frames (TP.CM, TP.DT). There are different possibilities of invalid

• Wrong sequence value: Abort connection (BAM) or retry transmission

• Wrong number of next block or wrong number of frames to transmit in

• Different values in TP.CM\_EndOfMsgACK from initial TP.CM\_RTS: Ignore.

• Contradicting number of frames and total size in TP.CM\_RTS or

<span id="page-20-0"></span>**4.2.2.5 Fault Operation**

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Supporting Material:*

*Description:*

**PDUs according to the SAE J1939 specification** d

start a new one.

ignored.

[SAE J1939-21]

values in TP frames.

TP.CM\_BAM: Ignore this frame.

TP.CM\_CTS: Abort connection. • Wrong PGN in any TP.CM: Ignore.

• DA in contained PDU1 PGN set: Ignore.

*Rationale:* Defined behavior when invalid values are received in TP frames.

5

21 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

*Rationale:* Protocol behavior on error.

**invalid values in received TP frames** d

TP.DT:

TP.CM:

(CMDT).

a TP.Conn\_Abort frame.

*Use Case:* A TP.CM\_CTS is received while the receiver still waits for data.

<span id="page-20-2"></span>**[SRS\_J1939\_00039] The J1939 Transport Layer module shall be able to cope with**

4

crash, independent of the actual number of received packets.

<span id="page-21-1"></span>**[SRS\_J1939\_00045] The J1939 Transport Layer module shall handle protocol**

When BAM is used, the connection is always silently aborted.

*Use Case:* Timeout after reception of TP.CM\_BAM or TP.DT, or timeout after transmission of TP.CM\_RTS, TP.CM\_CTS, TP.CM\_EndOfMsgACK or TP.DT.

<span id="page-21-2"></span>**[SRS\_J1939\_00040] The AUTOSAR J1939 Transport Layer module shall be based**

5

22 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

Reuse of existing standards for AUTOSAR BSW.

If no requirement is explicitly added or excluded, the implementation of the AUTOSAR J1939 Transport Layer module shall follow the [SAE J1939-21] specification for the transport protocol (section 5.10 and appendix C of SAE

The SAE J1939-21 specifications is the most used CAN related Transport

When a TP.CM\_BAM is received indicating a total length of 22 bytes in two packets or 17 bytes in 5 packets, the J1939 Transport Layer module should not

When a timeout occurs, the J1939 Transport Layer module shall abort the

When CMDT is used, the sender shall always send a TP.Conn\_Abort frame with abort reason 3, while the receiver shall initiate retransmission of expected

*Use Case:*

*Supporting Material:*

**timeout** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Dependencies:* [SRS\_J1939\_00047]

[SAE J1939-21]

packets if possible.

*Dependencies:* [SRS\_J1939\_00022], [SRS\_J1939\_00047]

[SAE J1939-21]

<span id="page-21-0"></span>**4.2.3 Non-Functional Requirements (Qualities)**

Layer in Trucks.

J1939-21 of December 2010).

*Rationale:* Defined behavior after timeout.

c*[\(RS\\_BRF\\_01728,](#page-35-2) [RS\\_BRF\\_01600\)](#page-35-8)*

**on SAE J1939 specifications** d

connection or retry transmission:

4

• Detection of errors (message loss/doubling/sequence)

<span id="page-22-0"></span>**[SRS\_J1939\_00041] The J1939 Transport Layer module shall implement trans-**

<span id="page-22-1"></span>**[SRS\_J1939\_00042] The J1939 Transport Layer interface shall be independent of**

*Rationale:* Layered Software Architecture. Information hiding. Common interface for all

23 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

is independent from its internal communication configuration and

The J1939 Transport Layer module shall offer the PDU Router an interface that

implementation. The only exception shall be the cancellation API which is

The J1939 Transport Layer module shall handle segmentation and reassembling of large PDUs. For this task, it shall have interfaces to the

Transport protocol on CAN according to SAE J1939:

• Segmentation of data in transmit direction

• Collection of data in receive direction

**port protocol functionalities in the layered software architecture** d

PDU Router and the CAN Interface.

• Control of data flow

[SAE J1939-21]

*Rationale:* Interfaces and interaction

–

configurable.

applications

*Dependencies:* [SRS\_J1939\_00048]

–

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

**its internal configuration** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01728\)](#page-35-2)*

<span id="page-23-0"></span>**4.3 Requirements for the SAE J1939 Request Manager**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-1) [Request Manager](#page-8-1), which implements the request management protocol defined by [\[11,](#page-36-11) SAE J1939-21] using the [Request](#page-8-10), the [Request2](#page-8-10), and the [Acknowledgement](#page-7-27)

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Request Manager](#page-8-1) is situated.

**Figure 4.2: Position of the [J1939Rm](#page-7-2) in the AUTOSAR architecture**

24 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-23-1"></span>**4.3.1 Functional Overview**

[PG](#page-7-6).

<span id="page-24-0"></span>**4.3.2 Functional Requirements**

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01736\)](#page-35-11)*

<span id="page-24-2"></span>**[SRS\_J1939\_00005] The local addresses of the ECU shall be configurable** d

transmitted messages shall be configurable. *Rationale:* The ECU needs to be able to support more than one function.

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-24-3"></span>**[SRS\_J1939\_00007] The queue size for transmitted PGs shall be configurable** d

*Description:* The size of the queues for the transmitted PGs Request and Acknowledgment

*Rationale:* The number of outgoing Request or Acknowledgement PGs strongly depends

*Description:* The J1939 Request Manager shall support configuration of the PGNs for which

25 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

*Rationale:* The set of PGNs that need to be requested is strongly use case dependent.

Concept 579 "Support for Heavy Duty Vehicles"

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-24-4"></span>**[SRS\_J1939\_00008] Requestable PGNs shall be configurable** d

a request shall be accepted.

*Use Case:* An engine ECU might also control the retarder.

shall be configurable separately.

on the use case.

*Use Case:* Adaptation to actual use case.

*Use Case:* Adaptation to actual use case.

The addresses which are accepted by the J1939 Request Manager when used as destination address of received messages or as source addresses of

<span id="page-24-1"></span>**4.3.2.1 Configuration**

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-35-10)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-35-10)*

*Supporting Material:*

*Supporting Material:*

<span id="page-25-3"></span>**[SRS\_J1939\_00009] The upper layers using J1939 Request Manager services**

The J1939 Network Management module and J1939 Diagnostic

<span id="page-25-2"></span>**[SRS\_J1939\_00012] The J1939 Request Manager shall provide an interface for**

initialization of all states and all global variables of the module.

<span id="page-25-4"></span>**[SRS\_J1939\_00014] The J1939 Request Manager shall forward incoming re-**

5

26 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Request Manager shall filter incoming Request and Request2 PGs (destination address, PGN) and call the request indication of the modules

*Description:* The J1939 Request Manager shall provide and implement an interface for

Concept 579 "Support for Heavy Duty Vehicles"

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01096,](#page-35-5) [RS\\_BRF\\_01136,](#page-35-6) [SRS\\_BSW\\_00101\)](#page-35-7)*

*Use Case:* Dispatching of received requests to the correct destination module.

The J1939 Request Manager needs to support requests for AddressClaimed, diagnostic messages, and application messages. Not all upper layer modules

Communication Manager will not always be present, and the PGNs supported by J1939 Diagnostic Communication Manager or the application are also use

*Description:* The J1939 Request Manager shall be able to configure used APIs and callbacks/callouts for arbitrary upper layer modules.

need all features of J1939 Request Manager.

Concept 579 "Support for Heavy Duty Vehicles"

case dependent.

**shall be configurable** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01592\)](#page-35-10)*

<span id="page-25-0"></span>**4.3.2.2 Initialization**

**module initialization** d

*Dependencies:* –

<span id="page-25-1"></span>**4.3.2.3 Normal Operation**

**quests to configured destinations** d

*Rationale:* Request handling

configured for that PGN.

*Supporting Material:*

*Description:*

*Rationale:* Basic functionality *Use Case:* ECU initialization

4

<span id="page-26-2"></span>**[SRS\_J1939\_00015] The J1939 Request Manager shall forward incoming ac-**

*Use Case:* Dispatching of received acknowledgements to the correct destination module. *Dependencies:* Configuration of acknowledgement destinations, see [SRS\_J1939\_00005], [SRS\_J1939\_00008], and [SRS\_J1939\_00009]

<span id="page-26-0"></span>**[SRS\_J1939\_00016] The J1939 Request Manager shall provide an interface for**

The J1939 Request Manager shall provide and implement an interface for transmission of requests for arbitrary PGNS from a configured set of source

Concept 579 "Support for Heavy Duty Vehicles"

addresses to arbitrary destination addresses.

*Dependencies:* Configuration of source addresses and request functionality, see [SRS\_J1939\_00005] and [SRS\_J1939\_00009]

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-26-1"></span>**[SRS\_J1939\_00017] The J1939 Request Manager shall provide an interface for**

source addresses for arbitrary acknowledged addresses.

*Dependencies:* Configuration of source addresses and acknowledgement functionality, see [SRS\_J1939\_00005] and [SRS\_J1939\_00009]

5

27 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Request Manager shall provide and implement an interface for transmission of acknowledgements for arbitrary PGNS from a configured set of

The J1939 Request Manager shall filter incoming Acknowledgement PGs (acknowledged address, PGN) and call the acknowledgement indication of the

*Dependencies:* Configuration of request destinations, see [SRS\_J1939\_00005], [SRS\_J1939\_00008], and [SRS\_J1939\_00009]

**knowledgements to configured destinations** d

*Rationale:* Acknowledgement handling

**transmission of request messages** d

*Rationale:* Request handling

*Use Case:* Transmission of requests

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01056\)](#page-35-3)*

**transmission of acknowledgement messages** d

*Use Case:* Transmission of acknowledgements

*Rationale:* Acknowledgement handling

modules configured for that PGN.

Concept 579 "Support for Heavy Duty Vehicles"

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c*[\(RS\\_BRF\\_01592\)](#page-35-10)*

c*[\(RS\\_BRF\\_01592\)](#page-35-10)*

4

<span id="page-27-2"></span>**[SRS\_J1939\_00026] The J1939 Request Manager shall support timeout supervi-**

outgoing requests. The timeout shall be stopped when a suitable

When not stopped, a configurable callback function shall be invoked.

The J1939 Request Manager shall be configurable to supervise timeout of

acknowledgement was received, when the requested PGN was received by COM, or when a dedicated interface of the J1939 Request Manager is called.

The J1939 Request Manager shall be able to forward received requests and acknowledgements to connected channels, such that a request for a node that

is connected to another channel can be correctly processed, and the

Concept 579 "Support for Heavy Duty Vehicles"

*Use Case:* Monitor timeout of the response to a transmitted request message.

Concept 579 "Support for Heavy Duty Vehicles"

*Dependencies:* Configuration of timeout supervision functionality, see [SRS\_J1939\_00009]

<span id="page-27-3"></span>**[SRS\_J1939\_00050] The J1939 Request Manager shall route incoming requests**

acknowledgement is visible to the originator of the request.

*Use Case:* When a gateway routes J1939 messages, a request for such a message must also be routed, as well as an acknowledgement to that request.

<span id="page-27-1"></span>**[SRS\_J1939\_00013] The J1939 Request Manager shall provide an interface for**

5

28 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

*Description:* The J1939 Request Manager shall provide and implement an interface for

de-initialization of the module.

Concept 579 "Support for Heavy Duty Vehicles"

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**module shutdown** d

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01056\)](#page-35-3)*

**sion for outgoing requests** d

*Rationale:* Request handling

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01600\)](#page-35-8)*

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01600\)](#page-35-8)*

<span id="page-27-0"></span>**4.3.2.4 Shutdown Operation**

*Rationale:* Basic functionality

**and acknowledgements to connected channels** d

*Rationale:* Request and acknowledgement routing

4

29 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

*Use Case:* ECU shutdown, ECU degradation

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01096\)](#page-35-5)*

*Dependencies:* –

*Supporting Material:*

<span id="page-29-0"></span>**4.4 Requirements for the SAE J1939 Network Management**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-2) [Network Management](#page-8-2), which implements the network management protocol defined

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Network Management](#page-8-2) module

**Figure 4.3: Position of the [J1939Nm](#page-7-3) in the AUTOSAR architecture**

30 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-29-1"></span>**4.4.1 Functional Overview**

by [\[10,](#page-36-10) SAE J1939-81].

is situated.

<span id="page-30-2"></span>**[SRS\_J1939\_00027] The channels on which the J1939 Network Management**

*Description:* The channels on which the J1939 Network Management module performs

Concept 579 "Support for Heavy Duty Vehicles"

*Rationale:* The ECU needs to be able to support more than one function.

Concept 579 "Support for Heavy Duty Vehicles"

*Description:* For each address that is configured to be claimed a separate NAME is required. All fields of the NAME shall be configurable.

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-30-3"></span>**[SRS\_J1939\_00028] The local addresses of the ECU shall be configurable** d

*Description:* The addresses which are claimed by the J1939 Network Management module

<span id="page-30-4"></span>**[SRS\_J1939\_00029] The NAMEs used for claiming of each configured address**

31 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

address claiming shall be configurable.

*Rationale:* Address claiming is not required for all channels. *Use Case:* Gateway ECU with J1939 and proprietary channels.

shall be configurable.

*Rationale:* NAMEs must be unique for each network. *Use Case:* An engine ECU might also control the retarder.

*Use Case:* An engine ECU might also control the retarder.

<span id="page-30-0"></span>**4.4.2 Functional Requirements**

**module is active shall be configurable** d

<span id="page-30-1"></span>**4.4.2.1 Configuration**

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

**shall be configurable** d

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-31-2"></span>**[SRS\_J1939\_00052] Address claiming behavior of J1939 networks** d

cope with addresses that change at run-time.

<span id="page-31-3"></span>**[SRS\_J1939\_00053] Address claiming behavior of J1939 nodes** d

**Additional Information:**

**Additional Information:**

dynamic assignment.

SAE J1939-81

SAE J1939-81

The address claiming behavior shall be configurable for J1939 networks.

The address claiming behavior shall be configurable for J1939 nodes.

<span id="page-31-1"></span>**[SRS\_J1939\_00030] The J1939 Network Management module shall provide an**

32 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

interface for initialization of all states and all global variables of the module.

*Description:* The J1939 Network Management module shall provide and implement an

Concept 579 "Support for Heavy Duty Vehicles"

c*[\(RS\\_BRF\\_01736,](#page-35-11) [RS\\_BRF\\_01096,](#page-35-5) [RS\\_BRF\\_01136,](#page-35-6) [SRS\\_BSW\\_00101\)](#page-35-7)*

[SAE J1939](#page-8-4) nodes (called [Controller Applications](#page-7-7) or [CA](#page-7-28) for short) can support different modes of address allocation, from a fixed address to fully

[SAE J1939](#page-8-4) networks can support dynamic re-allocation of addresses of (some of the) connected nodes. In this case, all connected nodes need to be able to

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

<span id="page-31-0"></span>**4.4.2.2 Initialization**

*Dependencies:* –

*Supporting Material:*

**interface for module initialization** d

*Rationale:* Basic functionality *Use Case:* ECU initialization

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

<span id="page-32-2"></span>**[SRS\_J1939\_00033] The J1939 Network Management module shall perform an**

*Description:* For configured channels and ECU addresses, the J1939 Network Management module shall perform an initial address claim at startup. *Rationale:* Address claim is required before communication is allowed on J1939 networks.

<span id="page-32-3"></span>**[SRS\_J1939\_00034] The J1939 Network Management module shall react cor-**

PG, depending on the relative priority of the NAMEs. *Rationale:* Duplicate addresses in the initial network setup shall not lead to undefined

*Use Case:* Two ECUs might claim the same addresses, either because of an invalid

<span id="page-32-1"></span>**[SRS\_J1939\_00035] The J1939 Network Management module shall react to re-**

CannotClaimAddress PGs for all configured addresses.

*Use Case:* A tester sends a request for AddressClaimed to the whole network, or an ECU wants to check whether it desired address is available.

33 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

When a request for the AddressClaimed PG arrives, the J1939 Network Management module shall answer by transmission of AddressClaimed or

Concept 579 "Support for Heavy Duty Vehicles"

When a contending address claim is received, the J1939 Network Management module shall answer with an AddressClaimed or with a CannotClaimAddress

network setup, or because one of the ECUs chooses its address at runtime.

Concept 579 "Support for Heavy Duty Vehicles"

*Use Case:* Startup behavior of fully J1939 compliant ECUs.

communication states.

<span id="page-32-0"></span>**4.4.2.3 Normal Operation**

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

**initial address claim at startup** d

**rectly to contending address claims** d

**quests for the AddressClaimed PG** d

c*[\(RS\\_BRF\\_01736,](#page-35-11) [RS\\_BRF\\_01592\)](#page-35-10)*

*Rationale:* Correct answer to Request PG.

<span id="page-33-1"></span>**[SRS\_J1939\_00036] The J1939 Network Management module shall only allow**

*Rationale:* A J1939 ECU may only use its address for communication after this was

Concept 579 "Support for Heavy Duty Vehicles"

*Use Case:* Correct start-up behavior of a J1939 ECU, and correct reaction to contending

<span id="page-33-2"></span>**[SRS\_J1939\_00037] The J1939 Network Management module shall delay com-**

*Description:* The J1939 Network Management module shall delay communication for 250ms

<span id="page-33-0"></span>**[SRS\_J1939\_00051] The J1939 Network Management module shall route re-**

*Use Case:* When a gateway routes J1939 messages, the addresses used by these messages must be known on all involved channels.

Concept 579 "Support for Heavy Duty Vehicles"

34 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

The J1939 Network Management module shall be able to forward received address claims to connected channels, such that the addresses of nodes that are involved in message routing become visible on all relevant channels.

*Rationale:* The start-up delay may be skipped for single address CAs with addresses in

Concept 579 "Support for Heavy Duty Vehicles"

the ranges 0..127 and 248..253.

*Use Case:* Correct start-up behavior of J1939 ECUs.

**ceived address claims to connected channels** d

*Rationale:* Address claim routing

c*[\(RS\\_BRF\\_01592,](#page-35-10) [RS\\_BRF\\_01600\)](#page-35-8)*

to wait for contending address claims. This delay shall be configurable.

The J1939 Network Management module shall start communication for one of

communication when the address was lost due to a contending address claim.

its configured addresses when the address claim succeeded, and stop

**communication after a successful address claim** d

successfully claimed.

address claims.

**munication after initial address claim** d

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-34-2"></span>**[SRS\_J1939\_00031] The J1939 Network Management module shall provide an**

<span id="page-34-3"></span>**[SRS\_J1939\_00032] The J1939 Network Management module shall report a failed**

*Rationale:* Loss of address is critical, because some functionality will then not be available.

35 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

*Use Case:* Due to invalid network setup, it can happen that one of the configured

Concept 579 "Support for Heavy Duty Vehicles"

The J1939 Network Management module shall report to the Diagnostic Event Manager (DEM) when the address claim for one of the configured addresses

*Description:* The J1939 Network Management module shall provide and implement an

interface for de-initialization of the module.

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-34-0"></span>**4.4.2.4 Shutdown Operation**

**interface for module shutdown** d

*Rationale:* Basic functionality

c*[\(RS\\_BRF\\_01736,](#page-35-11) [RS\\_BRF\\_01096\)](#page-35-5)*

fails.

*Dependencies:* –

<span id="page-34-1"></span>**4.4.2.5 Fault Operation**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01736\)](#page-35-11)*

*Use Case:* ECU shutdown, ECU degradation

**address claim to the Diagnostic Event Manager** d

addresses cannot be claimed.

[\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00004\]](#page-13-0)

[\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00004\]](#page-13-0) [\[SRS\\_J1939\\_00016\]](#page-26-0) [\[SRS\\_J1939\\_00017\]](#page-26-1)

[\[SRS\\_J1939\\_00010\]](#page-14-1) [\[SRS\\_J1939\\_00011\]](#page-15-1) [\[SRS\\_J1939\\_00012\]](#page-25-2) [\[SRS\\_J1939\\_00013\]](#page-27-1) [\[SRS\\_J1939\\_00030\]](#page-31-1) [\[SRS\\_J1939\\_00031\]](#page-34-2)

[\[SRS\\_J1939\\_00010\]](#page-14-1) [\[SRS\\_J1939\\_00012\]](#page-25-2)

[\[SRS\\_J1939\\_00005\]](#page-24-2) [\[SRS\\_J1939\\_00007\]](#page-24-3) [\[SRS\\_J1939\\_00008\]](#page-24-4) [\[SRS\\_J1939\\_00009\]](#page-25-3) [\[SRS\\_J1939\\_00012\]](#page-25-2) [\[SRS\\_J1939\\_00013\]](#page-27-1) [\[SRS\\_J1939\\_00014\]](#page-25-4) [\[SRS\\_J1939\\_00015\]](#page-26-2) [\[SRS\\_J1939\\_00016\]](#page-26-0) [\[SRS\\_J1939\\_00017\]](#page-26-1) [\[SRS\\_J1939\\_00026\]](#page-27-2) [\[SRS\\_J1939\\_00035\]](#page-32-1) [\[SRS\\_J1939\\_00050\]](#page-27-3) [\[SRS\\_J1939\\_00051\]](#page-33-0)

[\[SRS\\_J1939\\_00022\]](#page-17-1) [\[SRS\\_J1939\\_00026\]](#page-27-2) [\[SRS\\_J1939\\_00045\]](#page-21-1) [\[SRS\\_J1939\\_00050\]](#page-27-3)

[\[SRS\\_J1939\\_00001\]](#page-11-3) [\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00003\]](#page-13-1) [\[SRS\\_J1939\\_00004\]](#page-13-0) [\[SRS\\_J1939\\_00006\]](#page-14-2) [\[SRS\\_J1939\\_00010\]](#page-14-1) [\[SRS\\_J1939\\_00011\]](#page-15-1) [\[SRS\\_J1939\\_00018\]](#page-15-2) [\[SRS\\_J1939\\_00019\]](#page-16-0) [\[SRS\\_J1939\\_00020\]](#page-16-1) [\[SRS\\_J1939\\_00021\]](#page-17-0) [\[SRS\\_J1939\\_00022\]](#page-17-1) [\[SRS\\_J1939\\_00023\]](#page-20-1) [\[SRS\\_J1939\\_00024\]](#page-17-2) [\[SRS\\_J1939\\_00025\]](#page-17-3) [\[SRS\\_J1939\\_00038\]](#page-19-1) [\[SRS\\_J1939\\_00039\]](#page-20-2) [\[SRS\\_J1939\\_00040\]](#page-21-2) [\[SRS\\_J1939\\_00041\]](#page-22-0) [\[SRS\\_J1939\\_00042\]](#page-22-1) [\[SRS\\_J1939\\_00043\]](#page-12-0) [\[SRS\\_J1939\\_00044\]](#page-12-1) [\[SRS\\_J1939\\_00045\]](#page-21-1) [\[SRS\\_J1939\\_00046\]](#page-18-1) [\[SRS\\_J1939\\_00047\]](#page-18-2) [\[SRS\\_J1939\\_00048\]](#page-18-0)

[\[SRS\\_J1939\\_00005\]](#page-24-2) [\[SRS\\_J1939\\_00027\]](#page-30-2) [\[SRS\\_J1939\\_00028\]](#page-30-3) [\[SRS\\_J1939\\_00029\]](#page-30-4) [\[SRS\\_J1939\\_00030\]](#page-31-1) [\[SRS\\_J1939\\_00031\]](#page-34-2) [\[SRS\\_J1939\\_00032\]](#page-34-3) [\[SRS\\_J1939\\_00033\]](#page-32-2) [\[SRS\\_J1939\\_00034\]](#page-32-3) [\[SRS\\_J1939\\_00035\]](#page-32-1) [\[SRS\\_J1939\\_00036\]](#page-33-1) [\[SRS\\_J1939\\_00037\]](#page-33-2) [\[SRS\\_J1939\\_00052\]](#page-31-2) [\[SRS\\_J1939\\_00053\]](#page-31-3)

[\[SRS\\_J1939\\_00010\]](#page-14-1) [\[SRS\\_J1939\\_00012\]](#page-25-2)

[\[SRS\\_J1939\\_00030\]](#page-31-1)

**Table 5.1: RequirementsTracing**

36 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

[\[SRS\\_J1939\\_00021\]](#page-17-0)

[\[SRS\\_J1939\\_00038\]](#page-19-1)

[\[SRS\\_J1939\\_00030\]](#page-31-1)

[\[SRS\\_J1939\\_00049\]](#page-9-4)

[\[SRS\\_J1939\\_00051\]](#page-33-0)

[\[SRS\\_J1939\\_00048\]](#page-18-0)

The following table references the requirements specified in the [\[12,](#page-36-12) Main Requirements] and the [\[13,](#page-36-13) BSW General Requirements], and links to the fulfillment of these.

<span id="page-35-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

provide standardized interfaces

configured BSW data resolved after

data transfer on user request, time based, and requested via the

<span id="page-35-4"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-35-5"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-35-6"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-35-1"></span>**[RS\_BRF\_01552]** AUTOSAR communication shall

<span id="page-35-8"></span>**[RS\_BRF\_01600]** AUTOSAR communication shall

<span id="page-35-9"></span>**[RS\_BRF\_01640]** AUTOSAR communication shall

<span id="page-35-2"></span>**[RS\_BRF\_01728]** AUTOSAR communication shall

<span id="page-35-11"></span>**[RS\_BRF\_01736]** AUTOSAR communication shall

<span id="page-35-7"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

cancelation

shutdown of ECUs

system start-up

functionality

underlying bus

<span id="page-35-10"></span>**[RS\_BRF\_01592]** AUTOSAR communication shall offer

separate bus independent functionality from bus dependent

support time-out handling

support transmit and receive

support J1939 transport protocol

support dynamic allocation of addresses as requested by J1939

able to initialize variables and hardware in a separate initialization

network management

<span id="page-35-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-36-0"></span>**6 References**

<span id="page-36-5"></span>[5] Requirements on Diagnostics

<span id="page-36-6"></span>[6] Standardization Template

<span id="page-36-7"></span>[7] Glossary

AUTOSAR\_FO\_RS\_Diagnostics

AUTOSAR\_FO\_TR\_Glossary

<span id="page-36-11"></span><span id="page-36-10"></span>[10] SAE J1939-81 Network Management

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-36-12"></span>[11] SAE J1939-21 Data Link Layer

AUTOSAR\_FO\_RS\_Main

[12] Main Requirements

<span id="page-36-1"></span>[1] Specification of a Transport Layer for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-36-2"></span>[2] Specification of a Request Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-36-3"></span>[3] Specification of Network Management for SAE J1939

AUTOSAR\_FO\_TPS\_StandardizationTemplate

[9] SAE J1939-73 Application Layer – Diagnostics

<span id="page-36-13"></span>[13] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-36-4"></span>[4] Specification of a Diagnostic Communication Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-36-9"></span><span id="page-36-8"></span>[8] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

37 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-37-1"></span>**A.1 Requirement History of this Document According to**

<span id="page-37-5"></span>**A.2 Requirement History of this Document According to**

38 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

<span id="page-37-0"></span>**A History of Requirements**

**AUTOSAR Release R21-11**

<span id="page-37-2"></span>**A.1.1 Added Requirements in R21-11**

<span id="page-37-3"></span>**A.1.2 Changed Requirements in R21-11**

<span id="page-37-4"></span>**A.1.3 Deleted Requirements in R21-11**

**AUTOSAR Release R22-11**

<span id="page-37-6"></span>**A.2.1 Added Requirements in R22-11**

<span id="page-37-7"></span>**A.2.2 Changed Requirements in R22-11**

<span id="page-37-8"></span>**A.2.3 Deleted Requirements in R22-11**

as hyperlinks in the document.

none

none

none

none

none

[\[SRS\\_J1939\\_NA\]](#page-39-1)

<span id="page-38-0"></span>**A.3 Requirement History of this Document According to**

39 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939

**AUTOSAR Release R23-11**

<span id="page-38-1"></span>**A.3.1 Added Requirements in R23-11**

[\[SRS\\_J1939\\_00052\]](#page-31-2) [\[SRS\\_J1939\\_00053\]](#page-31-3)

<span id="page-38-2"></span>**A.3.2 Changed Requirements in R23-11**

<span id="page-38-3"></span>**A.3.3 Deleted Requirements in R23-11**

none

none

<span id="page-39-0"></span>**B Not Applicable Requirements**

*Main\_00440, RS\_Main\_00450, RS\_Main\_00651)*

<span id="page-39-1"></span>**[SRS\_J1939\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*(RS\_Main\_00100, RS\_Main\_00400, RS\_Main\_00430, RS\_Main\_00435, RS\_-*

40 of 40 Document ID 613: AUTOSAR\_CP\_SRS\_SAEJ1939