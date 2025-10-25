• New requirement to support L-SDU

• Added concept for V2X Data Manager,

• Major rework of document references

• Changed Document Status from Final to

• Adding requirements for the C-Roads messages IVIM, SPATEM and MAPEM

V2X Remote Access Layer

**Document Title** Requirements on Vehicle-2-X

**Document Change History**

router

• No content changes

• No content changes

• Editorial changes

• Minor corrections

• Editorial changes

5

1 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

published

according BSP V1.3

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

**Document Identification No** 791

Communication

4

2 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

• Initial Release

AUTOSAR Release Management

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-7-0) 8

[2 Conventions to be used](#page-8-0) 9

[3 Acronyms and abbreviations](#page-9-0) 10

[4 Requirements Specification](#page-11-0) 12

[5 Requirements Tracing](#page-36-0) 37

[6 References](#page-37-0) 38

[A Change history of AUTOSAR traceable items](#page-38-0) 39

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-38-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-38-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-39-0)

4 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

[6.1 Related specification](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[lease R24-11](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.1.1 Added Requirements in R24-11](#page-38-2) . . . . . . . . . . . . . . . . . 39 [A.1.2 Changed Requirements in R24-11](#page-38-3) . . . . . . . . . . . . . . . . 39 [A.1.3 Deleted Requirements in R24-11](#page-38-4) . . . . . . . . . . . . . . . . . 39

[lease R23-11](#page-38-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [A.2.1 Added Requirements in R23-11](#page-38-6) . . . . . . . . . . . . . . . . . 39 [A.2.2 Changed Requirements in R23-11](#page-38-7) . . . . . . . . . . . . . . . . 39 [A.2.3 Deleted Requirements in R23-11](#page-38-8) . . . . . . . . . . . . . . . . . 39

[lease R22-11](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [A.3.1 Added Requirements in R22-11](#page-39-1) . . . . . . . . . . . . . . . . . 40 [A.3.2 Changed Requirements in R22-11](#page-39-2) . . . . . . . . . . . . . . . . 40

[4.1 Functional Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Functional Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 European ETSI](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.1 General](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.2 Security](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.3 Position and Timing](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [4.2.1.4 System behavior](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [4.2.1.5 Access Layer](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2.1.6 Network and Transport Layer](#page-20-0) . . . . . . . . . . . . . . 21 [4.2.1.7 Facility Layer](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.1.8 Management specifications](#page-26-0) . . . . . . . . . . . . . . . 27 [4.2.2 Remote Access Layer](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.2.3 V2X Data Manager](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.2.4 V2X GeoNetworking](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.3 Non-Functional Requirements \(Qualities\)](#page-35-0) . . . . . . . . . . . . . . . . . . 36

[2.1 Document Conventions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Requirements structure](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A.3.3 Deleted Requirements in R22-11](#page-39-3) . . . . . . . . . . . . . . . . . 40 [A.3.4 Added Constraints in R22-11](#page-39-4) . . . . . . . . . . . . . . . . . . . 40 [A.3.5 Changed Constraints in R22-11](#page-40-0) . . . . . . . . . . . . . . . . . 41 [A.3.6 Deleted Constraints in R22-11](#page-40-1) . . . . . . . . . . . . . . . . . . 41

5 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

**References**

<span id="page-5-1"></span>[2] Glossary

tecture

2017

band

Basic Service

<span id="page-5-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

the 5 GHz frequency range

mental Notification Basic Service

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-5-4"></span><span id="page-5-3"></span>[4] TS 103 097 V1.3.1: Security Header and Certificate Formats

munications; Sub-part 1: Media-Independent Functionality

gent Transport Systems (C-ITS), Release 1.1, June 2018

<span id="page-5-2"></span>[3] EN 302 665 V1.1.1: Intelligent Transport Systems (ITS); Communications Archi-

[5] EN 302 636-4-1 V1.3.1: Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-5-5"></span>[6] Certificate Policy for Deployment and Operation of European Cooperative Intelli-

<span id="page-5-6"></span>[7] Security Policy & Governance Framework for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS), Release 1, December

<span id="page-5-7"></span>[8] TS 102 894-2 V1.3.1: Intelligent Transport Systems (ITS); Users and applications

<span id="page-5-8"></span>[9] EN 302 663 V1.2.1: Intelligent Transport Systems (ITS); Access layer specification

<span id="page-5-9"></span>[10] TS 102 792 V1.2.1: Intelligent Transport Systems (ITS); Mitigation techniques to avoid interference between European CEN Dedicated Short Range Communication (CEN DSRC) equipment and Intelligent Transport Systems (ITS) operating in

<span id="page-5-10"></span>[11] TS 102 724 V1.1.1: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

<span id="page-5-11"></span>[12] EN 302 636-5-1 V2.1.1: Vehicular Communication; Geonetworking; Part 5: Trans-

[14] EN 302 637-2 V1.4.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of Cooperative Awareness

<span id="page-5-14"></span>[15] EN 302 637-3 V1.3.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of Decentralized Environ-

<span id="page-5-15"></span>[16] SAE J2945/1\_201603: On-Board System Requirements for V2V Safety Commu-

6 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-5-13"></span><span id="page-5-12"></span>[13] EN 302 931 V1.1.1: Vehicular Communications; Geographical Area Definition

port Protocols; Sub-part 1: Basic Transport Protocols

requirements; Applications and facilities layer common data dictionary

for Intelligent Transport Systems operating in the 5 GHz frequency band

<span id="page-6-1"></span><span id="page-6-0"></span>[17] C-Roads Profile V1.2: C-ITS Infrastructure Functions and Specifications

quirements for infrastructure services

<span id="page-6-4"></span>[21] General Specification of Basic Software Modules

<span id="page-6-3"></span>[20] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_SWS\_BSWGeneral

[18] TS 103 301 V1.2.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication re-

7 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-6-2"></span>[19] C2C-CC White Paper Decentralized Congestion Control (DCC) for Day One

nications

This document specifies requirements on Vehicle-2-X communication. It shall be used

8 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

as a basis for each requirements document inside the Vehicle-2-X stack.

<span id="page-7-0"></span>**1 Scope of Document**

<span id="page-8-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

9 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-8-1"></span>**2.1 Document Conventions**

<span id="page-8-2"></span>**2.2 Requirements structure**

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

([\[1\]](#page-5-0)).

Traceability ([\[1\]](#page-5-0)).

<span id="page-9-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-5-1).

BTP Basic Transport Protocol [1]

CA Cooperative awareness

C2C-CC Car2Car communications Consortium

CAM Cooperative awareness message [2]

DCC Decentralized Congestion Control

CCSA China Communications Standards Association

DENM Decentralized event notification message [3]

DSRC Dedicated Short Range communications EDCA Enhanced distributed channel access

GLOSA Green Light Optimized Speed Advisory

IVIM Infrastructure to Vehicle Information Message

NTCAS National Technical Committee of Auto Standardization

SPATEM Signal Phase And Timing Extended Message

10 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

**Abbreviation / Acronym: Description:** AT Authorization Ticket BSS Basic service set

CS Charging Spot

DP DCC profile

EV Electric Vehicle GBC GeoBroadcast

GN GeoNetworking

HST Header Sub-type HT Header Type

ITS-S ITS Station

LT Lifetime

NH Next Hop

PHY Physical layer

POI Point of Interest PTD Probe Traffic Data RLT Road and Lane Topology SCF Store Carry Forward SHB Single Hop Broadcast SPAT Signal Phase And Timing

LF Low frequency LLC Logical Link Control

GPS Global positioning system HSM Hardware security module

ITS Intelligent Transport Systems

LTCA Long-Term Certificate Authority

MAPEM MAP (topology) Extended Message

PCA Pseudonym Certificate Authority

MAC Medium Access Control

PKI Public key infrastructure

TAL Trust Assurance Level

TC Traffic class

MHP Maximum Hop limit NDL Network Design limits

DPID DCC profile identifier

The glossary below includes acronyms and abbreviations relevant to the V2X stack

**Abbreviation / Acronym: Description:**

TLM Traffic Light Maneuver

**Table 3.1: Acronyms and Abbreviations**

11 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-11-0"></span>**4 Requirements Specification**

file can communicate/understand each other

<span id="page-11-1"></span>**4.1 Functional Overview**

ponents

for intra-sub-system interoperability.

<span id="page-11-2"></span>**4.2 Functional Requirements**

nication.

This chapter describes all requirements driving the work to define Vehicle-2-X commu-

The European architecture for Cooperative Intelligent Transport System (C-ITS), outlined in [\[3\]](#page-5-2), defines four ITS sub-systems; vehicle, roadside, personal, and central. For all of that sub-systems a common ITS-S reference architecture is described, which offers different implementation options. Each option is further defined by one or more

For interoperability, each sub-system requires a specific set of standards, called system profile, defining in which way possible options are implemented. Thus the system profile describes external interfaces matching those of other sub-systems where communication is intended. Interoperability again can be distinguished between two types:

• Inter-sub-system interoperability i.e. sub-systems implementing the system pro-

• Intra-sub-system interoperability (interoperability of components within an ITS subsystem), i.e., the sub-system consists of completely interchangeable com-

Each type of interoperability provides benefits for the system, but comes with a certain effort to achieve this interoperability. Inter-sub-system interoperability requires a precise definition of the external interfaces, but can leave room for different implementations within the sub-system, which encourages innovation and competitive differentiation. Intra-sub-system interoperability requires a much higher degree of standardization within the sub-system, and allows customers to select among the best suppliers for each individual component within the sub-system. If intra-sub-system interoperability is not achieved, customers can only order complete sub-systems. Given the C2C-CC plans of a fast and wide deployment, it is important to start the internal development and purchasing processes within the different OEMs as soon as possible. Given this timeframe, the C2C-CC aims for inter-sub-system interoperability, and not

The requirements in this section all concern how the Access layer interacts with the other modules inside the *Wireless/Off-board communication stack*. The AUTOSAR

12 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

architecture defines all interactions to occur over a *standardized interface*.

standards, contributed by different Standards Developing Organizations (SDOs).

NOTE: The *Authorisation Ticket* (AT) is referred to as *Pseudonym* in this document. The *Enrolment Certificate* is referred to as *Long-Term Certificate* in this document.

<span id="page-12-3"></span>**[SRS\_V2X\_00010] The implementation of the V2X system shall follow additional**

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

<span id="page-12-4"></span>**[SRS\_V2X\_00163] The "verification" of a message shall comprise at least cryp-**

13 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

*Description:* The "verification" of a message shall comprise at least cryptographic

verification of the message's signature.

*Rationale:* Requirements part of the original C2C-CC Basic System Profile ease the

guidance given by C2C-CC requirements

implementation of day-1 scenarios

<span id="page-12-0"></span>**4.2.1 European ETSI**

<span id="page-12-1"></span>**4.2.1.1 General**

*Dependencies:* – *Use Case:* –

<span id="page-12-2"></span>**4.2.1.2 Security**

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Supporting Material:*

d

c

d

c

**guidance given by C2C-CC requirements**

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

*Upstream requirements:* [RS\\_Main\\_00285,](#page-36-1) [RS\\_Main\\_00280](#page-36-2)

**tographic verification of the message's signature**

<span id="page-13-1"></span>**[SRS\_V2X\_00164] The V2X system shall only forward verified messages**

*Description:* The V2X system shall only forward verified messages in the ITS-G5 network.

<span id="page-13-0"></span>**[SRS\_V2X\_00160] The V2X system shall use end-to-end security for communi-**

*Description:* The V2X system shall use one end-to-end security envelope per message

see TS 103 097: Security Header and Certificate Formats.

<span id="page-13-2"></span>**[SRS\_V2X\_00406] The end-to-end security envelope shall be generated depend-**

see TS 103 097: Security Header and Certificate Formats.

14 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

a CAM, DENM or other message is processed.

The end-to-end security envelope shall be generated according to the security profiles specified in clause 7.1.1, 7.1.2, and 7.1.3 in [\[4\]](#page-5-3), depending on whether

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

according to [\[4\]](#page-5-3).

**cation to external entities**

*Rationale:* – *Dependencies:* – *Use Case:* –

**ing on the message type**

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

d

c

d

c

d

c

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-14-1"></span>**[SRS\_V2X\_00407] The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket**

see TS 103 097: Security Header and Certificate Formats.

<span id="page-14-0"></span>**[SRS\_V2X\_00174] The V2X system shall support key origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate**

*Description:* The V2X system shall support key origin authentication for the new (long-term

<span id="page-14-2"></span>**[SRS\_V2X\_00412] The V2X system shall inform the driver about the expiration of**

*Description:* The driver shall be informed in advance about the expiration of the pseudonym

5

15 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

or pseudonym) public keys that are provided in certificate signing requests.

The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket (pseudonym certificate)

**(pseudonym certificate)**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

**signing requests**

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

certificates.

**the pseudonym certificates**

*Rationale:* – *Dependencies:* – *Use Case:* –

according to clause 7.2.1 in [\[4\]](#page-5-3).

4

<span id="page-15-1"></span>**[SRS\_V2X\_00413] The V2X system shall inform the driver about the expiration of**

*Description:* The driver shall be informed in advance about the expiration of the Long Term

<span id="page-15-0"></span>**[SRS\_V2X\_00184] The V2X system shall allow applications to block the**

for at most vSECMaxChangeBlockingTime. Exception:

16 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

• Validity of the pseudonym expired • Collision of pseudonym identifiers

Applications shall be able to block the pseudonym change indefinitely, if the vehicle is stationary. In other cases, applications shall only be able to block it

*Supporting Material:*

c

d

c

d

c

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

Certificates.

**the Long Term Certificates**

*Rationale:* – *Dependencies:* – *Use Case:* –

**pseudonym change**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-16-0"></span>**[SRS\_V2X\_00161] The V2X system shall employ the security envelope on its**

Headers, GN Basic Header is not content of the envelope.

The V2X system shall employ the security envelope on its Network layer according to [\[5\]](#page-5-4). The security envelope covers GN Common and Extended

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

see Certificate Policy for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS) and Security Policy; Governance

Framework for Deployment and Operation of European Cooperative Intelligent

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-16-1"></span>**[SRS\_V2X\_10101] The V2X system shall follow the recommendations of Euro-**

*Description:* The V2X system shall follow the recommendations of European Certificate

17 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

Policy [\[6\]](#page-5-5) and of European Security Policy [\[7\]](#page-5-6).

**Network layer**

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

Functionality.

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

**pean Certificate Policy and of European Security Policy**

Transport Systems (C-ITS).

<span id="page-17-1"></span>**[SRS\_V2X\_00190] The V2X system shall handle vehicle states in a consistent**

<span id="page-17-3"></span>**[SRS\_V2X\_00207] The difference between Station clock and time base shall be**

maximum difference of abs(Station clock time - time base) = > vPoTiMaxTimeDiff, it does not allow the (ITS) system to be active.

<span id="page-17-2"></span>**[SRS\_V2X\_00193] The V2X system shall use ITS time as time base**

The vehicle states, i.e. position, time, heading and velocity, shall be consistent. Vehicle state values are consistent if they refer to the same position and time

The difference between Station clock and time base shall be estimated. If the

The V2X system shall use ITS time as time base. Defined as a time based on TAI (Temps Atomique International, International Atomic Time), a high-precision atomic coordinate time standard. Epoch of this time is set to 1.1.2004, 00:00 UTC. Timestamps (as defined in [\[8\]](#page-5-7)) are counted as milliseconds since epoch

5

18 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-17-0"></span>**4.2.1.3 Position and Timing**

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

instant.

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

**manner**

*Description:*

*Supporting Material:*

**estimated**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

d

c

d

c

d

4

<span id="page-18-2"></span>**[SRS\_V2X\_00214] The V2X system shall allow applications to deactivate trans-**

<span id="page-18-3"></span>**[SRS\_V2X\_00391] The V2X system's access layer shall be ITS-G5 compliant**

5

19 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

frequency band 5855 MHz to 5925 MHz.

The V2X system's access layer shall be compliant to [\[9\]](#page-5-8) (ITS-G5) providing services for communicating with other ITS-S by using ITS-G5, operating in the

The application is allowed to deactivate the transmission of CAMs only in special non-safety related contexts. The default operation mode is always

vehicle states stay consistent

working in a safety relevant context

A precise timestamp is needed not only for time synchronization but also implies that system states are valid at precisely that point in time, i.e., that the

see TS 102 894-2: Intelligent Transport Systems (ITS); Users and applications

requirements; Applications and facilities layer common data dictionary.

*Rationale:*

*Supporting Material:*

c

d

c

d

*Description:*

*Rationale:* –

*Dependencies:* – *Use Case:* –

<span id="page-18-0"></span>**4.2.1.4 System behavior**

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

**mission of CAMs**

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-18-1"></span>**4.2.1.5 Access Layer**

4

<span id="page-19-0"></span>**[SRS\_V2X\_00232] The V2X system shall cooperate with tolling zone stations in**

*Description:* The V2X system shall use at least the Detect and Avoid method, specified in [\[10\]](#page-5-9), based on the tolling zone announcement messages.

(ITS) operating in the 5 GHz frequency range.

see EN 302 663: Intelligent Transport Systems (ITS); Access layer specification for Intelligent Transport Systems operating in the 5 GHz frequency band.

see TS 102 792: Intelligent Transport Systems (ITS); Mitigation techniques to

Communication (CEN DSRC) equipment and Intelligent Transport Systems

see TS 102 724: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz

avoid interference between European CEN Dedicated Short Range

<span id="page-19-1"></span>**[SRS\_V2X\_00451] The V2X system's access layer shall be compliant to the ETSI**

*Description:* The V2X system's access layer shall be compliant to [\[11\]](#page-5-10) (Harmonized Channel

20 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

*Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

**Harmonized Channel Specifications** *Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

Specifications).

frequency band.

*Supporting Material:*

c

d

c

d

c

**vicinity**

<span id="page-20-1"></span>**[SRS\_V2X\_00245] The V2X system shall support per-packet transmission power**

<span id="page-20-2"></span>**[SRS\_V2X\_00531] The V2X system's Networking Layer shall support addressing**

*Description:* The V2X system's GeoNetworking shall be compliant to [\[5\]](#page-5-4). In addition, Packet Repetition at GeoNetworking level shall not be used.

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

21 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

DCC\_Profile (i.e, DP0, DP1, etc).

The V2X system shall support per-packet transmission power control. NOTE: PTx may depend on the current state (i.e., relaxed, active or restrictive) and on

**control**

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

<span id="page-20-0"></span>**4.2.1.6 Network and Transport Layer**

Functionality.

**based on geographic coordinates** *Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

<span id="page-21-1"></span>**[SRS\_V2X\_00631] The V2X system shall support an ETSI compliant Basic Trans-**

see EN 302 636-5-1: Vehicular Communication; Geonetworking; Part 5:

The V2X system shall support circular, rectangular and ellipsoidal geographical areas. Each application will specify one of the above geographical area types which will be indicated through the GeoNetworking header as specified in [\[5\]](#page-5-4).

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

22 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

Transport Protocols; Sub-part 1: Basic Transport Protocols.

<span id="page-21-0"></span>**[SRS\_V2X\_00279] The V2X system shall support circular, rectangular and ellip-**

*Description:* The V2X system's Basic Transport Protocol shall be compliant to [\[12\]](#page-5-11).

**port Protocol**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

**soidal geographical areas**

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

Functionality.

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

<span id="page-22-1"></span>**[SRS\_V2X\_00280] The V2X system shall use high-accuracy methods to calculate**

another method delivering the same accuracy.

When a V2X system calculates the distance between two positions using GNSS coordinates (e.g. for PathDeltaPoints or in case of circular relevance area), it is recommended that the great-circle or orthodromic distance method

is used. Thereby, care shall be taken to avoid large rounding errors on low-precision floating point systems; these can be avoided, e.g., with the haversine formula. In case the relevance area is an ellipse or a rectangle, then the cartesian coordinates of the area center and of the current position need to be calculated for assessing whether to hop the packet as specified in [\[13\]](#page-5-12); for this purpose it is recommended to use the Local Tangent Plane method, or

see EN 302 931: Vehicular Communications; Geographical Area Definition.

<span id="page-22-2"></span>**[SRS\_V2X\_00711] The V2X system's CA basic service shall be compliant to ETSI**

see EN 302 637-2: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of

23 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

**Specification of Cooperative Awareness Basic Service**

*Description:* The V2X system's CA basic service shall be compliant to [\[14\]](#page-5-13).

Cooperative Awareness Basic Service.

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

**the distance between two coordinates** *Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

d

*Description:*

*Supporting Material:*

c

d

c

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-22-0"></span>**4.2.1.7 Facility Layer**

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-23-0"></span>**[SRS\_V2X\_00291] The V2X system shall only send messages with valid postion**

A V2X system shall transmit CAM messages as long as position and time

confidence values shall be equal to or lower than the following values in at

• The Station clock shall be within 20 ms to ITS time, i.e. Delta t = abs(Station

information are available and within specified limits. That means: • Under optimal GNSS conditions and normal driving dynamics, the

<span id="page-23-2"></span>**[SRS\_V2X\_00741] The V2X system's DEN basic service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service**

> see EN 302 637-3 : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

Decentralized Environmental Notification Basic Service.

<span id="page-23-1"></span>**[SRS\_V2X\_00301] The V2X system's Facility Layer shall handle DENM repetition**

*Description:* The DENM repetition shall be done by the DEN basic service as specified in

5

24 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

*Description:* The V2X system's DEN basic service shall be compliant to [\[15\]](#page-5-14).

**and time**

*Description:*

*Supporting Material:*

c

d

c

d

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* –

*Supporting Material:*

d

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

[\[15\]](#page-5-14).

least 95% of datasets.

clock time - ITS time) < 20 ms.

4

Decentralized Environmental Notification Basic Service.

<span id="page-24-0"></span>**[SRS\_V2X\_00318] The V2X system's Facility Layer shall generate traces and path**

*Description:* The traces and path histories used by the V2X system shall be generated using the Design Method One as specified in [\[16\]](#page-5-15) Appendix A.5.

<span id="page-24-1"></span>**[SRS\_V2X\_10001] The V2X system's Facility layer shall support receiving IVI**

*Description:* The IVI message decoding and handling shall be compliant to [\[17\]](#page-6-0) and [\[18\]](#page-6-1)

see SAE J2945/1, Appendix A.5: PATH HISTORY REFERENCE DESIGN

An IVIM supports mandatory and advisory road signage such as contextual speeds and road works warnings. Use Case: IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road

IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road works (ETSI TS 103 301)

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

25 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

see EN 302 637-3 : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

*Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

**messages**

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

works (ETSI TS 103 301)

Functions and Specifications release 1.2

*Supporting Material:*

**histories**

c

d

c

d

<span id="page-25-0"></span>**[SRS\_V2X\_10002] The implementation of the V2X system shall follow additional**

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

<span id="page-25-1"></span>**[SRS\_V2X\_10003] The V2X system's Facility layer shall support receiving**

*Description:* The MAP message decoding and handling shall be compliant to [\[17\]](#page-6-0) and [\[18\]](#page-6-1)

A MAPEM provides a digital topological map, which defines the topology of an

MAPEM includes the lane topology for e.g. vehicles, bicycles, parking, public

maneuvers within an intersection area or a road segment. (ETSI TS 103 301) MAPEM is used in the context of RLT service and is used in combination of

transportation and the paths for pedestrian crossings and the allowed

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

26 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

*Rationale:* Requirements part of the original infrastructure service profile ease the

guidance given by C-Roads requirements

Functions and Specifications release 1.2

implementation of day-1 scenarios

**guidance given by C-Roads requirements**

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

infrastructure area

SPATEM for GLOSA

Functions and Specifications release 1.2

d

c

d

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

**MAPEM messages**

*Supporting Material:*

<span id="page-26-2"></span>**[SRS\_V2X\_10004] The V2X system's Facility layer shall support receiving SPAT**

*Description:* The SPAT extended message decoding and handling shall be compliant to [\[17\]](#page-6-0)

service and is used in combination of MAPEM for GLOSA

<span id="page-26-1"></span>**[SRS\_V2X\_00242] The V2Xsystem shall manage CAM transmission in such a**

The V2Xsystem shall manage CAM transmission in such a way, that no outdated CAM will be transmitted. (e. g. this can happen when DCC is limiting

the transmission rate and meanwhile a newer CAM is available).

27 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

Functions and Specifications release 1.2

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

A SPATEM provides in real-time information about the operational states of the traffic light controller, the current signal state, the residual time of the state before changing to the next state, the allowed maneuvers and aids with

The TLM service includes safety-related information for supporting traffic participants (vehicles, pedestrians, etc.) to execute safe maneuvers in an intersection area. The goal is to enter and exit an intersection "conflict area" in a controlled way. (ETSI 103 301) . SPATEM is used in the context of TLM

**extended messages**

d

*Rationale:*

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

and [\[18\]](#page-6-1)

crossing

<span id="page-26-0"></span>**4.2.1.8 Management specifications**

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

**way, that no outdated CAM will be transmitted**

<span id="page-27-0"></span>**[SRS\_V2X\_00259] The V2X system shall manage the life time of all DENM packets**

rounded down, of ValidityDuration, RepetitionInterval and

The V2X system shall set the LifeTime field of all GBC packets to the minimum,

itsGnMaxPacketLifetime, with ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLifetime value as specified in

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-27-1"></span>**[SRS\_V2X\_00693] The V2X system shall provide functionality for generating**

*Description:* The V2X system shall provide functionality for generating traces and path

*Description:* The V2X system shall change pseudonyms in order to support privacy. NOTE:

5

28 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-27-2"></span>**[SRS\_V2X\_00176] The V2X system shall change pseudonyms**

Changing of pseudonyms can be blocked.

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

[\[5\]](#page-5-4), Annex H.

Functionality.

d

c

d

c

d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

**traces and path histories**

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

histories.

4

<span id="page-28-1"></span>**[SRS\_V2X\_00405] The V2X basic system shall support services for confidential-**

*Description:* The V2X system shall support services for confidentiality within the

<span id="page-28-0"></span>**[SRS\_V2X\_00189] The V2X system shall be able to estimate vehicle states**

The V2X system shall be able to estimate vehicle states absolute position, heading, velocity and time reliably as long as the system is active. The vehicle state estimation shall include confidence values for position, heading and

velocity, as a standardized description of the estimation accuracy.

29 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

communication with the PKI entities.

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c

**ity**

d

c

d

c

–

*Upstream requirements:* [RS\\_Main\\_00514](#page-36-3)

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

<span id="page-29-0"></span>**[SRS\_V2X\_00322] The V2X system shall provide services to avoid channel con-**

*Description:* The V2X system's Decentralized Congestion Control (DCC) mechanism shall

<span id="page-29-1"></span>**[SRS\_V2X\_00323] The V2X system shall provide mitigation techniques to avoid**

*Description:* The V2X system shall provide mitigation techniques to avoid disturbing other services operating at nearby frequencies (i.e. CEN DSRC).

<span id="page-29-2"></span>**[SRS\_V2X\_00511] The V2X system shall provide services for communication to**

30 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

The V2X system shall provide services for transmitting, receiving and forwarding messages to multiple, geographically scattered and movable

see C2C-CC White Paper Decentralized Congestion Control (DCC) for Day

**gestion of the shared media**

*Rationale:* – *Dependencies:* – *Use Case:* –

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

d

c

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

One.

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

–

*Upstream requirements:* [RS\\_Main\\_00285](#page-36-1)

entities.

–

be compliant to [\[19\]](#page-6-2)

**disturbing other services operating at nearby frequencies**

**multiple, geographically scattered and movable entities**

<span id="page-30-0"></span>**4.2.2 Remote Access Layer**

d

*Description:*

*Rationale:*

*Supporting Material:*

**networks.**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

–

*Upstream requirements:* [RS\\_Main\\_00011](#page-36-6)

systems.

–

<span id="page-30-2"></span>**[SRS\_V2X\_25001] The V2X stack shall support a Remote Access Layer**

remote access layer. The protocol shall be defined.

advantages to power dissipation and reduces the heat.

<span id="page-30-1"></span>**[SRS\_V2X\_25002] The protocol between the Remote Access Layer and the V2X stack shall be backward compatible and support different technologies for radio**

*Use Case:* Eases the location of the remote logical unit where antenna is located.

clearly identified and supported by the protocol.

protocol stack shall still be supported.

*Use Case:* Maintainability: If new features are added to the protocol, older versions of the

31 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

It shall be possible to separate the V2X access layer function from the V2X stack and locate them in two different control or processing units or logical domains. This requires a communication between the V2X stack and the

Separating the access layer from the V2X stack allows a region-independent implementation of a logical device. This device can be lightweight and therefore placed anywhere on a vehicle, e.g. on the top of the roof. This may have

Currently, there are two standards known for V2X communication: ITS-G5 and LTE-PC5. The protocol for the communication between the Remote Access Layer and the V2X stack shall support both technologies. From the protocol data it should be clear, which technology is used so that a Remote Access Layer that may support several radio communication technologies can clearly distinguish, which one shall be used. Furthermore, the protocol shall be backward compatible. If parameters are added or removed, this should be

More than one radio communication can be supported by a Remote Access Layer. Radio communication may change in the future. For long term stability, changes in the protocol shall be supported, especially to support carry-over

*Upstream requirements:* [RS\\_Main\\_01004,](#page-36-4) [RS\\_Main\\_00410](#page-36-5)

<span id="page-31-2"></span>**[SRS\_V2X\_25003] The Remote Access Layer and the V2X stack shall exchange control and payload information to accomplish radio network communication.**

*Rationale:* The payload of the V2X message does not contain radio control information. Thus, the required data need to be added to the protocol frame.

*Use Case:* Separate data processing from data transportation. Provision of control data

<span id="page-31-1"></span>**[SRS\_V2X\_26001] The V2X system shall provide selected information from a V2X**

message to the application layer and/or the vehicle network.

Not all information of a V2X message is relevant for applications in a vehicle network. Provision of reduced information can enhance the performance of a

*Description:* The V2X system shall allow to provide selected information from a V2X

*Use Case:* An OEM wants to provide selected information from the V2X system to the

32 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

**message to the application layer and/or to the vehicle network.**

system (less data to copy).

vehicle network.

without message payload allows to configure the radio access layer.

Splitting up the V2X stack and the Remote Access Layer requires exchange of the message payload to be sent on the radio network plus control information required by the V2X stack and the Remote Access Layer to operate on the

*Upstream requirements:* [RS\\_Main\\_00310](#page-36-7)

–

*Upstream requirements:* [RS\\_Main\\_00190](#page-36-8)

–

radio-controlled network.

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-31-0"></span>**4.2.3 V2X Data Manager**

<span id="page-32-0"></span>**[SRS\_V2X\_26002] Transformation of V2X message elements shall be possible**

same meaning, but with different scaling. Or an information (as

network may have always the same scaling, e.g. 1 m/s.

<span id="page-32-1"></span>**[SRS\_V2X\_26003] It shall be possible to forward V2X messages to the vehicle**

*Rationale:* Message contents could be unpacked and used efficiently on dedicated ECUs

*Use Case:* A navigation or ADAS system may want to use MAP and SPAT information for

33 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

that do not necessarily operate the V2X stack.

applications. This step is optional.

a unified value for the vehicle network.

Data elements that are provided through a V2X message shall be converted if necessary into a format common to all regions to ease the portability of

V2X message elements can be provided from different V2X stacks that has the

VariableDataPrototype) required on the vehicle network is composed of several data items from a V2X message (e.g. on one specific V2X stack). To provide a unified value to the vehicle network, the received data item is transformed into

Vehicle speed of BSM (China) and CAM (EU) has different scaling: BSM uses 0.02 m/s and CAM uses 0.01 m/s. But the signal provided to the vehicle

The V2X system shall allow to forward the whole V2X message to the network. No ASN.1 decoding is required in this case. However, security operation shall be applied prior to the sending and only those messages shall be sent that are

*Upstream requirements:* [RS\\_Main\\_00120](#page-36-9)

–

*Upstream requirements:* [RS\\_Main\\_00190,](#page-36-8) [RS\\_Main\\_00514](#page-36-3)

successfully verified.

navigation.

–

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

**network as a whole**

*Dependencies:* –

*Description:*

*Supporting Material:*

<span id="page-33-1"></span>**[SRS\_V2X\_26004] All elements of a V2X object shall have the same V2X message**

*Description:* All elements of a V2X object shall be obtained from one V2X message. This is

*Rationale:* The elements of a V2X object shall belong to the same message so that

*Use Case:* The speed, direction and position of a vehicle at one point in time should be

<span id="page-33-2"></span>**[SRS\_V2X\_26005] Modules in the V2X stack shall provide interfaces for module**

<span id="page-33-0"></span>**[SRS\_V2X\_26006] The V2X Data Manager shall provide mathematical operations**

5

34 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

The V2X Data Manager shall allow to build data points that are derived from one or more V2X message elements (from one V2X message). Mathematical calculations may be applied to re-scale these data points. This allows to define

Modules in the V2X stack shall provide an interface for initialization of all states and all global variables of that module. Before initialization, the V2X stack is

important for data consistency.

made available to the network.

information is reliable.

**as source**

*Dependencies:* –

*Supporting Material:*

**initialization**

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00430](#page-36-10)

–

*Upstream requirements:* [RS\\_Main\\_00651](#page-36-11)

inactive

*Rationale:* Basic functionality

*Use Case:* ECU initialization

–

**to re-scale V2X message elements**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-36-12) [RS\\_Main\\_00430](#page-36-10)

a catalog of elements.

4

<span id="page-34-2"></span>**[SRS\_V2X\_26010] Regional V2X stack implementation shall support selective**

*Description:* The regional V2X stack shall provide interfaces to the V2X Data Manager to support the selective distribution of V2X message elements.

<span id="page-34-1"></span>**[SRS\_V2X\_26011] The V2X Geo Networking shall support PDU based communi-**

*Rationale:* Transmission of transport / network layer messages as PDUs. Reception of

5

35 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

transport / network layer messages as PDUs.

• The V2X Geo Networking module shall support communication with its upper

• The V2X Geo Networking module shall support the configuration of PDUs with multiple communication paths to the same destination module.

**distribution of V2X message data through V2X Data Manager**

*Rationale:* Support the AUTOSAR Layered Software Architecture.

provided to the vehicle network in adequate scalings.

Data points from V2X messages (V2X message elements) from different V2X regional stacks with similar meaning but different scaling can be harmonized. In addition, it would be possible to re-scale V2X message elements that are

*Rationale:*

*Use Case: Supporting Material:*

c

d

c

**cation**

*Description:*

d

*Dependencies:* –

*Dependencies:* –

*Use Case: Supporting Material:*

–

*Upstream requirements:* [RS\\_Main\\_00400](#page-36-13)

–

<span id="page-34-0"></span>**4.2.4 V2X GeoNetworking**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00120](#page-36-9)

and lower layers.

4

36 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

*Dependencies:* –

*Supporting Material:*

No content.

c

*Use Case:* Interaction with the L-SDU router.

<span id="page-35-0"></span>**4.3 Non-Functional Requirements (Qualities)**

–

The following table references the features specified in [\[20\]](#page-6-3) and links to the fulfillments

[\[SRS\\_V2X\\_26006\]](#page-33-0)

[\[SRS\\_V2X\\_00010\]](#page-12-3)

[\[SRS\\_V2X\\_10004\]](#page-26-2)

[\[SRS\\_V2X\\_25003\]](#page-31-2)

[\[SRS\\_V2X\\_26010\]](#page-34-2)

[\[SRS\\_V2X\\_25001\]](#page-30-2)

[\[SRS\\_V2X\\_26005\]](#page-33-2)

[\[SRS\\_V2X\\_25001\]](#page-30-2)

[\[SRS\\_V2X\\_26004\]](#page-33-1) [\[SRS\\_V2X\\_26006\]](#page-33-0)

[\[SRS\\_V2X\\_00163\]](#page-12-4) [\[SRS\\_V2X\\_00164\]](#page-13-1) [\[SRS\\_V2X\\_00174\]](#page-14-0) [\[SRS\\_V2X\\_00176\]](#page-27-2) [\[SRS\\_V2X\\_00184\]](#page-15-0) [\[SRS\\_V2X\\_00405\]](#page-28-1) [\[SRS\\_V2X\\_00406\]](#page-13-2) [\[SRS\\_V2X\\_00407\]](#page-14-1) [\[SRS\\_V2X\\_00412\]](#page-14-2) [\[SRS\\_V2X\\_00413\]](#page-15-1) [\[SRS\\_V2X\\_10101\]](#page-16-1) [\[SRS\\_V2X\\_26003\]](#page-32-1)

[\[SRS\\_V2X\\_26002\]](#page-32-0) [\[SRS\\_V2X\\_26011\]](#page-34-1)

[\[SRS\\_V2X\\_00010\]](#page-12-3) [\[SRS\\_V2X\\_00189\]](#page-28-0) [\[SRS\\_V2X\\_00190\]](#page-17-1) [\[SRS\\_V2X\\_00193\]](#page-17-2) [\[SRS\\_V2X\\_00207\]](#page-17-3) [\[SRS\\_V2X\\_00214\]](#page-18-2) [\[SRS\\_V2X\\_00232\]](#page-19-0) [\[SRS\\_V2X\\_00242\]](#page-26-1) [\[SRS\\_V2X\\_00245\]](#page-20-1) [\[SRS\\_V2X\\_00259\]](#page-27-0) [\[SRS\\_V2X\\_00279\]](#page-21-0) [\[SRS\\_V2X\\_00280\]](#page-22-1) [\[SRS\\_V2X\\_00291\]](#page-23-0) [\[SRS\\_V2X\\_00301\]](#page-23-1) [\[SRS\\_V2X\\_00318\]](#page-24-0) [\[SRS\\_V2X\\_00322\]](#page-29-0) [\[SRS\\_V2X\\_00323\]](#page-29-1) [\[SRS\\_V2X\\_00391\]](#page-18-3) [\[SRS\\_V2X\\_00451\]](#page-19-1) [\[SRS\\_V2X\\_00511\]](#page-29-2) [\[SRS\\_V2X\\_00531\]](#page-20-2) [\[SRS\\_V2X\\_00631\]](#page-21-1) [\[SRS\\_V2X\\_00693\]](#page-27-1) [\[SRS\\_V2X\\_00711\]](#page-22-2) [\[SRS\\_V2X\\_00741\]](#page-23-2) [\[SRS\\_V2X\\_10001\]](#page-24-1) [\[SRS\\_V2X\\_10002\]](#page-25-0) [\[SRS\\_V2X\\_10003\]](#page-25-1)

<span id="page-36-0"></span>**5 Requirements Tracing**

<span id="page-36-12"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-36-2"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-36-9"></span>**[RS\_Main\_00120]** AUTOSAR shall provide means to

<span id="page-36-1"></span>**[RS\_Main\_00285]** AUTOSAR shall support protocols for

<span id="page-36-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-36-13"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered

<span id="page-36-10"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-36-11"></span>**[RS\_Main\_00651]** AUTOSAR shall support mirroring of

networks

<span id="page-36-4"></span>**[RS\_Main\_01004]** AUTOSAR shall support standards

<span id="page-36-5"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

software architecture

<span id="page-36-6"></span>**Requirement Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[SRS\\_V2X\\_25002\]](#page-30-1)

Communication Interface

Communication Protocols

Intelligent Transportation Systems

Application Software design methods

specifications for routines commonly used by Application Software to support sharing and optimization

automotive communication standards

CAN, LIN, and FlexRay to CAN, Flex Ray, Ethernet, or proprietary

for wireless off-board communication

<span id="page-36-3"></span>**[RS\_Main\_00514]** System Security Support [\[SRS\\_V2X\\_00160\]](#page-13-0) [\[SRS\\_V2X\\_00161\]](#page-16-0)

**Table 5.1: Requirements Tracing**

37 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level

<span id="page-36-8"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[SRS\\_V2X\\_26001\]](#page-31-1) [\[SRS\\_V2X\\_26003\]](#page-32-1)

of these.

AUTOSAR provides a General Specification on Basic Software modules [\[21,](#page-6-4) SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

38 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-37-0"></span>**6 References**

<span id="page-37-1"></span>**6.1 Related specification**

BSW General], which is valid for all BSW modules.

quired specification for Vehicle-2-X communication modules.

<span id="page-38-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-38-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-38-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-38-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-38-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-38-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-38-8"></span>**A.2.3 Deleted Requirements in R23-11**

V2X message elements

**Number Heading**

[\[SRS\\_V2X\\_26006\]](#page-33-0)

**Number Heading**

none

none

none

none

<span id="page-38-1"></span>**A.1 Traceable item history of this document according to**

[\[SRS\\_V2X\\_26011\]](#page-34-1) The V2X Geo Networking shall support PDU based communication

**Table A.1: Added Requirements in R24-11**

<span id="page-38-5"></span>**A.2 Traceable item history of this document according to**

**Table A.2: Changed Requirements in R23-11**

39 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

The V2X Data Manager shall provide mathematical operations to re-scale

<span id="page-39-0"></span>**A.3 Traceable item history of this document according to**

The protocol between the Remote Access Layer and the V2X stack shall be backward compatible and support different technologies for radio networks.

The Remote Access Layer and the V2X stack shall exchange control and

The V2X system shall provide selected information from a V2X message to

It shall be possible to forward V2X messages to the vehicle network as a

The V2X Data Manager shall provide mathematical operations to re-scale

Regional V2X stack implementation shall support selective distribution of

The implementation of the V2X system shall follow additional guidance given

payload information to accomplish radio network communication.

the application layer and/or to the vehicle network.

[\[SRS\\_V2X\\_26004\]](#page-33-1) All elements of a V2X object shall have the same V2X message as source [\[SRS\\_V2X\\_26005\]](#page-33-2) Modules in the V2X stack shall provide interfaces for module initialization

> V2X message data through V2X Data Manager **Table A.3: Added Requirements in R22-11**

**Table A.4: Changed Requirements in R22-11**

40 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

[\[SRS\\_V2X\\_25001\]](#page-30-2) The V2X stack shall support a Remote Access Layer

[\[SRS\\_V2X\\_26002\]](#page-32-0) Transformation of V2X message elements shall be possible

V2X message elements

by C2C-CC requirements

**AUTOSAR Release R22-11**

whole

<span id="page-39-2"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-39-3"></span>**A.3.3 Deleted Requirements in R22-11**

<span id="page-39-4"></span>**A.3.4 Added Constraints in R22-11**

**Number Heading**

<span id="page-39-1"></span>**A.3.1 Added Requirements in R22-11**

**Number Heading**

[\[SRS\\_V2X\\_25002\]](#page-30-1)

[\[SRS\\_V2X\\_25003\]](#page-31-2)

[\[SRS\\_V2X\\_26001\]](#page-31-1)

[\[SRS\\_V2X\\_26003\]](#page-32-1)

[\[SRS\\_V2X\\_26006\]](#page-33-0)

[\[SRS\\_V2X\\_26010\]](#page-34-2)

[\[SRS\\_V2X\\_00010\]](#page-12-3)

none

none

<span id="page-40-0"></span>**A.3.5 Changed Constraints in R22-11**

<span id="page-40-1"></span>**A.3.6 Deleted Constraints in R22-11**

41 of 41 Document ID 791: AUTOSAR\_CP\_RS\_V2XCommunication

none

none