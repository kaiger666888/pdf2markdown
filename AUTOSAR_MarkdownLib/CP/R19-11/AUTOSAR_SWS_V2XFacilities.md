Added support for C2CCC BSP 1.3

 Service API bugs corrections Changed Document Status from

Editorial Changes

Final to published

Editorial Changes

Initial Release

Added IVIM supporting

 Added SPATEM supporting Added MAPEM supporting

1 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Document Title** Specification of Vehicle-2-X

Facilities

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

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

**Document Identification No** 795

2 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

**Table of Contents**

3 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1 Introduction and functional overview [...................................................................](#page-5-0) 6

2 Acronyms and abbreviations [.............................................................................](#page-10-0) 11 3 [Related documentation......................................................................................](#page-11-0) 12

3.1 [Input documents..........................................................................................](#page-11-1) 12 3.2 Related standards and norms [.....................................................................](#page-11-2) 12 3.3 Related specification [...................................................................................](#page-12-0) 13

4 Constraints and assumptions [............................................................................](#page-14-0) 15

5 [Dependencies to other modules........................................................................](#page-15-0) 16

6 Requirements traceability [..................................................................................](#page-17-0) 18 7 Functional specification [.....................................................................................](#page-19-0) 20

7.1 Startup behavior [..........................................................................................](#page-19-1) 20 7.2 General Format Specification [......................................................................](#page-20-0) 21 7.3 [CA Functional Specification.........................................................................](#page-20-1) 21 7.3.1 [CA Initialization, Activation and Deactivation](#page-20-2) ........................................ 21 7.3.2 [CAM Generation, Sending and Receiving, Frequency Management....](#page-21-0) 22 7.3.3 [CAM Generation Frequency Management for RSU ITS-Ss..................](#page-22-0) 23 7.3.4 CAM Time Requirement [.......................................................................](#page-22-1) 23 7.3.5 CAM Format Specification [....................................................................](#page-23-0) 24 7.4 DEN Functional Specification [......................................................................](#page-24-0) 25 7.4.1 [DEN Initialization...................................................................................](#page-24-1) 25 7.4.2 DENM Transmission Management [.......................................................](#page-24-2) 25 7.4.3 DENM Reception Management [............................................................](#page-24-3) 25 7.4.4 DENM Repetition [..................................................................................](#page-24-4) 25 7.4.5 [DENM Keep Alive Forwarding \(KAF\)....................................................](#page-25-0) 26 7.4.6 [DENM Format Specification..................................................................](#page-25-1) 26 7.5 IVI Functional Specification [.........................................................................](#page-27-0) 28

5.3 [V2x Vehicle Data Provider...........................................................................](#page-15-1) 16 5.4 V2x Proxy [....................................................................................................](#page-15-2) 16 5.5 [V2x Applications..........................................................................................](#page-15-3) 16 5.6 [AUTOSAR V2xBtp.......................................................................................](#page-16-0) 17

4.1 Limitations [...................................................................................................](#page-14-1) 15 4.2 Applicability to car domains [.........................................................................](#page-14-2) 15 4.3 [Authorisation Tickets and Pseudonyms.......................................................](#page-14-3) 15

1.1 Architectural overview [...................................................................................](#page-5-1) 6 1.2 [Functional overview.......................................................................................](#page-6-0) 7 1.2.1 [Cooperative Awareness \(CA\)..................................................................](#page-6-1) 7 1.2.2 [Decentralized Environmental Notification \(DEN\).....................................](#page-6-2) 7 1.2.3 [Vehicle Data Provider \(VDP\)...................................................................](#page-7-0) 8 1.2.4 Local Dynamic Map (LDM) [.....................................................................](#page-7-1) 8 1.2.5 [Infrastructure to Vehicle Information \(IVI\)](#page-8-0) .............................................. 9 1.2.6 [Road and Lane Topology \(RLT\) service](#page-8-1) ................................................. 9 1.2.7 [Traffic Light Maneuver \(TLM\) service](#page-8-2) ..................................................... 9

**1 Introduction and functional overview**

driver layer forms the V2X stack within the AUTOSAR architecture.

The V2xFac module is designed to be hardware independent.

<span id="page-5-1"></span>and on lower V2xBtp module.

between V2X applications.

Environmental Notification (DEN).

**1.1 Architectural overview**

Software architecture is shown in below.

<span id="page-5-0"></span>This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Facilities (V2xFac). The Vehicle-2-X Facilities layer together with the Vehicle-2-X Basic Transport (V2xBtp), the Vehicle-2-X

GeoNetworking (V2xGn), Vehicle-2-X Management (V2xM) and the communication

The V2xFac module is dependent on services of V2X entities in the application layer

Positioning of the V2xFac module within the AUTOSAR BSW and the Layered

6 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 1 – AUTOSAR BSW software architecture - V2xFac scope**

The V2xFac module supports common message management for data exchange

It provides the basic services (BS) Cooperative Awareness (CA) and Decentralized

<span id="page-6-0"></span>**1.2 Functional overview**

(see [\[10\]](#page-11-3) chapter 4).

to the V2X Applications.

provide the following sub-functions

<span id="page-6-2"></span>For details see [\[10\]](#page-11-3) chapter 5.2.

CAM transmission management CAM reception management

Encode CAM Decode CAM

layers."

**1.2.1 Cooperative Awareness (CA)**

<span id="page-6-1"></span>The V2xFac module implements the basic services CA and DEN.

**1.2.1.1 CA basic service in the AUTOSAR architecture**

It provides two services: sending and receiving of CAMs.

layers of the V2X stack to disseminate the CAM.

AUTOSAR service interface V2xApplRxIndicationCam.

received CAM content for further processing (V2x Receiver).

**1.2.1.2 CA basic service functional architecture**

**1.2.2 Decentralized Environmental Notification (DEN)**

**1.2.2.1 DEN basic service in the AUTOSAR architecture**

The CA basic service is a facilities layer entity that operates the CAM protocol.

The CA basic service generates and sends CAMs to other ITS-Ss or it receives

CAMs from ITS-Ss and provides them to the V2x-Applications in the application layer

The CA basic service uses the services provided by the protocol entities of the lower

Upon receiving a CAM, the CA basic service makes the content of the CAM available

Received CAMs are given to the upper Application layer via their standardized

It may interface with the AUTOSAR application layer in order to collect relevant information for CAM generation (Vehicle Data Provider - VDP) and to forward the

"The CA basic service is part of the Application Support domain of the Facilities Layer according to ETSI TS 102 894-1 [\[12\]](#page-11-4) shows the functional block diagram with the functional blocks of the CA basic service and interfaces to other facilities and

For sending and receiving CAMs, the CA basic service part of the V2xFac shall

7 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The DEN basic service is a facilities layer entity that operates the DENM protocol. It provides services to entities at the AUTOSAR application layer.(refer to [\[11\]](#page-11-5) chapter

The DEN basic service generates and sends DENMs to other ITS-Ss or it receives

Upon receiving a DENM, the DEN basic service makes the content of the DENM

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

DENMs from other ITS-Ss and provides them to the V2x-Applications in the

For Details see [\[11\]](#page-11-5) chapter 5.3. Position and Time management (POTI)

**1.2.2.2 DEN basic service functional architecture**

application layer (see [\[11\]](#page-11-5) chapter 5 and 6).

available to the V2X Applications.

DEN transmission management DEN reception management

Application layer and is not part of V2xFac.

Application layer and is not part of V2xFac.

Keep-Alive forwarding

<span id="page-7-0"></span>For details See [\[11\]](#page-11-5) chapter 5.1.

**1.2.3 Vehicle Data Provider (VDP)**

**1.2.4 Local Dynamic Map (LDM)**

received CAM or DENM data.

For details see [\[15\]](#page-12-2) chapter 5.1.

4.2)

sub-functions

Encode DEN Decode DEN

and time information.

information."

8 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-8-0"></span>**1.2.5 Infrastructure to Vehicle Information (IVI)**

the V2X Applications.

sub-functions

Decode IVIM

IVIM reception management

available to the V2X Applications.

following sub-functions

Decode MAPEM

MAPEM reception management

<span id="page-8-2"></span>**1.2.7 Traffic Light Maneuver (TLM) service**

**1.2.7.1 TLM service in the AUTOSAR architecture**

<span id="page-8-1"></span>**1.2.6 Road and Lane Topology (RLT) service**

**1.2.5.1 IVI service in the AUTOSAR architecture**

V2x-Applications in the application layer (see [\[20\]](#page-12-3) chapter 7).

AUTOSAR service interface V2xApplRxIndicationIvim.

**1.2.5.2 IVI service functional architecture**

The IVI service is a facilities layer entity that provides receiving of IVIMs.

The IVI service receives IVIMs from Infrastructure ITS-Ss and provides them to the

Upon receiving an IVIM, the IVI service makes the content of the IVIM available to

Received IVIMs are given to the upper Application layer via their standardized

The IVI service is part of the Application Support domain of the Facilities Layer

functional blocks of the IVI service and interfaces to other facilities and layers.

The RLT service is a facilities layer entity that provides receiving of MAPEMs.

Upon receiving a MAPEM, the RLT service makes the content of the MAPEM

Received MAPEMs are given to the upper Application layer via their standardized

The RLT service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[20\]](#page-12-3) shows the functional block diagram with the functional blocks of the RLT services and interfaces to other facilities and layers.

For receiving MAPEMs, the RLT service part of the V2xFac shall provide the

the V2x-Applications in the application layer (see [\[20\]](#page-12-3) chapter 6).

AUTOSAR service interface V2xApplRxIndicationMapem.

**1.2.6.1 RLT service functional architecture**

The RLT service receives MAPEMs from Infrastructure ITS-Ss and provides them to

For receiving IVIMs, the IVI service part of the V2xFac shall provide the following

according to ETSI TS 103 301 [\[20\]](#page-12-3) which shows the functional block diagram with the

9 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The TLM service is a facilities layer entity that provides receiving of SPATEMs.

The TLM service receives SPATEMs from Infrastructure ITS-Ss and provides them to

Upon receiving a SPATEM, the TLM service makes the content of the SPATEM

The TLM service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[20\]](#page-12-3) which shows the functional blocks of the TLM

For receiving SPATEMs, the TLM service part of the V2xFac shall provide the

Received SPATEMs are given to the application layer via their standardized

the V2x-Applications in the application layer (see [\[20\]](#page-12-3) chapter 5).

AUTOSAR service interface V2xApplRxIndicationSpatem.

**1.2.7.2 TLM service functional architecture**

services and interfaces to other facilities and layers.

SPATEM reception management

available to the V2X Applications.

following sub-functions

Decode SPATEM

10 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**2 Acronyms and abbreviations**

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

<span id="page-10-0"></span>*Abbreviation / Acronym:*

11 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or

<span id="page-11-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_V2XComStackTypes.pdf

[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

ETSI EN 302 665 V1.1.1 (2010-09)

ETSI EN 302 637-2 V1.4.1 (2019-04)

ETSI EN 302 637-3 V1.3.1 (2019-04)

ETSI TS 102 894-1 V1.1.1 (2013-08)

ETSI TS 102 894-2 V1.3.1 (2018-08)

AUTOSAR\_SWS\_Vehicle-2-X BasicTransport.pdf

[7] Specification of Module V2X Communication Stack Types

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

12 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Part 3: Specifications of Decentralized Environmental Notification Basic

Part 1: Facility layer structure, functional requirements and specifications

<span id="page-11-4"></span>[12] Intelligent Transport Systems (ITS); Users and applications requirements;

<span id="page-11-10"></span>[13] Intelligent Transport Systems (ITS); Users and applications requirements; Part 2: Applications and facilities layer common data dictionary

<span id="page-12-1"></span>[14] Intelligent Transport System (ITS); Facilities layer function;

[16] Intelligent Transport Systems (ITS); OSI cross-layer topics;

[17] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-12-8"></span>[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-12-2"></span>[15] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of

Part 11: Interface between networking and transport layer and facilities layer

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-12-3"></span>[20] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication requirements for

<span id="page-12-4"></span>[21] ISO/TS 19321 (2015): Intelligent transport systems -- Cooperative ITS --

<span id="page-12-5"></span>[22] ISO/TS 19091 (2017): Intelligent transport systems -- Cooperative ITS -- Using V2I and I2V communications for applications related to signalized intersections

GeoNetworking; Port Numbers for the Basic Transport Protocol (BTP)

Dictionary of in-vehicle information (IVI) data structures

<span id="page-12-7"></span>[23] SAE J 2945/1, On-Board System Requirements for V2V Safety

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

<span id="page-12-6"></span>[19] C2C-CC BSP Requirement

infrastructure services

Communications

ETSI TS 103 248 V1.2.1

<span id="page-12-0"></span>**3.3 Related specification**

[\[3\]](#page-11-6) which is also valid for V2xFac.

Part 5: Transport Protocols;

13 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-11-6) shall be considered as additional and

required specification for V2xFac.

14 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-14-0"></span>**4 Constraints and assumptions**

by Car-2-Car-Consortium and C-Roads platform.

**4.2 Applicability to car domains**

<span id="page-14-3"></span>This specification is applicable to all car domains.

**4.3 Authorisation Tickets and Pseudonyms**

The V2X modules follow the guidance regarding the Day-1 scenarios defined

<span id="page-14-2"></span>Extensions to US, Japan, China regions are planned for the future releases.

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

<span id="page-14-1"></span>**4.1 Limitations**

15 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**5 Dependencies to other modules**

In development mode, the V2xFac module reports errors through the

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

Det\_ReportError function of the DET Module [\[4\].](#page-11-7)

**5.3 V2x Vehicle Data Provider**

<span id="page-15-3"></span>in-vehicle network is implementation specific.

these modules use.

<span id="page-15-1"></span>[8.3.1.](#page-32-1)

**5.4 V2x Proxy**

**5.5 V2x Applications**

**[SWS\_V2xFac\_00100]**).

are provided.

<span id="page-15-0"></span>This section describes the relations of the V2xFac module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xFac module and the V2xFac services that

The EcuM [\[5\]](#page-11-8) initializes the V2xFac module by calling V2xFac\_Init specified in

<span id="page-15-2"></span>The V2xFac module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface V2xFacVdp (see **[SWS\_V2xFac\_00094]**).

The V2x Proxy is an Application that listens to every CAM and DENM via the Sender-Receiver-Interfaces V2xApplRxIndicationCam and V2xApplRxIndicationDenm and transmits it to one or more ECU's via in-vehicle networks. The transmission via the

The V2xFac module delivers received DENM data to the V2x Applications by using

The V2xFac module delivers received CAM data to the V2x Applications by using the Sender-Receiver-Interface V2xApplRxIndicationCam (see **[SWS\_V2xFac\_00100]**).

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent

The V2xFac module delivers received IVIM data to the V2x Applications by using the Sender-Receiver-Interface V2xApplRxIndicationIvim (see [**SWS\_V2xFac\_00254**]).

the Sender-Receiver-Interface V2xApplRxIndicationDenm (see

16 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The V2xFac module delivers received MAPEM data to the V2x Applications by using

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[6\],](#page-11-9) see

The V2xFac module assumes a request primitive (see **[SWS\_V2xFac\_00092]**) to be

The V2xFac module delivers received SPATEM data to the V2x Applications by

using the Sender-Receiver-Interface V2xApplRxIndicationSpatem (see

the Sender-Receiver-Interface V2xApplRxIndicationMapem (see

**[SWS\_V2xFac\_00092]**) to be provided by the V2xBtp module.

provided by the Vehicle-2-X Management (V2xM) module.

[**SWS\_V2xFac\_00260**]).

<span id="page-16-0"></span>[**SWS\_V2xFac\_00268**]).

5.6 **AUTOSAR V2xBtp**

**5.7 AUTOSAR V2xM**

17 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

SWS\_V2xFac\_20168, SWS\_V2xFac\_20185, SWS\_V2xFac\_20215, SWS\_V2xFac\_20256, SWS\_V2xFac\_20257, SWS\_V2xFac\_20313

SWS\_V2xFac\_20444, SWS\_V2xFac\_20445

SWS\_V2xFac\_20215, SWS\_V2xFac\_20291

SWS\_V2xFac\_20285, SWS\_V2xFac\_20286, SWS\_V2xFac\_20287, SWS\_V2xFac\_20288, SWS\_V2xFac\_20289, SWS\_V2xFac\_20302, SWS\_V2xFac\_20303, SWS\_V2xFac\_20304, SWS\_V2xFac\_20305, SWS\_V2xFac\_20306, SWS\_V2xFac\_20307, SWS\_V2xFac\_20308

SWS\_V2xFac\_00231, SWS\_V2xFac\_00294, SWS\_V2xFac\_00295, SWS\_V2xFac\_00296, SWS\_V2xFac\_20292, SWS\_V2xFac\_20297

SWS\_V2xFac\_00246, SWS\_V2xFac\_00247, SWS\_V2xFac\_00254, SWS\_V2xFac\_91603,

SWS\_V2xFac\_00248, SWS\_V2xFac\_00257,

<span id="page-17-0"></span>**6 Requirements traceability**

pre-compile configuration

V2X system shall follow additional guidance given by C2C-CC requirements

vehicle states in a consistent

applications to deactivate transmission of CAMs

manage the life time of all

send messages with valid

Layer shall handle DENM

Layer shall generate traces

service shall be compliant to

service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service

layer shall support receiving

V2X system shall follow additional guidance given by C-Roads requirements

ETSI Specification of Cooperative Awareness

provide functionality for generating traces and path

DENM packets

postion and time

and path histories

SRS\_BSW\_00345 BSW Modules shall support

SRS\_V2X\_00010 The implementation of the

SRS\_V2X\_00190 The V2X system shall handle

manner

SRS\_V2X\_00214 The V2X system shall allow

SRS\_V2X\_00291 The V2X system shall only

SRS\_V2X\_00301 The V2X system's Facility

SRS\_V2X\_00318 The V2X system's Facility

histories

SRS\_V2X\_00711 The V2X system's CA basic

Basic Service

SRS\_V2X\_00741 The V2X system's DEN basic

SRS\_V2X\_10001 The V2X system's Facility

SRS\_V2X\_10002 The implementation of the

IVI messages

SRS\_V2X\_00693 The V2X system shall

repetition

SRS\_V2X\_00259 The V2X system shall

**Requirement Description Satisfied by**

SWS\_V2xFac\_00238

SWS\_V2xFac\_00006

SWS\_V2xFac\_20259

SWS\_V2xFac\_00029

SWS\_V2xFac\_20318

SWS\_V2xFac\_00232

SWS\_V2xFac\_91604

SWS\_V2xFac\_00265

18 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

SRS\_V2X\_10003 The V2X system's Facility SWS\_V2xFac\_00247, SWS\_V2xFac\_00256,

SWS\_V2xFac\_00260, SWS\_V2xFac\_91600,

SWS\_V2xFac\_00247, SWS\_V2xFac\_00264, SWS\_V2xFac\_00268, SWS\_V2xFac\_91606,

SWS\_V2xFac\_91601

SWS\_V2xFac\_91607

layer shall support receiving

layer shall support receiving SPAT extended messages

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from

MAPEM messages

SRS\_V2X\_10004 The V2X system's Facility

requirement has its origin:

and not inherited.

C2C-CC Basic System Profile

**Note:**

19 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**7 Functional specification**

Decentralized Environmental Notification (DEN).

(SRS\_V2X\_00741)

BTP port number Service 2001 CA 2002 DEN 2003 RLT 2004 TLM 2006 IVI

**[SWS\_V2xFac\_00264]** ⌈

**[SWS\_V2xFac\_20444]**⌈

**[SWS\_V2xFac\_20445]**⌈

(SRS\_V2X\_00190)

(SRS\_V2X\_00190)

<span id="page-19-1"></span>**7.1 Startup behavior**

the internal states of the V2xFac module.

**[SWS\_V2xFac\_00001]**⌈

create:

<span id="page-19-0"></span>The V2xFac module operates the basic services Cooperative Awareness (CA) and

**[SWS\_V2xFac\_00231]** ⌈ The V2xFac module shall implement the CA Basic Service as specified in [\[10\]](#page-11-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_00711)

**[SWS\_V2xFac\_00232]** ⌈ The V2xFac module shall implement the DEN Basic

**[SWS\_V2xFac\_00246]** ⌈ The V2xFac module shall implement the IVI Service as specified in [\[20\]](#page-12-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_10001)

[**SWS\_V2xFac\_00247**] ⌈ The V2xFac module shall use the following BTP ports:

**[SWS\_V2xFac\_00256]** ⌈ The V2xFac module shall implement the RLT Service as specified in [\[20\]](#page-12-3) unless specified otherwise in this document. ⌋ (SRS\_V2X\_10003)

The V2xFac module shall implement the TLM Service as specified in [\[20\]](#page-12-3) unless

For a stationary vehicle, the system shall report the last estimated heading value. ⌋

At system start-up, the system shall report the heading value based on this stored heading value and the current gear position, until the vehicle is no longer stationary. ⌋

At system shutdown, the system shall store the last heading value and the

Service as specified in [\[11\]](#page-11-5) unless specified otherwise in this document ⌋

⌋ (SRS\_V2X\_10001, SRS\_V2X\_10003, SRS\_V2X\_10004)

specified otherwise in this document. ⌋ (SRS\_V2X\_10004)

corresponding gear position (forward, neutral or backward).

20 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function V2xFac\_Init (refer to chapter 8.3.2) of the V2xFac shall initialize

⌋ ()

**[SWS\_V2xFac\_00004]** ⌈

**[SWS\_V2xFac\_20313]**⌈

**[SWS\_V2xFac\_00248]** ⌈

**[SWS\_V2xFac\_00257]** ⌈

[\[22\].](#page-12-5) ⌋ ( SRS\_V2X\_10002)

**[SWS\_V2xFac\_00265]** ⌈

<span id="page-20-1"></span>[\[22\].](#page-12-5) ⌋ ( SRS\_V2X\_10002)

**[SWS\_V2xFac\_00116]** ⌈

**[SWS\_V2xFac\_00006]** ⌈

**[SWS\_V2xFac\_00008]** ⌈

For details se[e\[10\]](#page-11-3) chapter 5.3.5

(SRS\_V2X\_00214)

For details see [\[10\]](#page-11-3) chapter 6.1.

**7.3 CA Functional Specification** 

V2xFac\_V2xM\_SetCaBsOperation API.⌋ ( )

<span id="page-20-2"></span>**7.3.1 CA Initialization, Activation and Deactivation**

⌋ (SRS\_V2X\_10002)

RLT and TLM services.⌋ ( )

<span id="page-20-0"></span>**7.2 General Format Specification** 

compliant to [\[13\]](#page-11-10) ⌋ (SRS\_V2X\_00010)

21 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[10\]](#page-11-3) needed

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X

Management (V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

The function V2xFac\_Init shall initialize the basic services CA and DEN and the IVI,

The data elements which constitute the content of the CAM and DENM shall be

The data elements which constitute the content of the IVIM shall be compliant to [\[21\].](#page-12-4)

The data elements which constitute the content of the MAPEM shall be compliant to

The data elements which constitute the content of the SPATEM shall be compliant to

The path history shall be cleared when the sending functionality is enabled via the

CA basic service initialization shall enable the transmission of CAM messages⌋

for the frequency management for CAMs according to T\_GenCamMax [\[10\].](#page-11-3)

⌋ ( )

⌋ ( )

value 0.

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

**[SWS\_V2xFac\_00009]** ⌈

value T\_GenCamMax.

**[SWS\_V2xFac\_00010]** ⌈

**[SWS\_V2xFac\_00011]** ⌈

**[SWS\_V2xFac\_00014]** ⌈

**[SWS\_V2xFac\_00015]** ⌈

**[SWS\_V2xFac\_00016]** ⌈

V2xBtp\_Transmit (see chapter [8.6.1\)](#page-41-3).

V2xFac\_RxIndication (see chapter [8.4\)](#page-38-0).

For details see [\[10\]](#page-11-3) chapter 6.1.3

For details see [\[10\]](#page-11-3) chapter 6.1.3

22 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function V2xFac\_Init shall initialize the parameter T\_GenCam [\[10\]](#page-11-3) to the default

The function V2xFac\_Init shall initialize the parameter N\_GenCam [\[10\]](#page-11-3) to the default

The function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[10\]](#page-11-3) to the

default value equal to the configuration parameter T\_GenCamMin [\[10\].](#page-11-3)

<span id="page-21-0"></span>**7.3.2 CAM Generation, Sending and Receiving, Frequency Management**

The CA basic service shall periodically generate CAMs controlled by a CAM

The generated CAMs shall be transmitted by the V2xBtp using the API function

frequency management (For details see [\[10\]](#page-11-3) chapter 6.1.3.)

The CA basic service shall receive CAMs via the callback function

23 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The MAX\_DANGLE [\[19\]](#page-12-6) representing the delta angle (in degrees) between two

generation rules checks shall use a value of 4 meters. ⌋ (SRS\_V2X\_00711)

The MAX\_DDISTANCE [\[19\]](#page-12-6) representing the delta distance (in meters) between two

The MAX\_DSPEED [\[19\]](#page-12-6) representing the delta speed between two generation rules

The adjustable N\_GenCam parameter (see [\[10\]\)](#page-11-3) specified in the CAM Generation

The V2xFac module shall transmit CAM messages as long as position and time

Generation of CA messages for road side units (RSU-ITS) is currently not supported

The CAM generation shall follow time requirements according to [\[10\]](#page-11-3) chapter 6.1.5.

The V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2 seconds and other

Due to the tolerance of the ITS station times and allowed clock deviation in [\[19\],](#page-12-6) the V2xFac module shall accept messages coming from the future compared to ego

up to a maximum of 40 ms for vehicles (20 ms estimated deviation from ego

up to a maximum of 220 ms for RSUs (20 ms estimated deviation from ego

vehicle + 20 ms deviation for transmitting vehicle).

vehicle + 200 ms deviation for transmitting RSU).

generation rules checks shall use a value of 4°. ⌋ (SRS\_V2X\_00711)

checks shall use a value of 0,5 m/s. ⌋ (SRS\_V2X\_00711)

<span id="page-22-0"></span>information are available. ⌋ (SRS\_V2X\_00291)

messages within the last time of 10 minutes.

Frequency Management shall be set to 0 for the V2xFac module. ⌋

**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

**[SWS\_V2xFac\_00294]**⌈

**[SWS\_V2xFac\_00295]**⌈

**[SWS\_V2xFac\_00296]**⌈

**[SWS\_V2xFac\_20297]**⌈

**[SWS\_V2xFac\_20291]**⌈

**7.3.4 CAM Time Requirement**

**[SWS\_V2xFac\_00019]** ⌈

**[SWS\_V2xFac\_20168]** ⌈

(SRS\_V2X\_00711)

<span id="page-22-1"></span>by AUTOSAR.

vehicle clock:

⌋ (SRS\_V2X\_00010)

⌋ ( )

<span id="page-23-0"></span>**7.3.5 CAM Format Specification** 

See [\[10\]](#page-11-3) Annex A: ASN.1 specification of CAM

See [\[10\]](#page-11-3) chapter 7

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20292]**⌈

**[SWS\_V2xFac\_20289]** ⌈

CAM shall be fixed to the maximum value.

CAM.

**[SWS\_V2xFac\_20288]** ⌈

**[SWS\_V2xFac\_20286]** ⌈

**[SWS\_V2xFac\_20287]** ⌈

See [\[13\]](#page-11-10) Annex A, Annex B

parameter in [\[23\],](#page-12-7) Appendix A.5).

either of the following conditions is fulfilled:

distance below the 200 m lower limit.

the PathHistory still does not reach 200m.

The PathHistory in CAMs shall cover at most 500 m.

**[SWS\_V2xFac\_20285]** ⌈

For details about CAM data format refer to to the following ETSI documents:

The path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by PathHistory shall be only made if

pseudonym (e.g., after vehicle startup or right after pseudonym change when

- the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

The V2xFac module shall send PathDeltaTime in every PathPoint of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list (newest point first) of

In cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall still be updated with every

actually travelled geographical locations, including current ego position.

- the vehicle has not yet physically covered the distance with its current

See [\[10\]](#page-11-3) Annex B: Description for data elements and data frames

24 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The traffic class value for CAM messages shall be set to 2. ⌋ (SRS\_V2X\_00711)

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-11-10) the PathDeltaTime of the first PathPoint in the

25 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

In between two consequent DENM updates, a DENM may be repeated by the DEN

The V2xFac module shall use a Single Hop Broadcast (SHB) header on all CAM packets it sends. Therefore, the value of the transportType parameter shall be set to

As defined in ETSI documents (See [\[11\]](#page-11-5) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S

<span id="page-24-1"></span>provide the received DENM content to the ITS-S applications.

applications in order to receive the application request for DENM transmission and to

The function V2xFac\_Init shall initialize an empty originating ITS-S message table.

The DEN basic service is triggered by the V2x-Application via its service operations

The function parameter "EventID" given by the above mentioned operations shall be

Upon receiving a DENM, the DEN basic service makes the content of the DENM

Received DENMs shall be sent to the upper application layer via their standardized

TriggerEvent, UpdateEvent or TerminateEvent from the service interface

mapped by the DEN basic service to the actionID generated for DENMs.

**[SWS\_V2xFac\_20256]**⌈

<span id="page-24-0"></span>0x50 ⌋ (SRS\_V2X\_00010)

**7.4.1 DEN Initialization**

**[SWS\_V2xFac\_00025]**⌈

**[SWS\_V2xFac\_00027]**⌈

**[SWS\_V2xFac\_00028]**⌈

**7.4.4 DENM Repetition**

**[SWS\_V2xFac\_00029]**⌈

basic service.

<span id="page-24-2"></span>⌋ ( )

<span id="page-24-3"></span>⌋ ()

<span id="page-24-4"></span>⌋ ( )

For details see [\[11\]](#page-11-5) chapter 8.2.1.6

V2xFacDenBs (see chapter [8.7.2.1\)](#page-45-1).

For details see [\[11\]](#page-11-5) chapter 5.3 and 8.2

**7.4.3 DENM Reception Management**

For Details see [\[11\]](#page-11-5) chapter 5.3 and 8.4

AUTOSAR service interface V2xApplRxIndicationDenm.

available to the V2X Applications.

**7.4.2 DENM Transmission Management**

**7.4 DEN Functional Specification**

For details see [\[11\]](#page-11-5) chapter 6.1.2.3

<span id="page-25-1"></span>See [\[11\]](#page-11-5) chapter 5.3 and 8.3

**7.4.6 DENM Format Specification**

of the following conditions is fulfilled:

distance below the 600 m lower limit.

**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[11\]](#page-11-5) Annex A: ASN.1 specification of DENM

the PathHistory still does not reach 200m.

The Traces in the DENMs shall cover at most 1000 m**.**

shall only be updated if the DENM is updated.

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

The path history field inside the DEN messages shall contain Trace data elements covering a distance of at least 600 m (K\_PHDISTANCE\_M parameter in [\[23\],](#page-12-7)

An exception to the minimum covered distance by Traces shall be only made if either

pseudonym (e.g., after vehicle startup or right after pseudonym change when

Only in the above two cases the vehicle may send Traces information covering a

The V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list (newest point first) of actually

travelled geographical locations leading to the event position, including event

- the maximum number of PathPoints is used while the overall length covered by

- the vehicle has not yet physically covered the distance with its current

See [\[11\]](#page-11-5) Annex B: Description for data elements and data frames

<span id="page-25-0"></span>⌋ (SRS\_V2X\_00301)

See [\[11\]](#page-11-5) chapter 7,

See [\[13\]](#page-11-10) Annex A, Annex B

**[SWS\_V2xFac\_20302]** ⌈

Appendix A.5).

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20303]** ⌈

**[SWS\_V2xFac\_20304]** ⌈

position.⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20305]** ⌈

⌋ (SRS\_V2X\_00693)

26 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The PathDeltaTime data elements of the PathPoints in the first DENM traces element

27 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

In cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint of the first

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g.

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-11-10) the PathDeltaTime of the first PathPoint in the DENM shall be set to this maximum value and a new PathPoint shall be created.

Additional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-path routes)

The traces and path histories used by the V2xFac module shall be generated using

· (according to IUGG - International Union of

The V2xFac module shall use the generation method with the following settings:

Geodesy and Geophysics), used for great-circle or orthodromic distance

DENM traces element shall still be updated with every DEN\_Update.

adverse weather warning, this is not the case.

and they shall not include the PathDeltaTime.

the Design Method One as specified in [\[23\],](#page-12-7) Appendix A.5.

· , where

· Maximum distance between concise path points,

**[SWS\_V2xFac\_20306]** ⌈

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20307]** ⌈

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

· ·

calculation:

⌋ (SRS\_V2X\_00318)

**[SWS\_V2xFac\_20257]**⌈

**[SWS\_V2xFac\_20318]** ⌈

**[SWS\_V2xFac\_20308]** ⌈

The V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it sends. Therefore, the value of the transportType parameter shall be set to 0x40 ⌋

The V2xFac module shall set the maxPacketLifetime parameter of the packets

<span id="page-27-0"></span>ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLifetime value as specified in [\[18\],](#page-12-8) Annex H. ⌋ (SRS\_V2X\_00259)

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 7) the IVI service is a facilities layer entity that implements the IVIM reception. It interfaces with ITS-S applications in

Upon receiving a IVIM, the IVI service makes the content of the IVIM available to the

Received IVIMs shall be sent to the upper application layer via their standardized

For details about IVIM data format refer to the following ETSI and ISO documents:

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 6) the RLT service is a facilities layer entity that implements the MAPEM message reception. It interfaces with ITS-S

applications in order to provide the received MAPEM content to the ITS-S

transport parameters TxParams of all GBC packets to the minimum of ValidityDuration, RepetitionInterval and itsGnMaxPacketLifetime, with

(SRS\_V2X\_00010)

**[SWS\_V2xFac\_20259]**⌈

**7.5 IVI Functional Specification**

**7.5.1 IVIM Reception Management**

**[SWS\_V2xFac\_00249]** ⌈

For Details see [\[20\]](#page-12-3) chapter 7

**7.5.2 IVIM Format Specification**

See [\[20\]](#page-12-3) Annex C: ASN.1 specification of IVIM

<span id="page-27-3"></span>See [\[21\]](#page-12-4) Description for data elements

**7.6 RLT Functional Specification**

<span id="page-27-4"></span>**7.6.1 MAPEM Reception Management**

V2X Applications.

See [\[20\]](#page-12-3) Chapter 7

applications.

**[SWS\_V2xFac\_00258]** ⌈

<span id="page-27-2"></span>⌋ ( )

<span id="page-27-1"></span>order to provide them the received IVIM content.

AUTOSAR service interface V2xApplRxIndicationIvim.

28 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Upon receiving a MAPEM, the RLT service makes the content of the MAPEM

For details about MAPEM data format refer to the following ETSI and ISO

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 5) the TLM service is a facilities layer entity that implements the SPAT extended message reception. It interfaces with ITS-S applications in order to provide the received SPATEM content to the ITS-S

Upon receiving a SPATEM, the TLM service makes the content of the SPATEM

Received SPATEMs shall be sent to the application layer via their standardized

For details about SPATEM data format refer to the following ETSI and ISO

AUTOSAR service interface V2xApplRxIndicationMapem.

Received MAPEMs shall be sent to the upper application layer via their standardized

available to the V2X Applications.

<span id="page-28-0"></span>For Details see [\[20\]](#page-12-3) chapter 6. ⌋ ()

documents:

<span id="page-28-2"></span>applications.

documents:

See [\[20\]](#page-12-3) chapter 5,

**7.8 Path History** 

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xFac\_20185]** ⌈

**[SWS\_V2xFac\_00266]** ⌈

available to the V2X Applications.

<span id="page-28-3"></span>For details see [\[20\]](#page-12-3) chapter 5. ⌋ ()

**7.7.2 SPATEM Format Specification**

<span id="page-28-4"></span>See [\[22\]](#page-12-5) Description for data elements

See [\[20\]](#page-12-3) chapter 6,

**7.6.2 MAPEM Format Specification**

<span id="page-28-1"></span>See [\[22\]](#page-12-5) Description for data elements

**7.7 TLM Functional Specification**

**7.7.1 SPATEM Reception Management**

AUTOSAR service interface V2xApplRxIndicationSpatem.

See [\[20\]](#page-12-3) Annex A: ASN.1 specification of SPATEM

See [\[20\]](#page-12-3) Annex B: ASN.1 specification of MAPEM

29 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Facilities layer shall clear the own station's path history cache (used to fill into new

messages) when the security entity changes its pseudonym identity.

**[SWS\_V2xFac\_20215]** ⌈

<span id="page-29-0"></span>**7.9 Error classification**

<span id="page-29-1"></span>**7.9.1 Development Errors**

**[SWS\_V2xFac\_00031]**

API service called with

API service called with

API function called before the V2xFac module has been fully initialized

<span id="page-29-2"></span>**7.9.2 Runtime Errors**

<span id="page-29-3"></span>**7.9.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-29-4"></span>**7.9.4 Production Errors**

<span id="page-29-5"></span>There are no production errors.

**7.9.5 Extended Production Errors**

There are no extended production errors.

wrong parameter

invalid pointer

⌈

⌋ ( )

30 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Traces and path history data shall only be generated when position confidence and

V2XFAC\_E\_PARAM 0x01

V2XFAC\_E\_PARAM\_POINTER 0x02

V2XFAC\_E\_UNINIT 0x04

ITS time information are available⌋ (SRS\_V2X\_00010,SRS\_V2X\_00291)

*Type of error Related error code Value [hex]*

V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

<span id="page-30-0"></span>**8 API specification**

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

<span id="page-30-1"></span>**8.1 Imported types** 

**[SWS\_V2xFac\_00032]**⌈

V2x\_GeneralTypes

**8.2 Type definitions**

**[SWS\_V2xFac\_00034]**⌈

*Kind* Structure

*Elements* destinationPort

<span id="page-30-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name* V2xFac\_RxParamsType

Std

<span id="page-30-2"></span>⌋()

31 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Identifies the protocol entity at the ITS facilities layer at the destination of

*Comment* Select which destination type (destinationAddress or destinationArea is

*Comment* Geographical position for the source of the received GeoNetworking

Result information from the security operations for decryption and verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing through the Geo

Identification of source certificate, for example the certificate hash. This parameter is supplied by the V2xM and forwarded up to the ITS Facilities

layer passing through the GeoNetworking and BTP layers.

32 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

33 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

trafficClass

remPacketLifetime

*Type* uint16

*Type* uint32

itsAid

<span id="page-32-0"></span>**8.3 Function definitions**

*Service Name* V2xFac\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* V2xFac.h

*Available* 

⌋()

*via* V2xFac.h

<span id="page-32-1"></span>**8.3.1 V2xFac\_Init**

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

34 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

If V2xFacDevErrorDetect is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code V2XFAC\_E\_PARAM\_POINTER shall be reported to the

Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange (

const V2x\_PseudonymType\* PseudonymPtr

<span id="page-33-0"></span>⌋()

*Syntax*

*Parameters* 

⌋()

**8.3.2 V2xFac\_GetVersionInfo**

*Service Name* V2xFac\_GetVersionInfo

)

void V2xFac\_GetVersionInfo (

module.

*Description* Returns the version information of this module.

**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service Name* V2xFac\_V2xM\_PreparePseudonymChange

Std\_VersionInfoType\* VersionInfoPtr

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

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-33-1"></span>DET module. ⌋ ( )

*Syntax*

*Service ID [hex]* 0x03

*Parameters (out)* VersionInfo

Ptr

35 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange (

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

<span id="page-34-0"></span>return E\_NOT\_OK. ⌋()

**[SWS\_V2xFac\_00140]**⌈

*Syntax*

*Service ID [hex]* 0x04

E\_NOT\_OK. ⌋()

*(in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

*Description* By this API primitive the V2xFac module gets an indication that the given Pseudonym and hereby the StationId is about to be changed

The function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used for packet transmission. ⌋()

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter

development error V2XFAC\_E\_PARAM\_POINTER otherwise (if DET is disabled)

PseudonymPtr for being valid. If the check fails, the function shall raise the

**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service Name* V2xFac\_V2xM\_CommitPseudonymChange

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* None

*Parameters* None

E\_NOT\_OK: pseudonym change rejected

36 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: operation successful

*Description* This function is called by the V2xM when all modules are OK with the pseudonym

The function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the GeoNetworking Address

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange (

change and the change is to be committed.

E\_NOT\_OK: operation failed

*(inout)*

⌋()

*Parameters* 

*(out)* None

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00141]** ⌈

for subsequent API calls. ⌋()

<span id="page-35-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Parameters* 

*Parameters* 

**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service Name* V2xFac\_V2xM\_AbortPseudonymChange

**[SWS\_V2xFac\_00142]** ⌈

**[SWS\_V2xFac\_00144]**⌈

E\_NOT\_OK. ⌋()

*Syntax*

*Service ID [hex]* 0x05

*Return value* Std\_ReturnType E\_OK: operation successful

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled back.

The function V2xFac\_V2xM\_AbortPseudonymChange shall roll back the prepared

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

void V2xFac\_V2xM\_SetTGenCamDcc (

*Parameters (in)* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

uint16 TGenCamDcc

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00145]** ⌈

pseudonym change. ⌋()

**[SWS\_V2xFac\_00146]** ⌈

**[SWS\_V2xFac\_00148]**⌈

*Service ID [hex]* 0x06

*(inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

<span id="page-36-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

*Service Name* V2xFac\_V2xM\_SetTGenCamDcc

CamDcc value.

**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

)

E\_NOT\_OK. ⌋()

*Syntax*

*Parameters* 

⌋()

⌋()

E\_NOT\_OK: operation failed

37 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* By this API primitive the V2xFac module gets an indication of the current TGen

**[SWS\_V2xFac\_00149]** ⌈

subsequent API calls. ⌋()

**[SWS\_V2xFac\_00150]** ⌈

**[SWS\_V2xFac\_00152]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_V2xFac\_00153]** ⌈

**[SWS\_V2xFac\_00154]** ⌈

*Available via* V2xFac\_V2xM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-37-0"></span>**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

)

*Service Name* V2xFac\_V2xM\_SetCaBsOperation

E\_NOT\_OK. ⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

Service. ⌋()

E\_NOT\_OK. ⌋()

The function V2xFac\_V2xM\_SetTGenCamDcc shall set the TGenCamDcc for

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

void V2xFac\_V2xM\_SetCaBsOperation (

*Parameters (in)* OperationState FALSE: CaBs disabled TRUE: CaBs enbaled

operation state of the CA Basic Service.

boolean OperationState

38 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* By this API primitive the V2xFac module gets an indication of the current

The function V2xFac\_V2xM\_SetCaBsOperation shall enable or disable the CA Basic

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

<span id="page-38-0"></span>**8.4 Call-back notifications**

**8.4.1 V2xFac\_TxConfirmation**

*Service Name* V2xFac\_TxConfirmation

)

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

<span id="page-38-2"></span>development error V2XFAC\_E\_UNINIT. ⌋()

void V2xFac\_RxIndication ( uint32 TransactionId32,

const uint8\* DataPtr

uint16 Length,

**[SWS\_V2xFac\_00087]**⌈

*Syntax*

*Service ID [hex]* 0x08

*Parameters* 

*Parameters* 

⌋()

*Syntax*

<span id="page-38-1"></span>This is a list of functions provided for other modules.

void V2xFac\_TxConfirmation ( uint16 TransactionId16

*Parameters (in)* TransactionId16 TransactionId of the packet that has been transmitted

*Description* By this API primitive the V2xFac module gets a confirmation that the V2X

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

message with a certain ID was send successfully.

39 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

const V2xFac\_RxParamsType\* ReceiveParams,

ID of the received packet. This ID is created in the V2xGn module and handed up in the protocol stack to be used for verification on

40 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Service ID [hex]* 0x09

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

**8.5 Scheduled functions**

<span id="page-39-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

development error V2XFAC\_E\_UNINIT. ⌋()

<span id="page-39-0"></span>error V2XFAC\_E\_PARAM\_POINTER. ⌋()

development error V2XFAC\_E\_PARAM\_POINTER. ⌋()

*(in)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Transaction Id32

Receive

demand.

Params Wraps RxIndication parameters

Length Length of the data pointed by DataPtr.

DataPtr Payload of the received BTP packet.

*Description* This API primitive is called by the V2xBtp module providing the data and the Geo Networking parameters of a received BTP packet to V2xFac module.

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

41 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function shall process the received IVI service as described in chapter 7.5. ⌋ ()

*Service Name* V2xFac\_CaBs\_MainFunction

)

*Available via* SchM\_V2xFac.h

**8.5.2 V2xFac\_DenBs\_MainFunction**

*Service Name* V2xFac\_DenBs\_MainFunction

)

*Available via* SchM\_V2xFac.h

**8.5.3 V2xFac\_IviS\_MainFunction**

*Available via* SchM\_V2xFac.h

*Service Name* V2xFac\_IviS\_MainFunction

)

void

void

*Service ID [hex]* 0x0a

**[SWS\_V2xFac\_00091]**⌈

*Service ID [hex]* 0x0b

**[SWS\_V2xFac\_91603]**⌈

*Service ID [hex]* 0x0c

⌋(SRS\_V2X\_10001)

**[SWS\_V2xFac\_00251**] ⌈

void

void V2xFac\_CaBs\_MainFunction (

void V2xFac\_DenBs\_MainFunction (

*Description* This is the main processing function of the DEN basic service.

void V2xFac\_IviS\_MainFunction (

*Description* This is the main processing function of the IVI service.

*Description* This is the main processing function of the CA basic service

*Syntax*

<span id="page-40-0"></span>⌋()

*Syntax*

<span id="page-40-1"></span>⌋()

*Syntax*

<span id="page-41-0"></span>**8.5.4 V2xFac\_RltS\_MainFunction**

*Available via* SchM\_V2xFac.h

**8.5.5 V2xFac\_TlmS\_MainFunction**

*Service Name* V2xFac\_TlmS\_MainFunction

)

void

*Service Name* V2xFac\_RltS\_MainFunction

)

void

void V2xFac\_RltS\_MainFunction (

<span id="page-41-1"></span>The function shall process the received RLT service as described in chapter 7.6. ⌋ ()

void V2xFac\_TlmS\_MainFunction (

*Description* This is the main processing function of the TLM service.

*Description* This is the main processing function of the RLT service.

**[SWS\_V2xFac\_91600]**⌈

*Service ID [hex]* 0x0d

⌋(SRS\_V2X\_10003)

[**SWS\_V2xFac\_00271**] ⌈

**[SWS\_V2xFac\_91606]**⌈

*Service ID [hex]* 0x0e

*Syntax*

*Syntax*

*Available via*

⌋(SRS\_V2X\_10004)

[**SWS\_V2xFac\_00272**] ⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_V2xFac\_00092]**⌈

42 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-41-2"></span>The function shall process the received TLM service as described in chapter 7.7. ⌋ ()

<span id="page-41-3"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

43 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Interface to receive data from VDP application

The V2xFac requires an interface V2xFacVdp as defined below to get data from the

*API Function Header* 

V2xM\_CalcHeading-

V2xM\_GetPosition-

V2xM\_SetTolling-

**8.6.2 Optional Interfaces**

functionality of the module.

**8.7 Service Interfaces**

**8.7.1.1 V2xFacVdp [SWS\_V2xFac\_00094]** ⌈

VDP application.

**[SWS\_V2xFac\_00095]**⌈

<span id="page-42-2"></span>**8.7.1 Sender-Receiver-Interfaces**

*Name* V2xFacVdp

*IsService* false

*API Function Header File Description*

**[SWS\_V2xFac\_00093]**⌈

<span id="page-42-0"></span>⌋()

<span id="page-42-1"></span>⌋()

⌋ ()

*File Description*

value

AndTime V2xM.h Provides the instantaneous position information.

V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the V2X-Stack.

This chapter defines all external interfaces which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

V2xBtp\_Transmit V2xBtp.h This API is called by the V2xFac module to request sending a BTP-PDU to the peer BTP entity.

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical points on

InTolerance V2xM.h Calculates if difference of heading values are within a tolerance

ZoneInformation V2xM.h Set available tolling zone information. This is done from V2xFac

earth with the assumption that they are on elevation 0.

that receives this information via CAM messages.

44 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_DenmMessageRootType

*Variation* --

**[SWS\_V2xFac\_00100]** ⌈

**[SWS\_V2xFac\_00101]**⌈

*IsService* true

*Variation* --

**[SWS\_V2xFac\_00234]** ⌈

**[SWS\_V2xFac\_00235]**⌈

*IsService* true

*Variation* --

*Data Elements*

⌋**()**

*Data Elements*

⌋()

⌋ ()

vdpData

**8.7.1.2 V2xApplRxIndicationCam**

*Name* V2xApplRxIndicationCam

**8.7.1.3 V2xApplRxIndicationDenm**

*Name* V2xApplRxIndicationDenm

*Comment* Deliver received DENMs to Applications

DenmData

*Variation* --

*Comment* Deliver received CAMs Applications

CamData

*Variation* --

*Variation* --

*Type* V2xFac\_CoopAwarenessType

For the V2X\_Facilities an interface V2xApplRxIndicationCam shall be provided as defined below to provide the capability of delivering received CAMs to applications.

*Type* V2xFac\_CamMessageRootType

For the V2X\_Facilities an interface V2xApplRxIndicationDenm shall be provided as defined below to provide the capability of delivering received DENMs to applications.

*Data Elements*

⌋()

⌋ ()

45 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_MapemDataType

**8.7.1.4 V2xApplRxIndicationIvim**

*Name* V2xApplRxIndicationIvim

**8.7.1.5 V2xApplRxIndicationMapem**

*Name* V2xApplRxIndicationMapem

**8.7.1.6 V2xApplRxIndicationSpatem**

*Comment* Deliver received MAPEMs to Applications

MapemData

*Variation* --

*Comment* Deliver received IVIMs to Applications

IvimData

*Variation* --

defined below to provide the capability of delivering received MAPEMs to

For the V2X\_Facilities an interface V2xApplRxIndicationIvim shall be provided as defined below to provide the capability of delivering received IVIMs to applications. ⌋

*Type* V2xFac\_IvimDataType

For the V2X\_Facilities an interface V2xApplRxIndicationMapem shall be provided as

**[SWS\_V2xFac\_00254]** ⌈

**[SWS\_V2xFac\_91604]**⌈

*IsService* true

*Variation* --

(SRS\_V2X\_10001)

*Data Elements*

⌋**(SRS\_V2X\_10001)**

**[SWS\_V2xFac\_00260]** ⌈

**[SWS\_V2xFac\_91601]**⌈

*IsService* true

*Variation* --

*Data Elements*

⌋(SRS\_V2X\_10003)

**[SWS\_V2xFac\_00268]** ⌈

applications. ⌋ ( SRS\_V2X\_10003)

For the V2X\_Facilities an interface V2xApplRxIndicationSpatem shall be provided as

*Type* V2xFac\_SpatemDataType

<span id="page-45-1"></span>The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the

The V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and terminating

defined below to provide the capability of delivering received SPATEMs to

applications. ⌋ ( SRS\_V2X\_10004)

*Name* V2xApplRxIndicationSpatem

*Comment* Deliver received SPATEMs to Applications

SpatemData

*Variation* --

**[SWS\_V2xFac\_91607]**⌈

*IsService* true

**8.7.2 Client-Server-Interfaces**

**8.7.2.1 V2xFacDenBs**

• TriggerEvent • UpdateEvent

• TerminateEvent

*Comment* Service of V2xFac module basic service DEN

*Variation* --

*Data Elements*

<span id="page-45-0"></span>⌋(SRS\_V2X\_10004)

following operations.

**[SWS\_V2xFac\_00098]** ⌈

**[SWS\_V2xFac\_00099]**⌈

*IsService* true

*Variation* --

*Possible Errors*

*Name* V2xFacDenBs

DENMs).

⌋ ()

46 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

ActionID provided for Update/Termination does

not exist

<sup>4</sup> E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of

*Comment* Pre-filled DENM message structure, including the ActionID from Trigger

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Type* V2xFac\_GnDestinationAreaType

*Type* V2xFac\_TrafficClassIdType

DENM has been reached

UNCONSTRUCTABLE DENM couldn't be constructed

*Comment* Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

47 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302

2

3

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

*Type* V2xFac\_DenMsgType

Event

*Variation* --

*Parameters*

E\_ACTION\_ID\_ NONEXISTENT

E\_DENM\_

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

48 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

*Variation* --

DestinationArea

*Operation* TriggerEvent

*Variation* --

*Parameters*

*Possible Errors*

*Type* V2xFac\_ActionIdType

E\_ACTION\_ID\_NONEXISTENT E\_DENM\_UNCONSTRUCTABLE

*Type* V2xFac\_DenMsgType

*Comment* Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

*Comment* Pre-filled DENM message structure

E\_DENM\_TIME\_OUT

ActionID

49 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Duration of the DENM repetition in units of milliseconds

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

*Comment* Pre-filled DENM message structure, including the ActionID from Trigger

created by the DEN basic service to the requesting ITS-S application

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

*Type* uint32

*Direction* IN

*Operation* UpdateEvent

*Variation* --

*Parameters*

*Possible Errors*

ActionID

TrafficClass

931.

50 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

RepetitionInterval

*Type* uint16

*Comment* Interval of DENM repetition in units of milliseconds

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

*Type* V2xFac\_GnDestinationAreaType

*Type* V2xFac\_TrafficClassIdType

*Type* V2xFac\_ActionIdType

E\_ACTION\_ID\_NONEXISTENT E\_DENM\_UNCONSTRUCTABLE

**8.7.3.1 V2xFac specific Implementation DataTypes**

*Name* V2xFac\_TrafficClassIdType

E\_DENM\_TIME\_OUT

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

**8.7.3 Implementation Data Types**

**[SWS\_V2xFac\_00162]**⌈

*Possible Errors*

<span id="page-49-0"></span>⌋()

ActionID

TrafficClass

931.

51 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00163]**⌈

*Kind* Structure

⌋()

*Elements*

*Variation* --

**[SWS\_V2xFac\_00164]**⌈

⌋()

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

*Description* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters]

*Comment* Angle of the geometric shape [degrees from North]

latitude

longitude

distanceA

distanceB

angle

shape

*Available via* Rte\_V2xFac\_Type.h

V2XFAC\_GNAREASHAPE\_CIRCLE 0x00 Circle

V2XFAC\_GNAREASHAPE\_RECT 0x01 Rectangle

V2XFAC\_GNAREASHAPE\_ELLIPSE 0x02 Ellipsis

**8.7.3.2 CAM/DENM/IVIM/MAPEM/SPATEM common Implementation DataTypes**

*Comment* Version of ITS message and/or communication protocol

52 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* DF\_ItsPduHeader as defined in ETSI TS 102 894-2. Values for data elements within

*Name* V2xFac\_GnAreaShapeType

*Description* Enumeration of a GeoNetworking Area Shape

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00036]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available* 

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ItsPduHeaderType

protocolVersion

messageId

stationId

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00224]**⌈

*Kind* Structure

*Type* uint8

*Type* uint8

*Type* uint32

*Name* V2xFac\_DeltaReferencePositionType

*Comment* Type of the ITS message.

*Comment* Identifier of originating ITS-S

this structure shall be used according that document.

*Range*

⌋()

*Comment* Defines offset latitude with regards to a referred latitude value.

*Comment* Defines an offset longitude with regards to a referred longitude

*Comment* Defines an offset altitude with regards to a referred altitude value.

*Description* DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within this structure shall be used according that document.

*Comment* Altitude in a WGS84 co-ordinate system

*Comment* Absolute accuracy of a reported altitude value

*Description* DF\_Altitude as defined in ETSI TS 102 894-2. Values for data elements within this

*Type* V2xFac\_AltitudeConfidenceType

structure shall be used according that document.

53 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Elements*

*Variation* --

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeConfidenceType

**[SWS\_V2xFac\_00165]**⌈

*Available* 

⌋()

⌋()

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

*Type* sint32

*Type* sint32

*Type* sint16

value.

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

unavailable

range, i.e. greater than 200 meters

54 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2.

*Kind* Type

*from* uint8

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

ALT\_UNAVAILABLE 0x0f the altitude accuracy information is

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

**[SWS\_V2xFac\_00038]**⌈

*Kind* Structure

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

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

⌋()

*Name* V2xFac\_PosConfidenceEllipseType

semiMajorConfidence

semiMinorConfidence

semiMajorOrientation

*Type* uint16

*Type* uint16

*Type* uint16

*Comment* Half of length of the major axis

*Comment* Half of length of the minor axis

*Comment* Orientation direction of the ellipse major axis

within this structure shall be used according that document.

*Description* DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2. Values for data elements

55 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Orientation of a heading with regards to the WGS84 north

*Comment* Absolute accuracy of a reported heading value

structure shall be used according that document.

*Description* DF\_Heading as defined in ETSI TS 102 894-2. Values for data elements within this

**[SWS\_V2xFac\_00040]**⌈

*Kind* Structure

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

latitude

longitude

altitude

*Name* V2xFac\_ReferencePositionType

*Type* sint32

*Type* sint32

posConfidenceEllipse

**[SWS\_V2xFac\_00047]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

⌋()

*Name* V2xFac\_SpeedType

speedValue

speedConfidence

*Type* uint16

*Type* uint8

*Comment* Speed value

*Comment* The absolute accuracy of a speed value

structure shall be used according that document.

*Comment* Latitude of the geographical point

*Comment* Longitude of the geographical point

*Type* V2xFac\_PosConfidenceEllipseType

*Comment* Accuracy of the geographical position

within this structure shall be used according that document.

*Type* V2xFac\_AltitudeType

*Description* DF\_Speed as defined in ETSI TS 102 894-2. Values for data elements within this

56 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Altitude and altitude accuracy of the geographical point

*Description* DF\_ReferencePosition as defined in ETSI TS 102 894-2. Values for data elements

57 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* DF\_PathHistory as defined in ETSI TS 102 894-2. Size of the Array shall be 23 as

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathHistoryType

*Type* uint8

*Size* 23

*Comment* --

defined in ETSI EN 302 637-2.

count

values

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00059]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*Available* 

⌋()

⌋()

⌋()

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

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_PathPointType

**[SWS\_V2xFac\_00225]**⌈

*Kind* Structure

**[SWS\_V2xFac\_00226]**⌈

*Kind* Structure

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00166]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Kind* Type

*from* uint8

*Derived* 

**[SWS\_V2xFac\_00167]**⌈

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_HardShoulderStatusType

*Available* 

*Elements*

⌋()

⌋()

*Name* V2xFac\_ClosedLanesType

presence

hardShoulderStatus

drivingLaneStatus

*Name* V2xFac\_ClosedLanesPresenceType

*Description* Presence flags for V2xFac\_ClosedLanesTypet

*Type* V2xFac\_ClosedLanesPresenceType

*Comment* Mark optional children present or not

*Type* V2xFac\_HardShoulderStatusType

*Type* V2xFac\_DrivingLaneStatusType

this structure shall be used according that document.

*Comment* Indicates the open/closing status of hard shoulder lanes

*Comment* Indicates whether a driving lane is open to traffic

*Kind Name Mask Description*

bit hardShoulderStatus 0x01 Bit 0 (LSB): Optional child present

*Description* DF\_ClosedLanes as defined in ETSI TS 102 894-2. Values for data elements within

58 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

closed

AVAILABLE\_FOR\_STOPPING 0x00 Hard shoulder lane

V2XFAC\_HARDSHOULDERSTATUS\_CLOSED 0x01 Hard shoulder lane

AVAILABLE\_FOR\_DRIVING 0x02 Hard shoulder lane

59 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DrivingLaneStatusType

bit secondLaneFromOutside

bit thirdLaneFromOutside

bit fourthLaneFromOutside

bit fifthLaneFromOutside

bit sixthLaneFromOutside

bit seventhLaneFromOutside

bit eighthLaneFromOutside

bit ninthLaneFromOutside

bit tenthLaneFromOutside

bit eleventhLaneFromOutside

**[SWS\_V2xFac\_00168]**⌈

*Kind* Bitfield

*from* uint16

*Available* 

*Derived* 

*Elements*

⌋()

V2XFAC\_HARDSHOULDERSTATUS\_

V2XFAC\_HARDSHOULDERSTATUS\_

*Description* Enumeration of DE\_HardShoulderStatus as defined in ETSI TS 102 894-2.

*Kind Name Mask Description*

bit outermostLaneClosed 0x2000 Bit 13: Outermost lane is closed

Closed 0x1000 Bit 12: Second lane from the outside is closed

Closed 0x800 Bit 11: Third lane from the outside is closed

Closed 0x400 Bit 10: Fourth lane from the outside is closed

Closed 0x200 Bit 9: Fifth lane from the outside is closed

Closed 0x100 Bit 8: Sixth lane from the outside is closed

Closed 0x80 Bit 7: Seventh lane from the outside is closed

Closed 0x40 Bit 6: Eighth lane from the outside is closed

Closed 0x20 Bit 5: Ninth lane from the outside is closed

Closed 0x10 Bit 4: Tenth lane from the outside is closed

Closed 0x08 Bit 3: Eleventh lane from the outside is closed

AUTOSAR CP R19-11

available for stopping

available for driving

Closed 0x04 Bit 2: Twelfth lane from the outside is closed

OutsideClosed 0x02 Bit 1: Thirteenth lane from the outside is closed

OutsideClosed 0x01 Bit 0 (LSB): Fourteenth lane from the

outside is closed

60 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..4294967295 -- --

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

*Name* V2xFac\_StationIDType

*Description* Namespace: ITS-Container

**[SWS\_V2xFac\_00074]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Kind* Type

*Derived from* uint32

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91035]**⌈

*Available* 

⌋()

⌋()

*Description* BitString DE\_DrivingLaneStatus as defined in ETSI TS 102 894-2 V1.2.1.

*Comment* Encoded value of a traffic event type

*Comment* Type of sub cause of a detected event

structure shall be used according that document.

*Description* DF\_CauseCode as defined inETSI TS 102 894-2. Values for data elements within this

\_1800000000..1800000001 -- --

oneMicrodegreeWest -10 --

oneMicrodegreeEast 10 --

unavailable 1800000001 --

\_900000000..900000001 -- --

oneMicrodegreeSouth -10 --

oneMicrodegreeNorth 10 --

unavailable 900000001 --

\_100000..800001 -- --

referenceEllipsoidSurface 0 --

61 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

⌋()

*Range*

⌋()

*Range*

⌋()

*Range*

**[SWS\_V2xFac\_91036]**⌈

*Kind* Type

*Derived from* sint32

*Variation* --

**[SWS\_V2xFac\_91037]**⌈

*Kind* Type

*Derived from* sint32

*Variation* --

**[SWS\_V2xFac\_91038]**⌈

*Kind* Type

*Derived from* sint32

*Available via* V2xFac.h

*Available via* V2xFac.h

*Name* V2xFac\_LongitudeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_LatitudeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_AltitudeValueType

oneCentimeter 1 --

unavailable 800001 --

\_131071..131072 -- --

oneMicrodegreeWest -10 --

oneMicrodegreeEast 10 --

unavailable 131072 --

\_131071..131072 -- --

oneMicrodegreeSouth -10 --

oneMicrodegreeNorth 10 --

unavailable 131072 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_DeltaLongitudeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_DeltaLatitudeType

*Description* Namespace: ITS-Container

*Variation* --

**[SWS\_V2xFac\_91039]**⌈

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint32

*Variation* --

**[SWS\_V2xFac\_91040]**⌈

*Kind* Type

*Derived from* sint32

*Variation* --

**[SWS\_V2xFac\_91041]**⌈

*Available via* V2xFac.h

*Available via* V2xFac.h

62 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

\_12700..12800 -- --

oneCentimeterDown -1 --

oneCentimeterUp 1 --

unavailable 12800 --

1..65535 -- --

tenMilliSecondsInPast 1 --

0..255 -- --

undefinedCodingType 0 --

r09\_16CodingType 1 --

vdv\_50149CodingType 2 --

63 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_DeltaAltitudeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_PathDeltaTimeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_PtActivationTypeType

*Description* Namespace: ITS-Container

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91042]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91043]**⌈

*Available via* V2xFac.h

*Range*

⌋()

*Range*

⌋()

*Range*

0..4095 -- --

oneCentimeter 1 --

outOfRange 4094 --

unavailable 4095 --

0..255 -- --

reserved 0 --

trafficCondition 1 --

accident 2 --

roadworks 3 --

adverseWeatherCondition\_Adhesion 6 --

hazardousLocation\_SurfaceCondition 9 --

hazardousLocation\_ObstacleOnTheRoad 10 --

hazardousLocation\_AnimalOnTheRoad 11 --

humanPresenceOnTheRoad 12 --

wrongWayDriving 14 --

rescueAndRecoveryWorkInProgress 15 --

adverseWeatherCondition\_ExtremeWeatherCondition 17 --

64 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91045]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

*Name* V2xFac\_CauseCodeTypeType

*Name* V2xFac\_SemiAxisLengthType

*Description* Namespace: ITS-Container

**[SWS\_V2xFac\_91044]**⌈

⌋()

*Range*

⌋()

*Range*

adverseWeatherCondition\_Visibility 18 --

adverseWeatherCondition\_Precipitation 19 --

slowVehicle 26 --

dangerousEndOfQueue 27 --

vehicleBreakdown 91 --

postCrash 92 --

humanProblem 93 --

stationaryVehicle 94 --

emergencyVehicleApproaching 95 --

hazardousLocation\_DangerousCurve 96 --

collisionRisk 97 --

signalViolation 98 --

dangerousSituation 99 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_SubCauseCodeTypeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_TrafficConditionSubCauseCodeType

*Range* 0..255 -- --

*Variation* --

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91046]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91047]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

65 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..255 -- --

unavailable 0 --

increasedVolumeOfTraffic 1 --

trafficJamSlowlyIncreasing 2 --

trafficJamIncreasing 3 --

trafficJamStronglyIncreasing 4 --

trafficStationary 5 --

trafficJamSlightlyDecreasing 6 --

trafficJamDecreasing 7 --

trafficJamStronglyDecreasing 8 --

0..255 -- --

unavailable 0 --

multiVehicleAccident 1 --

heavyAccident 2 --

accidentInvolvingLorry 3 --

accidentInvolvingBus 4 --

accidentInvolvingHazardousMaterials 5 --

accidentOnOppositeLane 6 --

unsecuredAccident 7 --

assistanceRequested 8 --

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_AccidentSubCauseCodeType

*Variation* --

**[SWS\_V2xFac\_91048]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Available via* V2xFac.h

66 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 -- --

unavailable 0 --

majorRoadworks 1 --

roadMarkingWork 2 --

slowMovingRoadMaintenance 3 --

shortTermStationaryRoadworks 4 --

streetCleaning 5 --

winterService 6 --

0..255 -- --

unavailable 0 --

childrenOnRoadway 1 --

cyclistOnRoadway 2 --

motorcyclistOnRoadway 3 --

**[SWS\_V2xFac\_91049]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91050]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91051]**⌈

*Available via* V2xFac.h

*Range*

⌋()

*Range*

⌋()

*Name* V2xFac\_RoadworksSubCauseCodeType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_HumanPresenceOnTheRoadSubCauseCodeType

67 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_WrongWayDrivingSubCauseCodeType

0..255 -- --

unavailable 0 --

wrongLane 1 --

wrongDirection 2 --

*Name* V2xFac\_AdverseWeatherCondition\_ExtremeWeatherConditionSubCauseCodeType

0..255 -- --

unavailable 0 --

strongWinds 1 --

damagingHail 2 --

hurricane 3 --

thunderstorm 4 --

tornado 5 --

blizzard 6 --

68 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..255 -- --

*Name* V2xFac\_AdverseWeatherCondition\_AdhesionSubCauseCodeType

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91052]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Range*

⌋()

*Range*

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91053]**⌈

*Kind* Type

*Derived from* uint8

unavailable 0 --

heavyFrostOnRoad 1 --

fuelOnRoad 2 --

mudOnRoad 3 --

snowOnRoad 4 --

iceOnRoad 5 --

blackIceOnRoad 6 --

oilOnRoad 7 --

looseChippings 8 --

instantBlackIce 9 --

roadsSalted 10 --

0..255 -- --

unavailable 0 --

fog 1 --

smoke 2 --

heavySnowfall 3 --

heavyRain 4 --

heavyHail 5 --

lowSunGlare 6 --

sandstorms 7 --

swarmsOfInsects 8 --

*Name* V2xFac\_AdverseWeatherCondition\_VisibilitySubCauseCodeType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91054]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

69 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

70 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Available via* V2xFac.h

**[SWS\_V2xFac\_91055]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91056]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Description* Namespace: ITS-Container

*Name* V2xFac\_SlowVehicleSubCauseCodeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_AdverseWeatherCondition\_PrecipitationSubCauseCodeType

0..255 -- --

unavailable 0 --

heavyRain 1 --

heavySnowfall 2 --

softHail 3 --

0..255 -- --

unavailable 0 --

maintenanceVehicle 1 --

vehiclesSlowingToLookAtAccident 2 --

abnormalLoad 3 --

abnormalWideLoad 4 --

convoy 5 --

snowplough 6 --

deicing 7 --

saltingVehicles 8 --

⌋()

*Range*

⌋()

*Range*

0..255 -- --

unavailable 0 --

humanProblem 1 --

vehicleBreakdown 2 --

postCrash 3 --

publicTransportStop 4 --

carryingDangerousGoods 5 --

0..255 -- --

unavailable 0 --

glycemiaProblem 1 --

heartProblem 2 --

71 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_EmergencyVehicleApproachingSubCauseCodeType

*Available via* V2xFac.h

*Name* V2xFac\_StationaryVehicleSubCauseCodeType

**[SWS\_V2xFac\_91057]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91058]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91059]**⌈

*Available via* V2xFac.h

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_HumanProblemSubCauseCodeType

⌋()

*Range*

⌋()

*Range*

⌋()

0..255 -- --

unavailable 0 --

emergencyVehicleApproaching 1 --

prioritizedVehicleApproaching 2 --

0..255 -- --

unavailable 0 --

dangerousLeftTurnCurve 1 --

dangerousRightTurnCurve 2 --

multipleCurvesStartingWithUnknownTurningDirection 3 --

multipleCurvesStartingWithLeftTurn 4 --

multipleCurvesStartingWithRightTurn 5 --

*Name* V2xFac\_HazardousLocation\_DangerousCurveSubCauseCodeType

72 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 -- --

unavailable 0 --

*Name* V2xFac\_HazardousLocation\_SurfaceConditionSubCauseCodeType

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91060]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91061]**⌈

*Kind* Type

*Derived from* uint8

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Range*

⌋()

*Range*

⌋()

*Range*

rockfalls 1 --

earthquakeDamage 2 --

sewerCollapse 3 --

subsidence 4 --

snowDrifts 5 --

stormDamage 6 --

burstPipe 7 --

volcanoEruption 8 --

fallingIce 9 --

0..255 -- --

unavailable 0 --

shedLoad 1 --

partsOfVehicles 2 --

partsOfTyres 3 --

bigObjects 4 --

fallenTrees 5 --

hubCaps 6 --

waitingVehicles 7 --

*Name* V2xFac\_HazardousLocation\_ObstacleOnTheRoadSubCauseCodeType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Variation* --

⌋()

*Range*

⌋()

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91063]**⌈

*Available via* V2xFac.h

**[SWS\_V2xFac\_91062]**⌈

*Kind* Type

*Derived from* uint8

73 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

74 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_HazardousLocation\_AnimalOnTheRoadSubCauseCodeType

0..255 -- --

unavailable 0 --

wildAnimals 1 --

herdOfAnimals 2 --

smallAnimals 3 --

largeAnimals 4 --

0..255 -- --

unavailable 0 --

longitudinalCollisionRisk 1 --

crossingCollisionRisk 2 --

lateralCollisionRisk 3 --

vulnerableRoadUser 4 --

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91064]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91065]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Name* V2xFac\_CollisionRiskSubCauseCodeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_SignalViolationSubCauseCodeType

*Range*

⌋()

*Range*

⌋()

0..255 -- --

unavailable 0 --

stopSignViolation 1 --

trafficLightViolation 2 --

turningRegulationViolation 3 --

0..255 -- --

unavailable 0 --

emergencyVehicles 1 --

rescueHelicopterLanding 2 --

policeActivityOngoing 3 --

medicalEmergencyOngoing 4 --

childAbductionInProgress 5 --

0..255 -- --

unavailable 0 --

suddenEndOfQueue 1 --

75 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_DangerousEndOfQueueSubCauseCodeType

*Range*

⌋()

*Range*

⌋()

*Range*

*Description* Namespace: ITS-Container

*Name* V2xFac\_RescueAndRecoveryWorkInProgressSubCauseCodeType

*Variation* --

**[SWS\_V2xFac\_91066]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91067]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

queueOverHill 2 --

queueAroundBend 3 --

queueInTunnel 4 --

0..255 -- --

unavailable 0 --

emergencyElectronicBrakeEngaged 1 --

preCrashSystemEngaged 2 --

espEngaged 3 --

absEngaged 4 --

aebEngaged 5 --

brakeWarningEngaged 6 --

collisionRiskWarningEngaged 7 --

0..255 -- --

unavailable 0 --

lackOfFuel 1 --

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_VehicleBreakdownSubCauseCodeType

*Name* V2xFac\_DangerousSituationSubCauseCodeType

*Variation* --

**[SWS\_V2xFac\_91068]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91069]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Range*

*Available via* V2xFac.h

76 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

lackOfBatteryPower 2 --

engineProblem 3 --

transmissionProblem 4 --

engineCoolingProblem 5 --

brakingSystemProblem 6 --

steeringProblem 7 --

tyrePuncture 8 --

0..255 -- --

unavailable 0 --

accidentWithoutECallTriggered 1 --

accidentWithECallManuallyTriggered 2 --

accidentWithECallAutomaticallyTriggered 3 --

accidentWithECallTriggeredWithoutAccessToCellularNetwork 4 --

\_30000..30001 -- --

reciprocalOf1MeterRadiusToRight -30000 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_PostCrashSubCauseCodeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_CurvatureValueType

*Variation* --

**[SWS\_V2xFac\_91070]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91071]**⌈

*Kind* Type

*Derived from* sint16

⌋()

*Range*

⌋()

*Range*

*Available via* V2xFac.h

77 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

straight 0 --

reciprocalOf1MeterRadiusToLeft 30000 --

unavailable 30001 --

onePerMeter\_0\_00002 0 --

onePerMeter\_0\_0001 1 --

onePerMeter\_0\_0005 2 --

onePerMeter\_0\_002 3 --

onePerMeter\_0\_01 4 --

onePerMeter\_0\_1 5 --

outOfRange 6 --

unavailable 7 --

0..3601 -- --

wgs84North 0 --

wgs84East 900 --

wgs84South 1800 --

wgs84West 2700 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_CurvatureConfidenceType

*Description* Namespace: ITS-Container

*Name* V2xFac\_HeadingValueType

*Variation* --

**[SWS\_V2xFac\_91073]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91072]**⌈

⌋()

*Range*

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

78 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

unavailable 3601 --

1..127 -- --

equalOrWithinZeroPointOneDegree 1 --

equalOrWithinOneDegree 10 --

outOfRange 126 --

unavailable 127 --

\_1..14 -- --

offTheRoad -1 --

hardShoulder 0 --

outermostDrivingLane 1 --

secondLaneFromOutside 2 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_HeadingConfidenceType

*Description* Namespace: ITS-Container

*Name* V2xFac\_LanePositionType

*Description* Namespace: ITS-Container

*Variation* --

**[SWS\_V2xFac\_91074]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91075]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint8

*Variation* --

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

79 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..7 -- --

unavailable 0 --

performanceClassA 1 --

performanceClassB 2 --

0..16383 -- --

standstill 0 --

oneCentimeterPerSec 1 --

unavailable 16383 --

1..127 -- --

equalOrWithinOneCentimeterPerSec 1 --

equalOrWithinOneMeterPerSec 100 --

**[SWS\_V2xFac\_91076]**⌈

*Range*

⌋()

*Range*

⌋()

*Range*

*Kind* Type

*Derived from* uint8

*Variation* --

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91078]**⌈

*Kind* Type

*Derived from* uint8

*Available via* V2xFac.h

**[SWS\_V2xFac\_91077]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_PerformanceClassType

*Description* Namespace: ITS-Container

*Name* V2xFac\_SpeedValueType

*Description* Namespace: ITS-Container

*Name* V2xFac\_SpeedConfidenceType

80 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

outOfRange 126 --

unavailable 127 --

*Kind Name Mask Description*

bit value 0x00 false if 0, true otherwise

\_160..161 -- --

pointOneMeterPerSecSquaredBackward -1 --

pointOneMeterPerSecSquaredForward 1 --

unavailable 161 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_EmbarkationStatusType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_AccelerationConfidenceType

*Name* V2xFac\_LongitudinalAccelerationValueType

*Variation* --

**[SWS\_V2xFac\_91079]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91080]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91081]**⌈

*Available via* V2xFac.h

*Kind* Type

*Available via* V2xFac.h

⌋()

*Elements*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

81 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..102 -- --

pointOneMeterPerSecSquared 1 --

outOfRange 101 --

unavailable 102 --

\_160..161 -- --

pointOneMeterPerSecSquaredToRight -1 --

pointOneMeterPerSecSquaredToLeft 1 --

unavailable 161 --

\_160..161 -- --

pointOneMeterPerSecSquaredDown -1 --

pointOneMeterPerSecSquaredUp 1 --

unavailable 161 --

82 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91082]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91083]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Name* V2xFac\_LateralAccelerationValueType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_VerticalAccelerationValueType

*Range*

⌋()

*Range*

⌋()

*Range*

0..255 -- --

unknown 0 --

pedestrian 1 --

cyclist 2 --

moped 3 --

motorcycle 4 --

passengerCar 5 --

bus 6 --

lightTruck 7 --

heavyTruck 8 --

trailer 9 --

specialVehicles 10 --

tram 11 --

roadSideUnit 15 --

1..100 -- --

oneCentimeter 1 --

unavailable 100 --

83 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Name* V2xFac\_StationTypeType

*Description* Namespace: ITS-Container

*Name* V2xFac\_HeightLonCarrType

*Variation* --

*Kind* Type

*Derived from* uint8

**[SWS\_V2xFac\_91085]**⌈

*Available via* V2xFac.h

**[SWS\_V2xFac\_91084]**⌈

⌋()

*Range*

⌋()

*Range*

1..127 -- --

oneCentimeter 1 --

unavailable 127 --

1..30 -- --

tenCentimeters 1 --

unavailable 30 --

84 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 1..63 -- --

*Description* Namespace: ITS-Container

*Name* V2xFac\_PosLonCarrType

*Description* Namespace: ITS-Container

*Name* V2xFac\_PosPillarType

*Description* Namespace: ITS-Container

*Name* V2xFac\_PosCentMassType

*Variation* --

**[SWS\_V2xFac\_91086]**⌈

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91087]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

*Kind* Type

*Derived from* uint8

**[SWS\_V2xFac\_91088]**⌈

*Available via* V2xFac.h

tenCentimeters 1 --

unavailable 63 --

1..255 -- --

oneKmPerHour 1 --

\_60..67 -- --

equalOrSmallerThanMinus60Deg -60 --

oneDegreeCelsius 1 --

equalOrGreaterThan67Deg 67 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_SpeedLimitType

*Description* Namespace: ITS-Container

*Variation* --

**[SWS\_V2xFac\_91089]**⌈

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91090]**⌈

*Kind* Type

*Derived from* sint8

*Variation* --

**[SWS\_V2xFac\_91091]**⌈

*Available via* V2xFac.h

*Kind* Type

*Available via* V2xFac.h

*Name* V2xFac\_TemperatureType

*Description* Namespace: ITS-Container

*Name* V2xFac\_WheelBaseVehicleType

85 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1..127 -- --

tenCentimeters 1 --

unavailable 127 --

1..255 -- --

point4Meters 1 --

unavailable 255 --

1..20 -- --

tenCentimeters 1 --

unavailable 20 --

86 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91092]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91093]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91094]**⌈

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Name* V2xFac\_TurningRadiusType

*Description* Namespace: ITS-Container

*Name* V2xFac\_PosFrontAxType

*Description* Namespace: ITS-Container

*Range*

⌋()

*Range*

⌋()

*Range*

⌋()

87 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit hydrogenStorage 0x01 --

bit electricEnergyStorage 0x02 --

bit liquidPropaneGas 0x04 --

bit compressedNaturalGas 0x08 --

bit diesel 0x10 --

bit gasoline 0x20 --

bit ammonia 0x40 --

*Name* V2xFac\_WMInumberType

*Description* Namespace: ITS-Container

*Range* 1..3 -- --

*Derived from* V2xFac\_StringType

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_91095]**⌈

**[SWS\_V2xFac\_91096]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

⌋()

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Type

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_VDSType

*Derived from* V2xFac\_StringType

*Name* V2xFac\_EnergyStorageTypeType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

1..1023 -- --

tenCentimeters 1 --

outOfRange 1022 --

unavailable 1023 --

1..62 -- --

tenCentimeters 1 --

outOfRange 61 --

unavailable 62 --

0..7 -- --

unavailable 0 --

88 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

⌋()

*Range*

⌋()

*Range*

⌋()

*Range*

**[SWS\_V2xFac\_91097]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91098]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

*Kind* Type

*Derived from* uint8

**[SWS\_V2xFac\_91099]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_VehicleLengthValueType

*Description* Namespace: ITS-Container

*Name* V2xFac\_VehicleWidthType

*Description* Namespace: ITS-Container

*Name* V2xFac\_InformationQualityType

lowest 1 --

highest 7 --

\_511..512 -- --

onePointFiveDegreesToRight -1 --

straight 0 --

onePointFiveDegreesToLeft 1 --

unavailable 512 --

1..127 -- --

equalOrWithinOnePointFiveDegree 1 --

outOfRange 126 --

unavailable 127 --

*Description* Namespace: ITS-Container

*Name* V2xFac\_SteeringWheelAngleValueType

*Description* Namespace: ITS-Container

*Description* Namespace: ITS-Container

*Name* V2xFac\_SteeringWheelAngleConfidenceType

*Variation* --

**[SWS\_V2xFac\_91100]**⌈

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91101]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

89 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..4398046511103 -- --

utcStartOf2004 0 --

oneMillisecAfterUTCStartOf2004 1 --

\_32766..32767 -- --

degSec\_000\_01ToRight -1 --

straight 0 --

degSec\_000\_01ToLeft 1 --

unavailable 32767 --

1..10000 -- --

oneMilliSecond 1 --

tenSeconds 10000 --

**[SWS\_V2xFac\_91102]**⌈

*Range*

⌋()

*Range*

⌋()

*Range*

*Kind* Type

*Derived from* uint64

*Variation* --

**[SWS\_V2xFac\_91103]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91104]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Name* V2xFac\_TimestampItsType

*Description* Namespace: ITS-Container

*Name* V2xFac\_YawRateValueType

*Description* Namespace: ITS-Container

*Name* V2xFac\_TransmissionIntervalType

90 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..86400 -- --

timeOfDetection 0 --

oneSecondAfterDetection 1 --

91 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: ITS-Container

*Name* V2xFac\_ValidityDurationType

*Description* Namespace: ITS-Container

originatingStationID

*Comment* --

*Comment* --

sequenceNumber

*Name* V2xFac\_NumberOfOccupantsType

*Type* V2xFac\_StationIDType

*Type* V2xFac\_SequenceNumberType

*Variation* --

**[SWS\_V2xFac\_91105]**⌈

⌋()

*Range*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint32

*Variation* --

*Kind* Structure

**[SWS\_V2xFac\_91106]**⌈

*Variation* --

**[SWS\_V2xFac\_91107]**⌈

*Available via* V2xFac.h

*Kind* Type

*Available via* V2xFac.h

*Name* V2xFac\_ActionIDType

*Description* Namespace: ITS-Container

0..127 -- --

oneOccupant 1 --

unavailable 127 --

1..255 -- --

oneMeter 1 --

92 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91108]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91110]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint32

**[SWS\_V2xFac\_91109]**⌈

*Available via* V2xFac.h

*Description* Namespace: ITS-Container

*Name* V2xFac\_SequenceNumberType

*Description* Namespace: ITS-Container

*Name* V2xFac\_ProtectedZoneRadiusType

*Description* Namespace: ITS-Container

*Name* V2xFac\_ProtectedZoneIDType

*Range* 0..65535 -- --

*Range*

⌋()

⌋()

*Range*

⌋()

93 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* CAM root message as defined in ETSI EN 302 637-2. Values for data elements within

*Range* 0..134217727 -- --

*Description* Namespace: ITS-Container

*Name* V2xFac\_CenDsrcTollingZoneIDType

*Derived from* V2xFac\_ProtectedZoneIDType

*Description* Namespace: ITS-Container

**8.7.3.3 CAM specific Implementation DataTypes**

*Type* V2xFac\_ItsPduHeaderType

*Comment* Structure of the ItsPduHeader

*Type* V2xFac\_CoopAwarenessType

*Comment* TransactionId for received CAM

this structure shall be used according that document.

*Comment* Structure of the CoopAwareness data

*Name* V2xFac\_CamMessageRootType

itsPduHeader

coopAwareness

transactionId

*via* Rte\_V2xFac\_Type.h

*Type* uint32

*Variation* --

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_00041]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Available via* V2xFac.h

**[SWS\_V2xFac\_91111]**⌈

⌋()

⌋()

*Available via* V2xFac.h

*Comment* Time corresponding to the time of the reference position in the CAM

94 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CamParametersType

basicContainer

highFrequencyContainer

lowFrequencyContainer

specialVehicleContainer

presence

**[SWS\_V2xFac\_00045]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

**[SWS\_V2xFac\_00042]**⌈

*Kind* Structure

*Name* V2xFac\_CoopAwarenessType

camParameters

generationDeltaTime

*Type* uint16

*Type* V2xFac\_CamParametersType

*Comment* Structure of V2X CAM-Parameters

this structure shall be used according that document.

*Description* CoopAwareness as defined in ETSI EN 302 637-2. Values for data elements within

*Type* V2xFac\_CamParametersPresenceType

*Type* V2xFac\_HighFrequencyContainerType

*Type* V2xFac\_LowFrequencyContainerType

*Type* V2xFac\_SpecialVehicleContainerType

*Comment* High frequency container of CAM

*Comment* Low frequency container of CAM

*Comment* Mark optional childs present or not

*Type* V2xFac\_BasicContainerType

*Comment* Basic container of CAM

95 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_SpecialVehicleContainerChoiceType

*Type* V2xFac\_PublicTransportContainerType

*Type* V2xFac\_SpecialTransportContainerType

*Type* V2xFac\_DangerousGoodsContainerType

*Comment* Marks which element is filled

*Comment* Special container of the CAM

this structure shall be used according that document.

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CamParametersPresenceType

*Description* Presence flags for V2xFac\_CamParametersType

**[SWS\_V2xFac\_00169]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00170]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

choice

*Name* V2xFac\_SpecialVehicleContainerType

publicTransportContainer

*Comment* --

*Comment* --

dangerousGoodsContainer

specialTransportContainer

*Available* 

*Elements*

⌋()

*Elements*

⌋()

*Description* CamParameters as defined in ETSI EN 302 637-2. Values for data elements within

*Kind Name Mask Description*

bit lowFrequencyContainer 0x02 Bit 1: Optional child present

bit specialVehicleContainer 0x01 Bit 0 (LSB): Optional child present

96 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

TRANSPORT\_CONTAINER 0x00 Public transport

TRANSPORT\_CONTAINER 0x01 Special transport

DANGEROUS\_GOODS\_CONTAINER 0x02 Dangerous goods

CONTAINER 0x04 Rescue container

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_SpecialVehicleContainerChoiceType

safetyCarContainer

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00171]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Available* 

⌋()

emergencyContainer

rescueContainer

roadWorksContainerBasic

*Type* V2xFac\_RoadWorksContainerBasicType

*Type* V2xFac\_RescueContainerType

*Type* V2xFac\_EmergencyContainerType

*Type* V2xFac\_SafetyCarContainerType

within this structure shall be used according that document.

V2XFAC\_SPECIALVEHICLECONTAINER\_PUBLIC\_

V2XFAC\_SPECIALVEHICLECONTAINER\_SPECIAL\_

V2XFAC\_SPECIALVEHICLECONTAINER\_ROAD\_

V2XFAC\_SPECIALVEHICLECONTAINER\_RESCUE\_

WORKS\_CONTAINER\_BASIC 0x03

V2XFAC\_SPECIALVEHICLECONTAINER\_

*Description* SpecialVehicleContainer as defined in ETSI EN 302 637-2. Values for data elements

AUTOSAR CP R19-11

container chosen

container chosen

container chosen

chosen

chosen

Road works container basic

chosen

chosen

97 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_BasicVehicleContainerHighFrequencyType

*Type* V2xFac\_HighFrequencyContainerChoiceType

V2XFAC\_SPECIALVEHICLECONTAINER\_

V2XFAC\_SPECIALVEHICLECONTAINER\_SAFETY\_

*Description* Enumeration for Choice V2xFac\_SpecialVehicleContainerType

*Comment* Station type of the originating ITS-S

*Type* V2xFac\_ReferencePositionType

originating ITS-S

structure shall be used according that document.

*Comment* Mark which element is filled

basicVehicleContainerHighFrequency

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_BasicContainerType

stationType

*Type* uint8

referencePosition

**[SWS\_V2xFac\_00046]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

choice

*Name* V2xFac\_HighFrequencyContainerType

*Comment* --

**[SWS\_V2xFac\_00048]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

EMERGENCY\_CONTAINER 0x05 Emergency container

CAR\_CONTAINER 0x06 Safety car container

*Comment* Position and position accuracy measured at the reference point of the

*Description* BasicContainer as defined in ETSI EN 302 637-2. Values for data elements within this

98 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Heading and heading accuracy of the vehicle movement

*Type* V2xFac\_BasicVehicleContainerHighFrequencyPresenceType

rsuContainerHighFrequency

*Name* V2xFac\_HighFrequencyContainerChoiceType

V2XFAC\_HIGHFREQCONTAINER\_

V2XFAC\_HIGHFREQCONTAINER\_

*Name* V2xFac\_BasicVehicleContainerHighFrequencyType

*Type* V2xFac\_HeadingType

*Type* V2xFac\_SpeedType

*Description* Enumeration for Choice V2xFac\_HighFrequencyContainerType

*Comment* Mark optional childs present or not

*Comment* --

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00172]**⌈

*Kind* Type

*from* uint8

*Variation* --

*via* Rte\_V2xFac\_Type.h

presence

heading

speed

**[SWS\_V2xFac\_00173]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

*Available* 

*Derived* 

*Range*

⌋()

*Type* V2xFac\_RSUContainerHighFrequencyType

within this structure shall be used according that document.

*Description* HighFrequencyContainer as defined in ETSI EN 302 637-2. Values for data elements

BASICVEHICLECONTAINER 0x01 High Frequency basic

RSUCONTAINERHIGHFREQ 0x02 HIgh frequency RSU

AUTOSAR CP R19-11

vehicle container chosen

container high freq chosen

*Comment* Driving speed and speed accuracy of the originating ITS-S

*Comment* Vehicle length and accuracy of the vehicle that originates the CAM

driveDirection

vehicleLength

vehicleWidth

curvature

yawRate

accelerationControl

*Type* sint8

steeringWheelAngle

lanePosition

*Type* uint8

longitudinalAcceleration

curvatureCalculationMode

*Type* V2xFac\_DriveDirectionType

*Type* V2xFac\_VehicleLengthType

*Comment* Width of a vehicle, including side mirrors

*Type* V2xFac\_LongitudinalAccelerationType

*Comment* Actual trajectory curvature and accuracy

*Type* V2xFac\_CurvatureCalculationModeType

*Comment* Flag indicating whether vehicle yaw-rate is used

*Type* V2xFac\_CurvatureType

*Type* V2xFac\_YawRateType

*Comment* YawRate and accuracy

*Type* V2xFac\_AccelerationControlType

movement

*Comment* Lane position of the vehicle

*Type* V2xFac\_SteeringWheelAngleType

*Comment* Vehicle longitudinal acceleration and accuracy

*Comment* Vehicle drive direction

99 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Current status of the vehicle mechanisms controlling the longitudinal

100 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Presence flags for V2xFac\_BasicVehicleContainerHighFrequencyType

*Comment* Steering wheel angle and accuracy

*Type* V2xFac\_LateralAccelerationType

*Type* V2xFac\_VerticalAccelerationType

*Type* V2xFac\_CenDsrcTollingZoneType

*Name* V2xFac\_BasicVehicleContainerHighFrequencyPresenceType

*Kind Name Mask Description*

bit accelerationControl 0x40 Bit 6: Optional child present

bit lanePosition 0x20 Bit 5: Optional child present

bit steeringWheelAngle 0x10 Bit 4: Optional child present

bit lateralAcceleration 0x08 Bit 3: Optional child present

bit verticalAcceleration 0x04 Bit 2: Optional child present

bit performanceClass 0x02 Bit 1: Optional child present

bit cenDsrcTollingZone 0x01 Bit 0 (LSB): Optional child present

*Comment* Vehicle lateral acceleration and accuracy

*Comment* Vertical Acceleration of the originating ITS-S

*Comment* Characterizes the maximum age of the CAM data elements

*Comment* Information about the position of a CEN DSRC Tolling Station

*Description* BasicVehicleContainerHighFrequency as defined in ETSI EN 302 637-2. Values for data elements within this structure shall be used according that document.

lateralAcceleration

verticalAcceleration

performanceClass

*Type* uint8

cenDsrcTollingZone

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00174]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

*Elements*

⌋()

unavailable

used

used

101 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Enumeration of DE\_CurvatureCalculationMode as defined in ETSI TS 102 894-2.

V2XFAC\_DRIVINGDIRECTION\_FORWARD 0x00 Driving direction forward

V2XFAC\_DRIVINGDIRECTION\_BACKWARD 0x01 Driving direction backward

UNAVAILABLE 0x02 Driving direction

USED 0x00 Calc mode Yawrate

NOT\_USED 0x01 Calc mode Yawrate not

UNAVAILABLE 0x02 Calc mode unavailable

*Variation* --

**[SWS\_V2xFac\_00175]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00176]**⌈

*Kind* Type

*from* uint8

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AccelerationControlType

**[SWS\_V2xFac\_00177]**⌈

*Kind* Bitfield

*Available* 

⌋()

*Derived* 

*Range*

*Derived* 

*Range*

⌋()

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DriveDirectionType

V2XFAC\_DRIVINGDIRECTION\_

*Name* V2xFac\_CurvatureCalculationModeType

*Description* Enumeration of DE\_DrivingDirection as defined in ETSI EN 302 637-2.

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_

V2XFAC\_CURVATURECALCMODE\_

102 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Derived* 

*Elements*

*Variation* --

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00179]**⌈

*Available* 

⌋()

*Available via* Rte\_V2xFac\_Type.h

presence

**[SWS\_V2xFac\_00178]**⌈

*Kind* Structure

*from* uint8

*Kind Name Mask Description*

bit accEngaged 0x04 Bit 2: ACC is engaged

*Type* V2xFac\_RSUContainerHighFrequencyPresenceType

*Type* V2xFac\_ProtectedCommunicationZonesRSUType

*Description* DF\_VehicleLength as defined in ETSI TS 102 894-2. Values for data elements within

*Comment* Describes a list of protected communication zones by a road side ITS-

*Comment* Mark optional childs present or not

S (Road Side Unit RSU)

this structure shall be used according that document.

protectedCommunicationZonesRSU

*Name* V2xFac\_RSUContainerHighFrequencyPresenceType

*Description* BitString DE\_AccelerationControl as defined in ETSI TS 102 894-2.

bit cruiseControlEngaged 0x02 Bit 1: Cruise control is engaged

bit speedLimiterEngaged 0x01 Bit 0 (LSB): Speed limiter is engaged

bit emergencyBrake

*Name* V2xFac\_RSUContainerHighFrequencyType

bit brakePedalEngaged 0x40 Bit 6: Driver is stepping on the brake pedal

bit gasPedalEngaged 0x20 Bit 5: Driver is stepping on the gas pedal

bit collisionWarningEngaged 0x08 Bit 3: Collision warning system is

Engaged 0x10 Bit 4: Emergency brake system is engaged

engaged

103 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ProtectedCommunicationZonePresenceType

*Comment* Mark optional children present or not

*Kind Name Mask Description*

RSU 0x01 Bit 0 (LSB): Optional child

present

bit protectedCommunicationZones

*Name* V2xFac\_ProtectedCommunicationZonesRSUType

*Type* uint8

*Size* 16

*Comment* --

the Array shall be 16.

*Name* V2xFac\_ProtectedCommunicationZoneType

*Description* Presence flags for V2xFac\_RSUContainerHighFrequencyType

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_ProtectedCommunicationZoneType

*Description* DF\_ProtectedCommunicationZonesRSU as defined in ETSI TS 102 894-2. Size of

*Kind* Bitfield

*from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

count

values

*via* Rte\_V2xFac\_Type.h

presence

protectedZoneType

**[SWS\_V2xFac\_00181]**⌈

*Kind* Structure

**[SWS\_V2xFac\_00180]**⌈

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

*Derived* 

*Elements*

⌋()

104 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit expiryTime 0x04 Bit 2: Optional child present

bit protectedZoneRadius 0x02 Bit 1: Optional child present

bit protectedZoneID 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Description* Presence flags for V2xFac\_ProtectedCommunicationZoneType

*Type* V2xFac\_ProtectedZoneTypeType

*Comment* time at which the validity of the protected communication zone will

*Comment* latitude of the center point of the protected communication zone.

*Comment* longitude of the center point of the protected communication zone

*Comment* Radius of a protected communication zone in meters

*Description* DF\_VehicleLength as defined in ETSI TS 102 894-2. Values for data elements within

*Comment* ID of a protected communication zone

this structure shall be used according that document.

*Name* V2xFac\_ProtectedCommunicationZonePresenceType

*Comment* type of the protected zone

expire

expiryTime

*Type* uint64

protectedZoneLatitude

*Type* sint32

protectedZoneLongitude

*Type* sint32

protectedZoneRadius

*Type* uint8

*Type* uint32

protectedZoneID

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00182]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

*Elements*

⌋()

105 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_00183]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VehicleLengthType

vehicleLengthValue

*Type* uint16

*Comment* Length of a vehicle

vehicleLengthConfidenceIndication

*Name* V2xFac\_VehicleLengthConfidenceIndicationType

**[SWS\_V2xFac\_00050]**⌈

*Kind* Structure

*Derived* 

⌋()

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00239]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ProtectedZoneTypeType

*Range* V2XFAC\_PROTECTEDZONETYPE\_CEN\_DSRC\_

*Description* Enumeration of DE\_ProtectedZoneType as defined in ETSI TS 102 894-2.

*Type* V2xFac\_VehicleLengthConfidenceIndicationType

*Description* DF\_VehicleLength as defined in ETSI TS 102 894-2. Values for data elements within

length of the trailer is known.

this structure shall be used according that document.

*Comment* Indication of whether trailer is detected to be present and whether the

TOLLING 0x00 CenDscrTolling

AUTOSAR CP R19-11

Zone

106 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_

TRAILERPRESENTWITHKNOWNLENGTH 0x01

TRAILERPRESENTWITHUNKNOWNLENGTH 0x02

*Description* Enumeration of DE\_VehicleLengthConfidenceIndication as defined in ETSI TS 102

*Comment* Vehicle acceleration at longitudinal direction

*Comment* The absolute accuracy of a reported vehicle acceleration

*Description* DF\_LongitudinalAcceleration as defined in ETSI TS 102 894-2. Values for data elements within this structure shall be used according that document.

NOTRAILERPRESENT 0x00 no trailer

TRAILERPRESENCEISUNKNOWN 0x03 trailer presence

UNAVAILABLE 0x04 information is

*Range*

894-2.

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_LongitudinalAccelerationType

longitudinalAccelerationValue

longitudinalAccelerationConfidence

*Type* sint16

*Type* uint8

**[SWS\_V2xFac\_00051]**⌈

*Kind* Structure

*Variation* --

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CurvatureType

**[SWS\_V2xFac\_00052]**⌈

*Kind* Structure

*Elements* curvatureValue

*Available* 

⌋()

⌋()

AUTOSAR CP R19-11

present

length

length

is unknown

not known

trailer present with known

trailer present with unknown

equal to 0,00002 m-1

equal to 0,0001 m-1

equal to 0,0005 m-1

equal to 0,002 m-1

equal to 0,01 m-1

equal to 0,1 m-1

available

i.e. greater than 0,1 m-1

*Comment* Describes the inverse of a detected vehicle turning curve radius

*Comment* Describes the absolute accuracy range of a reported curvature value

PER\_METER\_0\_00002 0x00 The accuracy is less than or

PER\_METER\_0\_0001 0x01 The accuracy is less than or

PER\_METER\_0\_0005 0x02 The accuracy is less than or

PER\_METER\_0\_002 0x03 The accuracy is less than or

PER\_METER\_0\_01 0x04 The accuracy is less than or

PER\_METER\_0\_1 0x05 The accuracy is less than or

OF\_RANGE 0x06 The accuracy is out of range,

UNAVAILABLE 0x07 The information is not

*Description* DF\_Curvature as defined in ETSI TS 102 894-2. Values for data elements within this

*Type* V2xFac\_CurvartureConfidenceType

structure shall be used according that document.

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_ONE\_

V2XFAC\_CURVATURECONFIDENCE\_OUT\_

V2XFAC\_CURVATURECONFIDENCE\_

107 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Enumeration of DE\_CurvatureConfidence as defined in ETSI TS 102 894-2.

*Type* sint16

curvatureConfidence

*Name* V2xFac\_CurvartureConfidenceType

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00184]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

⌋()

**[SWS\_V2xFac\_00053]**⌈

*Kind* Structure

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00245]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

⌋()

*Name* V2xFac\_YawRateType

yawRateValue

*Type* sint16

yawRateConfidence

*Name* V2xFac\_YawRateConfidenceType

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

*Comment* Vehicle rotation around z-axis

structure shall be used according that document.

*Type* V2xFac\_YawRateConfidenceType

*Comment* Absolute accuracy range for reported yaw rate value

*Description* DF\_YawRate as defined in ETSI TS 102 894-2. Values for data elements within this

DEGSEC\_000\_01 0x00 0 if the accuracy is equal to or less than

DEGSEC\_000\_05 0x01 1 if the accuracy is equal to or less than

DEGSEC\_000\_10 0x02 2 if the accuracy is equal to or less than

DEGSEC\_001\_00 0x03 3 if the accuracy is equal to or less than

DEGSEC\_005\_00 0x04 4 if the accuracy is equal to or less than

DEGSEC\_010\_00 0x05 5 if the accuracy is equal to or less than

DEGSEC\_100\_00 0x06 6 if the accuracy is equal to or less than

OUTOFRANGE 0x07 7 if the accuracy is out of range, i.e.

YAWRATECONFIDENCE\_ 0x08 8 if the accuracy information is

0,01 degree/second

0,05 degrees/second

0,1 degree/second

1 degree/second

5 degrees/second

10 degrees/second

100 degrees/second

greater than 100 degrees/second

108 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

109 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* The absolute accuracy of a reported vehicle acceleration

*Description* DF\_LateralAcceleration as defined in ETSI TS 102 894-2. Values for data elements

UNAVAILABLE unavailable

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SteeringWheelAngleType

steeringWheelAngleValue

*Type* uint16

*Type* uint8

steeringWheelAngleConfidence

**[SWS\_V2xFac\_00054]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_LateralAccelerationType

lateralAccelerationValue

*Type* sint16

*Type* uint8

lateralAccelerationConfidence

**[SWS\_V2xFac\_00055]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

⌋()

⌋()

*Description* Enumeration of DE\_YawRateConfidence as defined in ETSI TS 102 894-2.

*Comment* Steering wheel angle of the vehicle at certain point in time.

*Comment* Absolute accuracy for a reported steering wheel angle value.

*Description* DF\_SteeringWheelAngle as defined in ETSI TS 102 894-2. Values for data elements

within this structure shall be used according that document.

*Comment* Vehicle acceleration at lateral direction

within this structure shall be used according that document.

110 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* The ID of the CEN DSRC road side equipment

*Type* V2xFac\_CenDsrcTollingZoneIDType

*Comment* The latitude of the CEN DSRC road side equipment

*Comment* The longitude of the CEN DSRC road side equipment

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CenDsrcTollingZoneType

protectedZoneLatitude

*Type* sint32

protectedZoneLongitude

*Type* sint32

cenDsrcTollingZoneID

presence

**[SWS\_V2xFac\_00057]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VerticalAccelerationType

verticalAccelerationValue

*Type* sint16

*Type* uint8

verticalAccelerationConfidence

*Comment* Vehicle acceleration at vertival direction

within this structure shall be used according that document.

*Type* V2xFac\_CenDsrcTollingZonePresenceType

*Comment* Marks optional children present or not

*Comment* The absolute accuracy of a reported vehicle acceleration

*Description* DF\_VerticalAcceleration as defined in ETSI TS 102 894-2. Values for data elements

**[SWS\_V2xFac\_00056]**⌈

*Kind* Structure

*Description* DF\_CenDsrcTollingZone as defined in ETSI TS 102 894-2. Values for data elements

within this structure shall be used according that document.

*Kind Name Mask Description*

*Type* V2xFac\_LowFrequencyContainerChoiceType

*Type* V2xFac\_BasicVehicleContainerLowFrequencyType

*Description* LowFrequencyContainer as defined in ETSI EN 302 637-2. Values for data elements

within this structure shall be used according that document.

*Comment* Mark which element is filled

basicVehicleContainerLowFrequency

bit cenDsrcTollingZoneID 0x01 Bit 0 (LSB): Optional child present

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CenDsrcTollingZonePresenceType

*Description* Presence flags for V2xFac\_CenDsrcTollingZoneType

**[SWS\_V2xFac\_00185]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00058]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

choice

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00186]**⌈

*Name* V2xFac\_LowFrequencyContainerType

*Comment* --

*Name* V2xFac\_LowFrequencyContainerChoiceType

*Available* 

*Elements*

⌋()

*Elements*

*Variation* --

*Available* 

⌋()

⌋()

111 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

112 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

DEFAULT 0x00 default vehicle role as indicated by the

vehicle type

*Kind* Type

*from* uint8

*Variation* --

*via* Rte\_V2xFac\_Type.h

vehicleRole

exteriorLights

pathHistory

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VehicleRoleType

*Range* V2XFAC\_VEHICLEROLE\_

**[SWS\_V2xFac\_00188]**⌈

*Kind* Type

*from* uint8

**[SWS\_V2xFac\_00187]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*Available* 

*Derived* 

⌋()

⌋()

*Range* V2XFAC\_LOWFREQCONTAINER\_BASIC\_VEHICLE\_

*Name* V2xFac\_BasicVehicleContainerLowFrequencyType

*Comment* Vehicle role

*Comment* Exterior Lights

*Comment* Path History

*Description* Enumeration of Choice V2xFac\_LowFrequencyContainerType

*Type* V2xFac\_VehicleRoleType

*Type* V2xFac\_ExteriorLightsType

*Type* V2xFac\_PathHistoryType

*Description* BasicVehicleLowFrequencyContainer as defined in ETSI EN 302 637-2. Values for data elements within this structure shall be used according that document.

CONTAINER\_LOW\_FREQ 0x01 Element

*Derived* 

AUTOSAR CP R19-11

choosen

purpose, e.g. oversized trucks

of an accident, e.g. as a towing service

PUBLIC\_TRANSPORT 0x01 vehicle is used to operate public transport service

SPECIAL\_TRANSPORT 0x02 vehicle is used for special transport

DANGEROUS\_GOODS 0x03 vehicle is used for dangerous goods

ROAD\_WORK 0x04 vehicle is used to realize roadwork or road

RESCUE 0x05 vehicle is used for rescue purpose in case

EMERGENCY 0x06 vehicle is used for emergency mission, e.g.

SAFETY\_CAR 0x07 vehicle is used for public safety, e.g. patrol

AGRICULTURAL 0x08 vehicle is used for agriculture, e.g. farm tractor

COMMERCIAL 0x09 vehicle is used for transportation of

MILITARY 0x0a vehicle is used for military purpose

RESERVED\_1 0x0d reserved for future usage

RESERVED\_2 0x0e reserved for future usage

RESERVED\_3 0x0f reserved for future usage

*Description* Enumeration of DE\_VehicleRole as defined in ETSI TS 102 894-2.

ROAD\_OPERATOR 0x0b vehicle is used in road operator missions

V2XFAC\_VEHICLEROLE\_TAXI 0x0c vehicle is used to provide an authorized taxi service

transportation

maintenance mission

ambulance, fire brigade

commercial goods

113 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ExteriorLightsType

**[SWS\_V2xFac\_00189]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available* 

⌋()

114 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* DF\_PathPoint as defined in ETSI TS 102 894-2. Values for data elements within this

*Kind Name Mask Description*

bit lowBeamHeadlightsOn 0x80 Bit 7: low beam headlights on

bit highBeamHeadlightsOn 0x40 Bit 6: high beam headlights on

bit daytimeRunningLightsOn 0x08 Bit 3: daytime running lights on

*Comment* Defines a geographical point position as offset position to a reference

*Comment* Presents the time difference when two consecutive PathPoint values

bit leftTurnSignalOn 0x20 Bit 5: left turn signal on

bit rightTurnSignalOn 0x10 Bit 4: right turn signal on

bit reverseLightOn 0x04 Bit 2: reverse light on

bit parkingLightsOn 0x01 Bit 0: parking lights on

bit fogLightOn 0x02 Bit 1: fog light on

*Description* BitString DE\_ExteriorLights as defined in ETSI TS 102 894-2.

*Type* V2xFac\_PathPointPresenceType

*Comment* Mark optional children present or not

*Type* V2xFac\_DeltaReferencePositionType

geographical point.

are measured.

structure shall be used according that document.

*Elements*

*Variation* --

**[SWS\_V2xFac\_00060]**⌈

*Kind* Structure

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathPointType

presence

pathPosition

pathDeltaTime

*Type* uint16

**[SWS\_V2xFac\_00190]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00061]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

*Elements*

⌋()

*Elements*

*Variation* --

*Available* 

⌋()

*Name* V2xFac\_PathPointPresenceType

*Description* Presence flags for V2xFac\_PathPointType

*Name* V2xFac\_PublicTransportContainerType

embarkationStatus

ptActivation

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00191]**⌈

*Kind* Bitfield

*Derived from* uint8

*Type* boolean

*Kind Name Mask Description*

*Type* V2xFac\_PublicTransportContainerPresenceType

*Comment* Indicates whether the passenger embarkation is currently ongoing

*Comment* Used by public transport vehicles for controlling traffic lights, barriers,

*Description* PublicTransportContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

*Comment* Mark optional childs present or not

*Type* V2xFac\_PtActivationType

*Name* V2xFac\_PublicTransportContainerPresenceType

bollards, etc.

bit pathDeltaTime 0x01 Bit 0 (LSB): Optional child present

115 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

116 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

within this structure shall be used according that document.

*Description* DF\_PtActivationData as defined in ETSI TS 102 894-2. Values for data elements

*Comment* Number of valid elements within array.

*Kind Name Mask Description*

*Comment* Indicates a certain coding type of the PtActivationData

*Comment* Controlling traffic signal systems to prioritize and speed up public

*Description* Presence flags for V2xFac\_PublicTransportContainerType

*Type* V2xFac\_PtActivationDataType

transportation

*Description* DF\_PtActivation as defined in ETSI TS 102 894-2.

bit ptActivation 0x01 Bit 0 (LSB): Optional child present

*Elements*

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

count

values

*Name* V2xFac\_PtActivationDataType

*Type* uint8

*Size* 20

*Comment* --

*Type* Array of uint8

**[SWS\_V2xFac\_00237]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

*Variation* --

**[SWS\_V2xFac\_00229]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PtActivationType

ptActivationType

*Type* uint8

ptActivationData

117 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SpecialTransportContainerType

specialTransportType

lightBarSirenInUse

*Name* V2xFac\_SpecialTransportTypeType

*Type* V2xFac\_SpecialTransportTypeType

transport vehicle

*Type* V2xFac\_LightBarSirenInUseType

*Comment* Indicates whether light-bar or a siren is in use

*Kind Name Mask Description*

*Description* BitString DE\_SpecialTransportType as defined in ETSI TS 102 894-2.

bit heavyLoad 0x08 Bit 3: heavy load

bit excessWidth 0x04 Bit 2: excess width

bit excessLength 0x02 Bit 1: excess length

bit excessHeight 0x01 Bit 0 (LSB): excess height

*Description* SpecialTransportContainer as defined in ETSI EN 302 637-2. Values for data elements within this structure shall be used according that document.

*Comment* Indicates whether the originating ITS-S is mounted on a special

**[SWS\_V2xFac\_00062]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00192]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

*Available* 

*Elements*

⌋()

⌋()

⌋()

**[SWS\_V2xFac\_00193]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00064]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DangerousGoodsContainerType

dangerousGoodsBasic

*Name* V2xFac\_DangerousGoodsBasicType

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

*Elements*

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00194]**⌈

*Kind* Type

*from* uint8

*Available* 

*Derived* 

*Range*

⌋()

*Name* V2xFac\_LightBarSirenInUseType

*Kind Name Mask Description*

*Description* BitString DE\_LightBarSirenInUse as defined in ETSI TS 102 894-2.

*Type* V2xFac\_DangerousGoodsBasicType

*Comment* Identifies the type of the dangerous goods transported

*Description* DangerousGoodsContainer as defined in ETSI EN 302 637-2. Values for data elements within this structure shall be used according that document.

bit lightBarActivated 0x02 Bit 1: light bar activated

bit sirenActivated 0x01 Bit 0 (LSB): siren activated

118 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

EXPLOSIVES\_1 0x00 explosives 1

EXPLOSIVES\_2 0x01 explosives 2

EXPLOSIVES\_3 0x02 explosives 3

119 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_ SUBSTANCES\_LIBLE\_TO\_SPONTANEOUS\_

V2XFAC\_DANGEROUSGOODSBASIC\_ SUBSTANCES\_EMITTING\_FLAMMABLE\_ GASES\_UPON\_CONTACT\_WITH\_WATER

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_

COMBUSTION

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

V2XFAC\_DANGEROUSGOODSBASIC\_NON\_

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_

EXPLOSIVES\_4 0x03 explosives 4

EXPLOSIVES\_5 0x04 explosives 5

EXPLOSIVES\_6 0x05 explosives 6

GASES 0x08 toxic gases

FLAMMABLE\_LIQUIDS 0x09 flammable liquids

FLAMMABLE\_SOLIDS 0x0a flammable solids

OXIDIZING\_SUBSTANCES 0x0d oxidizing substances

ORGANIC\_PEROXIDES 0x0e organic peroxides

SUBSTANCES 0x0f toxic substances

INFECTIOUS\_SUBSTANCES 0x10 infectious substances

RADIOACTIVE\_MATERIAL 0x11 radioactive material

CORROSIVE\_SUBSTANCES 0x12 corrosive substances

MISCELLANEOUS\_DANGEROUS\_SUBSTANCES 0x13 miscellaneous

*Description* Enumeration of DE\_DangerousGoodsBasic as defined in ETSI TS 102 894-2.

0x0b

0x0c

FLAMMABLE\_GASES 0x06 flammable gases

FLAMMABLE\_GASES 0x07 non flammable gases

AUTOSAR CP R19-11

substances lible to

substances emitting flammable gases upon contact with water

dangerous substances

spontaneous combustion

120 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit roadworksSubCauseCode 0x02 Bit 1: Optional child present

bit closedLanes 0x01 Bit 0 (LSB): Optional child present

⌋()

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

**[SWS\_V2xFac\_00065]**⌈

*Kind* Structure

presence

*Name* V2xFac\_RoadWorksContainerBasicType

roadworksSubCauseCode

*Type* uint8

lightBarSirenInUse

closedLanes

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00195]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* Rte\_V2xFac\_Type.h

*Type* V2xFac\_RoadWorksContainerBasicPresenceType

*Comment* Mark optional childs present or not

*Comment* Information on the type of roadwork

*Type* V2xFac\_LightBarSirenInUseType

*Type* V2xFac\_ClosedLanesType

*Name* V2xFac\_RoadWorksContainerBasicPresenceType

*Description* Presence flags for V2xFac\_RoadWorksContainerBasicType

*Comment* Indicates whether light-bar or a siren is in use

*Comment* Information about the opening/closure status of the lanes ahead

*Description* RoadWorksContainerBasic as defined in ETSI EN 302 637-2. Values for data elements within this structure shall be used according that document.

121 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* EmergencyContainer as defined in ETSI EN 302 637-2. Values for data elements

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

presence

**[SWS\_V2xFac\_00067]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

⌋()

**[SWS\_V2xFac\_00066]**⌈

*Kind* Structure

*Name* V2xFac\_RescueContainerType

lightBarSirenInUse

*Name* V2xFac\_EmergencyContainerType

lightBarSirenInUse

incidentIndication

emergencyPriority

*Type* V2xFac\_LightBarSirenInUseType

this structure shall be used according that document.

*Comment* Indicates whether light-bar or a siren is in use

*Type* V2xFac\_EmergencyContainerPresenceType

*Comment* Indicates whether light-bar or a siren is in use

*Comment* Describes the event type of the emergency or safety mission

*Comment* Mark optional childs present or not

*Type* V2xFac\_LightBarSirenInUseType

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_EmergencyPriorityType

*Comment* Right of way indicator of the vehicle

within this structure shall be used according that document.

*Description* RescueContainer as defined in ETSI EN 302 637-2. Values for data elements within

122 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_SafetyCarContainerPresenceType

*Comment* Mark optional childs present or not

⌋()

*Derived* 

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00197]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00068]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

*Name* V2xFac\_SafetyCarContainerType

lightBarSirenInUse

*Available* 

*Elements*

⌋()

*Elements*

⌋()

**[SWS\_V2xFac\_00196]**⌈

*Kind* Bitfield

*from* uint8

*Name* V2xFac\_EmergencyPriorityType

bit requestForFreeCrossingAt

*Name* V2xFac\_EmergencyContainerPresenceType

*Description* Presence flags for V2xFac\_EmergencyContainerType

*Kind Name Mask Description*

*Kind Name Mask Description*

bit incidentIndication 0x02 Bit 1: Optional child present

bit emergencyPriority 0x01 Bit 0 (LSB): Optional child present

*Description* BitString DE\_EmergencyPriority as defined in ETSI TS 102 894-2

bit requestForRightOfWay 0x02 Bit 1: request for right of way

ATrafficLight 0x01 Bit 0 (LSB): request for free crossing

at a traffic light

123 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_LightBarSirenInUseType

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_TrafficRuleType

safety car

*Name* V2xFac\_SafetyCarContainerPresenceType

*Description* Presence flags for V2xFac\_SafetyCarContainerType

**8.7.3.4 DENM specific Implementation DataTypes**

incidentIndication

trafficRule

speedLimit

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00198]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00069]**⌈

*Available via* Rte\_V2xFac\_Type.h

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

*Type* uint8

*Comment* Indicates whether light-bar or a siren is in use

*Comment* Describes the event type of the emergency or safety mission

*Comment* Indicates whether vehicles are allowed to overtake a safety car

*Description* SafetyCarContainer as defined in ETSI EN 302 637-2. Values for data elements

within this structure shall be used according that document.

*Kind Name Mask Description*

bit incidentIndication 0x04 Bit 2: Optional child present

bit trafficRule 0x02 Bit 1: Optional child present

bit speedLimit 0x01 Bit 0 (LSB): Optional child present

*Comment* Indicates whether a speed limit is applied to vehicles following the

124 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_DenmMessageRootType

*Type* V2xFac\_ItsPduHeaderType

*Type* V2xFac\_DenMsgType

*Comment* Structure of the DEN data

*Comment* TransactionId for received DENM

within this structure shall be used according that document.

*Type* V2xFac\_DenMsgPresenceType

*Comment* Mark optional childs present or not

*Type* V2xFac\_ManagementContainerType

*Type* V2xFac\_SituationContainerType

*Type* V2xFac\_LocationContainerType

*Comment* management container

*Comment* situation container

*Comment* location container

*Description* DENM root message as defined in ETSI EN 302 637-3. Values for data elements

*Comment* Structure of the ItsPduHeader

itsPduHeader

transactionId

*Type* uint32

denm

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgType

presence

management

situation

location

**[SWS\_V2xFac\_00070]**⌈

*Kind* Structure

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

125 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ManagementContainerPresenceType

*Comment* Mark optional childs present or not

*Type* V2xFac\_ActionIdType

*Comment* Action identifier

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

detectionTime

*Type* uint64

*Name* V2xFac\_ManagementContainerType

*Variation* --

*Available* 

*Elements*

⌋()

*Elements*

⌋()

*Type* V2xFac\_AlacarteContainerType

*Kind Name Mask Description*

bit situation 0x04 Bit 2: Optional child present

bit location 0x02 Bit 1: Optional child present

bit alacarte 0x01 Bit 0 (LSB): Optional child present

*Description* DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3.

Values for data elements within this structure shall be used according that document.

*Comment* alacarte container

126 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* ManagementContainer as defined in ETSI EN 302 637-3. Values for data elements

*Comment* Time at which the event is detected

*Type* V2xFac\_TerminationType

negation DENM.

*Type* V2xFac\_ReferencePositionType

*Type* V2xFac\_RelevanceDistanceType

*Type* V2xFac\_RelevanceTrafficDirectionType

*Comment* estimation of how long the event may persist

*Comment* Station type information of the originating ITS-S

within this structure shall be used according that document.

ITS-S

relevanceTrafficDirection

validityDuration

*Type* uint32

transmissionInterval

*Type* uint16

*Type* uint8

stationType

*via* Rte\_V2xFac\_Type.h

*Variation* --

*Available* 

*Comment* Geographical position of the detected event

cancellation DENM is generated

*Comment* Refers to the time at which a new DENM, an update DENM or a

*Comment* Indicates if the type of generated DENM is a cancellation DENM or a

*Comment* The distance in which event information is relevant for the receiving

*Comment* Traffic direction that is relevant to information indicated in a message

*Comment* Time interval between two consecutive message transmissions

referenceTime

termination

eventPosition

relevanceDistance

*Type* uint64

V2XFAC\_TERMINATION\_ISCANCELLATION 0x00 Cancellation

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_50\_M 0x00 less than 50 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_100\_M 0x01 less than 100 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_200\_M 0x02 less than 200 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_500\_M 0x03 less than 500 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_5\_KM 0x05 less than 5 km

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_10\_KM 0x06 less than 10 km

V2XFAC\_RELEVANCEDISTANCE\_OVER\_10\_KM 0x07 over 10 km

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_1000\_

*Description* Enumeration of DE\_RelevanceDistance as defined in ETSI TS 102 894-2.

V2XFAC\_TERMINATION\_ISNEGATION 0x01 --

*Description* Enumeration of Termination as defined inETSI EN 302 637-3.

127 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

⌋()

*Range*

⌋()

**[SWS\_V2xFac\_00240]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00200]**⌈

*Kind* Type

*from* uint8

M

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RelevanceTrafficDirectionType

**[SWS\_V2xFac\_00201]**⌈

*Kind* Type

*Derived* 

*Range*

*Variation* --

⌋()

*Name* V2xFac\_TerminationType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RelevanceDistanceType

AUTOSAR CP R19-11

0x04 less than 1000

m

128 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_SituationContainerPresenceType

*Comment* Mark optional childs present or not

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

*Elements*

*Variation* --

**[SWS\_V2xFac\_00073]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

presence

*Name* V2xFac\_SituationContainerType

⌋()

*from* uint8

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

AUTOSAR CP R19-11

directions

traffic

*Comment* Quality level of the information provided by the ITS-S application

129 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

informationQuality

eventType

linkedCause

eventHistory

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00203]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00075]**⌈

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventHistoryType

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

*Type* uint8

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_EventHistoryType

*Comment* EventHistory

*Name* V2xFac\_SituationContainerPresenceType

*Description* Presence flags for V2xFac\_SituationContainerType

*Comment* Encoded value of a traffic event type

*Comment* Encoded value of a traffic event type

this structure shall be used according that document.

*Kind Name Mask Description*

bit linkedCause 0x02 Bit 1: Optional child present

bit eventHistory 0x01 Bit 0 (LSB): Optional child present

*Description* SituationContainer as defined in ETSI EN 302 637-3. Values for data elements within

130 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Information quality of the detection for this event point.

*Description* DF\_EventPoint as defined in ETSI TS 102 894-2. Values for data elements within this

*Comment* Time travelled by the detecting ITS-S since the previous detected

*Elements*

⌋()

*Elements*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Available* 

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

structure shall be used according that document.

*Comment* Offset position of a detected event point.

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_EventPointType

131 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* LocationContainer as defined in ETSI EN 302 637-3. Values for data elements within

⌋()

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

*Elements*

⌋()

*Elements*

*Variation* --

*Name* V2xFac\_EventPointPresenceType

*Description* Presence flags for V2xFac\_EventPointType

*Kind Name Mask Description*

*Type* V2xFac\_LocationContainerPresenceType

*Comment* Mark optional childs present or not

*Comment* Moving speed of a detected event

*Comment* The heading direction of the event

*Type* V2xFac\_SpeedType

*Type* V2xFac\_HeadingType

*Type* V2xFac\_TracesType

*Type* V2xFac\_RoadTypeType

*Comment* Type of a road segment.

this structure shall be used according that document.

*Comment* One or more paths

bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child present

132 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_PathHistoryType

*Available* 

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_TracesType

count

values

*Type* uint8

**[SWS\_V2xFac\_00205]**⌈

*Kind* Structure

*Available* 

*Elements*

⌋()

⌋()

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RoadTypeType

V2XFAC\_ROADTYPE\_URBAN\_

V2XFAC\_ROADTYPE\_URBAN\_

V2XFAC\_ROADTYPE\_NONURBAN\_

V2XFAC\_ROADTYPE\_ONURBAN\_

*Description* Enumeration of DE\_RoadType as defined in ETSI TS 102 894-2.

NOSTRUCTURALSEPARATIONTOOPPOSITELANES 0x00

WITHSTRUCTURALSEPARATIONTOOPPOSITELANES 0x01

NOSTRUCTURALSEPARATIONTOOPPOSITELANES 0x02

WITHSTRUCTURALSEPARATIONTOOPPOSITELANES 0x03

**[SWS\_V2xFac\_00241]**⌈

*Kind* Type

*from* uint8

AUTOSAR CP R19-11

Urban road

Urban road with structural separation to opposite lanes.

Non-urban road

Non-urban road with structural separation to opposite lanes.

without structural separation to opposite lanes.

without structural separation to opposite lanes.

133 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Size* 7

*Comment* --

*Name* V2xFac\_LocationContainerPresenceType

*Description* Presence flags for V2xFac\_LocationContainerType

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

*Comment* --

externalTemperature

*Name* V2xFac\_AlacarteContainerType

*Elements*

⌋()

*Elements*

⌋()

*Available via* Rte\_V2xFac\_Type.h

*Description* DF\_Traces as defined in ETSI TS 102 894-2. Size of the Array shall be 7.

*Kind Name Mask Description*

*Type* V2xFac\_AlacarteContainerPresenceType

*Comment* Mark optional childs present or not

*Comment* The lane position of the event position

*Type* V2xFac\_ImpactReductionContainerType

bit eventSpeed 0x04 Bit 2: Optional child present

bit eventPositionHeading 0x02 Bit 1: Optional child present

bit roadType 0x01 Bit 0 (LSB): Optional child present

134 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2.

*Type* sint8

roadWorks

*Comment* --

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

*Comment* Indicates the ambient temperature at the event position

*Comment* Indicates the positioning technology being used to estimate a

*Type* V2xFac\_RoadWorksContainerExtendedType

*Type* V2xFac\_PositioningSolutionTypeType

geographical position

*Type* V2xFac\_StationaryVehicleContainerType

this structure shall be used according that document.

V2XFAC\_POSITIONINGSOLUTIONTYPE\_NO\_

V2XFAC\_POSITIONINGSOLUTIONTYPE\_

V2XFAC\_POSITIONINGSOLUTIONTYPE\_

*Description* AlacarteContainer as defined in ETSI EN 302 637-3. Values for data elements within

POSITIONING\_SOLUTION 0x00 No GNSS

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSS 0x01 Global Navigation

SGNSSPLUSDR 0x03 GNSS and dead

DGNSSPLUSDR 0x04 Differential GNSS and

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSS 0x02 Differential GNSS

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DR 0x05 dead reckoning

AUTOSAR CP R19-11

Satellite System

reckoning

dead reckoning

135 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

136 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

137 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

presence

**[SWS\_V2xFac\_00080]**⌈

*Kind* Structure

⌋()

*Range*

⌋()

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RequestResponseIndicationType

*Name* V2xFac\_RoadWorksContainerExtendedType

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

V2XFAC\_REQUESTRESPONSEINDICATION\_REQUEST 0x00 Request

V2XFAC\_REQUESTRESPONSEINDICATION\_RESPONSE 0x01 Response

*Description* Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2.

138 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RoadWorksContainerExtendedPresenceType

139 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* RoadWorksContainerExtended as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

*Comment* Indicates traffic rules that apply to vehicles at a certain position

*Comment* Indicates a sequence of actionIDs for different DENMs that describe

*Comment* Mark optional childs present or not

*Type* V2xFac\_LightBarSirenInUseType

*Type* V2xFac\_ClosedLanesType

*Type* V2xFac\_RestrictedTypesType

limit, applies

*Type* V2xFac\_CauseCodeType

*Type* V2xFac\_ItineraryPathType

*Type* V2xFac\_TrafficRuleType

*Type* V2xFac\_ReferenceDenmsType

the same event

*Type* V2xFac\_DeltaReferencePositionType

geographical region

*Comment* Indicates whether light-bar or a siren is in use

*Comment* Indicates the opening/closure status of a lane or a set of lanes

*Comment* List of ITS-S types to which a certain traffic restriction e.g. the speed

*Comment* Speed limitation applied to a geographical position, a road section or a

*Comment* Describes the event type of the emergency or safety mission

lightBarSirenInUse

closedLanes

restriction

speedLimit

*Type* uint8

incidentIndication

recommendedPath

*Comment* --

*Comment* --

trafficFlowRule

referenceDenms

startingPointSpeedLimit

140 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

*via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RestrictedTypesType

*Type* uint8

*Size* 3

*Comment* --

*Type* Array of uint8

*Comment* Number of valid elements within array

*Description* DF\_RestrictedTypes as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_ReferencePositionType

*Description* DF\_ItineraryPath as defined in ETSI TS 102 894-2. Size of the Array shall be 40.

count

values

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ItineraryPathType

*Type* uint8

*Size* 40

*Comment* --

count

values

*Available via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00212]**⌈

*Kind* Structure

**[SWS\_V2xFac\_00211]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

⌋()

*Elements*

*Variation* --

⌋()

vehicles

trucks

right lane

left lane

V2XFAC\_TRAFFICRULE\_NO\_PASSING 0x00 Overtaking is prohibited for all

FOR\_TRUCKS 0x01 Overtaking is prohibited for

V2XFAC\_TRAFFICRULE\_PASS\_TO\_RIGHT 0x02 Vehicles should pass to the

V2XFAC\_TRAFFICRULE\_PASS\_TO\_LEFT 0x03 Vehicles should pass to the

141 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* Number of valid elements within array.

*Description* ReferenceDenms as defined in ETSI EN 302 637-3. Size of the Array shall be 8.

*Type* Array of V2xFac\_ActionIdType

⌋()

**[SWS\_V2xFac\_00213]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*via* Rte\_V2xFac\_Type.h

count

values

*Available via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00215]**⌈

*Name* V2xFac\_ReferenceDenmsType

*Type* uint8

*Size* 8

*Comment* --

**[SWS\_V2xFac\_00214]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

⌋()

⌋()

*Name* V2xFac\_TrafficRuleType

V2XFAC\_TRAFFICRULE\_NO\_PASSING\_

*Description* Enumeration of DE\_TrafficRule as defined in ETSI TS 102 894-2.

142 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_DangerousGoodsExtendedType

*Comment* Additional information to describe causes of the stationary vehicle

*Type* V2xFac\_StationaryVehicleContainerPresenceType

*Comment* Duration in minutes of a vehicle being stationary

*Comment* Mark optional childs present or not

*Type* V2xFac\_StationarySinceType

*Type* V2xFac\_CauseCodeType

*Name* V2xFac\_RoadWorksContainerExtendedPresenceType

*Kind Name Mask Description*

bit lightBarSirenInUse 0x100 Bit 8: Optional child present

bit closedLanes 0x80 Bit 7: Optional child present

bit restriction 0x40 Bit 6: Optional child present

bit speedLimit 0x20 Bit 5: Optional child present

bit incidentIndication 0x10 Bit 4: Optional child present

bit recommendedPath 0x08 Bit 3: Optional child present

bit startingPointSpeedLimit 0x04 Bit 2: Optional child present

bit trafficFlowRule 0x02 Bit 1: Optional child present

*Description* Presence flags for V2xFac\_RoadWorksContainerExtendedType

bit referenceDenms 0x01 Bit 0 (LSB): Optional child present

*Kind* Bitfield

*Derived from* uint16

*Elements*

*Variation* --

**[SWS\_V2xFac\_00081]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* Rte\_V2xFac\_Type.h

presence

stationarySince

stationaryCause

carryingDangerousGoods

*Name* V2xFac\_StationaryVehicleContainerType

*Comment* In case the stationary vehicle is carrying dangerous goods

*Comment* Provides information related to the identification of a vehicle

*Description* StationaryVehicleContainer as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

MINUTE 0x00 less than 1 minute

MINUTES 0x01 less than 2 minutes

MINUTES 0x02 less than 15 minutes

GREATER\_15\_MINUTES 0x03 equal or greater 15

minutes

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

*Variation* --

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00217]**⌈

*Available* 

⌋()

⌋()

*Type* uint8

*Comment* Number of occupants in a vehicle

*Type* V2xFac\_VehicleIdentificationType

*Type* V2xFac\_EnergyStorageType

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_1\_

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_2\_

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_15\_

*Description* Enumeration of DE\_StationarySince as defined in ETSI TS 102 894-2.

V2XFAC\_STATIONARYSINCE\_EQUAL\_OR\_

*Comment* Type of energy being used and stored

143 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

144 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_EnergyStorageType

*Kind Name Mask Description*

bit diesel 0x04 Bit 2: diesel

*Kind Name Mask Description*

bit stationarySince 0x20 Bit 5: Optional child present

bit stationaryCause 0x10 Bit 4: Optional child present

bit carryingDangerousGoods 0x08 Bit 3: Optional child present

bit numberOfOccupants 0x04 Bit 2: Optional child present

bit vehicleIdentification 0x02 Bit 1: Optional child present

bit energyStorageType 0x01 Bit 0 (LSB): Optional child present

*Description* BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2.

*Name* V2xFac\_StationaryVehicleContainerPresenceType

*Description* Presence flags for V2xFac\_StationaryVehicleContainerType

bit gasoline 0x02 Bit 1: gasoline

bit ammonia 0x01 Bit 0 (LSB): ammonia

bit hydrogenStorage 0x40 Bit 6: hydrogen storage

bit liquidPropaneGas 0x10 Bit 4: liquid propane gas

bit electricEnergyStorage 0x20 Bit 5: electric energy storage

bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Variation* --

**[SWS\_V2xFac\_00218]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Variation* --

**[SWS\_V2xFac\_00236]**⌈

⌋()

*Available via* Rte\_V2xFac\_Type.h

⌋()

*Available via* Rte\_V2xFac\_Type.h

145 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_DangerousGoodsExtendedType

dangerousGoodsType

*Type* uint16

elevatedTemperature

tunnelsRestricted

limitedQuantity

phoneNumber

companyName

*Type* boolean

*Type* boolean

*Type* boolean

emergencyActionCode

*Type* V2xFac\_DangerousGoodsExtendedPresenceType

*Comment* 4-digit number that identifies the substance of the dangerous goods

*Comment* Whether the carried dangerous goods are transported at high

*Comment* whether the heavy vehicle carrying dangerous goods is restricted to

*Comment* whether the carried dangerous goods are packed with limited quantity

*Comment* Contact phone number of assistance service in case of incident or

*Comment* Name of company that manages the transportation of the dangerous

*Comment* Mark optional childs present or not

*Type* V2xFac\_DangerousGoodsBasicType

*Comment* Type of dangerous goods

temperature

enter tunnels

*Type* V2xFac\_EmergencyActionCodeType

*Comment* Physical signage placard at the vehicle

*Type* V2xFac\_PhoneNumberType

*Type* V2xFac\_CompanyNameType

accident

goods

*Kind* Structure

presence

unNumber

*Elements*

*Description* DF\_DangerousGoodsExtended as defined in ETSI TS 102 894-2. Values for data elements within this structure shall be used according that document.

*Comment* Number of valid elements within array.

*Description* emergencyActionCode as defined in DangerousGoodsExtended in ETSI TS 102 894-

*Variation* --

*via* Rte\_V2xFac\_Type.h

count

values

*via* Rte\_V2xFac\_Type.h

count

values

*Name* V2xFac\_PhoneNumberType

**[SWS\_V2xFac\_00220]**⌈

*Kind* Structure

*Name* V2xFac\_EmergencyActionCodeType

*Type* uint8

*Size* 24

*Comment* --

2. Size of the Array shall be 24.

*Type* uint8

*Size* 24

*Comment* --

of the Array shall be 24.

*Type* Array of uint8

*Type* Array of uint8

**[SWS\_V2xFac\_00219]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

146 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* phoneNumber as defined in DangerousGoodsExtended in ETSI TS 102 894-2. Size

*Comment* Number of valid elements within array.

147 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit emergencyActionCode 0x04 Bit 2: Optional child present

bit phoneNumber 0x02 Bit 1: Optional child present

bit companyName 0x01 Bit 0 (LSB): Optional child present

*Variation* --

*via* Rte\_V2xFac\_Type.h

count

values

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00222]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00230]**⌈

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CompanyNameType

*Type* uint8

*Size* 24

*Comment* --

of the Array shall be 24.

*Type* Array of uint8

*Name* V2xFac\_DangerousGoodsExtendedPresenceType

*Description* Presence flags for V2xFac\_DangerousGoodsExtendedType

*Comment* Number of valid elements within array.

*Description* companyName as defined in DangerousGoodsExtended in ETSI TS 102 894-2. Size

**[SWS\_V2xFac\_00221]**⌈

*Kind* Structure

*Available* 

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

⌋()

148 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_VehicleIdentificationType

*Type* V2xFac\_VehicleIdentificationPresenceType

*Comment* Mark optional childs present or not

*Comment* World Manufacturer Identifier (WMI)

*Comment* Vehicle Descriptor Section (VDS)

within this structure shall be used according that document.

*Kind Name Mask Description*

bit wmiNumber 0x02 Bit 1: Optional child present

bit vds 0x01 Bit 0 (LSB): Optional child present

*Description* DF\_VehicleIdentification as defined in ETSI TS 102 894-2. Values for data elements

*Type* V2xFac\_WmiNumberType

*Type* V2xFac\_VdsType

*Name* V2xFac\_VehicleIdentificationPresenceType

*Description* Presence flags for V2xFac\_VehicleIdentificationType

presence

wmiNumber

vds

*via* Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00223]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_00243]**⌈

*Kind* Structure

*Elements* count

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_WmiNumberType

*Kind* Structure

*Elements*

*Variation* --

*Available* 

*Elements*

⌋()

⌋()

149 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_EuVehicleCategoryLType

*Type* uint8

*Size* 3

*Comment* --

*Type* Array of uint8

values

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VdsType

count

values

*Available via* Rte\_V2xFac\_Type.h

*Type* uint8

*Size* 6

*Comment* --

*Name* V2xFac\_EuVehicleCategoryCodeType

euVehicleCategoryL

*Comment* --

*Type* Array of uint8

**[SWS\_V2xFac\_00244]**⌈

*Kind* Structure

*Variation* --

⌋()

*Elements*

*Variation* --

**[SWS\_V2xFac\_91027]**⌈

*Kind* Structure

⌋()

*Elements*

*Comment* Number of valid elements within array.

*Description* DE\_WMInumber as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

*Comment* Number of valid elements within array.

*Description* DE\_VDS as defined in ETSI TS 102 894-2. Size of the Array shall be 6.

**8.7.3.5 IVIM/MAPEM/SPATEM Common Implementation DataTypes**

150 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* V2XFAC\_NULL 0x00 --

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

euVehicleCategoryM

*Comment* --

euVehicleCategoryN

*Comment* --

euVehicleCategoryO

*Comment* --

euVehicIeCategoryT

*Comment* --

euVehicIeCategoryG

*Comment* --

*Comment* --

choice

*Variation* --

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91029]**⌈

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91028]**⌈

*Kind* Enumeration

*Name* V2xFac\_NULLType

*Type* V2xFac\_NULLType

*Type* V2xFac\_NULLType

*Type* V2xFac\_EuVehicleCategoryMType

*Type* V2xFac\_EuVehicleCategoryNType

*Type* V2xFac\_EuVehicleCategoryOType

*Type* V2xFac\_EuVehicleCategoryCodeChoiceType

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_L 0x01 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_M 0x02 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_N 0x03 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_O 0x04 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHIC\_IE\_CATEGORY\_

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHIC\_IE\_CATEGORY\_

l1 0 --

l2 1 --

l3 2 --

l4 3 --

l5 4 --

l6 5 --

l7 6 --

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

*Range* m1 0 --

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

151 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_EuVehicleCategoryCodeChoiceType

*Kind* Enumeration

T

G

*Variation* --

*via* V2xFac.h

**[SWS\_V2xFac\_91030]**⌈

*Kind* Enumeration

*Name* V2xFac\_EuVehicleCategoryLType

*Name* V2xFac\_EuVehicleCategoryMType

*Available* 

⌋()

*Range*

⌋()

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91031]**⌈

*Kind* Enumeration

*Range*

AUTOSAR CP R19-11

0x05 --

0x06 --

152 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* passengerCar 0 --

m2 1 --

m3 2 --

n1 0 --

n2 1 --

n3 2 --

o1 0 --

o2 1 --

o3 2 --

o4 3 --

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

*Variation* --

⌋()

*Range*

⌋()

*Range*

⌋()

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91034]**⌈

*Kind* Enumeration

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91033]**⌈

*Kind* Enumeration

*Available via* V2xFac.h

**[SWS\_V2xFac\_91032]**⌈

*Kind* Enumeration

*Name* V2xFac\_EuVehicleCategoryNType

*Name* V2xFac\_EuVehicleCategoryOType

*Name* V2xFac\_Iso3833VehicleTypeType

saloon 1 --

convertibleSaloon 2 --

pullmanSaloon 3 --

stationWagon 4 --

truckStationWagon 5 --

coupe 6 --

convertibIe 7 --

multipurposePassengerCar 8 --

forwardConrolPassengerCar 9 --

specialPassengerCar 10 --

bus 11 --

minibus 12 --

urbanBus 13 --

interurbanCoach 14 --

longDistanceCoach 15 --

articulatedBus 16 --

trolleyBus 17 --

specialBus 18 --

commerciaIVehicle 19 --

specialCommercialVehicle 20 --

specialVehicle 21 --

trailingTowingVehicle 22 --

semiTrailerTowingVehicle 23 --

trailer 24 --

busTrailer 25 --

generalPurposeTrailer 26 --

caravan 27 --

specialTrailer 28 --

semiTrailer 29 --

busSemiTrailer 30 --

generalPurposesSemiTrailer 31 --

153 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

specialSemiTrailer 32 --

roadTrain 33 --

passengerRoadTrain 34 --

articulatedRoadTrain 35 --

doubleRoadTrain 36 --

compositeRoadTrain 37 --

specialRoadTrain 38 --

moped 39 --

motorCycle 40 --

on\_bridges 7937 --

in\_tunnels 7938 --

entering\_or\_leaving\_tunnels 7939 --

on\_ramps 7940 --

in\_road\_construction\_area 7941 --

around\_a\_curve 7942 --

on\_minor\_roads 7943 --

in\_the\_opposing\_lanes 7944 --

adjacent\_to\_roadway 7945 --

on\_bend 7946 --

entire\_intersection 7947 --

in\_the\_median 7948 --

moved\_to\_side\_of\_road 7949 --

moved\_to\_shoulder 7950 --

*Description* Namespace: ElectronicRegistrationIdentificationVehicleDataModule

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91413]**⌈

*Kind* Enumeration

*Name* V2xFac\_GenericLocationsType

154 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

on\_the\_roadway 7951 --

in\_shaded\_areas 7952 --

in\_low\_lying\_areas 7953 --

in\_the\_downtown\_area 7954 --

in\_the\_inner\_city\_area 7955 --

in\_parts 7956 --

in\_some\_places 7957 --

in\_the\_ditch 7958 --

in\_the\_valley 7959 --

on\_hill\_top 7960 --

near\_the\_foothills 7961 --

at\_high\_altitudes 7962 --

near\_the\_lake 7963 --

near\_the\_shore 7964 --

over\_the\_crest\_of\_a\_hill 7965 --

other\_than\_on\_the\_roadway 7966 --

near\_the\_beach 7967 --

near\_beach\_access\_point 7968 --

lower\_level 7969 --

upper\_level 7970 --

airport 7971 --

concourse 7972 --

gate 7973 --

baggage\_claim 7974 --

customs\_point 7975 --

station 7976 --

platform 7977 --

dock 7978 --

depot 7979 --

ev\_charging\_point 7980 --

information\_welcome\_point 7981 --

155 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

at\_rest\_area 7982 --

at\_service\_area 7983 --

at\_weigh\_station 7984 --

picnic\_areas 7985 --

rest\_area 7986 --

service\_stations 7987 --

toilets 7988 --

on\_the\_right 7989 --

on\_the\_left 7990 --

in\_the\_center 7991 --

in\_the\_opposite\_direction 7992 --

cross\_traffic 7993 --

northbound\_traffic 7994 --

eastbound\_traffic 7995 --

southbound\_traffic 7996 --

westbound\_traffic 7997 --

north 7998 --

south 7999 --

east 8000 --

west 8001 --

northeast 8002 --

northwest 8003 --

southeast 8004 --

southwest 8005 --

mountain\_pass 8006 --

reservation\_center 8007 --

nearby\_basin 8008 --

on\_tracks 8009 --

dip 8010 --

traffic\_circle 8011 --

park\_and\_ride\_lot 8012 --

156 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

to 8014 --

by 8015 --

through 8016 --

area\_of 8017 --

under 8018 --

over 8019 --

from 8020 --

approaching 8021 --

entering\_at 8022 --

exiting\_at 8023 --

across\_tracks 8024 --

in\_street 8025 --

on\_curve 8026 --

shoulder 8027 --

crossover 8028 --

cross\_road 8029 --

side\_road 8030 --

bus\_stop 8031 --

intersection 8032 --

roadside\_park 8033 --

ground\_fire\_suppression 9985 --

heavy\_ground\_equipment 9986 --

aircraft 9988 --

marine\_equipment 9989 --

157 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: ITIS

*Name* V2xFac\_IncidentResponseEquipmentType

*Variation* --

**[SWS\_V2xFac\_91414]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

support\_equipment 9990 --

medical\_rescue\_unit 9991 --

other 9993 --

ground\_fire\_suppression\_other 9994 --

engine 9995 --

truck\_or\_aerial 9996 --

quint 9997 --

tanker\_pumper\_combination 9998 --

brush\_truck 10000 --

aircraft\_rescue\_firefighting 10001 --

heavy\_ground\_equipment\_other 10004 --

dozer\_or\_plow 10005 --

tractor 10006 --

tanker\_or\_tender 10008 --

aircraft\_other 10024 --

aircraft\_fixed\_wing\_tanker 10025 --

helitanker 10026 --

helicopter 10027 --

marine\_equipment\_other 10034 --

fire\_boat\_with\_pump 10035 --

boat\_no\_pump 10036 --

support\_apparatus\_other 10044 --

breathing\_apparatus\_support 10045 --

light\_and\_air\_unit 10046 --

medical\_rescue\_unit\_other 10054 --

rescue\_unit 10055 --

urban\_search\_rescue\_unit 10056 --

high\_angle\_rescue 10057 --

crash\_fire\_rescue 10058 --

bLS\_unit 10059 --

aLS\_unit 10060 --

158 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

mobile\_command\_post 10075 --

chief\_officer\_car 10076 --

hAZMAT\_unit 10077 --

type\_i\_hand\_crew 10078 --

type\_ii\_hand\_crew 10079 --

privately\_owned\_vehicle 10083 --

other\_apparatus\_resource 10084 --

ambulance 10085 --

bomb\_squad\_van 10086 --

combine\_harvester 10087 --

construction\_vehicle 10088 --

farm\_tractor 10089 --

grass\_cutting\_machines 10090 --

hAZMAT\_containment\_tow 10091 --

heavy\_tow 10092 --

hedge\_cutting\_machines 10093 --

light\_tow 10094 --

mobile\_crane 10095 --

refuse\_collection\_vehicle 10096 --

resurfacing\_vehicle 10097 --

road\_sweeper 10098 --

roadside\_litter\_collection\_crews 10099 --

salvage\_vehicle 10100 --

sand\_truck 10101 --

snowplow 10102 --

steam\_roller 10103 --

swat\_team\_van 10104 --

track\_laying\_vehicle 10105 --

unknown\_vehicle 10106 --

white\_lining\_vehicle 10107 --

dump\_truck 10108 --

159 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

supervisor\_vehicle 10109 --

snow\_blower 10110 --

rotary\_snow\_blower 10111 --

road\_grader 10112 --

steam\_truck 10113 --

flatbed\_tow 10114 --

emergency\_vehicle\_units 9729 --

federal\_law\_enforcement\_units 9730 --

state\_police\_units 9731 --

county\_police\_units 9732 --

local\_police\_units 9733 --

ambulance\_units 9734 --

rescue\_units 9735 --

fire\_units 9736 --

hAZMAT\_units 9737 --

*Description* Namespace: ITIS

*Kind* Type

*Variation* --

*Kind* Enumeration

*Available via* V2xFac.h

*Name* V2xFac\_ITIStextType

*Derived from* V2xFac\_StringType

*Description* Namespace: ITIS

*Name* V2xFac\_ResponderGroupAffectedType

*Range* 1..500 -- --

*Variation* --

**[SWS\_V2xFac\_91415]**⌈

**[SWS\_V2xFac\_91416]**⌈

⌋()

⌋()

*Range*

*Available via* V2xFac.h

160 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

light\_tow\_unit 9738 --

heavy\_tow\_unit 9739 --

freeway\_service\_patrols 9740 --

transportation\_response\_units 9741 --

private\_contractor\_response\_units 9742 --

all\_vehicles 9217 --

bicycles 9218 --

motorcycles 9219 --

cars 9220 --

light\_vehicles 9221 --

cars\_and\_light\_vehicles 9222 --

cars\_with\_trailers 9223 --

cars\_with\_recreational\_trailers 9224 --

vehicles\_with\_trailers 9225 --

heavy\_vehicles 9226 --

trucks 9227 --

buses 9228 --

articulated\_buses 9229 --

school\_buses 9230 --

vehicles\_with\_semi\_trailers 9231 --

vehicles\_with\_double\_trailers 9232 --

high\_profile\_vehicles 9233 --

wide\_vehicles 9234 --

long\_vehicles 9235 --

*Description* Namespace: ITIS

*Name* V2xFac\_VehicleGroupAffectedType

*Variation* --

**[SWS\_V2xFac\_91417]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

161 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

hazardous\_loads 9236 --

exceptional\_loads 9237 --

abnormal\_loads 9238 --

convoys 9239 --

maintenance\_vehicles 9240 --

delivery\_vehicles 9241 --

vehicles\_with\_even\_numbered\_license\_plates 9242 --

vehicles\_with\_odd\_numbered\_license\_plates 9243 --

vehicles\_with\_parking\_permits 9244 --

vehicles\_with\_catalytic\_converters 9245 --

vehicles\_without\_catalytic\_converters 9246 --

gas\_powered\_vehicles 9247 --

diesel\_powered\_vehicles 9248 --

lPG\_vehicles 9249 --

military\_convoys 9250 --

military\_vehicles 9251 --

*Description* Namespace: ITIS

*Kind* Type

*Derived from* uint16

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_ITIScodesAndTextType

*Name* V2xFac\_ITIScodesType

*Description* Namespace: ITIS

*Variation* --

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91418]**⌈

**[SWS\_V2xFac\_91419]**⌈

162 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..65535 -- --

163 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ITIStextType

*Type* V2xFac\_ITIScodesType

*Comment* --

*Comment* --

*Kind* Structure

count

values

*Description* Namespace: ITIS

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91421]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: ITIS

*Name* V2xFac\_item114Type

itis

text

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91420]**⌈

*Type* uint8

*Type* Array of V2xFac\_ITIScodesAndText113Type

*Type* V2xFac\_item114Type

*Comment* --

*Comment* --

*Size* 100

*Name* V2xFac\_ITIScodesAndText113Type

item

*Comment* --

*Elements*

⌋()

*Elements*

⌋()

*Elements*

164 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

maxLadenweightOnAxle1

*Comment* --

*Comment* --

*Comment* --

maxLadenweightOnAxle4

maxLadenweightOnAxle3

maxLadenweightOnAxle2

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

choice

*Name* V2xFac\_item114ChoiceType

**8.7.3.6 IVIM specific Implementation DataTypes**

*Name* V2xFac\_AxleWeightLimitsType

*Description* Namespace: ITIS

*Variation* --

**[SWS\_V2xFac\_91422]**⌈

*Variation* --

**[SWS\_V2xFac\_91000]**⌈

*Available via* V2xFac.h

*Kind* Structure

⌋()

*Range*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: ITIS

*Comment* --

*Type* V2xFac\_item114ChoiceType

V2XFAC\_ITEM114\_ITIS 0x01 --

V2XFAC\_ITEM114\_TEXT 0x02 --

165 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_UnitTypeType

*Comment* --

*Comment* --

*Description* Namespace: EfcModule

*Name* V2xFac\_DieselEmissionValuesType

particulate

*Comment* --

*Comment* --

absorbtionCoeff

*Description* Namespace: EfcModule

*Name* V2xFac\_particulate0Type

*Description* Namespace: EfcModule

unitType

value

*Comment* --

*Comment* --

*Type* uint16

*Variation* --

**[SWS\_V2xFac\_91001]**⌈

*Variation* --

**[SWS\_V2xFac\_91002]**⌈

*Available via* V2xFac.h

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

*Type* V2xFac\_Int2Type

*Type* V2xFac\_particulate0Type

*Type* V2xFac\_Int2Type

maxLadenweightOnAxle5

166 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 -- --

noEntry 0 --

*Variation* --

**[SWS\_V2xFac\_91003]**⌈

⌋()

*Elements*

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Structure

*Name* V2xFac\_ExhaustEmissionValuesType

unitType

emissionCO

emissionHC

emissionNOX

emissionHCNOX

*Description* Namespace: EfcModule

*Name* V2xFac\_EngineCharacteristicsType

*Variation* --

**[SWS\_V2xFac\_91004]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint16

*Type* V2xFac\_UnitTypeType

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

noEngine 1 --

petrolUnleaded 2 --

petrolLeaded 3 --

diesel 4 --

lPG 5 --

battery 6 --

solar 7 --

hybrid 8 --

hydrogen 9 --

*Description* Namespace: EfcModule

*Name* V2xFac\_EnvironmentalCharacteristicsType

*Comment* --

*Comment* --

euroValue

copValue

*Name* V2xFac\_EuroValueType

*Description* Namespace: EfcModule

*Kind* Enumeration

*Variation* --

**[SWS\_V2xFac\_91005]**⌈

*Variation* --

**[SWS\_V2xFac\_91006]**⌈

*Available via* V2xFac.h

*Kind* Structure

⌋()

*Elements*

⌋()

*Range*

*Available via* V2xFac.h

167 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

noEntry 0 --

euro\_1 1 --

*Type* V2xFac\_EuroValueType

*Type* V2xFac\_CopValueType

euro\_2 2 --

euro\_3 3 --

euro\_4 4 --

euro\_5 5 --

euro\_6 6 --

reservedForUse1 7 --

reservedForUse2 8 --

reservedForUse3 9 --

reservedForUse4 10 --

reservedForUse5 11 --

reservedForUse6 12 --

reservedForUse7 13 --

reservedForUse8 14 --

eev 15 --

noEntry 0 --

co2class1 1 --

co2class2 2 --

co2class3 3 --

co2class4 4 --

co2class5 5 --

co2class6 6 --

co2class7 7 --

reservedforUse 8 --

168 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: EfcModule

*Name* V2xFac\_CopValueType

*Description* Namespace: EfcModule

*Variation* --

**[SWS\_V2xFac\_91007]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

169 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_Int1Type

*Type* V2xFac\_Int1Type

*Variation* --

**[SWS\_V2xFac\_91008]**⌈

**[SWS\_V2xFac\_91009]**⌈

**[SWS\_V2xFac\_91010]**⌈

⌋()

⌋()

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Structure

*Available via* V2xFac.h

*Name* V2xFac\_Int2Type

*Description* Namespace: EfcModule

*Name* V2xFac\_PassengerCapacityType

*Description* Namespace: EfcModule

numberOfSeats

*Comment* --

*Comment* --

numberOfStandingPlaces

*Name* V2xFac\_Int1Type

*Description* Namespace: EfcModule

*Range* 0..255 -- --

*Range* 0..65535 -- --

170 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_91011]**⌈

*Variation* --

**[SWS\_V2xFac\_91012]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91013]**⌈

*Available via* V2xFac.h

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Kind* Structure

*Name* V2xFac\_ProviderType

*Description* Namespace: EfcModule

*Name* V2xFac\_SoundLevelType

*Description* Namespace: EfcModule

*Name* V2xFac\_UnitTypeType

countryCode

*Comment* --

*Comment* --

soundstationary

sounddriveby

*Comment* --

*Comment* --

providerIdentifier

*Type* V2xFac\_CountryCodeType

*Type* V2xFac\_IssuerIdentifierType

*Type* V2xFac\_Int1Type

*Type* V2xFac\_Int1Type

mg\_km 0 --

mg\_kWh 1 --

171 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_Int2Type

*Type* V2xFac\_Int2Type

*Kind* Enumeration

*Variation* --

*Kind* Structure

**[SWS\_V2xFac\_91014]**⌈

*Available via* V2xFac.h

*Description* Namespace: EfcModule

*Name* V2xFac\_VehicleDimensionsType

*Description* Namespace: EfcModule

*Name* V2xFac\_VehicleWeightLimitsType

*Variation* --

**[SWS\_V2xFac\_91015]**⌈

*Available via* V2xFac.h

*Kind* Structure

vehicleLengthOverall

vehicleHeigthOverall

vehicleWidthOverall

*Comment* --

*Comment* --

*Comment* --

vehicleMaxLadenWeight

*Comment* --

vehicleTrainMaximumWeight

*Type* V2xFac\_Int1Type

*Type* V2xFac\_Int1Type

*Type* V2xFac\_Int1Type

*Range*

⌋()

*Elements*

⌋()

*Elements*

172 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

*Comment* --

*Type* V2xFac\_Int2Type

vehicleWeightUnladen

*Description* Namespace: EfcModule

*Variation* --

**[SWS\_V2xFac\_91016]**⌈

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_91017]**⌈

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91018]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

⌋()

⌋()

⌋()

*Available via* V2xFac.h

*Name* V2xFac\_CS5Type

*Derived from* V2xFac\_StringType

*Name* V2xFac\_StringType

*Name* V2xFac\_CountryCodeType

*Description* Namespace: AVIAEINumberingAndDataStructures

*Description* Namespace: AVIAEINumberingAndDataStructures

*Description* Namespace: AVIAEINumberingAndDataStructures

173 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* V2XFAC\_VARLENGTHNUMBER\_CONTENT 0x01 --

*Type* V2xFac\_VarLengthNumberChoiceType

*Available via* V2xFac.h

*Name* V2xFac\_IssuerIdentifierType

*Name* V2xFac\_VarLengthNumberType

content

extension

choice

*Description* Namespace: CITSapplMgmtIDs

*Name* V2xFac\_VarLengthNumberChoiceType

*Type* --

*Comment* --

*Type* --

*Comment* --

*Comment* --

*Range* 0..16383 -- --

*Description* Namespace: AVIAEINumberingAndDataStructures

**[SWS\_V2xFac\_91019]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91020]**⌈

*Kind* Structure

*Available via* V2xFac.h

⌋()

⌋()

*Elements*

⌋()

*Variation* --

**[SWS\_V2xFac\_91021]**⌈

*Available via* V2xFac.h

*Kind* Enumeration

V2XFAC\_VARLENGTHNUMBER\_EXTENSION 0x02 --

*Description* Namespace: CITSapplMgmtIDs

*Name* V2xFac\_Ext1Type

content

extension

choice

*Description* Namespace: CITSapplMgmtIDs

*Name* V2xFac\_Ext1ChoiceType

*Description* Namespace: CITSapplMgmtIDs

*Type* --

*Comment* --

*Type* --

*Comment* --

*Comment* --

*Type* V2xFac\_Ext1ChoiceType

V2XFAC\_EXT1\_CONTENT 0x01 --

V2XFAC\_EXT1\_EXTENSION 0x02 --

*Kind* Structure

*Variation* --

⌋()

*Elements*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91022]**⌈

*Variation* --

**[SWS\_V2xFac\_91023]**⌈

*Variation* --

**[SWS\_V2xFac\_91024]**⌈

*Available via* V2xFac.h

*Available via* V2xFac.h

*Kind* Enumeration

174 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

175 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 2113663..270549119 -- --

*Name* V2xFac\_Ext2Type

content

extension

choice

*Description* Namespace: CITSapplMgmtIDs

*Name* V2xFac\_Ext2ChoiceType

*Description* Namespace: CITSapplMgmtIDs

*Name* V2xFac\_Ext3Type

*Description* Namespace: CITSapplMgmtIDs

*Type* --

*Comment* --

*Type* --

*Comment* --

*Comment* --

*Type* V2xFac\_Ext2ChoiceType

V2XFAC\_EXT2\_CONTENT 0x01 --

V2XFAC\_EXT2\_EXTENSION 0x02 --

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91025]**⌈

*Variation* --

**[SWS\_V2xFac\_91026]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint32

*Available via* V2xFac.h

*Kind* Enumeration

*Elements*

⌋()

*Range*

⌋()

176 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_IvimDataPresenceType

*Variation* --

**[SWS\_V2xFac\_91112]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Name* V2xFac\_IvimDataType

glc

gic

rcc

tc

lac

management

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint32

transactionId

presence

*Description* Namespace: IVI

*Type* V2xFac\_ManagementContainerType

*Type* V2xFac\_GeneralIviContainerType

*Type* V2xFac\_TextContainerType

*Type* V2xFac\_LayoutContainerType

*Type* V2xFac\_GeographicLocationContainerType

*Type* V2xFac\_RoadConfigurationContainerType

177 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_IviStructurePresenceType

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Name* V2xFac\_IvimDataPresenceType

*Kind Name Mask Description*

bit glc 0x01 Bit 0 (LSB): Optional child present

bit gic 0x02 Bit 1: Optional child present

bit rcc 0x04 Bit 2: Optional child present

bit tc 0x08 Bit 3: Optional child present

bit lac 0x10 Bit 4: Optional child present

*Type* V2xFac\_ManagementContainerType

*Type* V2xFac\_optional4Type

**[SWS\_V2xFac\_91113]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_IviStructureType

mandatory

optional

presence

*Description* Namespace: IVI

*Variation* --

*Comment* --

*Comment* --

*Comment* --

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91114]**⌈

*Kind* Structure

178 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_GeographicLocationContainerType

*Kind Name Mask Description*

bit optional 0x01 Bit 0 (LSB): Optional child present

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91116]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91117]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_IviContainerType

glc

*Available via* V2xFac.h

*Name* V2xFac\_optional4Type

count

values

*Name* V2xFac\_IviStructurePresenceType

*Type* uint8

*Type* Array of V2xFac\_IviContainerType

*Comment* --

*Size* 8

*Comment* --

**[SWS\_V2xFac\_91115]**⌈

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Elements*

179 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_IVICONTAINER\_GLC 0x01 --

V2XFAC\_IVICONTAINER\_GIC 0x02 --

V2XFAC\_IVICONTAINER\_RCC 0x03 --

V2XFAC\_IVICONTAINER\_TC 0x04 --

V2XFAC\_IVICONTAINER\_LAC 0x05 --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_IviContainerChoiceType

*Type* V2xFac\_GeneralIviContainerType

*Type* V2xFac\_TextContainerType

*Type* V2xFac\_LayoutContainerType

*Type* V2xFac\_IviContainerChoiceType

*Type* V2xFac\_RoadConfigurationContainerType

gic

rcc

tc

lac

choice

*Description* Namespace: IVI

*Kind* Enumeration

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91118]**⌈

180 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* uint8

*Type* V2xFac\_GeographicLocationContainerPresenceType

⌋()

*Elements*

**[SWS\_V2xFac\_91119]**⌈

*Kind* Structure

*Name* V2xFac\_GeographicLocationContainerType

*Type* V2xFac\_ReferencePositionType

*Type* V2xFac\_TimestampItsType

*Type* V2xFac\_HeadingType

*Type* V2xFac\_SpeedType

*Type* V2xFac\_parts5Type

referencePosition

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

presence

*Name* V2xFac\_parts5Type

count

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91120]**⌈

*Kind* Structure

parts

referencePositionTime

refereneePositionHeading

refereneePositionSpeed

181 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_LanePositionType

*Type* V2xFac\_ZidType

*Comment* --

*Comment* --

*Comment* --

*Size* 16

*Comment* --

*Name* V2xFac\_GeographicLocationContainerPresenceType

*Kind Name Mask Description*

bit referencePositionTime 0x01 Bit 0 (LSB): Optional child present

bit refereneePositionHeading 0x02 Bit 1: Optional child present

bit refereneePositionSpeed 0x04 Bit 2: Optional child present

*Type* Array of V2xFac\_GlcPartType

values

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91121]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91122]**⌈

*Kind* Structure

*Name* V2xFac\_GlcPartType

zoneId

laneNumber

zoneExtension

*Description* Namespace: IVI

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

182 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* uint8

*Type* V2xFac\_HeadingValueType

*Type* V2xFac\_GlcPartPresenceType

*Type* V2xFac\_ZoneType

*Kind Name Mask Description*

bit laneNumber 0x01 Bit 0 (LSB): Optional child present

bit zoneExtension 0x02 Bit 1: Optional child present

bit zoneHeading 0x04 Bit 2: Optional child present

bit zone 0x08 Bit 3: Optional child present

*Comment* --

*Comment* --

*Comment* --

*Comment* --

zoneHeading

zone

presence

*Description* Namespace: IVI

*Name* V2xFac\_GlcPartPresenceType

*Variation* --

**[SWS\_V2xFac\_91123]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

*Description* Namespace: IVI

*Kind* Structure

*Name* V2xFac\_GeneralIviContainerType

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91124]**⌈

183 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_driverAwarenessZoneIds9Type

*Elements*

⌋()

*Elements*

count

values

*Description* Namespace: IVI

*Name* V2xFac\_GicPartType

detectionZoneIds

*Comment* --

*Comment* --

relevanceZoneIds

*Comment* --

*Comment* --

*Comment* --

driverAwarenessZoneIds

minimumAwarenessTime

*Type* uint8

direction

its\_Rrid

*Variation* --

**[SWS\_V2xFac\_91125]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Type* uint8

*Type* Array of V2xFac\_GicPartType

*Comment* --

*Size* 16

*Comment* --

*Type* V2xFac\_detectionZoneIds7Type

*Type* V2xFac\_VarLengthNumberType

*Type* V2xFac\_relevanceZoneIds8Type

*Type* V2xFac\_DirectionType

184 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_roadSignCodes14Type

*Type* V2xFac\_extraText15Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

driverCharacteristics

*Comment* --

*Type* uint8

*Comment* --

preStoredLayoutId

*Comment* --

*Comment* --

*Comment* --

extraText

roadSignCodes

*Type* uint8

layoutId

vehicleCharacteristics

iviType

iviPurpose

laneStatus

*Type* V2xFac\_applicableLanes11Type

*Type* V2xFac\_IviTypeType

*Type* V2xFac\_IviPurposeType

*Type* V2xFac\_LaneStatusType

*Type* V2xFac\_CompleteVehicleCharacteristicsType

*Type* V2xFac\_DriverCharacteristicsType

applicableLanes

185 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_ZidType

presence

*Description* Namespace: IVI

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91127]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91126]**⌈

*Comment* --

*Name* V2xFac\_detectionZoneIds7Type

count

values

*Name* V2xFac\_relevanceZoneIds8Type

count

values

*Type* V2xFac\_GicPartPresenceType

*Type* uint8

*Type* Array of V2xFac\_ZidType

*Comment* --

*Size* 8

*Comment* --

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

186 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_LanePositionType

*Description* Namespace: IVI

*Name* V2xFac\_driverAwarenessZoneIds9Type

*Type* uint8

*Type* Array of V2xFac\_ZidType

*Comment* --

*Size* 8

*Comment* --

count

values

*Variation* --

**[SWS\_V2xFac\_91128]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_applicableLanes11Type

count

values

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91129]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

187 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_TextCopy63Type

⌋()

*Elements*

⌋()

*Elements*

⌋()

**[SWS\_V2xFac\_91130]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_extraText15Type

count

values

*Variation* --

**[SWS\_V2xFac\_91131]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_GicPartPresenceType

*Variation* --

**[SWS\_V2xFac\_91132]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_roadSignCodes14Type

count

values

*Type* uint8

*Type* Array of V2xFac\_RSCodeType

*Comment* --

*Size* 4

*Comment* --

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

188 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_RccPartType

*Kind Name Mask Description*

bit detectionZoneIds 0x01 Bit 0 (LSB): Optional child present

bit its\_Rrid 0x02 Bit 1: Optional child present

bit relevanceZoneIds 0x04 Bit 2: Optional child present

bit direction 0x08 Bit 3: Optional child present

bit driverAwarenessZoneIds 0x10 Bit 4: Optional child present

bit minimumAwarenessTime 0x20 Bit 5: Optional child present

bit applicableLanes 0x40 Bit 6: Optional child present

bit iviPurpose 0x80 Bit 7: Optional child present

bit laneStatus 0x100 Bit 8: Optional child present

bit vehicleCharacteristics 0x200 Bit 9: Optional child present

bit driverCharacteristics 0x400 Bit 10: Optional child present

bit layoutId 0x800 Bit 11: Optional child present

bit preStoredLayoutId 0x1000 Bit 12: Optional child present

bit extraText 0x2000 Bit 13: Optional child present

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91133]**⌈

*Kind* Structure

*Name* V2xFac\_RoadConfigurationContainerType

*Type* uint8

*Comment* --

*Size* 16

*Comment* --

count

values

189 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_ZidType

*Description* Namespace: IVI

*Name* V2xFac\_RccPartType

zoneIds

roadType

*Comment* --

*Comment* --

*Comment* --

laneConfiguration

*Type* V2xFac\_zoneIds16Type

*Type* V2xFac\_RoadTypeType

*Type* V2xFac\_laneConfiguration17Type

*Variation* --

**[SWS\_V2xFac\_91134]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_zoneIds16Type

count

values

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91135]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

190 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_TcPartType

*Variation* --

**[SWS\_V2xFac\_91136]**⌈

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Name* V2xFac\_laneConfiguration17Type

*Type* uint8

*Type* Array of V2xFac\_LaneInformationType

*Comment* --

*Size* 16

*Comment* --

count

values

*Name* V2xFac\_TextContainerType

count

values

*Type* uint8

*Comment* --

*Size* 16

*Comment* --

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91137]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91138]**⌈

*Elements*

*Kind* Structure

*Name* V2xFac\_TcPartType

detectionZoneIds

*Comment* --

relevanceZoneIds

*Comment* --

*Comment* --

*Comment* --

driverAwarenessZoneIds

minimumAwarenessTime

*Type* uint8

*Comment* --

*Comment* --

*Type* uint8

*Type* uint8

*Type* V2xFac\_text25Type

*Comment* --

preStoredLayoutId

*Comment* --

*Comment* --

layoutId

text

data

applicableLanes

direction

*Type* V2xFac\_detectionZoneIds18Type

*Type* V2xFac\_relevanceZoneIds19Type

*Type* V2xFac\_driverAwarenessZoneIds20Type

*Type* V2xFac\_applicableLanes22Type

*Type* V2xFac\_DirectionType

191 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

192 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_ZidType

*Type* V2xFac\_data26Type

*Type* V2xFac\_TcPartPresenceType

*Comment* --

*Comment* --

*Name* V2xFac\_detectionZoneIds18Type

count

values

*Name* V2xFac\_relevanceZoneIds19Type

count

values

*Type* uint8

*Type* Array of V2xFac\_ZidType

*Comment* --

*Size* 8

*Comment* --

*Type* uint8

*Comment* --

presence

*Description* Namespace: IVI

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91140]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91139]**⌈

193 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_LanePositionType

*Size* 8

*Comment* --

*Type* uint8

*Type* Array of V2xFac\_ZidType

*Comment* --

*Size* 8

*Comment* --

*Name* V2xFac\_driverAwarenessZoneIds20Type

count

values

*Name* V2xFac\_applicableLanes22Type

count

values

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91141]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91142]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Available via* V2xFac.h

194 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit detectionZoneIds 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Variation* --

**[SWS\_V2xFac\_91143]**⌈

⌋()

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

*Kind* Structure

*Name* V2xFac\_text25Type

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91144]**⌈

**[SWS\_V2xFac\_91145]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Available via* V2xFac.h

*Size* --

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_TcPartPresenceType

count

values

*Name* V2xFac\_data26Type

*Description* Namespace: IVI

*Type* uint8

*Type* Array of V2xFac\_TextType

*Kind* Array *Element type* --

*Comment* --

*Size* 4

*Comment* --

bit driverAwarenessZoneIds 0x02 Bit 1: Optional child present

bit minimumAwarenessTime 0x04 Bit 2: Optional child present

bit applicableLanes 0x08 Bit 3: Optional child present

bit layoutId 0x10 Bit 4: Optional child present

bit preStoredLayoutId 0x20 Bit 5: Optional child present

bit text 0x40 Bit 6: Optional child present

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91146]**⌈

*Kind* Structure

*Name* V2xFac\_LayoutContainerType

layoutId

height

width

*Type* uint8

*Type* uint8

*Type* uint16

*Comment* --

*Comment* --

layoutComponents

*Comment* --

*Comment* --

presence

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Comment* --

195 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_layoutComponents30Type

*Type* V2xFac\_LayoutContainerPresenceType

196 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_LatitudeType

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Elements*

**[SWS\_V2xFac\_91147]**⌈

*Kind* Structure

*Name* V2xFac\_layoutComponents30Type

*Type* uint8

*Type* Array of V2xFac\_LayoutComponentType

*Comment* --

*Size* 4

*Comment* --

*Name* V2xFac\_LayoutContainerPresenceType

*Name* V2xFac\_AbsolutePositionType

latitude

*Kind Name Mask Description*

bit height 0x01 Bit 0 (LSB): Optional child present

bit width 0x02 Bit 1: Optional child present

count

values

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91148]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91149]**⌈

*Description* Namespace: IVI

*Kind* Structure

*Available via* V2xFac.h

197 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ProviderType

*Comment* --

*Comment* --

*Type* V2xFac\_LongitudeType

*Type* V2xFac\_LatitudeType

*Type* V2xFac\_LongitudeType

*Type* V2xFac\_AltitudeType

longitude

*Name* V2xFac\_AbsolutePositionWAltitudeType

*Comment* --

*Comment* --

*Comment* --

latitude

longitude

altitude

*Description* Namespace: IVI

*Name* V2xFac\_AnyCatalogueType

owner

version

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91151]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91150]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

198 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit value 0x01 Bit 0 (LSB): Optional child present

bit unit 0x02 Bit 1: Optional child present

bit attributes 0x04 Bit 2: Optional child present

*Kind Name Mask Description*

*Type* uint8

*Type* uint16

*Type* uint16

*Type* V2xFac\_RSCUnitType

*Type* V2xFac\_ISO14823AttributesType

*Type* V2xFac\_AnyCataloguePresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

pictogramCode

value

unit

attributes

presence

*Name* V2xFac\_AnyCataloguePresenceType

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91152]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Description* Namespace: IVI

⌋()

*Elements*

*Available via* V2xFac.h

0..3 -- --

greaterThan 0 --

greaterThanOrEqualTo 1 --

lessThan 2 --

lessThanOrEqualTo 3 --

199 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_CompleteVehicleCharacteristicsPresenceType

*Available via* V2xFac.h

**[SWS\_V2xFac\_91153]**⌈

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91154]**⌈

*Kind* Structure

*Available via* V2xFac.h

tractor

trailer

train

*Comment* --

*Comment* --

*Comment* --

*Comment* --

presence

*Description* Namespace: IVI

*Name* V2xFac\_ComparisonOperatorType

*Name* V2xFac\_CompleteVehicleCharacteristicsType

*Type* V2xFac\_TractorCharacteristicsType

*Type* V2xFac\_TrainCharacteristicsType

*Type* V2xFac\_trailer34Type

⌋()

*Range*

⌋()

*Elements*

200 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91155]**⌈

*Kind* Structure

*Name* V2xFac\_trailer34Type

count

values

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91156]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91157]**⌈

*Description* Namespace: IVI

*Name* V2xFac\_ComputedSegmentType

*Type* uint8

*Type* Array of V2xFac\_TrailerCharacteristicsType

*Comment* --

*Size* 3

*Comment* --

*Name* V2xFac\_CompleteVehicleCharacteristicsPresenceType

*Kind Name Mask Description*

bit tractor 0x01 Bit 0 (LSB): Optional child present

bit trailer 0x02 Bit 1: Optional child present

bit train 0x04 Bit 2: Optional child present

201 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit offsetDistance 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Kind* Structure

zoneId

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_ComputedSegmentPresenceType

*Type* sint16

offsetDistance

offsetPosition

presence

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91158]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Description* Namespace: IVI

*Elements*

laneNumber

laneWidth

*Type* V2xFac\_ZidType

*Type* V2xFac\_LanePositionType

*Type* V2xFac\_LaneWidthType

*Type* V2xFac\_DeltaReferencePositionType

*Type* V2xFac\_ComputedSegmentPresenceType

*Elements*

202 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Available via* V2xFac.h

**[SWS\_V2xFac\_91159]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91160]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_DeltaPositionType

deltaLatitude

deltaLongitude

*Name* V2xFac\_DirectionType

*Description* Namespace: IVI

*Name* V2xFac\_DistanceType

*Variation* --

*Kind* Structure

**[SWS\_V2xFac\_91161]**⌈

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Type* V2xFac\_DeltaLatitudeType

*Type* V2xFac\_DeltaLongitudeType

0..3 -- --

sameDirection 0 --

oppositeDirection 1 --

bothDirections 2 --

valueNotUsed 3 --

⌋()

*Elements*

⌋()

*Range*

⌋()

203 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..3 -- --

unexperiencedDrivers 0 --

experiencedDrivers 1 --

rfu1 2 --

*Elements*

⌋()

*Elements*

⌋()

*Range*

value

unit

*Name* V2xFac\_DistanceOrDurationType

value

unit

*Name* V2xFac\_DriverCharacteristicsType

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91162]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91163]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Type* uint16

*Type* V2xFac\_RSCUnitType

*Comment* --

*Comment* --

*Type* uint16

*Type* V2xFac\_RSCUnitType

*Comment* --

*Comment* --

rfu2 3 --

0..15 -- --

ammunition 0 --

chemicals 1 --

empty 2 --

fuel 3 --

glass 4 --

dangerous 5 --

liquid 6 --

livestock 7 --

dangerousForPeople 8 --

dangerousForTheEnvironment 9 --

dangerousForWater 10 --

perishableProducts 11 --

pharmaceutical 12 --

vehicles 13 --

*Description* Namespace: IVI

*Name* V2xFac\_GoodsTypeType

*Variation* --

**[SWS\_V2xFac\_91164]**⌈

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_ISO14823AttributesType

*Variation* --

**[SWS\_V2xFac\_91165]**⌈

*Kind* Structure

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Available via* V2xFac.h

204 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

205 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Elements*

⌋()

*Elements*

count

values

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91166]**⌈

*Kind* Structure

*Type* uint8

*Type* Array of V2xFac\_ISO14823Attributes38Type

*Comment* --

*Size* 8

*Comment* --

*Name* V2xFac\_ISO14823Attributes38Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* V2xFac\_DTMType

*Type* V2xFac\_EDTType

*Type* V2xFac\_DFLType

*Type* V2xFac\_VEDType

*Type* V2xFac\_SPEType

*Type* V2xFac\_ROIType

dtm

edt

illl

ved

spe

roi

206 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_ISO14823Attributes38ChoiceType

*Type* V2xFac\_DBVType

*Type* V2xFac\_DDDType

*Type* V2xFac\_ISO14823Attributes38ChoiceType

V2XFAC\_ISO14823ATTRIBUTES38\_DTM 0x01 --

V2XFAC\_ISO14823ATTRIBUTES38\_EDT 0x02 --

V2XFAC\_ISO14823ATTRIBUTES38\_ILLL 0x03 --

V2XFAC\_ISO14823ATTRIBUTES38\_VED 0x04 --

V2XFAC\_ISO14823ATTRIBUTES38\_SPE 0x05 --

V2XFAC\_ISO14823ATTRIBUTES38\_ROI 0x06 --

V2XFAC\_ISO14823ATTRIBUTES38\_DBV 0x07 --

V2XFAC\_ISO14823ATTRIBUTES38\_DDD 0x08 --

dbv

ddd

choice

*Description* Namespace: IVI

*Variation* --

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: IVI

*Name* V2xFac\_ISO14823CodeType

*Variation* --

**[SWS\_V2xFac\_91168]**⌈

*Available via* V2xFac.h

**[SWS\_V2xFac\_91167]**⌈

207 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Structure

pictogramCode

attributes

presence

*Name* V2xFac\_pictogramCode39Type

countryCode

*Comment* --

serviceCategoryCode

*Comment* --

*Comment* --

pictogramCategoryCode

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91169]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91170]**⌈

*Available via* V2xFac.h

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Type* V2xFac\_pictogramCode39Type

*Type* V2xFac\_ISO14823AttributesType

*Type* V2xFac\_ISO14823CodePresenceType

*Type* V2xFac\_countryCode40Type

*Type* V2xFac\_serviceCategoryCode41Type

*Type* V2xFac\_pictogramCategoryCode45Type

*Elements*

⌋()

*Elements*

⌋()

208 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

dangerWarning 0 --

regulatory 1 --

*Name* V2xFac\_countryCode40Type

*Size* --

*Variation* --

**[SWS\_V2xFac\_91171]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Description* Namespace: IVI

*Name* V2xFac\_serviceCategoryCode41Type

trafficSignPictogram

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_trafficSignPictogram42Type

choice

*Description* Namespace: IVI

*Kind* Enumeration

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91172]**⌈

publicFacilitiesPictogram

ambientOrRoadConditionPictogram

*Kind* Array *Element type* uint8

*Type* V2xFac\_trafficSignPictogram42Type

*Type* V2xFac\_publicFacilitiesPictogram43Type

*Type* V2xFac\_ambientOrRoadConditionPictogram44Type

*Type* V2xFac\_serviceCategoryCode41ChoiceType

informative 2 --

ambientCondition 0 --

roadCondition 1 --

V2XFAC\_SERVICECATEGORYCODE41\_TRAFFIC\_SIGN\_PICTOGRAM 0x01 --

PICTOGRAM 0x02 --

CONDITION\_PICTOGRAM 0x03 --

*Description* Namespace: IVI

*Name* V2xFac\_publicFacilitiesPictogram43Type

*Name* V2xFac\_ambientOrRoadConditionPictogram44Type

*Range* publicFacilities 0 --

*Variation* --

**[SWS\_V2xFac\_91173]**⌈

*Variation* --

**[SWS\_V2xFac\_91174]**⌈

*Variation* --

**[SWS\_V2xFac\_91175]**⌈

*Kind* Enumeration

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: IVI

*Name* V2xFac\_serviceCategoryCode41ChoiceType

⌋()

⌋()

*Range*

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: IVI

209 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_SERVICECATEGORYCODE41\_PUBLIC\_FACILITIES\_

V2XFAC\_SERVICECATEGORYCODE41\_AMBIENT\_OR\_ROAD\_

210 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 1..32767 -- --

*Available* 

*Elements*

⌋()

*Elements*

⌋()

⌋()

*via* V2xFac.h

**[SWS\_V2xFac\_91176]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91177]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91178]**⌈

*Kind* Type

*Derived from* uint16

*Description* Namespace: IVI

*Available via* V2xFac.h

*Description* Namespace: IVI

*Name* V2xFac\_pictogramCategoryCode45Type

serialNumber

*Type* uint8

*Type* uint8

*Comment* --

*Kind Name Mask Description*

bit attributes 0x01 Bit 0 (LSB): Optional child present

*Comment* --

nature

*Name* V2xFac\_ISO14823CodePresenceType

*Name* V2xFac\_IviIdentificationNumberType

0..3 -- --

safety 0 --

environmental 1 --

trafficOptimisation 2 --

0..7 -- --

new 0 --

update 1 --

cancellation 2 --

negation 3 --

211 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_91179]**⌈

⌋()

*Range*

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91180]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_IviStatusType

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91181]**⌈

*Kind* Type

*Available via* V2xFac.h

*Name* V2xFac\_IviTypeType

*Name* V2xFac\_IviPurposeType

0..7 -- --

immediateDangerWarningMessages 0 --

regulatoryMessages 1 --

trafficRelatedInformationMessages 2 --

pollutionMessages 3 --

notTrafficRelatedInformationMessages 4 --

212 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_CompleteVehicleCharacteristicsType

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_LaneInformationType

laneNumber

direction

validity

laneType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

laneTypeQualifier

*Comment* --

laneStatus

*Type* V2xFac\_LanePositionType

*Type* V2xFac\_DirectionType

*Type* V2xFac\_DTMType

*Type* V2xFac\_LaneTypeType

*Type* V2xFac\_LaneStatusType

*Variation* --

**[SWS\_V2xFac\_91182]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Range*

⌋()

*Elements*

213 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..7 -- --

open 0 --

closed 1 --

mergeR 2 --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_LaneInformationPresenceType

*Name* V2xFac\_LaneStatusType

*Type* V2xFac\_LaneWidthType

*Type* V2xFac\_LaneInformationPresenceType

*Kind Name Mask Description*

bit validity 0x01 Bit 0 (LSB): Optional child present

bit laneTypeQualifier 0x02 Bit 1: Optional child present

bit laneWidth 0x04 Bit 2: Optional child present

laneWidth

presence

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91183]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91184]**⌈

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

*Elements*

⌋()

*Range*

mergeL 3 --

mergeLR 4 --

provisionallyOpen 5 --

diverging 6 --

0..31 -- --

traffic 0 --

through 1 --

reversible 2 --

acceleration 3 --

deceleration 4 --

leftHandTurning 5 --

rightHandTurning 6 --

dedicatedVehicle 7 --

bus 8 --

taxi 9 --

hov 10 --

hot 11 --

pedestrian 12 --

bikeLane 13 --

median 14 --

striping 15 --

trackedVehicle 16 --

parking 17 --

*Description* Namespace: IVI

*Name* V2xFac\_LaneTypeType

*Variation* --

**[SWS\_V2xFac\_91185]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

214 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

emergency 18 --

verge 19 --

*Description* Namespace: IVI

*Name* V2xFac\_LaneWidthType

*Range* 0..1023 -- --

*Variation* --

**[SWS\_V2xFac\_91186]**⌈

**[SWS\_V2xFac\_91187]**⌈

*Kind* Structure

⌋()

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Available via* V2xFac.h

*Description* Namespace: IVI

*Name* V2xFac\_LayoutComponentType

height

width

x

y

layoutComponentId

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

*Comment* --

*Comment* --

*Comment* --

*Comment* --

215 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

216 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_SpecialTransportTypeType

*Type* V2xFac\_DangerousGoodsBasicType

*Type* V2xFac\_GoodsTypeType

*Type* uint8

*Type* V2xFac\_textScripting53Type

0..1 -- --

horizontal 0 --

vertical 1 --

*Comment* --

*Comment* --

textScripting

*Name* V2xFac\_textScripting53Type

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91188]**⌈

⌋()

*Range*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91189]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Name* V2xFac\_LoadTypeType

goodsType

*Comment* --

dangerousGoodsType

*Comment* --

specialTransportType

*Description* Namespace: IVI

217 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

*Description* Namespace: IVI

*Name* V2xFac\_PolygonalLineType

deltaPositions

*Comment* --

*Comment* --

absolutePositions

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_deltaPositions54Type

choice

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91191]**⌈

*Kind* Structure

*Elements* count

absolutePositionsWithAltitude

deltaPositionsWithAltitude

*Type* V2xFac\_deltaPositions54Type

*Type* V2xFac\_deltaPositionsWithAltitude55Type

*Type* V2xFac\_absolutePositionsWithAltitude57Type

*Type* V2xFac\_absolutePositions56Type

*Type* V2xFac\_PolygonalLineChoiceType

*Variation* --

**[SWS\_V2xFac\_91190]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

218 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* uint8

*Type* Array of V2xFac\_DeltaPositionType

*Type* Array of V2xFac\_DeltaReferencePositionType

*Comment* --

*Size* 32

*Comment* --

*Name* V2xFac\_deltaPositionsWithAltitude55Type

*Type* uint8

*Comment* --

*Size* 32

*Comment* --

*Name* V2xFac\_absolutePositions56Type

*Type* uint8

*Comment* --

count

values

count

values

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91193]**⌈

*Kind* Structure

values

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91192]**⌈

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Type* Array of V2xFac\_AbsolutePositionType

*Type* Array of V2xFac\_AbsolutePositionWAltitudeType

V2XFAC\_POLYGONALLINE\_DELTA\_POSITIONS 0x01 --

V2XFAC\_POLYGONALLINE\_DELTA\_POSITIONS\_WITH\_ALTITUDE 0x02 --

V2XFAC\_POLYGONALLINE\_ABSOLUTE\_POSITIONS 0x03 --

ALTITUDE 0x04 --

*Size* 8

*Comment* --

*Name* V2xFac\_absolutePositionsWithAltitude57Type

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

*Name* V2xFac\_PolygonalLineChoiceType

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91194]**⌈

*Kind* Structure

count

values

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91195]**⌈

*Kind* Enumeration

*Description* Namespace: IVI

*Variation* --

*Available* V2xFac.h

⌋()

*Elements*

⌋()

*Range*

*Available via* V2xFac.h

219 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_POLYGONALLINE\_ABSOLUTE\_POSITIONS\_WITH\_

220 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_AnyCatalogueType

*via*

⌋()

*Elements*

⌋()

*Elements*

**[SWS\_V2xFac\_91196]**⌈

*Name* V2xFac\_RSCodeType

layoutComponentId

code

viennaConvention

iso14823

itisCodes

anyCatalogue

choice

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint16

*Type* uint8

*Type* V2xFac\_code59Type

*Comment* --

*Comment* --

*Type* V2xFac\_VcCodeType

*Type* V2xFac\_ISO14823CodeType

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_code59Type

*Variation* --

**[SWS\_V2xFac\_91197]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* V2xFac\_code59ChoiceType

V2XFAC\_CODE59\_VIENNA\_CONVENTION 0x01 --

V2XFAC\_CODE59\_ISO14823 0x02 --

V2XFAC\_CODE59\_ITIS\_CODES 0x03 --

V2XFAC\_CODE59\_ANY\_CATALOGUE 0x04 --

0..15 -- --

kmperh 0 --

milesperh 1 --

kilometre 2 --

meter 3 --

decimetre 4 --

centimetre 5 --

mile 6 --

yard 7 --

foot 8 --

*Comment* --

*Description* Namespace: IVI

*Name* V2xFac\_code59ChoiceType

*Name* V2xFac\_RSCUnitType

*Variation* --

**[SWS\_V2xFac\_91198]**⌈

⌋()

*Range*

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: IVI

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91199]**⌈

221 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

minutesOfTime 9 --

tonnes 10 --

hundredkg 11 --

pound 12 --

rateOfIncline 13 --

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91200]**⌈

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Name* V2xFac\_SegmentType

line

laneWidth

presence

*Description* Namespace: IVI

*Name* V2xFac\_SegmentPresenceType

*Variation* --

**[SWS\_V2xFac\_91201]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

222 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit laneWidth 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Type* V2xFac\_PolygonalLineType

*Type* V2xFac\_LaneWidthType

*Type* V2xFac\_SegmentPresenceType

223 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: IVI

*Name* V2xFac\_TextType

layoutComponentId

language

textContent

presence

*Name* V2xFac\_language62Type

*Description* Namespace: IVI

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91203]**⌈

*Available via* V2xFac.h

*Type* uint8

*Type* V2xFac\_language62Type

*Type* V2xFac\_StringType

*Type* V2xFac\_TextPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Kind* Structure

*Variation* --

⌋()

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91202]**⌈

**[SWS\_V2xFac\_91204]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91205]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Elements*

⌋()

*Elements*

*Name* V2xFac\_TextPresenceType

*Name* V2xFac\_TextCopy63Type

layoutComponentId

language

textContent

language

textContent

*Type* uint8

*Type* V2xFac\_language62Type

*Comment* --

*Comment* --

*Type* uint8

*Type* uint8

*Comment* --

*Comment* --

*Comment* --

*Comment* --

layoutComponentId

*Kind Name Mask Description*

bit layoutComponentId 0x01 Bit 0 (LSB): Optional child present

224 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_StringType

*Type* V2xFac\_language62Type

225 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_TractorCharacteristicsPresenceType

presence

*Description* Namespace: IVI

*Name* V2xFac\_TractorCharacteristicsType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

notEqualTo

ranges

presence

*Description* Namespace: IVI

*Name* V2xFac\_equalTo65Type

count

*Type* uint8

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91207]**⌈

*Kind* Structure

equalTo

*Variation* --

**[SWS\_V2xFac\_91206]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Comment* --

*Type* V2xFac\_equalTo65Type

*Type* V2xFac\_notEqualTo66Type

*Type* V2xFac\_ranges67Type

*Type* V2xFac\_TextPresenceType

226 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_VehicleCharacteristicsRangesType

*Comment* --

*Size* 4

*Comment* --

*Name* V2xFac\_notEqualTo66Type

count

values

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91209]**⌈

*Kind* Structure

*Name* V2xFac\_ranges67Type

count

values

*Type* uint8

*Comment* --

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

*Type* Array of V2xFac\_VehicleCharacteristicsFixValuesType

*Type* Array of V2xFac\_VehicleCharacteristicsFixValuesType

values

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91208]**⌈

*Kind* Structure

227 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Size* 4

*Comment* --

*Name* V2xFac\_TractorCharacteristicsPresenceType

*Kind Name Mask Description*

*Type* V2xFac\_equalTo68Type

*Type* V2xFac\_notEqualTo69Type

*Type* V2xFac\_ranges70Type

bit equalTo 0x01 Bit 0 (LSB): Optional child present

bit notEqualTo 0x02 Bit 1: Optional child present

bit ranges 0x04 Bit 2: Optional child present

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91210]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91211]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_TrailerCharacteristicsType

*Comment* --

*Comment* --

*Comment* --

notEqualTo

ranges

presence

equalTo

*Elements*

⌋()

*Elements*

*Type* V2xFac\_TrailerCharacteristicsPresenceType

*Type* Array of V2xFac\_VehicleCharacteristicsFixValuesCopy74Type

*Comment* --

*Description* Namespace: IVI

*Name* V2xFac\_equalTo68Type

count

values

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91213]**⌈

*Kind* Structure

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

*Name* V2xFac\_notEqualTo69Type

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

count

values

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91212]**⌈

*Kind* Structure

228 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_VehicleCharacteristicsFixValuesCopy75Type

229 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit equalTo 0x01 Bit 0 (LSB): Optional child present

bit notEqualTo 0x02 Bit 1: Optional child present

bit ranges 0x04 Bit 2: Optional child present

*Type* Array of V2xFac\_VehicleCharacteristicsRangesCopy78Type

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91214]**⌈

*Kind* Structure

*Name* V2xFac\_ranges70Type

count

values

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91215]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91216]**⌈

*Description* Namespace: IVI

*Name* V2xFac\_TrainCharacteristicsType

*Elements*

⌋()

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

*Name* V2xFac\_TrailerCharacteristicsPresenceType

230 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Structure

equalTo

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_VcClassType

*Description* Namespace: IVI

*Kind* Type

*Derived from* uint8

notEqualTo

ranges

presence

*Description* Namespace: IVI

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91217]**⌈

*Type* V2xFac\_equalTo65Type

*Type* V2xFac\_notEqualTo66Type

*Type* V2xFac\_ranges67Type

*Type* V2xFac\_TractorCharacteristicsPresenceType

0..7 -- --

classA 0 --

classB 1 --

classC 2 --

classD 3 --

classE 4 --

classF 5 --

classG 6 --

classH 7 --

*Elements*

231 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_91218]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Name* V2xFac\_VcCodeType

roadSignClass

roadSignCode

vcOption

validity

value

unit

presence

*Description* Namespace: IVI

*Variation* --

⌋()

*Available via* V2xFac.h

*Comment* --

*Type* uint8

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint16

*Type* V2xFac\_VcClassType

*Type* V2xFac\_VcOptionType

*Type* V2xFac\_validity72Type

*Type* V2xFac\_RSCUnitType

*Type* V2xFac\_VcCodePresenceType

**[SWS\_V2xFac\_91219]**⌈

*Elements*

⌋()

*Elements*

⌋()

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_VcCodePresenceType

*Name* V2xFac\_VcOptionType

*Variation* --

**[SWS\_V2xFac\_91220]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91221]**⌈

*Available via* V2xFac.h

*Description* Namespace: IVI

*Kind* Type

*Derived from* uint8

*Name* V2xFac\_validity72Type

count

values

*Type* uint8

*Type* Array of V2xFac\_DTMType

*Comment* --

*Size* 8

*Comment* --

*Kind Name Mask Description*

bit validity 0x01 Bit 0 (LSB): Optional child present

bit value 0x02 Bit 1: Optional child present

bit unit 0x04 Bit 2: Optional child present

232 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..7 -- --

none 0 --

a 1 --

b 2 --

c 3 --

d 4 --

e 5 --

f 6 --

g 7 --

*Description* Namespace: IVI

*Name* V2xFac\_VehicleCharacteristicsFixValuesType

*Type* V2xFac\_StationTypeType

*Type* V2xFac\_EuVehicleCategoryCodeType

*Type* V2xFac\_Iso3833VehicleTypeType

*Type* V2xFac\_EnvironmentalCharacteristicsType

*Type* V2xFac\_EngineCharacteristicsType

simpleVehicleType

*Comment* --

*Comment* --

*Comment* --

euroAndCo2value

*Comment* --

*Comment* --

loadType

engineCharacteristics

iso3833VehicleType

euVehicleCategoryCode

*Variation* --

**[SWS\_V2xFac\_91222]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

233 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

234 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Name* V2xFac\_VehicleCharacteristicsFixValuesCopy74Type

*Type* V2xFac\_LoadTypeType

*Type* V2xFac\_VehicleRoleType

*Type* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_SIMPLE\_

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_EU\_VEHICLE\_

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_EURO\_AND\_

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_ENGINE\_

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_ISO3833VEHICLE\_

VEHICLE\_TYPE 0x01 --

CATEGORY\_CODE 0x02 --

TYPE 0x03 --

CO2VALUE 0x04 --

CHARACTERISTICS 0x05 --

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_LOAD\_TYPE 0x06 --

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_USAGE 0x07 --

usage

choice

*Description* Namespace: IVI

*Variation* --

⌋()

*Range*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91223]**⌈

*Kind* Enumeration

*Description* Namespace: IVI

*Variation* --

*via* V2xFac.h

**[SWS\_V2xFac\_91224]**⌈

*Available* 

⌋()

235 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_EnvironmentalCharacteristicsType

*Kind* Structure

simpleVehicleType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

simpleVehicleType

*Comment* --

*Comment* --

*Comment* --

euroAndCo2value

*Comment* --

iso3833VehicleType

euVehicleCategoryCode

loadType

usage

choice

iso3833VehicleType

euVehicleCategoryCode

*Type* V2xFac\_StationTypeType

*Type* V2xFac\_EuVehicleCategoryCodeType

*Type* V2xFac\_Iso3833VehicleTypeType

*Type* V2xFac\_LoadTypeType

*Type* V2xFac\_VehicleRoleType

*Type* V2xFac\_StationTypeType

*Type* V2xFac\_EuVehicleCategoryCodeType

*Type* V2xFac\_Iso3833VehicleTypeType

*Type* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

*Elements*

236 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

engineCharacteristics

*Comment* --

*Comment* --

*Comment* --

*Comment* --

simpleVehicleType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

loadType

iso3833VehicleType

euVehicleCategoryCode

loadType

usage

choice

*Description* Namespace: IVI

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91225]**⌈

*Kind* Structure

*Type* V2xFac\_EngineCharacteristicsType

*Type* V2xFac\_LoadTypeType

*Type* V2xFac\_VehicleRoleType

*Name* V2xFac\_VehicleCharacteristicsFixValuesCopy75Type

*Type* V2xFac\_StationTypeType

*Type* V2xFac\_EuVehicleCategoryCodeType

*Type* V2xFac\_Iso3833VehicleTypeType

*Type* V2xFac\_LoadTypeType

*Type* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

237 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

usage

choice

*Comment* --

*Comment* --

simpleVehicleType

*Comment* --

*Comment* --

*Comment* --

euroAndCo2value

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

loadType

usage

choice

*Description* Namespace: IVI

engineCharacteristics

iso3833VehicleType

euVehicleCategoryCode

*Type* V2xFac\_VehicleRoleType

*Type* V2xFac\_StationTypeType

*Type* V2xFac\_EuVehicleCategoryCodeType

*Type* V2xFac\_Iso3833VehicleTypeType

*Type* V2xFac\_EnvironmentalCharacteristicsType

*Type* V2xFac\_EngineCharacteristicsType

*Type* V2xFac\_LoadTypeType

*Type* V2xFac\_VehicleRoleType

*Type* V2xFac\_VehicleCharacteristicsFixValuesChoiceType

238 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_AxleWeightLimitsType

*Type* V2xFac\_VehicleDimensionsType

*Type* V2xFac\_VehicleWeightLimitsType

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91226]**⌈

*Kind* Structure

*Name* V2xFac\_VehicleCharacteristicsRangesType

comparisonOperator

*Comment* --

*Comment* --

limits

*Description* Namespace: IVI

*Name* V2xFac\_limits76Type

numberOfAxles

*Type* uint8

*Comment* --

vehicleDimensions

*Comment* --

vehicleWeightLimits

*Comment* --

*Comment* --

axleWeightLimits

*Variation* --

**[SWS\_V2xFac\_91227]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Type* V2xFac\_ComparisonOperatorType

*Type* V2xFac\_limits76Type

239 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_LIMITS76\_NUMBER\_OF\_AXLES 0x01 --

V2XFAC\_LIMITS76\_VEHICLE\_DIMENSIONS 0x02 --

V2XFAC\_LIMITS76\_VEHICLE\_WEIGHT\_LIMITS 0x03 --

V2XFAC\_LIMITS76\_AXLE\_WEIGHT\_LIMITS 0x04 --

V2XFAC\_LIMITS76\_PASSENGER\_CAPACITY 0x05 --

V2XFAC\_LIMITS76\_EXHAUST\_EMISSION\_VALUES 0x06 --

V2XFAC\_LIMITS76\_DIESEL\_EMISSION\_VALUES 0x07 --

V2XFAC\_LIMITS76\_SOUND\_LEVEL 0x08 --

passengerCapacity

*Comment* --

*Comment* --

dieselEmissionValues

*Comment* --

*Comment* --

*Comment* --

soundLevel

choice

*Description* Namespace: IVI

*Name* V2xFac\_limits76ChoiceType

*Variation* --

**[SWS\_V2xFac\_91228]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: IVI

exhaustEmissionValues

*Type* V2xFac\_PassengerCapacityType

*Type* V2xFac\_ExhaustEmissionValuesType

*Type* V2xFac\_DieselEmissionValuesType

*Type* V2xFac\_SoundLevelType

*Type* V2xFac\_limits76ChoiceType

240 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RSCUnitType

*Type* uint16

*Comment* --

*Comment* --

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91229]**⌈

*Kind* Structure

*Name* V2xFac\_VehicleCharacteristicsRangesCopy78Type

*Type* V2xFac\_ComparisonOperatorType

*Type* V2xFac\_ComparisonOperatorType

*Type* V2xFac\_limits76Type

*Type* V2xFac\_limits76Type

comparisonOperator

*Comment* --

*Comment* --

comparisonOperator

*Comment* --

*Comment* --

value

unit

limits

limits

*Name* V2xFac\_WeightType

*Description* Namespace: IVI

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91230]**⌈

*Available via* V2xFac.h

241 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: IVI

*Name* V2xFac\_ZidType

*Description* Namespace: IVI

*Range* 1..32 -- --

*Type* V2xFac\_SegmentType

*Type* V2xFac\_PolygonalLineType

*Type* V2xFac\_ComputedSegmentType

*Type* V2xFac\_ZoneChoiceType

*Kind* Type

*Derived from* uint8

*Variation* --

*Name* V2xFac\_ZoneType

*Available via* V2xFac.h

segment

area

choice

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Comment* --

computedSegment

*Variation* --

**[SWS\_V2xFac\_91231]**⌈

**[SWS\_V2xFac\_91232]**⌈

*Kind* Structure

⌋()

⌋()

*Elements*

*Available via* V2xFac.h

V2XFAC\_ZONE\_SEGMENT 0x01 --

V2XFAC\_ZONE\_AREA 0x02 --

V2XFAC\_ZONE\_COMPUTED\_SEGMENT 0x03 --

242 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_HoursMinutesType

*Type* V2xFac\_year80Type

*Type* V2xFac\_PMDType

*Type* V2xFac\_month\_day83Type

*Type* V2xFac\_hourMinutes84Type

*Type* V2xFac\_DayOfWeekType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

hourMinutes

dayOfWeek

period

⌋()

*Range*

⌋()

*Elements*

**[SWS\_V2xFac\_91233]**⌈

*Kind* Enumeration

*Description* Namespace: IVI

*Name* V2xFac\_DTMType

year

pmd

month\_day

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91234]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_ZoneChoiceType

243 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_MonthDayType

*Type* V2xFac\_MonthDayType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

syr

eyr

*Type* V2xFac\_DTMPresenceType

*Type* uint16

*Type* uint16

*Comment* --

*Comment* --

presence

*Name* V2xFac\_year80Type

*Description* Namespace: IVI

*Name* V2xFac\_month\_day83Type

smd

emd

*Variation* --

*Kind* Structure

*Description* Namespace: IVI

**[SWS\_V2xFac\_91236]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91235]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

244 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_91237]**⌈

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_DTMPresenceType

*Variation* --

**[SWS\_V2xFac\_91238]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91239]**⌈

*Elements*

⌋()

*Available via* V2xFac.h

*Description* Namespace: IVI

*Name* V2xFac\_MonthDayType

*Kind* Structure

*Name* V2xFac\_hourMinutes84Type

shm

ehm

*Comment* --

*Comment* --

*Kind Name Mask Description*

bit hourMinutes 0x01 Bit 0 (LSB): Optional child present

bit dayOfWeek 0x02 Bit 1: Optional child present

bit period 0x04 Bit 2: Optional child present

*Type* V2xFac\_HoursMinutesType

*Type* V2xFac\_HoursMinutesType

*Type* uint8

*Type* uint8

*Comment* --

*Kind Name Mask Description*

*Type* uint8

*Type* uint8

*Comment* --

bit national\_holiday 0x01 --

bit even\_days 0x02 --

bit odd\_days 0x04 --

bit market\_day 0x08 --

*Comment* --

245 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Elements*

⌋()

*Elements*

⌋()

*Elements*

month

day

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91240]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available via* V2xFac.h

*Name* V2xFac\_PMDType

*Description* Namespace: IVI

*Kind* Structure

*Name* V2xFac\_HoursMinutesType

hours

mins

*Variation* --

**[SWS\_V2xFac\_91241]**⌈

*Available via* V2xFac.h

*Comment* --

*Kind Name Mask Description*

bit unused 0x01 --

bit monday 0x02 --

bit tuesday 0x04 --

bit wednesday 0x08 --

bit thursday 0x10 --

bit friday 0x20 --

bit saturday 0x40 --

bit sunday 0x80 --

*Description* Namespace: IVI

*Name* V2xFac\_DayOfWeekType

*Variation* --

**[SWS\_V2xFac\_91242]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_EDTType

year

month\_day

*Variation* --

**[SWS\_V2xFac\_91243]**⌈

*Available via* V2xFac.h

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

246 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_month\_day83Type

*Type* V2xFac\_year80Type

*Comment* --

*Comment* --

247 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

pmd

*Type* V2xFac\_PMDType

*Type* V2xFac\_hourMinutes84Type

*Type* V2xFac\_DayOfWeekType

*Type* V2xFac\_HoursMinutesType

*Type* V2xFac\_DTMPresenceType

1..8 -- --

sDL 1 --

sLT 2 --

sRT 3 --

lTO 4 --

rTO 5 --

cLL 6 --

eRI 7 --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

hourMinutes

dayOfWeek

period

presence

*Name* V2xFac\_DFLType

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91244]**⌈

⌋()

*Range*

*Available via* V2xFac.h

oVL 8 --

*Description* Namespace: IVI

*Variation* --

*Name* V2xFac\_VEDType

*Kind* Structure

**[SWS\_V2xFac\_91245]**⌈

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

hei

wid

vln

wei

presence

*Description* Namespace: IVI

*Name* V2xFac\_VEDPresenceType

*Variation* --

**[SWS\_V2xFac\_91246]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available via* V2xFac.h

*Type* V2xFac\_DistanceType

*Type* V2xFac\_DistanceType

*Type* V2xFac\_DistanceType

*Type* V2xFac\_WeightType

*Type* V2xFac\_VEDPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

248 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

249 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit hei 0x01 Bit 0 (LSB): Optional child present

bit wid 0x02 Bit 1: Optional child present

bit vln 0x04 Bit 2: Optional child present

bit wei 0x08 Bit 3: Optional child present

*Elements*

⌋()

*Elements*

⌋()

*Description* Namespace: IVI

*Name* V2xFac\_SPEType

spm

mns

unit

presence

*Description* Namespace: IVI

*Name* V2xFac\_SPEPresenceType

*Variation* --

**[SWS\_V2xFac\_91248]**⌈

*Kind* Bitfield

*Available via* V2xFac.h

*Type* uint8

*Type* uint8

*Type* V2xFac\_RSCUnitType

*Type* V2xFac\_SPEPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Kind* Structure

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91247]**⌈

250 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91249]**⌈

**[SWS\_V2xFac\_91250]**⌈

*Description* Namespace: IVI

*Name* V2xFac\_ROIType

*Description* Namespace: IVI

value

unit

*Kind* Type

*Derived from* uint8

*Variation* --

*Name* V2xFac\_DBVType

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91251]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Available via* V2xFac.h

*Kind Name Mask Description*

*Range* 1..32 -- --

*Type* uint16

*Type* V2xFac\_RSCUnitType

*Comment* --

*Comment* --

bit spm 0x01 Bit 0 (LSB): Optional child present

bit mns 0x02 Bit 1: Optional child present

*Elements*

⌋()

⌋()

*Elements*

⌋()

251 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_DDD\_IOType

*Name* V2xFac\_DDDType

dcj

der

tpl

ioList

presence

*Description* Namespace: IVI

*Name* V2xFac\_ioList94Type

count

values

*Variation* --

**[SWS\_V2xFac\_91252]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* uint8

*Type* uint8

*Type* uint8

*Type* V2xFac\_ioList94Type

*Type* V2xFac\_DDDPresenceType

*Comment* --

*Comment* --

*Comment* --

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

*Comment* --

*Comment* --

*Kind* Structure

*Elements*

⌋()

*Elements*

252 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: IVI

*Name* V2xFac\_DDDPresenceType

*Kind Name Mask Description*

bit dcj 0x01 Bit 0 (LSB): Optional child present

bit der 0x02 Bit 1: Optional child present

bit tpl 0x04 Bit 2: Optional child present

*Variation* --

**[SWS\_V2xFac\_91253]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91254]**⌈

*Kind* Structure

*Description* Namespace: IVI

*Name* V2xFac\_DDD\_IOType

drn

dp

dr

rne

*Type* uint8

*Type* V2xFac\_dp96Type

*Type* V2xFac\_dr97Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint16

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

253 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_DestinationPlaceType

stnId

stnText

dcp

ddp

presence

*Description* Namespace: IVI

*Name* V2xFac\_dp96Type

*Description* Namespace: IVI

*Variation* --

count

values

*Type* uint8

*Comment* --

*Size* 4

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91255]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Type* uint16

*Type* V2xFac\_StringType

*Type* V2xFac\_DistanceOrDurationType

*Type* V2xFac\_DistanceOrDurationType

*Type* V2xFac\_DDD\_IOPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

254 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit dp 0x01 Bit 0 (LSB): Optional child present

bit dr 0x02 Bit 1: Optional child present

bit rne 0x04 Bit 2: Optional child present

bit stnId 0x08 Bit 3: Optional child present

bit stnText 0x10 Bit 4: Optional child present

bit dcp 0x20 Bit 5: Optional child present

bit ddp 0x40 Bit 6: Optional child present

*Available via* V2xFac.h

*Kind* Structure

*Name* V2xFac\_dr97Type

*Description* Namespace: IVI

*Variation* --

**[SWS\_V2xFac\_91257]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: IVI

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

count

values

*Name* V2xFac\_DDD\_IOPresenceType

*Type* uint8

*Type* Array of V2xFac\_DestinationRoadType

*Comment* --

*Size* 4

*Comment* --

**[SWS\_V2xFac\_91256]**⌈

⌋()

*Elements*

⌋()

*Elements*

255 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Array *Element type* --

⌋()

*Elements*

**[SWS\_V2xFac\_91258]**⌈

*Kind* Structure

*Name* V2xFac\_DestinationPlaceType

depType

depRSCode

depBlob

plnId

plnText

presence

*Description* Namespace: IVI

*Size* --

*Variation* --

**[SWS\_V2xFac\_91259]**⌈

⌋()

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_depBlob100Type

*Description* Namespace: IVI

*Type* uint16

*Type* V2xFac\_DDD\_DEPType

*Type* V2xFac\_ISO14823CodeType

*Type* V2xFac\_depBlob100Type

*Type* V2xFac\_StringType

*Type* V2xFac\_DestinationPlacePresenceType

256 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_DestinationRoadPresenceType

*Variation* --

**[SWS\_V2xFac\_91260]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: IVI

*Name* V2xFac\_DestinationRoadType

derType

ronId

ronText

presence

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint16

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91261]**⌈

*Kind* Structure

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Name* V2xFac\_DestinationPlacePresenceType

*Kind Name Mask Description*

*Type* V2xFac\_DDD\_DERType

*Type* V2xFac\_StringType

bit depRSCode 0x01 Bit 0 (LSB): Optional child present

bit depBlob 0x02 Bit 1: Optional child present

bit plnId 0x04 Bit 2: Optional child present

bit plnText 0x08 Bit 3: Optional child present

257 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: IVI

*Name* V2xFac\_DestinationRoadPresenceType

*Name* V2xFac\_DDD\_DERType

*Kind Name Mask Description*

bit ronId 0x01 Bit 0 (LSB): Optional child present

0..15 -- --

none 0 --

nationalHighway 1 --

localHighway 2 --

tollExpresswayMotorway 3 --

internationalHighway 4 --

highway 5 --

expressway 6 --

nationalRoad 7 --

regionalProvincialRoad 8 --

localRoad 9 --

motorwayJunction 10 --

bit ronText 0x02 Bit 1: Optional child present

*Variation* --

**[SWS\_V2xFac\_91262]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91263]**⌈

*Description* Namespace: IVI

*Kind* Type

*Derived from* uint8

⌋()

*Elements*

⌋()

*Range*

*Available via* V2xFac.h

diversion 11 --

rfu1 12 --

rfu2 13 --

rfu3 14 --

rfu4 15 --

0..15 -- --

none 0 --

importantArea 1 --

principalArea 2 --

generalArea 3 --

wellKnownPoint 4 --

country 5 --

city 6 --

street 7 --

industrialArea 8 --

historicArea 9 --

touristicArea 10 --

culturalArea 11 --

touristicRoute 12 --

recommendedRoute 13 --

touristicAttraction 14 --

geographicArea 15 --

*Description* Namespace: IVI

*Name* V2xFac\_DDD\_DEPType

*Variation* --

**[SWS\_V2xFac\_91264]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Description* Namespace: IVI

258 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

259 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RestrictionClassListType

*Variation* --

**[SWS\_V2xFac\_91266]**⌈

*Kind* Structure

⌋()

*Elements*

*Available via* V2xFac.h

*Name* V2xFac\_MapemDataType

timeStamp

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

dataParameters

restrictionList

roadSegments

intersections

layerType

layerID

msgIssueRevision

**8.7.3.7 MAPEM and SPATEM specific Implementation DataTypes**

*Type* V2xFac\_MinuteOfTheYearType

*Type* V2xFac\_MsgCountType

*Type* V2xFac\_LayerTypeType

*Type* V2xFac\_LayerIDType

*Type* V2xFac\_IntersectionGeometryListType

*Type* V2xFac\_RoadSegmentListType

*Type* V2xFac\_DataParametersType

260 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_MinuteOfTheYearType

transactionId

presence

*Name* V2xFac\_MapemDataPresenceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91267]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: MAPEM

*Name* V2xFac\_SpatemDataType

timeStamp

*Elements*

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91268]**⌈

*Kind* Structure

⌋()

*Available via* V2xFac.h

*Type* uint32

*Type* V2xFac\_MapemDataPresenceType

*Kind Name Mask Description*

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit layerType 0x02 Bit 1: Optional child present

bit layerID 0x04 Bit 2: Optional child present

bit intersections 0x08 Bit 3: Optional child present

bit roadSegments 0x10 Bit 4: Optional child present

bit dataParameters 0x20 Bit 5: Optional child present

bit restrictionList 0x40 Bit 6: Optional child present

*Comment* --

*Comment* --

261 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit name 0x02 Bit 1: Optional child present

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint32

intersections

transactionId

presence

*Name* V2xFac\_SpatemDataPresenceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91269]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91270]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

*Name* V2xFac\_MapDataType

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_IntersectionStateListType

*Type* V2xFac\_SpatemDataPresenceType

name

262 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Elements*

timeStamp

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

dataParameters

restrictionList

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

roadSegments

intersections

layerType

layerID

msgIssueRevision

*Type* V2xFac\_MinuteOfTheYearType

*Type* V2xFac\_MsgCountType

*Type* V2xFac\_LayerTypeType

*Type* V2xFac\_LayerIDType

*Type* V2xFac\_IntersectionGeometryListType

*Type* V2xFac\_RoadSegmentListType

*Type* V2xFac\_DataParametersType

*Type* V2xFac\_RestrictionClassListType

*Type* V2xFac\_MapDataPresenceType

**[SWS\_V2xFac\_91271]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91272]**⌈

*Kind* Structure

*Name* V2xFac\_MapDataPresenceType

*Description* Namespace: MAPEM

*Name* V2xFac\_SPATType

timeStamp

name

*Comment* --

*Comment* --

*Comment* --

*Comment* --

intersections

presence

*Kind Name Mask Description*

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit layerType 0x02 Bit 1: Optional child present

bit layerID 0x04 Bit 2: Optional child present

bit intersections 0x08 Bit 3: Optional child present

bit roadSegments 0x10 Bit 4: Optional child present

bit dataParameters 0x20 Bit 5: Optional child present

bit restrictionList 0x40 Bit 6: Optional child present

*Type* V2xFac\_MinuteOfTheYearType

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_IntersectionStateListType

263 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_SPATPresenceType

264 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Name* V2xFac\_SPATPresenceType

*Description* Namespace: MAPEM

*Name* V2xFac\_AdvisorySpeedType

type

speed

confidence

distance

class

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Kind Name Mask Description*

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit name 0x02 Bit 1: Optional child present

*Type* V2xFac\_AdvisorySpeedTypeType

*Type* V2xFac\_SpeedAdviceType

*Type* V2xFac\_SpeedConfidenceType

*Type* V2xFac\_ZoneLengthType

*Variation* --

**[SWS\_V2xFac\_91273]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91274]**⌈

*Kind* Structure

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

265 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_AdvisorySpeedType

*Type* V2xFac\_RestrictionClassIDType

*Kind Name Mask Description*

bit speed 0x01 Bit 0 (LSB): Optional child present

bit confidence 0x02 Bit 1: Optional child present

bit distance 0x04 Bit 2: Optional child present

bit class 0x08 Bit 3: Optional child present

*Type* V2xFac\_AdvisorySpeedPresenceType

*Comment* --

*Comment* --

presence

*Name* V2xFac\_AdvisorySpeedPresenceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91275]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91276]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

*Name* V2xFac\_AdvisorySpeedListType

count

values

*Type* uint8

*Comment* --

*Size* 16

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

266 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ComputedLanePresenceType

*Comment* --

*Description* Namespace: MAPEM

*Name* V2xFac\_ComputedLaneType

referenceLaneId

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

offsetXaxis

offsetYaxis

rotateXY

scaleXaxis

scaleYaxis

presence

*Description* Namespace: MAPEM

*Variation* --

*Type* V2xFac\_LaneIDType

*Type* V2xFac\_offsetXaxis106Type

*Type* V2xFac\_offsetYaxis107Type

*Type* V2xFac\_AngleType

*Type* V2xFac\_Scale\_B12Type

*Type* V2xFac\_Scale\_B12Type

*Variation* --

**[SWS\_V2xFac\_91277]**⌈

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

267 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Available via* V2xFac.h

*Kind* Structure

*Name* V2xFac\_offsetXaxis106Type

small

large

choice

*Name* V2xFac\_offsetXaxis106ChoiceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91279]**⌈

*Variation* --

**[SWS\_V2xFac\_91280]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Elements* small

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_offsetYaxis107Type

*Comment* --

*Comment* --

*Comment* --

*Type* V2xFac\_DrivenLineOffsetSmType

*Type* V2xFac\_DrivenLineOffsetLgType

*Type* V2xFac\_offsetXaxis106ChoiceType

V2XFAC\_OFFSETXAXIS106\_SMALL 0x01 --

V2XFAC\_OFFSETXAXIS106\_LARGE 0x02 --

**[SWS\_V2xFac\_91278]**⌈

⌋()

*Elements*

⌋()

*Range*

⌋()

*Type* V2xFac\_DrivenLineOffsetSmType

*Type* V2xFac\_DrivenLineOffsetLgType

*Type* V2xFac\_offsetYaxis107ChoiceType

V2XFAC\_OFFSETYAXIS107\_SMALL 0x01 --

V2XFAC\_OFFSETYAXIS107\_LARGE 0x02 --

*Comment* --

*Comment* --

*Comment* --

large

choice

*Name* V2xFac\_offsetYaxis107ChoiceType

*Name* V2xFac\_ComputedLanePresenceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91281]**⌈

*Variation* --

**[SWS\_V2xFac\_91282]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Description* Namespace: MAPEM

*Elements*

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

268 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit rotateXY 0x01 Bit 0 (LSB): Optional child present

bit scaleXaxis 0x02 Bit 1: Optional child present

bit scaleYaxis 0x04 Bit 2: Optional child present

*Kind Name Mask Description*

269 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit maneuver 0x01 Bit 0 (LSB): Optional child present

*Available via* V2xFac.h

**[SWS\_V2xFac\_91283]**⌈

*Kind* Structure

*Name* V2xFac\_ConnectingLaneType

lane

maneuver

presence

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_ConnectionType

*Variation* --

**[SWS\_V2xFac\_91284]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91285]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_ConnectingLanePresenceType

*Type* V2xFac\_LaneIDType

*Type* V2xFac\_AllowedManeuversType

*Type* V2xFac\_ConnectingLanePresenceType

⌋()

*Elements*

⌋()

*Elements*

⌋()

270 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit remoteIntersection 0x01 Bit 0 (LSB): Optional child present

bit signalGroup 0x02 Bit 1: Optional child present

bit userClass 0x04 Bit 2: Optional child present

bit connectionID 0x08 Bit 3: Optional child present

*Kind Name Mask Description*

*Elements*

connectingLane

*Comment* --

remoteIntersection

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

signalGroup

userClass

connectionID

presence

*Description* Namespace: MAPEM

*Name* V2xFac\_ConnectionPresenceType

*Variation* --

**[SWS\_V2xFac\_91286]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

⌋()

*Available via* V2xFac.h

*Type* V2xFac\_ConnectingLaneType

*Type* V2xFac\_SignalGroupIDType

*Type* V2xFac\_RestrictionClassIDType

*Type* V2xFac\_LaneConnectionIDType

*Type* V2xFac\_ConnectionPresenceType

*Type* V2xFac\_IntersectionReferenceIDType

271 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Name* V2xFac\_ConnectionManeuverAssistType

*Type* V2xFac\_LaneConnectionIDType

*Type* V2xFac\_ZoneLengthType

*Type* V2xFac\_ZoneLengthType

*Type* V2xFac\_WaitOnStoplineType

*Type* V2xFac\_PedestrianBicycleDetectType

*Type* V2xFac\_ConnectionManeuverAssistPresenceType

connectionID

queueLength

*Comment* --

*Comment* --

*Comment* --

*Comment* --

pedBicycleDetect

*Comment* --

*Comment* --

*Name* V2xFac\_ConnectionManeuverAssistPresenceType

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91288]**⌈

waitOnStop

availableStorageLength

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91287]**⌈

*Kind* Structure

272 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_processMethod108Type

*Kind Name Mask Description*

bit queueLength 0x01 Bit 0 (LSB): Optional child present

bit availableStorageLength 0x02 Bit 1: Optional child present

bit waitOnStop 0x04 Bit 2: Optional child present

bit pedBicycleDetect 0x08 Bit 3: Optional child present

*Type* Array of V2xFac\_ConnectionType

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: MAPEM

*Name* V2xFac\_ConnectsToListType

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_DataParametersType

processMethod

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91290]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Type* uint8

*Comment* --

*Size* 16

*Comment* --

*Elements*

⌋()

*Elements*

⌋()

*Elements*

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91289]**⌈

*Kind* Structure

273 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 1..255 -- --

processAgency

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_processMethod108Type

*Name* V2xFac\_processAgency109Type

*Range* 1..255 -- --

geoidUsed

presence

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91291]**⌈

⌋()

⌋()

*Available via* V2xFac.h

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_91292]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* V2xFac\_StringType

*Description* Namespace: MAPEM

*Derived from* V2xFac\_StringType

*Description* Namespace: MAPEM

lastCheckedDate

*Type* V2xFac\_processAgency109Type

*Type* V2xFac\_lastCheckedDate110Type

*Type* V2xFac\_DataParametersPresenceType

*Type* V2xFac\_geoidUsed111Type

274 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_91294]**⌈

*Available via* V2xFac.h

*Kind* Type

*Variation* --

**[SWS\_V2xFac\_91295]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Available via* V2xFac.h

*Description* Namespace: MAPEM

*Derived from* V2xFac\_StringType

*Description* Namespace: MAPEM

**[SWS\_V2xFac\_91293]**⌈

⌋()

⌋()

⌋()

*Available via* V2xFac.h

*Name* V2xFac\_lastCheckedDate110Type

*Name* V2xFac\_geoidUsed111Type

*Derived from* V2xFac\_StringType

*Description* Namespace: MAPEM

*Name* V2xFac\_DataParametersPresenceType

*Range* 1..255 -- --

*Range* 1..255 -- --

*Kind Name Mask Description*

bit processMethod 0x01 Bit 0 (LSB): Optional child present

bit processAgency 0x02 Bit 1: Optional child present

bit lastCheckedDate 0x04 Bit 2: Optional child present

bit geoidUsed 0x08 Bit 3: Optional child present

275 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_ApproachIDType

*Type* V2xFac\_ApproachIDType

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91296]**⌈

*Kind* Structure

*Name* V2xFac\_EnabledLaneListType

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_GenericLaneType

laneID

name

*Comment* --

*Comment* --

*Comment* --

ingressApproach

egressApproach

*Variation* --

**[SWS\_V2xFac\_91297]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Type* uint8

*Type* Array of V2xFac\_LaneIDType

*Comment* --

*Size* 16

*Comment* --

*Type* V2xFac\_LaneIDType

276 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit name 0x01 Bit 0 (LSB): Optional child present

bit ingressApproach 0x02 Bit 1: Optional child present

bit egressApproach 0x04 Bit 2: Optional child present

*Kind Name Mask Description*

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* V2xFac\_LaneAttributesType

*Type* V2xFac\_AllowedManeuversType

*Type* V2xFac\_NodeListXYType

*Type* V2xFac\_ConnectsToListType

*Type* V2xFac\_OverlayLaneListType

*Type* V2xFac\_GenericLanePresenceType

laneAttributes

maneuvers

nodeList

connectsTo

overlays

presence

*Name* V2xFac\_GenericLanePresenceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91298]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

⌋()

*Available via* V2xFac.h

bit maneuvers 0x08 Bit 3: Optional child present

bit connectsTo 0x10 Bit 4: Optional child present

bit overlays 0x20 Bit 5: Optional child present

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_MsgCountType

*Type* V2xFac\_Position3DType

*Type* V2xFac\_LaneWidthType

*Type* V2xFac\_SpeedLimitListType

*Type* V2xFac\_LaneListType

*Type* V2xFac\_IntersectionReferenceIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_IntersectionGeometryType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

name

id

revision

refPoint

laneWidth

speedLimits

laneSet

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91299]**⌈

*Kind* Structure

277 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

278 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_IntersectionGeometryType

preemptPriorityData

*Comment* --

*Comment* --

*Name* V2xFac\_IntersectionGeometryPresenceType

*Name* V2xFac\_IntersectionGeometryListType

*Type* uint8

*Comment* --

count

values

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91300]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91301]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

*Elements*

⌋()

*Elements*

*Type* V2xFac\_PreemptPriorityListType

*Kind Name Mask Description*

bit name 0x01 Bit 0 (LSB): Optional child present

bit laneWidth 0x02 Bit 1: Optional child present

bit speedLimits 0x04 Bit 2: Optional child present

bit preemptPriorityData 0x08 Bit 3: Optional child present

*Type* V2xFac\_IntersectionGeometryPresenceType

279 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit region 0x01 Bit 0 (LSB): Optional child present

*Kind Name Mask Description*

*Size* 32

*Comment* --

*Name* V2xFac\_IntersectionReferenceIDType

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_IntersectionReferenceIDPresenceType

presence

*Type* V2xFac\_RoadRegulatorIDType

*Type* V2xFac\_IntersectionIDType

*Type* V2xFac\_IntersectionReferenceIDPresenceType

region

id

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91303]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91302]**⌈

*Kind* Structure

280 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_ManeuverAssistListType

⌋()

*Elements*

**[SWS\_V2xFac\_91304]**⌈

*Kind* Structure

*Name* V2xFac\_IntersectionStateType

name

id

revision

status

moy

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

maneuverAssistList

*Comment* --

enabledLanes

states

timeStamp

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_MsgCountType

*Type* V2xFac\_IntersectionReferenceIDType

*Type* V2xFac\_IntersectionStatusObjectType

*Type* V2xFac\_MinuteOfTheYearType

*Type* V2xFac\_EnabledLaneListType

*Type* V2xFac\_MovementListType

*Type* V2xFac\_DSecondType

281 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_IntersectionStateType

presence

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91305]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: MAPEM

*Name* V2xFac\_IntersectionStateListType

*Type* uint8

*Comment* --

*Size* 32

*Comment* --

count

values

*Elements*

⌋()

*Elements*

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91306]**⌈

*Kind* Structure

⌋()

*Available via* V2xFac.h

*Comment* --

*Name* V2xFac\_IntersectionStatePresenceType

*Type* V2xFac\_IntersectionStatePresenceType

*Kind Name Mask Description*

bit name 0x01 Bit 0 (LSB): Optional child present

bit moy 0x02 Bit 1: Optional child present

bit timeStamp 0x04 Bit 2: Optional child present

bit enabledLanes 0x08 Bit 3: Optional child present

bit maneuverAssistList 0x10 Bit 4: Optional child present

282 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RoadwayCrownAngleType

*Type* V2xFac\_RoadwayCrownAngleType

*Type* V2xFac\_DeltaAngleType

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributesType

directionalUse

sharedWith

laneType

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneDataAttributeType

pathEndPointAngle

*Comment* --

*Comment* --

laneCrownPointLeft

laneCrownPointCenter

*Variation* --

**[SWS\_V2xFac\_91308]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Type* V2xFac\_LaneDirectionType

*Type* V2xFac\_LaneSharingType

*Type* V2xFac\_LaneTypeAttributesType

*Variation* --

**[SWS\_V2xFac\_91307]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

283 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

laneCrownPointRight

*Comment* --

*Comment* --

*Comment* --

*Comment* --

laneAngle

speedLimits

choice

*Name* V2xFac\_LaneDataAttributeChoiceType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91309]**⌈

*Kind* Enumeration

*Description* Namespace: MAPEM

⌋()

*Range*

⌋()

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

*Type* V2xFac\_RoadwayCrownAngleType

*Type* V2xFac\_MergeDivergeNodeAngleType

*Type* V2xFac\_LaneDataAttributeChoiceType

V2XFAC\_LANEDATAATTRIBUTE\_PATH\_END\_POINT\_ANGLE 0x01 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_CENTER 0x02 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_LEFT 0x03 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_RIGHT 0x04 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_ANGLE 0x05 --

V2XFAC\_LANEDATAATTRIBUTE\_SPEED\_LIMITS 0x06 --

V2XFAC\_LANEDATAATTRIBUTE\_REGIONAL 0x07 --

*Type* V2xFac\_SpeedLimitListType

**[SWS\_V2xFac\_91310]**⌈

*Elements*

⌋()

*Elements*

⌋()

*Kind* Structure

*Name* V2xFac\_LaneDataAttributeListType

*Type* uint8

*Type* Array of V2xFac\_LaneDataAttributeType

*Comment* --

*Size* 8

*Comment* --

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneListType

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneTypeAttributesType

*Variation* --

**[SWS\_V2xFac\_91312]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Type* uint8

*Comment* --

*Size* 255

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91311]**⌈

*Available via* V2xFac.h

*Kind* Structure

284 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_GenericLaneType

285 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Elements*

vehicle

crosswalk

bikeLane

sidewalk

median

striping

parking

choice

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

trackedVehicle

*Type* V2xFac\_LaneAttributes\_VehicleType

*Type* V2xFac\_LaneAttributes\_CrosswalkType

*Type* V2xFac\_LaneAttributes\_BikeType

*Type* V2xFac\_LaneAttributes\_SidewalkType

*Type* V2xFac\_LaneAttributes\_BarrierType

*Type* V2xFac\_LaneAttributes\_StripingType

*Type* V2xFac\_LaneAttributes\_ParkingType

*Type* V2xFac\_LaneTypeAttributesChoiceType

*Type* V2xFac\_LaneAttributes\_TrackedVehicleType

V2XFAC\_LANETYPEATTRIBUTES\_VEHICLE 0x01 --

V2XFAC\_LANETYPEATTRIBUTES\_CROSSWALK 0x02 --

V2XFAC\_LANETYPEATTRIBUTES\_BIKE\_LANE 0x03 --

V2XFAC\_LANETYPEATTRIBUTES\_SIDEWALK 0x04 --

V2XFAC\_LANETYPEATTRIBUTES\_MEDIAN 0x05 --

V2XFAC\_LANETYPEATTRIBUTES\_STRIPING 0x06 --

V2XFAC\_LANETYPEATTRIBUTES\_TRACKED\_VEHICLE 0x07 --

V2XFAC\_LANETYPEATTRIBUTES\_PARKING 0x08 --

**[SWS\_V2xFac\_91313]**⌈

*Range*

⌋()

*Elements*

⌋()

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91315]**⌈

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_ManeuverAssistListType

*Type* uint8

*Comment* --

*Size* 16

*Comment* --

*Name* V2xFac\_MovementEventListType

count

values

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91314]**⌈

*Kind* Structure

*Name* V2xFac\_LaneTypeAttributesChoiceType

286 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_ConnectionManeuverAssistType

287 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Structure

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_MovementEventType

eventState

timing

speeds

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91316]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* uint8

*Type* Array of V2xFac\_MovementEventType

*Type* V2xFac\_MovementPhaseStateType

*Type* V2xFac\_TimeChangeDetailsType

*Type* V2xFac\_AdvisorySpeedListType

*Type* V2xFac\_MovementEventPresenceType

*Comment* --

*Size* 16

*Comment* --

*Elements*

⌋()

*Elements*

**[SWS\_V2xFac\_91317]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91318]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

*Name* V2xFac\_MovementListType

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_MovementStateType

movementName

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91319]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* uint8

*Comment* --

*Size* 255

*Comment* --

*Elements*

⌋()

*Elements*

⌋()

*Elements*

*Name* V2xFac\_MovementEventPresenceType

*Kind Name Mask Description*

bit timing 0x01 Bit 0 (LSB): Optional child present

bit speeds 0x02 Bit 1: Optional child present

*Type* Array of V2xFac\_MovementStateType

288 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_DescriptiveNameType

289 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit movementName 0x01 Bit 0 (LSB): Optional child present

bit maneuverAssistList 0x02 Bit 1: Optional child present

signalGroup

*Comment* --

*Comment* --

maneuverAssistList

*Comment* --

*Comment* --

presence

*Name* V2xFac\_MovementStatePresenceType

*Name* V2xFac\_Node\_LLmD\_64bType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91320]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91321]**⌈

*Description* Namespace: MAPEM

*Kind* Structure

*Elements* lon

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

state\_time\_speed

*Type* V2xFac\_SignalGroupIDType

*Type* V2xFac\_MovementEventListType

*Type* V2xFac\_ManeuverAssistListType

*Type* V2xFac\_MovementStatePresenceType

*Type* V2xFac\_LongitudeType

*Type* V2xFac\_LatitudeType

*Type* V2xFac\_Offset\_B10Type

*Type* V2xFac\_Offset\_B10Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

lat

*Description* Namespace: MAPEM

*Name* V2xFac\_Node\_XY\_20bType

x

y

*Description* Namespace: MAPEM

*Name* V2xFac\_Node\_XY\_22bType

x

y

*Variation* --

**[SWS\_V2xFac\_91323]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Variation* --

**[SWS\_V2xFac\_91322]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

290 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_Offset\_B11Type

*Type* V2xFac\_Offset\_B11Type

291 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Name* V2xFac\_Node\_XY\_24bType

x

y

*Description* Namespace: MAPEM

*Name* V2xFac\_Node\_XY\_26bType

x

y

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91326]**⌈

*Available via* V2xFac.h

*Variation* --

**[SWS\_V2xFac\_91325]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* V2xFac\_Offset\_B12Type

*Type* V2xFac\_Offset\_B12Type

*Type* V2xFac\_Offset\_B13Type

*Type* V2xFac\_Offset\_B13Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91324]**⌈

⌋()

*Elements*

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Kind* Structure

292 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_NodeAttributeXYListType

*Name* V2xFac\_Node\_XY\_28bType

x

y

*Description* Namespace: MAPEM

*Name* V2xFac\_Node\_XY\_32bType

x

y

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeAttributeSetXYType

localNode

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91328]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Variation* --

**[SWS\_V2xFac\_91327]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* V2xFac\_Offset\_B14Type

*Type* V2xFac\_Offset\_B14Type

*Type* V2xFac\_Offset\_B16Type

*Type* V2xFac\_Offset\_B16Type

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Kind* Structure

*Elements*

⌋()

*Elements*

⌋()

*Elements*

293 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit localNode 0x01 Bit 0 (LSB): Optional child present

bit disabled 0x02 Bit 1: Optional child present

bit enabled 0x04 Bit 2: Optional child present

bit data 0x08 Bit 3: Optional child present

*Kind Name Mask Description*

disabled

enabled

data

dWidth

dElevation

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91329]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_NodeAttributeSetXYPresenceType

*Type* V2xFac\_SegmentAttributeXYListType

*Type* V2xFac\_SegmentAttributeXYListType

*Type* V2xFac\_LaneDataAttributeListType

*Type* V2xFac\_Offset\_B10Type

*Type* V2xFac\_Offset\_B10Type

*Type* V2xFac\_NodeAttributeSetXYPresenceType

bit dWidth 0x10 Bit 4: Optional child present

bit dElevation 0x20 Bit 5: Optional child present

*Type* Array of V2xFac\_NodeAttributeXYType

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeAttributeXYListType

*Type* uint8

*Comment* --

*Size* 8

*Comment* --

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeListXYType

nodes

computed

choice

*Comment* --

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91331]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91330]**⌈

*Kind* Structure

294 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_NodeListXYChoiceType

*Type* V2xFac\_NodeSetXYType

*Type* V2xFac\_ComputedLaneType

V2XFAC\_NODELISTXY\_NODES 0x01 --

V2XFAC\_NODELISTXY\_COMPUTED 0x02 --

295 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_Node\_XY\_20bType

*Type* V2xFac\_Node\_XY\_22bType

*Type* V2xFac\_Node\_XY\_24bType

*Type* V2xFac\_Node\_XY\_26bType

*Type* V2xFac\_Node\_XY\_28bType

*Comment* --

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeListXYChoiceType

*Name* V2xFac\_NodeOffsetPointXYType

node\_XY1

node\_XY2

node\_XY3

node\_XY4

node\_XY5

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91332]**⌈

*Variation* --

**[SWS\_V2xFac\_91333]**⌈

*Kind* Structure

*Available via* V2xFac.h

⌋()

*Range*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

296 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_NodeOffsetPointXYChoiceType

*Type* V2xFac\_Node\_XY\_32bType

*Type* V2xFac\_Node\_LLmD\_64bType

*Type* V2xFac\_NodeOffsetPointXYChoiceType

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY1 0x01 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY2 0x02 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY3 0x03 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY4 0x04 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY5 0x05 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY6 0x06 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_LAT\_LON 0x07 --

V2XFAC\_NODEOFFSETPOINTXY\_REGIONAL 0x08 --

node\_XY6

node\_LatLon

choice

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91334]**⌈

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeSetXYType

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91335]**⌈

297 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* Structure

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeXYType

delta

attributes

presence

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeXYPresenceType

*Variation* --

**[SWS\_V2xFac\_91337]**⌈

*Kind* Bitfield

*Available via* V2xFac.h

*Comment* --

*Comment* --

*Comment* --

*Variation* --

**[SWS\_V2xFac\_91336]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* uint8

*Type* Array of V2xFac\_NodeXYType

*Type* V2xFac\_NodeOffsetPointXYType

*Type* V2xFac\_NodeAttributeSetXYType

*Type* V2xFac\_NodeXYPresenceType

*Comment* --

*Size* 63

*Comment* --

*Elements*

⌋()

*Elements*

⌋()

298 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_LatitudeType

*Type* V2xFac\_LongitudeType

*Comment* --

*Comment* --

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91338]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

*Name* V2xFac\_OverlayLaneListType

count

values

*Description* Namespace: MAPEM

*Name* V2xFac\_Position3DType

lat

long

elevation

*Variation* --

**[SWS\_V2xFac\_91339]**⌈

*Available via* V2xFac.h

*Kind* Structure

*Type* uint8

*Comment* --

*Size* 5

*Comment* --

*Kind Name Mask Description*

bit attributes 0x01 Bit 0 (LSB): Optional child present

*Type* Array of V2xFac\_LaneIDType

*Elements*

⌋()

*Elements*

⌋()

*Elements*

299 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_SignalControlZoneType

*Type* V2xFac\_ElevationType

*Kind Name Mask Description*

bit elevation 0x01 Bit 0 (LSB): Optional child present

*Type* V2xFac\_Position3DPresenceType

*Comment* --

*Comment* --

presence

*Description* Namespace: MAPEM

*Name* V2xFac\_Position3DPresenceType

*Name* V2xFac\_PreemptPriorityListType

*Type* uint8

*Comment* --

*Size* 32

*Comment* --

count

values

*Description* Namespace: MAPEM

*Variation* --

*Variation* --

**[SWS\_V2xFac\_91340]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91341]**⌈

*Kind* Structure

*Description* Namespace: MAPEM

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

300 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RestrictionUserTypeListType

*Type* V2xFac\_RestrictionClassIDType

*Type* V2xFac\_SpeedLimitTypeType

*Type* V2xFac\_VelocityType

*Available via* V2xFac.h

*Kind* Structure

*Available via* V2xFac.h

*Variation* --

*Kind* Structure

**[SWS\_V2xFac\_91343]**⌈

*Variation* --

**[SWS\_V2xFac\_91344]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Description* Namespace: MAPEM

*Name* V2xFac\_SignalControlZoneType

*Name* V2xFac\_RegulatorySpeedLimitType

*Comment* --

*Comment* --

type

speed

*Name* V2xFac\_RestrictionClassAssignmentType

*Comment* --

*Comment* --

*Description* Namespace: MAPEM

id

users

**[SWS\_V2xFac\_91342]**⌈

⌋()

⌋()

*Elements*

⌋()

*Elements*

301 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_RestrictionUserTypeType

*Type* Array of V2xFac\_RestrictionClassAssignmentType

*Description* Namespace: MAPEM

*Name* V2xFac\_RestrictionClassListType

*Type* uint8

*Comment* --

*Size* 254

*Comment* --

*Name* V2xFac\_RestrictionUserTypeListType

*Type* uint8

*Comment* --

*Size* 16

*Comment* --

count

values

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

count

values

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91345]**⌈

*Kind* Structure

⌋()

*Elements*

⌋()

*Elements*

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91346]**⌈

*Kind* Structure

*Available via* V2xFac.h

302 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* Array of V2xFac\_GenericLaneType

⌋()

*Elements*

⌋()

*Range*

⌋()

*Elements*

**[SWS\_V2xFac\_91347]**⌈

*Kind* Structure

*Name* V2xFac\_RestrictionUserTypeType

basicType

choice

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

**[SWS\_V2xFac\_91348]**⌈

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91349]**⌈

*Kind* Structure

*Comment* --

*Comment* --

*Name* V2xFac\_RestrictionUserTypeChoiceType

*Name* V2xFac\_RoadLaneSetListType

count

values

*Type* uint8

*Comment* --

*Type* V2xFac\_RestrictionAppliesToType

*Type* V2xFac\_RestrictionUserTypeChoiceType

V2XFAC\_RESTRICTIONUSERTYPE\_BASIC\_TYPE 0x01 --

V2XFAC\_RESTRICTIONUSERTYPE\_REGIONAL 0x02 --

303 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_RoadSegmentReferenceIDPresenceType

*Type* V2xFac\_RoadRegulatorIDType

*Type* V2xFac\_RoadSegmentIDType

*Size* 255

*Comment* --

*Type* uint8

*Type* Array of V2xFac\_RoadSegmentType

*Comment* --

*Size* 32

*Comment* --

*Name* V2xFac\_RoadSegmentReferenceIDType

*Comment* --

*Comment* --

presence

*Description* Namespace: MAPEM

*Name* V2xFac\_RoadSegmentListType

count

values

*Description* Namespace: MAPEM

region

id

*Variation* --

**[SWS\_V2xFac\_91351]**⌈

*Kind* Structure

*Available via* V2xFac.h

*Variation* --

**[SWS\_V2xFac\_91350]**⌈

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Structure

304 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Comment* --

*Name* V2xFac\_RoadSegmentReferenceIDPresenceType

*Kind Name Mask Description*

*Type* V2xFac\_DescriptiveNameType

*Type* V2xFac\_MsgCountType

*Type* V2xFac\_Position3DType

*Type* V2xFac\_RoadSegmentReferenceIDType

bit region 0x01 Bit 0 (LSB): Optional child present

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_RoadSegmentType

name

id

revision

refPoint

laneWidth

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91352]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91353]**⌈

*Kind* Structure

305 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_LaneWidthType

*Type* V2xFac\_SpeedLimitListType

*Type* V2xFac\_RoadLaneSetListType

*Kind Name Mask Description*

bit name 0x01 Bit 0 (LSB): Optional child present

bit laneWidth 0x02 Bit 1: Optional child present

bit speedLimits 0x04 Bit 2: Optional child present

*Type* V2xFac\_RoadSegmentPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

speedLimits

roadLaneSet

presence

*Name* V2xFac\_RoadSegmentPresenceType

*Name* V2xFac\_SegmentAttributeXYListType

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91354]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91355]**⌈

*Kind* Structure

*Elements* count

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

306 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type* V2xFac\_TimeMarkType

*Type* uint8

*Type* Array of V2xFac\_SegmentAttributeXYType

*Type* Array of V2xFac\_RegulatorySpeedLimitType

*Comment* --

*Size* 8

*Comment* --

values

*Description* Namespace: MAPEM

*Name* V2xFac\_SpeedLimitListType

count

values

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91357]**⌈

*Kind* Structure

*Type* uint8

*Comment* --

*Size* 9

*Comment* --

*Name* V2xFac\_TimeChangeDetailsType

startTime

*Comment* --

minEndTime

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91356]**⌈

*Kind* Structure

307 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit startTime 0x01 Bit 0 (LSB): Optional child present

bit maxEndTime 0x02 Bit 1: Optional child present

bit likelyTime 0x04 Bit 2: Optional child present

bit confidence 0x08 Bit 3: Optional child present

bit nextTime 0x10 Bit 4: Optional child present

*Kind Name Mask Description*

*Type* V2xFac\_TimeMarkType

*Type* V2xFac\_TimeMarkType

*Type* V2xFac\_TimeMarkType

*Type* V2xFac\_TimeMarkType

*Type* V2xFac\_TimeIntervalConfidenceType

*Type* V2xFac\_TimeChangeDetailsPresenceType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Name* V2xFac\_TimeChangeDetailsPresenceType

maxEndTime

likelyTime

confidence

nextTime

presence

*Description* Namespace: MAPEM

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91358]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

none 0 --

greenwave 1 --

ecoDrive 2 --

transit 3 --

*Kind Name Mask Description*

bit maneuverStraightAllowed 0x01 --

bit maneuverLeftAllowed 0x02 --

bit maneuverRightAllowed 0x04 --

bit maneuverUTurnAllowed 0x08 --

bit maneuverLeftTurnOnRedAllowed 0x10 --

bit maneuverRightTurnOnRedAllowed 0x20 --

bit maneuverLaneChangeAllowed 0x40 --

bit maneuverNoStoppingAllowed 0x80 --

bit yieldAllwaysRequired 0x100 --

bit goWithHalt 0x200 --

bit caution 0x400 --

308 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_AllowedManeuversType

*Name* V2xFac\_AdvisorySpeedTypeType

*Variation* --

⌋()

*Range*

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91359]**⌈

*Variation* --

**[SWS\_V2xFac\_91360]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Available via* V2xFac.h

bit reserved1 0x800 --

*Range* 0..28800 -- --

*Range* 0..15 -- --

*Description* Namespace: MAPEM

*Name* V2xFac\_AngleType

*Description* Namespace: MAPEM

*Name* V2xFac\_ApproachIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_DeltaAngleType

*Description* Namespace: MAPEM

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Available via* V2xFac.h

*Variation* --

⌋()

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91361]**⌈

**[SWS\_V2xFac\_91362]**⌈

**[SWS\_V2xFac\_91363]**⌈

309 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* \_150..150 -- --

310 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

⌋()

⌋()

⌋()

⌋()

**[SWS\_V2xFac\_91364]**⌈

*Kind* Type

*Variation* --

*Kind* Type

*Derived from* sint16

*Variation* --

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91367]**⌈

*Available via* V2xFac.h

*Kind* Type

**[SWS\_V2xFac\_91366]**⌈

*Available via* V2xFac.h

**[SWS\_V2xFac\_91365]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_DescriptiveNameType

*Name* V2xFac\_DrivenLineOffsetLgType

*Name* V2xFac\_DrivenLineOffsetSmType

*Range* 1..63 -- --

*Range* \_32767..32767 -- --

*Range* \_2047..2047 -- --

*Derived from* V2xFac\_StringType

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_DSecondType

311 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit manualControlIsEnabled 0x01 --

bit stopTimeIsActivated 0x02 --

*Kind Name Mask Description*

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91368]**⌈

**[SWS\_V2xFac\_91369]**⌈

⌋()

⌋()

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91370]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Available via* V2xFac.h

*Available via* V2xFac.h

*Description* Namespace: MAPEM

*Name* V2xFac\_ElevationType

*Description* Namespace: MAPEM

*Name* V2xFac\_IntersectionIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_IntersectionStatusObjectType

*Range* 0..65535 -- --

*Range* \_4096..61439 -- --

*Range* 0..65535 -- --

bit failureFlash 0x04 --

bit preemptIsActive 0x08 --

bit signalPriorityIsActive 0x10 --

bit fixedTimeOperation 0x20 --

bit trafficDependentOperation 0x40 --

bit standbyOperation 0x80 --

bit failureMode 0x100 --

bit off 0x200 --

bit recentMAPmessageUpdate 0x400 --

bit recentChangeInMAPassignedLanesIDsUsed 0x800 --

bit noValidMAPisAvailableAtThisTime 0x1000 --

bit noValidSPATisAvailableAtThisTime 0x2000 --

*Kind Name Mask Description*

bit median\_RevocableLane 0x01 --

bit median 0x02 --

bit whiteLineHashing 0x04 --

bit stripedLines 0x08 --

bit doubleStripedLines 0x10 --

bit trafficCones 0x20 --

bit constructionBarrier 0x40 --

bit trafficChannels 0x80 --

bit lowCurbs 0x100 --

bit highCurbs 0x200 --

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributes\_BarrierType

*Variation* --

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91371]**⌈

*Kind* Bitfield

*Derived from* uint8

312 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit bikeRevocableLane 0x01 --

bit pedestrianUseAllowed 0x02 --

bit isBikeFlyOverLane 0x04 --

bit fixedCycleTime 0x08 --

bit biDirectionalCycleTimes 0x10 --

bit isolatedByBarrier 0x20 --

bit unsignalizedSegmentsPresent 0x40 --

*Kind Name Mask Description*

bit crosswalkRevocableLane 0x01 --

bit bicyleUseAllowed 0x02 --

bit isXwalkFlyOverLane 0x04 --

bit fixedCycleTime 0x08 --

bit biDirectionalCycleTimes 0x10 --

bit hasPushToWalkButton 0x20 --

313 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributes\_CrosswalkType

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91373]**⌈

*Kind* Bitfield

*Derived from* uint8

*Name* V2xFac\_LaneAttributes\_BikeType

*Variation* --

**[SWS\_V2xFac\_91372]**⌈

*Kind* Bitfield

*Derived from* uint8

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

bit audioSupport 0x40 --

bit rfSignalRequestPresent 0x80 --

bit unsignalizedSegmentsPresent 0x100 --

*Kind Name Mask Description*

bit parkingRevocableLane 0x01 --

bit parallelParkingInUse 0x02 --

bit headInParkingInUse 0x04 --

bit doNotParkZone 0x08 --

bit parkingForBusUse 0x10 --

bit parkingForTaxiUse 0x20 --

bit noPublicParkingUse 0x40 --

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributes\_SidewalkType

*Variation* --

**[SWS\_V2xFac\_91375]**⌈

*Kind* Bitfield

*Derived from* uint8

*Available via* V2xFac.h

*Name* V2xFac\_LaneAttributes\_ParkingType

*Variation* --

⌋()

*Elements*

⌋()

*Elements*

*Available via* V2xFac.h

**[SWS\_V2xFac\_91374]**⌈

*Kind* Bitfield

*Derived from* uint8

314 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit sidewalk\_RevocableLane 0x01 --

bit bicyleUseAllowed 0x02 --

bit isSidewalkFlyOverLane 0x04 --

bit walkBikes 0x08 --

*Kind Name Mask Description*

bit stripeToConnectingLanesRevocableLane 0x01 --

bit stripeDrawOnLeft 0x02 --

bit stripeDrawOnRight 0x04 --

bit stripeToConnectingLanesLeft 0x08 --

bit stripeToConnectingLanesRight 0x10 --

bit stripeToConnectingLanesAhead 0x20 --

*Kind Name Mask Description*

bit spec\_RevocableLane 0x01 --

bit spec\_commuterRailRoadTrack 0x02 --

bit spec\_lightRailRoadTrack 0x04 --

bit spec\_heavyRailRoadTrack 0x08 --

bit spec\_otherRailType 0x10 --

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributes\_StripingType

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91376]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneAttributes\_TrackedVehicleType

*Elements*

⌋()

*Elements*

*Variation* --

*Available via* V2xFac.h

**[SWS\_V2xFac\_91377]**⌈

*Kind* Bitfield

*Derived from* uint8

315 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit isVehicleRevocableLane 0x01 --

bit isVehicleFlyOverLane 0x02 --

bit hovLaneUseOnly 0x04 --

bit restrictedToBusUse 0x08 --

bit restrictedToTaxiUse 0x10 --

bit restrictedFromPublicUse 0x20 --

bit hasIRbeaconCoverage 0x40 --

bit permissionOnRequest 0x80 --

316 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..255 -- --

*Variation* --

⌋()

*Elements*

⌋()

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91378]**⌈

*Kind* Bitfield

*Derived from* uint8

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneConnectionIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_LaneDirectionType

*Variation* --

**[SWS\_V2xFac\_91379]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91380]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_LaneAttributes\_VehicleType

*Kind Name Mask Description*

bit ingressPath 0x01 --

bit egressPath 0x02 --

317 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit overlappingLaneDescriptionProvided 0x01 --

bit multipleLanesTreatedAsOneLane 0x02 --

bit otherNonMotorizedTrafficTypes 0x04 --

bit individualMotorizedVehicleTraffic 0x08 --

bit busVehicleTraffic 0x10 --

bit taxiVehicleTraffic 0x20 --

bit pedestriansTraffic 0x40 --

bit cyclistVehicleTraffic 0x80 --

*Kind* Bitfield

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91381]**⌈

**[SWS\_V2xFac\_91382]**⌈

*Kind* Bitfield

*Derived from* uint8

*Elements*

*Available via* V2xFac.h

*Description* Namespace: MAPEM

*Kind* Type

*Derived from* uint8

*Variation* --

*Name* V2xFac\_LaneSharingType

*Available via* V2xFac.h

*Name* V2xFac\_LaneIDType

*Description* Namespace: MAPEM

*Range* 0..255 -- --

*Elements*

⌋()

⌋()

bit trackedVehicleTraffic 0x100 --

bit pedestrianTraffic 0x200 --

*Description* Namespace: MAPEM

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Kind* Enumeration

*Name* V2xFac\_LayerIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_LayerTypeType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91385]**⌈

*Available via* V2xFac.h

*Range* 0..100 -- --

none 0 --

mixedContent 1 --

generalMapData 2 --

intersectionData 3 --

curveData 4 --

roadwaySectionData 5 --

parkingAreaData 6 --

sharedLaneData 7 --

*Variation* --

⌋()

⌋()

*Range*

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91383]**⌈

**[SWS\_V2xFac\_91384]**⌈

318 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

319 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

unavailable 0 --

dark 1 --

stop\_Then\_Proceed 2 --

stop\_And\_Remain 3 --

pre\_Movement 4 --

permissive\_Movement\_Allowed 5 --

protected\_Movement\_Allowed 6 --

permissive\_clearance 7 --

protected\_clearance 8 --

caution\_Conflicting\_Traffic 9 --

*Name* V2xFac\_MergeDivergeNodeAngleType

*Name* V2xFac\_MinuteOfTheYearType

*Name* V2xFac\_MovementPhaseStateType

*Description* Namespace: MAPEM

*Range* \_180..180 -- --

*Range* 0..527040 -- --

*Kind* Type

*Derived from* sint16

*Variation* --

**[SWS\_V2xFac\_91386]**⌈

⌋()

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint32

*Variation* --

**[SWS\_V2xFac\_91387]**⌈

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

320 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Variation* --

**[SWS\_V2xFac\_91388]**⌈

**[SWS\_V2xFac\_91389]**⌈

⌋()

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: MAPEM

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_MsgCountType

*Description* Namespace: MAPEM

*Name* V2xFac\_NodeAttributeXYType

*Range* 0..127 -- --

reserved 0 --

stopLine 1 --

roundedCapStyleA 2 --

roundedCapStyleB 3 --

mergePoint 4 --

divergePoint 5 --

downstreamStopLine 6 --

downstreamStartNode 7 --

closedToTraffic 8 --

safeIsland 9 --

curbPresentAtStepOff 10 --

hydrantPresent 11 --

**[SWS\_V2xFac\_91390]**⌈

**[SWS\_V2xFac\_91391]**⌈

**[SWS\_V2xFac\_91392]**⌈

**[SWS\_V2xFac\_91393]**⌈

⌋()

⌋()

⌋()

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Name* V2xFac\_Offset\_B10Type

*Description* Namespace: MAPEM

*Name* V2xFac\_Offset\_B11Type

*Description* Namespace: MAPEM

*Name* V2xFac\_Offset\_B12Type

*Description* Namespace: MAPEM

*Name* V2xFac\_Offset\_B13Type

*Range* \_512..511 -- --

*Range* \_1024..1023 -- --

*Range* \_2048..2047 -- --

321 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* \_4096..4095 -- --

322 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit value 0x00 false if 0, true otherwise

*Description* Namespace: MAPEM

*Name* V2xFac\_Offset\_B14Type

*Description* Namespace: MAPEM

*Name* V2xFac\_Offset\_B16Type

*Description* Namespace: MAPEM

*Name* V2xFac\_PedestrianBicycleDetectType

*Range* \_8192..8191 -- --

*Range* \_32768..32767 -- --

*Variation* --

**[SWS\_V2xFac\_91394]**⌈

**[SWS\_V2xFac\_91395]**⌈

**[SWS\_V2xFac\_91396]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

⌋()

⌋()

⌋()

*Elements*

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Variation* --

*Available via* V2xFac.h

*Description* Namespace: MAPEM

none 0 --

equippedTransit 1 --

equippedTaxis 2 --

equippedOther 3 --

emissionCompliant 4 --

equippedBicycle 5 --

weightCompliant 6 --

heightCompliant 7 --

pedestrians 8 --

slowMovingPersons 9 --

wheelchairUsers 10 --

visualDisabilities 11 --

audioDisabilities 12 --

otherUnknownDisabilities 13 --

323 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..255 -- --

⌋()

*Range*

⌋()

⌋()

**[SWS\_V2xFac\_91397]**⌈

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_RestrictionClassIDType

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91398]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_RestrictionAppliesToType

**[SWS\_V2xFac\_91399]**⌈

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91400]**⌈

⌋()

⌋()

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Type

*Derived from* sint8

*Variation* --

**[SWS\_V2xFac\_91402]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* sint16

*Description* Namespace: MAPEM

*Name* V2xFac\_Scale\_B12Type

**[SWS\_V2xFac\_91401]**⌈

*Available via* V2xFac.h

*Name* V2xFac\_RoadRegulatorIDType

*Name* V2xFac\_RoadSegmentIDType

*Name* V2xFac\_RoadwayCrownAngleType

*Description* Namespace: MAPEM

*Description* Namespace: MAPEM

*Range* 0..65535 -- --

*Range* 0..65535 -- --

*Range* \_128..127 -- --

324 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* \_2048..2047 -- --

reserved 0 --

doNotBlock 1 --

whiteLine 2 --

mergingLaneLeft 3 --

mergingLaneRight 4 --

curbOnLeft 5 --

curbOnRight 6 --

loadingzoneOnLeft 7 --

loadingzoneOnRight 8 --

turnOutPointOnLeft 9 --

turnOutPointOnRight 10 --

adjacentParkingOnLeft 11 --

adjacentParkingOnRight 12 --

adjacentBikeLaneOnLeft 13 --

adjacentBikeLaneOnRight 14 --

sharedBikeLane 15 --

bikeBoxInFront 16 --

transitStopOnLeft 17 --

transitStopOnRight 18 --

transitStopInLane 19 --

sharedWithTrackedVehicle 20 --

safeIsland 21 --

lowCurbsPresent 22 --

rumbleStripPresent 23 --

325 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Namespace: MAPEM

*Name* V2xFac\_SegmentAttributeXYType

*Variation* --

**[SWS\_V2xFac\_91403]**⌈

⌋()

*Range*

*Available via* V2xFac.h

*Kind* Enumeration

audibleSignalingPresent 24 --

adaptiveTimingPresent 25 --

rfSignalRequestPresent 26 --

partialCurbIntrusion 27 --

taperToLeft 28 --

taperToRight 29 --

taperToCenterLine 30 --

parallelParking 31 --

headInParking 32 --

freeParking 33 --

timeRestrictionsOnParking 34 --

costToPark 35 --

midBlockCurbPresent 36 --

unEvenPavementPresent 37 --

*Description* Namespace: MAPEM

*Name* V2xFac\_SignalGroupIDType

*Description* Namespace: MAPEM

*Name* V2xFac\_SpeedAdviceType

*Variation* --

**[SWS\_V2xFac\_91404]**⌈

⌋()

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91405]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

326 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..255 -- --

327 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* 0..15 -- --

*Range* 0..500 -- --

unknown 0 --

maxSpeedInSchoolZone 1 --

maxSpeedInSchoolZoneWhenChildrenArePresent 2 --

maxSpeedInConstructionZone 3 --

vehicleMinSpeed 4 --

vehicleMaxSpeed 5 --

vehicleNightMaxSpeed 6 --

truckMinSpeed 7 --

truckMaxSpeed 8 --

truckNightMaxSpeed 9 --

vehiclesWithTrailersMinSpeed 10 --

vehiclesWithTrailersMaxSpeed 11 --

vehiclesWithTrailersNightMaxSpeed 12 --

*Description* Namespace: MAPEM

*Variation* --

**[SWS\_V2xFac\_91406]**⌈

*Kind* Enumeration

*Description* Namespace: MAPEM

*Name* V2xFac\_TimeIntervalConfidenceType

*Variation* --

⌋()

*Available via* V2xFac.h

**[SWS\_V2xFac\_91407]**⌈

*Kind* Type

*Derived from* uint8

*Description* Namespace: MAPEM

⌋()

*Range*

*Available via* V2xFac.h

*Name* V2xFac\_SpeedLimitTypeType

328 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind Name Mask Description*

bit value 0x00 false if 0, true otherwise

*Variation* --

**[SWS\_V2xFac\_91408]**⌈

**[SWS\_V2xFac\_91409]**⌈

**[SWS\_V2xFac\_91410]**⌈

*Kind* Bitfield

*Derived from* uint8

*Variation* --

*Available via* V2xFac.h

⌋()

⌋()

⌋()

*Elements*

⌋()

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

*Available via* V2xFac.h

*Name* V2xFac\_WaitOnStoplineType

*Description* Namespace: MAPEM

*Name* V2xFac\_TimeMarkType

*Description* Namespace: MAPEM

*Name* V2xFac\_VelocityType

*Description* Namespace: MAPEM

*Range* 0..36001 -- --

*Range* 0..8191 -- --

**[SWS\_V2xFac\_91411]**⌈

**[SWS\_V2xFac\_91424]**⌈

⌋()

⌋()

⌋()

*Kind* Type

*Derived from* uint16

*Variation* --

*Kind* Type

*Derived from* uint8

*Variation* --

**[SWS\_V2xFac\_91425]**⌈

*Available via* V2xFac.h

*Kind* Type

*Derived from* uint16

*Variation* --

**[SWS\_V2xFac\_91426]**⌈

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: NTCIP

*Available via* V2xFac.h

*Name* V2xFac\_ZoneLengthType

*Description* Namespace: MAPEM

*Name* V2xFac\_EssMobileFrictionType

*Name* V2xFac\_EssPrecipRateType

*Description* Namespace: NTCIP

*Name* V2xFac\_EssPrecipSituationType

*Range* 0..10000 -- --

*Range* 0..101 -- --

*Range* 0..65535 -- --

329 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Range* other 1 --

unknown 2 --

noPrecipitation 3 --

unidentifiedSlight 4 --

unidentifiedModerate 5 --

unidentifiedHeavy 6 --

snowSlight 7 --

snowModerate 8 --

snowHeavy 9 --

rainSlight 10 --

rainModerate 11 --

rainHeavy 12 --

frozenPrecipitationSlight 13 --

frozenPrecipitationModerate 14 --

frozenPrecipitationHeavy 15 --

precip 1 --

noPrecip 2 --

error 3 --

*Description* Namespace: NTCIP

*Name* V2xFac\_EssPrecipYesNoType

*Name* V2xFac\_EssSolarRadiationType

*Variation* --

**[SWS\_V2xFac\_91427]**⌈

⌋()

*Range*

⌋()

*Available via* V2xFac.h

*Kind* Enumeration

*Description* Namespace: NTCIP

*Variation* --

*Kind* Type

**[SWS\_V2xFac\_91428]**⌈

*Available via* V2xFac.h

330 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

331 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Kind* RequiredPort *Interface* V2xFacVdp

*Derived from* uint16

*Variation* --

<span id="page-330-0"></span>⌋()

⌋()

⌋()

⌋()

**8.7.4 Ports**

**[SWS\_V2xFac\_00102]**⌈

*Variation* --

**[SWS\_V2xFac\_00104]**⌈

*Variation* --

**[SWS\_V2xFac\_00233]**⌈

*Variation* --

**[SWS\_V2xFac\_00105]**⌈

*Available via* V2xFac.h

*Description* Namespace: NTCIP

**8.7.4.1 V2xFac\_V2xFac\_DenBs**

*Name* V2xFac\_DenBs

*Range* 0..65535 -- --

*Kind* ProvidedPort *Interface* V2xFacDenBs

*Kind* ProvidedPort *Interface* V2xApplRxIndicationCam

*Kind* ProvidedPort *Interface* V2xApplRxIndicationDenm

*Description* Service port for DEN specific service requests

**8.7.4.2 V2xFac\_V2xFac\_V2xApplRxIndication\_CAM**

*Description* Port for delivering received CAMs to application layer

**8.7.4.3 V2xFac\_V2xFac\_V2xApplRxIndication\_DENM**

*Description* Port for delivering received DENMs to application layer

*Name* V2xFac\_V2xApplRxIndication\_CAM

*Name* V2xFac\_V2xApplRxIndication\_DENM

**8.7.4.4 V2xFac\_V2xFac\_Vdp**

*Name* V2xFac\_Vdp

332 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Port for retrieving data from VDP application

*Name* V2xFac\_V2xApplRxIndication\_IVIM

*Name* V2xFac\_V2xApplRxIndication\_MAPEM

*Name* V2xFac\_V2xApplRxIndication\_SPATEM

**8.7.4.5 V2xFac\_V2xFac\_V2xApplRxIndication\_IVIM**

*Description* Port for delivering received IVIMs to application layer

**8.7.4.6 V2xFac\_V2xFac\_ V2xApplRxIndication\_MAPEM**

*Description* Port for delivering received MAPEMs to application layer

**8.7.4.7 V2xFac\_V2xFac\_ V2xApplRxIndication\_SPATEM**

*Description* Port for delivering received SPATEMs to application layer

*Kind* ProvidedPort *Interface* V2xApplRxIndicationSpatem

*Kind* ProvidedPort *Interface* V2xApplRxIndicationMapem

*Kind* ProvidedPort *Interface* V2xApplRxIndicationIvim

*Variation* --

**[SWS\_V2xFac\_91605]**⌈

*Variation* --

**[SWS\_V2xFac\_91602]**⌈

*Variation* --

**[SWS\_V2xFac\_91608]**⌈

*Variation* --

⌋()

⌋()

⌋()

⌋()

<span id="page-332-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-332-2"></span>**9.2 CAM Reception**

«module» V2xBtp

<span id="page-332-1"></span>**9.1 CAM Generation and Transmission**

«module» SchM

V2xFac\_Vdp(V2xFac\_CoopAwarenessType vdpData)

V2xFac\_CaBs\_MainFunction()

**Figure 9.1 CAM Generation and Transmission**

**Figure 9.2 CAM Reception**

V2xFac

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xFac

Compose CAM()

«module» V2X Application SW-C

V2xFac\_V2xApplRxIndication\_CAM(V2xFac\_CamMessageRootType CamData)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xFac\_TxConfirmation(uint16)

333 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» V2xBtp

<span id="page-333-0"></span>**9.3 DENM Generation and Transmission**

334 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

335 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

AUTOSAR CP R19-11

«module» V2xBtp

V2xFac\_V2xApplRxIndication\_CAM(V2xDenmMessageRootType DenmData)

**Figure 9.3 DENM Generation and Transmission**

**Figure 9.4 DENM Reception**

«module» V2xFac

<span id="page-335-0"></span>**9.4 DENM Reception**

<span id="page-335-1"></span>**9.5 IVIM Reception**

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xBtp

336 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-335-2"></span>**Figure 9.5 IVIM ReceptionMAPEM Reception**

AUTOSAR CP R19-11

V2X Application SW-C

**Figure 9.6 MAPEM Reception**

**Figure 9.7 SPATEM Reception**

<span id="page-336-0"></span>**9.7 SPATEM Reception**

337 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**10 Configuration specification**

**10.1Containers and configuration parameters**

<span id="page-337-2"></span>meanings of the parameters describe Chapter [7](#page-19-0) and Chapter [8.](#page-30-0)

V2xFac.

**10.1.1 Variants**

**10.1.2 V2xFac**

*Included Containers* 

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-337-3"></span>COMPILE ⌋ (SRS\_BSW\_00345)

*Module Name V2xFac*

*Post-Build Variant Support* false

*SWS Item* **ECUC\_V2xFac\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Module Description* Configuration of the V2xFac module.

*Container Name Multiplicity Scope / Dependency* 

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xFac: EcucModuleDef

+module

V2xFacGeneral: EcucParamConfContainerDef

+container

<span id="page-337-0"></span>Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-337-1"></span>Chapter 10.2 specifies additionally published information of the module V2xFac.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xFac\_00238]** ⌈ The V2xFsc module only supports VARIANT-PRE-

338 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xFacGeneral 1 This container contains the general configuration parameters

of the Vehicle-2-X Basic Transport.

<span id="page-338-0"></span>**10.1.3 V2xFacGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xFacGeneral

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00004 :**  *Name* V2xFacDevErrorDetect

*Type* EcucBooleanParamDef

OFF.

*SWS Item* **ECUC\_V2xFac\_00002 :** 

*SWS Item* **ECUC\_V2xFac\_00006 :** 

*Name* V2xFacCaBsMainFunctionPeriod

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains the general configuration parameters of the

V2xFac\_CaBs\_MainFunction.Unit: [s]

*Link time* -- *Post-build time* --

V2xFac\_DenBs\_MainFunction.Unit: [s]

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

Vehicle-2-X Basic Transport.

*Container Name* V2xFacGeneral

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00005 :** 

*Name* V2xFacDenBsMainFunctionPeriod

*Parent Container* V2xFac

339 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

340 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_V2xFac\_00008 :**  *Name* V2xFacIviSMainFunctionPeriod

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

*Range* V2XFAC\_ST\_BUS --

V2xFac\_IviS\_MainFunction.Unit: [s]

*Link time* -- *Post-build time* --

V2xFac\_RltS\_MainFunction.Unit: [s]

*Link time* -- *Post-build time* --

RoadSideUnit (15) not supported by AUTOSAR.

V2XFAC\_ST\_CYCLIST -- V2XFAC\_ST\_HEAVYTRUCK -- V2XFAC\_ST\_LIGHTTRUCK -- V2XFAC\_ST\_MOPED -- V2XFAC\_ST\_MOTORCYCLE -- V2XFAC\_ST\_PASSENGERCAR -- V2XFAC\_ST\_PEDESTRIAN -- V2XFAC\_ST\_SPECIALVEHICLES -- V2XFAC\_ST\_TRAILER -- V2XFAC\_ST\_TRAM -- V2XFAC\_ST\_UNKNOWN --

*Description* This configuration value defines the station type information of the originating ITS-S,

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00009 :**  *Name* V2xFacRltSMainFunctionPeriod

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xFac\_00007 :**  *Name* V2xFacStationType *Parent Container* V2xFacGeneral

*Type* EcucEnumerationParamDef

*Default value* V2XFAC\_ST\_UNKNOWN

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*Scope / Dependency*  scope: local

*SWS Item* **ECUC\_V2xFac\_00010 :** 

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00003 :**  *Name* V2xFacVersionInfoApi *Parent Container* V2xFacGeneral

*Type* EcucBooleanParamDef

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* V2xFacTlmSMainFunctionPeriod

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

V2xFac\_TlmS\_MainFunction. Unit: [s]

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

*Description* Enable/disables the API for reading the version information of the V2xFac

341 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xFacRltSMainFunctionPeriod: EcucFloatParamDef

V2xFacIviSMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

V2XFAC\_ST\_UNKNOWN: EcucEnumerationLiteralDef

V2xFacTlmSMainFunctionPeriod: EcucFloatParamDef

> V2XFAC\_ST\_CYCLIST: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOTORCYCLE: EcucEnumerationLiteralDef

+literal

+literal

+literal

V2XFAC\_ST\_BUS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+parameter

+parameter

+literal

+literal

V2XFAC\_ST\_TRAILER: EcucEnumerationLiteralDef

+literal

+literal

+literal

V2XFAC\_ST\_TRAM: EcucEnumerationLiteralDef

342 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xFacGeneral:

EcucParamConfContainerDef V2xFacVersionInfoApi:

+parameter

+parameter

+parameter

+parameter

+parameter

EcucBooleanParamDef defaultValue = false

V2xFacDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF defaultValue = 0.1

min = 0 max = INF defaultValue = 0.1

V2xFacStationType: EcucEnumerationParamDef defaultValue = V2XFAC\_ST\_UNKNOWN

V2xFacDenBsMainFunctionPeriod: EcucFloatParamDef

V2xFacCaBsMainFunctionPeriod: EcucFloatParamDef

AUTOSAR CP R19-11

V2XFAC\_ST\_PEDESTRIAN: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOPED: EcucEnumerationLiteralDef

V2XFAC\_ST\_PASSENGERCAR: EcucEnumerationLiteralDef

> V2XFAC\_ST\_LIGHTTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_HEAVYTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_SPECIALVEHICLES: EcucEnumerationLiteralDef

<span id="page-342-0"></span>**11 Not applicable requirements**

343 of 343 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -