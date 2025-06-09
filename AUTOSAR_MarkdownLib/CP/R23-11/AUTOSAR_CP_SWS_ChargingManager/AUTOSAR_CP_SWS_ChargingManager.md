**Document Title** Specification of Charging

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1095

Manager

**Document Change History**

1 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Traceability](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[7.1 Charging Manager \(ChrgM\) Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . 14 [7.2 Charging Manager General Requirements](#page-13-2) . . . . . . . . . . . . . . . . . 14 [7.2.1 Transmission of Charging Control Messages](#page-14-0) . . . . . . . . . . 15 [7.2.2 Reception of Charging Control Messages](#page-15-0) . . . . . . . . . . . . 16 [7.3 ChrgM Connection Setup](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 ChrgM Charging Control Messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 General Control Messages](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [7.4.1.1 Control Messages for AC Charging](#page-27-0) . . . . . . . . . . . 28 [7.4.1.2 Control Messages for DC Charging](#page-29-0) . . . . . . . . . . . 30

[7.5 Error Classification](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.5.1 Development Errors](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.2 Runtime Errors](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.3 Transient Faults](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.4 Production Errors](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.5 Extended Production Errors](#page-36-4) . . . . . . . . . . . . . . . . . . . . 37 [7.6 Security Events](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

3 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related Standards](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 ECU State Manager \(EcuM\)](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Basic Software Mode Manager \(BswM\)](#page-9-2) . . . . . . . . . . . . . . . . . . . 10 [5.3 BSW Scheduler \(SchM\)](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.4 Ethernet State Manager \(EthSM\)](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . 10 [5.5 Socket Adaptor \(SoAd\)](#page-9-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.6 TcpIp](#page-9-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.7 Ethernet Interface \(EthIf\)](#page-9-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.8 Ethernet Driver \(EthDrv\)](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.9 Ethernet Transceiver Driver \(EthTrcv\)](#page-10-1) . . . . . . . . . . . . . . . . . . . . 11 [5.10 Crypto Service Module \(Csm\)](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.11 Key Manager \(KeyM\)](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8 API specification](#page-37-0) 38

[9 Sequence diagrams](#page-52-0) 53

[10 Configuration specification](#page-56-0) 57

[A Not applicable requirements](#page-65-0) 66

[B History of Specification Items](#page-66-0) 67

4 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[to AUTOSAR Release R23-11](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . 67 [B.1.1 Added Specification Items in R23-11](#page-66-2) . . . . . . . . . . . . . . . 67 [B.1.2 Changed Specification Items in R23-11](#page-71-0) . . . . . . . . . . . . . 72 [B.1.3 Deleted Specification Items in R23-11](#page-71-1) . . . . . . . . . . . . . . 72

[B.1 Constraint and Specification Item History of this document according](#page-66-1)

[10.1 How to read this chapter](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2 Containers and configuration parameters](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [10.2.1 ChrgM](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.2 ChrgMGeneral](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.3 ChrgMTimer](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.4 ChrgMV2GTP](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.5 ChrgMService](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.3 Published Information](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[9.1 Data Link Indication](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.2 Start IP Address Assignment](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.3 SECC Discovery Process](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.4 Transmission](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [9.5 Reception](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[8.1 Imported types](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2 Type definitions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.1 ChrgM\\_ConfigType](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.2 ChrgM\\_ErrorHandlerType](#page-38-2) . . . . . . . . . . . . . . . . . . . . . 39 [8.2.3 ChrgM\\_ResponseCodeType](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [8.3 Function definitions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.4 Callback notifications](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.5 Scheduled functions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6 Expected interfaces](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.1 Mandatory Interfaces](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.6.2 Optional Interfaces](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.6.3 Configurable Interfaces](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . 51 [8.7 Service Interfaces](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

**Known Limitations**

• Charging over LIN

• Wireless charging as per [\[1\]](#page-7-3)

• Bi-directional charging as per [\[1\]](#page-7-3)

• Charging over CAN as per Chademo

Currently the Charging Manager does not support the following:

5 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-5-0"></span>**1 Introduction and functional overview**

service layer of the AUTOSAR layered architecture.

verification.

describes the architecture:

This specification describes the functionality, API and the configuration for the AU-TOSAR Basic Software module ChrgM. The charging module (ChrgM) belongs to the

The ChrgM implements the V2GTP (vehicle to grid transport protocol) and the EXI (efficient XML interchange), the V2GTP defines the structure of the PDU; which is the header and payload definitions. The EXI is responsible for compression of the XML data for faster processing. The ChrgM module communicates with the Crypto stack to support data authentication and encryption, as well as certificate management and

Refer to chapter 5 for ChrgM interaction with other modules. The figure given below

**Figure 1.1: AUTOSAR Layered Architecture**

6 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

V2GTP Vechile to Grid Transport Protocol EVCC Electric Vehicle Communcation Controller SECC Supply Equipment Communcation Controller

EVSE Electrical Vehicle Supply Equipment

HLC High Level Communcation

SDP SECC Discovery Protocol PLC Pilot Line Communcation

CCS Combined Charging System EXI Efficient XML Interchange eMAID e-Mobility Account Identifier EIM External Identification Means

EV Electric Vehicle

**Abbreviation / Acronym: Description:** ChrgM Charging Manager

The glossary below includes the relevant acronyms and abbreviations.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

7 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-7-0"></span>**3 Related documentation**

plication Protocol Requirements

AUTOSAR\_CP\_SWS\_SocketAdaptor

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-7-7"></span>[5] Specification of Ethernet State Manager

AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-7-8"></span>[6] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-7-5"></span>[3] Specification of Socket Adaptor

<span id="page-7-6"></span>[4] Specification of PDU Router

<span id="page-7-9"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

Link Requirements

<span id="page-7-2"></span>**3.2 Related Standards**

<span id="page-7-12"></span>[10] Specification of Key Manager

<span id="page-7-10"></span>[8] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-7-13"></span>[11] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-7-14"></span>[12] General Specification of Basic Software Modules

Network and Application Protocol Requirements

<span id="page-7-3"></span>[1] ISO 15118-20:Road Vehicles – Vehicle to Grid Interface – Part 20:2nd Generation

<span id="page-7-4"></span>[2] ISO 15118-2:Road Vehicles – Vehicle to Grid Interface – Part 2:Network and Ap-

<span id="page-7-11"></span>[9] ISO 15118-3:Road Vehicles – Vehicle to Grid Interface – Part 3:Physical and Data

8 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-7-1"></span>**3.1 Input documents**

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The ChrgM module (charging manager) supports communication between the EV and the EVSE as per the standard ISO-15118, other communication standards such as CAN, LIN, FlexRay are not supported. The wireless and the wired ethernet and transceiver drivers must be configured to support IEEE802.1X and HomePlugPHY standards respectively. The ChrgM module does not support bi-directional charging.

The ChrgM module can be used wherever wired and wireless charging over ethernet

9 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-8-1"></span>**4.1 Limitations**

is used.

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-2"></span>**5.2 Basic Software Mode Manager (BswM)**

The ChrgM module will notify the BswM about the mode changes of the ethernet net-

The Ethernet state manager (EthSM) will notify the ChrgM module about the commu-

The socket adaptor is the upper layer of the TCPIP stack and is used by the ChrgM

The TCPIP stack will be used by the ChrgM module to provide services such as TCP,

The ethernet interface provides APIs to access the ethernet drivers and the ethernet transceiver drivers. It also provides APIs to the TCPIP stack for transmission and

10 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

module for opening and closing of sockets for TCP and UDP connections.

The BSW Scheduler module calls the main function of the ChrgM module.

<span id="page-9-1"></span>**5.1 ECU State Manager (EcuM)**

<span id="page-9-3"></span>**5.3 BSW Scheduler (SchM)**

work(s).

<span id="page-9-6"></span>**5.6 TcpIp**

The EcuM module intializes the ChrgM module.

<span id="page-9-4"></span>**5.4 Ethernet State Manager (EthSM)**

nication modes of the ethernet network(s).

<span id="page-9-5"></span>**5.5 Socket Adaptor (SoAd)**

UDP, ICMPv6, SLAAC, DHCP, NDP, etc.

<span id="page-9-7"></span>**5.7 Ethernet Interface (EthIf)**

reception of TCP and UDP packets.

<span id="page-10-0"></span>**5.8 Ethernet Driver (EthDrv)**

it must support HomePlugPHY standard.

<span id="page-10-1"></span>**5.9 Ethernet Transceiver Driver (EthTrcv)**

<span id="page-10-2"></span>**5.10 Crypto Service Module (Csm)**

and decryption of messages.

agement and verfication.

<span id="page-10-3"></span>**5.11 Key Manager (KeyM)**

which transmits and receives data to and from the ethernet bus.

The ethernet driver is used to configure the ethernet controller, as per the concept [\[2\]](#page-7-4)

The ethernet transceiver driver provides the APIs to configure the ethernet transceiver,

The ChrgM module will use the services of the crypto module to support encryption

The ChrgM module will use the services of the KeyManager to support certificate man-

11 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[\[CP\\_SWS\\_ChrgM\\_00015\]](#page-17-1) [\[CP\\_SWS\\_ChrgM\\_00017\]](#page-18-0) [\[CP\\_SWS\\_ChrgM\\_00018\]](#page-18-1) [\[CP\\_SWS\\_ChrgM\\_00020\]](#page-18-2)

[\[CP\\_SWS\\_ChrgM\\_00015\]](#page-17-1) [\[CP\\_SWS\\_ChrgM\\_00018\]](#page-18-1) [\[CP\\_SWS\\_ChrgM\\_00019\]](#page-18-3) [\[CP\\_SWS\\_ChrgM\\_00021\]](#page-19-0) [\[CP\\_SWS\\_ChrgM\\_00022\]](#page-19-1) [\[CP\\_SWS\\_ChrgM\\_00076\]](#page-18-4)

[\[CP\\_SWS\\_ChrgM\\_00015\]](#page-17-1) [\[CP\\_SWS\\_ChrgM\\_00021\]](#page-19-0) [\[CP\\_SWS\\_ChrgM\\_00023\]](#page-19-2) [\[CP\\_SWS\\_ChrgM\\_00024\]](#page-20-0) [\[CP\\_SWS\\_ChrgM\\_00078\]](#page-19-3) [\[CP\\_SWS\\_ChrgM\\_00079\]](#page-20-1)

[\[CP\\_SWS\\_ChrgM\\_00025\]](#page-20-2) [\[CP\\_SWS\\_ChrgM\\_00026\]](#page-21-2)

[\[CP\\_SWS\\_ChrgM\\_00003\]](#page-14-1) [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2)

[\[CP\\_SWS\\_ChrgM\\_00086\]](#page-25-0) [\[CP\\_SWS\\_ChrgM\\_00089\]](#page-26-0)

[\[CP\\_SWS\\_ChrgM\\_00080\]](#page-20-3) [\[CP\\_SWS\\_ChrgM\\_00081\]](#page-20-4) [\[CP\\_SWS\\_ChrgM\\_00082\]](#page-20-5) [\[CP\\_SWS\\_ChrgM\\_00091\]](#page-27-1)

[\[CP\\_SWS\\_ChrgM\\_00004\]](#page-14-3) [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2) [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2) [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3) [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4) [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0) [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1)

[\[CP\\_SWS\\_ChrgM\\_00001\]](#page-13-3) [\[CP\\_SWS\\_ChrgM\\_00002\]](#page-13-4) [\[CP\\_SWS\\_ChrgM\\_00016\]](#page-18-5) [\[CP\\_SWS\\_ChrgM\\_00027\]](#page-24-0) [\[CP\\_SWS\\_ChrgM\\_00028\]](#page-24-1) [\[CP\\_SWS\\_ChrgM\\_00029\]](#page-24-2) [\[CP\\_SWS\\_ChrgM\\_00030\]](#page-24-3) [\[CP\\_SWS\\_ChrgM\\_00031\]](#page-24-4) [\[CP\\_SWS\\_ChrgM\\_00032\]](#page-24-5) [\[CP\\_SWS\\_ChrgM\\_00033\]](#page-24-6) [\[CP\\_SWS\\_ChrgM\\_00034\]](#page-24-7) [\[CP\\_SWS\\_ChrgM\\_00035\]](#page-25-1) [\[CP\\_SWS\\_ChrgM\\_00036\]](#page-25-2) [\[CP\\_SWS\\_ChrgM\\_00037\]](#page-25-3) [\[CP\\_SWS\\_ChrgM\\_00038\]](#page-25-4) [\[CP\\_SWS\\_ChrgM\\_00039\]](#page-25-5) [\[CP\\_SWS\\_ChrgM\\_00040\]](#page-26-1) [\[CP\\_SWS\\_ChrgM\\_00041\]](#page-26-2) [\[CP\\_SWS\\_ChrgM\\_00042\]](#page-26-3) [\[CP\\_SWS\\_ChrgM\\_00043\]](#page-26-4) [\[CP\\_SWS\\_ChrgM\\_00044\]](#page-26-5) [\[CP\\_SWS\\_ChrgM\\_00045\]](#page-26-6) [\[CP\\_SWS\\_ChrgM\\_00046\]](#page-27-2) [\[CP\\_SWS\\_ChrgM\\_00047\]](#page-27-3) [\[CP\\_SWS\\_ChrgM\\_00048\]](#page-27-4) [\[CP\\_SWS\\_ChrgM\\_00049\]](#page-27-5) [\[CP\\_SWS\\_ChrgM\\_00050\]](#page-27-6) [\[CP\\_SWS\\_ChrgM\\_00051\]](#page-28-0) [\[CP\\_SWS\\_ChrgM\\_00052\]](#page-28-1) [\[CP\\_SWS\\_ChrgM\\_00053\]](#page-28-2) [\[CP\\_SWS\\_ChrgM\\_00054\]](#page-28-3) [\[CP\\_SWS\\_ChrgM\\_00055\]](#page-28-4) [\[CP\\_SWS\\_ChrgM\\_00056\]](#page-28-5) [\[CP\\_SWS\\_ChrgM\\_00057\]](#page-28-6) [\[CP\\_SWS\\_ChrgM\\_00058\]](#page-32-0) [\[CP\\_SWS\\_ChrgM\\_00059\]](#page-32-1) [\[CP\\_SWS\\_ChrgM\\_00060\]](#page-32-2) [\[CP\\_SWS\\_ChrgM\\_00061\]](#page-32-3) [\[CP\\_SWS\\_ChrgM\\_00062\]](#page-32-4) [\[CP\\_SWS\\_ChrgM\\_00063\]](#page-32-5) [\[CP\\_SWS\\_ChrgM\\_00064\]](#page-32-6) [\[CP\\_SWS\\_ChrgM\\_00065\]](#page-33-0) [\[CP\\_SWS\\_ChrgM\\_00066\]](#page-33-1) [\[CP\\_SWS\\_ChrgM\\_00067\]](#page-33-2) [\[CP\\_SWS\\_ChrgM\\_00068\]](#page-33-3) [\[CP\\_SWS\\_ChrgM\\_00069\]](#page-33-4) [\[CP\\_SWS\\_ChrgM\\_00070\]](#page-34-0) [\[CP\\_SWS\\_ChrgM\\_00071\]](#page-34-1) [\[CP\\_SWS\\_ChrgM\\_00072\]](#page-34-2) [\[CP\\_SWS\\_ChrgM\\_00073\]](#page-34-3) [\[CP\\_SWS\\_ChrgM\\_00074\]](#page-35-1) [\[CP\\_SWS\\_ChrgM\\_00075\]](#page-35-2) [\[CP\\_SWS\\_ChrgM\\_00077\]](#page-34-4) [\[CP\\_SWS\\_ChrgM\\_00084\]](#page-26-7) [\[CP\\_SWS\\_ChrgM\\_00085\]](#page-25-6) [\[CP\\_SWS\\_ChrgM\\_00087\]](#page-33-5)

[\[CP\\_SWS\\_ChrgM\\_00090\]](#page-25-7)

[\[CP\\_SWS\\_ChrgM\\_00005\]](#page-14-4)

<span id="page-11-0"></span>**6 Requirements Traceability**

(SDP).

session.

protocol).

<span id="page-11-5"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-6"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-7"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-9"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-2"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-10"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-8"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-3"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-1"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-11-4"></span>**[CP\_RS\_ChrgM\_-**

**00010]**

**00001]**

**00002]**

**00003]**

**00004]**

**00005]**

**00006]**

**00007]**

**00008]**

**00009]**

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

The ChrgM shall establish a TCP-TLS session.

The ChrgM shall establish a V2G

The ChrgM shall implement the EXI (efficient XML interchange).

The ChrgM shall provide security and authentication for V2G messages.

The ChrgM shall store, verify and

The ChrgM shall implement the V2GTp (vehicle to grid transport

The ChrgM shall communicate with

The ChrgM shall provide timers for managing communication.

5

12 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

update certificates.

the RTE and CDDs.

The ChrgM module shall initiate the process of IP address assignment.

The ChrgM module shall initiate the process of SECC Discovery Process

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5) [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5)

[\[CP\\_SWS\\_ChrgM\\_00140\]](#page-46-1) [\[CP\\_SWS\\_ChrgM\\_00141\]](#page-47-0)

[\[CP\\_SWS\\_ChrgM\\_00123\]](#page-41-0) [\[CP\\_SWS\\_ChrgM\\_00125\]](#page-45-0) [\[CP\\_SWS\\_ChrgM\\_00128\]](#page-48-0) [\[CP\\_SWS\\_ChrgM\\_00131\]](#page-45-1) [\[CP\\_SWS\\_ChrgM\\_00133\]](#page-47-1) [\[CP\\_SWS\\_ChrgM\\_00135\]](#page-44-0) [\[CP\\_SWS\\_ChrgM\\_00136\]](#page-43-0) [\[CP\\_SWS\\_ChrgM\\_00137\]](#page-44-1) [\[CP\\_SWS\\_ChrgM\\_00138\]](#page-42-1) [\[CP\\_SWS\\_ChrgM\\_00139\]](#page-41-1) [\[CP\\_SWS\\_ChrgM\\_00140\]](#page-46-1) [\[CP\\_SWS\\_ChrgM\\_00141\]](#page-47-0) [\[CP\\_SWS\\_ChrgM\\_00143\]](#page-49-3) [\[CP\\_SWS\\_ChrgM\\_00145\]](#page-43-1)

[\[CP\\_SWS\\_ChrgM\\_00147\]](#page-49-4) [\[CP\\_SWS\\_ChrgM\\_00148\]](#page-50-2)

[\[CP\\_SWS\\_ChrgM\\_00143\]](#page-49-3)

[\[CP\\_SWS\\_ChrgM\\_00119\]](#page-40-1)

[\[CP\\_SWS\\_ChrgM\\_00115\]](#page-37-2)

[\[CP\\_SWS\\_ChrgM\\_00118\]](#page-38-4)

[\[CP\\_SWS\\_ChrgM\\_00146\]](#page-42-2)

[\[CP\\_SWS\\_ChrgM\\_00113\]](#page-36-6)

[\[CP\\_SWS\\_ChrgM\\_00113\]](#page-36-6)

[\[CP\\_SWS\\_ChrgM\\_00119\]](#page-40-1)

[\[CP\\_SWS\\_ChrgM\\_00119\]](#page-40-1)

[\[CP\\_SWS\\_ChrgM\\_00116\]](#page-38-3)

4

<span id="page-12-7"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[CP\\_SWS\\_ChrgM\\_00116\]](#page-38-3) [\[CP\\_SWS\\_ChrgM\\_00117\]](#page-39-1)

<span id="page-12-8"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_ChrgM\\_00119\]](#page-40-1) [\[CP\\_SWS\\_ChrgM\\_00122\]](#page-42-0)

**Requirement Description Satisfied by**

messages.

functions.

<span id="page-12-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-5"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

they require

<span id="page-12-11"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-6"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-12-13"></span>**[SRS\_BSW\_00384]** The Basic Software Module

The ChrgM shall provide an error handling mechanism for V2G

The ChrgM shall provide callback

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

<span id="page-12-4"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[CP\\_SWS\\_ChrgM\\_00114\]](#page-36-7)

**Table 6.1: RequirementsTracing**

13 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

configuration structure as single

<span id="page-12-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[CP\\_SWS\\_ChrgM\\_00113\]](#page-36-6)

parameters for validity

development errors.

<span id="page-12-0"></span>**[CP\_RS\_ChrgM\_-**

<span id="page-12-12"></span>**[CP\_RS\_ChrgM\_-**

**00011]**

**00012]**

<span id="page-13-0"></span>**7 Functional specification**

configured as per the HomePlugPHY standard.

with [\[9,](#page-7-11) ISO 15118-3] for data link connection.

*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

The high-level architecture is given in the Figure 1.1

<span id="page-13-2"></span>**7.2 Charging Manager General Requirements**

<span id="page-13-1"></span>**7.1 Charging Manager (ChrgM) Overview**

software scheduler [\[7,](#page-7-9) RTE] and the [\[8,](#page-7-10) Ecu State Manager].

The Charging Manager (ChrgM) module enables the charging process between the supply equipment (EVSE) and the vehicle (EV), the charging process is based upon the standard [\[2,](#page-7-4) ISO 15118-2], which supports both AC and DC charging with the option of 2 payment methods PnC (plug and charge) and EIM (external identification means). The communication between the EV (electric vehicle) and the EVSE (electric vehicle suppy equipment) is established using two modems on each side, these modems are

The ChrgM (charging module) is introduced in the AUTOSAR layered architecture as a communication module in the service layer and it controls the charging process using different sets of messages. It provides interfaces to communicate with the upper layer, and the lower layers such as the socket adaptor [\[3,](#page-7-5) Socket Adaptor] and the [\[4,](#page-7-6) PDU Router]. The ChrgM also communicates with the ethernet state manager [\[5,](#page-7-7) Ethernet State Manager], the basic software mode manager [\[6,](#page-7-8) BSW Mode Manager], the basic

The process of charging begins when the vehicle plugs itself in the supply equipment, the EVCC (electric vehicle communication controllers) senses a voltage at the CP line, an application software SwC needs to poll this CP line, once a voltage is sensed, the SwC will inform the ChrgM via the API [ChrgM\\_CpLineStatus](#page-41-2). This marks the beginning of the charging process. For different states of the CP line, refer to ISO15118–1.

The EVCC then establishes a data link connection with the SECC, once the data link is established it informs the ChrgM. The charging interface used in the European Union is the CCS-Type2. The exchange of messages between the vehicle and the supply equipment will take place over the PP and CP lines of the CCS-Type2 connector, and it is called Pilot Line Communication (PLC), the EVCC and the SECC must comply

<span id="page-13-3"></span>**[CP\_SWS\_ChrgM\_00001]**{DRAFT} dThe ChrgM shall provide service interfaces to the upper layer, through which the request and response messages shall be exchanged.c

<span id="page-13-4"></span>**[CP\_SWS\_ChrgM\_00002]**{DRAFT} dThe ChrgM shall be able to create the V2G message from the dataPtr it receives in the request message from the upper layer.c*[\(CP\\_-](#page-11-1)*

14 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-14-1"></span>**[CP\_SWS\_ChrgM\_00003]**{DRAFT} dThe ChrgM shall implement EXI encoding and

<span id="page-14-3"></span>**[CP\_SWS\_ChrgM\_00004]**{DRAFT} dThe ChrgM shall implement the V2GTP as per [\[2,](#page-7-4) ISO 15118-2]. The V2GTP is the standard communication protocol between

<span id="page-14-4"></span>**[CP\_SWS\_ChrgM\_00005]**{DRAFT} dThe ChrgM shall provide the following timers with

<span id="page-14-10"></span>• V2G\_EVCC\_CommunicationSetup\_Timer : Communication Setup Timer in the

<span id="page-14-12"></span>• V2G\_EVCC\_CommunicationSetup\_Timeout : Timeout for the Communication

<span id="page-14-7"></span>• V2G\_EVCC\_CableCheck\_Timer : Cable Check Timer in the EVCC

<span id="page-14-8"></span>• V2G\_EVCC\_PreCharge\_Timer : PreCharge Timer in the EVCC

<span id="page-14-9"></span>• V2G\_EVCC\_Ongoing\_Timer : Ongoing Timer in the EVCC

• V2G\_EVCC\_Precharge\_Timeout : Timeout for the PreCharge Timer

• V2G\_EVCC\_Ongoing\_Timeout : Timeout for Ongoing Timer in the EVCC

<span id="page-14-6"></span>• ChrgMV2G\_EVCC\_Msg\_Timer : Timer for message request-response pair.

Note: Positive response codes start with 'OK', Negative response codes with 'FAILED'.

<span id="page-14-2"></span>**[CP\_SWS\_ChrgM\_00006]**{DRAFT} dThe ChrgM shall encode the V2G message into the EXI format, upon successful EXI encoding, the ChrgM shall then pack this EXI stream into the V2GTP format as mentioned in [\[2,](#page-7-4) ISO15118-2].c*[\(CP\\_RS\\_ChrgM\\_-](#page-11-3)*

<span id="page-14-5"></span>**[CP\_SWS\_ChrgM\_00007]**{DRAFT} dIf there is an error during the EXI encoding operation, then the ChrgM shall inform the upper layer with an error message and shall stop the charging process and go to the state [ChrgM\\_Init](#page-40-2).c*[\(CP\\_RS\\_ChrgM\\_00011\)](#page-12-0)*

15 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• ChrgMV2G\_EVCC\_Msg\_Timeout : Timeout for the Message Time. This is the

• V2G\_EVCC\_CableCheck\_Timeout : Timeout for the CableCheck Timer

decoding as per [\[2,](#page-7-4) ISO 15118-2].c*[\(CP\\_RS\\_ChrgM\\_00005\)](#page-11-2)*

the EV and the EVSE.c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

their respecitve timeouts as per [\[2,](#page-7-4) ISO 15118-2]:

timee between a request-response pair.

<span id="page-14-11"></span>• ChrgM\_SDPTimer : Timer for SDP message.

<span id="page-14-0"></span>**7.2.1 Transmission of Charging Control Messages**

• ChrgM\_SDPTimerTimeout : Timeout for SDP message.

EVCC

Setup Timer

c*[\(CP\\_RS\\_ChrgM\\_00010\)](#page-11-4)*

*[00008,](#page-11-3) [CP\\_RS\\_ChrgM\\_00005\)](#page-11-2)*

<span id="page-15-1"></span>**[CP\_SWS\_ChrgM\_00008]**{DRAFT} dThe ChrgM shall send the V2GTPPDU to the lower layer by calling PduR\_<User:Up>Transmit. The ChrgM shall also start the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6) when it sends the 'Request' message.c*[\(CP\\_-](#page-11-3)*

<span id="page-15-5"></span>**[CP\_SWS\_ChrgM\_00009]**{DRAFT} dIf there is an error during the V2GTP formatting process, then the ChrgM shall inform the upper layer with an error message and shall stop the V2G session, and go to the state [ChrgM\\_Init](#page-40-2).c*[\(CP\\_RS\\_ChrgM\\_00011\)](#page-12-0)*

<span id="page-15-2"></span>**[CP\_SWS\_ChrgM\_00010]**{DRAFT} dUpon reception of message from the lower layer, the ChrgM shall perform header checks in accordance with the V2GTP as mentioned

<span id="page-15-3"></span>**[CP\_SWS\_ChrgM\_00011]**{DRAFT} dIf the header checks are successful and the response code starts with 'OK', and all timeouts are respected, then the ChrgM shall:

<span id="page-15-4"></span>**[CP\_SWS\_ChrgM\_00012]**{DRAFT} dIf timeouts are respected and the header checks

• Send the complete message (header + payload) to the upper layer,

*[RS\\_ChrgM\\_00008\)](#page-11-3)*

<span id="page-15-0"></span>**7.2.2 Reception of Charging Control Messages**

in [\[2,](#page-7-4) ISO15118-2].c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

• Decode received EXI encoded message,

• wait for the next message to be triggered

• Inform the upper layer with an error message,

• stop the charging process an go to state [Init](#page-17-2),

• Reset the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-14-7),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-14-8),

• close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

16 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-14-9),

• Delete the SECC IP address and Port Number

are unsuccessful then the ChrgM shall:

• Discard the received PDU,

c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

• Reset the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6),

<span id="page-16-0"></span>**[CP\_SWS\_ChrgM\_00013]**{DRAFT} dIf the header checks are successful, all timeouts

are respected, and response code starts with 'FAILED' then the ChrgM shall:

• Discard the received PDU,

c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

c*[\(CP\\_RS\\_ChrgM\\_00008\)](#page-11-3)*

• Discard the received PDU,

• Inform the upper layer with an error message,

• stop the charging process and go to state [Init](#page-17-2),

• Reset the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-14-7),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-14-8),

• close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

<span id="page-16-1"></span>**[CP\_SWS\_ChrgM\_00014]**{DRAFT} dIf any timer exceeds its respective timeout, then:

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-14-9),

• Delete the SECC IP address and Port Number

• Inform the upper layer with an error message,

• stop the charging process and go to state [Init](#page-17-2),

• Reset the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6),

• Reset the timer [V2G\\_EVCC\\_CableCheck\\_Timer](#page-14-7),

• Reset the timer [V2G\\_EVCC\\_PreCharge\\_Timer](#page-14-8),

• close the TCP-TLS connection by calling SoAd\_CloseSoCon,

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

17 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• Reset the timer [V2G\\_EVCC\\_Ongoing\\_Timer](#page-14-9),

• Delete the SECC IP address and Port Number

<span id="page-17-0"></span>**7.3 ChrgM Connection Setup**

**Figure 7.1: ChrgMStateMachine**

<span id="page-17-1"></span>**[CP\_SWS\_ChrgM\_00015]**{DRAFT} dThe ChrgM controls the state machine as given

<span id="page-17-4"></span>• Discovering SECC : ChrgM establishing UDP connection and discovering the

18 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-17-3"></span>• Assigning IP address : Initiates the process of assigning IP address..

<span id="page-17-5"></span>• Establishing TCP-TLS : ChrgM establishing TCP-TLS connection.

<span id="page-17-6"></span>• Establishing V2G Session : ChrgM establishing V2G session.

in Figure which shall contain the following states:

<span id="page-17-2"></span>• Init : Initialization of the ChrgM module.

SECC IP address and Port number.

<span id="page-18-6"></span>• V2G Session Ongoing : ChrgM in V2G session.

call to [ChrgM\\_Init](#page-40-2) is made.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

'ETHTRCV\_LINK\_STATE\_ACTIV', and

'TCPIP\_IPADDR\_STATE\_ASSIGNED',

*[\(CP\\_RS\\_ChrgM\\_00001,](#page-11-5) [CP\\_RS\\_ChrgM\\_00002\)](#page-11-6)*

each request message.c*[\(CP\\_RS\\_ChrgM\\_00002\)](#page-11-6)*

'TCPIP\_IPADDR\_STATE\_ASSIGNED', or

and the counter shall be incremented.c*[\(CP\\_RS\\_ChrgM\\_00002\)](#page-11-6)*

• SoAdSoConModeChg returns 'SOAD\_SOCON\_OFFLINE'

[Timer](#page-14-10).c*[\(CP\\_RS\\_ChrgM\\_00001\)](#page-11-5)*

[Address](#page-17-3), if:

[Address](#page-17-3), if:

<span id="page-18-7"></span>• V2G Session Paused : ChrgM pausing V2G session.

• [ChrgM\\_StartProcess](#page-41-3) is called with value 'TRUE',

c*[\(CP\\_RS\\_ChrgM\\_00001,](#page-11-5) [CP\\_RS\\_ChrgM\\_00002,](#page-11-6) [CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

<span id="page-18-0"></span>**[CP\_SWS\_ChrgM\_00017]**{DRAFT} dWhile the ChrgM is in the state [Init](#page-17-2), if:

<span id="page-18-5"></span>**[CP\_SWS\_ChrgM\_00016]**{DRAFT} dThe ChrgM shall move to the state [Init](#page-17-2) when a

• [ChrgM\\_DataLinkIndication](#page-42-3) is called with

then, the ChrgM shall move to the state [Assigning IP Address](#page-17-3) by calling SoAd\_- RequestIpAddrAssignment with parameters SoConId which the ChrgM shall get from [ChrgMSoAdSocketConnectionRef](#page-64-1), Type, LocalIpAddrPtr, Netmask and DefaultRouterPtr. The ChrgM shall start the timer [V2G\\_EVCC\\_CommunicationSetup\\_-](#page-14-10)

<span id="page-18-1"></span>**[CP\_SWS\_ChrgM\_00018]**{DRAFT} dWhile the ChrgM is in the state [Assigning IP](#page-17-3)

then, the ChrgM shall move to the state [Discovering SECC](#page-17-4) by calling SoAd\_- OpenSoCon to open a UDP socket and wait for the response toSoAdSoConModeChg. If SoAdSoConModeChg returns 'SOAD\_SOCON\_ONLINE', then the ChrgM shall send a SDP request message using the source port as V2G\_UDP\_SDP\_CLIENT and the destination port as V2G\_UDP\_SDP\_SERVER. The socket connection referenced by the parameter [ChrgMV2GUdpSdpClientRef](#page-60-1) shall be configured with the ports V2G\_UDP\_SDP\_CLIENT, V2G\_UDP\_SDP\_SERVER as per [\[2,](#page-7-4) ISO 15118-2].c

<span id="page-18-4"></span>**[CP\_SWS\_ChrgM\_00076]**{DRAFT} dThe ChrgM shall use a separate UDP packet for

<span id="page-18-3"></span>**[CP\_SWS\_ChrgM\_00019]**{DRAFT} dThe ChrgM shall wait for at least 250ms after sending each SDP request message, the timer [ChrgM\\_SDPTimer](#page-14-11) shall be implemented for this. After this timer expires, a new SDP request message shall be sent

<span id="page-18-2"></span>**[CP\_SWS\_ChrgM\_00020]**{DRAFT} dWhile the ChrgM is in the state [Assigning IP](#page-17-3)

• [ChrgM\\_V2GTpLocalIpAddrAssignmentChg](#page-46-2) does not return

19 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• [ChrgM\\_V2GTpLocalIpAddrAssignmentChg](#page-46-2) returns

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-14-10) exceeds the [V2G\\_EVCC\\_Commu-](#page-14-12)

• [ChrgM\\_DataLinkIndication](#page-42-3) states 'ETHTRCV\_LINK\_STATE\_INACTIV', or

then, the ChrgM shall stop the charging process and move to the state [Init](#page-17-2). The ChrgM shall also inform the upper layer with an error message.c*[\(CP\\_RS\\_ChrgM\\_-](#page-11-5)*

<span id="page-19-0"></span>**[CP\_SWS\_ChrgM\_00021]**{DRAFT} dWhile the ChrgM is in the state [Discovering](#page-17-4)

then, the ChrgM shall move to the state [Establishing TCP-TLS](#page-17-5) by calling SoAd\_- OpenSoCon to open a TCP socket and wait for the response to SoAdSoConModeChg. If, SoAdSoConModeChg returns 'SOAD\_SOCON\_ONLINE', then the ChrgM shall establish a TLS connection over this TCP socket and close the previous UDP connection by calling SoAd\_CloseSoCon.c*[\(CP\\_RS\\_ChrgM\\_00002,](#page-11-6) [CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

<span id="page-19-1"></span>**[CP\_SWS\_ChrgM\_00022]**{DRAFT} dWhile the ChrgM is in the state [Discovering](#page-17-4)

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-14-10) exceeds the [V2G\\_EVCC\\_Commu-](#page-14-12)

• [ChrgM\\_DataLinkIndication](#page-42-3) states 'ETHTRCV\_LINK\_STATE\_INACTIV', or

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

<span id="page-19-3"></span>**[CP\_SWS\_ChrgM\_00078]**{DRAFT} dThe ChrgM shall only support the message set EIM if TLS is not available. TLS comptibility can be checked in the SDP response

<span id="page-19-2"></span>**[CP\_SWS\_ChrgM\_00023]**{DRAFT} dWhile the ChrgM is in the state [Establishing](#page-17-5)

20 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• a valid SECC IP address and Port Number are not received, or

[nicationSetup\\_Timeout](#page-14-12), or

*[00001\)](#page-11-5)*

[SECC](#page-17-4), if:

[SECC](#page-17-4), if:

• SDP header checks fail, or

then, the ChrgM shall:

c*[\(CP\\_RS\\_ChrgM\\_00002\)](#page-11-6)*

[TCP-TLS](#page-17-5), if:

message.c*[\(CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

• TLS versions are not compatible, or

[nicationSetup\\_Timeout](#page-14-12), or

• [ChrgM\\_CpLineStatus](#page-41-2) states 'INACTIVE', or

• inform the upper layer with an error message

• close the UDP socket by calling SoAd\_CloseSoCon,

• stop the charging process by going to the state [Init](#page-17-2),

• [ChrgM\\_CpLineStatus](#page-41-2) states 'INACTIVE', or

• a valid SECC IP address and Port Number are received

• TCP-TLS connection was succesfully established,

• TCP-TLS connection could not be established, or

• [ChrgM\\_CpLineStatus](#page-41-2) states 'INACTIVE', or

• inform the upper layer with an error message

• close the TCP socket by calling SoAd\_CloseSoCon,

• stop the charging process by going to the state [Init](#page-17-2),

shall be notified with an error message.c*[\(CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

• close the TCP socket by calling SoAd\_CloseSoCon,

message is triggered.c*[\(CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

[nicationSetup\\_Timeout](#page-14-12), or

then, then the ChrgM shall:

c*[\(CP\\_RS\\_ChrgM\\_00003\)](#page-11-7)*

*[ChrgM\\_00007\)](#page-11-8)*

ChrgM shall:

[TCP-TLS](#page-17-5), if:

then, then the ChrgM shall trigger the message 'SupportedAppProtocolReq' to initiate the establishment of the V2G session and go to the state [Establishing V2G](#page-17-6) [Session](#page-17-6). The ChrgM shall start the timer [ChrgMV2G\\_EVCC\\_Msg\\_Timer](#page-14-6) when this

<span id="page-20-0"></span>**[CP\_SWS\_ChrgM\_00024]**{DRAFT} dWhile the ChrgM is in the state [Establishing](#page-17-5)

• [V2G\\_EVCC\\_CommunicationSetup\\_Timer](#page-14-10) exceeds the [V2G\\_EVCC\\_Commu-](#page-14-12)

• [ChrgM\\_DataLinkIndication](#page-42-3) states 'ETHTRCV\_LINK\_STATE\_INACTIV', or

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

<span id="page-20-1"></span>**[CP\_SWS\_ChrgM\_00079]**{DRAFT} dThe ChrgM shall ensure that if a previously established TLS session is switched off, then the charging process shall stop. The user

<span id="page-20-3"></span>**[CP\_SWS\_ChrgM\_00080]**{DRAFT} dDuring the TLS handhshake process, the received SECC certificate or certificate chain shall be verified by calling KeyM\_Veri-

<span id="page-20-4"></span>**[CP\_SWS\_ChrgM\_00081]**{DRAFT} dDuring the TLS handhshake a list of all sup-

<span id="page-20-5"></span>**[CP\_SWS\_ChrgM\_00082]**{DRAFT} dDuring the TLS handhshake, encryption and decryption mechanism shall be applied as mentioned in [\[2,](#page-7-4) ISO-15118-2].c*[\(CP\\_RS\\_-](#page-11-8)*

<span id="page-20-2"></span>**[CP\_SWS\_ChrgM\_00025]**{DRAFT} dWhile in the state [Establishing V2G Ses](#page-17-6)[sion](#page-17-6), if the response message 'SupportedAppProtocolRes' is returned with 'Ok', then the ChrgM shall trigger the next message 'SessionSetupReq' and shall wait for the response. If the response 'SupportedAppProtocolRes' is returned with 'FAILED' then the

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

21 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

fyCertificate as mentioned in [\[10,](#page-7-12) KeyManager].c*[\(CP\\_RS\\_ChrgM\\_00007\)](#page-11-8)*

ported V2G root certificates shall be sent to the SECC.c*[\(CP\\_RS\\_ChrgM\\_00007\)](#page-11-8)*

• stop the charging process by going to the state [Init](#page-17-2),

• close the TCP socket by calling SoAd\_CloseSoCon,

• stop the charging process by going to the state [Init](#page-17-2),

• inform the upper layer with an error message

<span id="page-21-0"></span>**7.4 ChrgM Charging Control Messages**

The message set for AC charging EiM is as follows:

<span id="page-21-2"></span>**[CP\_SWS\_ChrgM\_00026]**{DRAFT} dWhile in the state [Establishing V2G Ses](#page-17-6)[sion](#page-17-6), if the response message 'SessionSetupRes' is returned with 'Ok', then a call to the message 'ServiceDetailReq' shall take the ChrgM to the state [V2G Session On](#page-18-6)[going](#page-18-6). If the response 'SessionSetupRes' is returned with 'FAILED' then the ChrgM

• release the IP address by calling SoAd\_ReleaseIpAddrAssignment,

The ChrgM has two sets of messages to control AC and DC charging. It also offers two different sets of messages depending on whether EiM or PnC is selected as a payment

22 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

• inform the upper layer with an error message

c*[\(CP\\_RS\\_ChrgM\\_00004\)](#page-11-9)*

c*[\(CP\\_RS\\_ChrgM\\_00004\)](#page-11-9)*

<span id="page-21-1"></span>**7.4.1 General Control Messages**

shall:

method.

**Figure 7.2: AC EIM**

23 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

The message set for AC charging PnC is as follows:

**Figure 7.3: AC PNC** 24 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-24-0"></span>**[CP\_SWS\_ChrgM\_00027]**{DRAFT} dThrough the operation <xxx> of the service interface <yyy> or through the API XYZ, the message 'ServiceDiscoveryReq' shall be triggered while the ChrgM is in the state [V2G Session Ongoing](#page-18-6). Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1), [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-24-1"></span>**[CP\_SWS\_ChrgM\_00028]**{DRAFT} dUpon reception of the response message 'ServiceDiscoveryRes', the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-24-2"></span>**[CP\_SWS\_ChrgM\_00029]**{DRAFT} dOnce the message 'ServiceDiscoveryRes' has been processed succesfully, a call to the operation <xxx> of the service interface <yyy> or the API XYZ, shall trigger the message 'ServiceDetailReq'. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-24-3"></span>**[CP\_SWS\_ChrgM\_00030]**{DRAFT} dUpon reception of the response message 'ServiceDetailRes', the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-24-4"></span>**[CP\_SWS\_ChrgM\_00031]**{DRAFT} dThe message 'ServiceDetailReq' shall be triggered again if further ServiceDetailReq are necessary to retrieve the detailed infor-

Note: If the EVSE does not offer a list of services, then the message 'ServiceDetailReq'

<span id="page-24-5"></span>**[CP\_SWS\_ChrgM\_00032]**{DRAFT} dOnce the message 'ServiceDetailRes' or 'ServiceDiscoveryReq' has been processed succesfully, the a call to the operation <xxx> of the service interface <yyy> or the API XYZ, shall trigger the message 'PaymentServiceSelectionReq'. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the response message.c*[\(CP\\_-](#page-11-1)*

<span id="page-24-6"></span>**[CP\_SWS\_ChrgM\_00033]**{DRAFT} dUpon reception of the response message 'PaymentServiceSelectionRes', the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-24-7"></span>**[CP\_SWS\_ChrgM\_00034]**{DRAFT} dIf the the payment option is 'AC Charging PnC or DC Charging PnC' and there is no intention to use message sets 'CertificateInstallationReq' and 'CertificateUpdateReq', then the message 'PaymentDetailsReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2),

25 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

mation from the SECC.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

shall be skipped and the next message shall be triggered.

[\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5).

<span id="page-25-1"></span>**[CP\_SWS\_ChrgM\_00035]**{DRAFT} dUpon reception of the response message 'PaymentDetailRes', the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-25-2"></span>**[CP\_SWS\_ChrgM\_00036]**{DRAFT} dUpon succesfully processing the response message 'PaymentServiceSelectionRes', the message 'CertificateInstallationReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ, if the response message 'ServiceDetailRes' indicated that Certificate Installation is available and if the message set 'Certificate Installation' is to be used. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-25-0"></span>**[CP\_SWS\_ChrgM\_00086]**{DRAFT} dThe ChrgM shall digitally sign all fields of the EXI encoded message 'CertificateInstallationReq' using the signature from the OEM provi-

<span id="page-25-3"></span>**[CP\_SWS\_ChrgM\_00037]**{DRAFT} dUpon reception of the message 'CertificateInstalltionRes' the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). Then the message 'Payment-

<span id="page-25-7"></span>**[CP\_SWS\_ChrgM\_00090]**{DRAFT} dThe ChrgM shall decrypt the field ContractSignatureEncryptedPrivateKey in the response message 'CertificateInstallationRes' by call-

<span id="page-25-4"></span>**[CP\_SWS\_ChrgM\_00038]**{DRAFT} dUpon succesfully processing the response message 'PaymentServiceSelectionRes', the the message 'CertificateUpdateReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ, if the response message 'ServiceDetailRes' indicated that Certificate Update is available and if the message set 'Certificate Update' is to be used. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-25-6"></span>**[CP\_SWS\_ChrgM\_00085]**{DRAFT} dThe ChrgM shall digitally sign all fields of the EXI encoded message 'CertificateUpdateReq' using the signature from the contract certifi-

<span id="page-25-5"></span>**[CP\_SWS\_ChrgM\_00039]**{DRAFT} dUpon reception of the message 'CertificateUpdateRes' the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). Then the message 'Payment-

26 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

ing Csm\_Decrypt of the [\[11,](#page-7-13) CryptoServiceManager].c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

The ChrgM shall wait for the response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

sioning certificate.c*[\(CP\\_RS\\_ChrgM\\_00006\)](#page-11-10)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

DetailsReq' shall be triggered.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

cate.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

DetailsReq' shall then be triggered.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-26-0"></span>**[CP\_SWS\_ChrgM\_00089]**{DRAFT} dThe ChrgM decrypt the field ContractSignatureEncryptedPrivateKey in the response message 'CertificateUpdateRes' by calling

<span id="page-26-1"></span>**[CP\_SWS\_ChrgM\_00040]**{DRAFT} dAfter succesfully processing the message 'PaymentDetailRes', the message 'AuthorizationReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-26-7"></span>**[CP\_SWS\_ChrgM\_00084]**{DRAFT} dThe ChrgM shall digitally sign all fields of the EXI encoded message 'AuthorizationReq' by using Csm\_SignatureGenerate of the [\[11,](#page-7-13)

<span id="page-26-2"></span>**[CP\_SWS\_ChrgM\_00041]**{DRAFT} dUpon reception of the response message 'AuthorizationRes', the ChrgM shall proceed per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-26-3"></span>**[CP\_SWS\_ChrgM\_00042]**{DRAFT} dThe ChrgM shall trigger the timer [V2G\\_EVCC\\_-](#page-14-9) [Ongoing\\_Timer](#page-14-9) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'AuthorizationRes' message, and wait for parameter EVSEProcessing equal

<span id="page-26-4"></span>**[CP\_SWS\_ChrgM\_00043]**{DRAFT} dIf the parameter EVSEProcessing is set to Finished in the response message 'AuthorizationRes' and the response message was succesfully processed, then the message 'ChargeParameterDiscoveryReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5).

<span id="page-26-5"></span>**[CP\_SWS\_ChrgM\_00044]**{DRAFT} dIf the parameter EVSEProcessing is set to Finished in the response message 'AuthorizationRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1), then the message 'ChargeParameterDiscoveryReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5).

<span id="page-26-6"></span>**[CP\_SWS\_ChrgM\_00045]**{DRAFT} dIf the parameter EVSEProcessing is set to Ongoing in the response message 'AuthorizationRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1), then the request message 'AuthorizationReq' shall be trig-

27 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

The ChrgM shall wait for the response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

The ChrgM shall wait for the response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

Csm\_Decrypt of the [\[11,](#page-7-13) CryptoServiceManager].c*[\(CP\\_RS\\_ChrgM\\_00006\)](#page-11-10)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

to Finished.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

CryptoServiceManager].c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

gered again. The consecutive 'AuthorizationReq' messages shall be sent without a

<span id="page-27-2"></span>**[CP\_SWS\_ChrgM\_00046]**{DRAFT} dUpon reception of the message 'ChargeParameterDiscoveryRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4),

<span id="page-27-1"></span>**[CP\_SWS\_ChrgM\_00091]**{DRAFT} dThe ChrgM shall verify the digital signature in the message 'ChargeParameterDiscoveryRes' using Csm\_SignatureVerify of the [\[11,](#page-7-13)

<span id="page-27-3"></span>**[CP\_SWS\_ChrgM\_00047]**{DRAFT} dThe ChrgM shall trigger the timer [V2G\\_EVCC\\_-](#page-14-9) [Ongoing\\_Timer](#page-14-9) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'ChargeParameterDiscoveryRes' message, and wait for parameter EVSE-

<span id="page-27-4"></span>**[CP\_SWS\_ChrgM\_00048]**{DRAFT} dIf the parameter EVSEProcessing is set to Ongoing in the response message 'ChargeParameterDiscoveryRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1), then the request message 'ChargeParameterDiscoveryReq' shall be triggered again.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-27-5"></span>**[CP\_SWS\_ChrgM\_00049]**{DRAFT} dIf the parameter EVSEProcessing is set to Finished in the response message 'ChargeParameterDiscoveryRes', and the response message was succesfully processed as per the requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1), then the request message 'PowerDeliveryReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the response message.c*[\(CP\\_-](#page-11-1)*

<span id="page-27-6"></span>**[CP\_SWS\_ChrgM\_00050]**{DRAFT} dUpon reception of the message 'PowerDeliveryRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the response message is succesfully processed, then the message 'ChargeStatusReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5).

28 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

The ChrgM shall wait for the response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

[\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1).c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

Signature, Id and GenChallenge.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

CryptoServiceManager].c*[\(CP\\_RS\\_ChrgM\\_00007\)](#page-11-8)*

Processing equal to Finished.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

Note: Till here message sequence is same for AC and DC.

<span id="page-27-0"></span>**7.4.1.1 Control Messages for AC Charging**

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-28-0"></span>**[CP\_SWS\_ChrgM\_00051]**{DRAFT} dUpon reception of the message 'ChargeStatusRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the the response message is succesfully processed, then message 'MeteringReceiptReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ, given that that parameter ReceiptRequired was set to TRUE in the response message 'ChargeStatusRes', if the parameter ReceiptRequired was set to FALSE, then the

<span id="page-28-1"></span>**[CP\_SWS\_ChrgM\_00052]**{DRAFT} dUpon reception of the message 'MeteringReceiptRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). The message 'ChargeStatusReq' shall be triggered again. The ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the response message.c*[\(CP\\_-](#page-11-1)*

<span id="page-28-2"></span>**[CP\_SWS\_ChrgM\_00053]**{DRAFT} dAfter succesfully processing the response message 'ChargeStatusRes', the message 'PowerDeliveryReq' shall be triggered with the parameter ChargeProgress set to STOP, if the charging process is to be STOPPED.c

<span id="page-28-3"></span>**[CP\_SWS\_ChrgM\_00054]**{DRAFT} dIf the message 'PowerDeliveryReq' was triggered with parameter ChargeProgress set to STOP, then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the response message. Upon reception and succesful processing of the response 'PowerDeliveryRes' message as per [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1), then request message 'SesssionStopReq' shall be trige-

<span id="page-28-4"></span>**[CP\_SWS\_ChrgM\_00055]**{DRAFT} dAfter succesfully processing the response message 'ChargeStatusRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegoti-

<span id="page-28-5"></span>**[CP\_SWS\_ChrgM\_00056]**{DRAFT} dAfter succesfully processing the response message 'MeteringReceiptRes', the charge profile can be reneogtiated by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegoti-

<span id="page-28-6"></span>**[CP\_SWS\_ChrgM\_00057]**{DRAFT} dAfter succesfully processing the response message 'ChargeStatusRes', if the parameter EVSENotification in EVSEStatus was set

29 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

gred to stop the AC charging process.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

Note: The following requirements are for EV initiated renegotiation.

Note: The following requirements are for EVSE initiated renegotiation.

message 'ChargeStatusReq' shall be sent again.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

ate.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

ate.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

to Renegotiate, the renegotiatiation of the charge profile shall happen by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegotiate within the number of seconds provided in NotificationMaxDelay.c*[\(CP\\_RS\\_ChrgM\\_-](#page-11-1)*

30 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

*[00009\)](#page-11-1)*

<span id="page-29-0"></span>**7.4.1.2 Control Messages for DC Charging**

The message set for DC charging EiM is as follows:

**Figure 7.4: DC EIM**

31 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

The message set for DC charging PnC is as follows:

**Figure 7.5: DC PNC**

32 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-32-0"></span>**[CP\_SWS\_ChrgM\_00058]**{DRAFT} dAfter succesfully processing the response message 'ChargeParameterDiscoveryRes', the message 'CableCheckReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5).

<span id="page-32-1"></span>**[CP\_SWS\_ChrgM\_00059]**{DRAFT} dUpon reception of the message 'CableCheckRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the response message is succesfully processed, and if it contains the parameter EVSEProcessing set to Ongoing, then the message 'CableCheckReq' shall be sent again.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-32-2"></span>**[CP\_SWS\_ChrgM\_00060]**{DRAFT} dThe ChrgM shall trigger the timer [V2G\\_EVCC\\_-](#page-14-9) [Ongoing\\_Timer](#page-14-9) if the paramater EVSEProcessing is set to Ongoing upon reception of the first 'CableCheckRes' message, and wait for parameter EVSEProcessing equal

<span id="page-32-3"></span>**[CP\_SWS\_ChrgM\_00061]**{DRAFT} dThe ChrgM shall trigger the timer [V2G\\_EVCC\\_-](#page-14-7) [CableCheck\\_Timer](#page-14-7) when sending the first request message 'CableCheckReq'.c

<span id="page-32-4"></span>**[CP\_SWS\_ChrgM\_00062]**{DRAFT} dUpon reception of the message 'CableCheckRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the response message is succesfully processed, and if it contains the parameter EVSEProcessing set to Finished, then the message 'PreChargeReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-32-5"></span>**[CP\_SWS\_ChrgM\_00063]**{DRAFT} dUpon reception of the message 'PreChargeRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed and the response contains the paramater EVSEPresentVoltage which does not fulfill the threshold requirement of the EV, then the message 'PreChargeReq' shall be sent again.c*[\(CP\\_-](#page-11-1)*

<span id="page-32-6"></span>**[CP\_SWS\_ChrgM\_00064]**{DRAFT} dThe ChrgM shall trigger the timer [V2G\\_EVCC\\_-](#page-14-8) [PreCharge\\_Timer](#page-14-8) when sending the request message 'PreChargeReq' for the first time. The ChrgM shall only process the response message if the response indicates that EVSE output voltage has been adjusted to EV RESS voltage, else the ChrgM shall

33 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

discard the response and stop the V2G session.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

The ChrgM shall wait for the response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

to Finished.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-33-0"></span>**[CP\_SWS\_ChrgM\_00065]**{DRAFT} dUpon reception of the message 'PreChargeRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed and the response contains the paramater EVSEPresentVoltage which fulfills the threshold requirement of the EV, then the message 'PowerDeliveyReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-33-1"></span>**[CP\_SWS\_ChrgM\_00066]**{DRAFT} dUpon reception of the message 'PowerDeliveryRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed then the message 'CurrentDemandReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-33-2"></span>**[CP\_SWS\_ChrgM\_00067]**{DRAFT} dUpon reception of the message 'CurrentDemandRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed and the response contains the parameter MeteringReceipt set to TRUE, then the message 'MeteringReceiptReq' shall be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ. Then the ChrgM shall proceed as per requirements [\[CP\\_SWS\\_ChrgM\\_00006\]](#page-14-2), [\[CP\\_SWS\\_ChrgM\\_00007\]](#page-14-5), [\[CP\\_SWS\\_ChrgM\\_00008\]](#page-15-1) to [\[CP\\_SWS\\_ChrgM\\_00009\]](#page-15-5). The ChrgM shall wait for the

<span id="page-33-5"></span>**[CP\_SWS\_ChrgM\_00087]**{DRAFT} dThe ChrgM shall digitally sign all fields of the EXI encoded message 'MeteringReceiptReq' by using Csm\_SignatureGenerate of

<span id="page-33-3"></span>**[CP\_SWS\_ChrgM\_00068]**{DRAFT} dUpon reception of the message 'CurrentDemandRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed and the response contains the parameter MeteringReceipt set to FALSE and if the charging process is to be continued, then the message 'CurrentDemandReq'

<span id="page-33-4"></span>**[CP\_SWS\_ChrgM\_00069]**{DRAFT} dUpon reception of the message 'MeteringReceiptRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully

34 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

response message.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

shall be triggered again.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

the [\[11,](#page-7-13) CryptoServiceManager].c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

processed if the charging process is to be continued, then the message 'CurrentDe-

<span id="page-34-0"></span>**[CP\_SWS\_ChrgM\_00070]**{DRAFT} dUpon reception of the message 'MeteringReceiptRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed if the charging process is to be stopped, then the message 'PowerDeliveryReq' with the parameter ChargeProgress set to STOP shall be triggered.c*[\(CP\\_-](#page-11-1)*

<span id="page-34-1"></span>**[CP\_SWS\_ChrgM\_00071]**{DRAFT} dUpon reception of the message 'CurrentDemandRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed if the charging process is to be stopped, then the message 'PowerDeliveryReq' with the parameter ChargeProgress set to STOP shall be triggered.c

<span id="page-34-2"></span>**[CP\_SWS\_ChrgM\_00072]**{DRAFT} dUpon reception of the message 'PowerDeliveryRes' to the previous 'PowerDeliveryReq' with ChargeProgress set to STOP, the message 'WeldingDetectionReq' shal be triggered through the operation <xxx> of the service interface <yyy> or the API XYZ if welding detection is to be performed, else the

<span id="page-34-4"></span>**[CP\_SWS\_ChrgM\_00077]**{DRAFT} dUpon reception of the message 'WeldingDetectionRes', the ChrgM shall proceed as per requirements mentioned [\[CP\\_SWS\\_ChrgM\\_00010\]](#page-15-2), [\[CP\\_SWS\\_ChrgM\\_00011\]](#page-15-3), [\[CP\\_SWS\\_ChrgM\\_00012\]](#page-15-4), [\[CP\\_SWS\\_ChrgM\\_00013\]](#page-16-0), [\[CP\\_SWS\\_ChrgM\\_00014\]](#page-16-1). If the message is succesfully processed, then the message 'SessionStopReq' shall be triggered.c*[\(CP\\_RS\\_ChrgM\\_-](#page-11-1)*

<span id="page-34-3"></span>**[CP\_SWS\_ChrgM\_00073]**{DRAFT} dIf the message 'SessionSetupReq' is triggered with parameter ChargingSession set to PAUSE, then ChrgM shall move to the state [V2G Session Paused](#page-18-7), stop the V2G session and terminate the transport layer, unassign the IP, delete the SECC Port Number and IP address. The ChrgM shall be able to resume a 'PAUSED' session, by going to the state [Assigning IP Address](#page-17-3) by

35 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

message 'SessionStopReq' shall be triggered.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

calling 'SessionSetupReq', the following shall take place:

• Assign the IP address again

• Establish V2G session again

The following need to be provided:

• Establish TCP-TLS session again

• Perform SDP again

mandReq' shall be triggered again.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[RS\\_ChrgM\\_00009\)](#page-11-1)*

*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

*[00009\)](#page-11-1)*

• SessionID which was communicated in the header of the SessionSetupRes message in the previous V2G Communication Session (for all request messages

• DepartureTime in ChargeParameterDiscoveryReq reduced by the elapsed time

• Parameter EAmount in ChargeParameterDiscoveryReq reduced by the energy

Note: An EVCC can resume a charging session by sending a SesstionSetupReq with a message header including the SessionID value from the previously paused V2G Communication Session. Note: The following requirements are for renegotiation during

<span id="page-35-1"></span>**[CP\_SWS\_ChrgM\_00074]**{DRAFT} dAfter succesfully processing the response message 'CurrentDemandRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegoti-

<span id="page-35-2"></span>**[CP\_SWS\_ChrgM\_00075]**{DRAFT} dAfter succesfully processing the response message 'MeteringReceiptRes', the charge profile can be renegotiated by sending the request message 'PowerDeliveryReq' with parameter ChargeProgess set to Renegoti-

Section "Error Handling" of the document [\[12\]](#page-7-14) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

36 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

starting from SessionSetupReq).

that was already charged

c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

ate.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

ate.c*[\(CP\\_RS\\_ChrgM\\_00009\)](#page-11-1)*

<span id="page-35-0"></span>**7.5 Error Classification**

the respective subsections below.

BSW modules.

DC charging phase.

• SelectedPaymentOption (PaymentServiceSelectionReq)

• RequestedEnergyTransferMode (ChargeParameterDiscoveryReq)

<span id="page-36-6"></span>**[CP\_SWS\_ChrgM\_00113]**{DRAFT} **Definiton of development errors in module**

<span id="page-36-7"></span>**[CP\_SWS\_ChrgM\_00114]**{DRAFT} **Definiton of runtime errors in module ChrgM** d

37 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

*Type of error Related error code Error value* No buffer space available CHRGM\_E\_NOBUFS 0x07

*Type of error Related error code Error value* API service called before initializing the module CHRGM\_E\_UNINIT 0x01 API service called with NULL pointer CHRGM\_E\_PARAM\_POINTER 0x02 Invalid argument CHRGM\_E\_INV\_ARG 0x03 Invalid configuration set selection CHRGM\_E\_INIT\_FAILED 0x06

c*[\(SRS\\_BSW\\_00337,](#page-12-1) [SRS\\_BSW\\_00323,](#page-12-2) [SRS\\_BSW\\_00350\)](#page-12-3)*

<span id="page-36-0"></span>**7.5.1 Development Errors**

<span id="page-36-1"></span>**7.5.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00452\)](#page-12-4)*

<span id="page-36-2"></span>**7.5.3 Transient Faults**

<span id="page-36-3"></span>**7.5.4 Production Errors**

<span id="page-36-4"></span>**7.5.5 Extended Production Errors**

The module does not report any security events.

No extended production errors.

<span id="page-36-5"></span>**7.6 Security Events**

No production errors.

No transient errors.

**ChrgM** d

<span id="page-37-0"></span>**8 API specification**

<span id="page-37-1"></span>**8.1 Imported types**

**ChrgM** d

TcpIp

c*[\(SRS\\_BSW\\_00301\)](#page-12-5)*

ComStack\_Types

Note: Chapters 8 and 9 are available at the following link:

*Module Header File Imported Type* BswM BswM.h BswM\_ModeType

In this chapter all types included from the following files are listed.

BswM.h BswM\_UserType ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_KeyM\_Type.h KeyM\_CertificateIdType

SoAd.h SoAd\_SoConModeType

TcpIp.h TcpIp\_IpAddrAssignmentType TcpIp.h TcpIp\_IpAddrStateType TcpIp.h TcpIp\_LocalAddrIdType TcpIp.h TcpIp\_ReturnType

38 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_SockAddrType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType KeyM KeyM.h KeyM\_CertDataType

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-37-2"></span>**[CP\_SWS\_ChrgM\_00115]**{DRAFT} **Definition of imported datatypes of module**

<span id="page-38-0"></span>**8.2 Type definitions**

<span id="page-38-1"></span>**8.2.1 ChrgM\_ConfigType**

*Kind* Structure

*Available via* ChrgM.h

*Kind* Type *Derived from* string

**Type** d

*Range*

*Name* ChrgM\_ConfigType (draft)

c*[\(SRS\\_BSW\\_00438,](#page-12-6) [SRS\\_BSW\\_00305\)](#page-12-7)*

*Name* ChrgM\_ErrorHandlerType (draft)

V2G\_EVCC\_ CommunicationSetup

V2G\_EVCC\_CableCheck

V2G\_EVCC\_Ongoing

V2G\_EVCC\_Precharge

CHRGM\_PaymentSelection

CHRGM\_ServiceSelection

CHRGM\_NoChargeService

CHRGM\_Certificate

CHRGM\_NoCertificate

Timeout

Timeout

Timeout

Timeout

Invalid

Invalid

Selected

Revoked

Available

<span id="page-38-2"></span>**8.2.2 ChrgM\_ErrorHandlerType**

<span id="page-38-5"></span>**Tags:** atp.Status=draft

<span id="page-38-3"></span>**[CP\_SWS\_ChrgM\_00116]**{DRAFT} **Definition of datatype ChrgM\_ConfigType** d

<span id="page-38-4"></span>**[CP\_SWS\_ChrgM\_00118]**{DRAFT} **Definition of datatype ChrgM\_ErrorHandler**

V2G\_EVCC\_MsgTimeout – –

FAILED – – CHRGM\_SequenceError – – CHRGM\_SignatureError – – CHRGM\_UnknownSession – – CHRGM\_InvalidServiceID – –

CHRGM\_CertificateExpired – –

5

39 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-38-6"></span>– –

– –

– –

– –

– –

– –

– –

– –

– –

*Description* This is the type of the data structure containing the initialization data for COM.

4

CHRGM\_CertChainError – – CHRGM\_ContractCancelled – – CHRGM\_ChallengeInvalid – –

CHRGM\_ContactorError – –

<span id="page-39-1"></span>**[CP\_SWS\_ChrgM\_00117]**{DRAFT} **Definition of datatype ChrgM\_ResponseCode**

Ok – – OK\_SuccessfulNegotiation – –

Ok\_NewSessionEstablished – – Ok\_OldSessionJoined – – Ok\_CertificateExpiresSoon – – FAILED – – FAILED\_SequenceError – – FAILED\_ServiceIDInvalid – – FAILED\_UnknownSession – –

FAILED\_CertificateExpired – –

FAILED\_SignatureError – – 5

40 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

– –

– –

– –

– –

– –

– –

<span id="page-39-2"></span>– –

– –

– –

CHRGM\_CertificateNot AllowedAtThisEVSE

CHRGM\_WrongEnergy TransferMode

CHRGM\_WrongCharge

CHRGM\_ChargingProfile

CHRGM\_TariffSelection

**Tags:** atp.Status=draft

CHRGM\_PowerDeliveryNot

Parameter

Invalid

Invalid

Applied

<span id="page-39-0"></span>**8.2.3 ChrgM\_ResponseCodeType**

*Name* ChrgM\_ResponseCodeType (draft)

OK\_SuccessfulNegotiation WithMinorDeviation

FAILED\_ServiceSelection

FAILED\_PaymentSelection

Invalid

Invalid

*Description* Base Type.

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00305\)](#page-12-7)*

*Kind* Type *Derived from* string

**Type** d

*Range*

4

FAILED\_CertChainError – – FAILED\_ChallengeInvalid – – FAILED\_ContractCanceled – –

FAILED\_ContactorError – –

FAILED\_CertificateRevoked – – Failed\_NoNegotiation – –

<span id="page-40-1"></span>**[CP\_SWS\_ChrgM\_00119]**{DRAFT} **Definition of API function ChrgM\_Init** d

<span id="page-40-2"></span>[const ChrgM\\_ConfigType\\*](#page-38-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration parameter set, used e.g., for post build parameters

5

41 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

– –

– –

– –

– –

– –

– –

– –

– –

– –

FAILED\_NoCertificate

FAILED\_WrongCharge

FAILED\_TariffSelection

FAILED\_ChargingProfile

FAILED\_MeteringSignature

FAILED\_NoChargeService

FAILED\_WrongEnergy TransferMode

FAILED\_CertificateNot AllowedAtThisEVSE

**Tags:** atp.Status=draft

FAILED\_PowerDeliveryNot

Available

Parameter

Applied

Invalid

Invalid

NotValid

Selected

*Description* Base type for element ResponseCode.

*Available via* ChrgM.h

<span id="page-40-0"></span>**8.3 Function definitions**

*Service Name* ChrgM\_Init (draft) *Syntax* void ChrgM\_Init (

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

c*[\(SRS\\_BSW\\_00305\)](#page-12-7)*

4

c*[\(SRS\\_BSW\\_00310,](#page-12-8) [SRS\\_BSW\\_00101,](#page-12-9) [SRS\\_BSW\\_00358,](#page-12-10) [SRS\\_BSW\\_00414\)](#page-12-11)*

*Parameters (in)* Process It is a boolean value to start the Charge Process.

<span id="page-41-0"></span>**[CP\_SWS\_ChrgM\_00123]**{DRAFT} **Definition of API function ChrgM\_StartPro-**

*Description* This API gets called by the upper layer to start the Charging Process, if the boolean parameter

<span id="page-41-1"></span>**[CP\_SWS\_ChrgM\_00139]**{DRAFT} **Definition of API function ChrgM\_CpLineSta-**

*Parameters (in)* CpLineStatus This it the status of the CP line, refer to document ISO-115118-1 for details.

42 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

is set to TRUE then the ChrgM will initiate the process of IP address assignment else not.

*Description* This service initializes the ChrgM module

*Service Name* ChrgM\_StartProcess (draft) *Syntax* void ChrgM\_StartProcess (

)

*Service Name* ChrgM\_CpLineStatus (draft) *Syntax* void ChrgM\_CpLineStatus (

)

*Available via* ChrgM.h

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**tus** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**cess** d

**Tags:** atp.Status=draft

<span id="page-41-3"></span>boolean Process

**Tags:** atp.Status=draft

<span id="page-41-2"></span>char CpLineStatus

*Description* Upper layer calls this API to inform ChrgM about CP line status.

**Tags:** atp.Status=draft

<span id="page-42-0"></span>**[CP\_SWS\_ChrgM\_00122]**{DRAFT} **Definition of API function ChrgM\_DataLinkIn-**

EthTrcv\_LinkStateType TransceiverLinkState

Interface

*Description* This API is called by the EthSM to inform the ChrgM about the state of the data link connection.

<span id="page-42-1"></span>**[CP\_SWS\_ChrgM\_00138]**{DRAFT} **Definition of API function ChrgM\_ErrorIndica-**

<span id="page-42-2"></span>**[CP\_SWS\_ChrgM\_00146]**{DRAFT} **Definition of API function ChrgM\_MainFunc-**

5

43 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[ChrgM\\_ErrorHandlerType](#page-38-6) ErrorHandler

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

TransceiverLinkState Actual transceiver link state of the specific network handle

**dication** d

*Parameters (in)*

*Service Name* ChrgM\_DataLinkIndication (draft)

)

*Service Name* ChrgM\_ErrorIndication (draft)

)

*Syntax* void ChrgM\_ErrorIndication (

*Description* ChrgM informs upper layer about errors.

*Service Name* ChrgM\_MainFunction\_Rx (draft) *Syntax* void ChrgM\_MainFunction\_Rx ( void )

*Service ID [hex]* 0x2

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

**tion\_Rx** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ChrgM\_Externals.h

**tion** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void ChrgM\_DataLinkIndication (

<span id="page-42-3"></span>uint8 CtrlIdx,

**Tags:** atp.Status=draft

*Parameters (in)* ErrorHandler Defines the type of error

**Tags:** atp.Status=draft

4

*Description* @WIKI! This function performs the processing of the AUTOSAR ChrgM module's receive

<span id="page-43-1"></span>**[CP\_SWS\_ChrgM\_00145]**{DRAFT} **Definition of scheduled function ChrgM\_Main**

*Description* This function performs the processing of the AUTOSAR ChrgM module's transmit processing.

<span id="page-43-0"></span>**[CP\_SWS\_ChrgM\_00136]**{DRAFT} **Definition of API function ChrgM\_PaymentSer-**

*Parameters (in)* ResponseCode ResponseCode indicating the acknowledgment status of any of

44 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

the V2G messages received by the SECC.

[ChrgM\\_ResponseCodeType](#page-39-2) ResponseCode

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

processing. @NOWIKI! **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Service Name* ChrgM\_PaymentServiceSelectionIndication (draft)

)

*Syntax* void ChrgM\_PaymentServiceSelectionIndication (

*Description* ChrgM informs upper layer about Payment method offered by SECC.

**Tags:** atp.Status=draft

*Service ID [hex]* 0x24

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* SchM\_ChrgM.h

*Service Name* ChrgM\_MainFunction\_Tx (draft) *Syntax* void ChrgM\_MainFunction\_Tx ( void )

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Service ID [hex]* 0x23

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

**viceSelectionIndication** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ChrgM\_Externals.h

*Available via* ChrgM\_SchM.h

**Function\_Tx** d

<span id="page-44-0"></span>**[CP\_SWS\_ChrgM\_00135]**{DRAFT} **Definition of API function ChrgM\_Session**

*Parameters (in)* ResponseCode ResponseCode indicating the acknowledgment status of any of

<span id="page-44-1"></span>**[CP\_SWS\_ChrgM\_00137]**{DRAFT} **Definition of API function ChrgM\_SessionStop**

*Parameters (in)* ResponseCode ResponseCode indicating the acknowledgment status of any of

*Description* ChrgM informs the upper layer about status of V2G session. Refer to type definition Response

45 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

[ChrgM\\_ResponseCodeType](#page-39-2) ResponseCode

the V2G messages received by the SECC.

the V2G messages received by the SECC.

[ChrgM\\_ResponseCodeType](#page-39-2) ResponseCode

*Description* ChrgM informs upper layer about V2G session setup information.

**Tags:** atp.Status=draft

*Service Name* ChrgM\_SessionStopIndication (draft)

)

*Syntax* void ChrgM\_SessionStopIndication (

Code for all possibilities. **Tags:** atp.Status=draft

**SetupIndication** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ChrgM\_Externals.h

**Indication** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ChrgM\_Externals.h

*Service Name* ChrgM\_SessionSetupIndication (draft)

)

*Syntax* void ChrgM\_SessionSetupIndication (

<span id="page-45-1"></span>**[CP\_SWS\_ChrgM\_00131]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

46 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

**CopyRxData** d

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

**CopyTxData** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ChrgM\_V2GTpCopyRxData (draft)

)

*Syntax* BufReq\_ReturnType ChrgM\_V2GTpCopyRxData ( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

**Tags:** atp.Status=draft

*Syntax* BufReq\_ReturnType ChrgM\_V2GTpCopyTxData ( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

*Service Name* ChrgM\_V2GTpCopyTxData (draft)

)

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

<span id="page-45-0"></span>**[CP\_SWS\_ChrgM\_00125]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-46-1"></span>**[CP\_SWS\_ChrgM\_00140]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

<span id="page-46-2"></span>5

47 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

*Service Name* ChrgM\_V2GTpLocalIpAddrAssignmentChg (draft) *Syntax* void ChrgM\_V2GTpLocalIpAddrAssignmentChg (

)

*Parameters (inout)* None

*Available via* ChrgM.h

<span id="page-46-0"></span>**8.4 Callback notifications**

**LocalIpAddrAssignmentChg** d

*Service ID [hex]* 0x18

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

State state of IP address assignment

<span id="page-47-1"></span>**[CP\_SWS\_ChrgM\_00133]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

*Description* The SoAd calls this API to inform the ChrgM about the status of the IP address.

**Tags:** atp.Status=draft

PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

received in case of segmentation.

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

**Tags:** atp.Status=draft

*Service Name* ChrgM\_V2GTpSoConModeChg (draft) *Syntax* void ChrgM\_V2GTpSoConModeChg (

)

c*[\(CP\\_RS\\_ChrgM\\_00012,](#page-12-12) [SRS\\_BSW\\_00310\)](#page-12-8)*

*Service Name* ChrgM\_V2GTpRxIndication (draft) *Syntax* void ChrgM\_V2GTpRxIndication (

)

*Parameters (in)*

**RxIndication** d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

**SoConModeChg** d

*Service ID [hex]* 0x21

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ChrgM\_SoAd.h

controller 0).

IpAddrId IP address Identifier, representing an IP address specified in the

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called by the lower layer after an I-PDU has been received or after the final I-PDU has been

<span id="page-47-0"></span>**[CP\_SWS\_ChrgM\_00141]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

5

48 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

TcpIp module configuraiton (e.g. static IPv4 address on EthIf

4

Mode new socket connection mode

*Description* The SoAd calls this API to inform the ChrgM about the status of the socket connection. Note:

<span id="page-48-0"></span>**[CP\_SWS\_ChrgM\_00128]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

49 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

CP-SWS-SocketAdaptor shall be configured.

**Tags:** atp.Status=draft

*Syntax* BufReq\_ReturnType ChrgM\_V2GTpStartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

PduIdType id,

Length equal to 0. **Tags:** atp.Status=draft

c*[\(CP\\_RS\\_ChrgM\\_00012,](#page-12-12) [SRS\\_BSW\\_00310\)](#page-12-8)*

*Service Name* ChrgM\_V2GTpStartOfReception (draft)

)

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM\_SoAd.h

**StartOfReception** d

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* ChrgM.h

c*[\(SRS\\_BSW\\_00310\)](#page-12-8)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

mode change.

SoConId socket connection index specifying the socket connection with the

The parameter SoAdSocketSoConModeChgNotifUpperLayerRef of SoAdSocketConnection Group in container SoAdSocketConnectionGroup (see ECUC\_SoAd\_00161) of the

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

function shall only be used by other BSW modules that does not have a specific mode request

decrypted plaintext in the memory location pointed

the memory location pointed by the result pointer.

<span id="page-49-3"></span>**[CP\_SWS\_ChrgM\_00143]**{DRAFT} **Definition of callback function ChrgM\_V2GTp**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer calls this API of the ChrgM to inform the ChrgM about the status of the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-49-4"></span>**[CP\_SWS\_ChrgM\_00147]**{DRAFT} **Definition of mandatory interfaces in module**

interface.

by the result pointer.

BswM\_RequestMode BswM.h Generic function call to request modes. This

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in

5

50 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**TxConfirmation** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ChrgM.h

<span id="page-49-0"></span>**8.5 Scheduled functions**

<span id="page-49-1"></span>**8.6 Expected interfaces**

<span id="page-49-2"></span>**8.6.1 Mandatory Interfaces**

**ChrgM** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ChrgM\_V2GTpTxConfirmation (draft) *Syntax* void ChrgM\_V2GTpTxConfirmation ( PduIdType id,

> transmitted PDU. **Tags:** atp.Status=draft

*API Function Header File Description*

c*[\(CP\\_RS\\_ChrgM\\_00012,](#page-12-12) [SRS\\_BSW\\_00310\)](#page-12-8)*

)

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

calculation and stores the signature in the memory

been configured then this callout shall be called.

management module to temporarily store the

previously provided with KeyM\_SetCertificate() against already stored and provided certificates

socket connection is possible for a dedicated remote address. It includes that the socket connection is bound to a socket, a physical address is available for the requested remote address and if a security association is configured that a secured connection

which shall be used for the socket connection

specified by SoConId is initiated.

location pointed by the result pointer.

is generated with the given data.

stored with other certificate IDs.

4

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

KeyM\_GetCertificate KeyM.h This function provides the DER encoded certificate

KeyM\_SetCertificate KeyM.h This function provides the certificate data to the key

SoAd\_CloseSoCon SoAd.h This service closes the socket connection specified

SoAd\_IsConnectionReady SoAd.h API allows to check if a communication over this

SoAd\_OpenSoCon SoAd.h This service opens the socket connection specified

SoAd\_RequestIpAddrAssignment SoAd.h By this API service the local IP address assignment

<span id="page-50-2"></span>**[CP\_SWS\_ChrgM\_00148]**{DRAFT} **Definition of optional interfaces in module**

51 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

KeyM\_VerifyCertificate KeyM.h This function verifies a certificate that was

PduR\_ChrgMTransmit PduR\_ChrgM.h Requests transmission of a PDU.

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

c*[\(SRS\\_BSW\\_00384\)](#page-12-13)*

c*[\(SRS\\_BSW\\_00384\)](#page-12-13)*

Not applicable.

<span id="page-50-1"></span>**8.6.3 Configurable Interfaces**

**ChrgM** d

<span id="page-50-0"></span>**8.6.2 Optional Interfaces**

data

certificate.

by SoConId.

by SoConId.

is already established.

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

*API Function Header File Description*

52 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-51-0"></span>**8.7 Service Interfaces**

No content

EthTrcvGetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«module» EthIf

TcpIp\_RequestIpAddrAssignment(Std\_ReturnType, TcpIp\_LocalAddrIdType, TcpIp\_IpAddrAssignmentType, const TcpIp\_SockAddrType\*, uint8, const TcpIp\_SockAddrType\*)

<span id="page-52-0"></span>**9 Sequence diagrams**

ChrgM\_DataLinkIndication(uint8, EthTrcv\_LinkStateType)

<span id="page-52-2"></span>**9.2 Start IP Address Assignment**

SoAd\_RequestIpAddrAssignment(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_IpAddrAssignmentType, const TcpIp\_SockAddrType\*, uint8, const TcpIp\_SockAddrType\*)

«module» EthSM

EthIf\_TransceiverGetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

**Figure 9.1: Data Link Indication**

«module» SoAd

**Figure 9.2: IP Address Assignment**

53 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-52-1"></span>**9.1 Data Link Indication**

«module» ChrgM

«module» ChrgM

AUTOSAR CP R23-11

«module» EthTrcv

> «module» TcpIp

«module» SoAd

<span id="page-53-0"></span>**9.3 SECC Discovery Process**

ChrgM\_V2GTpRxIndication (PduIdType, Std\_ReturnType)

PduR\_ChrgMTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

ChrgM

«module» PduR

ChrgM\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

SoAd\_CloseSoCon(Std\_ReturnType, SoAd\_SoConIdType, boolean)

ChrgM\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

**Figure 9.3: SECC Discovery**

54 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

«module» Grid

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_SoAdIfRxIndication (PduIdType, const PduInfoType\*) AUTOSAR CP R23-11

SoAd\_MainFunction()

sent SDP request via ethernet stack()

«module» SoAd

<span id="page-54-0"></span>**9.4 Transmission**

ChrgM\_V2GTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

Copy data()

(PduIdType, Std\_ReturnType)

ChrgM

«module» PduR

ChrgM\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

SoAd\_OpenSoCon(Std\_ReturnType, SoAd\_SoConIdType)

PduR\_ChrgMTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

ChrgM\_V2GTpTxConfirmation Std\_ReturnType)

«module» Grid

PduR\_SoAdTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

PduR\_SoAdTpTxConfirmation(PduIdType,

**Figure 9.4: Transmission**

55 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

SoAd\_TpTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R23-11

SoAd\_MainFunction()

Sent ChrgM message via ethernet stack()

«module» SoAd

<span id="page-55-0"></span>**9.5 Reception**

Copy data()

PduLengthType\*\*)

ChrgM\_V2GTpRxIndication(PduIdType, Std\_ReturnType)

ChrgM\_V2GTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*\*)

ChrgM\_V2GTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

ChrgM

«module» PduR

ChrgM\_V2GTpSoConModeChg(SoAd\_SoConIdType, SoAd\_SoConModeType)

**Figure 9.5: Reception**

56 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

SoAd\_CloseSoCon(Std\_ReturnType, SoAd\_SoConIdType, boolean)

«module» Grid

PduR\_SoAdTpStartOfReception (BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*\*)

PduR\_SoAdTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_SoAdTpCopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, const RetryInfoType\*, PduLengthType\*\*)

AUTOSAR CP R23-11

Message from Grid()

<span id="page-56-0"></span>**10 Configuration specification**

<span id="page-56-1"></span>**10.1 How to read this chapter**

ChrgM.

SWS\_BSWGeneral.

<span id="page-56-3"></span>**10.2.1 ChrgM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-56-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-56-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

intend to leave Chapter [10.1](#page-56-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-64-0) specifies published information of the module ChrgM.

<span id="page-56-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the Charging Manager module.

[ChrgMTimer](#page-59-1) 0..\* Configuration of ChrgM Timers.

[ChrgMGeneral](#page-57-1) 1 General configuration of the Charging Manager module.

[ChrgMService](#page-63-1) 1 Configuration paramters to configure the ChrgMService

[ChrgMV2GTP](#page-60-2) 0..1 Configuration of the Vehicle to Grid Transport Protocol

57 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

<span id="page-56-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_ChrgM\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** ChrgM

**Post-Build Variant Support** false

ChrgMTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ChrgMV2GTP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-57-1"></span>**Figure 10.1: Top level configuration structure of ChrgM**

+container

+container

ChrgMService: EcucParamConfContainerDef +container

ChrgMGeneral: EcucParamConfContainerDef

ChrgM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+module

<span id="page-57-0"></span>**10.2.2 ChrgMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**SWS Item [ECUC\_ChrgM\_00009]**

**SWS Item [ECUC\_ChrgM\_00029] Parameter Name** ChrgMDevErrorDetect **Parent Container** [ChrgMGeneral](#page-57-1)

**Type** EcucBooleanParamDef

**Description** General configuration of the Charging Manager module. **Tags:** atp.Status=draft

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

• true: detection and notification is enabled. • false: detection and notification is disabled.

5

58 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Container Name** ChrgMGeneral **Parent Container** [ChrgM](#page-56-4)

AUTOSARParameterDefinition: EcucDefinitionCollection

(from ECUCParameterDefinitions)

4

**Description** This parameter defines the cycle time in seconds of the periodic calling of ChrgM main

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

59 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ChrgMGeneral](#page-57-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_ChrgM\_00030] Parameter Name** ChrgMVersionInfoApi **Parent Container** [ChrgMGeneral](#page-57-1)

**Type** EcucBooleanParamDef

**Description** Enables and disables the version info API.

**Tags:** atp.Status=draft

**SWS Item [ECUC\_ChrgM\_00031] Parameter Name** ChrgMMainFunctionCycleTime

function.

**Tags:** atp.Status=draft

**Value Configuration Class**

ChrgMDevErrorDetect: EcucBooleanParamDef defaultValue = false

ChrgMGeneral: EcucParamConfContainerDef

<span id="page-59-0"></span>**10.2.3 ChrgMTimer**

**Configuration Parameters**

**SWS Item [ECUC\_ChrgM\_00033]**

**SWS Item [ECUC\_ChrgM\_00013] Parameter Name** ChrgMV2gEvccMsgTimeout

**Type** EcucFloatParamDef **Range** [-INF .. INF]

> ChrgMTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Configuration of ChrgM Timers.

<span id="page-59-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name** ChrgMTimer **Parent Container** [ChrgM](#page-56-4)

**Parent Container** [ChrgMTimer](#page-59-1)

**Scope / Dependency** scope: ECU

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Default value** –

**No Included Containers**

ChrgMVersionInfoApi: EcucBooleanParamDef defaultValue = false ChrgMMainFunctionCycleTime: EcucFloatParamDef

> min = 0 max = INF

ChrgMV2gEvccMsgTimeout: EcucFloatParamDef

+parameter

**Figure 10.2: General Configuration parameters of ChrgM**

**Description** This parameter define the maximum time that is allowed between a request and its corresponding response message.

+parameter

**Figure 10.3: ChrgM Timers**

60 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

+parameter

+parameter

<span id="page-60-0"></span>**10.2.4 ChrgMV2GTP**

**SWS Item [ECUC\_ChrgM\_00010]**

**SWS Item [ECUC\_ChrgM\_00026] Parameter Name** ChrgMV2GSrcTcpDataRef

**Parent Container** [ChrgMV2GTP](#page-60-2)

**Description** Configuration of the Vehicle to Grid Transport Protocol **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** Reference to SoAdSocketConnectionGroup

**Description** Reference to SoAdSocketConnectionGroup to access the local IP address and TCP

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to SoAdSocketConnectionGroup to access the local IP address and Udp

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

61 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Tags:** atp.Status=draft

**Type** Reference to SoAdSocketConnectionGroup

<span id="page-60-2"></span>port for building the endpoint option to send V2G messages.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-60-1"></span>port for building the endpoint option for SECC discovery process.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name** ChrgMV2GTP **Parent Container** [ChrgM](#page-56-4)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ChrgMV2GTP](#page-60-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ChrgM\_00034] Parameter Name** ChrgMV2GUdpSdpClientRef

**Configuration Parameters**

Pdus that are exchanged between ChrgM and the PduR.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_ChrgM\_00035] Container Name** ChrgMV2GTPPdu **Parent Container** [ChrgMV2GTP](#page-60-2)

**SWS Item [ECUC\_ChrgM\_00027] Parameter Name** ChgMV2GTPPduPayloadType

**Parent Container** [ChrgMV2GTPPdu](#page-61-0)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_ChrgM\_00028]**

**Parent Container** [ChrgMV2GTPPdu](#page-61-0)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_ChrgM\_00023] Parameter Name** ChrgMV2GTPPduHandleId

**Parent Container** [ChrgMV2GTPPdu](#page-61-0)

**Parameter Name** ChgMV2GTPPduProtocolVersion

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Scope / Dependency** scope: local

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

[ChrgMV2GTPPdu](#page-61-0) 0..1 Contains the configuration parameters of the ChrgM module's

**Description** Contains the configuration parameters of the ChrgM module's Pdus that are exchanged

**Description** This parameter contains the information about how to decode the payload following the

between ChrgM and the PduR.

**Link time** –

**Post-build time** –

**Description** This parameter specifies the protocol version of the V2GTP message that is

5

62 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

transmitted in the Pdu. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

V2GTP header. **Tags:** atp.Status=draft

<span id="page-61-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE

4 **Description** PDU identifier assigned by ChrgM module. The parameter is required by the API calls

respectively confirm transmissions of I-PDUs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Link time** –

**Post-build time** –

63 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Post-Build Variant Value** false

**SWS Item [ECUC\_ChrgM\_00024] Parameter Name** ChrgMV2GTPPduRef **Parent Container** [ChrgMV2GTPPdu](#page-61-0)

**Type** Reference to Pdu

COM-Stack.

**Tags:** atp.Status=draft

ChrgM\_V2GTpRxIndication, ChrgM\_V2GTpCopyRxData, ChrgM\_V2GTpStartOf Reception to receive I-PDUs from the PduR. For Tx-I-PDUs this handle Id is used for the APIs calls ChrgM\_V2GTpTxConfirmation, ChrgM\_V2GTpCopyTxData to transmit

+destination

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

ChrgMV2GTP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ChrgMV2GTPPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-63-0"></span>**10.2.5 ChrgMService**

**Configuration Parameters**

**SWS Item [ECUC\_ChrgM\_00032]**

**Container Name** ChrgMService **Parent Container** [ChrgM](#page-56-4)

+subContainer

ChrgMV2GTPPduHandleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 symbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

ChrgMV2GSrcTcpDataRef: EcucReferenceDef

ChrgMV2GUdpSdpClientRef: EcucReferenceDef

ChrgMV2GTPPduRef: EcucReferenceDef

ChgMV2GTPPduPayloadType: EcucIntegerParamDef

ChgMV2GTPPduProtocolVersion: EcucIntegerParamDef

<span id="page-63-1"></span>**Figure 10.4: Configuration of V2G protocol**

64 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

min = 0 max = 65535

+parameter

+parameter

**Description** Configuration paramters to configure the ChrgMService **Tags:** atp.Status=draft

+reference

+parameter

min = 0 max = 255

min = 0 max = 65535 AUTOSAR CP R23-11

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

(from SoAd)

**SWS Item [ECUC\_ChrgM\_00025]**

**Parent Container** [ChrgMService](#page-63-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

ChrgMService:

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-64-0"></span>**10.3 Published Information**

**Parameter Name** ChrgMSoAdSocketConnectionRef

M and SoAd.

**Type** Symbolic name reference to SoAdSocketConnection

EcucParamConfContainerDef ChrgMSoAdSocketConnectionRef:

**Tags:** atp.Status=draft

**Description** Reference to SoAdSocketConnection, which specifies the socket connection of the

**Link time** –

**Post-build time** –

lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X All Variants

EcucReferenceDef

+reference +destination

requiresSymbolicNameValue = true

**Figure 10.5: Configuration of ChrgM services**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

65 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

socket connection group. The ChrgM receives the SoConId for API calls between Chrg

<span id="page-64-1"></span>AUTOSAR CP R23-11

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from SoAd)

<span id="page-65-0"></span>**A Not applicable requirements**

66 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

No content

<span id="page-66-0"></span>**B History of Specification Items**

<span id="page-66-2"></span>**B.1.1 Added Specification Items in R23-11**

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-13-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-13-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-14-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-14-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-14-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-14-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-14-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-15-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-15-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-15-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-15-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-15-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-16-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-16-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-17-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-1)

[00001\]](#page-13-3)

[00002\]](#page-13-4)

[00003\]](#page-14-1)

[00004\]](#page-14-3)

[00005\]](#page-14-4)

[00006\]](#page-14-2)

[00007\]](#page-14-5)

[00008\]](#page-15-1)

[00009\]](#page-15-5)

[00010\]](#page-15-2)

[00011\]](#page-15-3)

[00012\]](#page-15-4)

[00013\]](#page-16-0)

[00014\]](#page-16-1)

[00015\]](#page-17-1)

[00016\]](#page-18-5)

[00017\]](#page-18-0)

[00018\]](#page-18-1)

**according to AUTOSAR Release R23-11**

<span id="page-66-1"></span>**B.1 Constraint and Specification Item History of this document**

5

67 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

4

5

68 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-19-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-19-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-19-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-21-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-24-7)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-1)

[00019\]](#page-18-3)

[00020\]](#page-18-2)

[00021\]](#page-19-0)

[00022\]](#page-19-1)

[00023\]](#page-19-2)

[00024\]](#page-20-0)

[00025\]](#page-20-2)

[00026\]](#page-21-2)

[00027\]](#page-24-0)

[00028\]](#page-24-1)

[00029\]](#page-24-2)

[00030\]](#page-24-3)

[00031\]](#page-24-4)

[00032\]](#page-24-5)

[00033\]](#page-24-6)

[00034\]](#page-24-7)

[00035\]](#page-25-1)

[00036\]](#page-25-2)

[00037\]](#page-25-3)

[00038\]](#page-25-4)

[00039\]](#page-25-5)

[00040\]](#page-26-1)

4

5

69 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-28-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-4)

[00041\]](#page-26-2)

[00042\]](#page-26-3)

[00043\]](#page-26-4)

[00044\]](#page-26-5)

[00045\]](#page-26-6)

[00046\]](#page-27-2)

[00047\]](#page-27-3)

[00048\]](#page-27-4)

[00049\]](#page-27-5)

[00050\]](#page-27-6)

[00051\]](#page-28-0)

[00052\]](#page-28-1)

[00053\]](#page-28-2)

[00054\]](#page-28-3)

[00055\]](#page-28-4)

[00056\]](#page-28-5)

[00057\]](#page-28-6)

[00058\]](#page-32-0)

[00059\]](#page-32-1)

[00060\]](#page-32-2)

[00061\]](#page-32-3)

[00062\]](#page-32-4)

4

5

70 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-32-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-34-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-34-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-34-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-34-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-35-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-35-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-18-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-34-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-19-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-20-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-7)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-6)

[00063\]](#page-32-5)

[00064\]](#page-32-6)

[00065\]](#page-33-0)

[00066\]](#page-33-1)

[00067\]](#page-33-2)

[00068\]](#page-33-3)

[00069\]](#page-33-4)

[00070\]](#page-34-0)

[00071\]](#page-34-1)

[00072\]](#page-34-2)

[00073\]](#page-34-3)

[00074\]](#page-35-1)

[00075\]](#page-35-2)

[00076\]](#page-18-4)

[00077\]](#page-34-4)

[00078\]](#page-19-3)

[00079\]](#page-20-1)

[00080\]](#page-20-3)

[00081\]](#page-20-4)

[00082\]](#page-20-5)

[00084\]](#page-26-7)

[00085\]](#page-25-6)

4

Definiton of development errors in module ChrgM

Definition of imported datatypes of module ChrgM

Definition of datatype ChrgM\_ResponseCodeType

Definition of API function ChrgM\_DataLinkIndication

Definition of callback function ChrgM\_V2GTpCopyTxData

Definition of callback function ChrgM\_V2GTpCopyRxData

Definition of callback function ChrgM\_V2GTpRxIndication

Definition of API function ChrgM\_SessionSetupIndication

Definition of API function ChrgM\_SessionStopIndication

Definition of API function ChrgM\_ErrorIndication

5

71 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

Definition of API function ChrgM\_PaymentServiceSelectionIndication

Definition of callback function ChrgM\_V2GTpStartOfReception

Definition of API function ChrgM\_StartProcess

Definition of datatype ChrgM\_ErrorHandlerType

Definiton of runtime errors in module ChrgM

Definition of datatype ChrgM\_ConfigType

Definition of API function ChrgM\_Init

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-33-5)

[\[CP\\_SWS\\_ChrgM\\_-](#page-26-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-25-7)

[\[CP\\_SWS\\_ChrgM\\_-](#page-27-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-36-6)

[\[CP\\_SWS\\_ChrgM\\_-](#page-36-7)

[\[CP\\_SWS\\_ChrgM\\_-](#page-37-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-38-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-39-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-38-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-40-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-42-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-41-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-45-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-48-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-45-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-47-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-44-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-43-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-44-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-42-1)

[00086\]](#page-25-0)

[00087\]](#page-33-5)

[00089\]](#page-26-0)

[00090\]](#page-25-7)

[00091\]](#page-27-1)

[00113\]](#page-36-6)

[00114\]](#page-36-7)

[00115\]](#page-37-2)

[00116\]](#page-38-3)

[00117\]](#page-39-1)

[00118\]](#page-38-4)

[00119\]](#page-40-1)

[00122\]](#page-42-0)

[00123\]](#page-41-0)

[00125\]](#page-45-0)

[00128\]](#page-48-0)

[00131\]](#page-45-1)

[00133\]](#page-47-1)

[00135\]](#page-44-0)

[00136\]](#page-43-0)

[00137\]](#page-44-1)

[00138\]](#page-42-1)

4

Definition of callback function ChrgM\_V2GTpLocalIpAddrAssignmentChg

Definition of callback function ChrgM\_V2GTpSoConModeChg

Definition of callback function ChrgM\_V2GTpTxConfirmation

Definition of scheduled function ChrgM\_MainFunction\_Tx

Definition of API function ChrgM\_MainFunction\_Rx

Definition of mandatory interfaces in module ChrgM

Definition of optional interfaces in module ChrgM

**Table B.1: Added Specification Items in R23-11**

72 of 72 Document ID 1095: AUTOSAR\_CP\_SWS\_ChargingManager

Definition of API function ChrgM\_CpLineStatus

**Number Heading**

[\[CP\\_SWS\\_ChrgM\\_-](#page-41-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-46-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-47-0)

[\[CP\\_SWS\\_ChrgM\\_-](#page-49-3)

[\[CP\\_SWS\\_ChrgM\\_-](#page-43-1)

[\[CP\\_SWS\\_ChrgM\\_-](#page-42-2)

[\[CP\\_SWS\\_ChrgM\\_-](#page-49-4)

[\[CP\\_SWS\\_ChrgM\\_-](#page-50-2)

<span id="page-71-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-71-1"></span>**B.1.3 Deleted Specification Items in R23-11**

[00139\]](#page-41-1)

[00140\]](#page-46-1)

[00141\]](#page-47-0)

[00143\]](#page-49-3)

[00145\]](#page-43-1)

[00146\]](#page-42-2)

[00147\]](#page-49-4)

[00148\]](#page-50-2)

none

none