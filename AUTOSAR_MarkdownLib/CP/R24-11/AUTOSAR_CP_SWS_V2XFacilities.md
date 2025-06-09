• Rework of VDP service API for CAM

• Removal of useless data types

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

definitions

published

5

1 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Document Title** Specification of Vehicle-2-X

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

2 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

• Editorial Changes

• Initial Release

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

4 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[7.1 Startup behavior](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 General Format Specification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-16-1) . . . . . . . . . . . . . . . . . . 17 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-16-2) . . . . . . . . . . . . . . . . . . 17 [5.3 V2x Vehicle Data Provider](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 AUTOSAR V2xDM](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 AUTOSAR V2xBtp](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 AUTOSAR V2xM](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Authorisation Tickets and Pseudonyms](#page-15-3) . . . . . . . . . . . . . . . . . . 16

[1.1 Architectural overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Cooperative Awareness \(CA\)](#page-7-1) . . . . . . . . . . . . . . . . . . 8 [1.2.1.1 CA basic service in the AUTOSAR architecture](#page-7-2) . . . 8 [1.2.1.2 CA basic service functional architecture](#page-8-0) . . . . . . . 9 [1.2.2 Decentralized Environmental Notification \(DEN\)](#page-8-1) . . . . . . . 9 [1.2.2.1 DEN basic service in the AUTOSAR architecture](#page-8-2) . . 9 [1.2.2.2 DEN basic service functional architecture](#page-8-3) . . . . . . 9 [1.2.3 Vehicle Data Provider \(VDP\)](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [1.2.4 Local Dynamic Map \(LDM\)](#page-9-1) . . . . . . . . . . . . . . . . . . . 10 [1.2.5 Infrastructure to Vehicle Information \(IVI\)](#page-9-2) . . . . . . . . . . . 10 [1.2.5.1 IVI service in the AUTOSAR architecture](#page-9-3) . . . . . . . 10 [1.2.5.2 IVI service functional architecture](#page-10-0) . . . . . . . . . . . 11 [1.2.6 Road and Lane Topology \(RLT\) service](#page-10-1) . . . . . . . . . . . . 11 [1.2.6.1 RLT service in the AUTOSAR architecture](#page-10-2) . . . . . . 11 [1.2.6.2 RLT service functional architecture](#page-10-3) . . . . . . . . . . 11 [1.2.7 Traffic Light Maneuver \(TLM\) service](#page-11-0) . . . . . . . . . . . . . 12 [1.2.7.1 TLM service in the AUTOSAR architecture](#page-11-1) . . . . . . 12 [1.2.7.2 TLM service functional architecture](#page-11-2) . . . . . . . . . . 12

**Contents**

[7.3 CA Functional Specification](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 CA Initialization, Activation and Deactivation](#page-22-2) . . . . . . . . . 23 [7.3.2 CAM Generation, Sending and Frequency Management](#page-23-0) . . . 24 [7.3.3 CAM Generation Frequency Management for RSU ITS-Ss](#page-24-0) . 25 [7.3.4 CAM Time Requirement](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [7.3.5 CAM Format Specification](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [7.3.6 Others](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.4 DEN Functional Specification](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.4.1 DEN Initialization](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.4.2 DENM Transmission Management](#page-27-3) . . . . . . . . . . . . . . . 28 [7.4.3 DENM Reception Management](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.4.4 DENM Repetition](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.5 DENM Keep Alive Forwarding \(KAF\)](#page-28-2) . . . . . . . . . . . . . . 29 [7.4.6 DENM Format Specification](#page-28-3) . . . . . . . . . . . . . . . . . . 29 [7.5 Message Reception Functional Specification](#page-31-0) . . . . . . . . . . . . . . . 32 [7.6 Path History](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.7 Error Classification](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.7.1 Development Errors](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.7.2 Runtime Errors](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.7.3 Production Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.7.4 Extended Production Errors](#page-32-3) . . . . . . . . . . . . . . . . . . . 33 [7.8 Security Events](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[8 API specification](#page-33-0) 34

5 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[8.1 Imported types](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2 Type definitions](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.1 V2xFac\\_RxParamsType](#page-33-3) . . . . . . . . . . . . . . . . . . . . . 34 [8.2.2 V2xFac\\_TxParamsType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [8.3 Function definitions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.1 V2xFac\\_Init](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.2 V2xFac\\_GetVersionInfo](#page-36-2) . . . . . . . . . . . . . . . . . . . . . 37 [8.3.3 V2xFac\\_V2xM\\_PreparePseudonymChange](#page-37-0) . . . . . . . . . 38 [8.3.4 V2xFac\\_V2xM\\_CommitPseudonymChange](#page-38-0) . . . . . . . . . . 39 [8.3.5 V2xFac\\_V2xM\\_AbortPseudonymChange](#page-39-0) . . . . . . . . . . . 40 [8.3.6 V2xFac\\_V2xM\\_SetTGenCamDcc](#page-39-1) . . . . . . . . . . . . . . . 40 [8.3.7 V2xFac\\_V2xM\\_SetCaBsOperation](#page-40-0) . . . . . . . . . . . . . . . 41 [8.4 Callback notifications](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.4.1 V2xFac\\_RxIndication](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . 42 [8.5 Scheduled functions](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5.1 V2xFac\\_CaBs\\_MainFunction](#page-42-1) . . . . . . . . . . . . . . . . . . 43 [8.5.2 V2xFac\\_DenBs\\_MainFunction](#page-42-2) . . . . . . . . . . . . . . . . . 43 [8.5.3 V2xFac\\_RxS\\_MainFunction](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [8.6 Expected interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.1 Mandatory interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.2 Optional interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.7 Service Interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[8.7.1 Sender-Receiver-Interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . 45 [8.7.1.1 V2xFacVdp](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.7.1.2 V2xFacVdpBasicLFC](#page-45-0) . . . . . . . . . . . . . . . . . . 46 [8.7.2 Client-Server-Interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.7.2.1 V2xFacDenBs](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [8.7.3 Implementation Data Types](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [8.7.3.1 V2xFac specific Implementation DataTypes](#page-49-1) . . . . . 50 [8.7.3.2 Common Implementation DataTypes](#page-51-0) . . . . . . . . . 52 [8.7.3.3 CAM specific Implementation DataTypes](#page-56-0) . . . . . . . 57 [8.7.3.4 DENM specific Implementation DataTypes](#page-66-0) . . . . . . 67 [8.7.4 Ports](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.4.1 V2xFac\\_DenBs](#page-83-1) . . . . . . . . . . . . . . . . . . . . . 84 [8.7.4.2 V2xFac\\_Vdp](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.4.3 V2xFac\\_VdpBasicLFC](#page-84-0) . . . . . . . . . . . . . . . . . 85

[9 Sequence diagrams](#page-85-0) 86

[10 Configuration specification](#page-88-0) 89

[A Not applicable requirements](#page-97-0) 98

[B History of Specification Items](#page-98-0) 99

[R24-11.](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [B.1.1 Added Specification Items in R24-11](#page-98-2) . . . . . . . . . . . . . . 99 [B.1.2 Changed Specification Items in R24-11](#page-99-0) . . . . . . . . . . . . 100 [B.1.3 Deleted Specification Items in R24-11](#page-99-1) . . . . . . . . . . . . . 100

[R23-11.](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [B.2.1 Added Specification Items in R23-11](#page-100-1) . . . . . . . . . . . . . . 101 [B.2.2 Changed Specification Items in R23-11](#page-107-0) . . . . . . . . . . . . 108 [B.2.3 Deleted Specification Items in R23-11](#page-107-1) . . . . . . . . . . . . . 108

[B.1 Specification Item History of this document compared to AUTOSAR](#page-98-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-100-0)

6 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[10.1 How to read this chapter](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2 Containers and configuration parameters](#page-88-2) . . . . . . . . . . . . . . . . . 89 [10.2.1 Variants](#page-88-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.2 V2xFac](#page-88-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.3 V2xFacGeneral](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2.4 V2xFacConfig](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2.5 V2xFacDmMsgConfig](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . 95 [10.3 Published Information](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[9.1 CAM Generation and Transmission](#page-85-1) . . . . . . . . . . . . . . . . . . . . 86 [9.2 DENM Generation and Transmission](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [9.3 Message Reception](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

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

7 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

and on lower V2xBtp module, and provides services tot the V2xDM module.

The V2xFac module implements the basic services CA and DEN for transmission. For

Each type of message can be systematically discarded based on the configuration.

The CA basic service is a facilities layer entity that operates the CAM protocol.

The CA basic service generates and sends CAMs to other ITS-Ss or it receives CAMs from ITS-Ss and provides their payload to the V2xDM module (see [\[1\]](#page-13-2) chapter 4).

The CA basic service uses the services provided by the protocol entities of the lower

Upon receiving a CAM, the CA basic service makes the content of the CAM available

Selected sets of data of the received CAMs are given to the upper Application layer by

It may interface with the AUTOSAR application layer in order to collect relevant infor-

8 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

9 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

10 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

11 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

TOSAR is implemented via a generic service (see [8.5.3\)](#page-43-0).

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

TOSAR is implemented via a generic service (see [8.5.3\)](#page-43-0).

<span id="page-11-0"></span>**1.2.7 Traffic Light Maneuver (TLM) service**

SPATEM available to the V2X Applications.

<span id="page-11-2"></span>**1.2.7.2 TLM service functional architecture**

and interfaces to other facilities and layers.

sub-functions

Decode SPATEM header

SPATEM reception management

<span id="page-11-1"></span>**1.2.7.1 TLM service in the AUTOSAR architecture**

TOSAR is implemented via a generic service (see [8.5.3\)](#page-43-0).

The TLM service is a facilities layer entity that provides receiving of SPATEMs.

header before providing their payload to the V2xDM module (see [\[6\]](#page-13-7) chapter 5).

The TLM service receives SPATEMs from Infrastructure ITS-Ss and checks their

Upon receiving a SPATEM payload, the V2xDM module makes selected content of the

Since these messages do not require any separate processing, their reception in AU-

The TLM service is part of the Application Support domain of the Facilities Layer according to ETSI TS 103 301 [\[6\]](#page-13-7) which shows the functional blocks of the TLM services

For receiving SPATEMs, the TLM service part of the V2xFac shall provide the following

12 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

13 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-13-9"></span>[8] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-13-13"></span>[12] General Requirements on Basic Software Modules

<span id="page-13-14"></span>[13] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

port Protocols; Sub-part 1: Basic Transport Protocols

AUTOSAR\_FO\_TR\_Glossary

Basic Service

cations

<span id="page-13-8"></span>[7] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

Part 2: Position and Time management (PoTi); Release 2

cations; Basic Set of Applications; Local Dynamic Map (LDM)

<span id="page-13-2"></span>[1] EN 302 637-2 V1.4.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2: Specification of Cooperative Awareness

<span id="page-13-3"></span>[2] TS 102 894-1 V1.1.1: Intelligent Transport Systems (ITS); Users and applications requirements; Part 1: Facility layer structure, functional requirements and specifi-

<span id="page-13-4"></span>[3] EN 302 637-3 V1.3.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 3: Specifications of Decentralized Environ-

<span id="page-13-5"></span>[4] EN 302 890-2 v0.0.3: Intelligent Transport System (ITS); Facilities layer function;

<span id="page-13-6"></span>[5] EN 302 895 Ver. 1.1.1: Intelligent Transport Systems (ITS); Vehicular Communi-

<span id="page-13-7"></span>[6] TS 103 301 V1.2.1: Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Facilities layer protocols and communication re-

<span id="page-13-12"></span>[11] EN 302 636-5-1 V2.1.1: Vehicular Communication; Geonetworking; Part 5: Trans-

<span id="page-13-15"></span>[14] TS 102 894-2 V1.3.1: Intelligent Transport Systems (ITS); Users and applications

14 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

requirements; Applications and facilities layer common data dictionary

<span id="page-13-16"></span>[15] Car 2 Car Communication Consortium; Basic System Profile release 1.3

<span id="page-14-1"></span>[16] SAE J2945/1\_201603: On-Board System Requirements for V2V Safety Commu-

<span id="page-14-2"></span>[17] EN 302 636-4-1 V1.3.1: Vehicular Communication; Geonetworking; Part 4 Geographical addressing and forwarding for point-to-point and point-to-multipoint com-

AUTOSAR provides a General Specification on Basic Software modules [\[8\]](#page-13-9), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

15 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

munications; Sub-part 1: Media-Independent Functionality

nications

also valid for V2xFac.

<span id="page-14-0"></span>**3.2 Related specification**

quired specification for V2xFac.

<span id="page-15-0"></span>**4 Constraints and assumptions**

Car-2-Car-Consortium and C-Roads platform.

<span id="page-15-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

16 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

The EcuM [\[10\]](#page-13-11) initializes the V2xFac module by calling V2xFac\_Init specified in [8.3.1.](#page-36-1)

The V2xFac module retrieves vehicle relevant data from the VDP application by using

The V2xFac module provides the Client-Server-Interface V2xFacDenBs for using the DEN basic service. The operations TriggerEvent, UpdateEvent or TerminateEvent are

After having checked the validity of their header, the V2xFac module delivers the payload of the received messages to the V2xDM module. The V2xFac module assumes an interface for message reception (see [SWS\_V2xFac\_00092]) to be provided by the

The V2xFac module assumes a transmit request primitive (V2xBtp\_Transmit [\[11\]](#page-13-12), see

17 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the Sender-Receiver-Interface V2xFacVdp (see [SWS\_V2xFac\_00094]).

The V2xFac module assumes a request primitive (see [SWS\_V2xFac\_00092]) to be

18 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

[\[SWS\\_V2xFac\\_00106\]](#page-32-5)

[\[SWS\\_V2xFac\\_00238\]](#page-88-5)

[\[SWS\\_V2xFac\\_20313\]](#page-22-5)

[\[SWS\\_V2xFac\\_00006\]](#page-22-6)

[\[SWS\\_V2xFac\\_00307\]](#page-27-4)

[\[SWS\\_V2xFac\\_20259\]](#page-31-5)

[\[SWS\\_V2xFac\\_00029\]](#page-28-4)

[\[SWS\\_V2xFac\\_20318\]](#page-30-1)

[\[SWS\\_V2xFac\\_00004\]](#page-22-3) [\[SWS\\_V2xFac\\_00008\]](#page-23-1) [\[SWS\\_V2xFac\\_00010\]](#page-23-2) [\[SWS\\_V2xFac\\_00014\]](#page-23-3) [\[SWS\\_V2xFac\\_00019\]](#page-25-2) [\[SWS\\_V2xFac\\_00116\]](#page-22-4) [\[SWS\\_V2xFac\\_20168\]](#page-25-3) [\[SWS\\_V2xFac\\_20185\]](#page-31-3) [\[SWS\\_V2xFac\\_20215\]](#page-31-4) [\[SWS\\_V2xFac\\_20256\]](#page-26-0) [\[SWS\\_V2xFac\\_20257\]](#page-30-0) [\[SWS\\_V2xFac\\_20297\]](#page-24-1)

[\[SWS\\_V2xFac\\_20444\]](#page-21-1) [\[SWS\\_V2xFac\\_20445\]](#page-21-2)

[\[SWS\\_V2xFac\\_20215\]](#page-31-4) [\[SWS\\_V2xFac\\_20291\]](#page-24-2)

[\[SWS\\_V2xFac\\_20285\]](#page-25-4) [\[SWS\\_V2xFac\\_20286\]](#page-26-1) [\[SWS\\_V2xFac\\_20287\]](#page-26-2) [\[SWS\\_V2xFac\\_20288\]](#page-26-3) [\[SWS\\_V2xFac\\_20289\]](#page-26-4) [\[SWS\\_V2xFac\\_20302\]](#page-28-5) [\[SWS\\_V2xFac\\_20303\]](#page-29-0) [\[SWS\\_V2xFac\\_20304\]](#page-29-1) [\[SWS\\_V2xFac\\_20305\]](#page-29-2) [\[SWS\\_V2xFac\\_20306\]](#page-29-3) [\[SWS\\_V2xFac\\_20307\]](#page-30-2) [\[SWS\\_V2xFac\\_20308\]](#page-30-3)

[\[SWS\\_V2xFac\\_00001\]](#page-21-3) [\[SWS\\_V2xFac\\_00004\]](#page-22-3) [\[SWS\\_V2xFac\\_00008\]](#page-23-1) [\[SWS\\_V2xFac\\_00009\]](#page-23-4) [\[SWS\\_V2xFac\\_00010\]](#page-23-2) [\[SWS\\_V2xFac\\_00011\]](#page-23-5) [\[SWS\\_V2xFac\\_00014\]](#page-23-3) [\[SWS\\_V2xFac\\_00015\]](#page-23-6) [\[SWS\\_V2xFac\\_00016\]](#page-24-3) [\[SWS\\_V2xFac\\_00019\]](#page-25-2) [\[SWS\\_V2xFac\\_00116\]](#page-22-4) [\[SWS\\_V2xFac\\_00231\]](#page-20-1) [\[SWS\\_V2xFac\\_00247\]](#page-21-4) [\[SWS\\_V2xFac\\_00248\]](#page-22-7) [\[SWS\\_V2xFac\\_00294\]](#page-24-4) [\[SWS\\_V2xFac\\_00295\]](#page-24-5) [\[SWS\\_V2xFac\\_00296\]](#page-24-6) [\[SWS\\_V2xFac\\_00301\]](#page-20-2) [\[SWS\\_V2xFac\\_00303\]](#page-31-6) [\[SWS\\_V2xFac\\_00306\]](#page-43-3) [\[SWS\\_V2xFac\\_20292\]](#page-26-5) [\[SWS\\_V2xFac\\_20297\]](#page-24-1)

[\[SWS\\_V2xFac\\_00001\]](#page-21-3) [\[SWS\\_V2xFac\\_00004\]](#page-22-3) [\[SWS\\_V2xFac\\_00025\]](#page-27-5) [\[SWS\\_V2xFac\\_00027\]](#page-27-6) [\[SWS\\_V2xFac\\_00232\]](#page-20-3) [\[SWS\\_V2xFac\\_00247\]](#page-21-4) [\[SWS\\_V2xFac\\_00248\]](#page-22-7) [\[SWS\\_V2xFac\\_00301\]](#page-20-2) [\[SWS\\_V2xFac\\_00303\]](#page-31-6) [\[SWS\\_V2xFac\\_00306\]](#page-43-3)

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

19 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

messages with valid postion and time

generate traces and path histories

functionality for generating traces and

applications to deactivate transmission of CAMs

Modules shall check passed API

[\[SWS\\_V2xFac\\_00247\]](#page-21-4) [\[SWS\\_V2xFac\\_00248\]](#page-22-7) [\[SWS\\_V2xFac\\_00301\]](#page-20-2) [\[SWS\\_V2xFac\\_00303\]](#page-31-6) [\[SWS\\_V2xFac\\_00305\]](#page-43-4) [\[SWS\\_V2xFac\\_00306\]](#page-43-3)

[\[SWS\\_V2xFac\\_00247\]](#page-21-4) [\[SWS\\_V2xFac\\_00248\]](#page-22-7) [\[SWS\\_V2xFac\\_00301\]](#page-20-2) [\[SWS\\_V2xFac\\_00303\]](#page-31-6)

[\[SWS\\_V2xFac\\_00247\]](#page-21-4) [\[SWS\\_V2xFac\\_00248\]](#page-22-7) [\[SWS\\_V2xFac\\_00301\]](#page-20-2) [\[SWS\\_V2xFac\\_00303\]](#page-31-6)

[\[SWS\\_V2xFac\\_00306\]](#page-43-3)

[\[SWS\\_V2xFac\\_00306\]](#page-43-3)

[\[SWS\\_V2xFac\\_00300\]](#page-20-4)

4

**Table 6.1: Requirements Tracing**

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_V2xFac\_0xxxx) are module specific

• SWS items starting with a leading 2 (SWS\_V2xFac\_2xxxx) are inherited from

20 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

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

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00741](#page-18-2)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-19-0)

message ID given via configuration.

message ID in the ITS header and BTP port.

are also possible and left to implementors decisionc

<span id="page-20-1"></span>**[SWS\_V2xFac\_00231]**

<span id="page-20-3"></span>**[SWS\_V2xFac\_00232]**

<span id="page-20-4"></span>**[SWS\_V2xFac\_00300]**

<span id="page-20-2"></span>**[SWS\_V2xFac\_00301]**

in this document.

The V2xFac module operates the transmission part of the basic services Cooperative

In reception, it checks the validity of the header of the received messages before pro-

dThe V2xFac module shall implement the transmission part of CA Basic Service as

dThe V2xFac module shall implement the transmission part of DEN Basic Service as

dThe V2xFac module shall check the validity of the header of the received Facilities messages based on its configuration which shall define the association of Facilities

Incoming messages are passed to the V2xDm if configured. The V2xFac is responsible to ensure that a message is discarded if the receiving port does not match the expected

Dedicated services for certain messages (such as DenBs) might define additional validity checks for the incoming messages. The V2xFac is responsible to ensure that a

Additional verifications on ITS header fields such as for instance on Station ID in the scope of misbehavior detection or the consistence with supported protocol versions

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_-](#page-19-2)

dThe V2xFac module shall check the validity of the header of received CAM, DENM, IVIM, MAPEM and SPATEM as specified in [\[1\]](#page-13-2), [\[3\]](#page-13-4) and [\[6\]](#page-13-7) unless specified otherwise

21 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

message is discarded if it is categorized as invalid by its dedicated service.

[10003,](#page-19-2) [SRS\\_V2X\\_10004](#page-19-3)

Awareness (CA) and Decentralized Environmental Notification (DEN).

specified in [\[1\]](#page-13-2) unless specified otherwise in this documentc

specified in [\[3\]](#page-13-4) unless specified otherwise in this documentc

Facilities messages received on standardized ports as specificied in [SWS\_V2xFac\_00247] shall respect the one on one mapping between ports and

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_-](#page-19-2)

Service Message ID in ITS header Rx/Tx

[10003,](#page-19-2) [SRS\\_V2X\\_10004](#page-19-3)

 CA CAM Rx and Tx DEN DENM Rx and Tx RLT MAPEM Rx only TLM SPATEM Rx only IVI IVIM Rx only

The V2xFac module shall only support these messages in association to these BTP ports.

dFor a stationary vehicle, the system shall report the last estimated heading value.c

dAt system shutdown, the system shall store the last heading value and the corre-

At system start-up, the system shall report the heading value based on this stored heading value and the current gear position, until the vehicle is no longer stationary.c

dThe function V2xFac\_Init (refer to chapter 8.3.2) of the V2xFac shall initialize

22 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Message IDs or be discarded.c

<span id="page-21-4"></span>**[SWS\_V2xFac\_00247]**

<span id="page-21-1"></span>**[SWS\_V2xFac\_20444]**

<span id="page-21-2"></span>**[SWS\_V2xFac\_20445]**

<span id="page-21-0"></span>**7.1 Startup behavior**

<span id="page-21-3"></span>**[SWS\_V2xFac\_00001]**

*Upstream requirements:* [SRS\\_V2X\\_00190](#page-18-3)

*Upstream requirements:* [SRS\\_V2X\\_00190](#page-18-3)

sponding gear position (forward, neutral or backward).

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741](#page-18-2)

the internal states of the V2xFac module.c

Standardised BTP port

d

c

number

Note: The function V2xFac\_Init shall not be called before the Vehicle-2-X Management

dThe function V2xFac\_Init shall initialize the basic services CA and DEN for transmis-

dThe data elements which constitute the content of the CAM and DENM shall be com-

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_-](#page-19-2)

dThe path history shall be cleared when the sending functionality is enabled via the

dCA basic service initialization shall enable the transmission of CAM messages.c

23 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

[10003,](#page-19-2) [SRS\\_V2X\\_10004](#page-19-3)

dThe header format of received messages shall be compliant to [\[14\]](#page-13-15).c

(V2xM) is initialized by the Electronic Control Unit Manager (EcuM).

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_00010](#page-18-4)

sion and the reception service for all message types as per configuration.c

<span id="page-22-3"></span>**[SWS\_V2xFac\_00004]**

<span id="page-22-5"></span>**[SWS\_V2xFac\_20313]**

<span id="page-22-7"></span>**[SWS\_V2xFac\_00248]**

pliant to [\[14\]](#page-13-15).c

<span id="page-22-0"></span>**7.2 General Format Specification**

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-18-4)

<span id="page-22-1"></span>**7.3 CA Functional Specification**

V2xFac\_V2xM\_SetCaBsOperation API.c

*Upstream requirements:* [SRS\\_V2X\\_00214](#page-18-5)

<span id="page-22-2"></span>**7.3.1 CA Initialization, Activation and Deactivation**

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

For details see [\[1\]](#page-13-2) chapter 6.1.

<span id="page-22-4"></span>**[SWS\_V2xFac\_00116]**

<span id="page-22-6"></span>**[SWS\_V2xFac\_00006]**

<span id="page-23-1"></span>**[SWS\_V2xFac\_00008]**

<span id="page-23-4"></span>**[SWS\_V2xFac\_00009]**

value T\_GenCamMax.

<span id="page-23-2"></span>**[SWS\_V2xFac\_00010]**

<span id="page-23-5"></span>**[SWS\_V2xFac\_00011]**

value 0.c

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

For details see [\[1\]](#page-13-2) chapter 5.3.5 and [\[15\]](#page-13-16).c

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

For details see [\[1\]](#page-13-2) chapter 6.1.3c

For CAM reception See [7.5.](#page-31-0)

<span id="page-23-3"></span>**[SWS\_V2xFac\_00014]**

<span id="page-23-6"></span>**[SWS\_V2xFac\_00015]**

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

V2xBtp\_Transmit() (see [\[SWS\\_V2xFac\\_00092\]](#page-43-5)).c

For details see [\[1\]](#page-13-2) chapter 6.1.3c

dThe function V2xFac\_Init shall initialize the parameter T\_GenCam\_DCC [\[1\]](#page-13-2) needed

dThe function V2xFac\_Init shall initialize the parameter T\_GenCam [\[1\]](#page-13-2) to the default

dThe function V2xFac\_Init shall initialize the parameter N\_GenCam [\[1\]](#page-13-2) to the default

dThe function V2xFac\_Init shall initialize the parameter T\_CheckCamGen [\[1\]](#page-13-2) to the

dThe CA basic service shall periodically generate CAMs controlled by a CAM fre-

dThe generated CAMs shall be transmitted by the V2xBtp using the API function

24 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

default value equal to the configuration parameter T\_GenCamMin [\[1\]](#page-13-2).

<span id="page-23-0"></span>**7.3.2 CAM Generation, Sending and Frequency Management**

quency management (For details see [\[1\]](#page-13-2) chapter 6.1.3 and [\[14\]](#page-13-15).)c

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

for the frequency management for CAMs according to T\_GenCamMax [\[1\]](#page-13-2).

<span id="page-24-3"></span>**[SWS\_V2xFac\_00016]**

<span id="page-24-4"></span>**[SWS\_V2xFac\_00294]**

<span id="page-24-5"></span>**[SWS\_V2xFac\_00295]**

<span id="page-24-6"></span>**[SWS\_V2xFac\_00296]**

<span id="page-24-1"></span>**[SWS\_V2xFac\_20297]**

<span id="page-24-2"></span>**[SWS\_V2xFac\_20291]**

mation are available.c

by AUTOSAR.

[cation\(\)](#page-41-2).c

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00291](#page-18-6)

checks shall use a value of 0,5 m/s.c

generation rules checks shall use a value of 4 meters.c

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

quency Management shall be set to 3 for the V2xFac module.c

<span id="page-24-0"></span>**7.3.3 CAM Generation Frequency Management for RSU ITS-Ss**

eration rules checks shall use a value of 4◦

dThe CA basic service shall receive CAMs via the callback function [V2xFac\\_RxIndi-](#page-41-2)

dThe MAX\_DANGLE [\[15\]](#page-13-16) representing the delta angle (in degrees) between two gen-

dThe MAX\_DDISTANCE [\[15\]](#page-13-16) representing the delta distance (in meters) between two

dThe MAX\_DSPEED [\[15\]](#page-13-16) representing the delta speed between two generation rules

dThe adjustable N\_GenCam parameter (see [\[1\]](#page-13-2)) specified in the CAM Generation Fre-

dThe V2xFac module shall transmit CAM messages as long as position and time infor-

Generation of CA messages for road side units (RSU-ITS) is currently not supported

25 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

.c

<span id="page-25-0"></span>**7.3.4 CAM Time Requirement**

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00010](#page-18-4)

vehicle + 20 ms deviation for transmitting vehicle).

+ 200 ms deviation for transmitting RSU).

<span id="page-25-1"></span>**7.3.5 CAM Format Specification**

See [\[1\]](#page-13-2) Annex A: ASN.1 specification of CAM

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

either of the following conditions is fulfilled:

parameter in [\[16\]](#page-14-1), Appendix A.5).

See [\[1\]](#page-13-2) chapter 7

See [\[14\]](#page-13-15) Annex A, Annex B

<span id="page-25-4"></span>**[SWS\_V2xFac\_20285]**

dThe CAM generation shall follow time requirements according to [\[1\]](#page-13-2) chapter 6.1.5 and

dThe V2xFac module shall check the timestamp in the security envelope compared to the reception time and accept only CAMs in the last time of 2 seconds and other

Due to the tolerance of the ITS station times and allowed clock deviation in [\[15\]](#page-13-16), the V2xFac module shall accept messages coming from the future compared to ego vehicle

• up to a maximum of 40 ms for vehicles (20 ms estimated deviation from ego

• up to a maximum of 220 ms for RSUs (20 ms estimated deviation from ego vehicle

For details about CAM data format refer to to the following ETSI documents:

dThe path history field inside the CAM low frequency (LF) container shall contain a PathHistory data element covering a distance of at least 200 m (K\_PHDISTANCE\_M

An exception to the minimum covered distance by PathHistory shall be only made if

26 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

See [\[1\]](#page-13-2) Annex B: Description for data elements and data frames

<span id="page-25-2"></span>**[SWS\_V2xFac\_00019]**

<span id="page-25-3"></span>**[SWS\_V2xFac\_20168]**

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-18-4)

messages within the last time of 10 minutes.

[\[15\]](#page-13-16).c

clock:

c

• the vehicle has not yet physically covered the distance with its current pseudonym

• the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send PathHistory information covering a

dThe V2xFac module shall send PathDeltaTime in every PathPoint of the PathHistory. Therefore, the PathHistory shall describe a time-ordered list (newest point first) of ac-

dIn cases where the vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint shall still be updated with every

dWhen the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[14\]](#page-13-15)) the PathDeltaTime of the first PathPoint in the CAM

dThe V2xFac module shall use a Single Hop Broadcast (SHB) header on all CAM packets it sends. Therefore, the value of the transportType parameter shall be set to

27 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

tually travelled geographical locations, including current ego position.c

(e.g., after vehicle startup or right after pseudonym change when driving)

the PathHistory still does not reach 200m.

dThe PathHistory in CAMs shall cover at most 500 m.c

distance below the 200 m lower limit.c

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

shall be fixed to the maximum value.c

*Upstream requirements:* [SRS\\_V2X\\_00711](#page-18-1)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-18-4)

dThe traffic class value for CAM messages shall be set to 2.c

<span id="page-26-1"></span>**[SWS\_V2xFac\_20286]**

<span id="page-26-2"></span>**[SWS\_V2xFac\_20287]**

<span id="page-26-3"></span>**[SWS\_V2xFac\_20288]**

<span id="page-26-4"></span>**[SWS\_V2xFac\_20289]**

<span id="page-26-5"></span>**[SWS\_V2xFac\_20292]**

<span id="page-26-0"></span>**[SWS\_V2xFac\_20256]**

CAM.c

0x50c

<span id="page-27-0"></span>**7.3.6 Others**

<span id="page-27-4"></span>**[SWS\_V2xFac\_00307]**

emitter of this CAM message.

<span id="page-27-2"></span>**7.4.1 DEN Initialization**

<span id="page-27-5"></span>**[SWS\_V2xFac\_00025]**

<span id="page-27-6"></span>**[SWS\_V2xFac\_00027]**

[V2xFacDenBs](#page-46-2).

*Upstream requirements:* [SRS\\_V2X\\_00741](#page-18-2)

<span id="page-27-3"></span>**7.4.2 DENM Transmission Management**

*Upstream requirements:* [SRS\\_V2X\\_00741](#page-18-2)

For details see [\[3\]](#page-13-4) chapter 8.2.1.6c

*Upstream requirements:* [SRS\\_V2X\\_00232](#page-18-8)

V2xM\_SetTollingZoneInformation API.

V2xM\_SetTollingZoneInformation API.c

<span id="page-27-1"></span>**7.4 DEN Functional Specification**

received DENM content to the ITS-S applications.

dUpon receiving a CAM message, the V2xFac module checks the station type of the

As an exception to the normal message handling, if the station type in the CAM message indicates an RSU, before discarding the message, the V2xFac module shall provide the position and the radius of the protected zone to the V2xM module through the

If several CAM messages from the same RSU (same station Id) are received in sequence, the CAM messages shall be discarded without calling again the

As defined in ETSI documents (See [\[3\]](#page-13-4) chapter 5.2) the DEN basic service is a facilities layer entity that implements the DEN protocol. It interfaces with ITS-S applications in order to receive the application request for DENM transmission and to provide the

dThe function V2xFac\_Init shall initialize an empty originating ITS-S message table.

dThe DEN basic service is triggered by the V2x-Application via its service operations TriggerEvent, UpdateEvent or TerminateEvent from the service interface

28 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

The function parameter "EventID" given by the above mentioned operations shall be

dIn between two consequent DENM updates, a DENM may be repeated by the DEN

KAF functionality for the DEN basic service as defined by ETSI is not supported.

For details about DENM data format refer to to the following ETSI documents:

dThe path history field inside the DEN messages shall contain Trace data elements covering a distance of at least 600 m (K\_PHDISTANCE\_M parameter in [\[16\]](#page-14-1), Appendix

29 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

mapped by the DEN basic service to the actionID generated for DENMs.

For details see [\[3\]](#page-13-4) chapter 5.3 and 8.2c

<span id="page-28-0"></span>**7.4.3 DENM Reception Management**

*Upstream requirements:* [SRS\\_V2X\\_00301](#page-18-9)

<span id="page-28-2"></span>**7.4.5 DENM Keep Alive Forwarding (KAF)**

See [\[3\]](#page-13-4) Annex A: ASN.1 specification of DENM

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

See [\[3\]](#page-13-4) Annex B: Description for data elements and data frames

For details see [\[3\]](#page-13-4) chapter 6.1.2.3c

See [\[3\]](#page-13-4) chapter 5.3 and 8.3

See [\[14\]](#page-13-15) Annex A, Annex B

<span id="page-28-5"></span>**[SWS\_V2xFac\_20302]**

A.5).

See [\[3\]](#page-13-4) chapter 7,

<span id="page-28-3"></span>**7.4.6 DENM Format Specification**

<span id="page-28-1"></span>**7.4.4 DENM Repetition**

<span id="page-28-4"></span>**[SWS\_V2xFac\_00029]**

basic service.

See [7.5.](#page-31-0)

An exception to the minimum covered distance by Traces shall be only made if either

(e.g., after vehicle startup or right after pseudonym change when driving)

• the vehicle has not yet physically covered the distance with its current pseudonym

• the maximum number of PathPoints is used while the overall length covered by

Only in the above two cases the vehicle may send Traces information covering a dis-

dThe V2xFac module shall use the DENM traces as follow: The PathDeltaTime shall be sent in every PathPoint in the first DENM traces element. Therefore, the first element of the traces shall describe a time-ordered list (newest point first) of actually travelled

dThe PathDeltaTime data elements of the PathPoints in the first DENM traces element

dIn cases where the event detecting vehicle does not move, i.e. PathPoint position information does not change, the PathDeltaTime of the first PathPoint of the first DENM

NOTE: This is only the case for stationary events where the detecting vehicle is identical to the event, e.g. a stationary vehicle warning. For dynamic events, e.g. dangerous situations, or events, where the event is not identical to the vehicle, e.g. adverse

30 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

geographical locations leading to the event position, including event position.c

of the following conditions is fulfilled:

tance below the 600 m lower limit.c

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

weather warning, this is not the case.

shall only be updated if the DENM is updated.c

traces element shall still be updated with every DEN\_Update.c

<span id="page-29-0"></span>**[SWS\_V2xFac\_20303]**

<span id="page-29-1"></span>**[SWS\_V2xFac\_20304]**

<span id="page-29-2"></span>**[SWS\_V2xFac\_20305]**

<span id="page-29-3"></span>**[SWS\_V2xFac\_20306]**

the PathHistory still does not reach 200m.

dThe Traces in the DENMs shall cover at most 1000 m.c

<span id="page-30-2"></span>**[SWS\_V2xFac\_20307]**

<span id="page-30-3"></span>**[SWS\_V2xFac\_20308]**

<span id="page-30-1"></span>**[SWS\_V2xFac\_20318]**

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

*Upstream requirements:* [SRS\\_V2X\\_00693](#page-18-7)

shall not include the PathDeltaTime.c

*Upstream requirements:* [SRS\\_V2X\\_00318](#page-18-10)

the Design Method One as specified in [\[16\]](#page-14-1), Appendix A.5.

• *K\_PHALLOWABLEERROR\_M = 0.47 m*, where *PH\_ActualError < K\_PHALLOWABLEERROR\_M*

• Maximum distance between concise path points, *K\_PH\_CHORDLENGTHTHRESHOLD = 22.5 m/s*

• *K\_PHSMALLDELTAPHI\_R = 1 degree*

great-circle or orthodromic distance calculation:

• *REarthMeridian = 6378.137 km*

*PH\_ActualChordLength =*

<span id="page-30-0"></span>**[SWS\_V2xFac\_20257]**

c

*+ sin(lat1)sin(lat2)]*

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-18-4)

• *K\_PH\_MAXESTIMATEDRADIUS = REarthMeridian*

dWhen the V2xFac module is stationary for a duration longer than the maximum value of PathDeltaTime (specified in [\[14\]](#page-13-15)) the PathDeltaTime of the first PathPoint in the DENM shall be set to this maximum value and a new PathPoint shall be created.c

dAdditional PathHistory elements may be present in the DENM traces. However, unlike the first element, these shall describe alternative routes to the event location. These routes may or may not be available at the time of detecting the event. In the alternative routes, the PathPoints shall be position-ordered (i.e. shortest-path routes) and they

dThe traces and path histories used by the V2xFac module shall be generated using

(according to IUGG - International Union of Geodesy and Geophysics), used for

dThe V2xFac module shall use GeoBroadcast (GBC) headers on all DENM packets it

31 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

sends. Therefore, the value of the transportType parameter shall be set to 0x40c

*REarthMeridian \* cos-1[cos(lat1)cos(lat2)cos(long1 - long2)*

The V2xFac module shall use the generation method with the following settings:

<span id="page-31-5"></span>**[SWS\_V2xFac\_20259]**

specified in [\[17\]](#page-14-2), Annex H.c

<span id="page-31-6"></span>**[SWS\_V2xFac\_00303]**

<span id="page-31-1"></span>**7.6 Path History**

<span id="page-31-3"></span>**[SWS\_V2xFac\_20185]**

<span id="page-31-4"></span>**[SWS\_V2xFac\_20215]**

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-18-4)

ITS time information are availablec

<span id="page-31-2"></span>**7.7 Error Classification**

*Upstream requirements:* [SRS\\_V2X\\_00259](#page-18-11)

dThe V2xFac module shall set the maxPacketLifetime parameter of the packets transport parameters TxParams of all GBC packets to the minimum of ValidityDuration, RepetitionInterval and itsGnMaxPacketLifetime, with ValidityDuration and Repetition-Interval values as requested by the application and itsGnMaxPacketLifetime value as

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_-](#page-19-2)

dUpon receiving a message, the V2xFac module checks the validity and the consistency of the ITS header of the received messages, and, if the header is consistent and

The payload of the received messages shall be sent to the V2xDM module via the

dFacilities layer shall clear the own station's path history cache (used to fill into new

dTraces and path history data shall only be generated when position confidence and

Section "Error Handling" of the document [\[8\]](#page-13-9) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

32 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

messages) when the security entity changes its pseudonym identity.c

*Upstream requirements:* [SRS\\_V2X\\_00010,](#page-18-4) [SRS\\_V2X\\_00291](#page-18-6)

<span id="page-31-0"></span>**7.5 Message Reception Functional Specification**

[10003,](#page-19-2) [SRS\\_V2X\\_10004](#page-19-3)

callback function V2xDM\_V2xStackRxIndication().c

valid, makes the payload of the message available to the V2xDM module.

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dIn case development error detection is enabled for the V2xFac module, the V2xFac module shall check API parameters for validity and report detected errors to the DET.c

<span id="page-32-6"></span>**[SWS\_V2xFac\_00031] Definiton of development errors in module V2xFac** d

*Type of error Related error code Error value* API service called with wrong parameter V2XFAC\_E\_PARAM 0x01 API service called with invalid pointer V2XFAC\_E\_PARAM\_POINTER 0x02 V2xFac initialization failed V2XFAC\_E\_INIT\_FAILED 0x03

33 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2XFAC\_E\_UNINIT 0x04

BSW modules.

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-18-12)

API function called before the V2xFac module has

been fully initialized

<span id="page-32-1"></span>**7.7.2 Runtime Errors**

There are no runtime errors.

<span id="page-32-2"></span>**7.7.3 Production Errors**

<span id="page-32-4"></span>**7.8 Security Events**

There are no production errors.

<span id="page-32-3"></span>**7.7.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

c

<span id="page-32-0"></span>**7.7.1 Development Errors**

<span id="page-32-5"></span>**[SWS\_V2xFac\_00106]**

<span id="page-33-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-33-5"></span>**[SWS\_V2xFac\_00032] Definition of imported datatypes of module V2xFac** d

V2x\_GeneralTypes.h V2x\_GnLongPositionVectorType V2x\_GeneralTypes.h V2x\_GnPacketTransportType V2x\_GeneralTypes.h V2x\_GnUpperProtocolType V2x\_GeneralTypes.h V2x\_PseudonymType V2x\_GeneralTypes.h V2x\_SecProfileType V2x\_GeneralTypes.h V2x\_SecReportType

V2x\_GeneralTypes.h V2x\_TrafficClassIdType

<span id="page-33-6"></span>**[SWS\_V2xFac\_00034] Definition of datatype V2xFac\_RxParamsType** d

*Type* V2x\_GnAddressType

<span id="page-33-4"></span>of a BTP packet.

5

34 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Identifies the protocol entity at the ITS facilities layer at the destination

V2xBtp V2xBtp.h V2xBtp\_TxParamsType

Std\_Types.h Std\_VersionInfoType Rte\_V2xM\_Type.h V2xM\_PositionAndTimeType V2x\_GeneralTypes.h V2x\_GnAddressType V2x\_GeneralTypes.h V2x\_GnAreaShapeType V2x\_GeneralTypes.h V2x\_GnDestinationAreaType V2x\_GeneralTypes.h V2x\_GnDestinationType

<span id="page-33-1"></span>**8.1 Imported types**

V2x\_GeneralTypes

c

<span id="page-33-2"></span>**8.2 Type definitions**

*Kind* Structure

*Elements*

<span id="page-33-3"></span>**8.2.1 V2xFac\_RxParamsType**

*Name* V2xFac\_RxParamsType

destinationPort

destinationAddress

*Type* uint16

4 *Comment* Destination address for GeoUnicast packet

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

*Type* V2x\_GnDestinationAreaType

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

35 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* V2x\_TrafficClassIdType

*Type* V2x\_GnLongPositionVectorType

packet.

destinationArea

destinationType

sourcePositionVector

securityReport

certificateId

sspBits

sspLength

trafficClass

itsAid

*Available via* V2xFac.h

c

remPacketLifetime

*Description* Wraps GeoNetworking parameters from V2xBtp

<span id="page-35-0"></span>**8.2.2 V2xFac\_TxParamsType**

*Kind* Structure

*Name* V2xFac\_DenmMessageRootType

denm

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ItsPduHeaderType

<span id="page-35-1"></span>protocolVersion

messageId

stationId

*Available via* Rte\_V2xFac\_Type.h

*Type* uint8

*Type* uint8

*Type* uint32

shall be used according that document.

*Kind* Structure

itsPduHeader

<span id="page-35-3"></span>**[SWS\_V2xFac\_00069] Definition of datatype V2xFac\_DenmMessageRootType** d

*Type* [V2xFac\\_ItsPduHeaderType](#page-35-1) *Comment* Structure of the ItsPduHeader

*Type* [V2xFac\\_DenMsgType](#page-67-0)

structure shall be used according that document.

*Comment* Structure of the DEN data

*Description* DENM root message as defined in ETSI EN 302 637-3. Values for data elements within this

<span id="page-35-2"></span>**[SWS\_V2xFac\_00036] Definition of datatype V2xFac\_ItsPduHeaderType** d

*Comment* Type of the ITS message.

*Comment* Identifier of originating ITS-S

*Description* DF\_ItsPduHeader as defined in ETSI TS 102 894-2. Values for data elements within this structure

36 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Version of ITS message and/or communication protocol

temporary addition

temporary addition

*Elements*

c

*Elements*

c

<span id="page-36-0"></span>**8.3 Function definitions**

*Service Name* V2xFac\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xFac.h

<span id="page-36-2"></span>**8.3.2 V2xFac\_GetVersionInfo**

*Service ID [hex]* 0x02

*Return value* None

*Available via* V2xFac.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* V2xFac\_GetVersionInfo

*Syntax* void V2xFac\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-36-5"></span>**[SWS\_V2xFac\_00085]** dIf V2xFacDevErrorDetect is enabled:

V2XFAC\_E\_PARAM\_POINTER shall be reported to the DET module.c

)

c

c

*Syntax* void V2xFac\_Init (

)

*Description* Initializes the V2xFac module.

<span id="page-36-3"></span>**[SWS\_V2xFac\_00082] Definition of API function V2xFac\_Init** d

<span id="page-36-4"></span>**[SWS\_V2xFac\_00084] Definition of API function V2xFac\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code

37 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer.

<span id="page-36-1"></span>**8.3.1 V2xFac\_Init**

<span id="page-37-0"></span>**8.3.3 V2xFac\_V2xM\_PreparePseudonymChange**

*Service Name* V2xFac\_V2xM\_PreparePseudonymChange

)

*Syntax* Std\_ReturnType V2xFac\_V2xM\_PreparePseudonymChange (

*Parameters (in)* PseudonymPtr The Pseudonym provided by V2xM

*Return value* Std\_ReturnType E\_OK: operation successful

shall raise the development error V2XFAC\_E\_UNINIT.c

raise the development error V2XFAC\_E\_PARAM\_POINTER.c

**PseudonymChange** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

for packet transmission.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

<span id="page-37-1"></span>**[SWS\_V2xFac\_00086] Definition of API function V2xFac\_V2xM\_Prepare**

E\_NOT\_OK: pseudonym change rejected

const V2x\_PseudonymType\* PseudonymPtr

*Description* By this API primitive the V2xFac module gets an indication that the given Pseudonym and

<span id="page-37-2"></span>**[SWS\_V2xFac\_00136]** dThe function V2xFac\_V2xM\_PreparePseudonymChange shall prepare the setting of the pseudonym specific part of the StationId being used

<span id="page-37-3"></span>**[SWS\_V2xFac\_00137]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

<span id="page-37-4"></span>**[SWS\_V2xFac\_00138]** dIf development error detection is enabled: the function shall check the parameter PseudonymPtr for being valid. If the check fails, the function shall

38 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

hereby the StationId is about to be changed

<span id="page-38-0"></span>**8.3.4 V2xFac\_V2xM\_CommitPseudonymChange**

*Service Name* V2xFac\_V2xM\_CommitPseudonymChange

void )

*Syntax* Std\_ReturnType V2xFac\_V2xM\_CommitPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

the change is to be committed.

GeoNetworking Address for subsequent API calls.c

shall raise the development error V2XFAC\_E\_UNINIT.c

V2xFac\_V2xM\_PreparePseudonymChange.

**PseudonymChange** d

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

<span id="page-38-1"></span>**[SWS\_V2xFac\_00140] Definition of API function V2xFac\_V2xM\_Commit**

*Description* This function is called by the V2xM when all modules are OK with the pseudonym change and

<span id="page-38-2"></span>**[SWS\_V2xFac\_00141]** dThe function V2xFac\_V2xM\_CommitPseudonymChange shall set the pseudonym specific part of the GeoNetworking Address being used for packet transmission and clean the path history. V2xFac shall store the access of the

<span id="page-38-3"></span>**[SWS\_V2xFac\_00142]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

39 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

E\_NOT\_OK: operation failed

<span id="page-39-0"></span>**8.3.5 V2xFac\_V2xM\_AbortPseudonymChange**

*Service Name* V2xFac\_V2xM\_AbortPseudonymChange

void )

*Syntax* Std\_ReturnType V2xFac\_V2xM\_AbortPseudonymChange (

*Return value* Std\_ReturnType E\_OK: operation successful

and the change is to be rolled back.

**PseudonymChange** d

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

roll back the prepared pseudonym change.c

V2xFac\_V2xM\_PreparePseudonymChange.

<span id="page-39-1"></span>**8.3.6 V2xFac\_V2xM\_SetTGenCamDcc**

*Service Name* V2xFac\_V2xM\_SetTGenCamDcc

)

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Syntax* void V2xFac\_V2xM\_SetTGenCamDcc (

uint16 TGenCamDcc

shall raise the development error V2XFAC\_E\_UNINIT.c

<span id="page-39-2"></span>**[SWS\_V2xFac\_00144] Definition of API function V2xFac\_V2xM\_Abort**

*Description* This function is called by the V2xM when not all modules are OK with the pseudonym change

<span id="page-39-3"></span>**[SWS\_V2xFac\_00145]** dThe function V2xFac\_V2xM\_AbortPseudonymChange shall

<span id="page-39-4"></span>**[SWS\_V2xFac\_00146]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

Note: The function requires previous preparation of the pseudonym via an API call to

<span id="page-39-5"></span>**[SWS\_V2xFac\_00148] Definition of API function V2xFac\_V2xM\_SetTGenCamDcc**

5

40 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

E\_NOT\_OK: operation failed

4

*Description* By this API primitive the V2xFac module gets an indication of the current TGenCamDcc value.

<span id="page-40-1"></span>**[SWS\_V2xFac\_00149]** dThe function V2xFac\_V2xM\_SetTGenCamDcc shall set the

<span id="page-40-2"></span>**[SWS\_V2xFac\_00150]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

<span id="page-40-3"></span>**[SWS\_V2xFac\_00152] Definition of API function V2xFac\_V2xM\_SetCaBsOpera-**

*Description* By this API primitive the V2xFac module gets an indication of the current operation state of the

<span id="page-40-4"></span>**[SWS\_V2xFac\_00153]** dThe function V2xFac\_V2xM\_SetCaBsOperation shall enable

41 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Parameters (in)* TGenCamDcc The TGenCamDcc in [ms], provided by V2xM

*Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

TGenCamDcc for subsequent API calls.c

<span id="page-40-0"></span>**8.3.7 V2xFac\_V2xM\_SetCaBsOperation**

*Service Name* V2xFac\_V2xM\_SetCaBsOperation

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xFac\_V2xM.h

or disable the CA Basic Service.c

*Syntax* void V2xFac\_V2xM\_SetCaBsOperation (

CA Basic Service.

boolean OperationState

*Parameters (in)* OperationState FALSE: CaBs disabled TRUE: CaBs enbaled

shall raise the development error V2XFAC\_E\_UNINIT.c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**tion** d

c

<span id="page-41-4"></span>**[SWS\_V2xFac\_00154]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

<span id="page-41-3"></span>**[SWS\_V2xFac\_00088] Definition of callback function V2xFac\_RxIndication** d

<span id="page-41-2"></span>[const V2xFac\\_RxParamsType\\*](#page-33-4) ReceiveParams,

ReceiveParams Wraps RxIndication parameters Length Length of the data pointed by DataPtr.

DataPtr Payload of the received BTP packet.

*Description* This API primitive is called by the V2xBtp module providing the data and the GeoNetworking parameters of a received BTP packet to V2xFac module.

<span id="page-41-5"></span>**[SWS\_V2xFac\_00158]** dIf development error detection is enabled: the function shall check that the service V2xFac\_Init was previously called. If the check fails, the function

<span id="page-41-6"></span>**[SWS\_V2xFac\_00159]** dIf development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function

<span id="page-41-7"></span>**[SWS\_V2xFac\_00160]** dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise

42 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

shall raise the development error V2XFAC\_E\_UNINIT.c

This is a list of functions provided for other modules.

<span id="page-41-0"></span>**8.4 Callback notifications**

<span id="page-41-1"></span>**8.4.1 V2xFac\_RxIndication**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xFac.h

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* V2xFac\_RxIndication

*Syntax* void V2xFac\_RxIndication (

)

uint16 Length, const uint8\* DataPtr

shall raise the development error V2XFAC\_E\_UNINIT.c

the development error V2XFAC\_E\_PARAM\_POINTER.c

shall raise the development error V2XFAC\_E\_PARAM\_POINTER.c

<span id="page-42-0"></span>**8.5 Scheduled functions**

*Service ID [hex]* 0x0a

*Service ID [hex]* 0x0b

*Available via* SchM\_V2xFac.h

*Available via* SchM\_V2xFac.h

<span id="page-42-2"></span>**8.5.2 V2xFac\_DenBs\_MainFunction**

*Service Name* V2xFac\_DenBs\_MainFunction

*Syntax* void V2xFac\_DenBs\_MainFunction ( void )

*Description* This is the main processing function of the DEN basic service.

**tion** d

c

c

**Function** d

<span id="page-42-1"></span>**8.5.1 V2xFac\_CaBs\_MainFunction**

*Service Name* V2xFac\_CaBs\_MainFunction

*Syntax* void V2xFac\_CaBs\_MainFunction ( void )

*Description* This is the main processing function of the CA basic service

<span id="page-42-3"></span>**[SWS\_V2xFac\_00090] Definition of scheduled function V2xFac\_CaBs\_MainFunc-**

<span id="page-42-4"></span>**[SWS\_V2xFac\_00091] Definition of scheduled function V2xFac\_DenBs\_Main**

43 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-43-0"></span>**8.5.3 V2xFac\_RxS\_MainFunction**

*Upstream requirements:* [SRS\\_V2X\\_10001](#page-19-1)

*Service Name* V2xFac\_RxS\_MainFunction

*Service ID [hex]* 0x0c

<span id="page-43-3"></span>**[SWS\_V2xFac\_00306]**

chapter 7.5.c

the module.

**Fac** d

*Available via* SchM\_V2xFac.h

<span id="page-43-1"></span>**8.6 Expected interfaces**

<span id="page-43-2"></span>**8.6.1 Mandatory interfaces**

*Syntax* void V2xFac\_RxS\_MainFunction ( void )

**tion**

d

c

<span id="page-43-4"></span>**[SWS\_V2xFac\_00305] Definition of scheduled function V2xFac\_RxS\_MainFunc-**

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-18-1) [SRS\\_V2X\\_00741,](#page-18-2) [SRS\\_V2X\\_10001,](#page-19-1) [SRS\\_V2X\\_-](#page-19-2)

dThe function shall process the Facilities message reception service as described in

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-43-5"></span>**[SWS\_V2xFac\_00092] Definition of mandatory interfaces required by module V2x**

V2xBtp\_Transmit V2xBtp.h This API is called by the V2xFac module to request

5

44 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2xDM\_V2xStackRxIndication V2xDM.h Function is called by the underlying V2x stack to

sending a BTP-PDU to the peer BTP entity.

provide a V2x message to the V2x Data Manager

*Description* This is the main processing function of the Facilities message reception service.

[10003,](#page-19-2) [SRS\\_V2X\\_10004](#page-19-3)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

points on earth with the assumption that they are on

from V2xFac that receives this information via CAM

4

V2xM\_CalcDistance V2xM.h Calculates the distance between two geographical

V2xM\_CalcHeadingInTolerance V2xM.h Calculates if difference of heading values are within

V2xM\_GetPositionAndTime V2xM.h Provides the instantaneous position information. V2xM\_GetRefTimePtr V2xM.h Provides a pointer to the time reference of the

V2xM\_SetTollingZoneInformation V2xM.h Set available tolling zone information. This is done

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-44-4"></span>**[SWS\_V2xFac\_00093] Definition of optional interfaces requested by module V2x**

<span id="page-44-5"></span>**[SWS\_V2xFac\_00094]** dThe V2xFac requires an interface [V2xFacVdp\(\)](#page-45-1) as defined

45 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Det\_ReportError Det.h Service to report development errors.

elevation 0.

V2X-Stack.

messages.

a tolerance value

*API Function Header File Description*

*API Function Header File Description*

c

<span id="page-44-0"></span>**8.6.2 Optional interfaces**

<span id="page-44-1"></span>**8.7 Service Interfaces**

<span id="page-44-3"></span>**8.7.1.1 V2xFacVdp**

<span id="page-44-2"></span>**8.7.1 Sender-Receiver-Interfaces**

below to get data from the VDP application.c

of the module.

**Fac** d

c

<span id="page-45-7"></span>**[SWS\_V2xFac\_00095] Definition of SenderReceiverInterface V2xFacVdp** d

CAM triggered by the call of this service interface.

*Type* [V2xFac\\_BasicVehicleContainerHighFrequencyType](#page-57-0)

<span id="page-45-4"></span>**[SWS\_V2xFac\_00321] Reception of a New High Frequency Container** dWhen receiving a new High Frequency Container to generate a CAM, the V2X\_Facilities shall check the data element [vdpSendBasicLFC](#page-45-2) to verify if a Low Frequency container

<span id="page-45-5"></span>**[SWS\_V2xFac\_00322] Use last received Low Frequency Container on VDP request only** dThe contents of a CAM message is entirely under the responsibility of VDP. Hence, V2X\_Fac shall only include the last received Low Frequency Container if VDP requests it. Keeping the consistency between Low Frequency and High Fre-

<span id="page-45-6"></span>**[SWS\_V2xFac\_91609] Definition of SenderReceiverInterface V2xFacVdpBasic**

*Comment* Interface to provide the data structure of the V2xFac\_BasicVehicleContainerLowFrequencyType

*Type* [V2xFac\\_BasicVehicleContainerLowFrequencyType](#page-58-0)

46 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-45-1"></span>Set the boolean to TRUE if the BasicVehicleLowFrequencyContainer shall be sent with the next

*Name* V2xFacVdp

*IsService* false *Variation* –

*Data Elements*

c

**LFC** d

*Data Elements*

c

*Comment* Interface to receive data from VDP application.

<span id="page-45-2"></span>*Variation* – vdpSendBasicLFC *Type* boolean

*Variation* –

shall be sent as well with the next transmission.c

quency container is under the responsibility of VDP.c

<span id="page-45-3"></span>from the VDP application.

*Variation* –

vdpBasicLowFrequencyContainer

<span id="page-45-0"></span>**8.7.1.2 V2xFacVdpBasicLFC**

*Name* V2xFacVdpBasicLFC

*IsService* false *Variation* –

vdpData

ActionID provided for Update/Termination does not

<span id="page-46-6"></span>DENM couldn't be constructed

<span id="page-46-8"></span>**[SWS\_V2xFac\_00323] Low Frequency Container reception** dThis interface provide the low frequency data for the CAM message. It needs to be updated initially and afterwards when a parameter is changing within the data structure. It is important to provide this data structure BEFORE the CAM message is triggered with the call to the

The V2xFac module provides the Client-Server service Interface V2xFacDenBs to the application layer. The service Interface V2xFacDenBs shall implement the following

<span id="page-46-9"></span>**[SWS\_V2xFac\_00098]** dThe V2X\_Facilities shall provide an interface V2xFacDenBs as defined below to provide tha capability of event handling (triggering, updating and

> <span id="page-46-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

> > 5

47 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-46-5"></span>exist

4 E\_DENM\_TIME\_OUT DENM hasn't been sent before timeout of DENM

<span id="page-46-7"></span>has been reached

<span id="page-46-10"></span>**[SWS\_V2xFac\_00099] Definition of ClientServerInterface V2xFacDenBs** d

service interface [V2xFacVdp\(\)](#page-45-1)c

<span id="page-46-0"></span>**8.7.2 Client-Server-Interfaces**

<span id="page-46-1"></span>**8.7.2.1 V2xFacDenBs**

• TriggerEvent

• UpdateEvent

terminating DENMs).c

*Name* V2xFacDenBs

*Operation* TerminateEvent

*Mapped to API* – *Variation* –

*Parameters*

*IsService* true *Variation* –

*Possible Errors*

*Comment* Service of V2xFac module basic service DEN

2 E\_ACTION\_ID\_

3 E\_DENM\_

EventData

*Direction* IN

<span id="page-46-4"></span><span id="page-46-3"></span>NONEXISTENT

UNCONSTRUCTABLE

*Comment* Requests termination of an existing DENM ( see [11] chapter 4 and 5.4.1.4 )

*Type* [V2xFac\\_DenMsgType](#page-67-0)

• TerminateEvent

operations.

4

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

*Type* [V2xFac\\_GnDestinationAreaType](#page-50-0)

*Type* [V2xFac\\_TrafficClassIdType](#page-49-2)

*Type* [V2xFac\\_ActionIdType](#page-54-0)

[E\\_ACTION\\_ID\\_NONEXISTENT](#page-46-5) [E\\_DENM\\_UNCONSTRUCTABLE](#page-46-6)

*Comment* Requests creation of a new DENM ( see [11] chapter 4 and 5.4.1.2 )

*Type* [V2xFac\\_DenMsgType](#page-67-0)

*Comment* Pre-filled DENM message structure

*Comment* Duration of the DENM repetition in units of milliseconds 5

48 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* – DestinationArea

*Direction* IN

*Variation* – TrafficClass

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-46-7)

[E\\_NOT\\_OK](#page-46-4)

EventData

*Direction* IN

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

ActionID

*Possible Errors* [E\\_OK](#page-46-3)

*Operation* TriggerEvent

*Mapped to API* – *Variation* –

*Parameters*

*Comment* Pre-filled DENM message structure, including the ActionID from TriggerEvent

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

4

*Comment* Interval of DENM repetition in units of milliseconds

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

*Comment* Pre-filled DENM message structure, including the ActionID from TriggerEvent

*Comment* Duration of the DENM repetition in units of milliseconds

*Comment* Interval of DENM repetition in units of milliseconds

5

49 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

created by the DEN basic service to the requesting ITS-S application

*Type* [V2xFac\\_GnDestinationAreaType](#page-50-0)

*Type* [V2xFac\\_TrafficClassIdType](#page-49-2)

*Type* [V2xFac\\_ActionIdType](#page-54-0)

[E\\_DENM\\_UNCONSTRUCTABLE](#page-46-6)

*Comment* Requests update of an existing DENM ( see [11] chapter 4 and 5.4.1.3 )

*Type* [V2xFac\\_DenMsgType](#page-67-0)

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* – DestinationArea

*Direction* IN

*Variation* – TrafficClass

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-46-7)

[E\\_NOT\\_OK](#page-46-4)

EventData

*Direction* IN

*Variation* – RepetitionDuration *Type* uint32 *Direction* IN

*Variation* – RepetitionInterval *Type* uint16 *Direction* IN

*Variation* –

DestinationArea

ActionID

*Possible Errors* [E\\_OK](#page-46-3)

*Mapped to API* – *Variation* –

*Parameters*

*Operation* UpdateEvent

4

<span id="page-49-3"></span>**[SWS\_V2xFac\_00162] Definition of ImplementationDataType V2xFac\_Traffic**

50 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* GN traffic class of the DENM as defined in ETSI EN 302 636-4-1

*Comment* The DEN basic service returns the actionID or other applicable identifier

created by the DEN basic service to the requesting ITS-S application

*Type* [V2xFac\\_GnDestinationAreaType](#page-50-0)

*Type* [V2xFac\\_TrafficClassIdType](#page-49-2)

*Type* [V2xFac\\_ActionIdType](#page-54-0)

[E\\_ACTION\\_ID\\_NONEXISTENT](#page-46-5) [E\\_DENM\\_UNCONSTRUCTABLE](#page-46-6)

*Direction* IN

*Variation* – TrafficClass

*Direction* IN

*Variation* –

*Direction* OUT

*Variation* –

[E\\_DENM\\_TIME\\_OUT](#page-46-7)

<span id="page-49-1"></span>**8.7.3.1 V2xFac specific Implementation DataTypes**

[E\\_NOT\\_OK](#page-46-4)

ActionID

*Possible Errors* [E\\_OK](#page-46-3)

<span id="page-49-0"></span>**8.7.3 Implementation Data Types**

<span id="page-49-2"></span>*Name* V2xFac\_TrafficClassIdType

*Available via* Rte\_V2xFac\_Type.h

*Description* Traffic class for sending DENMs

c

c

**ClassIdType** d

*Kind* Type *Derived from* uint8

*Variation* –

<span id="page-50-2"></span>**[SWS\_V2xFac\_00163] Definition of ImplementationDataType V2xFac\_GnDestina-**

**tionAreaType** d

*Elements*

*Kind* Structure

*Name* V2xFac\_GnDestinationAreaType

<span id="page-50-0"></span>latitude

longitude

distanceA

distanceB

angle

shape

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

**ShapeType** d

*Range*

c

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_GnAreaShapeType

CIRCLE

RECT

*Available via* Rte\_V2xFac\_Type.h

ELLIPSE

V2XFAC\_GNAREASHAPE\_

V2XFAC\_GNAREASHAPE\_

V2XFAC\_GNAREASHAPE\_

*Description* Enumeration of a GeoNetworking Area Shape

*Type* sint32

*Type* sint32

*Type* uint16

*Type* uint16

*Type* uint16

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Type* [V2xFac\\_GnAreaShapeType](#page-50-1)

*Description* Destination area for DENM dissemination as specified in ETSI EN 302 931.

*Comment* Shape type of the geometric area

<span id="page-50-3"></span>**[SWS\_V2xFac\_00164] Definition of ImplementationDataType V2xFac\_GnArea**

51 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-50-1"></span>0x00 Circle

0x01 Rectangle

0x02 Ellipsis

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters]

*Comment* Angle of the geometric shape [degrees from North]

<span id="page-51-0"></span>**8.7.3.2 Common Implementation DataTypes**

*Name* V2xFac\_DeltaReferencePositionType

<span id="page-51-2"></span>deltaLatitude

deltaLongitude

deltaAltitude

*Type* sint32

*Type* sint32

*Type* sint16

**encePositionType** d

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AltitudeType

*Available via* Rte\_V2xFac\_Type.h

<span id="page-51-1"></span>altitudeValue

altitudeConfidence

*Type* sint32

be used according that document.

*Kind* Structure

*Variation* –

*Elements*

c

c

**Type** d

*Elements*

*Kind* Structure

<span id="page-51-4"></span>**[SWS\_V2xFac\_00224] Definition of ImplementationDataType V2xFac\_DeltaRefer-**

*Description* DF\_DeltaReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within

<span id="page-51-3"></span>**[SWS\_V2xFac\_00037] Definition of ImplementationDataType V2xFac\_Altitude**

*Comment* Altitude in a WGS84 co-ordinate system

*Comment* Absolute accuracy of a reported altitude value *Description* DF\_Altitude as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

52 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* [V2xFac\\_AltitudeConfidenceType](#page-52-0)

this structure shall be used according that document.

*Comment* Defines offset latitude with regards to a referred latitude value.

*Comment* Defines an offset longitude with regards to a referred longitude value.

*Comment* Defines an offset altitude with regards to a referred altitude value.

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

range, i.e. greater than 200

<span id="page-52-0"></span>0x00 the altitude accuracy is equal to or

0x01 the altitude accuracy is equal to or

0x02 the altitude accuracy is equal to or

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

<span id="page-52-1"></span>**[SWS\_V2xFac\_00165] Definition of ImplementationDataType V2xFac\_Altitude**

**ConfidenceType** d

*Range*

*Kind* Type *Derived from* uint8

*Name* V2xFac\_AltitudeConfidenceType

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

V2XFAC\_

V2XFAC\_

V2XFAC\_

*Variation* –

c

*Available via* Rte\_V2xFac\_Type.h

ALT\_000\_01

ALT\_000\_02

ALT\_000\_05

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

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_

ALTITUDECONFIDENCE\_ ALT\_OUTOFRANGE

ALTITUDECONFIDENCE\_ ALT\_UNAVAILABLE

*Description* Enumeration of DE\_AltitudeConfidence as defined in ETSI TS 102 894-2.

53 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-53-3"></span>**[SWS\_V2xFac\_00038] Definition of ImplementationDataType V2xFac\_PosConfi-**

*Comment* Half of length of the major axis

*Comment* Half of length of the minor axis

structure shall be used according that document.

*Comment* Orientation direction of the ellipse major axis *Description* DF\_PosConfidenceEllipse as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-53-4"></span>**[SWS\_V2xFac\_00039] Definition of ImplementationDataType V2xFac\_Heading**

*Comment* Orientation of a heading with regards to the WGS84 north

*Comment* Absolute accuracy of a reported heading value *Description* DF\_Heading as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

<span id="page-53-5"></span>**[SWS\_V2xFac\_00040] Definition of ImplementationDataType V2xFac\_SpeedType**

<span id="page-53-2"></span>5

54 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**denceEllipseType** d

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_HeadingType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SpeedType

*Kind* Structure *Elements* speedValue

<span id="page-53-1"></span>headingValue

headingConfidence

*Type* uint16

*Type* uint8

be used according that document.

*Type* uint16

*Kind* Structure

*Variation* –

*Elements*

c

c

d

**Type** d

*Elements*

*Kind* Structure

*Name* V2xFac\_PosConfidenceEllipseType

<span id="page-53-0"></span>semiMajorConfidence

semiMinorConfidence

semiMajorOrientation

*Type* uint16

*Type* uint16

*Type* uint16

4

*Comment* The absolute accuracy of a speed value *Description* DF\_Speed as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

<span id="page-54-2"></span>**[SWS\_V2xFac\_00047] Definition of ImplementationDataType V2xFac\_Reference**

*Comment* Latitude of the geographical point

*Comment* Longitude of the geographical point

*Type* [V2xFac\\_PosConfidenceEllipseType](#page-53-0) *Comment* Accuracy of the geographical position

*Description* DF\_ReferencePosition as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-54-3"></span>**[SWS\_V2xFac\_00225] Definition of ImplementationDataType V2xFac\_ActionId**

5

55 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Altitude and altitude accuracy of the geographical point

*Type* [V2xFac\\_AltitudeType](#page-51-1)

structure shall be used according that document.

*Comment* Speed value

*Type* uint8

be used according that document.

*Type* sint32

*Type* sint32

posConfidenceEllipse

speedConfidence

*Variation* –

**PositionType** d

*Elements*

*Kind* Structure

*Variation* –

c

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ActionIdType

<span id="page-54-0"></span>originatingStationID

sequenceNumber

*Type* uint32

*Type* uint16

*Comment* Identifier for an ITS-S

*Kind* Structure

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ReferencePositionType

<span id="page-54-1"></span>latitude

longitude

altitude

4

*Description* DF\_ActionID as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

<span id="page-55-2"></span>**[SWS\_V2xFac\_00059] Definition of ImplementationDataType V2xFac\_PathHis-**

*Comment* Number of valid elements within array.

*Description* DF\_PathHistory as defined in ETSI TS 102 894-2. Size of the Array shall be 23 as defined in ETSI

<span id="page-55-3"></span>**[SWS\_V2xFac\_00074] Definition of ImplementationDataType V2xFac\_Cause**

*Comment* Encoded value of a traffic event type

*Comment* Type of sub cause of a detected event *Description* DF\_CauseCode as defined inETSI TS 102 894-2. Values for data elements within this structure

56 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* Array of [V2xFac\\_PathPointType](#page-62-0)

*Comment* sequenceNumber

be used according that document.

*Type* uint8

*Size* 23

*Comment* –

*Variation* –

c

c

c

**CodeType** d

*Elements*

**toryType** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathHistoryType

<span id="page-55-0"></span>count

values

EN 302 637-2.

*Kind* Structure

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_CauseCodeType

<span id="page-55-1"></span>causeCode

subCauseCode

*Type* uint8

*Type* uint8

shall be used according that document.

*Kind* Structure

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

brake pedal

gas pedal

is engaged

engaged

<span id="page-56-1"></span>engaged

present

<span id="page-56-0"></span>**8.7.3.3 CAM specific Implementation DataTypes**

*Description* BitString DE\_AccelerationControl as defined in ETSI TS 102 894-2.

*Name* V2xFac\_BasicVehicleContainerHighFrequencyPresenceType

*Description* Presence flags for V2xFac\_BasicVehicleContainerHighFrequencyType

*Name* V2xFac\_AccelerationControlType

**tionControlType** d

*Elements*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c

*Elements*

c

*Available via* Rte\_V2xFac\_Type.h

**cleContainerHighFrequencyPresenceType** d

<span id="page-56-4"></span>**[SWS\_V2xFac\_00177] Definition of ImplementationDataType V2xFac\_Accelera-**

<span id="page-56-2"></span>*Kind Name Mask Description*

bit brakePedalEngaged 0x40 Bit 6: Driver is stepping on the

bit gasPedalEngaged 0x20 Bit 5: Driver is stepping on the

bit emergencyBrakeEngaged 0x10 Bit 4: Emergency brake system

bit collisionWarningEngaged 0x08 Bit 3: Collision warning system is

bit cruiseControlEngaged 0x02 Bit 1: Cruise control is engaged

bit speedLimiterEngaged 0x01 Bit 0 (LSB): Speed limiter is

bit accEngaged 0x04 Bit 2: ACC is engaged

<span id="page-56-3"></span>**[SWS\_V2xFac\_00174] Definition of ImplementationDataType V2xFac\_BasicVehi-**

*Kind Name Mask Description*

57 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit accelerationControl 0x40 Bit 6: Optional child present bit lanePosition 0x20 Bit 5: Optional child present bit steeringWheelAngle 0x10 Bit 4: Optional child present bit lateralAcceleration 0x08 Bit 3: Optional child present bit verticalAcceleration 0x04 Bit 2: Optional child present bit performanceClass 0x02 Bit 1: Optional child present

bit cenDsrcTollingZone 0x01 Bit 0 (LSB): Optional child

<span id="page-57-1"></span>**[SWS\_V2xFac\_00173] Definition of ImplementationDataType V2xFac\_BasicVehi-**

*Comment* Mark optional childs present or not

*Type* [V2xFac\\_HeadingType](#page-53-1)

*Type* [V2xFac\\_SpeedType](#page-53-2)

*Type* [V2xFac\\_DriveDirectionType](#page-60-0) *Comment* Vehicle drive direction

*Type* [V2xFac\\_VehicleLengthType](#page-63-0)

*Type* [V2xFac\\_CurvatureType](#page-60-1)

*Type* [V2xFac\\_YawRateType](#page-66-1) *Comment* YawRate and accuracy

*Type* [V2xFac\\_AccelerationControlType](#page-56-2)

*Comment* Lane position of the vehicle

*Type* [V2xFac\\_SteeringWheelAngleType](#page-62-1) *Comment* Steering wheel angle and accuracy

5

58 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

movement

*Comment* Width of a vehicle, including side mirrors

*Type* [V2xFac\\_LongitudinalAccelerationType](#page-61-0)

*Comment* Actual trajectory curvature and accuracy

*Type* [V2xFac\\_CurvatureCalculationModeType](#page-59-0) *Comment* Flag indicating whether vehicle yaw-rate is used

*Comment* Vehicle longitudinal acceleration and accuracy

*Type* [V2xFac\\_BasicVehicleContainerHighFrequencyPresenceType](#page-56-1)

*Comment* Heading and heading accuracy of the vehicle movement

*Comment* Driving speed and speed accuracy of the originating ITS-S

*Comment* Vehicle length and accuracy of the vehicle that originates the CAM

*Comment* Current status of the vehicle mechanisms controlling the longitudinal

**cleContainerHighFrequencyType** d

<span id="page-57-0"></span>presence

heading

speed

driveDirection

vehicleLength

vehicleWidth

curvature

yawRate

accelerationControl

steeringWheelAngle

lateralAcceleration

*Type* sint8

lanePosition

*Type* uint8

longitudinalAcceleration

curvatureCalculationMode

*Kind* Structure

*Elements*

*Name* V2xFac\_BasicVehicleContainerHighFrequencyType

4

*Comment* Vehicle lateral acceleration and accuracy

*Comment* Vertical Acceleration of the originating ITS-S

*Description* BasicVehicleContainerHighFrequency as defined in ETSI EN 302 637-2. Values for data elements

<span id="page-58-3"></span>**[SWS\_V2xFac\_00187] Definition of ImplementationDataType V2xFac\_BasicVehi-**

*Comment* Characterizes the maximum age of the CAM data elements

*Type* [V2xFac\\_LateralAccelerationType](#page-61-1)

*Type* [V2xFac\\_VerticalAccelerationType](#page-65-0)

within this structure shall be used according that document.

*Type* [V2xFac\\_VehicleRoleType](#page-64-0)

*Type* [V2xFac\\_ExteriorLightsType](#page-60-2)

*Type* [V2xFac\\_PathHistoryType](#page-55-0)

within this structure shall be used according that document.

*Description* BasicVehicleLowFrequencyContainer as defined in ETSI EN 302 637-2. Values for data elements

<span id="page-58-2"></span>**[SWS\_V2xFac\_00184] Definition of ImplementationDataType V2xFac\_Curvarture**

5

59 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-58-1"></span>0x00 The accuracy is less than or equal

to 0,00002 m-1

*Comment* Vehicle role

*Comment* Exterior Lights

*Comment* Path History

verticalAcceleration

performanceClass

*Name* V2xFac\_BasicVehicleContainerLowFrequencyType

<span id="page-58-0"></span>vehicleRole

exteriorLights

pathHistory

*Name* V2xFac\_CurvartureConfidenceType

CONFIDENCE\_ONE\_PER\_

METER\_0\_00002

*Range* V2XFAC\_CURVATURE-

*Variation* –

c

c

*Elements*

*Available via* Rte\_V2xFac\_Type.h

**cleContainerLowFrequencyType** d

*Kind* Structure

*Variation* –

**ConfidenceType** d

*Kind* Type *Derived from* uint8

*Available via* Rte\_V2xFac\_Type.h

*Type* uint8

to 0,0001 m-1

to 0,0005 m-1

to 0,002 m-1

greater than 0,1 m-1

0x01 The accuracy is less than or equal

0x02 The accuracy is less than or equal

0x03 The accuracy is less than or equal

0x04 The accuracy is less than or equal to 0,01 m-1

0x05 The accuracy is less than or equal to 0,1 m-1

0x06 The accuracy is out of range, i.e.

0x07 The information is not available

<span id="page-59-0"></span>0x00 Calc mode Yawrate used

0x02 Calc mode unavailable

0x01 Calc mode Yawrate not used

4

V2XFAC\_CURVATURE-CONFIDENCE\_ONE\_PER\_

V2XFAC\_CURVATURE-CONFIDENCE\_ONE\_PER\_

V2XFAC\_CURVATURE-CONFIDENCE\_ONE\_PER\_

V2XFAC\_CURVATURE-CONFIDENCE\_ONE\_PER\_

V2XFAC\_CURVATURE-CONFIDENCE\_ONE\_PER\_

V2XFAC\_CURVATURE-CONFIDENCE\_OUT\_OF\_

V2XFAC\_CURVATURE-CONFIDENCE\_ UNAVAILABLE

*Description* Enumeration of DE\_CurvatureConfidence as defined in ETSI TS 102 894-2.

<span id="page-59-1"></span>**[SWS\_V2xFac\_00176] Definition of ImplementationDataType V2xFac\_Curvature**

METER\_0\_0001

METER\_0\_0005

METER\_0\_002

METER\_0\_01

METER\_0\_1

*Name* V2xFac\_CurvatureCalculationModeType

V2XFAC\_

V2XFAC\_

V2XFAC\_

UNAVAILABLE

CURVATURECALCMODE\_ YAWRATE\_USED

CURVATURECALCMODE\_ YAWRATE\_NOT\_USED

CURVATURECALCMODE\_

*Description* Enumeration of DE\_CurvatureCalculationMode as defined in ETSI TS 102 894-2.

60 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

RANGE

*Variation* –

**CalculationModeType** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c

*Range*

c

*Available via* Rte\_V2xFac\_Type.h

<span id="page-60-3"></span>**[SWS\_V2xFac\_00052] Definition of ImplementationDataType V2xFac\_Curvature**

*Type* [V2xFac\\_CurvartureConfidenceType](#page-58-1)

*Description* DF\_Curvature as defined in ETSI TS 102 894-2. Values for data elements within this structure

<span id="page-60-4"></span>**[SWS\_V2xFac\_00175] Definition of ImplementationDataType V2xFac\_DriveDirec-**

<span id="page-60-5"></span>**[SWS\_V2xFac\_00189] Definition of ImplementationDataType V2xFac\_Exterior**

*Kind Name Mask Description*

<span id="page-60-2"></span>5

61 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit lowBeamHeadlightsOn 0x80 Bit 7: low beam headlights on

bit highBeamHeadlightsOn 0x40 Bit 6: high beam headlights on

*Comment* Describes the inverse of a detected vehicle turning curve radius

*Comment* Describes the absolute accuracy range of a reported curvature value

<span id="page-60-0"></span>0x00 Driving direction forward

0x01 Driving direction backward

0x02 Driving direction unavailable

**Type** d

*Elements*

c

**tionType** d

*Range*

c

*Name* V2xFac\_CurvatureType

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DriveDirectionType

V2XFAC\_

FORWARD

BACKWARD

V2XFAC\_

V2XFAC\_

DRIVINGDIRECTION\_

DRIVINGDIRECTION\_

DRIVINGDIRECTION\_ UNAVAILABLE

*Description* Enumeration of DE\_DrivingDirection as defined in ETSI EN 302 637-2.

<span id="page-60-1"></span>curvatureValue

curvatureConfidence

*Type* sint16

shall be used according that document.

*Kind* Structure

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

*Kind* Bitfield *Derived from* uint8

**LightsType** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_ExteriorLightsType

4

<span id="page-61-3"></span>**[SWS\_V2xFac\_00055] Definition of ImplementationDataType V2xFac\_LateralAc-**

*Comment* Vehicle acceleration at lateral direction

*Description* DF\_LateralAcceleration as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-61-2"></span>**[SWS\_V2xFac\_00051] Definition of ImplementationDataType V2xFac\_Longitudi-**

*Comment* Vehicle acceleration at longitudinal direction

*Description* DF\_LongitudinalAcceleration as defined in ETSI TS 102 894-2. Values for data elements within

62 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

this structure shall be used according that document.

*Comment* The absolute accuracy of a reported vehicle acceleration

structure shall be used according that document.

*Comment* The absolute accuracy of a reported vehicle acceleration

*Description* BitString DE\_ExteriorLights as defined in ETSI TS 102 894-2.

*Variation* –

**celerationType** d

*Elements*

*Kind* Structure

*Variation* –

**nalAccelerationType** d

*Kind* Structure

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_LongitudinalAccelerationType

<span id="page-61-0"></span>longitudinalAccelerationValue *Type* sint16

longitudinalAccelerationConfidence *Type* uint8

c

c

c

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_LateralAccelerationType

<span id="page-61-1"></span>lateralAccelerationValue

*Type* sint16

lateralAccelerationConfidence *Type* uint8

bit leftTurnSignalOn 0x20 Bit 5: left turn signal on bit rightTurnSignalOn 0x10 Bit 4: right turn signal on bit daytimeRunningLightsOn 0x08 Bit 3: daytime running lights on

bit reverseLightOn 0x04 Bit 2: reverse light on bit fogLightOn 0x02 Bit 1: fog light on bit parkingLightsOn 0x01 Bit 0: parking lights on

present

<span id="page-62-5"></span>**[SWS\_V2xFac\_00190] Definition of ImplementationDataType V2xFac\_PathPoint**

<span id="page-62-4"></span>**[SWS\_V2xFac\_00060] Definition of ImplementationDataType V2xFac\_PathPoint**

*Type* [V2xFac\\_PathPointPresenceType](#page-62-2) *Comment* Mark optional children present or not

*Type* [V2xFac\\_DeltaReferencePositionType](#page-51-2)

geographical point.

are measured. *Description* DF\_PathPoint as defined in ETSI TS 102 894-2. Values for data elements within this structure

<span id="page-62-3"></span>**[SWS\_V2xFac\_00054] Definition of ImplementationDataType V2xFac\_Steering**

<span id="page-62-1"></span>5

63 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Comment* Steering wheel angle of the vehicle at certain point in time.

*Comment* Defines a geographical point position as offset position to a reference

*Comment* Presents the time difference when two consecutive PathPoint values

<span id="page-62-2"></span>bit pathDeltaTime 0x01 Bit 0 (LSB): Optional child

*Elements Kind Name Mask Description*

**PresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

c

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_PathPointType

<span id="page-62-0"></span>presence

pathPosition

pathDeltaTime

*Type* uint16

shall be used according that document.

*Kind* Structure

*Variation* –

**WheelAngleType** d

*Elements*

*Kind* Structure

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SteeringWheelAngleType

steeringWheelAngleValue *Type* uint16

steeringWheelAngleConfidence

*Name* V2xFac\_PathPointPresenceType

*Description* Presence flags for V2xFac\_PathPointType

4

*Description* DF\_SteeringWheelAngle as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-63-3"></span>**[SWS\_V2xFac\_00239] Definition of ImplementationDataType V2xFac\_Vehicle**

structure shall be used according that document.

*Comment* Absolute accuracy for a reported steering wheel angle value.

<span id="page-63-1"></span>0x00 no trailer present

0x01 trailer present with known length

0x02 trailer present with unknown

0x03 trailer presence is unknown

0x04 information is not known

length

*Type* uint8

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

**LengthType** d

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VehicleLengthType

*Elements* vehicleLengthValue

*Kind* Structure

c

*Range*

*Available via* Rte\_V2xFac\_Type.h

**LengthConfidenceIndicationType** d

*Name* V2xFac\_VehicleLengthConfidenceIndicationType

VEHICLELENGTHCONFI-DENCEINDICATION\_ NOTRAILERPRESENT

VEHICLELENGTHCONFI-DENCEINDICATION\_ TRAILERPRESENTWITH-KNOWNLENGTH

VEHICLELENGTHCONFI-DENCEINDICATION\_ TRAILERPRESENTWITH-UNKNOWNLENGTH

VEHICLELENGTHCONFI-DENCEINDICATION\_ TRAILERPRESENCEISUN-

VEHICLELENGTHCONFI-DENCEINDICATION\_ UNAVAILABLE

*Type* uint16

*Description* Enumeration of DE\_VehicleLengthConfidenceIndication as defined in ETSI TS 102 894-2.

<span id="page-63-2"></span>**[SWS\_V2xFac\_00050] Definition of ImplementationDataType V2xFac\_Vehicle**

<span id="page-63-0"></span>5

64 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2XFAC\_

V2XFAC\_

V2XFAC\_

V2XFAC\_

KNOWN

V2XFAC\_

4

*Description* DF\_VehicleLength as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-64-1"></span>**[SWS\_V2xFac\_00188] Definition of ImplementationDataType V2xFac\_Vehicle**

*Type* [V2xFac\\_VehicleLengthConfidenceIndicationType](#page-63-1)

length of the trailer is known.

*Comment* Indication of whether trailer is detected to be present and whether the

<span id="page-64-0"></span>0x00 default vehicle role as indicated

0x01 vehicle is used to operate public

trucks

0x02 vehicle is used for special

0x03 vehicle is used for dangerous

0x04 vehicle is used to realize roadwork

0x05 vehicle is used for rescue purpose

0x06 vehicle is used for emergency

0x07 vehicle is used for public safety,

0x08 vehicle is used for agriculture, e.g. farm tractor

0x09 vehicle is used for transportation

0x0b vehicle is used in road operator missions

0x0c vehicle is used to provide an

0x0d reserved for future usage

0x0e reserved for future usage

0x0a vehicle is used for military

by the vehicle type

transport service

goods transportation

towing service

brigade

e.g. patrol

purpose

of commercial goods

authorized taxi service

transport purpose, e.g. oversized

or road maintenance mission

mission, e.g. ambulance, fire

in case of an accident, e.g. as a

*Comment* Length of a vehicle

structure shall be used according that document.

vehicleLengthConfidenceIndication

*Variation* –

*Kind* Type *Derived from* uint8

c

**RoleType** d

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VehicleRoleType

DEFAULT

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_ PUBLIC\_TRANSPORT

V2XFAC\_VEHICLEROLE\_ SPECIAL\_TRANSPORT

V2XFAC\_VEHICLEROLE\_ DANGEROUS\_GOODS

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_ AGRICULTURAL

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_ ROAD\_OPERATOR

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

V2XFAC\_VEHICLEROLE\_

5

65 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

ROAD\_WORK

EMERGENCY

SAFETY\_CAR

COMMERCIAL

RESERVED\_1

RESERVED\_2

MILITARY

TAXI

RESCUE

0x0f reserved for future usage

<span id="page-65-1"></span>0x00 0 if the accuracy is equal to or

0x01 1 if the accuracy is equal to or

0x02 2 if the accuracy is equal to or

0x03 3 if the accuracy is equal to or

0x04 4 if the accuracy is equal to or

0x05 5 if the accuracy is equal to or

0x06 6 if the accuracy is equal to or

less than 0,01 degree/second

less than 0,05 degrees/second

less than 0,1 degree/second

less than 1 degree/second

less than 5 degrees/second

less than 10 degrees/second

less than 100 degrees/second

4

<span id="page-65-2"></span>**[SWS\_V2xFac\_00056] Definition of ImplementationDataType V2xFac\_VerticalAc-**

*Comment* Vehicle acceleration at vertival direction

*Description* DF\_VerticalAcceleration as defined in ETSI TS 102 894-2. Values for data elements within this

<span id="page-65-3"></span>**[SWS\_V2xFac\_00245] Definition of ImplementationDataType V2xFac\_YawRate**

5

66 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

structure shall be used according that document.

*Comment* The absolute accuracy of a reported vehicle acceleration

V2XFAC\_VEHICLEROLE\_

<span id="page-65-0"></span>verticalAccelerationValue *Type* sint16

verticalAccelerationConfidence *Type* uint8

*Description* Enumeration of DE\_VehicleRole as defined in ETSI TS 102 894-2.

RESERVED\_3

*Name* V2xFac\_VerticalAccelerationType

*Variation* –

**celerationType** d

*Elements*

*Kind* Structure

*Variation* –

**ConfidenceType** d

*Kind* Type *Derived from* uint8

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_YawRateConfidenceType

YAWRATECONFIDENCE\_ DEGSEC\_000\_01

YAWRATECONFIDENCE\_ DEGSEC\_000\_05

YAWRATECONFIDENCE\_ DEGSEC\_000\_10

YAWRATECONFIDENCE\_ DEGSEC\_001\_00

YAWRATECONFIDENCE\_ DEGSEC\_005\_00

YAWRATECONFIDENCE\_ DEGSEC\_010\_00

YAWRATECONFIDENCE\_ DEGSEC\_100\_00

c

c

*Range*

*Available via* Rte\_V2xFac\_Type.h

0x07 7 if the accuracy is out of range,

0x08 8 if the accuracy information is

second

unavailable

4

<span id="page-66-2"></span>**[SWS\_V2xFac\_00053] Definition of ImplementationDataType V2xFac\_YawRate**

*Comment* Vehicle rotation around z-axis

*Type* [V2xFac\\_YawRateConfidenceType](#page-65-1)

*Comment* Absolute accuracy range for reported yaw rate value

*Description* DF\_YawRate as defined in ETSI TS 102 894-2. Values for data elements within this structure shall

<span id="page-66-3"></span>**[SWS\_V2xFac\_00304]** dDangerous Goods and Road works containers are not sup-

Note: The reception is supported but handled by the V2x Data Manager Module. The

67 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

YAWRATECONFIDENCE\_

YAWRATECONFIDENCE\_

*Description* Enumeration of DE\_YawRateConfidence as defined in ETSI TS 102 894-2.

OUTOFRANGE

UNAVAILABLE

<span id="page-66-1"></span>yawRateValue

yawRateConfidence

<span id="page-66-0"></span>**8.7.3.4 DENM specific Implementation DataTypes**

API must be reworked for the next release to better reflect this.

ported by V2xFac module in transmission.c

*Type* sint16

be used according that document.

*Variation* –

c

c

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_YawRateType

*Available via* Rte\_V2xFac\_Type.h

*Kind* Structure

*Variation* –

AUTOSAR CP R24-11

i.e. greater than 100 degrees/

<span id="page-67-2"></span>**[SWS\_V2xFac\_00070] Definition of ImplementationDataType V2xFac\_DenMsg**

*Type* [V2xFac\\_DenMsgPresenceType](#page-67-1) *Comment* Mark optional childs present or not

*Comment* management container

*Comment* situation container

*Comment* location container

*Comment* alacarte container

*Type* [V2xFac\\_ManagementContainerType](#page-68-0)

*Type* [V2xFac\\_SituationContainerType](#page-70-0)

*Type* [V2xFac\\_LocationContainerType](#page-73-0)

*Type* [V2xFac\\_AlacarteContainerType](#page-75-0)

*Description* DecentralizedEnvironmentalNotificationMessage as defined in ETSI EN 302 637-3. Values for data elements within this structure shall be used according that document.

<span id="page-67-3"></span>**[SWS\_V2xFac\_00199] Definition of ImplementationDataType V2xFac\_DenMsg**

<span id="page-67-1"></span>*Kind Name Mask Description*

68 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit situation 0x04 Bit 2: Optional child present bit location 0x02 Bit 1: Optional child present

bit alacarte 0x01 Bit 0 (LSB): Optional child

present

**Type** d

*Elements*

*Name* V2xFac\_DenMsgType

<span id="page-67-0"></span>presence

management

situation

location

alacarte

*Kind* Structure

*Variation* –

**PresenceType** d

*Elements*

c

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_DenMsgPresenceType

*Description* Presence flags for V2xFac\_DenMsgType

<span id="page-68-1"></span>**[SWS\_V2xFac\_00071] Definition of ImplementationDataType V2xFac\_Manage-**

*Type* [V2xFac\\_ManagementContainerPresenceType](#page-70-1)

*Comment* Mark optional childs present or not

*Comment* Time at which the event is detected

negation DENM.

*Comment* Geographical position of the detected event

*Comment* Refers to the time at which a new DENM, an update DENM or a cancellation DENM is generated

*Comment* Indicates if the type of generated DENM is a cancellation DENM or a

*Comment* The distance in which event information is relevant for the receiving

*Comment* Traffic direction that is relevant to information indicated in a message

*Comment* Time interval between two consecutive message transmissions

*Type* [V2xFac\\_ActionIdType](#page-54-0) *Comment* Action identifier

*Type* [V2xFac\\_TerminationType](#page-69-0)

*Type* [V2xFac\\_ReferencePositionType](#page-54-1)

*Type* [V2xFac\\_RelevanceDistanceType](#page-69-1)

ITS-S

*Type* [V2xFac\\_RelevanceTrafficDirectionType](#page-70-2)

*Comment* estimation of how long the event may persist

*Comment* Station type information of the originating ITS-S

*Description* ManagementContainer as defined in ETSI EN 302 637-3. Values for data elements within this

69 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

structure shall be used according that document.

*Type* uint64

*Type* uint64

**mentContainerType** d

*Elements*

*Kind* Structure

*Name* V2xFac\_ManagementContainerType

<span id="page-68-0"></span>presence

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

c

*Available via* Rte\_V2xFac\_Type.h

relevanceTrafficDirection

*Type* uint32

*Type* uint16

*Type* uint8

<span id="page-69-3"></span>**[SWS\_V2xFac\_00240] Definition of ImplementationDataType V2xFac\_Termina-**

<span id="page-69-2"></span>**[SWS\_V2xFac\_00200] Definition of ImplementationDataType V2xFac\_Relevance**

<span id="page-69-0"></span>0x01 –

<span id="page-69-1"></span>0x00 less than 50 m

0x01 less than 100 m

0x02 less than 200 m

0x03 less than 500 m

0x04 less than 1000 m

0x05 less than 5 km

0x06 less than 10 km

0x07 over 10 km

**tionType** d

c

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

70 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Range* 0x00 Cancellation

*Kind* Type *Derived from* uint8

*Variation* –

**DistanceType** d

*Range*

*Kind* Type *Derived from* uint8

*Variation* –

c

*Available via* Rte\_V2xFac\_Type.h

<span id="page-70-2"></span>0x00 all traffic directions

0x01 upstream traffic

0x02 downstream traffic

0x03 opposite traffic

<span id="page-70-4"></span>**[SWS\_V2xFac\_00201] Definition of ImplementationDataType V2xFac\_Relevance**

**TrafficDirectionType** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

**mentContainerPresenceType** d

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_SituationContainerType

*Kind* Bitfield *Derived from* uint8

*Variation* –

**ContainerType** d

*Kind* Structure *Elements* presence

*Range*

c

*Elements*

c

*Name* V2xFac\_RelevanceTrafficDirectionType

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ALL\_ TRAFFIC\_DIRECTIONS

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ UPSTREAM\_TRAFFIC

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ DOWNSTREAM\_TRAFFIC

V2XFAC\_RELEVANCE-TRAFFICDIRECTION\_ OPPOSITE\_TRAFFIC

*Name* V2xFac\_ManagementContainerPresenceType

*Description* Presence flags for V2xFac\_ManagementContainerType

*Description* Enumeration of DE\_RelevanceTrafficDirection as defined in ETSI TS 102 894-2.

<span id="page-70-5"></span>**[SWS\_V2xFac\_00202] Definition of ImplementationDataType V2xFac\_Manage-**

*Kind Name Mask Description*

<span id="page-70-3"></span>**[SWS\_V2xFac\_00073] Definition of ImplementationDataType V2xFac\_Situation**

<span id="page-70-0"></span>*Type* [V2xFac\\_SituationContainerPresenceType](#page-71-0) 5

71 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit termination 0x08 Bit 3: Optional child present bit relevanceDistance 0x04 Bit 2: Optional child present bit relevanceTrafficDirection 0x02 Bit 1: Optional child present

bit transmissionInterval 0x01 Bit 0 (LSB): Optional child

<span id="page-70-1"></span>present

4

*Comment* Quality level of the information provided by the ITS-S application

*Comment* Mark optional childs present or not

*Comment* Encoded value of a traffic event type

*Comment* Encoded value of a traffic event type

*Description* SituationContainer as defined in ETSI EN 302 637-3. Values for data elements within this

<span id="page-71-3"></span>**[SWS\_V2xFac\_00203] Definition of ImplementationDataType V2xFac\_Situation**

*Kind Name Mask Description*

<span id="page-71-2"></span>**[SWS\_V2xFac\_00075] Definition of ImplementationDataType V2xFac\_EventHis-**

*Comment* Number of valid elements within array.

<span id="page-71-1"></span>5

72 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit linkedCause 0x02 Bit 1: Optional child present

<span id="page-71-0"></span>present

bit eventHistory 0x01 Bit 0 (LSB): Optional child

*Type* [V2xFac\\_CauseCodeType](#page-55-1)

*Type* [V2xFac\\_CauseCodeType](#page-55-1)

*Type* [V2xFac\\_EventHistoryType](#page-71-1)

structure shall be used according that document.

*Comment* EventHistory

informationQuality

eventType

linkedCause

eventHistory

*Name* V2xFac\_SituationContainerPresenceType

*Description* Presence flags for V2xFac\_SituationContainerType

*Variation* –

c

*Elements*

**toryType** d

*Elements*

c

*Available via* Rte\_V2xFac\_Type.h

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventHistoryType

count

values

*Type* uint8

*Kind* Structure

*Type* uint8

4

<span id="page-72-2"></span>**[SWS\_V2xFac\_00076] Definition of ImplementationDataType V2xFac\_EventPoint**

*Type* [V2xFac\\_EventPointPresenceType](#page-72-1) *Comment* Mark optional childs present or not

*Type* [V2xFac\\_DeltaReferencePositionType](#page-51-2) *Comment* Offset position of a detected event point.

event point.

*Description* DF\_EventPoint as defined in ETSI TS 102 894-2. Values for data elements within this structure

<span id="page-72-3"></span>**[SWS\_V2xFac\_00204] Definition of ImplementationDataType V2xFac\_EventPoint**

73 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-72-1"></span>bit eventDeltaTime 0x01 Bit 0 (LSB): Optional child

present

*Comment* Time travelled by the detecting ITS-S since the previous detected

*Comment* Information quality of the detection for this event point.

*Type* Array of [V2xFac\\_EventPointType](#page-72-0)

*Size* 23 *Comment* – *Description* DF\_EventHistory as defined in ETSI TS 102 894-2.

*Variation* –

c

**Type** d

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointType

<span id="page-72-0"></span>presence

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

c

c

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EventPointPresenceType

*Description* Presence flags for V2xFac\_EventPointType

<span id="page-73-2"></span>**[SWS\_V2xFac\_00077] Definition of ImplementationDataType V2xFac\_Location**

*Type* [V2xFac\\_LocationContainerPresenceType](#page-74-0) *Comment* Mark optional childs present or not

*Comment* Moving speed of a detected event

*Comment* The heading direction of the event

*Description* LocationContainer as defined in ETSI EN 302 637-3. Values for data elements within this

<span id="page-73-3"></span>**[SWS\_V2xFac\_00241] Definition of ImplementationDataType V2xFac\_RoadType**

5

74 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-73-1"></span>0x00 Urban road without structural

0x01 Urban road with structural

0x02 Non-urban road without structural

0x03 Non-urban road with structural

separation to opposite lanes.

separation to opposite lanes.

separation to opposite lanes.

separation to opposite lanes.

*Type* [V2xFac\\_SpeedType](#page-53-2)

*Type* [V2xFac\\_HeadingType](#page-53-1)

*Type* [V2xFac\\_TracesType](#page-74-1) *Comment* One or more paths

*Type* [V2xFac\\_RoadTypeType](#page-73-1)

*Comment* Type of a road segment.

structure shall be used according that document.

**ContainerType** d

*Elements*

*Kind* Structure

*Variation* –

*Kind* Type *Derived from* uint8

c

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

<span id="page-73-0"></span>presence

eventSpeed

traces

roadType

eventPositionHeading

4

<span id="page-74-2"></span>**[SWS\_V2xFac\_00205] Definition of ImplementationDataType V2xFac\_TracesType**

*Comment* Number of valid elements within array.

<span id="page-74-3"></span>**[SWS\_V2xFac\_00206] Definition of ImplementationDataType V2xFac\_Location**

*Kind Name Mask Description*

75 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit eventSpeed 0x04 Bit 2: Optional child present bit eventPositionHeading 0x02 Bit 1: Optional child present

bit roadType 0x01 Bit 0 (LSB): Optional child

<span id="page-74-0"></span>present

*Type* Array of [V2xFac\\_PathHistoryType](#page-55-0)

*Description* DF\_Traces as defined in ETSI TS 102 894-2. Size of the Array shall be 7.

*Variation* –

c

d

c

*Elements*

c

*Elements*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_TracesType

*Available via* Rte\_V2xFac\_Type.h

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

<span id="page-74-1"></span>count

values

*Name* V2xFac\_LocationContainerPresenceType

*Description* Presence flags for V2xFac\_LocationContainerType

*Type* uint8

*Size* 7

*Comment* –

*Kind* Structure

*Variation* –

<span id="page-75-2"></span>**[SWS\_V2xFac\_00078] Definition of ImplementationDataType V2xFac\_Alacarte**

*Type* [V2xFac\\_AlacarteContainerPresenceType](#page-76-0) *Comment* Mark optional childs present or not

*Comment* The lane position of the event position

*Type* [V2xFac\\_ImpactReductionContainerType](#page-76-1)

*Type* [V2xFac\\_PositioningSolutionTypeType](#page-75-1)

*Type* [V2xFac\\_StationaryVehicleContainerType](#page-79-0)

<span id="page-75-3"></span>**[SWS\_V2xFac\_00207] Definition of ImplementationDataType V2xFac\_Positioning**

5

76 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-75-1"></span>0x00 No GNSS

0x01 Global Navigation Satellite

0x03 GNSS and dead reckoning

0x02 Differential GNSS

System

*Description* AlacarteContainer as defined in ETSI EN 302 637-3. Values for data elements within this

structure shall be used according that document.

*Comment* Indicates the ambient temperature at the event position

geographical position

*Comment* Indicates the positioning technology being used to estimate a

**ContainerType** d

*Elements*

*Kind* Structure

*Variation* –

**SolutionTypeType** d

*Kind* Type *Derived from* uint8

c

*Range*

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_AlacarteContainerType

<span id="page-75-0"></span>presence

lanePosition

impactReduction

positioningSolution

stationaryVehicle

*Name* V2xFac\_PositioningSolutionTypeType

SGNSS

DGNSS

V2XFAC\_POSITIONING-SOLUTIONTYPE\_NO\_ POSITIONING\_SOLUTION

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

V2XFAC\_POSITIONING-SOLUTIONTYPE\_ SGNSSPLUSDR

*Comment* –

*Type* sint8

*Comment* – externalTemperature

*Type* sint8

0x04 Differential GNSS and dead

0x05 dead reckoning

reckoning

present

4

<span id="page-76-3"></span>**[SWS\_V2xFac\_00208] Definition of ImplementationDataType V2xFac\_Alacarte**

<span id="page-76-0"></span>*Kind Name Mask Description*

<span id="page-76-2"></span>**[SWS\_V2xFac\_00079] Definition of ImplementationDataType V2xFac\_ImpactRe-**

<span id="page-76-1"></span>5

77 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit lanePosition 0x20 Bit 5: Optional child present bit impactReduction 0x10 Bit 4: Optional child present bit externalTemperature 0x08 Bit 3: Optional child present bit roadWorks 0x04 Bit 2: Optional child present bit positioningSolution 0x02 Bit 1: Optional child present

bit stationaryVehicle 0x01 Bit 0 (LSB): Optional child

*Comment* Height of left longitudinal carrier of the vehicle from base to top

*Comment* Height of right longitudinal carrier of the vehicle from base to top

*Description* Enumeration of DE\_PositioningSolutionType as defined in ETSI TS 102 894-2.

V2XFAC\_POSITIONING-SOLUTIONTYPE\_ DGNSSPLUSDR

V2XFAC\_POSITIONING-SOLUTIONTYPE\_

DR

*Name* V2xFac\_AlacarteContainerPresenceType

*Description* Presence flags for V2xFac\_AlacarteContainerType

*Name* V2xFac\_ImpactReductionContainerType

heightLonCarrLeft

heightLonCarrRight

posLonCarrLeft

*Type* uint8

*Type* uint8

*Type* uint8

*Available via* Rte\_V2xFac\_Type.h

**ContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

**ductionContainerType** d

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Variation* –

c

*Elements*

c

*Elements*

4

*Type* [V2xFac\\_PositionOfPillarsType](#page-78-0)

posLonCarrRight

positionOfPillars

posCentMass

wheelBaseVehicle

turningRadius

posFrontAx

vehicleMass

*Variation* –

c

*Available via* Rte\_V2xFac\_Type.h

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

requestResponseIndication

positionOfOccupants

*Comment* Distance from the centre of vehicle front bumper to the front of the left

*Comment* Distance from the centre of vehicle front bumper to the front of the right

longitudinal carrier of vehicle

longitudinal carrier of vehicle

empty load vehicle

of vehicle

making

*Type* [V2xFac\\_PositionOfOccupantsType](#page-78-1)

*Comment* Indicates the perpendicular inter-distance of neighbouring pillar

*Comment* Indicates the perpendicular distance from the centre of mass of an

*Comment* Perpendicular distance between front and rear axle of the wheel base

*Comment* The smallest circular turn (i.e. U-turn) that the vehicle is capable of

*Comment* Perpendicular distance between the vehicle front line of the bounding box and the front wheel axle in 10 centimetres

*Comment* indicates whether a in vehicle seat is occupied at the moment when the impactReduction is generated

*Comment* This DE includes whether an ITS message is transmitted as request

from ITS-S or a response transmitted from ITS-S after receiving

*Comment* Mass of an empty loaded vehicle in multiple of 100 kg

request from other ITS-Ss

*Type* [V2xFac\\_RequestResponseIndicationType](#page-79-1)

*Description* ImpactReductionContainer as defined in ETSI EN 302 637-3. Values for data elements within this

78 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

structure shall be used according that document.

<span id="page-78-2"></span>**[SWS\_V2xFac\_00209] Definition of ImplementationDataType V2xFac\_PositionOf**

*Comment* Number of valid elements within array.

<span id="page-78-3"></span>**[SWS\_V2xFac\_00210] Definition of ImplementationDataType V2xFac\_PositionOf**

<span id="page-78-1"></span>*Kind Name Mask Description*

bit row1LeftOccupied 0x80000 Bit 19: row 1 left occupied bit row1RightOccupied 0x40000 Bit 18: row 1 right occupied bit row1MidOccupied 0x20000 Bit 17: row 1 mid occupied bit row1NotDetectable 0x10000 Bit 16: row 1 not detectable bit row1NotPresent 0x8000 Bit 15: row 1 not present bit row2LeftOccupied 0x4000 Bit 14: row 2 left occupied bit row2RightOccupied 0x2000 Bit 13: row 2 right occupied bit row2MidOccupied 0x1000 Bit 12: row 2 mid occupied bit row2NotDetectable 0x800 Bit 11: row 2 not detectable bit row2NotPresent 0x400 Bit 10: row 2 not present bit row3LeftOccupied 0x200 Bit 9: row 3 left occupied bit row3RightOccupied 0x100 Bit 8: row 3 right occupied bit row3MidOccupied 0x80 Bit 7: row 3 mid occupied bit row3NotDetectable 0x40 Bit 6: row 3 not detectable bit row3NotPresent 0x20 Bit 5: row 3 not present bit row4LeftOccupied 0x10 Bit 4: row 4 left occupied bit row4RightOccupied 0x08 Bit 3: row 4 right occupied bit row4MidOccupied 0x04 Bit 2: row 4 mid occupied bit row4NotDetectable 0x02 Bit 1: row 4 not detectable

bit row4NotPresent 0x01 Bit 0 (LSB): row 4 not present

5

79 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Description* BitString DE\_PositionOfOccupants as defined in ETSI TS 102 894-2.

*Description* DF\_PositionOfPillars as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

**PillarsType** d

*Elements*

c

*Name* V2xFac\_PositionOfPillarsType

<span id="page-78-0"></span>count

values

*Name* V2xFac\_PositionOfOccupantsType

*Type* uint8

*Size* 3

*Comment* –

*Type* Array of uint8

*Kind* Structure

*Variation* –

**OccupantsType** d

*Elements*

*Kind* Bitfield *Derived from* uint32

*Available via* Rte\_V2xFac\_Type.h

4

<span id="page-79-3"></span>**[SWS\_V2xFac\_00242] Definition of ImplementationDataType V2xFac\_Request**

<span id="page-79-1"></span>0x01 Response

*Variation* –

c

c

*Elements*

*Available via* Rte\_V2xFac\_Type.h

**ResponseIndicationType** d

*Kind* Type *Derived from* uint8

*Variation* –

**VehicleContainerType** d

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_RequestResponseIndicationType

REQUEST

RESPONSE

*Name* V2xFac\_StationaryVehicleContainerType

stationarySince

stationaryCause

numberOfOccupants

vehicleIdentification

energyStorageType

*Type* uint8

<span id="page-79-0"></span>presence

V2XFAC\_REQUESTRE-SPONSEINDICATION\_

V2XFAC\_REQUESTRE-SPONSEINDICATION\_

*Range* 0x00 Request

*Description* Enumeration of DE\_RequestResponseIndication as defined in ETSI TS 102 894-2.

<span id="page-79-2"></span>**[SWS\_V2xFac\_00081] Definition of ImplementationDataType V2xFac\_Stationary**

*Type* [V2xFac\\_StationaryVehicleContainerPresenceType](#page-81-0)

*Comment* Duration in minutes of a vehicle being stationary

*Comment* Additional information to describe causes of the stationary vehicle

*Comment* Provides information related to the identification of a vehicle

*Comment* Mark optional childs present or not

*Type* [V2xFac\\_StationarySinceType](#page-80-0)

*Type* [V2xFac\\_CauseCodeType](#page-55-1)

*Comment* Number of occupants in a vehicle

*Type* [V2xFac\\_VehicleIdentificationType](#page-81-1)

*Comment* Type of energy being used and stored 5

80 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* [V2xFac\\_EnergyStorageType](#page-80-1)

4 *Description* StationaryVehicleContainer as defined in ETSI EN 302 637-3. Values for data elements within this

<span id="page-80-2"></span>**[SWS\_V2xFac\_00216] Definition of ImplementationDataType V2xFac\_Stationary**

<span id="page-80-3"></span>**[SWS\_V2xFac\_00217] Definition of ImplementationDataType V2xFac\_Energy**

<span id="page-80-1"></span>*Kind Name Mask Description*

bit diesel 0x04 Bit 2: diesel bit gasoline 0x02 Bit 1: gasoline

5

81 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit hydrogenStorage 0x40 Bit 6: hydrogen storage bit electricEnergyStorage 0x20 Bit 5: electric energy storage bit liquidPropaneGas 0x10 Bit 4: liquid propane gas bit compressedNaturalGas 0x08 Bit 3: compressed natural gas

bit ammonia 0x01 Bit 0 (LSB): ammonia

<span id="page-80-0"></span>0x00 less than 1 minute

0x01 less than 2 minutes

0x02 less than 15 minutes

0x03 equal or greater 15 minutes

structure shall be used according that document.

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

**StorageType** d

*Elements*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_EnergyStorageType

**SinceType** d

*Range*

c

c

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

*Description* BitString DE\_EnergyStorage as defined in ETSI TS 102 894-2.

present

<span id="page-81-0"></span>4

<span id="page-81-2"></span>**[SWS\_V2xFac\_00218] Definition of ImplementationDataType V2xFac\_Stationary**

*Kind Name Mask Description*

<span id="page-81-3"></span>**[SWS\_V2xFac\_00230] Definition of ImplementationDataType V2xFac\_Vehicle**

*Type* [V2xFac\\_VehicleIdentificationPresenceType](#page-82-0)

*Comment* Mark optional childs present or not

*Comment* World Manufacturer Identifier (WMI)

*Comment* Vehicle Descriptor Section (VDS) *Description* DF\_VehicleIdentification as defined in ETSI TS 102 894-2. Values for data elements within this

82 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Type* [V2xFac\\_WmiNumberType](#page-82-1)

*Type* [V2xFac\\_VdsType](#page-82-2)

structure shall be used according that document.

bit stationarySince 0x20 Bit 5: Optional child present bit stationaryCause 0x10 Bit 4: Optional child present bit carryingDangerousGoods 0x08 Bit 3: Optional child present bit numberOfOccupants 0x04 Bit 2: Optional child present bit vehicleIdentification 0x02 Bit 1: Optional child present

bit energyStorageType 0x01 Bit 0 (LSB): Optional child

*Available via* Rte\_V2xFac\_Type.h

**VehicleContainerPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

**IdentificationType** d

*Variation* –

*Kind* Structure

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VehicleIdentificationType

<span id="page-81-1"></span>presence

wmiNumber

vds

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_StationaryVehicleContainerPresenceType

*Description* Presence flags for V2xFac\_StationaryVehicleContainerType

c

*Elements*

c

c

*Elements*

<span id="page-82-0"></span>present

<span id="page-82-3"></span>**[SWS\_V2xFac\_00223] Definition of ImplementationDataType V2xFac\_Vehicle**

*Kind Name Mask Description*

<span id="page-82-4"></span>**[SWS\_V2xFac\_00243] Definition of ImplementationDataType V2xFac\_WmiNum-**

*Comment* Number of valid elements within array.

<span id="page-82-5"></span>**[SWS\_V2xFac\_00244] Definition of ImplementationDataType V2xFac\_VdsType** d

*Comment* Number of valid elements within array.

5

83 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

bit wmiNumber 0x02 Bit 1: Optional child present

bit vds 0x01 Bit 0 (LSB): Optional child

**IdentificationPresenceType** d

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_WmiNumberType

<span id="page-82-1"></span>count

values

*Kind* Structure

*Variation* –

*Available via* Rte\_V2xFac\_Type.h

*Name* V2xFac\_VdsType

<span id="page-82-2"></span>count

values

*Kind* Structure

*Variation* –

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Elements*

**berType** d

*Elements*

c

c

*Elements*

*Name* V2xFac\_VehicleIdentificationPresenceType

*Description* Presence flags for V2xFac\_VehicleIdentificationType

*Type* uint8

*Size* 3

*Comment* –

*Type* uint8

*Size* 6

*Comment* –

*Type* Array of uint8

*Description* DE\_VDS as defined in ETSI TS 102 894-2. Size of the Array shall be 6.

*Type* Array of uint8

*Description* DE\_WMInumber as defined in ETSI TS 102 894-2. Size of the Array shall be 3.

4

<span id="page-83-3"></span>**[SWS\_V2xFac\_00102] Definition of Port V2xFac\_DenBs provided by module V2x**

<span id="page-83-4"></span>**[SWS\_V2xFac\_00105] Definition of Port V2xFac\_Vdp required by module V2xFac**

84 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

*Available via* Rte\_V2xFac\_Type.h

c

<span id="page-83-0"></span>**8.7.4 Ports**

**Fac** d

c

d

c

<span id="page-83-1"></span>**8.7.4.1 V2xFac\_DenBs**

*Name* V2xFac\_DenBs

*Variation* –

<span id="page-83-2"></span>**8.7.4.2 V2xFac\_Vdp**

*Variation* –

*Name* V2xFac\_Vdp

*Kind* ProvidedPort *Interface* [V2xFacDenBs](#page-46-2)

*Kind* RequiredPort *Interface* [V2xFacVdp](#page-45-1)

*Description* Port for retrieving data from VDP application

*Description* Service port for DEN specific service requests

<span id="page-84-0"></span>**8.7.4.3 V2xFac\_VdpBasicLFC**

*Name* V2xFac\_VdpBasicLFC

*Kind* RequiredPort *Interface* [V2xFacVdpBasicLFC](#page-45-3)

*Description* Port for retrieving data from the VDP application to provide low frequency container.

**ule V2xFac** d

c

*Variation* –

<span id="page-84-1"></span>**[SWS\_V2xFac\_91610] Definition of Port V2xFac\_VdpBasicLFC required by mod-**

85 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

Compose CAM()

<span id="page-85-0"></span>**9 Sequence diagrams**

Vehicle Data Provider SW-C

<span id="page-85-1"></span>**9.1 CAM Generation and Transmission**

«module» SchM

V2xFac\_Vdp(V2xFac\_CoopAwarenessType vdpData)

V2xFac\_CaBs\_MainFunction()

**Figure 9.1: CAM Generation and Transmission**

86 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

«module» V2xFac

AUTOSAR CP R24-11

«module» V2xBtp

«module» V2xBtp

<span id="page-86-0"></span>**9.2 DENM Generation and Transmission**

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2X Application SW-C

alt Trigger DENM

alt Update DENM

alt Terminate DENM

«module» V2xFac

UpdateEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

TerminateEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

**Figure 9.2: DENM Generation and Transmission**

87 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

TriggerEvent(V2xFac\_DenMsgType, uint32, uint16, V2xFac\_GnDestinationAreaType,

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

V2xFac\_TrafficClassIdType, V2xFac\_ActionIdType\*)

Update DENM()

Update DENM()

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

Compose DENM()

«module» V2xDM

<span id="page-87-0"></span>**9.3 Message Reception**

«module» V2xBtp

«module» V2xFac

**Figure 9.3: Message Reception**

88 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2xDM\_V2xStackRxIndication(uint32, uint8\*, uint32)

V2xFac\_RxIndication(const V2xFac\_RxParamsType\*, uint16, const uint8\*)

<span id="page-88-0"></span>**10 Configuration specification**

<span id="page-88-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-18-13)

**Module Name** V2xFac

**Post-Build Variant Support** false

V2xFac.

<span id="page-88-3"></span>**10.2.1 Variants**

<span id="page-88-4"></span>**10.2.2 V2xFac**

**Included Containers**

c

<span id="page-88-5"></span>**[SWS\_V2xFac\_00238]**

Chapter [10.2](#page-88-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[8\]](#page-13-9).

The following chapters summarize all configuration parameters. The detailed meanings

Chapter [10.3](#page-96-0) specifies published information of the module V2xFac.

<span id="page-88-2"></span>**10.2 Containers and configuration parameters**

dThe V2xFac module only supports VARIANT-PRE-COMPILE.c

**[ECUC\_V2xFac\_00001] Definition of EcucModuleDef V2xFac** d

[V2xFacConfig](#page-94-2) 1 This container contains the configuration parameters and sub

[V2xFacGeneral](#page-89-1) 1 This container contains the general configuration parameters of

89 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

the Vehicle-2-X Facilities

<span id="page-88-6"></span>containers of the AUTOSAR V2xFac module.

**Description** Configuration of the V2xFac module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

of the parameters describe Chapter [7](#page-20-0) and Chapter [8.](#page-33-0)

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSARParameterDefinition: EcucDefinitionCollection

V2xFac: EcucModuleDef

**Figure 10.1: ECU Configuration V2xFacilities**

**[ECUC\_V2xFac\_00002] Definition of EcucParamConfContainerDef V2xFacGen-**

**Description** This container contains the general configuration parameters of the Vehicle-2-X

[V2xFacCaBsMainFunctionPeriod](#page-90-0) 1 [\[ECUC\\_V2xFac\\_00006\]](#page-90-1) [V2xFacDenBsMainFunctionPeriod](#page-90-2) 1 [\[ECUC\\_V2xFac\\_00005\]](#page-90-3) [V2xFacDevErrorDetect](#page-90-4) 1 [\[ECUC\\_V2xFac\\_00004\]](#page-90-5) [V2xFacRxSMainFunctionPeriod](#page-91-0) 1 [\[ECUC\\_V2xFac\\_00015\]](#page-91-1) [V2xFacStationType](#page-91-2) 1 [\[ECUC\\_V2xFac\\_00007\]](#page-91-3) [V2xFacVersionInfoApi](#page-92-0) 1 [\[ECUC\\_V2xFac\\_00003\]](#page-92-1)

90 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-89-1"></span>Facilities

**Parameter Name Multiplicity ECUC ID**

+module

+container +container

upperMultiplicity = 1 lowerMultiplicity = 0

V2xFacGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-89-0"></span>**10.2.3 V2xFacGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** V2xFacGeneral **Parent Container** [V2xFac](#page-88-6)

**eral** d

<span id="page-90-1"></span>**[ECUC\_V2xFac\_00006] Definition of EcucFloatParamDef V2xFacCaBsMainFunc-**

**Description** This parameter defines the schedule period of V2xFac\_CaBs\_MainFunction.Unit: [s]

**Link time** –

<span id="page-90-2"></span>**Post-build time** –

<span id="page-90-3"></span>**[ECUC\_V2xFac\_00005] Definition of EcucFloatParamDef V2xFacDenBsMain**

**Description** This parameter defines the schedule period of V2xFac\_DenBs\_MainFunction.Unit: [s]

**Link time** –

**Post-build time** –

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

<span id="page-90-4"></span>• true: enabled (ON) • false: disabled (OFF)

<span id="page-90-5"></span>**[ECUC\_V2xFac\_00004] Definition of EcucBooleanParamDef V2xFacDevErrorDe-**

5

91 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Pre-compile time** X All Variants

<span id="page-90-0"></span>**Pre-compile time** X All Variants

**tionPeriod** d

**Parameter Name** V2xFacCaBsMainFunctionPeriod

**Parameter Name** V2xFacDenBsMainFunctionPeriod

**Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**FunctionPeriod** d

c

c

**tect** d

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xFacDevErrorDetect **Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

4

<span id="page-91-1"></span>**[ECUC\_V2xFac\_00015] Definition of EcucFloatParamDef V2xFacRxSMainFunc-**

**Description** This parameter defines the schedule period of V2xFac\_RxS\_MainFunction.Unit: [s]

**Link time** –

**Post-build time** –

<span id="page-91-3"></span>**[ECUC\_V2xFac\_00007] Definition of EcucEnumerationParamDef V2xFacStation**

**Description** This configuration value defines the station type information of the originating ITS-S, RoadSideUnit (15) not supported by AUTOSAR.

–

<span id="page-91-2"></span>V2XFAC\_ST\_BUS – V2XFAC\_ST\_CYCLIST – V2XFAC\_ST\_HEAVYTRUCK – V2XFAC\_ST\_LIGHTTRUCK – V2XFAC\_ST\_MOPED – V2XFAC\_ST\_MOTORCYCLE – V2XFAC\_ST\_PASSENGERCAR – V2XFAC\_ST\_PEDESTRIAN –

V2XFAC\_ST\_TRAILER –

5

92 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

V2XFAC\_ST\_ SPECIALVEHICLES

**Pre-compile time** X All Variants

**Link time** –

<span id="page-91-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xFacStationType **Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Parameter Name** V2xFacRxSMainFunctionPeriod

**Value Configuration Class**

c

c

**Type** d

**Range**

**tionPeriod** d

<span id="page-92-2"></span>4

**Pre-compile time** X All Variants

V2XFAC\_ST\_TRAM – V2XFAC\_ST\_UNKNOWN –

**Link time** –

**Post-build time** –

<span id="page-92-1"></span>**[ECUC\_V2xFac\_00003] Definition of EcucBooleanParamDef V2xFacVersionInfo**

**Description** Enable/disables the API for reading the version information of the V2xFac Module.

**Link time** –

**Post-build time** –

93 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Pre-compile time** X All Variants

<span id="page-92-0"></span>• true: enabled (ON) • false: disabled (OFF)

**Default value** [V2XFAC\\_ST\\_UNKNOWN](#page-92-2)

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** V2xFacVersionInfoApi **Parent Container** [V2xFacGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

**Api** d

V2XFAC\_ST\_UNKNOWN: EcucEnumerationLiteralDef

min = 0 max = INF defaultValue = 0.1 lowerMultiplicity = 1 upperMultiplicity = 1

V2xFacRxSMainFunctionPeriod: EcucFloatParamDef

V2XFAC\_ST\_CYCLIST: EcucEnumerationLiteralDef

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

+literal

**Figure 10.2: ECU Configuration V2xFacGeneral**

94 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

+literal

V2XFAC\_ST\_TRAILER: EcucEnumerationLiteralDef

+literal

+literal

+literal

V2XFAC\_ST\_TRAM: EcucEnumerationLiteralDef

V2xFacGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

V2xFacVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

V2xFacDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF defaultValue = 0.1

min = 0 max = INF defaultValue = 0.1

V2xFacStationType: EcucEnumerationParamDef defaultValue = V2XFAC\_ST\_UNKNOWN

V2xFacDenBsMainFunctionPeriod: EcucFloatParamDef

V2xFacCaBsMainFunctionPeriod: EcucFloatParamDef

AUTOSAR CP R24-11

V2XFAC\_ST\_PEDESTRIAN: EcucEnumerationLiteralDef

V2XFAC\_ST\_MOPED: EcucEnumerationLiteralDef

V2XFAC\_ST\_PASSENGERCAR: EcucEnumerationLiteralDef

> V2XFAC\_ST\_LIGHTTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_HEAVYTRUCK: EcucEnumerationLiteralDef

V2XFAC\_ST\_SPECIALVEHICLES: EcucEnumerationLiteralDef

**[ECUC\_V2xFac\_00011] Definition of EcucParamConfContainerDef V2xFacConfig**

**Description** This container contains the configuration parameters and sub containers of the

[V2xFacDmMsgConfig](#page-94-3) 1..\* This container contains the configuration of all messages that

+subContainer

**Figure 10.3: ECU Configuration V2xFacConfig**

**[ECUC\_V2xFac\_00012] Definition of EcucParamConfContainerDef V2xFacDm**

**Description** This container contains the configuration of all messages that shall be passed on to the

95 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Link time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-94-3"></span>V2x Data Manager.

shall be passed on to the V2x Data Manager.

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-94-2"></span>AUTOSAR V2xFac module.

**Container Name Multiplicity Scope / Dependency**

V2xFacConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-94-0"></span>**10.2.4 V2xFacConfig**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Container Name** V2xFacConfig **Parent Container** [V2xFac](#page-88-6)

<span id="page-94-1"></span>**10.2.5 V2xFacDmMsgConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** V2xFacDmMsgConfig **Parent Container** [V2xFacConfig](#page-94-2)

**MsgConfig** d

d

c

**Included Parameters**

**No Included Containers**

**Parameter Name** V2xFacDmPortId **Parent Container** [V2xFacDmMsgConfig](#page-94-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** V2xFacV2xMessageId **Parent Container** [V2xFacDmMsgConfig](#page-94-3)

**Type** EcucIntegerParamDef

c

c

**Id** d

c

**Parameter Name Multiplicity ECUC ID**

[V2xFacDmPortId](#page-95-0) 1 [\[ECUC\\_V2xFac\\_00013\]](#page-95-1) [V2xFacV2xMessageId](#page-95-2) 1 [\[ECUC\\_V2xFac\\_00016\]](#page-95-3) [V2xFacDmMsgRef](#page-96-1) 1 [\[ECUC\\_V2xFac\\_00014\]](#page-96-2)

<span id="page-95-1"></span>**[ECUC\_V2xFac\_00013] Definition of EcucIntegerParamDef V2xFacDmPortId** d

**Description** This parameter contains the destination port identifier that references the V2x

**Link time** –

**Post-build time** –

<span id="page-95-3"></span>**[ECUC\_V2xFac\_00016] Definition of EcucIntegerParamDef V2xFacV2xMessage**

**Description** This parameter contains the message identifier related to the V2X message that can be

**Pre-compile time** X All Variants

is not intended by the standard.

**Link time** –

**Post-build time** –

96 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-95-2"></span>received on the associated BTP port as specified in ETSI ITS 102 894-2. Note: Nothing precludes to use several message configurations to receive the same type of message on several BTP ports or several messages on the same BTP port, even if this

**Pre-compile time** X All Variants

<span id="page-95-0"></span>message.

<span id="page-96-2"></span>**[ECUC\_V2xFac\_00014] Definition of EcucReferenceDef V2xFacDmMsgRef** d

**Link time** –

**Post-build time** –

V2xFacDmMsgRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

V2xFacDmPortId: EcucIntegerParamDef

V2xFacV2xMessageId: EcucIntegerParamDef

**Figure 10.4: ECU Configuration V2XFacDmMsgConfig**

97 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

For details refer to the chapter 10.3 "Published Information" in [\[8\]](#page-13-9).

+parameter

+parameter

<span id="page-96-1"></span>**Pre-compile time** X All Variants

**Parameter Name** V2xFacDmMsgRef **Parent Container** [V2xFacDmMsgConfig](#page-94-3)

**Multiplicity** 1

V2xFacDmMsgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Value Configuration Class**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.3 Published Information**

**Description** Symbolic name reference to [V2xDMMessage]

**Type** Symbolic name reference to V2xDMMessage

AUTOSAR CP R24-11

V2xDMMessage: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from V2XDataManager)

<span id="page-97-0"></span>**A Not applicable requirements**

98 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

N/A

<span id="page-98-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R24-11.**

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-63-2)

[\[SWS\\_V2xFac\\_-](#page-61-2)

[\[SWS\\_V2xFac\\_-](#page-60-3)

[\[SWS\\_V2xFac\\_-](#page-66-2)

[\[SWS\\_V2xFac\\_-](#page-62-3)

[\[SWS\\_V2xFac\\_-](#page-61-3)

[\[SWS\\_V2xFac\\_-](#page-65-2)

[\[SWS\\_V2xFac\\_-](#page-62-4)

[\[SWS\\_V2xFac\\_-](#page-57-1)

[\[SWS\\_V2xFac\\_-](#page-56-3)

[\[SWS\\_V2xFac\\_-](#page-60-4)

[\[SWS\\_V2xFac\\_-](#page-59-1)

[\[SWS\\_V2xFac\\_-](#page-56-4)

[\[SWS\\_V2xFac\\_-](#page-58-2)

[\[SWS\\_V2xFac\\_-](#page-58-3)

[00050\]](#page-63-2)

[00051\]](#page-61-2)

[00052\]](#page-60-3)

[00053\]](#page-66-2)

[00054\]](#page-62-3)

[00055\]](#page-61-3)

[00056\]](#page-65-2)

[00060\]](#page-62-4)

[00173\]](#page-57-1)

[00174\]](#page-56-3)

[00175\]](#page-60-4)

[00176\]](#page-59-1)

[00177\]](#page-56-4)

[00184\]](#page-58-2)

[00187\]](#page-58-3)

<span id="page-98-2"></span>**B.1.1 Added Specification Items in R24-11**

FrequencyType

FrequencyType

Type

FrequencyPresenceType

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-98-1"></span>**B.1 Specification Item History of this document compared to AU-**

Definition of ImplementationDataType V2xFac\_VehicleLengthType

Definition of ImplementationDataType V2xFac\_CurvatureType

Definition of ImplementationDataType V2xFac\_YawRateType

Definition of ImplementationDataType V2xFac\_PathPointType

Definition of ImplementationDataType V2xFac\_LongitudinalAccelerationType

Definition of ImplementationDataType V2xFac\_SteeringWheelAngleType

Definition of ImplementationDataType V2xFac\_LateralAccelerationType

Definition of ImplementationDataType V2xFac\_VerticalAccelerationType

Definition of ImplementationDataType V2xFac\_BasicVehicleContainerHigh

Definition of ImplementationDataType V2xFac\_BasicVehicleContainerHigh

Definition of ImplementationDataType V2xFac\_CurvatureCalculationMode

Definition of ImplementationDataType V2xFac\_AccelerationControlType

Definition of ImplementationDataType V2xFac\_CurvartureConfidenceType

Definition of ImplementationDataType V2xFac\_BasicVehicleContainerLow

5

99 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Definition of ImplementationDataType V2xFac\_DriveDirectionType

4

Reception of a New High Frequency Container

Low Frequency Container reception

Definition of ImplementationDataType V2xFac\_VehicleRoleType

Definition of ImplementationDataType V2xFac\_ExteriorLightsType

Definition of ImplementationDataType V2xFac\_PathPointPresenceType

Definition of ImplementationDataType V2xFac\_VehicleLengthConfidence

Definition of ImplementationDataType V2xFac\_YawRateConfidenceType

Use last received Low Frequency Container on VDP request only

Definition of Port V2xFac\_VdpBasicLFC required by module V2xFac

Definition of SenderReceiverInterface V2xFacVdpBasicLFC

**Table B.1: Added Specification Items in R24-11**

Definition of SenderReceiverInterface V2xFacVdp

**Table B.2: Changed Specification Items in R24-11**

00166] Definition of ImplementationDataType V2xFac\_ClosedLanesPresenceType

00167] Definition of ImplementationDataType V2xFac\_HardShoulderStatusType 5

100 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Number Heading**

IndicationType

<span id="page-99-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-99-1"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-64-1)

[\[SWS\\_V2xFac\\_-](#page-60-5)

[\[SWS\\_V2xFac\\_-](#page-62-5)

[\[SWS\\_V2xFac\\_-](#page-63-3)

[\[SWS\\_V2xFac\\_-](#page-65-3)

[\[SWS\\_V2xFac\\_-](#page-45-4)

[\[SWS\\_V2xFac\\_-](#page-45-5)

[\[SWS\\_V2xFac\\_-](#page-46-8)

[\[SWS\\_V2xFac\\_-](#page-45-6)

[\[SWS\\_V2xFac\\_-](#page-84-1)

[\[SWS\\_V2xFac\\_-](#page-45-7)

[SWS\_V2xFac\_-

[SWS\_V2xFac\_-

[00095\]](#page-45-7)

[00188\]](#page-64-1)

[00189\]](#page-60-5)

[00190\]](#page-62-5)

[00239\]](#page-63-3)

[00245\]](#page-65-3)

[00321\]](#page-45-4)

[00322\]](#page-45-5)

[00323\]](#page-46-8)

[91609\]](#page-45-6)

[91610\]](#page-84-1)

4

**Table B.3: Deleted Specification Items in R24-11**

<span id="page-100-0"></span>**B.2 Specification Item History of this document compared to AU-**

5

101 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

00168] Definition of ImplementationDataType V2xFac\_DrivingLaneStatusType

00226] Definition of ImplementationDataType V2xFac\_ClosedLanesType

**Number Heading**

**TOSAR R23-11.**

**Number Heading**

<span id="page-100-1"></span>**B.2.1 Added Specification Items in R23-11**

[SWS\_V2xFac\_-

[SWS\_V2xFac\_-

[\[SWS\\_V2xFac\\_-](#page-21-3)

[\[SWS\\_V2xFac\\_-](#page-22-3)

[\[SWS\\_V2xFac\\_-](#page-22-6)

[\[SWS\\_V2xFac\\_-](#page-23-1)

[\[SWS\\_V2xFac\\_-](#page-23-4)

[\[SWS\\_V2xFac\\_-](#page-23-2)

[\[SWS\\_V2xFac\\_-](#page-23-5)

[\[SWS\\_V2xFac\\_-](#page-23-3)

[\[SWS\\_V2xFac\\_-](#page-23-6)

[\[SWS\\_V2xFac\\_-](#page-24-3)

[\[SWS\\_V2xFac\\_-](#page-25-2)

[\[SWS\\_V2xFac\\_-](#page-27-5)

[\[SWS\\_V2xFac\\_-](#page-27-6)

[00001\]](#page-21-3)

[00004\]](#page-22-3)

[00006\]](#page-22-6)

[00008\]](#page-23-1)

[00009\]](#page-23-4)

[00010\]](#page-23-2)

[00011\]](#page-23-5)

[00014\]](#page-23-3)

[00015\]](#page-23-6)

[00016\]](#page-24-3)

[00019\]](#page-25-2)

[00025\]](#page-27-5)

[00027\]](#page-27-6)

4

Definiton of development errors in module V2xFac

Definition of imported datatypes of module V2xFac

Definition of ImplementationDataType V2xFac\_ItsPduHeaderType

Definition of ImplementationDataType V2xFac\_PosConfidenceEllipseType

Definition of ImplementationDataType V2xFac\_ReferencePositionType

Definition of ImplementationDataType V2xFac\_DenmMessageRootType

Definition of ImplementationDataType V2xFac\_ManagementContainerType

Definition of ImplementationDataType V2xFac\_SituationContainerType

Definition of ImplementationDataType V2xFac\_CauseCodeType

Definition of ImplementationDataType V2xFac\_EventHistoryType

Definition of ImplementationDataType V2xFac\_EventPointType

5

102 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Definition of ImplementationDataType V2xFac\_LocationContainerType

Definition of ImplementationDataType V2xFac\_AlacarteContainerType

Definition of ImplementationDataType V2xFac\_ImpactReductionContainer

Definition of ImplementationDataType V2xFac\_StationaryVehicleContainer

Definition of ImplementationDataType V2xFac\_PathHistoryType

Definition of ImplementationDataType V2xFac\_DenMsgType

Definition of ImplementationDataType V2xFac\_AltitudeType

Definition of ImplementationDataType V2xFac\_HeadingType

Definition of ImplementationDataType V2xFac\_SpeedType

Definition of datatype V2xFac\_RxParamsType

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-28-4)

[\[SWS\\_V2xFac\\_-](#page-32-6)

[\[SWS\\_V2xFac\\_-](#page-33-5)

[\[SWS\\_V2xFac\\_-](#page-33-6)

[\[SWS\\_V2xFac\\_-](#page-35-2)

[\[SWS\\_V2xFac\\_-](#page-51-3)

[\[SWS\\_V2xFac\\_-](#page-53-3)

[\[SWS\\_V2xFac\\_-](#page-53-4)

[\[SWS\\_V2xFac\\_-](#page-53-5)

[\[SWS\\_V2xFac\\_-](#page-54-2)

[\[SWS\\_V2xFac\\_-](#page-55-2)

[\[SWS\\_V2xFac\\_-](#page-35-3)

[\[SWS\\_V2xFac\\_-](#page-67-2)

[\[SWS\\_V2xFac\\_-](#page-68-1)

[\[SWS\\_V2xFac\\_-](#page-70-3)

[\[SWS\\_V2xFac\\_-](#page-55-3)

[\[SWS\\_V2xFac\\_-](#page-71-2)

[\[SWS\\_V2xFac\\_-](#page-72-2)

[\[SWS\\_V2xFac\\_-](#page-73-2)

[\[SWS\\_V2xFac\\_-](#page-75-2)

[\[SWS\\_V2xFac\\_-](#page-76-2)

[\[SWS\\_V2xFac\\_-](#page-79-2)

Type

Type

[00029\]](#page-28-4)

[00031\]](#page-32-6)

[00032\]](#page-33-5)

[00034\]](#page-33-6)

[00036\]](#page-35-2)

[00037\]](#page-51-3)

[00038\]](#page-53-3)

[00039\]](#page-53-4)

[00040\]](#page-53-5)

[00047\]](#page-54-2)

[00059\]](#page-55-2)

[00069\]](#page-35-3)

[00070\]](#page-67-2)

[00071\]](#page-68-1)

[00073\]](#page-70-3)

[00074\]](#page-55-3)

[00075\]](#page-71-2)

[00076\]](#page-72-2)

[00077\]](#page-73-2)

[00078\]](#page-75-2)

[00079\]](#page-76-2)

[00081\]](#page-79-2)

4

Definition of API function V2xFac\_GetVersionInfo

Definition of callback function V2xFac\_RxIndication

Definition of mandatory interfaces in module V2xFac

Definition of optional interfaces in module V2xFac

Definition of SenderReceiverInterface V2xFacVdp

Definition of ClientServerInterface V2xFacDenBs

Definition of Port V2xFac\_DenBs provided by module V2xFac

Definition of API function V2xFac\_V2xM\_CommitPseudonymChange

5

103 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Definition of Port V2xFac\_Vdp required by module V2xFac

Definition of scheduled function V2xFac\_CaBs\_MainFunction

Definition of scheduled function V2xFac\_DenBs\_MainFunction

Definition of API function V2xFac\_V2xM\_PreparePseudonymChange

Definition of API function V2xFac\_Init

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-36-3)

[\[SWS\\_V2xFac\\_-](#page-36-4)

[\[SWS\\_V2xFac\\_-](#page-36-5)

[\[SWS\\_V2xFac\\_-](#page-37-1)

[\[SWS\\_V2xFac\\_-](#page-41-3)

[\[SWS\\_V2xFac\\_-](#page-42-3)

[\[SWS\\_V2xFac\\_-](#page-42-4)

[\[SWS\\_V2xFac\\_-](#page-43-5)

[\[SWS\\_V2xFac\\_-](#page-44-4)

[\[SWS\\_V2xFac\\_-](#page-44-5)

[\[SWS\\_V2xFac\\_-](#page-45-7)

[\[SWS\\_V2xFac\\_-](#page-46-9)

[\[SWS\\_V2xFac\\_-](#page-46-10)

[\[SWS\\_V2xFac\\_-](#page-83-3)

[\[SWS\\_V2xFac\\_-](#page-83-4)

[\[SWS\\_V2xFac\\_-](#page-32-5)

[\[SWS\\_V2xFac\\_-](#page-22-4)

[\[SWS\\_V2xFac\\_-](#page-37-2)

[\[SWS\\_V2xFac\\_-](#page-37-3)

[\[SWS\\_V2xFac\\_-](#page-37-4)

[\[SWS\\_V2xFac\\_-](#page-38-1)

[\[SWS\\_V2xFac\\_-](#page-38-2)

[00082\]](#page-36-3)

[00084\]](#page-36-4)

[00085\]](#page-36-5)

[00086\]](#page-37-1)

[00088\]](#page-41-3)

[00090\]](#page-42-3)

[00091\]](#page-42-4)

[00092\]](#page-43-5)

[00093\]](#page-44-4)

[00094\]](#page-44-5)

[00095\]](#page-45-7)

[00098\]](#page-46-9)

[00099\]](#page-46-10)

[00102\]](#page-83-3)

[00105\]](#page-83-4)

[00106\]](#page-32-5)

[00116\]](#page-22-4)

[00136\]](#page-37-2)

[00137\]](#page-37-3)

[00138\]](#page-37-4)

[00140\]](#page-38-1)

[00141\]](#page-38-2)

4

Definition of API function V2xFac\_V2xM\_AbortPseudonymChange

Definition of API function V2xFac\_V2xM\_SetTGenCamDcc

Definition of API function V2xFac\_V2xM\_SetCaBsOperation

Definition of ImplementationDataType V2xFac\_TrafficClassIdType

Definition of ImplementationDataType V2xFac\_GnAreaShapeType

00166] Definition of ImplementationDataType V2xFac\_ClosedLanesPresenceType

00167] Definition of ImplementationDataType V2xFac\_HardShoulderStatusType

00168] Definition of ImplementationDataType V2xFac\_DrivingLaneStatusType

5

104 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Definition of ImplementationDataType V2xFac\_GnDestinationAreaType

Definition of ImplementationDataType V2xFac\_AltitudeConfidenceType

Definition of ImplementationDataType V2xFac\_DenMsgPresenceType

Definition of ImplementationDataType V2xFac\_RelevanceDistanceType

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-38-3)

[\[SWS\\_V2xFac\\_-](#page-39-2)

[\[SWS\\_V2xFac\\_-](#page-39-3)

[\[SWS\\_V2xFac\\_-](#page-39-4)

[\[SWS\\_V2xFac\\_-](#page-39-5)

[\[SWS\\_V2xFac\\_-](#page-40-1)

[\[SWS\\_V2xFac\\_-](#page-40-2)

[\[SWS\\_V2xFac\\_-](#page-40-3)

[\[SWS\\_V2xFac\\_-](#page-40-4)

[\[SWS\\_V2xFac\\_-](#page-41-4)

[\[SWS\\_V2xFac\\_-](#page-41-5)

[\[SWS\\_V2xFac\\_-](#page-41-6)

[\[SWS\\_V2xFac\\_-](#page-41-7)

[\[SWS\\_V2xFac\\_-](#page-49-3)

[\[SWS\\_V2xFac\\_-](#page-50-2)

[\[SWS\\_V2xFac\\_-](#page-50-3)

[\[SWS\\_V2xFac\\_-](#page-52-1)

[SWS\_V2xFac\_-

[SWS\_V2xFac\_-

[SWS\_V2xFac\_-

[\[SWS\\_V2xFac\\_-](#page-67-3)

[\[SWS\\_V2xFac\\_-](#page-69-2)

[00142\]](#page-38-3)

[00144\]](#page-39-2)

[00145\]](#page-39-3)

[00146\]](#page-39-4)

[00148\]](#page-39-5)

[00149\]](#page-40-1)

[00150\]](#page-40-2)

[00152\]](#page-40-3)

[00153\]](#page-40-4)

[00154\]](#page-41-4)

[00158\]](#page-41-5)

[00159\]](#page-41-6)

[00160\]](#page-41-7)

[00162\]](#page-49-3)

[00163\]](#page-50-2)

[00164\]](#page-50-3)

[00165\]](#page-52-1)

[00199\]](#page-67-3)

[00200\]](#page-69-2)

4

Definition of ImplementationDataType V2xFac\_RelevanceTrafficDirection

Definition of ImplementationDataType V2xFac\_ManagementContainer

Definition of ImplementationDataType V2xFac\_SituationContainerPresence

Definition of ImplementationDataType V2xFac\_EventPointPresenceType

Definition of ImplementationDataType V2xFac\_LocationContainerPresence

Definition of ImplementationDataType V2xFac\_PositioningSolutionTypeType

Definition of ImplementationDataType V2xFac\_AlacarteContainerPresence

Definition of ImplementationDataType V2xFac\_PositionOfPillarsType

Definition of ImplementationDataType V2xFac\_StationarySinceType

Definition of ImplementationDataType V2xFac\_EnergyStorageType

Definition of ImplementationDataType V2xFac\_ActionIdType

5

105 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

00226] Definition of ImplementationDataType V2xFac\_ClosedLanesType

Definition of ImplementationDataType V2xFac\_PositionOfOccupantsType

Definition of ImplementationDataType V2xFac\_StationaryVehicleContainer

Definition of ImplementationDataType V2xFac\_VehicleIdentificationPresence

Definition of ImplementationDataType V2xFac\_DeltaReferencePositionType

Definition of ImplementationDataType V2xFac\_VehicleIdentificationType

Definition of ImplementationDataType V2xFac\_TracesType

**Number Heading**

Type

Type

Type

Type

PresenceType

Type

PresenceType

[\[SWS\\_V2xFac\\_-](#page-70-4)

[\[SWS\\_V2xFac\\_-](#page-70-5)

[\[SWS\\_V2xFac\\_-](#page-71-3)

[\[SWS\\_V2xFac\\_-](#page-72-3)

[\[SWS\\_V2xFac\\_-](#page-74-2)

[\[SWS\\_V2xFac\\_-](#page-74-3)

[\[SWS\\_V2xFac\\_-](#page-75-3)

[\[SWS\\_V2xFac\\_-](#page-76-3)

[\[SWS\\_V2xFac\\_-](#page-78-2)

[\[SWS\\_V2xFac\\_-](#page-78-3)

[\[SWS\\_V2xFac\\_-](#page-80-2)

[\[SWS\\_V2xFac\\_-](#page-80-3)

[\[SWS\\_V2xFac\\_-](#page-81-2)

[\[SWS\\_V2xFac\\_-](#page-82-3)

[\[SWS\\_V2xFac\\_-](#page-51-4)

[\[SWS\\_V2xFac\\_-](#page-54-3)

[SWS\_V2xFac\_-

[\[SWS\\_V2xFac\\_-](#page-81-3)

[\[SWS\\_V2xFac\\_-](#page-20-1)

[\[SWS\\_V2xFac\\_-](#page-20-3)

[\[SWS\\_V2xFac\\_-](#page-88-5)

[00201\]](#page-70-4)

[00202\]](#page-70-5)

[00203\]](#page-71-3)

[00204\]](#page-72-3)

[00205\]](#page-74-2)

[00206\]](#page-74-3)

[00207\]](#page-75-3)

[00208\]](#page-76-3)

[00209\]](#page-78-2)

[00210\]](#page-78-3)

[00216\]](#page-80-2)

[00217\]](#page-80-3)

[00218\]](#page-81-2)

[00223\]](#page-82-3)

[00224\]](#page-51-4)

[00225\]](#page-54-3)

[00230\]](#page-81-3)

[00231\]](#page-20-1)

[00232\]](#page-20-3)

[00238\]](#page-88-5)

4

Definition of ImplementationDataType V2xFac\_TerminationType

Definition of ImplementationDataType V2xFac\_RoadTypeType

Definition of ImplementationDataType V2xFac\_WmiNumberType

Definition of ImplementationDataType V2xFac\_VdsType

Definition of scheduled function V2xFac\_RxS\_MainFunction

5

106 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

Definition of ImplementationDataType V2xFac\_RequestResponseIndication

**Number Heading**

Type

[\[SWS\\_V2xFac\\_-](#page-69-3)

[\[SWS\\_V2xFac\\_-](#page-73-3)

[\[SWS\\_V2xFac\\_-](#page-79-3)

[\[SWS\\_V2xFac\\_-](#page-82-4)

[\[SWS\\_V2xFac\\_-](#page-82-5)

[\[SWS\\_V2xFac\\_-](#page-21-4)

[\[SWS\\_V2xFac\\_-](#page-22-7)

[\[SWS\\_V2xFac\\_-](#page-24-4)

[\[SWS\\_V2xFac\\_-](#page-24-5)

[\[SWS\\_V2xFac\\_-](#page-24-6)

[\[SWS\\_V2xFac\\_-](#page-20-4)

[\[SWS\\_V2xFac\\_-](#page-20-2)

[\[SWS\\_V2xFac\\_-](#page-31-6)

[\[SWS\\_V2xFac\\_-](#page-66-3)

[\[SWS\\_V2xFac\\_-](#page-43-4)

[\[SWS\\_V2xFac\\_-](#page-43-3)

[\[SWS\\_V2xFac\\_-](#page-27-4)

[\[SWS\\_V2xFac\\_-](#page-25-3)

[\[SWS\\_V2xFac\\_-](#page-31-3)

[\[SWS\\_V2xFac\\_-](#page-31-4)

[\[SWS\\_V2xFac\\_-](#page-26-0)

[\[SWS\\_V2xFac\\_-](#page-30-0)

[00240\]](#page-69-3)

[00241\]](#page-73-3)

[00242\]](#page-79-3)

[00243\]](#page-82-4)

[00244\]](#page-82-5)

[00247\]](#page-21-4)

[00248\]](#page-22-7)

[00294\]](#page-24-4)

[00295\]](#page-24-5)

[00296\]](#page-24-6)

[00300\]](#page-20-4)

[00301\]](#page-20-2)

[00303\]](#page-31-6)

[00304\]](#page-66-3)

[00305\]](#page-43-4)

[00306\]](#page-43-3)

[00307\]](#page-27-4)

[20168\]](#page-25-3)

[20185\]](#page-31-3)

[20215\]](#page-31-4)

[20256\]](#page-26-0)

[20257\]](#page-30-0)

4

**Table B.4: Added Specification Items in R23-11**

107 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

**Number Heading**

[\[SWS\\_V2xFac\\_-](#page-31-5)

[\[SWS\\_V2xFac\\_-](#page-25-4)

[\[SWS\\_V2xFac\\_-](#page-26-1)

[\[SWS\\_V2xFac\\_-](#page-26-2)

[\[SWS\\_V2xFac\\_-](#page-26-3)

[\[SWS\\_V2xFac\\_-](#page-26-4)

[\[SWS\\_V2xFac\\_-](#page-24-2)

[\[SWS\\_V2xFac\\_-](#page-26-5)

[\[SWS\\_V2xFac\\_-](#page-24-1)

[\[SWS\\_V2xFac\\_-](#page-28-5)

[\[SWS\\_V2xFac\\_-](#page-29-0)

[\[SWS\\_V2xFac\\_-](#page-29-1)

[\[SWS\\_V2xFac\\_-](#page-29-2)

[\[SWS\\_V2xFac\\_-](#page-29-3)

[\[SWS\\_V2xFac\\_-](#page-30-2)

[\[SWS\\_V2xFac\\_-](#page-30-3)

[\[SWS\\_V2xFac\\_-](#page-22-5)

[\[SWS\\_V2xFac\\_-](#page-30-1)

[\[SWS\\_V2xFac\\_-](#page-21-1)

[\[SWS\\_V2xFac\\_-](#page-21-2)

[20259\]](#page-31-5)

[20285\]](#page-25-4)

[20286\]](#page-26-1)

[20287\]](#page-26-2)

[20288\]](#page-26-3)

[20289\]](#page-26-4)

[20291\]](#page-24-2)

[20292\]](#page-26-5)

[20297\]](#page-24-1)

[20302\]](#page-28-5)

[20303\]](#page-29-0)

[20304\]](#page-29-1)

[20305\]](#page-29-2)

[20306\]](#page-29-3)

[20307\]](#page-30-2)

[20308\]](#page-30-3)

[20313\]](#page-22-5)

[20318\]](#page-30-1)

[20444\]](#page-21-1)

[20445\]](#page-21-2)

<span id="page-107-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-107-1"></span>**B.2.3 Deleted Specification Items in R23-11**

108 of 108 Document ID 795: AUTOSAR\_CP\_SWS\_V2XFacilities

none

none