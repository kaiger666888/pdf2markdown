• Completion of IEEE1722 specified

communication stack for legacy communication (CAN and LIN)

• No content changes

• Initial release

tunneling process within the AUTOSAR

**Document Title** Specification of Chinese

**Document Change History**

1 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 991

Vehicle-2-X Network

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-19-0) 20

3 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 CnV2xNet\\_TxParamsType](#page-19-3) . . . . . . . . . . . . . . . . . . . . 20 [8.2.2 CnV2xNet\\_TxParamsPresenceType](#page-20-0) . . . . . . . . . . . . . . . 21 [8.2.3 CnV2xNet\\_RxParamsType](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.2.4 CnV2xNet\\_RxParamsPresenceType](#page-22-0) . . . . . . . . . . . . . . . 23 [8.2.5 CnV2x\\_Layer2IdType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.6 CnV2x\\_PPPPType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.7 CnV2x\\_NetworkProtocolType](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [8.2.8 CnV2x\\_TrafficPeriodType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25

[7.1 General Functionality](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Message Transmission](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Message Reception](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Layer-2 ID selection](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Error Classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 Runtime Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.3 Transient Faults](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.4 Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.5 Extended Production Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-11-1) . . . . . . . . . . . . . . . . . . . 12 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-11-2) . . . . . . . . . . . . . . . . . . . 12 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12 [5.4 AUTOSAR Linklayer Sdu Routing Module \(LSduR\)](#page-11-4) . . . . . . . . . . . . 12 [5.5 AUTOSAR Chinese Vehicle-2-X Message \(CnV2xMsg\)](#page-11-5) . . . . . . . . . . 12

[1.1 Architecture Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional Overview](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.2.9 CnV2x\\_CbrType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.10 CnV2x\\_MaxDataRateType](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [8.2.11 CnV2x\\_NetTxResultType](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [8.3 Function definition](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.1 CnV2xNet\\_Init](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.2 CnV2xNet\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.3.3 CnV2xNet\\_Transmit](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.4 CnV2xNet\\_PrepareAppLayerIdChange](#page-30-0) . . . . . . . . . . . . . 31 [8.3.5 CnV2xNet\\_CommitAppLayerIdChange](#page-31-0) . . . . . . . . . . . . . 32 [8.3.6 CnV2xNet\\_AbortAppLayerIdChange](#page-32-0) . . . . . . . . . . . . . . . 33 [8.4 Callback notifications](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.1 CnV2xNet\\_RxIndication](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.2 CnV2xNet\\_TxConfirmation](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [8.5 Scheduled functions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.1 CnV2xNetMainFunction](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.2 Optional interfaces](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37

[9 Sequence diagrams](#page-37-0) 38

[10 Configuration specification](#page-38-0) 39

[A Not applicable requirements](#page-48-0) 49

[B Change history of AUTOSAR traceable items](#page-49-0) 50

[lease R24-11](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [B.1.1 Added Specification Items in R24-11](#page-49-2) . . . . . . . . . . . . . . . 50 [B.1.2 Changed Specification Items in R24-11](#page-49-3) . . . . . . . . . . . . . 50 [B.1.3 Deleted Specification Items in R24-11](#page-50-0) . . . . . . . . . . . . . . 51 [B.1.4 Added Constraints in R24-11](#page-50-1) . . . . . . . . . . . . . . . . . . . 51 [B.1.5 Changed Constraints in R24-11](#page-50-2) . . . . . . . . . . . . . . . . . 51 [B.1.6 Deleted Constraints in R24-11](#page-50-3) . . . . . . . . . . . . . . . . . . 51

[lease R23-11](#page-50-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [B.2.1 Added Specification Items in R23-11](#page-50-5) . . . . . . . . . . . . . . . 51

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-49-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-50-4)

4 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

[9.1 RxIndication](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2 Transmission](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[10.1 Containers and configuration parameters](#page-38-1) . . . . . . . . . . . . . . . . . . 39 [10.1.1 Variant](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.2 CnV2xNet](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.3 CnV2xNetGeneral](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.4 CnV2xNetConfig](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.1.5 CnV2xNetRxPdu](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.1.6 CnV2xNetTxPdu](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Constraints](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[B.2.2 Changed Specification Items in R23-11](#page-51-0) . . . . . . . . . . . . . 52 [B.2.3 Deleted Specification Items in R23-11](#page-51-1) . . . . . . . . . . . . . . 52

5 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

6 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Known Limitations**

<span id="page-6-0"></span>**1 Introduction and functional overview**

assumed that the reader is familiar with these standards.

are explained in chapter [1.2](#page-7-0) and chapter [7](#page-13-0) of this document.

the AUTOSAR architecture.

<span id="page-6-1"></span>**1.1 Architecture Overview**

ware architecture is shown in below.

Basic Software module Chinese Vehicle-2-X Network (CnV2xNet).

This document specifies the functionality, APIs and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Network (CnV2xNet) together with the Chinese Vehicle-2- X Message (CnV2xMsg), Chinese Vehicle-2-X Management (CnV2xMgt), Chinese Vehicle-2-X Security (CnV2xSec), Linklayer Sdu Routing Module (LSduR) , and AUTOSAR BSW module Ethernet Interface (EthIf) forms the Chinese V2X stack within

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-9-2) [\[2\]](#page-9-3). It is

CnV2xNet module provides services to upper module CnV2xMsg to transmit or receive V2X messages (i.e. DSMP SDUs), and gets services from the EthIf module to realize the data exchanging with LTE-V2X hardware. It also responsible for source Layer-2 address and destination layer-2 address selection and maintain QoS related mapping relationships between upper layer and lower layer from protocol perspective, the details

Positioning of the CnV2xNet module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xNet scope**

7 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

The functionality of CnV2xNet module should comply with the standard of Chinese LTE-V2X based Network protocol [\[2\]](#page-9-3) and Technical Requirements of Vehicular Communication System based on LTE-V2X Direct Communication [\[1\]](#page-9-2). The module provides services to the upper CnV2xMsg module specified in [\[3\]](#page-9-4) for data transmission and reception. In order to communicate with LTE-V2X hardware to realize packet transport

From protocol perspective, CnV2xNet module includes DSMP sub-layer and Adaptation sub-layer. Adaptation sub-layer provides parameter adaptation function between LTE-V2X access layer and DSMP sub-layer. DSMP sub-layer is responsible for ex-

CnV2xNet module function also includes: mapping between application layer identifier and destination layer-2 ID, generation/change/maintenance of the source layer-2 ID, mapping between the unicast/multicast address and the layer-2 ID, mapping between the message priority and PPPP, indicating the service period to the lower layer, indicating the channel busy rate or maximum data rate to the upper layer, and so on.

8 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-7-0"></span>**1.2 Functional Overview**

services, it relies on the lower EthIf module [\[4\]](#page-9-5).

changing data with message layer and Adaptation layer.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

API Application programming Interface

C-V2X Cellular based Vehicle to Everything

DSMP Dedicated Short Message Protocol EcuM Electronic Control Unit Manager

PPPP ProSe Per-Packet Priority

CnV2xMsg Chinese Vehicle-2-X Message CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security DEM Diagnostic Event Manager DET Default Error Tracer

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

9 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Abbreviation / Acronym: Description:**

BSW Basic Software BSM Basic safety Message

IF Interface

<span id="page-9-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

<span id="page-9-5"></span>[4] Specification of Ethernet Interface

<span id="page-9-6"></span>[5] Specification of Default Error Tracer

<span id="page-9-7"></span>[6] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-9-4"></span>[3] Specification of Chinese Vehicle-2-X Message AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-8"></span>[7] Specification of Linklayer Sdu Routing Module

communication

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-2"></span>[1] GB/T: Technical requirements and test methods of vehicular communication system based on LTE-V2X direct communication (Draft Edition: 2022-04-01)

<span id="page-9-3"></span>[2] YD/T 3707-2020: Technical requirements of network layer of LTE-based vehicular

10 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

Wireless communication supports LTE-V2X only. Other cellular based wireless communication can be extended in future release of AUTOSAR standard. CnV2xNet module support non-IP (i.e. DSMP) transmission only and mainly focus on broadcast based packet transport services in R20-11. The V2X modules follow the guidance regarding the Day-1 V2X allocations defined in [\[1\]](#page-9-2) [\[2\]](#page-9-3), which are by NTCAS and CCSA respec-

11 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-10-1"></span>**4.1 Limitations**

tively.

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-11-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

<span id="page-11-3"></span>**5.3 AUTOSAR Ethernet Interface (EthIf)**

function of DET Module [\[5\]](#page-9-6).

[8.3.1](#page-27-1) in this document.

control flow.

ule for the data flow.

CnV2xMsg Module.

optional for the realization of CnV2xNet module and services.

This section describes the relations of CnV2xNet module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or

In development mode, CnV2xNet module reports errors through the Det\_ReportError

The EcuM [\[6\]](#page-9-7) initializes the CnV2xNet module by calling CnV2xNet\_Init specified in

The Ethernet Interface [\[4\]](#page-9-5) is the lower layer module of the CnV2xNet module for the

The Linklayer Sdu Routing Module [\[7\]](#page-9-8) is the lower layer module of the CnV2xNet mod-

CnV2xMsg is the upper layer module of CnV2xNet module. The callback services called by CnV2xNet module are declared and placed inside the CnV2xMsg module. These callbacks provide receive indication and transmit confirmation services for the

12 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-11-4"></span>**5.4 AUTOSAR Linklayer Sdu Routing Module (LSduR)**

<span id="page-11-5"></span>**5.5 AUTOSAR Chinese Vehicle-2-X Message (CnV2xMsg)**

[\[CP\\_SWS\\_CnV2xNet\\_00100\]](#page-13-3) [\[CP\\_SWS\\_CnV2xNet\\_00101\]](#page-13-4) [\[CP\\_SWS\\_CnV2xNet\\_00102\]](#page-13-5) [\[CP\\_SWS\\_CnV2xNet\\_00103\]](#page-13-6) [\[CP\\_SWS\\_CnV2xNet\\_00105\]](#page-13-7) [\[CP\\_SWS\\_CnV2xNet\\_00106\]](#page-14-0) [\[CP\\_SWS\\_CnV2xNet\\_00109\]](#page-14-1) [\[CP\\_SWS\\_CnV2xNet\\_00110\]](#page-14-2) [\[CP\\_SWS\\_CnV2xNet\\_00111\]](#page-14-3) [\[CP\\_SWS\\_CnV2xNet\\_00113\]](#page-15-1) [\[CP\\_SWS\\_CnV2xNet\\_00114\]](#page-15-2) [\[CP\\_SWS\\_CnV2xNet\\_00115\]](#page-15-3) [\[CP\\_SWS\\_CnV2xNet\\_00116\]](#page-15-4) [\[CP\\_SWS\\_CnV2xNet\\_01002\]](#page-19-4) [\[CP\\_SWS\\_CnV2xNet\\_01003\]](#page-20-1) [\[CP\\_SWS\\_CnV2xNet\\_01004\]](#page-21-1) [\[CP\\_SWS\\_CnV2xNet\\_01006\]](#page-22-2) [\[CP\\_SWS\\_CnV2xNet\\_01007\]](#page-23-2) [\[CP\\_SWS\\_CnV2xNet\\_01008\]](#page-23-3) [\[CP\\_SWS\\_CnV2xNet\\_01009\]](#page-24-1) [\[CP\\_SWS\\_CnV2xNet\\_01010\]](#page-25-2) [\[CP\\_SWS\\_CnV2xNet\\_01011\]](#page-25-3) [\[CP\\_SWS\\_CnV2xNet\\_01012\]](#page-26-1) [\[CP\\_SWS\\_CnV2xNet\\_02001\]](#page-27-2) [\[CP\\_SWS\\_CnV2xNet\\_02003\]](#page-28-1) [\[CP\\_SWS\\_CnV2xNet\\_02005\]](#page-29-1) [\[CP\\_SWS\\_CnV2xNet\\_02009\]](#page-30-1) [\[CP\\_SWS\\_CnV2xNet\\_02012\]](#page-31-1) [\[CP\\_SWS\\_CnV2xNet\\_02015\]](#page-32-1) [\[CP\\_SWS\\_CnV2xNet\\_02020\]](#page-35-2)

[\[CP\\_SWS\\_CnV2xNet\\_00119\]](#page-16-1) [\[CP\\_SWS\\_CnV2xNet\\_00120\]](#page-16-2) [\[CP\\_SWS\\_CnV2xNet\\_00121\]](#page-16-3)

[\[CP\\_SWS\\_CnV2xNet\\_00108\]](#page-14-4) [\[CP\\_SWS\\_CnV2xNet\\_00117\]](#page-15-5)

[\[CP\\_SWS\\_CnV2xNet\\_00118\]](#page-16-4)

[\[CP\\_SWS\\_CnV2xNet\\_00112\]](#page-14-5)

[\[CP\\_SWS\\_CnV2xNet\\_00122\]](#page-16-5) [\[CP\\_SWS\\_CnV2xNet\\_00123\]](#page-17-2) [\[CP\\_SWS\\_CnV2xNet\\_00124\]](#page-17-3) [\[CP\\_SWS\\_CnV2xNet\\_00125\]](#page-17-4)

[\[SWS\\_CnV2xNet\\_03001\]](#page-39-3)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-12-5"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-12-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-12-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-12-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-12-6"></span>**[CP\_SRS\_CnV2X\_-**

**00402]**

**00403]**

**00404]**

**00605]**

**00606]**

**00401]**

**Requirement Description Satisfied by**

The network layer of Chinese V2X communication shall support a CCSA compliant Network layer protocol of LTE-based vehicular communication

The network layer of Chinese V2X communication shall Select and maintain Source Layer-2 ID and Destination Layer-2 ID

The network layer of Chinese V2X communication shall provide the mapping between packet priority and

The network layer of Chinese V2X communication shall provide CBR or Max data rate to message Layer

The Chinese V2X communication shall randomize the identifiers related to BSM to in order to support privacy

The Chinese V2X communication shall change pseudonym certificates

**Table 6.1: Requirements Tracing**

13 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

in order to support privacy

pre-compile configuration

PPPP

<span id="page-12-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-13-0"></span>**7 Functional specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

unless specified otherwise in this document.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

and employ DSMP and Adaptation layer headers.c

requests from the CnV2xMsg module.c

with a DSMP header and Adaptation layer header as per [\[2\]](#page-9-3).c

dThe CnV2xNet module shall implement the network Layer protocols defined in [\[2\]](#page-9-3)

dThe network protocol shall meet the network layer related requirements defined in

dThe CnV2xNet Module shall encapsulate the payload from the CnV2xMsg module

dThe CnV2xNet module shall provide the API CnV2xNet\_Transmit () to enable transmit

dThe CnV2xNet module shall only support DSMP based service to CnV2xMsg Module,

14 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-13-1"></span>**7.1 General Functionality**

<span id="page-13-3"></span>**[CP\_SWS\_CnV2xNet\_00100]** *Status:* DRAFT

<span id="page-13-4"></span>**[CP\_SWS\_CnV2xNet\_00101]** *Status:* DRAFT

<span id="page-13-5"></span>**[CP\_SWS\_CnV2xNet\_00102]** *Status:* DRAFT

<span id="page-13-2"></span>**7.2 Message Transmission**

<span id="page-13-6"></span>**[CP\_SWS\_CnV2xNet\_00103]** *Status:* DRAFT

<span id="page-13-7"></span>**[CP\_SWS\_CnV2xNet\_00105]** *Status:* DRAFT

[\[1\]](#page-9-2).c

<span id="page-14-0"></span>**[CP\_SWS\_CnV2xNet\_00106]** *Status:* DRAFT

<span id="page-14-4"></span>**[CP\_SWS\_CnV2xNet\_00108]** *Status:* DRAFT

defined in Table A.2 of [\[2\]](#page-9-3).c

<span id="page-14-1"></span>**[CP\_SWS\_CnV2xNet\_00109]** *Status:* DRAFT

EthIf\_SetBufCv2xPC5TxParams().c

<span id="page-14-2"></span>**[CP\_SWS\_CnV2xNet\_00110]** *Status:* DRAFT

<span id="page-14-3"></span>**[CP\_SWS\_CnV2xNet\_00111]** *Status:* DRAFT

<span id="page-14-5"></span>**[CP\_SWS\_CnV2xNet\_00112]** *Status:* DRAFT

d

c

context.

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00403](#page-12-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-12-3)

certificate changes is in preparation.c

This has to be done during the CnV2xNet\_Transmit context.c

dThe CnV2xNet module shall select a PPPP value for a V2X packet to be transmitted based on Priority indicated in CnV2xNet\_Transmit () and the mapping relationship

dThe CnV2xNet module shall provide traffic period indicated in CnV2xNet\_Transmit () (if provided by CnV2xMsg Module) to lower layer using

dThe CnV2xNet module shall provide transmission parameters to the C-V2X Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufCv2xPC5TxParams.

The CnV2xNet module shall transmit packets using the LSduR\_V2xGnTransmit () API provided by the LSduR Module. This has to be done during the CnV2xNet\_Transmit

dThe CnV2xNet module shall suspend transmission of V2X packet when a pseudonym

15 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

dThe DSMP protocol version shall be set to zero.c

<span id="page-15-1"></span>**[CP\_SWS\_CnV2xNet\_00113]** *Status:* DRAFT

see chapter 8.4.1 in [\[3\]](#page-9-4) )callback.c

or a registered value is used.

<span id="page-15-0"></span>**7.3 Message Reception**

<span id="page-15-2"></span>**[CP\_SWS\_CnV2xNet\_00114]** *Status:* DRAFT

<span id="page-15-3"></span>**[CP\_SWS\_CnV2xNet\_00115]** *Status:* DRAFT

<span id="page-15-4"></span>**[CP\_SWS\_CnV2xNet\_00116]** *Status:* DRAFT

<span id="page-15-5"></span>**[CP\_SWS\_CnV2xNet\_00117]** *Status:* DRAFT

EthIf\_GetBufCv2xPC5RxParams ().c

tion.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00403](#page-12-2)

CnV2xMsg\_RxIndication () callback to the CnV2xMsg module.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

dIf the configuration parameter CnV2xNet\_TxConfirmation is enabled, the CnV2xNet module shall provide information about the status of the transmission with an associated ID (generated by the CnV2xMsg module and handed down to track the status of the packet) the CnV2xMsg Module via the CnV2xMsg\_TxConfirmation () (for details

NOTE: A dedicated EtherType value can be considered for Chinese V2X network layer during in-vehicle communication. It is up to implementation for whether a private value

dThe CnV2xNet module shall create a unique TransactionId for each received packet. This TransactionId is handed up to track the received packets and is used for verifica-

dThe CnV2xNet module shall indicate received packets via the

dThe CnV2xNet module shall get the reception status of a received packet during the CnV2xNet\_RxIndication () from the EthIf module with a call to

dThe CnV2xNet module shall map PPPP indicated in CnV2xNet\_RxIndication () to

16 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

priority and provides to upper layer through CnV2xMsg\_RxIndication ().c

<span id="page-16-4"></span>**[CP\_SWS\_CnV2xNet\_00118]** *Status:* DRAFT

<span id="page-16-0"></span>**7.4 Layer-2 ID selection**

<span id="page-16-1"></span>**[CP\_SWS\_CnV2xNet\_00119]** *Status:* DRAFT

ID selection and maintenance.c

<span id="page-16-2"></span>**[CP\_SWS\_CnV2xNet\_00120]** *Status:* DRAFT

<span id="page-16-3"></span>**[CP\_SWS\_CnV2xNet\_00121]** *Status:* DRAFT

ship defined in Table 3 of [\[1\]](#page-9-2).c

<span id="page-16-5"></span>**[CP\_SWS\_CnV2xNet\_00122]** *Status:* DRAFT

triggered.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00404](#page-12-4)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00402](#page-12-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00402](#page-12-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00402](#page-12-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-12-6)

ID during the application layer ID changing context.c

dThe CnV2xNet module shall provide the received CBR or max data rate indicated in

dThe CnV2xNet module shall implement the source Layer-2 ID and destination Layer-2

dThe CnV2xNet module shall randomly select a source layer-2 ID within [0x010001, 0xFFFFFE] during initialization as per [\[1\]](#page-9-2). It shall randomly reselect the source layer-2

dThe CnV2xNet module shall select a destination layer-2 ID for a V2X packet to be transmitted based on Aid indicated in CnV2xNet\_Transmit () and the mapping relation-

dThe CnV2xNet shall perform the changing of the source Layer-2 ID in two phases, which consist of the prepare phase and the commit/abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be performed. Otherwise, the abort phase shall be

17 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

CnV2xNet\_RxIndication () to upper layer through CnV2xMsg\_RxIndication ().c

<span id="page-17-2"></span>**[CP\_SWS\_CnV2xNet\_00123]** *Status:* DRAFT

<span id="page-17-3"></span>**[CP\_SWS\_CnV2xNet\_00124]** *Status:* DRAFT

<span id="page-17-4"></span>**[CP\_SWS\_CnV2xNet\_00125]** *Status:* DRAFT

<span id="page-17-0"></span>**7.5 Error Classification**

<span id="page-17-1"></span>**7.5.1 Development Errors**

*Status:* DRAFT

by CnV2xMsg.

by CnV2xMsg.

by CnV2xMsg.

c

c

c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-12-6)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-12-6)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-12-6)

dIn the prepare phase, the API CnV2xNet\_PrepareAppLayerIdChange() shall be called

dIn the commit phase, the API CnV2xNet\_CommitAppLayerIdChange() shall be called

dIn the commit phase, the API CnV2xNet\_CommitAppLayerIdChange() shall be called

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

dThe following table lists development errors that shall be distinguished by the CnV2xNet module. CnV2xNet shall report them to the DET, if development error de-

18 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

and related error code. For development errors, a value is defined.

**[CP\_SWS\_CnV2xNet\_00126] Development Error Types**

tection (CnV2xNetDevErrorDetect) is enabledc

CNV2XNET\_E\_PARAM 0x01

CNV2XNET\_E\_UNINIT 0x03

*Type of error Related error code Value [hex]*

API service called with invalid pointer CNV2XNET\_E\_PARAM\_POINTER 0x02

CnV2xNet initialization failed CNV2XNET\_E\_INIT\_FAILED 0x04

**Table 7.1: Development Error Types for CnV2xNet**

19 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

API service called with invalid

API function called before the CnV2xNet module has been fully

<span id="page-18-0"></span>**7.5.2 Runtime Errors**

<span id="page-18-1"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-18-2"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-18-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

parameter

initialized

<span id="page-19-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

CnV2xMsg CnV2xMsg.h CnV2xMsg\_RxParamsPresenceType (draft)

ComStack\_Types.h PduLengthType CV2x CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5RxParamIdType (draft)

Std\_Types.h Std\_VersionInfoType

<span id="page-19-4"></span>**[CP\_SWS\_CnV2xNet\_01002] Definition of datatype CnV2xNet\_TxParamsType**

*Type* [CnV2xNet\\_TxParamsPresenceType](#page-20-2) *Comment* Mark optional child present or not

*Type* [CnV2x\\_NetworkProtocolType](#page-23-4)

*Comment* The value of the AID (Application Identifier)

5

20 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-19-6"></span>**[CP\_SWS\_CnV2xNet\_01001] Definition of imported datatypes of module CnV2x**

CnV2xMsg.h CnV2xMsg\_RxParamsType (draft)

CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5TxParamIdType (draft)

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

<span id="page-19-3"></span>**8.2.1 CnV2xNet\_TxParamsType**

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Name* CnV2xNet\_TxParamsType (draft)

Aid

<span id="page-19-5"></span>presence

ProtocolType

*Type* uint64

**Net** d

Comtype

c

d

*Elements*

4

*Comment* Source Layer 2 ID of V2X-CN packet(24-bit)

*Comment* Destination Layer-2 ID of V2X-CN packet(24-bit)

pseudonymCount16.

*Comment* Priority of V2X-CN message

*Type* [CnV2x\\_Layer2IdType](#page-22-3)

*Type* [CnV2x\\_Layer2IdType](#page-22-3)

*Type* [CnV2x\\_TrafficPeriodType](#page-24-2) *Comment* Indicate Traffic Period

*Comment* Ptr of Dsmp header Extension

*Comment* Length of Dsmp header Extension

<span id="page-20-1"></span>**[CP\_SWS\_CnV2xNet\_01003] Definition of datatype CnV2xNet\_TxParamsPres-**

<span id="page-20-2"></span>5

21 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

priority

SourceLayer2Id

DestinationLayer2Id

AppLayerIdChangedCount16 *Type* uint16

DsmpHeaderExtensionPtr *Type* uint8\*

DsmpHeaderExtensionLength *Type* uint16

*Description* Wraps Message layer parameters from CnV2xMsg **Tags:** atp.Status=draft

<span id="page-20-0"></span>**8.2.2 CnV2xNet\_TxParamsPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Name* CnV2xNet\_TxParamsPresenceType (draft)

*Available via* CnV2xNet.h

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

c

d

**enceType**

TrafficPeriod

*Type* uint8

other values are reserved.

*Comment* Network layer protocol type. Value 4 is used for DSMP protocol and

*Comment* The order of the Application layer Id Changed. This value is created in

the CnV2xMsg module and shall be mapped with parameter

present

4 *Kind Name Mask Description*

<span id="page-21-1"></span>**[CP\_SWS\_CnV2xNet\_01004] Definition of datatype CnV2xNet\_RxParamsType**

*Type* [CnV2xNet\\_RxParamsPresenceType](#page-22-4) *Comment* Mark optional child present or not

*Comment* Source Layer 2 ID of V2X-CN packet(24bit)

*Comment* Destination Layer 2 ID of V2X-CN packet(24bit)

5

22 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Type* [CnV2x\\_Layer2IdType](#page-22-3)

*Type* [CnV2x\\_Layer2IdType](#page-22-3)

*Type* [CnV2x\\_PPPPType](#page-23-5) *Comment* ProSe per-packet priority

*Type* [CnV2x\\_CbrType](#page-25-4) *Comment* Channel busy rate

*Comment* Max data rate

*Type* [CnV2x\\_MaxDataRateType](#page-25-5)

*Description* Presence flags for CnV2xNet\_TxParamsType **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

<span id="page-21-0"></span>**8.2.3 CnV2xNet\_RxParamsType**

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Name* CnV2xNet\_RxParamsType (draft)

presence

pppp

cbr

MaxDataRate

Sourcelayer2Id

DestinationLayer2Id

*Elements*

c

d

*Elements*

bit SourceLayer2Id 0x08 Bit 3: Optional child present bit DestinationLayer2Id 0x04 Bit 2: Optional child present bit TrafficPeriod 0x02 Bit 1: Optional child present

bit DsmpHeaderExtension 0x01 Bit 0 (LSB): Optional child( Dsmp

AUTOSAR CP R24-11

HeaderExtensionPtr and Dsmp HeaderExtensionLength )

<span id="page-22-4"></span>present

4

**[CP\_SWS\_CnV2xNet\_01005] Definition of datatype CnV2xNet\_RxParamsPres-**

*Kind Name Mask Description*

<span id="page-22-2"></span>**[CP\_SWS\_CnV2xNet\_01006] Definition of ImplementationDataType CnV2x\_**

<span id="page-22-3"></span>5

23 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

bit Cbr 0x02 Bit 1: Optional child present

bit maxDataRate 0x01 Bit 0 (LSB): Optional child

*Description* Structure containing Access layer parameters related to a received C-V2X packet.

**Tags:** atp.Status=draft

<span id="page-22-0"></span>**8.2.4 CnV2xNet\_RxParamsPresenceType**

*Name* CnV2xNet\_RxParamsPresenceType (draft)

*Description* Presence flags for CnV2xNet\_RxParamsType **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

<span id="page-22-1"></span>**8.2.5 CnV2x\_Layer2IdType**

*Status:* DRAFT

*Kind* Type *Derived from* uint32

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Range* 0..16777215 – –

*Name* CnV2x\_Layer2IdType (draft)

**Layer2IdType**

*Available via* CnV2xNet.h

c

d

c

d

**enceType**

*Elements*

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

4

<span id="page-23-2"></span>**[CP\_SWS\_CnV2xNet\_01007] Definition of datatype CnV2x\_PPPPType**

<span id="page-23-3"></span>**[CP\_SWS\_CnV2xNet\_01008] Definition of datatype CnV2x\_NetworkProtocolType**

24 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-23-4"></span>0x04 DSMP protocol type

*Range* 1..8 – –

*Description* The Layer 2 Id (24bit)

*Available via* CnV2x\_GeneralTypes.h

*Variation* –

<span id="page-23-0"></span>**8.2.6 CnV2x\_PPPPType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

<span id="page-23-5"></span>*Name* CnV2x\_PPPPType (draft)

*Available via* CnV2x\_GeneralTypes.h

<span id="page-23-1"></span>**8.2.7 CnV2x\_NetworkProtocolType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Name* CnV2x\_NetworkProtocolType (draft)

PROTOCOL

*Description* Enumeration Type as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Status:* DRAFT

*Range* CNV2X\_DSMP\_

*Available via* CnV2x\_GeneralTypes.h

*Kind* Type *Derived from* uint8

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Description* Prose per-packet priority of V2X message **Tags:** atp.Status=draft

c

d

c

d

c

**Tags:** atp.Status=draft

<span id="page-24-2"></span>0x00 Traffic Period: 20ms

0x01 Traffic Period: 50ms

0x02 Traffic Period: 100ms

0x03 Traffic Period: 200ms

0x04 Traffic Period: 300ms

0x05 Traffic Period: 400ms

0x06 Traffic Period: 500ms

0x07 Traffic Period: 600ms

0x08 Traffic Period: 700ms

0x09 Traffic Period: 800ms

0x0a Traffic Period: 900ms

0x0b Traffic Period: 1000ms

<span id="page-24-0"></span>**8.2.8 CnV2x\_TrafficPeriodType**

*Status:* DRAFT

*Kind* Type *Derived from* uint8

d

c

*Range*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

CNV2X\_TRAFFIC\_ PERIOD\_20

CNV2X\_TRAFFIC\_ PERIOD\_50

CNV2X\_TRAFFIC\_ PERIOD\_100

CNV2X\_TRAFFIC\_ PERIOD\_200

CNV2X\_TRAFFIC\_ PERIOD\_300

CNV2X\_TRAFFIC\_ PERIOD\_400

CNV2X\_TRAFFIC\_ PERIOD\_500

CNV2X\_TRAFFIC\_ PERIOD\_600

CNV2X\_TRAFFIC\_ PERIOD\_700

CNV2X\_TRAFFIC\_ PERIOD\_800

CNV2X\_TRAFFIC\_ PERIOD\_900

CNV2X\_TRAFFIC\_ PERIOD\_1000

*Available via* CnV2x\_GeneralTypes.h

*Description* Enumeration Type as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

25 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Name* CnV2x\_TrafficPeriodType (draft)

<span id="page-24-1"></span>**[CP\_SWS\_CnV2xNet\_01009] Definition of datatype CnV2x\_TrafficPeriodType**

<span id="page-25-2"></span>**[CP\_SWS\_CnV2xNet\_01010] Definition of ImplementationDataType CnV2x\_Cbr**

<span id="page-25-3"></span>**[CP\_SWS\_CnV2xNet\_01011] Definition of ImplementationDataType CnV2x\_Max**

26 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-25-0"></span>**8.2.9 CnV2x\_CbrType**

*Kind* Type *Derived from* uint8

*Variation* –

**DataRateType**

*Status:* DRAFT

*Name* CnV2x\_CbrType (draft)

*Description* Channel busy rate %

*Available via* CnV2x\_GeneralTypes.h

<span id="page-25-1"></span>**8.2.10 CnV2x\_MaxDataRateType**

*Status:* DRAFT

*Kind* Type *Derived from* uint32

*Variation* –

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Name* CnV2x\_MaxDataRateType (draft)

*Description* Max date Rate uint: bps

*Available via* CnV2x\_GeneralTypes.h

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Range* 0..100 – –

*Range* 0..1585200 – –

<span id="page-25-5"></span>**Tags:** atp.Status=draft

<span id="page-25-4"></span>**Tags:** atp.Status=draft

**Type**

d

c

d

c

<span id="page-26-0"></span>**8.2.11 CnV2x\_NetTxResultType**

*Status:* DRAFT

*Kind* Type *Derived from* uint8

d

c

*Range*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

<span id="page-26-3"></span>CNV2X\_NETTX\_ ACCEPTED

CNV2X\_NETTX\_E\_ MAXSDUSIZEOVF

CNV2X\_NETTX\_E\_ PRTOCOLTYPE

<span id="page-26-7"></span>CNV2X\_NETTX\_E\_ PRIORITY

<span id="page-26-8"></span>CNV2X\_NETTX\_E\_ LAYER2ID\_S

<span id="page-26-9"></span>CNV2X\_NETTX\_E\_ LAYER2ID\_D

<span id="page-26-11"></span>CNV2X\_NETTX\_E\_ UNSPECIFIED

*Description* Return Types of API CnV2xNet\_Transmit. **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

*Name* CnV2x\_NetTxResultType (draft)

<span id="page-26-1"></span>**[CP\_SWS\_CnV2xNet\_01012] Definition of datatype CnV2x\_NetTxResultType**

<span id="page-26-2"></span>0x00 –

CNV2X\_NETTX\_E\_AID 0x02 transmit has been rejected due to

CNV2X\_NETTX\_E\_TP 0x07 transmit has been rejected due to

27 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-26-5"></span><span id="page-26-4"></span>0x01 Traffic Period: 50ms

unsupported AID

unsupported priority

maximum length exceedance

uncorrected source Layer 2 ID

unsupported traffic period

unspecified reasons

uncorrected destination Layer 2 ID

<span id="page-26-6"></span>0x03 transmit has been rejected due to

0x04 transmit has been rejected due to

0x05 transmit has been rejected due to

<span id="page-26-10"></span>0x06 transmit has been rejected due to

0x08 transmit has been rejected due to

<span id="page-27-0"></span>**8.3 Function definition**

*Status:* DRAFT

*Service Name* CnV2xNet\_Init (draft) *Syntax* void CnV2xNet\_Init (

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

)

*Description* Initialize the CnV2xNet module

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer

**Tags:** atp.Status=draft

dThe CfgPtr must be a Null pointer and as a rationale, that initialization at runtime (post

dIf development error detection is enabled: The function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise the

28 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-27-2"></span>**[CP\_SWS\_CnV2xNet\_02001] Definition of API function CnV2xNet\_Init**

<span id="page-27-1"></span>**8.3.1 CnV2xNet\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xNet.h

**[CP\_SWS\_CnV2xNet\_02030]**

**[CP\_SWS\_CnV2xNet\_02002]**

development error CNV2XNET\_E\_INIT\_FAILED.c

build init) is not possible.c

*Status:* DRAFT

*Status:* DRAFT

d

c

<span id="page-28-1"></span>**[CP\_SWS\_CnV2xNet\_02003] Definition of API function CnV2xNet\_GetVersion**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (in)* VersionInfoPtr Pointer to where to store the version information of this module.

dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall raise the development

29 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-28-0"></span>**8.3.2 CnV2xNet\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x2

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CnV2xNet.h

**[CP\_SWS\_CnV2xNet\_02004]**

error CNV2XNET\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Service Name* CnV2xNet\_GetVersionInfo (draft) *Syntax* void CnV2xNet\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

**Info**

d

c

<span id="page-29-1"></span>**[CP\_SWS\_CnV2xNet\_02005] Definition of API function CnV2xNet\_Transmit**

[const CnV2xNet\\_TxParamsType\\*](#page-19-5) TxParams,

TransactionId16 ID identifying the payload to be transmitted. This ID is generated

TxParams Structure containing all the Network layer parameters used for

to uncorrected source Layer 2 ID

to unspecified reasons

*Description* This API is called by the CvxMsgCN module to request sending a Network Layer V2X PDU to

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise

30 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Msg module.

Length Length of the data pointed by DataPtr.

*Return value* [CnV2x\\_NetTxResultType](#page-26-2) [CNV2X\\_NETTX\\_ACCEPTED](#page-26-3) if no error occurred.

the transmit request.

DataPtr Payload of the Message Layer packet to be transmitted

by the CnV2xMsg module and is used later to indicate the status of the transmission of the message having this ID to the CnV2x

[CNV2X\\_NETTX\\_E\\_MAXSDUSIZEOVF](#page-26-4) transmit has been rejected due to maximum length exceedance [CNV2X\\_NETTX\\_E\\_AID](#page-26-5) transmit has been rejected due to unsupported AID

[CNV2X\\_NETTX\\_E\\_PRTOCOLTYPE](#page-26-6) transmit has been rejected due to unsupported protocol type [CNV2X\\_NETTX\\_E\\_PRIORITY](#page-26-7) transmit has been rejected due to unsupported priority [CNV2X\\_NETTX\\_E\\_LAYER2ID\\_S](#page-26-8) transmit has been rejected due

[CNV2X\\_NETTX\\_E\\_LAYER2ID\\_D](#page-26-9) transmit has been rejected due to uncorrected destination Layer 2 ID [CNV2X\\_NETTX\\_E\\_TP](#page-26-10) transmit has been rejected due to unsupported traffic period [CNV2X\\_NETTX\\_E\\_UNSPECIFIED](#page-26-11) transmit has been rejected due

<span id="page-29-0"></span>**8.3.3 CnV2xNet\_Transmit**

*Status:* DRAFT

*Service ID [hex]* 0x3

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

**[CP\_SWS\_CnV2xNet\_02006]**

*Status:* DRAFT

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Syntax* [CnV2x\\_NetTxResultType](#page-26-2) CnV2xNet\_Transmit (

uint16 Length, const uint8\* DataPtr

the peer Network entity. **Tags:** atp.Status=draft

uint16 TransactionId16,

*Service Name* CnV2xNet\_Transmit (draft)

)

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

the development error CNV2XNET\_E\_UNINIT otherwise (if DET is disabled) return

dIf development error detection is enabled: the function shall check the parameter Tx-Params for being valid. If the check fails, the function shall raise the development error CNV2XNET\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development error CNV2XNET\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

<span id="page-30-1"></span>**[CP\_SWS\_CnV2xNet\_02009] Definition of API function CnV2xNet\_PrepareApp**

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed

*Description* By this API primitive the CnV2xNet module gets an indication that Application Layer Id is about to change and hereby source Layer-2 ID is about to be changed.

31 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

**LayerIdChange**

d

c

**[CP\_SWS\_CnV2xNet\_02007]**

**[CP\_SWS\_CnV2xNet\_02008]**

*Status:* DRAFT

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-0"></span>**8.3.4 CnV2xNet\_PrepareAppLayerIdChange**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

)

*Service Name* CnV2xNet\_PrepareAppLayerIdChange (draft)

*Syntax* Std\_ReturnType CnV2xNet\_PrepareAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

Count16

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

dThe function shall prepare the setting of source Layer-2 ID used for packet transmis-

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CNV2XNET\_E\_UNINIT otherwise (if DET is disabled) return

<span id="page-31-1"></span>**[CP\_SWS\_CnV2xNet\_02012] Definition of API function CnV2xNet\_CommitApp**

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed *Description* The CnV2xMsg module calls this function when all modules are OK with the pseudonym certificate change and the change is to be committed.

32 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**[CP\_SWS\_CnV2xNet\_02010]**

**[CP\_SWS\_CnV2xNet\_02011]**

<span id="page-31-0"></span>**8.3.5 CnV2xNet\_CommitAppLayerIdChange**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

)

*Service Name* CnV2xNet\_CommitAppLayerIdChange (draft)

*Syntax* Std\_ReturnType CnV2xNet\_CommitAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

Count16

*Status:* DRAFT

*Status:* DRAFT

E\_NOT\_OK.c

**LayerIdChange**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

sion.c

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

**[CP\_SWS\_CnV2xNet\_02013]**

**[CP\_SWS\_CnV2xNet\_02014]**

dThe function shall update the new source Layer-2 ID.c

API call to CnV2xNet\_PrepareAppLayerIdChange.

<span id="page-32-0"></span>**8.3.6 CnV2xNet\_AbortAppLayerIdChange**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

)

*Service Name* CnV2xNet\_AbortAppLayerIdChange (draft)

*Syntax* Std\_ReturnType CnV2xNet\_AbortAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

Count16

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CNV2XNET\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym certificate via an

<span id="page-32-1"></span>**[CP\_SWS\_CnV2xNet\_02015] Definition of API function CnV2xNet\_AbortApp**

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed *Description* The CnV2xMsg module calls this function when not all modules are OK with the pseudonym certificate change and the change is to be rolled back.

33 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Status:* DRAFT

*Status:* DRAFT

E\_NOT\_OK.c

**LayerIdChange**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[CP\_SWS\_CnV2xNet\_02016]**

**[CP\_SWS\_CnV2xNet\_02017]**

<span id="page-33-0"></span>**8.4 Callback notifications**

<span id="page-33-1"></span>**8.4.1 CnV2xNet\_RxIndication**

*Service Name* CnV2xNet\_RxIndication (draft) *Syntax* void CnV2xNet\_RxIndication (

)

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

**Tags:** atp.Status=draft

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

34 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

API call to CnV2xNet\_PrepareAppLayerIdChange.

dThe function shall roll back the prepared source Layer-2 ID change.c

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CnV2xNet\_E\_UNINIT otherwise (if DET is disabled) return

Note: The function requires previous preparation of the pseudonym certificate via an

<span id="page-33-2"></span>**[CP\_SWS\_CnV2xNet\_91000] Definition of callback function CnV2xNet\_RxIndica-**

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Status:* DRAFT

*Status:* DRAFT

E\_NOT\_OK.c

**tion**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2x.h

*Sync/Async* Synchronous

dThe function CnV2xNet\_RxIndication shall get reception parameters of the C-V2X Driver for a C-V2X Packet received via an API call to

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter PduInfoPtr for being valid. If the check fails, the function shall raise the development

<span id="page-34-1"></span>**[CP\_SWS\_CnV2xNet\_91001] Definition of callback function CnV2xNet\_TxConfir-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed. 5

35 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**[CP\_SWS\_CnV2xNet\_02023]**

EthIf\_GetBufCv2xPC5RxParams.c

development error CNV2XNET\_E\_UNINIT.c

**[CP\_SWS\_CnV2xNet\_02024]**

<span id="page-34-2"></span>**[CP\_SWS\_CnV2xNet\_02025]**

CNV2XNET\_E\_PARAM\_POINTER.

<span id="page-34-0"></span>**8.4.2 CnV2xNet\_TxConfirmation**

*Service Name* CnV2xNet\_TxConfirmation (draft) *Syntax* void CnV2xNet\_TxConfirmation (

)

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

error CNV2XNET\_E\_PARAM\_POINTER.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

c

**mation**

d

*Status:* DRAFT

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-35-2"></span>**[CP\_SWS\_CnV2xNet\_02020] Definition of scheduled function CnV2xNet\_Main**

*Description* Main function of the CnV2xNet module for periodical execution of protocol operations.

36 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

failure to transmit a PDU. **Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2x.h

**[CP\_SWS\_CnV2xNet\_02026]**

<span id="page-35-0"></span>**8.5 Scheduled functions**

<span id="page-35-1"></span>**8.5.1 CnV2xNetMainFunction**

*Status:* DRAFT

*Service ID [hex]* 0x9

*Available via* SchM\_CnV2xNet.h

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00401](#page-12-1)

*Service Name* CnV2xNet\_MainFunction (draft) *Syntax* void CnV2xNet\_MainFunction ( void )

**Tags:** atp.Status=draft

development error CNV2XNET\_E\_UNINIT.c

*Status:* DRAFT

**Function**

d

c

c

confirmation that the V2X message with a certain ID was send successfully. This API primitive is called by the CnV2xNet module providing the data and the Network parameters of a received DSMP packet to

the Cellular V2X for a received packet. For example, this could be CBR belonging to one single packet.

Cellular V2X for a specific buffer (packet to be sent). For example, this can be the desired ProSe per-packet priority belonging to one single packet.

confirmation that the V2X message with a certain ID

was send successfully. **Tags:** atp.Status=draft

the Cellular V2X for a transmitted packet. For example, this could be transaction ID belonging to

CnV2xMsg module. **Tags:** atp.Status=draft

one single packet.

This section defines all external interfaces, which are required to fulfill the core func-

<span id="page-36-3"></span>**[CP\_SWS\_CnV2xNet\_02021] Definition of mandatory interfaces required by mod-**

CnV2xMsg\_RxIndication (draft) CnV2xMsg.h By this API primitive the CnV2xMsg module gets a

EthIf\_GetBufCV2xPC5RxParams EthIf.h Read out values related to the receive direction of

EthIf\_GetBufCV2xPC5TxParams EthIf.h Read out values related to the transmit direction of

EthIf\_SetBufCV2xPC5TxParams EthIf.h Set values related to the transmit direction of the

This section defines all external interfaces, which are required to fulfill an optional func-

**[CP\_SWS\_CnV2xNet\_02022] Definition of optional interfaces requested by mod-**

CnV2xMsg\_TxConfirmation (draft) CnV2xMsg.h By this API primitive, the CnV2xMsg module gets a

37 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Det\_ReportError Det.h Service to report development errors.

LSduR\_CnV2xNetTransmit (draft) LSduR\_CnV2xNet.h Requests transmission of a PDU.

*API Function Header File Description*

*API Function Header File Description*

<span id="page-36-0"></span>**8.6 Expected interfaces**

<span id="page-36-1"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

**ule CnV2xNet** d

c

c

<span id="page-36-2"></span>**8.6.2 Optional interfaces**

tionality of the module.

**ule CnV2xNet** d

CnV2xMsg\_RxIndication()

«module» CnV2xNet (from CnV2xNet)

> «module» LSduR (from LSduR)

EthIf\_SetBufCv2xTxParams()

EthIfGetBufCv2xTxParams()

LSduR\_EthIfTxConfirmation()

EthIf\_Transmit()

CnV2xNet\_RxIndication()

**Figure 9.1: RxIndication**

CnV2xNet\_TxConfirmation()

**Figure 9.2: Transmission**

38 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

LSduR\_CnV2xNetTransmit()

<span id="page-37-0"></span>**9 Sequence diagrams**

LSduR\_EthIfRxIndication()

«module» LSduR (from LSduR)

EthIf\_GetBufCv2xRxParams()

«module» CnV2xNet (from CnV2xNet)

<span id="page-37-1"></span>**9.1 RxIndication**

«module» EthIf (from EthIf)

<span id="page-37-2"></span>**9.2 Transmission**

«module» CnV2xMsg (from CnV2xMsg)

opt TxConfirmation

[TxConfirmation is enabled within CnV2xNet]

CnV2xNet\_Transmit()

CnV2xMsg\_Txconfirmation()

AUTOSAR CP R24-11

«module» CnV2xMsg (from CnV2xMsg)

> «module» EthIf (from EthIf)

<span id="page-38-0"></span>**10 Configuration specification**

CnV2xNetGeneral: EcucParamConfContainerDef

CnV2xNet: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

CnV2xNetConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-38-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-13-0) and Chapter [8.](#page-19-0)

The following chapters summarize all configuration parameters. The detailed meanings

min = 0 max = 1 defaultValue = 0.1 lowerMultiplicity = 1

CnV2xNetDSMPprotocolVersion: EcucIntegerParamDef

CnV2xNetRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CnV2xNetTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: CnV2xNet**

39 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

CnV2xNetEthIfRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0 max = 7 defaultValue = 0

+parameter

+parameter

+subContainer

+subContainer

+parameter

+reference

CnV2xNetMainFunctionPeriod: EcucFloatParamDef

EcucBooleanParamDef

upperMultiplicity = 1 CnV2xNetDevErrorDetect:

defaultValue = false CnV2xNetTxConfirmation:

+parameter

+parameter

+destination

+parameter

defaultValue = false CnV2xNetVersionInfoApi:

EcucBooleanParamDef

EcucBooleanParamDef defaultValue = false

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CnV2xNetDSMPSduSize: EcucIntegerParamDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 65535 defaultValue = 65535

CnV2xNetRxPduRef: EcucReferenceDef CnV2xNetRxPduId: EcucIntegerParamDef

CnV2xNetTxPduRef: EcucReferenceDef

+destination

CnV2xNetTxPduId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

+reference

min = 0 max = 65535 defaultValue = 0 withAuto = true symbolicNameValue = true

<span id="page-39-0"></span>**10.1.1 Variant**

<span id="page-39-1"></span>**10.1.2 CnV2xNet**

*Status:* DRAFT

**Included Containers**

d

c

**General**

d

*Status:* DRAFT

<span id="page-39-3"></span>**[SWS\_CnV2xNet\_03001]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-7)

**Module Name** CnV2xNet

**Post-Build Variant Support** false

<span id="page-39-2"></span>**10.1.3 CnV2xNetGeneral**

dThe CnV2xNet module only supports VARIANTPRECOMPILEc

<span id="page-39-5"></span>**[ECUC\_CnV2xNet\_00001] Definition of EcucModuleDef CnV2xNet**

[CnV2xNetConfig](#page-42-1) 1 This container contains the configuration parameters and sub

[CnV2xNetGeneral](#page-40-0) 1 This container contains the configuration parameters of the BSW

<span id="page-39-6"></span>**[ECUC\_CnV2xNet\_00002] Definition of EcucParamConfContainerDef CnV2xNet**

40 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-39-4"></span>containers of the CnV2xNet module.

**Tags:** atp.Status=draft

module CnV2xNet. **Tags:** atp.Status=draft

**Description** Configuration of the CnV2xNet module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name** CnV2xNetGeneral **Parent Container** [CnV2xNet](#page-39-4)

**Parameter Name** CnV2xNetDevErrorDetect **Parent Container** [CnV2xNetGeneral](#page-40-0)

**Type** EcucBooleanParamDef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**rorDetect**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** This container contains the configuration parameters of the BSW module CnV2xNet.

<span id="page-40-2"></span>**[ECUC\_CnV2xNet\_00004] Definition of EcucBooleanParamDef CnV2xNetDevEr-**

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

41 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Pre-compile time** X All Variants

<span id="page-40-1"></span>**Tags:** atp.Status=draft

[CnV2xNetDevErrorDetect](#page-40-1) 1 [\[ECUC\\_CnV2xNet\\_00004\]](#page-40-2) [CnV2xNetMainFunctionPeriod](#page-41-0) 1 [\[ECUC\\_CnV2xNet\\_00003\]](#page-41-1) [CnV2xNetTxConfirmation](#page-41-2) 1 [\[ECUC\\_CnV2xNet\\_00006\]](#page-41-3) [CnV2xNetVersionInfoApi](#page-42-2) 1 [\[ECUC\\_CnV2xNet\\_00005\]](#page-42-3)

<span id="page-40-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-41-1"></span>**[ECUC\_CnV2xNet\_00003] Definition of EcucFloatParamDef CnV2xNetMainFunc-**

**Pre-compile time** X All Variants

**Description** This parameter defines the schedule period of CnV2xNet\_BsmBs\_Main

**Link time** –

**Post-build time** –

<span id="page-41-3"></span>**[ECUC\_CnV2xNet\_00006] Definition of EcucBooleanParamDef CnV2xNetTxCon-**

**Description** When enabled, transmission status information will be forwarded to the upper layer. true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

42 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Pre-compile time** X All Variants

<span id="page-41-2"></span>**Tags:** atp.Status=draft

<span id="page-41-0"></span>Function.Unit:[s] **Tags:** atp.Status=draft

**tionPeriod**

d

c

d

c

**firmation**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

**Parameter Name** CnV2xNetMainFunctionPeriod

**Parent Container** [CnV2xNetGeneral](#page-40-0)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xNetTxConfirmation **Parent Container** [CnV2xNetGeneral](#page-40-0)

**Type** EcucBooleanParamDef

<span id="page-42-3"></span>**[ECUC\_CnV2xNet\_00005] Definition of EcucBooleanParamDef CnV2xNetVersion**

**Description** Enable/disables the API for reading the version information of the CnV2xNet Module. true: enabled (ON) - false: disabled (OFF)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-42-4"></span>**[ECUC\_CnV2xNet\_00010] Definition of EcucParamConfContainerDef CnV2xNet**

**Description** This container contains the configuration parameters and sub containers of the CnV2x

43 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-42-1"></span>Net module.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CnV2xNetDSMPprotocolVersion](#page-43-0) 1 [\[ECUC\\_CnV2xNet\\_00008\]](#page-43-1) [CnV2xNetDSMPSduSize](#page-43-2) 1 [\[ECUC\\_CnV2xNet\\_00009\]](#page-43-3) [CnV2xNetEthIfRef](#page-44-1) 1 [\[ECUC\\_CnV2xNet\\_00007\]](#page-44-2)

<span id="page-42-2"></span>**Tags:** atp.Status=draft

**InfoApi**

d

c

**Config**

d

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

<span id="page-42-0"></span>**10.1.4 CnV2xNetConfig**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** CnV2xNetConfig **Parent Container** [CnV2xNet](#page-39-4)

**Parameter Name** CnV2xNetVersionInfoApi **Parent Container** [CnV2xNetGeneral](#page-40-0)

**Type** EcucBooleanParamDef

EthIf via LSduR. It consumes meta data items of the types

the EthIf via LSduR. It produces meta data items of the type

BROADCAST\_8 and ETHERNET\_MAC\_64.

**Included Containers**

**protocolVersion** *Status:* DRAFT

c

d

c

d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CnV2xNetDSMPprotocolVersion

**Description** DSMP protocol version as defined in chapter 4.3.3.1 [13] **Tags:** atp.Status=draft

**Parent Container** [CnV2xNetConfig](#page-42-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**DSMPSduSize** *Status:* DRAFT

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xNetDSMPSduSize **Parent Container** [CnV2xNetConfig](#page-42-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Description** Maximum size of DSMP-SDU in [Byte]

**Tags:** atp.Status=draft

[CnV2xNetRxPdu](#page-44-3) 1 Represents the received PDU. This PDU is usually linked to the

[CnV2xNetTxPdu](#page-46-1) 1 Represents the transmitted PDU. This PDU is usually linked to

<span id="page-43-1"></span>**[ECUC\_CnV2xNet\_00008] Definition of EcucIntegerParamDef CnV2xNetDSMP-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-43-3"></span>**[ECUC\_CnV2xNet\_00009] Definition of EcucIntegerParamDef CnV2xNet**

<span id="page-43-2"></span>5

44 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Tags:** atp.Status=draft

<span id="page-43-0"></span>ETHERNET\_MAC\_64. **Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

<span id="page-44-2"></span>**[ECUC\_CnV2xNet\_00007] Definition of EcucReferenceDef CnV2xNetEthIfRef**

**Description** This is represents the reference to the Ethernet interface taken to transmit the C-V2X

**Link time** –

**Post-build time** –

<span id="page-44-4"></span>**[ECUC\_CnV2xNet\_00011] Definition of EcucParamConfContainerDef CnV2xNet**

**Description** Represents the received PDU. This PDU is usually linked to the EthIf via LSduR. It

45 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Tags:** atp.Status=draft

<span id="page-44-3"></span>consumes meta data items of the types BROADCAST\_8 and ETHERNET\_MAC\_64.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 0 .. 65535 **Default value** 65535 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xNetEthIfRef **Parent Container** [CnV2xNetConfig](#page-42-1)

**Multiplicity** 1

<span id="page-44-0"></span>**10.1.5 CnV2xNetRxPdu**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** CnV2xNetRxPdu **Parent Container** [CnV2xNetConfig](#page-42-1)

<span id="page-44-1"></span>packets to.

**Type** Symbolic name reference to EthIfController

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**RxPdu**

d

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** CnV2xNetRxPduId **Parent Container** [CnV2xNetRxPdu](#page-44-3)

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** CnV2xNetRxPduRef **Parent Container** [CnV2xNetRxPdu](#page-44-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

c

d

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for RxIndication from LSduR.

withAuto = true

<span id="page-45-2"></span>**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

46 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-45-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-45-3"></span>**[ECUC\_CnV2xNet\_00014] Definition of EcucReferenceDef CnV2xNetRxPduRef**

**Pre-compile time** X VARIANT-PRE-COMPILE

[CnV2xNetRxPduId](#page-45-0) 1 [\[ECUC\\_CnV2xNet\\_00013\]](#page-45-1) [CnV2xNetRxPduRef](#page-45-2) 1 [\[ECUC\\_CnV2xNet\\_00014\]](#page-45-3)

<span id="page-45-1"></span>**[ECUC\_CnV2xNet\_00013] Definition of EcucIntegerParamDef CnV2xNetRxPduId**

**Pre-compile time** X All Variants

<span id="page-46-4"></span>**[ECUC\_CnV2xNet\_00012] Definition of EcucParamConfContainerDef CnV2xNet**

**Description** Represents the transmitted PDU. This PDU is usually linked to the EthIf via LSduR. It

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for TxConfirmation from LSduR.

withAuto = true

<span id="page-46-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

47 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

[CnV2xNetTxPduId](#page-46-2) 1 [\[ECUC\\_CnV2xNet\\_00015\]](#page-46-3) [CnV2xNetTxPduRef](#page-47-1) 1 [\[ECUC\\_CnV2xNet\\_00016\]](#page-47-2)

<span id="page-46-3"></span>**[ECUC\_CnV2xNet\_00015] Definition of EcucIntegerParamDef CnV2xNetTxPduId**

**Pre-compile time** X All Variants

<span id="page-46-1"></span>produces meta data items of the type ETHERNET\_MAC\_64.

<span id="page-46-0"></span>**10.1.6 CnV2xNetTxPdu**

**Container Name** CnV2xNetTxPdu **Parent Container** [CnV2xNetConfig](#page-42-1)

**Parameter Name** CnV2xNetTxPduId **Parent Container** [CnV2xNetTxPdu](#page-46-1)

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**TxPdu**

d

c

d

c

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

<span id="page-47-2"></span>**[ECUC\_CnV2xNet\_00016] Definition of EcucReferenceDef CnV2xNetTxPduRef**

**Pre-compile time** X VARIANT-PRE-COMPILE

*Status:* DRAFT

**Parameter Name** CnV2xNetTxPduRef **Parent Container** [CnV2xNetTxPdu](#page-46-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

<span id="page-47-0"></span>**10.2 Constraints**

**Post-Build Variant Value** false

**Description** Reference to the global PDU.

Otherwise the configuration shall be rejected as invalid.c

<span id="page-47-1"></span>**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

<span id="page-47-3"></span>**[CP\_SWS\_CnV2xNet\_CONSTR\_00001] Support of PDUs with KeepLocalPduBuffer set to FALSE** dThe configuration of [CnV2xNetTxPdu](#page-46-1) and [CnV2xNetRxPdu](#page-44-3) shall refer to PDUs where KeepLocalPduBuffer is set to FALSE.

48 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

d

c

<span id="page-48-0"></span>**A Not applicable requirements**

49 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-49-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R24-11**

<span id="page-49-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-49-3"></span>**B.1.2 Changed Specification Items in R24-11**

**Number Heading**

[\[CP\\_SWS\\_CnV2xNet\\_00111\]](#page-14-3)

[\[CP\\_SWS\\_CnV2xNet\\_02025\]](#page-34-2)

[\[ECUC\\_CnV2xNet\\_00008\]](#page-43-1)

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-49-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Added Specification Items in R24-11**

[\[CP\\_SWS\\_CnV2xNet\\_01001\]](#page-19-6) Definition of imported datatypes of module CnV2xNet

[\[ECUC\\_CnV2xNet\\_00007\]](#page-44-2) Definition of EcucReferenceDef CnV2xNetEthIfRef

[\[CP\\_SWS\\_CnV2xNet\\_02021\]](#page-36-3) Definition of mandatory interfaces required by module CnV2xNet

[\[ECUC\\_CnV2xNet\\_00002\]](#page-39-6) Definition of EcucParamConfContainerDef CnV2xNetGeneral

5

50 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Definition of EcucIntegerParamDef CnV2xNetDSMPprotocol

[\[CP\\_SWS\\_CnV2xNet\\_02005\]](#page-29-1) Definition of API function CnV2xNet\_Transmit

[\[ECUC\\_CnV2xNet\\_00001\]](#page-39-5) Definition of EcucModuleDef CnV2xNet

Version

[\[CP\\_SWS\\_CnV2xNet\\_91000\]](#page-33-2) Definition of callback function CnV2xNet\_RxIndication [\[CP\\_SWS\\_CnV2xNet\\_91001\]](#page-34-1) Definition of callback function CnV2xNet\_TxConfirmation [\[ECUC\\_CnV2xNet\\_00010\]](#page-42-4) Definition of EcucParamConfContainerDef CnV2xNetConfig [\[ECUC\\_CnV2xNet\\_00011\]](#page-44-4) Definition of EcucParamConfContainerDef CnV2xNetRxPdu [\[ECUC\\_CnV2xNet\\_00012\]](#page-46-4) Definition of EcucParamConfContainerDef CnV2xNetTxPdu [\[ECUC\\_CnV2xNet\\_00013\]](#page-45-1) Definition of EcucIntegerParamDef CnV2xNetRxPduId [\[ECUC\\_CnV2xNet\\_00014\]](#page-45-3) Definition of EcucReferenceDef CnV2xNetRxPduRef [\[ECUC\\_CnV2xNet\\_00015\]](#page-46-3) Definition of EcucIntegerParamDef CnV2xNetTxPduId [\[ECUC\\_CnV2xNet\\_00016\]](#page-47-2) Definition of EcucReferenceDef CnV2xNetTxPduRef

Support of PDUs with KeepLocalPduBuffer set to

4

**Table B.2: Changed Specification Items in R24-11**

[\[ECUC\\_CnV2xNet\\_00009\]](#page-43-3) Definition of EcucIntegerParamDef CnV2xNetDSMPSduSize

[CP\_SWS\_CnV2xNet\_02018] Definition of callback function CnV2xNet\_RxIndication [CP\_SWS\_CnV2xNet\_02019] Definition of callback function CnV2xNet\_TxConfirmation

**Table B.3: Deleted Specification Items in R24-11**

FALSE **Table B.4: Added Constraints in R24-11**

<span id="page-50-4"></span>**B.2 Traceable item history of this document according to**

51 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Number Heading**

**Number Heading**

<span id="page-50-1"></span>**B.1.4 Added Constraints in R24-11**

[\[CP\\_SWS\\_CnV2xNet\\_CONSTR\\_00001\]](#page-47-3)

<span id="page-50-2"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-50-3"></span>**B.1.6 Deleted Constraints in R24-11**

**AUTOSAR Release R23-11**

<span id="page-50-5"></span>**B.2.1 Added Specification Items in R23-11**

none

none

none

**Number Heading**

[CP\_SWS\_CnV2xNet\_00104]

<span id="page-50-0"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-51-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-51-1"></span>**B.2.3 Deleted Specification Items in R23-11**

52 of 52 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

none

none