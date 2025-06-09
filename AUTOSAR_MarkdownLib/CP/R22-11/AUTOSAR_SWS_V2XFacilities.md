• New architectitecture with V2x DM

• Corrections of typos in chap. 8

• Service API bugs corrections • Changed Document Status from

• Added support for C2CCC BSP 1.3

• Editorial Changes

definitions • Editorial Changes

• Editorial Changes

Final to published

• Editorial Changes

• Initial Release

• Added IVIM supporting

• Added SPATEM supporting • Added MAPEM supporting

1 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Document Title** Specification of Vehicle-2-X

Facilities

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 795

2 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

work.

in writing from the publisher.

**Table of Contents**

3 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

1 Introduction and functional overview [...................................................................](#page-4-0) 5

2 Acronyms and abbreviations [.............................................................................](#page-10-0) 11 3 [Related documentation......................................................................................](#page-11-0) 12

3.1 [Input documents..........................................................................................](#page-11-1) 12 3.2 Related standards and norms [.....................................................................](#page-11-2) 12 3.3 Related specification [...................................................................................](#page-12-0) 13

4 Constraints and assumptions [............................................................................](#page-14-0) 15

5 [Dependencies to other modules........................................................................](#page-15-0) 16

6 Requirements traceability [..................................................................................](#page-16-0) 17 7 Functional specification [.....................................................................................](#page-18-0) 19

7.1 [Startup behavior..........................................................................................](#page-19-0) 20 7.2 General Format Specification [......................................................................](#page-19-1) 20 7.3 [CA Functional Specification.........................................................................](#page-19-2) 20 7.3.1 [CA Initialization, Activation and Deactivation](#page-19-3) ........................................ 20 7.3.2 [CAM Generation, Sending and Frequency Management](#page-20-0) ..................... 21 7.3.3 [CAM Generation Frequency Management for RSU ITS-Ss..................](#page-21-0) 22 7.3.4 CAM Time Requirement [.......................................................................](#page-21-1) 22 7.3.5 CAM Format Specification [....................................................................](#page-22-0) 23 7.3.6 Others [...................................................................................................](#page-23-0) 24 7.4 DEN Functional Specification [......................................................................](#page-23-1) 24 7.4.1 [DEN Initialization...................................................................................](#page-23-2) 24 7.4.2 DENM Transmission Management [.......................................................](#page-24-0) 25 7.4.3 DENM Reception Management [............................................................](#page-24-1) 25 7.4.4 DENM Repetition [..................................................................................](#page-24-2) 25 7.4.5 [DENM Keep Alive Forwarding \(KAF\)....................................................](#page-24-3) 25

5.1 [AUTOSAR DET \(Default Error Tracer\)........................................................](#page-15-1) 16 5.2 [AUTOSAR EcuM \(Ecu State Manager\).......................................................](#page-15-2) 16 5.3 [V2x Vehicle Data Provider...........................................................................](#page-15-3) 16 5.4 AUTOSAR V2xDM [......................................................................................](#page-15-4) 16 5.5 [AUTOSAR V2xBtp.......................................................................................](#page-15-5) 16

4.1 Limitations [...................................................................................................](#page-14-1) 15 4.2 Applicability to car domains [.........................................................................](#page-14-2) 15 4.3 [Authorisation Tickets and Pseudonyms.......................................................](#page-14-3) 15

1.1 Architectural overview [...................................................................................](#page-4-1) 5 1.2 [Functional overview.......................................................................................](#page-5-0) 6 1.2.1 [Cooperative Awareness \(CA\)..................................................................](#page-6-0) 7 1.2.2 [Decentralized Environmental Notification \(DEN\).....................................](#page-6-1) 7 1.2.3 [Vehicle Data Provider \(VDP\)...................................................................](#page-7-0) 8 1.2.4 Local Dynamic Map (LDM) [.....................................................................](#page-7-1) 8 1.2.5 [Infrastructure to Vehicle Information \(IVI\)](#page-8-0) .............................................. 9 1.2.6 [Road and Lane Topology \(RLT\) service](#page-8-1) ................................................. 9 1.2.7 [Traffic Light Maneuver \(TLM\) service](#page-9-0) ................................................... 10

<span id="page-4-0"></span>**1 Introduction and functional overview**

The V2xFac module is designed to be hardware independent.

AUTOSAR architecture.

modules V2xFac and V2xDM.

**1.1 Architectural overview**

Software architecture is shown in below.

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Facilities (V2xFac). The Vehicle-2-X Facilities layer together with the Vehicle-2-X Basic Transport (V2xBtp), the Vehicle-2-X GeoNetworking (V2xGn), Vehicle-2-X Management (V2xM), Vehicle-2-X Data

Manager (V2xDM) and the communication driver layer forms the V2X stack within the

The V2x Facilities layer of the ETSI architecture is split into the two AUTOSAR

<span id="page-4-1"></span>and on lower V2xBtp module, and provides services tot the V2xDM module.

Positioning of the V2xFac module within the AUTOSAR BSW and the Layered

The V2xFac module is dependent on services of V2X entities in the application layer

5 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

6 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Each type of message can be systematically discarded based on the configuration.

**Figure 1 – AUTOSAR BSW software architecture - V2xFac scope**

The V2xFac module supports common message management for data exchange

It provides the basic services (BS) Cooperative Awareness (CA) and Decentralized Environmental Notification (DEN) for transmission. In reception, it analyses the header of the received messages and provides the payload of the supported

The V2xFac module implements the basic services CA and DEN for transmission.

For reception, the header analysis is supported for the following services:

Messages are provided to the V2XDM based on configuration.

between V2X applications.

<span id="page-5-0"></span>messages to the V2xDM module.

**1.2 Functional overview**

• CA • DEN • IVI • RLT • TLM.

By default, CAM, DENM, IVIM, SPATEM and MAPEM messages can be received

disassembling. Alternatively, by configuration based on BTP port and ITS AID, other

and their ITS header inspected before being provided to the V2xDM for

**1.2.1.1 CA basic service in the AUTOSAR architecture**

It provides two services: sending and receiving of CAMs.

layers of the V2X stack to disseminate the CAM.

**1.2.1 Cooperative Awareness (CA)**

chapter 4).

layers."

• Encode CAM

• Decode CAM headers

to the V2xDM module.

<span id="page-6-0"></span>messages can be provided to the V2xDM module instead of being discarded.

The CA basic service is a facilities layer entity that operates the CAM protocol.

The CA basic service generates and sends CAMs to other ITS-Ss or it receives CAMs from ITS-Ss and provides their payload to the V2xDM module (see [\[10\]](#page-11-3)

The CA basic service uses the services provided by the protocol entities of the lower

Upon receiving a CAM, the CA basic service makes the content of the CAM available

Selected sets of data of the received CAMs are given to the upper Application layer

It may interface with the AUTOSAR application layer in order to collect relevant

"The CA basic service is part of the Application Support domain of the Facilities Layer according to ETSI TS 102 894-1 [\[12\]](#page-11-4) shows the functional block diagram with the functional blocks of the CA basic service and interfaces to other facilities and

For sending and receiving CAMs, the CA basic service part of the V2xFac shall

by the V2xDM module via the standardized AUTOSAR service interface.

information for CAM generation (Vehicle Data Provider - VDP).

**1.2.1.2 CA basic service functional architecture**

**1.2.2 Decentralized Environmental Notification (DEN)**

**1.2.2.1 DEN basic service in the AUTOSAR architecture**

provide the following sub-functions

• CAM transmission management • CAM reception management

<span id="page-6-1"></span>For details see [\[10\]](#page-11-3) chapter 5.2.

7 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The DEN basic service is a facilities layer entity that operates the DENM protocol. It provides services to entitie²s at the AUTOSAR application layer and to the V2xDM

The DEN basic service generates and sends DENMs to other ITS-Ss or it receives DENMs from other ITS-Ss and provides their payload to the V2xDM module (see [\[11\]](#page-11-5)

Upon receiving a DENM, the DEN basic service checks the headerof the DENM before providing it to the V2xDM module which makes selected content available to

For sending and receiving DENMs, the DEN basic service shall provide the following

The POTI, as specified in ETSI TS 102 890-3 [\[14\],](#page-12-1) provides the position of the ITS-S

Within the AUTOSAR architecture POTI service is a V2X Application within the

"The VDP is connected with the vehicle network and provides the vehicle status

The facilities basic services CA and DEN get vehicle relevant data from this interface.

The LDM as outlined in [\[15\]](#page-12-2) is a database in the ITS-S, which may be updated with

V2x applications may retrieve information from the LDM for further processing. Within the AUTOSAR architecture LDM service is a V2X Application within the

Within the AUTOSAR architecture VDP service is a V2X Application within the

The VDP provides an interface to the lower layer (V2X Services).

Application layer and is not part of the V2xFac module.

<span id="page-7-1"></span>The V2xM gets e.g. position and time information from this interface.

For Details see [\[11\]](#page-11-5) chapter 5.3. Position and Time management (POTI)

module.(refer to [\[11\]](#page-11-5) chapter 4.2)

**1.2.2.2 DEN basic service functional architecture**

chapter 5 and 6).

sub-functions • Encode DEN

the V2X Applications.

• Decode DEN header

• Keep-Alive forwarding

and time information.

information."

• DEN transmission management • DEN reception management

Application layer and is not part of V2xFac.

Application layer and is not part of V2xFac.

<span id="page-7-0"></span>For details See [\[11\]](#page-11-5) chapter 5.1.

**1.2.3 Vehicle Data Provider (VDP)**

**1.2.4 Local Dynamic Map (LDM)**

received CAM or DENM data.

For details see [\[15\]](#page-12-2) chapter 5.1.

8 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-8-0"></span>**1.2.5 Infrastructure to Vehicle Information (IVI)**

**1.2.5.1 IVI service in the AUTOSAR architecture**

AUTOSAR is implemented via a generic service (see [8.5.3\)](#page-39-1).

IVIM available to the V2X Applications.

Decode IVIM header

IVIM reception management

<span id="page-8-1"></span>**1.2.6 Road and Lane Topology (RLT) service**

the MAPEM available to the V2X Applications.

**1.2.6.2 RLT service functional architecture**

following sub-functions

Decode MAPEM header

MAPEM reception management

AUTOSAR is implemented via a generic service (see [8.5.3\)](#page-39-1).

**1.2.6.1 RLT service in the AUTOSAR architecture**

sub-functions

**1.2.5.2 IVI service functional architecture**

The IVI service is a facilities layer entity that provides receiving of IVIMs.

before providing their payload to the V2xDM module (see [\[20\]](#page-12-3) chapter 7).

The IVI service receives IVIMs from Infrastructure ITS-Ss and checks their header

Upon receiving an IVIM payload, the V2xDM module makes selected content of the

Since these messages do not require any separate processing, their reception in

The IVI service is part of the Application Support domain of the Facilities Layer

functional blocks of the IVI service and interfaces to other facilities and layers.

The RLT service is a facilities layer entity that provides receiving of MAPEMs. The RLT service receives MAPEMs from Infrastructure ITS-Ss and checks their header before providing their payload to the V2xDM module (see [\[20\]](#page-12-3) chapter 6). Upon receiving a MAPEM payload, the V2XDM module makes selected content of

Since these messages do not require any separate processing, their reception in

The RLT service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[20\]](#page-12-3) shows the functional block diagram with the functional blocks of the RLT services and interfaces to other facilities and layers.

For receiving MAPEMs, the RLT service part of the V2xFac shall provide the

For receiving IVIMs, the IVI service part of the V2xFac shall provide the following

according to ETSI TS 103 301 [\[20\]](#page-12-3) which shows the functional block diagram with the

9 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-9-0"></span>**1.2.7 Traffic Light Maneuver (TLM) service**

the SPATEM available to the V2X Applications.

**1.2.7.2 TLM service functional architecture**

Decode SPATEM header

SPATEM reception management

following sub-functions

services and interfaces to other facilities and layers.

AUTOSAR is implemented via a generic service (see [8.5.3\)](#page-39-1).

**1.2.7.1 TLM service in the AUTOSAR architecture**

The TLM service is a facilities layer entity that provides receiving of SPATEMs. The TLM service receives SPATEMs from Infrastructure ITS-Ss and checks their header before providing their payload to the V2xDM module (see [\[20\]](#page-12-3) chapter 5). Upon receiving a SPATEM payload, the V2xDM module makes selected content of

Since these messages do not require any separate processing, their reception in

The TLM service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[20\]](#page-12-3) which shows the functional blocks of the TLM

For receiving SPATEMs, the TLM service part of the V2xFac shall provide the

10 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

*Description:*

API Application Programming Interface

CAM Cooperative Awareness Message DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager

ITS Intelligent Transport System

KAF DENM Keep Alive Forwarding

POTI Position and Time management

DEN Decentralized Environmental Notification

DENM Decentralized Environmental Notification Messages

ETSI European Telecommunications Standards Institute

infrastructure to vehicle (I2V)

IVIM Infrastructure to Vehicle Information Message

SPATEM Signal Phase And Timing Extended Message

DEM Diagnostic Event Manager

BTP Basic Transport Protocol CA Cooperative Awareness

DET Default Error Tracer

BS Basic Service BSW Basic Software

DE Data Element

DF Data Frame

IF Interface

ITS-S ITS-Station

LDM Local Dynamic Map

VDP Vehicle Data Provider VOD Verification on Demand

V2xM Vehicle-2-X Management V2xFac Vehicle-2-X Facilities

RLT Road and Lane Topology MAPEM MAP Extended Message TLM Traffic Light Maneuver

V2xBtp Vehicle-2-X Basic Transport V2xGn Vehicle-2-X Geo Networking

IVI Infrastructure to Vehicle Information

RSU Road Side Unit

*Abbreviation / Acronym:*

11 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or

<span id="page-11-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[7] Specification of Module V2X Data Manager

[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

ETSI EN 302 665 V1.1.1 (2010-09)

ETSI EN 302 637-2 V1.4.1 (2019-04)

ETSI EN 302 637-3 V1.3.1 (2019-04)

ETSI TS 102 894-1 V1.1.1 (2013-08)

ETSI TS 102 894-2 V1.3.1 (2018-08)

AUTOSAR\_SWS\_Vehicle-2-X BasicTransport.pdf

AUTOSAR\_SWS\_Vehicle-2-X Data Manager.pdf

[9] Intelligent Transport Systems (ITS); Communications Architecture

<span id="page-11-3"></span>[10] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-11-5"></span>[11] Intelligent Transport Systems (ITS); Vehicular Communications;

Part 2: Specification of Cooperative Awareness Basic Service

<span id="page-11-7"></span>[4] Specification of Default Error Tracer

<span id="page-11-8"></span>[5] Specification of ECU State Manager

<span id="page-11-9"></span>[6] Specification of V2XBasicTransport

<span id="page-11-2"></span>**3.2 Related standards and norms**

Basic Set of Applications;

Basic Set of Applications;

Service

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-11-6"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents** 

12 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Part 3: Specifications of Decentralized Environmental Notification Basic

Part 1: Facility layer structure, functional requirements and specifications

<span id="page-11-4"></span>[12] Intelligent Transport Systems (ITS); Users and applications requirements;

<span id="page-11-10"></span>[13] Intelligent Transport Systems (ITS); Users and applications requirements; Part 2: Applications and facilities layer common data dictionary

<span id="page-12-1"></span>[14] Intelligent Transport System (ITS); Facilities layer function;

[16] Intelligent Transport Systems (ITS); OSI cross-layer topics;

[17] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-12-6"></span>[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-12-2"></span>[15] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of

Part 11: Interface between networking and transport layer and facilities layer

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-12-3"></span>[20] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication requirements for

[21] ISO/TS 19321 (2015): Intelligent transport systems -- Cooperative ITS --

[22] ISO/TS 19091 (2017): Intelligent transport systems -- Cooperative ITS -- Using

GeoNetworking; Port Numbers for the Basic Transport Protocol (BTP)

V2I and I2V communications for applications related to signalized intersections

Dictionary of in-vehicle information (IVI) data structures

<span id="page-12-5"></span>[23] SAE J 2945/1, On-Board System Requirements for V2V Safety

[24] Intelligent Transport Systems (ITS); Vehicular Communications;

Part 3: Position and time facility specification"

Applications; Local Dynamic Map (LDM) ETSI EN 302 895 (V1.1.1) (2014-09)

ETSI TS 102 723-11 V1.1.1 (2013-11)

Sub-part 1: Basic Transport Protocol ETSI EN 302 636-5-1 V2.1.1 (2017-08)

ETSI EN 302 636-4-1 V1.3.1 (2017-08)

ETSI TS 103 301 V1.2.1(2018-08)

C2CCC\_RS\_2037\_BSP\_Requirements.docx

ETSI TS 102 890-3

GeoNetworking;

Functionality

<span id="page-12-4"></span>[19] C2C-CC BSP Requirement

infrastructure services

Communications

ETSI TS 103 248 V1.2.1

<span id="page-12-0"></span>**3.3 Related specification**

[\[3\]](#page-11-6) which is also valid for V2xFac.

Part 5: Transport Protocols;

13 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-11-6) shall be considered as additional and

required specification for V2xFac.

14 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-14-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-14-3"></span>This specification is applicable to all car domains.

**4.3 Authorisation Tickets and Pseudonyms**

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

by Car-2-Car-Consortium and C-Roads platform.

• The V2X modules follow the guidance regarding the Day-1 scenarios defined

<span id="page-14-2"></span>• The V2xFac module is only relevant for European Day1 V2X implementation. .

<span id="page-14-1"></span>**4.1 Limitations**

15 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-15-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

<span id="page-15-2"></span>Det\_ReportError function of the DET Module [\[4\].](#page-11-7)

**5.3 V2x Vehicle Data Provider**

**5.4 AUTOSAR V2xDM**

5.5 **AUTOSAR V2xBtp**

**5.6 AUTOSAR V2xM**

are provided.

In development mode, the V2xFac module reports errors through the

<span id="page-15-1"></span>these modules use.

<span id="page-15-3"></span>[8.3.1.](#page-31-1)

This section describes the relations of the V2xFac module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xFac module and the V2xFac services that

The EcuM [\[5\]](#page-11-8) initializes the V2xFac module by calling V2xFac\_Init specified in

<span id="page-15-4"></span>The V2xFac module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface V2xFacVdp (see **[SWS\_V2xFac\_00094]**).

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent

After having checked the validity of their header, the V2xFac module delivers the payload of the received messages to the V2xDM module. The V2xFac module assumes an interface for message reception (see **[SWS\_V2xFac\_00092]**) to be

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[6\],](#page-11-9) see

The V2xFac module assumes a request primitive (see **[SWS\_V2xFac\_00092]**) to be

<span id="page-15-5"></span>provided by the Vehicle-2-X Data Manager (V2xDM) module.

**[SWS\_V2xFac\_00092]**) to be provided by the V2xBtp module.

provided by the Vehicle-2-X Management (V2xM) module.

16 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-16-0"></span>**6 Requirements traceability**

Software Modules shall check passed API parameters for validity

support pre-compile

V2X system shall follow additional guidance given by C2C-CC requirements

handle vehicle states in a

cooperate with tolling zone

manage the life time of all

send messages with valid

Layer shall handle DENM

Layer shall generate traces and path histories

provide functionality for generating traces and path

basic service shall be compliant to ETSI Specification of

Cooperative Awareness

Basic Service

consistent manner

allow applications to deactivate transmission of

stations in vicinity

DENM packets

postion and time

configuration

SRS\_V2X\_00010 The implementation of the

SRS\_V2X\_00190 The V2X system shall

SRS\_V2X\_00214 The V2X system shall

SRS\_V2X\_00232 The V2X system shall

SRS\_V2X\_00259 The V2X system shall

SRS\_V2X\_00291 The V2X system shall only

SRS\_V2X\_00301 The V2X system's Facility

SRS\_V2X\_00318 The V2X system's Facility

histories

SRS\_V2X\_00693 The V2X system shall

SRS\_V2X\_00711 The V2X system's CA

repetition

CAMs

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00345 BSW Modules shall

**Requirement Description Satisfied by**

SWS\_V2xFac\_00106

SWS\_V2xFac\_00238

SWS\_V2xFac\_20313

SWS\_V2xFac\_00006

SWS\_V2xFac\_00307

SWS\_V2xFac\_20259

SWS\_V2xFac\_00029

SWS\_V2xFac\_20318

SWS\_V2xFac\_00004, SWS\_V2xFac\_00008, SWS\_V2xFac\_00010, SWS\_V2xFac\_00014, SWS\_V2xFac\_00019, SWS\_V2xFac\_00116, SWS\_V2xFac\_20168, SWS\_V2xFac\_20185, SWS\_V2xFac\_20215, SWS\_V2xFac\_20256, SWS\_V2xFac\_20257, SWS\_V2xFac\_20297,

SWS\_V2xFac\_20444, SWS\_V2xFac\_20445

SWS\_V2xFac\_20215, SWS\_V2xFac\_20291

SWS\_V2xFac\_20285, SWS\_V2xFac\_20286, SWS\_V2xFac\_20287, SWS\_V2xFac\_20288, SWS\_V2xFac\_20289, SWS\_V2xFac\_20302, SWS\_V2xFac\_20303, SWS\_V2xFac\_20304, SWS\_V2xFac\_20305, SWS\_V2xFac\_20306, SWS\_V2xFac\_20307, SWS\_V2xFac\_20308

SWS\_V2xFac\_00001, SWS\_V2xFac\_00004, SWS\_V2xFac\_00008, SWS\_V2xFac\_00009, SWS\_V2xFac\_00010, SWS\_V2xFac\_00011, SWS\_V2xFac\_00014, SWS\_V2xFac\_00015, SWS\_V2xFac\_00016, SWS\_V2xFac\_00019, SWS\_V2xFac\_00116, SWS\_V2xFac\_00231, SWS\_V2xFac\_00247, SWS\_V2xFac\_00248, SWS\_V2xFac\_00294, SWS\_V2xFac\_00295,

17 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

SWS\_V2xFac\_00296, SWS\_V2xFac\_00301, SWS\_V2xFac\_00303, SWS\_V2xFac\_00306, SWS\_V2xFac\_20292, SWS\_V2xFac\_20297

SWS\_V2xFac\_00001, SWS\_V2xFac\_00004, SWS\_V2xFac\_00025, SWS\_V2xFac\_00027, SWS\_V2xFac\_00232, SWS\_V2xFac\_00247, SWS\_V2xFac\_00248, SWS\_V2xFac\_00301, SWS\_V2xFac\_00303, SWS\_V2xFac\_00306

SWS\_V2xFac\_00247, SWS\_V2xFac\_00248, SWS\_V2xFac\_00301, SWS\_V2xFac\_00303, SWS\_V2xFac\_00305, SWS\_V2xFac\_00306

SWS\_V2xFac\_00247, SWS\_V2xFac\_00248, SWS\_V2xFac\_00301, SWS\_V2xFac\_00303,

SWS\_V2xFac\_00247, SWS\_V2xFac\_00248, SWS\_V2xFac\_00301, SWS\_V2xFac\_00303,

SWS\_V2xFac\_00306

SWS\_V2xFac\_00306

SWS\_V2xFac\_00300

SRS\_V2X\_00741 The V2X system's DEN

basic service shall be compliant to ETSI Specifications of Decentralized

Basic Service

layer shall support receiving IVI messages

layer shall support receiving MAPEM

layer shall support receiving SPAT extended

provide selected information from a V2X message to the application layer and/or to the vehicle

SRS\_V2X\_10001 The V2X system's Facility

SRS\_V2X\_10003 The V2X system's Facility

SRS\_V2X\_10004 The V2X system's Facility

SRS\_V2X\_26001 The V2X system shall

requirement has its origin:

**Note:**

messages

messages

network.

specific and not inherited.

C2C-CC Basic System Profile

Environmental Notification

18 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_V2xFac\_0xxxx) are module

- SWS items starting with a leading 2 (SWS\_V2xFac\_2xxxx) are inherited from

<span id="page-18-0"></span>**7 Functional specification**

⌋ (SRS\_V2X\_00711)

⌋ (SRS\_V2X\_00741)

Standardised BTP port number

SRS\_V2X\_10004)

providing their payload to the V2xDM module.

The V2xFac module operates the transmission part of the basic services Cooperative

In reception, it checks the validity of the header of the received messages before

**[SWS\_V2xFac\_00231]** ⌈ The V2xFac module shall implement the transmission part of CA Basic Service as specified in [\[10\]](#page-11-3) unless specified otherwise in this document

**[SWS\_V2xFac\_00232]** ⌈ The V2xFac module shall implement the transmission part of DEN Basic Service as specified in [\[11\]](#page-11-5) unless specified otherwise in this document

**[SWS\_V2xFac\_00300]** ⌈ The V2xFac module shall check the validity of the header of the received Facilities messages based on its configuration which shall define the

Awareness (CA) and Decentralized Environmental Notification (DEN).

association of Facilities message ID in the ITS header and BTP port.

match the expected message ID given via configuration.

unless specified otherwise in this document.

Incoming messages are passed to the V2xDm if configured. The V2xFac is responsible to ensure that a message is discarded if the receiving port does not

a message is discarded if it is categorized as invalid by its dedicated service.

are also possible and left to implementors decision⌋ (SRS\_V2X\_26001)

Facilities messages received on standardized ports as specificied in

Message IDs or be discarded.⌋ (SRS\_V2X\_00711, SRS\_V2X\_00741,

SRS\_V2X\_10001, SRS\_V2X\_10003, SRS\_V2X\_10004)

messages in association tothe following BTP ports:

Dedicated services for certain messages (such as DenBs) might define additional validity checks for the incoming messages. The V2xFac is responsible to ensure that

Additional verifications on ITS header fields such as for instance on Station ID in the scope of misbehavior detection or the consistence with supported protocol versions

**[SWS\_V2xFac\_00301]** ⌈ The V2xFac module shall check the validity of the header of received CAM, DENM, IVIM, MAPEM and SPATEM as specified in [\[10\],](#page-11-3) [\[11\]](#page-11-5) and [\[20\]](#page-12-3)

[**SWS\_V2xFac\_00247**] shall respect the one on one mapping between ports and

[**SWS\_V2xFac\_00247**] ⌈ The V2xFac module shall only support the following

 CA CAM Rx and Tx DEN DENM Rx and Tx RLT MAPEM Rx only TLM SPATEM Rx only IVI IVIM Rx only

⌋ (SRS\_V2X\_00711, SRS\_V2X\_00741, SRS\_V2X\_10001, SRS\_V2X\_10003,

Service Message ID in

ITS header

Rx/Tx

19 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

20 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

For a stationary vehicle, the system shall report the last estimated heading value. ⌋

At system start-up, the system shall report the heading value based on this stored heading value and the current gear position, until the vehicle is no longer stationary. ⌋

At system shutdown, the system shall store the last heading value and the

The function V2xFac\_Init (refer to chapter 8.3.2) of the V2xFac shall initialize

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X

The function V2xFac\_Init shall initialize the basic services CA and DEN for

(SRS\_V2X\_00711, SRS\_V2X\_00741, SRS\_V2X\_00010)

Management (V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

transmission and the reception service for all message types as per configuration.⌋

The data elements which constitute the content of the CAM and DENM shall be

The header format of received messages shall be compliant to [\[13\].](#page-11-10) ⌋

(SRS\_V2X\_00711, SRS\_V2X\_00741, SRS\_V2X\_10001, SRS\_V2X\_10003,

corresponding gear position (forward, neutral or backward).

**[SWS\_V2xFac\_20444]**⌈

**[SWS\_V2xFac\_20445]**⌈

(SRS\_V2X\_00190)

<span id="page-19-0"></span>(SRS\_V2X\_00190)

**7.1 Startup behavior**

the internal states of the V2xFac module. ⌋( SRS\_V2X\_00711, SRS\_V2X\_00741)

<span id="page-19-1"></span>**7.2 General Format Specification** 

compliant to [\[13\]](#page-11-10) ⌋ (SRS\_V2X\_00010)

**7.3 CA Functional Specification** 

<span id="page-19-3"></span>**7.3.1 CA Initialization, Activation and Deactivation**

For details see [\[10\]](#page-11-3) chapter 6.1.

**[SWS\_V2xFac\_00116]** ⌈

**[SWS\_V2xFac\_00001]**⌈

**[SWS\_V2xFac\_00004]** ⌈

**[SWS\_V2xFac\_20313]**⌈

**[SWS\_V2xFac\_00248]** ⌈

<span id="page-19-2"></span>SRS\_V2X\_10004)

The path history shall be cleared when the sending functionality is enabled via the V2xFac\_V2xM\_SetCaBsOperation API.⌋ ( SRS\_V2X\_00711, SRS\_V2X\_00010)

CA basic service initialization shall enable the transmission of CAM messages⌋

for the frequency management for CAMs according to T\_GenCamMax [\[10\].](#page-11-3)

The function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[10\]](#page-11-3) needed

The function V2xFac\_Init shall initialize the parameter T\_GenCam [\[10\]](#page-11-3) to the default

The function V2xFac\_Init shall initialize the parameter N\_GenCam [\[10\]](#page-11-3) to the default

The function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[10\]](#page-11-3) to the

default value equal to the configuration parameter T\_GenCamMin [\[10\].](#page-11-3)

<span id="page-20-0"></span>**7.3.2 CAM Generation, Sending and Frequency Management**

**[SWS\_V2xFac\_00006]** ⌈

**[SWS\_V2xFac\_00008]** ⌈

**[SWS\_V2xFac\_00009]** ⌈

value T\_GenCamMax.

⌋ (SRS\_V2X\_00711)

value 0.

**[SWS\_V2xFac\_00010]** ⌈

**[SWS\_V2xFac\_00011]** ⌈

⌋ (SRS\_V2X\_00711)

For details see [\[10\]](#page-11-3) chapter 6.1.3

For CAM reception See [7.5.](#page-26-0)

**[SWS\_V2xFac\_00014]** ⌈

For details see [\[10\]](#page-11-3) chapter 6.1.3

⌋ (SRS\_V2X\_00711, SRS\_V2X\_00010)

For details see [\[10\]](#page-11-3) chapter 5.3.5 and [\[19\]](#page-12-4)

⌋ (SRS\_V2X\_00711, SRS\_V2X\_00010)

(SRS\_V2X\_00214)

21 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The CA basic service shall periodically generate CAMs controlled by a CAM

frequency management (For details see [\[10\]](#page-11-3) chapter 6.1.3 and [\[19\].](#page-12-4))

⌋ (SRS\_V2X\_00711, SRS\_V2X\_00010)

V2xBtp\_Transmit (see chapter [8.6.1\)](#page-40-0).

V2xFac\_RxIndication (see chapter [8.4\)](#page-36-1).

The generated CAMs shall be transmitted by the V2xBtp using the API function

The MAX\_DANGLE [\[19\]](#page-12-4) representing the delta angle (in degrees) between two

generation rules checks shall use a value of 4 meters. ⌋ (SRS\_V2X\_00711)

The MAX\_DDISTANCE [\[19\]](#page-12-4) representing the delta distance (in meters) between two

The MAX\_DSPEED [\[19\]](#page-12-4) representing the delta speed between two generation rules

The adjustable N\_GenCam parameter (see [\[10\]\)](#page-11-3) specified in the CAM Generation

The V2xFac module shall transmit CAM messages as long as position and time

generation rules checks shall use a value of 4°. ⌋ (SRS\_V2X\_00711)

checks shall use a value of 0,5 m/s. ⌋ (SRS\_V2X\_00711)

Frequency Management shall be set to 3 for the V2xFac module. ⌋

**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

The CA basic service shall receive CAMs via the callback function

**[SWS\_V2xFac\_00015]** ⌈

⌋ (SRS\_V2X\_00711)

⌋ (SRS\_V2X\_00711)

**[SWS\_V2xFac\_00294]**⌈

**[SWS\_V2xFac\_00295]**⌈

**[SWS\_V2xFac\_00296]**⌈

**[SWS\_V2xFac\_20297]**⌈

**[SWS\_V2xFac\_20291]**⌈

<span id="page-21-1"></span>by AUTOSAR.

and [\[19\].](#page-12-4)

(SRS\_V2X\_00711, SRS\_V2X\_00010)

**7.3.4 CAM Time Requirement**

**[SWS\_V2xFac\_00019]** ⌈

<span id="page-21-0"></span>information are available. ⌋ (SRS\_V2X\_00291)

**[SWS\_V2xFac\_00016]** ⌈

22 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The CAM generation shall follow time requirements according to [\[10\]](#page-11-3) chapter 6.1.5

Generation of CA messages for road side units (RSU-ITS) is currently not supported

⌋ (SRS\_V2X\_00711, SRS\_V2X\_00010)

messages within the last time of 10 minutes.

The V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2 seconds and other

Due to the tolerance of the ITS station times and allowed clock deviation in [\[19\],](#page-12-4) the V2xFac module shall accept messages coming from the future compared to ego

• up to a maximum of 40 ms for vehicles (20 ms estimated deviation from ego

• up to a maximum of 220 ms for RSUs (20 ms estimated deviation from ego

For details about CAM data format refer to to the following ETSI documents:

The path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by PathHistory shall be only made if

pseudonym (e.g., after vehicle startup or right after pseudonym change when

- the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

- the vehicle has not yet physically covered the distance with its current

vehicle + 20 ms deviation for transmitting vehicle).

vehicle + 200 ms deviation for transmitting RSU).

See [\[10\]](#page-11-3) Annex B: Description for data elements and data frames

**[SWS\_V2xFac\_20168]** ⌈

vehicle clock:

⌋ (SRS\_V2X\_00010)

See [\[10\]](#page-11-3) chapter 7

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20286]** ⌈

**[SWS\_V2xFac\_20287]** ⌈

See [\[13\]](#page-11-10) Annex A, Annex B

parameter in [\[23\],](#page-12-5) Appendix A.5).

distance below the 200 m lower limit.

either of the following conditions is fulfilled:

the PathHistory still does not reach 200m.

The PathHistory in CAMs shall cover at most 500 m.

**[SWS\_V2xFac\_20285]** ⌈

<span id="page-22-0"></span>**7.3.5 CAM Format Specification** 

See [\[10\]](#page-11-3) Annex A: ASN.1 specification of CAM

23 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The V2xFac module shall send PathDeltaTime in every PathPoint of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list (newest point first) of

actually travelled geographical locations, including current ego position.

**[SWS\_V2xFac\_20288]** ⌈

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20292]**⌈

**[SWS\_V2xFac\_20256]**⌈

<span id="page-23-0"></span>0x50 ⌋ (SRS\_V2X\_00010)

**7.3.6 Others**

**[SWS\_V2xFac\_20289]** ⌈

CAM shall be fixed to the maximum value.

the station type of the emitter of this CAM message.

through the V2xM\_SetTollingZoneInformation API.

**7.4 DEN Functional Specification**

**7.4.1 DEN Initialization**

**[SWS\_V2xFac\_00025]**⌈

⌋ (SRS\_V2X\_00741)

For details see [\[11\]](#page-11-5) chapter 8.2.1.6

<span id="page-23-1"></span>V2xM\_SetTollingZoneInformation API.⌋ (SRS\_V2X\_00232)

<span id="page-23-2"></span>provide the received DENM content to the ITS-S applications.

CAM.

24 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The function V2xFac\_Init shall initialize an empty originating ITS-S message table.

In cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall still be updated with every

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-11-10) the PathDeltaTime of the first PathPoint in the

The traffic class value for CAM messages shall be set to 2. ⌋ (SRS\_V2X\_00711)

The V2xFac module shall use a Single Hop Broadcast (SHB) header on all CAM packets it sends. Therefore, the value of the transportType parameter shall be set to

**[SWS\_V2xFac\_00307]**⌈Upon receiving a CAM message, the V2xFac module checks

As an exception to the normal message handling, if the station type in the CAM message indicates an RSU, before discarding the message, the V2xFac module shall provide the position and the radius of the protected zone to the V2xM module

If several CAM messages from the same RSU (same station Id) are received in sequence, the CAM messages shall be discarded without calling again the

As defined in ETSI documents (See [\[11\]](#page-11-5) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S

applications in order to receive the application request for DENM transmission and to

<span id="page-24-0"></span>**7.4.2 DENM Transmission Management**

V2xFacDenBs (see chapter [8.7.2.1\)](#page-41-1).

For details see [\[11\]](#page-11-5) chapter 5.3 and 8.2

**7.4.3 DENM Reception Management**

The DEN basic service is triggered by the V2x-Application via its service operations

The function parameter "EventID" given by the above mentioned operations shall be

In between two consequent DENM updates, a DENM may be repeated by the DEN

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

The path history field inside the DEN messages shall contain Trace data elements covering a distance of at least 600 m (K\_PHDISTANCE\_M parameter in [\[23\],](#page-12-5)

An exception to the minimum covered distance by Traces shall be only made if either

pseudonym (e.g., after vehicle startup or right after pseudonym change when

- the vehicle has not yet physically covered the distance with its current

See [\[11\]](#page-11-5) Annex B: Description for data elements and data frames

TriggerEvent, UpdateEvent or TerminateEvent from the service interface

mapped by the DEN basic service to the actionID generated for DENMs.

**[SWS\_V2xFac\_00027]**⌈

<span id="page-24-1"></span>⌋( SRS\_V2X\_00741)

**7.4.4 DENM Repetition**

**[SWS\_V2xFac\_00029]**⌈

<span id="page-24-3"></span>⌋ (SRS\_V2X\_00301)

See [\[11\]](#page-11-5) chapter 7,

See [\[13\]](#page-11-10) Annex A, Annex B

**[SWS\_V2xFac\_20302]** ⌈

Appendix A.5).

driving)

For details see [\[11\]](#page-11-5) chapter 6.1.2.3

<span id="page-24-4"></span>See [\[11\]](#page-11-5) chapter 5.3 and 8.3

**7.4.6 DENM Format Specification**

of the following conditions is fulfilled:

**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[11\]](#page-11-5) Annex A: ASN.1 specification of DENM

the PathHistory still does not reach 200m.

<span id="page-24-2"></span>See [7.5.](#page-26-0)

basic service.

25 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

- the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send Traces information covering a

The V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list (newest point first) of actually

The PathDeltaTime data elements of the PathPoints in the first DENM traces element

In cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint of the first

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g.

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-11-10) the PathDeltaTime of the first PathPoint in the DENM shall be set to this maximum value and a new PathPoint shall be created.

Additional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-path routes)

DENM traces element shall still be updated with every DEN\_Update.

travelled geographical locations leading to the event position, including event

distance below the 600 m lower limit.

The Traces in the DENMs shall cover at most 1000 m**.**

shall only be updated if the DENM is updated.

adverse weather warning, this is not the case.

and they shall not include the PathDeltaTime.

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20303]** ⌈

**[SWS\_V2xFac\_20304]** ⌈

position.⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20305]** ⌈

**[SWS\_V2xFac\_20306]** ⌈

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20307]** ⌈

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20318]** ⌈

**[SWS\_V2xFac\_20308]** ⌈

26 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The traces and path histories used by the V2xFac module shall be generated using

· (according to IUGG - International Union of

The V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it sends. Therefore, the value of the transportType parameter shall be set to 0x40 ⌋

The V2xFac module shall set the maxPacketLifetime parameter of the packets

Upon receiving a message, the V2xFac module checks the validity and the consistency of the ITS header of the received messages, and, if the header is consistent and valid, makes the payload of the message available to the V2xDM

(SRS\_V2X\_00711, SRS\_V2X\_00741, SRS\_V2X\_10001, SRS\_V2X\_10003,

callback function V2xDM\_V2xStackRxIndication (see chapter [8.6.1\)](#page-40-0).⌋

messages) when the security entity changes its pseudonym identity.

The payload of the received messages shall be sent to the V2xDM module via the

ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLifetime value as specified in [\[18\],](#page-12-6) Annex H. ⌋ (SRS\_V2X\_00259)

transport parameters TxParams of all GBC packets to the minimum of ValidityDuration, RepetitionInterval and itsGnMaxPacketLifetime, with

<span id="page-26-0"></span>**7.5 Message Reception Functional Specification**

The V2xFac module shall use the generation method with the following settings:

Geodesy and Geophysics), used for great-circle or orthodromic distance

the Design Method One as specified in [\[23\],](#page-12-5) Appendix A.5.

· , where

· Maximum distance between concise path points,

· ·

calculation:

⌋ (SRS\_V2X\_00318)

(SRS\_V2X\_00010)

**[SWS\_V2xFac\_20257]**⌈

**[SWS\_V2xFac\_20259]**⌈

**[SWS\_V2xFac\_00303]**⌈

module.

<span id="page-26-1"></span>SRS\_V2X\_10004)

**7.6 Path History** 

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xFac\_20185]** ⌈

27 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Facilities layer shall clear the own station's path history cache (used to fill into new

**[SWS\_V2xFac\_20215]** ⌈

<span id="page-27-0"></span>**7.7 Error classification**

may occur in BSW modules.

**7.7.1 Development Errors**

**[SWS\_V2xFac\_00106]** ⌈

⌋(SRS\_BSW\_00323)

⌋()

**[SWS\_V2xFac\_00031]**⌈

<span id="page-27-2"></span>**7.7.2 Runtime Errors**

<span id="page-27-3"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-27-1"></span>the respective subsections below.

28 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Traces and path history data shall only be generated when position confidence and

Based on this foundation, the following section specifies particular errors arranged in

In case development error detection is enabled for the V2xFac module, the V2xFac module shall check API parameters for validity and report detected errors to the DET.

*Type of error Related error code Error* 

API service called with wrong parameter V2XFAC\_E\_PARAM 0x01

V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

fully initialized V2XFAC\_E\_UNINIT 0x04

API service called with invalid pointer V2XFAC\_E\_PARAM\_

API function called before the V2xFac module has been

ITS time information are available⌋ (SRS\_V2X\_00010,SRS\_V2X\_00291)

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types, which

AUTOSAR CP R22-11

*value*

POINTER 0x02

<span id="page-28-0"></span>**7.7.4 Production Errors**

<span id="page-28-1"></span>There are no production errors.

**7.7.5 Extended Production Errors**

There are no extended production errors.

29 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

<span id="page-29-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_V2xM\_Type.h V2xM\_SecReportType

V2x\_GeneralTypes.h V2x\_GnAddressType

V2x\_GeneralTypes.h V2x\_GnAreaShapeType

V2x\_GeneralTypes.h V2x\_GnDestinationType

V2x\_GeneralTypes.h V2x\_GnDestinationAreaType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType

V2x\_GeneralTypes.h V2x\_GnPacketTransportType

V2x\_GeneralTypes.h V2x\_GnUpperProtocolType

V2x\_GeneralTypes.h V2x\_PseudonymType

V2x\_GeneralTypes.h V2x\_SecProfileType

V2xBtp V2xBtp.h V2xBtp\_TxParamsType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

*Module Header File Imported Type*

<span id="page-29-1"></span>**8.1 Imported types** 

**[SWS\_V2xFac\_00032]**⌈

V2x\_GeneralTypes

**8.2 Type definitions**

**[SWS\_V2xFac\_00034]**⌈

*Kind* Structure

*Elements* destinationPort

<span id="page-29-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name* V2xFac\_RxParamsType

Std

<span id="page-29-2"></span>⌋()

30 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Identifies the protocol entity at the ITS facilities layer at the destination of

*Comment* Select which destination type (destinationAddress or destinationArea is

*Comment* Geographical position for the source of the received GeoNetworking

Result information from the security operations for decryption and verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing through the Geo

Identification of source certificate, for example the certificate hash. This parameter is supplied by the V2xM and forwarded up to the ITS Facilities

layer passing through the GeoNetworking and BTP layers.

31 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Type* uint16

destinationAddress

destinationArea

destinationType

sourcePositionVector

securityReport

*Comment*

certificateId

*Comment*

*Size* 4

sspLength

*Type* uint8

sspBits

*Type* uint64

*Type* Array of uint8

*Comment* Sender permissions

*Comment* Sender permissions length

a BTP packet.

*Type* V2x\_GnDestinationAreaType

*Type* V2x\_GnDestinationType

packet.

*Type* V2xM\_SecReportType

used for this packet).

*Type* V2x\_GnLongPositionVectorType

Networking and BTP layers.

*Comment* Destination address for GeoUnicast packet

*Comment* Destination area for GeoBroadcast/GeoAnycast packet.

*Type* V2x\_GnAddressType

*Comment* Traffic class, with which the GeoNetworking packet was generated by the

32 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

trafficClass

remPacketLifetime

*Type* uint16

*Type* uint32

itsAid

**8.3 Function definitions**

*Service Name* V2xFac\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xFac.h

*Available* 

<span id="page-31-0"></span>⌋()

*via* V2xFac.h

<span id="page-31-1"></span>**8.3.1 V2xFac\_Init**

*Syntax*

**[SWS\_V2xFac\_00082]**⌈

*Type* V2x\_TrafficClassIdType

*Comment* Remaining lifetime of the packet in [s].

*Comment* The numerical value of the ITS-AID (Application Identifier).

void V2xFac\_Init ( void\* CfgPtr

)

*Parameters (in)* CfgPtr Points to a null pointer.

*Description* Initializes the V2xFac module.

source.

*Description* Wraps GeoNetworking parameters from V2xBtp

Pointer to where to store the version information of this

33 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange (

const V2x\_PseudonymType\* PseudonymPtr

If V2xFacDevErrorDetect is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code V2XFAC\_E\_PARAM\_POINTER shall be reported to the

<span id="page-32-0"></span>⌋()

*Syntax*

*Parameters* 

⌋()

**8.3.2 V2xFac\_GetVersionInfo**

*Service Name* V2xFac\_GetVersionInfo

)

void V2xFac\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfoPtr

module.

*Description* Returns the version information of this module.

**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service Name* V2xFac\_V2xM\_PreparePseudonymChange

**[SWS\_V2xFac\_00084]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* V2xFac.h

**[SWS\_V2xFac\_00085]** ⌈

**[SWS\_V2xFac\_00086]**⌈

*[hex]* 0x03

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

<span id="page-32-1"></span>DET module. ⌋ ( )

*Syntax*

*Service ID* 

*Parameters (out)* VersionInfo

Ptr

E\_NOT\_OK: pseudonym change rejected

34 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00136]** ⌈

**[SWS\_V2xFac\_00137]** ⌈

**[SWS\_V2xFac\_00138]** ⌈

**[SWS\_V2xFac\_00140]**⌈

*[hex]* 0x04

*Parameters (in)* None

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

development error V2XFAC\_E\_UNINIT. ⌋()

<span id="page-33-0"></span>development error V2XFAC\_E\_PARAM\_POINTER. ⌋()

**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service Name* V2xFac\_V2xM\_CommitPseudonymChange

void )

*(in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

*Description* By this API primitive the V2xFac module gets an indication that the given Pseudonym and hereby the StationId is about to be changed

The function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used for packet transmission. ⌋()

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange (

PseudonymPtr for being valid. If the check fails, the function shall raise the

E\_NOT\_OK: operation failed

35 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

E\_NOT\_OK: operation failed

*Return value* Std\_ReturnType E\_OK: operation successful

*Parameters* 

⌋()

*(out)* None

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00141]** ⌈

for subsequent API calls. ⌋()

development error V2XFAC\_E\_UNINIT. ⌋()

<span id="page-34-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

void )

**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service Name* V2xFac\_V2xM\_AbortPseudonymChange

**[SWS\_V2xFac\_00142]** ⌈

**[SWS\_V2xFac\_00144]**⌈

*[hex]* 0x05

*Parameters (in)* None

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Return value* Std\_ReturnType E\_OK: operation successful

change and the change is to be committed.

*Description* This function is called by the V2xM when all modules are OK with the pseudonym

The function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the GeoNetworking Address

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous preparation of the pseudonym via an API call to

Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange (

36 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The function V2xFac\_V2xM\_SetTGenCamDcc shall set the TGenCamDcc for

*Description* By this API primitive the V2xFac module gets an indication of the current TGen

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled back.

The function V2xFac\_V2xM\_AbortPseudonymChange shall roll back the prepared

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous preparation of the pseudonym via an API call to

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00145]** ⌈

pseudonym change. ⌋()

**[SWS\_V2xFac\_00146]** ⌈

**[SWS\_V2xFac\_00148]**⌈

*Service ID [hex]* 0x06

*(inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_V2xFac\_00149]** ⌈

subsequent API calls. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

*Syntax*

*Parameters* 

⌋()

development error V2XFAC\_E\_UNINIT. ⌋()

<span id="page-35-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

*Service Name* V2xFac\_V2xM\_SetTGenCamDcc

CamDcc value.

uint16 TGenCamDcc

void V2xFac\_V2xM\_SetTGenCamDcc (

*Parameters (in)* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

)

⌋()

37 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_V2xFac\_00150]** ⌈

**[SWS\_V2xFac\_00152]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_V2xFac\_00153]** ⌈

**[SWS\_V2xFac\_00154]** ⌈

<span id="page-36-1"></span>development error V2XFAC\_E\_UNINIT. ⌋()

This is a list of functions provided for other modules.

**8.4 Call-back notifications**

*Available via* V2xFac\_V2xM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

Service. ⌋()

<span id="page-36-0"></span>development error V2XFAC\_E\_UNINIT. ⌋()

**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

)

*Service Name* V2xFac\_V2xM\_SetCaBsOperation

boolean OperationState

void V2xFac\_V2xM\_SetCaBsOperation (

*Parameters (in)* OperationState FALSE: CaBs disabled TRUE: CaBs enbaled

*Description* By this API primitive the V2xFac module gets an indication of the current

The function V2xFac\_V2xM\_SetCaBsOperation shall enable or disable the CA Basic

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

operation state of the CA Basic Service.

<span id="page-37-0"></span>**8.4.1 V2xFac\_TxConfirmation**

*Service Name* V2xFac\_TxConfirmation

)

void V2xFac\_TxConfirmation ( uint16 TransactionId16

*Parameters (in)* TransactionId16 TransactionId of the packet that has been transmitted

*Description* By this API primitive the V2xFac module gets a confirmation that the V2X message with a certain ID was send successfully.

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

const V2xFac\_RxParamsType\* ReceiveParams,

**[SWS\_V2xFac\_00087]**⌈

*[hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* V2xFac.h

**[SWS\_V2xFac\_00156]** ⌈

**8.4.2 V2xFac\_RxIndication**

*Service Name* V2xFac\_RxIndication

)

**[SWS\_V2xFac\_00088]**⌈

<span id="page-37-1"></span>development error V2XFAC\_E\_UNINIT. ⌋()

void V2xFac\_RxIndication ( uint32 TransactionId32,

uint16 Length, const uint8\* DataPtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Service ID* 

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

38 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

ID of the received packet. This ID is created in the V2xGn module and handed up in the protocol stack to be used for verification on

39 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

void V2xFac\_CaBs\_MainFunction (

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* V2xFac.h

**[SWS\_V2xFac\_00158]** ⌈

**[SWS\_V2xFac\_00159]** ⌈

**[SWS\_V2xFac\_00160]** ⌈

**[SWS\_V2xFac\_00090]**⌈

*Service ID [hex]* 0x0a

*Syntax*

**8.5 Scheduled functions**

<span id="page-38-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

*Service Name* V2xFac\_CaBs\_MainFunction

void )

development error V2XFAC\_E\_UNINIT. ⌋()

<span id="page-38-0"></span>error V2XFAC\_E\_PARAM\_POINTER. ⌋()

development error V2XFAC\_E\_PARAM\_POINTER. ⌋()

Transaction

demand.

Params Wraps RxIndication parameters

Length Length of the data pointed by DataPtr.

DataPtr Payload of the received BTP packet.

*Description* This API primitive is called by the V2xBtp module providing the data and the Geo Networking parameters of a received BTP packet to V2xFac module.

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

Id32

Receive

*(in)*

⌋()

40 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Description* This is the main processing function of the Facilities message reception service.

The function shall process the Facilities message reception service as described in

chapter 7.5. ⌋ (SRS\_V2X\_00711, SRS\_V2X\_00741, SRS\_V2X\_10001,

In this chapter all external interfaces required from other modules are listed.

*Description* This is the main processing function of the CA basic service

void V2xFac\_DenBs\_MainFunction (

*Description* This is the main processing function of the DEN basic service.

void V2xFac\_RxS\_MainFunction (

*Available via* SchM\_V2xFac.h

**8.5.2 V2xFac\_DenBs\_MainFunction**

*Service Name* V2xFac\_DenBs\_MainFunction

void )

**[SWS\_V2xFac\_00091]**⌈

*Service ID [hex]* 0x0b

**[SWS\_V2xFac\_00305]**⌈

*Service ID [hex]* 0x0c

⌋(SRS\_V2X\_10001)

**[SWS\_V2xFac\_00306**] ⌈

*Available via* SchM\_V2xFac.h

<span id="page-39-2"></span>SRS\_V2X\_10003, SRS\_V2X\_10004)

**8.6 Expected Interfaces**

*Available via* SchM\_V2xFac.h

**8.5.3 V2xFac\_RxS\_MainFunction**

*Service Name* V2xFac\_RxS\_MainFunction

void )

<span id="page-39-0"></span>⌋()

*Syntax*

<span id="page-39-1"></span>⌋()

*Syntax*

<span id="page-40-0"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

*API Function Header* 

**[SWS\_V2xFac\_00092]**⌈

V2xDM\_V2xStackRx-

V2xM\_CalcHeading-

V2xM\_GetPosition-

V2xM\_SetTolling-

**8.6.2 Optional Interfaces**

functionality of the module.

**8.7 Service Interfaces**

**8.7.1.1 V2xFacVdp [SWS\_V2xFac\_00094]** ⌈

VDP application.

<span id="page-40-3"></span>**8.7.1 Sender-Receiver-Interfaces**

*API Function Header File Description*

**[SWS\_V2xFac\_00093]**⌈

<span id="page-40-1"></span>⌋()

<span id="page-40-2"></span>⌋()

⌋()

This chapter defines all external interfaces which are required to fulfill the core

V2xBtp\_Transmit V2xBtp.h This API is called by the V2xFac module to request sending a BTP-PDU to the peer BTP entity.

Indication V2xDM.h Function is called by the underlying V2x stack to provide a V2x message to the V2x Data Manager

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical points on

InTolerance V2xM.h Calculates if difference of heading values are within a tolerance

ZoneInformation V2xM.h Set available tolling zone information. This is done from V2xFac

V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the V2X-Stack.

This chapter defines all external interfaces which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

earth with the assumption that they are on elevation 0.

that receives this information via CAM messages.

*File Description*

value

AndTime V2xM.h Provides the instantaneous position information.

41 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

The V2xFac requires an interface V2xFacVdp as defined below to get data from the

42 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

3 E\_DENM\_ DENM couldn't be constructed

not exist

ActionID provided for Update/Termination does

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

**[SWS\_V2xFac\_00095]**⌈

*Name* V2xFacVdp

*IsService* false

**8.7.2 Client-Server-Interfaces**

• TriggerEvent • UpdateEvent

• TerminateEvent

*Comment* Service of V2xFac module basic service DEN

E\_ACTION\_ID\_ NONEXISTENT

<span id="page-41-1"></span>**8.7.2.1 V2xFacDenBs**

following operations.

**[SWS\_V2xFac\_00098]** ⌈

**[SWS\_V2xFac\_00099]**⌈

*IsService* true

*Variation* --

*Possible Errors*

*Name* V2xFacDenBs

2

DENMs).

⌋()

*Variation* --

*Data Elements*

<span id="page-41-0"></span>⌋()

*Comment* Interface to receive data from VDP application

*Variation* --

*Type* V2xFac\_CoopAwarenessType

The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the

The V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and terminating

vdpData

43 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302

UNCONSTRUCTABLE

*Type* V2xFac\_DenMsgType

Event

*Operation* TerminateEvent

EventData

*Direction* IN

*Variation* --

RepetitionDuration

*Type* uint32

*Direction* IN

*Variation* --

RepetitionInterval

*Type* uint16

*Direction* IN

*Variation* --

DestinationArea

*Direction* IN

*Variation* --

TrafficClass

931.

*Mapped to API* --

*Parameters*

*Variation* --

<sup>4</sup> E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of

*Comment* Pre-filled DENM message structure, including the ActionID from Trigger

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Type* V2xFac\_GnDestinationAreaType

*Type* V2xFac\_TrafficClassIdType

*Comment* Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

DENM has been reached

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

44 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Interval of DENM repetition in units of milliseconds

*Comment* Duration of the DENM repetition in units of milliseconds

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

EventData

*Direction* IN

*Variation* --

RepetitionDuration

*Type* uint32

*Direction* IN

*Variation* --

RepetitionInterval

*Type* uint16

*Direction* IN

*Operation* TriggerEvent

*Possible Errors*

*Mapped to API* --

*Parameters*

*Variation* --

*Type* V2xFac\_ActionIdType

E\_ACTION\_ID\_NONEXISTENT E\_DENM\_UNCONSTRUCTABLE

*Type* V2xFac\_DenMsgType

*Comment* Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

*Comment* Pre-filled DENM message structure

E\_DENM\_TIME\_OUT

ActionID

45 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Pre-filled DENM message structure, including the ActionID from Trigger

*Variation* --

DestinationArea

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

EventData

*Direction* IN

*Variation* --

RepetitionDuration

*Operation* UpdateEvent

*Possible Errors*

*Mapped to API* --

*Parameters*

*Variation* --

ActionID

TrafficClass

931.

*Type* V2xFac\_GnDestinationAreaType

*Type* V2xFac\_TrafficClassIdType

*Type* V2xFac\_ActionIdType

E\_DENM\_UNCONSTRUCTABLE

*Type* V2xFac\_DenMsgType

Event

*Comment* Requests update of an existing DENM ( see [11] chapter 4 and 5.4.1.3 )

E\_DENM\_TIME\_OUT

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

46 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Type* uint32

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

*Type* V2xFac\_GnDestinationAreaType

*Type* V2xFac\_TrafficClassIdType

*Type* V2xFac\_ActionIdType

E\_ACTION\_ID\_NONEXISTENT E\_DENM\_UNCONSTRUCTABLE

E\_DENM\_TIME\_OUT

*Direction* IN

*Variation* --

RepetitionInterval

*Type* uint16

*Direction* IN

*Variation* --

DestinationArea

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

*Possible Errors*

⌋()

ActionID

TrafficClass

931.

<span id="page-46-0"></span>**8.7.3 Implementation Data Types**

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00163]**⌈

*Kind* Structure

⌋()

*Elements*

**[SWS\_V2xFac\_00162]**⌈

**8.7.3.1 V2xFac specific Implementation DataTypes**

*Name* V2xFac\_TrafficClassIdType

*Description* Traffic class for sending DENMs

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_GnDestinationAreaType

*Type* sint32

*Type* sint32

*Type* uint16

*Type* uint16

*Type* uint16

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Type* V2xFac\_GnAreaShapeType

*Comment* Shape type of the geometric area

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters]

latitude

longitude

distanceA

distanceB

angle

shape

47 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Angle of the geometric shape [degrees from North]

48 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Description* DF\_ItsPduHeader as defined in ETSI TS 102 894-2. Values for data elements within

*Comment* Version of ITS message and/or communication protocol

*Description* Destination area for DENM dissemination as specified in ETSI EN 302 931.

V2XFAC\_GNAREASHAPE\_CIRCLE 0x00 Circle

V2XFAC\_GNAREASHAPE\_RECT 0x01 Rectangle

V2XFAC\_GNAREASHAPE\_ELLIPSE 0x02 Ellipsis

*Variation* --

**[SWS\_V2xFac\_00164]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00036]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ItsPduHeaderType

protocolVersion

messageId

stationId

*Type* uint8

*Type* uint8

*Type* uint32

*Comment* Type of the ITS message.

*Comment* Identifier of originating ITS-S

this structure shall be used according that document.

**8.7.3.2 Common Implementation DataTypes**

⌋()

*Range*

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_GnAreaShapeType

*Description* Enumeration of a GeoNetworking Area Shape

49 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Absolute accuracy of a reported altitude value

*Description* DF\_Altitude as defined in ETSI TS 102 894-2. Values for data elements within this

*Comment* Altitude in a WGS84 co-ordinate system

*Type* V2xFac\_AltitudeConfidenceType

structure shall be used according that document.

*Comment* Defines offset latitude with regards to a referred latitude value.

*Comment* Defines an offset longitude with regards to a referred longitude

*Comment* Defines an offset altitude with regards to a referred altitude value.

*Description* DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within this structure shall be used according that document.

*Available* 

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DeltaReferencePositionType

*Type* sint32

*Type* sint32

*Type* sint16

value.

deltaLatitude

deltaLongitude

deltaAltitude

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeType

altitudeValue

altitudeConfidence

*Type* sint32

**[SWS\_V2xFac\_00037]**⌈

*Kind* Structure

**[SWS\_V2xFac\_00224]**⌈

*Kind* Structure

less than 0.01 meter

less than 0.02 meter

less than 0.05 meter

less than 0.1 meter

less than 0.2 meter

less than 0.5 meter

less than 1 meter

less than 2 meters

less than 5 meters

less than 10 meters

less than 20 meters

less than 50 meters

less than 100 meters

less than 200 meters

range, i.e. greater than 200 meters

50 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeConfidenceType

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

V2XFAC\_ALTITUDECONFIDENCE\_

ALT\_000\_01 0x00 the altitude accuracy is equal to or

ALT\_000\_02 0x01 the altitude accuracy is equal to or

ALT\_000\_05 0x02 the altitude accuracy is equal to or

ALT\_000\_10 0x03 the altitude accuracy is equal to or

ALT\_000\_20 0x04 the altitude accuracy is equal to or

ALT\_000\_50 0x05 the altitude accuracy is equal to or

ALT\_001\_00 0x06 the altitude accuracy is equal to or

ALT\_002\_00 0x07 the altitude accuracy is equal to or

ALT\_005\_00 0x08 the altitude accuracy is equal to or

ALT\_010\_00 0x09 the altitude accuracy is equal to or

ALT\_020\_00 0x0a the altitude accuracy is equal to or

ALT\_050\_00 0x0b the altitude accuracy is equal to or

ALT\_100\_00 0x0c the altitude accuracy is equal to or

ALT\_200\_00 0x0d the altitude accuracy is equal to or

ALT\_OUTOFRANGE 0x0e the altitude accuracy is out of

**[SWS\_V2xFac\_00165]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

⌋()

unavailable

ALT\_UNAVAILABLE 0x0f the altitude accuracy information is

51 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Orientation of a heading with regards to the WGS84 north

V2XFAC\_ALTITUDECONFIDENCE\_

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PosConfidenceEllipseType

semiMajorConfidence

semiMinorConfidence

semiMajorOrientation

*Type* uint16

*Type* uint16

*Type* uint16

**[SWS\_V2xFac\_00038]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_HeadingType

headingValue

*Type* uint16

headingConfidence

*Type* uint8

**[SWS\_V2xFac\_00039]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

*Description* Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2.

*Comment* Half of length of the major axis

*Comment* Half of length of the minor axis

*Comment* Orientation direction of the ellipse major axis

within this structure shall be used according that document.

*Description* DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2. Values for data elements

52 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Absolute accuracy of a reported heading value

*Comment* The absolute accuracy of a speed value

structure shall be used according that document.

*Comment* Latitude of the geographical point

*Comment* Longitude of the geographical point

*Type* V2xFac\_PosConfidenceEllipseType

*Description* DF\_Speed as defined in ETSI TS 102 894-2. Values for data elements within this

structure shall be used according that document.

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SpeedType

speedValue

speedConfidence

*Type* uint16

*Type* uint8

*Comment* Speed value

**[SWS\_V2xFac\_00040]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

latitude

longitude

*Name* V2xFac\_ReferencePositionType

*Type* sint32

*Type* sint32

posConfidenceEllipse

**[SWS\_V2xFac\_00047]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

*Description* DF\_Heading as defined in ETSI TS 102 894-2. Values for data elements within this

53 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_PathPointType

*Comment* Accuracy of the geographical position

*Comment* Altitude and altitude accuracy of the geographical point

*Description* DF\_ReferencePosition as defined in ETSI TS 102 894-2. Values for data elements

within this structure shall be used according that document.

*Type* V2xFac\_AltitudeType

altitude

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ActionIdType

originatingStationID

sequenceNumber

*Type* uint32

*Type* uint16

*Comment* Identifier for an ITS-S

*Comment* sequenceNumber

structure shall be used according that document.

*Description* DF\_ActionID as defined in ETSI TS 102 894-2. Values for data elements within this

**[SWS\_V2xFac\_00225]**⌈

*Kind* Structure

*Variation* --

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathHistoryType

*Type* uint8

count

values

**[SWS\_V2xFac\_00059]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

54 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

bit hardShoulderStatus 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Size* 23

*Comment* --

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ClosedLanesType

presence

hardShoulderStatus

drivingLaneStatus

*Name* V2xFac\_ClosedLanesPresenceType

*Description* Presence flags for V2xFac\_ClosedLanesTypet

**[SWS\_V2xFac\_00226]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00166]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

*Elements*

⌋()

⌋()

defined in ETSI EN 302 637-2.

*Description* DF\_PathHistory as defined in ETSI TS 102 894-2. Size of the Array shall be 23 as

*Type* V2xFac\_ClosedLanesPresenceType

*Comment* Mark optional children present or not

*Type* V2xFac\_HardShoulderStatusType

*Type* V2xFac\_DrivingLaneStatusType

this structure shall be used according that document.

*Comment* Indicates the open/closing status of hard shoulder lanes

*Comment* Indicates whether a driving lane is open to traffic

*Description* DF\_ClosedLanes as defined in ETSI TS 102 894-2. Values for data elements within

55 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Variation* --

*Kind* Type

*from* uint8

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DrivingLaneStatusType

bit secondLaneFromOutside

bit thirdLaneFromOutside

bit fourthLaneFromOutside

bit fifthLaneFromOutside

bit sixthLaneFromOutside

**[SWS\_V2xFac\_00168]**⌈

*Kind* Bitfield

*from* uint16

*Available* 

*Derived* 

*Elements*

⌋()

*Derived* 

*Range*

**[SWS\_V2xFac\_00167]**⌈

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_HardShoulderStatusType

V2XFAC\_HARDSHOULDERSTATUS\_

V2XFAC\_HARDSHOULDERSTATUS\_

AVAILABLE\_FOR\_STOPPING 0x00 Hard shoulder lane

V2XFAC\_HARDSHOULDERSTATUS\_CLOSED 0x01 Hard shoulder lane

AVAILABLE\_FOR\_DRIVING 0x02 Hard shoulder lane

*Description* Enumeration of DE\_HardShoulderStatus as defined in ETSI TS 102 894-2.

*Kind Name Mask Description*

bit outermostLaneClosed 0x2000 Bit 13: Outermost lane is closed

Closed 0x1000 Bit 12: Second lane from the outside is closed

Closed 0x800 Bit 11: Third lane from the outside is closed

Closed 0x400 Bit 10: Fourth lane from the outside is closed

closed

closed

Closed 0x200 Bit 9: Fifth lane from the outside is

Closed 0x100 Bit 8: Sixth lane from the outside is

bit seventhLaneFromOutside 0x80 Bit 7: Seventh lane from the outside is

AUTOSAR CP R22-11

available for stopping

available for driving

closed

56 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

Closed closed

*Description* BitString DE\_DrivingLaneStatus as defined in ETSI TS 102 894-2 V1.2.1.

*Comment* Encoded value of a traffic event type

*Comment* Type of sub cause of a detected event

structure shall be used according that document.

*Description* DF\_CauseCode as defined inETSI TS 102 894-2. Values for data elements within this

Closed 0x40 Bit 6: Eighth lane from the outside is closed

Closed 0x20 Bit 5: Ninth lane from the outside is

Closed 0x10 Bit 4: Tenth lane from the outside is

Closed 0x08 Bit 3: Eleventh lane from the outside is closed

Closed 0x04 Bit 2: Twelfth lane from the outside is closed

OutsideClosed 0x02 Bit 1: Thirteenth lane from the outside

OutsideClosed 0x01 Bit 0 (LSB): Fourteenth lane from the

is closed

outside is closed

closed

closed

bit eighthLaneFromOutside

bit ninthLaneFromOutside

bit tenthLaneFromOutside

bit eleventhLaneFromOutside

bit twelfthLaneFromOutside

bit thirteenthLaneFrom

bit fourteenthLaneFrom

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CauseCodeType

causeCode

subCauseCode

*Type* uint8

*Type* uint8

**[SWS\_V2xFac\_00074]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

⌋()

**8.7.3.3 DENM specific Implementation DataTypes**

*Name* V2xFac\_DenmMessageRootType

itsPduHeader

transactionId

*Type* uint32

denm

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgType

presence

management

situation

**[SWS\_V2xFac\_00070]**⌈

*Kind* Structure

Dangerous Goods and Road works containers are not supported by V2xFac module⌋

*Type* V2xFac\_ItsPduHeaderType

*Type* V2xFac\_DenMsgType

*Comment* Structure of the DEN data

*Comment* TransactionId for received DENM

*Type* V2xFac\_DenMsgPresenceType

*Comment* Mark optional childs present or not

*Type* V2xFac\_ManagementContainerType

*Type* V2xFac\_SituationContainerType

*Comment* management container

*Description* DENM root message as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

*Comment* Structure of the ItsPduHeader

[**SWS\_V2xFac\_00304**] ⌈

**[SWS\_V2xFac\_00069]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

()

57 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

58 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Type* V2xFac\_ManagementContainerPresenceType

*Comment* Mark optional childs present or not

*Comment* situation container

*Comment* location container

*Comment* alacarte container

*Type* V2xFac\_LocationContainerType

*Type* V2xFac\_AlacarteContainerType

*Kind Name Mask Description*

bit situation 0x04 Bit 2: Optional child present

bit location 0x02 Bit 1: Optional child present

bit alacarte 0x01 Bit 0 (LSB): Optional child present

*Description* DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3.

Values for data elements within this structure shall be used according that document.

location

alacarte

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgPresenceType

*Description* Presence flags for V2xFac\_DenMsgType

**[SWS\_V2xFac\_00199]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00071]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

actionId

*Name* V2xFac\_ManagementContainerType

*Variation* --

*Available* 

*Elements*

⌋()

*Elements*

⌋()

59 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Station type information of the originating ITS-S

*Comment* Time interval between two consecutive message transmissions

*Type* V2xFac\_ActionIdType

*Comment* Time at which the event is detected

*Type* V2xFac\_TerminationType

negation DENM.

*Type* V2xFac\_ReferencePositionType

*Type* V2xFac\_RelevanceDistanceType

*Type* V2xFac\_RelevanceTrafficDirectionType

*Comment* estimation of how long the event may persist

ITS-S

relevanceTrafficDirection

validityDuration

*Type* uint32

transmissionInterval

*Type* uint16

*Type* uint8

stationType

*Comment* Geographical position of the detected event

*Comment* Refers to the time at which a new DENM, an update DENM or a

*Comment* Indicates if the type of generated DENM is a cancellation DENM or a

*Comment* The distance in which event information is relevant for the receiving

*Comment* Traffic direction that is relevant to information indicated in a message

cancellation DENM is generated

*Comment* Action identifier

detectionTime

referenceTime

termination

eventPosition

relevanceDistance

*Type* uint64

*Type* uint64

60 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_1000\_

*Description* Enumeration of DE\_RelevanceDistance as defined in ETSI TS 102 894-2.

*Description* ManagementContainer as defined in ETSI EN 302 637-3. Values for data elements

V2XFAC\_TERMINATION\_ISCANCELLATION 0x00 Cancellation

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_50\_M 0x00 less than 50 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_100\_M 0x01 less than 100 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_200\_M 0x02 less than 200 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_500\_M 0x03 less than 500 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_5\_KM 0x05 less than 5 km

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_10\_KM 0x06 less than 10 km

V2XFAC\_RELEVANCEDISTANCE\_OVER\_10\_KM 0x07 over 10 km

V2XFAC\_TERMINATION\_ISNEGATION 0x01 --

*Description* Enumeration of Termination as defined inETSI EN 302 637-3.

within this structure shall be used according that document.

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_TerminationType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RelevanceDistanceType

**[SWS\_V2xFac\_00240]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00200]**⌈

*Kind* Type

*from* uint8

M

*Available via* Rte\_V2xFac\_Type.h

*Derived* 

*Range*

*Variation* --

*Available* 

⌋()

*Range*

⌋()

AUTOSAR CP R22-11

0x04 less than 1000 m

61 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

⌋()

**[SWS\_V2xFac\_00201]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00202]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

*Elements*

⌋()

*Variation* --

**[SWS\_V2xFac\_00073]**⌈

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SituationContainerType

⌋()

*Name* V2xFac\_RelevanceTrafficDirectionType

V2XFAC\_RELEVANCETRAFFICDIRECTION\_ALL\_

V2XFAC\_RELEVANCETRAFFICDIRECTION\_

V2XFAC\_RELEVANCETRAFFICDIRECTION\_

*Name* V2xFac\_ManagementContainerPresenceType

*Description* Presence flags for V2xFac\_ManagementContainerType

V2XFAC\_RELEVANCETRAFFICDIRECTION\_OPPOSITE\_

*Description* Enumeration of DE\_RelevanceTrafficDirection as defined in ETSI TS 102 894-2.

*Kind Name Mask Description*

bit termination 0x08 Bit 3: Optional child present

bit relevanceDistance 0x04 Bit 2: Optional child present

bit relevanceTrafficDirection 0x02 Bit 1: Optional child present

bit transmissionInterval 0x01 Bit 0 (LSB): Optional child present

TRAFFIC\_DIRECTIONS 0x00 all traffic

UPSTREAM\_TRAFFIC 0x01 upstream traffic

DOWNSTREAM\_TRAFFIC 0x02 downstream

TRAFFIC 0x03 opposite traffic

AUTOSAR CP R22-11

directions

traffic

62 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

bit linkedCause 0x02 Bit 1: Optional child present

bit eventHistory 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Kind* Structure

presence

eventType

linkedCause

eventHistory

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00203]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

informationQuality

*Type* uint8

*Type* V2xFac\_SituationContainerPresenceType

*Comment* Quality level of the information provided by the ITS-S application

*Comment* Mark optional childs present or not

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_EventHistoryType

*Comment* EventHistory

*Name* V2xFac\_SituationContainerPresenceType

*Description* Presence flags for V2xFac\_SituationContainerType

*Comment* Encoded value of a traffic event type

*Comment* Encoded value of a traffic event type

this structure shall be used according that document.

*Description* SituationContainer as defined in ETSI EN 302 637-3. Values for data elements within

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

63 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Description* DF\_EventPoint as defined in ETSI TS 102 894-2. Values for data elements within this

*Comment* Information quality of the detection for this event point.

*Comment* Time travelled by the detecting ITS-S since the previous detected

⌋()

*Elements*

⌋()

*Elements*

**[SWS\_V2xFac\_00075]**⌈

*Variation* --

**[SWS\_V2xFac\_00076]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointType

presence

eventPosition

eventDeltaTime

*Type* uint16

informationQuality

*Type* uint8

*Kind* Structure

*Name* V2xFac\_EventHistoryType

count

values

*Type* uint8

*Size* 23

*Comment* --

*Description* DF\_EventHistory as defined in ETSI TS 102 894-2.

*Type* V2xFac\_EventPointPresenceType

*Comment* Mark optional childs present or not

*Type* V2xFac\_DeltaReferencePositionType

event point.

*Comment* Offset position of a detected event point.

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_EventPointType

64 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

structure shall be used according that document.

*Kind Name Mask Description*

*Type* V2xFac\_LocationContainerPresenceType

*Comment* Mark optional childs present or not

*Comment* Moving speed of a detected event

*Comment* The heading direction of the event

*Type* V2xFac\_SpeedType

*Type* V2xFac\_HeadingType

*Type* V2xFac\_TracesType

*Type* V2xFac\_RoadTypeType

*Comment* One or more paths

bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child present

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointPresenceType

*Description* Presence flags for V2xFac\_EventPointType

**[SWS\_V2xFac\_00204]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00077]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

eventSpeed

traces

roadType

eventPositionHeading

*Name* V2xFac\_LocationContainerType

*Available* 

*Elements*

⌋()

*Elements*

⌋()

65 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Comment* Type of a road segment.

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RoadTypeType

V2XFAC\_ROADTYPE\_URBAN\_

V2XFAC\_ROADTYPE\_URBAN\_

V2XFAC\_ROADTYPE\_NONURBAN\_

V2XFAC\_ROADTYPE\_ONURBAN\_

*Description* Enumeration of DE\_RoadType as defined in ETSI TS 102 894-2.

**[SWS\_V2xFac\_00241]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_TracesType

count

*Type* uint8

**[SWS\_V2xFac\_00205]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

this structure shall be used according that document.

*Description* LocationContainer as defined in ETSI EN 302 637-3. Values for data elements within

NOSTRUCTURALSEPARATIONTOOPPOSITELANES 0x00

WITHSTRUCTURALSEPARATIONTOOPPOSITELANES 0x01

NOSTRUCTURALSEPARATIONTOOPPOSITELANES 0x02

WITHSTRUCTURALSEPARATIONTOOPPOSITELANES 0x03

AUTOSAR CP R22-11

Urban road without structural separation to opposite lanes.

Urban road with structural separation to opposite lanes.

Non-urban road

Non-urban road with structural separation to opposite lanes.

without structural separation to opposite lanes.

66 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Type* V2xFac\_AlacarteContainerPresenceType

*Comment* Mark optional childs present or not

*Comment* The lane position of the event position

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_PathHistoryType

*Description* DF\_Traces as defined in ETSI TS 102 894-2. Size of the Array shall be 7.

*Kind Name Mask Description*

bit eventSpeed 0x04 Bit 2: Optional child present

bit eventPositionHeading 0x02 Bit 1: Optional child present

bit roadType 0x01 Bit 0 (LSB): Optional child present

values

*Available via* Rte\_V2xFac\_Type.h

*Variation* --

**[SWS\_V2xFac\_00206]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00078]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

lanePosition

*Type* sint8

impactReduction

*Name* V2xFac\_AlacarteContainerType

*Elements*

⌋()

*Elements*

⌋()

*Size* 7

*Comment* --

*Name* V2xFac\_LocationContainerPresenceType

*Description* Presence flags for V2xFac\_LocationContainerType

67 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Description* Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2.

POSITIONING\_SOLUTION 0x00 No GNSS

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSS 0x01 Global Navigation

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSS 0x02 Differential GNSS

SGNSSPLUSDR 0x03 GNSS and dead

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DR 0x05 dead reckoning

DGNSSPLUSDR 0x04 Differential GNSS and

*Type* V2xFac\_ImpactReductionContainerType

*Type* V2xFac\_PositioningSolutionTypeType

geographical position

*Type* V2xFac\_StationaryVehicleContainerType

this structure shall be used according that document.

V2XFAC\_POSITIONINGSOLUTIONTYPE\_NO\_

V2XFAC\_POSITIONINGSOLUTIONTYPE\_

V2XFAC\_POSITIONINGSOLUTIONTYPE\_

*Comment* Indicates the ambient temperature at the event position

*Description* AlacarteContainer as defined in ETSI EN 302 637-3. Values for data elements within

*Comment* Indicates the positioning technology being used to estimate a

*Comment* --

externalTemperature

*Type* sint8

positioningSolution

stationaryVehicle

*Comment* --

*Name* V2xFac\_PositioningSolutionTypeType

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00207]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Available* 

*Derived* 

*Range*

*Variation* --

⌋()

AUTOSAR CP R22-11

Satellite System

reckoning

dead reckoning

68 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

longitudinal carrier of vehicle

*Comment* Height of left longitudinal carrier of the vehicle from base to top

*Comment* Height of right longitudinal carrier of the vehicle from base to top

*Comment* Distance from the centre of vehicle front bumper to the front of the left

*Available* 

*Elements*

*Variation* --

**[SWS\_V2xFac\_00079]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ImpactReductionContainerType

heightLonCarrLeft

*Type* uint8

heightLonCarrRight

*Type* uint8

posLonCarrLeft

*Type* uint8

posLonCarrRight

⌋()

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AlacarteContainerPresenceType

*Description* Presence flags for V2xFac\_AlacarteContainerType

*Kind Name Mask Description*

bit lanePosition 0x20 Bit 5: Optional child present

bit impactReduction 0x10 Bit 4: Optional child present

bit externalTemperature 0x08 Bit 3: Optional child present

bit roadWorks 0x04 Bit 2: Optional child present

bit positioningSolution 0x02 Bit 1: Optional child present

bit stationaryVehicle 0x01 Bit 0 (LSB): Optional child present

**[SWS\_V2xFac\_00208]**⌈

*Kind* Bitfield

*Derived from* uint8

*Comment* Distance from the centre of vehicle front bumper to the front of the right

*Comment* Indicates the perpendicular distance from the centre of mass of an empty

*Comment* Perpendicular distance between front and rear axle of the wheel base of

*Comment* The smallest circular turn (i.e. U-turn) that the vehicle is capable of

*Comment* Perpendicular distance between the vehicle front line of the bounding box

*Comment* indicates whether a in vehicle seat is occupied at the moment when the

This DE includes whether an ITS message is transmitted as request from ITS-S or a response transmitted from ITS-S after receiving request from

and the front wheel axle in 10 centimetres

*Comment* Mass of an empty loaded vehicle in multiple of 100 kg

*Type* V2xFac\_PositionOfOccupantsType

impactReduction is generated

*Type* V2xFac\_RequestResponseIndicationType

*Comment* Indicates the perpendicular inter-distance of neighbouring pillar

longitudinal carrier of vehicle

*Type* V2xFac\_PositionOfPillarsType

load vehicle

vehicle

making

69 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Description* ImpactReductionContainer as defined in ETSI EN 302 637-3. Values for data

*Type* uint8

positionOfPillars

posCentMass

*Type* uint8

wheelBaseVehicle

*Type* uint8

turningRadius

posFrontAx

vehicleMass

*Comment*

*Type* uint16

requestResponseIndication

other ITS-Ss

*Type* uint8

*Type* uint8

positionOfOccupants

70 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

elements within this structure shall be used according that document.

*Comment* Number of valid elements within array.

*Description* DF\_PositionOfPillars as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

*Kind Name Mask Description*

bit row1LeftOccupied 0x80000 Bit 19: row 1 left occupied

bit row1RightOccupied 0x40000 Bit 18: row 1 right occupied

bit row1MidOccupied 0x20000 Bit 17: row 1 mid occupied

bit row1NotDetectable 0x10000 Bit 16: row 1 not detectable

bit row1NotPresent 0x8000 Bit 15: row 1 not present

bit row2LeftOccupied 0x4000 Bit 14: row 2 left occupied

bit row2RightOccupied 0x2000 Bit 13: row 2 right occupied

bit row2MidOccupied 0x1000 Bit 12: row 2 mid occupied

*Variation* --

*via* Rte\_V2xFac\_Type.h

count

values

*Available via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00210]**⌈

*Kind* Bitfield

*Derived from* uint32

*Elements*

*Name* V2xFac\_PositionOfPillarsType

*Type* uint8

*Size* 3

*Comment* --

*Name* V2xFac\_PositionOfOccupantsType

*Type* Array of uint8

**[SWS\_V2xFac\_00209]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

⌋()

⌋()

bit row2NotDetectable 0x800 Bit 11: row 2 not detectable

bit row2NotPresent 0x400 Bit 10: row 2 not present

bit row3LeftOccupied 0x200 Bit 9: row 3 left occupied

bit row3RightOccupied 0x100 Bit 8: row 3 right occupied

bit row3MidOccupied 0x80 Bit 7: row 3 mid occupied

bit row3NotDetectable 0x40 Bit 6: row 3 not detectable

bit row3NotPresent 0x20 Bit 5: row 3 not present

bit row4LeftOccupied 0x10 Bit 4: row 4 left occupied

bit row4RightOccupied 0x08 Bit 3: row 4 right occupied

bit row4MidOccupied 0x04 Bit 2: row 4 mid occupied

bit row4NotDetectable 0x02 Bit 1: row 4 not detectable

*Description* BitString DE\_PositionOfOccupants as defined in ETSI TS 102 894-2.

*Variation* --

**[SWS\_V2xFac\_00242]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00081]**⌈

*Kind* Structure

*Elements* presence

⌋()

*Range*

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RequestResponseIndicationType

*Name* V2xFac\_StationaryVehicleContainerType

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

V2XFAC\_REQUESTRESPONSEINDICATION\_REQUEST 0x00 Request

V2XFAC\_REQUESTRESPONSEINDICATION\_RESPONSE 0x01 Response

*Description* Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2.

71 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

72 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

MINUTE 0x00 less than 1 minute

MINUTES 0x01 less than 2 minutes

MINUTES 0x02 less than 15 minutes

*Type* V2xFac\_StationaryVehicleContainerPresenceType

*Comment* Duration in minutes of a vehicle being stationary

*Comment* Additional information to describe causes of the stationary vehicle

*Comment* Provides information related to the identification of a vehicle

*Comment* Mark optional childs present or not

*Type* V2xFac\_StationarySinceType

*Type* V2xFac\_CauseCodeType

*Comment* Number of occupants in a vehicle

*Type* V2xFac\_VehicleIdentificationType

*Type* V2xFac\_EnergyStorageType

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_1\_

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_2\_

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_15\_

*Comment* Type of energy being used and stored

*Description* StationaryVehicleContainer as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

stationarySince

stationaryCause

numberOfOccupants

vehicleIdentification

energyStorageType

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_StationarySinceType

**[SWS\_V2xFac\_00216]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

⌋()

*Type* uint8

73 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Kind Name Mask Description*

bit stationarySince 0x20 Bit 5: Optional child present

bit stationaryCause 0x10 Bit 4: Optional child present

bit carryingDangerousGoods 0x08 Bit 3: Optional child present

bit numberOfOccupants 0x04 Bit 2: Optional child present

V2XFAC\_STATIONARYSINCE\_EQUAL\_OR\_

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EnergyStorageType

**[SWS\_V2xFac\_00217]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

*Elements*

*Variation* --

**[SWS\_V2xFac\_00218]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

⌋()

*Available via* Rte\_V2xFac\_Type.h

⌋()

*Description* Enumeration of DE\_StationarySince as defined in ETSI TS 102 894-2.

*Kind Name Mask Description*

bit diesel 0x04 Bit 2: diesel

*Description* BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2.

*Name* V2xFac\_StationaryVehicleContainerPresenceType

bit gasoline 0x02 Bit 1: gasoline

bit ammonia 0x01 Bit 0 (LSB): ammonia

bit hydrogenStorage 0x40 Bit 6: hydrogen storage

bit liquidPropaneGas 0x10 Bit 4: liquid propane gas

bit electricEnergyStorage 0x20 Bit 5: electric energy storage

bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

GREATER\_15\_MINUTES 0x03 equal or greater 15

AUTOSAR CP R22-11

minutes

bit vehicleIdentification 0x02 Bit 1: Optional child present

*Type* V2xFac\_VehicleIdentificationPresenceType

*Comment* Mark optional childs present or not

*Comment* World Manufacturer Identifier (WMI)

*Comment* Vehicle Descriptor Section (VDS)

within this structure shall be used according that document.

*Kind Name Mask Description*

*Description* DF\_VehicleIdentification as defined in ETSI TS 102 894-2. Values for data elements

*Type* V2xFac\_WmiNumberType

*Type* V2xFac\_VdsType

*Name* V2xFac\_VehicleIdentificationPresenceType

*Description* Presence flags for V2xFac\_VehicleIdentificationType

*Description* Presence flags for V2xFac\_StationaryVehicleContainerType

*Variation* --

**[SWS\_V2xFac\_00230]**⌈

*Kind* Structure

⌋()

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

*Available via* Rte\_V2xFac\_Type.h

presence

wmiNumber

vds

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00223]**⌈

*Kind* Bitfield

*Derived from* uint8

*Name* V2xFac\_VehicleIdentificationType

bit energyStorageType 0x01 Bit 0 (LSB): Optional child present

74 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

bit wmiNumber 0x02 Bit 1: Optional child present

bit vds 0x01 Bit 0 (LSB): Optional child present

75 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

*Variation* --

**[SWS\_V2xFac\_00243]**⌈

*Kind* Structure

⌋()

*Elements*

*Variation* --

⌋()

*Elements*

*Variation* --

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_WmiNumberType

count

values

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VdsType

count

values

*Available via* Rte\_V2xFac\_Type.h

*Type* uint8

*Size* 6

*Comment* --

*Type* Array of uint8

**[SWS\_V2xFac\_00244]**⌈

*Kind* Structure

*Type* uint8

*Size* 3

*Comment* --

*Type* Array of uint8

*Comment* Number of valid elements within array.

*Description* DE\_WMInumber as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

*Comment* Number of valid elements within array.

*Description* DE\_VDS as defined in ETSI TS 102 894-2. Size of the Array shall be 6.

<span id="page-75-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-75-1"></span>**9.1 CAM Generation and Transmission**

«module» SchM

V2xFac\_Vdp(V2xFac\_CoopAwarenessType vdpData)

V2xFac\_CaBs\_MainFunction()

**Figure 9.1 CAM Generation and Transmission**

«module» V2xFac

Compose CAM()

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xFac\_TxConfirmation(uint16)

76 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

AUTOSAR CP R22-11

«module» V2xBtp

<span id="page-76-0"></span>**9.2 DENM Generation and Transmission**

77 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

78 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const

V2xFac\_TxConfirmation(uint16)

V2xFac\_TxConfirmation(uint16)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16,

V2xFac\_TxConfirmation(uint16)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16,

const uint8\*)

Compose DENM()

Update DENM()

const uint8\*)

uint8\*)

Update DENM()

«module» V2xFac

TriggerEvent(V2xFac\_DenMsgType, uint32, uint16,

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

UpdateEvent(V2xFac\_DenMsgType, uint32, uint16,

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2xFac\_GnDestinationAreaType,

V2xFac\_GnDestinationAreaType,

TerminateEvent(V2xFac\_DenMsgType,

V2xFac\_GnDestinationAreaType, V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

uint32, uint16,

V2X Application SW-C

alt Trigger DENM

alt Update DENM

alt Terminate DENM

AUTOSAR CP R22-11

«module» V2xBtp

V2xDM\_V2xStackRxIndication(uint32, uint8\*, uint32)

**Figure 9.2 DENM Generation and Transmission**

«module» V2xFac

**Figure 9.3 Message Reception**

<span id="page-78-0"></span>**9.3 Message Reception**

V2xFac\_RxIndication(uint32, const

V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xBtp

79 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

AUTOSAR CP R22-11

«module» V2xDM

<span id="page-79-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

<span id="page-79-2"></span>meanings of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-29-0)

**SWS Item** [ECUC\_V2xFac\_00001]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the V2xFac module.

Vehicle-2-X Facilities

**Module Name** V2xFac

**Post-Build Variant Support** false

**Name Multiplicity Scope / Dependency**

V2xFac.

**10.1.1 Variants**

**10.1.2 V2xFac**

**Included Containers**

V2xFacConfig 1

General <sup>1</sup>

**Container** 

V2xFac-

<span id="page-79-3"></span>COMPILE ⌋ (SRS\_BSW\_00345)

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-79-1"></span>Chapter 10.2 specifies additionally published information of the module V2xFac.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xFac\_00238]** ⌈ The V2xFsc module only supports VARIANT-PRE-

80 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

This container contains the configuration parameters and sub

This container contains the general configuration parameters of the

containers of the AUTOSAR V2xFac module.

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xFac: EcucModuleDef

+module

upperMultiplicity = 1 lowerMultiplicity = 0

V2xFacGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-80-0"></span>**10.1.3 V2xFacGeneral**

**Container** V2xFac

**Configuration Parameters**

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.1

**Parent** 

**SWS Item** [ECUC\_V2xFac\_00002]

Facilities

**SWS Item** [ECUC\_V2xFac\_00006]

**Parent Container** V2xFacGeneral

**Type** EcucFloatParamDef

**Parameter Name** V2xFacCaBsMainFunctionPeriod

Function.Unit: [s]

**Container Name** V2xFacGeneral

81 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Description** This container contains the general configuration parameters of the Vehicle-2-X

**Description** This parameter defines the schedule period of V2xFac\_CaBs\_Main

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Switches the Default Error Tracer (Det) detection and notification ON or

**Link time** --

**Post-build time** --

**Description** This parameter defines the schedule period of V2xFac\_DenBs\_Main

**Link time** --

**Post-build time** --

82 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

• true: enabled (ON) • false: disabled (OFF)

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Parent Container** V2xFacGeneral

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.1

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xFac\_00004]

**Parameter Name** V2xFacDevErrorDetect

**Type** EcucBooleanParamDef

OFF.

**Parent Container** V2xFacGeneral

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Default value** false

**SWS Item** [ECUC\_V2xFac\_00005]

**Parameter Name** V2xFacDenBsMainFunctionPeriod

Function.Unit: [s]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This configuration value defines the station type information of the originating ITS-S, RoadSideUnit (15) not supported by AUTOSAR.

V2XFAC\_ST\_BUS --

V2XFAC\_ST\_CYCLIST --

V2XFAC\_ST\_HEAVYTRUCK --

V2XFAC\_ST\_LIGHTTRUCK --

**Link time** --

**Post-build time** --

**Description** This parameter defines the schedule period of V2xFac\_RxS\_Main

83 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** V2xFacGeneral

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[

**Default value** 0.1

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xFac\_00007]

**Type** EcucEnumerationParamDef

**Parameter Name** V2xFacStationType

**Parent Container** V2xFacGeneral

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Class**

**Range**

**SWS Item** [ECUC\_V2xFac\_00015]

**Parameter Name** V2xFacRxSMainFunctionPeriod

Function.Unit: [s]

**Value Configuration** 

**Class**

V2XFAC\_ST\_MOPED --

V2XFAC\_ST\_MOTORCYCLE --

V2XFAC\_ST\_PASSENGERCAR --

V2XFAC\_ST\_PEDESTRIAN --

V2XFAC\_ST\_SPECIALVEHICLES --

V2XFAC\_ST\_TRAILER --

V2XFAC\_ST\_TRAM --

V2XFAC\_ST\_UNKNOWN --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Enable/disables the API for reading the version information of the V2x

**Default value** V2XFAC\_ST\_UNKNOWN

**SWS Item** [ECUC\_V2xFac\_00003]

**Parameter Name** V2xFacVersionInfoApi

**Type** EcucBooleanParamDef

Fac Module.

• true: enabled (ON) • false: disabled (OFF)

**Parent Container** V2xFacGeneral

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Configuration** 

**Dependency** scope: local

84 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

V2XFAC\_ST\_UNKNOWN: EcucEnumerationLiteralDef

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

V2xFacRxSMainFunctionPeriod: EcucFloatParamDef

V2XFAC\_ST\_CYCLIST: EcucEnumerationLiteralDef

+literal

+literal

V2XFAC\_ST\_MOTORCYCLE: EcucEnumerationLiteralDef

+literal

V2XFAC\_ST\_BUS: EcucEnumerationLiteralDef

V2XFAC\_ST\_TRAILER: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

V2XFAC\_ST\_TRAM: EcucEnumerationLiteralDef

+literal

+literal

+literal

85 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**No Included Containers**

V2xFacGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

V2xFacVersionInfoApi: EcucBooleanParamDef defaultValue = false

V2xFacDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF defaultValue = 0.1

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF defaultValue = 0.1

V2xFacStationType: EcucEnumerationParamDef defaultValue = V2XFAC\_ST\_UNKNOWN

V2xFacDenBsMainFunctionPeriod: EcucFloatParamDef

V2xFacCaBsMainFunctionPeriod: EcucFloatParamDef

AUTOSAR CP R22-11

V2XFAC\_ST\_PEDESTRIAN: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOPED: EcucEnumerationLiteralDef

V2XFAC\_ST\_PASSENGERCAR: EcucEnumerationLiteralDef

> V2XFAC\_ST\_LIGHTTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_HEAVYTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_SPECIALVEHICLES: EcucEnumerationLiteralDef

86 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Description** This container contains the configuration parameters and sub containers of the

Config 1..\* This container contains the configuration of all messages that shall be passed on to the V2x Data Manager.

+subContainer

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-85-0"></span>**10.1.4 V2xFacConfig**

**Container** 

**Parent** 

**SWS Item** [ECUC\_V2xFac\_00011]

AUTOSAR V2xFac module.

**Name Multiplicity Scope / Dependency**

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-85-1"></span>**10.1.5 V2xFacDmMsgConfig**

**SWS Item** [ECUC\_V2xFac\_00012]

**Container Name** V2xFacDmMsgConfig

**Parent Container** V2xFacConfig

**Name** V2xFacConfig

**Container** V2xFac

**Configuration Parameters**

**Included Containers**

**Container** 

V2xFacDmMsg-

87 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

BTP port, even if this is not intended by the standard.

**Description** This container contains the configuration of all messages that shall be passed on to the V2x Data Manager.

**Description** This parameter contains the destination port identifier that references the

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

This parameter contains the message identifier related to the V2X message that can be received on the associated BTP port as specified in ETSI ITS 102 894-

Note: Nothing precludes to use several message configurations to receive the same type of message on several BTP ports or several messages on the same

**Link time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-Build Variant** 

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_V2xFac\_00016]

**Parameter Name** V2xFacV2xMessageId

**Parent Container** V2xFacDmMsgConfig

2.

**SWS Item** [ECUC\_V2xFac\_00013]

**Parent Container** V2xFacDmMsgConfig

**Type** EcucIntegerParamDef

V2x message.

**Parameter Name** V2xFacDmPortId

**Multiplicity** 

**Multiplicity** true

88 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Symbolic name reference to [V2xDMMessage]

**Type** Symbolic name reference to V2xDMMessage

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_V2xFac\_00014]

**Parameter Name** V2xFacDmMsgRef

**Parent Container** V2xFacDmMsgConfig

**Type** EcucIntegerParamDef

**Range** 0 .. 255

**Default value** --

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

89 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities

V2xFacDmMsgRef: EcucReferenceDef

requiresSymbolicNameValue = true

+reference +destination

V2xFacDmPortId: EcucIntegerParamDef

V2xFacV2xMessageId: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

V2xDMMessage: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from V2XDataManager)*

<span id="page-89-0"></span>**11 Not applicable requirements**

90 of 90 Document ID 795: AUTOSAR\_SWS\_V2XFacilities