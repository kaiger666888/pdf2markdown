Vehicle-2-X Communication

• No content changes

• Initial release

**Document Title** Requirements on Chinese

**Document Change History**

1 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 989

Communication

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Communication

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 General](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[CP\\_SRS\\_CnV2X\\_00100\] The implementation of Chinese V2X](#page-10-2)

[4.2.2 Position and Time](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[CP\\_SRS\\_CnV2X\\_00201\] The Chinese V2X communication shall](#page-10-4)

[\[CP\\_SRS\\_CnV2X\\_00202\] The Chinese V2X communication's ref-](#page-11-0)

[\[CP\\_SRS\\_CnV2X\\_00203\] The Chinese V2X communication shall](#page-11-1)

[\[CP\\_SRS\\_CnV2X\\_00204\] The Chinese V2X communication's ve-](#page-11-2)

[4.2.3 Access Layer](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [\[CP\\_SRS\\_CnV2X\\_00301\] The Access layer of Chinese V2X Com-](#page-12-1)

[\[CP\\_SRS\\_CnV2X\\_00302\] The Access layer of Chinese V2X Com-](#page-12-2)

[\[CP\\_SRS\\_CnV2X\\_00303\] The access layer of Chinese V2X Com-](#page-12-3)

[4.2.4 Network Layer](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[CP\\_SRS\\_CnV2X\\_00401\] The network layer of Chinese V2X com-](#page-13-1)

[\[CP\\_SRS\\_CnV2X\\_00402\] The network layer of Chinese V2X com-](#page-13-2)

3 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

[communication shall follow technical requirements](#page-10-2)

[given by CCSA and NTCAS](#page-10-2) . . . . . . . . . . . . . . . 11

[use UTC time as the reference clock](#page-10-4) . . . . . . . . . . 11

[erence clock shall meet accuracy requirements](#page-11-0) . . . . 12

[ordinate](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[hicle position shall meet accuracy requirements](#page-11-2) . . . 12

[of Air Interface for LTE-based Vehicular Communication1](#page-12-1)3

[chronization source for direct communication](#page-12-2) . . . . . 13

[gestion control related parameters to Network layer](#page-12-3) . . 13

[layer protocol of LTE-based vehicular communication](#page-13-1) . 14

[ID and Destination Layer-2 ID](#page-13-2) . . . . . . . . . . . . . . 14

[use GCJ-02 coordinate system as the reference co-](#page-11-1)

[munication shall be compliant to CCSA specification](#page-12-1)

[munication shall use GNSS as the preferred syn-](#page-12-2)

[munication shall support the ability to provide con-](#page-12-3)

[munication shall support a CCSA compliant Network](#page-13-1)

[munication shall Select and maintain Source Layer-2](#page-13-2)

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

Communication

[\[CP\\_SRS\\_CnV2X\\_00403\] The network layer of Chinese V2X](#page-13-3)

[\[CP\\_SRS\\_CnV2X\\_00404\] The network layer of Chinese V2X com-](#page-14-0)

[4.2.5 Message Layer](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [\[CP\\_SRS\\_CnV2X\\_00501\] BSM basic service of Chinese V2X](#page-14-2)

[\[CP\\_SRS\\_CnV2X\\_00502\] The message layer of Chinese V2X](#page-14-3)

[\[CP\\_SRS\\_CnV2X\\_00503\] The message layer of Chinese V2X](#page-15-0)

[\[CP\\_SRS\\_CnV2X\\_00504\] The message layer of Chinese V2X](#page-15-1)

[\[CP\\_SRS\\_CnV2X\\_00505\] The message layer of Chinese V2X](#page-15-2)

[\[CP\\_SRS\\_CnV2X\\_00506\] The message layer of Chinese V2X](#page-15-3)

[\[CP\\_SRS\\_CnV2X\\_00507\] The message layer of Chinese V2X](#page-16-0)

[\[CP\\_SRS\\_CnV2X\\_00508\] The message layer of Chinese V2X](#page-16-1)

[\[CP\\_SRS\\_CnV2X\\_00509\] The message layer of Chinese V2X](#page-16-2)

[\[CP\\_SRS\\_CnV2X\\_00510\] The message layer of Chinese V2X](#page-17-0)

[\[CP\\_SRS\\_CnV2X\\_00511\] The message layer of Chinese V2X](#page-17-1)

[4.2.6 Security](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [\[CP\\_SRS\\_CnV2X\\_00601\] Digital certificate and secure protocol](#page-17-3)

[\[CP\\_SRS\\_CnV2X\\_00602\] The Chinese V2X communication shall](#page-18-0)

4 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

[communication shall provide the mapping between](#page-13-3)

[munication shall provide CBR or Max data rate to](#page-14-0)

[message layer shall be compliant to CCSA Specifi](#page-14-2)[cation of Message layer of LTE-based vehicular com-](#page-14-2)

[communication shall meet the minimum criteria for](#page-14-3)

[communication shall support priority setting for dif-](#page-15-1)

[communication shall support Frequency manage-](#page-15-2)

[communication shall generate and send path histo-](#page-15-3)

[communication shall manage BSM transmission in](#page-16-0)

[packet priority and PPPP](#page-13-3) . . . . . . . . . . . . . . . . 14

[message Layer](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15

[munication](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[data transmission when sending BSM messages](#page-14-3) . . . 15

[communication shall support critical BSM messages](#page-15-0) . 16

[ferent types of BSMs](#page-15-1) . . . . . . . . . . . . . . . . . . . 16

[ment for regular BSM](#page-15-2) . . . . . . . . . . . . . . . . . . 16

[ries in BSMs](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . 16

[such a way that no outdated BSM will be transmitted](#page-16-0) . 17

[communication shall support receiving RSI messages](#page-16-1) 17

[communication shall support receiving RSM messages](#page-16-2) 17

[communication shall support receiving SPAT messages](#page-17-0)18

[communication shall support receiving MAP messages](#page-17-1) 18

[tem for LTE-based Vehicular Communication](#page-17-3) . . . . . 18

[for each BSMs and attach it to the BSM](#page-18-0) . . . . . . . . 19

[data unit shall be compliant with CCSA Technical Re](#page-17-3)[quirement of Security Certificate Management Sys-](#page-17-3)

[use SM2 elliptic curve public key algorithm and SM3](#page-18-0) [cryptographic hash algorithm to generate a signature](#page-18-0)

Communication

[\[CP\\_SRS\\_CnV2X\\_00603\] The Chinese V2X Communication shall](#page-18-1)

[\[CP\\_SRS\\_CnV2X\\_00604\] The Chinese V2X communication shall](#page-18-2)

[\[CP\\_SRS\\_CnV2X\\_00605\] The Chinese V2X communication shall](#page-19-0)

[\[CP\\_SRS\\_CnV2X\\_00606\] The Chinese V2X communication shall](#page-19-1)

[4.3 Non-Functional Requirements \(Qualities\)](#page-19-2) . . . . . . . . . . . . . . . . . . 20

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-21-0) 22

[A Not applicable requirements](#page-22-0) 23

[B Change history of AUTOSAR traceable items](#page-23-0) 24

5 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

[lease R23-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.1.1 Added Requirements in R23-11](#page-23-2) . . . . . . . . . . . . . . . . . 24 [B.1.2 Changed Requirements in R23-11](#page-23-3) . . . . . . . . . . . . . . . . 24 [B.1.3 Deleted Requirements in R23-11](#page-23-4) . . . . . . . . . . . . . . . . . 24

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-23-1)

[attach a certificate or certificate digest to every BSM](#page-18-1)

[randomize the identifiers related to BSM to in order](#page-19-0)

[change pseudonym certificates in order to support](#page-19-1)

[and shall not attach CA certificate of certificate chain](#page-18-1) . 19

[not transmit BSMs when it has no valid certificates](#page-18-2) . . 19

[to support privacy](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20

[privacy](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

Communication

<span id="page-5-0"></span>**1 Scope of Document**

communication.

This document specifies requirements on Chinese Vehicle-2-X communication. It shall be used as a basis for each requirements documents inside the Chinese Vehicle-2-X

6 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

Communication

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

7 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

force of these words.

the specification.

different course.

this label.

Communication

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

provides.)

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialization

the following headlines (where applicable):

Communication

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

AID Application Identifier BSM Basic Safety Message CBR Channel Busy Ratio

LTE Long Term Evolution LTE-V2X LTE Vehicle to Everything

PKI Public Key Infrastructure PPPP ProSe Per-Packet Priority RSI Road Side Information RSM Road Side Message RSU Road Side Unit

OBU On Board Unit

PH Path History

UE User Equipment

CR Channel Occupancy Ratio

DSMP Dedicated Short Message Protocol

GNSS Global Navigation Satellite System

SPAT Signal Phase and Timing Message

UTC Universal Time Coordinated V2I Vehicle to Infrastructure V2N Vehicle to Network V2P Vehicle to Pedestrian V2V Vehicle to Vehicle V2X Vehicle to Everything

The glossary below includes acronyms and abbreviations relevant to Chinese V2X

GCJ-02 A coordinated system formulated by Ministry of Natural Re-

PC5 The reference point between the UEs (User equipment) used for

**Table 3.1: Acronyms and Abbreviations**

9 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

rect Communication for V2X Service

sources of the People's Republic of China

control and user plane for ProSe (Proximity-based Services) Di-

communication that are not included in the AUTOSAR Glossary [\[2\]](#page-21-2).

CCSA China Communications Standards Association

Communication

<span id="page-9-0"></span>**4 Requirements Specification**

• 4.2.1 General

• 4.2.6 Security

• 4.2.1 General

• 4.2.6 Security

tainment services.

tity.

• 4.2.3 Access Layer

<span id="page-9-1"></span>**4.1 Functional Overview**

more standards, mainly contributed by CCSA [\[4\]](#page-21-4).

the receiver and transmitter during communication.

listed in:

• 4.2.2 Position and Time

• 4.2.4 Network layer

• 4.2.5 Message Layer

This document describes all requirements driving the work to define the whole concept of Chinese Vehicle-2-X communication. It divides into two parts. Functional require-

Functional requirements of concept part 2 for CnV2xSec, CnV2xMgt, CV2x driver are

China adopts C-V2X (cellular based V2X) technology to implement intelligent connected vehicles and intelligent transportation system, enable vehicle-to-vehicle (V2V), vehicle-to-infrastructure (V2I), vehicle-to-network (V2N), and vehicle-to-pedestrian (V2P) applications, and improve road safety, traffic efficiency, and information enter-

The LTE V2X-based wireless communications system framework is specified in [\[3\]](#page-21-3), functional entities and interfaces are defined. The UE entity includes two main types: an on-board unit (OBU) and a roadside unit (RSU). The layered protocol stack consists of the access layer, network layer, and message layer. Each layer is defined by one or

The access layer supports the PC5 mode 3 and mode 4. The PC5 interface uses the GNSS as the optimal synchronization source to ensure time synchronization between

The network layer consists of the data entity and management entity. The data entity mainly includes an adaptation layer and a dedicated short message protocol layer (DSMP). The adaptation layer provide transmission adaptation function between access layer and DSMP. The management entity is used for system configuration and maintain, transmitting management data flows between devices through the data en-

10 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

ments of concept part 1 for CnV2xMsg and CnV2xNet are listed in:

Communication

The message layer connects to the network layer and supports specific user applications. The message layer supports various types of V2X messages, including message

<span id="page-10-2"></span>**[CP\_SRS\_CnV2X\_00100]**{DRAFT} **The implementation of Chinese V2X communi-**

*Description:* The AUTOSAR modules implementing the Chinese V2X communication shall follow technical requirements given by CCSA and NTCAS

<span id="page-10-4"></span>**[CP\_SRS\_CnV2X\_00201]**{DRAFT} **The Chinese V2X communication shall use**

*Description:* The Chinese V2X communication shall use UTC time as the reference clock.

11 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

The Chinese V2X communication uses clock synchronized to UTC to support position and time estimation, message sending and receiving and safety

*Rationale:* Requirements of CCSA technical specification and NTCAS Basic System Profile ease the implementation of day-1 scenarios

**cation shall follow technical requirements given by CCSA and NTCAS** d

sets defined on Day 1 use cases: BSM, RSM, RSI, SPAT and MAP.

<span id="page-10-0"></span>**4.2 Functional Requirements**

–

**UTC time as the reference clock** d

requirements.

See [\[5\]](#page-21-5)

<span id="page-10-1"></span>**4.2.1 General**

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

<span id="page-10-3"></span>**4.2.2 Position and Time**

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

Communication

<span id="page-11-0"></span>**[CP\_SRS\_CnV2X\_00202]**{DRAFT} **The Chinese V2X communication's reference**

*Description:* The Chinese V2X communication's reference clock shall be accurate to within

<span id="page-11-1"></span>**[CP\_SRS\_CnV2X\_00203]**{DRAFT} **The Chinese V2X communication shall use**

<span id="page-11-2"></span>**[CP\_SRS\_CnV2X\_00204]**{DRAFT} **The Chinese V2X communication's vehicle po-**

12 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

test measurements under Open Sky Test Conditions.

The vehicle position (Position Reference) reported in a BSM shall be a point (latitude, longitude and elevation) projected onto the surface of the roadway (road plane) with reference to the GCJ-02 coordinate system and its reference

The position of transmitting a BSM shall be accurate to within vPosAccuracy (1.5m) of the vehicle's actual 2-D horizontal Position Reference over 68% of

ellipsoid. This point is the center of the rectangle on the road plane.

vTimeAccuracy (1ms) of the UTC reference.

**GCJ-02 coordinate system as the reference coordinate** d

**clock shall meet accuracy requirements** d

See [\[5\]](#page-21-5)

See [\[5\]](#page-21-5)

**sition shall meet accuracy requirements** d

See [\[5\]](#page-21-5)

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

Communication

<span id="page-12-1"></span>**[CP\_SRS\_CnV2X\_00301]**{DRAFT} **The Access layer of Chinese V2X Communication shall be compliant to CCSA specification of Air Interface for LTE-based**

<span id="page-12-2"></span>**[CP\_SRS\_CnV2X\_00302]**{DRAFT} **The Access layer of Chinese V2X Communication shall use GNSS as the preferred synchronization source for direct commu-**

<span id="page-12-3"></span>**[CP\_SRS\_CnV2X\_00303]**{DRAFT} **The access layer of Chinese V2X Communication shall support the ability to provide congestion control related parameters to**

13 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

Access layer shall provide at least one of the following parameters to upper

• The current recommended value of Max data rate that meets the CR limit

synchronization sources according to [\[6\]](#page-21-6).

• The current measurement value of CBR;

use GNSS; If GNSS is unavailable, access layer shall select other

band 5905 MHz to 5925 MHz

The Access layer of Chinese V2X Communication shall be compliant to [\[6\]](#page-21-6) providing service for communicating with other OBU or RSU by using LTE-based Vehicular communication technology, operating in the frequency

If GNSS is available, the synchronization source for direct communication shall

<span id="page-12-0"></span>**4.2.3 Access Layer**

*Description:*

*Supporting Material:*

**nication** d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

**Network layer** d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

**Vehicular Communication** d

See [\[6\]](#page-21-6)

See [\[6\]](#page-21-6)

layers:

See [\[6\]](#page-21-6)

requirement.

Communication

<span id="page-13-1"></span>**[CP\_SRS\_CnV2X\_00401]**{DRAFT} **The network layer of Chinese V2X communication shall support a CCSA compliant Network layer protocol of LTE-based vehic-**

<span id="page-13-2"></span>**[CP\_SRS\_CnV2X\_00402]**{DRAFT} **The network layer of Chinese V2X communication shall Select and maintain Source Layer-2 ID and Destination Layer-2 ID**

<span id="page-13-3"></span>**[CP\_SRS\_CnV2X\_00403]**{DRAFT} **The network layer of Chinese V2X communica-**

14 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

When transmitting a packet, adaptation sub-layer shall map the packet priority to PPPP and indicate it to access layer; when receiving a packet, adaptation sub-layer shall map PPPP to packet priority and indication it to DSMP sub-layer.

**tion shall provide the mapping between packet priority and PPPP** d

*Description:* Network layer shall select and maintain 24-bit Source Layer-2 Id and

The Network Layer protocols of Chinese V2X communication, including Dedicated short message protocol and Adaptation Layer Protocol, shall be

<span id="page-13-0"></span>**4.2.4 Network Layer**

**ular communication** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

compliant to [\[4\]](#page-21-4).

Destination Layer-2 ID.

See [\[4\]](#page-21-4)

See [\[5\]](#page-21-5)

See [\[4\]](#page-21-4)

*Description:*

*Supporting Material:*

d

Communication

<span id="page-14-0"></span>**[CP\_SRS\_CnV2X\_00404]**{DRAFT} **The network layer of Chinese V2X communica-**

<span id="page-14-2"></span>**[CP\_SRS\_CnV2X\_00501]**{DRAFT} **BSM basic service of Chinese V2X message layer shall be compliant to CCSA Specification of Message layer of LTE-based**

<span id="page-14-3"></span>**[CP\_SRS\_CnV2X\_00502]**{DRAFT} **The message layer of Chinese V2X communication shall meet the minimum criteria for data transmission when sending BSM**

15 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

BSMs until the criteria are met.

If at any time the BSM basic service cannot formulate a BSM that meets the minimum transmission criteria, the BSM basic service shall stop transmitting

*Description:* The ChineseV2X Communication's BSM service shall be compliant to [\[7\]](#page-21-7).

*Description:* When received CBR or max data rate from lower layer, network layer shall

**tion shall provide CBR or Max data rate to message Layer** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

<span id="page-14-1"></span>**4.2.5 Message Layer**

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Supporting Material:*

**messages** d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

**vehicular communication** d

See [\[4\]](#page-21-4)

See [\[7\]](#page-21-7)

See [\[5\]](#page-21-5)

*Supporting Material:*

provide the parameters to message layer.

Communication

<span id="page-15-0"></span>**[CP\_SRS\_CnV2X\_00503]**{DRAFT} **The message layer of Chinese V2X communi-**

*Description:* The critical BSM shall be generated and sent once a critical event condition is

<span id="page-15-1"></span>**[CP\_SRS\_CnV2X\_00504]**{DRAFT} **The message layer of Chinese V2X communi-**

<span id="page-15-2"></span>**[CP\_SRS\_CnV2X\_00505]**{DRAFT} **The message layer of Chinese V2X communi-**

*Description:* The frequency management mechanism for regular BSM shall be compliant to

<span id="page-15-3"></span>**[CP\_SRS\_CnV2X\_00506]**{DRAFT} **The message layer of Chinese V2X communi-**

*Description:* The message layer of Chinese V2X communication shall generate and send

5

16 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

When sending a regular BSM message (without carrying critical flags),

Message layer shall set the Priority of the BSM to 112. When sending a critical BSM message (carrying critical flags), Message layer shall set the Priority of

**cation shall support priority setting for different types of BSMs** d

**cation shall support Frequency management for regular BSM** d

**cation shall generate and send path histories in BSMs** d

path histories in BSMs.

**cation shall support critical BSM messages** d

trigged.

See [\[5\]](#page-21-5)

the BSM to 208.

See [\[4\]](#page-21-4)

[\[5\]](#page-21-5)

See [\[5\]](#page-21-5)

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Rationale:* – *Dependencies:* –

*Supporting Material:*

Communication

4

<span id="page-16-0"></span>**[CP\_SRS\_CnV2X\_00507]**{DRAFT} **The message layer of Chinese V2X communication shall manage BSM transmission in such a way that no outdated BSM will**

<span id="page-16-1"></span>**[CP\_SRS\_CnV2X\_00508]**{DRAFT} **The message layer of Chinese V2X communi-**

*Rationale:* A RSI provides multiple Traffic Event information and traffic sign information,

<span id="page-16-2"></span>**[CP\_SRS\_CnV2X\_00509]**{DRAFT} **The message layer of Chinese V2X communi-**

*Rationale:* A RSM provides the basic safety status of multiple traffic participants, including RSUs, Vehicles, non-motor vehicles and pedestrians.

17 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

*Description:* The RSM message decoding and handling shall be compliant to [\[7\]](#page-21-7)

*Description:* The RSI message decoding and handling shall be compliant to [\[7\]](#page-21-7)

also contain RSU information.

*Description:* The message layer shall manage BSM transmission in such away, that no

outdated BSM will be transmitted.

*Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

**be transmitted** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

See [\[5\]](#page-21-5)

See [\[5\]](#page-21-5)

See [\[7\]](#page-21-7)

See [\[7\]](#page-21-7)

**cation shall support receiving RSI messages** d

**cation shall support receiving RSM messages** d

*Supporting Material:*

Communication

<span id="page-17-0"></span>**[CP\_SRS\_CnV2X\_00510]**{DRAFT} **The message layer of Chinese V2X communi-**

<span id="page-17-1"></span>**[CP\_SRS\_CnV2X\_00511]**{DRAFT} **The message layer of Chinese V2X communi-**

*Rationale:* A MAP provides a digital topological map, which defines the lane topology and

<span id="page-17-3"></span>**[CP\_SRS\_CnV2X\_00601]**{DRAFT} **Digital certificate and secure protocol data unit shall be compliant with CCSA Technical Requirement of Security Certificate Man-**

*Description:* The Chinese V2X communication's digital certificate and secured protocol data

18 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

**agement System for LTE-based Vehicular Communication** d

unit shall be compliant to [\[8\]](#page-21-8).

the allowed manoeuvres within an intersection area or a road segment.

*Description:* The MAP message decoding and handling shall be compliant to [\[7\]](#page-21-7)

A SPAT provides in real-time information about the operational states of the traffic light controller, the current signal state, the residual time of the state before changing to the next state, etc. SPAT is used in combination of MAP.

*Description:* The SPAT message decoding and handling shall be compliant to [\[7\]](#page-21-7)

**cation shall support receiving SPAT messages** d

See [\[7\]](#page-21-7)

See [\[7\]](#page-21-7)

See [\[8\]](#page-21-8)

**cation shall support receiving MAP messages** d

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00280\)](#page-20-1)*

<span id="page-17-2"></span>**4.2.6 Security**

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

*Supporting Material:*

*Supporting Material:*

Communication

<span id="page-18-0"></span>**[CP\_SRS\_CnV2X\_00602]**{DRAFT} **The Chinese V2X communication shall use SM2 elliptic curve public key algorithm and SM3 cryptographic hash algorithm**

<span id="page-18-1"></span>**[CP\_SRS\_CnV2X\_00603]**{DRAFT} **The Chinese V2X Communication shall attach a certificate or certificate digest to every BSM and shall not attach CA certificate**

> • The first BSM after the system start up or restart • The first BSM after the certificate has been changed

vMaxCertDigestInterval (450 ms)

• Critical BSMs that critical event flags are set

<span id="page-18-2"></span>**[CP\_SRS\_CnV2X\_00604]**{DRAFT} **The Chinese V2X communication shall not**

19 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

*Description:* according to [\[5\]](#page-21-5), When there is no pseudonym certificate that can pass the

consistency check, BSM message is not sent

The V2X-CN system shall attach a entire certificate in following conditions:

• The BSM that the time interval to the generation of a previous BSM with an attached certificate (not certificate digest) is greater than or equal to

The Chinese V2X communication shall use SM2 elliptic curve public key algorithm and SM3 cryptographic hash algorithm to generate a signature for

**to generate a signature for each BSMs and attach it to the BSM** d

each BSMs and attach it to the BSM.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

**of certificate chain** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

*Supporting Material:*

–

See [\[5\]](#page-21-5)

–

**transmit BSMs when it has no valid certificates** d

Communication

<span id="page-19-0"></span>**[CP\_SRS\_CnV2X\_00605]**{DRAFT} **The Chinese V2X communication shall ran-**

<span id="page-19-1"></span>**[CP\_SRS\_CnV2X\_00606]**{DRAFT} **The Chinese V2X communication shall change**

20 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

To preserve privacy, the V2X-CN System shall not use the same certificate for more than vCertChangeInterval (300 s)consecutive minutes, unless one or

• The System is separated by less than vCertChangeDistance (2.1 km)in absolute distance from the location at which the last certificate change

Source Layer-2 ID randomly when the security certificate changes.

**domize the identifiers related to BSM to in order to support privacy** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

–

**pseudonym certificates in order to support privacy** d

occurred.

–

more of the following exceptions:

<span id="page-19-2"></span>**4.3 Non-Functional Requirements (Qualities)**

• One or more Critical Event Flags are set.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00170\)](#page-20-2)*

*Description:* The Chinese V2X communication shall reinitialize Identifiers in BSM and

Communication

[\[CP\\_SRS\\_CnV2X\\_00601\]](#page-17-3) [\[CP\\_SRS\\_CnV2X\\_00602\]](#page-18-0) [\[CP\\_SRS\\_CnV2X\\_00603\]](#page-18-1) [\[CP\\_SRS\\_CnV2X\\_00604\]](#page-18-2) [\[CP\\_SRS\\_CnV2X\\_00605\]](#page-19-0) [\[CP\\_SRS\\_CnV2X\\_00606\]](#page-19-1)

[\[CP\\_SRS\\_CnV2X\\_00100\]](#page-10-2) [\[CP\\_SRS\\_CnV2X\\_00201\]](#page-10-4) [\[CP\\_SRS\\_CnV2X\\_00202\]](#page-11-0) [\[CP\\_SRS\\_CnV2X\\_00203\]](#page-11-1) [\[CP\\_SRS\\_CnV2X\\_00204\]](#page-11-2) [\[CP\\_SRS\\_CnV2X\\_00301\]](#page-12-1) [\[CP\\_SRS\\_CnV2X\\_00302\]](#page-12-2) [\[CP\\_SRS\\_CnV2X\\_00303\]](#page-12-3) [\[CP\\_SRS\\_CnV2X\\_00401\]](#page-13-1) [\[CP\\_SRS\\_CnV2X\\_00402\]](#page-13-2) [\[CP\\_SRS\\_CnV2X\\_00403\]](#page-13-3) [\[CP\\_SRS\\_CnV2X\\_00404\]](#page-14-0) [\[CP\\_SRS\\_CnV2X\\_00501\]](#page-14-2) [\[CP\\_SRS\\_CnV2X\\_00502\]](#page-14-3) [\[CP\\_SRS\\_CnV2X\\_00503\]](#page-15-0) [\[CP\\_SRS\\_CnV2X\\_00504\]](#page-15-1) [\[CP\\_SRS\\_CnV2X\\_00505\]](#page-15-2) [\[CP\\_SRS\\_CnV2X\\_00506\]](#page-15-3) [\[CP\\_SRS\\_CnV2X\\_00507\]](#page-16-0) [\[CP\\_SRS\\_CnV2X\\_00508\]](#page-16-1) [\[CP\\_SRS\\_CnV2X\\_00509\]](#page-16-2) [\[CP\\_SRS\\_CnV2X\\_00510\]](#page-17-0)

[\[CP\\_SRS\\_CnV2X\\_00511\]](#page-17-1)

<span id="page-20-0"></span>**5 Requirements Tracing**

<span id="page-20-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-20-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

access to ECU data and services

of these.

The following table references the features specified in [\[9\]](#page-21-9) and links to the fulfillments

**Table 5.1: RequirementsTracing**

21 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

Communication

<span id="page-21-0"></span>**6 References**

<span id="page-21-2"></span>[2] Glossary

munication

communication

communication

communication

<span id="page-21-1"></span>[1] Standardization Template

<http://www.ccsa.org.cn/>

<http://www.ccsa.org.cn/>

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

<http://www.ccsa.org.cn/>

munication based on LTE <http://www.ccsa.org.cn/>

<span id="page-21-9"></span>[9] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-21-3"></span>[3] YD/T 3400-2018:General Technical Requirements for LTE-based Vehicle Com-

<span id="page-21-4"></span>[4] YD/T 3707-2020:Technical requirements of network layer of LTE-based vehicular

<span id="page-21-5"></span>[5] GB/T:Technical requirements and test methods of vehicular communication sys-

<span id="page-21-6"></span>[6] YD/T 3340-2018:Air Interface Technical Requirements for LTE-based Vehicle

<span id="page-21-7"></span>[7] YD/T 3709-2020:Technical requirements of Message layer of LTE-based vehicular

<span id="page-21-8"></span>[8] YD/T 3594-2019:General technical requirements of Security for Vehicular Com-

22 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

tem based on LTE-V2X direct communication (Draft Edition:2022-04-01)

Communication

<span id="page-22-0"></span>**A Not applicable requirements**

23 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

Communication

<span id="page-23-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-23-2"></span>**B.1.1 Added Requirements in R23-11**

<span id="page-23-3"></span>**B.1.2 Changed Requirements in R23-11**

<span id="page-23-4"></span>**B.1.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-23-1"></span>**B.1 Traceable item history of this document according to**

24 of 24 Document ID 989: AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

Communication