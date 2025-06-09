1 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Document Title** Specification of Vehicle-2-X

Facilities

**Document Change History**

• Added IVIM support

• Editorial Changes

• Initial Release

• Added SPATEM support • Added MAPEM support

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 795

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

3 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1 Introduction and functional overview [...................................................................](#page-5-0) 6

2 Acronyms and abbreviations [.............................................................................](#page-10-0) 11 3 [Related documentation......................................................................................](#page-11-0) 12

3.1 [Input documents..........................................................................................](#page-11-1) 12 3.2 Related standards and norms [.....................................................................](#page-11-2) 12 3.3 Related specification [...................................................................................](#page-12-0) 13

4 Constraints and assumptions [............................................................................](#page-13-0) 14

5 [Dependencies to other modules........................................................................](#page-14-0) 15

6 Requirements traceability [..................................................................................](#page-16-0) 17 7 Functional specification [.....................................................................................](#page-17-0) 18

7.1 [Startup behavior..........................................................................................](#page-17-1) 18 7.2 General Format Specification [......................................................................](#page-18-0) 19 7.3 [CA Functional Specification.........................................................................](#page-18-1) 19 7.3.1 [CA Initialization, Activation and Deactivation](#page-18-2) ........................................ 19 7.3.2 [CAM Generation, Sending and Receiving, Frequency Management....](#page-19-0) 20 7.3.3 [CAM Generation Frequency Management for RSU ITS-Ss..................](#page-20-0) 21 7.3.4 CAM Time Requirement [.......................................................................](#page-20-1) 21 7.3.5 CAM Format Specification [....................................................................](#page-20-2) 21 7.4 DEN Functional Specification [......................................................................](#page-21-0) 22 7.4.1 [DEN Initialization...................................................................................](#page-22-0) 23 7.4.2 DENM Transmission Management [.......................................................](#page-22-1) 23 7.4.3 DENM Reception Management [............................................................](#page-22-2) 23 7.4.4 DENM Repetition [..................................................................................](#page-22-3) 23 7.4.5 [DENM Keep Alive Forwarding \(KAF\)....................................................](#page-22-4) 23 7.4.6 [DENM Format Specification..................................................................](#page-22-5) 23 7.5 IVI Functional Specification [.........................................................................](#page-25-0) 26 7.5.1 [IVIM Reception Management................................................................](#page-25-1) 26

5.3 [V2x Vehicle Data Provider...........................................................................](#page-14-1) 15 5.4 V2x Proxy [....................................................................................................](#page-14-2) 15 5.5 [V2x Applications..........................................................................................](#page-14-3) 15 5.6 [AUTOSAR V2xBtp.......................................................................................](#page-15-0) 16

4.1 Limitations [...................................................................................................](#page-13-1) 14 4.2 Applicability to car domains [.........................................................................](#page-13-2) 14

1.1 Architectural overview [...................................................................................](#page-5-1) 6 1.2 [Functional overview.......................................................................................](#page-6-0) 7 1.2.1 [Cooperative Awareness \(CA\)..................................................................](#page-6-1) 7 1.2.2 [Decentralized Environmental Notification \(DEN\).....................................](#page-6-2) 7 1.2.3 [Vehicle Data Provider \(VDP\)...................................................................](#page-7-0) 8 1.2.4 Local Dynamic Map (LDM) [.....................................................................](#page-7-1) 8 1.2.5 [Infrastructure to Vehicle Information \(IVI\)](#page-8-0) .............................................. 9 1.2.6 [Road and Lane Topology \(RLT\) service](#page-8-1) ................................................. 9 1.2.7 [Traffic Light Maneuver \(TLM\) service](#page-8-2) ..................................................... 9

9.6 MAPEM Reception [....................................................................................](#page-275-2) 276 9.7 [SPATEM Reception...................................................................................](#page-276-0) 277

10 [Configuration specification...........................................................................](#page-277-0) 278

11 Not applicable requirements [........................................................................](#page-281-0) 282

10.1 [Containers and configuration parameters](#page-277-1) .............................................. 278 10.1.1 [Variants...............................................................................................](#page-277-2) 278 10.1.2 [V2xFac................................................................................................](#page-277-3) 278 10.1.3 [V2xFacGeneral...................................................................................](#page-277-4) 278

5 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

6 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

7 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

8 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

9 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

10 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

11 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

ETSI EN 302 637-2 V1.3.2 (2014-11)

ETSI EN 302 637-3 V1.2.2 (2014-11)

ETSI TS 102 894-1 V1.1.1 (2013-08)

ETSI TS 102 894-2 V1.2.1 (2014-09)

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

12 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Part 3: Specifications of Decentralized Environmental Notification Basic

Part 1: Facility layer structure, functional requirements and specifications

<span id="page-11-4"></span>[12] Intelligent Transport Systems (ITS); Users and applications requirements;

<span id="page-11-10"></span>[13] Intelligent Transport Systems (ITS); Users and applications requirements; Part 2: Applications and facilities layer common data dictionary

<span id="page-12-1"></span>[14] Intelligent Transport System (ITS); Facilities layer function;

[16] Intelligent Transport Systems (ITS); OSI cross-layer topics;

[17] Intelligent Transport Systems (ITS); Vehicular Communications;

[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-12-2"></span>[15] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of

Part 11: Interface between networking and transport layer and facilities layer

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

<span id="page-12-3"></span>[20] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication requirements for

<span id="page-12-4"></span>[21] ISO/TS 19321 (2015): Intelligent transport systems -- Cooperative ITS --

<span id="page-12-5"></span>[22] ISO/TS 19091 (2017): Intelligent transport systems -- Cooperative ITS -- Using

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-11-6) shall be considered as additional and

V2I and I2V communications for applications related to signalized intersections

Dictionary of in-vehicle information (IVI) data structures

Part 3: Position and time facility specification"

Applications; Local Dynamic Map (LDM) ETSI EN 302 895 (V1.1.1) (2014-09)

ETSI TS 102 723-11 V1.1.1 (2013-11)

Sub-part 1: Basic Transport Protocol ETSI EN 302 636-5-1 V1.2.1 (2014-08)

ETSI EN 302 636-4-1 V1.2.1 (2014-07)

ETSI TS 103 301 V1.1.1(2016-11)

C2CCC\_RS\_2037\_BSP\_Requirements.docx

ETSI TS 102 890-3

GeoNetworking;

Functionality

<span id="page-12-6"></span>[19] C2C-CC BSP Requirement

infrastructure services

<span id="page-12-0"></span>**3.3 Related specification**

[\[3\]](#page-11-6) which is also valid for V2xFac.

required specification for V2xFac.

Part 5: Transport Protocols;

13 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

by Car-2-Car-Consortium and C-Roads platform.

**4.2 Applicability to car domains**

This specification is applicable to all car domains.

• The V2X modules follow the guidance regarding the Day-1 scenarios defined

<span id="page-13-2"></span>• Extensions to US, Japan, China regions are planned for the future releases.

<span id="page-13-1"></span>**4.1 Limitations**

14 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**5 Dependencies to other modules**

In development mode, the V2xFac module reports errors through the

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

Det\_ReportError function of the DET Module [\[4\].](#page-11-7)

**5.3 V2x Vehicle Data Provider**

<span id="page-14-3"></span>in-vehicle network is implementation specific.

these modules use.

<span id="page-14-1"></span>[8.3.1.](#page-29-1)

**5.4 V2x Proxy**

**5.5 V2x Applications**

**[SWS\_V2xFac\_00100]**).

are provided.

<span id="page-14-0"></span>This section describes the relations of the V2xFac module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xFac module and the V2xFac services that

The EcuM [\[5\]](#page-11-8) initializes the V2xFac module by calling V2xFac\_Init specified in

<span id="page-14-2"></span>The V2xFac module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface V2xFacVdp (see **[SWS\_V2xFac\_00094]**).

The V2x Proxy is an Application that listens to every CAM and DENM via the Sender-Receiver-Interfaces V2xApplRxIndicationCam and V2xApplRxIndicationDenm and transmits it to one or more ECU's via in-vehicle networks. The transmission via the

The V2xFac module delivers received DENM data to the V2x Applications by using

The V2xFac module delivers received CAM data to the V2x Applications by using the Sender-Receiver-Interface V2xApplRxIndicationCam (see **[SWS\_V2xFac\_00100]**).

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent

The V2xFac module delivers received IVIM data to the V2x Applications by using the Sender-Receiver-Interface V2xApplRxIndicationIvim (see [**SWS\_V2xFac\_00254**]).

the Sender-Receiver-Interface V2xApplRxIndicationDenm (see

15 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The V2xFac module delivers received MAPEM data to the V2x Applications by using

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[6\],](#page-11-9) see

The V2xFac module assumes a request primitive (see **[SWS\_V2xFac\_00092]**) to be

The V2xFac module delivers received SPATEM data to the V2x Applications by

using the Sender-Receiver-Interface V2xApplRxIndicationSpatem (see

the Sender-Receiver-Interface V2xApplRxIndicationMapem (see

**[SWS\_V2xFac\_00092]**) to be provided by the V2xBtp module.

provided by the Vehicle-2-X Management (V2xM) module.

[**SWS\_V2xFac\_00260**]).

<span id="page-15-0"></span>[**SWS\_V2xFac\_00268**]).

5.6 **AUTOSAR V2xBtp**

**5.7 AUTOSAR V2xM**

16 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

SWS\_V2xFac\_20168, SWS\_V2xFac\_20185, SWS\_V2xFac\_20215, SWS\_V2xFac\_20256, SWS\_V2xFac\_20257, SWS\_V2xFac\_20313

SWS\_V2xFac\_20215, SWS\_V2xFac\_20291

SWS\_V2xFac\_20285, SWS\_V2xFac\_20286, SWS\_V2xFac\_20287, SWS\_V2xFac\_20288, SWS\_V2xFac\_20289, SWS\_V2xFac\_20302, SWS\_V2xFac\_20303, SWS\_V2xFac\_20304, SWS\_V2xFac\_20305, SWS\_V2xFac\_20306, SWS\_V2xFac\_20307, SWS\_V2xFac\_20308

SWS\_V2xFac\_00231, SWS\_V2xFac\_20292, SWS\_V2xFac\_20294, SWS\_V2xFac\_20295, SWS\_V2xFac\_20296, SWS\_V2xFac\_20297

SWS\_V2xFac\_00246, SWS\_V2xFac\_00247, SWS\_V2xFac\_00254, SWS\_V2xFac\_91603,

SWS\_V2xFac\_00248, SWS\_V2xFac\_00257,

SWS\_V2xFac\_00247, SWS\_V2xFac\_00256, SWS\_V2xFac\_00260, SWS\_V2xFac\_91600,

SWS\_V2xFac\_00247, SWS\_V2xFac\_00264, SWS\_V2xFac\_00268, SWS\_V2xFac\_91606,

<span id="page-16-0"></span>**6 Requirements traceability**

pre-compile configuration

V2X system shall follow additional guidance given by C2C-CC requirements

applications to deactivate transmission of CAMs

manage the life time of all

send messages with valid

Layer shall handle DENM

Layer shall generate traces

service shall be compliant to

service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service

layer shall support receiving

layer shall support receiving

layer shall support receiving SPAT extended messages

MAPEM messages

V2X system shall follow additional guidance given by C-Roads requirements

ETSI Specification of Cooperative Awareness

provide functionality for generating traces and path

SRS\_BSW\_00345 BSW Modules shall support

SRS\_V2X\_00010 The implementation of the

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

SRS\_V2X\_10003 The V2X system's Facility

SRS\_V2X\_10004 The V2X system's Facility

IVI messages

SRS\_V2X\_00693 The V2X system shall

repetition

DENM packets

postion and time

and path histories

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

SWS\_V2xFac\_91601

SWS\_V2xFac\_91607

17 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-17-0"></span>**7 Functional specification**

Decentralized Environmental Notification (DEN).

(SRS\_V2X\_00741)

**[SWS\_V2xFac\_00264]**

**7.1 Startup behavior**

**[SWS\_V2xFac\_00001]**⌈

**[SWS\_V2xFac\_00004]** ⌈

RLT and TLM services.⌋ ( )

⌋()

the internal states of the V2xFac module.

BTP port number Service 2001 CA 2002 DEN 2003 RLT 2004 TLM 2006 IVI

The V2xFac module operates the basic services Cooperative Awareness (CA) and

**[SWS\_V2xFac\_00231]** ⌈ The V2xFac module shall implement the CA Basic Service as specified in [\[10\]](#page-11-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_00711)

**[SWS\_V2xFac\_00232]** ⌈ The V2xFac module shall implement the DEN Basic

**[SWS\_V2xFac\_00246]** ⌈ The V2xFac module shall implement the IVI Service as specified in [\[20\]](#page-12-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_10001)

[**SWS\_V2xFac\_00247**] ⌈ The V2xFac module shall use the following BTP ports:

**[SWS\_V2xFac\_00256]** ⌈ The V2xFac module shall implement the RLT Service as specified in [\[20\]](#page-12-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_10003)

The V2xFac module shall implement the TLM Service as specified in [\[20\]](#page-12-3) unless

The function V2xFac\_Init (refer to chapter 8.3.2) of the V2xFac shall initialize

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X

Management (V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

The function V2xFac\_Init shall initialize the basic services CA and DEN and the IVI,

Service as specified in [\[11\]](#page-11-5) unless specified otherwise in this document ⌋

⌋ (SRS\_V2X\_10001, SRS\_V2X\_10003, SRS\_V2X\_10004)

<span id="page-17-1"></span>specified otherwise in this document (SRS\_V2X\_10004)

18 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-18-0"></span>**7.2 General Format Specification** 

compliant to [\[13\]](#page-11-10) ⌋ (SRS\_V2X\_00010)

**7.3 CA Functional Specification** 

V2xFac\_V2xM\_SetCaBsOperation API.⌋ ( )

<span id="page-18-2"></span>**7.3.1 CA Initialization, Activation and Deactivation**

For details see [\[10\]](#page-11-3) chapter 6.1.

**[SWS\_V2xFac\_00116]** ⌈

**[SWS\_V2xFac\_00006]** ⌈

**[SWS\_V2xFac\_00008]** ⌈

**[SWS\_V2xFac\_00009]** ⌈

value T\_GenCamMax.

For details se[e\[10\]](#page-11-3) chapter 5.3.5

For details see [\[10\]](#page-11-3) chapter 6.1.3

(SRS\_V2X\_00214)

⌋ ( )

The data elements which constitute the content of the CAM and DENM shall be

The data elements which constitute the content of the IVIM shall be compliant to [\[21\]](#page-12-4)

The data elements which constitute the content of the MAPEM shall be compliant to

The data elements which constitute the content of the SPATEM shall be compliant to

The path history shall be cleared when the sending functionality is enabled via the

CA basic service initialization shall enable the transmission of CAM messages⌋

for the frequency management for CAMs according to T\_GenCamMax [\[10\].](#page-11-3)

The function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[10\]](#page-11-3) needed

**[SWS\_V2xFac\_20313]**⌈

**[SWS\_V2xFac\_00248]** ⌈

⌋ (SRS\_V2X\_10002)

**[SWS\_V2xFac\_00257]**

[\[22\]](#page-12-5) ( SRS\_V2X\_10002)

**[SWS\_V2xFac\_00265]**

<span id="page-18-1"></span>[\[22\]](#page-12-5) ( SRS\_V2X\_10002)

19 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function V2xFac\_Init shall initialize the parameter T\_GenCam [\[10\]](#page-11-3) to the default

⌋ ( )

value 0.

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

**[SWS\_V2xFac\_00010]** ⌈

**[SWS\_V2xFac\_00011]** ⌈

**[SWS\_V2xFac\_00014]** ⌈

**[SWS\_V2xFac\_00015]** ⌈

**[SWS\_V2xFac\_00016]** ⌈

**[SWS\_V2xFac\_20294]**⌈

**[SWS\_V2xFac\_20295]**⌈

V2xBtp\_Transmit (see chapter [8.6.1\)](#page-36-3).

V2xFac\_RxIndication (see chapter [8.4\)](#page-33-1).

For details see [\[10\]](#page-11-3) chapter 6.1.3

20 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The MAX\_DDISTANCE [\[19\]](#page-12-6) representing the delta distance (in meters) between two

The MAX\_DANGLE [\[19\]](#page-12-6) representing the delta angle (in degrees) between two

generation rules checks shall use a value of 4 meters. ⌋ (SRS\_V2X\_00711)

generation rules checks shall use a value of 4°. ⌋ (SRS\_V2X\_00711)

The function V2xFac\_Init shall initialize the parameter N\_GenCam [\[10\]](#page-11-3) to the default

The function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[10\]](#page-11-3) to the

default value equal to the configuration parameter T\_GenCamMin [\[10\].](#page-11-3)

<span id="page-19-0"></span>**7.3.2 CAM Generation, Sending and Receiving, Frequency Management**

The CA basic service shall periodically generate CAMs controlled by a CAM

The generated CAMs shall be transmitted by the V2xBtp using the API function

frequency management (For details see [\[10\]](#page-11-3) chapter 6.1.3.)

The CA basic service shall receive CAMs via the callback function

21 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by PathHistory shall be only made if

The MAX\_DSPEED [\[19\]](#page-12-6) representing the delta speed between two generation rules

The adjustable N\_GenCam parameter (see [\[10\]\)](#page-11-3) specified in the CAM Generation

The V2xFac module shall transmit CAM messages as long as position and time

Generation of CA messages for road side units (RSU-ITS) is currently not supported

The CAM generation shall follow time requirements according to [\[10\]](#page-11-3) chapter 6.1.5.

The V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2 seconds and other

For details about CAM data format refer to to the following ETSI documents:

See [\[10\]](#page-11-3) Annex B: Description for data elements and data frames

checks shall use a value of 0,5 m/s. ⌋ (SRS\_V2X\_00711)

<span id="page-20-0"></span>information are available. ⌋ (SRS\_V2X\_00291)

messages within the last time of 10 minutes.

See [\[10\]](#page-11-3) Annex A: ASN.1 specification of CAM

either of the following conditions is fulfilled:

<span id="page-20-2"></span>**7.3.5 CAM Format Specification** 

Frequency Management shall be set to 0 for the V2xFac module. ⌋

**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

**[SWS\_V2xFac\_20296]**⌈

**[SWS\_V2xFac\_20297]**⌈

**[SWS\_V2xFac\_20291]**⌈

**7.3.4 CAM Time Requirement**

**[SWS\_V2xFac\_00019]** ⌈

**[SWS\_V2xFac\_20168]** ⌈

⌋ (SRS\_V2X\_00010)

See [\[10\]](#page-11-3) chapter 7

parameter [\[19\]\)](#page-12-6).

See [\[13\]](#page-11-10) Annex A, Annex B

**[SWS\_V2xFac\_20285]** ⌈

(SRS\_V2X\_00711)

<span id="page-20-1"></span>by AUTOSAR.

⌋ ( )

- the vehicle has not yet physically covered the distance with its current

the PathHistory still does not reach 200m.

The PathHistory in CAMs shall cover at most 500 m.

geographical locations leading to the current vehicle position.

distance below the 200 m lower limit.

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20292]**⌈

**[SWS\_V2xFac\_20256]**⌈

<span id="page-21-0"></span>0x50 ⌋ (SRS\_V2X\_00010)

**[SWS\_V2xFac\_20289]** ⌈

CAM shall be fixed to the maximum value..

**7.4 DEN Functional Specification**

CAM.

**[SWS\_V2xFac\_20288]** ⌈

**[SWS\_V2xFac\_20286]** ⌈

**[SWS\_V2xFac\_20287]** ⌈

pseudonym (e.g., after vehicle startup or right after pseudonym change when

- the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

The V2xFac module shall send PathDeltaTime in every PathPoint of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list of actually travelled

In cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall still be updated with every

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-11-10) the PathDeltaTime of the first PathPoint in the

The traffic class value for CAM messages shall be set to 2. ⌋ (SRS\_V2X\_00711)

The V2xFac module shall use a Single Hop Broadcasting (SHB) header on all CAM packets it sends. Therefore, the value of the transportType parameter shall be set to

22 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

applications in order to receive the application request for DENM transmission and to

As defined in ETSI documents (See [\[11\]](#page-11-5) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S

provide the received DENM content to the ITS-S applications.

<span id="page-22-0"></span>**7.4.1 DEN Initialization**

**[SWS\_V2xFac\_00025]**⌈

**[SWS\_V2xFac\_00027]**⌈

**[SWS\_V2xFac\_00028]**⌈

**7.4.4 DENM Repetition**

**[SWS\_V2xFac\_00029]**⌈

<span id="page-22-4"></span>⌋ (SRS\_V2X\_00301)

See [\[11\]](#page-11-5) chapter 7,

basic service.

<span id="page-22-1"></span>⌋ ( )

<span id="page-22-2"></span>⌋()

<span id="page-22-3"></span>⌋ ( )

For details see [\[11\]](#page-11-5) chapter 8.2.1.6

V2xFacDenBs (see chapter [8.7.2.1\)](#page-40-1).

For details see [\[11\]](#page-11-5) chapter 5.3 and 8.2

**7.4.3 DENM Reception Management**

For Details see [\[11\]](#page-11-5) chapter 5.3 and 8.4

AUTOSAR service interface V2xApplRxIndicationDenm.

available to the V2X Applications.

For details see [\[11\]](#page-11-5) chapter 6.1.2.3

<span id="page-22-5"></span>See [\[11\]](#page-11-5) chapter 5.3 and 8.3

**7.4.6 DENM Format Specification**

**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[11\]](#page-11-5) Annex A: ASN.1 specification of DENM

**7.4.2 DENM Transmission Management**

23 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function V2xFac\_Init shall initialize an empty originating ITS-S message table.

The DEN basic service is triggered by the V2x-Application via its service operations

The function parameter "EventID" given by the above mentioned operations shall be

Upon receiving a DENM, the DEN basic service makes the content of the DENM

Received DENMs shall be sent to the upper application layer via their standardized

In between two consequent DENM updates, a DENM may be repeated by the DEN

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

TriggerEvent, UpdateEvent or TerminateEvent from the service interface

mapped by the DEN basic service to the actionID generated for DENMs.

See [\[11\]](#page-11-5) Annex B: Description for data elements and data frames

covering a distance of at least 600 m (K\_PHDISTANCE\_M parameter).

The path history field inside the DEN messages shall contain Trace data elements

- the vehicle has not yet physically covered the distance with its current

An exception to the minimum covered distance by Traces shall be only made if either

pseudonym (e.g., after vehicle startup or right after pseudonym change when

Only in the above two cases the vehicle may send Traces information covering a

The V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list of actually travelled

geographical locations leading to the event position. In its simplest form this is the same as the PathHistory at that time instant, which is recommended to be used.

The PathDeltaTime data elements of the PathPoints in the first DENM traces element

shall only be updated if the DENM is updated. Furthermore, the cases in which DENM Updates are triggered shall be specified on a case-by-case basis in the

In cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint of the first

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g.

DENM traces element shall still be updated with every DEN\_Update.

- the maximum number of PathPoints is used while the overall length covered by

See [\[13\]](#page-11-10) Annex A, Annex B

of the following conditions is fulfilled:

distance below the 600 m lower limit.

the PathHistory still does not reach 200m.

The Traces in the DENMs shall cover at most 1000 m**.**

**[SWS\_V2xFac\_20302]** ⌈

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20307]** ⌈

**[SWS\_V2xFac\_20306]** ⌈

**[SWS\_V2xFac\_20305]** ⌈

corresponding Triggering Conditions [17].

adverse weather warning, this is not the case.

**[SWS\_V2xFac\_20303]** ⌈

**[SWS\_V2xFac\_20304]** ⌈

24 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

When standing for a long time, the PathDeltaTime of the first PathPoint of the first

Additional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-path routes)

The traces and path histories used by the V2xFac module shall be generated using the Design Method One as specified in the VSC-A Final Report [18]: Appendix B-2. The V2xFac module shall use the generation method with the following settings:

· (according to IUGG - International Union of

The V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it sends. Therefore, the value of the transportType parameter shall be set to 0x40 ⌋

The V2xFac module shall set the maxPacketLifetime parameter of the packets

C2C-CC White Paper Information quality/event detection ⌋ (SRS\_V2X\_00259)

transport parameters TxParams of all GBC packets to the minimum of ValidityDuration and RepetitionInterval (LifeTime=min(ValidityDuration,

Geodesy and Geophysics), used for great-circle or orthodromic distance

DENM traces element shall be fixed to the maximum value specified in [8]. Therefore, PathPoints do not "fall out" of the first DENM traces element when

standing for a long time. ⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20308]** ⌈

⌋ (SRS\_V2X\_00693)

· ·

calculation:

⌋ (SRS\_V2X\_00318)

(SRS\_V2X\_00010)

**[SWS\_V2xFac\_20257]**⌈

**[SWS\_V2xFac\_20259]**⌈

**[SWS\_V2xFac\_20318]** ⌈

and they shall not include the PathDeltaTime.

· , where

· Maximum distance between concise path points,

25 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

RepetitionInterval)), where ValidityDuration and RepetitionInterval are defined inside

<span id="page-25-0"></span>**7.5 IVI Functional Specification**

**7.5.1 IVIM Reception Management**

**[SWS\_V2xFac\_00249]** ⌈

For Details see [\[20\]](#page-12-3) chapter 7

**7.5.2 IVIM Format Specification**

See [\[20\]](#page-12-3) Annex C: ASN.1 specification of IVIM

<span id="page-25-3"></span>See [\[21\]](#page-12-4) Description for data elements

**7.6 RLT Functional Specification**

**7.6.1 MAPEM Reception Management**

AUTOSAR service interface V2xApplRxIndicationMapem.

available to the V2X Applications.

<span id="page-25-5"></span>For Details see [\[20\]](#page-12-3) chapter 6 ()

**7.6.2 MAPEM Format Specification**

V2X Applications.

See [\[20\]](#page-12-3) Chapter 7

<span id="page-25-4"></span>applications.

documents:

See [\[20\]](#page-12-3) chapter 6,

**[SWS\_V2xFac\_00258]**

<span id="page-25-2"></span>⌋ ( )

<span id="page-25-1"></span>order to provide them the received IVIM content.

AUTOSAR service interface V2xApplRxIndicationIvim.

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 7) the IVI service is a facilities layer entity that implements the IVIM reception. It interfaces with ITS-S applications in

Upon receiving a IVIM, the IVI service makes the content of the IVIM available to the

Received IVIMs shall be sent to the upper application layer via their standardized

For details about IVIM data format refer to the following ETSI and ISO documents:

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 6) the RLT service is a facilities layer entity that implements the MAPEM message reception. It interfaces with ITS-S

applications in order to provide the received MAPEM content to the ITS-S

Upon receiving a MAPEM, the RLT service makes the content of the MAPEM

For details about MAPEM data format refer to the following ETSI and ISO

Received MAPEMs shall be sent to the upper application layer via their standardized

26 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

See [\[20\]](#page-12-3) Annex B: ASN.1 specification of MAPEM

As defined in ETSI documents (See [\[20\]](#page-12-3) chapter 5) the TLM service is a facilities layer entity that implements the SPAT extended message reception. It interfaces with ITS-S applications in order to provide the received SPATEM content to the ITS-S

Upon receiving a SPATEM, the TLM service makes the content of the SPATEM

Received SPATEMs shall be sent to the application layer via their standardized

For details about SPATEM data format refer to the following ETSI and ISO

Facilities layer shall clear the own station's path history cache (used to fill into new

Traces and path history data shall only be generated when position confidence and

messages) when the security entity changes its pseudonym identity.

ITS time information are available⌋ (SRS\_V2X\_00010,SRS\_V2X\_00291)

<span id="page-26-0"></span>See [\[22\]](#page-12-5) Description for data elements

<span id="page-26-1"></span>applications.

documents:

See [\[20\]](#page-12-3) chapter 5,

**7.8 Path History** 

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xFac\_20185]** ⌈

**[SWS\_V2xFac\_20215]** ⌈

<span id="page-26-4"></span>**7.9 Error classification**

<span id="page-26-5"></span>**7.9.1 Development Errors**

**[SWS\_V2xFac\_00031]**

⌈

**[SWS\_V2xFac\_00266]**

**7.7 TLM Functional Specification**

**7.7.1 SPATEM Reception Management**

AUTOSAR service interface V2xApplRxIndicationSpatem.

See [\[20\]](#page-12-3) Annex A: ASN.1 specification of SPATEM

available to the V2X Applications.

<span id="page-26-2"></span>For details see [\[20\]](#page-12-3) chapter 5 ()

**7.7.2 SPATEM Format Specification**

<span id="page-26-3"></span>See [\[22\]](#page-12-5) Description for data elements

27 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Type of error Related error code Value [hex]*

V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

V2XFAC\_E\_PARAM 0x01

V2XFAC\_E\_PARAM\_POINTER 0x02

V2XFAC\_E\_UNINIT 0x04

API service called with

API service called with

API function called before the V2xFac module has been fully initialized

<span id="page-27-0"></span>**7.9.2 Runtime Errors**

<span id="page-27-1"></span>**7.9.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-27-2"></span>**7.9.4 Production Errors**

<span id="page-27-3"></span>There are no production errors.

**7.9.5 Extended Production Errors**

There are no extended production errors.

wrong parameter

invalid pointer

⌋ ( )

28 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-28-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

StandardTypes.h Std\_VersionInfoType

Rte\_V2xM\_Type.h V2xM\_SecReportType V2x\_GeneralTypes.h V2x\_GnAddressType

V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_TrafficClassIdType

V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType

V2xFac\_DDD

V2xFac\_Node V2xFac\_Offset V2xFac\_Scale V2xFac\_month

V2xFac\_LaneAttributes

*Module Header File Imported Type* Std\_Types StandardTypes.h Std\_ReturnType

V2xBtp V2xBtp.h V2xBtp\_TxParamsType V2x\_GeneralTypes Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType

<span id="page-28-1"></span>**8.1 Imported types** 

**[SWS\_V2xFac\_00032]** ⌈

**8.2 Type definitions**

**[SWS\_V2xFac\_00034]** ⌈

*Type:* Structure

<span id="page-28-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name:* V2xFac\_RxParamsType

UNDEFINED TYPES

<span id="page-28-2"></span>⌋ ()

29 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Element:* uint16 destinationPort Identifies the protocol

V2x\_GnAddressType destinationAddress Destination address for

V2x\_GnDestinationType destinationType Select which destination

V2x\_GnLongPositionVectorType sourcePositionVector Geographical position for

V2x\_GnDestinationAreaType destinationArea Destination area for

AUTOSAR CP Release 4.4.0

entity at the ITS facilities layer at the destination of a

GeoBroadcast/GeoAnycast

type (destinationAddress or destinationArea is used

the source of the received GeoNetworking packet.

BTP packet.

packet.

GeoUnicast packet

for this packet).

V2x\_SecReportType securityReport Result information from the

uint64 certificateId Identification of source

uint8[4] SspBits Sender permissions uint8 SspLength Sender permissions length V2x\_TrafficClassIdType trafficClass Traffic class, with which

uint16 remPacketLifetime Remaining lifetime of the

*Description:* Wraps GeoNetworking parameters from V2xBtp

void\* CfgPtr

*Parameters (in):* CfgPtr Points to a null pointer.

V2xFac.h

**8.3 Function definitions**

*Syntax:* void V2xFac\_Init(

)

None

*Description:* Initializes the V2xFac module.

<span id="page-29-1"></span>**8.3.1 V2xFac\_Init**

**[SWS\_V2xFac\_00082]** ⌈ *Service name:* V2xFac\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* V2xFac.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:*

<span id="page-29-0"></span>⌋ ()

30 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

through the

layers.

layers.

source.

packet in [s].

security operations for decryption and verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing

GeoNetworking and BTP

certificate, for example the certificate hash. This parameter is supplied by the V2xM and forwarded up to the ITS Facilities layer passing through the GeoNetworking and BTP

the GeoNetworking packet was generated by the

<span id="page-30-0"></span>**8.3.2 V2xFac\_GetVersionInfo**

*Service name:* V2xFac\_GetVersionInfo

)

None

*Syntax:* void V2xFac\_GetVersionInfo(

*Description:* Returns the version information of this module.

**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service name:* V2xFac\_V2xM\_PreparePseudonymChange

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

If V2xFacDevErrorDetect is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code V2XFAC\_E\_PARAM\_POINTER shall be reported to the

const V2x\_PseudonymType\* PseudonymPtr

E\_NOT\_OK: pseudonym change rejected

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange(

*Parameters (in):* PseudonymPtr The Pseudonym provided by V2xM

*Description:* By this API primitive the V2xFac module gets an indication that the given

Pseudonym and hereby the StationId is about to be changed

The function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used for packet transmission. ⌋()

*Return value:* Std\_ReturnType E\_OK: operation successful

**[SWS\_V2xFac\_00084]** ⌈

*Service ID[hex]:* 0x02

*Return value:* None

*Available via:* V2xFac.h

**[SWS\_V2xFac\_00085]** ⌈

**[SWS\_V2xFac\_00086]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

**[SWS\_V2xFac\_00136]** ⌈

**[SWS\_V2xFac\_00137]** ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* V2xFac\_V2xM.h

)

None

<span id="page-30-1"></span>DET module. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

31 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

PseudonymPtr for being valid. If the check fails, the function shall raise the

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: operation successful

change and the change is to be committed.

*Description:* This function is called by the V2xM when all modules are OK with the pseudonym

The function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the GeoNetworking Address

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

E\_NOT\_OK: operation failed

**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service name:* V2xFac\_V2xM\_CommitPseudonymChange

void

)

None

If development error detection is enabled: the function shall check the parameter

development error V2XFAC\_E\_PARAM\_POINTER otherwise (if DET is disabled)

E\_NOT\_OK. ⌋()

**[SWS\_V2xFac\_00138]** ⌈

<span id="page-31-0"></span>return E\_NOT\_OK. ⌋()

**[SWS\_V2xFac\_00140]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Parameters (out):* None

**[SWS\_V2xFac\_00141]** ⌈

for subsequent API calls. ⌋()

<span id="page-31-1"></span>V2xFac\_V2xM\_PreparePseudonymChange.

**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service name:* V2xFac\_V2xM\_AbortPseudonymChange

**[SWS\_V2xFac\_00142]** ⌈

**[SWS\_V2xFac\_00144]** ⌈

E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* V2xFac\_V2xM.h

32 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange(

E\_NOT\_OK: operation failed

void

*Return value:* Std\_ReturnType E\_OK: operation successful

*Description:* This function is called by the V2xM when not all modules are OK with the pseudonym change and the change is to be rolled back.

The function V2xFac\_V2xM\_AbortPseudonymChange shall roll back the prepared

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

)

None

<span id="page-32-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

*Service name:* V2xFac\_V2xM\_SetTGenCamDcc

*Syntax:* void V2xFac\_V2xM\_SetTGenCamDcc(

TGenCamDcc value.

uint16 TGenCamDcc

*Parameters (in):* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

*Description:* By this API primitive the V2xFac module gets an indication of the current

The function V2xFac\_V2xM\_SetTGenCamDcc shall set the TGenCamDcc for

**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

)

None

*Service ID[hex]:* 0x05

*Parameters (in):* None

*Parameters (out):* None

**[SWS\_V2xFac\_00145]** ⌈

pseudonym change. ⌋()

**[SWS\_V2xFac\_00146]** ⌈

**[SWS\_V2xFac\_00148]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00149]** ⌈

subsequent API calls. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* V2xFac\_V2xM.h

E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* V2xFac\_V2xM.h

33 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

TRUE: CaBs enbaled

34 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

uint16 TransactionId16

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

**[SWS\_V2xFac\_00150]** ⌈

**[SWS\_V2xFac\_00152]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00153]** ⌈

**[SWS\_V2xFac\_00154]** ⌈

*Parameters (inout):*

Service. ⌋()

<span id="page-33-1"></span>E\_NOT\_OK. ⌋()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

)

None

*Available via:* V2xFac\_V2xM.h

**8.4 Call-back notifications**

**8.4.1 V2xFac\_TxConfirmation**

*Service name:* V2xFac\_TxConfirmation

)

**[SWS\_V2xFac\_00087]** ⌈

<span id="page-33-2"></span>This is a list of functions provided for other modules.

*Syntax:* void V2xFac\_TxConfirmation(

*Service name:* V2xFac\_V2xM\_SetCaBsOperation

*Syntax:* void V2xFac\_V2xM\_SetCaBsOperation(

boolean OperationState

*Parameters (in):* OperationState FALSE: CaBs disabled

state of the CA Basic Service.

*Description:* By this API primitive the V2xFac module gets an indication of the current operation

The function V2xFac\_V2xM\_SetCaBsOperation shall enable or disable the CA Basic

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

<span id="page-33-0"></span>E\_NOT\_OK. ⌋()

*Service ID[hex]:* 0x08

*Parameters (out):* None *Return value:* None

*Available via:* V2xFac.h

**[SWS\_V2xFac\_00156]** ⌈

**8.4.2 V2xFac\_RxIndication**

*Service name:* V2xFac\_RxIndication

)

None

development error V2XFAC\_E\_UNINIT. ⌋()

**[SWS\_V2xFac\_00088]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

*Available via:* V2xFac.h

**[SWS\_V2xFac\_00158]** ⌈

**[SWS\_V2xFac\_00159]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

<span id="page-34-0"></span>development error V2XFAC\_E\_UNINIT. ⌋()

*Syntax:* void V2xFac\_RxIndication(

35 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description:* This API primitive is called by the V2xBtp module providing the data and the

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

GeoNetworking parameters of a received BTP packet to V2xFac module.

*Parameters (in):* TransactionId16 TransactionId of the packet that has been transmitted

*Description:* By this API primitive the V2xFac module gets a confirmation that the V2X message with a certain ID was send successfully.

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

const V2xFac\_RxParamsType\* ReceiveParams,

TransactionId32 ID of the received packet. This ID is created in the V2xGn module

and handed up in the protocol stack to be used for verification on

uint32 TransactionId32,

demand. ReceiveParams Wraps RxIndication parameters Length Length of the data pointed by DataPtr. DataPtr Payload of the received BTP packet.

const uint8\* DataPtr

uint16 Length,

If development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

development error V2XFAC\_E\_PARAM\_POINTER. ⌋()

<span id="page-35-0"></span>error V2XFAC\_E\_PARAM\_POINTER. ⌋()

**[SWS\_V2xFac\_00160]** ⌈

**[SWS\_V2xFac\_00090]** ⌈

*Service ID[hex]:* 0x0a

**[SWS\_V2xFac\_00091]** ⌈

*Service ID[hex]:* 0x0b

**[SWS\_V2xFac\_91603]** ⌈

*Service ID[hex]:* 0x0c

⌋ (SRS\_V2X\_10001)

**[SWS\_V2xFac\_00251**]

<span id="page-35-2"></span>⌋ ()

<span id="page-35-3"></span>⌋ ()

**8.5 Scheduled functions**

<span id="page-35-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

)

**8.5.2 V2xFac\_DenBs\_MainFunction**

)

*Available via:* V2xFac\_SchM.h

**8.5.3 V2xFac\_IviS\_MainFunction**

)

*Available via:* SchM\_V2xFac.h

*Service name:* V2xFac\_IviS\_MainFunction

*Syntax:* void V2xFac\_IviS\_MainFunction( void

*Description:* This is the main processing function of the IVI service.

*Service name:* V2xFac\_DenBs\_MainFunction

*Syntax:* void V2xFac\_DenBs\_MainFunction( void

*Available via:* V2xFac\_SchM.h

*Service name:* V2xFac\_CaBs\_MainFunction

*Syntax:* void V2xFac\_CaBs\_MainFunction( void

*Description:* This is the main processing function of the CA basic service

*Description:* This is the main processing function of the DEN basic service.

36 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The function shall process the received IVI service as described in chapter 7.5. ()

<span id="page-36-0"></span>**8.5.4 V2xFac\_RltS\_MainFunction**

)

**8.5.5 V2xFac\_TlmS\_MainFunction**

)

*Service name:* V2xFac\_TlmS\_MainFunction

*Syntax:* void V2xFac\_TlmS\_MainFunction( void

*Available via:* SchM\_V2xFac.h

*Service name:* V2xFac\_RltS\_MainFunction

*Syntax:* void V2xFac\_RltS\_MainFunction( void

*Description:* This is the main processing function of the RLT service.

*Description:* This is the main processing function of the TLM service.

<span id="page-36-1"></span>The function shall process the received RLT service as described in chapter 7.6. ()

<span id="page-36-2"></span>The function shall process the received TLM service as described in chapter 7.7. ()

<span id="page-36-3"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

*File*

**[SWS\_V2xFac\_91600]** ⌈

*Service ID[hex]:* 0x0d

⌋ (SRS\_V2X\_10003)

[**SWS\_V2xFac\_00271**]

**[SWS\_V2xFac\_91606]** ⌈

*Service ID[hex]:* 0x0e

*Available via:* -- ⌋ (SRS\_V2X\_10004)

[**SWS\_V2xFac\_00272**]

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_V2xFac\_00092]** ⌈

*API function Header* 

37 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the V2X-Stack.

*Description*

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical points

V2xM\_CalcHeadingInTolerance V2xM.h Calculates if difference of heading values are within a tolerance value

V2xM\_GetPositionAndTime V2xM.h Provides the instantaneous position information.

sending a BTP-PDU to the peer BTP entity.

on earth with the assumption that they are on elevation 0.

V2xBtp\_Transmit V2xBtp.h This API is called by the V2xFac module to request

V2xFac that receives this information via CAM messages.

V2xM\_SetTollingZoneInformationV2xM.h Set available tolling zone information. This is done from

This chapter defines all external interfaces which are required to fulfill an optional

The V2xFac requires an interface V2xFacVdp as defined below to get data from the

Type V2xFac\_CoopAwarenessType

Det\_ReportError Det.h Service to report development errors.

Comment Interface to receive data from VDP application

Variation --

vdpData

**8.7.1.2 V2xApplRxIndicationCam**

<span id="page-37-0"></span>⌋ ()

<span id="page-37-1"></span>⌋ ()

⌋()

**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_V2xFac\_00093]** ⌈

**8.7 Service Interfaces**

**8.7.1.1 V2xFacVdp [SWS\_V2xFac\_00094]** ⌈

**[SWS\_V2xFac\_00095]** ⌈

IsService false

Variation --

**[SWS\_V2xFac\_00100]** ⌈

**[SWS\_V2xFac\_00101]** ⌈

Data Elements

⌋ ()

⌋()

Name V2xFacVdp

VDP application.

<span id="page-37-2"></span>**8.7.1 Sender-Receiver-Interfaces**

*API function Header File Description*

38 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

For the V2X\_Facilities an interface V2xApplRxIndicationCam shall be provided as defined below to provide the capability of delivering received CAMs to applications.

39 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

For the V2X\_Facilities an interface V2xApplRxIndicationIvim shall be provided as defined below to provide the capability of delivering received IVIMs to applications.

Name V2xApplRxIndicationCam

**8.7.1.3 V2xApplRxIndicationDenm**

Name V2xApplRxIndicationDenm

**8.7.1.4 V2xApplRxIndicationIvim**

Name V2xApplRxIndicationIvim

Comment Deliver received IVIMs to Applications

Comment Deliver received DENMs to Applications

DenmData

Variation --

IsService true

Variation --

**[SWS\_V2xFac\_00234]** ⌈

**[SWS\_V2xFac\_00235]** ⌈

IsService true

Variation --

**[SWS\_V2xFac\_00254]**

**[SWS\_V2xFac\_91604]** ⌈

IsService true

Variation --

(SRS\_V2X\_10001)

Data Elements

⌋ **()** 

Data Elements

⌋ ()

⌋()

Comment Deliver received CAMs Applications

CamData

Variation --

Type V2xFac\_CamMessageRootType

For the V2X\_Facilities an interface V2xApplRxIndicationDenm shall be provided as defined below to provide the capability of delivering received DENMs to applications.

Type V2xFac\_DenmMessageRootType

40 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Type V2xFac\_SpatemDataType

Data Elements

⌋ **(SRS\_V2X\_10001)** 

**[SWS\_V2xFac\_00260]**

**[SWS\_V2xFac\_91601]** ⌈

IsService true

Variation --

Data Elements

⌋ (SRS\_V2X\_10003)

**[SWS\_V2xFac\_00268]**

**[SWS\_V2xFac\_91607]** ⌈

IsService true

Variation --

Data Elements

applications. ( SRS\_V2X\_10004)

applications. ( SRS\_V2X\_10003)

IvimData

**8.7.1.5 V2xApplRxIndicationMapem**

Name V2xApplRxIndicationMapem

**8.7.1.6 V2xApplRxIndicationSpatem**

Name V2xApplRxIndicationSpatem

Comment Deliver received SPATEMs to Applications

SpatemData

Comment Deliver received MAPEMs to Applications

MapemData

Variation --

Variation --

defined below to provide the capability of delivering received MAPEMs to

Type V2xFac\_IvimDataType

For the V2X\_Facilities an interface V2xApplRxIndicationMapem shall be provided as

Type V2xFac\_MapemDataType

For the V2X\_Facilities an interface V2xApplRxIndicationSpatem shall be provided as

defined below to provide the capability of delivering received SPATEMs to

41 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Pre-filled DENM message structure,

including the ActionID from

TriggerEvent

Variation --

<span id="page-40-1"></span>The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the

The V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and terminating

⌋ (SRS\_V2X\_10004)

following operations.

**[SWS\_V2xFac\_00098]** ⌈

**[SWS\_V2xFac\_00099]** ⌈

IsService true

Variation --

Possible Errors

Operations

TerminateEvent

Variation --

Name V2xFacDenBs

Comment Service of V2xFac module basic service DEN

0 E\_OK

Parameters EventData Comment

1 E\_NOT\_OK

2 E\_ACTION\_ID\_NONEXISTENT

3 E\_DENM\_UNCONSTRUCTABLE

4 E\_DENM\_TIME\_OUT

Comments Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

DENMs).

⌋()

<span id="page-40-0"></span>**8.7.2 Client-Server-Interfaces**

**8.7.2.1 V2xFacDenBs**

• TriggerEvent • UpdateEvent

• TerminateEvent

Type V2xFac\_DenMsgType

Comment Duration of the DENM repetition in units of milliseconds

Comment Interval of DENM repetition in units of

Destination area for DENM

Type V2xFac\_GnDestinationAreaType

Comment GN traffic class of the DENM as

Type V2xFac\_TrafficClassIdType

Type V2xFac\_ActionIdType

defined in ETSI EN 302 636-4-1

The DEN basic service returns the actionID or other applicable identifier created by the DEN basic service to the requesting ITS-S application

dissemination as specified in ETSI EN

milliseconds

302 931.

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint16

Variation --

Direction IN

Variation --

Direction IN

Variation --

Direction IN

Comment

Variation --

Direction OUT

E\_ACTION\_ID\_NONEXISTENT ActionID provided for Update/Termination does not

Comment

RepetitionDuration

RepetitionInterval

DestinationArea

TrafficClass

ActionID

Possible Errors

42 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

exist

E\_OK Operation successful

E\_NOT\_OK --

Comment Pre-filled DENM message structure

Comment Duration of the DENM repetition in units of milliseconds

Comment Interval of DENM repetition in units of

Destination area for DENM

Type V2xFac\_GnDestinationAreaType

Comment GN traffic class of the DENM as

Type V2xFac\_TrafficClassIdType

Type V2xFac\_ActionIdType

defined in ETSI EN 302 636-4-1

The DEN basic service returns the actionID or other applicable identifier created by the DEN basic service to the requesting ITS-S application

dissemination as specified in ETSI EN

milliseconds

302 931.

Type V2xFac\_DenMsgType

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint16

Variation --

Direction IN

Variation --

Direction IN

Variation --

Direction IN

Comment

Comment

Comments Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

TriggerEvent

Variation --

EventData

RepetitionDuration

RepetitionInterval

DestinationArea

TrafficClass

ActionID

Parameters

43 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Pre-filled DENM message structure,

including the ActionID from

Comment Duration of the DENM repetition in units of milliseconds

Comment Interval of DENM repetition in units of

Destination area for DENM

defined in ETSI EN 302 636-4-1

Type V2xFac\_GnDestinationAreaType

dissemination as specified in ETSI EN

milliseconds

302 931.

TriggerEvent

Type V2xFac\_DenMsgType

Variation --

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

Comment

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint16

Variation --

Direction IN

Variation --

Direction IN

TrafficClass Comment GN traffic class of the DENM as

Comment

E\_OK Operation successful

Comments Requests update of an existing DENM ( see [11] chapter 4 and 5.4.1.3 )

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

E\_NOT\_OK --

Possible Errors

UpdateEvent

Variation --

EventData

RepetitionDuration

RepetitionInterval

DestinationArea

Parameters

Direction OUT

44 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The DEN basic service returns the actionID or other applicable identifier created by the DEN basic service to the requesting ITS-S application

Type V2xFac\_TrafficClassIdType

Type V2xFac\_ActionIdType

Variation --

Direction IN

Comment

Variation --

E\_OK Operation successful

E\_NOT\_OK --

**8.7.3.1 V2xFac specific Implementation DataTypes**

Description Traffic class for sending DENMs

Name V2xFac\_TrafficClassIdType

Direction OUT

E\_ACTION\_ID\_NONEXISTENT ActionID provided for Update/Termination does not

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

exist

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

ActionID

**8.7.3 Implementation Data Types**

**[SWS\_V2xFac\_00162]** ⌈

Kind Type

Derived from uint8

Variation --

Name V2xFac\_GnDestinationAreaType

**[SWS\_V2xFac\_00163]** ⌈

Kind Structure

Possible Errors

<span id="page-44-0"></span>⌋ ()

⌋ ()

Elements

45 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

distanceA uint16 Distance a of the geometric shape [meters]

latitude sint32 Latitude [1/10 microdegree]

longitude sint32 Longitude [1/10 microdegree]

distanceB uint16 Distance b of the geometric shape [meters]

angle uint16 Angle of the geometric shape [degrees from North]

V2XFAC\_GNAREASHAPE\_CIRCLE 0x00 Circle

V2XFAC\_GNAREASHAPE\_RECT 0x01 Rectangle

V2XFAC\_GNAREASHAPE\_ELLIPSE 0x02 Ellipsis

**8.7.3.2 CAM/DENM/IVIM/MAPEM/SPATEM common Implementation DataTypes**

messageId uint8 Type of the ITS message.

within this structure shall be used according that document.

stationId uint32 Identifier of originating ITS-S

Description DF\_ItsPduHeader as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

protocolVersion uint8 Version of ITS message and/or communication protocol

shape V2xFac\_GnAreaShapeType Shape type of the geometric area

Description Destination area for DENM dissemination as specified in ETSI EN 302 931.

Variation --

**[SWS\_V2xFac\_00164]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_00036]** ⌈

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00224]** ⌈

Kind Structure

Name V2xFac\_DeltaReferencePositionType

⌋ ()

Name V2xFac\_ItsPduHeaderType

Name V2xFac\_GnAreaShapeType

Description Enumeration of a GeoNetworking Area Shape

⌋ ()

Range

⌋ ()

46 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements deltaLatitude sint32 Defines offset latitude with regards to a referred latitude

47 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_10 0x03 the altitude

value.

Description DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Variation --

**[SWS\_V2xFac\_00037]** ⌈

Kind Structure

Elements

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00165]** ⌈

Name V2xFac\_AltitudeConfidenceType

⌋ ()

Name V2xFac\_AltitudeType

⌋ ()

deltaLongitude sint32 Defines an offset longitude with regards to a referred longitude value.

deltaAltitude sint16 Defines an offset altitude with regards to a referred altitude value.

altitudeValue sint32 Altitude in a WGS84 co-

altitudeConfidence V2xFac\_AltitudeConfidenceType Absolute accuracy of a

Description DF\_Altitude as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

Description Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_01 0x00

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_02 0x01

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_05 0x02

this structure shall be used according that document.

AUTOSAR CP Release 4.4.0

ordinate system

reported altitude value

the altitude accuracy is equal to or less than 0.01

the altitude accuracy is equal to or less than 0.02

the altitude accuracy is equal to or less than 0.05

accuracy is equal

meter

meter

meter

48 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_20 0x04

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_50 0x05

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_001\_00 0x06

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_002\_00 0x07

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_005\_00 0x08

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_010\_00 0x09

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_020\_00 0x0a

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_050\_00 0x0b

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_100\_00 0x0c

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_200\_00 0x0d

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_OUTOFRANGE 0x0e

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_UNAVAILABLE 0x0f

AUTOSAR CP Release 4.4.0

meter

meter

meter

meter

meters

meters

meters

meters

meters

meters

meters

the altitude accuracy is equal to or less than 0.2

the altitude accuracy is equal to or less than 0.5

the altitude accuracy is equal to or less than 1

the altitude accuracy is equal to or less than 2

the altitude accuracy is equal to or less than 5

the altitude accuracy is equal to or less than 10

the altitude accuracy is equal to or less than 20

the altitude accuracy is equal to or less than 50

the altitude accuracy is equal to or less than 100

the altitude accuracy is equal to or less than 200

the altitude accuracy is out of range, i.e. greater than 200 meters

the altitude accuracy information is

to or less than 0.1

axis

axis

ellipse major axis

49 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_Speed as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

semiMajorConfidence uint16 Half of length of the major

semiMinorConfidence uint16 Half of length of the minor

semiMajorOrientation V2xFac\_HeadingType Orientation direction of the

headingValue uint16 Altitude in a WGS84 co-ordinate system

headingConfidence uint8 Absolute accuracy of a reported heading value

speedConfidence uint8 The absolute accuracy of a speed value

Description DF\_Heading as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

this structure shall be used according that document.

speedValue uint16 Speed value

this structure shall be used according that document.

Description DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Variation --

**[SWS\_V2xFac\_00038]** ⌈

Kind Structure

Name V2xFac\_PosConfidenceEllipseType

⌋ ()

Elements

Variation --

Elements

Variation --

Elements

Variation --

⌋ ()

**[SWS\_V2xFac\_00040]** ⌈

**[SWS\_V2xFac\_00047]** ⌈

Kind Structure

Name V2xFac\_SpeedType

⌋ ()

**[SWS\_V2xFac\_00039]** ⌈

Kind Structure

Name V2xFac\_HeadingType

⌋ ()

AUTOSAR CP Release 4.4.0

unavailable

latitude sint32 Latitude of the

longitude sint32 Longitude of the

posConfidenceEllipse V2xFac\_PosConfidenceEllipseType Accuracy of the

Description DF\_ReferencePosition as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

originatingStationID uint32 Identifier for an ITS-S

Description DF\_ActionID as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

count uint8 Number of valid elements within

array.

sequenceNumber uint16 sequenceNumber

Array of V2xFac\_PathPointType --

Size 23

as defined in ETSI EN 302 637-2 V1.3.2.

Description DF\_PathHistory as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 23

this structure shall be used according that document.

altitude V2xFac\_AltitudeType

50 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_ReferencePositionType

Kind Structure

Elements

Variation --

Elements

Variation --

Elements

Variation --

⌋ ()

⌋ ()

**[SWS\_V2xFac\_00225]** ⌈

**[SWS\_V2xFac\_00059]** ⌈

Kind Structure

Name V2xFac\_PathHistoryType

values

**[SWS\_V2xFac\_00226]** ⌈

Name V2xFac\_ClosedLanesType

Kind Structure

Name V2xFac\_ActionIdType

⌋ ()

AUTOSAR CP Release 4.4.0

geographical point

geographical point

geographical position

Altitude and altitude accuracy of the geographical point

presence V2xFac\_ClosedLanesPresenceType Mark optional children

hardShoulderStatus V2xFac\_HardShoulderStatusType

drivingLaneStatus V2xFac\_DrivingLaneStatusType

within this structure shall be used according that document.

Kind Name Mask Description

bit hardShoulderStatus 0x01 Bit 0 (LSB): Optional child present

Enumeration of DE\_HardShoulderStatus as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_HARDSHOULDERSTATUS\_AVAILABLE\_FOR\_STOPPIN

Description DF\_ClosedLanes as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

51 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_HARDSHOULDERSTATUS\_CLOSED 0x0

V2XFAC\_HARDSHOULDERSTATUS\_AVAILABLE\_FOR\_DRIVING 0x0

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00166]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00167]** ⌈

G

Kind Type

from uint8

Derived

Descriptio

Range

n

Name V2xFac\_HardShoulderStatusType

Derived from uint8

Elements

⌋ ()

Name V2xFac\_ClosedLanesPresenceType

Description Presence flags for V2xFac\_ClosedLanesTypet

⌋ ()

AUTOSAR CP Release 4.4.0

present or not

Indicates the

traffic

open/closing status of hard shoulder lanes

Indicates whether a driving lane is open to

> 0x0 0

1

2

Hard shoulder lane availabl e for stopping

Hard shoulder lane closed

Hard shoulder lane

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

from the outside is closed

is closed

is closed

is closed

52 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description BitString DE\_DrivingLaneStatus as defined in ETSI TS 102 894-2 V1.2.1.

Kind Name Mask Description

bit outermostLaneClosed 0x2000 Bit 13: Outermost lane is closed

bit secondLaneFromOutsideClosed 0x1000 Bit 12: Second lane from the

bit thirdLaneFromOutsideClosed 0x800 Bit 11: Third lane from the

bit fourthLaneFromOutsideClosed 0x400 Bit 10: Fourth lane from the

bit fifthLaneFromOutsideClosed 0x200 Bit 9: Fifth lane from the outside

bit sixthLaneFromOutsideClosed 0x100 Bit 8: Sixth lane from the outside

bit ninthLaneFromOutsideClosed 0x20 Bit 5: Ninth lane from the outside

bit seventhLaneFromOutsideClosed 0x80 Bit 7: Seventh lane from the

bit eighthLaneFromOutsideClosed 0x40 Bit 6: Eighth lane from the

bit tenthLaneFromOutsideClosed 0x10 Bit 4: Tenth lane from the

bit eleventhLaneFromOutsideClosed 0x08 Bit 3: Eleventh lane from the

bit twelfthLaneFromOutsideClosed 0x04 Bit 2: Twelfth lane from the

bit thirteenthLaneFromOutsideClosed 0x02 Bit 1: Thirteenth lane from the

bit fourteenthLaneFromOutsideClosed 0x01 Bit 0 (LSB): Fourteenth lane

Variation --

**[SWS\_V2xFac\_00168]** ⌈

Kind Bitfield

from uint16

Name V2xFac\_DrivingLaneStatusType

⌋ ()

Derived

Elements

AUTOSAR CP Release 4.4.0

availabl e for driving

⌋ ()

Elements

Variation --

⌋ ()

⌋ ()

Range

⌋ ()

**[SWS\_V2xFac\_00074]** ⌈

**[SWS\_V2xFac\_91035]** ⌈

Kind Type

Derived from uint32

Variation --

**[SWS\_V2xFac\_91036]** ⌈

Kind Type

Derived from sint32

Variation --

**[SWS\_V2xFac\_91037]** ⌈

Available via V2xFac.h

Available via V2xFac.h

Name V2xFac\_LongitudeType

Description Namespace: ITS-Container

Name V2xFac\_StationIDType

Description Namespace: ITS-Container

Kind Structure

Name V2xFac\_CauseCodeType

53 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

\_1800000000..1800000001 --

oneMicrodegreeWest -10 --

oneMicrodegreeEast 10 --

unavailable 1800000001 --

causeCode uint8 Encoded value of a traffic event type

subCauseCode uint8 Type of sub cause of a detected event

Description DF\_CauseCode as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

Range 0..4294967295 --

within this structure shall be used according that document.

\_900000000..900000001 --

oneMicrodegreeSouth -10 --

oneMicrodegreeNorth 10 --

unavailable 900000001 --

\_100000..800001 --

referenceEllipsoidSurface 0 --

oneCentimeter 1 --

unavailable 800001 --

\_131071..131072 --

oneMicrodegreeWest -10 --

oneMicrodegreeEast 10 --

54 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_LatitudeType

Description Namespace: ITS-Container

Name V2xFac\_AltitudeValueType

Description Namespace: ITS-Container

Name V2xFac\_DeltaLongitudeType

Description Namespace: ITS-Container

Kind Type

Derived from sint32

Variation --

**[SWS\_V2xFac\_91038]** ⌈

Kind Type

Derived from sint32

Variation --

**[SWS\_V2xFac\_91039]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint32

Available via V2xFac.h

Range

⌋ ()

Range

⌋ ()

Range

unavailable 131072 --

\_131071..131072 --

oneMicrodegreeSouth -10 --

oneMicrodegreeNorth 10 --

unavailable 131072 --

\_12700..12800 --

oneCentimeterDown -1 --

oneCentimeterUp 1 --

unavailable 12800 --

Variation --

**[SWS\_V2xFac\_91040]** ⌈

Kind Type

Derived from sint32

Variation --

**[SWS\_V2xFac\_91041]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91042]** ⌈

Available via V2xFac.h

Kind Type

⌋ ()

Range

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Name V2xFac\_DeltaLatitudeType

Description Namespace: ITS-Container

Name V2xFac\_DeltaAltitudeType

Description Namespace: ITS-Container

Name V2xFac\_PathDeltaTimeType

55 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1..65535 --

tenMilliSecondsInPast 1 --

0..255 --

undefinedCodingType 0 --

r09\_16CodingType 1 --

vdv\_50149CodingType 2 --

0..4095 --

oneCentimeter 1 --

outOfRange 4094 --

unavailable 4095 --

56 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Derived from uint16

Variation --

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91044]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91043]** ⌈

Available via V2xFac.h

Range

⌋ ()

Range

⌋ ()

Range

⌋ ()

Description Namespace: ITS-Container

Name V2xFac\_PtActivationTypeType

Description Namespace: ITS-Container

Name V2xFac\_SemiAxisLengthType

Description Namespace: ITS-Container

0..255 --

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

**[SWS\_V2xFac\_91045]** ⌈

Kind Type

Derived from uint8

Range

Name V2xFac\_CauseCodeTypeType

Description Namespace: ITS-Container

57 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

58 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 --

unavailable 0 --

increasedVolumeOfTraffic 1 --

trafficJamSlowlyIncreasing 2 --

trafficJamIncreasing 3 --

trafficJamStronglyIncreasing 4 --

trafficStationary 5 --

trafficJamSlightlyDecreasing 6 --

trafficJamDecreasing 7 --

trafficJamStronglyDecreasing 8 --

Variation --

⌋ ()

⌋ ()

Range

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91046]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91047]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91048]** ⌈

Available via V2xFac.h

Available via V2xFac.h

Name V2xFac\_SubCauseCodeTypeType

Name V2xFac\_TrafficConditionSubCauseCodeType

Range 0..255 --

Description Namespace: ITS-Container

Description Namespace: ITS-Container

0..255 --

unavailable 0 --

multiVehicleAccident 1 --

heavyAccident 2 --

accidentInvolvingLorry 3 --

accidentInvolvingBus 4 --

accidentInvolvingHazardousMaterials 5 --

accidentOnOppositeLane 6 --

unsecuredAccident 7 --

assistanceRequested 8 --

0..255 --

unavailable 0 --

majorRoadworks 1 --

roadMarkingWork 2 --

slowMovingRoadMaintenance 3 --

shortTermStationaryRoadworks 4 --

streetCleaning 5 --

winterService 6 --

59 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_AccidentSubCauseCodeType

Description Namespace: ITS-Container

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91049]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Name V2xFac\_RoadworksSubCauseCodeType

Description Namespace: ITS-Container

Range

⌋ ()

Range

60 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_AdverseWeatherCondition\_ExtremeWeatherConditionSubCauseCodeType

Available via V2xFac.h

Description Namespace: ITS-Container

Name V2xFac\_HumanPresenceOnTheRoadSubCauseCodeType

Name V2xFac\_WrongWayDrivingSubCauseCodeType

0..255 --

unavailable 0 --

childrenOnRoadway 1 --

cyclistOnRoadway 2 --

motorcyclistOnRoadway 3 --

0..255 --

unavailable 0 --

wrongLane 1 --

wrongDirection 2 --

**[SWS\_V2xFac\_91050]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91051]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91052]** ⌈

Kind Type

Derived from uint8

Available via V2xFac.h

Description Namespace: ITS-Container

⌋ ()

Range

⌋ ()

Range

⌋ ()

0..255 --

unavailable 0 --

strongWinds 1 --

damagingHail 2 --

hurricane 3 --

thunderstorm 4 --

tornado 5 --

blizzard 6 --

0..255 --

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

Name V2xFac\_AdverseWeatherCondition\_AdhesionSubCauseCodeType

61 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: ITS-Container

Range

⌋ ()

Range

Variation --

Available via V2xFac.h

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91053]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

⌋ ()

Range

⌋ ()

Range

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91055]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Description Namespace: ITS-Container

**[SWS\_V2xFac\_91054]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

Name V2xFac\_AdverseWeatherCondition\_VisibilitySubCauseCodeType

0..255 --

unavailable 0 --

fog 1 --

smoke 2 --

heavySnowfall 3 --

heavyRain 4 --

heavyHail 5 --

lowSunGlare 6 --

sandstorms 7 --

swarmsOfInsects 8 --

0..255 --

unavailable 0 --

heavyRain 1 --

heavySnowfall 2 --

softHail 3 --

Name V2xFac\_AdverseWeatherCondition\_PrecipitationSubCauseCodeType

62 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 --

unavailable 0 --

maintenanceVehicle 1 --

vehiclesSlowingToLookAtAccident 2 --

abnormalLoad 3 --

abnormalWideLoad 4 --

convoy 5 --

snowplough 6 --

deicing 7 --

saltingVehicles 8 --

0..255 --

unavailable 0 --

humanProblem 1 --

vehicleBreakdown 2 --

postCrash 3 --

publicTransportStop 4 --

carryingDangerousGoods 5 --

⌋ ()

Range

⌋ ()

Range

**[SWS\_V2xFac\_91056]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91057]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

Available via V2xFac.h

Name V2xFac\_SlowVehicleSubCauseCodeType

Name V2xFac\_StationaryVehicleSubCauseCodeType

Description Namespace: ITS-Container

63 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

64 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_HazardousLocation\_DangerousCurveSubCauseCodeType

Variation --

**[SWS\_V2xFac\_91058]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91059]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91060]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

Available via V2xFac.h

⌋ ()

Range

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Name V2xFac\_HumanProblemSubCauseCodeType

Name V2xFac\_EmergencyVehicleApproachingSubCauseCodeType

0..255 --

unavailable 0 --

glycemiaProblem 1 --

heartProblem 2 --

0..255 --

unavailable 0 --

emergencyVehicleApproaching 1 --

prioritizedVehicleApproaching 2 --

Description Namespace: ITS-Container

0..255 --

unavailable 0 --

dangerousLeftTurnCurve 1 --

dangerousRightTurnCurve 2 --

multipleCurvesStartingWithUnknownTurningDirection 3 --

multipleCurvesStartingWithLeftTurn 4 --

multipleCurvesStartingWithRightTurn 5 --

0..255 --

unavailable 0 --

rockfalls 1 --

earthquakeDamage 2 --

sewerCollapse 3 --

subsidence 4 --

snowDrifts 5 --

stormDamage 6 --

burstPipe 7 --

volcanoEruption 8 --

fallingIce 9 --

Name V2xFac\_HazardousLocation\_SurfaceConditionSubCauseCodeType

65 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: ITS-Container

Range

⌋ ()

Range

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91062]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91061]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

66 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_HazardousLocation\_ObstacleOnTheRoadSubCauseCodeType

0..255 --

unavailable 0 --

shedLoad 1 --

partsOfVehicles 2 --

partsOfTyres 3 --

bigObjects 4 --

fallenTrees 5 --

hubCaps 6 --

waitingVehicles 7 --

0..255 --

unavailable 0 --

wildAnimals 1 --

herdOfAnimals 2 --

smallAnimals 3 --

largeAnimals 4 --

Name V2xFac\_HazardousLocation\_AnimalOnTheRoadSubCauseCodeType

Kind Type

Derived from uint8

Range

⌋ ()

Range

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91063]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91064]** ⌈

Description Namespace: ITS-Container

Description Namespace: ITS-Container

0..255 --

unavailable 0 --

longitudinalCollisionRisk 1 --

crossingCollisionRisk 2 --

lateralCollisionRisk 3 --

vulnerableRoadUser 4 --

0..255 --

unavailable 0 --

stopSignViolation 1 --

trafficLightViolation 2 --

turningRegulationViolation 3 --

67 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_RescueAndRecoveryWorkInProgressSubCauseCodeType

Name V2xFac\_CollisionRiskSubCauseCodeType

Name V2xFac\_SignalViolationSubCauseCodeType

Description Namespace: ITS-Container

Description Namespace: ITS-Container

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91065]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91066]** ⌈

Kind Type

Derived from uint8

Available via V2xFac.h

Description Namespace: ITS-Container

Available via V2xFac.h

Range

⌋ ()

Range

⌋ ()

0..255 --

unavailable 0 --

emergencyVehicles 1 --

rescueHelicopterLanding 2 --

policeActivityOngoing 3 --

medicalEmergencyOngoing 4 --

childAbductionInProgress 5 --

0..255 --

unavailable 0 --

suddenEndOfQueue 1 --

queueOverHill 2 --

queueAroundBend 3 --

queueInTunnel 4 --

0..255 --

unavailable 0 --

Name V2xFac\_DangerousEndOfQueueSubCauseCodeType

Name V2xFac\_DangerousSituationSubCauseCodeType

68 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range

⌋ ()

Range

⌋ ()

Range

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91067]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91068]** ⌈

Kind Type

Derived from uint8

Description Namespace: ITS-Container

Description Namespace: ITS-Container

emergencyElectronicBrakeEngaged 1 --

preCrashSystemEngaged 2 --

espEngaged 3 --

absEngaged 4 --

aebEngaged 5 --

brakeWarningEngaged 6 --

collisionRiskWarningEngaged 7 --

0..255 --

unavailable 0 --

lackOfFuel 1 --

lackOfBatteryPower 2 --

engineProblem 3 --

transmissionProblem 4 --

engineCoolingProblem 5 --

brakingSystemProblem 6 --

steeringProblem 7 --

tyrePuncture 8 --

Variation --

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Name V2xFac\_VehicleBreakdownSubCauseCodeType

**[SWS\_V2xFac\_91069]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91070]** ⌈

Kind Type

Available via V2xFac.h

Name V2xFac\_PostCrashSubCauseCodeType

Description Namespace: ITS-Container

69 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..255 --

unavailable 0 --

accidentWithoutECallTriggered 1 --

accidentWithECallManuallyTriggered 2 --

accidentWithECallAutomaticallyTriggered 3 --

accidentWithECallTriggeredWithoutAccessToCellularNetwork 4 --

\_30000..30001 --

reciprocalOf1MeterRadiusToRight -30000 --

straight 0 --

reciprocalOf1MeterRadiusToLeft 30000 --

unavailable 30001 --

onePerMeter\_0\_00002 0 --

onePerMeter\_0\_0001 1 --

onePerMeter\_0\_0005 2 --

onePerMeter\_0\_002 3 --

70 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91071]** ⌈

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91072]** ⌈

Available via V2xFac.h

Kind Enumeration

Name V2xFac\_CurvatureValueType

Description Namespace: ITS-Container

Name V2xFac\_CurvatureConfidenceType

Range

⌋ ()

Range

⌋ ()

Range

Description Namespace: ITS-Container

onePerMeter\_0\_01 4 --

onePerMeter\_0\_1 5 --

outOfRange 6 --

unavailable 7 --

0..3601 --

wgs84North 0 --

wgs84East 900 --

wgs84South 1800 --

wgs84West 2700 --

unavailable 3601 --

1..127 --

equalOrWithinZeroPointOneDegree 1 --

equalOrWithinOneDegree 10 --

outOfRange 126 --

Description Namespace: ITS-Container

Name V2xFac\_HeadingValueType

Description Namespace: ITS-Container

Variation --

**[SWS\_V2xFac\_91073]** ⌈

⌋ ()

Range

⌋ ()

Range

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91074]** ⌈

Kind Type

Derived from uint8

Available via V2xFac.h

Name V2xFac\_HeadingConfidenceType

Description Namespace: ITS-Container

71 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

unavailable 127 --

\_1..14 --

offTheRoad -1 --

hardShoulder 0 --

outermostDrivingLane 1 --

secondLaneFromOutside 2 --

0..7 --

unavailable 0 --

performanceClassA 1 --

performanceClassB 2 --

Variation --

**[SWS\_V2xFac\_91075]** ⌈

⌋ ()

Range

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Kind Type

Derived from sint8

Variation --

**[SWS\_V2xFac\_91076]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91077]** ⌈

Available via V2xFac.h

Name V2xFac\_LanePositionType

Description Namespace: ITS-Container

Name V2xFac\_PerformanceClassType

Description Namespace: ITS-Container

Name V2xFac\_SpeedValueType

72 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..16383 --

standstill 0 --

oneCentimeterPerSec 1 --

unavailable 16383 --

1..127 --

equalOrWithinOneCentimeterPerSec 1 --

equalOrWithinOneMeterPerSec 100 --

outOfRange 126 --

unavailable 127 --

73 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit value 0x00 false if 0, true otherwise

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91078]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91079]** ⌈

Kind Bitfield

Available via V2xFac.h

Derived from uint8

Available via V2xFac.h

Available via V2xFac.h

Range

⌋ ()

Range

⌋ ()

Elements

Description Namespace: ITS-Container

Name V2xFac\_SpeedConfidenceType

Description Namespace: ITS-Container

Name V2xFac\_EmbarkationStatusType

Description Namespace: ITS-Container

\_160..161 --

pointOneMeterPerSecSquaredBackward -1 --

pointOneMeterPerSecSquaredForward 1 --

unavailable 161 --

0..102 --

pointOneMeterPerSecSquared 1 --

outOfRange 101 --

unavailable 102 --

⌋ ()

Range

⌋ ()

Range

⌋ ()

**[SWS\_V2xFac\_91080]** ⌈

Kind Type

Derived from sint16

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91081]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91082]** ⌈

Kind Type

Derived from sint16

Available via V2xFac.h

Name V2xFac\_LongitudinalAccelerationValueType

Name V2xFac\_AccelerationConfidenceType

Description Namespace: ITS-Container

Name V2xFac\_LateralAccelerationValueType

Description Namespace: ITS-Container

Description Namespace: ITS-Container

74 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range \_160..161 --

pointOneMeterPerSecSquaredToRight -1 --

pointOneMeterPerSecSquaredToLeft 1 --

unavailable 161 --

\_160..161 --

pointOneMeterPerSecSquaredDown -1 --

pointOneMeterPerSecSquaredUp 1 --

unavailable 161 --

0..255 --

unknown 0 --

pedestrian 1 --

cyclist 2 --

moped 3 --

motorcycle 4 --

passengerCar 5 --

bus 6 --

Variation --

**[SWS\_V2xFac\_91083]** ⌈

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91084]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

⌋ ()

Range

⌋ ()

Range

Available via V2xFac.h

Name V2xFac\_VerticalAccelerationValueType

Description Namespace: ITS-Container

Name V2xFac\_StationTypeType

Description Namespace: ITS-Container

75 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

lightTruck 7 --

heavyTruck 8 --

trailer 9 --

specialVehicles 10 --

tram 11 --

roadSideUnit 15 --

1..100 --

oneCentimeter 1 --

unavailable 100 --

1..127 --

oneCentimeter 1 --

unavailable 127 --

Variation --

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91086]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91085]** ⌈

⌋ ()

Range

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Name V2xFac\_HeightLonCarrType

Description Namespace: ITS-Container

Name V2xFac\_PosLonCarrType

Description Namespace: ITS-Container

76 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1..30 --

tenCentimeters 1 --

unavailable 30 --

1..63 --

tenCentimeters 1 --

unavailable 63 --

1..255 --

oneKmPerHour 1 --

**[SWS\_V2xFac\_91087]** ⌈

Range

⌋ ()

Range

⌋ ()

Range

Kind Type

Derived from uint8

Variation --

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91089]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91088]** ⌈

Available via V2xFac.h

Name V2xFac\_PosPillarType

Description Namespace: ITS-Container

Name V2xFac\_PosCentMassType

Description Namespace: ITS-Container

Name V2xFac\_SpeedLimitType

Description Namespace: ITS-Container

77 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

\_60..67 --

equalOrSmallerThanMinus60Deg -60 --

oneDegreeCelsius 1 --

equalOrGreaterThan67Deg 67 --

1..127 --

tenCentimeters 1 --

unavailable 127 --

1..255 --

point4Meters 1 --

⌋ ()

Range

⌋ ()

Range

⌋ ()

Range

**[SWS\_V2xFac\_91090]** ⌈

Kind Type

Derived from sint8

Variation --

**[SWS\_V2xFac\_91091]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91092]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Name V2xFac\_TemperatureType

Description Namespace: ITS-Container

Name V2xFac\_WheelBaseVehicleType

Description Namespace: ITS-Container

Name V2xFac\_TurningRadiusType

Description Namespace: ITS-Container

78 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

unavailable 255 --

1..20 --

tenCentimeters 1 --

unavailable 20 --

Variation --

**[SWS\_V2xFac\_91093]** ⌈

⌋ ()

Range

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91094]** ⌈

Available via V2xFac.h

Kind Type

Variation --

**[SWS\_V2xFac\_91095]** ⌈

Available via V2xFac.h

Kind Type

Variation --

Available via V2xFac.h

Name V2xFac\_VDSType

Derived from V2xFac\_StringType

Description Namespace: ITS-Container

Name V2xFac\_PosFrontAxType

Description Namespace: ITS-Container

Name V2xFac\_WMInumberType

Description Namespace: ITS-Container

Range 1..3 --

Derived from V2xFac\_StringType

79 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit hydrogenStorage 0x01 --

bit electricEnergyStorage 0x02 --

bit liquidPropaneGas 0x04 --

bit compressedNaturalGas 0x08 --

bit diesel 0x10 --

bit gasoline 0x20 --

bit ammonia 0x40 --

1..1023 --

tenCentimeters 1 --

outOfRange 1022 --

unavailable 1023 --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

**[SWS\_V2xFac\_91096]** ⌈

Kind Bitfield

Derived from uint8

Name V2xFac\_EnergyStorageTypeType

Description Namespace: ITS-Container

Name V2xFac\_VehicleLengthValueType

Description Namespace: ITS-Container

Name V2xFac\_VehicleWidthType

Available via V2xFac.h

**[SWS\_V2xFac\_91097]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91098]** ⌈

Available via V2xFac.h

Kind Type

80 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

1..62 --

tenCentimeters 1 --

outOfRange 61 --

unavailable 62 --

0..7 --

unavailable 0 --

lowest 1 --

highest 7 --

\_511..512 --

onePointFiveDegreesToRight -1 --

straight 0 --

onePointFiveDegreesToLeft 1 --

unavailable 512 --

81 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Derived from uint8

Variation --

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91100]** ⌈

Kind Type

Derived from sint16

Available via V2xFac.h

**[SWS\_V2xFac\_91099]** ⌈

Available via V2xFac.h

Range

⌋ ()

Range

⌋ ()

Range

Description Namespace: ITS-Container

Name V2xFac\_InformationQualityType

Description Namespace: ITS-Container

Name V2xFac\_SteeringWheelAngleValueType

Description Namespace: ITS-Container

1..127 --

equalOrWithinOnePointFiveDegree 1 --

outOfRange 126 --

unavailable 127 --

0..4398046511103 --

utcStartOf2004 0 --

oneMillisecAfterUTCStartOf2004 1 --

82 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_91101]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91102]** ⌈

Kind Type

Derived from uint64

Variation --

**[SWS\_V2xFac\_91103]** ⌈

Kind Type

Derived from sint16

Available via V2xFac.h

Available via V2xFac.h

⌋ ()

Range

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Name V2xFac\_SteeringWheelAngleConfidenceType

Description Namespace: ITS-Container

Name V2xFac\_TimestampItsType

Description Namespace: ITS-Container

Name V2xFac\_YawRateValueType

Description Namespace: ITS-Container

\_32766..32767 --

degSec\_000\_01ToRight -1 --

straight 0 --

degSec\_000\_01ToLeft 1 --

unavailable 32767 --

1..10000 --

oneMilliSecond 1 --

tenSeconds 10000 --

0..86400 --

timeOfDetection 0 --

oneSecondAfterDetection 1 --

83 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range

⌋ ()

Range

⌋ ()

Range

⌋ ()

Variation --

**[SWS\_V2xFac\_91104]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91105]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint32

Variation --

**[SWS\_V2xFac\_91106]** ⌈

Available via V2xFac.h

Available via V2xFac.h

Name V2xFac\_TransmissionIntervalType

Description Namespace: ITS-Container

Name V2xFac\_ValidityDurationType

Description Namespace: ITS-Container

originatingStationID V2xFac\_StationIDType --

sequenceNumber V2xFac\_SequenceNumberType --

0..127 --

oneOccupant 1 --

unavailable 127 --

84 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..65535 --

Name V2xFac\_ActionIDType

Description Namespace: ITS-Container

Name V2xFac\_NumberOfOccupantsType

Description Namespace: ITS-Container

Name V2xFac\_SequenceNumberType

Description Namespace: ITS-Container

Name V2xFac\_ProtectedZoneRadiusType

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91107]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91108]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91109]** ⌈

Kind Type

Available via V2xFac.h

Elements

⌋ ()

Range

⌋ ()

⌋ ()

1..255 --

oneMeter 1 --

85 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

itsPduHeader V2xFac\_ItsPduHeaderType Structure of the

coopAwareness V2xFac\_CoopAwarenessType Structure of the

ItsPduHeader

Derived from uint8

Variation --

**[SWS\_V2xFac\_91110]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint32

Variation --

**[SWS\_V2xFac\_91111]** ⌈

Kind Type

Variation --

**[SWS\_V2xFac\_00041]** ⌈

Kind Structure

Elements

Available via V2xFac.h

Name V2xFac\_CamMessageRootType

Available via V2xFac.h

Range

⌋ ()

⌋ ()

⌋ ()

Description Namespace: ITS-Container

Name V2xFac\_ProtectedZoneIDType

Description Namespace: ITS-Container

Name V2xFac\_CenDsrcTollingZoneIDType

Derived from V2xFac\_ProtectedZoneIDType

**8.7.3.3 CAM specific Implementation DataTypes**

Description Namespace: ITS-Container

Range 0..134217727 --

CAM

transactionId uint32 TransactionId for received

Description CAM root message as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

camParameters V2xFac\_CamParametersType Structure of V2X CAM-

Description CoopAwareness as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

presence V2xFac\_CamParametersPresenceType

highFrequencyContainer V2xFac\_HighFrequencyContainerType

lowFrequencyContainer V2xFac\_LowFrequencyContainerType

specialVehicleContainer V2xFac\_SpecialVehicleContainerType

within this structure shall be used according that document.

Description CamParameters as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

basicContainer V2xFac\_BasicContainerType

within this structure shall be used according that document.

within this structure shall be used according that document.

Variation --

Elements

Variation --

Elements

Variation --

**[SWS\_V2xFac\_00045]** ⌈

Kind Structure

Name V2xFac\_CamParametersType

⌋ ()

**[SWS\_V2xFac\_00042]** ⌈

Kind Structure

Name V2xFac\_CoopAwarenessType

generationDeltaTime uint16

⌋ ()

86 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

CoopAwareness data

Time corresponding to the time of the reference position

> Mark optional childs present

or not

Basic container of CAM

High frequency container of

CAM

CAM

Special container of the CAM

Low frequency container of

in the CAM

Parameters

⌋ ()

**[SWS\_V2xFac\_00169]** ⌈

**[SWS\_V2xFac\_00170]** ⌈

Kind Structure

Kind Bitfield

Derived from uint8

Elements

Elements

Variation --

Kind Type

from uint8

Derived

Descripti

**[SWS\_V2xFac\_00171]** ⌈

Name V2xFac\_SpecialVehicleContainerChoiceType

on Enumeration for Choice V2xFac\_SpecialVehicleContainerType

⌋ ()

⌋ ()

Name V2xFac\_CamParametersPresenceType

Description Presence flags for V2xFac\_CamParametersType

Name V2xFac\_SpecialVehicleContainerType

Kind Name Mask Description

bit lowFrequencyContainer 0x02 Bit 1: Optional child present

choice V2xFac\_SpecialVehicleContainerChoiceType

publicTransportContainer V2xFac\_PublicTransportContainerType --

specialTransportContainer V2xFac\_SpecialTransportContainerType --

dangerousGoodsContainer V2xFac\_DangerousGoodsContainerType --

roadWorksContainerBasic V2xFac\_RoadWorksContainerBasicType --

rescueContainer V2xFac\_RescueContainerType --

emergencyContainer V2xFac\_EmergencyContainerType --

safetyCarContainer V2xFac\_SafetyCarContainerType --

Description SpecialVehicleContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

bit specialVehicleContainer 0x01 Bit 0 (LSB): Optional child present

87 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Marks which element is filled

88 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements choice V2xFac\_HighFrequencyContainerChoiceTyp e

Description BasicContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

within this structure shall be used according that document.

V2XFAC\_SPECIALVEHICLECONTAINER\_PUBLIC\_TRANSPORT\_C

V2XFAC\_SPECIALVEHICLECONTAINER\_DANGEROUS\_GOODS\_C

V2XFAC\_SPECIALVEHICLECONTAINER\_ROAD\_WORKS\_CONTAI

V2XFAC\_SPECIALVEHICLECONTAINER\_EMERGENCY\_CONTAIN

V2XFAC\_SPECIALVEHICLECONTAINER\_SAFETY\_CAR\_CONTAIN

referencePosition V2xFac\_ReferencePositionType

stationType uint8 Station type of the originating

ITS-S

V2XFAC\_SPECIALVEHICLECONTAINER\_RESCUE\_CONTAINER 0x0

Range

ONTAINER

ONTAINER

NER\_BASIC

ER

ER

**[SWS\_V2xFac\_00046]** ⌈

Kind Structure

Name V2xFac\_BasicContainerType

Variation --

Elements

Variation --

**[SWS\_V2xFac\_00048]** ⌈

Kind Structure

Name V2xFac\_HighFrequencyContainerType

⌋ ()

⌋ ()

AUTOSAR CP Release 4.4.0

0x0 1

0x0 2

0x0 3

4

0x0 5

0x0 6

Position and position accuracy measured at the reference point

of the originating ITS-S

Public transport container chosen

Dangero us goods container chosen

Road works container basic chosen

Rescue container chosen

Emergen cy container chosen

Safety car container chosen

> Mark which eleme

V2xFac\_BasicVehicleContainerHighFrequen cyType --

rsuContainerHighFrequency V2xFac\_RSUContainerHighFrequencyType --

HighFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data

elements within this structure shall be used according that document.

V2XFAC\_HIGHFREQCONTAINER\_BASICVEHICLECONTAINER 0x01

V2XFAC\_HIGHFREQCONTAINER\_RSUCONTAINERHIGHFREQ 0x02

89 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

presence V2xFac\_BasicVehicleContainerHighFrequencyPres

enceType

heading V2xFac\_HeadingType

basicVehicleContainerHighFreq

Name V2xFac\_HighFrequencyContainerChoiceType

Name V2xFac\_BasicVehicleContainerHighFrequencyType

Description Enumeration for Choice V2xFac\_HighFrequencyContainerType

uency

**[SWS\_V2xFac\_00172]** ⌈

Descripti on

⌋ ()

Variation --

Kind Type

from uint8

Derived

Range

⌋ ()

Variation --

**[SWS\_V2xFac\_00173]** ⌈

Kind Structure

Elements

AUTOSAR CP Release 4.4.0

nt is filled

High Frequency basic vehicle container chosen

HIgh frequency RSU container high freq chosen

Mark optional childs present or

not

Heading and heading accuracy of the vehicle movement

90 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

lanePosition sint8 Lane

speed V2xFac\_SpeedType

driveDirection V2xFac\_DriveDirectionType

vehicleLength V2xFac\_VehicleLengthType

on V2xFac\_LongitudinalAccelerationType

Mode V2xFac\_CurvatureCalculationModeType

curvature V2xFac\_CurvatureType

yawRate V2xFac\_YawRateType

accelerationControl V2xFac\_AccelerationControlType

vehicleWidth uint8

longitudinalAccelerati

curvatureCalculation

AUTOSAR CP Release 4.4.0

Driving speed and speed accuracy of

the originating ITS-S

Vehicle drive direction

Vehicle length and accuracy of the vehicle that originates the CAM

Width of a vehicle, including side mirrors

Vehicle longitudinal acceleratio n and accuracy

Actual trajectory curvature and accuracy

Flag indicating whether vehicle yaw-rate is used

YawRate and accuracy

Current status of the vehicle mechanism

controlling the

longitudinal movement

s

91 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit accelerationControl 0x40 Bit 6: Optional child present

bit lanePosition 0x20 Bit 5: Optional child present

bit steeringWheelAngle 0x10 Bit 4: Optional child present

bit lateralAcceleration 0x08 Bit 3: Optional child present

bit verticalAcceleration 0x04 Bit 2: Optional child present

steeringWheelAngle V2xFac\_SteeringWheelAngleType

lateralAcceleration V2xFac\_LateralAccelerationType

verticalAcceleration V2xFac\_VerticalAccelerationType

cenDsrcTollingZone V2xFac\_CenDsrcTollingZoneType

Name V2xFac\_BasicVehicleContainerHighFrequencyPresenceType

Kind Name Mask Description

BasicVehicleContainerHighFrequency as defined in ETSI EN 302 637-2 V1.3.2. Values

for data elements within this structure shall be used according that document.

performanceClass uint8

Descripti on

Elements

⌋ ()

Variation --

**[SWS\_V2xFac\_00174]** ⌈

Kind Bitfield

Derived from uint8

AUTOSAR CP Release 4.4.0

position of the vehicle

Steering wheel angle and accuracy

Vehicle lateral acceleratio n and accuracy

Vertical Acceleratio n of the originating ITS-S

Characteriz es the maximum age of the CAM data elements

Information about the position of a CEN DSRC Tolling Station

unavailable

Yawrate used

Calc mode Yawrate not

unavailable

used

bit performanceClass 0x02 Bit 1: Optional child present

Description Presence flags for V2xFac\_BasicVehicleContainerHighFrequencyType

Description Enumeration of DE\_DrivingDirection as defined in ETSI TS 102 894-2 V1.2.1.

Description Enumeration of DE\_CurvatureCalculationMode as defined in ETSI TS 102 894-2

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_NOT\_USED 0x01

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_USED 0x00 Calc mode

V2XFAC\_CURVATURECALCMODE\_UNAVAILABLE 0x02 Calc mode

⌋ ()

**[SWS\_V2xFac\_00175]** ⌈

Kind Type

Derived from uint8

Variation --

Kind Type

from uint8

Derived

Range

⌋ ()

Variation --

**[SWS\_V2xFac\_00177]** ⌈

Kind Bitfield

Derived from uint8

Name V2xFac\_AccelerationControlType

**[SWS\_V2xFac\_00176]** ⌈

V1.2.1.

Name V2xFac\_CurvatureCalculationModeType

Range

⌋ ()

Name V2xFac\_DriveDirectionType

bit cenDsrcTollingZone 0x01 Bit 0 (LSB): Optional child present

V2XFAC\_DRIVINGDIRECTION\_FORWARD 0x00 Driving direction forward

V2XFAC\_DRIVINGDIRECTION\_UNAVAILABLE 0x02 Driving direction

V2XFAC\_DRIVINGDIRECTION\_BACKWARD 0x01 Driving direction backward

92 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

93 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit protectedCommunicationZonesRSU 0x01 Bit 0 (LSB): Optional child

present

Kind Name Mask Description

Kind Name Mask Description

bit accEngaged 0x04 Bit 2: ACC is engaged

Description BitString DE\_AccelerationControl as defined in ETSI TS 102 894-2 V1.2.1.

presence V2xFac\_RSUContainerHighFrequencyPres enceType

SUType

within this structure shall be used according that document.

Name V2xFac\_RSUContainerHighFrequencyPresenceType

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

V2xFac\_ProtectedCommunicationZonesR

bit cruiseControlEngaged 0x02 Bit 1: Cruise control is engaged

bit speedLimiterEngaged 0x01 Bit 0 (LSB): Speed limiter is engaged

bit brakePedalEngaged 0x40 Bit 6: Driver is stepping on the brake pedal

bit emergencyBrakeEngaged 0x10 Bit 4: Emergency brake system is engaged

bit collisionWarningEngaged 0x08 Bit 3: Collision warning system is engaged

bit gasPedalEngaged 0x20 Bit 5: Driver is stepping on the gas pedal

Elements

⌋ ()

Element s

Descripti on

Derived

Elements

⌋ ()

Variation --

**[SWS\_V2xFac\_00178]** ⌈

esRSU

**[SWS\_V2xFac\_00179]** ⌈

Kind Bitfield

from uint8

Kind Structure

Name V2xFac\_RSUContainerHighFrequencyType

protectedCommunicationZon

AUTOSAR CP Release 4.4.0

Mark optional childs present or

not

Describes a list of protected communicat ion zones by a road side ITS-S (Road Side Unit RSU)

94 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Presence flags for V2xFac\_RSUContainerHighFrequencyType

Array of V2xFac\_ProtectedCommunicationZoneType --

Size 16

Description DF\_ProtectedCommunicationZonesRSU as defined in ETSI TS 102 894-2 V1.2.1. Size

presence V2xFac\_ProtectedCommunicationZonePresenc

eType

protectedZoneType V2xFac\_ProtectedZoneTypeType

sint16

Name V2xFac\_ProtectedCommunicationZonesRSUType

⌋ ()

**[SWS\_V2xFac\_00180]** ⌈

count uint8

of the Array shall be 16.

Name V2xFac\_ProtectedCommunicationZoneType

expiryTime uint64

protectedZoneLatitud

protectedZoneLongitu

de sint16

e

values

**[SWS\_V2xFac\_00181]** ⌈

Kind Structure

Elements

Kind Structure

Elements

Variation --

⌋ ()

AUTOSAR CP Release 4.4.0

Number of valid elements within

> Mark optional children present or

type of the protected zone

time at which the validity of the protected communicati on zone will expire

latitude of the center point of the protected communicati on zone.

longitude of the center point of the protected communicati on zone

not

array.

95 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements vehicleLengthValue uint16 Length

<sup>n</sup> Enumeration of DE\_ProtectedZoneType as defined in ETSI TS 102 894-2 V1.2.1.

protectedZoneRadius uint8

protectedZoneID uint32

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_ProtectedCommunicationZoneType

Range V2XFAC\_PROTECTEDZONETYPE\_CEN\_DSRC\_TOLLIN

bit expiryTime 0x04 Bit 2: Optional child present

bit protectedZoneRadius 0x02 Bit 1: Optional child present

bit protectedZoneID 0x01 Bit 0 (LSB): Optional child present

0x0 0

e

CenDscrTollingZon

Name V2xFac\_ProtectedCommunicationZonePresenceType

Descriptio

Variation --

**[SWS\_V2xFac\_00182]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00183]** ⌈

G

**[SWS\_V2xFac\_00050]** ⌈

Kind Structure

Name V2xFac\_VehicleLengthType

Kind Type

from uint8

Derived

Descriptio

Variation --

⌋ ()

Name V2xFac\_ProtectedZoneTypeType

Derived from uint8

Elements

⌋ ()

n

⌋ ()

AUTOSAR CP Release 4.4.0

Radius of a protected communicati on zone in meters

ID of a protected communicati on zone

V2xFac\_VehicleLengthConfidenceIndication

Type

within this structure shall be used according that document.

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

Enumeration of DE\_VehicleLengthConfidenceIndication as defined in ETSI TS 102 894-2

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_NOTRAILERPR

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES

96 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_UNAVAILABLE 0x informa

vehicleLengthConfidenceIndica

Name V2xFac\_VehicleLengthConfidenceIndicationType

tion

**[SWS\_V2xFac\_00239]** ⌈

V1.2.1.

ESENT

ENTWITHKNOWNLENGTH

ENTWITHUNKNOWNLENGTH

ENCEISUNKNOWN

Descriptio

Variation --

Kind Type

Derived from uint8

Descrip tion

Range

n

⌋ ()

AUTOSAR CP Release 4.4.0

of a vehicle

0x 00

0x 01

0x 02

0x 03 no trailer present

trailer present with known length

trailer present with unknow n length

trailer presen ce is unknow n

Indicatio n of whether trailer is detected to be present and whether the length of the trailer is known.

97 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<sup>n</sup> Enumeration of DE\_CurvatureConfidence as defined in ETSI TS 102 894-2 V1.2.1.

longitudinalAccelerationValue sint16 Vehicle acceleration at longitudinal

longitudinalAccelerationConfidence uint8 The absolute accuracy of a

Description DF\_LongitudinalAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

curvatureConfidence V2xFac\_CurvartureConfidenceType

this structure shall be used according that document.

Range V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

Description DF\_Curvature as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

direction

reported vehicle acceleration

Describes the inverse of a detected vehicle turning curve radius

Describes the absolute accuracy range of a reported curvature value

> 0x0 0

The accuracy

Variatio <sup>n</sup> --

Elements

Variation --

Elements

Variation --

Kind Type

from uint8

Derived

Descriptio

**[SWS\_V2xFac\_00184]** ⌈

02

Name V2xFac\_CurvartureConfidenceType

⌋ ()

**[SWS\_V2xFac\_00052]** ⌈

Kind Structure

Name V2xFac\_CurvatureType

curvatureValue sint16

⌋ ()

**[SWS\_V2xFac\_00051]** ⌈

Kind Structure

Name V2xFac\_LongitudinalAccelerationType

⌋ ()

AUTOSAR CP Release 4.4.0

04 tion is not known

98 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_002 0x0

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_01 0x0

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_1 0x0

V2XFAC\_CURVATURECONFIDENCE\_OUT\_OF\_RANGE 0x0

V2XFAC\_CURVATURECONFIDENCE\_UNAVAILABLE 0x0

1

5

Variation --

**[SWS\_V2xFac\_00053]** ⌈

⌋ ()

AUTOSAR CP Release 4.4.0

0x0 1

0x0 2

3

4

5

6

7

is less than or equal to 0,00002 m-1

The accuracy is less than or equal to 0,0001 m-

1

1

The accuracy is less than or equal to 0,002 m-1

The accuracy is less than or equal to 0,01 m-1

The accuracy is less than or equal to 0,1 m-1

The accuracy is out of range, i.e. greater than 0,1 m-1

The informatio n is not available

The accuracy is less than or equal to 0,0005 m-

z-axis

rate value

less than 0,01 degree/second

less than 0,05 degrees/second

less than 0,1 degree/second

less than 1 degree/second

less than 5 degrees/second

less than 10 degrees/second

less than 100 degrees/second

i.e. greater than 100 degrees/second

unavailable

7 if the accuracy is out of range,

yawRateValue sint16 Vehicle rotation around

yawRateConfidence V2xFac\_YawRateConfidenceType

this structure shall be used according that document.

Description DF\_YawRate as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

Description Enumeration of DE\_YawRateConfidence as defined in ETSI TS 102 894-2 V1.2.1.

YAWRATECONFIDENCE\_DEGSEC\_000\_01 0x00 0 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_000\_05 0x01 1 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_000\_10 0x02 2 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_001\_00 0x03 3 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_005\_00 0x04 4 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_010\_00 0x05 5 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_100\_00 0x06 6 if the accuracy is equal to or

YAWRATECONFIDENCE\_UNAVAILABLE 0x08 8 if the accuracy information is

99 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

YAWRATECONFIDENCE\_OUTOFRANGE 0x07

Name V2xFac\_YawRateType

Kind Structure

Elements

Variation --

Kind Type

from uint8

Derived

Range

Variation --

**[SWS\_V2xFac\_00054]** ⌈

⌋ ()

**[SWS\_V2xFac\_00245]** ⌈

Name V2xFac\_YawRateConfidenceType

⌋ ()

AUTOSAR CP Release 4.4.0

Absolute accuracy range for reported yaw

certain point in time.

vehicle acceleration

direction

vehicle acceleration

Marks optional children

steering wheel angle value.

steeringWheelAngleValue uint16 Steering wheel angle of the vehicle at

lateralAccelerationValue sint16 Vehicle acceleration at lateral direction

lateralAccelerationConfidence uint8 The absolute accuracy of a reported

verticalAccelerationValue sint16 Vehicle acceleration at vertival

Description DF\_VerticalAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

verticalAccelerationConfidence uint8 The absolute accuracy of a reported

steeringWheelAngleConfidence uint8 Absolute accuracy for a reported

Description DF\_SteeringWheelAngle as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Description DF\_LateralAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

100 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements presence V2xFac\_CenDsrcTollingZonePresenceType

Name V2xFac\_SteeringWheelAngleType

Name V2xFac\_LateralAccelerationType

Name V2xFac\_VerticalAccelerationType

Name V2xFac\_CenDsrcTollingZoneType

Kind Structure

Elements

Variation --

Elements

Variation --

**[SWS\_V2xFac\_00056]** ⌈

Kind Structure

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00057]** ⌈

Kind Structure

⌋ ()

**[SWS\_V2xFac\_00055]** ⌈

Kind Structure

⌋ ()

101 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

elements within this structure shall be used according that document.

choice V2xFac\_LowFrequencyContainerChoiceTyp e

LowFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data

V2xFac\_BasicVehicleContainerLowFrequen cyType --

protectedZoneLatitude sint32

protectedZoneLongitude sint32

cenDsrcTollingZoneID sint32

Name V2xFac\_CenDsrcTollingZonePresenceType

Description Presence flags for V2xFac\_CenDsrcTollingZoneType

Variation --

**[SWS\_V2xFac\_00185]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00058]** ⌈

ency

Kind Structure

Name V2xFac\_LowFrequencyContainerType

basicVehicleContainerLowFrequ

Derived from uint8

Elements

Elements

Descripti on

Variation --

⌋ ()

⌋ ()

Description DF\_CenDsrcTollingZone as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

bit cenDsrcTollingZoneID 0x01 Bit 0 (LSB): Optional child present

AUTOSAR CP Release 4.4.0

present or

The latitude of the CEN DSRC road

The longitude of the CEN DSRC road side equipment

The ID of the CEN DSRC road side equipment

> Mark which eleme nt is filled

not

side equipment

⌋ ()

**[SWS\_V2xFac\_00186]** ⌈

W\_FREQ

**[SWS\_V2xFac\_00187]** ⌈

Kind Structure

Kind Type

from uint8

Derived

Descripti

Variation --

Elements

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00188]** ⌈

Name V2xFac\_VehicleRoleType

⌋ ()

⌋ ()

Name V2xFac\_LowFrequencyContainerChoiceType

on Enumeration of Choice V2xFac\_LowFrequencyContainerType

Name V2xFac\_BasicVehicleContainerLowFrequencyType

Range V2XFAC\_LOWFREQCONTAINER\_BASIC\_VEHICLE\_CONTAINER\_LO

vehicleRole V2xFac\_VehicleRoleType Vehicle role

exteriorLights V2xFac\_ExteriorLightsType Exterior Lights

pathHistory V2xFac\_PathHistoryType Path History

Description BasicVehicleLowFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

102 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_VEHICLEROLE\_PUBLIC\_TRANSPORT 0x01 vehicle is used to operate

Description Enumeration of DE\_VehicleRole as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_VEHICLEROLE\_DEFAULT 0x00

V2XFAC\_VEHICLEROLE\_SPECIAL\_TRANSPORT 0x02

AUTOSAR CP Release 4.4.0

0x0 1

default vehicle role as indicated by the vehicle

public transport service

vehicle is used for special transport purpose, e.g. oversized trucks

type

Eleme nt choose n

103 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit leftTurnSignalOn 0x20 Bit 5: left turn signal on

Kind Name Mask Description

V2XFAC\_VEHICLEROLE\_DANGEROUS\_GOODS 0x03

V2XFAC\_VEHICLEROLE\_ROAD\_WORK 0x04

V2XFAC\_VEHICLEROLE\_RESCUE 0x05

V2XFAC\_VEHICLEROLE\_EMERGENCY 0x06

V2XFAC\_VEHICLEROLE\_AGRICULTURAL 0x08

V2XFAC\_VEHICLEROLE\_COMMERCIAL 0x09

Variation --

**[SWS\_V2xFac\_00189]** ⌈

Kind Bitfield

Derived from uint8

Elements

Name V2xFac\_ExteriorLightsType

⌋ ()

V2XFAC\_VEHICLEROLE\_SAFETY\_CAR 0x07 vehicle is used for public

V2XFAC\_VEHICLEROLE\_MILITARY 0x0a vehicle is used for military

V2XFAC\_VEHICLEROLE\_ROAD\_OPERATOR 0x0b vehicle is used in road

V2XFAC\_VEHICLEROLE\_TAXI 0x0c vehicle is used to provide

V2XFAC\_VEHICLEROLE\_RESERVED\_1 0x0d reserved for future usage

V2XFAC\_VEHICLEROLE\_RESERVED\_2 0x0e reserved for future usage

V2XFAC\_VEHICLEROLE\_RESERVED\_3 0x0f reserved for future usage

bit lowBeamHeadlightsOn 0x80 Bit 7: low beam headlights on

bit highBeamHeadlightsOn 0x40 Bit 6: high beam headlights on

AUTOSAR CP Release 4.4.0

vehicle is used for dangerous goods transportation

roadwork or road maintenance mission

vehicle is used for emergency mission, e.g. ambulance, fire brigade

safety, e.g. patrol

vehicle is used for agriculture, e.g. farm

vehicle is used for transportation of commercial goods

operator missions

an authorized taxi service

service

tractor

purpose

vehicle is used to realize

vehicle is used for rescue purpose in case of an accident, e.g. as a towing

bit rightTurnSignalOn 0x10 Bit 4: right turn signal on

bit reverseLightOn 0x04 Bit 2: reverse light on

bit parkingLightsOn 0x01 Bit 0: parking lights on

bit fogLightOn 0x02 Bit 1: fog light on

Description BitString DE\_ExteriorLights as defined in ETSI TS 102 894-2 V1.2.1.

pathPosition V2xFac\_DeltaReferencePositionType

this structure shall be used according that document.

Kind Name Mask Description

bit pathDeltaTime 0x01 Bit 0 (LSB): Optional child present

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00190]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00061]** ⌈

Kind Structure

Derived from uint8

Elements

⌋ ()

⌋ ()

**[SWS\_V2xFac\_00060]** ⌈

Kind Structure

Name V2xFac\_PathPointType

pathDeltaTime uint16

Name V2xFac\_PathPointPresenceType

Description Presence flags for V2xFac\_PathPointType

Name V2xFac\_PublicTransportContainerType

bit daytimeRunningLightsOn 0x08 Bit 3: daytime running lights on

presence V2xFac\_PathPointPresenceType Mark optional children present

Description DF\_PathPoint as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

or not

measured.

Defines a geographical point position as offset position to a reference geographical point.

Presents the time difference when two consecutive PathPoint values are

childs present

104 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements presence V2xFac\_PublicTransportContainerPresenceType Mark optional

105 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

embarkationStatus boolean

Variation --

**[SWS\_V2xFac\_00191]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00229]** ⌈

Kind Structure

Name V2xFac\_PtActivationType

Derived from uint8

⌋ ()

Elements

Elements

Variation --

**[SWS\_V2xFac\_00237]** ⌈

Name V2xFac\_PtActivationDataType

⌋ ()

⌋ ()

ptActivation V2xFac\_PtActivationType

Name V2xFac\_PublicTransportContainerPresenceType

Description PublicTransportContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_PublicTransportContainerType

ptActivationData V2xFac\_PtActivationDataType

Description DF\_PtActivation as defined in ETSI TS 102 894-2 V1.2.1.

bit ptActivation 0x01 Bit 0 (LSB): Optional child present

ptActivationType uint8 Indicates a certain coding type of

the PtActivationData

transportation

Controlling traffic signal systems to prioritize and speed up public

AUTOSAR CP Release 4.4.0

or not

Indicates whether the passenger embarkation is currently ongoing

Used by public transport vehicles for controlling traffic lights, barriers, bollards, etc.

count uint8 Number of valid elements within array.

Description DF\_PtActivationData as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

lightBarSirenInUse V2xFac\_LightBarSirenInUseType Indicates whether light-

Array of uint8 --

Size 20

within this structure shall be used according that document.

specialTransportType V2xFac\_SpecialTransportTypeType

Description SpecialTransportContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

bit heavyLoad 0x08 Bit 3: heavy load

bit excessWidth 0x04 Bit 2: excess width

bit excessLength 0x02 Bit 1: excess length

Description BitString DE\_SpecialTransportType as defined in ETSI TS 102 894-2 V1.2.1.

bit excessHeight 0x01 Bit 0 (LSB): excess height

106 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Structure

values

**[SWS\_V2xFac\_00062]** ⌈

Kind Structure

Name V2xFac\_SpecialTransportContainerType

Name V2xFac\_SpecialTransportTypeType

Name V2xFac\_LightBarSirenInUseType

Elements

Variation --

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00192]** ⌈

**[SWS\_V2xFac\_00193]** ⌈

Kind Bitfield

Kind Bitfield

Derived from uint8

Elements

⌋ ()

⌋ ()

AUTOSAR CP Release 4.4.0

Indicates whether the originating ITS-S is mounted on a special transport vehicle

bar or a siren is in use

107 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

Description BitString DE\_LightBarSirenInUse as defined in ETSI TS 102 894-2 V1.2.1.

Description DangerousGoodsContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

ption Enumeration of DE\_DangerousGoodsBasic as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_1 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_2 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_3 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_4 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_5 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_6 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_GASES 0x

Elements dangerousGoodsBasic V2xFac\_DangerousGoodsBasicType

bit lightBarActivated 0x02 Bit 1: light bar activated

bit sirenActivated 0x01 Bit 0 (LSB): siren activated

Derived from uint8

**[SWS\_V2xFac\_00064]** ⌈

**[SWS\_V2xFac\_00194]** ⌈

Name V2xFac\_DangerousGoodsBasicType

Kind Structure

Variation --

Kind Type

Derive d from uint8

Descri

Range

⌋ ()

Name V2xFac\_DangerousGoodsContainerType

Elements

⌋ ()

AUTOSAR CP Release 4.4.0

Identifies the type of the dangerous goods transported

00

01

02

03

04

05

06

explosiv es 1

explosiv es 2

explosiv es 3

explosiv es 4

explosiv es 5

explosiv es 6

flamma ble gases

108 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_DANGEROUSGOODSBASIC\_NON\_FLAMMABLE\_GASES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_GASES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_LIQUIDS 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_SOLIDS 0x

V2XFAC\_DANGEROUSGOODSBASIC\_SUBSTANCES\_LIBLE\_TO\_SPON

V2XFAC\_DANGEROUSGOODSBASIC\_SUBSTANCES\_EMITTING\_FLAM

V2XFAC\_DANGEROUSGOODSBASIC\_OXIDIZING\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_ORGANIC\_PEROXIDES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_INFECTIOUS\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_RADIOACTIVE\_MATERIAL 0x

V2XFAC\_DANGEROUSGOODSBASIC\_CORROSIVE\_SUBSTANCES 0x

MABLE\_GASES\_UPON\_CONTACT\_WITH\_WATER

TANEOUS\_COMBUSTION

AUTOSAR CP Release 4.4.0

07

08

09

0a

0x 0b

0x 0c

0d

0e

0f

10

11

12

non flamma ble gases

toxic gases

flamma ble liquids

flamma ble solids

substan ces lible to spontan eous combus tion

substan ces emitting flamma ble gases upon contact with water

oxidizin g substan ces

organic peroxid es

toxic substan ces

infectiou s substan ces

radioact ive material

corrosiv e substan ces

109 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit roadworksSubCauseCode 0x02 Bit 1: Optional child present

bit closedLanes 0x01 Bit 0 (LSB): Optional child present

V2XFAC\_DANGEROUSGOODSBASIC\_MISCELLANEOUS\_DANGEROUS

presence V2xFac\_RoadWorksContainerBasicPresence

RoadWorksContainerBasic as defined in ETSI EN 302 637-2 V1.3.2. Values for data

elements within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_RoadWorksContainerBasicType

Type

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

closedLanes V2xFac\_ClosedLanesType

Name V2xFac\_RoadWorksContainerBasicPresenceType

\_SUBSTANCES

**[SWS\_V2xFac\_00065]** ⌈

Kind Structure

Name V2xFac\_RoadWorksContainerBasicType

roadworksSubCauseCo de uint8

Variati on --

Elements

Descriptio

Variation --

**[SWS\_V2xFac\_00195]** ⌈

Kind Bitfield

Derived from uint8

Elements

n

⌋ ()

⌋ ()

AUTOSAR CP Release 4.4.0

0x 13 miscella neous dangero us substan ces

Mark optional childs present

Information on the type of roadwork

Indicates whether lightbar or a siren is in use

Information about the opening/closu re status of the lanes ahead

or not

⌋ ()

**[SWS\_V2xFac\_00066]** ⌈

**[SWS\_V2xFac\_00067]** ⌈

Kind Structure

Kind Structure

Variation --

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00196]** ⌈

Kind Bitfield

from uint8

Name V2xFac\_EmergencyPriorityType

⌋ ()

Derived

Elements

Name V2xFac\_RescueContainerType

Name V2xFac\_EmergencyContainerType

110 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit requestForRightOfWay 0x02 Bit 1: request for right of way

bit requestForFreeCrossingAtATrafficLight 0x01 Bit 0 (LSB): request for free

Kind Name Mask Description

Elements lightBarSirenInUse V2xFac\_LightBarSirenInUseType Indicates whether light-

Description RescueContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

presence V2xFac\_EmergencyContainerPresenceType

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

emergencyPriority V2xFac\_EmergencyPriorityType

Description EmergencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

incidentIndication V2xFac\_CauseCodeType

within this structure shall be used according that document.

AUTOSAR CP Release 4.4.0

bar or a siren is in use

Mark optional childs present or

Indicates whether light-bar or a siren

Describes the event type of the emergency or safety mission

Right of way indicator of the

vehicle

not

is in use

111 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description SafetyCarContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

within this structure shall be used according that document.

Description BitString DE\_EmergencyPriority as defined in ETSI TS 102 894-2

Kind Name Mask Description

bit incidentIndication 0x02 Bit 1: Optional child present

bit emergencyPriority 0x01 Bit 0 (LSB): Optional child present

presence V2xFac\_SafetyCarContainerPresenceType Mark optional childs

Name V2xFac\_EmergencyContainerPresenceType

Description Presence flags for V2xFac\_EmergencyContainerType

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

incidentIndication V2xFac\_CauseCodeType

trafficRule V2xFac\_TrafficRuleType

speedLimit uint8

⌋ ()

**[SWS\_V2xFac\_00197]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00068]** ⌈

Kind Structure

Name V2xFac\_SafetyCarContainerType

Derived from uint8

Elements

Elements

Variation --

**[SWS\_V2xFac\_00198]** ⌈

⌋ ()

⌋ ()

AUTOSAR CP Release 4.4.0

present or not

in use

type of the

mission

car

car

Indicates whether light-bar or a siren is

Describes the event

emergency or safety

Indicates whether vehicles are allowed to overtake a safety

Indicates whether a speed limit is applied to vehicles following the safety

crossing at a traffic light

ItsPduHeader

present or not

DENM

112 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_SafetyCarContainerPresenceType

Description Presence flags for V2xFac\_SafetyCarContainerType

**8.7.3.4 DENM specific Implementation DataTypes**

Name V2xFac\_DenmMessageRootType

Kind Name Mask Description

bit incidentIndication 0x04 Bit 2: Optional child present

bit trafficRule 0x02 Bit 1: Optional child present

itsPduHeader V2xFac\_ItsPduHeaderType Structure of the

Description DENM root message as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements within this structure shall be used according that document.

denm V2xFac\_DenMsgType Structure of the DEN data

transactionId uint32 TransactionId for received

presence V2xFac\_DenMsgPresenceType Mark optional childs

management V2xFac\_ManagementContainerType management container

situation V2xFac\_SituationContainerType situation container

location V2xFac\_LocationContainerType location container

alacarte V2xFac\_AlacarteContainerType alacarte container

DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements within this structure shall be used according that

bit speedLimit 0x01 Bit 0 (LSB): Optional child present

Kind Bitfield

**[SWS\_V2xFac\_00069]** ⌈

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00070]** ⌈

Kind Structure

Name V2xFac\_DenMsgType

document.

⌋ ()

Elements

Description

Derived from uint8

Elements

⌋ ()

113 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_00199]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00071]** ⌈

Kind Structure

Derived from uint8

Name V2xFac\_DenMsgPresenceType

Description Presence flags for V2xFac\_DenMsgType

detectionTime uint64

referenceTime uint64

Name V2xFac\_ManagementContainerType

Kind Name Mask Description

bit situation 0x04 Bit 2: Optional child present

bit location 0x02 Bit 1: Optional child present

presence V2xFac\_ManagementContainerPresenceTyp

actionId V2xFac\_ActionIdType Action

e

termination V2xFac\_TerminationType

bit alacarte 0x01 Bit 0 (LSB): Optional child present

⌋ ()

Elements

Elements

⌋ ()

AUTOSAR CP Release 4.4.0

Mark optional

childs present or

identifier

Time at which the event is detected

Refers to the time at which a new DENM, an update DENM or a cancellation DENM is generated

Indicates if the type of generated DENM is a cancellation DENM or a negation DENM.

not

114 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_TERMINATION\_ISNEGATION 0x01 --

V2XFAC\_TERMINATION\_ISCANCELLATION 0x00 Cancellation

ManagementContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

elements within this structure shall be used according that document.

Description Enumeration of Termination as defined in ETSI EN 302 637-3 V1.2.2.

eventPosition V2xFac\_ReferencePositionType

relevanceDistance V2xFac\_RelevanceDistanceType

<sup>n</sup> V2xFac\_RelevanceTrafficDirectionType

relevanceTrafficDirectio

validityDuration uint32

transmissionInterval uint16

stationType uint8

Descriptio

Variation --

**[SWS\_V2xFac\_00240]** ⌈

Kind Type

Derived from uint8

Variation --

Name V2xFac\_TerminationType

n

⌋ ()

Range

AUTOSAR CP Release 4.4.0

Geographical position of the detected

The distance in which event

information is relevant for the receiving

estimation of how long the event may persist

Time interval between two consecutive message transmission

Station type information of the originating ITS-S

s

event

ITS-S

Traffic direction that is relevant to information indicated in a message

⌋ ()

Range

⌋ ()

Variation --

Kind Type

from uint8

Derived

Descriptio

Range

⌋ ()

Variation --

**[SWS\_V2xFac\_00201]** ⌈

CTIONS

C

C

**[SWS\_V2xFac\_00202]** ⌈

Name V2xFac\_ManagementContainerPresenceType

AFFIC

Name V2xFac\_RelevanceTrafficDirectionType

**[SWS\_V2xFac\_00200]** ⌈

Kind Type

Derived from uint8

Name V2xFac\_RelevanceDistanceType

Description Enumeration of DE\_RelevanceDistance as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_50\_M 0x00 less than 50 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_100\_M 0x01 less than 100 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_200\_M 0x02 less than 200 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_500\_M 0x03 less than 500 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_1000\_M 0x04 less than 1000 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_5\_KM 0x05 less than 5 km

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_10\_KM 0x06 less than 10 km

V2XFAC\_RELEVANCEDISTANCE\_OVER\_10\_KM 0x07 over 10 km

115 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<sup>n</sup> Enumeration of DE\_RelevanceTrafficDirection as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_RELEVANCETRAFFICDIRECTION\_ALL\_TRAFFIC\_DIRE

V2XFAC\_RELEVANCETRAFFICDIRECTION\_UPSTREAM\_TRAFFI

V2XFAC\_RELEVANCETRAFFICDIRECTION\_DOWNSTREAM\_TR

V2XFAC\_RELEVANCETRAFFICDIRECTION\_OPPOSITE\_TRAFFI

AUTOSAR CP Release 4.4.0

0x0 0

0x0 1

0x0 2

0x0 3

all traffic directions

upstream traffic

downstrea m traffic

opposite traffic

116 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit linkedCause 0x02 Bit 1: Optional child present

bit eventHistory 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

Description Presence flags for V2xFac\_ManagementContainerType

bit termination 0x08 Bit 3: Optional child present

bit relevanceDistance 0x04 Bit 2: Optional child present

bit relevanceTrafficDirection 0x02 Bit 1: Optional child present

bit transmissionInterval 0x01 Bit 0 (LSB): Optional child present

presence V2xFac\_SituationContainerPresenceType Mark optional childs

eventType V2xFac\_CauseCodeType Encoded value of a

linkedCause V2xFac\_CauseCodeType Encoded value of a

eventHistory V2xFac\_EventHistoryType EventHistory

Description SituationContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

Kind Bitfield

**[SWS\_V2xFac\_00073]** ⌈

Kind Structure

Name V2xFac\_SituationContainerType

informationQuality uint8

Name V2xFac\_SituationContainerPresenceType

Description Presence flags for V2xFac\_SituationContainerType

Derived from uint8

Elements

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00203]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

Elements

AUTOSAR CP Release 4.4.0

present or not

by the ITS-S application

traffic event type

traffic event type

Quality level of the information provided

present or not

point.

point.

detected event point.

Time travelled by the detecting ITS-S since the previous detected event

Information quality of the detection for this event

count uint8 Number of valid elements within array.

presence V2xFac\_EventPointPresenceType Mark optional childs

eventPosition V2xFac\_DeltaReferencePositionType Offset position of a

Description DF\_EventPoint as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

Array of V2xFac\_EventPointType --

Size 23

Description DF\_EventHistory as defined in ETSI TS 102 894-2 V1.2.1.

⌋ ()

Elements

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00204]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Variation --

**[SWS\_V2xFac\_00075]** ⌈

Kind Structure

Name V2xFac\_EventHistoryType

values

**[SWS\_V2xFac\_00076]** ⌈

Kind Structure

Name V2xFac\_EventPointType

eventDeltaTime uint16

informationQuality uint8

Name V2xFac\_EventPointPresenceType

Description Presence flags for V2xFac\_EventPointType

117 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child present

⌋ ()

Elements

Variation --

Kind Type

from uint8

Derived

Descripti

Range

**[SWS\_V2xFac\_00241]** ⌈

Name V2xFac\_RoadTypeType

POSITELANES

PPOSITELANES

⌋ ()

**[SWS\_V2xFac\_00077]** ⌈

Kind Structure

Name V2xFac\_LocationContainerType

presence V2xFac\_LocationContainerPresenceType

traces V2xFac\_TracesType One or more

roadType V2xFac\_RoadTypeType Type of a road

Description LocationContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

within this structure shall be used according that document.

on Enumeration of DE\_RoadType as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_ROADTYPE\_URBAN\_NOSTRUCTURALSEPARATIONTOOP

V2XFAC\_ROADTYPE\_URBAN\_WITHSTRUCTURALSEPARATIONTOO

eventSpeed V2xFac\_SpeedType

eventPositionHeading V2xFac\_HeadingType

118 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Mark optional childs present

Moving speed of a detected

The heading direction of the

or not

event

event

paths

segment.

0x0 0

0x0 1

Urban road without structur al separati on to opposit e lanes.

Urban road with structur al separati on to

119 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit eventSpeed 0x04 Bit 2: Optional child present

bit eventPositionHeading 0x02 Bit 1: Optional child present

Kind Name Mask Description

V2XFAC\_ROADTYPE\_NONURBAN\_NOSTRUCTURALSEPARATIONT

V2XFAC\_ROADTYPE\_ONURBAN\_WITHSTRUCTURALSEPARATIONT

Array of V2xFac\_PathHistoryType --

Size 7

Description DF\_Traces as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 7.

count uint8 Number of valid elements within array.

OOPPOSITELANES

OOPPOSITELANES

Variatio <sup>n</sup> --

Elements

⌋ ()

Variation --

**[SWS\_V2xFac\_00205]** ⌈

Kind Structure

Name V2xFac\_TracesType

values

**[SWS\_V2xFac\_00206]** ⌈

Kind Bitfield

Derived from uint8

Elements

Name V2xFac\_LocationContainerPresenceType

⌋ ()

AUTOSAR CP Release 4.4.0

0x0 2

0x0 3

opposit e lanes.

Nonurban road without structur al separati on to opposit e lanes.

Nonurban road with structur al separati on to opposit e lanes.

bit roadType 0x01 Bit 0 (LSB): Optional child present

Description Presence flags for V2xFac\_LocationContainerType

presence V2xFac\_AlacarteContainerPresenceType

impactReduction V2xFac\_ImpactReductionContainerType --

roadWorks V2xFac\_RoadWorksContainerExtendedType --

stationaryVehicle V2xFac\_StationaryVehicleContainerType --

Description AlacarteContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

positioningSolution V2xFac\_PositioningSolutionTypeType

within this structure shall be used according that document.

⌋ ()

Elements

Variation --

Kind Type

from uint8

Derived

Descriptio

Range

**[SWS\_V2xFac\_00207]** ⌈

UTION

Name V2xFac\_PositioningSolutionTypeType

⌋ ()

**[SWS\_V2xFac\_00078]** ⌈

Kind Structure

Name V2xFac\_AlacarteContainerType

lanePosition sint8

externalTemperature sint8

120 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSS 0x0 Global

<sup>n</sup> Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_POSITIONINGSOLUTIONTYPE\_NO\_POSITIONING\_SOL

AUTOSAR CP Release 4.4.0

Mark optional childs present or

The lane position of the event position

Indicates the ambient temperature at the event position

Indicates the positioning technology being used to estimate a geographical

position

0x0

<sup>0</sup> No GNSS

not

121 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

heightLonCarrRight uint8 Height of right

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSS 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSSPLUSDR 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSSPLUSDR 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DR 0x0

Kind Name Mask Description

bit lanePosition 0x20 Bit 5: Optional child present

bit impactReduction 0x10 Bit 4: Optional child present

bit externalTemperature 0x08 Bit 3: Optional child present

bit roadWorks 0x04 Bit 2: Optional child present

bit positioningSolution 0x02 Bit 1: Optional child present

bit stationaryVehicle 0x01 Bit 0 (LSB): Optional child present

Variation --

**[SWS\_V2xFac\_00208]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00079]** ⌈

Kind Structure

Derived from uint8

Elements

⌋ ()

Elements

Name V2xFac\_AlacarteContainerPresenceType

Description Presence flags for V2xFac\_AlacarteContainerType

Name V2xFac\_ImpactReductionContainerType

heightLonCarrLeft uint8

⌋ ()

AUTOSAR CP Release 4.4.0

2

3

4

5

1 Navigatio

n Satellite System

Differenti al GNSS

GNSS and dead reckoning

Differenti al GNSS and dead reckoning

dead reckoning

Height of left longitudinal carrier of the vehicle from base to top

122 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

posLonCarrLeft uint8

posLonCarrRight uint8

posCentMass uint8

wheelBaseVehicle uint8

turningRadius uint8

posFrontAx uint8

positionOfPillars V2xFac\_PositionOfPillarsType

AUTOSAR CP Release 4.4.0

longitudinal carrier of the vehicle from base to top

Distance from the centre of vehicle front bumper to the front of the left longitudinal carrier of vehicle

Distance from the centre of vehicle front bumper to the front of the right longitudinal carrier of vehicle

Indicates the perpendicular inter-distance of neighbouring

Indicates the perpendicular distance from the centre of mass of an empty load vehicle

Perpendicular distance between front and rear axle of the wheel base of vehicle

The smallest circular turn (i.e. U-turn) that the vehicle is capable of making

Perpendicular distance between the vehicle front line of the bounding box and the

wheel axle in 10 centimetres

front

pillar

123 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

positionOfOccupants V2xFac\_PositionOfOccupantsType

e

V2xFac\_RequestResponseIndicationTyp

ImpactReductionContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

elements within this structure shall be used according that document.

count uint8 Number of valid elements within array.

Description DF\_PositionOfPillars as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be

Array of uint8 --

Size 3

vehicleMass uint16

requestResponseIndicatio

n

**[SWS\_V2xFac\_00209]** ⌈

values

3.

**[SWS\_V2xFac\_00210]** ⌈

Kind Bitfield

Derived from uint32

Name V2xFac\_PositionOfOccupantsType

Kind Structure

Name V2xFac\_PositionOfPillarsType

Descriptio

Elements

Variation --

⌋ ()

Variation --

n

⌋ ()

AUTOSAR CP Release 4.4.0

indicates whether a in vehicle seat is occupied at the moment when

impactReductio n is generated

Mass of an empty loaded vehicle in multiple of 100

the

kg

This DE includes whether an ITS message is transmitted as request from ITS-S or a response transmitted from ITS-S after receiving request from other ITS-Ss

124 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_REQUESTRESPONSEINDICATION\_REQUEST 0x00 Request

V2XFAC\_REQUESTRESPONSEINDICATION\_RESPONSE 0x01 Response

Description Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2

Kind Name Mask Description

bit row1LeftOccupied 0x80000 Bit 19: row 1 left occupied

bit row1RightOccupied 0x40000 Bit 18: row 1 right occupied

bit row1MidOccupied 0x20000 Bit 17: row 1 mid occupied

bit row1NotDetectable 0x10000 Bit 16: row 1 not detectable

bit row1NotPresent 0x8000 Bit 15: row 1 not present

bit row2LeftOccupied 0x4000 Bit 14: row 2 left occupied

bit row2RightOccupied 0x2000 Bit 13: row 2 right occupied

bit row2MidOccupied 0x1000 Bit 12: row 2 mid occupied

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

Description BitString DE\_PositionOfOccupants as defined in ETSI TS 102 894-2 V1.2.1.

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

Elements

⌋ ()

**[SWS\_V2xFac\_00242]** ⌈

V1.2.1.

Kind Type

from uint8

Derived

Range

Variation --

Name V2xFac\_RequestResponseIndicationType

⌋ ()

**[SWS\_V2xFac\_00080]** ⌈

Kind Structure

Elements

Name V2xFac\_RoadWorksContainerExtendedType

presence V2xFac\_RoadWorksContainerExtendedPresenc

eType

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

closedLanes V2xFac\_ClosedLanesType

restriction V2xFac\_RestrictedTypesType

incidentIndication V2xFac\_CauseCodeType

trafficFlowRule V2xFac\_TrafficRuleType

speedLimit uint8

startingPointSpeedLi

125 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

referenceDenms V2xFac\_ReferenceDenmsType Indicates a

recommendedPath V2xFac\_ItineraryPathType --

mit V2xFac\_DeltaReferencePositionType --

AUTOSAR CP Release 4.4.0

Mark optional childs present

or not

Indicates whether lightbar or a siren is in use

Indicates the opening/closu re status of a lane or a set of lanes

List of ITS-S types to which a certain traffic

restriction e.g. the speed limit, applies

Speed limitation applied to a geographical position, a road section

or a

the

geographical region

Describes the event type of

emergency or safety mission

Indicates traffic rules that apply to vehicles at a certain position

sequence of

RoadWorksContainerExtended as defined in ETSI EN 302 637-3 V1.2.2. Values for data

elements within this structure shall be used according that document.

count uint8 Number of valid elements within array

Description DF\_RestrictedTypes as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be

count uint8 Number of valid elements within

Array of V2xFac\_ReferencePositionType --

Size 40

Description DF\_ItineraryPath as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 40.

array.

Array of uint8 --

Size 3

126 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range V2XFAC\_TRAFFICRULE\_NO\_PASSING 0x00 Overtaking is

Description Enumeration of DE\_TrafficRule as defined in ETSI TS 102 894-2 V1.2.1.

Descriptio

Elements

Variation --

⌋ ()

Elements

Variation --

Kind Type

from uint8

Derived

⌋ ()

Variation --

**[SWS\_V2xFac\_00211]** ⌈

values

3.

**[SWS\_V2xFac\_00212]** ⌈

Kind Structure

Name V2xFac\_ItineraryPathType

values

**[SWS\_V2xFac\_00213]** ⌈

Name V2xFac\_TrafficRuleType

Kind Structure

Name V2xFac\_RestrictedTypesType

n

⌋ ()

AUTOSAR CP Release 4.4.0

actionIDs for different DENMs that describe the same event

127 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_TRAFFICRULE\_NO\_PASSING\_FOR\_TRUCKS 0x01

V2XFAC\_TRAFFICRULE\_PASS\_TO\_RIGHT 0x02

Array of V2xFac\_ActionIdType --

Size 8

Kind Name Mask Description

bit lightBarSirenInUse 0x100 Bit 8: Optional child present

bit closedLanes 0x80 Bit 7: Optional child present

bit restriction 0x40 Bit 6: Optional child present

bit speedLimit 0x20 Bit 5: Optional child present

bit incidentIndication 0x10 Bit 4: Optional child present

bit recommendedPath 0x08 Bit 3: Optional child present

bit startingPointSpeedLimit 0x04 Bit 2: Optional child present

bit trafficFlowRule 0x02 Bit 1: Optional child present

bit referenceDenms 0x01 Bit 0 (LSB): Optional child present

Name V2xFac\_RoadWorksContainerExtendedPresenceType

Variation --

**[SWS\_V2xFac\_00214]** ⌈

values

**[SWS\_V2xFac\_00215]** ⌈

Kind Bitfield

Derived from uint16

Elements

Kind Structure

Name V2xFac\_ReferenceDenmsType

⌋ ()

Elements

Variation --

⌋ ()

V2XFAC\_TRAFFICRULE\_PASS\_TO\_LEFT 0x03 Vehicles should

count uint8 Number of valid elements within array.

Description ReferenceDenms as defined in ETSI EN 302 637-3 V1.2.2. Size of the Array shall be 8.

AUTOSAR CP Release 4.4.0

vehicles

trucks

lane

prohibited for all

Overtaking is prohibited for

Vehicles should pass to the right

pass to the left lane

128 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

elements within this structure shall be used according that document.

StationaryVehicleContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

Description Presence flags for V2xFac\_RoadWorksContainerExtendedType

ype

stationarySince V2xFac\_StationarySinceType

stationaryCause V2xFac\_CauseCodeType

ds V2xFac\_DangerousGoodsExtendedType

vehicleIdentification V2xFac\_VehicleIdentificationType

energyStorageType V2xFac\_EnergyStorageType

presence V2xFac\_StationaryVehicleContainerPresenceT

⌋ ()

**[SWS\_V2xFac\_00081]** ⌈

Kind Structure

Elements

Descriptio

Variation --

n

⌋ ()

Name V2xFac\_StationaryVehicleContainerType

carryingDangerousGoo

numberOfOccupants uint8

AUTOSAR CP Release 4.4.0

Mark optional childs present or

not

Duration in minutes of a vehicle being stationary

Additional information to describe causes of the stationary vehicle

In case the stationary vehicle is carrying dangerous goods

Number of occupants in a vehicle

Provides information related to the

identificatio n of a vehicle

Type of energy being used and stored

**[SWS\_V2xFac\_00216]** ⌈

S

**[SWS\_V2xFac\_00217]** ⌈

Kind Bitfield

Derived from uint8

Elements

Name V2xFac\_EnergyStorageType

Variation --

⌋ ()

Kind Type

from uint8

Derived

Descriptio

Range

Name V2xFac\_StationarySinceType

<sup>n</sup> Enumeration of DE\_StationarySince as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_1\_MINUTE 0x0

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_2\_MINUTES 0x0

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_15\_MINUTES 0x0

V2XFAC\_STATIONARYSINCE\_EQUAL\_OR\_GREATER\_15\_MINUTE

Kind Name Mask Description

bit diesel 0x04 Bit 2: diesel

Description BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2 V1.2.1.

bit gasoline 0x02 Bit 1: gasoline

bit hydrogenStorage 0x40 Bit 6: hydrogen storage

bit liquidPropaneGas 0x10 Bit 4: liquid propane gas

bit electricEnergyStorage 0x20 Bit 5: electric energy storage

bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

129 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit ammonia 0x01 Bit 0 (LSB): ammonia

AUTOSAR CP Release 4.4.0

0

1

2

0x0 3

less than 1 minute

less than 2 minute s

less than 15 minute s

equal or greater 15 minute s

⌋ ()

**[SWS\_V2xFac\_00218]** ⌈

**[SWS\_V2xFac\_00236]** ⌈

Kind Structure

Name V2xFac\_DangerousGoodsExtendedType

dangerousGoodsTyp

unNumber uint16

elevatedTemperature boolean

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Elements

Name V2xFac\_StationaryVehicleContainerPresenceType

Kind Name Mask Description

Description Presence flags for V2xFac\_StationaryVehicleContainerType

pe

<sup>e</sup> V2xFac\_DangerousGoodsBasicType

bit stationarySince 0x20 Bit 5: Optional child present

bit stationaryCause 0x10 Bit 4: Optional child present

bit carryingDangerousGoods 0x08 Bit 3: Optional child present

bit numberOfOccupants 0x04 Bit 2: Optional child present

bit vehicleIdentification 0x02 Bit 1: Optional child present

presence V2xFac\_DangerousGoodsExtendedPresenceTy

bit energyStorageType 0x01 Bit 0 (LSB): Optional child present

130 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

tunnelsRestricted boolean whether the

AUTOSAR CP Release 4.4.0

Mark optional childs present or

not

Type of dangerous goods

4-digit number that identifies the substance of

the

dangerous goods

Whether the carried dangerous goods are transported at high temperature

heavy

131 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description emergencyActionCode as defined in DangerousGoodsExtended in ETSI TS 102 894-2

count uint8 Number of valid elements within array.

DF\_DangerousGoodsExtended as defined in ETSI TS 102 894-2 V1.2.1. Values for

data elements within this structure shall be used according that document.

limitedQuantity boolean

<sup>e</sup> V2xFac\_EmergencyActionCodeType

phoneNumber V2xFac\_PhoneNumberType

companyName V2xFac\_CompanyNameType

Array of uint8 --

Size 24

V1.2.1. Size of the Array shall be 24.

emergencyActionCod

Descriptio

Elements

Variation --

Variation --

**[SWS\_V2xFac\_00219]** ⌈

values

Kind Structure

Name V2xFac\_EmergencyActionCodeType

n

⌋ ()

AUTOSAR CP Release 4.4.0

vehicle carrying dangerous goods is restricted to enter tunnels

whether the carried dangerous goods are packed with limited quantity

Physical signage placard at the vehicle

Contact phone number of assistance service in case of incident or accident

Name of company that

manages the transportatio n of the dangerous goods

⌋ ()

Elements

Variation --

⌋ ()

Elements

Variation --

⌋ ()

**[SWS\_V2xFac\_00220]** ⌈

values

**[SWS\_V2xFac\_00221]** ⌈

values

**[SWS\_V2xFac\_00222]** ⌈

**[SWS\_V2xFac\_00230]** ⌈

Name V2xFac\_VehicleIdentificationType

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Kind Structure

Name V2xFac\_CompanyNameType

Kind Structure

Name V2xFac\_PhoneNumberType

Size of the Array shall be 24.

Size of the Array shall be 24.

Name V2xFac\_DangerousGoodsExtendedPresenceType

132 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

count uint8 Number of valid elements within array.

Description phoneNumber as defined in DangerousGoodsExtended in ETSI TS 102 894-2 V1.2.1.

count uint8 Number of valid elements within array.

Description companyName as defined in DangerousGoodsExtended in ETSI TS 102 894-2 V1.2.1.

Kind Name Mask Description

Description Presence flags for V2xFac\_DangerousGoodsExtendedType

bit emergencyActionCode 0x04 Bit 2: Optional child present

bit phoneNumber 0x02 Bit 1: Optional child present

bit companyName 0x01 Bit 0 (LSB): Optional child present

Array of uint8 --

Size 24

Array of uint8 --

Size 24

presence V2xFac\_VehicleIdentificationPresenceType Mark optional childs

wmiNumber V2xFac\_WmiNumberType World Manufacturer

vds V2xFac\_VdsType Vehicle Descriptor

Description DF\_VehicleIdentification as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_VehicleIdentificationType

Array of uint8 --

Size 3

bit wmiNumber 0x02 Bit 1: Optional child present

count uint8 Number of valid elements within array.

Description DE\_WMInumber as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 3.

bit vds 0x01 Bit 0 (LSB): Optional child present

133 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00223]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00243]** ⌈

Kind Structure

Name V2xFac\_WmiNumberType

values

Available via Rte\_V2xFac\_Type.h

**[SWS\_V2xFac\_00244]** ⌈

Kind Structure

Name V2xFac\_VdsType

Derived from uint8

Name V2xFac\_VehicleIdentificationPresenceType

⌋ ()

Elements

Elements

⌋ ()

Variation --

⌋ ()

AUTOSAR CP Release 4.4.0

present or not

Identifier (WMI)

Section (VDS)

count uint8 Number of valid elements within array.

euVehicleCategoryL V2xFac\_EuVehicleCategoryLType --

euVehicleCategoryM V2xFac\_EuVehicleCategoryMType --

euVehicleCategoryN V2xFac\_EuVehicleCategoryNType --

euVehicleCategoryO V2xFac\_EuVehicleCategoryOType --

euVehicIeCategoryT V2xFac\_NULLType --

euVehicIeCategoryG V2xFac\_NULLType --

choice V2xFac\_EuVehicleCategoryCodeChoiceType --

Description DE\_VDS as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 6.

Array of uint8 --

Size 6

**8.7.3.5 IVIM/MAPEM/SPATEM Common Implementation DataTypes**

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

134 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements

⌋ ()

Elements

Variation --

⌋ ()

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91028]** ⌈

Available via V2xFac.h

**[SWS\_V2xFac\_91029]** ⌈

Name V2xFac\_EuVehicleCategoryCodeChoiceType

Kind Type

Variation --

Name V2xFac\_NULLType

Variation --

values

Available via Rte\_V2xFac\_Type.h

Name V2xFac\_EuVehicleCategoryCodeType

**[SWS\_V2xFac\_91027]** ⌈

Kind Structure

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_L 0x01 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_M 0x02 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_N 0x03 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHICLE\_CATEGORY\_O 0x04 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHIC\_IE\_CATEGORY\_T 0x05 --

V2XFAC\_EUVEHICLECATEGORYCODE\_EU\_VEHIC\_IE\_CATEGORY\_G 0x06 --

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

l1 --

l2 --

l3 --

l4 --

l5 --

l6 --

l7 --

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

135 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

m1 --

m2 --

m3 --

Kind Enumeration

Range

⌋ ()

Range

⌋ ()

Range

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91031]** ⌈

Kind Enumeration

Name V2xFac\_EuVehicleCategoryMType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91030]** ⌈

Kind Enumeration

Name V2xFac\_EuVehicleCategoryLType

136 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

passengerCar --

saloon --

convertibleSaloon --

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

n1 --

n2 --

n3 --

o1 --

o2 --

o3 --

o4 --

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

Variation --

⌋ ()

Range

⌋ ()

Range

⌋ ()

Range

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91034]** ⌈

Kind Enumeration

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91033]** ⌈

Kind Enumeration

Available via V2xFac.h

**[SWS\_V2xFac\_91032]** ⌈

Kind Enumeration

Name V2xFac\_EuVehicleCategoryNType

Name V2xFac\_EuVehicleCategoryOType

Name V2xFac\_Iso3833VehicleTypeType

pullmanSaloon --

stationWagon --

truckStationWagon --

coupe --

convertibIe --

multipurposePassengerCar --

forwardConrolPassengerCar --

specialPassengerCar --

bus --

minibus --

urbanBus --

interurbanCoach --

longDistanceCoach --

articulatedBus --

trolleyBus --

specialBus --

commerciaIVehicle --

speciaiCommercialVehicle --

specialVehicle --

trailingTowingVehicle --

semiTrailerTowingVehicle --

trailer --

busTrailer --

generalPurposeTrailer --

caravan --

specialTrailer --

semiTrailer --

busSemiTrailer --

generalPurposesSemiTrailer --

specialSemiTrailer --

roadTrain --

137 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

passengerRoadTrain --

articulatedRoadTrain --

doubleRoadTrain --

compositeRoadTrain --

specialRoadTrain --

moped --

motorCycle --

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

on\_the\_roadway 7951 --

in\_shaded\_areas 7952 --

Description Namespace: ElectronicRegistrationIdentificationVehicleDataModule

Variation --

⌋ ()

Range

Available via V2xFac.h

**[SWS\_V2xFac\_91413]** ⌈

Kind Enumeration

Name V2xFac\_GenericLocationsType

138 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

at\_rest\_area 7982 --

at\_service\_area 7983 --

139 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

to 8014 --

by 8015 --

140 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

support\_equipment 9990 --

medical\_rescue\_unit 9991 --

Description Namespace: ITIS

Name V2xFac\_IncidentResponseEquipmentType

Variation --

**[SWS\_V2xFac\_91414]** ⌈

⌋ ()

Range

Available via V2xFac.h

Kind Enumeration

141 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

mobile\_command\_post 10075 --

chief\_officer\_car 10076 --

142 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

supervisor\_vehicle 10109 --

snow\_blower 10110 --

143 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

light\_tow\_unit 9738 --

heavy\_tow\_unit 9739 --

Description Namespace: ITIS

Kind Type

Variation --

Available via V2xFac.h

Name V2xFac\_ITIStextType

Derived from V2xFac\_StringType

Description Namespace: ITIS

Name V2xFac\_ResponderGroupAffectedType

Range 1..500 --

Variation --

**[SWS\_V2xFac\_91415]** ⌈

**[SWS\_V2xFac\_91416]** ⌈

Kind Enumeration

⌋ ()

⌋ ()

Range

Available via V2xFac.h

144 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

hazardous\_loads 9236 --

exceptional\_loads 9237 --

Description Namespace: ITIS

Name V2xFac\_VehicleGroupAffectedType

Variation --

**[SWS\_V2xFac\_91417]** ⌈

⌋ ()

Range

Available via V2xFac.h

Kind Enumeration

145 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

Description Namespace: ITIS

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91419]** ⌈

Kind Structure

Available via V2xFac.h

Name V2xFac\_ITIScodesAndTextType

Name V2xFac\_ITIScodesType

Description Namespace: ITIS

Variation --

⌋ ()

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91418]** ⌈

146 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements count uint8 --

Range 0..65535 --

Array of V2xFac\_ITIScodesAndText113Type --

itis V2xFac\_ITIScodesType --

text V2xFac\_ITIStextType --

choice V2xFac\_item114ChoiceType --

V2XFAC\_ITEM114\_ITIS 0x01 --

V2XFAC\_ITEM114\_TEXT 0x02 --

Size 100

147 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

values

Name V2xFac\_ITIScodesAndText113Type

Elements item V2xFac\_item114Type --

Description Namespace: ITIS

Kind Structure

Available via V2xFac.h

Description Namespace: ITIS

Name V2xFac\_item114Type

Description Namespace: ITIS

Name V2xFac\_item114ChoiceType

Variation --

⌋ ()

⌋ ()

Elements

⌋ ()

Range

Available via V2xFac.h

**[SWS\_V2xFac\_91420]** ⌈

Variation --

**[SWS\_V2xFac\_91421]** ⌈

Variation --

**[SWS\_V2xFac\_91422]** ⌈

Variation --

Available via V2xFac.h

Kind Enumeration

Description Namespace: ITIS

Kind Structure

maxLadenweightOnAxle1 V2xFac\_Int2Type --

maxLadenweightOnAxle2 V2xFac\_Int2Type --

maxLadenweightOnAxle3 V2xFac\_Int2Type --

maxLadenweightOnAxle4 V2xFac\_Int2Type --

maxLadenweightOnAxle5 V2xFac\_Int2Type --

particulate V2xFac\_particulate0Type --

absorbtionCoeff V2xFac\_Int2Type --

unitType V2xFac\_UnitTypeType --

value uint16 --

148 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

**[SWS\_V2xFac\_91000]** ⌈

Variation --

Available via V2xFac.h

Kind Structure

**[SWS\_V2xFac\_91001]** ⌈

Variation --

**[SWS\_V2xFac\_91002]** ⌈

Variation --

Available via V2xFac.h

Kind Structure

Kind Structure

**8.7.3.6 IVIM specific Implementation DataTypes**

Name V2xFac\_AxleWeightLimitsType

Description Namespace: EfcModule

Description Namespace: EfcModule

Name V2xFac\_particulate0Type

Description Namespace: EfcModule

Name V2xFac\_DieselEmissionValuesType

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

unitType V2xFac\_UnitTypeType --

emissionCO uint16 --

emissionHC V2xFac\_Int2Type --

emissionNOX V2xFac\_Int2Type --

emissionHCNOX V2xFac\_Int2Type --

0..255 --

noEntry 0 --

noEngine 1 --

petrolUnleaded 2 --

petrolLeaded 3 --

diesel 4 --

lPG 5 --

battery 6 --

solar 7 --

hybrid 8 --

hydrogen 9 --

149 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Name V2xFac\_ExhaustEmissionValuesType

**[SWS\_V2xFac\_91003]** ⌈

Variation --

**[SWS\_V2xFac\_91004]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

Kind Structure

Description Namespace: EfcModule

Name V2xFac\_EngineCharacteristicsType

Description Namespace: EfcModule

⌋ ()

Elements

⌋ ()

Range

euroValue V2xFac\_EuroValueType --

copValue V2xFac\_CopValueType --

noEntry 0 --

euro\_1 1 --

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

150 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Name V2xFac\_EnvironmentalCharacteristicsType

**[SWS\_V2xFac\_91005]** ⌈

Variation --

**[SWS\_V2xFac\_91006]** ⌈

Available via V2xFac.h

Kind Structure

Description Namespace: EfcModule

Kind Enumeration

Name V2xFac\_EuroValueType

Description Namespace: EfcModule

⌋ ()

Elements

⌋ ()

Range

noEntry 0 --

co2class1 1 --

co2class2 2 --

co2class3 3 --

co2class4 4 --

co2class5 5 --

co2class6 6 --

co2class7 7 --

reservedforUse 8 --

151 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_91007]** ⌈

⌋ ()

Range

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Enumeration

Name V2xFac\_CopValueType

Description Namespace: EfcModule

Variation --

**[SWS\_V2xFac\_91008]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91009]** ⌈

Available via V2xFac.h

Kind Type

Name V2xFac\_Int2Type

Name V2xFac\_Int1Type

Description Namespace: EfcModule

Range 0..255 --

152 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Derived from uint16

Variation --

**[SWS\_V2xFac\_91010]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91011]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91012]** ⌈

Variation --

Kind Structure

Kind Structure

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

Description Namespace: EfcModule

Name V2xFac\_ProviderType

Description Namespace: EfcModule

Name V2xFac\_SoundLevelType

Description Namespace: EfcModule

Name V2xFac\_PassengerCapacityType

Description Namespace: EfcModule

Range 0..65535 --

numberOfSeats V2xFac\_Int1Type --

numberOfStandingPlaces V2xFac\_Int1Type --

countryCode V2xFac\_CountryCodeType --

providerIdentifier V2xFac\_IssuerIdentifierType --

soundstationary V2xFac\_Int1Type --

sounddriveby V2xFac\_Int1Type --

mg\_km 0 --

mg\_kWh 1 --

vehicleLengthOverall V2xFac\_Int1Type --

vehicleHeigthOverall V2xFac\_Int1Type --

vehicleWidthOverall V2xFac\_Int1Type --

vehicleMaxLadenWeight V2xFac\_Int2Type --

vehicleTrainMaximumWeight V2xFac\_Int2Type --

vehicleWeightUnladen V2xFac\_Int2Type --

153 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Variation --

**[SWS\_V2xFac\_91014]** ⌈

Variation --

**[SWS\_V2xFac\_91015]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Available via V2xFac.h

Description Namespace: EfcModule

Name V2xFac\_VehicleWeightLimitsType

Description Namespace: EfcModule

Name V2xFac\_UnitTypeType

Description Namespace: EfcModule

Name V2xFac\_VehicleDimensionsType

Kind Enumeration

**[SWS\_V2xFac\_91013]** ⌈

⌋ ()

Range

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

154 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**[SWS\_V2xFac\_91016]** ⌈

Kind Type

Variation --

⌋ ()

⌋ ()

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91017]** ⌈

Kind Type

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91018]** ⌈

Kind Bitfield

Available via V2xFac.h

Derived from uint8

**[SWS\_V2xFac\_91019]** ⌈

Kind Type

Derived from uint16

Variation --

Available via V2xFac.h

Name V2xFac\_CS5Type

Derived from V2xFac\_StringType

Name V2xFac\_StringType

Name V2xFac\_CountryCodeType

Name V2xFac\_IssuerIdentifierType

Description Namespace: AVIAEINumberingAndDataStructures

Description Namespace: AVIAEINumberingAndDataStructures

Description Namespace: AVIAEINumberingAndDataStructures

Description Namespace: AVIAEINumberingAndDataStructures

Range 0..16383 --

content --

extension --

choice V2xFac\_VarLengthNumberChoiceType --

V2XFAC\_VARLENGTHNUMBER\_CONTENT 0x01 --

V2XFAC\_VARLENGTHNUMBER\_EXTENSION 0x02 --

content --

extension --

choice V2xFac\_Ext1ChoiceType --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

⌋ ()

**[SWS\_V2xFac\_91020]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91021]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91022]** ⌈

Variation --

**[SWS\_V2xFac\_91023]** ⌈

Available via V2xFac.h

Kind Structure

Kind Enumeration

Name V2xFac\_VarLengthNumberType

Description Namespace: CITSapplMgmtIDs

Name V2xFac\_VarLengthNumberChoiceType

Description Namespace: CITSapplMgmtIDs

Name V2xFac\_Ext1Type

Description Namespace: CITSapplMgmtIDs

155 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_EXT1\_CONTENT 0x01 --

V2XFAC\_EXT1\_EXTENSION 0x02 --

content --

extension --

choice V2xFac\_Ext2ChoiceType --

V2XFAC\_EXT2\_CONTENT 0x01 --

V2XFAC\_EXT2\_EXTENSION 0x02 --

156 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_Ext1ChoiceType

Description Namespace: CITSapplMgmtIDs

Description Namespace: CITSapplMgmtIDs

Name V2xFac\_Ext2ChoiceType

Description Namespace: CITSapplMgmtIDs

Name V2xFac\_Ext3Type

Kind Enumeration

Variation --

**[SWS\_V2xFac\_91024]** ⌈

Variation --

**[SWS\_V2xFac\_91025]** ⌈

Variation --

**[SWS\_V2xFac\_91026]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint32

Available via V2xFac.h

Kind Enumeration

Available via V2xFac.h

Kind Structure

Name V2xFac\_Ext2Type

Range

⌋ ()

Elements

⌋ ()

Range

⌋ ()

157 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit glc 0x01 Bit 0 (LSB): Optional child present

bit gic 0x02 Bit 1: Optional child present

bit rcc 0x04 Bit 2: Optional child present

bit tc 0x08 Bit 3: Optional child present

bit lac 0x10 Bit 4: Optional child present

Kind Name Mask Description

Description Namespace: CITSapplMgmtIDs

Variation --

**[SWS\_V2xFac\_91112]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91113]** ⌈

Kind Bitfield

Description Namespace: IVI

Derived from uint8

Name V2xFac\_IvimDataPresenceType

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

Name V2xFac\_IvimDataType

Range 2113663..270549119 --

management V2xFac\_ManagementContainerType --

glc V2xFac\_GeographicLocationContainerType --

gic V2xFac\_GeneralIviContainerType --

rcc V2xFac\_RoadConfigurationContainerType --

tc V2xFac\_TextContainerType --

lac V2xFac\_LayoutContainerType --

transactionId uint32 --

presence V2xFac\_IvimDataPresenceType --

mandatory V2xFac\_ManagementContainerType --

optional V2xFac\_optional4Type --

presence V2xFac\_IviStructurePresenceType --

count uint8 --

Array of V2xFac\_IviContainerType --

Size 8

158 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit optional 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

Available via V2xFac.h

**[SWS\_V2xFac\_91114]** ⌈

Kind Structure

Description Namespace: IVI

Name V2xFac\_optional4Type

values

Name V2xFac\_IviStructurePresenceType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91115]** ⌈

Variation --

**[SWS\_V2xFac\_91116]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

Derived from uint8

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_IviStructureType

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

glc V2xFac\_GeographicLocationContainerType --

gic V2xFac\_GeneralIviContainerType --

rcc V2xFac\_RoadConfigurationContainerType --

tc V2xFac\_TextContainerType --

lac V2xFac\_LayoutContainerType --

choice V2xFac\_IviContainerChoiceType --

V2XFAC\_IVICONTAINER\_GLC 0x01 --

V2XFAC\_IVICONTAINER\_GIC 0x02 --

V2XFAC\_IVICONTAINER\_RCC 0x03 --

V2XFAC\_IVICONTAINER\_TC 0x04 --

V2XFAC\_IVICONTAINER\_LAC 0x05 --

**[SWS\_V2xFac\_91117]** ⌈

Kind Structure

Description Namespace: IVI

Kind Enumeration

Description Namespace: IVI

Variation --

**[SWS\_V2xFac\_91119]** ⌈

Kind Structure

Available via V2xFac.h

Name V2xFac\_IviContainerChoiceType

Name V2xFac\_GeographicLocationContainerType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91118]** ⌈

Elements

⌋ ()

Range

⌋ ()

Elements

Name V2xFac\_IviContainerType

159 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

referencePosition V2xFac\_ReferencePositionType --

referencePositionTime V2xFac\_TimestampItsType --

refereneePositionHeading V2xFac\_HeadingType --

refereneePositionSpeed V2xFac\_SpeedType --

parts V2xFac\_parts5Type --

presence V2xFac\_GeographicLocationContainerPresenceType --

count uint8 --

Array of V2xFac\_GlcPartType --

Size 16

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91120]** ⌈

Variation --

**[SWS\_V2xFac\_91121]** ⌈

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91122]** ⌈

Kind Structure

Name V2xFac\_GlcPartType

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Available via V2xFac.h

Kind Structure

Name V2xFac\_parts5Type

Description Namespace: IVI

values

Name V2xFac\_GeographicLocationContainerPresenceType

Kind Name Mask Description

bit referencePositionTime 0x01 Bit 0 (LSB): Optional child present

bit refereneePositionHeading 0x02 Bit 1: Optional child present

bit refereneePositionSpeed 0x04 Bit 2: Optional child present

160 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

zoneId V2xFac\_ZidType --

laneNumber V2xFac\_LanePositionType --

zoneExtension uint8 --

zoneHeading V2xFac\_HeadingValueType --

zone V2xFac\_ZoneType --

presence V2xFac\_GlcPartPresenceType --

161 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements

⌋ ()

Description Namespace: IVI

Name V2xFac\_GlcPartPresenceType

Kind Name Mask Description

bit laneNumber 0x01 Bit 0 (LSB): Optional child present

count uint8 --

Array of V2xFac\_GicPartType --

Size 16

bit zoneExtension 0x02 Bit 1: Optional child present

bit zoneHeading 0x04 Bit 2: Optional child present

bit zone 0x08 Bit 3: Optional child present

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91123]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_GeneralIviContainerType

values

Available via V2xFac.h

**[SWS\_V2xFac\_91124]** ⌈

Variation --

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Derived from uint8

Elements

⌋ ()

Elements

detectionZoneIds V2xFac\_detectionZoneIds7Type --

its\_Rrid V2xFac\_VarLengthNumberType --

relevanceZoneIds V2xFac\_relevanceZoneIds8Type --

direction V2xFac\_DirectionType --

driverAwarenessZoneIds V2xFac\_driverAwarenessZoneIds9Type --

minimumAwarenessTime uint8 --

applicableLanes V2xFac\_applicableLanes11Type --

iviType V2xFac\_IviTypeType --

iviPurpose V2xFac\_IviPurposeType --

laneStatus V2xFac\_LaneStatusType --

vehicleCharacteristics V2xFac\_CompleteVehicleCharacteristicsType --

driverCharacteristics V2xFac\_DriverCharacteristicsType --

layoutId uint8 --

preStoredLayoutId uint8 --

roadSignCodes V2xFac\_roadSignCodes14Type --

extraText V2xFac\_extraText15Type --

presence V2xFac\_GicPartPresenceType --

count uint8 --

Array of V2xFac\_ZidType --

Size 8

⌋ ()

Elements

Description Namespace: IVI

Variation --

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91126]** ⌈

Kind Structure

Name V2xFac\_detectionZoneIds7Type

values

**[SWS\_V2xFac\_91125]** ⌈

Kind Structure

Name V2xFac\_GicPartType

162 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

count uint8 --

count uint8 --

count uint8 --

Array of V2xFac\_LanePositionType --

Size 8

Array of V2xFac\_ZidType --

Size 8

Array of V2xFac\_ZidType --

Size 8

163 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: IVI

Name V2xFac\_relevanceZoneIds8Type

values

Name V2xFac\_driverAwarenessZoneIds9Type

values

Name V2xFac\_applicableLanes11Type

values

Variation --

**[SWS\_V2xFac\_91127]** ⌈

Variation --

**[SWS\_V2xFac\_91128]** ⌈

Variation --

**[SWS\_V2xFac\_91129]** ⌈

Kind Structure

Description Namespace: IVI

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

count uint8 --

count uint8 --

Array of V2xFac\_TextCopy63Type --

Size 4

Array of V2xFac\_RSCodeType --

Size 4

164 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit detectionZoneIds 0x01 Bit 0 (LSB): Optional child present

bit its\_Rrid 0x02 Bit 1: Optional child present

bit relevanceZoneIds 0x04 Bit 2: Optional child present

Kind Name Mask Description

Variation --

**[SWS\_V2xFac\_91130]** ⌈

Variation --

**[SWS\_V2xFac\_91131]** ⌈

Variation --

**[SWS\_V2xFac\_91132]** ⌈

Kind Bitfield

Derived from uint8

Elements

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_GicPartPresenceType

Available via V2xFac.h

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_extraText15Type

values

Name V2xFac\_roadSignCodes14Type

values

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

count uint8 --

zoneIds V2xFac\_zoneIds16Type --

roadType V2xFac\_RoadTypeType --

laneConfiguration V2xFac\_laneConfiguration17Type --

Array of V2xFac\_RccPartType --

Size 16

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91133]** ⌈

Variation --

**[SWS\_V2xFac\_91134]** ⌈

Kind Structure

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_RccPartType

Description Namespace: IVI

Name V2xFac\_RoadConfigurationContainerType

values

⌋ ()

Elements

⌋ ()

Elements

165 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

count uint8 --

count uint8 --

count uint8 --

Array of V2xFac\_TcPartType --

Size 16

Array of V2xFac\_LaneInformationType --

Size 16

Array of V2xFac\_ZidType --

Size 8

166 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91135]** ⌈

Variation --

**[SWS\_V2xFac\_91136]** ⌈

Kind Structure

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_zoneIds16Type

values

Name V2xFac\_laneConfiguration17Type

values

Name V2xFac\_TextContainerType

values

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91137]** ⌈

Variation --

Kind Structure

Description Namespace: IVI

detectionZoneIds V2xFac\_detectionZoneIds18Type --

relevanceZoneIds V2xFac\_relevanceZoneIds19Type --

direction V2xFac\_DirectionType --

driverAwarenessZoneIds V2xFac\_driverAwarenessZoneIds20Type --

minimumAwarenessTime uint8 --

applicableLanes V2xFac\_applicableLanes22Type --

layoutId uint8 --

preStoredLayoutId uint8 --

text V2xFac\_text25Type --

data V2xFac\_data26Type --

presence V2xFac\_TcPartPresenceType --

count uint8 --

Array of V2xFac\_ZidType --

Size 8

167 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Name V2xFac\_TcPartType

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91139]** ⌈

Variation --

**[SWS\_V2xFac\_91140]** ⌈

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_detectionZoneIds18Type

values

**[SWS\_V2xFac\_91138]** ⌈

Kind Structure

⌋ ()

Elements

count uint8 --

count uint8 --

count uint8 --

Array of V2xFac\_LanePositionType --

Size 8

Array of V2xFac\_ZidType --

Size 8

Array of V2xFac\_ZidType --

Size 8

168 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_relevanceZoneIds19Type

values

Name V2xFac\_driverAwarenessZoneIds20Type

values

Name V2xFac\_applicableLanes22Type

values

Kind Structure

Description Namespace: IVI

Variation --

**[SWS\_V2xFac\_91141]** ⌈

Variation --

**[SWS\_V2xFac\_91142]** ⌈

Variation --

**[SWS\_V2xFac\_91143]** ⌈

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_text25Type

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

count uint8 --

Array of V2xFac\_TextType --

Size 4

169 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit detectionZoneIds 0x01 Bit 0 (LSB): Optional child present

bit driverAwarenessZoneIds 0x02 Bit 1: Optional child present

bit minimumAwarenessTime 0x04 Bit 2: Optional child present

bit applicableLanes 0x08 Bit 3: Optional child present

bit layoutId 0x10 Bit 4: Optional child present

bit preStoredLayoutId 0x20 Bit 5: Optional child present

bit text 0x40 Bit 6: Optional child present

Kind Structure

Description Namespace: IVI

Kind Array

Variation --

Available via V2xFac.h

Name V2xFac\_TcPartPresenceType

Variation --

**[SWS\_V2xFac\_91144]** ⌈

**[SWS\_V2xFac\_91145]** ⌈

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91146]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Available via V2xFac.h

values

Name V2xFac\_data26Type

Description Namespace: IVI

Elements

⌋ ()

⌋ ()

layoutId uint8 --

height uint8 --

width uint16 --

layoutComponents V2xFac\_layoutComponents30Type --

presence V2xFac\_LayoutContainerPresenceType --

count uint8 --

Array of V2xFac\_LayoutComponentType --

Size 4

170 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit height 0x01 Bit 0 (LSB): Optional child present

bit width 0x02 Bit 1: Optional child present

Kind Name Mask Description

Name V2xFac\_LayoutContainerType

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91147]** ⌈

Kind Structure

Name V2xFac\_layoutComponents30Type

values

Name V2xFac\_LayoutContainerPresenceType

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91148]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

Derived from uint8

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

latitude V2xFac\_LatitudeType --

longitude V2xFac\_LongitudeType --

latitude V2xFac\_LatitudeType --

longitude V2xFac\_LongitudeType --

altitude V2xFac\_AltitudeType --

owner V2xFac\_ProviderType --

version uint8 --

pictogramCode uint16 --

value uint16 --

unit V2xFac\_RSCUnitType --

attributes V2xFac\_ISO14823AttributesType --

presence V2xFac\_AnyCataloguePresenceType --

**[SWS\_V2xFac\_91149]** ⌈

Variation --

**[SWS\_V2xFac\_91150]** ⌈

Variation --

**[SWS\_V2xFac\_91151]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Name V2xFac\_AnyCatalogueType

Elements

⌋ ()

Elements

⌋ ()

Elements

Kind Structure

Description Namespace: IVI

Name V2xFac\_AbsolutePositionType

Name V2xFac\_AbsolutePositionWAltitudeType

171 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

172 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

tractor V2xFac\_TractorCharacteristicsType --

trailer V2xFac\_trailer34Type --

Available via V2xFac.h

**[SWS\_V2xFac\_91152]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91153]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91154]** ⌈

Kind Structure

Available via V2xFac.h

Description Namespace: IVI

Derived from uint8

Name V2xFac\_AnyCataloguePresenceType

Name V2xFac\_ComparisonOperatorType

Name V2xFac\_CompleteVehicleCharacteristicsType

Kind Name Mask Description

bit value 0x01 Bit 0 (LSB): Optional child present

0..3 --

greaterThan 0 --

greaterThanOrEqualTo 1 --

lessThan 2 --

lessThanOrEqualTo 3 --

bit unit 0x02 Bit 1: Optional child present

bit attributes 0x04 Bit 2: Optional child present

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

train V2xFac\_TrainCharacteristicsType --

presence V2xFac\_CompleteVehicleCharacteristicsPresenceType --

count uint8 --

Array of V2xFac\_TrailerCharacteristicsType --

Size 3

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91155]** ⌈

Kind Structure

Name V2xFac\_trailer34Type

values

Name V2xFac\_CompleteVehicleCharacteristicsPresenceType

Kind Name Mask Description

bit tractor 0x01 Bit 0 (LSB): Optional child present

bit trailer 0x02 Bit 1: Optional child present

bit train 0x04 Bit 2: Optional child present

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91156]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_ComputedSegmentType

Available via V2xFac.h

**[SWS\_V2xFac\_91157]** ⌈

Kind Structure

Derived from uint8

173 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements zoneId V2xFac\_ZidType --

laneNumber V2xFac\_LanePositionType --

laneWidth V2xFac\_LaneWidthType --

offsetDistance sint16 --

offsetPosition V2xFac\_DeltaReferencePositionType --

presence V2xFac\_ComputedSegmentPresenceType --

Description Namespace: IVI

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91158]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_DeltaPositionType

Name V2xFac\_DirectionType

Available via V2xFac.h

**[SWS\_V2xFac\_91159]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91160]** ⌈

Kind Structure

Description Namespace: IVI

Kind Type

Derived from uint8

Derived from uint8

Elements

⌋ ()

Elements

⌋ ()

Name V2xFac\_ComputedSegmentPresenceType

Kind Name Mask Description

bit offsetDistance 0x01 Bit 0 (LSB): Optional child present

deltaLatitude V2xFac\_DeltaLatitudeType --

deltaLongitude V2xFac\_DeltaLongitudeType --

174 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

0..3 --

sameDirection 0 --

oppositeDirection 1 --

bothDirections 2 --

valueNotUsed 3 --

value uint16 --

unit V2xFac\_RSCUnitType --

value uint16 --

unit V2xFac\_RSCUnitType --

175 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: IVI

Variation --

Kind Structure

Description Namespace: IVI

Name V2xFac\_DistanceOrDurationType

Name V2xFac\_DriverCharacteristicsType

**[SWS\_V2xFac\_91161]** ⌈

Variation --

**[SWS\_V2xFac\_91162]** ⌈

Variation --

**[SWS\_V2xFac\_91163]** ⌈

Kind Type

Derived from uint8

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

Available via V2xFac.h

Name V2xFac\_DistanceType

Range

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

0..3 --

unexperiencedDrivers 0 --

experiencedDrivers 1 --

rfu1 2 --

rfu2 3 --

0..15 --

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

176 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: IVI

Variation --

**[SWS\_V2xFac\_91164]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Description Namespace: IVI

Available via V2xFac.h

Name V2xFac\_GoodsTypeType

Range

⌋ ()

Range

count uint8 --

dtm V2xFac\_DTMType --

edt V2xFac\_EDTType --

illl V2xFac\_DFLType --

ved V2xFac\_VEDType --

spe V2xFac\_SPEType --

roi V2xFac\_ROIType --

dbv V2xFac\_DBVType --

ddd V2xFac\_DDDType --

choice V2xFac\_ISO14823Attributes38ChoiceType --

Array of V2xFac\_ISO14823Attributes38Type --

Size 8

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

**[SWS\_V2xFac\_91165]** ⌈

Kind Structure

Name V2xFac\_ISO14823AttributesType

values

Name V2xFac\_ISO14823Attributes38Type

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91166]** ⌈

Kind Structure

Description Namespace: IVI

Name V2xFac\_ISO14823Attributes38ChoiceType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91167]** ⌈

Kind Enumeration

177 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range V2XFAC\_ISO14823ATTRIBUTES38\_DTM 0x01 --

V2XFAC\_ISO14823ATTRIBUTES38\_EDT 0x02 --

V2XFAC\_ISO14823ATTRIBUTES38\_ILLL 0x03 --

V2XFAC\_ISO14823ATTRIBUTES38\_VED 0x04 --

V2XFAC\_ISO14823ATTRIBUTES38\_SPE 0x05 --

V2XFAC\_ISO14823ATTRIBUTES38\_ROI 0x06 --

V2XFAC\_ISO14823ATTRIBUTES38\_DBV 0x07 --

V2XFAC\_ISO14823ATTRIBUTES38\_DDD 0x08 --

pictogramCode V2xFac\_pictogramCode39Type --

attributes V2xFac\_ISO14823AttributesType --

presence V2xFac\_ISO14823CodePresenceType --

countryCode V2xFac\_countryCode40Type --

serviceCategoryCode V2xFac\_serviceCategoryCode41Type --

pictogramCategoryCode V2xFac\_pictogramCategoryCode45Type --

Description Namespace: IVI

Name V2xFac\_ISO14823CodeType

Name V2xFac\_pictogramCode39Type

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

Available via V2xFac.h

**[SWS\_V2xFac\_91168]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91169]** ⌈

Kind Structure

Description Namespace: IVI

178 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**[SWS\_V2xFac\_91170]** ⌈

Variation --

**[SWS\_V2xFac\_91171]** ⌈

am

<sup>n</sup> Namespace: IVI

Kind Structure

Elements

Descriptio

Available

⌋ ()

Range

⌋ ()

Variation --

via V2xFac.h

**[SWS\_V2xFac\_91172]** ⌈

Variation --

Available via V2xFac.h

Kind Enumeration

Description Namespace: IVI

⌋ ()

Available via V2xFac.h

Name V2xFac\_countryCode40Type

Description Namespace: IVI

Name V2xFac\_serviceCategoryCode41Type

ambientOrRoadConditionPictogr

Name V2xFac\_trafficSignPictogram42Type

Kind Array Element type uint8

trafficSignPictogram V2xFac\_trafficSignPictogram42Type -

publicFacilitiesPictogram V2xFac\_publicFacilitiesPictogram43Type -

choice V2xFac\_serviceCategoryCode41ChoiceType -

dangerWarning --

regulatory --

informative --

ype

V2xFac\_ambientOrRoadConditionPictogram44T

179 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

-

-

- -

-

**[SWS\_V2xFac\_91173]** ⌈

Variation --

**[SWS\_V2xFac\_91174]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91175]** ⌈

Kind Enumeration

⌋ ()

Range

⌋ ()

Range

Descripti

Variation --

via V2xFac.h

Available

⌋ ()

Available via V2xFac.h

Kind Enumeration

Description Namespace: IVI

\_PICTOGRAM

on Namespace: IVI

**[SWS\_V2xFac\_91176]** ⌈

Name V2xFac\_serviceCategoryCode41ChoiceType

Name V2xFac\_pictogramCategoryCode45Type

Kind Enumeration

Description Namespace: IVI

Name V2xFac\_publicFacilitiesPictogram43Type

Name V2xFac\_ambientOrRoadConditionPictogram44Type

Range publicFacilities --

ambientCondition --

roadCondition --

V2XFAC\_SERVICECATEGORYCODE41\_TRAFFIC\_SIGN\_PICTOGRAM 0x0

V2XFAC\_SERVICECATEGORYCODE41\_PUBLIC\_FACILITIES\_PICTOGRAM 0x0

V2XFAC\_SERVICECATEGORYCODE41\_AMBIENT\_OR\_ROAD\_CONDITION

180 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

1

2

0x0 3

- -

- -

- -

nature uint8 --

serialNumber uint8 --

181 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..3 --

Kind Structure

Variation --

**[SWS\_V2xFac\_91177]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91178]** ⌈

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91179]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Description Namespace: IVI

Description Namespace: IVI

Description Namespace: IVI

Name V2xFac\_ISO14823CodePresenceType

Name V2xFac\_IviIdentificationNumberType

Name V2xFac\_IviPurposeType

Kind Name Mask Description

Range 1..32767 --

bit attributes 0x01 Bit 0 (LSB): Optional child present

Elements

⌋ ()

Elements

⌋ ()

⌋ ()

safety 0 --

environmental 1 --

trafficOptimisation 2 --

0..7 --

new 0 --

update 1 --

cancellation 2 --

negation 3 --

0..7 --

immediateDangerWarningMessages 0 --

regulatoryMessages 1 --

trafficRelatedInformationMessages 2 --

pollutionMessages 3 --

notTrafficRelatedInformationMessages 4 --

Variation --

**[SWS\_V2xFac\_91180]** ⌈

⌋ ()

Range

⌋ ()

Range

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91181]** ⌈

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Name V2xFac\_IviTypeType

Description Namespace: IVI

Name V2xFac\_IviStatusType

Description Namespace: IVI

182 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

laneNumber V2xFac\_LanePositionType --

direction V2xFac\_DirectionType --

validity V2xFac\_DTMType --

laneType V2xFac\_LaneTypeType --

laneTypeQualifier V2xFac\_CompleteVehicleCharacteristicsType --

laneStatus V2xFac\_LaneStatusType --

laneWidth V2xFac\_LaneWidthType --

presence V2xFac\_LaneInformationPresenceType --

183 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit validity 0x01 Bit 0 (LSB): Optional child present

bit laneTypeQualifier 0x02 Bit 1: Optional child present

bit laneWidth 0x04 Bit 2: Optional child present

Available via V2xFac.h

Name V2xFac\_LaneInformationType

**[SWS\_V2xFac\_91182]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91183]** ⌈

Kind Bitfield

Description Namespace: IVI

Kind Type

Available via V2xFac.h

**[SWS\_V2xFac\_91184]** ⌈

Derived from uint8

Elements

⌋ ()

Name V2xFac\_LaneInformationPresenceType

Name V2xFac\_LaneStatusType

⌋ ()

Elements

0..7 --

open 0 --

closed 1 --

mergeR 2 --

mergeL 3 --

mergeLR 4 --

provisionallyOpen 5 --

diverging 6 --

0..31 --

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

184 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Derived from uint8

Variation --

Kind Type

Derived from uint8

**[SWS\_V2xFac\_91185]** ⌈

Available via V2xFac.h

Name V2xFac\_LaneTypeType

Description Namespace: IVI

Range

⌋ ()

Range

Description Namespace: IVI

pedestrian 12 --

bikeLane 13 --

median 14 --

striping 15 --

trackedVehicle 16 --

parking 17 --

emergency 18 --

verge 19 --

Variation --

**[SWS\_V2xFac\_91186]** ⌈

⌋ ()

⌋ ()

Elements

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91187]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

Description Namespace: IVI

Name V2xFac\_LayoutComponentType

Name V2xFac\_LaneWidthType

Range 0..1023 --

185 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

layoutComponentId uint8 --

height uint8 --

width uint16 --

x uint16 --

y uint8 --

textScripting V2xFac\_textScripting53Type --

0..1 --

horizontal 0 --

vertical 1 --

goodsType V2xFac\_GoodsTypeType --

dangerousGoodsType V2xFac\_DangerousGoodsBasicType --

specialTransportType V2xFac\_SpecialTransportTypeType --

deltaPositions V2xFac\_deltaPositions54Type --

deltaPositionsWithAltitude V2xFac\_deltaPositionsWithAltitude55Type --

absolutePositions V2xFac\_absolutePositions56Type --

absolutePositionsWithAltitude V2xFac\_absolutePositionsWithAltitude57Type --

choice V2xFac\_PolygonalLineChoiceType --

186 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

**[SWS\_V2xFac\_91188]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91189]** ⌈

Kind Structure

Description Namespace: IVI

Available via V2xFac.h

Name V2xFac\_LoadTypeType

Description Namespace: IVI

Name V2xFac\_textScripting53Type

⌋ ()

Range

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91190]** ⌈

Kind Structure

Name V2xFac\_PolygonalLineType

count uint8 --

count uint8 --

count uint8 --

Array of V2xFac\_AbsolutePositionType --

Size 8

Array of V2xFac\_DeltaReferencePositionType --

Size 32

Array of V2xFac\_DeltaPositionType --

Size 32

187 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91191]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91192]** ⌈

Kind Structure

values

Name V2xFac\_absolutePositions56Type

values

Description Namespace: IVI

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91193]** ⌈

Kind Structure

Kind Structure

Description Namespace: IVI

Name V2xFac\_deltaPositions54Type

values

Name V2xFac\_deltaPositionsWithAltitude55Type

count uint8 --

V2XFAC\_POLYGONALLINE\_DELTA\_POSITIONS 0x01 --

V2XFAC\_POLYGONALLINE\_DELTA\_POSITIONS\_WITH\_ALTITUDE 0x02 --

V2XFAC\_POLYGONALLINE\_ABSOLUTE\_POSITIONS 0x03 --

V2XFAC\_POLYGONALLINE\_ABSOLUTE\_POSITIONS\_WITH\_ALTITUDE 0x04 --

layoutComponentId uint8 --

code V2xFac\_code59Type --

Array of V2xFac\_AbsolutePositionWAltitudeType --

Size 8

188 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91196]** ⌈

Variation --

Kind Structure

Description Namespace: IVI

Name V2xFac\_RSCodeType

Available via V2xFac.h

**[SWS\_V2xFac\_91194]** ⌈

Kind Structure

values

Name V2xFac\_PolygonalLineChoiceType

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91195]** ⌈

Kind Enumeration

Description Namespace: IVI

Name V2xFac\_absolutePositionsWithAltitude57Type

viennaConvention V2xFac\_VcCodeType --

iso14823 V2xFac\_ISO14823CodeType --

itisCodes uint16 --

anyCatalogue V2xFac\_AnyCatalogueType --

choice V2xFac\_code59ChoiceType --

V2XFAC\_CODE59\_VIENNA\_CONVENTION 0x01 --

V2XFAC\_CODE59\_ISO14823 0x02 --

V2XFAC\_CODE59\_ITIS\_CODES 0x03 --

V2XFAC\_CODE59\_ANY\_CATALOGUE 0x04 --

189 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..15 --

Available via V2xFac.h

Name V2xFac\_code59Type

Description Namespace: IVI

Name V2xFac\_code59ChoiceType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91198]** ⌈

Kind Enumeration

Description Namespace: IVI

Kind Type

Derived from uint8

Name V2xFac\_RSCUnitType

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91199]** ⌈

**[SWS\_V2xFac\_91197]** ⌈

Kind Structure

⌋ ()

Elements

⌋ ()

Range

⌋ ()

kmperh 0 --

milesperh 1 --

kilometre 2 --

meter 3 --

decimetre 4 --

centimetre 5 --

mile 6 --

yard 7 --

foot 8 --

minutesOfTime 9 --

tonnes 10 --

hundredkg 11 --

pound 12 --

rateOfIncline 13 --

line V2xFac\_PolygonalLineType --

laneWidth V2xFac\_LaneWidthType --

presence V2xFac\_SegmentPresenceType --

190 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_91200]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91201]** ⌈

Kind Bitfield

Derived from uint8

Kind Structure

Description Namespace: IVI

Name V2xFac\_SegmentPresenceType

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

Name V2xFac\_SegmentType

191 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit layoutComponentId 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

Kind Name Mask Description

bit laneWidth 0x01 Bit 0 (LSB): Optional child present

layoutComponentId uint8 --

language V2xFac\_language62Type --

textContent V2xFac\_StringType --

presence V2xFac\_TextPresenceType --

Elements

⌋ ()

Elements

⌋ ()

⌋ ()

Description Namespace: IVI

Name V2xFac\_TextType

Description Namespace: IVI

Kind Bitfield

Available via V2xFac.h

Name V2xFac\_TextPresenceType

Description Namespace: IVI

Derived from uint8

Name V2xFac\_language62Type

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91203]** ⌈

**[SWS\_V2xFac\_91204]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

Derived from uint8

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91202]** ⌈

Kind Structure

layoutComponentId uint8 --

language V2xFac\_language62Type --

textContent uint8 --

layoutComponentId uint8 --

language V2xFac\_language62Type --

textContent V2xFac\_StringType --

presence V2xFac\_TextPresenceType --

equalTo V2xFac\_equalTo65Type --

notEqualTo V2xFac\_notEqualTo66Type --

ranges V2xFac\_ranges67Type --

presence V2xFac\_TractorCharacteristicsPresenceType --

count uint8 --

values Array of V2xFac\_VehicleCharacteristicsFixValuesType --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

**[SWS\_V2xFac\_91205]** ⌈

Kind Structure

Description Namespace: IVI

Name V2xFac\_TractorCharacteristicsType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91206]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91207]** ⌈

Kind Structure

Name V2xFac\_equalTo65Type

Name V2xFac\_TextCopy63Type

192 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Size 4

count uint8 --

count uint8 --

Array of V2xFac\_VehicleCharacteristicsRangesType --

Size 4

Array of V2xFac\_VehicleCharacteristicsFixValuesType --

Size 4

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91210]** ⌈

Kind Bitfield

Derived from uint8

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91209]** ⌈

Kind Structure

Available via V2xFac.h

**[SWS\_V2xFac\_91208]** ⌈

Kind Structure

Name V2xFac\_notEqualTo66Type

values

Name V2xFac\_ranges67Type

values

Name V2xFac\_TractorCharacteristicsPresenceType

Description Namespace: IVI

Description Namespace: IVI

193 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit equalTo 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

bit notEqualTo 0x02 Bit 1: Optional child present

bit ranges 0x04 Bit 2: Optional child present

equalTo V2xFac\_equalTo68Type --

notEqualTo V2xFac\_notEqualTo69Type --

ranges V2xFac\_ranges70Type --

presence V2xFac\_TrailerCharacteristicsPresenceType --

count uint8 --

count uint8 --

values Array of V2xFac\_VehicleCharacteristicsFixValuesCopy75Type --

Array of V2xFac\_VehicleCharacteristicsFixValuesCopy74Type --

Size 4

Description Namespace: IVI

Name V2xFac\_TrailerCharacteristicsType

Available via V2xFac.h

**[SWS\_V2xFac\_91211]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91212]** ⌈

Kind Structure

Name V2xFac\_equalTo68Type

values

Name V2xFac\_notEqualTo69Type

Description Namespace: IVI

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91213]** ⌈

Kind Structure

194 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Size 4

count uint8 --

Array of V2xFac\_VehicleCharacteristicsRangesCopy78Type --

Size 4

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91215]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_TrainCharacteristicsType

Available via V2xFac.h

**[SWS\_V2xFac\_91216]** ⌈

Kind Structure

Derived from uint8

Available via V2xFac.h

**[SWS\_V2xFac\_91214]** ⌈

Kind Structure

Name V2xFac\_ranges70Type

values

Name V2xFac\_TrailerCharacteristicsPresenceType

Kind Name Mask Description

bit equalTo 0x01 Bit 0 (LSB): Optional child present

bit notEqualTo 0x02 Bit 1: Optional child present

bit ranges 0x04 Bit 2: Optional child present

Description Namespace: IVI

195 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

equalTo V2xFac\_equalTo65Type --

notEqualTo V2xFac\_notEqualTo66Type --

ranges V2xFac\_ranges67Type --

presence V2xFac\_TractorCharacteristicsPresenceType --

0..7 --

classA 0 --

classB 1 --

classC 2 --

classD 3 --

classE 4 --

classF 5 --

classG 6 --

classH 7 --

roadSignClass V2xFac\_VcClassType --

roadSignCode uint8 --

vcOption V2xFac\_VcOptionType --

validity V2xFac\_validity72Type --

value uint16 --

Description Namespace: IVI

Variation --

⌋ ()

Range

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91217]** ⌈

Name V2xFac\_VcClassType

Description Namespace: IVI

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91218]** ⌈

Kind Structure

Available via V2xFac.h

Name V2xFac\_VcCodeType

196 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

unit V2xFac\_RSCUnitType --

presence V2xFac\_VcCodePresenceType --

count uint8 --

Array of V2xFac\_DTMType --

Size 8

Description Namespace: IVI

Name V2xFac\_validity72Type

values

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91219]** ⌈

Variation --

**[SWS\_V2xFac\_91220]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

Description Namespace: IVI

Kind Type

Derived from uint8

Available via V2xFac.h

**[SWS\_V2xFac\_91221]** ⌈

Kind Structure

Description Namespace: IVI

Name V2xFac\_VcCodePresenceType

Name V2xFac\_VcOptionType

197 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit validity 0x01 Bit 0 (LSB): Optional child present

bit value 0x02 Bit 1: Optional child present

bit unit 0x04 Bit 2: Optional child present

0..7 --

none 0 --

a 1 --

b 2 --

c 3 --

d 4 --

e 5 --

f 6 --

g 7 --

simpleVehicleType V2xFac\_StationTypeType --

euVehicleCategoryCode V2xFac\_EuVehicleCategoryCodeType --

iso3833VehicleType V2xFac\_Iso3833VehicleTypeType --

euroAndCo2value V2xFac\_EnvironmentalCharacteristicsType --

engineCharacteristics V2xFac\_EngineCharacteristicsType --

loadType V2xFac\_LoadTypeType --

usage V2xFac\_VehicleRoleType --

choice V2xFac\_VehicleCharacteristicsFixValuesChoiceType --

198 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: IVI

Variation --

**[SWS\_V2xFac\_91222]** ⌈

Description Namespace: IVI

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91223]** ⌈

Kind Enumeration

Kind Structure

Available via V2xFac.h

Name V2xFac\_VehicleCharacteristicsFixValuesType

Name V2xFac\_VehicleCharacteristicsFixValuesChoiceType

Range

⌋ ()

Elements

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_SIMPLE\_VEHICLE\_TY

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_EU\_VEHICLE\_CATEG

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_ISO3833VEHICLE\_TYP

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_EURO\_AND\_CO2VALU

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_ENGINE\_CHARACTER

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_LOAD\_TYPE 0x0

V2XFAC\_VEHICLECHARACTERISTICSFIXVALUES\_USAGE 0x0

simpleVehicleType V2xFac\_StationTypeType --

euVehicleCategoryCode V2xFac\_EuVehicleCategoryCodeType --

iso3833VehicleType V2xFac\_Iso3833VehicleTypeType --

loadType V2xFac\_LoadTypeType --

usage V2xFac\_VehicleRoleType --

choice V2xFac\_VehicleCharacteristicsFixValuesChoiceType --

simpleVehicleType V2xFac\_StationTypeType --

euVehicleCategoryCode V2xFac\_EuVehicleCategoryCodeType --

iso3833VehicleType V2xFac\_Iso3833VehicleTypeType --

euroAndCo2value V2xFac\_EnvironmentalCharacteristicsType --

engineCharacteristics V2xFac\_EngineCharacteristicsType --

loadType V2xFac\_LoadTypeType --

199 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range

Descripti

Variation --

via V2xFac.h

Available

Elements

⌋ ()

PE

E

E

ISTICS

on Namespace: IVI

**[SWS\_V2xFac\_91224]** ⌈

Kind Structure

Name V2xFac\_VehicleCharacteristicsFixValuesCopy74Type

ORY\_CODE

AUTOSAR CP Release 4.4.0

0x0 1

0x0 2

0x0 3

0x0 4

0x0 5

6

7

- -

- -

- -

- -

- -

- -

- -

usage V2xFac\_VehicleRoleType --

choice V2xFac\_VehicleCharacteristicsFixValuesChoiceType --

simpleVehicleType V2xFac\_StationTypeType --

euVehicleCategoryCode V2xFac\_EuVehicleCategoryCodeType --

iso3833VehicleType V2xFac\_Iso3833VehicleTypeType --

loadType V2xFac\_LoadTypeType --

usage V2xFac\_VehicleRoleType --

choice V2xFac\_VehicleCharacteristicsFixValuesChoiceType --

simpleVehicleType V2xFac\_StationTypeType --

euVehicleCategoryCode V2xFac\_EuVehicleCategoryCodeType --

iso3833VehicleType V2xFac\_Iso3833VehicleTypeType --

euroAndCo2value V2xFac\_EnvironmentalCharacteristicsType --

engineCharacteristics V2xFac\_EngineCharacteristicsType --

loadType V2xFac\_LoadTypeType --

usage V2xFac\_VehicleRoleType --

choice V2xFac\_VehicleCharacteristicsFixValuesChoiceType --

Description Namespace: IVI

Variation --

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91225]** ⌈

Description Namespace: IVI

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91226]** ⌈

Kind Structure

Name V2xFac\_VehicleCharacteristicsRangesType

Kind Structure

Name V2xFac\_VehicleCharacteristicsFixValuesCopy75Type

200 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements comparisonOperator V2xFac\_ComparisonOperatorType --

limits V2xFac\_limits76Type --

numberOfAxles uint8 --

vehicleDimensions V2xFac\_VehicleDimensionsType --

vehicleWeightLimits V2xFac\_VehicleWeightLimitsType --

axleWeightLimits V2xFac\_AxleWeightLimitsType --

passengerCapacity V2xFac\_PassengerCapacityType --

exhaustEmissionValues V2xFac\_ExhaustEmissionValuesType --

dieselEmissionValues V2xFac\_DieselEmissionValuesType --

soundLevel V2xFac\_SoundLevelType --

choice V2xFac\_limits76ChoiceType --

V2XFAC\_LIMITS76\_NUMBER\_OF\_AXLES 0x01 --

V2XFAC\_LIMITS76\_VEHICLE\_DIMENSIONS 0x02 --

V2XFAC\_LIMITS76\_VEHICLE\_WEIGHT\_LIMITS 0x03 --

V2XFAC\_LIMITS76\_AXLE\_WEIGHT\_LIMITS 0x04 --

V2XFAC\_LIMITS76\_PASSENGER\_CAPACITY 0x05 --

V2XFAC\_LIMITS76\_EXHAUST\_EMISSION\_VALUES 0x06 --

V2XFAC\_LIMITS76\_DIESEL\_EMISSION\_VALUES 0x07 --

Description Namespace: IVI

Variation --

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91227]** ⌈

Kind Structure

Name V2xFac\_limits76Type

Description Namespace: IVI

Variation --

⌋ ()

Range

Available via V2xFac.h

**[SWS\_V2xFac\_91228]** ⌈

Kind Enumeration

Name V2xFac\_limits76ChoiceType

201 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_LIMITS76\_SOUND\_LEVEL 0x08 --

comparisonOperator V2xFac\_ComparisonOperatorType --

limits V2xFac\_limits76Type --

comparisonOperator V2xFac\_ComparisonOperatorType --

limits V2xFac\_limits76Type --

value uint16 --

unit V2xFac\_RSCUnitType --

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91229]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91230]** ⌈

Variation --

**[SWS\_V2xFac\_91231]** ⌈

Available via V2xFac.h

Name V2xFac\_WeightType

Description Namespace: IVI

Name V2xFac\_ZidType

Description Namespace: IVI

Kind Type

Derived from uint8

Kind Structure

Name V2xFac\_VehicleCharacteristicsRangesCopy78Type

202 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 1..32 --

segment V2xFac\_SegmentType --

area V2xFac\_PolygonalLineType --

computedSegment V2xFac\_ComputedSegmentType --

choice V2xFac\_ZoneChoiceType --

V2XFAC\_ZONE\_SEGMENT 0x01 --

V2XFAC\_ZONE\_AREA 0x02 --

V2XFAC\_ZONE\_COMPUTED\_SEGMENT 0x03 --

year V2xFac\_year80Type --

month\_day V2xFac\_month\_day83Type --

pmd V2xFac\_PMDType --

hourMinutes V2xFac\_hourMinutes84Type --

203 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_91232]** ⌈

Kind Structure

Name V2xFac\_ZoneType

Description Namespace: IVI

Name V2xFac\_ZoneChoiceType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91233]** ⌈

Kind Enumeration

Description Namespace: IVI

Name V2xFac\_DTMType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91234]** ⌈

Kind Structure

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

Available via V2xFac.h

dayOfWeek V2xFac\_DayOfWeekType --

period V2xFac\_HoursMinutesType --

presence V2xFac\_DTMPresenceType --

syr uint16 --

eyr uint16 --

smd V2xFac\_MonthDayType --

emd V2xFac\_MonthDayType --

shm V2xFac\_HoursMinutesType --

ehm V2xFac\_HoursMinutesType --

Description Namespace: IVI

Name V2xFac\_year80Type

Description Namespace: IVI

Name V2xFac\_month\_day83Type

Name V2xFac\_hourMinutes84Type

Kind Structure

Variation --

Kind Structure

Description Namespace: IVI

Available via V2xFac.h

Variation --

**[SWS\_V2xFac\_91235]** ⌈

**[SWS\_V2xFac\_91236]** ⌈

Variation --

**[SWS\_V2xFac\_91237]** ⌈

Available via V2xFac.h

Kind Structure

Description Namespace: IVI

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

204 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

205 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit national\_holiday 0x01 --

bit even\_days 0x02 --

bit odd\_days 0x04 --

Variation --

**[SWS\_V2xFac\_91238]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

Description Namespace: IVI

Name V2xFac\_MonthDayType

Kind Structure

Variation --

**[SWS\_V2xFac\_91240]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

Name V2xFac\_PMDType

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91239]** ⌈

Name V2xFac\_DTMPresenceType

Kind Name Mask Description

bit hourMinutes 0x01 Bit 0 (LSB): Optional child present

month uint8 --

day uint8 --

bit dayOfWeek 0x02 Bit 1: Optional child present

bit period 0x04 Bit 2: Optional child present

bit market\_day 0x08 --

hours uint8 --

mins uint8 --

Kind Name Mask Description

bit unused 0x01 --

bit monday 0x02 --

bit tuesday 0x04 --

bit wednesday 0x08 --

bit thursday 0x10 --

bit friday 0x20 --

bit saturday 0x40 --

bit sunday 0x80 --

Description Namespace: IVI

Kind Structure

Variation --

**[SWS\_V2xFac\_91242]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

Description Namespace: IVI

Name V2xFac\_EDTType

Available via V2xFac.h

**[SWS\_V2xFac\_91243]** ⌈

Description Namespace: IVI

Name V2xFac\_DayOfWeekType

Name V2xFac\_HoursMinutesType

Available via V2xFac.h

**[SWS\_V2xFac\_91241]** ⌈

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

206 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

year V2xFac\_year80Type --

month\_day V2xFac\_month\_day83Type --

pmd V2xFac\_PMDType --

hourMinutes V2xFac\_hourMinutes84Type --

dayOfWeek V2xFac\_DayOfWeekType --

period V2xFac\_HoursMinutesType --

presence V2xFac\_DTMPresenceType --

1..8 --

sDL 1 --

sLT 2 --

sRT 3 --

lTO 4 --

rTO 5 --

cLL 6 --

eRI 7 --

oVL 8 --

207 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Structure

Description Namespace: IVI

Name V2xFac\_DFLType

Description Namespace: IVI

Kind Type

Derived from uint8

Variation --

Name V2xFac\_VEDType

**[SWS\_V2xFac\_91245]** ⌈

Available via V2xFac.h

Variation --

**[SWS\_V2xFac\_91244]** ⌈

Available via V2xFac.h

Elements

⌋ ()

Range

⌋ ()

hei V2xFac\_DistanceType --

wid V2xFac\_DistanceType --

vln V2xFac\_DistanceType --

wei V2xFac\_WeightType --

presence V2xFac\_VEDPresenceType --

208 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Structure

Description Namespace: IVI

Name V2xFac\_VEDPresenceType

Kind Name Mask Description

bit hei 0x01 Bit 0 (LSB): Optional child present

spm uint8 --

mns uint8 --

unit V2xFac\_RSCUnitType --

presence V2xFac\_SPEPresenceType --

bit wid 0x02 Bit 1: Optional child present

bit vln 0x04 Bit 2: Optional child present

bit wei 0x08 Bit 3: Optional child present

Variation --

**[SWS\_V2xFac\_91246]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_SPEType

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91247]** ⌈

Variation --

Kind Structure

Derived from uint8

Available via V2xFac.h

Elements

⌋ ()

Elements

⌋ ()

Elements

209 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

value uint16 --

unit V2xFac\_RSCUnitType --

Available via V2xFac.h

Name V2xFac\_SPEPresenceType

Kind Name Mask Description

Range 1..32 --

bit spm 0x01 Bit 0 (LSB): Optional child present

bit mns 0x02 Bit 1: Optional child present

**[SWS\_V2xFac\_91248]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_ROIType

Description Namespace: IVI

Kind Type

Derived from uint8

Variation --

Name V2xFac\_DBVType

Description Namespace: IVI

Kind Structure

Available via V2xFac.h

Available via V2xFac.h

**[SWS\_V2xFac\_91249]** ⌈

**[SWS\_V2xFac\_91250]** ⌈

Variation --

**[SWS\_V2xFac\_91251]** ⌈

Available via V2xFac.h

Derived from uint8

⌋ ()

Elements

⌋ ()

⌋ ()

Elements

⌋ ()

dcj uint8 --

der uint8 --

tpl uint8 --

ioList V2xFac\_ioList94Type --

presence V2xFac\_DDDPresenceType --

count uint8 --

Array of V2xFac\_DDD\_IOType --

Size 8

210 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit dcj 0x01 Bit 0 (LSB): Optional child present

bit der 0x02 Bit 1: Optional child present

bit tpl 0x04 Bit 2: Optional child present

Kind Name Mask Description

Name V2xFac\_DDDType

Description Namespace: IVI

Name V2xFac\_ioList94Type

Description Namespace: IVI

Name V2xFac\_DDDPresenceType

values

Variation --

**[SWS\_V2xFac\_91252]** ⌈

Variation --

**[SWS\_V2xFac\_91253]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

Derived from uint8

Available via V2xFac.h

Available via V2xFac.h

Kind Structure

Kind Structure

Elements

⌋ ()

Elements

⌋ ()

Elements

drn uint8 --

dp V2xFac\_dp96Type --

dr V2xFac\_dr97Type --

rne uint16 --

stnId uint16 --

stnText V2xFac\_StringType --

dcp V2xFac\_DistanceOrDurationType --

ddp V2xFac\_DistanceOrDurationType --

presence V2xFac\_DDD\_IOPresenceType --

count uint8 --

Array of V2xFac\_DestinationPlaceType --

Size 4

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

**[SWS\_V2xFac\_91254]** ⌈

Kind Structure

Description Namespace: IVI

Name V2xFac\_dp96Type

Description Namespace: IVI

Name V2xFac\_dr97Type

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91256]** ⌈

Kind Structure

values

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91255]** ⌈

Kind Structure

Name V2xFac\_DDD\_IOType

211 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements count uint8 --

Array of V2xFac\_DestinationRoadType --

Size 4

212 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

values

Name V2xFac\_DDD\_IOPresenceType

Kind Name Mask Description

bit dp 0x01 Bit 0 (LSB): Optional child present

bit dr 0x02 Bit 1: Optional child present

bit rne 0x04 Bit 2: Optional child present

bit stnId 0x08 Bit 3: Optional child present

bit stnText 0x10 Bit 4: Optional child present

bit dcp 0x20 Bit 5: Optional child present

bit ddp 0x40 Bit 6: Optional child present

depType V2xFac\_DDD\_DEPType --

depRSCode V2xFac\_ISO14823CodeType --

depBlob V2xFac\_depBlob100Type --

plnId uint16 --

plnText V2xFac\_StringType --

presence V2xFac\_DestinationPlacePresenceType --

Description Namespace: IVI

Variation --

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91257]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_DestinationPlaceType

Available via V2xFac.h

**[SWS\_V2xFac\_91258]** ⌈

Kind Structure

Description Namespace: IVI

Derived from uint8

213 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

⌋ ()

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91259]** ⌈

**[SWS\_V2xFac\_91260]** ⌈

Kind Bitfield

Description Namespace: IVI

Name V2xFac\_DestinationRoadType

Available via V2xFac.h

**[SWS\_V2xFac\_91261]** ⌈

Kind Structure

Description Namespace: IVI

Variation --

Derived from uint8

Kind Array

Variation --

Available via V2xFac.h

Description Namespace: IVI

Name V2xFac\_depBlob100Type

Name V2xFac\_DestinationPlacePresenceType

Kind Name Mask Description

bit depRSCode 0x01 Bit 0 (LSB): Optional child present

derType V2xFac\_DDD\_DERType --

ronId uint16 --

ronText V2xFac\_StringType --

presence V2xFac\_DestinationRoadPresenceType --

bit depBlob 0x02 Bit 1: Optional child present

bit plnId 0x04 Bit 2: Optional child present

bit plnText 0x08 Bit 3: Optional child present

214 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

**[SWS\_V2xFac\_91262]** ⌈

Kind Bitfield

Description Namespace: IVI

Available via V2xFac.h

**[SWS\_V2xFac\_91263]** ⌈

Kind Type

Derived from uint8

Description Namespace: IVI

Derived from uint8

Name V2xFac\_DestinationRoadPresenceType

Name V2xFac\_DDD\_DERType

Kind Name Mask Description

bit ronId 0x01 Bit 0 (LSB): Optional child present

0..15 --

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

diversion 11 --

rfu1 12 --

bit ronText 0x02 Bit 1: Optional child present

⌋ ()

Elements

⌋ ()

Range

rfu2 13 --

rfu3 14 --

rfu4 15 --

0..15 --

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

Variation --

**[SWS\_V2xFac\_91264]** ⌈

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Description Namespace: IVI

Name V2xFac\_DDD\_DEPType

215 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**8.7.3.7 MAPEM and SPATEM specific Implementation DataTypes**

timeStamp V2xFac\_MinuteOfTheYearType --

msgIssueRevision V2xFac\_MsgCountType --

layerType V2xFac\_LayerTypeType --

layerID V2xFac\_LayerIDType --

intersections V2xFac\_IntersectionGeometryListType --

roadSegments V2xFac\_RoadSegmentListType --

dataParameters V2xFac\_DataParametersType --

restrictionList V2xFac\_RestrictionClassListType --

transactionId uint32 --

presence V2xFac\_MapemDataPresenceType --

**[SWS\_V2xFac\_91266]** ⌈

Kind Structure

Elements

Name V2xFac\_MapemDataType

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_MapemDataPresenceType

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91267]** ⌈

Kind Bitfield

Derived from uint8

Elements

216 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit layerType 0x02 Bit 1: Optional child present

bit layerID 0x04 Bit 2: Optional child present

bit intersections 0x08 Bit 3: Optional child present

bit roadSegments 0x10 Bit 4: Optional child present

bit dataParameters 0x20 Bit 5: Optional child present

bit restrictionList 0x40 Bit 6: Optional child present

timeStamp V2xFac\_MinuteOfTheYearType --

name V2xFac\_DescriptiveNameType --

intersections V2xFac\_IntersectionStateListType --

transactionId uint32 --

presence V2xFac\_SpatemDataPresenceType --

217 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

**[SWS\_V2xFac\_91268]** ⌈

Kind Structure

Name V2xFac\_SpatemDataType

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_MapDataType

Name V2xFac\_SpatemDataPresenceType

Kind Name Mask Description

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

timeStamp V2xFac\_MinuteOfTheYearType --

msgIssueRevision V2xFac\_MsgCountType --

layerType V2xFac\_LayerTypeType --

layerID V2xFac\_LayerIDType --

bit name 0x02 Bit 1: Optional child present

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91269]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91270]** ⌈

Kind Structure

Derived from uint8

intersections V2xFac\_IntersectionGeometryListType --

roadSegments V2xFac\_RoadSegmentListType --

dataParameters V2xFac\_DataParametersType --

restrictionList V2xFac\_RestrictionClassListType --

presence V2xFac\_MapDataPresenceType --

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_SPATType

Available via V2xFac.h

**[SWS\_V2xFac\_91272]** ⌈

Kind Structure

Name V2xFac\_MapDataPresenceType

Kind Name Mask Description

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

bit layerType 0x02 Bit 1: Optional child present

bit layerID 0x04 Bit 2: Optional child present

bit intersections 0x08 Bit 3: Optional child present

bit roadSegments 0x10 Bit 4: Optional child present

bit dataParameters 0x20 Bit 5: Optional child present

bit restrictionList 0x40 Bit 6: Optional child present

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91271]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Elements

218 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

timeStamp V2xFac\_MinuteOfTheYearType --

name V2xFac\_DescriptiveNameType --

intersections V2xFac\_IntersectionStateListType --

presence V2xFac\_SPATPresenceType --

219 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: MAPEM

Name V2xFac\_SPATPresenceType

Description Namespace: MAPEM

Name V2xFac\_AdvisorySpeedType

Description Namespace: MAPEM

Name V2xFac\_AdvisorySpeedPresenceType

Kind Name Mask Description

bit timeStamp 0x01 Bit 0 (LSB): Optional child present

type V2xFac\_AdvisorySpeedTypeType --

speed V2xFac\_SpeedAdviceType --

confidence V2xFac\_SpeedConfidenceType --

distance V2xFac\_ZoneLengthType --

class V2xFac\_RestrictionClassIDType --

presence V2xFac\_AdvisorySpeedPresenceType --

bit name 0x02 Bit 1: Optional child present

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91275]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

**[SWS\_V2xFac\_91273]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91274]** ⌈

Kind Structure

Derived from uint8

220 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit speed 0x01 Bit 0 (LSB): Optional child present

count uint8 --

referenceLaneId V2xFac\_LaneIDType --

offsetXaxis V2xFac\_offsetXaxis106Type --

offsetYaxis V2xFac\_offsetYaxis107Type --

rotateXY V2xFac\_AngleType --

scaleXaxis V2xFac\_Scale\_B12Type --

scaleYaxis V2xFac\_Scale\_B12Type --

presence V2xFac\_ComputedLanePresenceType --

Array of V2xFac\_AdvisorySpeedType --

Size 16

bit confidence 0x02 Bit 1: Optional child present

bit distance 0x04 Bit 2: Optional child present

bit class 0x08 Bit 3: Optional child present

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

Description Namespace: MAPEM

Name V2xFac\_AdvisorySpeedListType

values

Description Namespace: MAPEM

Name V2xFac\_ComputedLaneType

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91276]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91277]** ⌈

Kind Structure

Kind Structure

small V2xFac\_DrivenLineOffsetSmType --

large V2xFac\_DrivenLineOffsetLgType --

choice V2xFac\_offsetXaxis106ChoiceType --

V2XFAC\_OFFSETXAXIS106\_SMALL 0x01 --

V2XFAC\_OFFSETXAXIS106\_LARGE 0x02 --

small V2xFac\_DrivenLineOffsetSmType --

large V2xFac\_DrivenLineOffsetLgType --

choice V2xFac\_offsetYaxis107ChoiceType --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

⌋ ()

**[SWS\_V2xFac\_91278]** ⌈

Variation --

Available via V2xFac.h

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_offsetYaxis107Type

Description Namespace: MAPEM

**[SWS\_V2xFac\_91279]** ⌈

Variation --

Available via V2xFac.h

Kind Structure

**[SWS\_V2xFac\_91280]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91281]** ⌈

Kind Structure

Name V2xFac\_offsetXaxis106Type

Description Namespace: MAPEM

Name V2xFac\_offsetXaxis106ChoiceType

221 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_OFFSETYAXIS107\_SMALL 0x01 --

V2XFAC\_OFFSETYAXIS107\_LARGE 0x02 --

222 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_offsetYaxis107ChoiceType

Name V2xFac\_ComputedLanePresenceType

Kind Name Mask Description

bit rotateXY 0x01 Bit 0 (LSB): Optional child present

lane V2xFac\_LaneIDType --

maneuver V2xFac\_AllowedManeuversType --

presence V2xFac\_ConnectingLanePresenceType --

bit scaleXaxis 0x02 Bit 1: Optional child present

bit scaleYaxis 0x04 Bit 2: Optional child present

Kind Enumeration

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91282]** ⌈

Kind Bitfield

Description Namespace: MAPEM

Name V2xFac\_ConnectingLaneType

Description Namespace: MAPEM

Name V2xFac\_ConnectingLanePresenceType

Available via V2xFac.h

**[SWS\_V2xFac\_91283]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91284]** ⌈

Derived from uint8

Description Namespace: MAPEM

Range

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

223 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit remoteIntersection 0x01 Bit 0 (LSB): Optional child present

bit signalGroup 0x02 Bit 1: Optional child present

bit userClass 0x04 Bit 2: Optional child present

bit connectionID 0x08 Bit 3: Optional child present

Kind Name Mask Description

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91285]** ⌈

Kind Structure

Description Namespace: MAPEM

Name V2xFac\_ConnectionType

Description Namespace: MAPEM

Description Namespace: MAPEM

Available via V2xFac.h

Name V2xFac\_ConnectionPresenceType

Kind Name Mask Description

bit maneuver 0x01 Bit 0 (LSB): Optional child present

connectingLane V2xFac\_ConnectingLaneType --

remoteIntersection V2xFac\_IntersectionReferenceIDType --

signalGroup V2xFac\_SignalGroupIDType --

userClass V2xFac\_RestrictionClassIDType --

connectionID V2xFac\_LaneConnectionIDType --

presence V2xFac\_ConnectionPresenceType --

Derived from uint8

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91286]** ⌈

Kind Bitfield

Derived from uint8

Elements

connectionID V2xFac\_LaneConnectionIDType --

queueLength V2xFac\_ZoneLengthType --

availableStorageLength V2xFac\_ZoneLengthType --

waitOnStop V2xFac\_WaitOnStoplineType --

pedBicycleDetect V2xFac\_PedestrianBicycleDetectType --

presence V2xFac\_ConnectionManeuverAssistPresenceType --

bit queueLength 0x01 Bit 0 (LSB): Optional child present

bit availableStorageLength 0x02 Bit 1: Optional child present

bit waitOnStop 0x04 Bit 2: Optional child present

bit pedBicycleDetect 0x08 Bit 3: Optional child present

⌋ ()

Elements

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91288]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Elements

**[SWS\_V2xFac\_91287]** ⌈

Kind Structure

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_ConnectsToListType

Available via V2xFac.h

**[SWS\_V2xFac\_91289]** ⌈

Kind Structure

Name V2xFac\_ConnectionManeuverAssistType

Name V2xFac\_ConnectionManeuverAssistPresenceType

Kind Name Mask Description

224 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

count uint8 --

values Array of V2xFac\_ConnectionType --

Size 16

processMethod V2xFac\_processMethod108Type --

processAgency V2xFac\_processAgency109Type --

lastCheckedDate V2xFac\_lastCheckedDate110Type --

geoidUsed V2xFac\_geoidUsed111Type --

presence V2xFac\_DataParametersPresenceType --

Description Namespace: MAPEM

Name V2xFac\_DataParametersType

Description Namespace: MAPEM

Name V2xFac\_processMethod108Type

Name V2xFac\_processAgency109Type

Range 1..255 --

Variation --

**[SWS\_V2xFac\_91290]** ⌈

Kind Structure

⌋ ()

Elements

⌋ ()

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91291]** ⌈

Kind Type

Variation --

**[SWS\_V2xFac\_91292]** ⌈

Kind Type

Derived from V2xFac\_StringType

Description Namespace: MAPEM

Available via V2xFac.h

Derived from V2xFac\_StringType

Description Namespace: MAPEM

Available via V2xFac.h

225 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

226 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit processMethod 0x01 Bit 0 (LSB): Optional child present

bit processAgency 0x02 Bit 1: Optional child present

bit lastCheckedDate 0x04 Bit 2: Optional child present

bit geoidUsed 0x08 Bit 3: Optional child present

Range 1..255 --

Range 1..255 --

Range 1..255 --

Kind Name Mask Description

Name V2xFac\_lastCheckedDate110Type

Name V2xFac\_geoidUsed111Type

Derived from V2xFac\_StringType

Description Namespace: MAPEM

Name V2xFac\_DataParametersPresenceType

Variation --

**[SWS\_V2xFac\_91293]** ⌈

Kind Type

Variation --

**[SWS\_V2xFac\_91294]** ⌈

Available via V2xFac.h

Kind Type

Variation --

**[SWS\_V2xFac\_91295]** ⌈

Kind Bitfield

Derived from uint8

Elements

Available via V2xFac.h

Derived from V2xFac\_StringType

Description Namespace: MAPEM

⌋ ()

⌋ ()

⌋ ()

Available via V2xFac.h

count uint8 --

laneID V2xFac\_LaneIDType --

name V2xFac\_DescriptiveNameType --

ingressApproach V2xFac\_ApproachIDType --

egressApproach V2xFac\_ApproachIDType --

laneAttributes V2xFac\_LaneAttributesType --

maneuvers V2xFac\_AllowedManeuversType --

nodeList V2xFac\_NodeListXYType --

connectsTo V2xFac\_ConnectsToListType --

overlays V2xFac\_OverlayLaneListType --

presence V2xFac\_GenericLanePresenceType --

Array of V2xFac\_LaneIDType --

Size 16

227 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: MAPEM

Name V2xFac\_EnabledLaneListType

values

Description Namespace: MAPEM

Name V2xFac\_GenericLaneType

Description Namespace: MAPEM

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91298]** ⌈

Available via V2xFac.h

**[SWS\_V2xFac\_91296]** ⌈

Variation --

**[SWS\_V2xFac\_91297]** ⌈

Kind Structure

Available via V2xFac.h

Kind Structure

⌋ ()

Elements

⌋ ()

Elements

228 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_GenericLanePresenceType

Kind Name Mask Description

bit name 0x01 Bit 0 (LSB): Optional child present

bit ingressApproach 0x02 Bit 1: Optional child present

bit egressApproach 0x04 Bit 2: Optional child present

bit maneuvers 0x08 Bit 3: Optional child present

bit connectsTo 0x10 Bit 4: Optional child present

bit overlays 0x20 Bit 5: Optional child present

name V2xFac\_DescriptiveNameType --

id V2xFac\_IntersectionReferenceIDType --

revision V2xFac\_MsgCountType --

refPoint V2xFac\_Position3DType --

laneWidth V2xFac\_LaneWidthType --

speedLimits V2xFac\_SpeedLimitListType --

laneSet V2xFac\_LaneListType --

preemptPriorityData V2xFac\_PreemptPriorityListType --

presence V2xFac\_IntersectionGeometryPresenceType --

Kind Bitfield

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_IntersectionGeometryPresenceType

Name V2xFac\_IntersectionGeometryType

Available via V2xFac.h

**[SWS\_V2xFac\_91299]** ⌈

Kind Structure

Derived from uint8

Elements

⌋ ()

Elements

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91300]** ⌈

229 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Bitfield

Description Namespace: MAPEM

Name V2xFac\_IntersectionGeometryListType

Name V2xFac\_IntersectionReferenceIDType

values

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91301]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91302]** ⌈

Kind Structure

Description Namespace: MAPEM

Kind Name Mask Description

bit name 0x01 Bit 0 (LSB): Optional child present

count uint8 --

region V2xFac\_RoadRegulatorIDType --

id V2xFac\_IntersectionIDType --

presence V2xFac\_IntersectionReferenceIDPresenceType --

Array of V2xFac\_IntersectionGeometryType --

Size 32

bit laneWidth 0x02 Bit 1: Optional child present

bit speedLimits 0x04 Bit 2: Optional child present

bit preemptPriorityData 0x08 Bit 3: Optional child present

Derived from uint8

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91303]** ⌈

230 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit name 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

Name V2xFac\_IntersectionReferenceIDPresenceType

Kind Name Mask Description

bit region 0x01 Bit 0 (LSB): Optional child present

name V2xFac\_DescriptiveNameType --

id V2xFac\_IntersectionReferenceIDType --

revision V2xFac\_MsgCountType --

status V2xFac\_IntersectionStatusObjectType --

moy V2xFac\_MinuteOfTheYearType --

timeStamp V2xFac\_DSecondType --

enabledLanes V2xFac\_EnabledLaneListType --

states V2xFac\_MovementListType --

maneuverAssistList V2xFac\_ManeuverAssistListType --

presence V2xFac\_IntersectionStatePresenceType --

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91304]** ⌈

Kind Structure

Description Namespace: MAPEM

Name V2xFac\_IntersectionStateType

Description Namespace: MAPEM

Name V2xFac\_IntersectionStatePresenceType

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91305]** ⌈

Kind Bitfield

Derived from uint8

Elements

Derived from uint8

Elements

⌋ ()

Elements

bit moy 0x02 Bit 1: Optional child present

bit timeStamp 0x04 Bit 2: Optional child present

bit enabledLanes 0x08 Bit 3: Optional child present

bit maneuverAssistList 0x10 Bit 4: Optional child present

count uint8 --

directionalUse V2xFac\_LaneDirectionType --

sharedWith V2xFac\_LaneSharingType --

laneType V2xFac\_LaneTypeAttributesType --

Array of V2xFac\_IntersectionStateType --

Size 32

Description Namespace: MAPEM

Name V2xFac\_IntersectionStateListType

values

Name V2xFac\_LaneAttributesType

Description Namespace: MAPEM

Name V2xFac\_LaneDataAttributeType

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91306]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91307]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91308]** ⌈

Kind Structure

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

231 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements pathEndPointAngle V2xFac\_DeltaAngleType --

laneCrownPointCenter V2xFac\_RoadwayCrownAngleType --

laneCrownPointLeft V2xFac\_RoadwayCrownAngleType --

laneCrownPointRight V2xFac\_RoadwayCrownAngleType --

laneAngle V2xFac\_MergeDivergeNodeAngleType --

speedLimits V2xFac\_SpeedLimitListType --

choice V2xFac\_LaneDataAttributeChoiceType --

V2XFAC\_LANEDATAATTRIBUTE\_PATH\_END\_POINT\_ANGLE 0x01 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_CENTER 0x02 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_LEFT 0x03 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_CROWN\_POINT\_RIGHT 0x04 --

V2XFAC\_LANEDATAATTRIBUTE\_LANE\_ANGLE 0x05 --

V2XFAC\_LANEDATAATTRIBUTE\_SPEED\_LIMITS 0x06 --

V2XFAC\_LANEDATAATTRIBUTE\_REGIONAL 0x07 --

count uint8 --

Array of V2xFac\_LaneDataAttributeType --

Size 8

Description Namespace: MAPEM

Name V2xFac\_LaneDataAttributeChoiceType

Variation --

⌋ ()

Range

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91310]** ⌈

Kind Structure

Available via V2xFac.h

**[SWS\_V2xFac\_91309]** ⌈

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_LaneDataAttributeListType

values

Description Namespace: MAPEM

232 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

count uint8 --

vehicle V2xFac\_LaneAttributes\_VehicleType --

crosswalk V2xFac\_LaneAttributes\_CrosswalkType --

bikeLane V2xFac\_LaneAttributes\_BikeType --

sidewalk V2xFac\_LaneAttributes\_SidewalkType --

median V2xFac\_LaneAttributes\_BarrierType --

striping V2xFac\_LaneAttributes\_StripingType --

trackedVehicle V2xFac\_LaneAttributes\_TrackedVehicleType --

parking V2xFac\_LaneAttributes\_ParkingType --

choice V2xFac\_LaneTypeAttributesChoiceType --

Array of V2xFac\_GenericLaneType --

Size 255

233 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91311]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91312]** ⌈

Kind Structure

Description Namespace: MAPEM

Name V2xFac\_LaneTypeAttributesChoiceType

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91313]** ⌈

Kind Structure

Name V2xFac\_LaneListType

values

Name V2xFac\_LaneTypeAttributesType

Description Namespace: MAPEM

V2XFAC\_LANETYPEATTRIBUTES\_VEHICLE 0x01 --

V2XFAC\_LANETYPEATTRIBUTES\_CROSSWALK 0x02 --

V2XFAC\_LANETYPEATTRIBUTES\_BIKE\_LANE 0x03 --

V2XFAC\_LANETYPEATTRIBUTES\_SIDEWALK 0x04 --

V2XFAC\_LANETYPEATTRIBUTES\_MEDIAN 0x05 --

V2XFAC\_LANETYPEATTRIBUTES\_STRIPING 0x06 --

V2XFAC\_LANETYPEATTRIBUTES\_TRACKED\_VEHICLE 0x07 --

V2XFAC\_LANETYPEATTRIBUTES\_PARKING 0x08 --

count uint8 --

count uint8 --

Array of V2xFac\_MovementEventType --

Size 16

Array of V2xFac\_ConnectionManeuverAssistType --

Size 16

234 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_ManeuverAssistListType

Name V2xFac\_MovementEventListType

values

Description Namespace: MAPEM

values

Description Namespace: MAPEM

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91314]** ⌈

Kind Structure

Range

⌋ ()

Elements

⌋ ()

Elements

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91315]** ⌈

Kind Structure

Variation --

eventState V2xFac\_MovementPhaseStateType --

timing V2xFac\_TimeChangeDetailsType --

speeds V2xFac\_AdvisorySpeedListType --

presence V2xFac\_MovementEventPresenceType --

235 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

**[SWS\_V2xFac\_91316]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91317]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91318]** ⌈

Kind Structure

Variation --

Derived from uint8

Name V2xFac\_MovementEventType

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_MovementListType

values

Description Namespace: MAPEM

Name V2xFac\_MovementEventPresenceType

Kind Name Mask Description

bit timing 0x01 Bit 0 (LSB): Optional child present

count uint8 --

Array of V2xFac\_MovementStateType --

Size 255

bit speeds 0x02 Bit 1: Optional child present

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

movementName V2xFac\_DescriptiveNameType --

signalGroup V2xFac\_SignalGroupIDType --

state\_time\_speed V2xFac\_MovementEventListType --

maneuverAssistList V2xFac\_ManeuverAssistListType --

presence V2xFac\_MovementStatePresenceType --

236 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit movementName 0x01 Bit 0 (LSB): Optional child present

lon V2xFac\_LongitudeType --

lat V2xFac\_LatitudeType --

bit maneuverAssistList 0x02 Bit 1: Optional child present

Available via V2xFac.h

**[SWS\_V2xFac\_91319]** ⌈

Kind Structure

Name V2xFac\_MovementStateType

Description Namespace: MAPEM

Description Namespace: MAPEM

Kind Structure

Variation --

Name V2xFac\_MovementStatePresenceType

Name V2xFac\_Node\_LLmD\_64bType

Description Namespace: MAPEM

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91320]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91321]** ⌈

Derived from uint8

Elements

⌋ ()

Elements

x V2xFac\_Offset\_B10Type --

y V2xFac\_Offset\_B10Type --

x V2xFac\_Offset\_B11Type --

y V2xFac\_Offset\_B11Type --

x V2xFac\_Offset\_B12Type --

y V2xFac\_Offset\_B12Type --

237 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Kind Structure

Variation --

**[SWS\_V2xFac\_91323]** ⌈

Available via V2xFac.h

Kind Structure

Variation --

**[SWS\_V2xFac\_91324]** ⌈

Available via V2xFac.h

Kind Structure

Variation --

**[SWS\_V2xFac\_91325]** ⌈

Available via V2xFac.h

Name V2xFac\_Node\_XY\_20bType

Description Namespace: MAPEM

Name V2xFac\_Node\_XY\_22bType

Description Namespace: MAPEM

Name V2xFac\_Node\_XY\_24bType

Description Namespace: MAPEM

Name V2xFac\_Node\_XY\_26bType

**[SWS\_V2xFac\_91322]** ⌈

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

x V2xFac\_Offset\_B13Type --

y V2xFac\_Offset\_B13Type --

x V2xFac\_Offset\_B14Type --

y V2xFac\_Offset\_B14Type --

x V2xFac\_Offset\_B16Type --

y V2xFac\_Offset\_B16Type --

localNode V2xFac\_NodeAttributeXYListType --

disabled V2xFac\_SegmentAttributeXYListType --

enabled V2xFac\_SegmentAttributeXYListType --

238 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Structure

Variation --

**[SWS\_V2xFac\_91326]** ⌈

Available via V2xFac.h

Kind Structure

Variation --

**[SWS\_V2xFac\_91327]** ⌈

Available via V2xFac.h

Kind Structure

Variation --

**[SWS\_V2xFac\_91328]** ⌈

Kind Structure

Available via V2xFac.h

Description Namespace: MAPEM

Name V2xFac\_Node\_XY\_28bType

Description Namespace: MAPEM

Name V2xFac\_Node\_XY\_32bType

Description Namespace: MAPEM

Name V2xFac\_NodeAttributeSetXYType

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

data V2xFac\_LaneDataAttributeListType --

dWidth V2xFac\_Offset\_B10Type --

dElevation V2xFac\_Offset\_B10Type --

presence V2xFac\_NodeAttributeSetXYPresenceType --

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_NodeAttributeXYListType

values

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91330]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

Name V2xFac\_NodeAttributeSetXYPresenceType

Kind Name Mask Description

bit localNode 0x01 Bit 0 (LSB): Optional child present

bit disabled 0x02 Bit 1: Optional child present

bit enabled 0x04 Bit 2: Optional child present

bit data 0x08 Bit 3: Optional child present

bit dWidth 0x10 Bit 4: Optional child present

bit dElevation 0x20 Bit 5: Optional child present

count uint8 --

Array of V2xFac\_NodeAttributeXYType --

Size 8

Variation --

⌋ ()

Elements

⌋ ()

Elements

Available via V2xFac.h

**[SWS\_V2xFac\_91329]** ⌈

Kind Bitfield

Derived from uint8

239 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

nodes V2xFac\_NodeSetXYType --

computed V2xFac\_ComputedLaneType --

choice V2xFac\_NodeListXYChoiceType --

V2XFAC\_NODELISTXY\_NODES 0x01 --

V2XFAC\_NODELISTXY\_COMPUTED 0x02 --

node\_XY1 V2xFac\_Node\_XY\_20bType --

node\_XY2 V2xFac\_Node\_XY\_22bType --

node\_XY3 V2xFac\_Node\_XY\_24bType --

node\_XY4 V2xFac\_Node\_XY\_26bType --

node\_XY5 V2xFac\_Node\_XY\_28bType --

node\_XY6 V2xFac\_Node\_XY\_32bType --

node\_LatLon V2xFac\_Node\_LLmD\_64bType --

choice V2xFac\_NodeOffsetPointXYChoiceType --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Elements

**[SWS\_V2xFac\_91331]** ⌈

Variation --

Available via V2xFac.h

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_NodeOffsetPointXYType

**[SWS\_V2xFac\_91332]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91333]** ⌈

Kind Structure

Kind Structure

Name V2xFac\_NodeListXYType

Description Namespace: MAPEM

Name V2xFac\_NodeListXYChoiceType

240 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY1 0x01 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY2 0x02 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY3 0x03 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY4 0x04 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY5 0x05 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_XY6 0x06 --

V2XFAC\_NODEOFFSETPOINTXY\_NODE\_LAT\_LON 0x07 --

V2XFAC\_NODEOFFSETPOINTXY\_REGIONAL 0x08 --

count uint8 --

Array of V2xFac\_NodeXYType --

Size 63

241 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Namespace: MAPEM

Name V2xFac\_NodeOffsetPointXYChoiceType

Variation --

⌋ ()

Range

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91334]** ⌈

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_NodeSetXYType

values

Description Namespace: MAPEM

Name V2xFac\_NodeXYType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91335]** ⌈

Variation --

**[SWS\_V2xFac\_91336]** ⌈

Available via V2xFac.h

Kind Structure

delta V2xFac\_NodeOffsetPointXYType --

attributes V2xFac\_NodeAttributeSetXYType --

presence V2xFac\_NodeXYPresenceType --

242 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements lat V2xFac\_LatitudeType --

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91337]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91338]** ⌈

Variation --

**[SWS\_V2xFac\_91339]** ⌈

Kind Structure

Available via V2xFac.h

Kind Structure

Derived from uint8

Description Namespace: MAPEM

Name V2xFac\_NodeXYPresenceType

Description Namespace: MAPEM

Name V2xFac\_OverlayLaneListType

values

Description Namespace: MAPEM

Name V2xFac\_Position3DType

Kind Name Mask Description

bit attributes 0x01 Bit 0 (LSB): Optional child present

count uint8 --

Array of V2xFac\_LaneIDType --

Size 5

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

long V2xFac\_LongitudeType --

elevation V2xFac\_ElevationType --

presence V2xFac\_Position3DPresenceType --

Description Namespace: MAPEM

Name V2xFac\_Position3DPresenceType

Name V2xFac\_PreemptPriorityListType

values

Name V2xFac\_SignalControlZoneType

Description Namespace: MAPEM

Description Namespace: MAPEM

Kind Structure

Variation --

Description Namespace: MAPEM

Kind Name Mask Description

bit elevation 0x01 Bit 0 (LSB): Optional child present

count uint8 --

Array of V2xFac\_SignalControlZoneType --

Size 32

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91340]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91341]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91342]** ⌈

Derived from uint8

243 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

type V2xFac\_SpeedLimitTypeType --

speed V2xFac\_VelocityType --

id V2xFac\_RestrictionClassIDType --

users V2xFac\_RestrictionUserTypeListType --

count uint8 --

Array of V2xFac\_RestrictionClassAssignmentType --

Size 254

244 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Name V2xFac\_RegulatorySpeedLimitType

Name V2xFac\_RestrictionClassAssignmentType

**[SWS\_V2xFac\_91343]** ⌈

Variation --

**[SWS\_V2xFac\_91344]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91345]** ⌈

Kind Structure

Kind Structure

Description Namespace: MAPEM

Name V2xFac\_RestrictionClassListType

values

Description Namespace: MAPEM

Available via V2xFac.h

Kind Structure

Description Namespace: MAPEM

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91346]** ⌈

count uint8 --

basicType V2xFac\_RestrictionAppliesToType --

choice V2xFac\_RestrictionUserTypeChoiceType --

V2XFAC\_RESTRICTIONUSERTYPE\_BASIC\_TYPE 0x01 --

V2XFAC\_RESTRICTIONUSERTYPE\_REGIONAL 0x02 --

Array of V2xFac\_RestrictionUserTypeType --

Size 16

245 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements count uint8 --

Name V2xFac\_RestrictionUserTypeListType

values

Name V2xFac\_RestrictionUserTypeType

Name V2xFac\_RestrictionUserTypeChoiceType

Description Namespace: MAPEM

Description Namespace: MAPEM

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91347]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91348]** ⌈

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_RoadLaneSetListType

Elements

⌋ ()

Elements

⌋ ()

Range

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91349]** ⌈

Kind Structure

Array of V2xFac\_GenericLaneType --

count uint8 --

region V2xFac\_RoadRegulatorIDType --

id V2xFac\_RoadSegmentIDType --

presence V2xFac\_RoadSegmentReferenceIDPresenceType --

Array of V2xFac\_RoadSegmentType --

Size 32

Size 255

246 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

values

Name V2xFac\_RoadSegmentListType

values

Name V2xFac\_RoadSegmentReferenceIDType

Name V2xFac\_RoadSegmentReferenceIDPresenceType

Elements Kind Name Mask Description

Description Namespace: MAPEM

Description Namespace: MAPEM

Variation --

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91352]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

**[SWS\_V2xFac\_91350]** ⌈

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91351]** ⌈

Kind Structure

Description Namespace: MAPEM

Kind Structure

bit region 0x01 Bit 0 (LSB): Optional child present

name V2xFac\_DescriptiveNameType --

id V2xFac\_RoadSegmentReferenceIDType --

revision V2xFac\_MsgCountType --

refPoint V2xFac\_Position3DType --

laneWidth V2xFac\_LaneWidthType --

speedLimits V2xFac\_SpeedLimitListType --

roadLaneSet V2xFac\_RoadLaneSetListType --

presence V2xFac\_RoadSegmentPresenceType --

Description Namespace: MAPEM

Name V2xFac\_RoadSegmentType

Description Namespace: MAPEM

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91355]** ⌈

Name V2xFac\_RoadSegmentPresenceType

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91354]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

**[SWS\_V2xFac\_91353]** ⌈

Kind Structure

⌋ ()

Elements

⌋ ()

Elements

⌋ ()

247 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit name 0x01 Bit 0 (LSB): Optional child present

bit laneWidth 0x02 Bit 1: Optional child present

bit speedLimits 0x04 Bit 2: Optional child present

Kind Name Mask Description

count uint8 --

count uint8 --

startTime V2xFac\_TimeMarkType --

minEndTime V2xFac\_TimeMarkType --

maxEndTime V2xFac\_TimeMarkType --

likelyTime V2xFac\_TimeMarkType --

confidence V2xFac\_TimeIntervalConfidenceType --

nextTime V2xFac\_TimeMarkType --

presence V2xFac\_TimeChangeDetailsPresenceType --

Array of V2xFac\_RegulatorySpeedLimitType --

Size 9

Array of V2xFac\_SegmentAttributeXYType --

Size 8

248 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_SegmentAttributeXYListType

values

Name V2xFac\_SpeedLimitListType

values

Name V2xFac\_TimeChangeDetailsType

Description Namespace: MAPEM

Description Namespace: MAPEM

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91356]** ⌈

Kind Structure

Variation --

Available via V2xFac.h

**[SWS\_V2xFac\_91357]** ⌈

Kind Structure

Description Namespace: MAPEM

Elements

⌋ ()

Elements

⌋ ()

Elements

Variation --

249 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements Kind Name Mask Description

Available via V2xFac.h

**[SWS\_V2xFac\_91358]** ⌈

Kind Bitfield

Description Namespace: MAPEM

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_AllowedManeuversType

Available via V2xFac.h

**[SWS\_V2xFac\_91359]** ⌈

Variation --

**[SWS\_V2xFac\_91360]** ⌈

Kind Bitfield

Derived from uint8

Available via V2xFac.h

Derived from uint8

Name V2xFac\_TimeChangeDetailsPresenceType

Name V2xFac\_AdvisorySpeedTypeType

Kind Name Mask Description

bit startTime 0x01 Bit 0 (LSB): Optional child present

bit maxEndTime 0x02 Bit 1: Optional child present

bit likelyTime 0x04 Bit 2: Optional child present

bit confidence 0x08 Bit 3: Optional child present

bit nextTime 0x10 Bit 4: Optional child present

none 0 --

greenwave 1 --

ecoDrive 2 --

transit 3 --

⌋ ()

Elements

⌋ ()

Range

⌋ ()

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

bit reserved1 0x800 --

Description Namespace: MAPEM

Kind Type

Derived from uint16

Variation --

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Name V2xFac\_AngleType

Description Namespace: MAPEM

Name V2xFac\_ApproachIDType

Description Namespace: MAPEM

Range 0..28800 --

Available via V2xFac.h

**[SWS\_V2xFac\_91361]** ⌈

**[SWS\_V2xFac\_91362]** ⌈

⌋ ()

⌋ ()

250 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..15 --

251 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range \_32767..32767 --

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

Kind Type

Variation --

**[SWS\_V2xFac\_91365]** ⌈

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91366]** ⌈

Available via V2xFac.h

Available via V2xFac.h

**[SWS\_V2xFac\_91364]** ⌈

Available via V2xFac.h

Name V2xFac\_DeltaAngleType

Description Namespace: MAPEM

Name V2xFac\_DescriptiveNameType

Name V2xFac\_DrivenLineOffsetLgType

Name V2xFac\_DrivenLineOffsetSmType

Description Namespace: MAPEM

Derived from V2xFac\_StringType

Description Namespace: MAPEM

Range \_150..150 --

Range 1..63 --

**[SWS\_V2xFac\_91363]** ⌈

⌋ ()

⌋ ()

⌋ ()

⌋ ()

252 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..65535 --

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91367]** ⌈

**[SWS\_V2xFac\_91368]** ⌈

**[SWS\_V2xFac\_91369]** ⌈

⌋ ()

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

Kind Type

Derived from uint16

Available via V2xFac.h

Description Namespace: MAPEM

Name V2xFac\_DSecondType

Description Namespace: MAPEM

Name V2xFac\_ElevationType

Description Namespace: MAPEM

Name V2xFac\_IntersectionIDType

Description Namespace: MAPEM

Range \_2047..2047 --

Range 0..65535 --

Range \_4096..61439 --

Kind Name Mask Description

bit manualControlIsEnabled 0x01 --

bit stopTimeIsActivated 0x02 --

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

253 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit median\_RevocableLane 0x01 --

Kind Name Mask Description

Variation --

**[SWS\_V2xFac\_91370]** ⌈

Kind Bitfield

Derived from uint8

Elements

Description Namespace: MAPEM

Name V2xFac\_LaneAttributes\_BarrierType

Available via V2xFac.h

**[SWS\_V2xFac\_91371]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

Name V2xFac\_IntersectionStatusObjectType

bit median 0x02 --

bit whiteLineHashing 0x04 --

bit stripedLines 0x08 --

bit doubleStripedLines 0x10 --

bit trafficCones 0x20 --

bit constructionBarrier 0x40 --

bit trafficChannels 0x80 --

bit lowCurbs 0x100 --

bit highCurbs 0x200 --

Kind Name Mask Description

bit bikeRevocableLane 0x01 --

bit pedestrianUseAllowed 0x02 --

bit isBikeFlyOverLane 0x04 --

bit fixedCycleTime 0x08 --

bit biDirectionalCycleTimes 0x10 --

bit isolatedByBarrier 0x20 --

bit unsignalizedSegmentsPresent 0x40 --

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_LaneAttributes\_CrosswalkType

Available via V2xFac.h

**[SWS\_V2xFac\_91373]** ⌈

Kind Bitfield

Derived from uint8

Name V2xFac\_LaneAttributes\_BikeType

Available via V2xFac.h

**[SWS\_V2xFac\_91372]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

Elements

⌋ ()

254 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit crosswalkRevocableLane 0x01 --

bit bicyleUseAllowed 0x02 --

bit isXwalkFlyOverLane 0x04 --

bit fixedCycleTime 0x08 --

bit biDirectionalCycleTimes 0x10 --

bit hasPushToWalkButton 0x20 --

bit audioSupport 0x40 --

bit rfSignalRequestPresent 0x80 --

bit unsignalizedSegmentsPresent 0x100 --

Kind Name Mask Description

bit parkingRevocableLane 0x01 --

bit parallelParkingInUse 0x02 --

bit headInParkingInUse 0x04 --

bit doNotParkZone 0x08 --

bit parkingForBusUse 0x10 --

bit parkingForTaxiUse 0x20 --

bit noPublicParkingUse 0x40 --

255 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements

⌋ ()

Elements

⌋ ()

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_LaneAttributes\_SidewalkType

Available via V2xFac.h

**[SWS\_V2xFac\_91375]** ⌈

Kind Bitfield

Name V2xFac\_LaneAttributes\_ParkingType

Available via V2xFac.h

**[SWS\_V2xFac\_91374]** ⌈

Kind Bitfield

Derived from uint8

Kind Name Mask Description

Kind Name Mask Description

bit stripeToConnectingLanesRevocableLane 0x01 --

bit stripeDrawOnLeft 0x02 --

bit stripeDrawOnRight 0x04 --

bit stripeToConnectingLanesLeft 0x08 --

bit stripeToConnectingLanesRight 0x10 --

bit stripeToConnectingLanesAhead 0x20 --

bit sidewalk\_RevocableLane 0x01 --

bit bicyleUseAllowed 0x02 --

bit isSidewalkFlyOverLane 0x04 --

bit walkBikes 0x08 --

256 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit spec\_RevocableLane 0x01 --

bit spec\_commuterRailRoadTrack 0x02 --

bit spec\_lightRailRoadTrack 0x04 --

Derived from uint8

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_LaneAttributes\_TrackedVehicleType

Available via V2xFac.h

**[SWS\_V2xFac\_91377]** ⌈

Kind Bitfield

Derived from uint8

Name V2xFac\_LaneAttributes\_StripingType

Available via V2xFac.h

**[SWS\_V2xFac\_91376]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Elements

Elements

⌋ ()

bit spec\_heavyRailRoadTrack 0x08 --

bit spec\_otherRailType 0x10 --

Kind Name Mask Description

bit isVehicleRevocableLane 0x01 --

bit isVehicleFlyOverLane 0x02 --

bit hovLaneUseOnly 0x04 --

bit restrictedToBusUse 0x08 --

bit restrictedToTaxiUse 0x10 --

bit restrictedFromPublicUse 0x20 --

bit hasIRbeaconCoverage 0x40 --

bit permissionOnRequest 0x80 --

Description Namespace: MAPEM

Description Namespace: MAPEM

Name V2xFac\_LaneConnectionIDType

Description Namespace: MAPEM

Available via V2xFac.h

**[SWS\_V2xFac\_91379]** ⌈

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91380]** ⌈

Available via V2xFac.h

Name V2xFac\_LaneAttributes\_VehicleType

Available via V2xFac.h

**[SWS\_V2xFac\_91378]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

Elements

⌋ ()

⌋ ()

257 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..255 --

Kind Name Mask Description

bit ingressPath 0x01 --

bit egressPath 0x02 --

258 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit overlappingLaneDescriptionProvided 0x01 --

bit multipleLanesTreatedAsOneLane 0x02 --

bit otherNonMotorizedTrafficTypes 0x04 --

bit individualMotorizedVehicleTraffic 0x08 --

bit busVehicleTraffic 0x10 --

bit taxiVehicleTraffic 0x20 --

bit pedestriansTraffic 0x40 --

bit cyclistVehicleTraffic 0x80 --

Name V2xFac\_LaneDirectionType

Description Namespace: MAPEM

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Name V2xFac\_LaneSharingType

Name V2xFac\_LaneIDType

Description Namespace: MAPEM

Range 0..255 --

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91381]** ⌈

**[SWS\_V2xFac\_91382]** ⌈

Kind Bitfield

Derived from uint8

Elements

Derived from uint8

Elements

⌋ ()

⌋ ()

bit trackedVehicleTraffic 0x100 --

bit pedestrianTraffic 0x200 --

none --

mixedContent --

generalMapData --

intersectionData --

curveData --

roadwaySectionData --

parkingAreaData --

sharedLaneData --

Description Namespace: MAPEM

Kind Type

Derived from uint8

Variation --

Available via V2xFac.h

Kind Enumeration

Name V2xFac\_LayerIDType

Description Namespace: MAPEM

Name V2xFac\_LayerTypeType

Description Namespace: MAPEM

Name V2xFac\_MergeDivergeNodeAngleType

Variation --

**[SWS\_V2xFac\_91385]** ⌈

Available via V2xFac.h

Range 0..100 --

Available via V2xFac.h

**[SWS\_V2xFac\_91383]** ⌈

**[SWS\_V2xFac\_91384]** ⌈

⌋ ()

⌋ ()

Range

⌋ ()

259 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

260 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91386]** ⌈

⌋ ()

⌋ ()

Range

Available via V2xFac.h

Kind Type

Derived from uint32

Variation --

**[SWS\_V2xFac\_91387]** ⌈

Available via V2xFac.h

Kind Enumeration

Description Namespace: MAPEM

Variation --

Description Namespace: MAPEM

Name V2xFac\_MinuteOfTheYearType

Name V2xFac\_MovementPhaseStateType

Description Namespace: MAPEM

Range \_180..180 --

Range 0..527040 --

261 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91389]** ⌈

Available via V2xFac.h

Kind Enumeration

Description Namespace: MAPEM

Variation --

**[SWS\_V2xFac\_91390]** ⌈

Available via V2xFac.h

Name V2xFac\_MsgCountType

Description Namespace: MAPEM

Name V2xFac\_NodeAttributeXYType

Range 0..127 --

reserved --

stopLine --

roundedCapStyleA --

roundedCapStyleB --

mergePoint --

divergePoint --

downstreamStopLine --

downstreamStartNode --

closedToTraffic --

safeIsland --

curbPresentAtStepOff --

hydrantPresent --

**[SWS\_V2xFac\_91388]** ⌈

⌋ ()

⌋ ()

Range

⌋ ()

262 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_Offset\_B10Type

Description Namespace: MAPEM

Name V2xFac\_Offset\_B11Type

Description Namespace: MAPEM

Name V2xFac\_Offset\_B12Type

Description Namespace: MAPEM

Name V2xFac\_Offset\_B13Type

Description Namespace: MAPEM

Range \_512..511 --

Range \_1024..1023 --

Range \_2048..2047 --

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91391]** ⌈

⌋ ()

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91392]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91393]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint16

263 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit value 0x00 false if 0, true otherwise

Range \_4096..4095 --

Range \_8192..8191 --

Range \_32768..32767 --

Variation --

**[SWS\_V2xFac\_91394]** ⌈

⌋ ()

⌋ ()

⌋ ()

Elements

⌋ ()

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91395]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint16

Variation --

**[SWS\_V2xFac\_91396]** ⌈

Kind Bitfield

Available via V2xFac.h

Derived from uint8

Available via V2xFac.h

Description Namespace: MAPEM

Name V2xFac\_Offset\_B14Type

Description Namespace: MAPEM

Name V2xFac\_Offset\_B16Type

Description Namespace: MAPEM

Name V2xFac\_PedestrianBicycleDetectType

none --

equippedTransit --

equippedTaxis --

equippedOther --

emissionCompliant --

equippedBicycle --

weightCompliant --

heightCompliant --

pedestrians --

slowMovingPersons --

wheelchairUsers --

visualDisabilities --

audioDisabilities --

otherUnknownDisabilities --

**[SWS\_V2xFac\_91397]** ⌈

Range

⌋ ()

⌋ ()

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_RestrictionClassIDType

Description Namespace: MAPEM

Variation --

**[SWS\_V2xFac\_91398]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91399]** ⌈

Available via V2xFac.h

Name V2xFac\_RestrictionAppliesToType

264 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..255 --

265 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_RoadRegulatorIDType

Name V2xFac\_RoadSegmentIDType

Name V2xFac\_RoadwayCrownAngleType

Name V2xFac\_Scale\_B12Type

Description Namespace: MAPEM

Description Namespace: MAPEM

Description Namespace: MAPEM

Range 0..65535 --

Range 0..65535 --

Range \_128..127 --

Description Namespace: MAPEM

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91400]** ⌈

⌋ ()

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91401]** ⌈

Kind Type

Derived from sint8

Variation --

**[SWS\_V2xFac\_91402]** ⌈

Available via V2xFac.h

Kind Type

Derived from sint16

Available via V2xFac.h

266 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range \_2048..2047 --

reserved --

doNotBlock --

whiteLine --

mergingLaneLeft --

mergingLaneRight --

curbOnLeft --

curbOnRight --

loadingzoneOnLeft --

loadingzoneOnRight --

turnOutPointOnLeft --

turnOutPointOnRight --

adjacentParkingOnLeft --

adjacentParkingOnRight --

adjacentBikeLaneOnLeft --

adjacentBikeLaneOnRight --

sharedBikeLane --

bikeBoxInFront --

transitStopOnLeft --

transitStopOnRight --

transitStopInLane --

sharedWithTrackedVehicle --

safeIsland --

lowCurbsPresent --

rumbleStripPresent --

audibleSignalingPresent --

Variation --

**[SWS\_V2xFac\_91403]** ⌈

⌋ ()

Range

Available via V2xFac.h

Kind Enumeration

Name V2xFac\_SegmentAttributeXYType

adaptiveTimingPresent --

rfSignalRequestPresent --

partialCurbIntrusion --

taperToLeft --

taperToRight --

taperToCenterLine --

parallelParking --

headInParking --

freeParking --

timeRestrictionsOnParking --

costToPark --

midBlockCurbPresent --

unEvenPavementPresent --

Description Namespace: MAPEM

Name V2xFac\_SignalGroupIDType

Range 0..255 --

Description Namespace: MAPEM

Name V2xFac\_SpeedAdviceType

Description Namespace: MAPEM

Variation --

**[SWS\_V2xFac\_91404]** ⌈

⌋ ()

⌋ ()

Available via V2xFac.h

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91405]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint16

267 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

268 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..15 --

Range 0..500 --

unknown --

maxSpeedInSchoolZone --

maxSpeedInSchoolZoneWhenChildrenArePresent --

maxSpeedInConstructionZone --

vehicleMinSpeed --

vehicleMaxSpeed --

vehicleNightMaxSpeed --

truckMinSpeed --

truckMaxSpeed --

truckNightMaxSpeed --

vehiclesWithTrailersMinSpeed --

vehiclesWithTrailersMaxSpeed --

vehiclesWithTrailersNightMaxSpeed --

Variation --

**[SWS\_V2xFac\_91406]** ⌈

Kind Enumeration

Description Namespace: MAPEM

Name V2xFac\_TimeIntervalConfidenceType

Variation --

⌋ ()

Available via V2xFac.h

**[SWS\_V2xFac\_91407]** ⌈

Kind Type

Derived from uint8

Variation --

Description Namespace: MAPEM

⌋ ()

Range

Available via V2xFac.h

Name V2xFac\_SpeedLimitTypeType

269 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind Name Mask Description

bit value 0x00 false if 0, true otherwise

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91409]** ⌈

**[SWS\_V2xFac\_91410]** ⌈

Kind Bitfield

Available via V2xFac.h

**[SWS\_V2xFac\_91411]** ⌈

Derived from uint8

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

Available via V2xFac.h

Name V2xFac\_WaitOnStoplineType

Description Namespace: MAPEM

Name V2xFac\_ZoneLengthType

Name V2xFac\_TimeMarkType

Description Namespace: MAPEM

Name V2xFac\_VelocityType

Description Namespace: MAPEM

Range 0..36001 --

Range 0..8191 --

**[SWS\_V2xFac\_91408]** ⌈

⌋ ()

⌋ ()

⌋ ()

Elements

⌋ ()

270 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

other 1 --

unknown 2 --

noPrecipitation 3 --

Kind Type

Derived from uint16

Variation --

Kind Type

Derived from uint8

Variation --

**[SWS\_V2xFac\_91425]** ⌈

Available via V2xFac.h

Kind Type

Derived from uint16

Variation --

**[SWS\_V2xFac\_91426]** ⌈

Available via V2xFac.h

Kind Enumeration

**[SWS\_V2xFac\_91424]** ⌈

⌋ ()

⌋ ()

⌋ ()

Range

Available via V2xFac.h

Description Namespace: MAPEM

Name V2xFac\_EssMobileFrictionType

Name V2xFac\_EssPrecipRateType

Description Namespace: NTCIP

Name V2xFac\_EssPrecipSituationType

Description Namespace: NTCIP

Range 0..10000 --

Range 0..101 --

Range 0..65535 --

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

Description Namespace: NTCIP

Name V2xFac\_EssPrecipYesNoType

Name V2xFac\_EssSolarRadiationType

Variation --

**[SWS\_V2xFac\_91427]** ⌈

Variation --

**[SWS\_V2xFac\_91428]** ⌈

Kind Type

Derived from uint16

Available via V2xFac.h

⌋ ()

Range

⌋ ()

Available via V2xFac.h

Kind Enumeration

Description Namespace: NTCIP

Description Namespace: NTCIP

271 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

272 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range 0..65535 --

Kind ProvidedPort Interface V2xFacDenBs

Kind ProvidedPort Interface V2xApplRxIndicationCam

Kind ProvidedPort Interface V2xApplRxIndicationDenm

Kind RequiredPort Interface V2xFacVdp

Description Service port for DEN specific service requests

Name V2xFac\_V2xApplRxIndication\_CAM

Name V2xFac\_V2xApplRxIndication\_DENM

**8.7.4.4 V2xFac\_V2xFac\_Vdp**

**8.7.4.2 V2xFac\_V2xFac\_V2xApplRxIndication\_CAM**

Description Port for delivering received CAMs to application layer

**8.7.4.3 V2xFac\_V2xFac\_V2xApplRxIndication\_DENM**

Description Port for delivering received DENMs to application layer

Description Port for retrieving data from VDP application

Variation --

**[SWS\_V2xFac\_00102]** ⌈

Variation --

**[SWS\_V2xFac\_00104]** ⌈

Variation --

Variation --

**[SWS\_V2xFac\_00105]** ⌈

Variation --

Name V2xFac\_Vdp

**[SWS\_V2xFac\_00233]** ⌈

Name V2xFac\_DenBs

<span id="page-271-0"></span>⌋ ()

⌋ ()

⌋ ()

⌋ ()

**8.7.4 Ports**

Available via V2xFac.h

**8.7.4.1 V2xFac\_V2xFac\_DenBs**

⌋ ()

⌋ ()

⌋ ()

⌋ ()

**[SWS\_V2xFac\_91605]** ⌈

Variation --

Variation --

Variation --

**[SWS\_V2xFac\_91608]** ⌈

**[SWS\_V2xFac\_91602]** ⌈

**8.7.4.5 V2xFac\_V2xFac\_V2xApplRxIndication\_IVIM**

Description Port for delivering received IVIMs to application layer

**8.7.4.6 V2xFac\_V2xFac\_ V2xApplRxIndication\_MAPEM**

Description Port for delivering received MAPEMs to application layer

**8.7.4.7 V2xFac\_V2xFac\_ V2xApplRxIndication\_SPATEM**

Kind ProvidedPort Interface V2xApplRxIndicationSpatem

Description Port for delivering received SPATEMs to application layer

Kind ProvidedPort Interface V2xApplRxIndicationMapem

Kind ProvidedPort Interface V2xApplRxIndicationIvim

Name V2xFac\_V2xApplRxIndication\_IVIM

Name V2xFac\_V2xApplRxIndication\_MAPEM

Name V2xFac\_V2xApplRxIndication\_SPATEM

273 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-273-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-273-2"></span>**9.2 CAM Reception**

«module» V2xBtp

<span id="page-273-1"></span>**9.1 CAM Generation and Transmission**

«module» SchM

V2xFac\_Vdp(V2xFac\_CoopAwarenessType vdpData)

V2xFac\_CaBs\_MainFunction()

**Figure 9.1 CAM Generation and Transmission**

V2xFac

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xFac

Compose CAM()

«module» V2X Application SW-C

V2xFac\_V2xApplRxIndication\_CAM(V2xFac\_CamMessageRootType CamData)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xFac\_TxConfirmation(uint16)

274 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 9.2 CAM Reception**

AUTOSAR CP Release 4.4.0

«module» V2xBtp

<span id="page-274-0"></span>**9.3 DENM Generation and Transmission**

TriggerEvent(V2xFac\_DenMsgType, uint32, uint16,

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType)

UpdateEvent(V2xFac\_DenMsgType, uint32, uint16,

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType)

V2xFac\_GnDestinationAreaType,

TerminateEvent(V2xFac\_DenMsgType,

V2xFac\_GnDestinationAreaType, V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType)

uint32, uint16,

V2xFac\_GnDestinationAreaType,

V2X Application SW-C

alt Trigger DENM

alt Update DENM

alt Terminate DENM

«module» V2xFac

Compose DENM()

Update DENM()

Update DENM()

uint8\*)

const uint8\*)

const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16,

V2xFac\_TxConfirmation(uint16)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16,

V2xFac\_TxConfirmation(uint16)

V2xBtp\_Transmit(Std\_ReturnType, uint16, const V2xBtp\_TxParamsType\*, uint16, const

V2xFac\_TxConfirmation(uint16)

275 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 9.3 DENM Generation and Transmission**

AUTOSAR CP Release 4.4.0

«module» V2xBtp

V2xFac\_V2xApplRxIndication\_CAM(V2xDenmMessageRootType DenmData)

276 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-275-2"></span>**Figure 9.5 IVIM ReceptionMAPEM Reception**

**Figure 9.4 DENM Reception**

<span id="page-275-0"></span>**9.4 DENM Reception**

<span id="page-275-1"></span>**9.5 IVIM Reception**

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xBtp

«module» V2xFac

AUTOSAR CP Release 4.4.0

V2X Application SW-C

**Figure 9.6 MAPEM Reception**

**Figure 9.7 SPATEM Reception**

<span id="page-276-0"></span>**9.7 SPATEM Reception**

277 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**10 Configuration specification**

**10.1Containers and configuration parameters**

*SWS Item* **ECUC\_V2xFac\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Module Description* Configuration of the V2xFac module.

<span id="page-277-4"></span>2-X Basic Transport.

<span id="page-277-2"></span>meanings of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-28-0)

V2xFac.

**10.1.1 Variants**

**10.1.2 V2xFac**

*Included Containers* 

*Container* 

V2xFacGenera

<span id="page-277-3"></span>COMPILE ⌋ (SRS\_BSW\_00345)

*Module Name V2xFac*

*Post-Build Variant Support* false

**10.1.3 V2xFacGeneral**

*Container Name* V2xFacGeneral

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*Configuration Parameters* 

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant* false

*SWS Item* **ECUC\_V2xFac\_00002 :** 

*SWS Item* **ECUC\_V2xFac\_00006 :** 

*Name* V2xFacCaBsMainFunctionPeriod

Basic Transport.

*Name Multiplicity Scope / Dependency* 

<span id="page-277-0"></span>Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-277-1"></span>Chapter 10.2 specifies additionally published information of the module V2xFac.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xFac\_00238]** ⌈ The V2xFsc module only supports VARIANT-PRE-

278 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* This parameter defines the schedule period of V2xFac\_CaBs\_MainFunction.Unit: [s]

l 1 This container contains the general configuration parameters of the Vehicle-

*Description* This container contains the general configuration parameters of the Vehicle-2-X

*Value Value* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Value* 

*Class* 

*Configuration* 

*Scope / Dependency* 

*Configuration* 

*Scope / Dependency* 

*Configuration* 

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

 true: enabled (ON) false: disabled (OFF)

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_V2xFac\_00004 :**  *Name* V2xFacDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_V2xFac\_00008 :**  *Name* V2xFacIviSMainFunctionPeriod

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Parent Container* V2xFacGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false *Value Configuration* 

*Description* This parameter defines the schedule period of V2xFac\_DenBs\_MainFunction.Unit:

*Description* Switches the Default Error Tracer (Det) detection and notification ON or OFF.

*Link time* -- *Post-build time* --

scope: local

*Name* V2xFacDenBsMainFunctionPeriod

*SWS Item* **ECUC\_V2xFac\_00005 :** 

[s]

*Type* EcucFloatParamDef

*Parent Container* V2xFacGeneral

279 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* This parameter defines the schedule period of V2xFac\_IviS\_MainFunction.Unit: [s]

*Scope / Dependency* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent* 

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*Configuration* 

scope: local

*Description* This parameter defines the schedule period of V2xFac\_RltS\_MainFunction.Unit: [s]

*Description* This configuration value defines the station type information of the originating ITS-S,

*Pre-compile time* X All Variants

RoadSideUnit (15) not supported by AUTOSAR.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

V2XFAC\_ST\_CYCLIST -- V2XFAC\_ST\_HEAVYTRUCK -- V2XFAC\_ST\_LIGHTTRUCK -- V2XFAC\_ST\_MOPED -- V2XFAC\_ST\_MOTORCYCLE -- V2XFAC\_ST\_PASSENGERCAR -- V2XFAC\_ST\_PEDESTRIAN -- V2XFAC\_ST\_SPECIALVEHICLES -- V2XFAC\_ST\_TRAILER -- V2XFAC\_ST\_TRAM -- V2XFAC\_ST\_UNKNOWN --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_V2xFac\_00009 :**  *Name* V2xFacRltSMainFunctionPeriod

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00007 :**  *Name* V2xFacStationType

*Type* EcucEnumerationParamDef

*Default value* V2XFAC\_ST\_UNKNOWN

scope: local

*SWS Item* **ECUC\_V2xFac\_00003 :**  *Name* V2xFacVersionInfoApi *Parent Container* V2xFacGeneral

*Range* V2XFAC\_ST\_BUS --

*Container* V2xFacGeneral

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

280 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* Enable/disables the API for reading the version information of the V2xFac Module.

*Multiplicity* 1

*Class* 

*Scope / Dependency* 

*Default value* false *Post-Build Variant Value* false *Value Configuration* 

*No Included Containers* 

*Type* EcucBooleanParamDef

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

scope: local

281 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-281-0"></span>**11 Not applicable requirements**

282 of 282 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -