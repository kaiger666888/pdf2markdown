Modules for SAE J1939

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

documentation

Initial Release

Removed chapter(s) on change

SRS J1939 Transport Layer

Includes requirements from the late

 Added traceability matrix Support for Request2

Changed Document Status from

Support for Request/Ack routing

1 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Document Title Requirements on BSW

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 613

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

2 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

1 [Scope of Document............................................................................................](#page-3-0) 4 2 Conventions to be used [.....................................................................................](#page-4-0) 5 3 [Acronyms and Abbreviations..............................................................................](#page-5-0) 6 4 General Requirements [.......................................................................................](#page-6-0) 7 4.1 [Functional Requirements..............................................................................](#page-6-1) 7 4.1.1 [\[SRS\\_J1939\\_00049\] J1939 Modules shall support MetaData..................](#page-6-2) 7 5 [Requirements for the SAE J1939 Transport Layer module................................](#page-7-0) 8 5.1 [Functional Overview.....................................................................................](#page-7-1) 8 5.2 [Functional Requirements..............................................................................](#page-8-0) 9 5.2.1 Configuration [............................................................................................](#page-8-1) 9 5.2.2 Initialization [.............................................................................................](#page-11-0) 12 5.2.3 [Normal Operation....................................................................................](#page-12-0) 13 5.2.4 Shutdown Operation [...............................................................................](#page-16-0) 17 5.2.5 Fault Operation [.......................................................................................](#page-17-0) 18 5.3 [Non-Functional Requirements \(Qualities\)...................................................](#page-18-0) 19

5.3.1 [\[SRS\\_J1939\\_00040\] The AUTOSAR J1939 Transport Layer](#page-18-1) 

5.3.2 [\[SRS\\_J1939\\_00041\] The J1939 Transport Layer module shall](#page-19-0)  [implement transport protocol functionalities in the layered](#page-19-0) 

5.3.3 [\[SRS\\_J1939\\_00042\] The J1939 Transport Layer interface shall](#page-19-1) 

6 [Requirements for the SAE J1939 Request Manager](#page-20-0) ....................................... 21 6.1 [Functional Overview...................................................................................](#page-20-1) 21 6.2 [Functional Requirements............................................................................](#page-21-0) 22 6.2.1 Configuration [..........................................................................................](#page-21-1) 22 6.2.2 Initialization [.............................................................................................](#page-22-0) 23 6.2.3 [Normal Operation....................................................................................](#page-22-1) 23 6.2.4 Shutdown Operation [...............................................................................](#page-24-0) 25 7 [Requirements for the SAE J1939 Network Management.................................](#page-25-0) 26 7.1 [Functional Overview...................................................................................](#page-25-1) 26 7.2 [Functional Requirements............................................................................](#page-26-0) 27 7.2.1 Configuration [..........................................................................................](#page-26-1) 27 7.2.2 Initialization [.............................................................................................](#page-27-0) 28 7.2.3 [Normal Operation....................................................................................](#page-27-1) 28 7.2.4 Shutdown Operation [...............................................................................](#page-29-0) 30 7.2.5 Fault Operation [.......................................................................................](#page-29-1) 30 8 [Requirements Traceability................................................................................](#page-30-0) 31 9 [References.......................................................................................................](#page-32-0) 33 9.1 Deliverables of AUTOSAR [.........................................................................](#page-32-1) 33 9.2 Related standard and norms [......................................................................](#page-32-2) 33 9.2.1 [SAE.........................................................................................................](#page-32-3) 33

[module shall be based on SAE J1939 specifications..............................](#page-18-1) 19

[software architecture...............................................................................](#page-19-0) 20

[be independent of its internal configuration](#page-19-1) ............................................ 20

**Table of Contents**

3 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Scope of Document**

This document specifies the requirements for the following BSW modules:

 SAE J1939 Transport Layer module (J1939Tp) SAE J1939 Request Manager (J1939Rm)

SAE J1939 Network Management module (J1939Nm)

4 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

<span id="page-4-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

5 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Acronyms and Abbreviations**

*Description:*

PG Parameter Group – J1939 message

DA J1939 Destination Address

SA J1939 Source Address

CA Controller Application, role of an ECU tied to one address

PGN Parameter Group Number – J1939 message identifier

TP.DT J1939 Transport Protocol Data Transfer message

J1939Tp N-PDU PDU of J1939 Transport Layer, exchanged with CAN Interface J1939Tp N-SDU SDU of J1939 Transport Layer, exchanged with PDU Router

TP.CM J1939 Transport Protocol Connection Management message

*Abbreviation / Acronym:*

6 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-6-0"></span>**4 General Requirements**

<span id="page-6-1"></span>**4.1 Functional Requirements**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01552)

⌈

<span id="page-6-2"></span>**4.1.1 [SRS\_J1939\_00049] J1939 Modules shall support MetaData**

support PDUs with MetaData.

*Use Case:* - Request from arbitrary address.

*Description:* The AUTOSAR BSW modules that support the J1939 standard shall

- Answer to request via TP. - Request for AddressClaimed.

*Rationale:* J1939 requires a flexible approach to CAN IDs that must be reflected by all BSW modules supporting J1939 features.

7 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-7-0"></span>**5 Requirements for the SAE J1939 Transport Layer**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR J1939 Transport Layer module, which implements the transport protocol defined by [\[SAE J1939-21\]](#page-32-4) with the variants BAM (Broadcast Announce Message) for broadcast mode and CMDT (Connection Mode data Transfer, also known as RTS/CTS) for

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the J1939 Transport Layer module is

RTE

**Application Layer**

**module**

situated.

<span id="page-7-1"></span>**5.1 Functional Overview**

point to point communication.

Microcontroller Drivers

> AUTOSAR COM

Request Manager

COM Manag er

Onboard Dev. Abstraction

8 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**Figure 1: Position of the J1939Tp in the AUTOSAR architecture**

J1939 NM J1939

J1939 TP

CAN TP

PDU Router

**Microcontroller (µC)**

**Communication Services**

DCM Diagnostic Com. Manager

Communication Drivers

> CAN State Manager

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

AUTOSAR CP R19-11

Complex Drivers

I/O Drivers

> Generic NM Interface

I/O HW Abstraction

This section describes the requirements on configurability of the module J1939

*Description:* The J1939 Transport Layer module shall be configurable to support either

*Rationale:* Some networks do not use CMDT. In these cases, the CMDT protocol shall be omitted completely to save resources. *Use Case:* ECUs that only support cyclic transmission of DM1 and no other large

**5.2.1.2 [SRS\_J1939\_00002] The J1939 Transport Layer module shall identify** 

*Description:* The J1939 Transport Layer module shall identify each N-SDU with a

value to simplify the API usage. *Rationale:* Independence of upper layer from the J1939Tp configuration. *Use Case:* The PDU-Router can handle all N-SDUs (FlexRay, CAN and LIN)

both the transport protocol variants BAM and CMDT or only the transport

unique identifier, so that the upper layer can address an N-SDU without any assumption on the addressing mode configuration of the J1939Tp.

Furthermore, a symbolic name shall be assigned for each N-SDU identifier

regardless of addressing mode particularity of its underlying protocols.

**5.2.1.1 [SRS\_J1939\_00001] The J1939 Transport Layer module shall be configurable to support only transport protocol variant BAM**

protocol variant BAM.

message.

**each N-SDU with a unique identifier**

⌋ (RS\_BRF\_01728, RS\_BRF\_01056, RS\_BRF\_01024)

<span id="page-8-0"></span>**5.2 Functional Requirements**

<span id="page-8-1"></span>**5.2.1 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-8-2"></span>⌋ (RS\_BRF\_01728)

Transport Layer.

⌈

⌈

9 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**5.2.1.3 [SRS\_J1939\_00043] The J1939 Transport Layer module shall support** 

*Description:* A channel with fixed DA/SA (either because no MetaData is used by the N-

*Rationale:* Save configuration effort and resources by using N-PDUs for more than

*Use Case:* The SA of received frames and the DA of transmitted frames are usually

**5.2.1.4 [SRS\_J1939\_00044] The J1939 Transport Layer module shall support** 

*Description:* All N-SDUs of J1939 Transport Layer module shall have a fixed PGN, but

*Rationale:* Save configuration effort and resources by using N-SDUs for more than

*Use Case:* The SA of received frames and the DA of transmitted frames are usually

one connection (SA-DA-relation).

very dynamic in J1939 networks.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

very dynamic in J1939 networks.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

PDUs, or because DA and SA are defined by the channel) is called a specific channel, a channel with variable SA/DA is called a generic

The N-PDUs of a generic channel either represent specific PGs (TP.CM, TP.DT, or direct frames with fixed PGN), or are completely generic (direct

one channel and a channel for different connections (SA-DA-relations).

DA and SA can either be handled dynamically, or be statically configured.

The N-SDUs of a generic channel may carry MetaData which transfers the actual SA/DA at runtime. These N-SDUs are called generic N-SDUs.

frames without configured CAN ID, only for transmission).

**generic channels**

*Dependencies:* [\[SRS\\_J1939\\_00049\]](#page-6-2)

*Dependencies:* [\[SRS\\_J1939\\_00049\]](#page-6-2)

**generic N-SDUs**

*Type:* Valid

channel.

*Type:* Valid

<span id="page-9-0"></span>⌋ (RS\_BRF\_01728)

⌋ (RS\_BRF\_01728)

⌈

⌈

10 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-10-0"></span>**5.2.1.5 [SRS\_J1939\_00003] The N-PDUs used to transport a J1939Tp N-SDUs**

*Description:* Each N-SDU shall have a 1:n statically configured association to N-PDUs,

- n=1 if the N-SDU Data Length <= 8 Bytes (not handled by

- n=3 for BAM with dynamic length – TP.CM / TP.DT / direct, - n=3 for CMDT with fixed length – TP.CM (Tx) / TP.CM (Rx) /

- n=4 for CMDT with dynamic length – TP.CM (Tx) / TP.CM (Rx) /

Each N-PDU shall have a 1:m statically configured association to N-SDUs, where m=number of different N-SDUs (generic or specific) that use that N-

Furthermore, a symbolic name may be assigned for each identifier value to

- n=2 for BAM with fixed length – TP.CM / TP.DT,

**shall be statically configured**

where:

PDU. *Rationale:* Simplification of configuration.

direction.

**each N-PDU with a unique identifier**

⌋ (RS\_BRF\_01728, RS\_BRF\_01056, RS\_BRF\_01024)

unique identifier.

simplify the implementation. *Rationale:* Independence of upper layer from the J1939Tp configuration.

J1939Tp),

TP.DT, and

TP.DT / direct.

*Use Case:* A channel that only supports BAM does not need TP.CM in reverse

**5.2.1.6 [SRS\_J1939\_00004] The J1939 Transport Layer module shall identify** 

*Description:* The J1939 Transport Layer module shall identify each N-PDU with a

*Use Case:* The CanIf can handle all N-PDUs regardless of actual upper layer module.

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01728)

⌈

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

⌈

11 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-11-2"></span>**5.2.1.7 [SRS\_J1939\_00006] The properties of a J1939Tp N-SDU shall be** 

- unique N-SDU identifier

- Maximum N-SDU length

*Use Case:* The properties are required for the runtime decision which N-PDU identifiers have to be used for the N-SDU.

- Associated N-PDU identifiers

J1939Tp N-SDU:

protocol is required.

*Dependencies:* [\[SRS\\_J1939\\_00002\],](#page-8-2) [\[SRS\\_J1939\\_00003\]](#page-10-0)

variant.

**an interface for initialization**

*Rationale:* Basic functionality.

initialization.

*Use Case:* Set Transport Layer module to a defined state.

*Description:* The configuration shall statically assign the following properties to each

- Communication direction: sender or receiver

- Optionally: SA and/or DA for generic channels

The effective length of the transmitted data determines whether a transport

For generic N-SDUs, the destination address determines the used protocol

This service shall initialize all global variables of the module and set all

- N-SDU Length Type: Variable/Fixed - J1939 Parameter Group Number (PGN)

- Optionally: Transport protocol variant *Rationale:* At runtime the J1939 Transport Layer module must have all the needed information to manage a transport connection.

This section describes the requirements on the initialization phase of the module

**5.2.2.1 [SRS\_J1939\_00010] The J1939 Transport Layer module shall implement** 

transport protocol connections in a default state (Idle).

*Description:* The J1939 Transport Layer module implements an interface for

⌋ (RS\_BRF\_01728, RS\_BRF\_01096, RS\_BRF\_01136, SRS\_BSW\_00101)

**statically configured**

*Type:* Valid

*Supporting Material:* --

<span id="page-11-0"></span>⌋ (RS\_BRF\_01728)

**5.2.2 Initialization**

⌈

<span id="page-11-1"></span>J1939 Transport Layer.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

12 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

module, it shall be initialized. If it is not initialized, the services of J1939Tp

have to return an error and a development error shall be reported.

**5.2.2.2 [SRS\_J1939\_00011] The J1939 Transport Layer services shall not be** 

*Description:* Before using the transmission capabilities of the J1939 Transport Layer

*Use Case:* To avoid usage of the module without a complete initialization - this could cause the transmission of corrupted frames.

This section describes the requirements on the "normal" functionality of the module

**5.2.3.1 [SRS\_J1939\_00018] The AUTOSAR J1939 Transport Layer module shall** 

*Description:* The number of concurrent connections supported by the AUTOSAR J1939

to all remote nodes (DA) shall be possible.

Transport Layer module depends on the used transport protocol and the

- If BAM is used: Only one connection shall be possible per local

- If CMDT is used: Parallel connections from all local addresses (SA)

- If BAM has been used: One connection per remote node (SA) shall

- If CMDT has been used: Parallel connections from all remote nodes (SA) to all local addresses (DA) are possible.

These restrictions are imposed by the way J1939 models multi packet

from different ECUs or shall be sent to different ECUs. So the AUTOSAR J1939 Transport Layer module shall allow concurrent connections.

**operational before initializing the module**

⌈

⌈

*Type:* Valid

*Supporting Material:* --

**5.2.3 Normal Operation**

J1939 Transport Layer.

*Type:* Valid

*Dependencies:* --

⌋ (RS\_BRF\_01728)

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

*Rationale:* Basic functionality.

*Dependencies:* [\[SRS\\_J1939\\_00010\]](#page-11-1)

**support concurrent connections**

transmitting direction.

In the sending direction:

In the receiving direction:

be possible.

communication via TP.CM and TP.DT. *Rationale:* An ECU must support parallel reception of N-SDUs that are issued either

*Use Case:* Communication with more than one remote node at the same time.

address (SA).

<span id="page-12-0"></span>⌋ (RS\_BRF\_01728, RS\_BRF\_01096)

13 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

variant BAM for I-PDUs with large payload (length > 8 Bytes) or variable

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall

During reception, the transport protocol variant is determined by the type of the initial TP.CM frame: BAM is used when a TP.CM\_BAM is received.

protocol variant CMDT for I-PDUs with large payload (length > 8 Bytes) or

Depending on the length and the N-SDU identifier (specific N-SDU) or the provided DA (generic N-SDU), the J1939 Transport Layer module shall

During reception, the transport protocol variant is determined by the type of the initial TP.CM frame: CMDT is used when a TP.CM\_RTS is received.

<span id="page-13-0"></span>**5.2.3.2 [SRS\_J1939\_00019] The J1939 Transport Layer module shall support** 

*Description:* The J1939 Transport Layer module shall support the transport protocol

decide whether BAM must be used for transmission.

length according to [\[SAE J1939-21\].](#page-32-4)

*Rationale:* The transport protocol variant BAM is specified in [\[SAE J1939-21\].](#page-32-4)

*Dependencies:* [\[SRS\\_J1939\\_00002\],](#page-8-2) [\[SRS\\_J1939\\_00006\],](#page-11-2) [\[SRS\\_J1939\\_00044\]](#page-9-0)

**support the transport protocol variant CMDT**

*Use Case:* Transmission of DM2 after request.

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

⌋ (RS\_BRF\_01728)

**5.2.3.3 [SRS\_J1939\_00020] The AUTOSAR J1939 Transport Layer module shall** 

*Description:* The AUTOSAR J1939 Transport Layer module shall support the transport

variable length according to [\[SAE J1939-21\].](#page-32-4)

*Rationale:* The transport protocol variant CMDT is specified in [\[SAE J1939-21\].](#page-32-4)

*Dependencies:* [\[SRS\\_J1939\\_00002\],](#page-8-2) [\[SRS\\_J1939\\_00006\],](#page-11-2) [\[SRS\\_J1939\\_00044\]](#page-9-0)

decide whether CMDT must be used for transmission.

**the transport protocol variant BAM**

⌈

⌈

*Type:* Valid

*Use Case:* Transmission of DM1.

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

<span id="page-13-1"></span>⌋ (RS\_BRF\_01728)

*Type:* Valid

14 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**5.2.3.4 [SRS\_J1939\_00021] The J1939 Transport Layer module shall be compliant with the CAN Interface module notifications**

*Description:* The J1939 Transport Layer module shall use the CAN Interface notification

*Rationale:* In AUTOSAR architecture, the J1939 Transport Layer module is placed between the PDU Router and the CAN Interface. *Use Case:* The J1939 Transport Layer module has to support the notification services

**5.2.3.5 [SRS\_J1939\_00022] The timeout values of the J1939 transport protocol** 

*Description:* All the timeout values of the J1939 transport protocols specified in [\[SAE](#page-32-4) 

*Use Case:* The J1939 Transport Layer module shall be able to abort when a timeout

*Description:* All unused bytes must be initialized to the value specified in [\[SAE J1939-](#page-32-4)

[J1939-21\]](#page-32-4) shall be supervised by the J1939 Transport Layer module.

called by the CAN Interface.

*Rationale:* Timeout supervision is required by [\[SAE J1939-21\].](#page-32-4)

**5.2.3.6 [SRS\_J1939\_00024] Unused Bytes in N-PDUs shall be padded**

[21\]](#page-32-4) for TP.DT PGN (0xFF). *Rationale:* TP.DT shall always be transmitted with 8 bytes of data.

*Dependencies:* [SRS\_Can\_01003], [SRS\_Can\_01009]

services reception notification and transmission confirmation.

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_BRF\_01728)

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

<span id="page-14-0"></span>⌋ (RS\_BRF\_01728, RS\_BRF\_01056)

**variants shall be supervised**

occurs.

*Dependencies:* [\[SRS\\_J1939\\_00045\]](#page-18-2) *Supporting Material:* [\[SAE J1939-21\]](#page-32-4) ⌋ (RS\_BRF\_01728, RS\_BRF\_01600)

15 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**5.2.3.7 [SRS\_J1939\_00025] The J1939 Transport Layer module shall be able to** 

*Description:* The J1939 Transport Layer module shall be able to support more than one

*Rationale:* Even though BAM and CMDT share the same TP frames, they are clearly

*Use Case:* A J1939 network supports the parallel transport of BAM and CMDT frames.

**5.2.3.8 [SRS\_J1939\_00046] The J1939 Transport Layer module shall support** 

*Description:* The block size values transmitted in TP.CM\_RTS and TP.CM\_CTS shall be

*Rationale:* The J1939 transport protocol supports completely dynamic block sizes.

**5.2.3.9 [SRS\_J1939\_00047] The J1939 Transport Layer module shall support** 

*Description:* When the receiver of a CMDT connection has a timeout after transmission

*Use Case:* When a TP.DT frame is lost, it shall be retransmitted instead of terminating

retransmission of the failed block. *Rationale:* To avoid loss of a complete message after protocol errors.

calculated automatically. Configured values shall be interpreted as

of TP.CM\_CTS or reception of previous TP.DT, or when a sequence error is encountered in a TP.DT, the J1939 Transport Layer module shall initiate

connection. Therefore it shall deal with BAM and CMDT connections in parallel. The J1939 transport protocol variant that must be used is

determined as described in [\[SRS\\_J1939\\_00019\]](#page-13-0) and [\[SRS\\_J1939\\_00020\].](#page-13-1)

discernible by the TP.CM frame types and the DA (always 0xFF for BAM).

**manage connections via BAM and CMDT in parallel**

*Dependencies:* [\[SRS\\_J1939\\_00019\],](#page-13-0) [\[SRS\\_J1939\\_00020\]](#page-13-1)

**automatic calculation of block sizes**

**retransmission of lost TP.DT frames**

the connection.

maximum values.

*Use Case:* Use actually available buffer to reduce protocol overhead.

⌈

⌈

⌈

*Type:* Valid

⌋ (RS\_BRF\_01728)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋ (RS\_BRF\_01728)

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

<span id="page-15-0"></span>⌋ (RS\_BRF\_01728)

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

16 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

cancel an ongoing reception or transmission. In case of CMTD, an abort

system is already running. It would lead to severe problems if a state variable is initialized in the same moment in which it is updated e.g. by a callback function. And it would lead to severe overhead, if the system must

A safe workaround is to de-initialize the module first, then wait for any callback function to terminate, and finally initialize the module again.

initialized so that no operation is ongoing during initialization.

<span id="page-16-1"></span>**5.2.3.10 [SRS\_J1939\_00048] The J1939 Transport Layer module shall support cancellation of ongoing reception and transmission**

*Description:* When triggered by the PduR, the J1939 Transport Layer module shall

*Use Case:* Connections may be cancelled because of changed vehicle states.

**5.2.4.1 [SRS\_J1939\_00038] The J1939 Transport Layer module shall provide an** 

*Description:* When the J1939 Transport Layer module needs to be re-initialized, the

*Use Case:* Before re-initialization, the J1939 Transport Layer module should be de-

be protected against these problems.

message shall be sent.

*Rationale:* Support complete API presented to PduR.

**API to shut down operation of the module**

*Rationale:* Clean handling of initialized state.

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.2.4 Shutdown Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_BRF\_01728, RS\_BRF\_01096)

<span id="page-16-0"></span>⌋ (RS\_BRF\_01728, RS\_BRF\_01640)

17 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**5.2.5.1 [SRS\_J1939\_00023] The J1939 Transport Layer module shall handle unexpected PDUs according to the SAE J1939 specification**

*Description:* The handling of an unexpected received N-PDU by the J1939 Transport

connection and start a new one.

be ignored.

*Use Case:* A TP.CM\_CTS is received while the receiver still waits for data.

**5.2.5.2 [SRS\_J1939\_00039] The J1939 Transport Layer module shall be able to** 

*Description:* The J1939 Transport Layer module shall be able to cope with invalid values

TP.CM\_BAM: Ignore this frame. - DA in contained PDU1 PGN set: Ignore.

in TP.CM\_CTS: Abort connection. - Wrong PGN in any TP.CM: Ignore.

*Use Case:* When a TP.CM\_BAM is received indicating a total length of 22 bytes in two

ignored.

**cope with invalid values in received TP frames**

invalid values in TP frames.

Ignore.

transmission (CMDT).

*Rationale:* Defined behavior when invalid values are received in TP frames.

TP.DT:

TP.CM:

*Dependencies:* [\[SRS\\_J1939\\_00047\]](#page-15-0) *Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

⌋ (RS\_BRF\_01728)

*Rationale:* Protocol behavior on error.

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

Layer module depends on the configured N-PDU type: - Unexpected TP.DT frames shall be ignored.

- Unexpected TP.CM\_BAM frames shall terminate an active

- Unexpected TP.CM\_RTS frames shall terminate an active

they shall be answered by a TP.Conn\_Abort frame.

connection and start a new one if the PGN is the same. Otherwise

- Unexpected TP.CM\_CTS and TP.CM\_EndOfMsgACK frames shall

- Unexpected TP.Conn\_Abort frames for a different PGN shall be

in received TP frames (TP.CM, TP.DT). There are different possibilities of

- Contradicting number of frames and total size in TP.CM\_RTS or

- Wrong number of next block or wrong number of frames to transmit

- Different values in TP.CM\_EndOfMsgACK from initial TP.CM\_RTS:

packets or 17 bytes in 5 packets, the J1939 Transport Layer module should

not crash, independent of the actual number of received packets.

- Wrong sequence value: Abort connection (BAM) or retry

<span id="page-17-0"></span>**5.2.5 Fault Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋ (RS\_BRF\_01728)

⌈

⌈

18 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-18-2"></span>**5.2.5.3 [SRS\_J1939\_00045] The J1939 Transport Layer module shall handle** 

*Description:* When a timeout occurs, the J1939 Transport Layer module shall abort the

When BAM is used, the connection is always silently aborted.

When CMDT is used, the sender shall always send a TP.Conn\_Abort frame with abort reason 3, while the receiver shall initiate retransmission of

transmission of TP.CM\_RTS, TP.CM\_CTS, TP.CM\_EndOfMsgACK or

AUTOSAR J1939 Transport Layer module shall follow the [\[SAE J1939-21\]](#page-32-4) specification for the transport protocol (section 5.10 and appendix C of SAE

The SAE J1939-21 specifications is the most used CAN related Transport

- Detection of errors (message loss/doubling/sequence)

connection or retry transmission:

expected packets if possible.

*Use Case:* Timeout after reception of TP.CM\_BAM or TP.DT, or timeout after

<span id="page-18-1"></span>**5.3.1 [SRS\_J1939\_00040] The AUTOSAR J1939 Transport Layer module shall** 

*Description:* If no requirement is explicitly added or excluded, the implementation of the

- Segmentation of data in transmit direction - Collection of data in receive direction

J1939-21 of December 2010).

- Control of data flow

*Rationale:* Reuse of existing standards for AUTOSAR BSW.

*Use Case:* Transport protocol on CAN according to SAE J1939:

Layer in Trucks.

*Rationale:* Defined behavior after timeout.

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4) ⌋ (RS\_BRF\_01728, RS\_BRF\_01600)

*Type:* Valid

*Dependencies:* --

⌋ (RS\_BRF\_01728)

*Supporting Material:* [\[SAE J1939-21\]](#page-32-4)

TP.DT.

*Dependencies:* [\[SRS\\_J1939\\_00022\],](#page-14-0) [\[SRS\\_J1939\\_00047\]](#page-15-0)

<span id="page-18-0"></span>**5.3 Non-Functional Requirements (Qualities)**

**be based on SAE J1939 specifications**

**protocol timeout**

*Type:* Valid

⌈

⌈

19 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

reassembling of large PDUs. For this task, it shall have interfaces to the

that is independent from its internal communication configuration and implementation. The only exception shall be the cancellation API which is

<span id="page-19-0"></span>**5.3.2 [SRS\_J1939\_00041] The J1939 Transport Layer module shall implement transport protocol functionalities in the layered software architecture**

*Description:* The J1939 Transport Layer module shall handle segmentation and

PDU Router and the CAN Interface.

**5.3.3 [SRS\_J1939\_00042] The J1939 Transport Layer interface shall be** 

*Description:* The J1939 Transport Layer module shall offer the PDU Router an interface

*Rationale:* Layered Software Architecture. Information hiding. Common interface for all

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

⌋ (RS\_BRF\_01728)

*Dependencies:* [\[SRS\\_J1939\\_00048\]](#page-16-1)

<span id="page-19-1"></span>⌋ (RS\_BRF\_01728)

*Rationale:* Interfaces and interaction

**independent of its internal configuration**

configurable.

applications

20 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

Generic NM Interface

I/O Drivers

I/O HW Abstraction Complex Drivers

<span id="page-20-0"></span>**6 Requirements for the SAE J1939 Request Manager**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR J1939 Request Manager, which implements the request management protocol defined by [\[SAE J1939-21\]](#page-32-4) using the Request, the Request2, and the

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the J1939 Request Manager is

RTE

**Application Layer**

<span id="page-20-1"></span>**6.1 Functional Overview**

Acknowledgement PG.

situated.

21 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**Figure 2: Position of the J1939Rm in the AUTOSAR architecture**

J1939 NM J1939

J1939 TP

CAN State Manager

CAN TP

AUTOSAR COM

Microcontroller Drivers

Onboard Dev. Abstraction

Request Manager

COM Manag er

PDU Router

**Communication Services**

**Microcontroller (µC)**

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

> DCM Diagnostic Com. Manager

<span id="page-21-0"></span>**6.2 Functional Requirements**

<span id="page-21-2"></span>**6.2.1.1 [SRS\_J1939\_00005] The local addresses of the ECU shall be** 

*Rationale:* The ECU needs to be able to support more than one function.

**6.2.1.2 [SRS\_J1939\_00007] The queue size for transmitted PGs shall be** 

*Description:* The size of the queues for the transmitted PGs Request and

**6.2.1.3 [SRS\_J1939\_00008] Requestable PGNs shall be configurable**

which a request shall be accepted.

depends on the use case.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Use Case:* Adaptation to actual use case.

*Use Case:* Adaptation to actual use case.

*Rationale:* The number of outgoing Request or Acknowledgement PGs strongly

*Description:* The J1939 Request Manager shall support configuration of the PGNs for

*Rationale:* The set of PGNs that need to be requested is strongly use case dependent.

Acknowledgment shall be configurable separately.

*Use Case:* An engine ECU might also control the retarder.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Description:* The addresses which are accepted by the J1939 Request Manager when

of transmitted messages shall be configurable.

used as destination address of received messages or as source addresses

<span id="page-21-1"></span>**6.2.1 Configuration**

⌈

⌈

⌈

**configurable**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_BRF\_01592, RS\_BRF\_01736)

**configurable**

*Type:* valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

⌋ (RS\_BRF\_01592)

<span id="page-21-3"></span>⌋ (RS\_BRF\_01592)

22 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-22-2"></span>**6.2.1.4 [SRS\_J1939\_00009] The upper layers using J1939 Request Manager** 

*Description:* The J1939 Request Manager shall be able to configure used APIs and

*Rationale:* The J1939 Request Manager needs to support requests for

are also use case dependent.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**incoming requests to configured destinations**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-22-1"></span>⌋ (RS\_BRF\_01592, RS\_BRF\_01096, RS\_BRF\_01136, SRS\_BSW\_00101)

**6.2.3.1 [SRS\_J1939\_00014] The J1939 Request Manager shall forward** 

modules configured for that PGN.

*Use Case:* Dispatching of received requests to the correct destination module. *Dependencies:* Configuration of request destinations, see [\[SRS\\_J1939\\_00005\],](#page-21-2)

**interface for module initialization**

*Use Case:* The J1939 Network Management module and J1939 Diagnostic

**6.2.2.1 [SRS\_J1939\_00012] The J1939 Request Manager shall provide an** 

*Description:* The J1939 Request Manager shall provide and implement an interface for

initialization of all states and all global variables of the module.

callbacks/callouts for arbitrary upper layer modules.

AddressClaimed, diagnostic messages, and application messages. Not all

supported by J1939 Diagnostic Communication Manager or the application

upper layer modules need all features of J1939 Request Manager.

Communication Manager will not always be present, and the PGNs

**services shall be configurable**

*Type:* Valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

**6.2.3 Normal Operation**

*Type:* valid

⌋ (RS\_BRF\_01592)

*Rationale:* Request handling

*Rationale:* Basic functionality *Use Case:* ECU initialization

<span id="page-22-0"></span>⌋ (RS\_BRF\_01592)

**6.2.2 Initialization**

⌈

⌈

⌈

23 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

[\[SRS\\_J1939\\_00008\],](#page-21-3) and [\[SRS\\_J1939\\_00009\]](#page-22-2)

*Description:* The J1939 Request Manager shall filter incoming Request and Request2

PGs (destination address, PGN) and call the request indication of the

(acknowledged address, PGN) and call the acknowledgement indication of

transmission of requests for arbitrary PGNS from a configured set of source

transmission of acknowledgements for arbitrary PGNS from a configured set

**6.2.3.2 [SRS\_J1939\_00015] The J1939 Request Manager shall forward incoming acknowledgements to configured destinations**

*Description:* The J1939 Request Manager shall filter incoming Acknowledgement PGs

*Dependencies:* Configuration of acknowledgement destinations, see [\[SRS\\_J1939\\_00005\],](#page-21-2) [\[SRS\\_J1939\\_00008\],](#page-21-3) and [\[SRS\\_J1939\\_00009\]](#page-22-2)

*Description:* The J1939 Request Manager shall provide and implement an interface for

addresses to arbitrary destination addresses.

[\[SRS\\_J1939\\_00005\]](#page-21-2) and [\[SRS\\_J1939\\_00009\]](#page-22-2)

*Description:* The J1939 Request Manager shall provide and implement an interface for

*Dependencies:* Configuration of source addresses and acknowledgement functionality, see [\[SRS\\_J1939\\_00005\]](#page-21-2) and [\[SRS\\_J1939\\_00009\]](#page-22-2)

of source addresses for arbitrary acknowledged addresses.

*Dependencies:* Configuration of source addresses and request functionality, see

**6.2.3.4 [SRS\_J1939\_00017] The J1939 Request Manager shall provide an interface for transmission of acknowledgement messages**

the modules configured for that PGN.

*Use Case:* Dispatching of received acknowledgements to the correct destination

**6.2.3.3 [SRS\_J1939\_00016] The J1939 Request Manager shall provide an** 

⌈

⌈

⌈

*Type:* valid

⌋ (RS\_BRF\_01592)

*Type:* valid

*Type:* valid

*Rationale:* Request handling

⌋ (RS\_BRF\_01592, RS\_BRF\_01056)

*Use Case:* Transmission of requests

*Rationale:* Acknowledgement handling

⌋ (RS\_BRF\_01592, RS\_BRF\_01056)

*Use Case:* Transmission of acknowledgements

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Rationale:* Acknowledgement handling

module.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**interface for transmission of request messages**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

24 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**6.2.3.5 [SRS\_J1939\_00026] The J1939 Request Manager shall support timeout** 

*Description:* The J1939 Request Manager shall be configurable to supervise timeout of

*Dependencies:* Configuration of timeout supervision functionality, see [\[SRS\\_J1939\\_00009\]](#page-22-2)

**6.2.3.6 [SRS\_J1939\_00050] The J1939 Request Manager shall route incoming** 

*Description:* The J1939 Request Manager shall be able to forward received requests and

*Use Case:* When a gateway routes J1939 messages, a request for such a message

**6.2.4.1 [SRS\_J1939\_00013] The J1939 Request Manager shall provide an** 

de-initialization of the module.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Description:* The J1939 Request Manager shall provide and implement an interface for

acknowledgement is visible to the originator of the request.

**requests and acknowledgements to connected channels**

*Use Case:* Monitor timeout of the response to a transmitted request message.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Rationale:* Request and acknowledgement routing

**interface for module shutdown**

*Use Case:* ECU shutdown, ECU degradation

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

outgoing requests. The timeout shall be stopped when a suitable

acknowledgement was received, when the requested PGN was received by COM, or when a dedicated interface of the J1939 Request Manager is called. When not stopped, a configurable callback function shall be invoked.

acknowledgements to connected channels, such that a request for a node that is connected to another channel can be correctly processed, and the

must also be routed, as well as an acknowledgement to that request.

**supervision for outgoing requests**

⌈

⌈

⌈

*Type:* Valid

*Type:* Valid

*Dependencies:* --

<span id="page-24-0"></span>**6.2.4 Shutdown Operation**

*Type:* valid

*Dependencies:* --

*Rationale:* Basic functionality

⌋ (RS\_BRF\_01592, RS\_BRF\_01096)

⌋ (RS\_BRF\_01592, RS\_BRF\_01600)

*Rationale:* Request handling

⌋ (RS\_BRF\_01592, RS\_BRF\_01600)

25 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

Generic NM Interface

I/O Drivers

I/O HW Abstraction Complex Drivers

<span id="page-25-0"></span>**7 Requirements for the SAE J1939 Network Management**

This chapter describes the requirements that shall be fulfilled by the AUTOSAR J1939 Network Management, which implements the request management protocol

The following pictures show the parts of the complete AUTOSAR system and in particular the Communication Services in which the J1939 Network Management

RTE

**Application Layer**

<span id="page-25-1"></span>**7.1 Functional Overview**

defined by [\[SAE J1939-81\].](#page-32-5)

module is situated.

26 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**Figure 3: Position of the J1939Nm in the AUTOSAR architecture**

J1939 NM J1939

J1939 TP

CAN State Manager

CAN TP

AUTOSAR COM

Microcontroller Drivers

Onboard Dev. Abstraction

Request Manager

COM Manag er

PDU Router

**Communication Services**

**Microcontroller (µC)**

Communication Drivers

COM HW Abstraction

Communication Services

Memory Drivers

Memory HW Abstraction

> DCM Diagnostic Com. Manager

<span id="page-26-0"></span>**7.2 Functional Requirements**

**7.2.1.1 [SRS\_J1939\_00027] The channels on which the J1939 Network Management module is active shall be configurable**

*Description:* The channels on which the J1939 Network Management module performs

address claiming shall be configurable.

**7.2.1.2 [SRS\_J1939\_00028] The local addresses of the ECU shall be** 

module shall be configurable. *Rationale:* The ECU needs to be able to support more than one function.

*Use Case:* An engine ECU might also control the retarder.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

*Rationale:* NAMEs must be unique for each network. *Use Case:* An engine ECU might also control the retarder.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**address shall be configurable**

*Description:* The addresses which are claimed by the J1939 Network Management

**7.2.1.3 [SRS\_J1939\_00029] The NAMEs used for claiming of each configured** 

*Description:* For each address that is configured to be claimed a separate NAME is

required. All fields of the NAME shall be configurable.

*Rationale:* Address claiming is not required for all channels. *Use Case:* Gateway ECU with J1939 and proprietary channels.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

<span id="page-26-1"></span>**7.2.1 Configuration**

*Type:* valid

*Dependencies:* --

**configurable**

*Type:* Valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

⌋ (RS\_BRF\_01736)

⌋ (RS\_BRF\_01736)

⌋ (RS\_BRF\_01736)

⌈

⌈

⌈

27 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**7.2.2.1 [SRS\_J1939\_00030] The J1939 Network Management module shall** 

*Description:* The J1939 Network Management module shall provide and implement an

interface for initialization of all states and all global variables of the module.

Management module shall perform an initial address claim at startup.

Management module shall answer with an AddressClaimed or with a CannotClaimAddress PG, depending on the relative priority of the NAMEs.

network setup, or because one of the ECUs chooses its address at runtime.

**provide an interface for module initialization**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**perform an initial address claim at startup**

networks.

*Use Case:* Startup behavior of fully J1939 compliant ECUs.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

communication states.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**correctly to contending address claims**

<span id="page-27-1"></span>⌋ (RS\_BRF\_01736, RS\_BRF\_01096, RS\_BRF\_01136, SRS\_BSW\_00101)

**7.2.3.1 [SRS\_J1939\_00033] The J1939 Network Management module shall** 

*Description:* For configured channels and ECU addresses, the J1939 Network

*Rationale:* Address claim is required before communication is allowed on J1939

**7.2.3.2 [SRS\_J1939\_00034] The J1939 Network Management module shall react** 

*Rationale:* Duplicate addresses in the initial network setup shall not lead to undefined

*Use Case:* Two ECUs might claim the same addresses, either because of an invalid

*Description:* When a contending address claim is received, the J1939 Network

<span id="page-27-0"></span>**7.2.2 Initialization**

*Type:* valid

*Dependencies:* --

**7.2.3 Normal Operation**

*Type:* valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

⌋ (RS\_BRF\_01736)

⌋ (RS\_BRF\_01736)

*Rationale:* Basic functionality *Use Case:* ECU initialization

⌈

⌈

⌈

28 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

Management module shall answer by transmission of AddressClaimed or

of its configured addresses when the address claim succeeded, and stop communication when the address was lost due to a contending address

**7.2.3.3 [SRS\_J1939\_00035] The J1939 Network Management module shall react** 

*Description:* When a request for the AddressClaimed PG arrives, the J1939 Network

*Use Case:* A tester sends a request for AddressClaimed to the whole network, or an

**7.2.3.4 [SRS\_J1939\_00036] The J1939 Network Management module shall only** 

*Description:* The J1939 Network Management module shall start communication for one

*Rationale:* A J1939 ECU may only use its address for communication after this was

*Use Case:* Correct start-up behavior of a J1939 ECU, and correct reaction to

**7.2.3.5 [SRS\_J1939\_00037] The J1939 Network Management module shall** 

*Description:* The J1939 Network Management module shall delay communication for

*Rationale:* The start-up delay may be skipped for single address CAs with addresses in

250ms to wait for contending address claims. This delay shall be

**allow communication after a successful address claim**

CannotClaimAddress PGs for all configured addresses.

ECU wants to check whether it desired address is available.

**to requests for the AddressClaimed PG**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

successfully claimed.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**delay communication after initial address claim**

the ranges 0..127 and 248..253.

configurable.

*Use Case:* Correct start-up behavior of J1939 ECUs.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

contending address claims.

*Rationale:* Correct answer to Request PG.

claim.

⌈

⌈

⌈

*Type:* valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

*Type:* valid

*Dependencies:* --

⌋ (RS\_BRF\_01736)

⌋ (RS\_BRF\_01736)

⌋ (RS\_BRF\_01736, RS\_BRF\_01592)

29 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

**7.2.3.6 [SRS\_J1939\_00051] The J1939 Network Management module shall** 

*Description:* The J1939 Network Management module shall be able to forward received

*Use Case:* When a gateway routes J1939 messages, the addresses used by these messages must be known on all involved channels.

**7.2.4.1 [SRS\_J1939\_00031] The J1939 Network Management module shall** 

**7.2.5.1 [SRS\_J1939\_00032] The J1939 Network Management module shall report a failed address claim to the Diagnostic Event Manager**

*Description:* The J1939 Network Management module shall report to the Diagnostic

*Rationale:* Loss of address is critical, because some functionality will then not be

*Use Case:* Due to invalid network setup, it can happen that one of the configured

addresses cannot be claimed.

Event Manager (DEM) when the address claim for one of the configured

*Description:* The J1939 Network Management module shall provide and implement an interface for de-initialization of the module.

address claims to connected channels, such that the addresses of nodes that are involved in message routing become visible on all relevant channels.

**route received address claims to connected channels**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

**provide an interface for module shutdown**

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

addresses fails.

*Supporting Material:* Concept 579 "Support for Heavy Duty Vehicles"

available.

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

**7.2.4 Shutdown Operation**

*Type:* valid

*Dependencies:* --

**7.2.5 Fault Operation**

*Type:* valid

*Dependencies:* --

⌋ (RS\_BRF\_01736)

*Rationale:* Basic functionality

<span id="page-29-1"></span>⌋ (RS\_BRF\_01736, RS\_BRF\_01096)

*Use Case:* ECU shutdown, ECU degradation

*Rationale:* Address claim routing

<span id="page-29-0"></span>⌋ (RS\_BRF\_01592, RS\_BRF\_01600)

30 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

SRS\_J1939\_00002, SRS\_J1939\_00004

SRS\_J1939\_00002, SRS\_J1939\_00004, SRS\_J1939\_00016, SRS\_J1939\_00017,

SRS\_J1939\_00010, SRS\_J1939\_00011, SRS\_J1939\_00012, SRS\_J1939\_00013, SRS\_J1939\_00030, SRS\_J1939\_00031,

SRS\_J1939\_00010, SRS\_J1939\_00012,

SRS\_J1939\_00005, SRS\_J1939\_00007, SRS\_J1939\_00008, SRS\_J1939\_00009, SRS\_J1939\_00012, SRS\_J1939\_00013, SRS\_J1939\_00014, SRS\_J1939\_00015, SRS\_J1939\_00016, SRS\_J1939\_00017, SRS\_J1939\_00026, SRS\_J1939\_00035, SRS\_J1939\_00050, SRS\_J1939\_00051

SRS\_J1939\_00022, SRS\_J1939\_00026, SRS\_J1939\_00045, SRS\_J1939\_00050,

SRS\_J1939\_00001, SRS\_J1939\_00002, SRS\_J1939\_00003, SRS\_J1939\_00004, SRS\_J1939\_00006, SRS\_J1939\_00010, SRS\_J1939\_00011, SRS\_J1939\_00018, SRS\_J1939\_00019, SRS\_J1939\_00020, SRS\_J1939\_00021, SRS\_J1939\_00022, SRS\_J1939\_00023, SRS\_J1939\_00024, SRS\_J1939\_00025, SRS\_J1939\_00038, SRS\_J1939\_00039, SRS\_J1939\_00040, SRS\_J1939\_00041, SRS\_J1939\_00042, SRS\_J1939\_00043, SRS\_J1939\_00044, SRS\_J1939\_00045, SRS\_J1939\_00046, SRS\_J1939\_00047, SRS\_J1939\_00048

SRS\_J1939\_00005, SRS\_J1939\_00027, SRS\_J1939\_00028, SRS\_J1939\_00029, SRS\_J1939\_00030, SRS\_J1939\_00031,

SRS\_J1939\_00021

SRS\_J1939\_00038

SRS\_J1939\_00030

SRS\_J1939\_00049

SRS\_J1939\_00051

SRS\_J1939\_00048

<span id="page-30-0"></span>**8 Requirements Traceability**

RS\_BRF\_01024 AUTOSAR shall provide

symbols

RS\_BRF\_01056 AUTOSAR BSW modules shall provide

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01136 AUTOSAR shall support

RS\_BRF\_01552 AUTOSAR

RS\_BRF\_01592 AUTOSAR

RS\_BRF\_01600 AUTOSAR

RS\_BRF\_01640 AUTOSAR

RS\_BRF\_01728 AUTOSAR

RS\_BRF\_01736 AUTOSAR

naming rules for public

standardized interfaces

start-up and shutdown of

variants of configured BSW data resolved after

communication shall

independent functionality from bus dependent

communication shall offer data transfer on user request, time based, and

requested via the underlying bus

communication shall support time-out handling

communication shall support transmit and receive cancelation

communication shall support J1939 transport

communication shall support dynamic

protocol

system start-up

separate bus

functionality

**Requirement Description Satisfied by**

31 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

SRS\_J1939\_00032, SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035, SRS\_J1939\_00036, SRS\_J1939\_00037

SRS\_J1939\_00010, SRS\_J1939\_00012,

SRS\_J1939\_00030

allocation of addresses as requested by J1939 network management

Module shall be able to initialize variables and hardware in a separate initialization function

SRS\_BSW\_00101 The Basic Software

32 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -

<span id="page-32-0"></span>**9 References**

<span id="page-32-1"></span>**9.1 Deliverables of AUTOSAR** 

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-32-4"></span>[SAE J1939-21], Data Link Layer

<span id="page-32-5"></span>[SAE J1939-81], Network Management

[SAE J1939-73], Application layer – Diagnostics

<span id="page-32-3"></span>**9.2.1 SAE**

AUTOSAR\_SWS\_SAEJ1939TransportLayer.pdf

AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf

AUTOSAR\_SWS\_SAEJ1939NetworkManagement.pdf

**[TPS\_STDT\_0078]** Software Standardization Template

<span id="page-32-2"></span>AUTOSAR\_TPS\_StandardizationTemplate.pdf

**9.2 Related standard and norms**

**[J1939Tp]** Specification of a Transport Layer for SAE J1939

**[J1939Rm]** Specification of a Request Manager for SAE J1939

**[J1939Nm]** Specification of Network Management for SAE J1939

**[SRSGeneral]** General Requirements on Basic Software Modules

33 of 33 Document ID 613: AUTOSAR\_SRS\_SAEJ1939 - AUTOSAR confidential -