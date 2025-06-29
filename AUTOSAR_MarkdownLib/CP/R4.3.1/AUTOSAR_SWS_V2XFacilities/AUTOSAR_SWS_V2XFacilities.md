1 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Document Title** Specification of Vehicle-2-X

Facilities

**Document Change History**

Editorial Changes

Initial Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 795

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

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

<span id="page-4-0"></span>**1 Introduction and functional overview**

driver layer forms the V2X stack within the AUTOSAR architecture.

The V2xFac module is designed to be hardware independent.

<span id="page-4-1"></span>and on lower V2xBtp module.

between V2X applications.

Environmental Notification (DEN).

**1.1 Architectural overview**

Software architecture is shown in below.

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Facilities (V2xFac). The Vehicle-2-X Facilities layer together with the Vehicle-2-X Basic Transport (V2xBtp), the Vehicle-2-X

GeoNetworking (V2xGn), Vehicle-2-X Management (V2xM) and the communication

The V2xFac module is dependent on services of V2X entities in the application layer

Positioning of the V2xFac module within the AUTOSAR BSW and the Layered

5 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 1 – AUTOSAR BSW software architecture - V2xFac scope**

The V2xFac module supports common message management for data exchange

It provides the basic services (BS) Cooperative Awareness (CA) and Decentralized

<span id="page-5-0"></span>**1.2 Functional overview**

(see [\[10\]](#page-8-3) chapter 4).

to the V2X Applications.

provide the following sub-functions

<span id="page-5-2"></span>For details see [\[10\]](#page-8-3) chapter 5.2.

CAM transmission management CAM reception management

Encode CAM Decode CAM

layers."

**1.2.1 Cooperative Awareness (CA)**

<span id="page-5-1"></span>The V2xFac module implements the basic services CA and DEN.

1.2.1.1 **CA basic service in the AUTOSAR architecture**

It provides two services: sending and receiving of CAMs.

layers of the V2X stack to disseminate the CAM.

AUTOSAR service interface V2xApplRxIndicationCam.

received CAM content for further processing (V2x Receiver).

1.2.1.2 **CA basic service functional architecture**

**1.2.2 Decentralized Environmental Notification (DEN)**

1.2.2.1 **DEN basic service in the AUTOSAR architecture**

The CA basic service is a facilities layer entity that operates the CAM protocol.

The CA basic service generates and sends CAMs to other ITS-Ss or it receives

CAMs from ITS-Ss and provides them to the V2x-Applications in the application layer

The CA basic service uses the services provided by the protocol entities of the lower

Upon receiving a CAM, the CA basic service makes the content of the CAM available

Received CAMs are given to the upper Application layer via their standardized

It may interface with the AUTOSAR application layer in order to collect relevant information for CAM generation (Vehicle Data Provider - VDP) and to forward the

"The CA basic service is part of the Application Support domain of the Facilities Layer according to ETSI TS 102 894-1 [\[12\]](#page-8-4) shows the functional block diagram with the functional blocks of the CA basic service and interfaces to other facilities and

For sending and receiving CAMs, the CA basic service part of the V2xFac shall

6 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The DEN basic service is a facilities layer entity that operates the DENM protocol. It provides services to entities at the AUTOSAR application layer.(refer to [\[11\]](#page-8-5) chapter

The DEN basic service generates and sends DENMs to other ITS-Ss or it receives

Upon receiving a DENM, the DEN basic service makes the content of the DENM

For sending and receiving DENMs, the DEN basic service shall provide the following

The POTI, as specified in ETSI TS 102 890-3 [\[14\],](#page-9-1) provides the position of the ITS-S

Within the AUTOSAR architecture POTI service is a V2X Application within the

"The VDP is connected with the vehicle network and provides the vehicle status

The facilities basic services CA and DEN get vehicle relevant data from this interface.

The LDM as outlined in [\[15\]](#page-9-2) is a database in the ITS-S, which may be updated with

V2x applications may retrieve information from the LDM for further processing. Within the AUTOSAR architecture LDM service is a V2X Application within the

Within the AUTOSAR architecture VDP service is a V2X Application within the

The VDP provides an interface to the lower layer (V2X Services).

Application layer and is not part of the V2xFac module.

<span id="page-6-1"></span>The V2xM gets e.g. position and time information from this interface.

DENMs from other ITS-Ss and provides them to the V2x-Applications in the

For Details see [\[11\]](#page-8-5) chapter 5.3. Position and Time management (POTI)

1.2.2.2 **DEN basic service functional architecture**

application layer (see [\[11\]](#page-8-5) chapter 5 and 6).

available to the V2X Applications.

DEN transmission management DEN reception management

Application layer and is not part of V2xFac.

Application layer and is not part of V2xFac.

Keep-Alive forwarding

<span id="page-6-0"></span>For details See [\[11\]](#page-8-5) chapter 5.1.

**1.2.3 Vehicle Data Provider (VDP)**

**1.2.4 Local Dynamic Map (LDM)**

received CAM or DENM data.

For details see [\[15\]](#page-9-2) chapter 5.1.

4.2)

sub-functions

Encode DEN Decode DEN

and time information.

information."

7 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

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

V2xBtp Vehicle-2-X Basic Transport V2xGn Vehicle-2-X Geo Networking

RSU Road Side Unit

*Abbreviation / Acronym:*

8 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or

<span id="page-8-0"></span>**3 Related documentation**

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

<span id="page-8-3"></span>[10] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-8-5"></span>[11] Intelligent Transport Systems (ITS); Vehicular Communications;

Part 2: Specification of Cooperative Awareness Basic Service

<span id="page-8-7"></span>[4] Specification of Default Error Tracer

<span id="page-8-8"></span>[5] Specification of ECU State Manager

<span id="page-8-9"></span>[6] Specification of V2XBasicTransport

<span id="page-8-2"></span>**3.2 Related standards and norms**

Basic Set of Applications;

Basic Set of Applications;

Service

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-6"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Part 3: Specifications of Decentralized Environmental Notification Basic

Part 1: Facility layer structure, functional requirements and specifications

<span id="page-8-4"></span>[12] Intelligent Transport Systems (ITS); Users and applications requirements;

<span id="page-8-10"></span>[13] Intelligent Transport Systems (ITS); Users and applications requirements; Part 2: Applications and facilities layer common data dictionary

<span id="page-9-1"></span>[14] Intelligent Transport System (ITS); Facilities layer function;

[16] Intelligent Transport Systems (ITS); OSI cross-layer topics;

[17] Intelligent Transport Systems (ITS); Vehicular Communications;

[18] Intelligent Transport Systems (ITS); Vehicular Communications;

<span id="page-9-2"></span>[15] Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of

Part 11: Interface between networking and transport layer and facilities layer

GeoNetworking Part 4: Geographical addressing and forwarding for point-topoint and point-to-multipoint communications; Sub-part 1: Media-Independent

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-6) shall be considered as additional and

Part 3: Position and time facility specification"

Applications; Local Dynamic Map (LDM) ETSI EN 302 895 (V1.1.1) (2014-09)

ETSI TS 102 723-11 V1.1.1 (2013-11)

Sub-part 1: Basic Transport Protocol ETSI EN 302 636-5-1 V1.2.1 (2014-08)

ETSI EN 302 636-4-1 V1.2.1 (2014-07)

C2CCC\_RS\_2037\_BSP\_Requirements.docx

ETSI TS 102 890-3

GeoNetworking;

Functionality

<span id="page-9-3"></span>[19] C2C-CC BSP Requirement

<span id="page-9-0"></span>**3.3 Related specification**

[\[3\]](#page-8-6) which is also valid for V2xFac.

required specification for V2xFac.

Part 5: Transport Protocols;

10 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

in future releases of the AUTOSAR standard.

future releases of the AUTOSAR standard.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

 Wireless Communication supports IEEE 802.11p only. Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be extended

The V2X modules follow the guidance regarding the Day-1 scenarios defined

communication as defined by ETSI. Extension to other regions are planned for

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R4.3.0 only focuses on the European version of car-to-car

<span id="page-10-1"></span>**4.1 Limitations**

11 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR DET (Default Error Tracer)**

**5.2 AUTOSAR EcuM (Ecu State Manager)**

Det\_ReportError function of the DET Module [\[4\].](#page-8-7)

**5.3 V2x Vehicle Data Provider**

<span id="page-11-3"></span>in-vehicle network is implementation specific.

In development mode, the V2xFac module reports errors through the

these modules use.

<span id="page-11-1"></span>[8.3.1.](#page-24-1)

**5.4 V2x Proxy**

**5.5 V2x Applications**

**[SWS\_V2xFac\_00100]**).

are provided.

This section describes the relations of the V2xFac module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xFac module and the V2xFac services that

The EcuM [\[5\]](#page-8-8) initializes the V2xFac module by calling V2xFac\_Init specified in

<span id="page-11-2"></span>The V2xFac module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface V2xFacVdp (see **[SWS\_V2xFac\_00094]**).

The V2x Proxy is an Application that listens to every CAM and DENM via the Sender-Receiver-Interfaces V2xApplRxIndicationCam and V2xApplRxIndicationDenm and transmits it to one or more ECU's via in-vehicle networks. The transmission via the

The V2xFac module delivers received DENM data to the V2x Applications by using

The V2xFac module delivers received CAM data to the V2x Applications by using the Sender-Receiver-Interface V2xApplRxIndicationCam (see **[SWS\_V2xFac\_00100]**).

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent

the Sender-Receiver-Interface V2xApplRxIndicationDenm (see

12 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-12-0"></span>5.6 **AUTOSAR V2xBtp**

**5.7 AUTOSAR V2xM**

**5.8 File structure**

**5.8.1 Header file structure**

(SRS\_BSW\_00301, SRS\_BSW\_00456)

13 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**[SWS\_V2xFac\_00121]** ⌈ Generic type definitions of the V2xFac module which are described in section [8.2](#page-23-2) shall be located in the header file V2xFac\_Types.h. ⌋ ( )

**[SWS\_V2xFac\_00122]**⌈ The V2xFac module shall include V2x\_GeneralTypes.h⌋

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[6\],](#page-8-9) see

The V2xFac module assumes a request primitive (see **[SWS\_V2xFac\_00092]**) to be

**[SWS\_V2xFac\_00092]**) to be provided by the V2xBtp module.

<span id="page-12-1"></span>provided by the Vehicle-2-X Management (V2xM) module.

<span id="page-13-0"></span>**6 Requirements traceability**

information

BSW Modules

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00456 - A Header file shall be

SRS\_V2X\_00010 The implementation of the

SRS\_V2X\_00214 The V2X system shall allow

SRS\_V2X\_00291 The V2X system shall only

SRS\_V2X\_00301 The V2X system's Facility

SRS\_V2X\_00318 The V2X system's Facility

histories

SRS\_V2X\_00711 The V2X system's CA basic

Basic Service

SRS\_V2X\_00741 The V2X system's DEN basic

SRS\_V2X\_00693 The V2X system shall

repetition

SRS\_V2X\_00259 The V2X system shall

SRS\_BSW\_00301 All AUTOSAR Basic

**Requirement Description Satisfied by**

SWS\_V2xFac\_00122

SWS\_V2xFac\_00238

SWS\_V2xFac\_00122

SWS\_V2xFac\_00006

SWS\_V2xFac\_20259

SWS\_V2xFac\_00029

SWS\_V2xFac\_20318

SWS\_V2xFac\_00232

SWS\_V2xFac\_20168, SWS\_V2xFac\_20185, SWS\_V2xFac\_20215, SWS\_V2xFac\_20256, SWS\_V2xFac\_20257, SWS\_V2xFac\_20313

SWS\_V2xFac\_20215, SWS\_V2xFac\_20291

SWS\_V2xFac\_20285, SWS\_V2xFac\_20286, SWS\_V2xFac\_20287, SWS\_V2xFac\_20288, SWS\_V2xFac\_20289, SWS\_V2xFac\_20302, SWS\_V2xFac\_20303, SWS\_V2xFac\_20304, SWS\_V2xFac\_20305, SWS\_V2xFac\_20306, SWS\_V2xFac\_20307, SWS\_V2xFac\_20308

SWS\_V2xFac\_00231, SWS\_V2xFac\_20292, SWS\_V2xFac\_20294, SWS\_V2xFac\_20295, SWS\_V2xFac\_20296, SWS\_V2xFac\_20297

Software Modules shall only import the necessary

pre-compile configuration

V2X system shall follow additional guidance given by C2C-CC requirements

applications to deactivate transmission of CAMs

manage the life time of all

send messages with valid

Layer shall handle DENM

Layer shall generate traces

service shall be compliant to

service shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic Service

ETSI Specification of Cooperative Awareness

provide functionality for generating traces and path

DENM packets

postion and time

and path histories

defined in order to harmonize

14 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-14-0"></span>**7 Functional specification**

the internal states of the V2xFac module.

<span id="page-14-2"></span>**7.2 General Format Specification** 

<span id="page-14-3"></span>compliant to [\[13\]](#page-8-10) ⌋ (SRS\_V2X\_00010)

**7.3 CA Functional Specification** 

V2xFac\_V2xM\_SetCaBsOperation API.⌋ ( )

<span id="page-14-4"></span>**7.3.1 CA Initialization, Activation and Deactivation**

For details see [\[10\]](#page-8-3) chapter 6.1.

**[SWS\_V2xFac\_00116]** ⌈

**[SWS\_V2xFac\_00006]** ⌈

<span id="page-14-1"></span>(SRS\_V2X\_00741)

**7.1 Startup behavior**

**[SWS\_V2xFac\_00001]**⌈

**[SWS\_V2xFac\_00004]** ⌈

**[SWS\_V2xFac\_20313]**⌈

⌋ ()

⌋ ( )

Decentralized Environmental Notification (DEN).

The V2xFac module operates the basic services Cooperative Awareness (CA) and

**[SWS\_V2xFac\_00231]** ⌈ The V2xFac module shall implement the CA Basic Service as specified in [\[10\]](#page-8-3) unless specified otherwise in this document ⌋ (SRS\_V2X\_00711)

**[SWS\_V2xFac\_00232]** ⌈ The V2xFac module shall implement the DEN Basic

The function V2xFac\_Init (refer to chapter 8.3.2) of the V2xFac shall initialize

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X

The function V2xFac\_Init shall initialize the basic services CA and DEN.

Management (V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

The data elements which constitute the content of the CAM and DENM shall be

Service as specified in [\[11\]](#page-8-5) unless specified otherwise in this document ⌋

15 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The path history shall be cleared when the sending functionality is enabled via the

CA basic service initialization shall enable the transmission of CAM messages⌋

for the frequency management for CAMs according to T\_GenCamMax [\[10\].](#page-8-3)

The function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[10\]](#page-8-3) needed

The function V2xFac\_Init shall initialize the parameter T\_GenCam [\[10\]](#page-8-3) to the default

The function V2xFac\_Init shall initialize the parameter N\_GenCam [\[10\]](#page-8-3) to the default

The function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[10\]](#page-8-3) to the

default value equal to the configuration parameter T\_GenCamMax [\[10\].](#page-8-3)

<span id="page-15-0"></span>**7.3.2 CAM Generation, Sending and Receiving, Frequency Management**

The CA basic service shall periodically generate CAMs controlled by a CAM

frequency management (For details see [\[10\]](#page-8-3) chapter 6.1.3.)

(SRS\_V2X\_00214)

⌋ ( )

⌋ ( )

value 0.

⌋ ( )

⌋ ( )

⌋ ( )

**[SWS\_V2xFac\_00008]** ⌈

**[SWS\_V2xFac\_00009]** ⌈

value T\_GenCamMax.

**[SWS\_V2xFac\_00010]** ⌈

**[SWS\_V2xFac\_00011]** ⌈

**[SWS\_V2xFac\_00014]** ⌈

**[SWS\_V2xFac\_00015]** ⌈

V2xBtp\_Transmit (see chapter [8.6.1\)](#page-30-4).

For details see [\[10\]](#page-8-3) chapter 6.1.3

For details se[e\[10\]](#page-8-3) chapter 5.3.5

For details see [\[10\]](#page-8-3) chapter 6.1.3

16 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The generated CAMs shall be transmitted by the V2xBtp using the API function

⌋ ( )

⌋ ( )

**[SWS\_V2xFac\_00016]** ⌈

**[SWS\_V2xFac\_20294]**⌈

**[SWS\_V2xFac\_20295]**⌈

**[SWS\_V2xFac\_20296]**⌈

**[SWS\_V2xFac\_20297]**⌈

**[SWS\_V2xFac\_20291]**⌈

(SRS\_V2X\_00711)

V2xFac\_RxIndication (see chapter [8.4\)](#page-28-0).

The CA basic service shall receive CAMs via the callback function

The MAX\_DANGLE [\[19\]](#page-9-3) representing the delta angle (in degrees) between two

generation rules checks shall use a value of 4 meters. ⌋ (SRS\_V2X\_00711)

The MAX\_DDISTANCE [\[19\]](#page-9-3) representing the delta distance (in meters) between two

The MAX\_DSPEED [\[19\]](#page-9-3) representing the delta speed between two generation rules

The adjustable N\_GenCam parameter (see [\[10\]\)](#page-8-3) specified in the CAM Generation

The V2xFac module shall transmit CAM messages as long as position and time

generation rules checks shall use a value of 4°. ⌋ (SRS\_V2X\_00711)

checks shall use a value of 0,5 m/s. ⌋ (SRS\_V2X\_00711)

information are available. ⌋ (SRS\_V2X\_00291)

<span id="page-16-1"></span>RSU is out of scope of the document.

messages within the last time of 10 minutes.

**7.3.4 CAM Time Requirement**

**[SWS\_V2xFac\_00019]** ⌈

**[SWS\_V2xFac\_20168]** ⌈

⌋ (SRS\_V2X\_00010)

⌋ ( )

Frequency Management shall be set to 0 for the V2xFac module. ⌋

<span id="page-16-0"></span>**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

17 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The CAM generation shall follow time requirements according to [\[10\]](#page-8-3) chapter 6.1.5.

The V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2 seconds and other

<span id="page-17-0"></span>**7.3.5 CAM Format Specification** 

See [\[10\]](#page-8-3) Annex A: ASN.1 specification of CAM

either of the following conditions is fulfilled:

distance below the 200 m lower limit.

the PathHistory still does not reach 200m.

The PathHistory in CAMs shall cover at most 500 m.

geographical locations leading to the current vehicle position.

See [\[10\]](#page-8-3) chapter 7

parameter [\[19\]\)](#page-9-3).

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20292]**⌈

**[SWS\_V2xFac\_20289]** ⌈

CAM shall be fixed to the maximum value..

CAM.

**[SWS\_V2xFac\_20288]** ⌈

**[SWS\_V2xFac\_20286]** ⌈

**[SWS\_V2xFac\_20287]** ⌈

See [\[13\]](#page-8-10) Annex A, Annex B

**[SWS\_V2xFac\_20285]** ⌈

For details about CAM data format refer to to the following ETSI documents:

The path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by PathHistory shall be only made if

pseudonym (e.g., after vehicle startup or right after pseudonym change when

- the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

The V2xFac module shall send PathDeltaTime in every PathPoint of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list of actually travelled

In cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall still be updated with every

- the vehicle has not yet physically covered the distance with its current

See [\[10\]](#page-8-3) Annex B: Description for data elements and data frames

18 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

When the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[13\]\)](#page-8-10) the PathDeltaTime of the first PathPoint in the

The traffic class value for CAM messages shall be set to 2. ⌋ (SRS\_V2X\_00711)

As defined in ETSI documents (See [\[11\]](#page-8-5) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S

<span id="page-18-1"></span>provide the received DENM content to the ITS-S applications.

applications in order to receive the application request for DENM transmission and to

The function V2xFac\_Init shall initialize an empty originating ITS-S message table.

The DEN basic service is triggered by the V2x-Application via its service operations

The function parameter "EventID" given by the above mentioned operations shall be

Upon receiving a DENM, the DEN basic service makes the content of the DENM

Received DENMs shall be sent to the upper application layer via their standardized

TriggerEvent, UpdateEvent or TerminateEvent from the service interface

mapped by the DEN basic service to the actionID generated for DENMs.

The V2xFac module shall use a Single Hop Broadcasting (SHB) header on all CAM packets it sends. Therefore, the value of the transportType parameter shall be set to

**[SWS\_V2xFac\_20256]**⌈

<span id="page-18-0"></span>0x50 ⌋ (SRS\_V2X\_00010)

**7.4.1 DEN Initialization**

**[SWS\_V2xFac\_00025]**⌈

**[SWS\_V2xFac\_00027]**⌈

**[SWS\_V2xFac\_00028]**⌈

**7.4.4 DENM Repetition**

**[SWS\_V2xFac\_00029]**⌈

<span id="page-18-2"></span>⌋ ( )

<span id="page-18-3"></span>⌋ ()

<span id="page-18-4"></span>⌋ ( )

For details see [\[11\]](#page-8-5) chapter 8.2.1.6

V2xFacDenBs (see chapter [8.7.2.1\)](#page-32-1).

For details see [\[11\]](#page-8-5) chapter 5.3 and 8.2

**7.4.3 DENM Reception Management**

For Details see [\[11\]](#page-8-5) chapter 5.3 and 8.4

AUTOSAR service interface V2xApplRxIndicationDenm.

available to the V2X Applications.

**7.4.2 DENM Transmission Management**

**7.4 DEN Functional Specification**

19 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

In between two consequent DENM updates, a DENM may be repeated by the DEN

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

The path history field inside the DEN messages shall contain Trace data elements

- the vehicle has not yet physically covered the distance with its current

An exception to the minimum covered distance by Traces shall be only made if either

pseudonym (e.g., after vehicle startup or right after pseudonym change when

Only in the above two cases the vehicle may send Traces information covering a

- the maximum number of PathPoints is used while the overall length covered by

See [\[11\]](#page-8-5) Annex B: Description for data elements and data frames

covering a distance of at least 600 m (K\_PHDISTANCE\_M parameter).

basic service.

<span id="page-19-0"></span>⌋ (SRS\_V2X\_00301)

See [\[11\]](#page-8-5) chapter 7,

See [\[13\]](#page-8-10) Annex A, Annex B

**[SWS\_V2xFac\_20302]** ⌈

driving)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20305]** ⌈

**[SWS\_V2xFac\_20303]** ⌈

**[SWS\_V2xFac\_20304]** ⌈

For details see [\[11\]](#page-8-5) chapter 6.1.2.3

<span id="page-19-1"></span>See [\[11\]](#page-8-5) chapter 5.3 and 8.3

**7.4.6 DENM Format Specification**

of the following conditions is fulfilled:

distance below the 600 m lower limit.

**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[11\]](#page-8-5) Annex A: ASN.1 specification of DENM

the PathHistory still does not reach 200m.

The Traces in the DENMs shall cover at most 1000 m**.**

20 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list of actually travelled

geographical locations leading to the event position. In its simplest form this is the same as the PathHistory at that time instant, which is recommended to be used.

The PathDeltaTime data elements of the PathPoints in the first DENM traces element

shall only be updated if the DENM is updated. Furthermore, the cases in which DENM Updates are triggered shall be specified on a case-by-case basis in the

In cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint of the first

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g.

When standing for a long time, the PathDeltaTime of the first PathPoint of the first

Additional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-path routes)

The traces and path histories used by the V2xFac module shall be generated using the Design Method One as specified in the VSC-A Final Report [18]: Appendix B-2. The V2xFac module shall use the generation method with the following settings:

DENM traces element shall be fixed to the maximum value specified in [8]. Therefore, PathPoints do not "fall out" of the first DENM traces element when

DENM traces element shall still be updated with every DEN\_Update.

corresponding Triggering Conditions [17].

adverse weather warning, this is not the case.

and they shall not include the PathDeltaTime.

· , where

· Maximum distance between concise path points,

⌋ (SRS\_V2X\_00693)

⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20307]** ⌈

standing for a long time. ⌋ (SRS\_V2X\_00693)

**[SWS\_V2xFac\_20308]** ⌈

⌋ (SRS\_V2X\_00693)

· ·

calculation:

**[SWS\_V2xFac\_20318]** ⌈

**[SWS\_V2xFac\_20306]** ⌈

21 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

· (according to IUGG - International Union of

Geodesy and Geophysics), used for great-circle or orthodromic distance

22 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_E\_PARAM 0x01

V2XFAC\_E\_PARAM\_POINTER 0x02

V2XFAC\_E\_UNINIT 0x04

The V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it sends. Therefore, the value of the transportType parameter shall be set to 0x40 ⌋

RepetitionInterval)), where ValidityDuration and RepetitionInterval are defined inside

Facilities layer shall clear the own station's path history cache (used to fill into new

Traces and path history data shall only be generated when position confidence and

The V2xFac module shall set the maxPacketLifetime parameter of the packets

<span id="page-21-0"></span>C2C-CC White Paper Information quality/event detection ⌋ (SRS\_V2X\_00259)

transport parameters TxParams of all GBC packets to the minimum of ValidityDuration and RepetitionInterval (LifeTime=min(ValidityDuration,

messages) when the security entity changes its pseudonym identity.

ITS time information are available⌋ (SRS\_V2X\_00010,SRS\_V2X\_00291)

*Type of error Related error code Value [hex]*

V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

⌋ (SRS\_V2X\_00318)

(SRS\_V2X\_00010)

**[SWS\_V2xFac\_20257]**⌈

**[SWS\_V2xFac\_20259]**⌈

**7.5 Path History** 

⌋ (SRS\_V2X\_00010)

**[SWS\_V2xFac\_20185]** ⌈

**[SWS\_V2xFac\_20215]** ⌈

<span id="page-21-1"></span>**7.6 Error classification**

<span id="page-21-2"></span>**7.6.1 Development Errors**

**[SWS\_V2xFac\_00031]**

API service called with

API service called with

API function called before the V2xFac module has been fully initialized

wrong parameter

invalid pointer

⌈

⌋ ( )

<span id="page-22-0"></span>**7.6.2 Runtime Errors**

<span id="page-22-1"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-22-2"></span>**7.6.4 Production Errors**

<span id="page-22-3"></span>There are no production errors.

**7.6.5 Extended Production Errors**

There are no extended production errors.

23 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-23-0"></span>**8 API specification**

In this chapter all types included from the following files are listed:

Std\_VersionInfoType

V2x\_PseudonymType V2x\_SecReportType V2x\_TrafficClassIdType

V2x\_GnDestinationAreaType V2x\_GnDestinationType

V2x\_GnLocalPositionVectorType V2x\_GnLongPositionVectorType

<span id="page-23-1"></span>**8.1 Imported types** 

**[SWS\_V2xFac\_00032]** ⌈

**8.2 Type definitions**

**[SWS\_V2xFac\_00034]** ⌈

*Type:* Structure

<span id="page-23-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name:* V2xFac\_RxParamsType

<span id="page-23-2"></span>⌋ ()

*Module Imported Type* Std\_Types Std\_ReturnType

V2xBtp V2xBtp\_TxParamsType V2x\_GeneralTypes V2x\_GnAddressType

24 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Element:* uint16 destinationPort Identifies the protocol

V2x\_GnAddressType destinationAddress Destination address for

V2x\_GnDestinationType destinationType Select which destination

V2x\_GnLongPositionVectorType sourcePositionVector Geographical position for

V2x\_SecReportType securityReport Result information from the

V2x\_GnDestinationAreaType destinationArea Destination area for

AUTOSAR CP Release 4.3.1

entity at the ITS facilities layer at the destination of a

GeoBroadcast/GeoAnycast

type (destinationAddress or destinationArea is used

the source of the received GeoNetworking packet.

security operations for decryption and verification. This parameter is supplied by the V2xM module and forwarded up to the ITS

BTP packet.

packet.

GeoUnicast packet

for this packet).

25 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Std\_VersionInfoType\* VersionInfoPtr

AUTOSAR CP Release 4.3.1

through the

layers.

layers.

source.

packet in [s].

uint64 certificateId Identification of source

uint8[4] SspBits Sender permissions uint8 SspLength Sender permissions length V2x\_TrafficClassIdType trafficClass Traffic class, with which

uint16 remPacketLifetime Remaining lifetime of the

*Description:* Wraps GeoNetworking parameters from V2xBtp

**8.3 Function definitions**

*Syntax:* void V2xFac\_Init(

)

None

*Description:* Initializes the V2xFac module.

void

<span id="page-24-1"></span>**8.3.1 V2xFac\_Init**

**[SWS\_V2xFac\_00082]** ⌈ *Service name:* V2xFac\_Init

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-24-2"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.2 V2xFac\_GetVersionInfo**

*Service name:* V2xFac\_GetVersionInfo

)

*Syntax:* void V2xFac\_GetVersionInfo(

**[SWS\_V2xFac\_00084]** ⌈

<span id="page-24-0"></span>⌋ ()

Facilities layer passing

GeoNetworking and BTP

certificate, for example the certificate hash. This parameter is supplied by the V2xM and forwarded up to the ITS Facilities layer passing through the GeoNetworking and BTP

the GeoNetworking packet was generated by the

*Service ID[hex]:* 0x02

*Return value:* None

**[SWS\_V2xFac\_00085]** ⌈

**[SWS\_V2xFac\_00086]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

**[SWS\_V2xFac\_00136]** ⌈

**[SWS\_V2xFac\_00137]** ⌈

**[SWS\_V2xFac\_00138]** ⌈

return E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

<span id="page-25-0"></span>DET module. ⌋ ( )

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

None

*Description:* Returns the version information of this module.

**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service name:* V2xFac\_V2xM\_PreparePseudonymChange

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

If V2xFacDevErrorDetect is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code V2XFAC\_E\_PARAM\_POINTER shall be reported to the

const V2x\_PseudonymType\* PseudonymPtr

*Description:* By this API primitive the V2xFac module gets an indication that the Pseudonym

The function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used for packet transmission. ⌋()

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter

development error V2XFAC\_E\_PARAM\_POINTER otherwise (if DET is disabled)

PseudonymPtr for being valid. If the check fails, the function shall raise the

E\_NOT\_OK: operation failed

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange(

*Parameters (in):* PseudonymPtr The Pseudonym provided by V2xM

*Return value:* Std\_ReturnType E\_OK: operation successful

and hereby the StationId has changed.

26 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

E\_NOT\_OK: operation failed

<span id="page-26-0"></span>**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service name:* V2xFac\_V2xM\_CommitPseudonymChange

void

)

None

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: operation successful

change and the change is to be committed.

*Description:* This function is called by the V2xM when all modules are OK with the pseudonym

The function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the GeoNetworking Address

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

*Syntax:* Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange(

*Return value:* Std\_ReturnType E\_OK: operation successful

**[SWS\_V2xFac\_00140]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Parameters (out):* None

**[SWS\_V2xFac\_00141]** ⌈

for subsequent API calls. ⌋()

<span id="page-26-1"></span>V2xFac\_V2xM\_PreparePseudonymChange.

**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service name:* V2xFac\_V2xM\_AbortPseudonymChange

void

)

None

**[SWS\_V2xFac\_00142]** ⌈

**[SWS\_V2xFac\_00144]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

27 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description:* This function is called by the V2xM when not all modules are OK with the

E\_NOT\_OK: operation failed

pseudonym change and the change is to be rolled back.

The function V2xFac\_V2xM\_AbortPseudonymChange shall roll back the prepared

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym via an API call to

⌋ ()

**[SWS\_V2xFac\_00145]** ⌈

pseudonym change. ⌋()

**[SWS\_V2xFac\_00146]** ⌈

**[SWS\_V2xFac\_00148]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00149]** ⌈

subsequent API calls. ⌋()

**[SWS\_V2xFac\_00150]** ⌈

**[SWS\_V2xFac\_00152]** ⌈

E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-27-0"></span>V2xFac\_V2xM\_PreparePseudonymChange.

*Service name:* V2xFac\_V2xM\_SetTGenCamDcc

*Syntax:* void V2xFac\_V2xM\_SetTGenCamDcc(

TGenCamDcc value.

uint16 TGenCamDcc

*Parameters (in):* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

*Description:* By this API primitive the V2xFac module gets an indication of the current

The function V2xFac\_V2xM\_SetTGenCamDcc shall set the TGenCamDcc for

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

)

None

<span id="page-27-1"></span>**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

*Service name:* V2xFac\_V2xM\_SetCaBsOperation

E\_NOT\_OK. ⌋()

28 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

TRUE: CaBs enbaled

*Syntax:* void V2xFac\_V2xM\_SetCaBsOperation(

)

None

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00153]** ⌈

**[SWS\_V2xFac\_00154]** ⌈

**8.4 Call-back notifications**

**8.4.1 V2xFac\_TxConfirmation**

*Service name:* V2xFac\_TxConfirmation

)

None

*Syntax:* void V2xFac\_TxConfirmation(

**[SWS\_V2xFac\_00087]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00156]** ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

Service. ⌋()

<span id="page-28-0"></span>E\_NOT\_OK. ⌋()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

boolean OperationState

*Parameters (in):* OperationState FALSE: CaBs disabled

state of the CA Basic Service.

<span id="page-28-1"></span>callback functions shall be provided in the file V2xFac\_Cbk.h

uint16 TransactionId16

*Description:* By this API primitive the V2xFac module gets an indication of the current operation

The function V2xFac\_V2xM\_SetCaBsOperation shall enable or disable the CA Basic

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the development error V2XFAC\_E\_UNINIT otherwise (if DET is disabled) return

This is a list of functions provided for other modules. The function prototypes of the

29 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Parameters (in):* TransactionId16 TransactionId of the packet that has been transmitted

*Description:* By this API primitive the V2xFac module gets a confirmation that the V2X message with a certain ID was send successfully.

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

const V2xFac\_RxParamsType\* ReceiveParams,

TransactionId32 ID of the received packet. This ID is created in the V2xGn module

and handed up in the protocol stack to be used for verification on

uint32 TransactionId32,

demand. ReceiveParams Wraps RxIndication parameters Length Length of the data pointed by DataPtr. DataPtr Payload of the received BTP packet.

*Description:* This API primitive is called by the V2xBtp module providing the data and the

If development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

GeoNetworking parameters of a received BTP packet to V2xFac module.

const uint8\* DataPtr

uint16 Length,

<span id="page-29-0"></span>development error V2XFAC\_E\_UNINIT. ⌋()

*Syntax:* void V2xFac\_RxIndication(

**8.4.2 V2xFac\_RxIndication**

*Service name:* V2xFac\_RxIndication

)

None

development error V2XFAC\_E\_UNINIT. ⌋()

error V2XFAC\_E\_PARAM\_POINTER. ⌋()

development error V2XFAC\_E\_PARAM\_POINTER. ⌋()

**[SWS\_V2xFac\_00088]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

**[SWS\_V2xFac\_00158]** ⌈

**[SWS\_V2xFac\_00159]** ⌈

**[SWS\_V2xFac\_00160]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

30 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-30-0"></span>**8.5 Scheduled functions**

**[SWS\_V2xFac\_00090]** ⌈

*Service ID[hex]:* 0x0a

**[SWS\_V2xFac\_00091]** ⌈

*Service ID[hex]:* 0x0b

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_V2xFac\_00092]** ⌈

*API function Description*

<span id="page-30-2"></span>⌋ ()

<span id="page-30-3"></span>⌋ ()

⌋ ()

<span id="page-30-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

)

**8.5.2 V2xFac\_DenBs\_MainFunction**

)

*Service name:* V2xFac\_DenBs\_MainFunction

*Syntax:* void V2xFac\_DenBs\_MainFunction( void

*Service name:* V2xFac\_CaBs\_MainFunction

*Syntax:* void V2xFac\_CaBs\_MainFunction( void

*Description:* This is the main processing function of the CA basic service

*Description:* This is the main processing function of the DEN basic service.

<span id="page-30-4"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core

31 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xBtp\_Transmit This API is called by the V2xFac module to request sending a BTP-PDU to the peer BTP entity. V2xM\_CalcDistance Calculates the distance between two geographical points on earth

V2xM\_CalcHeadingInTolerance Calculates if difference of heading values are within a tolerance value

V2xM\_SetTollingZoneInformation Set available tolling zone information. This is done from V2xFac that

V2xM\_GetPositionAndTime Provides the instantaneous position information.

V2xM\_GetRefTimePtr Provides a pointer to the time reference of the V2X-Stack.

with the assumption that they are on elevation 0.

receives this information via CAM messages.

<span id="page-31-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_V2xFac\_00093]** ⌈

<span id="page-31-1"></span>**8.7 Service Interfaces**

8.7.1.1 **V2xFacVdp [SWS\_V2xFac\_00094]** ⌈

**[SWS\_V2xFac\_00095]** ⌈

IsService false

Variation --

**[SWS\_V2xFac\_00100]** ⌈

**[SWS\_V2xFac\_00101]** ⌈

IsService true

Data Elements

⌋ ()

⌋ ()

Name V2xFacVdp

VDP application.

<span id="page-31-2"></span>**8.7.1 Sender-Receiver-Interfaces**

⌋ ()

⌋ ()

*API function Description*

Det\_ReportError Service to report development errors.

Comment Interface to receive data from VDP application

Variation --

vdpData

8.7.1.2 **V2xApplRxIndicationCam**

Name V2xApplRxIndicationCam

Comment Deliver received CAMs Applications

32 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

This chapter defines all external interfaces which are required to fulfill an optional

The V2xFac requires an interface V2xFacVdp as defined below to get data from the

Type V2xFac\_CoopAwarenessType

For the V2X\_Facilities an interface V2xApplRxIndicationCam shall be provided as defined below to provide the capability of delivering received CAMs to applications.

33 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

The V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and terminating

Variation --

**[SWS\_V2xFac\_00234]** ⌈

**[SWS\_V2xFac\_00235]** ⌈

IsService true

**8.7.2 Client-Server-Interfaces**

8.7.2.1 **V2xFacDenBs**

• TriggerEvent • UpdateEvent

• TerminateEvent

following operations.

**[SWS\_V2xFac\_00098]** ⌈

**[SWS\_V2xFac\_00099]** ⌈

DENMs).

⌋ ()

Variation --

Data Elements

<span id="page-32-0"></span>⌋ ()

CamData

8.7.1.1 **V2xApplRxIndicationDenm**

Name V2xApplRxIndicationDenm

Comment Deliver received DENMs to Applications

DenmData

Variation --

Variation --

Type V2xFac\_CamMessageRootType

For the V2X\_Facilities an interface V2xApplRxIndicationDenm shall be provided as defined below to provide the capability of delivering received DENMs to applications.

Type V2xFac\_DenmMessageRootType

<span id="page-32-1"></span>The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the

Data Elements

⌋ ()

⌋ ()

Pre-filled DENM message structure,

including the ActionID from

Comment Duration of the DENM repetition in units of milliseconds

Comment Interval of DENM repetition in units of

Destination area for DENM

Type V2xFac\_GnDestinationAreaType

dissemination as specified in ETSI EN

milliseconds

302 931.

TriggerEvent

Type V2xFac\_DenMsgType

34 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFacDenBs

IsService true

Variation --

Possible Errors

Operations

TerminateEvent

Variation --

EventData

RepetitionDuration

RepetitionInterval

DestinationArea

Parameters

Comment Service of V2xFac module basic service DEN

0 E\_OK

1 E\_NOT\_OK

2 E\_ACTION\_ID\_NONEXISTENT

3 E\_DENM\_UNCONSTRUCTABLE

4 E\_DENM\_TIME\_OUT

Comments Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

Comment

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint16

Variation --

Direction IN

Comment

defined in ETSI EN 302 636-4-1

The DEN basic service returns the actionID or other applicable identifier created by the DEN basic service to the requesting ITS-S application

Comment GN traffic class of the DENM as

Type V2xFac\_TrafficClassIdType

Type V2xFac\_ActionIdType

Comment Pre-filled DENM message structure

Comment Duration of the DENM repetition in units of milliseconds

Type V2xFac\_DenMsgType

Variation --

Direction IN

Variation --

Direction IN

Comment

Variation --

E\_OK Operation successful

Comments Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

E\_NOT\_OK --

Direction OUT

E\_ACTION\_ID\_NONEXISTENT ActionID provided for Update/Termination does not

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

Variation --

Direction IN

Type uint32

Variation --

Direction IN

exist

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

TrafficClass

ActionID

Possible Errors

TriggerEvent

Variation --

EventData

RepetitionDuration

Parameters

35 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Comment Interval of DENM repetition in units of

Destination area for DENM

Type V2xFac\_GnDestinationAreaType

Comment GN traffic class of the DENM as

Type V2xFac\_TrafficClassIdType

Type V2xFac\_ActionIdType

defined in ETSI EN 302 636-4-1

The DEN basic service returns the actionID or other applicable identifier created by the DEN basic service to the requesting ITS-S application

Pre-filled DENM message structure,

including the ActionID from

TriggerEvent

Type V2xFac\_DenMsgType

dissemination as specified in ETSI EN

milliseconds

302 931.

Type uint16

Variation --

Direction IN

Comment

Variation --

Direction IN

Variation --

Direction IN

Comment

Variation --

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

E\_OK Operation successful

Comments Requests update of an existing DENM ( see [11] chapter 4 and 5.4.1.3 )

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

E\_NOT\_OK --

Direction OUT

36 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Comment

RepetitionInterval

DestinationArea

TrafficClass

ActionID

Possible Errors

UpdateEvent

Variation --

Parameters EventData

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

Comment

Variation --

Direction IN

Variation --

Direction IN

Comment

Variation --

Direction OUT

E\_ACTION\_ID\_NONEXISTENT ActionID provided for Update/Termination does not

RepetitionDuration

RepetitionInterval

DestinationArea

TrafficClass

ActionID

Possible Errors

37 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

E\_DENM\_UNCONSTRUCTABLE DENM couldn't be constructed

exist

E\_OK Operation successful

E\_NOT\_OK --

E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM has been reached

<span id="page-37-0"></span>⌋ ()

⌋ ()

**8.7.3 Implementation Data Types**

**[SWS\_V2xFac\_00162]** ⌈

Kind Type

Derived from uint8

Variation --

Name V2xFac\_GnDestinationAreaType

**[SWS\_V2xFac\_00163]** ⌈

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00164]** ⌈

Kind Type

Derived from uint8

Name V2xFac\_GnAreaShapeType

Description Enumeration of a GeoNetworking Area Shape

⌋ ()

8.7.3.1 **V2xFac specific Implementation DataTypes**

Description Traffic class for sending DENMs

Name V2xFac\_TrafficClassIdType

38 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range V2XFAC\_GNAREASHAPE\_CIRCLE 0x00 Circle

latitude sint32 Latitude [1/10 microdegree]

longitude sint32 Longitude [1/10 microdegree]

shape V2xFac\_GnAreaShapeType Shape type of the geometric area

Description Destination area for DENM dissemination as specified in ETSI EN 302 931.

distanceA uint16 Distance a of the geometric shape [meters]

distanceB uint16 Distance b of the geometric shape [meters]

angle uint16 Angle of the geometric shape [degrees from North]

V2XFAC\_GNAREASHAPE\_RECT 0x01 Rectangle

V2XFAC\_GNAREASHAPE\_ELLIPSE 0x02 Ellipsis

protocolVersion uint8 Version of ITS message and/or communication protocol

deltaLatitude sint32 Defines offset latitude with regards to a referred latitude

deltaLongitude sint32 Defines an offset longitude with regards to a referred longitude value.

deltaAltitude sint16 Defines an offset altitude with regards to a referred altitude value.

messageId uint8 Type of the ITS message.

within this structure shall be used according that document.

stationId uint32 Identifier of originating ITS-S

Description DF\_ItsPduHeader as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

value.

Description DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

8.7.3.2 **CAM/DENM common Implementation DataTypes**

Variation --

**[SWS\_V2xFac\_00036]** ⌈

Kind Structure

Elements

Variation --

Elements

Variation --

**[SWS\_V2xFac\_00037]** ⌈

Kind Structure

Name V2xFac\_AltitudeType

⌋ ()

**[SWS\_V2xFac\_00224]** ⌈

Kind Structure

Name V2xFac\_DeltaReferencePositionType

⌋ ()

Name V2xFac\_ItsPduHeaderType

⌋ ()

39 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements altitudeValue sint32 Altitude in a WGS84 co-

AUTOSAR CP Release 4.3.1

ordinate system

altitudeConfidence V2xFac\_AltitudeConfidenceType Absolute accuracy of a

Description DF\_Altitude as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

Description Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_01 0x00

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_02 0x01

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_05 0x02

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_10 0x03

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_20 0x04

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_000\_50 0x05

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_001\_00 0x06

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_002\_00 0x07

this structure shall be used according that document.

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00165]** ⌈

Name V2xFac\_AltitudeConfidenceType

⌋ ()

40 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

reported altitude value

the altitude accuracy is equal to or less than 0.01

the altitude accuracy is equal to or less than 0.02

the altitude accuracy is equal to or less than 0.05

the altitude accuracy is equal to or less than 0.1

the altitude accuracy is equal to or less than 0.2

the altitude accuracy is equal to or less than 0.5

the altitude accuracy is equal to or less than 1

the altitude accuracy is equal to or less than 2

meter

meter

meter

meter

meter

meter

meter

meters

41 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

semiMajorConfidence uint16 Half of length of the major

semiMinorConfidence uint16 Half of length of the minor

semiMajorOrientation V2xFac\_HeadingType Orientation direction of the

axis

axis

ellipse major axis

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_005\_00 0x08

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_010\_00 0x09

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_020\_00 0x0a

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_050\_00 0x0b

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_100\_00 0x0c

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_200\_00 0x0d

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_OUTOFRANGE 0x0e

V2XFAC\_ALTITUDECONFIDENCE\_ALT\_UNAVAILABLE 0x0f

Variation --

**[SWS\_V2xFac\_00038]** ⌈

Kind Structure

Elements

Name V2xFac\_PosConfidenceEllipseType

⌋ ()

AUTOSAR CP Release 4.3.1

the altitude accuracy is equal to or less than 5

the altitude accuracy is equal to or less than 10

the altitude accuracy is equal to or less than 20

the altitude accuracy is equal to or less than 50

the altitude accuracy is equal to or less than 100

the altitude accuracy is equal to or less than 200

the altitude accuracy is out of range, i.e. greater than 200 meters

the altitude accuracy information is unavailable

meters

meters

meters

meters

meters

meters

42 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_ReferencePosition as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

headingValue uint16 Altitude in a WGS84 co-ordinate system

headingConfidence uint8 Absolute accuracy of a reported heading value

speedConfidence uint8 The absolute accuracy of a speed value

latitude sint32 Latitude of the

longitude sint32 Longitude of the

posConfidenceEllipse V2xFac\_PosConfidenceEllipseType Accuracy of the

Description DF\_Speed as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

Description DF\_Heading as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

this structure shall be used according that document.

speedValue uint16 Speed value

this structure shall be used according that document.

altitude V2xFac\_AltitudeType

Variation --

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

Name V2xFac\_ReferencePositionType

Kind Structure

Name V2xFac\_SpeedType

⌋ ()

**[SWS\_V2xFac\_00039]** ⌈

Kind Structure

Name V2xFac\_HeadingType

⌋ ()

AUTOSAR CP Release 4.3.1

geographical point

geographical point

geographical position

Altitude and altitude accuracy of the geographical point

⌋ ()

**[SWS\_V2xFac\_00225]** ⌈

**[SWS\_V2xFac\_00059]** ⌈

Kind Structure

Name V2xFac\_PathHistoryType

values

**[SWS\_V2xFac\_00226]** ⌈

Kind Structure

Name V2xFac\_ClosedLanesType

Kind Structure

Elements

Variation --

Elements

Variation --

Elements

Variation --

⌋ ()

⌋ ()

⌋ ()

Name V2xFac\_ActionIdType

43 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_ClosedLanes as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

originatingStationID uint32 Identifier for an ITS-S

Description DF\_ActionID as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

count uint8 Number of valid elements within

presence V2xFac\_ClosedLanesPresenceType Mark optional children

array.

present or not

Indicates the

traffic

open/closing status of hard shoulder lanes

Indicates whether a driving lane is open to

sequenceNumber uint16 sequenceNumber

Array of V2xFac\_PathPointType --

Size 23

hardShoulderStatus V2xFac\_HardShoulderStatusType

drivingLaneStatus V2xFac\_DrivingLaneStatusType

within this structure shall be used according that document.

as defined in ETSI EN 302 637-2 V1.3.2.

Description DF\_PathHistory as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 23

this structure shall be used according that document.

**[SWS\_V2xFac\_00166]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00167]** ⌈

G

Kind Type

from uint8

Derived

Descriptio

Range

Variation --

**[SWS\_V2xFac\_00168]** ⌈

Kind Bitfield

from uint16

Name V2xFac\_DrivingLaneStatusType

⌋ ()

Derived

Elements

n

Name V2xFac\_HardShoulderStatusType

Derived from uint8

Elements

⌋ ()

Name V2xFac\_ClosedLanesPresenceType

Description Presence flags for V2xFac\_ClosedLanesTypet

Kind Name Mask Description

bit hardShoulderStatus 0x01 Bit 0 (LSB): Optional child present

Enumeration of DE\_HardShoulderStatus as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_HARDSHOULDERSTATUS\_AVAILABLE\_FOR\_STOPPIN

V2XFAC\_HARDSHOULDERSTATUS\_CLOSED 0x0

V2XFAC\_HARDSHOULDERSTATUS\_AVAILABLE\_FOR\_DRIVING 0x0

44 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit outermostLaneClosed 0x2000 Bit 13: Outermost lane is closed

Kind Name Mask Description

AUTOSAR CP Release 4.3.1

0x0 0

1

2

Hard shoulder lane availabl e for stopping

Hard shoulder lane closed

Hard shoulder lane availabl e for driving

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

Description BitString DE\_DrivingLaneStatus as defined in ETSI TS 102 894-2 V1.2.1.

⌋ ()

**[SWS\_V2xFac\_00074]** ⌈

Kind Structure

Elements

Variation --

⌋ ()

Name V2xFac\_CauseCodeType

45 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

causeCode uint8 Encoded value of a traffic event type

subCauseCode uint8 Type of sub cause of a detected event

Description DF\_CauseCode as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

within this structure shall be used according that document.

ItsPduHeader

CAM

CoopAwareness data

Time corresponding to the time of the reference position

> Mark optional childs present

or not

Basic container of CAM

High frequency container of

CAM

in the CAM

Parameters

8.7.3.3 **CAM specific Implementation DataTypes**

itsPduHeader V2xFac\_ItsPduHeaderType Structure of the

coopAwareness V2xFac\_CoopAwarenessType Structure of the

Description CAM root message as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

camParameters V2xFac\_CamParametersType Structure of V2X CAM-

Description CoopAwareness as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

presence V2xFac\_CamParametersPresenceType

highFrequencyContainer V2xFac\_HighFrequencyContainerType

basicContainer V2xFac\_BasicContainerType

within this structure shall be used according that document.

within this structure shall be used according that document.

transactionId uint32 TransactionId for received

Name V2xFac\_CamMessageRootType

**[SWS\_V2xFac\_00041]** ⌈

Kind Structure

Elements

Variation --

Elements

Variation --

Elements

**[SWS\_V2xFac\_00045]** ⌈

Kind Structure

Name V2xFac\_CamParametersType

⌋ ()

**[SWS\_V2xFac\_00042]** ⌈

Kind Structure

Name V2xFac\_CoopAwarenessType

generationDeltaTime uint16

⌋ ()

46 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

47 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description SpecialVehicleContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

lowFrequencyContainer V2xFac\_LowFrequencyContainerType

specialVehicleContainer V2xFac\_SpecialVehicleContainerType

within this structure shall be used according that document.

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

bit specialVehicleContainer 0x01 Bit 0 (LSB): Optional child present

Variation --

**[SWS\_V2xFac\_00169]** ⌈

**[SWS\_V2xFac\_00170]** ⌈

Kind Structure

Kind Bitfield

Derived from uint8

Elements

Elements

Variation --

⌋ ()

Name V2xFac\_CamParametersPresenceType

Description Presence flags for V2xFac\_CamParametersType

Name V2xFac\_SpecialVehicleContainerType

⌋ ()

Description CamParameters as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

AUTOSAR CP Release 4.3.1

Low frequency container of

> Marks which element is filled

CAM

Special container of the CAM

⌋ ()

**[SWS\_V2xFac\_00171]** ⌈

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

⌋ ()

Kind Type

from uint8

Derived

Descripti on

Range

Name V2xFac\_SpecialVehicleContainerChoiceType

Enumeration for Choice V2xFac\_SpecialVehicleContainerType

V2XFAC\_SPECIALVEHICLECONTAINER\_PUBLIC\_TRANSPORT\_C

V2XFAC\_SPECIALVEHICLECONTAINER\_DANGEROUS\_GOODS\_C

V2XFAC\_SPECIALVEHICLECONTAINER\_ROAD\_WORKS\_CONTAI

V2XFAC\_SPECIALVEHICLECONTAINER\_EMERGENCY\_CONTAIN

V2XFAC\_SPECIALVEHICLECONTAINER\_SAFETY\_CAR\_CONTAIN

V2XFAC\_SPECIALVEHICLECONTAINER\_RESCUE\_CONTAINER 0x0

48 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description BasicContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

referencePosition V2xFac\_ReferencePositionType

stationType uint8 Station type of the originating

ITS-S

AUTOSAR CP Release 4.3.1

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

49 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_HIGHFREQCONTAINER\_BASICVEHICLECONTAINER 0x01

V2XFAC\_HIGHFREQCONTAINER\_RSUCONTAINERHIGHFREQ 0x02

within this structure shall be used according that document.

choice V2xFac\_HighFrequencyContainerChoiceTyp

rsuContainerHighFrequency V2xFac\_RSUContainerHighFrequencyType --

HighFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data

V2xFac\_BasicVehicleContainerHighFrequen cyType --

e

elements within this structure shall be used according that document.

Variation --

**[SWS\_V2xFac\_00048]** ⌈

uency

**[SWS\_V2xFac\_00172]** ⌈

Kind Structure

Elements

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

Name V2xFac\_HighFrequencyContainerType

basicVehicleContainerHighFreq

Name V2xFac\_HighFrequencyContainerChoiceType

Name V2xFac\_BasicVehicleContainerHighFrequencyType

Description Enumeration for Choice V2xFac\_HighFrequencyContainerType

⌋ ()

AUTOSAR CP Release 4.3.1

Mark which eleme nt is filled

High Frequency basic vehicle container chosen

HIgh frequency RSU container high freq chosen

V2xFac\_BasicVehicleContainerHighFrequencyPres

enceType

heading V2xFac\_HeadingType

speed V2xFac\_SpeedType

driveDirection V2xFac\_DriveDirectionType

vehicleLength V2xFac\_VehicleLengthType

curvature V2xFac\_CurvatureType

vehicleWidth uint8

longitudinalAccelerati

curvatureCalculation

on

50 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Mode V2xFac\_CurvatureCalculationModeType

V2xFac\_LongitudinalAccelerationType

Kind Structure

presence

Elements

AUTOSAR CP Release 4.3.1

Mark optional childs present or

not

Heading and heading accuracy of the vehicle movement

Driving speed and speed accuracy of

the originating ITS-S

Vehicle drive direction

Vehicle length and accuracy of the vehicle that originates the CAM

Width of a vehicle, including side mirrors

Vehicle longitudinal acceleratio n and accuracy

Actual trajectory curvature and accuracy

Flag indicating whether vehicle yaw-rate is used

51 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

for data elements within this structure shall be used according that document.

BasicVehicleContainerHighFrequency as defined in ETSI EN 302 637-2 V1.3.2. Values

yawRate V2xFac\_YawRateType

lanePosition sint8

performanceClass uint8

Descripti on

⌋ ()

Variation --

**[SWS\_V2xFac\_00174]** ⌈

accelerationControl V2xFac\_AccelerationControlType

steeringWheelAngle V2xFac\_SteeringWheelAngleType

lateralAcceleration V2xFac\_LateralAccelerationType

verticalAcceleration V2xFac\_VerticalAccelerationType

cenDsrcTollingZone V2xFac\_CenDsrcTollingZoneType

Name V2xFac\_BasicVehicleContainerHighFrequencyPresenceType

AUTOSAR CP Release 4.3.1

YawRate and accuracy

Current status of the vehicle mechanism

controlling the

longitudinal movement

Lane position of the vehicle

Steering wheel angle and accuracy

Vehicle lateral acceleratio n and accuracy

Vertical Acceleratio n of the originating ITS-S

Characteriz es the maximum age of the CAM data elements

Information about the position of a CEN DSRC Tolling Station

s

unavailable

Yawrate used

52 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_USED 0x00 Calc mode

V2XFAC\_CURVATURECALCMODE\_YAWRATE\_NOT\_USED 0x01 Calc mode

Description Enumeration of DE\_CurvatureCalculationMode as defined in ETSI TS 102 894-2

Kind Bitfield

**[SWS\_V2xFac\_00175]** ⌈

Kind Type

Derived from uint8

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00176]** ⌈

V1.2.1.

Name V2xFac\_CurvatureCalculationModeType

Range

⌋ ()

Name V2xFac\_DriveDirectionType

Kind Name Mask Description

Description Presence flags for V2xFac\_BasicVehicleContainerHighFrequencyType

Description Enumeration of DE\_DrivingDirection as defined in ETSI TS 102 894-2 V1.2.1.

bit accelerationControl 0x40 Bit 6: Optional child present

bit lanePosition 0x20 Bit 5: Optional child present

bit steeringWheelAngle 0x10 Bit 4: Optional child present

bit lateralAcceleration 0x08 Bit 3: Optional child present

bit verticalAcceleration 0x04 Bit 2: Optional child present

bit performanceClass 0x02 Bit 1: Optional child present

bit cenDsrcTollingZone 0x01 Bit 0 (LSB): Optional child present

V2XFAC\_DRIVINGDIRECTION\_FORWARD 0x00 Driving direction forward

V2XFAC\_DRIVINGDIRECTION\_UNAVAILABLE 0x02 Driving direction

V2XFAC\_DRIVINGDIRECTION\_BACKWARD 0x01 Driving direction backward

Derived from uint8

Elements

⌋ ()

V2XFAC\_CURVATURECALCMODE\_UNAVAILABLE 0x02 Calc mode

bit brakePedalEngaged 0x40 Bit 6: Driver is stepping on the brake pedal

bit gasPedalEngaged 0x20 Bit 5: Driver is stepping on the gas pedal

bit emergencyBrakeEngaged 0x10 Bit 4: Emergency brake system is engaged

bit collisionWarningEngaged 0x08 Bit 3: Collision warning system is engaged

Kind Name Mask Description

bit accEngaged 0x04 Bit 2: ACC is engaged

Description BitString DE\_AccelerationControl as defined in ETSI TS 102 894-2 V1.2.1.

enceType

SUType

within this structure shall be used according that document.

bit cruiseControlEngaged 0x02 Bit 1: Cruise control is engaged

bit speedLimiterEngaged 0x01 Bit 0 (LSB): Speed limiter is engaged

V2xFac\_RSUContainerHighFrequencyPres

V2xFac\_ProtectedCommunicationZonesR

Variation --

**[SWS\_V2xFac\_00177]** ⌈

**[SWS\_V2xFac\_00178]** ⌈

presence

esRSU

Kind Structure

Name V2xFac\_RSUContainerHighFrequencyType

protectedCommunicationZon

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Element s

Descripti on

Name V2xFac\_AccelerationControlType

⌋ ()

53 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

AUTOSAR CP Release 4.3.1

Yawrate not

unavailable

Mark optional childs present or

not

Describes a list of protected communicat ion zones by a road side ITS-S (Road Side Unit RSU)

used

54 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

Derived

Elements

Elements

Variation --

⌋ ()

⌋ ()

**[SWS\_V2xFac\_00179]** ⌈

**[SWS\_V2xFac\_00180]** ⌈

count uint8

of the Array shall be 16.

Name V2xFac\_ProtectedCommunicationZoneType

expiryTime uint64

eType

protectedZoneType V2xFac\_ProtectedZoneTypeType

values

**[SWS\_V2xFac\_00181]** ⌈

presence

Kind Structure

Elements

Kind Structure

Kind Bitfield

from uint8

Name V2xFac\_RSUContainerHighFrequencyPresenceType

Kind Name Mask Description

Description Presence flags for V2xFac\_RSUContainerHighFrequencyType

Name V2xFac\_ProtectedCommunicationZonesRSUType

bit protectedCommunicationZonesRSU 0x01 Bit 0 (LSB): Optional child

Array of V2xFac\_ProtectedCommunicationZoneType --

Size 16

V2xFac\_ProtectedCommunicationZonePresenc

Description DF\_ProtectedCommunicationZonesRSU as defined in ETSI TS 102 894-2 V1.2.1. Size

present

⌋ ()

AUTOSAR CP Release 4.3.1

Number of valid elements within

> Mark optional children present or

type of the protected zone

time at which the validity of the protected

not

array.

55 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_ProtectedCommunicationZoneType

bit expiryTime 0x04 Bit 2: Optional child present

bit protectedZoneRadius 0x02 Bit 1: Optional child present

bit protectedZoneID 0x01 Bit 0 (LSB): Optional child present

Name V2xFac\_ProtectedCommunicationZonePresenceType

protectedZoneLatitud

protectedZoneLongitu

de sint16

protectedZoneRadius uint8

protectedZoneID uint32

sint16

e

Descriptio

Variation --

**[SWS\_V2xFac\_00182]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00183]** ⌈

Kind Type

Name V2xFac\_ProtectedZoneTypeType

Derived from uint8

Elements

⌋ ()

n

⌋ ()

AUTOSAR CP Release 4.3.1

communicati on zone will expire

latitude of the center point of the protected communicati on zone.

longitude of the center point of the protected communicati on zone

Radius of a protected communicati on zone in meters

ID of a protected communicati on zone

0x0 0

V2xFac\_VehicleLengthConfidenceIndication

e

Enumeration of DE\_ProtectedZoneType as defined in ETSI TS 102 894-2 V1.2.1.

Range V2XFAC\_PROTECTEDZONETYPE\_CEN\_DSRC\_TOLLIN

vehicleLengthValue uint16

vehicleLengthConfidenceIndica

Name V2xFac\_VehicleLengthConfidenceIndicationType

56 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_NOTRAILERPR

Type

within this structure shall be used according that document.

DF\_VehicleLength as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

Enumeration of DE\_VehicleLengthConfidenceIndication as defined in ETSI TS 102 894-2

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES 0x trailer

Derived

Descriptio

Variation --

n

⌋ ()

from uint8

G

**[SWS\_V2xFac\_00050]** ⌈

tion

**[SWS\_V2xFac\_00239]** ⌈

V1.2.1.

ESENT

Kind Structure

Elements

Descriptio

Variation --

Kind Type

Derived from uint8

Descrip tion

Range

n

⌋ ()

Name V2xFac\_VehicleLengthType

AUTOSAR CP Release 4.3.1

CenDscrTollingZon

Length of a vehicle

Indicatio n of whether trailer is detected to be present and whether the length of the trailer is known.

0x 00 no trailer present

ENTWITHKNOWNLENGTH 01 present

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_TRAILERPRES

V2XFAC\_VEHICLELENGTHCONFIDENCEINDICATION\_UNAVAILABLE 0x

longitudinalAccelerationValue sint16 Vehicle acceleration at longitudinal

longitudinalAccelerationConfidence uint8 The absolute accuracy of a

Description DF\_LongitudinalAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

direction

reported vehicle acceleration

Describes the inverse of a detected vehicle turning curve radius

Describes the absolute accuracy range of a reported curvature value

ENTWITHUNKNOWNLENGTH

Name V2xFac\_LongitudinalAccelerationType

ENCEISUNKNOWN

Variatio n

Elements

Variation --

**[SWS\_V2xFac\_00052]** ⌈

Kind Structure

Elements

Name V2xFac\_CurvatureType

curvatureValue sint16

⌋ ()

⌋ ()

--

Kind Structure

**[SWS\_V2xFac\_00051]** ⌈

57 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_Curvature as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

curvatureConfidence V2xFac\_CurvartureConfidenceType

AUTOSAR CP Release 4.3.1

with known length

trailer present with unknow n length

trailer presen ce is unknow n

informa tion is not known

0x 02

0x 03

04

58 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_1 0x0

this structure shall be used according that document.

Enumeration of DE\_CurvatureConfidence as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_000

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_002 0x0

V2XFAC\_CURVATURECONFIDENCE\_ONE\_PER\_METER\_0\_01 0x0

Variation --

Kind Type

from uint8

Derived

Descriptio

Range

n

**[SWS\_V2xFac\_00184]** ⌈

02

1

5

Name V2xFac\_CurvartureConfidenceType

⌋ ()

AUTOSAR CP Release 4.3.1

0x0 0

0x0 1

0x0 2

3

4

5

The accuracy is less than or equal to 0,00002 m-1

The accuracy is less than or equal to 0,0001 m-

1

1

The accuracy is less than or equal to 0,002 m-1

The accuracy is less than or equal to 0,01 m-1

The accuracy is less than or equal to

The accuracy is less than or equal to 0,0005 m-

59 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Enumeration of DE\_YawRateConfidence as defined in ETSI TS 102 894-2 V1.2.1.

YAWRATECONFIDENCE\_DEGSEC\_000\_01 0x00 0 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_000\_05 0x01 1 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_000\_10 0x02 2 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_001\_00 0x03 3 if the accuracy is equal to or

V2XFAC\_CURVATURECONFIDENCE\_OUT\_OF\_RANGE 0x0

V2XFAC\_CURVATURECONFIDENCE\_UNAVAILABLE 0x0

yawRateConfidence V2xFac\_YawRateConfidenceType

this structure shall be used according that document.

Description DF\_YawRate as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

yawRateValue sint16 Vehicle rotation around

Variation --

Elements

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00245]** ⌈

Name V2xFac\_YawRateConfidenceType

⌋ ()

**[SWS\_V2xFac\_00053]** ⌈

Kind Structure

Name V2xFac\_YawRateType

⌋ ()

AUTOSAR CP Release 4.3.1

6

7

z-axis

rate value

less than 0,01 degree/second

less than 0,05 degrees/second

less than 0,1 degree/second

less than 1 degree/second

Absolute accuracy range for reported yaw

0,1 m-1

The accuracy is out of range, i.e. greater than 0,1 m-1

The informatio n is not available

YAWRATECONFIDENCE\_DEGSEC\_005\_00 0x04 4 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_010\_00 0x05 5 if the accuracy is equal to or

YAWRATECONFIDENCE\_DEGSEC\_100\_00 0x06 6 if the accuracy is equal to or

YAWRATECONFIDENCE\_UNAVAILABLE 0x08 8 if the accuracy information is

steeringWheelAngleValue uint16 Steering wheel angle of the vehicle at

lateralAccelerationValue sint16 Vehicle acceleration at lateral direction

lateralAccelerationConfidence uint8 The absolute accuracy of a reported

steeringWheelAngleConfidence uint8 Absolute accuracy for a reported

Description DF\_SteeringWheelAngle as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Description DF\_LateralAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

YAWRATECONFIDENCE\_OUTOFRANGE 0x07

Variation --

**[SWS\_V2xFac\_00054]** ⌈

Kind Structure

Elements

Variation --

Elements

Variation --

**[SWS\_V2xFac\_00056]** ⌈

Kind Structure

⌋ ()

**[SWS\_V2xFac\_00055]** ⌈

Kind Structure

⌋ ()

Name V2xFac\_SteeringWheelAngleType

Name V2xFac\_LateralAccelerationType

Name V2xFac\_VerticalAccelerationType

⌋ ()

60 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

less than 5 degrees/second

less than 10 degrees/second

less than 100 degrees/second

i.e. greater than 100 degrees/second

unavailable

certain point in time.

vehicle acceleration

steering wheel angle value.

7 if the accuracy is out of range,

verticalAccelerationValue sint16 Vehicle acceleration at vertival

Description DF\_VerticalAcceleration as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

presence V2xFac\_CenDsrcTollingZonePresenceType

Description DF\_CenDsrcTollingZone as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

verticalAccelerationConfidence uint8 The absolute accuracy of a reported

direction

vehicle acceleration

61 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit cenDsrcTollingZoneID 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

Elements

Variation --

**[SWS\_V2xFac\_00057]** ⌈

Kind Structure

Name V2xFac\_CenDsrcTollingZoneType

protectedZoneLatitude sint32

protectedZoneLongitude sint32

cenDsrcTollingZoneID sint32

Name V2xFac\_CenDsrcTollingZonePresenceType

⌋ ()

Elements

Variation --

**[SWS\_V2xFac\_00185]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

AUTOSAR CP Release 4.3.1

Marks optional children present or

not

The latitude of the CEN DSRC road side equipment

The longitude of the CEN DSRC road

The ID of the CEN DSRC road side equipment

side equipment

62 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description BasicVehicleLowFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

vehicleRole V2xFac\_VehicleRoleType Vehicle role

exteriorLights V2xFac\_ExteriorLightsType Exterior Lights

pathHistory V2xFac\_PathHistoryType Path History

Description Presence flags for V2xFac\_CenDsrcTollingZoneType

choice V2xFac\_LowFrequencyContainerChoiceTyp e

LowFrequencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data

elements within this structure shall be used according that document.

Enumeration of Choice V2xFac\_LowFrequencyContainerType

Range V2XFAC\_LOWFREQCONTAINER\_BASIC\_VEHICLE\_CONTAINER\_LO

V2xFac\_BasicVehicleContainerLowFrequen cyType --

⌋ ()

**[SWS\_V2xFac\_00058]** ⌈

ency

**[SWS\_V2xFac\_00186]** ⌈

W\_FREQ

**[SWS\_V2xFac\_00187]** ⌈

Kind Structure

Kind Structure

Elements

Descripti on

⌋ ()

Variation --

Kind Type

from uint8

Derived

Descripti on

Variation --

Elements

⌋ ()

Name V2xFac\_LowFrequencyContainerType

basicVehicleContainerLowFrequ

Name V2xFac\_LowFrequencyContainerChoiceType

Name V2xFac\_BasicVehicleContainerLowFrequencyType

AUTOSAR CP Release 4.3.1

Mark which eleme nt is filled

0x0 1

Eleme nt choose n

63 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

Kind Type

from uint8

Derived

Range

**[SWS\_V2xFac\_00188]** ⌈

Name V2xFac\_VehicleRoleType

Description Enumeration of DE\_VehicleRole as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_VEHICLEROLE\_DEFAULT 0x00

V2XFAC\_VEHICLEROLE\_SPECIAL\_TRANSPORT 0x02

V2XFAC\_VEHICLEROLE\_DANGEROUS\_GOODS 0x03

V2XFAC\_VEHICLEROLE\_ROAD\_WORK 0x04

V2XFAC\_VEHICLEROLE\_RESCUE 0x05

V2XFAC\_VEHICLEROLE\_EMERGENCY 0x06

V2XFAC\_VEHICLEROLE\_AGRICULTURAL 0x08

V2XFAC\_VEHICLEROLE\_COMMERCIAL 0x09

V2XFAC\_VEHICLEROLE\_PUBLIC\_TRANSPORT 0x01 vehicle is used to operate

V2XFAC\_VEHICLEROLE\_SAFETY\_CAR 0x07 vehicle is used for public

V2XFAC\_VEHICLEROLE\_MILITARY 0x0a vehicle is used for military

V2XFAC\_VEHICLEROLE\_ROAD\_OPERATOR 0x0b vehicle is used in road

V2XFAC\_VEHICLEROLE\_TAXI 0x0c vehicle is used to provide

⌋ ()

AUTOSAR CP Release 4.3.1

default vehicle role as indicated by the vehicle

public transport service

vehicle is used for dangerous goods transportation

roadwork or road maintenance mission

vehicle is used for emergency mission, e.g. ambulance, fire brigade

safety, e.g. patrol

vehicle is used for agriculture, e.g. farm

vehicle is used for transportation of commercial goods

operator missions

service

tractor

purpose

vehicle is used for special transport purpose, e.g. oversized trucks

vehicle is used to realize

vehicle is used for rescue purpose in case of an accident, e.g. as a towing

type

V2XFAC\_VEHICLEROLE\_RESERVED\_1 0x0d reserved for future usage

V2XFAC\_VEHICLEROLE\_RESERVED\_2 0x0e reserved for future usage

V2XFAC\_VEHICLEROLE\_RESERVED\_3 0x0f reserved for future usage

bit lowBeamHeadlightsOn 0x80 Bit 7: low beam headlights on

bit highBeamHeadlightsOn 0x40 Bit 6: high beam headlights on

bit daytimeRunningLightsOn 0x08 Bit 3: daytime running lights on

presence V2xFac\_PathPointPresenceType Mark optional children present

or not

measured.

Defines a geographical point position as offset position to a reference geographical point.

Presents the time difference when two consecutive PathPoint values are

bit leftTurnSignalOn 0x20 Bit 5: left turn signal on

bit rightTurnSignalOn 0x10 Bit 4: right turn signal on

bit reverseLightOn 0x04 Bit 2: reverse light on

bit parkingLightsOn 0x01 Bit 0: parking lights on

bit fogLightOn 0x02 Bit 1: fog light on

Description BitString DE\_ExteriorLights as defined in ETSI TS 102 894-2 V1.2.1.

pathPosition V2xFac\_DeltaReferencePositionType

Kind Name Mask Description

Variation --

**[SWS\_V2xFac\_00189]** ⌈

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Elements

**[SWS\_V2xFac\_00060]** ⌈

Kind Structure

Name V2xFac\_PathPointType

pathDeltaTime uint16

Name V2xFac\_ExteriorLightsType

⌋ ()

64 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DF\_PathPoint as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within

AUTOSAR CP Release 4.3.1

an authorized taxi service

65 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description PublicTransportContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

this structure shall be used according that document.

Kind Name Mask Description

presence V2xFac\_PublicTransportContainerPresenceType

bit pathDeltaTime 0x01 Bit 0 (LSB): Optional child present

Variation --

**[SWS\_V2xFac\_00190]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00061]** ⌈

Kind Structure

Derived from uint8

Elements

Elements

Variation --

**[SWS\_V2xFac\_00191]** ⌈

Kind Bitfield

Derived from uint8

⌋ ()

⌋ ()

Name V2xFac\_PathPointPresenceType

Description Presence flags for V2xFac\_PathPointType

Name V2xFac\_PublicTransportContainerType

embarkationStatus boolean

ptActivation V2xFac\_PtActivationType

Name V2xFac\_PublicTransportContainerPresenceType

⌋ ()

AUTOSAR CP Release 4.3.1

Mark optional childs present

Used by public transport vehicles for controlling traffic lights, barriers, bollards, etc.

or not

Indicates whether the passenger embarkation is currently ongoing

the PtActivationData

transportation

Controlling traffic signal systems to prioritize and speed up public

> Indicates whether the originating ITS-S is mounted on a special transport vehicle

> bar or a siren is in use

66 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description SpecialTransportContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

lightBarSirenInUse V2xFac\_LightBarSirenInUseType Indicates whether light-

Kind Name Mask Description

Description Presence flags for V2xFac\_PublicTransportContainerType

ptActivationData V2xFac\_PtActivationDataType

Array of uint8 --

Size 20

within this structure shall be used according that document.

specialTransportType V2xFac\_SpecialTransportTypeType

Description DF\_PtActivation as defined in ETSI TS 102 894-2 V1.2.1.

bit ptActivation 0x01 Bit 0 (LSB): Optional child present

ptActivationType uint8 Indicates a certain coding type of

count uint8 Number of valid elements within array.

Description DF\_PtActivationData as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

Elements

Elements

Variation --

**[SWS\_V2xFac\_00237]** ⌈

values

**[SWS\_V2xFac\_00062]** ⌈

Kind Structure

Name V2xFac\_SpecialTransportContainerType

Kind Structure

Name V2xFac\_PtActivationDataType

⌋ ()

Elements

Variation --

⌋ ()

Elements

**[SWS\_V2xFac\_00229]** ⌈

Kind Structure

Name V2xFac\_PtActivationType

⌋ ()

67 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DangerousGoodsContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

Variation --

**[SWS\_V2xFac\_00192]** ⌈

**[SWS\_V2xFac\_00193]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00064]** ⌈

**[SWS\_V2xFac\_00194]** ⌈

Kind Structure

Variation --

⌋ ()

Derived from uint8

Elements

⌋ ()

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Name V2xFac\_SpecialTransportTypeType

Name V2xFac\_LightBarSirenInUseType

Name V2xFac\_DangerousGoodsContainerType

Kind Name Mask Description

bit heavyLoad 0x08 Bit 3: heavy load

bit excessWidth 0x04 Bit 2: excess width

bit excessLength 0x02 Bit 1: excess length

Description BitString DE\_SpecialTransportType as defined in ETSI TS 102 894-2 V1.2.1.

Kind Name Mask Description

Description BitString DE\_LightBarSirenInUse as defined in ETSI TS 102 894-2 V1.2.1.

Elements dangerousGoodsBasic V2xFac\_DangerousGoodsBasicType

bit lightBarActivated 0x02 Bit 1: light bar activated

bit sirenActivated 0x01 Bit 0 (LSB): siren activated

bit excessHeight 0x01 Bit 0 (LSB): excess height

⌋ ()

AUTOSAR CP Release 4.3.1

Identifies the type of the dangerous goods transported

68 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Name V2xFac\_DangerousGoodsBasicType

ption Enumeration of DE\_DangerousGoodsBasic as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_1 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_2 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_3 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_4 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_5 0x

V2XFAC\_DANGEROUSGOODSBASIC\_EXPLOSIVES\_6 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_GASES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_NON\_FLAMMABLE\_GASES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_GASES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_LIQUIDS 0x

V2XFAC\_DANGEROUSGOODSBASIC\_FLAMMABLE\_SOLIDS 0x

V2XFAC\_DANGEROUSGOODSBASIC\_SUBSTANCES\_LIBLE\_TO\_SPON

V2XFAC\_DANGEROUSGOODSBASIC\_SUBSTANCES\_EMITTING\_FLAM

MABLE\_GASES\_UPON\_CONTACT\_WITH\_WATER

TANEOUS\_COMBUSTION

Kind Type

Derive d from uint8

Descri

Range

AUTOSAR CP Release 4.3.1

00

01

02

03

04

05

06

07

08

09

0a

0x 0b

0x 0c explosiv es 1

explosiv es 2

explosiv es 3

explosiv es 4

explosiv es 5

explosiv es 6

flamma ble gases

non flamma ble gases

toxic gases

flamma ble liquids

flamma ble solids

substan ces lible to spontan eous combus tion

substan ces emitting flamma

69 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

lightBarSirenInUse V2xFac\_LightBarSirenInUseType Indicates

Type

V2xFac\_RoadWorksContainerBasicPresence

V2XFAC\_DANGEROUSGOODSBASIC\_OXIDIZING\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_ORGANIC\_PEROXIDES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_TOXIC\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_INFECTIOUS\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_RADIOACTIVE\_MATERIAL 0x

V2XFAC\_DANGEROUSGOODSBASIC\_CORROSIVE\_SUBSTANCES 0x

V2XFAC\_DANGEROUSGOODSBASIC\_MISCELLANEOUS\_DANGEROUS

\_SUBSTANCES

Variati on

Elements

⌋ ()

--

**[SWS\_V2xFac\_00065]** ⌈

presence

Kind Structure

Name V2xFac\_RoadWorksContainerBasicType

roadworksSubCauseCo de uint8 AUTOSAR CP Release 4.3.1

ble gases upon contact with water

oxidizin g substan ces

organic peroxid es

toxic substan ces

infectiou s substan ces

radioact ive material

corrosiv e substan ces

miscella neous dangero us substan ces

Mark optional childs present

Information on the type of roadwork

or not

0d

0e

0f

10

11

12

0x 13

70 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements lightBarSirenInUse V2xFac\_LightBarSirenInUseType Indicates whether light-

Description RescueContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

within this structure shall be used according that document.

Elements presence V2xFac\_EmergencyContainerPresenceType

closedLanes V2xFac\_ClosedLanesType

Name V2xFac\_RoadWorksContainerBasicPresenceType

RoadWorksContainerBasic as defined in ETSI EN 302 637-2 V1.3.2. Values for data

elements within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_RoadWorksContainerBasicType

bit roadworksSubCauseCode 0x02 Bit 1: Optional child present

bit closedLanes 0x01 Bit 0 (LSB): Optional child present

Descriptio

Variation --

**[SWS\_V2xFac\_00195]** ⌈

**[SWS\_V2xFac\_00066]** ⌈

**[SWS\_V2xFac\_00067]** ⌈

Kind Structure

Kind Structure

Variation --

⌋ ()

Name V2xFac\_RescueContainerType

Name V2xFac\_EmergencyContainerType

Kind Bitfield

Derived from uint8

Elements

⌋ ()

n

⌋ ()

AUTOSAR CP Release 4.3.1

whether lightbar or a siren is in use

Information about the opening/closu re status of the lanes ahead

bar or a siren is in use

Mark optional childs present or

not

71 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit incidentIndication 0x02 Bit 1: Optional child present

bit emergencyPriority 0x01 Bit 0 (LSB): Optional child present

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

emergencyPriority V2xFac\_EmergencyPriorityType

Description EmergencyContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

Description BitString DE\_EmergencyPriority as defined in ETSI TS 102 894-2

Kind Name Mask Description

Name V2xFac\_EmergencyContainerPresenceType

Description Presence flags for V2xFac\_EmergencyContainerType

bit requestForRightOfWay 0x02 Bit 1: request for right of way

bit requestForFreeCrossingAtATrafficLight 0x01 Bit 0 (LSB): request for free

incidentIndication V2xFac\_CauseCodeType

Variation --

**[SWS\_V2xFac\_00196]** ⌈

**[SWS\_V2xFac\_00197]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00068]** ⌈

Name V2xFac\_SafetyCarContainerType

Derived from uint8

Elements

⌋ ()

Kind Bitfield

from uint8

Name V2xFac\_EmergencyPriorityType

⌋ ()

Derived

Elements

⌋ ()

AUTOSAR CP Release 4.3.1

is in use

Indicates whether light-bar or a siren

Describes the event type of the emergency or safety mission

Right of way indicator of the

vehicle

crossing at a traffic light

presence V2xFac\_SafetyCarContainerPresenceType Mark optional childs

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

incidentIndication V2xFac\_CauseCodeType

trafficRule V2xFac\_TrafficRuleType

speedLimit uint8

Name V2xFac\_SafetyCarContainerPresenceType

Description Presence flags for V2xFac\_SafetyCarContainerType

8.7.3.4 **DENM specific Implementation DataTypes**

Name V2xFac\_DenmMessageRootType

72 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements itsPduHeader V2xFac\_ItsPduHeaderType Structure of the

Description SafetyCarContainer as defined in ETSI EN 302 637-2 V1.3.2. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

bit incidentIndication 0x04 Bit 2: Optional child present

bit trafficRule 0x02 Bit 1: Optional child present

bit speedLimit 0x01 Bit 0 (LSB): Optional child present

Kind Structure

Elements

Variation --

**[SWS\_V2xFac\_00198]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00069]** ⌈

Kind Structure

Derived from uint8

Elements

⌋ ()

⌋ ()

AUTOSAR CP Release 4.3.1

in use

type of the

mission

car

car

present or not

Indicates whether light-bar or a siren is

Describes the event

emergency or safety

Indicates whether vehicles are allowed to overtake a safety

Indicates whether a speed limit is applied to vehicles following the safety

ItsPduHeader

DENM

denm V2xFac\_DenMsgType Structure of the DEN data

transactionId uint32 TransactionId for received

presence V2xFac\_DenMsgPresenceType Mark optional childs

management V2xFac\_ManagementContainerType management container

situation V2xFac\_SituationContainerType situation container

location V2xFac\_LocationContainerType location container

alacarte V2xFac\_AlacarteContainerType alacarte container

DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements within this structure shall be used according that

Description DENM root message as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements within this structure shall be used according that document.

Variation --

**[SWS\_V2xFac\_00070]** ⌈

Kind Structure

Name V2xFac\_DenMsgType

document.

Name V2xFac\_DenMsgPresenceType

Description Presence flags for V2xFac\_DenMsgType

Name V2xFac\_ManagementContainerType

**[SWS\_V2xFac\_00199]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00071]** ⌈

Derived from uint8

⌋ ()

Elements

Description

Elements

⌋ ()

⌋ ()

Variation --

73 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

bit situation 0x04 Bit 2: Optional child present

bit location 0x02 Bit 1: Optional child present

bit alacarte 0x01 Bit 0 (LSB): Optional child present

Kind Name Mask Description

AUTOSAR CP Release 4.3.1

present or not

V2xFac\_ManagementContainerPresenceTyp

actionId V2xFac\_ActionIdType Action

e

termination V2xFac\_TerminationType

eventPosition V2xFac\_ReferencePositionType

relevanceDistance V2xFac\_RelevanceDistanceType

detectionTime uint64

referenceTime uint64

relevanceTrafficDirectio

validityDuration uint32

n

74 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xFac\_RelevanceTrafficDirectionType

transmissionInterval uint16 Time interval

Kind Structure

presence

Elements

AUTOSAR CP Release 4.3.1

Mark optional

childs present or

identifier

Time at which the event is detected

Refers to the time at which a new DENM, an update DENM or a cancellation DENM is generated

Indicates if the type of generated DENM is a cancellation DENM or a negation DENM.

Geographical position of the detected

The distance in which event

information is relevant for the receiving

estimation of how long the event may persist

event

ITS-S

Traffic direction that is relevant to information indicated in a message

not

75 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description Enumeration of DE\_RelevanceDistance as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_50\_M 0x00 less than 50 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_100\_M 0x01 less than 100 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_200\_M 0x02 less than 200 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_500\_M 0x03 less than 500 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_1000\_M 0x04 less than 1000 m

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_5\_KM 0x05 less than 5 km

V2XFAC\_RELEVANCEDISTANCE\_LESS\_THAN\_10\_KM 0x06 less than 10 km

stationType uint8

ManagementContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

V2XFAC\_TERMINATION\_ISCANCELLATION 0x00 Cancellation

V2XFAC\_TERMINATION\_ISNEGATION 0x01 --

elements within this structure shall be used according that document.

Description Enumeration of Termination as defined in ETSI EN 302 637-3 V1.2.2.

Descriptio

Variation --

**[SWS\_V2xFac\_00240]** ⌈

Kind Type

Derived from uint8

Variation --

Kind Type

Derived from uint8

**[SWS\_V2xFac\_00200]** ⌈

Name V2xFac\_RelevanceDistanceType

Name V2xFac\_TerminationType

n

⌋ ()

Range

⌋ ()

Range

AUTOSAR CP Release 4.3.1

between two consecutive message transmission

Station type information of the originating ITS-S

s

V2XFAC\_RELEVANCEDISTANCE\_OVER\_10\_KM 0x07 over 10 km

Enumeration of DE\_RelevanceTrafficDirection as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_RELEVANCETRAFFICDIRECTION\_ALL\_TRAFFIC\_DIRE

V2XFAC\_RELEVANCETRAFFICDIRECTION\_UPSTREAM\_TRAFFI

V2XFAC\_RELEVANCETRAFFICDIRECTION\_DOWNSTREAM\_TR

V2XFAC\_RELEVANCETRAFFICDIRECTION\_OPPOSITE\_TRAFFI

Kind Name Mask Description

bit termination 0x08 Bit 3: Optional child present

bit relevanceDistance 0x04 Bit 2: Optional child present

bit relevanceTrafficDirection 0x02 Bit 1: Optional child present

bit transmissionInterval 0x01 Bit 0 (LSB): Optional child present

Variation --

Kind Type

from uint8

Derived

Descriptio

Range

⌋ ()

Variation --

n

**[SWS\_V2xFac\_00201]** ⌈

CTIONS

C

C

**[SWS\_V2xFac\_00202]** ⌈

**[SWS\_V2xFac\_00073]** ⌈

Kind Structure

Name V2xFac\_SituationContainerType

Kind Bitfield

Derived from uint8

Elements

⌋ ()

Name V2xFac\_ManagementContainerPresenceType

Description Presence flags for V2xFac\_ManagementContainerType

AFFIC

Name V2xFac\_RelevanceTrafficDirectionType

⌋ ()

76 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

0x0 0

0x0 1

0x0 2

0x0 3

all traffic directions

upstream traffic

downstrea m traffic

opposite traffic

presence V2xFac\_SituationContainerPresenceType Mark optional childs

eventType V2xFac\_CauseCodeType Encoded value of a

linkedCause V2xFac\_CauseCodeType Encoded value of a

eventHistory V2xFac\_EventHistoryType EventHistory

Description SituationContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

Array of V2xFac\_EventPointType --

Size 23

Description DF\_EventHistory as defined in ETSI TS 102 894-2 V1.2.1.

bit linkedCause 0x02 Bit 1: Optional child present

bit eventHistory 0x01 Bit 0 (LSB): Optional child present

count uint8 Number of valid elements within array.

77 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements

Variation --

**[SWS\_V2xFac\_00203]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00075]** ⌈

Kind Structure

Name V2xFac\_EventHistoryType

values

**[SWS\_V2xFac\_00076]** ⌈

Name V2xFac\_EventPointType

Derived from uint8

⌋ ()

Elements

Elements

⌋ ()

Variation --

⌋ ()

informationQuality uint8

Name V2xFac\_SituationContainerPresenceType

Description Presence flags for V2xFac\_SituationContainerType

AUTOSAR CP Release 4.3.1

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

> Mark optional childs present

> Moving speed of a detected

The heading direction of the

or not

event

event

paths

presence V2xFac\_EventPointPresenceType Mark optional childs

eventPosition V2xFac\_DeltaReferencePositionType Offset position of a

Description DF\_EventPoint as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements

within this structure shall be used according that document.

Kind Name Mask Description

presence V2xFac\_LocationContainerPresenceType

bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child present

78 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

traces V2xFac\_TracesType One or more

Kind Structure

eventDeltaTime uint16

informationQuality uint8

Name V2xFac\_EventPointPresenceType

Description Presence flags for V2xFac\_EventPointType

eventSpeed V2xFac\_SpeedType

eventPositionHeading V2xFac\_HeadingType

Elements

Variation --

**[SWS\_V2xFac\_00204]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00077]** ⌈

Kind Structure

Name V2xFac\_LocationContainerType

Derived from uint8

Elements

Elements

⌋ ()

⌋ ()

roadType V2xFac\_RoadTypeType Type of a road

Description LocationContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

Enumeration of DE\_RoadType as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_ROADTYPE\_URBAN\_NOSTRUCTURALSEPARATIONTOOP

V2XFAC\_ROADTYPE\_URBAN\_WITHSTRUCTURALSEPARATIONTOO

V2XFAC\_ROADTYPE\_NONURBAN\_NOSTRUCTURALSEPARATIONT

V2XFAC\_ROADTYPE\_ONURBAN\_WITHSTRUCTURALSEPARATIONT

within this structure shall be used according that document.

Variation --

Kind Type

Derived from uint8

Descripti on

Range

**[SWS\_V2xFac\_00241]** ⌈

Name V2xFac\_RoadTypeType

POSITELANES

PPOSITELANES

OOPPOSITELANES

OOPPOSITELANES

⌋ ()

79 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

segment.

0x0 0

0x0 1

0x0 2

0x0 3

Urban road without structur al separati on to opposit e lanes.

Urban road with structur al separati on to opposit e lanes.

Nonurban road without structur al separati on to opposit e lanes.

Nonurban road with structur al separati

80 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

impactReduction V2xFac\_ImpactReductionContainerType --

presence V2xFac\_AlacarteContainerPresenceType

count uint8 Number of valid elements within array.

Array of V2xFac\_PathHistoryType --

Size 7

Description DF\_Traces as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 7.

Kind Name Mask Description

bit eventSpeed 0x04 Bit 2: Optional child present

bit eventPositionHeading 0x02 Bit 1: Optional child present

bit roadType 0x01 Bit 0 (LSB): Optional child present

Variatio n

Elements

⌋ ()

Variation --

⌋ ()

--

**[SWS\_V2xFac\_00205]** ⌈

Kind Structure

Name V2xFac\_TracesType

values

**[SWS\_V2xFac\_00206]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00078]** ⌈

Kind Structure

Name V2xFac\_AlacarteContainerType

lanePosition sint8

Derived from uint8

Elements

⌋ ()

Elements

Name V2xFac\_LocationContainerPresenceType

Description Presence flags for V2xFac\_LocationContainerType

AUTOSAR CP Release 4.3.1

on to opposit e lanes.

Mark optional childs present or

The lane position of the event position

not

81 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

externalTemperature sint8

Variation --

Kind Type

from uint8

Derived

Descriptio

Range

Variation --

n

**[SWS\_V2xFac\_00207]** ⌈

UTION

Name V2xFac\_PositioningSolutionTypeType

⌋ ()

roadWorks V2xFac\_RoadWorksContainerExtendedType --

stationaryVehicle V2xFac\_StationaryVehicleContainerType --

Description AlacarteContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data elements

Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_POSITIONINGSOLUTIONTYPE\_NO\_POSITIONING\_SOL

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSS 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSS 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_SGNSSPLUSDR 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DGNSSPLUSDR 0x0

V2XFAC\_POSITIONINGSOLUTIONTYPE\_DR 0x0

positioningSolution V2xFac\_PositioningSolutionTypeType

within this structure shall be used according that document.

AUTOSAR CP Release 4.3.1

Indicates the ambient temperature at the event position

Indicates the positioning technology being used to estimate a geographical

position

0x0 0

1

2

3

4

5

No GNSS

Global Navigatio n Satellite System

Differenti al GNSS

GNSS and dead reckoning

Differenti al GNSS and dead reckoning

dead reckoning

⌋ ()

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

heightLonCarrRight uint8

posLonCarrLeft uint8

posLonCarrRight uint8

Kind Name Mask Description

bit lanePosition 0x20 Bit 5: Optional child present

bit impactReduction 0x10 Bit 4: Optional child present

bit externalTemperature 0x08 Bit 3: Optional child present

bit roadWorks 0x04 Bit 2: Optional child present

bit positioningSolution 0x02 Bit 1: Optional child present

bit stationaryVehicle 0x01 Bit 0 (LSB): Optional child present

82 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Height of left longitudinal carrier of the vehicle from base to top

Height of right longitudinal carrier of the vehicle from base to top

Distance from the centre of vehicle front bumper to the front of the left longitudinal carrier of vehicle

Distance from the centre of vehicle front bumper to the front of the right longitudinal

83 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

e

V2xFac\_RequestResponseIndicationTyp

positionOfOccupants V2xFac\_PositionOfOccupantsType

positionOfPillars V2xFac\_PositionOfPillarsType

posCentMass uint8

wheelBaseVehicle uint8

turningRadius uint8

posFrontAx uint8

vehicleMass uint16

requestResponseIndicatio

n

AUTOSAR CP Release 4.3.1

carrier of vehicle

pillar

Indicates the perpendicular inter-distance of neighbouring

Indicates the perpendicular distance from the centre of mass of an empty load vehicle

Perpendicular distance between front and rear axle of the wheel base of vehicle

The smallest circular turn (i.e. U-turn) that the vehicle is capable of making

Perpendicular distance between the vehicle front line of the bounding box and the

wheel axle in 10 centimetres

impactReductio n is generated

Mass of an empty loaded vehicle in multiple of 100

front

the

kg

This DE includes whether an ITS message is

indicates whether a in vehicle seat is occupied at the moment when

84 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

ImpactReductionContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

elements within this structure shall be used according that document.

count uint8 Number of valid elements within array.

Description DF\_PositionOfPillars as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be

Kind Name Mask Description

bit row1LeftOccupied 0x80000 Bit 19: row 1 left occupied

bit row1RightOccupied 0x40000 Bit 18: row 1 right occupied

bit row1MidOccupied 0x20000 Bit 17: row 1 mid occupied

bit row1NotDetectable 0x10000 Bit 16: row 1 not detectable

bit row1NotPresent 0x8000 Bit 15: row 1 not present

bit row2LeftOccupied 0x4000 Bit 14: row 2 left occupied

bit row2RightOccupied 0x2000 Bit 13: row 2 right occupied

bit row2MidOccupied 0x1000 Bit 12: row 2 mid occupied

Array of uint8 --

Size 3

Descriptio

Elements

Variation --

⌋ ()

Variation --

**[SWS\_V2xFac\_00209]** ⌈

values

3.

**[SWS\_V2xFac\_00210]** ⌈

Kind Bitfield

Derived from uint32

Elements

Name V2xFac\_PositionOfOccupantsType

Kind Structure

Name V2xFac\_PositionOfPillarsType

n

⌋ ()

AUTOSAR CP Release 4.3.1

transmitted as request from ITS-S or a response transmitted from ITS-S after receiving request from other ITS-Ss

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

Description Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2

V2XFAC\_REQUESTRESPONSEINDICATION\_REQUEST 0x00 Request

V2XFAC\_REQUESTRESPONSEINDICATION\_RESPONSE 0x01 Response

V2xFac\_RoadWorksContainerExtendedPresenc

Mark optional childs present

or not

Indicates whether lightbar or a siren

⌋ ()

**[SWS\_V2xFac\_00242]** ⌈

V1.2.1.

Kind Type

from uint8

Derived

Range

⌋ ()

Variation --

**[SWS\_V2xFac\_00080]** ⌈

presence

Kind Structure

Elements

Name V2xFac\_RequestResponseIndicationType

Name V2xFac\_RoadWorksContainerExtendedType

eType

lightBarSirenInUse V2xFac\_LightBarSirenInUseType

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

85 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

86 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

elements within this structure shall be used according that document.

RoadWorksContainerExtended as defined in ETSI EN 302 637-3 V1.2.2. Values for data

recommendedPath V2xFac\_ItineraryPathType --

mit V2xFac\_DeltaReferencePositionType --

closedLanes V2xFac\_ClosedLanesType

restriction V2xFac\_RestrictedTypesType

incidentIndication V2xFac\_CauseCodeType

trafficFlowRule V2xFac\_TrafficRuleType

referenceDenms V2xFac\_ReferenceDenmsType

speedLimit uint8

startingPointSpeedLi

Descriptio

Variation --

**[SWS\_V2xFac\_00211]** ⌈

n

⌋ ()

AUTOSAR CP Release 4.3.1

is in use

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

Indicates a sequence of actionIDs for different DENMs that describe the same event

87 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2XFAC\_TRAFFICRULE\_PASS\_TO\_LEFT 0x03 Vehicles should

Name V2xFac\_RestrictedTypesType

count uint8 Number of valid elements within array

Description DF\_RestrictedTypes as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be

count uint8 Number of valid elements within

Array of V2xFac\_ReferencePositionType --

Size 40

Description Enumeration of DE\_TrafficRule as defined in ETSI TS 102 894-2 V1.2.1.

V2XFAC\_TRAFFICRULE\_NO\_PASSING 0x00

V2XFAC\_TRAFFICRULE\_NO\_PASSING\_FOR\_TRUCKS 0x01

V2XFAC\_TRAFFICRULE\_PASS\_TO\_RIGHT 0x02

Description DF\_ItineraryPath as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 40.

array.

Array of uint8 --

Size 3

Kind Structure

values

3.

**[SWS\_V2xFac\_00212]** ⌈

Kind Structure

Name V2xFac\_ItineraryPathType

values

**[SWS\_V2xFac\_00213]** ⌈

Name V2xFac\_TrafficRuleType

Elements

Variation --

⌋ ()

Elements

Variation --

Kind Type

from uint8

Derived

Range

⌋ ()

AUTOSAR CP Release 4.3.1

Overtaking is prohibited for all

Overtaking is prohibited for

Vehicles should pass to the right

pass to the left lane

vehicles

trucks

lane

count uint8 Number of valid elements within array.

Description ReferenceDenms as defined in ETSI EN 302 637-3 V1.2.2. Size of the Array shall be 8.

Array of V2xFac\_ActionIdType --

Size 8

Kind Name Mask Description

Description Presence flags for V2xFac\_RoadWorksContainerExtendedType

ype

bit lightBarSirenInUse 0x100 Bit 8: Optional child present

bit closedLanes 0x80 Bit 7: Optional child present

bit restriction 0x40 Bit 6: Optional child present

bit speedLimit 0x20 Bit 5: Optional child present

bit incidentIndication 0x10 Bit 4: Optional child present

bit recommendedPath 0x08 Bit 3: Optional child present

bit startingPointSpeedLimit 0x04 Bit 2: Optional child present

bit trafficFlowRule 0x02 Bit 1: Optional child present

bit referenceDenms 0x01 Bit 0 (LSB): Optional child present

V2xFac\_StationaryVehicleContainerPresenceT

Mark optional

Name V2xFac\_RoadWorksContainerExtendedPresenceType

88 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

**[SWS\_V2xFac\_00214]** ⌈

values

**[SWS\_V2xFac\_00215]** ⌈

Kind Bitfield

Derived from uint16

Elements

⌋ ()

**[SWS\_V2xFac\_00081]** ⌈

Kind Structure

Elements presence

Name V2xFac\_StationaryVehicleContainerType

Kind Structure

Name V2xFac\_ReferenceDenmsType

⌋ ()

Elements

Variation --

⌋ ()

89 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Enumeration of DE\_StationarySince as defined in ETSI TS 102 894-2 V1.2.1.

StationaryVehicleContainer as defined in ETSI EN 302 637-3 V1.2.2. Values for data

elements within this structure shall be used according that document.

stationarySince V2xFac\_StationarySinceType

stationaryCause V2xFac\_CauseCodeType

ds V2xFac\_DangerousGoodsExtendedType

vehicleIdentification V2xFac\_VehicleIdentificationType

energyStorageType V2xFac\_EnergyStorageType

carryingDangerousGoo

Descriptio

Variation --

Kind Type

from uint8

Derived

Descriptio

n

**[SWS\_V2xFac\_00216]** ⌈

Name V2xFac\_StationarySinceType

n

⌋ ()

numberOfOccupants uint8

AUTOSAR CP Release 4.3.1

childs present or

Duration in minutes of a vehicle being stationary

Additional information to describe causes of the stationary vehicle

In case the stationary vehicle is carrying dangerous goods

Number of occupants in a vehicle

Provides information related to the

identificatio n of a vehicle

Type of energy being used and stored

not

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_1\_MINUTE 0x0

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_2\_MINUTES 0x0

V2XFAC\_STATIONARYSINCE\_LESS\_THAN\_15\_MINUTES 0x0

V2XFAC\_STATIONARYSINCE\_EQUAL\_OR\_GREATER\_15\_MINUTE

Kind Name Mask Description

bit diesel 0x04 Bit 2: diesel

Description BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2 V1.2.1.

Name V2xFac\_StationaryVehicleContainerPresenceType

bit gasoline 0x02 Bit 1: gasoline

bit ammonia 0x01 Bit 0 (LSB): ammonia

bit hydrogenStorage 0x40 Bit 6: hydrogen storage

bit liquidPropaneGas 0x10 Bit 4: liquid propane gas

bit electricEnergyStorage 0x20 Bit 5: electric energy storage

bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

90 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Range

S

**[SWS\_V2xFac\_00217]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00218]** ⌈

Kind Bitfield

Derived from uint8

Derived from uint8

Elements

⌋ ()

Name V2xFac\_EnergyStorageType

Variation --

⌋ ()

AUTOSAR CP Release 4.3.1

0

1

2

0x0 3

less than 1 minute

less than 2 minute s

less than 15 minute s

equal or greater 15 minute s

91 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

limitedQuantity boolean whether the

Kind Name Mask Description

Description Presence flags for V2xFac\_StationaryVehicleContainerType

pe

bit stationarySince 0x20 Bit 5: Optional child present

bit stationaryCause 0x10 Bit 4: Optional child present

bit carryingDangerousGoods 0x08 Bit 3: Optional child present

bit numberOfOccupants 0x04 Bit 2: Optional child present

bit vehicleIdentification 0x02 Bit 1: Optional child present

bit energyStorageType 0x01 Bit 0 (LSB): Optional child present

V2xFac\_DangerousGoodsExtendedPresenceTy

V2xFac\_DangerousGoodsBasicType

Elements

⌋ ()

**[SWS\_V2xFac\_00236]** ⌈

presence

e

dangerousGoodsTyp

unNumber uint16

elevatedTemperature boolean

tunnelsRestricted boolean

Kind Structure

Elements

Name V2xFac\_DangerousGoodsExtendedType

AUTOSAR CP Release 4.3.1

Mark optional childs present or

not

Type of dangerous goods

4-digit number that identifies the substance of

the

dangerous goods

Whether the carried dangerous goods are transported at high temperature

whether the heavy vehicle carrying dangerous goods is restricted to enter tunnels

carried

V2xFac\_EmergencyActionCodeType

DF\_DangerousGoodsExtended as defined in ETSI TS 102 894-2 V1.2.1. Values for

data elements within this structure shall be used according that document.

count uint8 Number of valid elements within array.

Description emergencyActionCode as defined in DangerousGoodsExtended in ETSI TS 102 894-2

92 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

emergencyActionCod

phoneNumber V2xFac\_PhoneNumberType

companyName V2xFac\_CompanyNameType

Array of uint8 --

Size 24

V1.2.1. Size of the Array shall be 24.

e

Descriptio

Elements

Variation --

⌋ ()

Variation --

**[SWS\_V2xFac\_00219]** ⌈

values

**[SWS\_V2xFac\_00220]** ⌈

Kind Structure

Name V2xFac\_PhoneNumberType

Kind Structure

Name V2xFac\_EmergencyActionCodeType

n

⌋ ()

AUTOSAR CP Release 4.3.1

dangerous goods are packed with limited quantity

Physical signage placard at the vehicle

Contact phone number of assistance service in case of incident or accident

Name of company that

manages the transportatio n of the dangerous goods

count uint8 Number of valid elements within array.

Description phoneNumber as defined in DangerousGoodsExtended in ETSI TS 102 894-2 V1.2.1.

count uint8 Number of valid elements within array.

Description companyName as defined in DangerousGoodsExtended in ETSI TS 102 894-2 V1.2.1.

Kind Name Mask Description

Description Presence flags for V2xFac\_DangerousGoodsExtendedType

bit emergencyActionCode 0x04 Bit 2: Optional child present

bit phoneNumber 0x02 Bit 1: Optional child present

bit companyName 0x01 Bit 0 (LSB): Optional child present

presence V2xFac\_VehicleIdentificationPresenceType Mark optional childs

wmiNumber V2xFac\_WmiNumberType World Manufacturer

present or not

Array of uint8 --

Size 24

Array of uint8 --

Size 24

93 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Elements

Variation --

⌋ ()

Elements

Variation --

⌋ ()

values

**[SWS\_V2xFac\_00221]** ⌈

values

**[SWS\_V2xFac\_00222]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00230]** ⌈

Kind Structure

Name V2xFac\_VehicleIdentificationType

Derived from uint8

Elements

⌋ ()

Elements

Kind Structure

Name V2xFac\_CompanyNameType

Size of the Array shall be 24.

Size of the Array shall be 24.

Name V2xFac\_DangerousGoodsExtendedPresenceType

vds V2xFac\_VdsType Vehicle Descriptor

Description DF\_VehicleIdentification as defined in ETSI TS 102 894-2 V1.2.1. Values for data elements within this structure shall be used according that document.

Kind Name Mask Description

Description Presence flags for V2xFac\_VehicleIdentificationType

Array of uint8 --

Size 3

Array of uint8 --

Size 6

bit wmiNumber 0x02 Bit 1: Optional child present

count uint8 Number of valid elements within array.

Description DE\_WMInumber as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 3.

bit vds 0x01 Bit 0 (LSB): Optional child present

Variation --

**[SWS\_V2xFac\_00223]** ⌈

Kind Bitfield

**[SWS\_V2xFac\_00243]** ⌈

Kind Structure

Name V2xFac\_WmiNumberType

values

**[SWS\_V2xFac\_00244]** ⌈

Kind Structure

Name V2xFac\_VdsType

values

Derived from uint8

Name V2xFac\_VehicleIdentificationPresenceType

⌋ ()

Elements

Elements

Variation --

⌋ ()

Elements

⌋ ()

94 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Description DE\_VDS as defined in ETSI TS 102 894-2 V1.2.1. Size of the Array shall be 6.

count uint8 Number of valid elements within array.

AUTOSAR CP Release 4.3.1

Identifier (WMI)

Section (VDS)

95 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Variation --

<span id="page-94-0"></span>**8.7.4 Ports**

**[SWS\_V2xFac\_00102]** ⌈

Variation --

**[SWS\_V2xFac\_00104]** ⌈

Variation --

**[SWS\_V2xFac\_00233]** ⌈

Variation --

**[SWS\_V2xFac\_00105]** ⌈

Name V2xFac\_Vdp

Name V2xFac\_DenBs

8.7.4.1 **V2xFac\_V2xFac\_DenBs**

Kind ProvidedPort Interface V2xFacDenBs

Kind ProvidedPort Interface V2xApplRxIndicationCam

Description Service port for DEN specific service requests

8.7.4.2 **V2xFac\_V2xFac\_V2xApplRxIndication\_CAM**

Description Port for delivering received CAMs to application layer

8.7.4.3 **V2xFac\_V2xFac\_V2xApplRxIndication\_DENM**

Description Port for delivering received DENMs to application layer

Kind ProvidedPort Interface V2xApplRxIndicationDenm

Name V2xFac\_V2xApplRxIndication\_CAM

Name V2xFac\_V2xApplRxIndication\_DENM

8.7.4.4 **V2xFac\_V2xFac\_Vdp**

⌋ ()

⌋ ()

⌋ ()

⌋ ()

96 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

Kind RequiredPort Interface V2xFacVdp

Description Port for retrieving data from VDP application

Variation --

⌋ ()

<span id="page-96-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-96-2"></span>**9.2 CAM Reception**

«module» V2xBtp

<span id="page-96-1"></span>**9.1 CAM Generation and Transmission**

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

97 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 9.2 CAM Reception**

AUTOSAR CP Release 4.3.1

«module» V2xBtp

<span id="page-97-0"></span>**9.3 DENM Generation and Transmission**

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

98 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 9.3 DENM Generation and Transmission**

AUTOSAR CP Release 4.3.1

«module» V2xBtp

V2xFac\_V2xApplRxIndication\_CAM(V2xDenmMessageRootType DenmData)

99 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

**Figure 9.4 DENM Reception**

<span id="page-98-0"></span>**9.4 DENM Reception**

V2xFac\_RxIndication(uint32, const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xBtp

«module» V2xFac

AUTOSAR CP Release 4.3.1

V2X Application SW-C

<span id="page-99-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

<span id="page-99-2"></span>meanings of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-23-0)

V2xFac.

**10.1.1 Variants**

**10.1.2 V2xFac**

*Included Containers* 

<span id="page-99-4"></span>**10.1.3 V2xFacGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

<span id="page-99-3"></span>COMPILE ⌋ (SRS\_BSW\_00345)

*Module Name V2xFac*

*Post-Build Variant Support* false

*SWS Item* **ECUC\_V2xFac\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_V2xFac\_00002 :** 

*SWS Item* **ECUC\_V2xFac\_00006 :** 

*Name* V2xFacCaBsMainFunctionPeriod

*Description* This parameter defines the schedule period of

*Container Name* V2xFacGeneral

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*Module Description* Configuration of the V2xFac module.

*Container Name Multiplicity Scope / Dependency* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-99-1"></span>Chapter 10.2 specifies additionally published information of the module V2xFac.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_V2xFac\_00238]** ⌈ The V2xFsc module only supports VARIANT-PRE-

100 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

V2xFacGeneral 1 This container contains the general configuration parameters

*Description* This container contains the general configuration parameters of the

V2xFac\_CaBs\_MainFunction.Unit: [s]

Vehicle-2-X Basic Transport.

of the Vehicle-2-X Basic Transport.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the schedule period of

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* V2XFAC\_ST\_BUS --

*Scope / Dependency* scope: local

*Parent Container* V2xFacGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_V2xFac\_00004 :**  *Name* V2xFacDevErrorDetect

*Type* EcucBooleanParamDef

OFF.

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_V2xFac\_00007 :**  *Name* V2xFacStationType *Parent Container* V2xFacGeneral

*Type* EcucEnumerationParamDef

*Range* ]0 .. INF[ *Default value* 0.1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* V2xFacGeneral

*SWS Item* **ECUC\_V2xFac\_00005 :** 

*Name* V2xFacDenBsMainFunctionPeriod

*Link time* -- *Post-build time* --

V2xFac\_DenBs\_MainFunction.Unit: [s]

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

RoadSideUnit (15) not supported by AUTOSAR.

V2XFAC\_ST\_CYCLIST -- V2XFAC\_ST\_HEAVYTRUCK -- V2XFAC\_ST\_LIGHTTRUCK -- V2XFAC\_ST\_MOPED -- V2XFAC\_ST\_MOTORCYCLE -- V2XFAC\_ST\_PASSENGERCAR -- V2XFAC\_ST\_PEDESTRIAN -- V2XFAC\_ST\_SPECIALVEHICLES -- V2XFAC\_ST\_TRAILER -- V2XFAC\_ST\_TRAM --

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

101 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

*Description* This configuration value defines the station type information of the originating ITS-S,

V2XFAC\_ST\_UNKNOWN --

*Link time* -- *Post-build time* --

> true: enabled (ON) false: disabled (OFF)

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Enable/disables the API for reading the version information of the V2xFac

*Default value* V2XFAC\_ST\_UNKNOWN

scope: local

*SWS Item* **ECUC\_V2xFac\_00003 :**  *Name* V2xFacVersionInfoApi *Parent Container* V2xFacGeneral

*Type* EcucBooleanParamDef

Module.

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

102 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -

<span id="page-102-0"></span>**11 Not applicable requirements**

103 of 103 Document ID 795: AUTOSAR\_SWS\_V2XFacilities - AUTOSAR confidential -