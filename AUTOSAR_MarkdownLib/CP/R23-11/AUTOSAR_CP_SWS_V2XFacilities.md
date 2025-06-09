• Removal of Tx confirmation and

• Removal of Verification on Demand

• New architectitecture with V2x DM

• Corrections of typos in chap. 8

• Service API bugs corrections

• Added support for C2CCC BSP 1.3

• Changed Document Status from Final to

transaction ID

• Editorial Changes

• Editorial Changes

• Editorial Changes

• Added IVIM support

• Added SPATEM support

• Added MAPEM support

• Editorial Changes

5

1 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

definitions

published

**Document Title** Specification of Vehicle-2-X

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

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 795

Facilities

**Document Change History**

4

2 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

• Initial Release

AUTOSAR Release Management

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-20-0) 21

4 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[7.1 Startup behavior](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 General Format Specification](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [5.3 V2x Vehicle Data Provider](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 AUTOSAR V2xDM](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 AUTOSAR V2xBtp](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 AUTOSAR V2xM](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . . 14 [3.2 Related specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Authorisation Tickets and Pseudonyms](#page-15-3) . . . . . . . . . . . . . . . . . . . 16

[1.1 Architectural overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Cooperative Awareness \(CA\)](#page-7-1) . . . . . . . . . . . . . . . . . . . 8 [1.2.1.1 CA basic service in the AUTOSAR architecture](#page-7-2) . . . . 8 [1.2.1.2 CA basic service functional architecture](#page-8-0) . . . . . . . . 9 [1.2.2 Decentralized Environmental Notification \(DEN\)](#page-8-1) . . . . . . . . 9 [1.2.2.1 DEN basic service in the AUTOSAR architecture](#page-8-2) . . . 9 [1.2.2.2 DEN basic service functional architecture](#page-8-3) . . . . . . . 9 [1.2.3 Vehicle Data Provider \(VDP\)](#page-9-0) . . . . . . . . . . . . . . . . . . . 10 [1.2.4 Local Dynamic Map \(LDM\)](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [1.2.5 Infrastructure to Vehicle Information \(IVI\)](#page-9-2) . . . . . . . . . . . . 10 [1.2.5.1 IVI service in the AUTOSAR architecture](#page-9-3) . . . . . . . . 10 [1.2.5.2 IVI service functional architecture](#page-10-0) . . . . . . . . . . . . 11 [1.2.6 Road and Lane Topology \(RLT\) service](#page-10-1) . . . . . . . . . . . . . 11 [1.2.6.1 RLT service in the AUTOSAR architecture](#page-10-2) . . . . . . . 11 [1.2.6.2 RLT service functional architecture](#page-10-3) . . . . . . . . . . . 11 [1.2.7 Traffic Light Maneuver \(TLM\) service](#page-11-0) . . . . . . . . . . . . . . 12 [1.2.7.1 TLM service in the AUTOSAR architecture](#page-11-1) . . . . . . . 12 [1.2.7.2 TLM service functional architecture](#page-11-2) . . . . . . . . . . . 12

**Contents**

[7.3 CA Functional Specification](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 CA Initialization, Activation and Deactivation](#page-22-0) . . . . . . . . . . 23 [7.3.2 CAM Generation, Sending and Frequency Management](#page-22-1) . . . . 23 [7.3.3 CAM Generation Frequency Management for RSU ITS-Ss](#page-23-0) . . 24 [7.3.4 CAM Time Requirement](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.5 CAM Format Specification](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24 [7.3.6 Others](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 DEN Functional Specification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.1 DEN Initialization](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.2 DENM Transmission Management](#page-25-2) . . . . . . . . . . . . . . . . 26 [7.4.3 DENM Reception Management](#page-25-3) . . . . . . . . . . . . . . . . . . 26 [7.4.4 DENM Repetition](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.5 DENM Keep Alive Forwarding \(KAF\)](#page-26-0) . . . . . . . . . . . . . . . 27 [7.4.6 DENM Format Specification](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [7.5 Message Reception Functional Specification](#page-28-0) . . . . . . . . . . . . . . . . 29 [7.6 Path History](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7 Error Classification](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.1 Development Errors](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.7.2 Runtime Errors](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7.3 Transient Faults](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7.4 Production Errors](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7.5 Extended Production Errors](#page-29-3) . . . . . . . . . . . . . . . . . . . . 30 [7.8 Security Events](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[8 API specification](#page-30-0) 31

5 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[8.1 Imported types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2 Type definitions](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.1 V2xFac\\_RxParamsType](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . 31 [8.3 Function definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 V2xFac\\_Init](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 V2xFac\\_GetVersionInfo](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.3 V2xFac\\_V2xM\\_PreparePseudonymChange](#page-33-0) . . . . . . . . . . 34 [8.3.4 V2xFac\\_V2xM\\_CommitPseudonymChange](#page-33-1) . . . . . . . . . . . 34 [8.3.5 V2xFac\\_V2xM\\_AbortPseudonymChange](#page-34-0) . . . . . . . . . . . . 35 [8.3.6 V2xFac\\_V2xM\\_SetTGenCamDcc](#page-35-0) . . . . . . . . . . . . . . . . 36 [8.3.7 V2xFac\\_V2xM\\_SetCaBsOperation](#page-35-1) . . . . . . . . . . . . . . . . 36 [8.4 Callback notifications](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.1 V2xFac\\_RxIndication](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.5 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 V2xFac\\_CaBs\\_MainFunction](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [8.5.2 V2xFac\\_DenBs\\_MainFunction](#page-37-2) . . . . . . . . . . . . . . . . . . 38 [8.5.3 V2xFac\\_RxS\\_MainFunction](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [8.6 Expected interfaces](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.1 Mandatory interfaces](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.2 Optional interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.7 Service Interfaces](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[8.7.1 Sender-Receiver-Interfaces](#page-39-2) . . . . . . . . . . . . . . . . . . . . 40 [8.7.1.1 V2xFacVdp](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.7.2 Client-Server-Interfaces](#page-39-4) . . . . . . . . . . . . . . . . . . . . . . 40 [8.7.2.1 V2xFacDenBs](#page-39-5) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.7.3 Implementation Data Types](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [8.7.3.1 V2xFac specific Implementation DataTypes](#page-43-1) . . . . . . 44 [8.7.3.2 Common Implementation DataTypes](#page-44-0) . . . . . . . . . . 45 [8.7.3.3 DENM specific Implementation DataTypes](#page-51-0) . . . . . . . 52 [8.7.4 Ports](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.4.1 V2xFac\\_DenBs](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.4.2 V2xFac\\_Vdp](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . 68

[9 Sequence diagrams](#page-69-0) 70

[10 Configuration specification](#page-72-0) 73

[A Not applicable requirements](#page-80-0) 81

6 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[10.1 How to read this chapter](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.2 Containers and configuration parameters](#page-72-2) . . . . . . . . . . . . . . . . . . 73 [10.2.1 Variants](#page-72-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.2.2 V2xFac](#page-72-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.2.3 V2xFacGeneral](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [10.2.4 V2xFacConfig](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.5 V2xFacDmMsgConfig](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . 78 [10.3 Published Information](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80

[9.1 CAM Generation and Transmission](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70 [9.2 DENM Generation and Transmission](#page-70-0) . . . . . . . . . . . . . . . . . . . . 71 [9.3 Message Reception](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

<span id="page-6-0"></span>**1 Introduction and functional overview**

The V2xFac module is designed to be hardware independent.

tecture.

V2xFac and V2xDM.

<span id="page-6-1"></span>**1.1 Architectural overview**

architecture is shown in below.

tween V2X applications.

V2xDM module.

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Facilities (V2xFac). The Vehicle-2-X Facilities layer together with the Vehicle-2-X Basic Transport (V2xBtp), the Vehicle-2-X GeoNetworking (V2xGn), Vehicle-2-X Management (V2xM), Vehicle-2-X Data Manager (V2xDM) and the communication driver layer forms the V2X stack within the AUTOSAR archi-

The V2x Facilities layer of the ETSI architecture is split into the two AUTOSAR modules

The V2xFac module is dependent on services of V2X entities in the application layer

Positioning of the V2xFac module within the AUTOSAR BSW and the Layered Software

**Figure 1.1: AUTOSAR BSW software architecture - V2xFac scope**

The V2xFac module supports common message management for data exchange be-

It provides the basic services (BS) Cooperative Awareness (CA) and Decentralized Environmental Notification (DEN) for transmission. In reception, it analyses the header of the received messages and provides the payload of the supported messages to the

7 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

and on lower V2xBtp module, and provides services tot the V2xDM module.

The V2xFac module implements the basic services CA and DEN for transmission. For

Each type of message can be systematically discarded based on the configuration.

The CA basic service is a facilities layer entity that operates the CAM protocol.

The CA basic service generates and sends CAMs to other ITS-Ss or it receives CAMs from ITS-Ss and provides their payload to the V2xDM module (see [\[1\]](#page-13-2) chapter 4).

The CA basic service uses the services provided by the protocol entities of the lower

Upon receiving a CAM, the CA basic service makes the content of the CAM available

Selected sets of data of the received CAMs are given to the upper Application layer by

It may interface with the AUTOSAR application layer in order to collect relevant infor-

8 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the V2xDM module via the standardized AUTOSAR service interface.

mation for CAM generation (Vehicle Data Provider - VDP).

By default, CAM, DENM, IVIM, SPATEM and MAPEM messages can be received and their ITS header inspected before being provided to the V2xDM for disassembling. Alternatively, by configuration based on BTP port and ITS AID, other messages can be

reception, the header analysis is supported for the following services:

Messages are provided to the V2XDM based on configuration.

provided to the V2xDM module instead of being discarded.

<span id="page-7-2"></span>**1.2.1.1 CA basic service in the AUTOSAR architecture**

It provides two services: sending and receiving of CAMs.

layers of the V2X stack to disseminate the CAM.

to the V2xDM module.

<span id="page-7-1"></span>**1.2.1 Cooperative Awareness (CA)**

<span id="page-7-0"></span>**1.2 Functional overview**

• CA

• DEN

• IVI

• RLT

• TLM.

<span id="page-8-0"></span>**1.2.1.2 CA basic service functional architecture**

the following sub-functions

• Decode CAM headers

For details see [\[1\]](#page-13-2) chapter 5.2.

module.(refer to [\[3\]](#page-13-4) chapter 4.2)

chapter 5 and 6).

Applications.

sub-functions

• Encode DEN

• Decode DEN header

• Keep-Alive forwarding

• DEN transmission management

• DEN reception management

• CAM transmission management

<span id="page-8-1"></span>**1.2.2 Decentralized Environmental Notification (DEN)**

<span id="page-8-3"></span>**1.2.2.2 DEN basic service functional architecture**

<span id="page-8-2"></span>**1.2.2.1 DEN basic service in the AUTOSAR architecture**

• CAM reception management

• Encode CAM

"The CA basic service is part of the Application Support domain of the Facilities Layer according to ETSI TS 102 894-1 [\[2\]](#page-13-3) shows the functional block diagram with the func-

For sending and receiving CAMs, the CA basic service part of the V2xFac shall provide

The DEN basic service is a facilities layer entity that operates the DENM protocol. It provides services to entities at the AUTOSAR application layer and to the V2xDM

The DEN basic service generates and sends DENMs to other ITS-Ss or it receives DENMs from other ITS-Ss and provides their payload to the V2xDM module (see [\[3\]](#page-13-4)

Upon receiving a DENM, the DEN basic service checks the headerof the DENM before providing it to the V2xDM module which makes selected content available to the V2X

For sending and receiving DENMs, the DEN basic service shall provide the following

9 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

tional blocks of the CA basic service and interfaces to other facilities and layers."

For Details see [\[3\]](#page-13-4) chapter 5.3. Position and Time management (POTI)

and time information.

mation.

cation layer and is not part of V2xFac.

<span id="page-9-0"></span>**1.2.3 Vehicle Data Provider (VDP)**

cation layer and is not part of V2xFac.

<span id="page-9-1"></span>**1.2.4 Local Dynamic Map (LDM)**

cation layer and is not part of the V2xFac module.

<span id="page-9-2"></span>**1.2.5 Infrastructure to Vehicle Information (IVI)**

<span id="page-9-3"></span>**1.2.5.1 IVI service in the AUTOSAR architecture**

IVIM available to the V2X Applications.

received CAM or DENM data.

For details see [\[5\]](#page-13-6) chapter 5.1.

For details See [\[3\]](#page-13-4) chapter 5.1.

The POTI, as specified in ETSI TS 102 890-2 [\[4\]](#page-13-5), provides the position of the ITS-S

Within the AUTOSAR architecture POTI service is a V2X Application within the Appli-

The VDP is connected with the vehicle network and provides the vehicle status infor-

Within the AUTOSAR architecture VDP service is a V2X Application within the Appli-

The facilities basic services CA and DEN get vehicle relevant data from this interface.

The LDM as outlined in [\[5\]](#page-13-6) is a database in the ITS-S, which may be updated with

Within the AUTOSAR architecture LDM service is a V2X Application within the Appli-

The IVI service receives IVIMs from Infrastructure ITS-Ss and checks their header

Upon receiving an IVIM payload, the V2xDM module makes selected content of the

10 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2x applications may retrieve information from the LDM for further processing.

The IVI service is a facilities layer entity that provides receiving of IVIMs.

before providing their payload to the V2xDM module (see [\[6\]](#page-13-7) chapter 7).

The VDP provides an interface to the lower layer (V2X Services).

The V2xM gets e.g. position and time information from this interface.

Since these messages do not require any separate processing, their reception in AU-

The IVI service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[6\]](#page-13-7) which shows the functional block diagram with the functional

For receiving IVIMs, the IVI service part of the V2xFac shall provide the following sub-

The RLT service is a facilities layer entity that provides receiving of MAPEMs.

before providing their payload to the V2xDM module (see [\[6\]](#page-13-7) chapter 6).

blocks of the RLT services and interfaces to other facilities and layers.

The RLT service receives MAPEMs from Infrastructure ITS-Ss and checks their header

Upon receiving a MAPEM payload, the V2XDM module makes selected content of the

Since these messages do not require any separate processing, their reception in AU-

The RLT service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[6\]](#page-13-7) shows the functional block diagram with the functional

For receiving MAPEMs, the RLT service part of the V2xFac shall provide the following

11 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

TOSAR is implemented via a generic service (see [8.5.3\)](#page-38-0).

blocks of the IVI service and interfaces to other facilities and layers.

<span id="page-10-0"></span>**1.2.5.2 IVI service functional architecture**

functions:

sub-functions:

• Decode MAPEM header

• MAPEM reception management

• Decode IVIM header

• IVIM reception management

<span id="page-10-1"></span>**1.2.6 Road and Lane Topology (RLT) service**

MAPEM available to the V2X Applications.

<span id="page-10-3"></span>**1.2.6.2 RLT service functional architecture**

<span id="page-10-2"></span>**1.2.6.1 RLT service in the AUTOSAR architecture**

TOSAR is implemented via a generic service (see [8.5.3\)](#page-38-0).

<span id="page-11-0"></span>**1.2.7 Traffic Light Maneuver (TLM) service**

SPATEM available to the V2X Applications.

<span id="page-11-2"></span>**1.2.7.2 TLM service functional architecture**

and interfaces to other facilities and layers.

sub-functions

Decode SPATEM header

SPATEM reception management

<span id="page-11-1"></span>**1.2.7.1 TLM service in the AUTOSAR architecture**

TOSAR is implemented via a generic service (see [8.5.3\)](#page-38-0).

The TLM service is a facilities layer entity that provides receiving of SPATEMs.

header before providing their payload to the V2xDM module (see [\[6\]](#page-13-7) chapter 5).

The TLM service receives SPATEMs from Infrastructure ITS-Ss and checks their

Upon receiving a SPATEM payload, the V2xDM module makes selected content of the

Since these messages do not require any separate processing, their reception in AU-

The TLM service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[6\]](#page-13-7) which shows the functional blocks of the TLM services

For receiving SPATEMs, the TLM service part of the V2xFac shall provide the following

12 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-12-0"></span>**2 Acronyms and Abbreviations**

DEM Diagnostic Event Manager DET Default Error Tracer

BTP Basic Transport Protocol CA Cooperative Awareness

API Application Programming Interface

CAM Cooperative Awareness Message DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager

ITS Intelligent Transport System

KAF DENM Keep Alive Forwarding

POTI Position and Time management

V2xM Vehicle-2-X Management V2xFac Vehicle-2-X Facilities V2xBtp Vehicle-2-X Basic Transport V2xGn Vehicle-2-X Geo Networking IVI Infrastructure to Vehicle Information

RLT Road and Lane Topology MAPEM MAP Extended Message TLM Traffic Light Maneuver

IVIM Infrastructure to Vehicle Information Message

SPATEM Signal Phase And Timing Extended Message

LDM Local Dynamic Map

RSU Road Side Unit VDP Vehicle Data Provider

DEN Decentralized Environmental Notification

DENM Decentralized Environmental Notification Messages

ETSI European Telecommunications Standards Institute

V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or infrastructure to vehicle (I2V)

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

13 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Abbreviation / Acronym: Description:**

BS Basic Service BSW Basic Software

DE Data Element

DF Data Frame

IF Interface

ITS-S ITS-Station

module that are not included in the AUTOSAR glossary [\[7\]](#page-13-8).

The glossary below includes acronyms and abbreviations relevant to the V2X Facilities

<span id="page-13-0"></span>**3 Related documentation**

mental Notification Basic Service

quirements for infrastructure services

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-13-10"></span>[9] Specification of Default Error Tracer

<span id="page-13-11"></span>[10] Specification of ECU State Manager

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-13-14"></span>[13] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-13-9"></span>[8] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

port Protocols; Sub-part 1:Basic Transport Protocols

<span id="page-13-13"></span>[12] General Requirements on Basic Software Modules

AUTOSAR\_FO\_TR\_Glossary

Basic Service

cations

<span id="page-13-8"></span>[7] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

Part 2:Position and Time management (PoTi); Release 2

tions; Basic Set of Applications; Local Dynamic Map (LDM)

<span id="page-13-2"></span>[1] EN 302 637-2 V1.4.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2:Specification of Cooperative Awareness

<span id="page-13-3"></span>[2] TS 102 894-1 V1.1.1:Intelligent Transport Systems (ITS); Users and applications requirements; Part 1:Facility layer structure, functional requirements and specifi-

<span id="page-13-4"></span>[3] EN 302 637-3 V1.3.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3:Specifications of Decentralized Environ-

<span id="page-13-5"></span>[4] EN 302 890-2 v0.0.3:Intelligent Transport System (ITS); Facilities layer function;

<span id="page-13-6"></span>[5] EN 302 895 Ver. 1.1.1:Intelligent Transport Systems (ITS); Vehicular Communica-

<span id="page-13-7"></span>[6] TS 103 301 V1.2.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication re-

<span id="page-13-12"></span>[11] EN 302 636-5-1 V2.1.1:Vehicular Communication; Geonetworking; Part 5:Trans-

<span id="page-13-15"></span>[14] TS 102 894-2 V1.3.1:Intelligent Transport Systems (ITS); Users and applications

14 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

requirements; Applications and facilities layer common data dictionary

<span id="page-13-16"></span>[15] Car 2 Car Communication Consortium; Basic System Profile release 1.3

<span id="page-14-1"></span>[16] SAE J2945/1\_201603:On-Board System Requirements for V2V Safety Commu-

<span id="page-14-2"></span>[17] EN 302 636-4-1 V1.3.1:Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

AUTOSAR provides a General Specification on Basic Software modules [\[8\]](#page-13-9), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

15 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

munications; Sub-part 1:Media-Independent Functionality

nications

also valid for V2xFac.

<span id="page-14-0"></span>**3.2 Related specification**

quired specification for V2xFac.

<span id="page-15-0"></span>**4 Constraints and assumptions**

Car-2-Car-Consortium and C-Roads platform.

<span id="page-15-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

16 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-15-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

• The V2xFac module is only relevant for European Day1 V2X implementation.

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-16-0"></span>**5 Dependencies to other modules**

<span id="page-16-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-16-2"></span>**5.2 AUTOSAR EcuM (Ecu State Manager)**

modules use.

function of the DET Module [\[9\]](#page-13-10).

<span id="page-16-3"></span>**5.3 V2x Vehicle Data Provider**

Vehicle-2-X Data Manager (V2xDM) module.

[SWS\_V2xFac\_00092]) to be provided by the V2xBtp module.

<span id="page-16-4"></span>**5.4 AUTOSAR V2xDM**

<span id="page-16-5"></span>**5.5 AUTOSAR V2xBtp**

provided.

This section describes the relations of the V2xFac module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xFac module and the V2xFac services that these

In development mode, the V2xFac module reports errors through the Det\_ReportError

The EcuM [\[10\]](#page-13-11) initializes the V2xFac module by calling V2xFac\_Init specified in [8.3.1.](#page-32-1)

The V2xFac module retrieves vehicle relevant data from the VDP application by using

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent are

After having checked the validity of their header, the V2xFac module delivers the payload of the received messages to the V2xDM module. The V2xFac module assumes an interface for message reception (see [SWS\_V2xFac\_00092]) to be provided by the

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[11\]](#page-13-12), see

17 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the Sender-Receiver-Interface V2xFacVdp (see [SWS\_V2xFac\_00094]).

The V2xFac module assumes a request primitive (see [SWS\_V2xFac\_00092]) to be

18 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

provided by the Vehicle-2-X Management (V2xM) module.

<span id="page-17-0"></span>**5.6 AUTOSAR V2xM**

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-12"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-18-13"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-18-4"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

requirements

<span id="page-18-3"></span>**[SRS\_V2X\_00190]** The V2X system shall handle vehicle

<span id="page-18-8"></span>**[SRS\_V2X\_00232]** The V2X system shall cooperate with

<span id="page-18-11"></span>**[SRS\_V2X\_00259]** The V2X system shall manage the

<span id="page-18-6"></span>**[SRS\_V2X\_00291]** The V2X system shall only send

<span id="page-18-9"></span>**[SRS\_V2X\_00301]** The V2X system's Facility Layer shall

<span id="page-18-10"></span>**[SRS\_V2X\_00318]** The V2X system's Facility Layer shall

<span id="page-18-1"></span>**[SRS\_V2X\_00711]** The V2X system's CA basic service

<span id="page-18-2"></span>**[SRS\_V2X\_00741]** The V2X system's DEN basic service

Service

path histories

<span id="page-18-7"></span>**[SRS\_V2X\_00693]** The V2X system shall provide

<span id="page-18-5"></span>**[SRS\_V2X\_00214]** The V2X system shall allow

The following tables reference the requirements specified in [\[12\]](#page-13-13) and [\[13\]](#page-13-14) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_V2xFac\\_00106\]](#page-28-4)

[\[SWS\\_V2xFac\\_00238\]](#page-72-5)

[\[SWS\\_V2xFac\\_20313\]](#page-21-4)

[\[SWS\\_V2xFac\\_00006\]](#page-22-6)

[\[SWS\\_V2xFac\\_00307\]](#page-24-2)

[\[SWS\\_V2xFac\\_20259\]](#page-27-1)

[\[SWS\\_V2xFac\\_00029\]](#page-25-5)

[\[SWS\\_V2xFac\\_20318\]](#page-27-2)

[\[SWS\\_V2xFac\\_00004\]](#page-21-3) [\[SWS\\_V2xFac\\_00008\]](#page-22-2) [\[SWS\\_V2xFac\\_00010\]](#page-22-3) [\[SWS\\_V2xFac\\_00014\]](#page-22-4) [\[SWS\\_V2xFac\\_00019\]](#page-23-3) [\[SWS\\_V2xFac\\_00116\]](#page-22-5) [\[SWS\\_V2xFac\\_20168\]](#page-23-4) [\[SWS\\_V2xFac\\_20185\]](#page-28-5) [\[SWS\\_V2xFac\\_20215\]](#page-28-6) [\[SWS\\_V2xFac\\_20256\]](#page-24-1) [\[SWS\\_V2xFac\\_20257\]](#page-27-0) [\[SWS\\_V2xFac\\_20297\]](#page-23-5)

[\[SWS\\_V2xFac\\_20444\]](#page-21-5) [\[SWS\\_V2xFac\\_20445\]](#page-21-6)

[\[SWS\\_V2xFac\\_20215\]](#page-28-6) [\[SWS\\_V2xFac\\_20291\]](#page-23-6)

[\[SWS\\_V2xFac\\_20285\]](#page-24-3) [\[SWS\\_V2xFac\\_20286\]](#page-24-4) [\[SWS\\_V2xFac\\_20287\]](#page-24-5) [\[SWS\\_V2xFac\\_20288\]](#page-24-6) [\[SWS\\_V2xFac\\_20289\]](#page-24-7) [\[SWS\\_V2xFac\\_20302\]](#page-26-2) [\[SWS\\_V2xFac\\_20303\]](#page-26-3) [\[SWS\\_V2xFac\\_20304\]](#page-26-4) [\[SWS\\_V2xFac\\_20305\]](#page-26-5) [\[SWS\\_V2xFac\\_20306\]](#page-26-6) [\[SWS\\_V2xFac\\_20307\]](#page-27-3) [\[SWS\\_V2xFac\\_20308\]](#page-27-4)

[\[SWS\\_V2xFac\\_00001\]](#page-21-7) [\[SWS\\_V2xFac\\_00004\]](#page-21-3) [\[SWS\\_V2xFac\\_00008\]](#page-22-2) [\[SWS\\_V2xFac\\_00009\]](#page-22-7) [\[SWS\\_V2xFac\\_00010\]](#page-22-3) [\[SWS\\_V2xFac\\_00011\]](#page-22-8) [\[SWS\\_V2xFac\\_00014\]](#page-22-4) [\[SWS\\_V2xFac\\_00015\]](#page-22-9) [\[SWS\\_V2xFac\\_00016\]](#page-22-10) [\[SWS\\_V2xFac\\_00019\]](#page-23-3) [\[SWS\\_V2xFac\\_00116\]](#page-22-5) [\[SWS\\_V2xFac\\_00231\]](#page-20-1) [\[SWS\\_V2xFac\\_00247\]](#page-20-2) [\[SWS\\_V2xFac\\_00248\]](#page-21-8) [\[SWS\\_V2xFac\\_00294\]](#page-22-11) [\[SWS\\_V2xFac\\_00295\]](#page-22-12) [\[SWS\\_V2xFac\\_00296\]](#page-23-7) [\[SWS\\_V2xFac\\_00301\]](#page-20-3) [\[SWS\\_V2xFac\\_00303\]](#page-28-7) [\[SWS\\_V2xFac\\_00306\]](#page-38-3) [\[SWS\\_V2xFac\\_20292\]](#page-24-8) [\[SWS\\_V2xFac\\_20297\]](#page-23-5)

[\[SWS\\_V2xFac\\_00001\]](#page-21-7) [\[SWS\\_V2xFac\\_00004\]](#page-21-3) [\[SWS\\_V2xFac\\_00025\]](#page-25-6) [\[SWS\\_V2xFac\\_00027\]](#page-25-7) [\[SWS\\_V2xFac\\_00232\]](#page-20-4) [\[SWS\\_V2xFac\\_00247\]](#page-20-2) [\[SWS\\_V2xFac\\_00248\]](#page-21-8) [\[SWS\\_V2xFac\\_00301\]](#page-20-3) [\[SWS\\_V2xFac\\_00303\]](#page-28-7) [\[SWS\\_V2xFac\\_00306\]](#page-38-3)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

parameters for validity

pre-compile configuration

system shall follow additional guidance given by C2C-CC

states in a consistent manner

tolling zone stations in vicinity

life time of all DENM packets

handle DENM repetition

shall be compliant to ETSI Specification of Cooperative Awareness Basic Service

shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic

5

19 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

messages with valid postion and time

generate traces and path histories

functionality for generating traces and

applications to deactivate transmission of CAMs

Modules shall check passed API

[\[SWS\\_V2xFac\\_00247\]](#page-20-2) [\[SWS\\_V2xFac\\_00248\]](#page-21-8) [\[SWS\\_V2xFac\\_00301\]](#page-20-3) [\[SWS\\_V2xFac\\_00303\]](#page-28-7) [\[SWS\\_V2xFac\\_00305\]](#page-38-4) [\[SWS\\_V2xFac\\_00306\]](#page-38-3)

[\[SWS\\_V2xFac\\_00247\]](#page-20-2) [\[SWS\\_V2xFac\\_00248\]](#page-21-8) [\[SWS\\_V2xFac\\_00301\]](#page-20-3) [\[SWS\\_V2xFac\\_00303\]](#page-28-7)

[\[SWS\\_V2xFac\\_00247\]](#page-20-2) [\[SWS\\_V2xFac\\_00248\]](#page-21-8) [\[SWS\\_V2xFac\\_00301\]](#page-20-3) [\[SWS\\_V2xFac\\_00303\]](#page-28-7)

[\[SWS\\_V2xFac\\_00306\]](#page-38-3)

[\[SWS\\_V2xFac\\_00306\]](#page-38-3)

[\[SWS\\_V2xFac\\_00300\]](#page-20-5)

4

**Table 6.1: RequirementsTracing**

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_V2xFac\_0xxxx) are module specific

• SWS items starting with a leading 2 (SWS\_V2xFac\_2xxxx) are inherited from

20 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Requirement Description Satisfied by**

support receiving IVI messages

support receiving MAPEM messages

support receiving SPAT extended

selected information from a V2X message to the application layer and/

or to the vehicle network.

<span id="page-19-1"></span>**[SRS\_V2X\_10001]** The V2X system's Facility layer shall

<span id="page-19-2"></span>**[SRS\_V2X\_10003]** The V2X system's Facility layer shall

<span id="page-19-3"></span>**[SRS\_V2X\_10004]** The V2X system's Facility layer shall

<span id="page-19-0"></span>**[SRS\_V2X\_26001]** The V2X system shall provide

C2C-CC Basic System Profile

Note:

ment has its origin:

and not inherited.

messages

<span id="page-20-0"></span>**7 Functional specification**

viding their payload to the V2xDM module.

message ID given via configuration.

unless specified otherwise in this document.

*[10001,](#page-19-1) [SRS\\_V2X\\_10003,](#page-19-2) [SRS\\_V2X\\_10004\)](#page-19-3)*

<span id="page-20-2"></span>**[SWS\_V2xFac\_00247]** d

Standardised BTP port

number

*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

*[\(SRS\\_V2X\\_00741\)](#page-18-2)*

The V2xFac module operates the transmission part of the basic services Cooperative

In reception, it checks the validity of the header of the received messages before pro-

<span id="page-20-1"></span>**[SWS\_V2xFac\_00231]** dThe V2xFac module shall implement the transmission part of CA Basic Service as specified in [\[1\]](#page-13-2) unless specified otherwise in this documentc

<span id="page-20-4"></span>**[SWS\_V2xFac\_00232]** dThe V2xFac module shall implement the transmission part of DEN Basic Service as specified in [\[3\]](#page-13-4) unless specified otherwise in this documentc

<span id="page-20-5"></span>**[SWS\_V2xFac\_00300]** dThe V2xFac module shall check the validity of the header of the received Facilities messages based on its configuration which shall define the

Incoming messages are passed to the V2xDm if configured. The V2xFac is responsible to ensure that a message is discarded if the receiving port does not match the expected

Dedicated services for certain messages (such as DenBs) might define additional validity checks for the incoming messages. The V2xFac is responsible to ensure that a

Additional verifications on ITS header fields such as for instance on Station ID in the scope of misbehavior detection or the consistence with supported protocol versions

<span id="page-20-3"></span>**[SWS\_V2xFac\_00301]** dThe V2xFac module shall check the validity of the header of received CAM, DENM, IVIM, MAPEM and SPATEM as specified in [\[1\]](#page-13-2), [\[3\]](#page-13-4) and [\[6\]](#page-13-7)

Facilities messages received on standardized ports as specificied in [SWS\_V2xFac\_00247] shall respect the one on one mapping between ports and Message IDs or be discarded.c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_-](#page-19-1)*

Service Message ID in ITS header Rx/Tx

5

21 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

message is discarded if it is categorized as invalid by its dedicated service.

are also possible and left to implementors decisionc*[\(SRS\\_V2X\\_26001\)](#page-19-0)*

2001 CA CAM Rx and Tx 2002 DEN DENM Rx and Tx 2003 RLT MAPEM Rx only

Awareness (CA) and Decentralized Environmental Notification (DEN).

association of Facilities message ID in the ITS header and BTP port.

4

The V2xFac module shall only support these messages in association to these BTP ports.

c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_10003,](#page-19-2) [SRS\\_-](#page-19-3)*

<span id="page-21-5"></span>**[SWS\_V2xFac\_20444]** dFor a stationary vehicle, the system shall report the last esti-

<span id="page-21-6"></span>**[SWS\_V2xFac\_20445]** dAt system shutdown, the system shall store the last heading

At system start-up, the system shall report the heading value based on this stored heading value and the current gear position, until the vehicle is no longer stationary.c

<span id="page-21-7"></span>**[SWS\_V2xFac\_00001]** dThe function V2xFac\_Init (refer to chapter 8.3.2) of the

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X Management

<span id="page-21-3"></span>**[SWS\_V2xFac\_00004]** dThe function V2xFac\_Init shall initialize the basic services CA and DEN for transmission and the reception service for all message types as per con-

<span id="page-21-4"></span>**[SWS\_V2xFac\_20313]** dThe data elements which constitute the content of the CAM

<span id="page-21-8"></span>**[SWS\_V2xFac\_00248]** dThe header format of received messages shall be compliant to [\[14\]](#page-13-15).c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_10003,](#page-19-2)*

22 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the internal states of the V2xFac module.c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741\)](#page-18-2)*

(V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

figuration.c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_00010\)](#page-18-4)*

<span id="page-21-1"></span>**7.2 General Format Specification**

<span id="page-21-2"></span>**7.3 CA Functional Specification**

For details see [\[1\]](#page-13-2) chapter 6.1.

and DENM shall be compliant to [\[14\]](#page-13-15).c*[\(SRS\\_V2X\\_00010\)](#page-18-4)*

value and the corresponding gear position (forward, neutral or backward).

2004 TLM SPATEM Rx only 2006 IVI IVIM Rx only

*[V2X\\_10004\)](#page-19-3)*

*[\(SRS\\_V2X\\_00190\)](#page-18-3)*

V2xFac shall initialize

*[SRS\\_V2X\\_10004\)](#page-19-3)*

<span id="page-21-0"></span>**7.1 Startup behavior**

mated heading value.c*[\(SRS\\_V2X\\_00190\)](#page-18-3)*

<span id="page-22-0"></span>**7.3.1 CA Initialization, Activation and Deactivation**

T\_GenCam [\[1\]](#page-13-2) to the default value T\_GenCamMax.

For details see [\[1\]](#page-13-2) chapter 6.1.3c*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

For details see [\[1\]](#page-13-2) chapter 6.1.3c*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

function [V2xFac\\_RxIndication\(\).](#page-36-2)c*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

<span id="page-22-1"></span>**7.3.2 CAM Generation, Sending and Frequency Management**

*[SRS\\_V2X\\_00010\)](#page-18-4)*

T\_GenCamMax [\[1\]](#page-13-2).

T\_GenCamMin [\[1\]](#page-13-2).

*[00711\)](#page-18-1)*

*[00711\)](#page-18-1)*

*[V2X\\_00711\)](#page-18-1)*

For CAM reception See [7.5.](#page-28-0)

*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010\)](#page-18-4)*

CAM messages.c*[\(SRS\\_V2X\\_00214\)](#page-18-5)*

<span id="page-22-5"></span>**[SWS\_V2xFac\_00116]** dThe path history shall be cleared when the sending functionality is enabled via the V2xFac\_V2xM\_SetCaBsOperation API.c*[\(SRS\\_V2X\\_00711,](#page-18-1)*

<span id="page-22-6"></span>**[SWS\_V2xFac\_00006]** dCA basic service initialization shall enable the transmission of

<span id="page-22-2"></span>**[SWS\_V2xFac\_00008]** dThe function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[1\]](#page-13-2) needed for the frequency management for CAMs according to

<span id="page-22-7"></span>**[SWS\_V2xFac\_00009]** dThe function V2xFac\_Init shall initialize the parameter

<span id="page-22-3"></span>**[SWS\_V2xFac\_00010]** dThe function V2xFac\_Init shall initialize the parameter

<span id="page-22-8"></span>**[SWS\_V2xFac\_00011]** dThe function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[1\]](#page-13-2) to the default value equal to the configuration parameter

<span id="page-22-4"></span>**[SWS\_V2xFac\_00014]** dThe CA basic service shall periodically generate CAMs controlled by a CAM frequency management (For details see [\[1\]](#page-13-2) chapter 6.1.3 and [\[14\]](#page-13-15).)c

<span id="page-22-9"></span>**[SWS\_V2xFac\_00015]** dThe generated CAMs shall be transmitted by the V2xBtp using the API function V2xBtp\_Transmit() (see [\[SWS\\_V2xFac\\_00092\]](#page-38-5)).c*[\(SRS\\_V2X\\_-](#page-18-1)*

<span id="page-22-10"></span>**[SWS\_V2xFac\_00016]** dThe CA basic service shall receive CAMs via the callback

<span id="page-22-11"></span>**[SWS\_V2xFac\_00294]** dThe MAX\_DANGLE [\[15\]](#page-13-16) representing the delta angle (in de-

<span id="page-22-12"></span>**[SWS\_V2xFac\_00295]** dThe MAX\_DDISTANCE [\[15\]](#page-13-16) representing the delta distance (in meters) between two generation rules checks shall use a value of 4 meters.c*[\(SRS\\_-](#page-18-1)*

23 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

grees) between two generation rules checks shall use a value of 4◦

N\_GenCam [\[1\]](#page-13-2) to the default value 0.c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010\)](#page-18-4)*

For details see [\[1\]](#page-13-2) chapter 5.3.5 and [\[15\]](#page-13-16).c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010\)](#page-18-4)*

AUTOSAR CP R23-11

.c*[\(SRS\\_V2X\\_-](#page-18-1)*

<span id="page-23-7"></span>**[SWS\_V2xFac\_00296]** dThe MAX\_DSPEED [\[15\]](#page-13-16) representing the delta speed between two generation rules checks shall use a value of 0,5 m/s.c*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

<span id="page-23-5"></span>**[SWS\_V2xFac\_20297]** dThe adjustable N\_GenCam parameter (see [\[1\]](#page-13-2)) specified in the CAM Generation Frequency Management shall be set to 3 for the V2xFac module.c

<span id="page-23-6"></span>**[SWS\_V2xFac\_20291]** dThe V2xFac module shall transmit CAM messages as long as

Generation of CA messages for road side units (RSU-ITS) is currently not supported

<span id="page-23-3"></span>**[SWS\_V2xFac\_00019]** dThe CAM generation shall follow time requirements according

<span id="page-23-4"></span>**[SWS\_V2xFac\_20168]** dThe V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2

Due to the tolerance of the ITS station times and allowed clock deviation in [\[15\]](#page-13-16), the V2xFac module shall accept messages coming from the future compared to ego vehicle

• up to a maximum of 40 ms for vehicles (20 ms estimated deviation from ego

• up to a maximum of 220 ms for RSUs (20 ms estimated deviation from ego vehicle

For details about CAM data format refer to to the following ETSI documents:

24 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

See [\[1\]](#page-13-2) Annex B: Description for data elements and data frames

position and time information are available.c*[\(SRS\\_V2X\\_00291\)](#page-18-6)*

<span id="page-23-0"></span>**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

to [\[1\]](#page-13-2) chapter 6.1.5 and [\[15\]](#page-13-16).c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010\)](#page-18-4)*

seconds and other messages within the last time of 10 minutes.

vehicle + 20 ms deviation for transmitting vehicle).

+ 200 ms deviation for transmitting RSU).

*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010\)](#page-18-4)*

<span id="page-23-1"></span>**7.3.4 CAM Time Requirement**

by AUTOSAR.

clock:

c*[\(SRS\\_V2X\\_00010\)](#page-18-4)*

See [\[1\]](#page-13-2) chapter 7

See [\[14\]](#page-13-15) Annex A, Annex B

<span id="page-23-2"></span>**7.3.5 CAM Format Specification**

See [\[1\]](#page-13-2) Annex A: ASN.1 specification of CAM

<span id="page-24-3"></span>**[SWS\_V2xFac\_20285]** dThe path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m

An exception to the minimum covered distance by PathHistory shall be only made if

(e.g., after vehicle startup or right after pseudonym change when driving)

• the vehicle has not yet physically covered the distance with its current pseudonym

• the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

<span id="page-24-4"></span>**[SWS\_V2xFac\_20286]** dThe PathHistory in CAMs shall cover at most 500 m.c*[\(SRS\\_-](#page-18-7)*

<span id="page-24-5"></span>**[SWS\_V2xFac\_20287]** dThe V2xFac module shall send PathDeltaTime in every Path-Point of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list (newest point first) of actually travelled geographical locations, including current ego

<span id="page-24-6"></span>**[SWS\_V2xFac\_20288]** dIn cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall

<span id="page-24-7"></span>**[SWS\_V2xFac\_20289]** dWhen the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[14\]](#page-13-15)) the PathDeltaTime of the first PathPoint in the CAM shall be fixed to the maximum value.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

<span id="page-24-8"></span>**[SWS\_V2xFac\_20292]** dThe traffic class value for CAM messages shall be set to 2.c

<span id="page-24-1"></span>**[SWS\_V2xFac\_20256]** dThe V2xFac module shall use a Single Hop Broadcast (SHB) header on all CAM packets it sends. Therefore, the value of the transportType param-

<span id="page-24-2"></span>**[SWS\_V2xFac\_00307]** dUpon receiving a CAM message, the V2xFac module checks

As an exception to the normal message handling, if the station type in the CAM message indicates an RSU, before discarding the message, the V2xFac module shall provide the position and the radius of the protected zone to the V2xM module through the

25 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

(K\_PHDISTANCE\_M parameter in [\[16\]](#page-14-1), Appendix A.5).

the PathHistory still does not reach 200m.

still be updated with every CAM.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

eter shall be set to 0x50c*[\(SRS\\_V2X\\_00010\)](#page-18-4)*

V2xM\_SetTollingZoneInformation API.

the station type of the emitter of this CAM message.

distance below the 200 m lower limit.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

either of the following conditions is fulfilled:

*[V2X\\_00693\)](#page-18-7)*

position.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

*[\(SRS\\_V2X\\_00711\)](#page-18-1)*

<span id="page-24-0"></span>**7.3.6 Others**

If several CAM messages from the same RSU (same station Id) are received in sequence, the CAM messages shall be discarded without calling again the

As defined in ETSI documents (See [\[3\]](#page-13-4) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S applications in order to receive the application request for DENM transmission and to provide the

<span id="page-25-6"></span>**[SWS\_V2xFac\_00025]** dThe function V2xFac\_Init shall initialize an empty originating

<span id="page-25-7"></span>**[SWS\_V2xFac\_00027]** dThe DEN basic service is triggered by the V2x-Application via its service operations TriggerEvent, UpdateEvent or TerminateEvent from the service

The function parameter "EventID" given by the above mentioned operations shall be

<span id="page-25-5"></span>**[SWS\_V2xFac\_00029]** dIn between two consequent DENM updates, a DENM may be

26 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

mapped by the DEN basic service to the actionID generated for DENMs.

For details see [\[3\]](#page-13-4) chapter 5.3 and 8.2c*[\(SRS\\_V2X\\_00741\)](#page-18-2)*

For details see [\[3\]](#page-13-4) chapter 6.1.2.3c*[\(SRS\\_V2X\\_00301\)](#page-18-9)*

V2xM\_SetTollingZoneInformation API.c*[\(SRS\\_V2X\\_00232\)](#page-18-8)*

<span id="page-25-0"></span>**7.4 DEN Functional Specification**

received DENM content to the ITS-S applications.

For details see [\[3\]](#page-13-4) chapter 8.2.1.6c*[\(SRS\\_V2X\\_00741\)](#page-18-2)*

<span id="page-25-2"></span>**7.4.2 DENM Transmission Management**

<span id="page-25-3"></span>**7.4.3 DENM Reception Management**

<span id="page-25-1"></span>**7.4.1 DEN Initialization**

ITS-S message table.

interface [V2xFacDenBs](#page-40-0).

<span id="page-25-4"></span>**7.4.4 DENM Repetition**

repeated by the DEN basic service.

See [7.5.](#page-28-0)

<span id="page-26-0"></span>**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[3\]](#page-13-4) Annex A: ASN.1 specification of DENM

the PathHistory still does not reach 200m.

tance below the 600 m lower limit.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

See [\[3\]](#page-13-4) Annex B: Description for data elements and data frames

See [\[3\]](#page-13-4) chapter 5.3 and 8.3

See [\[14\]](#page-13-15) Annex A, Annex B

parameter in [\[16\]](#page-14-1), Appendix A.5).

of the following conditions is fulfilled:

event position.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

See [\[3\]](#page-13-4) chapter 7,

*[V2X\\_00693\)](#page-18-7)*

*[00693\)](#page-18-7)*

*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

<span id="page-26-1"></span>**7.4.6 DENM Format Specification**

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

<span id="page-26-2"></span>**[SWS\_V2xFac\_20302]** dThe path history field inside the DEN messages shall contain Trace data elements covering a distance of at least 600 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by Traces shall be only made if either

(e.g., after vehicle startup or right after pseudonym change when driving)

• the vehicle has not yet physically covered the distance with its current pseudonym

• the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send Traces information covering a dis-

<span id="page-26-3"></span>**[SWS\_V2xFac\_20303]** dThe Traces in the DENMs shall cover at most 1000 m.c*[\(SRS\\_-](#page-18-7)*

<span id="page-26-4"></span>**[SWS\_V2xFac\_20304]** dThe V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list (newest point first) of actually travelled geographical locations leading to the event position, including

<span id="page-26-5"></span>**[SWS\_V2xFac\_20305]** dThe PathDeltaTime data elements of the PathPoints in the first DENM traces element shall only be updated if the DENM is updated.c*[\(SRS\\_V2X\\_-](#page-18-7)*

<span id="page-26-6"></span>**[SWS\_V2xFac\_20306]** dIn cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first Path-Point of the first DENM traces element shall still be updated with every DEN\_Update.c

27 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g. adverse

<span id="page-27-3"></span>**[SWS\_V2xFac\_20307]** dWhen the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[14\]](#page-13-15)) the PathDeltaTime of the first PathPoint in the DENM shall be set to this maximum value and a new PathPoint

<span id="page-27-4"></span>**[SWS\_V2xFac\_20308]** dAdditional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-

<span id="page-27-2"></span>**[SWS\_V2xFac\_20318]** dThe traces and path histories used by the V2xFac module shall be generated using the Design Method One as specified in [\[16\]](#page-14-1), Appendix A.5.

(according to IUGG - International Union of Geodesy and Geophysics), used for

<span id="page-27-0"></span>**[SWS\_V2xFac\_20257]** dThe V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it sends. Therefore, the value of the transportType parameter

<span id="page-27-1"></span>**[SWS\_V2xFac\_20259]** dThe V2xFac module shall set the maxPacketLifetime parameter of the packets transport parameters TxParams of all GBC packets to the minimum of ValidityDuration, RepetitionInterval and itsGnMaxPacketLifetime, with ValidityDuration and RepetitionInterval values as requested by the application and itsGnMaxPacketLife-

28 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*REarthMeridian \* cos-1[cos(lat1)cos(lat2)cos(long1 - long2)*

path routes) and they shall not include the PathDeltaTime.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

The V2xFac module shall use the generation method with the following settings:

• *K\_PHALLOWABLEERROR\_M = 0.47 m*, where *PH\_ActualError < K\_PHALLOWABLEERROR\_M*

• Maximum distance between concise path points, *K\_PH\_CHORDLENGTHTHRESHOLD = 22.5 m/s*

• *K\_PHSMALLDELTAPHI\_R = 1 degree*

great-circle or orthodromic distance calculation:

• *REarthMeridian = 6378.137 km*

*PH\_ActualChordLength =*

c*[\(SRS\\_V2X\\_00318\)](#page-18-10)*

*+ sin(lat1)sin(lat2)]*

shall be set to 0x40c*[\(SRS\\_V2X\\_00010\)](#page-18-4)*

• *K\_PH\_MAXESTIMATEDRADIUS = REarthMeridian*

time value as specified in [\[17\]](#page-14-2), Annex H.c*[\(SRS\\_V2X\\_00259\)](#page-18-11)*

weather warning, this is not the case.

shall be created.c*[\(SRS\\_V2X\\_00693\)](#page-18-7)*

<span id="page-28-0"></span>**7.5 Message Reception Functional Specification**

*[SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_10003,](#page-19-2) [SRS\\_V2X\\_10004\)](#page-19-3)*

V2xDM module.

<span id="page-28-1"></span>**7.6 Path History**

tity.c*[\(SRS\\_V2X\\_00010\)](#page-18-4)*

<span id="page-28-2"></span>**7.7 Error Classification**

the respective subsections below.

errors to the DET.c*[\(SRS\\_BSW\\_00323\)](#page-18-12)*

<span id="page-28-3"></span>**7.7.1 Development Errors**

*[V2X\\_00291\)](#page-18-6)*

BSW modules.

<span id="page-28-7"></span>**[SWS\_V2xFac\_00303]** dUpon receiving a message, the V2xFac module checks the validity and the consistency of the ITS header of the received messages, and, if the header is consistent and valid, makes the payload of the message available to the

The payload of the received messages shall be sent to the V2xDM module via the callback function V2xDM\_V2xStackRxIndication().c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2)*

<span id="page-28-5"></span>**[SWS\_V2xFac\_20185]** dFacilities layer shall clear the own station's path history cache (used to fill into new messages) when the security entity changes its pseudonym iden-

<span id="page-28-6"></span>**[SWS\_V2xFac\_20215]** dTraces and path history data shall only be generated when position confidence and ITS time information are availablec*[\(SRS\\_V2X\\_00010,](#page-18-4) [SRS\\_-](#page-18-6)*

Section "Error Handling" of the document [\[8\]](#page-13-9) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-28-4"></span>**[SWS\_V2xFac\_00106]** dIn case development error detection is enabled for the V2xFac module, the V2xFac module shall check API parameters for validity and report detected

29 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2XFAC\_E\_UNINIT 0x04

**[SWS\_V2xFac\_00031] Definiton of development errors in module V2xFac** d

API function called before the V2xFac module has

been fully initialized

<span id="page-29-0"></span>**7.7.2 Runtime Errors**

<span id="page-29-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-29-2"></span>**7.7.4 Production Errors**

<span id="page-29-4"></span>**7.8 Security Events**

There are no production errors.

<span id="page-29-3"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

c*()*

*Type of error Related error code Error value* API service called with wrong parameter V2XFAC\_E\_PARAM 0x01 API service called with invalid pointer V2XFAC\_E\_PARAM\_POINTER 0x02 V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

30 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-30-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

**[SWS\_V2xFac\_00032] Definition of imported datatypes of module V2xFac** d

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

**[SWS\_V2xFac\_00034] Definition of datatype V2xFac\_RxParamsType** d

*Type* V2x\_GnAddressType

*Type* V2x\_GnDestinationAreaType

<span id="page-30-4"></span>of a BTP packet.

*Comment* Destination address for GeoUnicast packet

5

31 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Identifies the protocol entity at the ITS facilities layer at the destination

V2xBtp V2xBtp.h V2xBtp\_TxParamsType

Std\_Types.h Std\_VersionInfoType Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType V2x\_GeneralTypes.h V2x\_GnAddressType V2x\_GeneralTypes.h V2x\_GnAreaShapeType V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

<span id="page-30-1"></span>**8.1 Imported types**

V2x\_GeneralTypes

c*()*

<span id="page-30-2"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-30-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name* V2xFac\_RxParamsType

destinationPort

destinationAddress

destinationArea

*Type* uint16

4

*Type* V2x\_GnDestinationType

*Type* V2x\_SecReportType

*Type* uint64

*Size* 4

*Type* uint8

*Type* uint16

*Type* uint32

*Type* Array of uint8

*Comment* Sender permissions

*Comment* Sender permissions length

the source.

*Comment* Remaining lifetime of the packet in [s].

32 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* V2x\_TrafficClassIdType

*Type* V2x\_GnLongPositionVectorType

packet.

destinationType

sourcePositionVector

securityReport

certificateId

sspBits

sspLength

trafficClass

itsAid

*Available via* V2xFac.h

c*()*

remPacketLifetime

*Description* Wraps GeoNetworking parameters from V2xBtp

*Comment* Destination area for GeoBroadcast/GeoAnycast packet.

is used for this packet).

*Comment* Select which destination type (destinationAddress or destinationArea

*Comment* Geographical position for the source of the received GeoNetworking

*Comment* Result information from the security operations for decryption and

*Comment* Identification of source certificate, for example the certificate hash.

*Comment* Traffic class, with which the GeoNetworking packet was generated by

*Comment* The numerical value of the ITS-AID (Application Identifier).

Networking and BTP layers.

verification. This parameter is supplied by the V2xM module and forwarded up to the ITS Facilities layer passing through the Geo

This parameter is supplied by the V2xM and forwarded up to the ITS Facilities layer passing through the GeoNetworking and BTP layers.

<span id="page-32-0"></span>**8.3 Function definitions**

*Service Name* V2xFac\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xFac.h

<span id="page-32-2"></span>**8.3.2 V2xFac\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* V2xFac.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* V2xFac\_GetVersionInfo

*Syntax* void V2xFac\_GetVersionInfo (

*Description* Returns the version information of this module.

**[SWS\_V2xFac\_00085]** dIf V2xFacDevErrorDetect is enabled:

V2XFAC\_E\_PARAM\_POINTER shall be reported to the DET module.c*()*

)

c*()*

c*()*

*Syntax* void V2xFac\_Init (

)

*Description* Initializes the V2xFac module.

**[SWS\_V2xFac\_00082] Definition of API function V2xFac\_Init** d

**[SWS\_V2xFac\_00084] Definition of API function V2xFac\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code

33 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer.

<span id="page-32-1"></span>**8.3.1 V2xFac\_Init**

<span id="page-33-0"></span>**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service Name* V2xFac\_V2xM\_PreparePseudonymChange

)

*Syntax* Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange (

*Parameters (in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

<span id="page-33-1"></span>**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service Name* V2xFac\_V2xM\_CommitPseudonymChange

void )

raise the development error V2XFAC\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange (

**PseudonymChange** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

for packet transmission.c*()*

**PseudonymChange** d

*Service ID [hex]* 0x04

*Parameters (in)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00086] Definition of API function V2xFac\_V2xM\_Prepare**

E\_NOT\_OK: pseudonym change rejected

const V2x\_PseudonymType\* PseudonymPtr

*Description* By this API primitive the V2xFac module gets an indication that the given Pseudonym and

**[SWS\_V2xFac\_00136]** dThe function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used

**[SWS\_V2xFac\_00137]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

**[SWS\_V2xFac\_00138]** dIf development error detection is enabled: the function shall check the parameter PseudonymPtr for being valid. If the check fails, the function shall

**[SWS\_V2xFac\_00140] Definition of API function V2xFac\_V2xM\_Commit**

5

34 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

hereby the StationId is about to be changed

4

*Description* This function is called by the V2xM when all modules are OK with the pseudonym change and

**[SWS\_V2xFac\_00141]** dThe function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the

**[SWS\_V2xFac\_00142]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

**[SWS\_V2xFac\_00144] Definition of API function V2xFac\_V2xM\_Abort**

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change

**[SWS\_V2xFac\_00145]** dThe function V2xFac\_V2xM\_AbortPseudonymChange shall

35 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

E\_NOT\_OK: operation failed

E\_NOT\_OK: operation failed

*Return value* Std\_ReturnType E\_OK: operation successful

the change is to be committed.

GeoNetworking Address for subsequent API calls.c*()*

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

V2xFac\_V2xM\_PreparePseudonymChange.

**PseudonymChange** d

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

roll back the prepared pseudonym change.c*()*

<span id="page-34-0"></span>**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service Name* V2xFac\_V2xM\_AbortPseudonymChange

void )

*Syntax* Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

and the change is to be rolled back.

*Parameters (inout)* None *Parameters (out)* None

c*()*

*Available via* V2xFac\_V2xM.h

**[SWS\_V2xFac\_00146]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

**[SWS\_V2xFac\_00148] Definition of API function V2xFac\_V2xM\_SetTGenCamDcc**

*Description* By this API primitive the V2xFac module gets an indication of the current TGenCamDcc value.

**[SWS\_V2xFac\_00149]** dThe function V2xFac\_V2xM\_SetTGenCamDcc shall set the

**[SWS\_V2xFac\_00150]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

**[SWS\_V2xFac\_00152] Definition of API function V2xFac\_V2xM\_SetCaBsOpera-**

5

36 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

V2xFac\_V2xM\_PreparePseudonymChange.

<span id="page-35-0"></span>**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

*Service Name* V2xFac\_V2xM\_SetTGenCamDcc

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

TGenCamDcc for subsequent API calls.c*()*

<span id="page-35-1"></span>**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

*Service Name* V2xFac\_V2xM\_SetCaBsOperation

)

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Syntax* void V2xFac\_V2xM\_SetCaBsOperation (

boolean OperationState

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

*Syntax* void V2xFac\_V2xM\_SetTGenCamDcc (

uint16 TGenCamDcc

*Parameters (in)* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

d

c*()*

**tion** d

4

*Description* By this API primitive the V2xFac module gets an indication of the current operation state of the

**[SWS\_V2xFac\_00153]** dThe function V2xFac\_V2xM\_SetCaBsOperation shall enable

**[SWS\_V2xFac\_00154]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

**[SWS\_V2xFac\_00088] Definition of callback function V2xFac\_RxIndication** d

<span id="page-36-2"></span>[const V2xFac\\_RxParamsType\\*](#page-30-4) ReceiveParams,

ReceiveParams Wraps RxIndication parameters Length Length of the data pointed by DataPtr.

DataPtr Payload of the received BTP packet.

*Description* This API primitive is called by the V2xBtp module providing the data and the GeoNetworking parameters of a received BTP packet to V2xFac module.

37 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Parameters (in)* OperationState FALSE: CaBs disabled TRUE: CaBs enbaled

CA Basic Service.

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

This is a list of functions provided for other modules.

*Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

or disable the CA Basic Service.c*()*

<span id="page-36-0"></span>**8.4 Callback notifications**

<span id="page-36-1"></span>**8.4.1 V2xFac\_RxIndication**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xFac.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* V2xFac\_RxIndication

*Syntax* void V2xFac\_RxIndication (

)

uint16 Length, const uint8\* DataPtr

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

**[SWS\_V2xFac\_00158]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

**[SWS\_V2xFac\_00159]** dIf development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function

**[SWS\_V2xFac\_00160]** dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise

**[SWS\_V2xFac\_00090] Definition of scheduled function V2xFac\_CaBs\_MainFunc-**

**[SWS\_V2xFac\_00091] Definition of scheduled function V2xFac\_DenBs\_Main**

38 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

shall raise the development error V2XFAC\_E\_UNINIT.c*()*

the development error V2XFAC\_E\_PARAM\_POINTER.c*()*

<span id="page-37-0"></span>**8.5 Scheduled functions**

*Service ID [hex]* 0x0a

*Service ID [hex]* 0x0b

*Available via* SchM\_V2xFac.h

*Available via* SchM\_V2xFac.h

<span id="page-37-2"></span>**8.5.2 V2xFac\_DenBs\_MainFunction**

*Service Name* V2xFac\_DenBs\_MainFunction

*Syntax* void V2xFac\_DenBs\_MainFunction ( void )

*Description* This is the main processing function of the DEN basic service.

**tion** d

c*()*

c*()*

**Function** d

<span id="page-37-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

*Service Name* V2xFac\_CaBs\_MainFunction

*Syntax* void V2xFac\_CaBs\_MainFunction ( void )

*Description* This is the main processing function of the CA basic service

shall raise the development error V2XFAC\_E\_PARAM\_POINTER.c*()*

<span id="page-38-0"></span>**8.5.3 V2xFac\_RxS\_MainFunction**

*Service Name* V2xFac\_RxS\_MainFunction

*Service ID [hex]* 0x0c

c*[\(SRS\\_V2X\\_10001\)](#page-19-1)*

*Available via* SchM\_V2xFac.h

<span id="page-38-1"></span>**8.6 Expected interfaces**

<span id="page-38-2"></span>**8.6.1 Mandatory interfaces**

the module.

c*()*

*Syntax* void V2xFac\_RxS\_MainFunction ( void )

*[V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_10003,](#page-19-2) [SRS\\_V2X\\_10004\)](#page-19-3)*

**tion** d

<span id="page-38-4"></span>**[SWS\_V2xFac\_00305] Definition of scheduled function V2xFac\_RxS\_MainFunc-**

<span id="page-38-3"></span>**[SWS\_V2xFac\_00306]** dThe function shall process the Facilities message reception service as described in chapter 7.5.c*[\(SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_-](#page-19-1)*

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-38-5"></span>**[SWS\_V2xFac\_00092] Definition of mandatory interfaces in module V2xFac** d

V2xBtp\_Transmit V2xBtp.h This API is called by the V2xFac module to request

V2xDM\_V2xStackRxIndication V2xDM.h Function is called by the underlying V2x stack to

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical

V2xM\_CalcHeadingInTolerance V2xM.h Calculates if difference of heading values are within

V2xM\_GetPositionAndTime V2xM.h Provides the instantaneous position information. V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the

V2xM\_SetTollingZoneInformation V2xM.h Set available tolling zone information. This is done

39 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

elevation 0.

V2X-Stack.

messages.

a tolerance value

sending a BTP-PDU to the peer BTP entity.

provide a V2x message to the V2x Data Manager

points on earth with the assumption that they are on

from V2xFac that receives this information via CAM

*Description* This is the main processing function of the Facilities message reception service.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_V2xFac\_00094]** dThe V2xFac requires an interface V2xFacVdp as defined be-

Note: This interface shall be reworked for next release as using a full CAM structure is not necessary while the CAM generation requires mostly a vehicle dynamics informa-

The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the following

40 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**[SWS\_V2xFac\_00095] Definition of SenderReceiverInterface V2xFacVdp** d

*Type* V2xFac\_CoopAwarenessType

**[SWS\_V2xFac\_00093] Definition of optional interfaces in module V2xFac** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-39-0"></span>**8.6.2 Optional interfaces**

<span id="page-39-1"></span>**8.7 Service Interfaces**

*Name* V2xFacVdp

<span id="page-39-4"></span>**8.7.2 Client-Server-Interfaces**

<span id="page-39-5"></span>**8.7.2.1 V2xFacDenBs**

• TriggerEvent

*IsService* false *Variation* –

*Data Elements*

c*()*

tion.

operations.

<span id="page-39-3"></span>**8.7.1.1 V2xFacVdp**

<span id="page-39-2"></span>**8.7.1 Sender-Receiver-Interfaces**

low to get data from the VDP application.c*()*

*Comment* Interface to receive data from VDP application

*Variation* –

<span id="page-39-6"></span>vdpData

of the module.

c*()*

ActionID provided for Update/Termination does not

<span id="page-40-4"></span>DENM couldn't be constructed

**[SWS\_V2xFac\_00098]** dThe V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and

> <span id="page-40-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

> > <span id="page-40-3"></span>exist

4 E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM

*Comment* Pre-filled DENM message structure, including the ActionID from TriggerEvent

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

5

41 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* [V2xFac\\_GnDestinationAreaType](#page-43-2)

*Type* [V2xFac\\_TrafficClassIdType](#page-43-3)

<span id="page-40-5"></span>has been reached

**[SWS\_V2xFac\_00099] Definition of ClientServerInterface V2xFacDenBs** d

• UpdateEvent

• TerminateEvent

terminating DENMs).c*()*

*IsService* true *Variation* –

*Possible Errors*

*Name* V2xFacDenBs

*Operation* TerminateEvent

*Mapped to API* – *Variation* –

*Parameters*

*Comment* Service of V2xFac module basic service DEN

2 E\_ACTION\_ID\_

3 E\_DENM\_

EventData

*Direction* IN

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* – DestinationArea

*Direction* IN

*Variation* – TrafficClass

<span id="page-40-2"></span><span id="page-40-1"></span>NONEXISTENT

UNCONSTRUCTABLE

*Comment* Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

*Type* [V2xFac\\_DenMsgType](#page-52-0)

4

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-40-5)

[E\\_NOT\\_OK](#page-40-2)

EventData

*Direction* IN

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* – DestinationArea

*Direction* IN

*Variation* – TrafficClass

*Direction* IN

*Variation* –

*Direction* OUT

ActionID

*Type* [V2xFac\\_ActionIdType](#page-48-0)

[E\\_ACTION\\_ID\\_NONEXISTENT](#page-40-3) [E\\_DENM\\_UNCONSTRUCTABLE](#page-40-4)

*Comment* Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

*Type* [V2xFac\\_DenMsgType](#page-52-0)

*Comment* Pre-filled DENM message structure

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

5

42 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* [V2xFac\\_GnDestinationAreaType](#page-43-2)

*Type* [V2xFac\\_TrafficClassIdType](#page-43-3)

*Type* [V2xFac\\_ActionIdType](#page-48-0)

ActionID

*Possible Errors* [E\\_OK](#page-40-1)

*Operation* TriggerEvent

*Mapped to API* – *Variation* –

*Parameters*

4

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-40-5)

[E\\_DENM\\_UNCONSTRUCTABLE](#page-40-4)

*Comment* Requests update of an existing DENM ( see [11] chapter 4 and 5.4.1.3 )

*Type* [V2xFac\\_DenMsgType](#page-52-0)

[E\\_NOT\\_OK](#page-40-2)

EventData

*Direction* IN

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* – DestinationArea

*Direction* IN

*Variation* – TrafficClass

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-40-5)

[E\\_NOT\\_OK](#page-40-2)

ActionID

*Possible Errors* [E\\_OK](#page-40-1)

c*()*

*Possible Errors* [E\\_OK](#page-40-1)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* UpdateEvent

*Comment* The DEN basic service returns the actionID or other applicable identifier

*Comment* Pre-filled DENM message structure, including the ActionID from TriggerEvent

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

43 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

created by the DEN basic service to the requesting ITS-S application

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Type* [V2xFac\\_GnDestinationAreaType](#page-43-2)

*Type* [V2xFac\\_TrafficClassIdType](#page-43-3)

*Type* [V2xFac\\_ActionIdType](#page-48-0)

[E\\_ACTION\\_ID\\_NONEXISTENT](#page-40-3) [E\\_DENM\\_UNCONSTRUCTABLE](#page-40-4)

created by the DEN basic service to the requesting ITS-S application

<span id="page-43-0"></span>**8.7.3 Implementation Data Types**

<span id="page-43-3"></span>*Name* V2xFac\_TrafficClassIdType

*Available via* Rte\_V2xFac\_Type.h

*Description* Traffic class for sending DENMs

*Name* V2xFac\_GnDestinationAreaType

<span id="page-43-2"></span>latitude

longitude

distanceA

distanceB

angle

shape

*Variation* –

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Type* sint32

*Type* sint32

*Type* uint16

*Type* uint16

*Type* uint16

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Type* [V2xFac\\_GnAreaShapeType](#page-44-1)

*Description* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* Shape type of the geometric area

44 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters]

*Comment* Angle of the geometric shape [degrees from North]

**ClassIdType** d

c*()*

*Kind* Type *Derived from* uint8

*Variation* –

**tionAreaType** d

*Elements*

*Kind* Structure

<span id="page-43-1"></span>**8.7.3.1 V2xFac specific Implementation DataTypes**

**[SWS\_V2xFac\_00162] Definition of ImplementationDataType V2xFac\_Traffic**

**[SWS\_V2xFac\_00163] Definition of ImplementationDataType V2xFac\_GnDestina-**

**[SWS\_V2xFac\_00164] Definition of ImplementationDataType V2xFac\_GnArea**

**[SWS\_V2xFac\_00036] Definition of ImplementationDataType V2xFac\_ItsPdu**

*Comment* Version of ITS message and/or communication protocol

<span id="page-44-1"></span>0x00 Circle

0x01 Rectangle

0x02 Ellipsis

**ShapeType** d

*Range*

c*()*

*Kind* Type *Derived from* uint8

*Variation* –

**HeaderType** d

*Elements*

c*()*

*Name* V2xFac\_GnAreaShapeType

CIRCLE

RECT

*Available via* Rte\_V2xFac\_Type.h

ELLIPSE

V2XFAC\_GNAREASHAPE\_

V2XFAC\_GNAREASHAPE\_

V2XFAC\_GNAREASHAPE\_

*Description* Enumeration of a GeoNetworking Area Shape

<span id="page-44-0"></span>**8.7.3.2 Common Implementation DataTypes**

<span id="page-44-2"></span>protocolVersion

messageId

stationId

*Name* V2xFac\_DeltaReferencePositionType

*Type* uint8

*Type* uint8

*Type* uint32

shall be used according that document.

*Comment* Type of the ITS message.

*Comment* Identifier of originating ITS-S

*Description* DF\_ItsPduHeader as defined in ETSI TS 102 894-2. Values for data elements within this structure

**[SWS\_V2xFac\_00224] Definition of ImplementationDataType V2xFac\_DeltaRefer-**

<span id="page-44-3"></span>5

45 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Name* V2xFac\_ItsPduHeaderType

*Kind* Structure

*Variation* –

**encePositionType** d

*Kind* Structure *Elements* deltaLatitude

*Available via* Rte\_V2xFac\_Type.h

4

*Description* DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within

**[SWS\_V2xFac\_00037] Definition of ImplementationDataType V2xFac\_Altitude**

*Comment* Altitude in a WGS84 co-ordinate system

*Comment* Absolute accuracy of a reported altitude value *Description* DF\_Altitude as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

**[SWS\_V2xFac\_00165] Definition of ImplementationDataType V2xFac\_Altitude**

5

46 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-45-0"></span>0x00 the altitude accuracy is equal to or

0x01 the altitude accuracy is equal to or

0x02 the altitude accuracy is equal to or

less than 0.01 meter

less than 0.02 meter

less than 0.05 meter

*Type* [V2xFac\\_AltitudeConfidenceType](#page-45-0)

this structure shall be used according that document.

*Comment* Defines offset latitude with regards to a referred latitude value.

*Comment* Defines an offset longitude with regards to a referred longitude value.

*Comment* Defines an offset altitude with regards to a referred altitude value.

*Type* sint32

*Type* sint32

*Type* sint16

deltaLongitude

deltaAltitude

*Variation* –

c*()*

**Type** d

*Elements*

c*()*

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeConfidenceType

V2XFAC\_

V2XFAC\_

V2XFAC\_

ALT\_000\_01

ALT\_000\_02

ALT\_000\_05

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

<span id="page-45-1"></span>altitudeValue

altitudeConfidence

*Type* sint32

be used according that document.

*Kind* Structure

*Variation* –

**ConfidenceType** d

*Kind* Type *Derived from* uint8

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

range, i.e. greater than 200

0x03 the altitude accuracy is equal to or

0x04 the altitude accuracy is equal to or

0x05 the altitude accuracy is equal to or

0x06 the altitude accuracy is equal to or

0x07 the altitude accuracy is equal to or

0x08 the altitude accuracy is equal to or

0x09 the altitude accuracy is equal to or

0x0a the altitude accuracy is equal to or

0x0b the altitude accuracy is equal to or

0x0c the altitude accuracy is equal to or

0x0d the altitude accuracy is equal to or

meters

is unavailable

0x0e the altitude accuracy is out of

0x0f the altitude accuracy information

4

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

*Name* V2xFac\_PosConfidenceEllipseType

semiMajorConfidence

semiMinorConfidence

*Type* uint16

*Variation* –

**denceEllipseType** d

*Kind* Structure

c*()*

*Elements*

*Available via* Rte\_V2xFac\_Type.h

ALT\_000\_10

ALT\_000\_20

ALT\_000\_50

ALT\_001\_00

ALT\_002\_00

ALT\_005\_00

ALT\_010\_00

ALT\_020\_00

ALT\_050\_00

ALT\_100\_00

ALT\_200\_00

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_ ALT\_OUTOFRANGE

ALTITUDECONFIDENCE\_ ALT\_UNAVAILABLE

*Description* Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2.

**[SWS\_V2xFac\_00038] Definition of ImplementationDataType V2xFac\_PosConfi-**

<span id="page-46-0"></span>5

47 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Half of length of the major axis

4

*Comment* Orientation direction of the ellipse major axis *Description* DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2. Values for data elements within this

**[SWS\_V2xFac\_00039] Definition of ImplementationDataType V2xFac\_Heading**

*Comment* Orientation of a heading with regards to the WGS84 north

*Comment* Absolute accuracy of a reported heading value *Description* DF\_Heading as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

**[SWS\_V2xFac\_00040] Definition of ImplementationDataType V2xFac\_SpeedType**

*Comment* The absolute accuracy of a speed value *Description* DF\_Speed as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

48 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Half of length of the minor axis

structure shall be used according that document.

*Type* uint16

*Type* uint16

semiMajorOrientation

*Variation* –

c*()*

**Type** d

*Elements*

c*()*

d

c*()*

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_HeadingType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SpeedType

*Available via* Rte\_V2xFac\_Type.h

<span id="page-47-0"></span>speedValue

speedConfidence

*Kind* Structure

*Variation* –

<span id="page-47-1"></span>headingValue

headingConfidence

*Type* uint16

*Type* uint8

be used according that document.

*Type* uint16 *Comment* Speed value

*Type* uint8

be used according that document.

*Kind* Structure

*Variation* –

**[SWS\_V2xFac\_00047] Definition of ImplementationDataType V2xFac\_Reference**

*Comment* Latitude of the geographical point

*Comment* Longitude of the geographical point

*Type* [V2xFac\\_PosConfidenceEllipseType](#page-46-0) *Comment* Accuracy of the geographical position

*Description* DF\_ReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within this

**[SWS\_V2xFac\_00225] Definition of ImplementationDataType V2xFac\_ActionId**

*Description* DF\_ActionID as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

**[SWS\_V2xFac\_00059] Definition of ImplementationDataType V2xFac\_PathHis-**

<span id="page-48-2"></span>5

49 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Altitude and altitude accuracy of the geographical point

*Type* [V2xFac\\_AltitudeType](#page-45-1)

structure shall be used according that document.

**PositionType** d

*Elements*

*Kind* Structure

*Variation* –

c*()*

**Type** d

*Elements*

c*()*

**toryType** d

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ActionIdType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathHistoryType

*Kind* Structure *Elements* count

<span id="page-48-0"></span>originatingStationID

sequenceNumber

*Type* uint32

*Type* uint16

be used according that document.

*Comment* Identifier for an ITS-S

*Comment* sequenceNumber

*Kind* Structure

*Variation* –

*Name* V2xFac\_ReferencePositionType

<span id="page-48-1"></span>latitude

longitude

altitude

*Type* sint32

*Type* sint32

posConfidenceEllipse

4

*Description* DF\_PathHistory as defined in ETSI TS 102 894-2. Size of the Array shall be 23 as defined in ETSI

**[SWS\_V2xFac\_00226] Definition of ImplementationDataType V2xFac\_Closed**

*Type* [V2xFac\\_ClosedLanesPresenceType](#page-49-0) *Comment* Mark optional children present or not

*Type* [V2xFac\\_HardShoulderStatusType](#page-50-0)

*Type* [V2xFac\\_DrivingLaneStatusType](#page-50-1)

shall be used according that document.

*Elements Kind Name Mask Description*

*Comment* Indicates the open/closing status of hard shoulder lanes

*Comment* Indicates whether a driving lane is open to traffic *Description* DF\_ClosedLanes as defined in ETSI TS 102 894-2. Values for data elements within this structure

**[SWS\_V2xFac\_00166] Definition of ImplementationDataType V2xFac\_Closed**

50 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit hardShoulderStatus 0x01 Bit 0 (LSB): Optional child

<span id="page-49-0"></span>present

*Comment* Number of valid elements within array.

*Type* Array of V2xFac\_PathPointType

*Type* uint8

*Size* 23 *Comment* –

values

*Variation* –

c*()*

**LanesType** d

*Elements*

c*()*

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ClosedLanesType

presence

hardShoulderStatus

drivingLaneStatus

*Kind* Structure

*Variation* –

**LanesPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ClosedLanesPresenceType

*Description* Presence flags for V2xFac\_ClosedLanesTypet

EN 302 637-2.

<span id="page-50-0"></span>0x00 Hard shoulder lane available for stopping

0x02 Hard shoulder lane available for driving

outside is closed

outside is closed

outside is closed

outside is closed

outside is closed

is closed

is closed

is closed

is closed

0x08 Bit 3: Eleventh lane from the outside is closed

outside is closed

0x02 Bit 1: Thirteenth lane from the outside is closed

0x01 Hard shoulder lane closed

**[SWS\_V2xFac\_00167] Definition of ImplementationDataType V2xFac\_HardShoul-**

**[SWS\_V2xFac\_00168] Definition of ImplementationDataType V2xFac\_Driving**

<span id="page-50-1"></span>*Kind Name Mask Description*

bit outermostLaneClosed 0x2000 Bit 13: Outermost lane is closed bit secondLaneFromOutsideClosed 0x1000 Bit 12: Second lane from the

bit thirdLaneFromOutsideClosed 0x800 Bit 11: Third lane from the

bit fourthLaneFromOutsideClosed 0x400 Bit 10: Fourth lane from the

bit fifthLaneFromOutsideClosed 0x200 Bit 9: Fifth lane from the outside

bit sixthLaneFromOutsideClosed 0x100 Bit 8: Sixth lane from the outside

bit ninthLaneFromOutsideClosed 0x20 Bit 5: Ninth lane from the outside

bit tenthLaneFromOutsideClosed 0x10 Bit 4: Tenth lane from the outside

bit seventhLaneFromOutsideClosed 0x80 Bit 7: Seventh lane from the

bit eighthLaneFromOutsideClosed 0x40 Bit 6: Eighth lane from the

bit twelfthLaneFromOutsideClosed 0x04 Bit 2: Twelfth lane from the

5

51 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**derStatusType** d

*Range*

c*()*

*Elements*

*Kind* Type *Derived from* uint8

*Variation* –

**LaneStatusType** d

*Kind* Bitfield *Derived from* uint16

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DrivingLaneStatusType

*Name* V2xFac\_HardShoulderStatusType

V2XFAC\_HARDSHOUL-DERSTATUS\_AVAILABLE\_ FOR\_STOPPING

V2XFAC\_HARDSHOUL-

V2XFAC\_HARDSHOUL-DERSTATUS\_AVAILABLE\_

*Description* Enumeration of DE\_HardShoulderStatus as defined in ETSI TS 102 894-2.

bit eleventhLaneFromOutside Closed

bit thirteenthLaneFromOutside Closed

DERSTATUS\_ CLOSED

FOR\_DRIVING

0x01 Bit 0 (LSB): Fourteenth lane from the outside is closed

4

**[SWS\_V2xFac\_00074] Definition of ImplementationDataType V2xFac\_Cause**

*Comment* Encoded value of a traffic event type

*Comment* Type of sub cause of a detected event *Description* DF\_CauseCode as defined inETSI TS 102 894-2. Values for data elements within this structure

**[SWS\_V2xFac\_00304]** dDangerous Goods and Road works containers are not sup-

Note: The reception is supported but handled by the V2x Data Manager Module. The

**[SWS\_V2xFac\_00069] Definition of ImplementationDataType V2xFac\_DenmMes-**

*Type* [V2xFac\\_ItsPduHeaderType](#page-44-2) *Comment* Structure of the ItsPduHeader

*Type* [V2xFac\\_DenMsgType](#page-52-0)

structure shall be used according that document.

*Comment* Structure of the DEN data

*Description* DENM root message as defined in ETSI EN 302 637-3. Values for data elements within this

5

52 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit fourteenthLaneFromOutside Closed

*Variation* –

c*()*

**CodeType** d

*Elements*

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CauseCodeType

<span id="page-51-1"></span>causeCode

subCauseCode

*Type* uint8

*Type* uint8

<span id="page-51-0"></span>**8.7.3.3 DENM specific Implementation DataTypes**

API must be reworked for the next release to better reflect this.

ported by V2xFac module in transmission.c*()*

*Name* V2xFac\_DenmMessageRootType

denm

itsPduHeader

shall be used according that document.

*Kind* Structure

*Variation* –

**sageRootType** d

*Elements*

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Description* BitString DE\_DrivingLaneStatus as defined in ETSI TS 102 894-2 V1.2.1.

4

**[SWS\_V2xFac\_00070] Definition of ImplementationDataType V2xFac\_DenMsg**

*Type* [V2xFac\\_DenMsgPresenceType](#page-52-1) *Comment* Mark optional childs present or not

*Comment* management container

*Comment* situation container

*Comment* location container

*Comment* alacarte container

*Type* [V2xFac\\_ManagementContainerType](#page-53-0)

*Type* [V2xFac\\_SituationContainerType](#page-55-0)

*Type* [V2xFac\\_LocationContainerType](#page-58-0)

*Type* [V2xFac\\_AlacarteContainerType](#page-59-0)

*Description* DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

**[SWS\_V2xFac\_00199] Definition of ImplementationDataType V2xFac\_DenMsg**

<span id="page-52-1"></span>*Kind Name Mask Description*

53 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit situation 0x04 Bit 2: Optional child present bit location 0x02 Bit 1: Optional child present

bit alacarte 0x01 Bit 0 (LSB): Optional child

present

*Variation* –

c*()*

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgType

<span id="page-52-0"></span>presence

management

situation

location

alacarte

*Kind* Structure

*Variation* –

**PresenceType** d

*Elements*

c*()*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgPresenceType

*Description* Presence flags for V2xFac\_DenMsgType

**[SWS\_V2xFac\_00071] Definition of ImplementationDataType V2xFac\_Manage-**

*Type* [V2xFac\\_ManagementContainerPresenceType](#page-55-1)

*Comment* Mark optional childs present or not

*Comment* Time at which the event is detected

negation DENM.

*Comment* Geographical position of the detected event

*Comment* Refers to the time at which a new DENM, an update DENM or a cancellation DENM is generated

*Comment* Indicates if the type of generated DENM is a cancellation DENM or a

*Comment* The distance in which event information is relevant for the receiving

*Comment* Traffic direction that is relevant to information indicated in a message

*Comment* Time interval between two consecutive message transmissions

*Type* [V2xFac\\_ActionIdType](#page-48-0) *Comment* Action identifier

*Type* [V2xFac\\_TerminationType](#page-54-0)

*Type* [V2xFac\\_ReferencePositionType](#page-48-1)

*Type* [V2xFac\\_RelevanceDistanceType](#page-54-1)

ITS-S

*Type* [V2xFac\\_RelevanceTrafficDirectionType](#page-55-2)

*Comment* estimation of how long the event may persist

*Comment* Station type information of the originating ITS-S

*Description* ManagementContainer as defined in ETSI EN 302 637-3. Values for data elements within this

54 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

structure shall be used according that document.

*Type* uint64

*Type* uint64

**mentContainerType** d

*Elements*

*Kind* Structure

*Name* V2xFac\_ManagementContainerType

<span id="page-53-0"></span>presence

actionId

detectionTime

referenceTime

termination

eventPosition

relevanceDistance

validityDuration

transmissionInterval

stationType

*Variation* –

c*()*

*Available via* Rte\_V2xFac\_Type.h

relevanceTrafficDirection

*Type* uint32

*Type* uint16

*Type* uint8

**[SWS\_V2xFac\_00240] Definition of ImplementationDataType V2xFac\_Termina-**

**[SWS\_V2xFac\_00200] Definition of ImplementationDataType V2xFac\_Relevance**

<span id="page-54-0"></span>0x01 –

<span id="page-54-1"></span>0x00 less than 50 m

0x01 less than 100 m

0x02 less than 200 m

0x03 less than 500 m

0x04 less than 1000 m

0x05 less than 5 km

0x06 less than 10 km

0x07 over 10 km

**tionType** d

c*()*

*Range*

*Name* V2xFac\_TerminationType

*Available via* Rte\_V2xFac\_Type.h

V2XFAC\_TERMINATION\_ ISCANCELLATION

V2XFAC\_TERMINATION\_

*Description* Enumeration of Termination as defined inETSI EN 302 637-3.

ISNEGATION

*Name* V2xFac\_RelevanceDistanceType

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

OVER\_10\_KM

RELEVANCEDISTANCE\_ LESS\_THAN\_50\_M

RELEVANCEDISTANCE\_ LESS\_THAN\_100\_M

RELEVANCEDISTANCE\_ LESS\_THAN\_200\_M

RELEVANCEDISTANCE\_ LESS\_THAN\_500\_M

RELEVANCEDISTANCE\_ LESS\_THAN\_1000\_M

RELEVANCEDISTANCE\_ LESS\_THAN\_5\_KM

RELEVANCEDISTANCE\_ LESS\_THAN\_10\_KM

RELEVANCEDISTANCE\_

*Description* Enumeration of DE\_RelevanceDistance as defined in ETSI TS 102 894-2.

55 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Range* 0x00 Cancellation

*Kind* Type *Derived from* uint8

*Variation* –

**DistanceType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*()*

*Available via* Rte\_V2xFac\_Type.h

<span id="page-55-2"></span>0x00 all traffic directions

0x01 upstream traffic

0x02 downstream traffic

0x03 opposite traffic

**[SWS\_V2xFac\_00201] Definition of ImplementationDataType V2xFac\_Relevance**

**TrafficDirectionType** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

**mentContainerPresenceType** d

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SituationContainerType

<span id="page-55-0"></span>presence

*Kind* Bitfield *Derived from* uint8

*Variation* –

**ContainerType** d

*Elements*

*Kind* Structure

*Range*

c*()*

*Elements*

c*()*

*Name* V2xFac\_RelevanceTrafficDirectionType

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ALL\_ TRAFFIC\_DIRECTIONS

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ UPSTREAM\_TRAFFIC

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ DOWNSTREAM\_TRAFFIC

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ OPPOSITE\_TRAFFIC

*Name* V2xFac\_ManagementContainerPresenceType

*Description* Presence flags for V2xFac\_ManagementContainerType

*Description* Enumeration of DE\_RelevanceTrafficDirection as defined in ETSI TS 102 894-2.

**[SWS\_V2xFac\_00202] Definition of ImplementationDataType V2xFac\_Manage-**

*Kind Name Mask Description*

**[SWS\_V2xFac\_00073] Definition of ImplementationDataType V2xFac\_Situation**

*Type* [V2xFac\\_SituationContainerPresenceType](#page-56-0)

56 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Mark optional childs present or not 5

bit termination 0x08 Bit 3: Optional child present bit relevanceDistance 0x04 Bit 2: Optional child present bit relevanceTrafficDirection 0x02 Bit 1: Optional child present

bit transmissionInterval 0x01 Bit 0 (LSB): Optional child

<span id="page-55-1"></span>present

4

*Comment* Quality level of the information provided by the ITS-S application

informationQuality

eventType

linkedCause

eventHistory

*Name* V2xFac\_SituationContainerPresenceType

*Description* Presence flags for V2xFac\_SituationContainerType

*Type* uint8

*Size* 23

*Comment* –

*Variation* –

c*()*

*Elements*

c*()*

**toryType** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventHistoryType

<span id="page-56-1"></span>count

values

*Kind* Structure

*Type* uint8

*Type* [V2xFac\\_CauseCodeType](#page-51-1)

*Type* [V2xFac\\_CauseCodeType](#page-51-1)

*Type* [V2xFac\\_EventHistoryType](#page-56-1)

structure shall be used according that document.

*Comment* EventHistory

*Comment* Encoded value of a traffic event type

*Comment* Encoded value of a traffic event type

*Description* SituationContainer as defined in ETSI EN 302 637-3. Values for data elements within this

**[SWS\_V2xFac\_00203] Definition of ImplementationDataType V2xFac\_Situation**

*Kind Name Mask Description*

**[SWS\_V2xFac\_00075] Definition of ImplementationDataType V2xFac\_EventHis-**

*Comment* Number of valid elements within array.

5

57 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* Array of [V2xFac\\_EventPointType](#page-57-0)

bit linkedCause 0x02 Bit 1: Optional child present

<span id="page-56-0"></span>present

bit eventHistory 0x01 Bit 0 (LSB): Optional child

4

**[SWS\_V2xFac\_00076] Definition of ImplementationDataType V2xFac\_EventPoint**

*Type* [V2xFac\\_EventPointPresenceType](#page-57-1) *Comment* Mark optional childs present or not

*Type* [V2xFac\\_DeltaReferencePositionType](#page-44-3) *Comment* Offset position of a detected event point.

event point.

*Description* DF\_EventPoint as defined in ETSI TS 102 894-2. Values for data elements within this structure

**[SWS\_V2xFac\_00204] Definition of ImplementationDataType V2xFac\_EventPoint**

58 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-57-1"></span>bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child

present

*Comment* Time travelled by the detecting ITS-S since the previous detected

*Comment* Information quality of the detection for this event point.

*Description* DF\_EventHistory as defined in ETSI TS 102 894-2.

*Variation* –

c*()*

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointType

<span id="page-57-0"></span>presence

eventPosition

eventDeltaTime

informationQuality

*Type* uint16

*Type* uint8

shall be used according that document.

*Elements Kind Name Mask Description*

*Kind* Structure

*Variation* –

**PresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c*()*

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointPresenceType

*Description* Presence flags for V2xFac\_EventPointType

**[SWS\_V2xFac\_00077] Definition of ImplementationDataType V2xFac\_Location**

*Type* [V2xFac\\_LocationContainerPresenceType](#page-59-1) *Comment* Mark optional childs present or not

*Comment* Moving speed of a detected event

*Comment* The heading direction of the event

*Description* LocationContainer as defined in ETSI EN 302 637-3. Values for data elements within this

**[SWS\_V2xFac\_00241] Definition of ImplementationDataType V2xFac\_RoadType**

59 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-58-1"></span>0x00 Urban road without structural

0x01 Urban road with structural

0x02 Non-urban road without structural

0x03 Non-urban road with structural

separation to opposite lanes.

separation to opposite lanes.

separation to opposite lanes.

separation to opposite lanes.

*Type* [V2xFac\\_SpeedType](#page-47-0)

*Type* [V2xFac\\_HeadingType](#page-47-1)

*Type* [V2xFac\\_TracesType](#page-59-2) *Comment* One or more paths

*Type* [V2xFac\\_RoadTypeType](#page-58-1)

*Comment* Type of a road segment.

structure shall be used according that document.

**ContainerType** d

*Elements*

*Kind* Structure

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c*()*

**Type** d

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RoadTypeType

V2XFAC\_ROADTYPE\_

V2XFAC\_ROADTYPE\_ URBAN\_WITHSTRUC-TURALSEPARATIONTOOP-

V2XFAC\_ROADTYPE\_ NONURBAN\_

V2XFAC\_ROADTYPE\_ ONURBAN\_WITHSTRUC-TURALSEPARATIONTOOP-

NOSTRUCTURALSEPARA-TIONTOOPPOSITELANES

*Description* Enumeration of DE\_RoadType as defined in ETSI TS 102 894-2.

POSITELANES

POSITELANES

NOSTRUCTURALSEPARA-TIONTOOPPOSITELANES

URBAN\_

*Name* V2xFac\_LocationContainerType

<span id="page-58-0"></span>presence

eventSpeed

traces

roadType

eventPositionHeading

**[SWS\_V2xFac\_00205] Definition of ImplementationDataType V2xFac\_TracesType**

*Comment* Number of valid elements within array.

**[SWS\_V2xFac\_00206] Definition of ImplementationDataType V2xFac\_Location**

*Kind Name Mask Description*

**[SWS\_V2xFac\_00078] Definition of ImplementationDataType V2xFac\_Alacarte**

*Type* [V2xFac\\_AlacarteContainerPresenceType](#page-61-0) *Comment* Mark optional childs present or not

*Comment* The lane position of the event position

5

60 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit eventSpeed 0x04 Bit 2: Optional child present bit eventPositionHeading 0x02 Bit 1: Optional child present

bit roadType 0x01 Bit 0 (LSB): Optional child

<span id="page-59-1"></span>present

*Type* Array of [V2xFac\\_PathHistoryType](#page-48-2)

*Description* DF\_Traces as defined in ETSI TS 102 894-2. Size of the Array shall be 7.

c*()*

d

c*()*

*Elements*

c*()*

*Elements*

*Name* V2xFac\_TracesType

*Available via* Rte\_V2xFac\_Type.h

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

**ContainerType** d

*Elements*

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AlacarteContainerType

<span id="page-59-0"></span>presence

lanePosition

impactReduction

*Type* sint8

<span id="page-59-2"></span>count

values

*Name* V2xFac\_LocationContainerPresenceType

*Description* Presence flags for V2xFac\_LocationContainerType

*Type* uint8

*Size* 7

*Comment* –

*Kind* Structure

*Variation* –

4 *Type* [V2xFac\\_ImpactReductionContainerType](#page-61-1)

*Type* [V2xFac\\_PositioningSolutionTypeType](#page-60-0)

*Type* [V2xFac\\_StationaryVehicleContainerType](#page-64-0)

**[SWS\_V2xFac\_00207] Definition of ImplementationDataType V2xFac\_Positioning**

*Description* AlacarteContainer as defined in ETSI EN 302 637-3. Values for data elements within this

structure shall be used according that document.

*Comment* Indicates the ambient temperature at the event position

geographical position

*Comment* Indicates the positioning technology being used to estimate a

<span id="page-60-0"></span>0x00 No GNSS

0x01 Global Navigation Satellite

0x03 GNSS and dead reckoning

0x04 Differential GNSS and dead

0x02 Differential GNSS

0x05 dead reckoning

System

reckoning

*Comment* – externalTemperature

positioningSolution

stationaryVehicle

*Name* V2xFac\_PositioningSolutionTypeType

SGNSS

DGNSS

DR

*Available via* Rte\_V2xFac\_Type.h

V2XFAC\_POSITIONING-SOLUTIONTYPE\_NO\_ POSITIONING\_SOLUTION

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

V2XFAC\_POSITIONING-SOLUTIONTYPE\_ SGNSSPLUSDR

V2XFAC\_POSITIONING-SOLUTIONTYPE\_ DGNSSPLUSDR

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

*Description* Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2.

61 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Variation* –

**SolutionTypeType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*()*

c*()*

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Comment* –

*Type* sint8

present

**[SWS\_V2xFac\_00208] Definition of ImplementationDataType V2xFac\_Alacarte**

<span id="page-61-0"></span>*Kind Name Mask Description*

**[SWS\_V2xFac\_00079] Definition of ImplementationDataType V2xFac\_ImpactRe-**

bit lanePosition 0x20 Bit 5: Optional child present bit impactReduction 0x10 Bit 4: Optional child present bit externalTemperature 0x08 Bit 3: Optional child present bit roadWorks 0x04 Bit 2: Optional child present bit positioningSolution 0x02 Bit 1: Optional child present

bit stationaryVehicle 0x01 Bit 0 (LSB): Optional child

*Comment* Height of left longitudinal carrier of the vehicle from base to top

*Comment* Height of right longitudinal carrier of the vehicle from base to top

longitudinal carrier of vehicle

longitudinal carrier of vehicle

empty load vehicle

5

62 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Indicates the perpendicular inter-distance of neighbouring pillar

*Comment* Indicates the perpendicular distance from the centre of mass of an

*Type* [V2xFac\\_PositionOfPillarsType](#page-62-0)

*Comment* Distance from the centre of vehicle front bumper to the front of the left

*Comment* Distance from the centre of vehicle front bumper to the front of the right

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

**ductionContainerType** d

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Elements*

c*()*

*Elements*

*Name* V2xFac\_AlacarteContainerPresenceType

*Description* Presence flags for V2xFac\_AlacarteContainerType

*Name* V2xFac\_ImpactReductionContainerType

<span id="page-61-1"></span>heightLonCarrLeft

heightLonCarrRight

posLonCarrLeft

posLonCarrRight

positionOfPillars

posCentMass

wheelBaseVehicle

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

4

of vehicle

making

*Type* [V2xFac\\_PositionOfOccupantsType](#page-63-0)

*Comment* Perpendicular distance between front and rear axle of the wheel base

*Comment* The smallest circular turn (i.e. U-turn) that the vehicle is capable of

*Comment* Perpendicular distance between the vehicle front line of the bounding box and the front wheel axle in 10 centimetres

*Comment* indicates whether a in vehicle seat is occupied at the moment when the impactReduction is generated

*Comment* This DE includes whether an ITS message is transmitted as request

from ITS-S or a response transmitted from ITS-S after receiving

*Comment* Mass of an empty loaded vehicle in multiple of 100 kg

request from other ITS-Ss

*Type* [V2xFac\\_RequestResponseIndicationType](#page-63-1)

*Description* ImpactReductionContainer as defined in ETSI EN 302 637-3. Values for data elements within this

**[SWS\_V2xFac\_00209] Definition of ImplementationDataType V2xFac\_PositionOf**

*Comment* Number of valid elements within array.

63 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Description* DF\_PositionOfPillars as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

structure shall be used according that document.

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

requestResponseIndication

positionOfOccupants

turningRadius

posFrontAx

vehicleMass

*Variation* –

*Kind* Structure

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

**PillarsType** d

*Elements*

c*()*

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PositionOfPillarsType

<span id="page-62-0"></span>count

values

*Type* uint8

*Size* 3

*Comment* –

*Type* Array of uint8

**[SWS\_V2xFac\_00210] Definition of ImplementationDataType V2xFac\_PositionOf**

<span id="page-63-0"></span>*Kind Name Mask Description*

bit row1LeftOccupied 0x80000 Bit 19: row 1 left occupied bit row1RightOccupied 0x40000 Bit 18: row 1 right occupied bit row1MidOccupied 0x20000 Bit 17: row 1 mid occupied bit row1NotDetectable 0x10000 Bit 16: row 1 not detectable bit row1NotPresent 0x8000 Bit 15: row 1 not present bit row2LeftOccupied 0x4000 Bit 14: row 2 left occupied bit row2RightOccupied 0x2000 Bit 13: row 2 right occupied bit row2MidOccupied 0x1000 Bit 12: row 2 mid occupied bit row2NotDetectable 0x800 Bit 11: row 2 not detectable bit row2NotPresent 0x400 Bit 10: row 2 not present bit row3LeftOccupied 0x200 Bit 9: row 3 left occupied bit row3RightOccupied 0x100 Bit 8: row 3 right occupied bit row3MidOccupied 0x80 Bit 7: row 3 mid occupied bit row3NotDetectable 0x40 Bit 6: row 3 not detectable bit row3NotPresent 0x20 Bit 5: row 3 not present bit row4LeftOccupied 0x10 Bit 4: row 4 left occupied bit row4RightOccupied 0x08 Bit 3: row 4 right occupied bit row4MidOccupied 0x04 Bit 2: row 4 mid occupied bit row4NotDetectable 0x02 Bit 1: row 4 not detectable

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

<span id="page-63-1"></span>0x01 Response

**[SWS\_V2xFac\_00242] Definition of ImplementationDataType V2xFac\_Request**

*Description* BitString DE\_PositionOfOccupants as defined in ETSI TS 102 894-2.

**OccupantsType** d

*Elements*

*Kind* Bitfield *Derived from* uint32

*Variation* –

c*()*

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RequestResponseIndicationType

REQUEST

RESPONSE

V2XFAC\_REQUESTRE-SPONSEINDICATION\_

V2XFAC\_REQUESTRE-SPONSEINDICATION\_

*Range* 0x00 Request

*Description* Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2.

64 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**ResponseIndicationType** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PositionOfOccupantsType

**[SWS\_V2xFac\_00081] Definition of ImplementationDataType V2xFac\_Stationary**

*Type* [V2xFac\\_StationaryVehicleContainerPresenceType](#page-65-0)

*Comment* Duration in minutes of a vehicle being stationary

*Comment* Additional information to describe causes of the stationary vehicle

*Comment* Provides information related to the identification of a vehicle

*Comment* Mark optional childs present or not

*Type* [V2xFac\\_StationarySinceType](#page-64-1)

*Type* [V2xFac\\_CauseCodeType](#page-51-1)

*Comment* Number of occupants in a vehicle

*Type* [V2xFac\\_VehicleIdentificationType](#page-66-0)

*Comment* Type of energy being used and stored *Description* StationaryVehicleContainer as defined in ETSI EN 302 637-3. Values for data elements within this

**[SWS\_V2xFac\_00216] Definition of ImplementationDataType V2xFac\_Stationary**

5

65 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-64-1"></span>0x00 less than 1 minute

0x01 less than 2 minutes

0x02 less than 15 minutes

0x03 equal or greater 15 minutes

*Type* [V2xFac\\_EnergyStorageType](#page-65-1)

structure shall be used according that document.

**VehicleContainerType** d

*Kind* Structure

*Variation* –

*Kind* Type *Derived from* uint8

c*()*

**SinceType** d

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_StationarySinceType

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

STATIONARYSINCE\_ LESS\_THAN\_1\_MINUTE

STATIONARYSINCE\_ LESS\_THAN\_2\_MINUTES

STATIONARYSINCE\_ LESS\_THAN\_15\_MINUTES

STATIONARYSINCE\_ EQUAL\_OR\_

GREATER\_15\_MINUTES

*Description* Enumeration of DE\_StationarySince as defined in ETSI TS 102 894-2.

*Elements*

*Name* V2xFac\_StationaryVehicleContainerType

stationarySince

stationaryCause

numberOfOccupants

vehicleIdentification

energyStorageType

*Type* uint8

<span id="page-64-0"></span>presence

4

**[SWS\_V2xFac\_00217] Definition of ImplementationDataType V2xFac\_Energy**

<span id="page-65-1"></span>*Kind Name Mask Description*

bit diesel 0x04 Bit 2: diesel bit gasoline 0x02 Bit 1: gasoline

**[SWS\_V2xFac\_00218] Definition of ImplementationDataType V2xFac\_Stationary**

*Kind Name Mask Description*

66 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit stationarySince 0x20 Bit 5: Optional child present bit stationaryCause 0x10 Bit 4: Optional child present bit carryingDangerousGoods 0x08 Bit 3: Optional child present bit numberOfOccupants 0x04 Bit 2: Optional child present bit vehicleIdentification 0x02 Bit 1: Optional child present

bit energyStorageType 0x01 Bit 0 (LSB): Optional child

<span id="page-65-0"></span>present

*Description* BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2.

*Name* V2xFac\_StationaryVehicleContainerPresenceType

*Description* Presence flags for V2xFac\_StationaryVehicleContainerType

bit hydrogenStorage 0x40 Bit 6: hydrogen storage bit electricEnergyStorage 0x20 Bit 5: electric energy storage bit liquidPropaneGas 0x10 Bit 4: liquid propane gas bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

bit ammonia 0x01 Bit 0 (LSB): ammonia

*Variation* –

**StorageType** d

*Elements*

c*()*

*Elements*

c*()*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Available via* Rte\_V2xFac\_Type.h

**VehicleContainerPresenceType** d

c*()*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EnergyStorageType

**[SWS\_V2xFac\_00230] Definition of ImplementationDataType V2xFac\_Vehicle**

*Type* [V2xFac\\_VehicleIdentificationPresenceType](#page-66-1)

*Comment* Mark optional childs present or not

*Comment* World Manufacturer Identifier (WMI)

*Comment* Vehicle Descriptor Section (VDS) *Description* DF\_VehicleIdentification as defined in ETSI TS 102 894-2. Values for data elements within this

**[SWS\_V2xFac\_00223] Definition of ImplementationDataType V2xFac\_Vehicle**

*Kind Name Mask Description*

**[SWS\_V2xFac\_00243] Definition of ImplementationDataType V2xFac\_WmiNum-**

*Comment* Number of valid elements within array.

5

67 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit wmiNumber 0x02 Bit 1: Optional child present

<span id="page-66-1"></span>present

bit vds 0x01 Bit 0 (LSB): Optional child

*Type* [V2xFac\\_WmiNumberType](#page-66-2)

*Type* [V2xFac\\_VdsType](#page-67-3)

structure shall be used according that document.

**IdentificationType** d

*Variation* –

*Elements*

c*()*

*Elements*

c*()*

**berType** d

*Elements*

*Kind* Structure

*Name* V2xFac\_VehicleIdentificationType

<span id="page-66-0"></span>presence

wmiNumber

*Name* V2xFac\_VehicleIdentificationPresenceType

*Description* Presence flags for V2xFac\_VehicleIdentificationType

*Type* uint8

*Size* 3

*Comment* –

*Type* Array of uint8

vds

*Available via* Rte\_V2xFac\_Type.h

**IdentificationPresenceType** d

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_WmiNumberType

<span id="page-66-2"></span>count

values

*Kind* Structure

*Kind* Bitfield *Derived from* uint8

*Variation* –

4

**[SWS\_V2xFac\_00244] Definition of ImplementationDataType V2xFac\_VdsType** d

*Comment* Number of valid elements within array.

**[SWS\_V2xFac\_00102] Definition of Port V2xFac\_DenBs provided by module V2x**

**[SWS\_V2xFac\_00105] Definition of Port V2xFac\_Vdp required by module V2xFac**

68 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Description* DE\_WMInumber as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

*Variation* –

c*()*

c*()*

**Fac** d

c*()*

d

<span id="page-67-0"></span>**8.7.4 Ports**

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VdsType

*Available via* Rte\_V2xFac\_Type.h

<span id="page-67-3"></span>count

values

*Type* uint8

*Size* 6

*Comment* –

*Kind* ProvidedPort *Interface* [V2xFacDenBs](#page-40-0)

*Kind* RequiredPort *Interface* [V2xFacVdp](#page-39-6)

*Description* Port for retrieving data from VDP application

*Description* Service port for DEN specific service requests

*Type* Array of uint8

*Description* DE\_VDS as defined in ETSI TS 102 894-2. Size of the Array shall be 6.

*Kind* Structure

*Variation* –

<span id="page-67-1"></span>**8.7.4.1 V2xFac\_DenBs**

*Name* V2xFac\_DenBs

*Variation* –

<span id="page-67-2"></span>**8.7.4.2 V2xFac\_Vdp**

*Variation* –

*Name* V2xFac\_Vdp

69 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

c*()*

<span id="page-69-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-69-1"></span>**9.1 CAM Generation and Transmission**

«module» SchM

V2xFac\_Vdp(V2xFac\_CoopAwarenessType vdpData)

V2xFac\_CaBs\_MainFunction()

**Figure 9.1: CAM Generation and Transmission**

70 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

«module» V2xFac

Compose CAM()

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

AUTOSAR CP R23-11

«module» V2xBtp

«module» V2xBtp

<span id="page-70-0"></span>**9.2 DENM Generation and Transmission**

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2X Application SW-C

alt Trigger DENM

alt Update DENM

alt Terminate DENM

«module» V2xFac

Compose DENM()

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

Update DENM()

Update DENM()

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

TriggerEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

UpdateEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

TerminateEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

**Figure 9.2: DENM Generation and Transmission**

71 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

«module» V2xDM

<span id="page-71-0"></span>**9.3 Message Reception**

«module» V2xBtp

«module» V2xFac

**Figure 9.3: Message Reception**

72 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2xFac\_RxIndication(const V2xFac\_RxParamsType\*, uint16, const uint8\*)

V2xDM\_V2xStackRxIndication(uint32, uint8\*, uint32)

<span id="page-72-0"></span>**10 Configuration specification**

<span id="page-72-1"></span>**10.1 How to read this chapter**

V2xFac.

<span id="page-72-3"></span>**10.2.1 Variants**

<span id="page-72-4"></span>**10.2.2 V2xFac**

**Included Containers**

COMPILE.c*[\(SRS\\_BSW\\_00345\)](#page-18-13)*

**Module Name** V2xFac

**Post-Build Variant Support** false

Chapter [10.2](#page-72-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[8\]](#page-13-9).

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-72-5"></span>**[SWS\_V2xFac\_00238]** dThe V2xFac module only supports VARIANT-PRE-

[V2xFacConfig](#page-77-2) 1 This container contains the configuration parameters and sub

[V2xFacGeneral](#page-73-1) 1 This container contains the general configuration parameters of

73 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the Vehicle-2-X Facilities

<span id="page-72-6"></span>containers of the AUTOSAR V2xFac module.

Chapter [10.3](#page-79-0) specifies published information of the module V2xFac.

<span id="page-72-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-20-0) and Chapter [8.](#page-30-0)

**SWS Item [ECUC\_V2xFac\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the V2xFac module.

**Container Name Multiplicity Scope / Dependency**

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xFac: EcucModuleDef

**Figure 10.1: ECU Configuration V2xFacilities**

+container +container

**Description** This container contains the general configuration parameters of the Vehicle-2-X

**Description** This parameter defines the schedule period of V2xFac\_CaBs\_MainFunction.Unit: [s]

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of V2xFac\_DenBs\_MainFunction.Unit: [s]

5

74 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Pre-compile time** X All Variants

+module

upperMultiplicity = 1 lowerMultiplicity = 0

V2xFacGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-73-0"></span>**10.2.3 V2xFacGeneral**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_V2xFac\_00002]**

**SWS Item [ECUC\_V2xFac\_00006]**

**Parameter Name** V2xFacCaBsMainFunctionPeriod

<span id="page-73-1"></span>Facilities

**Container Name** V2xFacGeneral **Parent Container** [V2xFac](#page-72-6)

**Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**SWS Item [ECUC\_V2xFac\_00005]**

**Parameter Name** V2xFacDenBsMainFunctionPeriod

4

**Link time** –

**Post-build time** –

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of V2xFac\_RxS\_MainFunction.Unit: [s]

**Link time** –

**Post-build time** –

**Description** This configuration value defines the station type information of the originating ITS-S, RoadSideUnit (15) not supported by AUTOSAR.

> V2XFAC\_ST\_BUS – V2XFAC\_ST\_CYCLIST –

> V2XFAC\_ST\_HEAVYTRUCK –

5

75 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

• true: enabled (ON) • false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_V2xFac\_00007] Parameter Name** V2xFacStationType **Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_V2xFac\_00004] Parameter Name** V2xFacDevErrorDetect **Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xFac\_00015] Parameter Name** V2xFacRxSMainFunctionPeriod

**Value Configuration Class**

4

<span id="page-75-0"></span>–

V2XFAC\_ST\_LIGHTTRUCK – V2XFAC\_ST\_MOPED – V2XFAC\_ST\_MOTORCYCLE – V2XFAC\_ST\_PASSENGERCAR – V2XFAC\_ST\_PEDESTRIAN –

V2XFAC\_ST\_TRAILER – V2XFAC\_ST\_TRAM – V2XFAC\_ST\_UNKNOWN –

**Link time** –

**Post-build time** –

**Description** Enable/disables the API for reading the version information of the V2xFac Module.

**Link time** –

**Post-build time** –

76 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

• true: enabled (ON) • false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

V2XFAC\_ST\_ SPECIALVEHICLES

**Default value** [V2XFAC\\_ST\\_UNKNOWN](#page-75-0)

**SWS Item [ECUC\_V2xFac\_00003] Parameter Name** V2xFacVersionInfoApi **Parent Container** [V2xFacGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

V2XFAC\_ST\_UNKNOWN: EcucEnumerationLiteralDef

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

+literal

V2xFacRxSMainFunctionPeriod: EcucFloatParamDef

V2XFAC\_ST\_CYCLIST: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOTORCYCLE: EcucEnumerationLiteralDef

+literal

+literal

+literal

V2XFAC\_ST\_BUS: EcucEnumerationLiteralDef

V2XFAC\_ST\_TRAILER: EcucEnumerationLiteralDef

V2XFAC\_ST\_TRAM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.2: ECU Configuration V2xFacGeneral**

77 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

AUTOSAR CP R23-11

V2XFAC\_ST\_PEDESTRIAN: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOPED: EcucEnumerationLiteralDef

V2XFAC\_ST\_PASSENGERCAR: EcucEnumerationLiteralDef

> V2XFAC\_ST\_LIGHTTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_HEAVYTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_SPECIALVEHICLES: EcucEnumerationLiteralDef

<span id="page-77-0"></span>**10.2.4 V2xFacConfig**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_V2xFac\_00011]**

**Description** This container contains the configuration parameters and sub containers of the

[V2xFacDmMsgConfig](#page-77-3) 1..\* This container contains the configuration of all messages that

+subContainer

**Figure 10.3: ECU Configuration V2xFacConfig**

**Description** This container contains the configuration of all messages that shall be passed on to the

**Link time** –

**Post-build time** –

**Description** This parameter contains the destination port identifier that references the V2x

5

78 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-77-3"></span>V2x Data Manager.

message.

shall be passed on to the V2x Data Manager.

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-77-2"></span>AUTOSAR V2xFac module.

**Container Name Multiplicity Scope / Dependency**

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** V2xFacConfig **Parent Container** [V2xFac](#page-72-6)

<span id="page-77-1"></span>**10.2.5 V2xFacDmMsgConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** –

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_V2xFac\_00012] Container Name** V2xFacDmMsgConfig **Parent Container** [V2xFacConfig](#page-77-2)

**SWS Item [ECUC\_V2xFac\_00013] Parameter Name** V2xFacDmPortId **Parent Container** [V2xFacDmMsgConfig](#page-77-3)

**Type** EcucIntegerParamDef

4

**Description** This parameter contains the message identifier related to the V2X message that can be

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

even if this is not intended by the standard.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

79 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

received on the associated BTP port as specified in ETSI ITS 102 894-2.

Note: Nothing precludes to use several message configurations to receive the same type of message on several BTP ports or several messages on the same BTP port,

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xFac\_00014] Parameter Name** V2xFacDmMsgRef **Parent Container** [V2xFacDmMsgConfig](#page-77-3)

**Description** Symbolic name reference to [V2xDMMessage]

**Type** Symbolic name reference to V2xDMMessage

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xFac\_00016] Parameter Name** V2xFacV2xMessageId **Parent Container** [V2xFacDmMsgConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Value Configuration Class**

V2xFacDmMsgRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

V2xFacDmPortId: EcucIntegerParamDef

V2xFacV2xMessageId: EcucIntegerParamDef

**Figure 10.4: ECU Configuration V2XFacDmMsgConfig**

80 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

For details refer to the chapter 10.3 "Published Information" in [\[8\]](#page-13-9).

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-79-0"></span>**10.3 Published Information**

AUTOSAR CP R23-11

V2xDMMessage: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from V2XDataManager)

<span id="page-80-0"></span>**A Not applicable requirements**

81 of 81 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

N/A