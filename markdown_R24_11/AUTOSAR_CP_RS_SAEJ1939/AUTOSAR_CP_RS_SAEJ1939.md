**Document Title** Requirements on BSW Modules

**Document Change History**

• Support for J1939-76

• No content changes

• Converted to LATEX

• Improved linking of terms

• No content changes

• No content changes

• Editorial changes

5

1 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

references

published

"CP"

• Introduced Trace Groups

• Changed document name to include

• Support for dynamic address allocation

• Extended acronyms / abbreviations and

• Changed Document Status from Final to

• Support for Request/Ack routing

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

**Document Identification No** 613

for SAE J1939

• Added traceability matrix

• Support for Request2

• Editorial changes

• Editorial changes

• Editorial changes

documentation

J1939 Transport Layer

• Initial Release

• Removed chapter(s) on change

• Includes requirements from the late SRS

4

2 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions To Be Used](#page-6-0) 7

[3 Glossary, Acronyms, and Abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-9-0) 10

[4.1 General Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 Functional Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1.1 MetaData Handling](#page-9-3) . . . . . . . . . . . . . . . . . . . . 10

[4.2 Requirements for the SAE J1939 Transport Layer module](#page-10-0) . . . . . . . . 11 [4.2.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2.1 Configuration](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.2.2 Initialization](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.2.3 Normal Operation](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.2.2.4 Shutdown Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [4.2.2.5 Fault Operation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.3 Non-Functional Requirements \(Qualities\)](#page-23-0) . . . . . . . . . . . . 24 [4.3 Requirements for the SAE J1939 Request Manager](#page-25-0) . . . . . . . . . . . 26 [4.3.1 Functional Overview](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [4.3.2 Functional Requirements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [4.3.2.1 Configuration](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [4.3.2.2 Initialization](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.3.2.3 Normal Operation](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [4.3.2.4 Shutdown Operation](#page-30-0) . . . . . . . . . . . . . . . . . . . 31

[4.4 Requirements for the SAE J1939 Network Management](#page-31-0) . . . . . . . . . 32 [4.4.1 Functional Overview](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.4.2 Functional Requirements](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [4.4.2.1 Configuration](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [4.4.2.2 Initialization](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.4.2.3 Normal Operation](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35 [4.4.2.4 Shutdown Operation](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [4.4.2.5 Fault Operation](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38

[4.5 Requirements for the SAE J1939 Functional Safety Communication](#page-38-0)

[5 Requirements Tracing](#page-43-0) 44

4 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

[Protocol](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.5.1 Functional Overview](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [4.5.2 Functional Requirements](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [4.5.2.1 Configuration](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [4.5.2.2 Normal Operation](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [4.5.2.3 Fault Operation](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42

[2.1 Requirements Guidelines](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[6 References](#page-44-0) 45

[A Trace Groups](#page-45-0) 46

[B History of Requirements](#page-46-0) 47

[lease R24-11](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.1.1 Added Requirements in R24-11](#page-46-2) . . . . . . . . . . . . . . . . . 47 [B.1.2 Changed Requirements in R24-11](#page-46-3) . . . . . . . . . . . . . . . . 47 [B.1.3 Deleted Requirements in R24-11](#page-46-4) . . . . . . . . . . . . . . . . . 47

[lease R23-11](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [B.2.1 Added Requirements in R23-11](#page-46-6) . . . . . . . . . . . . . . . . . 47 [B.2.2 Changed Requirements in R23-11](#page-46-7) . . . . . . . . . . . . . . . . 47 [B.2.3 Deleted Requirements in R23-11](#page-46-8) . . . . . . . . . . . . . . . . . 47

[lease R22-11](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [B.3.1 Added Requirements in R22-11](#page-47-1) . . . . . . . . . . . . . . . . . 48 [B.3.2 Changed Requirements in R22-11](#page-47-2) . . . . . . . . . . . . . . . . 48 [B.3.3 Deleted Requirements in R22-11](#page-47-3) . . . . . . . . . . . . . . . . . 48

[lease R21-11](#page-47-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [B.4.1 Added Requirements in R21-11](#page-47-5) . . . . . . . . . . . . . . . . . 48 [B.4.2 Changed Requirements in R21-11](#page-47-6) . . . . . . . . . . . . . . . . 48 [B.4.3 Deleted Requirements in R21-11](#page-47-7) . . . . . . . . . . . . . . . . . 48

[B.1 Requirement History of this Document According to AUTOSAR Re-](#page-46-1)

[B.2 Requirement History of this Document According to AUTOSAR Re-](#page-46-5)

[B.3 Requirement History of this Document According to AUTOSAR Re-](#page-47-0)

[B.4 Requirement History of this Document According to AUTOSAR Re-](#page-47-4)

5 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-5-0"></span>**1 Scope of Document**

J1939 Network Management])

tained in the [\[5,](#page-44-5) RS Diagnostics].

Transport Layer])

Manager])

This document specifies the requirements for the following BSW modules:

• [SAE J1939 Transport Layer](#page-8-0) module ([J1939Tp](#page-7-1), see [\[1,](#page-44-1) SWS SAE J1939

• [SAE J1939 Request Manager](#page-8-1) ([J1939Rm](#page-7-2), see [\[2,](#page-44-2) SWS J1939 SAE Request

• [SAE J1939 Network Management](#page-8-2) module ([J1939Nm](#page-7-3), see [\[3,](#page-44-3) SWS SAE

The requirements for the [SAE J1939 Diagnostic Communication Manager](#page-8-3) [\(](#page-7-4) [J1939Dcm](#page-7-4), see [\[4,](#page-44-4) SWS SAE J1939 Diagnostic Communication Manager]) are con-

6 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

There are no special guidelines for requirements for the Bus Mirroring.

<span id="page-6-0"></span>**2 Conventions To Be Used**

<span id="page-6-1"></span>**2.1 Requirements Guidelines**

([\[6\]](#page-44-6)).

Traceability ([\[6\]](#page-44-6)).

<span id="page-7-0"></span>**3 Glossary, Acronyms, and Abbreviations**

<span id="page-7-4"></span>J1939Dcm [SAE J1939 Diagnostic Communication Manager](#page-8-3)

<span id="page-7-28"></span>J1939Fscp [SAE J1939 Functional Safety Communication Protocol](#page-8-5)

Acronym / Abbreviation Description

<span id="page-7-19"></span>DP [Data Page](#page-7-10)

<span id="page-7-25"></span><span id="page-7-12"></span><span id="page-7-1"></span>MetaData [PDU](#page-7-12) [Meta Data](#page-7-13) PDU [Protocol Data Unit](#page-8-6)

<span id="page-7-20"></span>PDU1 [PDU Type 1s](#page-8-7) PDU2 [PDU Type 2s](#page-8-8) PDUF [PDU Format](#page-8-9) PDUS [PDU Specific](#page-8-10) PG [Parameter Group](#page-8-11)

<span id="page-7-21"></span><span id="page-7-14"></span><span id="page-7-6"></span>PGN [Parameter Group Number](#page-8-12)

<span id="page-7-30"></span><span id="page-7-22"></span>SRVT [Safety-Relevant Validation Time](#page-8-17)

<span id="page-7-8"></span>Destination Address The address of the receiver of a [PG](#page-7-6).

<span id="page-7-10"></span>the ECU. Data Page The most significant bit (MSB) of the 18 bit [PGN](#page-7-14). Extended Data Page The second bit (after MSB) of the 18 bit [PGN](#page-7-14).

received [PG](#page-7-6).

<span id="page-7-29"></span><span id="page-7-23"></span><span id="page-7-16"></span>SA [Source Address](#page-8-13) SDG [Safety Data Group](#page-8-14) SDM [Safety Data Message](#page-8-15) SHM [Safety Header Message](#page-8-16)

Glossary Term Explanation

<span id="page-7-24"></span>AC [SAE J1939](#page-8-4) [AddressClaimed](#page-7-5) [PG](#page-7-6) BSW Basic Software (module) of AUTOSAR

<span id="page-7-3"></span><span id="page-7-2"></span>J1939Nm [SAE J1939 Network Management](#page-8-2) J1939Rm [SAE J1939 Request Manager](#page-8-1) J1939Tp [SAE J1939 Transport Layer](#page-8-0)

<span id="page-7-27"></span><span id="page-7-17"></span>CA [Controller Application](#page-7-7) DA [Destination Address](#page-7-8) DET [Default Error Tracer](#page-7-9)

<span id="page-7-18"></span>EDP [Extended Data Page](#page-7-11)

The glossary below includes acronyms and abbreviations relevant to [SAE J1939](#page-8-4) re-

**Table 3.1: Acronyms and Abbreviations**

<span id="page-7-15"></span>Development Error An error that is surely detected during development time. This class of errors typically stops

<span id="page-7-11"></span>Local Address Refers to the [source address](#page-8-13) of a transmitted [PG](#page-7-6) and the [destination address](#page-7-8) of a

5

8 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-7-13"></span>PDU Meta Data Meta data transferred alongside a [PDU](#page-7-12). For [SAE J1939](#page-8-4), this can be the CAN ID, the [SA](#page-7-16),

<span id="page-7-26"></span><span id="page-7-5"></span>AddressClaimed Used to claim an address on an [SAE J1939](#page-8-4) bus ([PGN](#page-7-14) = 0x0EE00). Acknowledgement Used to acknowledge a [Request](#page-8-18) on an [SAE J1939](#page-8-4) bus ([PGN](#page-7-14) = 0x0E800).

<span id="page-7-9"></span>Default Error Tracer Supports reporting of [development errors](#page-7-15) and [runtime errors](#page-8-19).

the [DA](#page-7-17), or the Priority of a [PGN](#page-7-14).

<span id="page-7-7"></span>Controller Application The role of an ECU that is tied to one [source address](#page-8-13).

quirements specification that are not included in the [\[7,](#page-44-7) AUTOSAR Glossary].

4

N-PDU [PDU](#page-7-12) of the [SAE J1939 Transport Layer](#page-8-0), exchanged with the CAN Interface. N-SDU SDU of the [SAE J1939 Transport Layer](#page-8-0), exchanged with the PDU Router.

<span id="page-8-6"></span>Protocol Data Unit A message transferred between the layers of the AUTOSAR stack, also known as [I-PDU](#page-7-12). Remote Address Refers to the [destination address](#page-7-8) of a transmitted [PG](#page-7-6) and the [source address](#page-8-13) of a

<span id="page-8-18"></span>Request / Request2 [SAE J1939](#page-8-4) [PGs](#page-7-6) used to request information from another ECU (Request [PGN](#page-7-14) = 0x0EA00,

<span id="page-8-4"></span>SAE J1939 A standard published by the SAE that describes the communication of ECUs of commercial vehicles (on-road and off-road). See also [\[8,](#page-44-8) SAE J1939].

<span id="page-8-1"></span>SAE J1939 Request Manager The [SAE J1939](#page-8-4) Request Manager handles the requests and acknowledgements of the

<span id="page-8-0"></span>SAE J1939 Transport Layer The [SAE J1939](#page-8-4) Transport Layer module handles the [SAE J1939](#page-8-4) transport protocols for

<span id="page-8-14"></span>Safety Data Group The Safety Data Group represents the combination of the [SHM](#page-7-22) and the [SDM](#page-7-23), and therewith

<span id="page-8-16"></span>[Functional Safety Communication Protocol](#page-8-5). Safety Header Message The Safety Header Message contains the protection information for a [PG](#page-7-6) that is handled by

**Table 3.2: Glossary Terms**

9 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-8-15"></span>Safety Data Message The Safety Data Message is a protected [PG](#page-7-6) that is handled by the [SAE J1939](#page-8-5)

a protected [PG](#page-7-6) that is handled by the [SAE J1939 Functional Safety](#page-8-5)

the [SAE J1939 Functional Safety Communication Protocol](#page-8-5).

The [SAE J1939](#page-8-4) Diagnostic Communication Manager handles the diagnostic messages of the [SAE J1939](#page-8-4) [Controller Applications](#page-7-7) implemented by an ECU. See also [\[9,](#page-44-9) SAE

The [SAE J1939](#page-8-4) Functional Safety Communication Protocol module handles the [SHM](#page-7-22) and the [SDM](#page-7-23) of the [SAE J1939](#page-8-4) [Controller Applications](#page-7-7) implemented by an ECU. See

The [SAE J1939](#page-8-4) Network Management module handles the address arbitration of the [SAE](#page-8-4) [J1939](#page-8-4) [Controller Applications](#page-7-7) implemented by an ECU. See also [\[11,](#page-44-11) SAE J1939

[SAE J1939](#page-8-4) [Controller Applications](#page-7-7) implemented by an ECU. See also [\[12,](#page-44-12) SAE

the [Controller Applications](#page-7-7) implemented by an ECU. See also [\[12,](#page-44-12) SAE J1939 21].

The Safety-Relevant Validation Time is the time that passes between the transfer of the

<span id="page-8-12"></span><span id="page-8-7"></span>Parameter Group Number Identifier of a [Parameter Group](#page-8-11) (18 bits, contains [EDP](#page-7-18), [DP](#page-7-19), [PDUF](#page-7-20), [PDUS](#page-7-21)) PDU Type 1 This kind of [PGs](#page-7-6) can be sent to a specific [destination address](#page-7-8).

<span id="page-8-8"></span>PDU Type 2 This kind of [PGs](#page-7-6) is always broadcast to the whole network.

<span id="page-8-19"></span>Request2 [PGN](#page-7-14) = 0x0C900). Runtime Error An error that is only detected during run-time of an ECU.

also [\[10,](#page-44-10) SAE J1939 76].

[Communication Protocol](#page-8-5).

TP.CM [SAE J1939](#page-8-4) Transport Protocol Connection Management message.

[SHM](#page-7-22) and the [SDM](#page-7-23).

TP.DT [SAE J1939](#page-8-4) Transport Protocol Data Transfer message.

<span id="page-8-13"></span>Source Address The address of the transmitter of a [PG](#page-7-6).

Glossary Term Explanation

<span id="page-8-3"></span>SAE J1939 Diagnostic Communication Manager

<span id="page-8-2"></span>SAE J1939 Network Management

<span id="page-8-17"></span>Safety-Relevant Validation

Time

<span id="page-8-5"></span>SAE J1939 Functional Safety Communication Protocol

<span id="page-8-11"></span>Parameter Group A message on an [SAE J1939](#page-8-4) bus.

<span id="page-8-10"></span><span id="page-8-9"></span>PDU Format The middle byte of the 18 bit [PGN](#page-7-14). PDU Specific The lower byte of the 18 bit [PGN](#page-7-14).

received [PG](#page-7-6).

J1939 73].

81].

J1939 21].

<span id="page-9-0"></span>**4 Requirements Specification**

<span id="page-9-4"></span>**[SRS\_J1939\_00049] J1939 Modules shall support MetaData**

[PDUs](#page-7-12) with [MetaData](#page-7-25).

*Description:* The AUTOSAR [BSW](#page-7-24) modules that support the [J1939](#page-8-4) standard shall support

*Rationale:* [J1939](#page-8-4) requires a flexible approach to CAN IDs that must be reflected by all

10 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

[BSW](#page-7-24) modules supporting [J1939](#page-8-4) features.

• [Request](#page-8-18) from arbitrary address.

• [Request](#page-8-18) for [AddressClaimed](#page-7-5).

• Answer to request via TP.

<span id="page-9-1"></span>**4.1 General Requirements**

<span id="page-9-2"></span>**4.1.1 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

–

<span id="page-9-3"></span>**4.1.1.1 MetaData Handling**

d

c

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-10-0"></span>**4.2 Requirements for the SAE J1939 Transport Layer module**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-0) [Transport Layer](#page-8-0) module, which implements the transport protocol defined by [\[12,](#page-44-12) SAE J1939-21] with the variants BAM (Broadcast Announce Message) for broadcast mode and CMDT (Connection Mode Data Transfer, also known as RTS/CTS) for point

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Transport Layer](#page-8-0) module is

RTE

**Application Layer**

**Microcontroller (µC)**

**Communication Services**

J1939 Diagnostic Comm. Manager

> J1939 TP

CAN TP

PDU Router

**Figure 4.1: Position of the [J1939Tp](#page-7-1) in the AUTOSAR architecture**

11 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

<span id="page-10-1"></span>**4.2.1 Functional Overview**

to point communication.

Microcontroller Drivers

J1939 Funct.- Safety-Comm.- Protocol

COM Manager AUTOSAR COM

J1939 Req.- Manager

Onboard Dev. Abstraction

situated.

AUTOSAR CP R24-11

Complex Drivers

J1939 NM

Generic NM Interface

I/O Drivers

CAN State Manager

I/O HW Abstraction

This section describes the requirements on configurability of the module [J1939](#page-8-0)

<span id="page-11-3"></span>**[SRS\_J1939\_00001] The J1939 Transport Layer module shall be configurable to**

*Rationale:* Some networks do not use CMDT. In these cases, the CMDT protocol shall be

<span id="page-11-2"></span>**[SRS\_J1939\_00002] The J1939 Transport Layer module shall identify each N-SDU**

*Use Case:* The PDU-Router can handle all N-SDUs (FlexRay, CAN and LIN) regardless of addressing mode particularity of its underlying protocols.

12 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The J1939 Transport Layer module shall identify each N-SDU with a unique

Furthermore, a symbolic name shall be assigned for each N-SDU identifier

identifier, so that the upper layer can address an N-SDU without any assumption on the addressing mode configuration of the J1939Tp.

*Use Case:* ECUs that only support cyclic transmission of DM1 and no other large

omitted completely to save resources.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280,](#page-43-2) [RS\\_Main\\_00500](#page-43-4)

value to simplify the API usage.

*Rationale:* Independence of upper layer from the J1939Tp configuration.

The J1939 Transport Layer module shall be configurable to support either both the transport protocol variants BAM and CMDT or only the transport protocol

<span id="page-11-0"></span>**4.2.2 Functional Requirements**

**support only transport protocol variant BAM**

variant BAM.

message.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

<span id="page-11-1"></span>**4.2.2.1 Configuration**

[Transport Layer](#page-8-0).

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

–

*Dependencies:* –

**with a unique identifier**

<span id="page-12-0"></span>**[SRS\_J1939\_00043] The J1939 Transport Layer module shall support generic**

A channel with fixed DA/SA (either because no MetaData is used by the

channel, a channel with variable SA/DA is called a generic channel.

channel and a channel for different connections (SA-DA-relations).

without configured CAN ID, only for transmission).

Concept 579 "Support for Heavy Duty Vehicles"

dynamic in J1939 networks.

connection (SA-DA-relation).

dynamic in J1939 networks.

*Rationale:* Save configuration effort and resources by using N-PDUs for more than one

*Use Case:* The SA of received frames and the DA of transmitted frames are usually very

<span id="page-12-1"></span>**[SRS\_J1939\_00044] The J1939 Transport Layer module shall support generic**

*Rationale:* Save configuration effort and resources by using N-SDUs for more than one

*Use Case:* The SA of received frames and the DA of transmitted frames are usually very

13 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

All N-SDUs of J1939 Transport Layer module shall have a fixed PGN, but DA and SA can either be handled dynamically, or be statically configured.

The N-SDUs of a generic channel may carry MetaData which transfers the actual SA/DA at runtime. These N-SDUs are called generic N-SDUs.

N-PDUs, or because DA and SA are defined by the channel) is called a specific

The N-PDUs of a generic channel either represent specific PGs (TP.CM, TP.DT, or direct frames with fixed PGN), or are completely generic (direct frames

**channels**

*Description:*

*Supporting Material:*

**N-SDUs**

*Description:*

*Supporting Material:*

c

c

d

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Dependencies:* [SRS\_J1939\_00049]

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Dependencies:* [SRS\_J1939\_00049]

<span id="page-13-1"></span>**[SRS\_J1939\_00003] The N-PDUs used to transport a J1939Tp N-SDUs shall be**

• n=2 for BAM with fixed length - TP.CM / TP.DT,

• n=3 for BAM with dynamic length - TP.CM / TP.DT / direct,

*Use Case:* A channel that only supports BAM does not need TP.CM in reverse direction.

<span id="page-13-0"></span>**[SRS\_J1939\_00004] The J1939 Transport Layer module shall identify each N-PDU**

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280,](#page-43-2) [RS\\_Main\\_00500](#page-43-4)

*Rationale:* Independence of upper layer from the J1939Tp configuration.

*Use Case:* The CanIf can handle all N-PDUs regardless of actual upper layer module.

14 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

simplify the implementation.

Each N-SDU shall have a 1:n statically configured association to N-PDUs,

• n=1 if the N-SDU Data Length <= 8 Bytes (not handled by J1939Tp),

• n=3 for CMDT with fixed length - TP.CM (Tx) / TP.CM (Rx) / TP.DT, and

Each N-PDU shall have a 1:m statically configured association to N-SDUs, where m=number of different N-SDUs (generic or specific) that use that N-PDU.

The J1939 Transport Layer module shall identify each N-PDU with a unique

Furthermore, a symbolic name may be assigned for each identifier value to

• n=4 for CMDT with dynamic length - TP.CM (Tx) / TP.CM (Rx) / TP.DT / direct.

**statically configured**

*Description:*

*Dependencies:* –

**with a unique identifier**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

where:

*Rationale:* Simplification of configuration.

identifier.

–

[SAE J1939-21]

<span id="page-14-1"></span>**[SRS\_J1939\_00006] The properties of a J1939Tp N-SDU shall be statically con-**

The configuration shall statically assign the following properties to each

The properties are required for the runtime decision which N-PDU identifiers

The effective length of the transmitted data determines whether a transport

For generic N-SDUs, the destination address determines the used protocol

**figured**

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-14-0"></span>**4.2.2.2 Initialization**

[J1939 Transport Layer](#page-8-0).

c

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

J1939Tp N-SDU:

• unique N-SDU identifier

• Maximum N-SDU length

• Associated N-PDU identifiers

have to be used for the N-SDU.

protocol is required.

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00003]

variant.

–

• Communication direction: sender or receiver

• N-SDU Length Type: Variable/Fixed

• J1939 Parameter Group Number (PGN)

• Optionally: Transport protocol variant

• Optionally: SA and/or DA for generic channels

*Rationale:* At runtime the J1939 Transport Layer module must have all the needed information to manage a transport connection.

This section describes the requirements on the initialization phase of the module

15 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-15-1"></span>**[SRS\_J1939\_00010] The J1939 Transport Layer module shall implement an inter-**

transport protocol connections in a default state (Idle).

<span id="page-15-2"></span>**[SRS\_J1939\_00011] The J1939 Transport Layer services shall not be operational**

to return an error and a development error shall be reported.

*Use Case:* To avoid usage of the module without a complete initialization - this could cause

This section describes the requirements on the "normal" functionality of the module

16 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

the transmission of corrupted frames.

Before using the transmission capabilities of the J1939 Transport Layer

module, it shall be initialized. If it is not initialized, the services of J1939Tp have

The J1939 Transport Layer module implements an interface for initialization.

This service shall initialize all global variables of the module and set all

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280,](#page-43-2) [RS\\_Main\\_00503](#page-43-5)

*Use Case:* Set Transport Layer module to a defined state.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280](#page-43-2)

**face for initialization**

*Rationale:* Basic functionality.

–

**before initializing the module**

*Rationale:* Basic functionality.

*Dependencies:* [SRS\_J1939\_00010]

–

<span id="page-15-0"></span>**4.2.2.3 Normal Operation**

[J1939 Transport Layer](#page-8-0).

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

d

c

d

c

<span id="page-16-0"></span>**[SRS\_J1939\_00018] The AUTOSAR J1939 Transport Layer module shall support**

The number of concurrent connections supported by the AUTOSAR J1939 Transport Layer module depends on the used transport protocol and the

• If BAM is used: Only one connection shall be possible per local address

• If CMDT is used: Parallel connections from all local addresses (SA) to all

• If BAM has been used: One connection per remote node (SA) shall be

These restrictions are imposed by the way J1939 models multi packet

Transport Layer module shall allow concurrent connections.

<span id="page-16-1"></span>**[SRS\_J1939\_00019] The J1939 Transport Layer module shall support the trans-**

• If CMDT has been used: Parallel connections from all remote nodes (SA) to

An ECU must support parallel reception of N-SDUs that are issued either from different ECUs or shall be sent to different ECUs. So the AUTOSAR J1939

The J1939 Transport Layer module shall support the transport protocol variant BAM for I-PDUs with large payload (length > 8 Bytes) or variable length

During reception, the transport protocol variant is determined by the type of the

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall decide

initial TP.CM frame: BAM is used when a TP.CM\_BAM is received.

5

17 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

**concurrent connections**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

**port protocol variant BAM**

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

transmitting direction. In the sending direction:

In the receiving direction:

remote nodes (DA) shall be possible.

all local addresses (DA) are possible.

*Use Case:* Communication with more than one remote node at the same time.

communication via TP.CM and TP.DT.

(SA).

possible.

[SAE J1939-21]

according to [SAE J1939-21].

whether BAM must be used for transmission.

4

<span id="page-17-1"></span>**[SRS\_J1939\_00020] The AUTOSAR J1939 Transport Layer module shall support**

The AUTOSAR J1939 Transport Layer module shall support the transport protocol variant CMDT for I-PDUs with large payload (length > 8 Bytes) or

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall decide

initial TP.CM frame: CMDT is used when a TP.CM\_RTS is received.

<span id="page-17-0"></span>**[SRS\_J1939\_00021] The J1939 Transport Layer module shall be compliant with**

*Description:* The J1939 Transport Layer module shall use the CAN Interface notification services reception notification and transmission confirmation.

*Use Case:* The J1939 Transport Layer module has to support the notification services

5

18 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Rationale:* In AUTOSAR architecture, the J1939 Transport Layer module is placed between the PDU Router and the CAN Interface.

During reception, the transport protocol variant is determined by the type of the

*Rationale:* The transport protocol variant BAM is specified in [SAE J1939-21].

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00006], [SRS\_J1939\_00044]

variable length according to [SAE J1939-21].

whether CMDT must be used for transmission.

*Rationale:* The transport protocol variant CMDT is specified in [SAE J1939-21].

*Dependencies:* [SRS\_J1939\_00002], [SRS\_J1939\_00006], [SRS\_J1939\_00044]

*Use Case:* Transmission of DM1.

**the transport protocol variant CMDT** *Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

[SAE J1939-21]

*Use Case:* Transmission of DM2 after request.

[SAE J1939-21]

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280](#page-43-2)

called by the CAN Interface.

*Dependencies:* [SRS\_Can\_01003], [SRS\_Can\_01009]

**the CAN Interface module notifications**

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

4

<span id="page-18-0"></span>**[SRS\_J1939\_00022] The timeout values of the J1939 transport protocol variants**

J1939-21] shall be supervised by the J1939 Transport Layer module.

*Description:* All the timeout values of the J1939 transport protocols specified in [SAE

*Use Case:* The J1939 Transport Layer module shall be able to abort when a timeout

*Description:* All unused bytes must be initialized to the value specified in [SAE J1939-21] for

19 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Rationale:* Timeout supervision is required by [SAE J1939-21].

<span id="page-18-1"></span>**[SRS\_J1939\_00024] Unused Bytes in N-PDUs shall be padded**

*Rationale:* TP.DT shall always be transmitted with 8 bytes of data.

*Supporting Material:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**shall be supervised**

c

d

c

d

c

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

occurs.

[SAE J1939-21]

TP.DT PGN (0xFF).

[SAE J1939-21]

*Dependencies:* [SRS\_J1939\_00045]

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

<span id="page-19-0"></span>**[SRS\_J1939\_00025] The J1939 Transport Layer module shall be able to manage**

described in [SRS\_J1939\_00019] and [SRS\_J1939\_00020].

*Rationale:* Even though BAM and CMDT share the same TP frames, they are clearly

*Use Case:* A J1939 network supports the parallel transport of BAM and CMDT frames.

<span id="page-19-1"></span>**[SRS\_J1939\_00046] The J1939 Transport Layer module shall support automatic**

*Rationale:* The J1939 transport protocol supports completely dynamic block sizes.

<span id="page-19-2"></span>**[SRS\_J1939\_00047] The J1939 Transport Layer module shall support retrans-**

5

20 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Use Case:* Use actually available buffer to reduce protocol overhead.

retransmission of the failed block. *Rationale:* To avoid loss of a complete message after protocol errors.

The J1939 Transport Layer module shall be able to support more than one connection. Therefore it shall deal with BAM and CMDT connections in parallel. The J1939 transport protocol variant that must be used is determined as

discernible by the TP.CM frame types and the DA (always 0xFF for BAM).

The block size values transmitted in TP.CM\_RTS and TP.CM\_CTS shall be calculated automatically. Configured values shall be interpreted as maximum

When the receiver of a CMDT connection has a timeout after transmission of TP.CM\_CTS or reception of previous TP.DT, or when a sequence error is encountered in a TP.DT, the J1939 Transport Layer module shall initiate

**connections via BAM and CMDT in parallel**

*Dependencies:* [SRS\_J1939\_00019], [SRS\_J1939\_00020]

[SAE J1939-21]

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

**calculation of block sizes**

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

values.

–

**mission of lost TP.DT frames**

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

4 *Use Case:* When a TP.DT frame is lost, it shall be retransmitted instead of terminating the

<span id="page-20-2"></span>**[SRS\_J1939\_00048] The J1939 Transport Layer module shall support cancella-**

<span id="page-20-1"></span>**[SRS\_J1939\_00038] The J1939 Transport Layer module shall provide an API to**

function to terminate, and finally initialize the module again.

21 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

de-initialized so that no operation is ongoing during initialization. 5

*Use Case:* Before re-initialization, the J1939 Transport Layer module should be

When the J1939 Transport Layer module needs to be re-initialized, the system is already running. It would lead to severe problems if a state variable is

initialized in the same moment in which it is updated e.g. by a callback function. And it would lead to severe overhead, if the system must be protected against

A safe workaround is to de-initialize the module first, then wait for any callback

*Use Case:* Connections may be cancelled because of changed vehicle states.

When triggered by the PduR, the J1939 Transport Layer module shall cancel an ongoing reception or transmission. In case of CMTD, an abort message

connection.

[SAE J1939-21]

**tion of ongoing reception and transmission**

shall be sent.

*Rationale:* Support complete API presented to PduR.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00280](#page-43-2)

these problems.

*Rationale:* Clean handling of initialized state.

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

–

<span id="page-20-0"></span>**4.2.2.4 Shutdown Operation**

**shut down operation of the module**

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

*Description:*

4

<span id="page-21-1"></span>**[SRS\_J1939\_00023] The J1939 Transport Layer module shall handle unexpected**

module depends on the configured N-PDU type: • Unexpected TP.DT frames shall be ignored.

The handling of an unexpected received N-PDU by the J1939 Transport Layer

• Unexpected TP.CM\_BAM frames shall terminate an active connection and

• Unexpected TP.CM\_RTS frames shall terminate an active connection and start a new one if the PGN is the same. Otherwise they shall be answered by

• Unexpected TP.CM\_CTS and TP.CM\_EndOfMsgACK frames shall be

• Unexpected TP.Conn\_Abort frames for a different PGN shall be ignored.

*Dependencies:* –

<span id="page-21-0"></span>**4.2.2.5 Fault Operation**

–

**PDUs according to the SAE J1939 specification**

start a new one.

ignored.

[SAE J1939-21]

*Rationale:* Protocol behavior on error.

a TP.Conn\_Abort frame.

*Use Case:* A TP.CM\_CTS is received while the receiver still waits for data.

22 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Supporting Material:*

c

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

<span id="page-22-0"></span>**[SRS\_J1939\_00039] The J1939 Transport Layer module shall be able to cope with**

The J1939 Transport Layer module shall be able to cope with invalid values in received TP frames (TP.CM, TP.DT). There are different possibilities of invalid

• Wrong sequence value: Abort connection (BAM) or retry transmission

• Wrong number of next block or wrong number of frames to transmit in

• Different values in TP.CM\_EndOfMsgACK from initial TP.CM\_RTS: Ignore.

When a TP.CM\_BAM is received indicating a total length of 22 bytes in two packets or 17 bytes in 5 packets, the J1939 Transport Layer module should not

When a timeout occurs, the J1939 Transport Layer module shall abort the

When CMDT is used, the sender shall always send a TP.Conn\_Abort frame with abort reason 3, while the receiver shall initiate retransmission of expected

crash, independent of the actual number of received packets.

<span id="page-22-1"></span>**[SRS\_J1939\_00045] The J1939 Transport Layer module shall handle protocol**

When BAM is used, the connection is always silently aborted.

5

23 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

• Contradicting number of frames and total size in TP.CM\_RTS or

**invalid values in received TP frames** *Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

TP.DT:

TP.CM:

*Dependencies:* [SRS\_J1939\_00047]

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

[SAE J1939-21]

(CMDT).

values in TP frames.

TP.CM\_BAM: Ignore this frame.

TP.CM\_CTS: Abort connection. • Wrong PGN in any TP.CM: Ignore.

connection or retry transmission:

packets if possible.

*Rationale:* Defined behavior after timeout.

• DA in contained PDU1 PGN set: Ignore.

*Rationale:* Defined behavior when invalid values are received in TP frames.

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

**timeout**

*Description:*

4

*Use Case:* Timeout after reception of TP.CM\_BAM or TP.DT, or timeout after transmission of TP.CM\_RTS, TP.CM\_CTS, TP.CM\_EndOfMsgACK or TP.DT.

<span id="page-23-1"></span>**[SRS\_J1939\_00040] The AUTOSAR J1939 Transport Layer module shall be based**

If no requirement is explicitly added or excluded, the implementation of the AUTOSAR J1939 Transport Layer module shall follow the [SAE J1939-21] specification for the transport protocol (section 5.10 and appendix C of SAE

The SAE J1939-21 specifications is the most used CAN related Transport

*Dependencies:* [SRS\_J1939\_00022], [SRS\_J1939\_00047]

[SAE J1939-21]

<span id="page-23-0"></span>**4.2.3 Non-Functional Requirements (Qualities)**

J1939-21 of December 2010).

Layer in Trucks.

[SAE J1939-21]

• Control of data flow

Reuse of existing standards for AUTOSAR BSW.

Transport protocol on CAN according to SAE J1939:

• Detection of errors (message loss/doubling/sequence)

24 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

• Segmentation of data in transmit direction

• Collection of data in receive direction

**on SAE J1939 specifications**

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-24-0"></span>**[SRS\_J1939\_00041] The J1939 Transport Layer module shall implement trans-**

The J1939 Transport Layer module shall handle segmentation and reassembling of large PDUs. For this task, it shall have interfaces to the

<span id="page-24-1"></span>**[SRS\_J1939\_00042] The J1939 Transport Layer interface shall be independent of**

is independent from its internal communication configuration and

*Rationale:* Layered Software Architecture. Information hiding. Common interface for all

25 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The J1939 Transport Layer module shall offer the PDU Router an interface that

implementation. The only exception shall be the cancellation API which is

**port protocol functionalities in the layered software architecture**

PDU Router and the CAN Interface.

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

*Rationale:* Interfaces and interaction

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-43-2)

configurable.

applications

*Dependencies:* [SRS\_J1939\_00048]

–

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

**its internal configuration**

<span id="page-25-0"></span>**4.3 Requirements for the SAE J1939 Request Manager**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-1) [Request Manager](#page-8-1), which implements the request management protocol defined by [\[12,](#page-44-12) SAE J1939-21] using the [Request](#page-8-18), the [Request2](#page-8-18), and the [Acknowledgement](#page-7-26)

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Request Manager](#page-8-1) is situated.

RTE

**Application Layer**

**Microcontroller (µC)**

**Communication Services**

J1939 Diagnostic Comm. Manager

> J1939 TP

CAN TP

PDU Router

**Figure 4.2: Position of the [J1939Rm](#page-7-2) in the AUTOSAR architecture**

26 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

<span id="page-25-1"></span>**4.3.1 Functional Overview**

Microcontroller Drivers

J1939 Funct.- Safety-Comm.- Protocol

COM Manager AUTOSAR COM

J1939 Req.- Manager

Onboard Dev. Abstraction

[PG](#page-7-6).

AUTOSAR CP R24-11

Complex Drivers

J1939 NM

Generic NM Interface

I/O Drivers

CAN State Manager

I/O HW Abstraction

<span id="page-26-0"></span>**4.3.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_01003,](#page-43-6) [RS\\_Main\\_01005](#page-43-1)

*Use Case:* An engine ECU might also control the retarder.

shall be configurable separately.

<span id="page-26-4"></span>**[SRS\_J1939\_00008] Requestable PGNs shall be configurable**

a request shall be accepted.

on the use case.

*Use Case:* Adaptation to actual use case.

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Use Case:* Adaptation to actual use case.

<span id="page-26-2"></span>**[SRS\_J1939\_00005] The local addresses of the ECU shall be configurable**

transmitted messages shall be configurable. *Rationale:* The ECU needs to be able to support more than one function.

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-26-3"></span>**[SRS\_J1939\_00007] The queue size for transmitted PGs shall be configurable**

*Description:* The size of the queues for the transmitted PGs Request and Acknowledgment

*Rationale:* The number of outgoing Request or Acknowledgement PGs strongly depends

*Description:* The J1939 Request Manager shall support configuration of the PGNs for which

5

27 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Rationale:* The set of PGNs that need to be requested is strongly use case dependent.

Concept 579 "Support for Heavy Duty Vehicles"

The addresses which are accepted by the J1939 Request Manager when used as destination address of received messages or as source addresses of

<span id="page-26-1"></span>**4.3.2.1 Configuration**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

4

<span id="page-27-2"></span>**[SRS\_J1939\_00009] The upper layers using J1939 Request Manager services**

The J1939 Request Manager needs to support requests for AddressClaimed, diagnostic messages, and application messages. Not all upper layer modules

Communication Manager will not always be present, and the PGNs supported by J1939 Diagnostic Communication Manager or the application are also use

The J1939 Network Management module and J1939 Diagnostic

<span id="page-27-1"></span>**[SRS\_J1939\_00012] The J1939 Request Manager shall provide an interface for**

*Description:* The J1939 Request Manager shall provide and implement an interface for

Concept 579 "Support for Heavy Duty Vehicles"

initialization of all states and all global variables of the module.

28 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00503,](#page-43-5) [RS\\_Main\\_01003](#page-43-6)

Concept 579 "Support for Heavy Duty Vehicles"

*Description:* The J1939 Request Manager shall be able to configure used APIs and callbacks/callouts for arbitrary upper layer modules.

need all features of J1939 Request Manager.

Concept 579 "Support for Heavy Duty Vehicles"

*Dependencies:* –

**shall be configurable**

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

case dependent.

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

<span id="page-27-0"></span>**4.3.2.2 Initialization**

**module initialization**

*Dependencies:* –

*Supporting Material:*

*Rationale:* Basic functionality *Use Case:* ECU initialization

c

d

<span id="page-28-1"></span>**[SRS\_J1939\_00014] The J1939 Request Manager shall forward incoming re-**

The J1939 Request Manager shall filter incoming Request and Request2 PGs (destination address, PGN) and call the request indication of the modules

<span id="page-28-0"></span>**4.3.2.3 Normal Operation**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**quests to configured destinations** *Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Rationale:* Request handling

configured for that PGN.

**knowledgements to configured destinations**

modules configured for that PGN.

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Rationale:* Acknowledgement handling

*Use Case:* Dispatching of received requests to the correct destination module. *Dependencies:* Configuration of request destinations, see [SRS\_J1939\_00005], [SRS\_J1939\_00008], and [SRS\_J1939\_00009]

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-28-2"></span>**[SRS\_J1939\_00015] The J1939 Request Manager shall forward incoming ac-**

*Use Case:* Dispatching of received acknowledgements to the correct destination module. *Dependencies:* Configuration of acknowledgement destinations, see [SRS\_J1939\_00005], [SRS\_J1939\_00008], and [SRS\_J1939\_00009]

29 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

The J1939 Request Manager shall filter incoming Acknowledgement PGs (acknowledged address, PGN) and call the acknowledgement indication of the

<span id="page-29-0"></span>**[SRS\_J1939\_00016] The J1939 Request Manager shall provide an interface for**

addresses to arbitrary destination addresses.

*Dependencies:* Configuration of source addresses and request functionality, see [SRS\_J1939\_00005] and [SRS\_J1939\_00009]

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-29-1"></span>**[SRS\_J1939\_00017] The J1939 Request Manager shall provide an interface for**

source addresses for arbitrary acknowledged addresses.

*Dependencies:* Configuration of source addresses and acknowledgement functionality, see [SRS\_J1939\_00005] and [SRS\_J1939\_00009]

<span id="page-29-2"></span>**[SRS\_J1939\_00026] The J1939 Request Manager shall support timeout supervi-**

The J1939 Request Manager shall be configurable to supervise timeout of

acknowledgement was received, when the requested PGN was received by COM, or when a dedicated interface of the J1939 Request Manager is called.

outgoing requests. The timeout shall be stopped when a suitable

5

30 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

When not stopped, a configurable callback function shall be invoked.

Concept 579 "Support for Heavy Duty Vehicles"

The J1939 Request Manager shall provide and implement an interface for transmission of acknowledgements for arbitrary PGNS from a configured set of

The J1939 Request Manager shall provide and implement an interface for transmission of requests for arbitrary PGNS from a configured set of source

**transmission of request messages**

*Rationale:* Request handling

*Use Case:* Transmission of requests

**transmission of acknowledgement messages**

*Rationale:* Acknowledgement handling

*Use Case:* Transmission of acknowledgements

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_01003](#page-43-6)

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

**sion for outgoing requests**

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_01003](#page-43-6)

4

<span id="page-30-2"></span>**[SRS\_J1939\_00050] The J1939 Request Manager shall route incoming requests**

The J1939 Request Manager shall be able to forward received requests and acknowledgements to connected channels, such that a request for a node that

is connected to another channel can be correctly processed, and the

acknowledgement is visible to the originator of the request.

*Use Case:* When a gateway routes J1939 messages, a request for such a message must also be routed, as well as an acknowledgement to that request.

<span id="page-30-1"></span>**[SRS\_J1939\_00013] The J1939 Request Manager shall provide an interface for**

*Description:* The J1939 Request Manager shall provide and implement an interface for

Concept 579 "Support for Heavy Duty Vehicles"

31 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

*Dependencies:* Configuration of timeout supervision functionality, see [SRS\_J1939\_00009]

*Use Case:* Monitor timeout of the response to a transmitted request message.

Concept 579 "Support for Heavy Duty Vehicles"

*Rationale:* Request handling

**and acknowledgements to connected channels**

*Rationale:* Request and acknowledgement routing

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_01003](#page-43-6)

*Use Case:* ECU shutdown, ECU degradation

de-initialization of the module.

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**module shutdown**

*Dependencies:* –

*Supporting Material:*

<span id="page-30-0"></span>**4.3.2.4 Shutdown Operation**

*Rationale:* Basic functionality

c

d

c

d

c

<span id="page-31-0"></span>**4.4 Requirements for the SAE J1939 Network Management**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939](#page-8-2) [Network Management](#page-8-2), which implements the network management protocol defined

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Network Management](#page-8-2) module

RTE

**Application Layer**

**Microcontroller (µC)**

**Communication Services**

J1939 Diagnostic Comm. Manager

> J1939 TP

CAN TP

PDU Router

**Figure 4.3: Position of the [J1939Nm](#page-7-3) in the AUTOSAR architecture**

32 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

<span id="page-31-1"></span>**4.4.1 Functional Overview**

Microcontroller Drivers

J1939 Funct.- Safety-Comm.- Protocol

COM Manager AUTOSAR COM

J1939 Req.- Manager

Onboard Dev. Abstraction

by [\[11,](#page-44-11) SAE J1939-81].

is situated.

AUTOSAR CP R24-11

Complex Drivers

J1939 NM

Generic NM Interface

I/O Drivers

CAN State Manager

I/O HW Abstraction

<span id="page-32-2"></span>**[SRS\_J1939\_00027] The channels on which the J1939 Network Management**

*Description:* The channels on which the J1939 Network Management module performs

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-32-3"></span>**[SRS\_J1939\_00028] The local addresses of the ECU shall be configurable**

*Rationale:* The ECU needs to be able to support more than one function.

Concept 579 "Support for Heavy Duty Vehicles"

*Description:* For each address that is configured to be claimed a separate NAME is required. All fields of the NAME shall be configurable.

*Description:* The addresses which are claimed by the J1939 Network Management module

<span id="page-32-4"></span>**[SRS\_J1939\_00029] The NAMEs used for claiming of each configured address**

5

33 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

address claiming shall be configurable.

*Rationale:* Address claiming is not required for all channels. *Use Case:* Gateway ECU with J1939 and proprietary channels.

<span id="page-32-0"></span>**4.4.2 Functional Requirements**

**module is active shall be configurable** *Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

shall be configurable.

*Rationale:* NAMEs must be unique for each network. *Use Case:* An engine ECU might also control the retarder.

*Use Case:* An engine ECU might also control the retarder.

<span id="page-32-1"></span>**4.4.2.1 Configuration**

*Dependencies:* –

*Dependencies:* –

**shall be configurable**

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

4

The address claiming behavior shall be configurable for J1939 networks.

The address claiming behavior shall be configurable for J1939 nodes.

34 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

[SAE J1939](#page-8-4) nodes (called [Controller Applications](#page-7-7) or [CA](#page-7-27) for short) can support different modes of address allocation, from a fixed address to fully

[SAE J1939](#page-8-4) networks can support dynamic re-allocation of addresses of (some of the) connected nodes. In this case, all connected nodes need to be able to

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-33-0"></span>**[SRS\_J1939\_00052] Address claiming behavior of J1939 networks**

cope with addresses that change at run-time.

<span id="page-33-1"></span>**[SRS\_J1939\_00053] Address claiming behavior of J1939 nodes**

**Additional Information:**

**Additional Information:**

dynamic assignment.

SAE J1939-81

SAE J1939-81

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

c

<span id="page-34-2"></span>**[SRS\_J1939\_00030] The J1939 Network Management module shall provide an**

*Description:* The J1939 Network Management module shall provide and implement an

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-34-3"></span>**[SRS\_J1939\_00033] The J1939 Network Management module shall perform an**

*Description:* For configured channels and ECU addresses, the J1939 Network Management module shall perform an initial address claim at startup. *Rationale:* Address claim is required before communication is allowed on J1939 networks.

35 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Concept 579 "Support for Heavy Duty Vehicles"

interface for initialization of all states and all global variables of the module.

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_00503,](#page-43-5) [RS\\_Main\\_01005](#page-43-1)

<span id="page-34-0"></span>**4.4.2.2 Initialization**

*Dependencies:* –

<span id="page-34-1"></span>**4.4.2.3 Normal Operation**

*Dependencies:* –

*Supporting Material:*

**initial address claim at startup**

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Use Case:* Startup behavior of fully J1939 compliant ECUs.

*Supporting Material:*

d

c

d

c

**interface for module initialization**

*Rationale:* Basic functionality *Use Case:* ECU initialization

<span id="page-35-1"></span>**[SRS\_J1939\_00034] The J1939 Network Management module shall react cor-**

PG, depending on the relative priority of the NAMEs. *Rationale:* Duplicate addresses in the initial network setup shall not lead to undefined

*Use Case:* Two ECUs might claim the same addresses, either because of an invalid

<span id="page-35-0"></span>**[SRS\_J1939\_00035] The J1939 Network Management module shall react to re-**

CannotClaimAddress PGs for all configured addresses.

*Use Case:* A tester sends a request for AddressClaimed to the whole network, or an ECU wants to check whether it desired address is available.

<span id="page-35-2"></span>**[SRS\_J1939\_00036] The J1939 Network Management module shall only allow**

5

36 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The J1939 Network Management module shall start communication for one of

communication when the address was lost due to a contending address claim.

its configured addresses when the address claim succeeded, and stop

Concept 579 "Support for Heavy Duty Vehicles"

When a request for the AddressClaimed PG arrives, the J1939 Network Management module shall answer by transmission of AddressClaimed or

Concept 579 "Support for Heavy Duty Vehicles"

When a contending address claim is received, the J1939 Network Management module shall answer with an AddressClaimed or with a CannotClaimAddress

network setup, or because one of the ECUs chooses its address at runtime.

**rectly to contending address claims** *Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

**quests for the AddressClaimed PG**

communication states.

*Upstream requirements:* [RS\\_Main\\_01003,](#page-43-6) [RS\\_Main\\_01005](#page-43-1)

*Rationale:* Correct answer to Request PG.

**communication after a successful address claim**

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

4

*Use Case:* Correct start-up behavior of a J1939 ECU, and correct reaction to contending

<span id="page-36-1"></span>**[SRS\_J1939\_00037] The J1939 Network Management module shall delay com-**

*Description:* The J1939 Network Management module shall delay communication for 250ms

<span id="page-36-0"></span>**[SRS\_J1939\_00051] The J1939 Network Management module shall route re-**

*Use Case:* When a gateway routes J1939 messages, the addresses used by these messages must be known on all involved channels.

Concept 579 "Support for Heavy Duty Vehicles"

37 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The J1939 Network Management module shall be able to forward received address claims to connected channels, such that the addresses of nodes that are involved in message routing become visible on all relevant channels.

*Rationale:* The start-up delay may be skipped for single address CAs with addresses in

Concept 579 "Support for Heavy Duty Vehicles"

the ranges 0..127 and 248..253.

*Use Case:* Correct start-up behavior of J1939 ECUs.

**ceived address claims to connected channels**

*Upstream requirements:* [RS\\_Main\\_01003](#page-43-6)

*Rationale:* Address claim routing

to wait for contending address claims. This delay shall be configurable.

*Rationale:* A J1939 ECU may only use its address for communication after this was

Concept 579 "Support for Heavy Duty Vehicles"

successfully claimed.

address claims.

**munication after initial address claim** *Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

<span id="page-37-2"></span>**[SRS\_J1939\_00031] The J1939 Network Management module shall provide an**

*Description:* The J1939 Network Management module shall provide and implement an

interface for de-initialization of the module.

Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-37-3"></span>**[SRS\_J1939\_00032] The J1939 Network Management module shall report a failed**

*Rationale:* Loss of address is critical, because some functionality will then not be available.

38 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

*Use Case:* Due to invalid network setup, it can happen that one of the configured

Concept 579 "Support for Heavy Duty Vehicles"

addresses cannot be claimed.

The J1939 Network Management module shall report to the Diagnostic Event Manager (DEM) when the address claim for one of the configured addresses

<span id="page-37-0"></span>**4.4.2.4 Shutdown Operation**

**interface for module shutdown**

*Rationale:* Basic functionality

*Dependencies:* –

<span id="page-37-1"></span>**4.4.2.5 Fault Operation**

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00100,](#page-43-3) [RS\\_Main\\_01005](#page-43-1)

*Use Case:* ECU shutdown, ECU degradation

**address claim to the Diagnostic Event Manager**

*Upstream requirements:* [RS\\_Main\\_01005](#page-43-1)

fails.

<span id="page-38-0"></span>**4.5 Requirements for the SAE J1939 Functional Safety Communi-**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR [J1939 Functional Safety Communication Protocol](#page-8-5), which implements the

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the [J1939 Network Management](#page-8-2) module

RTE

**Application Layer**

**Microcontroller (µC)**

**Communication Services**

J1939 Diagnostic Comm. Manager

> J1939 TP

CAN TP

PDU Router

**Figure 4.4: Position of the [J1939Fscp](#page-7-28) in the AUTOSAR architecture**

39 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

functional safety communication protocol defined by [\[10,](#page-44-10) SAE J1939-76].

**cation Protocol**

Microcontroller Drivers

J1939 Funct.- Safety-Comm.- Protocol

COM Manager AUTOSAR COM

J1939 Req.- Manager

Onboard Dev. Abstraction

<span id="page-38-1"></span>**4.5.1 Functional Overview**

is situated.

AUTOSAR CP R24-11

Complex Drivers

J1939 NM

Generic NM Interface

I/O Drivers

CAN State Manager

I/O HW Abstraction

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall support the configuration of the relevant [PDUs](#page-7-12) for the [SDG](#page-7-29) as upper layer [PDU](#page-7-12)

• Only configured Tx/Rx [SDGs](#page-7-29) shall be processed by [J1939Fscp](#page-7-28).

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall support configuration of the maximum [SRVT](#page-7-30) between [SHM](#page-7-22) and [SDM](#page-7-23) for

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall support configuration of the maximum [SRVT](#page-7-30) between [SHM](#page-7-22) and [SDM](#page-7-23) for received

• Reception of [SDGs](#page-7-29) from multiple sources shall be processed by [J1939Fscp](#page-7-28).

and for the [SHM](#page-7-22) and [SDM](#page-7-23) as lower layer [PDUs](#page-7-12).

<span id="page-39-3"></span>**[SRS\_J1939\_00055] Configurable SRVT between SHM and SDM for Tx SDGs**

<span id="page-39-4"></span>**[SRS\_J1939\_00056] Configurable SRVT between SHM and SDM for Rx SDGs**

40 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

**Additional Information:**

transmitted [SDGs](#page-7-29).

[SDGs](#page-7-29)

<span id="page-39-0"></span>**4.5.2 Functional Requirements**

<span id="page-39-2"></span>**[SRS\_J1939\_00054] Configurable PDUs**

<span id="page-39-1"></span>**4.5.2.1 Configuration**

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

d

c

d

c

d

c

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall split the [PDU](#page-7-12) from the upper layers into [SHM](#page-7-22) and [SDM](#page-7-23), and request the lower layers

Upon reception of [SHMs](#page-7-22) and [SDMs](#page-7-23), the [J1939 Functional Safety](#page-8-5)

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall ensure that the [SDM](#page-7-23) is transmitted after the [SHM](#page-7-22) as soon as possible but no

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall monitor that the [SDM](#page-7-23) is received after the [SHM](#page-7-22) within the configured maximum

41 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

J1939-76] and report the combined [PDU](#page-7-12) to the upper layers.

[Communication Protocol](#page-8-5) shall check both [PDUs](#page-7-12) as described in [\[10,](#page-44-10) SAE

to transmit both [PDUs](#page-7-12) as described in [\[10,](#page-44-10) SAE J1939-76].

<span id="page-40-0"></span>**4.5.2.2 Normal Operation**

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

d

c

d

c

d

c

d

c

<span id="page-40-1"></span>**[SRS\_J1939\_00057] SDG Transmission**

<span id="page-40-2"></span>**[SRS\_J1939\_00058] SDG Reception**

<span id="page-40-3"></span>**[SRS\_J1939\_00059] Transmission Timeout Monitoring**

<span id="page-40-4"></span>**[SRS\_J1939\_00060] Reception Timeout Monitoring**

[SRVT](#page-7-30).

later than the configured maximum [SRVT](#page-7-30).

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall ignore [SHMs](#page-7-22) with [PGNs](#page-7-14) that have not been configured for the [J1939 Functional](#page-8-5)

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall report an error if the length of a transmitted upper layer [PDU](#page-7-12) (representing an [SDG](#page-7-29)) is

*Description:* The [J1939 Functional Safety Communication Protocol](#page-8-5) shall report an error if the [SDM](#page-7-23) was not transmitted within the configured [SRVT](#page-7-30).

*Description:* The [J1939 Functional Safety Communication Protocol](#page-8-5) shall report an error if the [SDM](#page-7-23) was not received within the configured [SRVT](#page-7-30).

42 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-41-1"></span>**[SRS\_J1939\_00061] Ignoring unknown SHMs**

<span id="page-41-2"></span>**[SRS\_J1939\_00062] SDG with Invalid Length**

incorrect.

<span id="page-41-3"></span>**[SRS\_J1939\_00063] SRVT Timeout during Transmission**

<span id="page-41-4"></span>**[SRS\_J1939\_00064] SRVT Timeout during Reception**

[Safety Communication Protocol](#page-8-5).

*Status:* DRAFT

*Description:*

<span id="page-41-0"></span>**4.5.2.3 Fault Operation**

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

d

c

d

c

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall report

The [J1939 Functional Safety Communication Protocol](#page-8-5) shall report

an error if two consecutive [SDMs](#page-7-23) were received, indicating that the [SHM](#page-7-22)

43 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

an error if two consecutive [SHMs](#page-7-22) were received, indicating that the [SDM](#page-7-23)

<span id="page-42-0"></span>**[SRS\_J1939\_00065] Reception of Consecutive SHMs**

<span id="page-42-1"></span>**[SRS\_J1939\_00066] Reception of Consecutive SDMs**

expected after the first [SHM](#page-7-22) is missing.

expected before the second [SDM](#page-7-23) is missing.

*Status:* DRAFT

*Description:*

*Status:* DRAFT

*Description:*

d

c

d

c

[\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00004\]](#page-13-0) [\[SRS\\_J1939\\_00010\]](#page-15-1) [\[SRS\\_J1939\\_00011\]](#page-15-2) [\[SRS\\_J1939\\_00012\]](#page-27-1) [\[SRS\\_J1939\\_00013\]](#page-30-1) [\[SRS\\_J1939\\_00016\]](#page-29-0) [\[SRS\\_J1939\\_00017\]](#page-29-1) [\[SRS\\_J1939\\_00021\]](#page-17-0) [\[SRS\\_J1939\\_00030\]](#page-34-2) [\[SRS\\_J1939\\_00031\]](#page-37-2) [\[SRS\\_J1939\\_00038\]](#page-20-1)

[\[SRS\\_J1939\\_00001\]](#page-11-3) [\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00003\]](#page-13-1) [\[SRS\\_J1939\\_00004\]](#page-13-0) [\[SRS\\_J1939\\_00006\]](#page-14-1) [\[SRS\\_J1939\\_00010\]](#page-15-1) [\[SRS\\_J1939\\_00011\]](#page-15-2) [\[SRS\\_J1939\\_00018\]](#page-16-0) [\[SRS\\_J1939\\_00019\]](#page-16-1) [\[SRS\\_J1939\\_00020\]](#page-17-1) [\[SRS\\_J1939\\_00021\]](#page-17-0) [\[SRS\\_J1939\\_00022\]](#page-18-0) [\[SRS\\_J1939\\_00023\]](#page-21-1) [\[SRS\\_J1939\\_00024\]](#page-18-1) [\[SRS\\_J1939\\_00025\]](#page-19-0) [\[SRS\\_J1939\\_00038\]](#page-20-1) [\[SRS\\_J1939\\_00039\]](#page-22-0) [\[SRS\\_J1939\\_00040\]](#page-23-1) [\[SRS\\_J1939\\_00041\]](#page-24-0) [\[SRS\\_J1939\\_00042\]](#page-24-1) [\[SRS\\_J1939\\_00043\]](#page-12-0) [\[SRS\\_J1939\\_00044\]](#page-12-1) [\[SRS\\_J1939\\_00045\]](#page-22-1) [\[SRS\\_J1939\\_00046\]](#page-19-1) [\[SRS\\_J1939\\_00047\]](#page-19-2) [\[SRS\\_J1939\\_00048\]](#page-20-2)

[\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00004\]](#page-13-0)

[\[SRS\\_J1939\\_00010\]](#page-15-1) [\[SRS\\_J1939\\_00012\]](#page-27-1)

[\[SRS\\_J1939\\_00005\]](#page-26-2) [\[SRS\\_J1939\\_00007\]](#page-26-3) [\[SRS\\_J1939\\_00008\]](#page-26-4) [\[SRS\\_J1939\\_00009\]](#page-27-2) [\[SRS\\_J1939\\_00012\]](#page-27-1) [\[SRS\\_J1939\\_00013\]](#page-30-1) [\[SRS\\_J1939\\_00014\]](#page-28-1) [\[SRS\\_J1939\\_00015\]](#page-28-2) [\[SRS\\_J1939\\_00016\]](#page-29-0) [\[SRS\\_J1939\\_00017\]](#page-29-1) [\[SRS\\_J1939\\_00026\]](#page-29-2) [\[SRS\\_J1939\\_00035\]](#page-35-0) [\[SRS\\_J1939\\_00050\]](#page-30-2) [\[SRS\\_J1939\\_00051\]](#page-36-0)

[\[SRS\\_J1939\\_00005\]](#page-26-2) [\[SRS\\_J1939\\_00027\]](#page-32-2) [\[SRS\\_J1939\\_00028\]](#page-32-3) [\[SRS\\_J1939\\_00029\]](#page-32-4) [\[SRS\\_J1939\\_00030\]](#page-34-2) [\[SRS\\_J1939\\_00031\]](#page-37-2) [\[SRS\\_J1939\\_00032\]](#page-37-3) [\[SRS\\_J1939\\_00033\]](#page-34-3) [\[SRS\\_J1939\\_00034\]](#page-35-1) [\[SRS\\_J1939\\_00035\]](#page-35-0) [\[SRS\\_J1939\\_00036\]](#page-35-2) [\[SRS\\_J1939\\_00037\]](#page-36-1) [\[SRS\\_J1939\\_00049\]](#page-9-4) [\[SRS\\_J1939\\_00052\]](#page-33-0)

[\[SRS\\_J1939\\_00030\]](#page-34-2)

[\[SRS\\_J1939\\_00053\]](#page-33-1)

**Table 5.1: Requirements Tracing**

44 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

The following table references the requirements specified in the [\[13,](#page-44-13) Main Requirements] and the [\[14,](#page-44-14) BSW General Requirements], and links to the fulfillment of these.

<span id="page-43-0"></span>**5 Requirements Tracing**

<span id="page-43-2"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-43-4"></span>**[RS\_Main\_00500]** AUTOSAR shall provide naming conventions

<span id="page-43-6"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-43-1"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

<span id="page-43-5"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

**Requirement Description Satisfied by**

Communication Protocols

communication and application

data-oriented communication

communication paths dynamically

software at runtime.

<span id="page-43-3"></span>**[RS\_Main\_00100]** AUTOSAR shall provide standardized Basic Software

<span id="page-44-0"></span>**6 References**

<span id="page-44-5"></span>[5] Requirements on Diagnostics

<span id="page-44-6"></span>[6] Standardization Template

<span id="page-44-7"></span>[7] Glossary

AUTOSAR\_FO\_RS\_Diagnostics

AUTOSAR\_FO\_TR\_Glossary

[11] SAE J1939-81 Network Management

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-44-13"></span><span id="page-44-12"></span>[12] SAE J1939-21 Data Link Layer

AUTOSAR\_FO\_RS\_Main

[13] Main Requirements

<span id="page-44-1"></span>[1] Specification of a Transport Layer for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-44-2"></span>[2] Specification of a Request Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-44-3"></span>[3] Specification of Network Management for SAE J1939

AUTOSAR\_FO\_TPS\_StandardizationTemplate

[9] SAE J1939-73 Application Layer – Diagnostics

<span id="page-44-14"></span>[14] General Requirements on Basic Software Modules

<span id="page-44-11"></span><span id="page-44-10"></span>[10] SAE J1939-76 Functional Safety Communications Protocol

AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-44-4"></span>[4] Specification of a Diagnostic Communication Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-44-9"></span><span id="page-44-8"></span>[8] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

45 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

[\[SRS\\_J1939\\_00057\]](#page-40-1) [\[SRS\\_J1939\\_00058\]](#page-40-2) [\[SRS\\_J1939\\_00059\]](#page-40-3) [\[SRS\\_J1939\\_00060\]](#page-40-4) [\[SRS\\_J1939\\_00061\]](#page-41-1) [\[SRS\\_J1939\\_00062\]](#page-41-2) [\[SRS\\_J1939\\_00063\]](#page-41-3) [\[SRS\\_J1939\\_00064\]](#page-41-4)

[\[SRS\\_J1939\\_00031\]](#page-37-2) [\[SRS\\_J1939\\_00032\]](#page-37-3) [\[SRS\\_J1939\\_00033\]](#page-34-3) [\[SRS\\_J1939\\_00034\]](#page-35-1) [\[SRS\\_J1939\\_00035\]](#page-35-0) [\[SRS\\_J1939\\_00036\]](#page-35-2) [\[SRS\\_J1939\\_00037\]](#page-36-1) [\[SRS\\_J1939\\_00049\]](#page-9-4)

[\[SRS\\_J1939\\_00012\]](#page-27-1) [\[SRS\\_J1939\\_00013\]](#page-30-1) [\[SRS\\_J1939\\_00014\]](#page-28-1) [\[SRS\\_J1939\\_00015\]](#page-28-2) [\[SRS\\_J1939\\_00016\]](#page-29-0) [\[SRS\\_J1939\\_00017\]](#page-29-1) [\[SRS\\_J1939\\_00026\]](#page-29-2) [\[SRS\\_J1939\\_00049\]](#page-9-4)

[\[SRS\\_J1939\\_00006\]](#page-14-1) [\[SRS\\_J1939\\_00010\]](#page-15-1) [\[SRS\\_J1939\\_00011\]](#page-15-2) [\[SRS\\_J1939\\_00018\]](#page-16-0) [\[SRS\\_J1939\\_00019\]](#page-16-1) [\[SRS\\_J1939\\_00020\]](#page-17-1) [\[SRS\\_J1939\\_00021\]](#page-17-0) [\[SRS\\_J1939\\_00022\]](#page-18-0) [\[SRS\\_J1939\\_00023\]](#page-21-1) [\[SRS\\_J1939\\_00024\]](#page-18-1) [\[SRS\\_J1939\\_00025\]](#page-19-0) [\[SRS\\_J1939\\_00038\]](#page-20-1) [\[SRS\\_J1939\\_00039\]](#page-22-0) [\[SRS\\_J1939\\_00043\]](#page-12-0) [\[SRS\\_J1939\\_00044\]](#page-12-1) [\[SRS\\_J1939\\_00045\]](#page-22-1) [\[SRS\\_J1939\\_00046\]](#page-19-1) [\[SRS\\_J1939\\_00047\]](#page-19-2) [\[SRS\\_J1939\\_00048\]](#page-20-2) [\[SRS\\_J1939\\_00049\]](#page-9-4)

[\[SRS\\_J1939\\_00051\]](#page-36-0) [\[SRS\\_J1939\\_00052\]](#page-33-0) [\[SRS\\_J1939\\_00053\]](#page-33-1)

The requirements in this document are divided into trace groups according to the fol-

**Defined Trace Groups**

**TG\_J1939Fscp\_Functional** [\[SRS\\_J1939\\_00049\]](#page-9-4) [\[SRS\\_J1939\\_00054\]](#page-39-2) [\[SRS\\_J1939\\_00055\]](#page-39-3) [\[SRS\\_J1939\\_00056\]](#page-39-4)

**TG\_J1939Rm\_Functional** [\[SRS\\_J1939\\_00005\]](#page-26-2) [\[SRS\\_J1939\\_00007\]](#page-26-3) [\[SRS\\_J1939\\_00008\]](#page-26-4) [\[SRS\\_J1939\\_00009\]](#page-27-2)

**TG\_J1939Tp\_Functional** [\[SRS\\_J1939\\_00001\]](#page-11-3) [\[SRS\\_J1939\\_00002\]](#page-11-2) [\[SRS\\_J1939\\_00003\]](#page-13-1) [\[SRS\\_J1939\\_00004\]](#page-13-0)

**Table A.1: Trace Groups of this document**

46 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

[\[SRS\\_J1939\\_00050\]](#page-30-2)

**TG\_J1939Tp\_Non\_Functional** [\[SRS\\_J1939\\_00040\]](#page-23-1) [\[SRS\\_J1939\\_00041\]](#page-24-0) [\[SRS\\_J1939\\_00042\]](#page-24-1)

[\[SRS\\_J1939\\_00065\]](#page-42-0) [\[SRS\\_J1939\\_00066\]](#page-42-1) **TG\_J1939Nm\_Functional** [\[SRS\\_J1939\\_00027\]](#page-32-2) [\[SRS\\_J1939\\_00028\]](#page-32-3) [\[SRS\\_J1939\\_00029\]](#page-32-4) [\[SRS\\_J1939\\_00030\]](#page-34-2)

<span id="page-45-0"></span>**A Trace Groups**

**Identifier Included Requirements**

lowing table.

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-46-1"></span>**B.1 Requirement History of this Document According to**

[\[SRS\\_J1939\\_00054\]](#page-39-2) [\[SRS\\_J1939\\_00055\]](#page-39-3) [\[SRS\\_J1939\\_00056\]](#page-39-4) [\[SRS\\_J1939\\_00057\]](#page-40-1) [\[SRS\\_J1939\\_00058\]](#page-40-2) [\[SRS\\_J1939\\_00059\]](#page-40-3) [\[SRS\\_J1939\\_00060\]](#page-40-4) [\[SRS\\_J1939\\_00061\]](#page-41-1) [\[SRS\\_J1939\\_00062\]](#page-41-2) [\[SRS\\_J1939\\_00063\]](#page-41-3) [\[SRS\\_J1939\\_00064\]](#page-41-4) [\[SRS\\_J1939\\_00065\]](#page-42-0)

<span id="page-46-5"></span>**B.2 Requirement History of this Document According to**

47 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

<span id="page-46-0"></span>**B History of Requirements**

**AUTOSAR Release R24-11**

<span id="page-46-2"></span>**B.1.1 Added Requirements in R24-11**

<span id="page-46-3"></span>**B.1.2 Changed Requirements in R24-11**

<span id="page-46-4"></span>**B.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-46-6"></span>**B.2.1 Added Requirements in R23-11**

[\[SRS\\_J1939\\_00052\]](#page-33-0) [\[SRS\\_J1939\\_00053\]](#page-33-1)

<span id="page-46-7"></span>**B.2.2 Changed Requirements in R23-11**

<span id="page-46-8"></span>**B.2.3 Deleted Requirements in R23-11**

as hyperlinks in the document.

[\[SRS\\_J1939\\_00066\]](#page-42-1)

none

none

none

none

<span id="page-47-0"></span>**B.3 Requirement History of this Document According to**

<span id="page-47-4"></span>**B.4 Requirement History of this Document According to**

48 of 48 Document ID 613: AUTOSAR\_CP\_RS\_SAEJ1939

**AUTOSAR Release R22-11**

<span id="page-47-1"></span>**B.3.1 Added Requirements in R22-11**

<span id="page-47-2"></span>**B.3.2 Changed Requirements in R22-11**

<span id="page-47-3"></span>**B.3.3 Deleted Requirements in R22-11**

**AUTOSAR Release R21-11**

<span id="page-47-5"></span>**B.4.1 Added Requirements in R21-11**

<span id="page-47-6"></span>**B.4.2 Changed Requirements in R21-11**

<span id="page-47-7"></span>**B.4.3 Deleted Requirements in R21-11**

[SRS\_J1939\_NA]

none

none

none

none

none