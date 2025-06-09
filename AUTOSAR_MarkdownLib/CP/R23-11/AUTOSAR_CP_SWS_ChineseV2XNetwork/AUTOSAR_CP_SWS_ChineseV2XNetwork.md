**Document Title** Specification of Chinese

**Document Change History**

1 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 991

Vehicle-2-X Network

• No content changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-16-0) 17

3 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

[8.1 Imported types](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 Type definitions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.1 CnV2xNet\\_TxParamsType](#page-16-3) . . . . . . . . . . . . . . . . . . . . 17 [8.2.2 CnV2xNet\\_TxParamsPresenceType](#page-17-0) . . . . . . . . . . . . . . . 18 [8.2.3 CnV2xNet\\_RxParamsType](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [8.2.4 CnV2xNet\\_RxParamsPresenceType](#page-18-1) . . . . . . . . . . . . . . . 19 [8.2.5 CnV2x\\_Layer2IdType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.6 CnV2x\\_PPPPType](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.7 CnV2x\\_NetworkProtocolType](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [8.2.8 CnV2x\\_TrafficPeriodType](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [8.2.9 CnV2x\\_CbrType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[7.1 General Functionality](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Message Transmission](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Message Reception](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Layer-2 ID selection](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.5 Error Classification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5.1 Development Errors](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5.2 Runtime Errors](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.3 Transient Faults](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.4 Production Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.5 Extended Production Errors](#page-15-3) . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-10-1) . . . . . . . . . . . . . . . . . . . 11 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-10-2) . . . . . . . . . . . . . . . . . . . 11 [5.3 AUTOSAR Ethernet Interface \(EthIf\)](#page-10-3) . . . . . . . . . . . . . . . . . . . . 11 [5.4 AUTOSAR Chinese Vehicle-2-X Message \(CnV2xMsg\)](#page-10-4) . . . . . . . . . . 11

[1.1 Architecture Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Functional Overview](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[8.2.10 CnV2x\\_MaxDataRateType](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [8.2.11 CnV2x\\_NetTxResultType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Function definition](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 CnV2xNet\\_Init](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 CnV2xNet\\_GetVersionInfo](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 CnV2xNet\\_Transmit](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 CnV2xNet\\_PrepareAppLayerIdChange](#page-25-0) . . . . . . . . . . . . . 26 [8.3.5 CnV2xNet\\_CommitAppLayerIdChange](#page-26-0) . . . . . . . . . . . . . 27 [8.3.6 CnV2xNet\\_AbortAppLayerIdChange](#page-26-1) . . . . . . . . . . . . . . . 27 [8.4 Callback notifications](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.1 CnV2xNet\\_RxIndication](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.2 CnV2xNet\\_TxConfirmation](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.5 Scheduled functions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.5.1 CnV2xNetMainFunction](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [8.6 Expected interfaces](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6.1 Mandatory interfaces](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.6.2 Optional interfaces](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31

[9 Sequence diagrams](#page-31-0) 32

[10 Configuration specification](#page-33-0) 34

[A Not applicable requirements](#page-37-0) 38

[B Change history of AUTOSAR traceable items](#page-38-0) 39

4 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

[lease R23-11](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [B.1.1 Added Specification Items in R23-11](#page-38-2) . . . . . . . . . . . . . . . 39 [B.1.2 Changed Specification Items in R23-11](#page-38-3) . . . . . . . . . . . . . 39 [B.1.3 Deleted Specification Items in R23-11](#page-38-4) . . . . . . . . . . . . . . 39

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-38-1)

[9.1 RxIndication](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.2 Transmission](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[10.1 Containers and configuration parameters](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [10.1.1 Variant](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.1.2 CnV2xNet](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.1.3 CnV2xNetGeneral](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . . . 34

5 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Known Limitations**

<span id="page-5-0"></span>**1 Introduction and functional overview**

Basic Software module Chinese Vehicle-2-X Network (CnV2xNet).

(EthIf) forms the Chinese V2X stack within the AUTOSAR architecture.

assumed that the reader is familiar with these standards.

are explained in chapter [1.2](#page-5-2) and chapter [7](#page-12-0) of this document.

<span id="page-5-1"></span>**1.1 Architecture Overview**

ware architecture is shown in below.

<span id="page-5-2"></span>**1.2 Functional Overview**

This document specifies the functionality, APIs and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Network (CnV2xNet) together with the Chinese Vehicle-2- X Message (CnV2xMsg), Chinese Vehicle-2-X Management (CnV2xMgt), Chinese Vehicle-2-X Security (CnV2xSec) and AUTOSAR BSW module Ethernet Interface

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-8-2) [\[2\]](#page-8-3). It is

CnV2xNet module provides services to upper module CnV2xMsg to transmit or receive V2X messages (i.e. DSMP SDUs), and gets services from the EthIf module to realize the data exchanging with LTE-V2X hardware. It also responsible for source Layer-2 address and destination layer-2 address selection and maintain QoS related mapping relationships between upper layer and lower layer from protocol perspective, the details

Positioning of the CnV2xNet module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xNet scope**

The functionality of CnV2xNet module should comply with the standard of Chinese LTE-V2X based Network protocol [\[2\]](#page-8-3) and Technical Requirements of Vehicular Com-

6 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

munication System based on LTE-V2X Direct Communication [\[1\]](#page-8-2). The module provides services to the upper CnV2xMsg module specified in [\[3\]](#page-8-4) for data transmission and reception. In order to communicate with LTE-V2X hardware to realize packet transport

From protocol perspective, CnV2xNet module includes DSMP sub-layer and Adaptation sub-layer. Adaptation sub-layer provides parameter adaptation function between LTE-V2X access layer and DSMP sub-layer. DSMP sub-layer is responsible for ex-

CnV2xNet module function also includes: mapping between application layer identifier and destination layer-2 ID, generation/change/maintenance of the source layer-2 ID, mapping between the unicast/multicast address and the layer-2 ID, mapping between the message priority and PPPP, indicating the service period to the lower layer, indicating the channel busy rate or maximum data rate to the upper layer, and so on.

7 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

services, it relies on the lower EthIf module [\[4\]](#page-8-5).

changing data with message layer and Adaptation layer.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

API Application programming Interface

C-V2X Cellular based Vehicle to Everything

DSMP Dedicated Short Message Protocol EcuM Electronic Control Unit Manager

PPPP ProSe Per-Packet Priority

CnV2xMsg Chinese Vehicle-2-X Message CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security DEM Diagnostic Event Manager DET Default Error Tracer

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

8 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Abbreviation / Acronym: Description:**

BSW Basic Software BSM Basic safety Message

IF Interface

<span id="page-8-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

<span id="page-8-5"></span>[4] Specification of Ethernet Interface

<span id="page-8-6"></span>[5] Specification of Default Error Tracer

<span id="page-8-7"></span>[6] Specification of ECU State Manager

<span id="page-8-4"></span>[3] Specification of Chinese Vehicle-2-X Message AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

communication

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-2"></span>[1] GB/T:Technical requirements and test methods of vehicular communication sys-

<span id="page-8-3"></span>[2] YD/T 3707-2020:Technical requirements of network layer of LTE-based vehicular

9 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

tem based on LTE-V2X direct communication (Draft Edition:2022-04-01)

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

Wireless communication supports LTE-V2X only. Other cellular based wireless communication can be extended in future release of AUTOSAR standard. CnV2xNet module support non-IP (i.e. DSMP) transmission only and mainly focus on broadcast based packet transport services in R20-11. The V2X modules follow the guidance regarding the Day-1 V2X allocations defined in [\[1\]](#page-8-2) [\[2\]](#page-8-3), which are by NTCAS and CCSA respec-

10 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-9-1"></span>**4.1 Limitations**

tively.

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-10-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

<span id="page-10-3"></span>**5.3 AUTOSAR Ethernet Interface (EthIf)**

function of DET Module [\[5\]](#page-8-6).

[8.3.1](#page-22-2) in this document.

CnV2xMsg Module.

optional for the realization of CnV2xNet module and services.

This section describes the relations of CnV2xNet module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or

In development mode, CnV2xNet module reports errors through the Det\_ReportError

The EcuM [\[6\]](#page-8-7) initializes the CnV2xNet module by calling CnV2xNet\_Init specified in

CnV2xMsg is the upper layer module of CnV2xNet module. The callback services called by CnV2xNet module are declared and placed inside the CnV2xMsg module. These callbacks provide receive indication and transmit confirmation services for the

11 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

The Ethernet Interface [\[4\]](#page-8-5) is the lower layer module of CnV2xNet module.

<span id="page-10-4"></span>**5.4 AUTOSAR Chinese Vehicle-2-X Message (CnV2xMsg)**

[\[CP\\_SWS\\_CnV2xNet\\_00100\]](#page-12-3) [\[CP\\_SWS\\_CnV2xNet\\_00101\]](#page-12-4) [\[CP\\_SWS\\_CnV2xNet\\_00102\]](#page-12-5) [\[CP\\_SWS\\_CnV2xNet\\_00103\]](#page-12-6) [\[CP\\_SWS\\_CnV2xNet\\_00104\]](#page-12-7) [\[CP\\_SWS\\_CnV2xNet\\_00105\]](#page-12-8) [\[CP\\_SWS\\_CnV2xNet\\_00106\]](#page-12-9) [\[CP\\_SWS\\_CnV2xNet\\_00109\]](#page-12-10) [\[CP\\_SWS\\_CnV2xNet\\_00110\]](#page-12-11) [\[CP\\_SWS\\_CnV2xNet\\_00111\]](#page-13-2) [\[CP\\_SWS\\_CnV2xNet\\_00113\]](#page-13-3) [\[CP\\_SWS\\_CnV2xNet\\_00114\]](#page-13-4) [\[CP\\_SWS\\_CnV2xNet\\_00115\]](#page-13-5) [\[CP\\_SWS\\_CnV2xNet\\_00116\]](#page-13-6) [\[CP\\_SWS\\_CnV2xNet\\_01002\]](#page-16-4) [\[CP\\_SWS\\_CnV2xNet\\_01003\]](#page-17-1) [\[CP\\_SWS\\_CnV2xNet\\_01004\]](#page-18-2) [\[CP\\_SWS\\_CnV2xNet\\_01006\]](#page-19-2) [\[CP\\_SWS\\_CnV2xNet\\_01007\]](#page-19-3) [\[CP\\_SWS\\_CnV2xNet\\_01008\]](#page-20-2) [\[CP\\_SWS\\_CnV2xNet\\_01009\]](#page-20-3) [\[CP\\_SWS\\_CnV2xNet\\_01010\]](#page-21-2) [\[CP\\_SWS\\_CnV2xNet\\_01011\]](#page-21-3) [\[CP\\_SWS\\_CnV2xNet\\_01012\]](#page-22-3) [\[CP\\_SWS\\_CnV2xNet\\_02001\]](#page-22-4) [\[CP\\_SWS\\_CnV2xNet\\_02003\]](#page-23-1) [\[CP\\_SWS\\_CnV2xNet\\_02005\]](#page-24-1) [\[CP\\_SWS\\_CnV2xNet\\_02009\]](#page-25-1) [\[CP\\_SWS\\_CnV2xNet\\_02012\]](#page-26-2) [\[CP\\_SWS\\_CnV2xNet\\_02015\]](#page-26-3) [\[CP\\_SWS\\_CnV2xNet\\_02018\]](#page-27-2) [\[CP\\_SWS\\_CnV2xNet\\_02019\]](#page-28-1) [\[CP\\_SWS\\_CnV2xNet\\_02020\]](#page-29-4)

[\[CP\\_SWS\\_CnV2xNet\\_00119\]](#page-13-7) [\[CP\\_SWS\\_CnV2xNet\\_00120\]](#page-14-2) [\[CP\\_SWS\\_CnV2xNet\\_00121\]](#page-14-3)

[\[CP\\_SWS\\_CnV2xNet\\_00108\]](#page-12-12) [\[CP\\_SWS\\_CnV2xNet\\_00117\]](#page-13-8)

[\[CP\\_SWS\\_CnV2xNet\\_00118\]](#page-13-9)

[\[CP\\_SWS\\_CnV2xNet\\_00112\]](#page-13-10)

[\[CP\\_SWS\\_CnV2xNet\\_00122\]](#page-14-4) [\[CP\\_SWS\\_CnV2xNet\\_00123\]](#page-14-5) [\[CP\\_SWS\\_CnV2xNet\\_00124\]](#page-14-6) [\[CP\\_SWS\\_CnV2xNet\\_00125\]](#page-14-7)

[\[SWS\\_CnV2xNet\\_03001\]](#page-33-5)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-11-5"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-11-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-11-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-11-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-11-6"></span>**[CP\_SRS\_CnV2X\_-**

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

**Table 6.1: RequirementsTracing**

12 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

in order to support privacy

pre-compile configuration

PPPP

<span id="page-11-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-3"></span>**[CP\_SWS\_CnV2xNet\_00100]**{DRAFT} dThe CnV2xNet module shall implement the network Layer protocols defined in [\[2\]](#page-8-3) unless specified otherwise in this document.c

<span id="page-12-4"></span>**[CP\_SWS\_CnV2xNet\_00101]**{DRAFT} dThe network protocol shall meet the network

<span id="page-12-5"></span>**[CP\_SWS\_CnV2xNet\_00102]**{DRAFT} dThe CnV2xNet Module shall encapsulate the payload from the CnV2xMsg module with a DSMP header and Adaptation layer header

<span id="page-12-6"></span>**[CP\_SWS\_CnV2xNet\_00103]**{DRAFT} dThe CnV2xNet module shall provide the API CnV2xNet\_Transmit () to enable transmit requests from the CnV2xMsg module.c*[\(CP\\_-](#page-11-1)*

<span id="page-12-7"></span>**[CP\_SWS\_CnV2xNet\_00104]**{DRAFT} dThe CnV2xNet module shall use EthIf\_ProvideTxBuffer to acquire a buffer within the C-V2X Driver for a V2X Packet to be transmitted. This has to be done during the CnV2xNet\_Transmit context.c

<span id="page-12-8"></span>**[CP\_SWS\_CnV2xNet\_00105]**{DRAFT} dThe CnV2xNet module shall only support DSMP based service to CnV2xMsg Module, and employ DSMP and Adaptation layer

<span id="page-12-9"></span>**[CP\_SWS\_CnV2xNet\_00106]**{DRAFT} dThe DSMP protocol version shall be set to

<span id="page-12-12"></span>**[CP\_SWS\_CnV2xNet\_00108]**{DRAFT} dThe CnV2xNet module shall select a PPPP value for a V2X packet to be transmitted based on Priority indicated in CnV2xNet\_Transmit () and the mapping relationship defined in Table A.2 of [\[2\]](#page-8-3).c*[\(CP\\_-](#page-11-2)*

<span id="page-12-10"></span>**[CP\_SWS\_CnV2xNet\_00109]**{DRAFT} dThe CnV2xNet module shall provide traffic period indicated in CnV2xNet\_Transmit () (if provided by CnV2xMsg Module) to lower

<span id="page-12-11"></span>**[CP\_SWS\_CnV2xNet\_00110]**{DRAFT} dThe CnV2xNet module shall provide transmission parameters to the C-V2X Driver for a V2X Packet to be transmitted via an API call to EthIf\_SetBufCv2xPC5TxParams. This has to be done during the

13 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

layer using EthIf\_SetBufCv2xPC5TxParams().c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

CnV2xNet\_Transmit context.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

layer related requirements defined in [\[1\]](#page-8-2).c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-12-1"></span>**7.1 General Functionality**

as per [\[2\]](#page-8-3).c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-12-2"></span>**7.2 Message Transmission**

headers.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

zero.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*[SRS\\_CnV2X\\_00403\)](#page-11-2)*

*[SRS\\_CnV2X\\_00401\)](#page-11-1)*

*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-13-2"></span>**[CP\_SWS\_CnV2xNet\_00111]**{DRAFT} dThe CnV2xNet module shall transmit packets using the EthIf\_Transmit () provided by the EthIf Module. This has to be done during

<span id="page-13-10"></span>**[CP\_SWS\_CnV2xNet\_00112]**{DRAFT} dThe CnV2xNet module shall suspend transmission of V2X packet when a pseudonym certificate changes is in preparation.c*[\(CP\\_-](#page-11-3)*

<span id="page-13-3"></span>**[CP\_SWS\_CnV2xNet\_00113]**{DRAFT} dIf the configuration parameter CnV2xNet\_TxConfirmation is enabled, the CnV2xNet module shall provide information about the status of the transmission with an associated ID (generated by the CnV2xMsg module and handed down to track the status of the packet) the CnV2xMsg Module via the CnV2xMsg\_TxConfirmation () (for details see chapter 8.4.1 in [\[3\]](#page-8-4)

NOTE: A dedicated EtherType value can be considered for Chinese V2X network layer during in-vehicle communication. It is up to implementation for whether a private value

<span id="page-13-4"></span>**[CP\_SWS\_CnV2xNet\_00114]**{DRAFT} dThe CnV2xNet module shall create a unique TransactionId for each received packet. This TransactionId is handed up to track the

<span id="page-13-5"></span>**[CP\_SWS\_CnV2xNet\_00115]**{DRAFT} dThe CnV2xNet module shall indicate received packets via the CnV2xMsg\_RxIndication () callback to the CnV2xMsg module.c

<span id="page-13-6"></span>**[CP\_SWS\_CnV2xNet\_00116]**{DRAFT} dThe CnV2xNet module shall get the reception status of a received packet during the CnV2xNet\_RxIndication () from the EthIf module with a call to EthIf\_GetBufCv2xPC5RxParams ().c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-13-8"></span>**[CP\_SWS\_CnV2xNet\_00117]**{DRAFT} dThe CnV2xNet module shall map PPPP indicated in CnV2xNet\_RxIndication () to priority and provides to upper layer through

<span id="page-13-9"></span>**[CP\_SWS\_CnV2xNet\_00118]**{DRAFT} dThe CnV2xNet module shall provide the received CBR or max data rate indicated in CnV2xNet\_RxIndication () to upper layer

<span id="page-13-7"></span>**[CP\_SWS\_CnV2xNet\_00119]**{DRAFT} dThe CnV2xNet module shall implement the source Layer-2 ID and destination Layer-2 ID selection and maintenance.c*[\(CP\\_SRS\\_-](#page-11-5)*

14 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

received packets and is used for verification.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

CnV2xMsg\_RxIndication ().c*[\(CP\\_SRS\\_CnV2X\\_00403\)](#page-11-2)*

through CnV2xMsg\_RxIndication ().c*[\(CP\\_SRS\\_CnV2X\\_00404\)](#page-11-4)*

the CnV2xNet\_Transmit context.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*[SRS\\_CnV2X\\_00605\)](#page-11-3)*

)callback.c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

or a registered value is used.

<span id="page-13-0"></span>**7.3 Message Reception**

*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-13-1"></span>**7.4 Layer-2 ID selection**

*[CnV2X\\_00402\)](#page-11-5)*

<span id="page-14-2"></span>**[CP\_SWS\_CnV2xNet\_00120]**{DRAFT} dThe CnV2xNet module shall randomly select a source layer-2 ID within [0x010001, 0xFFFFFE] during initialization as per [\[1\]](#page-8-2). It shall randomly reselect the source layer-2 ID during the application layer ID changing

<span id="page-14-3"></span>**[CP\_SWS\_CnV2xNet\_00121]**{DRAFT} dThe CnV2xNet module shall select a destination layer-2 ID for a V2X packet to be transmitted based on Aid indicated in CnV2xNet\_Transmit () and the mapping relationship defined in Table 3 of [\[1\]](#page-8-2).c*[\(CP\\_-](#page-11-5)*

<span id="page-14-4"></span>**[CP\_SWS\_CnV2xNet\_00122]**{DRAFT} dThe CnV2xNet shall perform the changing of the source Layer-2 ID in two phases, which consist of the prepare phase and the commit/abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be performed.

<span id="page-14-5"></span>**[CP\_SWS\_CnV2xNet\_00123]**{DRAFT} dIn the prepare phase, the API

<span id="page-14-6"></span>**[CP\_SWS\_CnV2xNet\_00124]**{DRAFT} dIn the commit phase, the API

<span id="page-14-7"></span>**[CP\_SWS\_CnV2xNet\_00125]**{DRAFT} dIn the commit phase, the API

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

**[CP\_SWS\_CnV2xNet\_00126]**{DRAFT} **Development Error Types** dThe following table lists development errors that shall be distinguished by the CnV2xNet module. CnV2xNet shall report them to the DET, if development error detection

15 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Otherwise, the abort phase shall be triggered.c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-11-6)*

CnV2xNet\_PrepareAppLayerIdChange() shall be called by CnV2xMsg.

CnV2xNet\_CommitAppLayerIdChange() shall be called by CnV2xMsg.

CnV2xNet\_CommitAppLayerIdChange() shall be called by CnV2xMsg.

and related error code. For development errors, a value is defined.

context.c*[\(CP\\_SRS\\_CnV2X\\_00402\)](#page-11-5)*

*[SRS\\_CnV2X\\_00402\)](#page-11-5)*

c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-11-6)*

c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-11-6)*

c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-11-6)*

<span id="page-14-0"></span>**7.5 Error Classification**

<span id="page-14-1"></span>**7.5.1 Development Errors**

(CnV2xNetDevErrorDetect) is enabledc*()*

CNV2XNET\_E\_PARAM 0x01

CNV2XNET\_E\_UNINIT 0x03

*Type of error Related error code Value [hex]*

API service called with invalid pointer CNV2XNET\_E\_PARAM\_POINTER 0x02

CnV2xNet initialization failed CNV2XNET\_E\_INIT\_FAILED 0x04

**Table 7.1: Development Error Types for CnV2xNet**

16 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

API service called with invalid

API function called before the CnV2xNet module has been fully

<span id="page-15-0"></span>**7.5.2 Runtime Errors**

<span id="page-15-1"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-15-2"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-15-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

parameter

initialized

<span id="page-16-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

CnV2xMsg CnV2xMsg.h CnV2xMsg\_RxParamsPresenceType (draft)

CV2x CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5RxParamIdType (draft)

Eth\_GeneralTypes.h Eth\_FrameType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

Eth Eth\_GeneralTypes.h Eth\_BufIdxType

Std Std\_Types.h Std\_ReturnType

**[CP\_SWS\_CnV2xNet\_01001] Definition of imported datatypes of module CnV2x**

CnV2xMsg.h CnV2xMsg\_RxParamsType (draft)

<span id="page-16-4"></span>**[CP\_SWS\_CnV2xNet\_01002]**{DRAFT} **Definition of datatype CnV2xNet\_Tx**

*Type* [CnV2xNet\\_TxParamsPresenceType](#page-17-2) *Comment* Mark optional child present or not

*Type* [CnV2x\\_NetworkProtocolType](#page-20-4)

*Comment* Priority of V2X-CN message

*Comment* The value of the AID (Application Identifier)

5

17 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Comment* Network layer protocol type. Value 4 is used for DSMP protocol and

other values are reserved.

CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5TxParamIdType (draft)

<span id="page-16-1"></span>**8.1 Imported types**

<span id="page-16-2"></span>**8.2 Type definitions**

*Kind* Structure

**ParamsType** d

*Elements*

<span id="page-16-3"></span>**8.2.1 CnV2xNet\_TxParamsType**

*Name* CnV2xNet\_TxParamsType (draft)

Aid

<span id="page-16-5"></span>presence

ProtocolType

priority

*Type* uint64

*Type* uint8

**Net** d

c*()*

4

*Comment* Source Layer 2 ID of V2X-CN packet(24-bit)

*Comment* Destination Layer-2 ID of V2X-CN packet(24-bit)

pseudonymCount16.

*Comment* The order of the Application layer Id Changed. This value is created in

the CnV2xMsg module and shall be mapped with parameter

*Type* [CnV2x\\_Layer2IdType](#page-19-4)

*Type* [CnV2x\\_Layer2IdType](#page-19-4)

*Type* [CnV2x\\_TrafficPeriodType](#page-20-5) *Comment* Indicate Traffic Period

*Comment* Ptr of Dsmp header Extension

*Comment* Length of Dsmp header Extension

<span id="page-17-1"></span>**[CP\_SWS\_CnV2xNet\_01003]**{DRAFT} **Definition of datatype CnV2xNet\_Tx**

*Kind Name Mask Description*

18 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

bit SourceLayer2Id 0x08 Bit 3: Optional child present bit DestinationLayer2Id 0x04 Bit 2: Optional child present bit TrafficPeriod 0x02 Bit 1: Optional child present

bit DsmpHeaderExtension 0x01 Bit 0 (LSB): Optional child( Dsmp

<span id="page-17-2"></span>HeaderExtensionPtr and Dsmp HeaderExtensionLength )

present

SourceLayer2Id

DestinationLayer2Id

AppLayerIdChangedCount16 *Type* uint16

DsmpHeaderExtensionPtr *Type* uint8\*

DsmpHeaderExtensionLength *Type* uint16

*Description* Wraps Message layer parameters from CnV2xMsg **Tags:** atp.Status=draft

<span id="page-17-0"></span>**8.2.2 CnV2xNet\_TxParamsPresenceType**

*Name* CnV2xNet\_TxParamsPresenceType (draft)

*Description* Presence flags for CnV2xNet\_TxParamsType **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

**ParamsPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Elements*

TrafficPeriod

<span id="page-18-2"></span>**[CP\_SWS\_CnV2xNet\_01004]**{DRAFT} **Definition of datatype CnV2xNet\_Rx**

*Type* [CnV2xNet\\_RxParamsPresenceType](#page-18-3) *Comment* Mark optional child present or not

*Comment* Source Layer 2 ID of V2X-CN packet(24bit)

*Comment* Destination Layer 2 ID of V2X-CN packet(24bit)

*Type* [CnV2x\\_Layer2IdType](#page-19-4)

*Type* [CnV2x\\_Layer2IdType](#page-19-4)

*Type* [CnV2x\\_PPPPType](#page-19-5) *Comment* ProSe per-packet priority

*Type* [CnV2x\\_CbrType](#page-21-4) *Comment* Channel busy rate

*Comment* Max data rate

*Type* [CnV2x\\_MaxDataRateType](#page-21-5)

*Description* Structure containing Access layer parameters related to a received C-V2X packet.

**[CP\_SWS\_CnV2xNet\_01005]**{DRAFT} **Definition of datatype CnV2xNet\_Rx**

*Kind Name Mask Description*

<span id="page-18-3"></span>5

19 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

bit Cbr 0x02 Bit 1: Optional child present

present

bit maxDataRate 0x01 Bit 0 (LSB): Optional child

<span id="page-18-0"></span>**8.2.3 CnV2xNet\_RxParamsType**

*Name* CnV2xNet\_RxParamsType (draft)

presence

pppp

cbr

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

**ParamsPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Elements*

MaxDataRate

<span id="page-18-1"></span>**8.2.4 CnV2xNet\_RxParamsPresenceType**

*Name* CnV2xNet\_RxParamsPresenceType (draft)

**Tags:** atp.Status=draft

Sourcelayer2Id

DestinationLayer2Id

**ParamsType** d

*Elements*

*Kind* Structure

4

<span id="page-19-2"></span>**[CP\_SWS\_CnV2xNet\_01006]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-19-3"></span>**[CP\_SWS\_CnV2xNet\_01007]**{DRAFT} **Definition of datatype CnV2x\_PPPPType** d

20 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Description* Presence flags for CnV2xNet\_RxParamsType **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

<span id="page-19-0"></span>**8.2.5 CnV2x\_Layer2IdType**

*Name* CnV2x\_Layer2IdType (draft)

*Description* The Layer 2 Id (24bit)

*Available via* CnV2x\_GeneralTypes.h

*Name* CnV2x\_PPPPType (draft)

*Available via* CnV2x\_GeneralTypes.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Description* Prose per-packet priority of V2X message **Tags:** atp.Status=draft

*Range* 0..16777215 – –

*Range* 1..8 – –

<span id="page-19-5"></span><span id="page-19-4"></span>**Tags:** atp.Status=draft

**V2x\_Layer2IdType** d

*Kind* Type *Derived from* uint32

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-19-1"></span>**8.2.6 CnV2x\_PPPPType**

*Kind* Type *Derived from* uint8

c*()*

<span id="page-20-4"></span>0x04 DSMP protocol type

<span id="page-20-5"></span>0x00 Traffic Period: 20ms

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

<span id="page-20-2"></span>**[CP\_SWS\_CnV2xNet\_01008]**{DRAFT} **Definition of datatype CnV2x\_NetworkPro-**

<span id="page-20-3"></span>**[CP\_SWS\_CnV2xNet\_01009]**{DRAFT} **Definition of datatype CnV2x\_TrafficPeriod**

5

21 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-20-0"></span>**8.2.7 CnV2x\_NetworkProtocolType**

*Name* CnV2x\_NetworkProtocolType (draft)

PROTOCOL

*Description* Enumeration Type as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

**tocolType** d

**Type** d

*Range*

*Kind* Type *Derived from* uint8

*Range* CNV2X\_DSMP\_

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Kind* Type *Derived from* uint8

*Available via* CnV2x\_GeneralTypes.h

<span id="page-20-1"></span>**8.2.8 CnV2x\_TrafficPeriodType**

*Name* CnV2x\_TrafficPeriodType (draft)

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

4

<span id="page-21-2"></span>**[CP\_SWS\_CnV2xNet\_01010]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-21-3"></span>**[CP\_SWS\_CnV2xNet\_01011]**{DRAFT} **Definition of ImplementationDataType Cn**

22 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Description* Enumeration Type as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Range* 0..100 – –

*Range* 0..1585200 – –

<span id="page-21-5"></span>**Tags:** atp.Status=draft

<span id="page-21-4"></span>**Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

*Name* CnV2x\_CbrType (draft)

*Description* Channel busy rate %

*Available via* CnV2x\_GeneralTypes.h

<span id="page-21-1"></span>**8.2.10 CnV2x\_MaxDataRateType**

*Description* Max date Rate uint: bps

*Available via* CnV2x\_GeneralTypes.h

*Name* CnV2x\_MaxDataRateType (draft)

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-21-0"></span>**8.2.9 CnV2x\_CbrType**

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

**V2x\_MaxDataRateType** d

*Kind* Type *Derived from* uint32

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

**V2x\_CbrType** d

<span id="page-22-3"></span>**[CP\_SWS\_CnV2xNet\_01012]**{DRAFT} **Definition of datatype CnV2x\_NetTxResult**

<span id="page-22-5"></span>0x00 –

CNV2X\_NETTX\_E\_AID 0x02 transmit has been rejected due to

CNV2X\_NETTX\_E\_TP 0x07 transmit has been rejected due to

<span id="page-22-4"></span>**[CP\_SWS\_CnV2xNet\_02001]**{DRAFT} **Definition of API function CnV2xNet\_Init** d

5

23 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-22-7"></span>0x01 Traffic Period: 50ms

unsupported AID

unsupported priority

maximum length exceedance

uncorrected source Layer 2 ID

unsupported traffic period

unspecified reasons

uncorrected destination Layer 2 ID

<span id="page-22-8"></span>0x03 transmit has been rejected due to

0x04 transmit has been rejected due to

0x05 transmit has been rejected due to

<span id="page-22-12"></span>0x06 transmit has been rejected due to

0x08 transmit has been rejected due to

<span id="page-22-0"></span>**8.2.11 CnV2x\_NetTxResultType**

*Kind* Type *Derived from* uint8

*Name* CnV2x\_NetTxResultType (draft)

<span id="page-22-6"></span>CNV2X\_NETTX\_ ACCEPTED

CNV2X\_NETTX\_E\_ MAXSDUSIZEOVF

CNV2X\_NETTX\_E\_ PRTOCOLTYPE

<span id="page-22-9"></span>CNV2X\_NETTX\_E\_ PRIORITY

<span id="page-22-10"></span>CNV2X\_NETTX\_E\_ LAYER2ID\_S

<span id="page-22-11"></span>CNV2X\_NETTX\_E\_ LAYER2ID\_D

<span id="page-22-13"></span>CNV2X\_NETTX\_E\_ UNSPECIFIED

*Description* Return Types of API CnV2xNet\_Transmit. **Tags:** atp.Status=draft

*Available via* CnV2x\_GeneralTypes.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-22-1"></span>**8.3 Function definition**

*Service Name* CnV2xNet\_Init (draft) *Syntax* void CnV2xNet\_Init (

)

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer

<span id="page-22-2"></span>**8.3.1 CnV2xNet\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Type** d

*Range*

4

**[CP\_SWS\_CnV2xNet\_02030]**{DRAFT} dThe CfgPtr must be a Null pointer and as a

**[CP\_SWS\_CnV2xNet\_02002]**{DRAFT} dIf development error detection is enabled: The function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise the development error

<span id="page-23-1"></span>**[CP\_SWS\_CnV2xNet\_02003]**{DRAFT} **Definition of API function CnV2xNet\_Get**

*Parameters (in)* VersionInfoPtr Pointer to where to store the version information of this module.

**[CP\_SWS\_CnV2xNet\_02004]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the

24 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

function shall raise the development error CNV2XNET\_E\_PARAM\_POINTER.c*()*

Std\_VersionInfoType\* VersionInfoPtr

rationale, that initialization at runtime (post build init) is not possible.c*()*

*Return value* None

*Available via* CnV2xNet.h

CNV2XNET\_E\_INIT\_FAILED.c*()*

<span id="page-23-0"></span>**8.3.2 CnV2xNet\_GetVersionInfo**

*Service Name* CnV2xNet\_GetVersionInfo (draft) *Syntax* void CnV2xNet\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

**VersionInfo** d

*Service ID [hex]* 0x2

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Description* Initialize the CnV2xNet module

**Tags:** atp.Status=draft

by the CnV2xMsg module and is used later to indicate the status of the transmission of the message having this ID to the CnV2x

CNV2X\_NETTX\_E\_MAXSDUSIZEOVFL transmit has been rejected due to maximum length exceedance [CNV2X\\_NETTX\\_E\\_AID](#page-22-7) transmit has been rejected due to unsupported AID

[CNV2X\\_NETTX\\_E\\_PRTOCOLTYPE](#page-22-8) transmit has been rejected due to unsupported protocol type [CNV2X\\_NETTX\\_E\\_PRIORITY](#page-22-9) transmit has been rejected due to unsupported priority [CNV2X\\_NETTX\\_E\\_LAYER2ID\\_S](#page-22-10) transmit has been rejected due

[CNV2X\\_NETTX\\_E\\_LAYER2ID\\_D](#page-22-11) transmit has been rejected due to uncorrected destination Layer 2 ID [CNV2X\\_NETTX\\_E\\_TP](#page-22-12) transmit has been rejected due to unsupported traffic period [CNV2X\\_NETTX\\_E\\_UNSPECIFIED](#page-22-13) transmit has been rejected due

<span id="page-24-1"></span>**[CP\_SWS\_CnV2xNet\_02005]**{DRAFT}**Definition of API function CnV2xNet\_Trans-**

TransactionId16 ID identifying the payload to be transmitted. This ID is generated

TxParams Structure containing all the Network layer parameters used for

to uncorrected source Layer 2 ID

to unspecified reasons

*Description* This API is called by the CvxMsgCN module to request sending a Network Layer V2X PDU to

**[CP\_SWS\_CnV2xNet\_02006]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CNV2XNET\_E\_UNINIT otherwise

**[CP\_SWS\_CnV2xNet\_02007]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter TxParams for being valid. If the check fails, the function shall raise the development error CNV2XNET\_E\_PARAM\_POINTER otherwise (if

25 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Msg module.

Length Length of the data pointed by DataPtr.

*Return value* [CnV2x\\_NetTxResultType](#page-22-5) [CNV2X\\_NETTX\\_ACCEPTED](#page-22-6) if no error occurred.

the transmit request.

DataPtr Payload of the Message Layer packet to be transmitted

[const CnV2xNet\\_TxParamsType\\*](#page-16-5) TxParams,

<span id="page-24-0"></span>**8.3.3 CnV2xNet\_Transmit**

*Service ID [hex]* 0x3

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

(if DET is disabled) return E\_NOT\_OK.c*()*

DET is disabled) return E\_NOT\_OK.c*()*

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* CnV2xNet\_Transmit (draft)

)

*Syntax* [CnV2x\\_NetTxResultType](#page-22-5) CnV2xNet\_Transmit (

uint16 Length, const uint8\* DataPtr

the peer Network entity. **Tags:** atp.Status=draft

uint16 TransactionId16,

**mit** d

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

**[CP\_SWS\_CnV2xNet\_02008]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development error CNV2XNET\_E\_PARAM\_POINTER otherwise (if

<span id="page-25-1"></span>**[CP\_SWS\_CnV2xNet\_02009]**{DRAFT} **Definition of API function CnV2xNet\_Pre-**

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed

*Description* By this API primitive the CnV2xNet module gets an indication that Application Layer Id is about to change and hereby source Layer-2 ID is about to be changed.

**[CP\_SWS\_CnV2xNet\_02010]**{DRAFT} dThe function shall prepare the setting of

**[CP\_SWS\_CnV2xNet\_02011]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CNV2XNET\_E\_UNINIT otherwise

26 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

DET is disabled) return E\_NOT\_OK.c*()*

**pareAppLayerIdChange** d

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-25-0"></span>**8.3.4 CnV2xNet\_PrepareAppLayerIdChange**

*Service Name* CnV2xNet\_PrepareAppLayerIdChange (draft)

)

*Syntax* Std\_ReturnType CnV2xNet\_PrepareAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

source Layer-2 ID used for packet transmission.c*()*

(if DET is disabled) return E\_NOT\_OK.c*()*

Count16

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

<span id="page-26-0"></span>**8.3.5 CnV2xNet\_CommitAppLayerIdChange**

*Service Name* CnV2xNet\_CommitAppLayerIdChange (draft)

)

*Syntax* Std\_ReturnType CnV2xNet\_CommitAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

Count16

**mitAppLayerIdChange** d

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

(if DET is disabled) return E\_NOT\_OK.c*()*

API call to CnV2xNet\_PrepareAppLayerIdChange.

*Service Name* CnV2xNet\_AbortAppLayerIdChange (draft)

)

*Syntax* Std\_ReturnType CnV2xNet\_AbortAppLayerIdChange ( uint8 TransmissionClass, uint16 ApplayerIdChangedCount16

<span id="page-26-1"></span>**8.3.6 CnV2xNet\_AbortAppLayerIdChange**

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

**AppLayerIdChange** d

*Service ID [hex]* 0x6

Layer-2 ID.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-26-2"></span>**[CP\_SWS\_CnV2xNet\_02012]**{DRAFT} **Definition of API function CnV2xNet\_Com-**

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed *Description* The CnV2xMsg module calls this function when all modules are OK with the pseudonym certificate change and the change is to be committed.

**[CP\_SWS\_CnV2xNet\_02013]**{DRAFT} dThe function shall update the new source

**[CP\_SWS\_CnV2xNet\_02014]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CNV2XNET\_E\_UNINIT otherwise

Note: The function requires previous preparation of the pseudonym certificate via an

<span id="page-26-3"></span>**[CP\_SWS\_CnV2xNet\_02015]**{DRAFT} **Definition of API function CnV2xNet\_Abort**

5

27 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Order of the Application layer identifier changed correspond to specific message type. This count value is created in the CnV2x

4

Sec module.

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: operation failed *Description* The CnV2xMsg module calls this function when not all modules are OK with the pseudonym certificate change and the change is to be rolled back.

**[CP\_SWS\_CnV2xNet\_02016]**{DRAFT} dThe function shall roll back the prepared

**[CP\_SWS\_CnV2xNet\_02017]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check fails, the function shall raise the development error CnV2xNet\_E\_UNINIT otherwise (if

Note: The function requires previous preparation of the pseudonym certificate via an

<span id="page-27-2"></span>**[CP\_SWS\_CnV2xNet\_02018]**{DRAFT} **Definition of callback function CnV2xNet\_**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface 5

28 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

*Parameters (in)* TransmissionClass Transmission Class Indication

ApplayerIdChanged

**Tags:** atp.Status=draft

Count16

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

source Layer-2 ID change.c*()*

DET is disabled) return E\_NOT\_OK.c*()*

<span id="page-27-0"></span>**8.4 Callback notifications**

<span id="page-27-1"></span>**8.4.1 CnV2xNet\_RxIndication**

*Service Name* CnV2xNet\_RxIndication (draft) *Syntax* void CnV2xNet\_RxIndication (

)

uint8 CtrlIdx,

uint8\* DataPtr, uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr,

**RxIndication** d

*Service ID [hex]* 0x7

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

API call to CnV2xNet\_PrepareAppLayerIdChange.

4 FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

**[CP\_SWS\_CnV2xNet\_02023]**{DRAFT} dThe function CnV2xNet\_RxIndication shall get reception parameters of the C-V2X Driver for a C-V2X Packet received via an API

**[CP\_SWS\_CnV2xNet\_02024]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check

**[CP\_SWS\_CnV2xNet\_02025]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the func-

Note: Eth\_FrameType and PhysAddrPtr are not used but reserved in

<span id="page-28-1"></span>**[CP\_SWS\_CnV2xNet\_02019]**{DRAFT} **Definition of callback function CnV2xNet\_**

Interface

29 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

BufIdx Index of the buffer resource 5

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

fails, the function shall raise the development error CNV2XNET\_E\_UNINIT.c*()*

tion shall raise the development error CNV2XNET\_E\_PARAM\_POINTER.c*()*

LenByte Length of received data.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

CnV2xNet\_RxIndication.

**TxConfirmation** d

*Parameters (in)*

*Service ID [hex]* 0x8

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-0"></span>**8.4.2 CnV2xNet\_TxConfirmation**

*Service Name* CnV2xNet\_TxConfirmation (draft) *Syntax* void CnV2xNet\_TxConfirmation (

)

uint8 CtrlIdx, uint8 BufIdx

*Description* Indicates the reception of an Ethernet frame

call to EthIf\_GetBufCv2xPC5RxParams.c*()*

**Tags:** atp.Status=draft

PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

4

**[CP\_SWS\_CnV2xNet\_02026]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xNet\_Init was previously called. If the check

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-29-4"></span>**[CP\_SWS\_CnV2xNet\_02020]**{DRAFT} **Definition of scheduled function CnV2x**

*Description* Main function of the CnV2xNet module for periodical execution of protocol operations.

This section defines all external interfaces, which are required to fulfill the core func-

30 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

fails, the function shall raise the development error CNV2XNET\_E\_UNINIT.c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xNet.h

<span id="page-29-0"></span>**8.5 Scheduled functions**

<span id="page-29-1"></span>**8.5.1 CnV2xNetMainFunction**

*Service Name* CnV2xNet\_MainFunction (draft) *Syntax* void CnV2xNet\_MainFunction ( void )

**Tags:** atp.Status=draft

**Net\_MainFunction** d

*Service ID [hex]* 0x9

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

<span id="page-29-2"></span>**8.6 Expected interfaces**

<span id="page-29-3"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

*Available via* SchM\_CnV2xNet.h

c*[\(CP\\_SRS\\_CnV2X\\_00401\)](#page-11-1)*

*Description* Confirms the transmission of an Ethernet frame **Tags:** atp.Status=draft

confirmation that the V2X message with a certain ID was send successfully. This API primitive is called by the CnV2xNet module providing the data and the Network parameters of a received DSMP packet to

the Cellular V2X for a received packet. For example, this could be CBR belonging to one single packet.

Cellular V2X for a specific buffer (packet to be sent). For example, this can be the desired ProSe per-packet priority belonging to one single packet.

confirmation that the V2X message with a certain ID

was send successfully. **Tags:** atp.Status=draft

the Cellular V2X for a transmitted packet. For example, this could be transaction ID belonging to

CnV2xMsg module. **Tags:** atp.Status=draft

one single packet.

Ethernet controller.

buffer

**[CP\_SWS\_CnV2xNet\_02021] Definition of mandatory interfaces in module CnV2x**

CnV2xMsg\_RxIndication (draft) CnV2xMsg.h By this API primitive the CnV2xMsg module gets a

EthIf\_GetBufCV2xPC5RxParams EthIf.h Read out values related to the receive direction of

EthIf\_GetBufCV2xPC5TxParams EthIf.h Read out values related to the transmit direction of

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_SetBufCV2xPC5TxParams EthIf.h Set values related to the transmit direction of the

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

This section defines all external interfaces, which are required to fulfill an optional func-

**[CP\_SWS\_CnV2xNet\_02022] Definition of optional interfaces in module CnV2x**

CnV2xMsg\_TxConfirmation (draft) CnV2xMsg.h By this API primitive, the CnV2xMsg module gets a

31 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

**Net** d

c*()*

**Net** d

c*()*

<span id="page-30-0"></span>**8.6.2 Optional interfaces**

tionality of the module.

**Figure 9.1: RxIndication**

32 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-31-0"></span>**9 Sequence diagrams**

<span id="page-31-1"></span>**9.1 RxIndication**

**Figure 9.2: Transmission**

33 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-32-0"></span>**9.2 Transmission**

<span id="page-33-0"></span>**10 Configuration specification**

**SWS Item [ECUC\_CnV2xNet\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_CnV2xNet\_00002]**

**SWS Item [ECUC\_CnV2xNet\_00004] Parameter Name** CnV2xNetDevErrorDetect **Parent Container** [CnV2xNetGeneral](#page-33-6)

**Container Name** CnV2xNetGeneral **Parent Container** [CnV2xNet](#page-33-7)

**Description** Configuration of the CnV2xMsg module.

**Container Name Multiplicity Scope / Dependency**

<span id="page-33-2"></span>**10.1.1 Variant**

<span id="page-33-3"></span>**10.1.2 CnV2xNet**

**Included Containers**

PRECOMPILEc*[\(SRS\\_BSW\\_00345\)](#page-11-7)*

**Module Name** CnV2xNet

**Post-Build Variant Support** false

<span id="page-33-4"></span>**10.1.3 CnV2xNetGeneral**

**Configuration Parameters**

<span id="page-33-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-12-0) and Chapter [8.](#page-16-0)

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-33-5"></span>**[SWS\_CnV2xNet\_03001]**{DRAFT} dThe CnV2xNet module only supports VARIANT-

[CnV2xNetGeneral](#page-33-6) 1 This container contains the configuration parameters of the BSW

**Description** This container contains the configuration parameters of the BSW module CnV2xNet.

5

34 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-33-6"></span>**Tags:** atp.Status=draft

<span id="page-33-7"></span>module CnV2xNet. **Tags:** atp.Status=draft

4 **Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

35 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Description** DSMP protocol version as defined in chapter 4.3.3.1 [13] **Tags:** atp.Status=draft

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535 **Default value** 65535 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xNet\_00003] Parameter Name** CnV2xNetMainFunctionPeriod

**Parent Container** [CnV2xNetGeneral](#page-33-6)

**SWS Item [ECUC\_CnV2xNet\_00009] Parameter Name** CnV2xNetDSMPSduSize **Parent Container** [CnV2xNetGeneral](#page-33-6)

**Type** EcucIntegerParamDef

**Description** Maximum size of DSMP-SDU in [Byte]

**Tags:** atp.Status=draft

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xNet\_00008] Parameter Name** CnV2xNetDSMPprotocolVersion

**Parent Container** [CnV2xNetGeneral](#page-33-6)

**Type** EcucIntegerParamDef

4

**Pre-compile time** X All Variants

**Description** This parameter defines the schedule period of CnV2xNet\_BsmBs\_Main

**Link time** –

**Post-build time** –

**Description** When enabled, transmission status information will be forwarded to the upper layer. true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

36 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

**Description** Enable/disables the API for reading the version information of the CnV2xNet Module. true: enabled (ON) - false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Function.Unit:[s] **Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xNet\_00006] Parameter Name** CnV2xNetTxConfirmation **Parent Container** [CnV2xNetGeneral](#page-33-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xNet\_00005] Parameter Name** CnV2xNetVersionInfoApi **Parent Container** [CnV2xNetGeneral](#page-33-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xNet\_00007]**

**Parameter Name** CnV2xNetEthIfRef **Parent Container** [CnV2xNetGeneral](#page-33-6)

**Type** EcucFloatParamDef

4 **Description** This is represents the reference to the Ethernet interface taken to transmit the C-V2X

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

37 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

packets to.

**Type** Symbolic name reference to EthIfController

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Tags:** atp.Status=draft

<span id="page-37-0"></span>**A Not applicable requirements**

38 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-38-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-38-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-38-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-38-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-38-1"></span>**B.1 Traceable item history of this document according to**

39 of 39 Document ID 991: AUTOSAR\_CP\_SWS\_ChineseV2XNetwork