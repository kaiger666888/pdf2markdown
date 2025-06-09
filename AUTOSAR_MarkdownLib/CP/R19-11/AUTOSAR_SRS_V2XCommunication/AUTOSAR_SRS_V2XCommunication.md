• Major rework of document

• Minor corrections

and MAPEM

• Initial Release

• Editorial changes

Final to published

references according BSP V1.3

• Changed Document Status from

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

C-Roads messages IVIM, SPATEM

• Adding requirements for the

**Document Title** Requirements on Vehicle-2-X

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

1 of 29

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 791

communication

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 29

writing from the publisher.

[1 Scope of Document](#page-7-0) 8

[2 Conventions to be used](#page-7-1) 8

[3 Acronyms and abbreviations](#page-9-0) 10

[4 Requirements Specification](#page-10-0) 11

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 General](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [\[SRS\\_V2X\\_00010\] The implementation of the V2X system shall](#page-11-2)

[4.2.2 Security](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [\[SRS\\_V2X\\_00163\] The "verification" of a message shall comprise](#page-11-4)

[\[SRS\\_V2X\\_00164\] The V2X system shall only forward verified](#page-11-5)

[\[SRS\\_V2X\\_00160\] The V2X system shall use end-to-end security](#page-12-0)

[\[SRS\\_V2X\\_00406\] The end-to-end security envelope shall be gen-](#page-12-1)

[\[SRS\\_V2X\\_00407\] The signature in the end-to-end security enve-](#page-12-2)

[\[SRS\\_V2X\\_00174\] The V2X system shall support key origin au-](#page-13-0)

[\[SRS\\_V2X\\_00412\] The V2X system shall inform the driver about](#page-13-1)

[\[SRS\\_V2X\\_00413\] The V2X system shall inform the driver about](#page-13-2)

[\[SRS\\_V2X\\_00184\] The V2X system shall allow applications to](#page-14-0)

[\[SRS\\_V2X\\_00161\] The V2X system shall employ the security en-](#page-14-1)

[\[SRS\\_V2X\\_10101\] The V2X system shall follow the recommenda-](#page-14-2)

— AUTOSAR CONFIDENTIAL —

[follow additional guidance given by C2C-CC require-](#page-11-2)

[at least cryptographic verification of the message's](#page-11-4)

[ments](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[signature](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . 12

[messages](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . 12

[for communication to external entities](#page-12-0) . . . . . . . . 13

[erated depending on the message type](#page-12-1) . . . . . . . 13

[certificate\)](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[quests](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[the expiration of the pseudonym certificates](#page-13-1) . . . . . 14

[the expiration of the Long Term Certificates](#page-13-2) . . . . . 14

[block the pseudonym change](#page-14-0) . . . . . . . . . . . . . 15

[velope on its Network layer](#page-14-1) . . . . . . . . . . . . . . 15

[Security Policy](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

[tions of European Certificate Policy and of European](#page-14-2)

[lope shall be generated using a private key corre](#page-12-2)[sponding to a valid authorization ticket \(pseudonym](#page-12-2)

[thentication for the new \(long-term or pseudonym\)](#page-13-0) [public keys that are provided in certificate signing re-](#page-13-0)

[2.1 Document Conventions](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2 Requirements structure](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Table of Contents**

3 of 29

[a consistent manner](#page-15-1) . . . . . . . . . . . . . . . . . . 16

[base shall be estimated](#page-15-2) . . . . . . . . . . . . . . . . 16

[activate transmission of CAMs](#page-16-1) . . . . . . . . . . . . 17

[compliant](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . 17

[zone stations in vicinity](#page-17-0) . . . . . . . . . . . . . . . . . 18

[pliant to the ETSI Harmonized Channel Specifications](#page-17-1) 18

[transmission power control](#page-17-2) . . . . . . . . . . . . . . 18

[port addressing based on geographic coordinates](#page-18-1) . 19

[ant Basic Transport Protocol](#page-18-2) . . . . . . . . . . . . . . 19

[gular and ellipsoidal geographical areas](#page-18-3) . . . . . . . 19

[ods to calculate the distance between two coordinates](#page-19-0) 20

[Awareness Basic Service](#page-19-2) . . . . . . . . . . . . . . . 20

[valid postion and time](#page-20-0) . . . . . . . . . . . . . . . . . 21

[Environmental Notification Basic Service](#page-20-1) . . . . . . . 21

[DENM repetition](#page-20-2) . . . . . . . . . . . . . . . . . . . . 21

[traces and path histories](#page-21-0) . . . . . . . . . . . . . . . . 22

[receiving IVI messages](#page-21-1) . . . . . . . . . . . . . . . . 22

[ments](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 22

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

[follow additional guidance given by C-Roads require-](#page-21-2)

[be compliant to ETSI Specification of Cooperative](#page-19-2)

[compliant to ETSI Specifications of Decentralized](#page-20-1)

[4.2.3 Position and Timing](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [\[SRS\\_V2X\\_00190\] The V2X system shall handle vehicle states in](#page-15-1)

[\[SRS\\_V2X\\_00207\] The difference between Station clock and time](#page-15-2)

[4.2.5 Access Layer](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[SRS\\_V2X\\_00391\] The V2X system's access layer shall be ITS-G5](#page-16-3)

[\[SRS\\_V2X\\_00232\] The V2X system shall cooperate with tolling](#page-17-0)

[\[SRS\\_V2X\\_00451\] The V2X system's access layer shall be com-](#page-17-1)

[\[SRS\\_V2X\\_00245\] The V2X system shall support per-packet](#page-17-2)

[4.2.6 Network and Transport Layer](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [\[SRS\\_V2X\\_00531\] The V2X system's Networking Layer shall sup-](#page-18-1)

[\[SRS\\_V2X\\_00631\] The V2X system shall support an ETSI compli-](#page-18-2)

[\[SRS\\_V2X\\_00279\] The V2X system shall support circular, rectan-](#page-18-3)

[\[SRS\\_V2X\\_00280\] The V2X system shall use high-accuracy meth-](#page-19-0)

[4.2.7 Facility Layer](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [\[SRS\\_V2X\\_00711\] The V2X system's CA basic service shall](#page-19-2)

[\[SRS\\_V2X\\_00291\] The V2X system shall only send messages with](#page-20-0)

[\[SRS\\_V2X\\_00741\] The V2X system's DEN basic service shall be](#page-20-1)

[\[SRS\\_V2X\\_00301\] The V2X system's Facility Layer shall handle](#page-20-2)

[\[SRS\\_V2X\\_00318\] The V2X system's Facility Layer shall generate](#page-21-0)

[\[SRS\\_V2X\\_10001\] The V2X system's Facility layer shall support](#page-21-1)

[\[SRS\\_V2X\\_10002\] The implementation of the V2X system shall](#page-21-2)

— AUTOSAR CONFIDENTIAL —

4 of 29

[\[SRS\\_V2X\\_00193\] The V2X system shall use ITS time as time base](#page-15-3) 16 [4.2.4 System behavior](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[SRS\\_V2X\\_00214\] The V2X system shall allow applications to de-](#page-16-1)

[receiving MAPEM messages](#page-22-0) . . . . . . . . . . . . . 23

[receiving SPAT extended messages](#page-22-1) . . . . . . . . . 23

[transmitted](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24

[all DENM packets](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24

[generating traces and path histories](#page-24-0) . . . . . . . . . 25

[for confidentiality](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25

[cle states](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26

[channel congestion of the shared media](#page-25-1) . . . . . . . 26

[nearby frequencies](#page-25-2) . . . . . . . . . . . . . . . . . . . 26

[movable entities](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

[niques to avoid disturbing other services operating at](#page-25-2)

[munication to multiple, geographically scattered and](#page-26-0)

[sion in such a way, that no outdated CAM will be](#page-23-1)

[\[SRS\\_V2X\\_10003\] The V2X system's Facility layer shall support](#page-22-0)

[\[SRS\\_V2X\\_10004\] The V2X system's Facility layer shall support](#page-22-1)

[4.2.8 Management specifications](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [\[SRS\\_V2X\\_00242\] The V2Xsystem shall manage CAM transmis-](#page-23-1)

[\[SRS\\_V2X\\_00259\] The V2X system shall manage the life time of](#page-23-2)

[\[SRS\\_V2X\\_00693\] The V2X system shall provide functionality for](#page-24-0)

[\[SRS\\_V2X\\_00405\] The V2X basic system shall support services](#page-24-2)

[\[SRS\\_V2X\\_00189\] The V2X system shall be able to estimate vehi-](#page-25-0)

[\[SRS\\_V2X\\_00322\] The V2X system shall provide services to avoid](#page-25-1)

[\[SRS\\_V2X\\_00323\] The V2X system shall provide mitigation tech-](#page-25-2)

[\[SRS\\_V2X\\_00511\] The V2X system shall provide services for com-](#page-26-0)

[4.3 Non-Functional Requirements \(Qualities\)](#page-26-1) . . . . . . . . . . . . . . . . . 27

[5 Requirements Tracing](#page-26-2) 27

[6 References](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

5 of 29

[6.1 Related specification](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[\[SRS\\_V2X\\_00176\] The V2X system shall change pseudonyms](#page-24-1) . . 25

**Bibliography**

<span id="page-5-1"></span>[2] Glossary

tecture

2017

band

6 of 29

Basic Service

<span id="page-5-0"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

the 5 GHz frequency range

mental Notification Basic Service

AUTOSAR\_TPS\_StandardizationTemplate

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

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

<span id="page-5-13"></span><span id="page-5-12"></span>[13] EN 302 931 V1.1.1: Vehicular Communications; Geographical Area Definition

port Protocols; Sub-part 1: Basic Transport Protocols

requirements; Applications and facilities layer common data dictionary

for Intelligent Transport Systems operating in the 5 GHz frequency band

<span id="page-6-1"></span><span id="page-6-0"></span>[17] C-Roads Profile V1.2: C-ITS Infrastructure Functions and Specifications

quirements for infrastructure services

<span id="page-6-4"></span>[21] General Specification of Basic Software Modules

<span id="page-6-3"></span>[20] Requirements on AUTOSAR Features

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_RS\_Features

[18] TS 103 301 V1.2.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication re-

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

<span id="page-6-2"></span>[19] C2C-CC White Paper Decentralized Congestion Control (DCC) for Day One

nications

7 of 29

This document specifies requirements on Vehicle-2-X communication. It shall be used

The representation of requirements in AUTOSAR documents follows the table specified

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

as a basis for each requirements document inside the Vehicle-2-X stack.

<span id="page-7-0"></span>**1 Scope of Document**

<span id="page-7-1"></span>**2 Conventions to be used**

<span id="page-7-2"></span>**2.1 Document Conventions**

document are to be interpreted as follows.

in [TPS\_STDT\_00078].

([\[1\]](#page-5-0)).

Traceability ([\[1\]](#page-5-0)).

force of these words.

the specification.

different course.

8 of 29

and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

this label.

provides.)

another vendor may omit the same item.

<span id="page-8-0"></span>**2.2 Requirements structure**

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

9 of 29

• Initialization

the following headlines (where applicable):

<span id="page-9-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-5-1).

BTP Basic Transport Protocol [1]

CA Cooperative awareness

DPID DCC profile identifier

C2C-CC Car2Car communications Consortium

CAM Cooperative awareness message [2]

DENM Decentralized event notification message [3]

DSRC Dedicated Short Range communications EDCA Enhanced distributed channel access

GLOSA Green Light Optimized Speed Advisory

IVIM Infrastructure to Vehicle Information Message

SPATEM Signal Phase And Timing Extended Message

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

DCC Decentralized Congestion Control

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

POI Point of Interest PTD Probe Traffic Data RLT Road and Lane Topology SCF Store Carry Forward SHB Single Hop Broadcast SPAT Signal Phase and Timing SPAT Signal Phase And Timing

LF Low frequency LLC Logical Link Control

GPS Global positioning system HSM Hardware security module

ITS Intelligent Transport Systems

LTCA Long-Term Certificate Authority

MAPEM MAP (topology) Extended Message

PCA Pseudonym Certificate Authority

MAC Medium Access Control

PKI Public key infrastructure

TAL Trust Assurance Level

TLM Traffic Light Maneuver

TC Traffic class

10 of 29

MHP Maximum Hop limit NDL Network Design limits

The glossary below includes acronyms and abbreviations relevant to the V2x-stack that

**Abbreviation / Acronym: Description:**

<span id="page-10-0"></span>**4 Requirements Specification**

file can communicate/understand each other

<span id="page-10-1"></span>**4.1 Functional Overview**

ponents

11 of 29

for intra-sub-system interoperability.

nication.

**Table 3.1: Acronyms and Abbreviations**

This chapter describes all requirements driving the work to define Vehicle-2-X commu-

The European architecture for Cooperative Intelligent Transport System (C-ITS), outlined in [\[3\]](#page-5-2), defines four ITS sub-systems; vehicle, roadside, personal, and central. For all of that sub-systems a common ITS-S reference architecture is described, which offers different implementation options. Each option is further defined by one or more

For interoperability, each sub-system requires a specific set of standards, called system profile, defining in which way possible options are implemented. Thus the system profile describes external interfaces matching those of other sub-systems where communication is intended. Interoperability again can be distinguished between two types:

• Inter-sub-system interoperability i.e. sub-systems implementing the system pro-

• Intra-sub-system interoperability (interoperability of components within an ITS subsystem), i.e., the sub-system consists of completely interchangeable com-

Each type of interoperability provides benefits for the system, but comes with a certain effort to achieve this interoperability. Inter-sub-system interoperability requires a precise definition of the external interfaces, but can leave room for different implementations within the sub-system, which encourages innovation and competitive differentiation. Intra-sub-system interoperability requires a much higher degree of standardization within the sub-system, and allows customers to select among the best suppliers for each individual component within the sub-system. If intra-sub-system interoperability is not achieved, customers can only order complete sub-systems. Given the C2C-CC plans of a fast and wide deployment, it is important to start the internal development and purchasing processes within the different OEMs as soon as possible. Given this timeframe, the C2C-CC aims for inter-sub-system interoperability, and not

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

standards, contributed by different Standards Developing Organizations (SDOs).

The requirements in this section all concern how the Access layer interacts with the other modules inside the *Wireless/Off-board communication stack*. The AUTOSAR

NOTE: The *Authorisation Ticket* (AT) is referred to as *Pseudonym* in this document. The *Enrolment Certificate* is referred to as *Long-Term Certificate* in this document.

<span id="page-11-2"></span>**[SRS\_V2X\_00010] The implementation of the V2X system shall follow additional**

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

<span id="page-11-4"></span>**[SRS\_V2X\_00163] The "verification" of a message shall comprise at least cryp-**

*Description:* The "verification" of a message shall comprise at least cryptographic

<span id="page-11-5"></span>**[SRS\_V2X\_00164] The V2X system shall only forward verified messages** d

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

verification of the message's signature.

*Rationale:* Requirements part of the original C2C-CC Basic System Profile ease the

guidance given by C2C-CC requirements

implementation of day-1 scenarios

**tographic verification of the message's signature** d

architecture defines all interactions to occur over a *standardized interface*.

<span id="page-11-0"></span>**4.2 Functional Requirements**

**guidance given by C2C-CC requirements** d

–

–

<span id="page-11-1"></span>**4.2.1 General**

*Type:* Valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

<span id="page-11-3"></span>**4.2.2 Security**

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

*Supporting Material:*

12 of 29

*Supporting Material:*

*Description:* The V2X system shall only forward verified messages in the ITS-G5 network.

<span id="page-12-0"></span>**[SRS\_V2X\_00160] The V2X system shall use end-to-end security for communi-**

*Description:* The V2X system shall use one end-to-end security envelope per message

see TS 103 097: Security Header and Certificate Formats.

<span id="page-12-1"></span>**[SRS\_V2X\_00406] The end-to-end security envelope shall be generated depend-**

see TS 103 097: Security Header and Certificate Formats.

**[SRS\_V2X\_00407] The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

a CAM, DENM or other message is processed.

The end-to-end security envelope shall be generated according to the security profiles specified in clause 7.1.1, 7.1.2, and 7.1.3 in [\[4\]](#page-5-3), depending on whether

*Type:* Valid

–

according to [\[4\]](#page-5-3).

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**cation to external entities** d

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**ing on the message type** d

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-12-2"></span>c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**(pseudonym certificate)** d

*Supporting Material:*

*Description:*

*Supporting Material:*

13 of 29

*Supporting Material:*

The signature in the end-to-end security envelope shall be generated using a private key corresponding to a valid authorization ticket (pseudonym certificate)

see TS 103 097: Security Header and Certificate Formats.

**[SRS\_V2X\_00174] The V2X system shall support key origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate**

*Description:* The V2X system shall support key origin authentication for the new (long-term

**[SRS\_V2X\_00412] The V2X system shall inform the driver about the expiration of**

*Description:* The driver shall be informed in advance about the expiration of the pseudonym

<span id="page-13-2"></span>**[SRS\_V2X\_00413] The V2X system shall inform the driver about the expiration of**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

or pseudonym) public keys that are provided in certificate signing requests.

according to clause 7.2.1 in [\[4\]](#page-5-3).

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**signing requests** d

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00514\)](#page-27-3)*

–

certificates.

–

**the pseudonym certificates** d

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**the Long Term Certificates** d

*Supporting Material:*

14 of 29

*Supporting Material:*

*Type:* Valid

*Description:*

*Supporting Material:*

*Description:* The driver shall be informed in advance about the expiration of the Long Term

<span id="page-14-0"></span>**[SRS\_V2X\_00184] The V2X system shall allow applications to block the**

for at most vSECMaxChangeBlockingTime. Exception:

<span id="page-14-1"></span>**[SRS\_V2X\_00161] The V2X system shall employ the security envelope on its Net-**

Headers, GN Basic Header is not content of the envelope.

The V2X system shall employ the security envelope on its Network layer according to [\[5\]](#page-5-4). The security envelope covers GN Common and Extended

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-14-2"></span>**[SRS\_V2X\_10101] The V2X system shall follow the recommendations of Euro-**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

• Validity of the pseudonym expired • Collision of pseudonym identifiers

Applications shall be able to block the pseudonym change indefinitely, if the vehicle is stationary. In other cases, applications shall only be able to block it

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

**pseudonym change** d

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

*Supporting Material:*

*Description:*

*Supporting Material:*

**work layer** d

*Description:*

*Supporting Material:*

15 of 29

Certificates.

–

–

Functionality.

**pean Certificate Policy and of European Security Policy** d

*Description:* The V2X system shall follow the recommendations of European Certificate

<span id="page-15-1"></span>**[SRS\_V2X\_00190] The V2X system shall handle vehicle states in a consistent**

<span id="page-15-2"></span>**[SRS\_V2X\_00207] The difference between Station clock and time base shall be**

maximum difference of abs(Station clock time - time base) = > vPoTiMaxTimeDiff, it does not allow the (ITS) system to be active.

<span id="page-15-3"></span>**[SRS\_V2X\_00193] The V2X system shall use ITS time as time base** d

— AUTOSAR CONFIDENTIAL —

see Certificate Policy for Deployment and Operation of European Cooperative Intelligent Transport Systems (C-ITS) and Security Policy; Governance

Framework for Deployment and Operation of European Cooperative Intelligent

The vehicle states, i.e. position, time, heading and velocity, shall be consistent. Vehicle state values are consistent if they refer to the same position and time

The difference between Station clock and time base shall be estimated. If the

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

Policy [\[6\]](#page-5-5) and of European Security Policy [\[7\]](#page-5-6).

Transport Systems (C-ITS).

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

<span id="page-15-0"></span>**4.2.3 Position and Timing**

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

instant.

–

–

*Supporting Material:*

**manner** d

*Description:*

*Supporting Material:*

**estimated** d

*Description:*

*Supporting Material:*

16 of 29

The V2X system shall use ITS time as time base. Defined as a time based on TAI (Temps Atomique International, International Atomic Time), a high-precision atomic coordinate time standard. Epoch of this time is set to 1.1.2004, 00:00 UTC. Timestamps (as defined in [\[8\]](#page-5-7)) are counted as milliseconds since epoch

see TS 102 894-2: Intelligent Transport Systems (ITS); Users and applications

requirements; Applications and facilities layer common data dictionary.

The application is allowed to deactivate the transmission of CAMs only in special non-safety related contexts. The default operation mode is always

<span id="page-16-1"></span>**[SRS\_V2X\_00214] The V2X system shall allow applications to deactivate trans-**

<span id="page-16-3"></span>**[SRS\_V2X\_00391] The V2X system's access layer shall be ITS-G5 compliant** d

5

— AUTOSAR CONFIDENTIAL —

frequency band 5855 MHz to 5925 MHz.

The V2X system's access layer shall be compliant to [\[9\]](#page-5-8) (ITS-G5) providing services for communicating with other ITS-S by using ITS-G5, operating in the

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

A precise timestamp is needed not only for time synchronization but also implies that system states are valid at precisely that point in time, i.e., that the

vehicle states stay consistent

working in a safety relevant context

*Type:* Valid

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

**mission of CAMs** d

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

<span id="page-16-2"></span>**4.2.5 Access Layer**

*Type:* Valid

*Description:*

17 of 29

–

*Description:*

*Supporting Material:*

*Type:* Valid

<span id="page-16-0"></span>**4.2.4 System behavior**

4

<span id="page-17-0"></span>**[SRS\_V2X\_00232] The V2X system shall cooperate with tolling zone stations in**

*Description:* The V2X system shall use at least the Detect and Avoid method, specified in [\[10\]](#page-5-9), based on the tolling zone announcement messages.

(ITS) operating in the 5 GHz frequency range.

see EN 302 663: Intelligent Transport Systems (ITS); Access layer specification for Intelligent Transport Systems operating in the 5 GHz frequency band.

see TS 102 792: Intelligent Transport Systems (ITS); Mitigation techniques to

Communication (CEN DSRC) equipment and Intelligent Transport Systems

see TS 102 724: Intelligent Transport Systems (ITS); Harmonized Channel Specifications for Intelligent Transport Systems operating in the 5 GHz

avoid interference between European CEN Dedicated Short Range

<span id="page-17-1"></span>**[SRS\_V2X\_00451] The V2X system's access layer shall be compliant to the ETSI**

*Description:* The V2X system's access layer shall be compliant to [\[11\]](#page-5-10) (Harmonized Channel

**[SRS\_V2X\_00245] The V2X system shall support per-packet transmission power**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-17-2"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Supporting Material:*

**control** d

18 of 29

**Harmonized Channel Specifications** d

Specifications).

frequency band.

*Supporting Material:*

*Supporting Material:*

**vicinity** d

The V2X system shall support per-packet transmission power control. NOTE: PTx may depend on the current state (i.e., relaxed, active or restrictive) and on

<span id="page-18-1"></span>**[SRS\_V2X\_00531] The V2X system's Networking Layer shall support addressing**

*Description:* The V2X system's GeoNetworking shall be compliant to [\[5\]](#page-5-4). In addition, Packet Repetition at GeoNetworking level shall not be used.

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

see EN 302 636-5-1: Vehicular Communication; Geonetworking; Part 5:

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

**[SRS\_V2X\_00631] The V2X system shall support an ETSI compliant Basic Trans-**

Transport Protocols; Sub-part 1: Basic Transport Protocols.

<span id="page-18-3"></span>**[SRS\_V2X\_00279] The V2X system shall support circular, rectangular and ellip-**

— AUTOSAR CONFIDENTIAL —

*Description:* The V2X system's Basic Transport Protocol shall be compliant to [\[12\]](#page-5-11).

DCC\_Profile (i.e, DP0, DP1, etc).

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-18-2"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

**soidal geographical areas** d

**port Protocol** d

*Supporting Material:*

19 of 29

*Supporting Material:*

–

<span id="page-18-0"></span>**4.2.6 Network and Transport Layer**

**based on geographic coordinates** d

Functionality.

*Description:*

*Supporting Material:*

The V2X system shall support circular, rectangular and ellipsoidal geographical areas. Each application will specify one of the above geographical area types which will be indicated through the GeoNetworking header as specified in [\[5\]](#page-5-4).

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

When a V2X system calculates the distance between two positions using GNSS coordinates (e.g. for PathDeltaPoints or in case of circular relevance area), it is recommended that the great-circle or orthodromic distance method

is used. Thereby, care shall be taken to avoid large rounding errors on low-precision floating point systems; these can be avoided, e.g., with the haversine formula. In case the relevance area is an ellipse or a rectangle, then the cartesian coordinates of the area center and of the current position need to be calculated for assessing whether to hop the packet as specified in [\[13\]](#page-5-12); for this purpose it is recommended to use the Local Tangent Plane method, or

see EN 302 931: Vehicular Communications; Geographical Area Definition.

<span id="page-19-2"></span>**[SRS\_V2X\_00711] The V2X system's CA basic service shall be compliant to ETSI**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

**Specification of Cooperative Awareness Basic Service** d

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

**[SRS\_V2X\_00280] The V2X system shall use high-accuracy methods to calculate**

another method delivering the same accuracy.

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-19-0"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Description:*

*Supporting Material:*

20 of 29

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

<span id="page-19-1"></span>**4.2.7 Facility Layer**

Functionality.

**the distance between two coordinates** d

*Description:*

*Supporting Material:*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-20-0"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Supporting Material:*

**and time** d

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Supporting Material:*

d

21 of 29

–

*Description:* The V2X system's CA basic service shall be compliant to [\[14\]](#page-5-13).

Cooperative Awareness Basic Service.

at least 95% of datasets.

see EN 302 637-2: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of

**[SRS\_V2X\_00291] The V2X system shall only send messages with valid postion**

A V2X system shall transmit CAM messages as long as position and time

• Under optimal GNSS conditions and normal driving dynamics, the

• The Station clock shall be within 20 ms to ITS time, i.e. Delta t =

confidence values shall be equal to or lower than the following values in

information are available and within specified limits. That means:

abs(Station clock time - ITS time) < 20 ms.

<span id="page-20-1"></span>**[SRS\_V2X\_00741] The V2X system's DEN basic service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service** d

> see EN 302 637-3Â : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

Decentralized Environmental Notification Basic Service.

<span id="page-20-2"></span>**[SRS\_V2X\_00301] The V2X system's Facility Layer shall handle DENM repetition**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

*Description:* The V2X system's DEN basic service shall be compliant to [\[15\]](#page-5-14).

*Description:* The DENM repetition shall be done by the DEN basic service as specified in

Decentralized Environmental Notification Basic Service.

**[SRS\_V2X\_00318] The V2X system's Facility Layer shall generate traces and path**

*Description:* The traces and path histories used by the V2X system shall be generated using the Design Method One as specified in [\[16\]](#page-5-15) Appendix A.5.

<span id="page-21-1"></span>**[SRS\_V2X\_10001] The V2X system's Facility layer shall support receiving IVI**

*Description:* The IVI message decoding and handling shall be compliant to [\[17\]](#page-6-0) and [\[18\]](#page-6-1)

works (ETSI TS 103 301)

**guidance given by C-Roads requirements** d

Functions and Specifications release 1.2

see SAE J2945/1, Appendix A.5: PATH HISTORY REFERENCE DESIGN

An IVIM supports mandatory and advisory road signage such as contextual speeds and road works warnings. Use Case: IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road

IVIM either provides information of physical road signs such as static or variable road signs, virtual signs or road works (ETSI TS 103 301)

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

<span id="page-21-2"></span>**[SRS\_V2X\_10002] The implementation of the V2X system shall follow additional**

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

see EN 302 637-3Â : Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-21-0"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Supporting Material:*

**histories** d

*Supporting Material:*

**messages** d

*Rationale:*

*Supporting Material:*

22 of 29

[\[15\]](#page-5-14).

*Description:* The AUTOSAR modules implementing the V2X system shall follow additional

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

<span id="page-22-0"></span>**[SRS\_V2X\_10003] The V2X system's Facility layer shall support receiving**

*Description:* The MAP message decoding and handling shall be compliant to [\[17\]](#page-6-0) and [\[18\]](#page-6-1)

A MAPEM provides a digital topological map, which defines the topology of an

MAPEM includes the lane topology for e.g. vehicles, bicycles, parking, public

maneuvers within an intersection area or a road segment. (ETSI TS 103 301) MAPEM is used in the context of RLT service and is used in combination of

transportation and the paths for pedestrian crossings and the allowed

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

<span id="page-22-1"></span>**[SRS\_V2X\_10004] The V2X system's Facility layer shall support receiving SPAT**

*Description:* The SPAT extended message decoding and handling shall be compliant to [\[17\]](#page-6-0)

5

— AUTOSAR CONFIDENTIAL —

A SPATEM provides in real-time information about the operational states of the traffic light controller, the current signal state, the residual time of the state before changing to the next state, the allowed maneuvers and aids with

5

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

*Rationale:* Requirements part of the original infrastructure service profile ease the

guidance given by C-Roads requirements

Functions and Specifications release 1.2

Functions and Specifications release 1.2

infrastructure area

SPATEM for GLOSA

implementation of day-1 scenarios

*Type:* Valid

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

**MAPEM messages** d

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

**extended messages** d

*Type:* Valid

and [\[18\]](#page-6-1)

crossing

*Type:* Valid

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

23 of 29

4

service and is used in combination of MAPEM for GLOSA

<span id="page-23-1"></span>**[SRS\_V2X\_00242] The V2Xsystem shall manage CAM transmission in such a**

The V2Xsystem shall manage CAM transmission in such a way, that no outdated CAM will be transmitted. (e. g. this can happen when DCC is limiting

the transmission rate and meanwhile a newer CAM is available).

<span id="page-23-2"></span>**[SRS\_V2X\_00259] The V2X system shall manage the life time of all DENM packets**

rounded down, of ValidityDuration, RepetitionInterval and

5

— AUTOSAR CONFIDENTIAL —

The V2X system shall set the LifeTime field of all GBC packets to the minimum,

itsGnMaxPacketLifetime, with ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLifetime value as specified in

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

Functions and Specifications release 1.2

see ETSI TS 103 301: Facilities layer protocols and communication requirements for infrastructure services and C-Roads C-ITS Infrastructure

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* –

*Description:*

*Supporting Material:*

*Description:*

24 of 29

d

<span id="page-23-0"></span>**4.2.8 Management specifications**

–

[\[5\]](#page-5-4), Annex H.

**way, that no outdated CAM will be transmitted** d

*Supporting Material:*

4 The TLM service includes safety-related information for supporting traffic participants (vehicles, pedestrians, etc.) to execute safe maneuvers in an intersection area. The goal is to enter and exit an intersection "conflict area" in a controlled way. (ETSI 103 301) . SPATEM is used in the context of TLM

4

Geographical addressing and forwarding for point-to-point and point-to-multipoint communications; Sub-part 1: Media-Independent

**[SRS\_V2X\_00693] The V2X system shall provide functionality for generating**

*Description:* The V2X system shall provide functionality for generating traces and path

*Description:* The V2X system shall change pseudonyms in order to support privacy. NOTE:

<span id="page-24-2"></span>**[SRS\_V2X\_00405] The V2X basic system shall support services for confidential-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

*Description:* The V2X system shall support services for confidentiality within the

communication with the PKI entities.

<span id="page-24-1"></span>**[SRS\_V2X\_00176] The V2X system shall change pseudonyms** d

Changing of pseudonyms can be blocked.

see EN 302 636-4-1: Vehicular Communication; Geonetworking; Part 4

*Use Case:* –

<span id="page-24-0"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

**traces and path histories** d

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00514\)](#page-27-3)*

*Type:* Valid

*Rationale:* – *Dependencies:* –

*Supporting Material:*

**ity** d

25 of 29

*Supporting Material:*

Functionality.

histories.

–

–

*Supporting Material:*

4

**[SRS\_V2X\_00189] The V2X system shall be able to estimate vehicle states** d

The V2X system shall be able to estimate vehicle states absolute position, heading, velocity and time reliably as long as the system is active. The vehicle state estimation shall include confidence values for position, heading and

velocity, as a standardized description of the estimation accuracy.

**[SRS\_V2X\_00322] The V2X system shall provide services to avoid channel con-**

*Description:* The V2X system's Decentralized Congestion Control (DCC) mechanism shall

<span id="page-25-2"></span>**[SRS\_V2X\_00323] The V2X system shall provide mitigation techniques to avoid**

*Description:* The V2X system shall provide mitigation techniques to avoid disturbing other services operating at nearby frequencies (i.e. CEN DSRC).

5

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

see C2C-CC White Paper Decentralized Congestion Control (DCC) for Day

*Use Case:* –

<span id="page-25-0"></span>c*[\(RS\\_Main\\_00514\)](#page-27-3)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

<span id="page-25-1"></span>c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

*Type:* Valid

*Rationale:* –

26 of 29

*Supporting Material:*

–

–

**gestion of the shared media** d

be compliant to [\[19\]](#page-6-2)

**disturbing other services operating at nearby frequencies** d

One.

*Supporting Material:*

*Description:*

*Supporting Material:*

4

**[SRS\_V2X\_00511] The V2X system shall provide services for communication to**

The following table references the features specified in [\[20\]](#page-6-3) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

**Feature Description Satisfied by**

The V2X system shall provide services for transmitting, receiving and forwarding messages to multiple, geographically scattered and movable

**multiple, geographically scattered and movable entities** d

<span id="page-26-1"></span>**4.3 Non-Functional Requirements (Qualities)**

*Dependencies:* – *Use Case:* –

*Type:* Valid

*Rationale:* – *Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00285\)](#page-27-2)*

–

<span id="page-26-0"></span>c*[\(RS\\_Main\\_00285,](#page-27-2) [RS\\_Main\\_00505\)](#page-27-4)*

entities.

–

<span id="page-26-2"></span>**5 Requirements Tracing**

*Supporting Material:*

*Description:*

*Supporting Material:*

of these.

27 of 29

<span id="page-27-2"></span>**[RS\_Main\_00285]** No description [\[SRS\\_V2X\\_00010\]](#page-11-2)

<span id="page-27-4"></span>**[RS\_Main\_00505]** No description [\[SRS\\_V2X\\_00323\]](#page-25-2)

AUTOSAR provides a General Specification on Basic Software modules [\[21,](#page-6-4) SWS

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

<span id="page-27-3"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

<span id="page-27-0"></span>**6 References**

28 of 29

<span id="page-27-1"></span>**6.1 Related specification**

BSW General], which is valid for all BSW modules.

AUTOSAR CP R19-11

[\[SRS\\_V2X\\_00189\]](#page-25-0) [\[SRS\\_V2X\\_00190\]](#page-15-1) [\[SRS\\_V2X\\_00193\]](#page-15-3) [\[SRS\\_V2X\\_00207\]](#page-15-2) [\[SRS\\_V2X\\_00214\]](#page-16-1) [\[SRS\\_V2X\\_00232\]](#page-17-0) [\[SRS\\_V2X\\_00242\]](#page-23-1) [\[SRS\\_V2X\\_00245\]](#page-17-2) [\[SRS\\_V2X\\_00259\]](#page-23-2) [\[SRS\\_V2X\\_00279\]](#page-18-3) [\[SRS\\_V2X\\_00280\]](#page-19-0) [\[SRS\\_V2X\\_00291\]](#page-20-0) [\[SRS\\_V2X\\_00301\]](#page-20-2) [\[SRS\\_V2X\\_00318\]](#page-21-0) [\[SRS\\_V2X\\_00322\]](#page-25-1) [\[SRS\\_V2X\\_00323\]](#page-25-2) [\[SRS\\_V2X\\_00391\]](#page-16-3) [\[SRS\\_V2X\\_00451\]](#page-17-1) [\[SRS\\_V2X\\_00511\]](#page-26-0) [\[SRS\\_V2X\\_00531\]](#page-18-1) [\[SRS\\_V2X\\_00631\]](#page-18-2) [\[SRS\\_V2X\\_00693\]](#page-24-0) [\[SRS\\_V2X\\_00711\]](#page-19-2) [\[SRS\\_V2X\\_00741\]](#page-20-1) [\[SRS\\_V2X\\_10001\]](#page-21-1) [\[SRS\\_V2X\\_10002\]](#page-21-2) [\[SRS\\_V2X\\_10003\]](#page-22-0) [\[SRS\\_V2X\\_10004\]](#page-22-1)

[\[SRS\\_V2X\\_00160\]](#page-12-0) [\[SRS\\_V2X\\_00161\]](#page-14-1) [\[SRS\\_V2X\\_00163\]](#page-11-4) [\[SRS\\_V2X\\_00164\]](#page-11-5) [\[SRS\\_V2X\\_00174\]](#page-13-0) [\[SRS\\_V2X\\_00176\]](#page-24-1) [\[SRS\\_V2X\\_00184\]](#page-14-0) [\[SRS\\_V2X\\_00405\]](#page-24-2) [\[SRS\\_V2X\\_00406\]](#page-12-1) [\[SRS\\_V2X\\_00407\]](#page-12-2) [\[SRS\\_V2X\\_00412\]](#page-13-1) [\[SRS\\_V2X\\_00413\]](#page-13-2) [\[SRS\\_V2X\\_10101\]](#page-14-2)

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 791: AUTOSAR\_SRS\_V2XCommunication

quired specification for Vehicle-2-X communication modules.

29 of 29