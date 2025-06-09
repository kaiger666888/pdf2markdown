**Document Title** Requirements on Vehicle-2-X

**Document Change History**

• No content changes

• No content changes

• Editorial changes

• Minor corrections

• Editorial changes

• Initial Release

1 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

published

according BSP V1.3

• Added concept for V2X Data Manager,

• Major rework of document references

• Changed Document Status from Final to

• Adding requirements for the C-Roads messages IVIM, SPATEM and MAPEM

V2X Remote Access Layer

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

**Document Identification No** 791

Communication

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 Conventions to be used](#page-7-0) 8

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-10-0) 11

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 European ETSI](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.1 General](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.2 Security](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1.3 Position and Timing](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [4.2.1.4 System behavior](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [4.2.1.5 Access Layer](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.1.6 Network and Transport Layer](#page-17-0) . . . . . . . . . . . . . . 18 [4.2.1.7 Facility Layer](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [4.2.1.8 Management specifications](#page-22-0) . . . . . . . . . . . . . . . 23 [4.2.2 Remote Access Layer](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [\[SRS\\_V2X\\_25001\] The V2X stack shall support a Remote Access](#page-25-1)

[\[SRS\\_V2X\\_25002\] The protocol between the Remote Access](#page-25-2)

[\[SRS\\_V2X\\_25003\] The Remote Access Layer and the V2X stack](#page-26-0)

[4.2.3 V2X Data Manager](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [\[SRS\\_V2X\\_26001\] The V2X system shall provide selected infor-](#page-26-2)

[\[SRS\\_V2X\\_26002\] Transformation of V2X message elements shall](#page-26-3)

[\[SRS\\_V2X\\_26003\] It shall be possible to forward V2X messages](#page-27-0)

[\[SRS\\_V2X\\_26004\] All elements of a V2X object shall have the](#page-27-1)

[\[SRS\\_V2X\\_26005\] Modules in the V2X stack shall provide inter-](#page-27-2)

[\[SRS\\_V2X\\_26006\] The V2X Data Manager shall provide mathe-](#page-28-0)

3 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

[Layer](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[works.](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[accomplish radio network communication.](#page-26-0) . . . . . . . 27

[and/or to the vehicle network.](#page-26-2) . . . . . . . . . . . . . . 27

[be possible](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . 27

[to the vehicle network as a whole](#page-27-0) . . . . . . . . . . . . 28

[same V2X message as source](#page-27-1) . . . . . . . . . . . . . 28

[faces for module initialization](#page-27-2) . . . . . . . . . . . . . . 28

[matical operations to re-scale V2X message elements](#page-28-0) 29

[Layer and the V2X stack shall be backward compat](#page-25-2)[ible and support different technologies for radio net-](#page-25-2)

[shall exchange control and payload information to](#page-26-0)

[mation from a V2X message to the application layer](#page-26-2)

[2.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Requirements structure](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[\[SRS\\_V2X\\_26010\] Regional V2X stack implementation shall sup-](#page-28-1)

[4.3 Non-Functional Requirements \(Qualities\)](#page-28-2) . . . . . . . . . . . . . . . . . . 29

[5 Requirements Tracing](#page-29-0) 30

[6 References](#page-30-0) 31

[A Change history of AUTOSAR traceable items](#page-31-0) 32

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-31-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-31-5)

4 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

[6.1 Related specification](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[lease R23-11](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.1.1 Added Requirements in R23-11](#page-31-2) . . . . . . . . . . . . . . . . . 32 [A.1.2 Changed Requirements in R23-11](#page-31-3) . . . . . . . . . . . . . . . . 32 [A.1.3 Deleted Requirements in R23-11](#page-31-4) . . . . . . . . . . . . . . . . . 32

[lease R22-11](#page-31-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.2.1 Added Requirements in R22-11](#page-31-6) . . . . . . . . . . . . . . . . . 32 [A.2.2 Changed Requirements in R22-11](#page-32-0) . . . . . . . . . . . . . . . . 33 [A.2.3 Deleted Requirements in R22-11](#page-32-1) . . . . . . . . . . . . . . . . . 33 [A.2.4 Added Constraints in R22-11](#page-32-2) . . . . . . . . . . . . . . . . . . . 33 [A.2.5 Changed Constraints in R22-11](#page-32-3) . . . . . . . . . . . . . . . . . 33 [A.2.6 Deleted Constraints in R22-11](#page-32-4) . . . . . . . . . . . . . . . . . . 33

[port selective distribution of V2X message data](#page-28-1)

[through V2X Data Manager](#page-28-1) . . . . . . . . . . . . . . . 29

**References**

<span id="page-4-1"></span>[2] Glossary

tecture

2017

band

Basic Service

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

the 5 GHz frequency range

mental Notification Basic Service

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-4-4"></span><span id="page-4-3"></span>[4] TS 103 097 V1.3.1:Security Header and Certificate Formats

munications; Sub-part 1:Media-Independent Functionality

gent Transport Systems (C-ITS), Release 1.1, June 2018

<span id="page-4-2"></span>[3] EN 302 665 V1.1.1:Intelligent Transport Systems (ITS); Communications Archi-

[5] EN 302 636-4-1 V1.3.1:Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

<span id="page-4-5"></span>[6] Certificate Policy for Deployment and Operation of European Cooperative Intelli-

<span id="page-4-6"></span>[7] Security Policy & Governance Framework for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS), Release 1, December

<span id="page-4-7"></span>[8] TS 102 894-2 V1.3.1:Intelligent Transport Systems (ITS); Users and applications

<span id="page-4-8"></span>[9] EN 302 663 V1.2.1:Intelligent Transport Systems (ITS); Access layer specification

<span id="page-4-9"></span>[10] TS 102 792 V1.2.1:Intelligent Transport Systems (ITS); Mitigation techniques to avoid interference between European CEN Dedicated Short Range Communication (CEN DSRC) equipment and Intelligent Transport Systems (ITS) operating in

<span id="page-4-10"></span>[11] TS 102 724 V1.1.1:Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz frequency

<span id="page-4-11"></span>[12] EN 302 636-5-1 V2.1.1:Vehicular Communication; Geonetworking; Part 5:Trans-

[14] EN 302 637-2 V1.4.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2:Specification of Cooperative Awareness

<span id="page-4-14"></span>[15] EN 302 637-3 V1.3.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3:Specifications of Decentralized Environ-

<span id="page-4-15"></span>[16] SAE J2945/1\_201603:On-Board System Requirements for V2V Safety Commu-

5 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-4-13"></span><span id="page-4-12"></span>[13] EN 302 931 V1.1.1:Vehicular Communications; Geographical Area Definition

port Protocols; Sub-part 1:Basic Transport Protocols

requirements; Applications and facilities layer common data dictionary

for Intelligent Transport Systems operating in the 5 GHz frequency band

<span id="page-5-1"></span><span id="page-5-0"></span>[17] C-Roads Profile V1.2:C-ITS Infrastructure Functions and Specifications

quirements for infrastructure services

<span id="page-5-4"></span>[21] General Specification of Basic Software Modules

<span id="page-5-3"></span>[20] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_CP\_SWS\_BSWGeneral

[18] TS 103 301 V1.2.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication re-

6 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-5-2"></span>[19] C2C-CC White Paper Decentralized Congestion Control (DCC) for Day One

nications

This document specifies requirements on Vehicle-2-X communication. It shall be used

7 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

as a basis for each requirements document inside the Vehicle-2-X stack.

<span id="page-6-0"></span>**1 Scope of Document**

<span id="page-7-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-7-1"></span>**2.1 Document Conventions**

<span id="page-7-2"></span>**2.2 Requirements structure**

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

([\[1\]](#page-4-0)).

Traceability ([\[1\]](#page-4-0)).

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-4-1).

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

9 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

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

10 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-10-0"></span>**4 Requirements Specification**

file can communicate/understand each other

<span id="page-10-1"></span>**4.1 Functional Overview**

ponents

for intra-sub-system interoperability.

<span id="page-10-2"></span>**4.2 Functional Requirements**

nication.

This chapter describes all requirements driving the work to define Vehicle-2-X commu-

The European architecture for Cooperative Intelligent Transport System (C-ITS), outlined in [\[3\]](#page-4-2), defines four ITS sub-systems; vehicle, roadside, personal, and central. For all of that sub-systems a common ITS-S reference architecture is described, which offers different implementation options. Each option is further defined by one or more

For interoperability, each sub-system requires a specific set of standards, called system profile, defining in which way possible options are implemented. Thus the system profile describes external interfaces matching those of other sub-systems where communication is intended. Interoperability again can be distinguished between two types:

• Inter-sub-system interoperability i.e. sub-systems implementing the system pro-

• Intra-sub-system interoperability (interoperability of components within an ITS subsystem), i.e., the sub-system consists of completely interchangeable com-

Each type of interoperability provides benefits for the system, but comes with a certain effort to achieve this interoperability. Inter-sub-system interoperability requires a precise definition of the external interfaces, but can leave room for different implementations within the sub-system, which encourages innovation and competitive differentiation. Intra-sub-system interoperability requires a much higher degree of standardization within the sub-system, and allows customers to select among the best suppliers for each individual component within the sub-system. If intra-sub-system interoperability is not achieved, customers can only order complete sub-systems. Given the C2C-CC plans of a fast and wide deployment, it is important to start the internal development and purchasing processes within the different OEMs as soon as possible. Given this timeframe, the C2C-CC aims for inter-sub-system interoperability, and not

The requirements in this section all concern how the Access layer interacts with the other modules inside the *Wireless/Off-board communication stack*. The AUTOSAR

11 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

architecture defines all interactions to occur over a *standardized interface*.

standards, contributed by different Standards Developing Organizations (SDOs).

NOTE: The *Authorisation Ticket* (AT) is referred to as *Pseudonym* in this document. The *Enrolment Certificate* is referred to as *Long-Term Certificate* in this document.

<span id="page-11-3"></span>**[SRS\_V2X\_00010] The implementation of the V2X system shall follow additional**

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

<span id="page-11-4"></span>**[SRS\_V2X\_00163] The "verification" of a message shall comprise at least cryp-**

*Description:* The "verification" of a message shall comprise at least cryptographic

<span id="page-11-5"></span>**[SRS\_V2X\_00164] The V2X system shall only forward verified messages** d

*Description:* The V2X system shall only forward verified messages in the ITS-G5 network.

12 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

verification of the message's signature.

*Rationale:* Requirements part of the original C2C-CC Basic System Profile ease the

guidance given by C2C-CC requirements

implementation of day-1 scenarios

<span id="page-11-0"></span>**4.2.1 European ETSI**

<span id="page-11-1"></span>**4.2.1.1 General**

*Dependencies:* – *Use Case:* –

<span id="page-11-2"></span>**4.2.1.2 Security**

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**guidance given by C2C-CC requirements** d

–

c*[\(RS\\_Main\\_00285,](#page-29-1) [RS\\_Main\\_00280\)](#page-29-2)*

–

–

**tographic verification of the message's signature** d

<span id="page-12-0"></span>**[SRS\_V2X\_00160] The V2X system shall use end-to-end security for communi-**

*Description:* The V2X system shall use one end-to-end security envelope per message

see TS 103 097: Security Header and Certificate Formats.

<span id="page-12-1"></span>**[SRS\_V2X\_00406] The end-to-end security envelope shall be generated depend-**

see TS 103 097: Security Header and Certificate Formats.

<span id="page-12-2"></span>**[SRS\_V2X\_00407] The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket**

see TS 103 097: Security Header and Certificate Formats.

13 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

a CAM, DENM or other message is processed.

according to clause 7.2.1 in [\[4\]](#page-4-3).

The end-to-end security envelope shall be generated according to the security profiles specified in clause 7.1.1, 7.1.2, and 7.1.3 in [\[4\]](#page-4-3), depending on whether

The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket (pseudonym certificate)

**cation to external entities** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

**(pseudonym certificate)** d

**ing on the message type** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

according to [\[4\]](#page-4-3).

<span id="page-13-0"></span>**[SRS\_V2X\_00174] The V2X system shall support key origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate**

*Description:* The V2X system shall support key origin authentication for the new (long-term

<span id="page-13-2"></span>**[SRS\_V2X\_00412] The V2X system shall inform the driver about the expiration of**

*Description:* The driver shall be informed in advance about the expiration of the pseudonym

<span id="page-13-3"></span>**[SRS\_V2X\_00413] The V2X system shall inform the driver about the expiration of**

*Description:* The driver shall be informed in advance about the expiration of the Long Term

<span id="page-13-1"></span>**[SRS\_V2X\_00184] The V2X system shall allow applications to block the**

for at most vSECMaxChangeBlockingTime. Exception:

5

14 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

• Validity of the pseudonym expired • Collision of pseudonym identifiers

Applications shall be able to block the pseudonym change indefinitely, if the vehicle is stationary. In other cases, applications shall only be able to block it

or pseudonym) public keys that are provided in certificate signing requests.

**signing requests** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

**pseudonym change** d

*Supporting Material:*

*Description:*

*Supporting Material:*

–

–

–

**the Long Term Certificates** d

certificates.

Certificates.

**the pseudonym certificates** d

*Supporting Material:*

4

<span id="page-14-0"></span>**[SRS\_V2X\_00161] The V2X system shall employ the security envelope on its**

Headers, GN Basic Header is not content of the envelope.

The V2X system shall employ the security envelope on its Network layer according to [\[5\]](#page-4-4). The security envelope covers GN Common and Extended

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

see Certificate Policy for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS) and Security Policy; Governance

Framework for Deployment and Operation of European Cooperative Intelligent

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-14-1"></span>**[SRS\_V2X\_10101] The V2X system shall follow the recommendations of Euro-**

15 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

*Description:* The V2X system shall follow the recommendations of European Certificate

Policy [\[6\]](#page-4-5) and of European Security Policy [\[7\]](#page-4-6).

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Supporting Material:*

**Network layer** d

*Description:*

*Supporting Material:*

–

Functionality.

**pean Certificate Policy and of European Security Policy** d

Transport Systems (C-ITS).

*Supporting Material:*

<span id="page-15-1"></span>**[SRS\_V2X\_00190] The V2X system shall handle vehicle states in a consistent**

<span id="page-15-3"></span>**[SRS\_V2X\_00207] The difference between Station clock and time base shall be**

maximum difference of abs(Station clock time - time base) = > vPoTiMaxTimeDiff, it does not allow the (ITS) system to be active.

<span id="page-15-2"></span>**[SRS\_V2X\_00193] The V2X system shall use ITS time as time base** d

vehicle states stay consistent

The vehicle states, i.e. position, time, heading and velocity, shall be consistent. Vehicle state values are consistent if they refer to the same position and time

The difference between Station clock and time base shall be estimated. If the

The V2X system shall use ITS time as time base. Defined as a time based on TAI (Temps Atomique International, International Atomic Time), a high-precision atomic coordinate time standard. Epoch of this time is set to 1.1.2004, 00:00 UTC. Timestamps (as defined in [\[8\]](#page-4-7)) are counted as milliseconds since epoch

see TS 102 894-2: Intelligent Transport Systems (ITS); Users and applications

requirements; Applications and facilities layer common data dictionary.

16 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

A precise timestamp is needed not only for time synchronization but also implies that system states are valid at precisely that point in time, i.e., that the

<span id="page-15-0"></span>**4.2.1.3 Position and Timing**

instant.

–

–

**manner** d

*Description:*

*Supporting Material:*

**estimated** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-16-2"></span>**[SRS\_V2X\_00214] The V2X system shall allow applications to deactivate trans-**

<span id="page-16-4"></span>**[SRS\_V2X\_00391] The V2X system's access layer shall be ITS-G5 compliant** d

<span id="page-16-3"></span>**[SRS\_V2X\_00232] The V2X system shall cooperate with tolling zone stations in**

*Description:* The V2X system shall use at least the Detect and Avoid method, specified in [\[10\]](#page-4-9), based on the tolling zone announcement messages.

(ITS) operating in the 5 GHz frequency range.

frequency band 5855 MHz to 5925 MHz.

The V2X system's access layer shall be compliant to [\[9\]](#page-4-8) (ITS-G5) providing services for communicating with other ITS-S by using ITS-G5, operating in the

see EN 302 663: Intelligent Transport Systems (ITS); Access layer specification for Intelligent Transport Systems operating in the 5 GHz frequency band.

see TS 102 792: Intelligent Transport Systems (ITS); Mitigation techniques to

Communication (CEN DSRC) equipment and Intelligent Transport Systems

avoid interference between European CEN Dedicated Short Range

17 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

working in a safety relevant context

The application is allowed to deactivate the transmission of CAMs only in special non-safety related contexts. The default operation mode is always

<span id="page-16-0"></span>**4.2.1.4 System behavior**

**mission of CAMs** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-16-1"></span>**4.2.1.5 Access Layer**

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**vicinity** d

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-17-2"></span>**[SRS\_V2X\_00451] The V2X system's access layer shall be compliant to the ETSI**

*Description:* The V2X system's access layer shall be compliant to [\[11\]](#page-4-10) (Harmonized Channel

<span id="page-17-1"></span>**[SRS\_V2X\_00245] The V2X system shall support per-packet transmission power**

<span id="page-17-3"></span>**[SRS\_V2X\_00531] The V2X system's Networking Layer shall support addressing**

*Description:* The V2X system's GeoNetworking shall be compliant to [\[5\]](#page-4-4). In addition, Packet Repetition at GeoNetworking level shall not be used.

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

18 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

see TS 102 724: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz

The V2X system shall support per-packet transmission power control. NOTE: PTx may depend on the current state (i.e., relaxed, active or restrictive) and on

**Harmonized Channel Specifications** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Supporting Material:*

–

<span id="page-17-0"></span>**4.2.1.6 Network and Transport Layer**

**based on geographic coordinates** d

Functionality.

*Supporting Material:*

**control** d

*Description:*

*Supporting Material:*

Specifications).

frequency band.

DCC\_Profile (i.e, DP0, DP1, etc).

<span id="page-18-2"></span>**[SRS\_V2X\_00631] The V2X system shall support an ETSI compliant Basic Trans-**

Transport Protocols; Sub-part 1: Basic Transport Protocols.

<span id="page-18-0"></span>**[SRS\_V2X\_00279] The V2X system shall support circular, rectangular and ellip-**

see EN 302 636-5-1: Vehicular Communication; Geonetworking; Part 5:

The V2X system shall support circular, rectangular and ellipsoidal geographical areas. Each application will specify one of the above geographical area types which will be indicated through the GeoNetworking header as specified in [\[5\]](#page-4-4).

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

When a V2X system calculates the distance between two positions using GNSS coordinates (e.g. for PathDeltaPoints or in case of circular relevance area), it is recommended that the great-circle or orthodromic distance method

is used. Thereby, care shall be taken to avoid large rounding errors on low-precision floating point systems; these can be avoided, e.g., with the haversine formula. In case the relevance area is an ellipse or a rectangle, then the cartesian coordinates of the area center and of the current position need to be calculated for assessing whether to hop the packet as specified in [\[13\]](#page-4-12); for this purpose it is recommended to use the Local Tangent Plane method, or

see EN 302 931: Vehicular Communications; Geographical Area Definition.

19 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-18-1"></span>**[SRS\_V2X\_00280] The V2X system shall use high-accuracy methods to calculate**

another method delivering the same accuracy.

*Description:* The V2X system's Basic Transport Protocol shall be compliant to [\[12\]](#page-4-11).

**port Protocol** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

**soidal geographical areas** d

Functionality.

**the distance between two coordinates** d

<span id="page-19-2"></span>**[SRS\_V2X\_00711] The V2X system's CA basic service shall be compliant to ETSI**

see EN 302 637-2: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of

<span id="page-19-1"></span>**[SRS\_V2X\_00291] The V2X system shall only send messages with valid postion**

<span id="page-19-3"></span>**[SRS\_V2X\_00741] The V2X system's DEN basic service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service** d

> see EN 302 637-3Â : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

Decentralized Environmental Notification Basic Service.

20 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

*Description:* The V2X system's DEN basic service shall be compliant to [\[15\]](#page-4-14).

A V2X system shall transmit CAM messages as long as position and time

confidence values shall be equal to or lower than the following values in at

• The Station clock shall be within 20 ms to ITS time, i.e. Delta t = abs(Station

information are available and within specified limits. That means: • Under optimal GNSS conditions and normal driving dynamics, the

**Specification of Cooperative Awareness Basic Service** d

least 95% of datasets.

clock time - ITS time) < 20 ms.

*Description:* The V2X system's CA basic service shall be compliant to [\[14\]](#page-4-13).

Cooperative Awareness Basic Service.

<span id="page-19-0"></span>**4.2.1.7 Facility Layer**

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Supporting Material:*

**and time** d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Supporting Material:*

–

<span id="page-20-0"></span>**[SRS\_V2X\_00301] The V2X system's Facility Layer shall handle DENM repetition**

*Description:* The DENM repetition shall be done by the DEN basic service as specified in

Decentralized Environmental Notification Basic Service.

<span id="page-20-1"></span>**[SRS\_V2X\_00318] The V2X system's Facility Layer shall generate traces and path**

*Description:* The traces and path histories used by the V2X system shall be generated using the Design Method One as specified in [\[16\]](#page-4-15) Appendix A.5.

<span id="page-20-2"></span>**[SRS\_V2X\_10001] The V2X system's Facility layer shall support receiving IVI**

*Description:* The IVI message decoding and handling shall be compliant to [\[17\]](#page-5-0) and [\[18\]](#page-5-1)

works (ETSI TS 103 301)

Functions and Specifications release 1.2

see SAE J2945/1, Appendix A.5: PATH HISTORY REFERENCE DESIGN

An IVIM supports mandatory and advisory road signage such as contextual speeds and road works warnings. Use Case: IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road

IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road works (ETSI TS 103 301)

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

21 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

see EN 302 637-3Â : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

d

[\[15\]](#page-4-14).

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Supporting Material:*

**histories** d

*Supporting Material:*

**messages** d

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-21-0"></span>**[SRS\_V2X\_10002] The implementation of the V2X system shall follow additional**

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

A MAPEM provides a digital topological map, which defines the topology of an

MAPEM includes the lane topology for e.g. vehicles, bicycles, parking, public

maneuvers within an intersection area or a road segment. (ETSI TS 103 301) MAPEM is used in the context of RLT service and is used in combination of

A SPATEM provides in real-time information about the operational states of the traffic light controller, the current signal state, the residual time of the state before changing to the next state, the allowed maneuvers and aids with

The TLM service includes safety-related information for supporting traffic participants (vehicles, pedestrians, etc.) to execute safe maneuvers in an intersection area. The goal is to enter and exit an intersection "conflict area" in a controlled way. (ETSI 103 301) . SPATEM is used in the context of TLM

transportation and the paths for pedestrian crossings and the allowed

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

<span id="page-21-2"></span>**[SRS\_V2X\_10004] The V2X system's Facility layer shall support receiving SPAT**

*Description:* The SPAT extended message decoding and handling shall be compliant to [\[17\]](#page-5-0)

service and is used in combination of MAPEM for GLOSA 5

22 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-21-1"></span>**[SRS\_V2X\_10003] The V2X system's Facility layer shall support receiving**

*Description:* The MAP message decoding and handling shall be compliant to [\[17\]](#page-5-0) and [\[18\]](#page-5-1)

*Rationale:* Requirements part of the original infrastructure service profile ease the

guidance given by C-Roads requirements

Functions and Specifications release 1.2

Functions and Specifications release 1.2

implementation of day-1 scenarios

**guidance given by C-Roads requirements** d

infrastructure area

SPATEM for GLOSA

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

**MAPEM messages** d

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

**extended messages** d

and [\[18\]](#page-5-1)

crossing

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

4

<span id="page-22-1"></span>**[SRS\_V2X\_00242] The V2Xsystem shall manage CAM transmission in such a**

The V2Xsystem shall manage CAM transmission in such a way, that no outdated CAM will be transmitted. (e. g. this can happen when DCC is limiting

the transmission rate and meanwhile a newer CAM is available).

<span id="page-22-2"></span>**[SRS\_V2X\_00259] The V2X system shall manage the life time of all DENM packets**

rounded down, of ValidityDuration, RepetitionInterval and

The V2X system shall set the LifeTime field of all GBC packets to the minimum,

itsGnMaxPacketLifetime, with ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLifetime value as specified in

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

23 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

Functions and Specifications release 1.2

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-22-0"></span>**4.2.1.8 Management specifications**

–

[\[5\]](#page-4-4), Annex H.

Functionality.

**way, that no outdated CAM will be transmitted** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

<span id="page-23-1"></span>**[SRS\_V2X\_00693] The V2X system shall provide functionality for generating**

*Description:* The V2X system shall provide functionality for generating traces and path

*Description:* The V2X system shall change pseudonyms in order to support privacy. NOTE:

<span id="page-23-3"></span>**[SRS\_V2X\_00405] The V2X basic system shall support services for confidential-**

*Description:* The V2X system shall support services for confidentiality within the

<span id="page-23-0"></span>**[SRS\_V2X\_00189] The V2X system shall be able to estimate vehicle states** d

The V2X system shall be able to estimate vehicle states absolute position, heading, velocity and time reliably as long as the system is active. The vehicle state estimation shall include confidence values for position, heading and

velocity, as a standardized description of the estimation accuracy.

5

24 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

communication with the PKI entities.

<span id="page-23-2"></span>**[SRS\_V2X\_00176] The V2X system shall change pseudonyms** d

Changing of pseudonyms can be blocked.

**traces and path histories** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-29-3)*

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

**ity** d

*Supporting Material:*

histories.

–

–

–

4

<span id="page-24-0"></span>**[SRS\_V2X\_00322] The V2X system shall provide services to avoid channel con-**

*Description:* The V2X system's Decentralized Congestion Control (DCC) mechanism shall

<span id="page-24-1"></span>**[SRS\_V2X\_00323] The V2X system shall provide mitigation techniques to avoid**

*Description:* The V2X system shall provide mitigation techniques to avoid disturbing other services operating at nearby frequencies (i.e. CEN DSRC).

<span id="page-24-2"></span>**[SRS\_V2X\_00511] The V2X system shall provide services for communication to**

25 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

The V2X system shall provide services for transmitting, receiving and forwarding messages to multiple, geographically scattered and movable

see C2C-CC White Paper Decentralized Congestion Control (DCC) for Day

*Supporting Material:*

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-29-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

–

**gestion of the shared media** d

One.

–

entities.

–

be compliant to [\[19\]](#page-5-2)

**disturbing other services operating at nearby frequencies** d

**multiple, geographically scattered and movable entities** d

<span id="page-25-0"></span>**4.2.2 Remote Access Layer**

*Description:*

*Rationale:*

*Supporting Material:*

**networks.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-29-6)*

*Dependencies:* –

–

c*[\(RS\\_Main\\_01004,](#page-29-4) [RS\\_Main\\_00410\)](#page-29-5)*

systems.

–

<span id="page-25-1"></span>**[SRS\_V2X\_25001] The V2X stack shall support a Remote Access Layer** d

remote access layer. The protocol shall be defined.

advantages to power dissipation and reduces the heat.

<span id="page-25-2"></span>**[SRS\_V2X\_25002] The protocol between the Remote Access Layer and the V2X stack shall be backward compatible and support different technologies for radio**

*Use Case:* Eases the location of the remote logical unit where antenna is located.

clearly identified and supported by the protocol.

protocol stack shall still be supported.

*Use Case:* Maintainability: If new features are added to the protocol, older versions of the

26 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

It shall be possible to separate the V2X access layer function from the V2X stack and locate them in two different control or processing units or logical domains. This requires a communication between the V2X stack and the

Separating the access layer from the V2X stack allows a region-independent implementation of a logical device. This device can be lightweight and therefore placed anywhere on a vehicle, e.g. on the top of the roof. This may have

Currently, there are two standards known for V2X communication: ITS-G5 and LTE-PC5. The protocol for the communication between the Remote Access Layer and the V2X stack shall support both technologies. From the protocol data it should be clear, which technology is used so that a Remote Access Layer that may support several radio communication technologies can clearly distinguish, which one shall be used. Furthermore, the protocol shall be backward compatible. If parameters are added or removed, this should be

More than one radio communication can be supported by a Remote Access Layer. Radio communication may change in the future. For long term stability, changes in the protocol shall be supported, especially to support carry-over

<span id="page-26-0"></span>**[SRS\_V2X\_25003] The Remote Access Layer and the V2X stack shall exchange control and payload information to accomplish radio network communication.** d

*Rationale:* The payload of the V2X message does not contain radio control information. Thus, the required data need to be added to the protocol frame.

*Use Case:* Separate data processing from data transportation. Provision of control data

<span id="page-26-2"></span>**[SRS\_V2X\_26001] The V2X system shall provide selected information from a V2X**

message to the application layer and/or the vehicle network.

Not all information of a V2X message is relevant for applications in a vehicle network. Provision of reduced information can enhance the performance of a

Data elements that are provided through a V2X message shall be converted if necessary into a format common to all regions to ease the portability of

V2X message elements can be provided from different V2X stacks that has the

VariableDataPrototype) required on the vehicle network is composed of several data items from a V2X message (e.g. on one specific V2X stack). To provide a unified value to the vehicle network, the received data item is transformed into

*Description:* The V2X system shall allow to provide selected information from a V2X

*Use Case:* An OEM wants to provide selected information from the V2X system to the

<span id="page-26-3"></span>**[SRS\_V2X\_26002] Transformation of V2X message elements shall be possible** d

same meaning, but with different scaling. Or an information (as

5

27 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

**message to the application layer and/or to the vehicle network.** d

system (less data to copy).

applications. This step is optional.

a unified value for the vehicle network.

vehicle network.

–

without message payload allows to configure the radio access layer.

radio-controlled network.

Splitting up the V2X stack and the Remote Access Layer requires exchange of the message payload to be sent on the radio network plus control information required by the V2X stack and the Remote Access Layer to operate on the

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00190\)](#page-29-8)*

*Dependencies:* –

c*[\(RS\\_Main\\_00310\)](#page-29-7)*

<span id="page-26-1"></span>**4.2.3 V2X Data Manager**

–

4

<span id="page-27-0"></span>**[SRS\_V2X\_26003] It shall be possible to forward V2X messages to the vehicle**

*Rationale:* Message contents could be unpacked and used efficiently on dedicated ECUs

*Use Case:* A navigation or ADAS system may want to use MAP and SPAT information for

<span id="page-27-1"></span>**[SRS\_V2X\_26004] All elements of a V2X object shall have the same V2X message**

*Description:* All elements of a V2X object shall be obtained from one V2X message. This is

*Rationale:* The elements of a V2X object shall belong to the same message so that

*Use Case:* The speed, direction and position of a vehicle at one point in time should be

<span id="page-27-2"></span>**[SRS\_V2X\_26005] Modules in the V2X stack shall provide interfaces for module**

5

28 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

Modules in the V2X stack shall provide an interface for initialization of all states and all global variables of that module. Before initialization, the V2X stack is

that do not necessarily operate the V2X stack.

network may have always the same scaling, e.g. 1 m/s.

Vehicle speed of BSM (China) and CAM (EU) has different scaling: BSM uses 0.02 m/s and CAM uses 0.01 m/s. But the signal provided to the vehicle

The V2X system shall allow to forward the whole V2X message to the network. No ASN.1 decoding is required in this case. However, security operation shall be applied prior to the sending and only those messages shall be sent that are

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**as source** d

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00430\)](#page-29-10)*

**initialization** d

*Description:*

c*[\(RS\\_Main\\_00120\)](#page-29-9)*

**network as a whole** d

*Dependencies:* –

–

successfully verified.

important for data consistency.

made available to the network.

information is reliable.

navigation.

–

c*[\(RS\\_Main\\_00190,](#page-29-8) [RS\\_Main\\_00514\)](#page-29-3)*

–

inactive

*Rationale:* Basic functionality

4

<span id="page-28-0"></span>**[SRS\_V2X\_26006] The V2X Data Manager shall provide mathematical operations**

provided to the vehicle network in adequate scalings.

<span id="page-28-1"></span>**[SRS\_V2X\_26010] Regional V2X stack implementation shall support selective**

29 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

*Description:* The regional V2X stack shall provide interfaces to the V2X Data Manager to support the selective distribution of V2X message elements.

**distribution of V2X message data through V2X Data Manager** d

*Rationale:* Support the AUTOSAR Layered Software Architecture.

<span id="page-28-2"></span>**4.3 Non-Functional Requirements (Qualities)**

The V2X Data Manager shall allow to build data points that are derived from one or more V2X message elements (from one V2X message). Mathematical calculations may be applied to re-scale these data points. This allows to define

Data points from V2X messages (V2X message elements) from different V2X regional stacks with similar meaning but different scaling can be harmonized. In addition, it would be possible to re-scale V2X message elements that are

*Dependencies:* –

c*[\(RS\\_Main\\_00651\)](#page-29-11)*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00400\)](#page-29-13)*

*Use Case: Supporting Material:*

No content.

*Use Case:* ECU initialization

–

**to re-scale V2X message elements** d

–

c*[\(RS\\_Main\\_00060,](#page-29-12) [RS\\_Main\\_00430\)](#page-29-10)*

–

a catalog of elements.

The following table references the features specified in [\[20\]](#page-5-3) and links to the fulfillments

[\[SRS\\_V2X\\_26006\]](#page-28-0)

[\[SRS\\_V2X\\_26002\]](#page-26-3)

[\[SRS\\_V2X\\_00010\]](#page-11-3)

[\[SRS\\_V2X\\_10004\]](#page-21-2)

[\[SRS\\_V2X\\_25003\]](#page-26-0)

[\[SRS\\_V2X\\_26010\]](#page-28-1)

[\[SRS\\_V2X\\_25001\]](#page-25-1)

[\[SRS\\_V2X\\_26005\]](#page-27-2)

[\[SRS\\_V2X\\_25001\]](#page-25-1)

[\[SRS\\_V2X\\_26004\]](#page-27-1) [\[SRS\\_V2X\\_26006\]](#page-28-0)

[\[SRS\\_V2X\\_00163\]](#page-11-4) [\[SRS\\_V2X\\_00164\]](#page-11-5) [\[SRS\\_V2X\\_00174\]](#page-13-0) [\[SRS\\_V2X\\_00176\]](#page-23-2) [\[SRS\\_V2X\\_00184\]](#page-13-1) [\[SRS\\_V2X\\_00405\]](#page-23-3) [\[SRS\\_V2X\\_00406\]](#page-12-1) [\[SRS\\_V2X\\_00407\]](#page-12-2) [\[SRS\\_V2X\\_00412\]](#page-13-2) [\[SRS\\_V2X\\_00413\]](#page-13-3) [\[SRS\\_V2X\\_10101\]](#page-14-1) [\[SRS\\_V2X\\_26003\]](#page-27-0)

[\[SRS\\_V2X\\_00010\]](#page-11-3) [\[SRS\\_V2X\\_00189\]](#page-23-0) [\[SRS\\_V2X\\_00190\]](#page-15-1) [\[SRS\\_V2X\\_00193\]](#page-15-2) [\[SRS\\_V2X\\_00207\]](#page-15-3) [\[SRS\\_V2X\\_00214\]](#page-16-2) [\[SRS\\_V2X\\_00232\]](#page-16-3) [\[SRS\\_V2X\\_00242\]](#page-22-1) [\[SRS\\_V2X\\_00245\]](#page-17-1) [\[SRS\\_V2X\\_00259\]](#page-22-2) [\[SRS\\_V2X\\_00279\]](#page-18-0) [\[SRS\\_V2X\\_00280\]](#page-18-1) [\[SRS\\_V2X\\_00291\]](#page-19-1) [\[SRS\\_V2X\\_00301\]](#page-20-0) [\[SRS\\_V2X\\_00318\]](#page-20-1) [\[SRS\\_V2X\\_00322\]](#page-24-0) [\[SRS\\_V2X\\_00323\]](#page-24-1) [\[SRS\\_V2X\\_00391\]](#page-16-4) [\[SRS\\_V2X\\_00451\]](#page-17-2) [\[SRS\\_V2X\\_00511\]](#page-24-2) [\[SRS\\_V2X\\_00531\]](#page-17-3) [\[SRS\\_V2X\\_00631\]](#page-18-2) [\[SRS\\_V2X\\_00693\]](#page-23-1) [\[SRS\\_V2X\\_00711\]](#page-19-2) [\[SRS\\_V2X\\_00741\]](#page-19-3) [\[SRS\\_V2X\\_10001\]](#page-20-2) [\[SRS\\_V2X\\_10002\]](#page-21-0) [\[SRS\\_V2X\\_10003\]](#page-21-1)

<span id="page-29-0"></span>**5 Requirements Tracing**

<span id="page-29-12"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-29-2"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-29-9"></span>**[RS\_Main\_00120]** AUTOSAR shall provide means to

<span id="page-29-1"></span>**[RS\_Main\_00285]** AUTOSAR shall support protocols for

<span id="page-29-7"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical

<span id="page-29-13"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered

<span id="page-29-10"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-29-11"></span>**[RS\_Main\_00651]** AUTOSAR shall support mirroring of

networks

<span id="page-29-4"></span>**[RS\_Main\_01004]** AUTOSAR shall support standards

<span id="page-29-5"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

software architecture

<span id="page-29-6"></span>**Requirement Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[SRS\\_V2X\\_25002\]](#page-25-2)

Communication Interface

Communication Protocols

Intelligent Transportation Systems

Application Software design methods

specifications for routines commonly used by Application Software to support sharing and optimization

automotive communication standards

CAN, LIN, and FlexRay to CAN, Flex Ray, Ethernet, or proprietary

for wireless off-board communication

<span id="page-29-3"></span>**[RS\_Main\_00514]** System Security Support [\[SRS\\_V2X\\_00160\]](#page-12-0) [\[SRS\\_V2X\\_00161\]](#page-14-0)

**Table 5.1: RequirementsTracing**

30 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level

<span id="page-29-8"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[SRS\\_V2X\\_26001\]](#page-26-2) [\[SRS\\_V2X\\_26003\]](#page-27-0)

of these.

AUTOSAR provides a General Specification on Basic Software modules [\[21,](#page-5-4) SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

31 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-30-0"></span>**6 References**

<span id="page-30-1"></span>**6.1 Related specification**

BSW General], which is valid for all BSW modules.

quired specification for Vehicle-2-X communication modules.

<span id="page-31-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-31-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-31-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-31-4"></span>**A.1.3 Deleted Requirements in R23-11**

**AUTOSAR Release R22-11**

whole

<span id="page-31-6"></span>**A.2.1 Added Requirements in R22-11**

**Number Heading**

[\[SRS\\_V2X\\_25002\]](#page-25-2)

[\[SRS\\_V2X\\_25003\]](#page-26-0)

[\[SRS\\_V2X\\_26001\]](#page-26-2)

[\[SRS\\_V2X\\_26003\]](#page-27-0)

V2X message elements

[\[SRS\\_V2X\\_25001\]](#page-25-1) The V2X stack shall support a Remote Access Layer

[\[SRS\\_V2X\\_26002\]](#page-26-3) Transformation of V2X message elements shall be possible

**Number Heading**

[\[SRS\\_V2X\\_26006\]](#page-28-0)

none

none

<span id="page-31-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Changed Requirements in R23-11**

<span id="page-31-5"></span>**A.2 Traceable item history of this document according to**

The V2X Data Manager shall provide mathematical operations to re-scale

The protocol between the Remote Access Layer and the V2X stack shall be backward compatible and support different technologies for radio networks.

The Remote Access Layer and the V2X stack shall exchange control and

The V2X system shall provide selected information from a V2X message to

It shall be possible to forward V2X messages to the vehicle network as a

payload information to accomplish radio network communication.

the application layer and/or to the vehicle network.

[\[SRS\\_V2X\\_26004\]](#page-27-1) All elements of a V2X object shall have the same V2X message as source 5

32 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

4

The V2X Data Manager shall provide mathematical operations to re-scale

Regional V2X stack implementation shall support selective distribution of

The implementation of the V2X system shall follow additional guidance given

[\[SRS\\_V2X\\_26005\]](#page-27-2) Modules in the V2X stack shall provide interfaces for module initialization

V2X message data through V2X Data Manager **Table A.2: Added Requirements in R22-11**

**Table A.3: Changed Requirements in R22-11**

33 of 33 Document ID 791: AUTOSAR\_CP\_SRS\_V2XCommunication

V2X message elements

by C2C-CC requirements

**Number Heading**

**Number Heading**

<span id="page-32-0"></span>**A.2.2 Changed Requirements in R22-11**

<span id="page-32-1"></span>**A.2.3 Deleted Requirements in R22-11**

<span id="page-32-2"></span>**A.2.4 Added Constraints in R22-11**

<span id="page-32-3"></span>**A.2.5 Changed Constraints in R22-11**

<span id="page-32-4"></span>**A.2.6 Deleted Constraints in R22-11**

[\[SRS\\_V2X\\_26006\]](#page-28-0)

[\[SRS\\_V2X\\_26010\]](#page-28-1)

[\[SRS\\_V2X\\_00010\]](#page-11-3)

none

none

none

none