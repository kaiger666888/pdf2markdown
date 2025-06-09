• Removal of Tx confirmation and

• Various corrections in service API and

• Modification of ECUC configuration related to security configuration

• Added V2xM module id and missing

• Return codes and error reporting added

• Changed Document Status from Final to

• Editorial changes to reflect the

• Update referenced Documents

introduction of V2xDM

• Editorial Changes

• Editorial changes

Published

5

1 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

transaction ID

ECUC id

V2XFac API mapping

**Document Title** Specification of Vehicle-2-X

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 796

Management

**Document Change History**

• Fixed position and time parameter

• Header file clean-up

• Editorial Changes

• Editorial Changes

• Initial Release

names

4

2 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-16-0) 17

4 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

[7.1 Startup behavior](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Shutdown behavior](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Identity management](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Security](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5 Position and Time](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6 DCC Management](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7 Error Classification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.7.1 Development Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.7.2 Runtime Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.3 Transient Faults](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.4 Production Errors](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.5 Extended Production Errors](#page-21-3) . . . . . . . . . . . . . . . . . . . . 22 [7.8 Security Events](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [5.2 AUTOSAR EcuM \(Ecu State Manager\)](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [5.3 AUTOSAR CSM \(Cryptographic Service Manager\)](#page-12-3) . . . . . . . . . . . . 13 [5.4 AUTOSAR NvM \(NVRAMManager\)](#page-12-4) . . . . . . . . . . . . . . . . . . . . . 13 [5.5 AUTOSAR Math libraries \(Mfl, Efx\)](#page-12-5) . . . . . . . . . . . . . . . . . . . . . 13 [5.6 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.6.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Authorisation Tickets and Pseudonyms](#page-11-3) . . . . . . . . . . . . . . . . . . . 12

[1.1 Architectural overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.1 Position and Time management \(POTI\)](#page-7-1) . . . . . . . . . . . . . 8 [1.2.2 Identity](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.3 Security](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2.4 Decentralized Congestion Control \(DCC\)](#page-7-4) . . . . . . . . . . . . 8

**Contents**

[8 API specification](#page-22-0) 23

5 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 V2xM\\_ConfigType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.2 V2x\\_GnPacketTransportType](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [8.2.3 V2x\\_GnDestinationType](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.4 V2x\\_GnAddressType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.5 V2x\\_GnAreaShapeType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.6 V2x\\_GnDestinationAreaType](#page-24-2) . . . . . . . . . . . . . . . . . . . 25 [8.2.7 V2x\\_GnTxResultType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.8 V2x\\_SecProfileType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.9 V2x\\_SecReturnType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.10 V2x\\_MaximumPacketLifetimeType](#page-26-1) . . . . . . . . . . . . . . . . 27 [8.2.11 V2x\\_TrafficClassIdType](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.12 V2x\\_ChanType](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.13 V2x\\_GnUpperProtocolType](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28 [8.2.14 V2x\\_GnLongPositionVectorType](#page-28-0) . . . . . . . . . . . . . . . . . 29 [8.2.15 V2x\\_PseudonymType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.16 V2x\\_SecReportType](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3 Function definitions](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 V2xM\\_Init](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.2 V2xM\\_GetVersionInfo](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.3 V2xM\\_GetPositionAndTime](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.3.4 V2xM\\_GetRefTimePtr](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.5 V2xM\\_V2xGn\\_ReqEncap](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.3.6 V2xM\\_V2xGn\\_ReqDecap](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.7 V2xM\\_TriggerPseudonymChange](#page-35-0) . . . . . . . . . . . . . . . . 36 [8.3.8 V2xM\\_LockPseudonymChange](#page-36-0) . . . . . . . . . . . . . . . . . 37 [8.3.9 V2xM\\_UnlockPseudonymChange](#page-36-1) . . . . . . . . . . . . . . . . 37 [8.3.10 V2xM\\_V2xGn\\_SetGlobalRxParams](#page-37-0) . . . . . . . . . . . . . . . 38 [8.3.11 V2xM\\_V2xGn\\_GetGlobalTxParams](#page-38-0) . . . . . . . . . . . . . . . 39 [8.3.12 V2xM\\_CalcDistance](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.13 V2xM\\_CalcHeadingInTolerance](#page-39-1) . . . . . . . . . . . . . . . . . 40 [8.3.14 V2xM\\_SetTollingZoneInformation](#page-40-0) . . . . . . . . . . . . . . . . 41 [8.3.15 V2xM\\_Vdp\\_GetNextLongTermCertificateExpirationDate](#page-41-0) . . . . 42 [8.3.16 V2xM\\_Vdp\\_GetNextPseudonymCertificateExpirationDate](#page-42-0) . . . 43 [8.3.17 V2xM\\_Vdp\\_SetPositionAndTime](#page-42-1) . . . . . . . . . . . . . . . . . 43 [8.3.18 V2xM\\_GetTime](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4 Callback notifications](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4.1 CSM callback interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . 44 [8.5 Scheduled functions](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.5.1 V2xM\\_MainFunction](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6 Expected interfaces](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.1 Mandatory interfaces](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.2 Optional interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.7 Service Interfaces](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[8.7.1 Client-Server-Interfaces](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . 48 [8.7.1.1 V2xM\\_Vdp](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.7.1.2 V2xM\\_PseudonymChange](#page-48-0) . . . . . . . . . . . . . . . 49 [8.7.1.3 V2xM\\_GeoMath](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.7.2 Implementation Data Types](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.7.2.1 ImplementationDataType V2xM\\_PositionAndTimeType](#page-51-1) 52 [8.7.3 Ports](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.7.3.1 V2xM\\_V2xM\\_GeoMath](#page-52-1) . . . . . . . . . . . . . . . . . 53 [8.7.3.2 V2xM\\_V2xM\\_PseudonymChange](#page-52-2) . . . . . . . . . . . 53 [8.7.3.3 V2xM\\_V2xM\\_Vdp](#page-53-0) . . . . . . . . . . . . . . . . . . . . 54

[9 Sequence diagrams](#page-54-0) 55

[10 Configuration specification](#page-57-0) 58

6 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

[10.1 How to read this chapter](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2 Containers and configuration parameters](#page-57-2) . . . . . . . . . . . . . . . . . . 58 [10.2.1 Variants](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.2 V2xM](#page-57-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.3 V2xMConfig](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.4 V2xMSecurityConfig](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.5 V2xMGeneral](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.3 Published Information](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[9.1 V2xM\\_Init - Time initialization](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.2 Position and time update for V2xGn](#page-54-2) . . . . . . . . . . . . . . . . . . . . . 55 [9.3 Position and time update for V2xFac](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [9.4 Time handling at reception](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.5 Initialization of Wireless Drivers](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57

<span id="page-6-0"></span>**1 Introduction and functional overview**

Note that figures in this document are not regarded as requirements.

the V2X stack within the AUTOSAR architecture.

of V2X protocol stack entities.

below.

<span id="page-6-1"></span>**1.1 Architectural overview**

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module Vehicle-2-X Management (V2xM). The Vehicle-2-X Management module together with the Vehicle-2-X Facilities (V2xFac) [\[1\]](#page-9-2), Vehicle-2-X Data Manager (V2xDM) [\[2\]](#page-9-3), Vehicle-2-X Basic Transport Protocol (V2xBtp) [\[3\]](#page-9-4), the Vehicle-2-X GeoNetworking (V2xGn) [\[4\]](#page-9-5) and the communication driver layer [\[5\]](#page-9-6) [\[6\]](#page-9-7) [\[7\]](#page-9-8) forms

V2xM is designed to be hardware independent. It controls and supports the services

The position of the V2xM module within the Layered Software Architecture is shown

**Figure 1.1: AUTOSAR BSW software architecture - V2xM scope**

7 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

The V2xM module manages the operation of the V2X protocol stack. It does support the V2X protocol stack modules with a number of services and furthermore provide some Application interfaces to let applications control the V2X-Stack within the limited

Within the AUTOSAR architecture, the POTI service is a V2X Application within the Application layer. The V2xM module takes positional information from the POTI service

A V2X Station has one identity that is used by every V2X module, that uses identity in its header information. For security and privacy reasons, the identity changes over

V2xM provides standardized security services to the V2X-Stack according to ETSI specification, this includes signing and verification of messages as described in [\[9\]](#page-9-10).

V2xM provides congestion control services for the V2X Stack, to provide the current

8 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

time and travel distance. All modules that are using the identity shall be notified.

The APIs shall be implemented using CSM services provided by AUTOSAR.

range that the ETSI/C2C-CC Requirements left for applications..

and makes is available to the V2xFac and V2xGn modules [\[8\]](#page-9-9).

<span id="page-7-1"></span>**1.2.1 Position and Time management (POTI)**

<span id="page-7-4"></span>**1.2.4 Decentralized Congestion Control (DCC)**

V2X radio congestion state for a specific channel.

<span id="page-7-0"></span>**1.2 Functional overview**

<span id="page-7-2"></span>**1.2.2 Identity**

<span id="page-7-3"></span>**1.2.3 Security**

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

DEM Diagnostic Event Manager DET Default Error Tracer

BTP Basic Transport Protocol

API Application Programming Interface

CAM Cooperative Awareness Message DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager ITS Intelligent Transport System LTC Long Term Certificate

POTI Position and Time management

ECDSA Elliptic Curve Digital Signature Algorithm

VOD Verification on Demand

DENM Decentralized Environmental Notification Messages

**Abbreviation / Acronym: Description:**

BSW Basic Software

The glossary below includes acronyms and abbreviations relevant to the

hashedID8 Calculated by first computing the SHA 256 hash of the Authorisation Ticket, and

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

then taking the least significant eight bytes from the hash output

V2xManagement module that are not included in the AUTOSAR glossary [\[10\]](#page-9-11).

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-2"></span>[1] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

<span id="page-9-3"></span>[2] Specification of Vehicle-2-X Data Manager AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-9-4"></span>[3] Specification of Vehicle-2-X Basic Transport AUTOSAR\_CP\_SWS\_V2XBasicTransport

<span id="page-9-5"></span>[4] Specification of Vehicle-2-X Geo Networking AUTOSAR\_CP\_SWS\_V2XGeoNetworking

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-9-12"></span>[11] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-9-17"></span>[16] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_SRS\_V2XCommunication

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-9-16"></span>[15] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-8"></span>[7] Specification of Wireless Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Part 2:Position and Time management (PoTi); Release 2

<span id="page-9-9"></span>[8] EN 302 890-2 v0.0.3:Intelligent Transport System (ITS); Facilities layer function;

<span id="page-9-10"></span>[9] ETSI TS 102 723-8 V1.1.1:Intelligent Transport Systems (ITS); OSI cross-layer topics; Part 8:Interface between security entity and network and transport layer

<span id="page-9-18"></span>[17] Security Policy & Governance Framework for Deployment and Operation of Eu-

10 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-9-7"></span>[6] Specification of Wireless Ethernet Driver

<span id="page-9-6"></span>[5] Specification of Ethernet Interface

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-13"></span>[12] Specification of Default Error Tracer

<span id="page-9-14"></span>[13] Specification of ECU State Manager

<span id="page-9-15"></span>[14] Specification of NVRAM Manager

<span id="page-9-11"></span>[10] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

ropean Cooperative Intelligent Transport Systems (C-ITS), Release 1, December

<span id="page-10-1"></span>[18] Certificate Policy for Deployment and Operation of European Cooperative Intelli-

<span id="page-10-2"></span>[19] TS 102 687 V1.2.1:Decentralized Congestion Control Mechanisms for Intelligent

<span id="page-10-3"></span>[20] TS 102 894-2 V1.3.1:Intelligent Transport Systems (ITS); Users and applications

<span id="page-10-4"></span>[21] EN 302 637-2 V1.4.1:Intelligent Transport Systems (ITS); Vehicular Communications; Basic Set of Applications; Part 2:Specification of Cooperative Awareness

<span id="page-10-5"></span>[22] EN 302 571 V2.1.1:Intelligent Transport Systems (ITS); Radio communications equipment operating in the 5 855 MHz to 5 925 MHz frequency band; Harmonized EN covering the essential requirements of article 3.2 of the R&TTE Directive

AUTOSAR provides a General Specification on Basic Software modules [\[11\]](#page-9-12), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

Transport Systems operating in the 5 GHz range; Access layer part

requirements; Applications and facilities layer common data dictionary

<span id="page-10-6"></span>[23] Car 2 Car Communication Consortium; Basic System Profile release 1.3

gent Transport Systems (C-ITS), Release 1.1, June 2018

2017

Basic Service

also valid for V2xM.

<span id="page-10-0"></span>**3.2 Related specification**

quired specification for V2xM.

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-11-3"></span>**4.3 Authorisation Tickets and Pseudonyms**

The Authorisation Ticket (AT) is referred to as Pseudonym in this document.

12 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-11-1"></span>**4.1 Limitations**

No limitations.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-12-2"></span>**5.2 AUTOSAR EcuM (Ecu State Manager)**

<span id="page-12-3"></span>**5.3 AUTOSAR CSM (Cryptographic Service Manager)**

The EcuM [\[13\]](#page-9-14) initializes the V2xM module.

<span id="page-12-4"></span>**5.4 AUTOSAR NvM (NVRAMManager)**

time of the v2x stack) is stored and loaded by NvM.

<span id="page-12-5"></span>**5.5 AUTOSAR Math libraries (Mfl, Efx)**

For mathematical calculations, the Mfl or the Efx library is needed.

function of the DET Module [\[12\]](#page-9-13).

use.

used.

This section describes the relations of the V2xM module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the V2xM module and the V2xM services that these modules

In development mode, the V2xM module reports errors through the Det\_ReportError

The CSM module is used for cryptographic calculations, needed by the V2X-Stack to secure packets. Therefore, sign and verify and other services of the CSM are being

The NvM [\[14\]](#page-9-15) is used by V2xM to load certificates used for pseudonyms, signature generation and verification of V2X messages. Furthermore, the last ignition-time (startup-

13 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

For details refer to the chapter 5.1.6 "Code file structure" in "General Specification of

14 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-13-0"></span>**5.6 File structure**

<span id="page-13-1"></span>**5.6.1 Code file structure**

Basic Software Modules" [\[11\]](#page-9-12).

<span id="page-14-0"></span>**6 Requirements Tracing**

Note:

ment has its origin:

not inherited.

CC Basic System Profile

<span id="page-14-12"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-14-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

requirements

<span id="page-14-5"></span>**[SRS\_V2X\_00163]** The "verification" of a message shall

signature

requests

change

<span id="page-14-11"></span>**[SRS\_V2X\_00190]** The V2X system shall handle vehicle

<span id="page-14-6"></span>**[SRS\_V2X\_00193]** The V2X system shall use ITS time as time base

<span id="page-14-8"></span>**[SRS\_V2X\_00279]** The V2X system shall support

<span id="page-14-7"></span>**[SRS\_V2X\_00280]** The V2X system shall use

pseudonyms

<span id="page-14-3"></span>**[SRS\_V2X\_00176]** The V2X system shall change

<span id="page-14-2"></span>**[SRS\_V2X\_00184]** The V2X system shall allow

<span id="page-14-4"></span>**[SRS\_V2X\_00174]** The V2X system shall support key

<span id="page-14-10"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-14-1"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

**Requirement Description Satisfied by**

pre-compile configuration

configuration structure as single

software components shall be invoked by the Basis SW

system shall follow additional guidance given by C2C-CC

comprise at least cryptographic verification of the message's

origin authentication for the new (long-term or pseudonym) public keys that are provided in certificate signing

applications to block the pseudonym

states in a consistent manner

geographical areas

circular, rectangular and ellipsoidal

high-accuracy methods to calculate the distance between two coordinates

5

15 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

The following tables reference the requirements specified in [\[15\]](#page-9-16) and [\[16\]](#page-9-17) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_V2xM\_0xxxx) are module specific and

• SWS items starting with a leading 2 (SWS\_V2xM\_2xxxx) are inherited from C2C-

[\[SWS\\_V2xM\\_00191\]](#page-57-5)

[\[SWS\\_V2xM\\_00118\]](#page-30-2)

[\[SWS\\_V2xM\\_00163\]](#page-43-3)

[\[SWS\\_V2xM\\_20170\]](#page-18-2)

[\[SWS\\_V2xM\\_00201\]](#page-17-2)

[\[SWS\\_V2xM\\_00095\]](#page-47-3)

[\[SWS\\_V2xM\\_00126\]](#page-19-5)

[\[SWS\\_V2xM\\_00113\]](#page-24-3)

[\[SWS\\_V2xM\\_20182\]](#page-16-4) [\[SWS\\_V2xM\\_20183\]](#page-16-5) [\[SWS\\_V2xM\\_20191\]](#page-19-2) [\[SWS\\_V2xM\\_20192\]](#page-19-3)

[\[SWS\\_V2xM\\_00130\]](#page-19-4) [\[SWS\\_V2xM\\_00199\]](#page-18-1)

[\[SWS\\_V2xM\\_00199\]](#page-18-1) [\[SWS\\_V2xM\\_00200\]](#page-18-3) [\[SWS\\_V2xM\\_20180\]](#page-17-0) [\[SWS\\_V2xM\\_20411\]](#page-17-1)

[\[SWS\\_V2xM\\_00005\]](#page-16-6) [\[SWS\\_V2xM\\_00099\]](#page-17-3)

[\[SWS\\_V2xM\\_00176\]](#page-39-2) [\[SWS\\_V2xM\\_00177\]](#page-19-6)

requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_V2xM\\_00188\]](#page-20-2) [\[SWS\\_V2xM\\_00189\]](#page-20-3) [\[SWS\\_V2xM\\_20238\]](#page-20-4) [\[SWS\\_V2xM\\_20240\]](#page-19-7)

[\[SWS\\_V2xM\\_00038\]](#page-25-2) [\[SWS\\_V2xM\\_00074\]](#page-32-1)

[\[SWS\\_V2xM\\_00074\]](#page-32-1) [\[SWS\\_V2xM\\_00135\]](#page-19-8)

[\[SWS\\_V2xM\\_20177\]](#page-18-4) [\[SWS\\_V2xM\\_20179\]](#page-18-5) [\[SWS\\_V2xM\\_20402\]](#page-18-6) [\[SWS\\_V2xM\\_20409\]](#page-18-7)

[\[SWS\\_V2xM\\_00135\]](#page-19-8)

[\[SWS\\_V2xM\\_00095\]](#page-47-3)

[\[SWS\\_V2xM\\_00095\]](#page-47-3)

[\[SWS\\_V2xM\\_00035\]](#page-24-4)

[\[SWS\\_V2xM\\_20293\]](#page-20-5)

4

**Table 6.1: RequirementsTracing**

16 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

**Requirement Description Satisfied by**

a valid authorization ticket (pseudonym certificate)

driver about the expiration of the pseudonym certificates

driver about the expiration of the Long Term Certificates

shall support addressing based on

geographic coordinates

shall be compliant to ETSI Specification of Cooperative Awareness Basic Service

recommendations of European Certificate Policy and of European

of the shared media

message type

services to avoid channel congestion

shall be generated depending on the

security envelope shall be generated using a private key corresponding to

<span id="page-15-3"></span>**[SRS\_V2X\_00322]** The V2X system shall provide

<span id="page-15-1"></span>**[SRS\_V2X\_00406]** The end-to-end security envelope

<span id="page-15-2"></span>**[SRS\_V2X\_00407]** The signature in the end-to-end

<span id="page-15-6"></span>**[SRS\_V2X\_00412]** The V2X system shall inform the

<span id="page-15-7"></span>**[SRS\_V2X\_00413]** The V2X system shall inform the

<span id="page-15-5"></span>**[SRS\_V2X\_00531]** The V2X system's Networking Layer

<span id="page-15-4"></span>**[SRS\_V2X\_00711]** The V2X system's CA basic service

<span id="page-15-0"></span>**[SRS\_V2X\_10101]** The V2X system shall follow the

Security Policy

<span id="page-16-0"></span>**7 Functional specification**

the startup of the wireless communication stack.c*()*

**[SWS\_V2xM\_00001]** dThe function [V2xM\\_Init\(\)](#page-30-3) of the V2xM shall initialize the internal

**[SWS\_V2xM\_00196]** dThe function [V2xM\\_Init\(\)](#page-30-3) of the V2xM shall initialize the underlying MCAL/ECUAL modules WEth and WEthTrcv with a call to EthIf\_SetControllerMode

**[SWS\_V2xM\_00197]** dThe Ethernet State Manager (EthSm) shall not be involved in

Note: See [Figure](#page-56-1) [9.5](#page-56-1) for the initialization of the wireless communication stack MCAL/E-

**[SWS\_V2xM\_00198]** dThe Wireless Communication is active until the ECU hardware is being shut down or reset. There are no means to stop the Vehicle-2-X wireless

**[SWS\_V2xM\_00004]** dThe V2xM module shall implement the identity management, also known as the pseudonym. Specific V2X modules shall be notified with the current

<span id="page-16-4"></span>**[SWS\_V2xM\_20182]** dThe V2xM module shall change all addresses and identifiers of other layers transmitted over the wireless communication media (such as StationId in CAM/DENM, GeoNetworking Source Address, MAC Source Address) when the used pseudonym changes. Those changes are necessary to ensure the privacy of the user.c

Note: In V2xFac, the identity is represented in the Station Id, in V2xGn the identity is represented in the GeoNetworking address, in the Wireless Ethernet Driver the identity

<span id="page-16-5"></span>**[SWS\_V2xM\_20183]** dAll identifiers according to [\[SWS\\_V2xM\\_20182\]](#page-16-4) (MAC Source Address, StationId in CAM/DENM, GN Source Address) shall be derived from the "Certificate digest" / "hashedId8". The required number of least significant bytes of the "Certificate digest" / "hashedId8" shall be used as respective identifier.c*[\(SRS\\_V2X\\_00010\)](#page-14-1)*

<span id="page-16-6"></span>**[SWS\_V2xM\_00005]** dThe V2xM module shall provide a mechanism to permit V2X modules to inhibit the identity change for a duration of maximum 15 minutes (e.g. dur-

17 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

identity to ensure a consistent value is used in each layer of the V2X Stack.c*()*

with the respective configured EthIfController [V2xMEthIfCtrlRef](#page-61-0).c*()*

<span id="page-16-1"></span>**7.1 Startup behavior**

states of the V2xM module.c*()*

<span id="page-16-2"></span>**7.2 Shutdown behavior**

communication in advance.c*()*

*[\(SRS\\_V2X\\_00010\)](#page-14-1)*

<span id="page-16-3"></span>**7.3 Identity management**

is represented in the MAC address.

CUAL modules.

ing DENM event) via an API call to [V2xM\\_LockPseudonymChange\(\).](#page-36-2)c*[\(SRS\\_V2X\\_-](#page-14-2)*

<span id="page-17-3"></span>**[SWS\_V2xM\_00099]** dThe V2xM shall not inhibit an identity change when the pseudonym identity expires (i.e. when the certificate that provides the current pseudonym expires within the period where the identity change inhibit was requested).c

**[SWS\_V2xM\_00006]** dThe function V2xM\_Init shall initialize the identity management

<span id="page-17-2"></span>**[SWS\_V2xM\_00201]** dThe V2xM identity management shall initiate a first change of pseudonym during the trip randomly in a range of 800 to 1500 meters from the start

The second pseudonym change shall be performed at least 800 m from the last

The third pseudonym change shall be performed after 15 kilometers ± 5 kilometers

Further pseudonym changes shall be performed every further 30 kilometers ± 5 kilo-

<span id="page-17-0"></span>**[SWS\_V2xM\_20180]** dV2xM shall use the pseudonym validity periods as defined by the Authorisation Authority (AA) in conformance to the rules of the Root Certification

<span id="page-17-1"></span>**[SWS\_V2xM\_20411]** dIn case that an V2xM module has no valid pseudonym certificates for signing messages, it shall stop transmitting messages that use the security profiles specified in [\[17\]](#page-9-18), clause 7.1.1, clause 7.1.2, and clause 7.1.3.c*[\(SRS\\_V2X\\_-](#page-14-4)*

**[SWS\_V2xM\_00008]** dThe [V2xM\\_MainFunction\(\)](#page-44-4) shall be used to initiate a change of

Note: The [V2xM\\_MainFunction\(\)](#page-44-4) can also be used for software implementation specific

**[SWS\_V2xM\_00100]** dThe V2xM shall initiate a change of the pseudonym within two phases. A first prepare phase and a second commit or abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be initiated, if the first phase was unsuccessful, the

**[SWS\_V2xM\_00101]** dIn the prepare phase, the desired API <Mod-

**[SWS\_V2xM\_00102]** dIn the commit phase, the desired API <Mod-

18 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

pseudonym change and randomly within an additional interval of 2 to 6 minutes.

and provide an initial identity to the V2X protocol stack modules.c*()*

*[00184\)](#page-14-2)*

position.

(randomly)

*[00174\)](#page-14-4)*

the identity.c*()*

execution of cyclic tasks.

abort phase shall be initiated.c*()*

ule>\_PreparePseudonymChange() shall be called.c*()*

ule>\_CommitPseudonymChange() shall be called.c*()*

meters (randomly)c*[\(SRS\\_V2X\\_00176\)](#page-14-3)*

Authority (RCA).c*[\(SRS\\_V2X\\_00174\)](#page-14-4)*

*[\(SRS\\_V2X\\_00184\)](#page-14-2)*

**[SWS\_V2xM\_00103]** dIn the abort phase, the desired API <Mod-

**[SWS\_V2xM\_00104]** dThe modules that shall be notified with the two phase

**[SWS\_V2xM\_00105]** dThe EthernetInterface and the Wireless Ethernet Driver do not support a two phase id change. Within the commit phase of the two phase pseudonym change, the API EthIf\_SetPhysAddr shall be called to initiate the pseudonym change

<span id="page-18-3"></span>**[SWS\_V2xM\_00200]** dThe maximum amount of pseudonyms per week shall be 100.c

<span id="page-18-4"></span>**[SWS\_V2xM\_20177]** dThe pseudonym used by the V2xM module shall change every time when the vehicle's ignition is switched on except if the system gets restarted within a period of 10 minutes, the pseudonym shall not be changed.c*[\(SRS\\_V2X\\_10101\)](#page-15-0)*

<span id="page-18-7"></span>**[SWS\_V2xM\_20409]** dThe pseudonym change after turning on ignition shall be per-

<span id="page-18-5"></span>**[SWS\_V2xM\_20179]** dPseudonyms may be reused within their validity period.c*[\(SRS\\_-](#page-15-0)*

<span id="page-18-6"></span>**[SWS\_V2xM\_20402]** dThe pseudonym validity periods shall not be longer than one

**[SWS\_V2xM\_00009]** dThe V2xM module shall provide the Encap and Decap services

**[SWS\_V2xM\_00175]** dThe V2xM shall disable CAM generation in case of unusable position (e.g. due to no position available, degenerated dead reckoning, time jitter/drift).

<span id="page-18-2"></span>**[SWS\_V2xM\_20170]** dThe V2xM module shall use for sending messages digital signatures and certificates based on ECDSA that is specified in IEEE 1609.2 as mentioned

Note: Additionally, [\[18\]](#page-10-1) requires implementation of the elliptic curve brainpool P256r1

<span id="page-18-1"></span>**[SWS\_V2xM\_00199]** dThe V2xM module shall support key origin authentication via the creation of a signature over internally generated public key(s), where public keys for Enrolment Certificates shall be signed with the module private key and public keys for Pseudonym Certificates shall be signed with a previously registered Enrolment Cer-

19 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

required by V2xGn and Verification On Demand (VOD) by utilizing CSM.c*()*

This is done via a call to V2xFac\_V2xM\_SetCaBsOperation().c*()*

tificates private key.c*[\(SRS\\_V2X\\_00163,](#page-14-5) [SRS\\_V2X\\_00174\)](#page-14-4)*

ule>\_AbortPseudonymChange() shall be called.c*()*

within the Wireless Ethernet Driver.c*()*

*[\(SRS\\_V2X\\_00174\)](#page-14-4)*

*[V2X\\_10101\)](#page-15-0)*

<span id="page-18-0"></span>**7.4 Security**

in [\[17\]](#page-9-18).c*[\(SRS\\_V2X\\_00163\)](#page-14-5)*

to sign messages.

pseudonym change by V2xM are V2xGn and V2xFac.c*()*

formed within a grace period of 1 minute.c*[\(SRS\\_V2X\\_10101\)](#page-15-0)*

week + overlapping period.c*[\(SRS\\_V2X\\_10101\)](#page-15-0)*

Note: The "module private key" is a vehicle specific unique private key that could be

<span id="page-19-8"></span>**[SWS\_V2xM\_00135]** dThe function [V2xM\\_V2xGn\\_ReqEncap\(\)](#page-32-2) shall encapsulate the payload of the GeoNetworking packet to be sent as defined in [\[19\]](#page-10-2) and [\[17\]](#page-9-18).c*[\(SRS\\_-](#page-15-1)*

**[SWS\_V2xM\_00136]** dThe function [V2xM\\_V2xGn\\_ReqDecap\(\)](#page-33-1) shall decapsulate the

<span id="page-19-4"></span>**[SWS\_V2xM\_00130]** dThe function [V2xM\\_V2xGn\\_ReqDecap\(\)](#page-33-1) shall invoke CSM APIs

<span id="page-19-2"></span>**[SWS\_V2xM\_20191]** dWGS 84 shall be used as the reference coordinate system as

Altitude information shall be interpreted as height above WGS84 Ellipsoid.c*[\(SRS\\_-](#page-14-1)*

<span id="page-19-3"></span>**[SWS\_V2xM\_20192]** dHeading shall be interpreted as the direction of the horizontal velocity vector. The starting point of the velocity vector shall be the ITS Vehicle Refer-

**[SWS\_V2xM\_00121]** dThe function [V2xM\\_GetPositionAndTime\(\)](#page-31-2) shall provide the cur-

<span id="page-19-5"></span>**[SWS\_V2xM\_00126]** dThe function [V2xM\\_GetRefTimePtr\(\)](#page-31-3) shall provide an address pointer to 32 bit data containing the current V2X Time, i.e. the TAI milliseconds from

<span id="page-19-6"></span>**[SWS\_V2xM\_00177]** dThe function [V2xM\\_CalcDistance\(\)](#page-39-3) shall calculate the distance

**[SWS\_V2xM\_00179]** dThe function [V2xM\\_CalcHeadingInTolerance\(\)](#page-39-4) shall calculate if

<span id="page-19-7"></span>**[SWS\_V2xM\_20240]** dThe V2xM module shall use the following smoothing function of

Where '*n*' and '*n-1*' are respectively the current and previous CBR sampling period as defined in [\[22\]](#page-10-5), and with CBR() function as also defined in [\[22\]](#page-10-5).c*[\(SRS\\_V2X\\_00322\)](#page-15-3)*

20 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

.c*[\(SRS\\_V2X\\_00193\)](#page-14-6)*

ence Point as defined in CAM specification [\[21\]](#page-10-4) B.19c*[\(SRS\\_V2X\\_00010\)](#page-14-1)*

the difference of two heading values are within a given tolerance value.c*()*

generated randomly inside the HSM when the ECU is initialized in the first place

payload of a received GeoNetworking packet as defined in [\[19\]](#page-10-2) and [\[17\]](#page-9-18).c*()*

for the verification of the data given by [SecuredDataPtr](#page-33-2).c*[\(SRS\\_V2X\\_00163\)](#page-14-5)*

*[V2X\\_00406,](#page-15-1) [SRS\\_V2X\\_00407\)](#page-15-2)*

<span id="page-19-0"></span>**7.5 Position and Time**

rently known position and time information.c*()*

between two geographical points.c*[\(SRS\\_V2X\\_00280\)](#page-14-7)*

2004-01-01 00:00:00.000 modulo 2ˆ<sup>32</sup>

<span id="page-19-1"></span>**7.6 DCC Management**

channel busy ratio (CBR) values:

*CBR\_new = (CBR(n)+CBR(n-1))/2*

defined in [\[20\]](#page-10-3).

*[V2X\\_00010\)](#page-14-1)*

<span id="page-20-4"></span>**[SWS\_V2xM\_20238]** d

c*[\(SRS\\_V2X\\_00322\)](#page-15-3)*

*[\(SRS\\_V2X\\_00322\)](#page-15-3)*

BSW modules.

been fully initialized

<span id="page-20-0"></span>**7.7 Error Classification**

the respective subsections below.

API function called before the V2xM module has

<span id="page-20-1"></span>**7.7.1 Development Errors**

**State CBR Packet rate (R) Toff** Relaxed < 30 % 20 Hz 50 ms Active\_1 30 % to 39 % 10 Hz 100 ms Active\_2 40 % to 49 % 5 Hz 200 ms Active\_3 50 % to 65 % 4 Hz 250 ms Restricted > 65 % 1 Hz 1000 ms

table corresponds to Table A.2 in [\[19\]](#page-10-2) with an average Ton of 500 µs.

V2xFac\_V2xM\_SetTGenCamDcc() API.c*[\(SRS\\_V2X\\_00711\)](#page-15-4)*

sage bursts within the relaxed state.c*[\(SRS\\_V2X\\_00322\)](#page-15-3)*

The V2xM module shall use the reactive DCC algorithm outlined in Clause 5.3 of [\[19\]](#page-10-2). The

<span id="page-20-5"></span>**[SWS\_V2xM\_20293]** dThe parameter T\_GenCam\_Dcc (see [\[21\]](#page-10-4)) shall be set to the value of the minimum time between two transmissions, Toff, as given by the DCC Mechanism (see [\[SWS\\_V2xM\\_20238\]](#page-20-4), and pushed to the V2xFac module via the

<span id="page-20-2"></span>**[SWS\_V2xM\_00188]** dThe current state (restrictive, active sub-state, relaxed, see [\[SWS\\_V2xM\\_20238\]](#page-20-4)) shall be set periodically to the WEthTrcv Module to allow mes-

<span id="page-20-3"></span>**[SWS\_V2xM\_00189]** dThe current transmission interval (see [\[SWS\\_V2xM\\_20238\]](#page-20-4)) shall be set periodically to the WEthTrcv Module to allow triggering of transmit queues.c

Section "Error Handling" of the document [\[11\]](#page-9-12) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_V2xM\_00031] Definiton of development errors in module V2xM** d

*Type of error Related error code Error value* API service called with wrong parameter V2XM\_E\_PARAM 0x01 API service called with invalid pointer V2XM\_E\_PARAM\_POINTER 0x02 V2xM initialization failed V2XM\_E\_INIT\_FAILED 0x03

21 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-6"></span>V2XM\_E\_UNINIT 0x04

c*()*

<span id="page-21-0"></span>**7.7.2 Runtime Errors**

<span id="page-21-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-21-2"></span>**7.7.4 Production Errors**

<span id="page-21-4"></span>**7.8 Security Events**

There are no production errors.

<span id="page-21-3"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

22 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

*Module Header File Imported Type*

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

**[SWS\_V2xM\_00033] Definition of imported datatypes of module V2xM** d

Rte\_Csm\_Type.h Crypto\_VerifyResultType Gpt.h Gpt\_ChannelType Gpt.h Gpt\_PredefTimerType

Rte\_NvM\_Type.h NvM\_RequestResultType

Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType Rte\_V2xM\_Type.h [V2xM\\_PositionAndTimeType](#page-51-2)

V2x\_GeneralTypes.h [V2x\\_SecReturnType](#page-26-2)

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

**[SWS\_V2xM\_00107]** dV2xM.h shall include V2x\_GeneralTypes.h for the inclusion of

23 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

V2x\_GeneralTypes.h [V2x\\_ChanType](#page-27-3) V2x\_GeneralTypes.h [V2x\\_PseudonymType](#page-28-2) V2x\_GeneralTypes.h [V2x\\_SecProfileType](#page-25-3) V2x\_GeneralTypes.h [V2x\\_SecReportType](#page-29-2)

StbM.h StbM\_VirtualLocalTimeType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampExtendedType (obsolete)

Gpt.h Gpt\_ValueType

<span id="page-22-1"></span>**8.1 Imported types**

Gpt

StbM

V2x\_GeneralTypes

WEthTrcv

<span id="page-22-2"></span>**8.2 Type definitions**

general V2X type declarations.c*()*

c*()*

<span id="page-23-0"></span>**8.2.1 V2xM\_ConfigType**

*Kind* Structure

*Available via* V2xM.h

*Elements*

c*()*

*Range*

c*()*

c*()*

*Name* V2xM\_ConfigType

<span id="page-23-1"></span>**8.2.2 V2x\_GnPacketTransportType**

*Name* V2x\_GnPacketTransportType

V2X\_GN\_ GEOBROADCAST

*Kind* Enumeration

*Available via* V2x\_GeneralTypes.h

<span id="page-23-2"></span>**8.2.3 V2x\_GnDestinationType**

*Name* V2x\_GnDestinationType

*Available via* V2x\_GeneralTypes.h

*Kind* Enumeration

**[SWS\_V2xM\_00110] Definition of datatype V2xM\_ConfigType** d

specific.

**[SWS\_V2xM\_00034] Definition of datatype V2x\_GnPacketTransportType** d

V2X\_GN\_GEOUNICAST 0x00 – V2X\_GN\_GEOANYCAST 0x01 –

V2X\_GN\_TSB 0x03 –

V2X\_GN\_SHB 0x04 –

**[SWS\_V2xM\_00112] Definition of datatype V2x\_GnDestinationType** d

and V2xBtp for the transmit path.

V2X\_GN\_DESTINATION\_

V2X\_GN\_DESTINATION\_

V2xBtp for the transmit path.

*Range* 0x00 –

ADDRESS

AREA

*Description* Specifies the packet transport type for GeoNetworking packages. This is passed e.g. via V2xFac

*Comment* The content of the configuration data structure is implementation

0x02 –

0x01 –

*Description* Specifies the destination type for GeoNetworking packages. This is passed e.g. via V2xFac and

24 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

implementation specific *Type* –

*Description* Configuration data structure of the V2xM module.

<span id="page-24-0"></span>**8.2.4 V2x\_GnAddressType**

*Kind* Type *Derived from* uint64

c*[\(SRS\\_V2X\\_00531\)](#page-15-5)*

<span id="page-24-6"></span>*Name* V2x\_GnAddressType

*Available via* V2x\_GeneralTypes.h

<span id="page-24-1"></span>**8.2.5 V2x\_GnAreaShapeType**

*Name* V2x\_GnAreaShapeType

*Available via* V2x\_GeneralTypes.h

<span id="page-24-2"></span>**8.2.6 V2x\_GnDestinationAreaType**

*Name* V2x\_GnDestinationAreaType

latitude

longitude

distanceA

distanceB

*Type* sint32

*Type* sint32

*Type* uint16

*Type* uint16

*Kind* Structure

*Kind* Enumeration

c*[\(SRS\\_V2X\\_00279\)](#page-14-8)*

*Range*

*Elements*

*Description* The GeoNetworking address.

<span id="page-24-4"></span>**[SWS\_V2xM\_00035] Definition of datatype V2x\_GnAddressType** d

<span id="page-24-3"></span>**[SWS\_V2xM\_00113] Definition of datatype V2x\_GnAreaShapeType** d

<span id="page-24-5"></span>V2X\_GN\_SHAPE\_CIRCLE 0x00 – V2X\_GN\_SHAPE\_RECT 0x01 –

V2X\_GN\_SHAPE\_ELLIPSE 0x02 –

**[SWS\_V2xM\_00036] Definition of datatype V2x\_GnDestinationAreaType** d

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Comment* Distance a of the geometric shape [meters]

*Comment* Distance b of the geometric shape [meters] 5

25 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Description* Specifies the shape type for GeoNetworking Areas.

4

*Comment* Angle of the geometric shape [degrees from North]

V2X\_GNTX\_ACCEPTED – GeoNetworking transmit has been accepted

V2X\_GNTX\_E\_TCID – GeoNetworking transmit has been rejected

– GeoNetworking transmit has been rejected

– GeoNetworking transmit has been rejected

– GeoNetworking transmit has been rejected

– GeoNetworking transmit has been rejected due to unspecified reasons

<span id="page-25-3"></span>– Security Profile for other message types that have to be signed

due to maximum length exceedance

due to maximum lifetime exceedance

due to unsupported Traffic Class ID

due to GeoArea exceeds max size

angle

shape

*Available via* V2x\_GeneralTypes.h

<span id="page-25-0"></span>**8.2.7 V2x\_GnTxResultType**

*Kind* Enumeration

*Name* V2x\_GnTxResultType

*Available via* V2x\_GeneralTypes.h

<span id="page-25-1"></span>**8.2.8 V2x\_SecProfileType**

*Name* V2x\_SecProfileType *Kind* Enumeration

V2X\_GNTX\_E\_ MAXSDUSIZEOVFL

V2X\_GNTX\_E\_ MAXPACKETLIFETIME

V2X\_GNTX\_E\_ MAXGEOAREASIZE

V2X\_GNTX\_E\_ UNSPECIFIED

c*()*

*Range*

c*()*

*Range*

*Type* uint16

*Description* Definition of the GeoNetworking destination area

*Type* [V2x\\_GnAreaShapeType](#page-24-5)

**[SWS\_V2xM\_00114] Definition of datatype V2x\_GnTxResultType** d

*Description* The result code used to specify if a V2xGn\_Transmit has been processed successfully.

V2X\_SECPROF\_CAM – Cam Security Profile V2X\_SECPROF\_DENM – Denm Security Profile

5

26 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-25-2"></span>**[SWS\_V2xM\_00038] Definition of datatype V2x\_SecProfileType** d

V2X\_SECPROF\_OTHER\_

SIGNED

*Comment* Shape type of the geometric area

– Security Profile for other message types that are signed externally

– Security Profile for other message types that have to be signed and encrypted

operation data output

4

<span id="page-26-4"></span><span id="page-26-3"></span><span id="page-26-2"></span>V2X\_E\_OK – Return with success V2X\_E\_NOT\_OK – Failure during operation

**[SWS\_V2xM\_00039] Definition of datatype V2x\_MaximumPacketLifetimeType** d

6301..uint16 Max Value – Invalid *Description* Specifies the maximum tolerable time (in seconds) a GeoNetworking packet can be buffered.

27 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Range* 0..6300 – Valid values

<span id="page-26-6"></span>V2X\_E\_UNVERIFIED – Message has not been verified. Used for VoD

<span id="page-26-5"></span>V2X\_E\_BUF\_OVFL – Destination buffer too small for security

V2X\_SECPROF\_OTHER\_ SIGNED\_EXTERNAL

V2X\_SECPROF\_OTHER\_ SIGNED\_ENCRYPTED

*Description* Used to describe the security service invoked by V2xM

*Description* Used for return values of security related functions

<span id="page-26-1"></span>**8.2.10 V2x\_MaximumPacketLifetimeType**

*Name* V2x\_MaximumPacketLifetimeType

*Available via* V2x\_GeneralTypes.h

*Kind* Type *Derived from* uint16

**[SWS\_V2xM\_00115] Definition of datatype V2x\_SecReturnType** d

*Available via* V2x\_GeneralTypes.h

<span id="page-26-0"></span>**8.2.9 V2x\_SecReturnType**

*Name* V2x\_SecReturnType *Kind* Enumeration

*Available via* V2x\_GeneralTypes.h

c*[\(SRS\\_V2X\\_00406\)](#page-15-1)*

*Range*

c*()*

c*()*

<span id="page-27-0"></span>**8.2.11 V2x\_TrafficClassIdType**

*Name* V2x\_TrafficClassIdType

*Available via* V2x\_GeneralTypes.h

*Kind* Type *Derived from* uint8

<span id="page-27-1"></span>**8.2.12 V2x\_ChanType**

*Name* V2x\_ChanType *Kind* Enumeration

*Available via* V2x\_GeneralTypes.h

<span id="page-27-2"></span>**8.2.13 V2x\_GnUpperProtocolType**

*Name* V2x\_GnUpperProtocolType

*Description* Specifies the GeoNetworking payload.

*Available via* V2x\_GeneralTypes.h

*Kind* Enumeration

c*()*

*Range*

c*()*

*Range*

c*()*

**[SWS\_V2xM\_00043] Definition of datatype V2x\_TrafficClassIdType** d

*Range* 0..63 – Valid values

*Description* Requirements on packet transport coming from ITS Facilities layer

**[SWS\_V2xM\_00044] Definition of datatype V2x\_ChanType** d

matching IEEE 802.11-2012 channel numbers.

**[SWS\_V2xM\_00045] Definition of datatype V2x\_GnUpperProtocolType** d

V2X\_ANY – Unspecified

V2X\_IPV6 – IPv6 header

28 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

V2X\_BTPA – Transport protocol: BTP-A (for interactive

V2X\_BTPB – Transport protocol: BTP-B (for non-interactive

packet transport).

packet transport).

64..uint8 Max Value – Invalid

<span id="page-27-3"></span>V2X\_SCH4 172 Service channel 4 V2X\_SCH3 174 Service channel 3 V2X\_SCH1 176 Service channel 1 V2X\_SCH2 178 Service channel 2

V2X\_CCH 180 Control channel *Description* Specifies the channel type to use. Channels from ITS-G5A and ITS-G5B are used. Values

<span id="page-28-0"></span>**8.2.14 V2x\_GnLongPositionVectorType**

*Name* V2x\_GnLongPositionVectorType

gnAddress

timestamp

latitude

longitude

pai

speed

heading

*Available via* V2x\_GeneralTypes.h

<span id="page-28-1"></span>**8.2.15 V2x\_PseudonymType**

*Name* V2x\_PseudonymType

*Available via* V2x\_GeneralTypes.h

*Kind* Type *Derived from* uint64

*Kind* Structure

*Elements*

c*()*

c*()*

**[SWS\_V2xM\_00046] Definition of datatype V2x\_GnLongPositionVectorType** d

*Type* [V2x\\_GnAddressType](#page-24-6) *Comment* GeoNetworking Address

*Type* uint32

*Type* sint32

*Type* sint32

*Type* boolean

*Type* sint16

*Type* uint16

*Description* Position-related information as defined within [25] chapter 9.5.2.

*Comment* Speed [1/100 m/s]

<span id="page-28-2"></span>*Comment* Heading [1/10 degrees]

**[SWS\_V2xM\_00057] Definition of datatype V2x\_PseudonymType** d

*Description* Pseudonym, derived from Pseudonym Certificates. The pseudonym is distributed to different modules to support privacy within the V2X System to the outside world.

29 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Comment* Timestamp [ms]

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

*Comment* Positional accuracy indicator

successfully executed

<span id="page-29-0"></span>**8.2.16 V2x\_SecReportType**

*Name* V2x\_SecReportType

*Kind* Type *Derived from* uint8

*Range*

**[SWS\_V2xM\_00174] Definition of datatype V2x\_SecReportType** d

V2X\_SECREP\_FALSE\_

V2X\_SECREP\_INVALID\_

V2X\_SECREP\_REVOKED\_

V2X\_SECREP\_INVALID\_

V2X\_SECREP\_INVALID\_ MOBILITY\_DATA

V2X\_SECREP\_SIGNER\_ CERTIFICATE\_NOT\_

UNSUPPORTED\_SIGNER\_ IDENTIFIER\_TYPE

SIGNATURE

CERTIFICATE

CERTIFICATE

TIMESTAMP

V2X\_SECREP\_ DUPLICATE\_MESSAGE

V2X\_SECREP\_ UNSIGNED\_MESSAGE

V2X\_SECREP\_

V2X\_SECREP\_ INCOMPATIBLE\_ PROTOCOL

V2X\_SECREP\_ UNENCRYPTED\_ MESSAGE

V2X\_SECREP\_ DECRYPTION\_ERROR

or decrypt)

*Available via* V2x\_GeneralTypes.h

<span id="page-29-1"></span>**8.3 Function definitions**

c*()*

ules.

FOUND

V2X\_SECREP\_ INCONSISTENT\_CHAIN

V2X\_SECREP\_SUCCESS 0x00 Indicating security service has

<span id="page-29-2"></span>0x01 Indicating false signature

0x02 Indicating invalid certificate

0x03 Indicating revoked certificate

0x05 Indicating invalid timestamp

0x06 Indicating duplicate message

0x07 Indicating invalid mobility data

0x08 Indicating unsigned message

0x09 Indicating signer certificate not found

0x0a Indicating unsupported signer

0x0b Indicating incompatible protocol

0x0c Indicating unencrypted message

0x0d Indicating decryption error

V2X\_SECREP\_NONE 0xff Indicating no security service has

*Description* Used to describe the security report after invocation of security services for Decapsulation (verify

This is a list of functions provided for upper layer modules and other V2X stack mod-

30 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

identifier type

been executed.

0x04 Indicating inconsistent certificate chain

<span id="page-30-0"></span>**8.3.1 V2xM\_Init**

*Service Name* V2xM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xM.h

for subsequent API calls.c*()*

<span id="page-30-1"></span>**8.3.2 V2xM\_GetVersionInfo**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

*Syntax* void V2xM\_Init (

<span id="page-30-4"></span>)

*Description* Initializes the V2xM module.

NULL\_PTR valuec*[\(SRS\\_BSW\\_00414\)](#page-14-9)*

*Service Name* V2xM\_GetVersionInfo

*Syntax* void V2xM\_GetVersionInfo (

*Description* Provides the version information of this module.

shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

<span id="page-30-5"></span>)

**[SWS\_V2xM\_00070] Definition of API function V2xM\_Init** d

<span id="page-30-3"></span>const void \* CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set.

**[SWS\_V2xM\_00116]** dThe function shall store the access to the configuration structure

<span id="page-30-2"></span>**[SWS\_V2xM\_00118]** dThe Configuration pointer [CfgPtr](#page-30-4) shall always have a

**[SWS\_V2xM\_00071] Definition of API function V2xM\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (in)* VersionInfoPtr Pointer to store the version information of this module.

**[SWS\_V2xM\_00120]** dIf development error detection is enabled: the function shall check the parameter [VersionInfoPtr](#page-30-5) for being valid. If the check fails, the function

31 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-31-0"></span>**8.3.3 V2xM\_GetPositionAndTime**

*Service Name* V2xM\_GetPositionAndTime

<span id="page-31-4"></span>)

*Service ID [hex]* 0x03

*Available via* V2xM.h

<span id="page-31-1"></span>**8.3.4 V2xM\_GetRefTimePtr**

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None

*Available via* V2xM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* V2xM\_GetRefTimePtr

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* Std\_ReturnType V2xM\_GetPositionAndTime (

*Return value* Std\_ReturnType E\_OK: request successful

*Description* Provides the instantaneous position information.

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

*Syntax* Std\_ReturnType V2xM\_GetRefTimePtr (

development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

**[SWS\_V2xM\_00072] Definition of API function V2xM\_GetPositionAndTime** d

*Parameters (out)* Poti Current position and time information including positional error information.

**[SWS\_V2xM\_00122]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00123]** dIf development error detection is enabled: the function shall check the parameter [Poti](#page-31-4) for being valid. If the check fails, the function shall raise the

**[SWS\_V2xM\_00125] Definition of API function V2xM\_GetRefTimePtr** d

<span id="page-31-3"></span>const uint32\*\* RefTimePtr

*Parameters (out)* RefTimePtr Pointer to the current time information.

<span id="page-31-5"></span>E\_NOT\_OK: request failed

32 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Return value* Std\_ReturnType E\_OK: request successful

*Description* Provides a pointer to the time reference of the V2X-Stack.

E\_NOT\_OK: Time and/or position not available.

<span id="page-31-2"></span>[V2xM\\_PositionAndTimeType\\*](#page-51-2) Poti

**[SWS\_V2xM\_00127]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00128]** dIf development error detection is enabled: the function shall check the parameter [RefTimePtr](#page-31-5) for being valid. If the check fails, the function shall

<span id="page-32-1"></span>**[SWS\_V2xM\_00074] Definition of API function V2xM\_V2xGn\_ReqEncap** d

EncapReqId Unique Id of the packet to be encapsulated with the signature of the transmitting ITS station

SecuredDataLength The length pointer containing the maximum length of secured

[V2X\\_E\\_NOT\\_OK](#page-26-4): request failed

<span id="page-32-5"></span><span id="page-32-4"></span><span id="page-32-3"></span>data SecuredDataPtr at input direction. Shall contain the actual size of the secured data SecuredDataPtr at output direction.

[V2X\\_E\\_BUF\\_OVFL](#page-26-5): SecuredDataLength is too small for security

SecProfile The security profile to use for encapsulation UnsecuredDataLength The length of the data to use for encapsulation

UnsecuredDataPtr The pointer to the data to use for encapsulation

SecuredDataPtr The pointer where the secured data shall be put.

operation result data

Gn\_V2xM\_EncapConfirmation call will be used to notify V2xGn of the result.

*Description* This function is called by the V2xGn to sign and/or encrypt a message. An asynchronous V2x

**[SWS\_V2xM\_00131]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7) otherwise (if DET is disabled)

**[SWS\_V2xM\_00132]** dIf development error detection is enabled: the function shall check the parameter [UnsecuredDataPtr](#page-32-3) for being valid. If the check fails, the func-

33 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-32-2"></span>[V2x\\_SecProfileType](#page-25-3) SecProfile, uint16 UnsecuredDataLength, const uint8\* UnsecuredDataPtr, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

<span id="page-32-0"></span>**8.3.5 V2xM\_V2xGn\_ReqEncap**

*Service Name* V2xM\_V2xGn\_ReqEncap

)

*Service ID [hex]* 0x06

*Parameters (out)* None

return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

*Available via* V2xM\_V2xGn.h

c*[\(SRS\\_V2X\\_00406,](#page-15-1) [SRS\\_V2X\\_00407\)](#page-15-2)*

*Parameters (in)*

*Parameters (inout)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

*Syntax* [V2x\\_SecReturnType](#page-26-2) V2xM\_V2xGn\_ReqEncap ( uint16 EncapReqId,

*Return value* [V2x\\_SecReturnType](#page-26-2) [V2X\\_E\\_OK](#page-26-3): request successful

tion shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is

**[SWS\_V2xM\_00133]** dIf development error detection is enabled: the function shall check the parameter [SecuredDataLength](#page-32-4) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET

**[SWS\_V2xM\_00134]** dIf development error detection is enabled: the function shall check the parameter [SecuredDataPtr](#page-32-5) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is

**[SWS\_V2xM\_00075] Definition of API function V2xM\_V2xGn\_ReqDecap** d

DecapReqId Unique Id of the packet to be decapsulated SecuredDataLength The length of the data to decrypt and verify

<span id="page-33-2"></span>SecuredDataPtr The pointer to the data to decrypt and verify

<span id="page-33-7"></span>ItsAid The numerical value of the ITS-AID

5

34 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-33-8"></span>SspLength The length (in octets, up to 31) of the SSP bits

<span id="page-33-5"></span>SecReport The security report.

<span id="page-33-9"></span>SspBits The SSP bits

UnsecuredDataLength The pointer to the data length of the unsecured data. Shall

UnsecuredDataPtr The pointer where the decrypted /verified data shall be put

<span id="page-33-6"></span>CertificateId The identification of the used for verification (by certificate hash)

<span id="page-33-4"></span>the actual used length (outgoing direction)

<span id="page-33-3"></span>contain the maximum available length (incoming direction) and

disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

is disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

<span id="page-33-0"></span>**8.3.6 V2xM\_V2xGn\_ReqDecap**

*Service Name* V2xM\_V2xGn\_ReqDecap

<span id="page-33-1"></span>)

*Service ID [hex]* 0x07

*Parameters (out)* None

*Parameters (in)*

*Parameters (inout)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* [V2x\\_SecReturnType](#page-26-2) V2xM\_V2xGn\_ReqDecap ( uint32 DecapReqId, uint16 SecuredDataLength, const uint8\* SecuredDataPtr, uint16\* UnsecuredDataLength, uint8\* UnsecuredDataPtr, [V2x\\_SecReportType\\*](#page-29-2) SecReport, uint64\* CertificateId, uint32\* ItsAid, uint8\* SspLength, uint8\* SspBits

4

*Description* This function is called by the V2xGn to decrypt and verify a message. An asynchronous V2x

**[SWS\_V2xM\_00137]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7) otherwise (if DET is disabled)

**[SWS\_V2xM\_00138]** dIf development error detection is enabled: the function shall check the parameter [SecuredDataPtr](#page-33-2) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is

**[SWS\_V2xM\_00139]** dIf development error detection is enabled: the function shall check the parameter [UnsecuredDataLength](#page-33-3) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET

**[SWS\_V2xM\_00140]** dIf development error detection is enabled: the function shall check the parameter [UnsecuredDataPtr](#page-33-4) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is

**[SWS\_V2xM\_00183]** dIf development error detection is enabled: the function shall check the parameter [SecReport](#page-33-5) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is disabled)

**[SWS\_V2xM\_00184]** dIf development error detection is enabled: the function shall check the parameter [CertificateId](#page-33-6) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is dis-

**[SWS\_V2xM\_00185]** dIf development error detection is enabled: the function shall check the parameter [ItsAid](#page-33-7) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is disabled) return

**[SWS\_V2xM\_00186]** dIf development error detection is enabled: the function shall check the parameter [SspLength](#page-33-8) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is disabled)

35 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

[V2X\\_E\\_NOT\\_OK](#page-26-4): request failed

security operation result data

Gn\_V2xM\_DecapConfirmation call will be used to notify V2xGn of the result.

[V2X\\_E\\_UNVERIFIED](#page-26-6): VOD is being used

[V2X\\_E\\_BUF\\_OVFL](#page-26-5): UnsecuredDataLength is too small for

*Return value* [V2x\\_SecReturnType](#page-26-2) [V2X\\_E\\_OK](#page-26-3): request successful

*Available via* V2xM\_V2xGn.h

return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

is disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

disabled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

[V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

abled) return [V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

c*()*

**[SWS\_V2xM\_00187]** dIf development error detection is enabled: the function shall check the parameter [SspBits](#page-33-9) for being valid. If the check fails, the function shall raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6) otherwise (if DET is disabled) return

**[SWS\_V2xM\_00077] Definition of API function V2xM\_TriggerPseudonymChange**

E\_NOT\_OK: request failed

*Description* This function is called by the V2xFac, V2xGn or another entity to change the Pseudonym used by the V2X-Stack, e.g. due to a GeoNetworking address conflict.

**[SWS\_V2xM\_00142]** dThe function [V2xM\\_TriggerPseudonymChange\(\)](#page-35-1) shall trigger the pseudonym change and update the identity of the V2X-Stack to the adjacent mod-

**[SWS\_V2xM\_00143]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00144]** dIf the pseudonym change is locked [V2X\\_E\\_NOT\\_OK](#page-26-4) shall be

36 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

[V2X\\_E\\_NOT\\_OK](#page-26-4).c*()*

*Service ID [hex]* 0x08

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* V2xM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c*()*

ules.c*()*

returned.c*()*

<span id="page-35-0"></span>**8.3.7 V2xM\_TriggerPseudonymChange**

*Service Name* V2xM\_TriggerPseudonymChange

<span id="page-35-1"></span>void )

*Syntax* Std\_ReturnType V2xM\_TriggerPseudonymChange (

*Return value* Std\_ReturnType E\_OK: request successful

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

<span id="page-36-0"></span>**8.3.8 V2xM\_LockPseudonymChange**

*Service Name* V2xM\_LockPseudonymChange

<span id="page-36-2"></span>)

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* V2xM.h

c*()*

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType V2xM\_LockPseudonymChange ( uint16 Duration, uint64\* HandleId

*Parameters (in)* Duration Number of seconds to lock

*Parameters (out)* HandleId Handle to unlock manually *Return value* Std\_ReturnType E\_OK: request successful

<span id="page-36-3"></span>pseudonym change.

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

<span id="page-36-1"></span>**8.3.9 V2xM\_UnlockPseudonymChange**

*Service Name* V2xM\_UnlockPseudonymChange

<span id="page-36-5"></span>)

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

*Syntax* Std\_ReturnType V2xM\_UnlockPseudonymChange ( uint64 HandleId

<span id="page-36-6"></span>**[SWS\_V2xM\_00078] Definition of API function V2xM\_LockPseudonymChange** d

*Description* This function is called by V2xGn or from the Application Service Interface to lock the

**[SWS\_V2xM\_00145]** dThe function [V2xM\\_LockPseudonymChange\(\)](#page-36-2) shall prevent the module from changing the pseudonym. The requirements from [\[23\]](#page-10-6) shall apply.c*()*

**[SWS\_V2xM\_00146]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00147]** dIf development error detection is enabled: the function shall check the parameter [HandleId](#page-36-3) for being valid. If the check fails, the function shall

<span id="page-36-7"></span>**[SWS\_V2xM\_00079] Definition of API function V2xM\_UnlockPseudonymChange**

*Parameters (in)* HandleId Handle to unlock manually, available from LockPseudonym

5

37 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-36-4"></span>Change function.

E\_NOT\_OK: request failed

4

**[SWS\_V2xM\_00149]** dThe function [V2xM\\_UnlockPseudonymChange\(\)](#page-36-4) shall allow the

**[SWS\_V2xM\_00150]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00151]** dIf development error detection is enabled: the function shall check the parameter [HandleId](#page-36-5) for being valid. If the check fails, the function shall

**[SWS\_V2xM\_00080] Definition of API function V2xM\_V2xGn\_SetGlobalRx**

*Description* This function is called by V2xGn to set the current channel busy percentage for the specified

**[SWS\_V2xM\_00154]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

38 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-37-2"></span><span id="page-37-1"></span>Channel List of channel types to that the busy values belong to

*Description* This function is called by V2xGn or from the Application Service Interface to unlock the

E\_NOT\_OK: request failed

*Return value* Std\_ReturnType E\_OK: request successful

pseudonym change.

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

raise the development error [V2XM\\_E\\_PARAM](#page-20-8).c*()*

<span id="page-37-0"></span>**8.3.10 V2xM\_V2xGn\_SetGlobalRxParams**

*Service Name* V2xM\_V2xGn\_SetGlobalRxParams

)

channel

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* V2xM\_V2xGn.h

*Syntax* void V2xM\_V2xGn\_SetGlobalRxParams (

const uint16\* Cbr\_Gs, [const V2x\\_ChanType\\*](#page-27-3) Channel

*Parameters (in)* Cbr\_Gs List of current channel busy values

module to change the pseudonym again.c*()*

*Parameters (out)* None

*Available via* V2xM.h

c*()*

**Params** d

c*()*

**[SWS\_V2xM\_00155]** dIf development error detection is enabled: the function shall check the parameter [Cbr\\_Gs](#page-37-1) for being valid. If the check fails, the function shall raise

**[SWS\_V2xM\_00156]** dIf development error detection is enabled: the function shall check the parameter [Channel](#page-37-2) for being valid. If the check fails, the function shall raise

**[SWS\_V2xM\_00081] Definition of API function V2xM\_V2xGn\_GetGlobalTx**

*Parameters (out)* Cbr List of current channel busy values (in tenths of a percent) for the

*Description* This function is called by V2xGn to get the current channel busy percentage for the specified

**[SWS\_V2xM\_00158]** dThe function [V2xM\\_V2xGn\\_GetGlobalTxParams\(\)](#page-38-1) shall change

**[SWS\_V2xM\_00159]** dIf development error detection is enabled: the function shall check that the service [V2xM\\_Init\(\)](#page-30-3) was previously called. If the check fails, the function

**[SWS\_V2xM\_00160]** dIf development error detection is enabled: the function shall check the parameter [Cbr](#page-38-2) for being valid. If the check fails, the function shall raise the

**[SWS\_V2xM\_00161]** dIf development error detection is enabled: the function shall check the parameter [channel](#page-38-3) for being valid. If the check fails, the function shall raise

39 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

specified channel type

the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

<span id="page-38-0"></span>**8.3.11 V2xM\_V2xGn\_GetGlobalTxParams**

*Service Name* V2xM\_V2xGn\_GetGlobalTxParams

<span id="page-38-3"></span>)

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Return value* None

*Available via* V2xM\_V2xGn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void V2xM\_V2xGn\_GetGlobalTxParams (

*Parameters (in)* channel List of channels

<span id="page-38-2"></span>channel

provide a list with CBR values for the specific list of channels.c*()*

shall raise the development error [V2XM\\_E\\_UNINIT](#page-20-7).c*()*

development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

uint16\* Cbr

<span id="page-38-1"></span>[const V2x\\_ChanType\\*](#page-27-3) channel,

**Params** d

c*()*

E\_NOT\_OK: Calculation failed, input parameters out of range

<span id="page-39-0"></span>**8.3.12 V2xM\_CalcDistance**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* V2xM.h

c*[\(SRS\\_V2X\\_00280\)](#page-14-7)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* V2xM\_CalcDistance

)

*Syntax* Std\_ReturnType V2xM\_CalcDistance (

*Return value* Std\_ReturnType E\_OK: Calculation ok

they are on elevation 0.

raise the development error [V2XM\\_E\\_PARAM\\_POINTER](#page-20-6).c*()*

*Syntax* boolean V2xM\_CalcHeadingInTolerance ( float32 Heading1, float32 Heading2, float32 Tolerance

<span id="page-39-1"></span>**8.3.13 V2xM\_CalcHeadingInTolerance**

*Service Name* V2xM\_CalcHeadingInTolerance

<span id="page-39-4"></span>)

*Service ID [hex]* 0x0f

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-39-3"></span>sint32 LatitudeA, sint32 LongitudeA, sint32 LatitudeB, sint32 LongitudeB, float32\* Distance

<span id="page-39-2"></span>**[SWS\_V2xM\_00176] Definition of API function V2xM\_CalcDistance** d

LatitudeA Latitude of geographical point A LongitudeA Longitude of geographical point A LatitudeB Latitude of geographical point B

<span id="page-39-5"></span>LongitudeB Longitude of geographical point B

*Description* Calculates the distance between two geographical points on earth with the assumption that

**[SWS\_V2xM\_00181]** dIf development error detection is enabled: the function shall check the parameter [Distance](#page-39-5) for being valid. If the check fails, the function shall

**[SWS\_V2xM\_00178] Definition of API function V2xM\_CalcHeadingInTolerance** d

Tolerance Allowed tolerance between heading values 5

40 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

Heading1 First heading value Heading2 Second heading value

*Parameters (out)* Distance Distance between geographical points A and B [m]

FALSE: diff of headings is outside tolerance

4

**[SWS\_V2xM\_00182] Definition of API function V2xM\_SetTollingZoneInformation**

*Return value* boolean TRUE: diff of headings is within tolerance

*Description* Calculates if difference of heading values are within a tolerance value

<span id="page-40-2"></span>sint32 protectedZoneLatitude, sint32 protectedZoneLongitude, uint32 protectedZoneRadius, uint8 protectedZoneID

protectedZoneLatitude Latitude of the tolling zone protectedZoneLongitude Longitude of the tolling zone

<span id="page-40-1"></span>not known

*Description* Set available tolling zone information. This is done from V2xFac that receives this information

**[SWS\_V2xM\_00190]** dThe V2xM Module shall check the provided positional information. In case of a distance less than given in [protectedZoneRadius](#page-40-1), tolling zone

If the distance to a Tolling Zone position given by [V2xM\\_SetTollingZoneInformation](#page-40-2) is less than the distance given in [protectedZoneRadius](#page-40-1), the module shall push that to the WEthTrcv via the API EthIf\_SetRadioParams so that WEthTrcv is able to reduce output power of specific packets. If the position drops out of the range, tolling zone

41 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

**[SWS\_V2xM\_00170]** dUsed for handling of tolling zone power reduction.

protectedZoneID ID of the tolling zone, use 0xFFFFFFFF if not known

protectedZoneRadius radius of the protected zone in meter, use default value of 55m if

*Parameters (inout)* None *Parameters (out)* None

*Available via* V2xM.h

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xM.h

power reduction shall be enabled.c*()*

power reduction shall be switched off.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-40-0"></span>**8.3.14 V2xM\_SetTollingZoneInformation**

*Service Name* V2xM\_SetTollingZoneInformation

)

*Syntax* void V2xM\_SetTollingZoneInformation (

via CAM messages.

c*()*

d

**[SWS\_V2xM\_20460]** dThe V2X Management module shall implement a protected zone center position list. The minimum is to build in the official list provided by the

Protected Zones with identical protectedZone ID may be seen as a single station. In case the ASECAP database and the CEN-DSRC mitigation CAMs contains a valid protection zone with the identical protectedZone ID mitigation shall be done only based

**[SWS\_V2xM\_91001] Definition of API function V2xM\_Vdp\_GetNextLongTermCer-**

*Syntax* Std\_ReturnType V2xM\_Vdp\_GetNextLongTermCertificateExpirationDate (

*Parameters (out)* ExpirationDate Date is based on format Time32 that is specified in IEEE 1609.2

*Description* Service to get the certificate expiration date of the long term certificate that expires in the

**[SWS\_V2xM\_00202]** dThe function [V2xM\\_Vdp\\_GetNextLongTermCertificateExpira](#page-41-1)[tionDate](#page-41-1) shall check for the currently used long-term certificate (aka. Enrolment Credentials (EC)). If none was found, the function shall return E\_NOT\_OK. If a long-term certificate is in use, the expiration date of this certificate shall be provided through the

42 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-41-2"></span><span id="page-41-1"></span>as mentioned in [19].

E\_NOT\_OK: Operation failed, provided value is not reliable.

ASECAP (not supposed to be updated except by a firmware update).

<span id="page-41-0"></span>**8.3.15 V2xM\_Vdp\_GetNextLongTermCertificateExpirationDate**

*Service Name* V2xM\_Vdp\_GetNextLongTermCertificateExpirationDate

uint32\* ExpirationDate

*Return value* Std\_ReturnType E\_OK: Provided value is valid.

parameter [ExpirationDate](#page-41-2) and the function shall return E\_OK.c*()*

nearest future.

on the CEN-DSRC mitigation CAM content.c*()*

)

**tificateExpirationDate** d

*Service ID [hex]* 0x12

*Available via* V2xM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-42-0"></span>**8.3.16 V2xM\_Vdp\_GetNextPseudonymCertificateExpirationDate**

*Service Name* V2xM\_Vdp\_GetNextPseudonymCertificateExpirationDate

*Return value* Std\_ReturnType E\_OK: Provided value is valid.

parameter [expirationDate](#page-42-3) and the function shall return E\_OK.c*()*

*Syntax* Std\_ReturnType V2xM\_Vdp\_SetPositionAndTime (

*Parameters (in)* PositionAndTime Current position and time.

*Return value* Std\_ReturnType E\_OK: Position and time successfully set.

*Description* Service for setting positional and time information relevant for the V2X-Stack

43 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

nearest future.

<span id="page-42-1"></span>**8.3.17 V2xM\_Vdp\_SetPositionAndTime**

*Service Name* V2xM\_Vdp\_SetPositionAndTime

)

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* V2xM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

uint32\* expirationDate

**CertificateExpirationDate** d

*Service ID [hex]* 0x13

*Available via* V2xM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

)

**[SWS\_V2xM\_91002] Definition of API function V2xM\_Vdp\_GetNextPseudonym**

*Syntax* Std\_ReturnType V2xM\_Vdp\_GetNextPseudonymCertificateExpirationDate (

*Parameters (out)* expirationDate Date is based on format Time32 that is specified in IEEE 1609.2

*Description* Service to get the certificate expiration date of the pseudonym certificate that expires in the

**[SWS\_V2xM\_00203]** dThe function [V2xM\\_Vdp\\_GetNextPseudonymCertificateExpira](#page-42-2)[tionDate](#page-42-2) shall check for the currently used pseudonym certificate (aka. Authorization Tickets (AT)). If none was found, the function shall return E\_NOT\_OK. If a pseudonym certificate is in use, the expiration date of this certificate shall be provided through the

**[SWS\_V2xM\_91003] Definition of API function V2xM\_Vdp\_SetPositionAndTime** d

E\_NOT\_OK: Failed to set position and time.

<span id="page-42-4"></span>[V2xM\\_PositionAndTimeType](#page-51-2) PositionAndTime

<span id="page-42-3"></span><span id="page-42-2"></span>as mentioned in [19].

E\_NOT\_OK: Operation failed, provided value is not reliable.

of milliseconds since 2004-01-01T00:00:00.000Z, as specified in ISO 8601, which means that the leap seconds are inserted).

**[SWS\_V2xM\_00204]** dThe current position and time of the vehicle shall be set through the function [V2xM\\_Vdp\\_SetPositionAndTime.](#page-42-4) If the values are accepted by the function, E\_OK shall be returned, otherwise the value E\_NOT\_OK shall be returned.c*()*

*Parameters (out)* CurrentItsTime Current ITS Time in ms as estimated by the V2X stack (Number

**[SWS\_V2xM\_00205]** dThe current ITS time of the vehicle shall be retrieved through the function [V2xM\\_GetTime.](#page-43-4) If ITS time was successfully retrieved by the function,

<span id="page-43-3"></span>**[SWS\_V2xM\_00163]** dIf the V2xM module uses the Csm module asynchronously to calculate or verify the signatures, V2xM shall provide callback functions according to

44 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

E\_OK shall be returned, otherwise the value E\_NOT\_OK shall be returned.c*()*

E\_NOT\_OK: Failed to get time.

**[SWS\_V2xM\_91004] Definition of API function V2xM\_GetTime** d

<span id="page-43-4"></span>uint32\* CurrentItsTime

*Return value* Std\_ReturnType E\_OK: Time successfully retrieved.

*Description* Service for getting the ITS time as estimated by the V2X-Stack

<span id="page-43-0"></span>**8.3.18 V2xM\_GetTime**

*Service ID [hex]* 0x15

*Parameters (in)* None *Parameters (inout)* None

*Available via* V2xM.h

<span id="page-43-1"></span>**8.4 Callback notifications**

<span id="page-43-2"></span>**8.4.1 CSM callback interfaces**

Csm\_CallbackType.c*[\(SRS\\_BSW\\_00457\)](#page-14-10)*

c*()*

*Service Name* V2xM\_GetTime

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType V2xM\_GetTime (

)

<span id="page-44-0"></span>**8.5 Scheduled functions**

<span id="page-44-4"></span>*Service Name* V2xM\_MainFunction

*Syntax* void V2xM\_MainFunction ( void )

*Description* Scheduled MainFunction of V2xM

**[SWS\_V2xM\_00166]** dUsed for cyclic pseudonym change.c*()*

In this chapter all interfaces required from other modules are listed.

**[SWS\_V2xM\_00164] Definition of scheduled function V2xM\_MainFunction** d

**[SWS\_V2xM\_00165]** dUsed for polling DCC information via EthIf\_GetChanRxParamsAPI() call from Wireless Ethernet Transceiver Driver.c

**[SWS\_V2xM\_00167]** dUsed for pushing DCC information to adjacent V2X modules.c

**[SWS\_V2xM\_00168]** dUsed for polling state of asynchronous security functions of

**[SWS\_V2xM\_00169]** dUsed for automatic unlocking of pseudonym changes if locking

This chapter defines all external interfaces which are required to fulfill the core func-

45 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-44-1"></span>**8.5.1 V2xM\_MainFunction**

*Service ID [hex]* 0x0D

c*()*

*()*

*()*

CSM.c*()*

interval is due.c*()*

<span id="page-44-2"></span>**8.6 Expected interfaces**

<span id="page-44-3"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

*Available via* SchM\_V2xM.h

element of the key identified by the keyId and stores the key element in the memory location pointed by

memory location pointed by the result pointer.

location pointed by the result pointer.

is generated with the given data.

could be the bitrate of a channel.

indexed controller.

settings (channel, ...).

corresponding RAM block.

corresponding NV block.

the change is to be rolled back.

the change is to be committed.

StationId is about to be changed

the change is to be rolled back.

V2xFac\_V2xM.h This function is called by the V2xM when not all

V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

Basic Service.

V2xGn\_V2xM.h This function is called by the V2xM when not all

V2xFac\_V2xM.h This function is called by the V2xM when all

information.

calculation and stores the signature in the memory

transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time

transceiver's wireless channel. For example, this could be a channel parameter like the frequency.

transceiver's wireless channel. For example, this

For example, this could be the selection of the radio

modules are OK with the pseudonym change and

modules are OK with the pseudonym change and

indication that the given Pseudonym and hereby the

indication of the current operation state of the CA

modules are OK with the pseudonym change and

indication of the current TGenCamDcc value.

and stores the hash.

the key pointer.

(CIT).

identified by keyId.

**[SWS\_V2xM\_00092] Definition of mandatory interfaces in module V2xM** d

Csm\_Hash Csm.h Uses the given data to perform the hash calculation

Csm\_KeyElementGet Csm.h Retrieves the key element bytes from a specific key

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key

Csm\_RandomGenerate Csm.h Generate a random number and stores it in the

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

EthIf\_GetChanRxParams EthIf.h Read values related to the receive direction of the

EthIf\_SetChanRxParams EthIf.h Set values related to the receive direction of a

EthIf\_SetChanTxParams EthIf.h Set values related to the transmit direction of a

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the

EthIf\_SetRadioParams EthIf.h Set values related to a transceiver's wireless radio.

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

V2xFac\_V2xM\_SetCaBsOperation V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

V2xFac\_V2xM\_SetTGenCamDcc V2xFac\_V2xM.h By this API primitive the V2xFac module gets an

5

46 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

V2xFac\_V2xM\_AbortPseudonym

V2xFac\_V2xM\_CommitPseudonym

V2xFac\_V2xM\_PreparePseudonym

V2xGn\_V2xM\_AbortPseudonym

Change

Change

Change

Change

*API Function Header File Description*

modules are OK with the pseudonym change and

Pseudonym Change occurs to prepare the change

4

V2xGn\_V2xM\_DecapConfirmation V2xGn\_V2xM.h This function is called by the V2xM when a

V2xGn\_V2xM\_EncapConfirmation V2xGn\_V2xM.h This function is called by the V2xM when an

This chapter defines all external interfaces which are required to fulfill an optional func-

Efx\_ArcCos\_s32\_u32 Efx.h This service computes the inverse cosine of a value. Efx\_ArcSin\_s32\_s32 Efx.h This service computes the inverse sine of a value. Efx\_Cos\_s32\_s32 Efx.h This service computes the cosine of an angle. Efx\_Sin\_s32\_s32 Efx.h This service computes the sine of an angle. Efx\_Sqrt\_u32\_u32 Efx.h This service computes the square root of a value Gpt\_GetPredefTimerValue Gpt.h Delivers the current value of the desired GPT Predef

Mfl\_ArcCos\_f32 Mfl.h Returns the arc cosine of an angle, in the range of

Mfl\_ArcSin\_f32 Mfl.h Returns the arc sine of an angle, in the range of -pi/

Mfl\_Sqrt\_f32 Mfl.h Returns the square root of the operand (ValSqrt),

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

5

47 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

Mfl\_Cos\_f32 Mfl.h Calculates the cosine of the argument. Mfl\_Sin\_f32 Mfl.h Calculates the sine of the argument.

Timer.

0.0 through pi.

2 through pi/2.

function call).

determined according to the following equation

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

**[SWS\_V2xM\_00093] Definition of optional interfaces in module V2xM** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

Gpt\_StartTimer Gpt.h Starts a timer channel.

V2xGn\_V2xM.h This function is called by the V2xM when all

V2xGn\_V2xM.h This function is called by the V2xM when a

the change is to be committed.

decapsulation has been finished.

encapsulation has been finished.

in every module using it.

*API Function Header File Description*

V2xGn\_V2xM\_CommitPseudonym

V2xGn\_V2xM\_PreparePseudonym

<span id="page-46-0"></span>**8.6.2 Optional interfaces**

tionality of the module.

Change

Change

c*()*

StbM.h Returns a time value (Local Time Base derived from

return of the function call). **Tags:** atp.Status=obsolete

Global Time Base) in extended format.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

4

*API Function Header File Description*

<span id="page-47-3"></span>**[SWS\_V2xM\_00095] Definition of ClientServerInterface V2xM\_Vdp** d

*Possible Errors* 0 E\_OK Operation successful

<span id="page-47-6"></span>BSW V2X-Stack

*Operation* GetNextLongTermCertificateExpirationDate

nearest future.

ExpirationDate

*Variation* –

[E\\_NOT\\_OK](#page-47-5)

*Operation* GetNextPseudonymCertificateExpirationDate

nearest future.

*Mapped to API* [V2xM\\_Vdp\\_GetNextPseudonymCertificateExpirationDate](#page-42-2)

*Mapped to API* [V2xM\\_Vdp\\_GetNextLongTermCertificateExpirationDate](#page-41-1)

*Type* uint32 *Direction* OUT

in [19].

*Comment* Interfaces for Vehicle Data Provider (VDP) to get and set V2X related vehicle information in the

<span id="page-47-5"></span><span id="page-47-4"></span>1 E\_NOT\_OK Operation failed

*Comment* Service to get the certificate expiration date of the long term certificates that expires in the

*Comment* Service to get the certificate expiration date of the pseudonym certificates that expires in the

5

48 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Comment* Date is based on format Time32 that is specified in IEEE 1609.2 as mentioned

StbM\_GetCurrentTimeExtended

<span id="page-47-0"></span>**8.7 Service Interfaces**

*Name* V2xM\_Vdp

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-47-4)

*Variation* –

*Parameters* ExpirationDate

*Parameters*

<span id="page-47-2"></span>**8.7.1.1 V2xM\_Vdp**

<span id="page-47-1"></span>**8.7.1 Client-Server-Interfaces**

(obsolete)

c*()*

4

*Comment* Date is based on format Time32 that is specified in IEEE 1609.2 as mentioned

*Comment* Time is based on TAI mod 2ˆ32, where TAI is the number of elapsed TAI

milliseconds since 2004-01-01 00:00:00.000.

*Type* uint32 *Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-47-5)

*Comment* Service to get the current reference time.

Time32

*Type* uint32 *Direction* OUT

*Variation* –

positionAndTime

*Direction* IN *Comment* –

*Variation* –

c*[\(SRS\\_V2X\\_00412,](#page-15-6) [SRS\\_V2X\\_00413,](#page-15-7) [SRS\\_V2X\\_00190\)](#page-14-11)*

*Possible Errors* 0 E\_OK Operation successful

[E\\_NOT\\_OK](#page-47-5)

[E\\_NOT\\_OK](#page-47-5)

*Mapped to API* [V2xM\\_Vdp\\_SetPositionAndTime](#page-42-4)

*Possible Errors* [E\\_OK](#page-47-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-47-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-47-4)

*IsService* true *Variation* –

*Operation* SetPositionAndTime

<span id="page-48-0"></span>**8.7.1.2 V2xM\_PseudonymChange**

*Name* V2xM\_PseudonymChange

*Parameters*

*Parameters*

**Change** d

*Operation* GetTime32

*Mapped to API* [V2xM\\_GetTime](#page-43-4)

in [19]

*Comment* Service for setting positional and time information relevant for the V2X-Stack

*Type* [V2xM\\_PositionAndTimeType](#page-51-2)

**[SWS\_V2xM\_00172] Definition of ClientServerInterface V2xM\_Pseudonym**

*Comment* Interfaces for Applications to lock and unlock pseudonym changes within the V2X-BSW-Stack.

<span id="page-48-3"></span><span id="page-48-2"></span><span id="page-48-1"></span>1 E\_NOT\_OK Operation failed

49 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Comment* Service for locking the pseudonym change. See [\[SWS\\_V2xM\\_00078\]](#page-36-6) for more information

about locking the pseudonym change.

*Operation* Lock

*Variation* –

*Possible Errors* [E\\_OK](#page-48-1)

*Operation* Unlock

*Variation* –

*Possible Errors* [E\\_OK](#page-48-1)

<span id="page-49-0"></span>**8.7.1.3 V2xM\_GeoMath**

*IsService* true *Variation* –

*Name* V2xM\_GeoMath

*Parameters*

c*()*

*Parameters*

*Mapped to API* [V2xM\\_LockPseudonymChange](#page-36-2)

Duration

HandleId

*Type* uint16 *Direction* IN

*Type* uint64 *Direction* OUT

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-48-2)

*Mapped to API* [V2xM\\_UnlockPseudonymChange](#page-36-4)

HandleId

*Type* uint64 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-48-2)

*Comment* Interfaces for Applications to math functions

*Possible Errors* 0 E\_OK Operation successful

*Comment* Duration to lock.

*Comment* HandleId for manual Unlock

about locking the pseudonym change.

*Comment* HandleId to unlock

**[SWS\_V2xM\_00180] Definition of ClientServerInterface V2xM\_GeoMath** d

<span id="page-49-3"></span><span id="page-49-2"></span><span id="page-49-1"></span>1 E\_NOT\_OK Operation failed

50 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Comment* Service for unlocking the pseudonym change. See [\[SWS\\_V2xM\\_00079\]](#page-36-7) for more information

*Operation* Distance

*Variation* –

*Parameters*

*Mapped to API* [V2xM\\_CalcDistance](#page-39-3)

latitudeA

*Type* sint32 *Direction* IN

*Type* sint32 *Direction* IN

*Type* sint32 *Direction* IN

*Type* sint32 *Direction* IN

*Type* float32 *Direction* OUT

*Variation* – longitudeA

*Variation* –

*Variation* – longitudeB

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-49-2)

distance

*Possible Errors* [E\\_OK](#page-49-1)

*Variation* –

*Parameters*

*Operation* HeadingInTolerance

*Mapped to API* [V2xM\\_CalcHeadingInTolerance](#page-39-4)

heading1

*Type* float32 *Direction* IN

*Type* float32 *Direction* IN

*Variation* – heading2

*Variation* –

*Comment* First heading value

*Comment* Next heading value

5

51 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

latitudeB

*Comment* Service for Calculating the distance between two geographical points

*Comment* Latitude of geographical point A

*Comment* Longitude of geographical point A

*Comment* Latitude of geographical point B

*Comment* Longitude of geographical point B

*Comment* Service for Calculating if difference of heading values are within a tolerance value

*Comment* Distance between geographical points A and B in [m].

4

*Comment* Tolerated difference between heading1 and heading2

toleranceValue *Type* float32 *Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-49-2)

*Type* boolean *Direction* OUT *Comment* Return value

<span id="page-51-1"></span>**8.7.2.1 ImplementationDataType V2xM\_PositionAndTimeType**

*Type* sint32

*Type* sint32

*Type* sint32

*Type* sint16

*Type* uint16

*Type* uint32

*Type* uint16

semiMajorConfidence

*Comment* Timestamp [ms]

*Comment* Altitude [1/100 m]

*Comment* Speed [1/100 m/s]

*Comment* Heading [1/10 degrees]

5

52 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

*Comment* Latitude [1/10 microdegree]

*Comment* Longitude [1/10 microdegree]

**[SWS\_V2xM\_00047] Definition of ImplementationDataType V2xM\_PositionAnd**

tolerated

*Possible Errors* [E\\_OK](#page-49-1)

<span id="page-51-0"></span>**8.7.2 Implementation Data Types**

*Name* V2xM\_PositionAndTimeType

<span id="page-51-2"></span>latitude

longitude

altitude

speed

heading

timestamp

*Kind* Structure

c*()*

**TimeType** d

*Elements*

4

*Comment* From position confidence ellipse

*Comment* From position confidence ellipse

*Comment* From position confidence ellipse

*Comment* Positional accuracy indicator

*Comment* Indicates that position information is valid

**[SWS\_V2xM\_00192] Definition of Port V2xM\_GeoMath provided by module V2xM**

**[SWS\_V2xM\_00193] Definition of Port V2xM\_PseudonymChange provided by**

53 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

semiMinorConfidence

semiMajorOrientation

informationValid

pai

*Variation* –

c*()*

d

c*()*

c*()*

<span id="page-52-0"></span>**8.7.3 Ports**

*Available via* Rte\_V2xM\_Type.h

<span id="page-52-1"></span>**8.7.3.1 V2xM\_V2xM\_GeoMath**

*Name* V2xM\_GeoMath

*Variation* –

**module V2xM** d

*Variation* –

*Type* uint16

*Type* uint16

*Type* boolean

*Type* boolean

*Kind* ProvidedPort *Interface* [V2xM\\_GeoMath](#page-49-3) *Description* Service port for geographical calculation requests.

*Kind* ProvidedPort *Interface* [V2xM\\_PseudonymChange](#page-48-3)

*Description* Service port for pseudonym lock and unlock requests.

<span id="page-52-2"></span>**8.7.3.2 V2xM\_V2xM\_PseudonymChange**

*Name* V2xM\_PseudonymChange

*Description* Position and time related information as defined within [25] chapter 8.2.

**[SWS\_V2xM\_00195] Definition of Port V2xM\_Vdp provided by module V2xM** d

*Description* Service port for exchange of vehicle related data. This port is used by the Vehicle Data Provider

54 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-53-0"></span>**8.7.3.3 V2xM\_V2xM\_Vdp**

*Name* V2xM\_Vdp

*Variation* –

c*()*

*Kind* ProvidedPort *Interface* [V2xM\\_Vdp](#page-47-6)

SW-C.

«module» V2xGn

<span id="page-54-0"></span>**9 Sequence diagrams**

«module» V2xM

<span id="page-54-1"></span>**9.1 V2xM\_Init - Time initialization**

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

<span id="page-54-2"></span>**9.2 Position and time update for V2xGn**

Vehicle Data Provider SW-C

loop Application activation interval

«module» V2xGn

V2xM\_Init(const void \*)

V2xGn\_Init(const void \*)

«module» EcuM

V2xM\_GetRefTimePtr(Std\_ReturnType, uint32\*\* const\*)

**Figure 9.1: V2xM\_Init - Time initialization**

«module» V2xM

V2xM\_Vdp\_SetPositionAndTime(positionAndTime: V2xM\_PositionAndTimeType)

loop Every 100ms (V2xGn\_MainFunction)

**Figure 9.2: Position and time update for V2xGn**

55 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

V2xM\_GetPositionAndTime(Std\_ReturnType, V2xM\_PositionAndTimeType\*)

Update ECU time (Gpt, StbM or other means)

«module» V2xBtp

V2xFac\_Init(const void \*)

V2xBtp\_Init(void\*)

AUTOSAR CP R23-11

«module» V2xFac

«module» V2xGn

V2xBtp\_CopyTxData(Std\_ReturnType, uint8\*, uint16\*\*)

«module» V2X Application SW-C

V2xFac\_V2xApplRxIndication\_xxx()

V2xFac\_RxIndication(const V2xFac\_RxParamsType\*, uint16, const uint8\*)

«module» V2xFac

V2xGn\_Transmit(V2x\_GnTxResultType, const V2xGn\_TxParamsType\*, uint16)

«module» V2xBtp

Generate CAM()

Check CAM generation()

V2xBtp\_Transmit(Std\_ReturnType, const V2xBtp\_TxParamsType\*, uint16, const uint8\*)

**Figure 9.3: Position and time update for V2xFac**

V2xBtp

V2xBtp\_RxIndication(const V2xBtp\_RxParamsType\*, uint16, const uint8\*)

**Figure 9.4: Time handling at reception**

56 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

Timestamp comparison()

<span id="page-55-0"></span>**9.3 Position and time update for V2xFac**

«module» V2xFac

«module» V2xM

loop V2xFac\_CaBs\_MainFunction

V2xM\_GetPositionAndTime(Std\_ReturnType,

<span id="page-55-1"></span>**9.4 Time handling at reception**

«module» V2xGn

«module» EthIf

V2xGn\_RxIndication()

alt Timestamp [valid]

V2xM\_PositionAndTimeType\*)

AUTOSAR CP R23-11

Packet transmission via EthIf()

Protocol operations()

Update position and time in GN header()

«module» WEth

WEthTrcv\_SetTransceiverMode(Std\_ReturnType, uint8, Eth\_ModeType)

WEth\_SetControllerMode(Std\_ReturnType, uint8, ETH\_MODE\_ACTIVE)

WEth\_GetControllerMode(Std\_ReturnType, uint8, Eth\_ModeType\*\*)

WEthTrcv\_SetTransceiverMode(Std\_ReturnType, uint8, Eth\_ModeType)

WEth\_SetControllerMode(CtrlId, ETH\_MODE\_ACTIVE)

<span id="page-56-0"></span>**9.5 Initialization of Wireless Drivers**

«module» EcuM

loop

V2xM\_Init(const void \*)

alt

[V2xMMainFunctionPeriod]

[WEth Controller Mode == ETH\_MODE\_DOWN]

<span id="page-56-1"></span>[WEth Controller Mode == ETH\_MODE\_ACTVE]

Driver shall be done as depicted in the figure below.

«module» V2xM

The Initialization of the Wireless Ethernet Driver and the Wireless Ethernet Transceiver

«module» EthIf

EthIf\_SetControllerMode(Std\_ReturnType, uint8, ETH\_MODE\_ACTIVE)

EthIf\_SetControllerMode(Std\_ReturnType, uint8, Eth\_ModeType)

**Figure 9.5: WEth and WEthTrcv drivers initialization**

57 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

EthIf\_GetControllerMode(Std\_ReturnType, uint8, Eth\_ModeType\*\*)

WEthTrcv\_Init(const WEthTrcv\_ConfigType\*)

WEth\_Init(const WEth\_ConfigType\*)

AUTOSAR CP R23-11

«module» WEthTrcv

<span id="page-57-0"></span>**10 Configuration specification**

<span id="page-57-1"></span>**10.1 How to read this chapter**

V2xM.

<span id="page-57-3"></span>**10.2.1 Variants**

*[\(SRS\\_BSW\\_00345\)](#page-14-12)*

<span id="page-57-4"></span>**10.2.2 V2xM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-57-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-57-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[11\]](#page-9-12).

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-57-5"></span>**[SWS\_V2xM\_00191]** dThe V2xM module only supports VARIANT-PRE-COMPILEc

[V2xMConfig](#page-58-2) 1 This container contains the configuration parameters and sub

58 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

<span id="page-57-6"></span>containers of the AUTOSAR V2xM module.

intend to leave Chapter [10.1](#page-57-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-62-0) specifies published information of the module V2xM.

<span id="page-57-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-22-0)

**SWS Item [ECUC\_V2xM\_00016]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the V2xM (V2XManagement) module.

[V2xMGeneral](#page-60-1) 1 General configuration of V2xM module.

**Module Name** V2xM

**Post-Build Variant Support** false

<span id="page-58-0"></span>**10.2.3 V2xMConfig**

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_V2xM\_00001]**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-58-3"></span><span id="page-58-2"></span>AUTOSAR V2xM module.

[V2xMSecurityConfig](#page-58-3) 1 Configuration of the security services of V2xM.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the security services of V2xM.

**Description** Switches the Verification on Demand (VoD) ON or OFF. • true: enabled (ON) • false: disabled (OFF)

**Parameter Name** V2xMSecurityNvMBlockDescriptorLongTermCertificates

**Value Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to NvMBlockDescriptor

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Reference to NVRAM block containing the none volatile data of long term certificates.

5

59 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

**Link time** –

**Container Name** V2xMConfig **Parent Container** [V2xM](#page-57-6)

<span id="page-58-1"></span>**10.2.4 V2xMSecurityConfig**

**SWS Item [ECUC\_V2xM\_00002] Container Name** V2xMSecurityConfig

**SWS Item [ECUC\_V2xM\_00005]**

**Parent Container** [V2xMSecurityConfig](#page-58-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xM\_00004]**

**Parent Container** [V2xMSecurityConfig](#page-58-3)

**Parameter Name** V2xMSecurityVerificationOnDemand

**Parent Container** [V2xMConfig](#page-58-2)

4

**Description** Reference to NVRAM block containing the none volatile data of pseudonym certificates.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the CSM job to perform signature generation for a V2x message

**Link time** –

**Post-build time** –

**Description** Reference to the CSM job to perform signature verification for a V2x message

**Link time** –

**Post-build time** –

60 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

**Parameter Name** V2xMSecurityNvMBlockDescriptorPseudonymCertificates

**Type** Symbolic name reference to NvMBlockDescriptor

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xM\_00018] Parameter Name** V2xMSignatureVerifyJobRef **Parent Container** [V2xMSecurityConfig](#page-58-3)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xM\_00017]**

**Parent Container** [V2xMSecurityConfig](#page-58-3)

**Parameter Name** V2xMSignatureGenerationJobRef

**Type** Symbolic name reference to CsmJob

**Type** Symbolic name reference to CsmJob

**SWS Item [ECUC\_V2xM\_00003]**

**Parent Container** [V2xMSecurityConfig](#page-58-3)

<span id="page-60-0"></span>**10.2.5 V2xMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xMGeneral](#page-60-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 0.1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_V2xM\_00010] Parameter Name** V2xMVersionInfoApi **Parent Container** [V2xMGeneral](#page-60-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xM\_00008]**

**SWS Item [ECUC\_V2xM\_00009] Parameter Name** V2xMDevErrorDetect **Parent Container** [V2xMGeneral](#page-60-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_V2xM\_00015] Parameter Name** V2xMMainFunctionPeriod

**Type** EcucFloatParamDef

**Description** General configuration of V2xM module.

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of V2xM\_MainFunction.Unit: [s]

**Link time** –

**Post-build time** –

**Description** Enable/disables the API for reading the version information of the V2xM Module.

5

61 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

• true: enabled (ON) • false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-60-1"></span>• true: enabled (ON) • false: disabled (OFF)

**Container Name** V2xMGeneral **Parent Container** [V2xM](#page-57-6)

4

**Description** Reference to EthIf controller where the channel and radio parameters should be read

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

62 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement

**Description** Reference to NVRAM block containing the none volatile data.

**Type** Symbolic name reference to NvMBlockDescriptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-61-0"></span>and written to.

**Type** Symbolic name reference to EthIfController

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xMGeneral](#page-60-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [V2xMGeneral](#page-60-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_V2xM\_00011] Parameter Name** V2xMNvMBlockDescriptor

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_V2xM\_00013]**

**Parameter Name** V2xMGptChannelConfigurationRef

**Description** Reference to General Purpose Timer.

**Type** Symbolic name reference to GptChannelConfiguration

**SWS Item [ECUC\_V2xM\_00012] Parameter Name** V2xMEthIfCtrlRef **Parent Container** [V2xMGeneral](#page-60-1)

**Pre-compile time** X All Variants

<span id="page-62-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[11\]](#page-9-12).

63 of 63 Document ID 796: AUTOSAR\_CP\_SWS\_V2XManagement