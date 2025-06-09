**Document Title** Specification of Chinese

**Document Change History**

1 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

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

**Document Identification No** 1032

Vehicle-2-X Security

• No content changes

• No content changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-10-0) 11

[8 API specification](#page-14-0) 15

3 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 CnV2xSec\\_ConfigType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 CnV2xSec\\_SecProfileType](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [8.2.3 CnV2xSec\\_SecReportType](#page-15-1) . . . . . . . . . . . . . . . . . . . . 16 [8.2.4 CnV2xSec\\_SecReturnType](#page-17-0) . . . . . . . . . . . . . . . . . . . . 18 [8.3 Function definitions](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.1 CnV2xSec\\_Init](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.2 CnV2xSec\\_GetVersionInfo](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19

[7.1 Startup Behavior](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.2 Security Functional Specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11 [7.2.1 Encapsulation and Decapsulation](#page-11-0) . . . . . . . . . . . . . . . . 12 [7.2.2 Pseudonym Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Error Classification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1 Development Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.2 Runtime Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.3 Production Errors](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.4 Extended Production Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . 14

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-8-1) . . . . . . . . . . . . . . . . . . . 9 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [5.3 AUTOSAR CnV2xMsg](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.4 AUTOSAR Csm](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.5 AUTOSAR NvM](#page-8-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Known Limitations in AUTOSAR R22-11](#page-7-2) . . . . . . . . . . . . . . . . . . 8 [4.3 Applicability to car domains](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Architecture Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Functional Overview](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

[8.3.3 CnV2xSec\\_ReqEncap](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.4 CnV2xSec\\_ReqDecap](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [8.4 Call-back notifications](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.4.1 CSM callback interfaces](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [8.5 Scheduled functions](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.5.1 CnV2xSec\\_MainFunction](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24 [8.6 Expected interfaces](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6.1 Mandatory interfaces](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.6.2 Optional Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[9 Sequence diagrams](#page-25-0) 26

[10 Configuration specification](#page-27-0) 28

[A Not applicable requirements](#page-32-0) 33

[B History of Specification Items](#page-33-0) 34

[R23-11.](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [B.1.1 Added Specification Items in R24-11](#page-33-2) . . . . . . . . . . . . . . . 34 [B.1.2 Changed Specification Items in R24-11](#page-33-3) . . . . . . . . . . . . . 34 [B.1.3 Deleted Specification Items in R24-11](#page-33-4) . . . . . . . . . . . . . . 34

[R22-11.](#page-33-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [B.2.1 Added Specification Items in R23-11](#page-33-6) . . . . . . . . . . . . . . . 34 [B.2.2 Changed Specification Items in R23-11](#page-34-0) . . . . . . . . . . . . . 35 [B.2.3 Deleted Specification Items in R23-11](#page-34-1) . . . . . . . . . . . . . . 35

[B.1 Specification Item History of this document compared to AUTOSAR](#page-33-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-33-5)

4 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

[10.1 Containers and configuration parameters](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [10.1.1 Variants](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.1.2 CnV2xSec](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.1.3 CnV2xSecGeneral](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29

[9.1 Encapsulation](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [9.2 Decapsulation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [9.3 Update Pseudonym](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

<span id="page-4-0"></span>**1 Introduction and functional overview**

assumed that the reader is familiar with these standards.

<span id="page-4-1"></span>**1.1 Architecture Overview**

ware architecture is shown as below.

and pseudonym management.

<span id="page-4-2"></span>**1.2 Functional Overview**

provided by AUTOSAR.

architecture.

Basic Software module Chinese Vehicle-2-X Security (CnV2xSec).

This document specifies the functionality, API and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Security (CnV2xSec) together with the Chinese Vehicle-2-X Message (CnV2xMsg), Chinese Vehicle-2-X Management (CnV2xM), Chinese Vehicle-2-X Network (CnV2xNet) forms the Chinese V2X stack within the AUTOSAR

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-6-3)[\[2\]](#page-6-4). It is

Positioning of the CnV2xSec module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xSec scope**

The CnV2xSec module provides services of message encapsulation, decapsulation

The CnV2xSec module provides standardized security services to the V2X-CN Stack according to CCSA Specifications, the CnV2xSec module should comply with the standards [\[1\]](#page-6-3), [\[2\]](#page-6-4) and [\[3\]](#page-6-5). The APIs shall be implemented using Csm and NvM services

5 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

BSM Basic safety Message

C-V2X Cellular based Vehicle to Everything

CnV2xMsg Chinese Vehicle-2-X Message CnV2xM Chinese Vehicle-2-X Management CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security

EcuM Electronic Control Unit Manager

SPAT Signal Phase And Time SPDU Secured protocol data Unit VDP Vehicle Data Provider

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

6 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Abbreviation / Acronym: Description:** AID Application identifier BS Basic Service

DE Data Element DF Data Frame

PH Path History POTI Position and Time RSI Road Side Information RSM Road Side Message RSU Road Side Unit

<span id="page-6-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

munication based on LTE <http://www.ccsa.org.cn/>

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

System for LTE-based Vehicular Communication

<span id="page-6-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_NVRAMManager

General) [\[4\]](#page-6-6), which is also valid for CnV2xSec.

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-6-7"></span>[5] Specification of Default Error Tracer

<span id="page-6-8"></span>[6] Specification of ECU State Manager

<span id="page-6-9"></span>[7] Specification of NVRAM Manager

<span id="page-6-2"></span>**3.2 Related specification**

required specification for CnV2xSec.

<span id="page-6-3"></span>[1] GB/T: Technical requirements and test methods of vehicular communication system based on LTE-V2X direct communication (Draft Edition: 2022-04-01)

<span id="page-6-4"></span>[2] YD/T 3957-2021: Technical Requirement of Security Certificate Management

<span id="page-6-5"></span>[3] YD/T 3594-2019: General technical requirements of Security for Vehicular Com-

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General [\[4\]](#page-6-6) shall be considered as additional and

7 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Known Limitations in AUTOSAR R22-11**

<span id="page-7-3"></span>**4.3 Applicability to car domains**

This specification is applicable to all car domains.

The V2X modules follow the technical requirements regarding the Day-1 scenarios

The unicast service is not supported in V2X Day-1 scenarios. So the encryption and

8 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

decryption of unicast messages are not implemented in AUTOSAR R22-11.

<span id="page-7-1"></span>**4.1 Limitations**

defined by CCSA and NTCAS.

<span id="page-8-0"></span>**5 Dependencies to other modules**

<span id="page-8-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-8-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

these modules use.

[8.3.1.](#page-17-2)

Flags.

function of the DET Module [\[5\]](#page-6-7).

<span id="page-8-3"></span>**5.3 AUTOSAR CnV2xMsg**

<span id="page-8-4"></span>**5.4 AUTOSAR Csm**

<span id="page-8-5"></span>**5.5 AUTOSAR NvM**

generation and verification of V2X messages.

This section describes the relations of the CnV2xSec module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the CnV2xSec module and the CnV2xSec services that

In development mode, CnV2xSec module reports errors through the Det\_ReportError

The EcuM [\[6\]](#page-6-8) initializes the CnV2xSec module by calling CnV2xSec\_Init specified in

The CnV2xMsg module is used by CnV2xSec to get time, distance and vehicleEvent-

The Csm module is used for cryptographic calculations, needed by the CnV2xSec to

The NvM [\[7\]](#page-6-9) is used by CnV2xSec to load certificates used for pseudonyms, signature

9 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

secure packets. Therefore, sign and verify of the Csm are being used.

[\[CP\\_SWS\\_CnV2xSec\\_00001\]](#page-10-3) [\[CP\\_SWS\\_CnV2xSec\\_00002\]](#page-10-4) [\[CP\\_SWS\\_CnV2xSec\\_00003\]](#page-10-5) [\[CP\\_SWS\\_CnV2xSec\\_00004\]](#page-10-6)

[\[CP\\_SWS\\_CnV2xSec\\_00003\]](#page-10-5) [\[CP\\_SWS\\_CnV2xSec\\_00004\]](#page-10-6) [\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-1) [\[CP\\_SWS\\_CnV2xSec\\_00006\]](#page-11-2) [\[CP\\_SWS\\_CnV2xSec\\_00007\]](#page-11-3) [\[CP\\_SWS\\_CnV2xSec\\_01003\]](#page-15-2) [\[CP\\_SWS\\_CnV2xSec\\_01004\]](#page-15-3) [\[CP\\_SWS\\_CnV2xSec\\_01005\]](#page-17-3) [\[CP\\_SWS\\_CnV2xSec\\_02007\]](#page-19-1) [\[CP\\_SWS\\_CnV2xSec\\_02022\]](#page-23-4) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-24-1)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-1) [\[CP\\_SWS\\_CnV2xSec\\_00006\]](#page-11-2) [\[CP\\_SWS\\_CnV2xSec\\_00007\]](#page-11-3) [\[CP\\_SWS\\_CnV2xSec\\_00008\]](#page-11-4) [\[CP\\_SWS\\_CnV2xSec\\_00009\]](#page-11-5) [\[CP\\_SWS\\_CnV2xSec\\_00010\]](#page-11-6) [\[CP\\_SWS\\_CnV2xSec\\_02012\]](#page-20-1) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-24-1)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-1)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-1)

[\[CP\\_SWS\\_CnV2xSec\\_00011\]](#page-12-1) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-24-1)

[\[CP\\_SWS\\_CnV2xSec\\_00011\]](#page-12-1) [\[CP\\_SWS\\_CnV2xSec\\_00012\]](#page-12-2) [\[CP\\_SWS\\_CnV2xSec\\_00013\]](#page-12-3) [\[CP\\_SWS\\_CnV2xSec\\_00014\]](#page-12-4) [\[CP\\_SWS\\_CnV2xSec\\_00015\]](#page-12-5) [\[CP\\_SWS\\_CnV2xSec\\_00016\]](#page-12-6) [\[CP\\_SWS\\_CnV2xSec\\_00017\]](#page-13-5) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-24-1)

[\[CP\\_SWS\\_CnV2xSec\\_08001\]](#page-27-4)

[\[CP\\_SWS\\_CnV2xSec\\_02021\]](#page-22-2)

<span id="page-9-0"></span>**6 Requirements Tracing**

NTCAS

Communication

to the BSM

chain

<span id="page-9-9"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-9-8"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-9-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-5"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-6"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-9-7"></span>**[CP\_SRS\_CnV2X\_-**

**00100]**

**00601]**

**00602]**

**00603]**

**00604]**

**00605]**

**00606]**

**Requirement Description Satisfied by**

The implementation of Chinese V2X communication shall follow technical requirements given by CCSA and

Digital certificate and secure protocol data unit shall be compliant with CCSA Technical Requirement of Security Certificate Management System for LTE-based Vehicular

The Chinese V2X communication shall use SM2 elliptic curve public key algorithm and SM3 cryptographic hash algorithm to generate a signature for each BSMs and attach it

The Chinese V2X Communication shall attach a certificate or certificate digest to every BSM and shall not attach CA certificate of certificate

The Chinese V2X communication shall not transmit BSMs when it has

The Chinese V2X communication shall randomize the identifiers related to BSM to in order to support privacy

The Chinese V2X communication shall change pseudonym certificates

in order to support privacy

pre-compile configuration

software components shall be invoked by the Basis SW

**Table 6.1: Requirements Tracing**

10 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

no valid certificates

<span id="page-10-0"></span>**7 Functional specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-9-1)

the internal states of the CnV2xSec module.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-9-1)

<span id="page-10-2"></span>**7.2 Security Functional Specification**

The CnV2xSec module operates the basic services of security.

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100,](#page-9-1) [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100,](#page-9-1) [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

CnV2xMsg and conduct verification by utilizing Csm.c

dThe function CnV2xSec\_Init (refer to chapter 8.3.1) of the CnV2xSec shall initialize

dThe function CnV2xSec\_Init shall initialize the basic services of security (refer to chap-

dThe CnV2xSec module shall implement the Security Service following technical re-

dThe CnV2xSec module shall provide the Encap and Decap services required by

11 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-10-1"></span>**7.1 Startup Behavior**

<span id="page-10-3"></span>**[CP\_SWS\_CnV2xSec\_00001]** *Status:* DRAFT

<span id="page-10-4"></span>**[CP\_SWS\_CnV2xSec\_00002]** *Status:* DRAFT

<span id="page-10-5"></span>**[CP\_SWS\_CnV2xSec\_00003]** *Status:* DRAFT

quirements specified in [\[2\]](#page-6-4)[\[3\]](#page-6-5).c

<span id="page-10-6"></span>**[CP\_SWS\_CnV2xSec\_00004]** *Status:* DRAFT

ter 7.2).c

<span id="page-11-0"></span>**7.2.1 Encapsulation and Decapsulation**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601,](#page-9-2) [CP\\_SRS\\_CnV2X\\_00602,](#page-9-3) [CP\\_SRS\\_CnV2X\\_-](#page-9-4)

dThe function CnV2xSec\_ReqEncap shall encapsulate the BSM packet to be sent as

dThe function CnV2xSec\_ReqEncap shall generate the SPDU which includes the V2X message, the digital signature of the V2X message, and pseudonym specified in in

dThe function CnV2xSec\_ReqEncap shall invoke CSM APIs Csm\_Hash and Csm\_SignatureGenerate for the generation of the digital signature specified in [13].c

dThe function CnV2xSec\_ReqDecap shall decapsulate the received SPDU. The CnV2xSec module shall verify the pseudonym and digital siginaure in the SPDU spec-

dThe function CnV2xSec\_ReqDecap shall invoke Csm APIs Csm\_Hash and Csm\_SignatureVerify for the verification of the data given in the argument Secured-

12 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

[00603,](#page-9-4) [CP\\_SRS\\_CnV2X\\_00604](#page-9-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601,](#page-9-2) [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601,](#page-9-2) [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

dThe digital signature shall be generated based on SM2 specified in [15].c

<span id="page-11-1"></span>**[CP\_SWS\_CnV2xSec\_00005]** *Status:* DRAFT

defined in chapter 6.4 of [12].c

<span id="page-11-2"></span>**[CP\_SWS\_CnV2xSec\_00006]** *Status:* DRAFT

<span id="page-11-3"></span>**[CP\_SWS\_CnV2xSec\_00007]** *Status:* DRAFT

<span id="page-11-4"></span>**[CP\_SWS\_CnV2xSec\_00008]** *Status:* DRAFT

<span id="page-11-5"></span>**[CP\_SWS\_CnV2xSec\_00009]** *Status:* DRAFT

ified in chapter 6.5 of [14].c

<span id="page-11-6"></span>**[CP\_SWS\_CnV2xSec\_00010]** *Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

DataPtr of the function CnV2xSec\_ReqDecap.c

chapter 6.4 of [13].c

<span id="page-12-0"></span>**7.2.2 Pseudonym Management**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605,](#page-9-6) [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

dThe CnV2xSec shall get time via a call to CnV2xMsg\_GetRefTimePtr.c

dThe CnV2xSec shall get distance via a call to CnV2xMsg\_CheckDistance.c

dThe CnV2xSec shall get vehicleEventFlags via a call to

dThe CnV2xSec shall inform CnV2xMsg to change the pseudonym certificate via a call to CnV2xMsg\_PreparePseudonymChange when the condition to change the

dThe CnV2xSec shall inform CnV2xMsg to chang the pseudonym certificate via a call to CnV2xMsg\_CommitPseudonymChange when all modules are ready for the

13 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

dThe pseudonym certificate shall be updated to protect the privacy of the user once the following condition is met: the pseudonym certificate is used for more than 300 seconds, except that the distance is less than 2.1 km or at least one vehicleEventFlags

<span id="page-12-1"></span>**[CP\_SWS\_CnV2xSec\_00011]** *Status:* DRAFT

<span id="page-12-2"></span>**[CP\_SWS\_CnV2xSec\_00012]** *Status:* DRAFT

<span id="page-12-3"></span>**[CP\_SWS\_CnV2xSec\_00013]** *Status:* DRAFT

<span id="page-12-4"></span>**[CP\_SWS\_CnV2xSec\_00014]** *Status:* DRAFT

<span id="page-12-5"></span>**[CP\_SWS\_CnV2xSec\_00015]** *Status:* DRAFT

pseudonym certificate is met.c

<span id="page-12-6"></span>**[CP\_SWS\_CnV2xSec\_00016]** *Status:* DRAFT

pseudonym certificate change.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

CnV2xMsg\_GetVehicleEventFlagsStatus.c

is in the set state.c

<span id="page-13-5"></span>**[CP\_SWS\_CnV2xSec\_00017]** *Status:* DRAFT

<span id="page-13-0"></span>**7.3 Error Classification**

API function called before the CnV2xSec module

<span id="page-13-1"></span>**7.3.1 Development Errors**

*Status:* DRAFT

has been fully initialized

<span id="page-13-2"></span>**7.3.2 Runtime Errors**

There is no runtime errors.

<span id="page-13-3"></span>**7.3.3 Production Errors**

There is no production errors.

<span id="page-13-4"></span>**7.3.4 Extended Production Errors**

There is no extended production errors.

d

c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

dThe CnV2xSec shall inform CnV2xMsg to change the pseudonym certificate via a call to CnV2xMsg\_AbortPseudonymChange when not all modules are ready for the

**[SWS\_CnV2xSec\_00501] Definiton of development errors in module CnV2xSec**

*Type of error Related error code Error value* API service called with wrong parameter CNV2XSEC\_E\_PARAM 0x01 API service called with invalid pointer CNV2XSEC\_E\_PARAM\_POINTER 0x02

CnV2xSec initialization failed CNV2XSEC\_E\_INIT\_FAILED 0x04

14 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

CNV2XSEC\_E\_UNINIT 0x03

pseudonym certificate change and the change is to be rolled back.c

<span id="page-14-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed.

*Module Header File Imported Type*

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

<span id="page-14-5"></span>**[CP\_SWS\_CnV2xSec\_01001] Definition of imported datatypes of module CnV2x**

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_NvM\_Type.h NvM\_RequestResultType

<span id="page-14-6"></span>**[CP\_SWS\_CnV2xSec\_01002] Definition of datatype CnV2xSec\_ConfigType**

<span id="page-14-4"></span>specific.

15 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

*Comment* The content of the configuration data structure is implementation

Std\_Types.h Std\_VersionInfoType

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* CnV2xSec.h

*Status:* DRAFT

<span id="page-14-3"></span>**8.2.1 CnV2xSec\_ConfigType**

*Name* CnV2xSec\_ConfigType (draft)

implementation specific *Type* –

*Description* Configuration data structure of the CnV2xSec module. **Tags:** atp.Status=draft

**Sec**

d

c

d

c

*Elements*

*Status:* DRAFT

<span id="page-15-4"></span>– Security Profile for BSM message that are

– Security Profile for BSM message that are

encrypted and signed.

– Security Profile for BSM message that are

encrypted and signed.

– Security Profile for other message types that have to be signed

<span id="page-15-5"></span>0x00 Indicating security service has

0x01 Indicating false signature

0x02 Indicating invalid certificate

0x03 Indicating revoked certificate

successfully executed

position deflected (using ordinary plug-in),

position deflected (using other plug-in),

signed only

<span id="page-15-2"></span>**[CP\_SWS\_CnV2xSec\_01003] Definition of datatype CnV2xSec\_SecProfileType**

<span id="page-15-3"></span>**[CP\_SWS\_CnV2xSec\_01004] Definition of datatype CnV2xSec\_SecReportType**

5

16 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-15-0"></span>**8.2.2 CnV2xSec\_SecProfileType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Name* CnV2xSec\_SecProfileType (draft)

BSM\_SIGNED

CNV2XSEC\_SECPROF\_

CNV2XSEC\_SECPROF\_ BSM\_SIGNED\_

CNV2XSEC\_SECPROF\_ BSM\_SIGNED\_ HIGHDEFLECTED\_ ENCRYPTED

CNV2XSEC\_SECPROF\_ OTHER\_SIGNED

*Description* Used to describe the security service invoked by V2xSec **Tags:** atp.Status=draft

DEFLECTED\_ENCRYPTED

*Status:* DRAFT

*Kind* Enumeration

*Available via* CnV2x\_Sec.h

<span id="page-15-1"></span>**8.2.3 CnV2xSec\_SecReportType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Name* CnV2xSec\_SecReportType (draft)

SUCCESS

CNV2XSEC\_SECREP\_

CNV2XSEC\_SECREP\_ FALSE\_SIGNATURE

CNV2XSEC\_SECREP\_ INVALID\_CERTIFICATE

CNV2XSEC\_SECREP\_ REVOKED\_CERTIFICATE

*Status:* DRAFT

*Kind* Type *Derived from* uint8

d

c

d

*Range*

*Range*

0x04 Indicating inconsistent certificate chain

0x06 Indicating duplicate message

0x07 Indicating invalid mobility data

0x08 Indicating unsigned message

0x09 Indicating signer certificate not found

0x0a Indicating unsupported signer

0x0b Indicating incompatible protocol version

0x0c Indicating unencrypted message

0x0e Indicating unsupported signature algorithm

0x0f Indicating mismatch between AID

0xfd Indicating security execution is

0xfe Indicating security service error

0xff Indicating no security service has

unfinished

been executed

in Secured protocol data Unit(SPDU) and AID in Pseudonym Certifate

caused by other reasons

0x0d Indicating decryption error

identifier type

0x05 Indicating time expired

4

CNV2XSEC\_SECREP\_ INCONSISTENT\_

CNV2XSEC\_SECREP\_ TIME\_EXPIRED

CNV2XSEC\_SECREP\_ DUPLICATE\_MESSAGE

CNV2XSEC\_SECREP\_ INVALID\_MOBILITY\_DATA

CNV2XSEC\_SECREP\_ UNSIGNED\_MESSAGE

CNV2XSEC\_SECREP\_ SIGNER\_CERTIFICATE\_

CNV2XSEC\_SECREP\_ UNSUPPORTED\_SIGNER\_ IDENTIFIER\_TYPE

CNV2XSEC\_SECREP\_ INCOMPATIBLE\_ PROTOCOL

CNV2XSEC\_SECREP\_ UNENCRYPTED\_ MESSAGE

CNV2XSEC\_SECREP\_ DECRYPTION\_ERROR

CNV2XSEC\_SECREP\_ UNSUPPORTED\_ SIGNATURE\_ALGORITHM

CNV2XSEC\_ SECREP\_ AID\_MISMATCH

CNV2XSEC\_SECREP\_

CNV2XSEC\_ SECREP\_ ERROR\_OTHER

CNV2XSEC\_SECREP\_

**Tags:** atp.Status=draft

*Description* Used to describe the security report after invocation of security services for Decapsulation (verify

17 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

UNFINISH

NONE

*Available via* CnV2x\_GeneralTypes.h

c

or decrypt)

NOT\_FOUND

<span id="page-17-4"></span>operation data output

<span id="page-17-3"></span>**[CP\_SWS\_CnV2xSec\_01005] Definition of datatype CnV2xSec\_SecReturnType**

CNV2XSEC\_E\_OK 0x00 Return with success CNV2XSEC\_E\_NOT\_OK 0x01 Failure during operation

**[CP\_SWS\_CnV2xSec\_02001] Definition of API function CnV2xSec\_Init**

[const CnV2xSec\\_ConfigType\\*](#page-14-4) CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set

18 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

CNV2XSEC\_E\_BUF\_OVFL 0x02 Destination buffer too small for security

<span id="page-17-0"></span>**8.2.4 CnV2xSec\_SecReturnType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Name* CnV2xSec\_SecReturnType (draft)

*Description* Used to return values of security related functions **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Enumeration

*Available via* CnV2x\_Sec.h

<span id="page-17-1"></span>**8.3 Function definitions**

*Service Name* CnV2xSec\_Init (draft) *Syntax* void CnV2xSec\_Init (

)

*Description* Initialize the CnV2xSec module

**Tags:** atp.Status=draft

<span id="page-17-2"></span>**8.3.1 CnV2xSec\_Init**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xSec.h

*Status:* DRAFT

d

c

d

c

*Range*

dThe function CnV2xSec\_Init shall store the access to the configuration structure for

dIf development error detection is enabled: The function CnV2xSec\_Init shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function

**[CP\_SWS\_CnV2xSec\_02005] Definition of API function CnV2xSec\_GetVersion**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

dIf development error detection is enabled: the function CnV2xSec\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function CnV2xSec\_GetVersionInfo shall raise the development error

19 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

CnV2xSec\_Init shall raise the development error CNV2XSEC\_E\_INIT\_FAILED.c

**[CP\_SWS\_CnV2xSec\_02002]**

**[CP\_SWS\_CnV2xSec\_02003]**

<span id="page-18-0"></span>**8.3.2 CnV2xSec\_GetVersionInfo**

*Service Name* CnV2xSec\_GetVersionInfo (draft) *Syntax* void CnV2xSec\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Service ID [hex]* 0x02

*Return value* None

*Available via* CnV2xSec.h

**[CP\_SWS\_CnV2xSec\_02006]**

CNV2XSEC\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

**Info**

d

c

subsequent API calls.c

<span id="page-19-1"></span>**[CP\_SWS\_CnV2xSec\_02007] Definition of API function CnV2xSec\_ReqEncap**

[CnV2xSec\\_SecProfileType](#page-15-4) SecProfile,

TransactionId16 The request identifier that the client can use to match the

SecuredDataLength The length pointer containing the maximum length of secured

too small for security operation result data

message, the signature and pseudonym. An asynchronous CnV2xMsg\_EncapConfirmation call

data SecuredDataPtr at input direction. Shall contain the actual size of the secured data SecuredDataPtr at output direction.

CnV2XSEC\_E\_OK: request successful CnV2XSEC\_E\_NOT\_OK: request failed CnV2XSEC\_E\_BUF\_OVFL: SecuredDataLength is

response SecProfile The security profile to use for encapsulation UnsecuredDataLength The length of the data to use for encapsulation

UnsecuredDataPtr The pointer to the data to use for encapsulation

SecuredDataPtr The pointer where the secured data shall be put.

*Description* This function is called by the CnV2xMsg to generate the SPDU, which includes the V2X

dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check that the service CnV2xSec\_Init was previously called. If the check fails, the function CnV2xSec\_ReqEncap shall raise the development error CNV2XSEC\_E\_UNINIT.c

20 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

will be used to notify CnV2xMsg of the result.

**Tags:** atp.Status=draft

uint16 UnsecuredDataLength, const uint8\* UnsecuredDataPtr, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

<span id="page-19-0"></span>**8.3.3 CnV2xSec\_ReqEncap**

*Status:* DRAFT

*Service ID [hex]* 0x03

*Parameters (out)* None

*Available via* CnV2xSec.h

**[CP\_SWS\_CnV2xSec\_02008]**

*Status:* DRAFT

*Return value* [CnV2xSec\\_SecReturn](#page-17-4)

[Type](#page-17-4)

*Parameters (in)*

*Parameters (inout)*

c

*Reentrancy* Non Reentrant

d

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Syntax* [CnV2xSec\\_SecReturnType](#page-17-4) CnV2xSec\_ReqEncap ( uint16 TransactionId16,

*Sync/Async* Synchronous or Async, depending on the job configuration

*Service Name* CnV2xSec\_ReqEncap (draft)

)

dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter UnsecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap shall raise the development error

dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter SecuredDataLength for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap shall raise the development error

dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter SecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap shall raise the development error

<span id="page-20-1"></span>**[CP\_SWS\_CnV2xSec\_02012] Definition of API function CnV2xSec\_ReqDecap**

[CnV2xSec\\_SecReportType\\*](#page-15-5) SecReport,

5

21 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**[CP\_SWS\_CnV2xSec\_02009]**

**[CP\_SWS\_CnV2xSec\_02010]**

**[CP\_SWS\_CnV2xSec\_02011]**

<span id="page-20-0"></span>**8.3.4 CnV2xSec\_ReqDecap**

*Status:* DRAFT

*Service ID [hex]* 0x04

*Reentrancy* Non Reentrant

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00602](#page-9-3)

*Syntax* [CnV2xSec\\_SecReturnType](#page-17-4) CnV2xSec\_ReqDecap ( uint32 TransactionId32, uint16 SecuredDataLength, const uint8\* SecuredDataPtr, uint16\* UnsecuredDataLength, uint8\* UnsecuredDataPtr,

uint32\* Aid

*Sync/Async* Synchronous or Async, depending on the job configuration

*Parameters (in)* TransactionId32 Transaction Id of the received Packet

*Service Name* CnV2xSec\_ReqDecap (draft)

)

CNV2XSEC\_E\_PARAM\_POINTER.c

CNV2XSEC\_E\_PARAM\_POINTER.c

CNV2XSEC\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

d

the aximum available length (incoming direction) and the actual

CnV2XSEC\_E\_OK: request successful CnV2XSEC\_E\_NOT\_OK: request failed CnV2XSEC\_E\_BUF\_OVFL: UnsecuredDataLength

is too small for security operation result data

4

SecReport The security report.

Aid The numerical value of the AID

*Description* This function is called by the CnV2xMsg to decapsulate the SPDU. An asynchronous CnV2x

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check that the service CnV2xSec\_Init was previously called. If the check fails, the function CnV2xSec\_ReqDecap shall raise the development error CNV2XSEC\_E\_UNINIT.c

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter SecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter UnsecuredDataLength for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter UnsecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

22 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

Msg\_DecapConfirmation call will be used to notify CnV2xMsg of the result.

*Parameters (out)*

c

*Return value* [CnV2xSec\\_SecReturn](#page-17-4)

*Available via* CnV2xSec.h

**[CP\_SWS\_CnV2xSec\_02013]**

**[CP\_SWS\_CnV2xSec\_02014]**

**[CP\_SWS\_CnV2xSec\_02015]**

**[CP\_SWS\_CnV2xSec\_02016]**

CNV2XSEC\_E\_PARAM\_POINTER.c

CNV2XSEC\_E\_PARAM\_POINTER.c

CNV2XSEC\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[Type](#page-17-4)

**Tags:** atp.Status=draft

SecuredDataLength The length of the data to decrypt and verify SecuredDataPtr The pointer to the data to decrypt and verify *Parameters (inout)* UnsecuredDataLength The pointer to the data length of the unsecured data.Shall contain

> used length (outgoing direction) UnsecuredDataPtr The pointer where the decrypted /verified data shall be put

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter SecReport for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

dTo process the Csm\_SignatureVerify, CsmSignatureVerifyAlgorithmFamily is set to CRYPTO\_ALGOFAM\_SM2, CsmSignatureVerifyAlgorithmSecondaryFamily is set to CRYPTO\_ALGOFAM\_SM3, and the operation mode is a disjunction of the 3 modes

dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter Aid for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

dIf the CnV2xSec module uses the Csm module asynchronously to calculate or verify the signatures, CnV2xSec shall provide callback functions according to

23 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**[CP\_SWS\_CnV2xSec\_02017]**

<span id="page-22-3"></span>**[CP\_SWS\_CnV2xSec\_02018]**

START, UPDATE, FINISH.c

**[CP\_SWS\_CnV2xSec\_02019]**

CNV2XSEC\_E\_PARAM\_POINTER.c

<span id="page-22-0"></span>**8.4 Call-back notifications**

<span id="page-22-1"></span>**8.4.1 CSM callback interfaces**

<span id="page-22-2"></span>**[CP\_SWS\_CnV2xSec\_02021]** *Status:* DRAFT

Csm\_CallbackType.c

*Upstream requirements:* [SRS\\_BSW\\_00457](#page-9-8)

CNV2XSEC\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-23-4"></span>**[CP\_SWS\_CnV2xSec\_02022] Definition of scheduled function CnV2xSec\_Main**

<span id="page-23-0"></span>**8.5 Scheduled functions**

<span id="page-23-1"></span>**8.5.1 CnV2xSec\_MainFunction**

*Status:* DRAFT

*Service ID [hex]* 0x05

*Available via* SchM\_CnV2xSec.h

**[CP\_SWS\_CnV2xSec\_02023]**

<span id="page-23-2"></span>**8.6 Expected interfaces**

<span id="page-23-3"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601](#page-9-2)

*Service Name* CnV2xSec\_MainFunction (draft) *Syntax* void CnV2xSec\_MainFunction ( void )

*Description* Scheduled MainFunction of CnV2xSec

**Tags:** atp.Status=draft

dThe main function is used for cyclic pseudonym change.c

In this chapter, all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core func-

24 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Function**

d

c

calculation and stores the signature in the memory

location pointed by the result pointer.

generated with the given data.

corresponding RAM block.

corresponding NV block.

and stores the hash.

information.

<span id="page-24-1"></span>**[CP\_SWS\_CnV2xSec\_02025] Definition of mandatory interfaces required by**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00601,](#page-9-2) [CP\\_SRS\\_CnV2X\\_00602,](#page-9-3) [CP\\_SRS\\_CnV2X\\_-](#page-9-6)

Csm\_Hash Csm.h Uses the given data to perform the hash calculation

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

This chapter defines all external interfaces, which are required to fulfill an optional

<span id="page-24-2"></span>**[CP\_SWS\_CnV2xSec\_02026] Definition of optional interfaces requested by mod-**

25 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

Det\_ReportError Det.h Service to report development errors.

[00605,](#page-9-6) [CP\\_SRS\\_CnV2X\\_00606](#page-9-7)

*API Function Header File Description*

*API Function Header File Description*

**module CnV2xSec**

d

c

d

c

*Status:* DRAFT

<span id="page-24-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

**ule CnV2xSec** *Status:* DRAFT

**Figure 9.1: Encapsulation for Synchronous**

**Figure 9.2: Encapsulation for Asynchronous**

26 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-25-0"></span>**9 Sequence diagrams**

<span id="page-25-1"></span>**9.1 Encapsulation**

**Figure 9.3: Decapsulation for Synchronous**

**Figure 9.4: Decapsulation for Asynchronous**

27 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-26-0"></span>**9.2 Decapsulation**

<span id="page-26-1"></span>**9.3 Update Pseudonym**

Please see the sequence diagrams in [6].

<span id="page-27-0"></span>**10 Configuration specification**

<span id="page-27-2"></span>**10.1.1 Variants**

<span id="page-27-3"></span>**10.1.2 CnV2xSec**

*Status:* DRAFT

**Included Containers**

d

c

<span id="page-27-4"></span>**[CP\_SWS\_CnV2xSec\_08001]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-9-9)

**Module Name** CnV2xSec

**Post-Build Variant Support** false

<span id="page-27-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-10-0) and Chapter [8.](#page-14-0)

dThe CnV2xSec module only supports VARIANT-PRE-COMPILE.c

**[ECUC\_CnV2xSec\_00001] Definition of EcucModuleDef CnV2xSec**

[CnV2xSecGeneral](#page-28-1) 1 This container contains the configuration parameters of the

28 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-27-5"></span>security module CnV2xSec. **Tags:** atp.Status=draft

**Description** Configuration of the CnV2xSec module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_CnV2xSec\_00002] Definition of EcucParamConfContainerDef CnV2xSec**

**Description** This container contains the configuration parameters of the security module CnV2xSec.

<span id="page-28-3"></span>**[ECUC\_CnV2xSec\_00006] Definition of EcucReferenceDef CnV2xSecHashCon-**

<span id="page-28-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

29 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-28-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CnV2xSecHashConfigRef](#page-28-2) 1 [\[ECUC\\_CnV2xSec\\_00006\]](#page-28-3) [CnV2xSecNvMBlockDescriptorLongTermCertificateRef](#page-29-0) 1 [\[ECUC\\_CnV2xSec\\_00003\]](#page-29-1) [CnV2xSecNvMBlockDescriptorPseudonymCertificateRef](#page-29-2) 1 [\[ECUC\\_CnV2xSec\\_00004\]](#page-29-3) [CnV2xSecNvMBlockDescriptorRef](#page-30-0) 1 [\[ECUC\\_CnV2xSec\\_00005\]](#page-30-1) [CnV2xSecSignatureGenerationConfigRef](#page-30-2) 1 [\[ECUC\\_CnV2xSec\\_00007\]](#page-30-3) [CnV2xSecSignatureVerifyConfigRef](#page-31-0) 1 [\[ECUC\\_CnV2xSec\\_00008\]](#page-31-1)

<span id="page-28-0"></span>**10.1.3 CnV2xSecGeneral**

**Container Name** CnV2xSecGeneral **Parent Container** [CnV2xSec](#page-27-5)

**Parameter Name** CnV2xSecHashConfigRef **Parent Container** [CnV2xSecGeneral](#page-28-1)

**Type** Symbolic name reference to CsmJob

**Description** Select Csm service configuration that is used for hash. **Tags:** atp.Status=draft

**General**

d

c

d

c

**figRef**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-29-1"></span>**[ECUC\_CnV2xSec\_00003] Definition of EcucReferenceDef CnV2xSecNvMBlock**

**Description** Reference to NVRAM block containing the none volatile data of long term certificates

**Link time** –

**Post-build time** –

<span id="page-29-3"></span>**[ECUC\_CnV2xSec\_00004] Definition of EcucReferenceDef CnV2xSecNvMBlock**

**Description** Reference to NVRAM block containing the none volatile data of pseudonym certificates.

**Link time** –

**Post-build time** –

30 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CnV2xSecNvMBlockDescriptorLongTermCertificateRef

**Type** Symbolic name reference to NvMBlockDescriptor

<span id="page-29-0"></span>**Tags:** atp.Status=draft

**Parameter Name** CnV2xSecNvMBlockDescriptorPseudonymCertificateRef

<span id="page-29-2"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to NvMBlockDescriptor

**DescriptorLongTermCertificateRef**

**Parent Container** [CnV2xSecGeneral](#page-28-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**DescriptorPseudonymCertificateRef**

**Parent Container** [CnV2xSecGeneral](#page-28-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

d

c

<span id="page-30-1"></span>**[ECUC\_CnV2xSec\_00005] Definition of EcucReferenceDef CnV2xSecNvMBlock**

<span id="page-30-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Select Csm service configuration that is used for signature generation.

**Link time** –

**Post-build time** –

31 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-30-2"></span>**Tags:** atp.Status=draft

<span id="page-30-3"></span>**[ECUC\_CnV2xSec\_00007] Definition of EcucReferenceDef CnV2xSecSignature**

**Pre-compile time** X All Variants

**DescriptorRef** *Status:* DRAFT

**Parameter Name** CnV2xSecNvMBlockDescriptorRef

**Description** Reference to NVRAM block containing the none volatile data. **Tags:** atp.Status=draft

**Type** Symbolic name reference to NvMBlockDescriptor

**Parameter Name** CnV2xSecSignatureGenerationConfigRef

**Type** Symbolic name reference to CsmJob

**Parent Container** [CnV2xSecGeneral](#page-28-1)

**Multiplicity** 1

**Value Configuration Class**

**GenerationConfigRef**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CnV2xSecGeneral](#page-28-1)

d

c

d

c

<span id="page-31-1"></span>**[ECUC\_CnV2xSec\_00008] Definition of EcucReferenceDef CnV2xSecSignature**

**Pre-compile time** X All Variants

**Description** Select Csm service configuration that is used for signature verification

**Link time** –

**Post-build time** –

32 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-31-0"></span>**Tags:** atp.Status=draft

**VerifyConfigRef** *Status:* DRAFT

**Parameter Name** CnV2xSecSignatureVerifyConfigRef

**Type** Symbolic name reference to CsmJob

**Parent Container** [CnV2xSecGeneral](#page-28-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

<span id="page-32-0"></span>**A Not applicable requirements**

33 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

No content

<span id="page-33-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R23-11.**

**Number Heading**

none

[\[CP\\_SWS\\_-](#page-22-3) [CnV2xSec\\_02018\]](#page-22-3)

[\[CP\\_SWS\\_-](#page-24-1) [CnV2xSec\\_02025\]](#page-24-1)

none

none

<span id="page-33-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-33-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-33-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-33-6"></span>**B.2.1 Added Specification Items in R23-11**

**AUTOSAR R22-11.**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-33-1"></span>**B.1 Specification Item History of this document compared to**

Definition of mandatory interfaces required by module CnV2xSec

**Table B.1: Changed Specification Items in R24-11**

<span id="page-33-5"></span>**B.2 Specification Item History of this document compared to**

34 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-34-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-34-1"></span>**B.2.3 Deleted Specification Items in R23-11**

Definition of imported datatypes of module CnV2xSec

Definition of datatype CnV2xSec\_ConfigType

Definition of datatype CnV2xSec\_SecReportType

Definition of API function CnV2xSec\_ReqEncap

Definition of API function CnV2xSec\_ReqDecap

Definition of mandatory interfaces in module CnV2xSec

Definition of optional interfaces in module CnV2xSec

**Table B.2: Changed Specification Items in R23-11**

35 of 35 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Number Heading**

[\[CP\\_SWS\\_-](#page-14-5) [CnV2xSec\\_01001\]](#page-14-5)

[\[CP\\_SWS\\_-](#page-14-6) [CnV2xSec\\_01002\]](#page-14-6)

[\[CP\\_SWS\\_-](#page-15-3) [CnV2xSec\\_01004\]](#page-15-3)

[\[CP\\_SWS\\_-](#page-19-1) [CnV2xSec\\_02007\]](#page-19-1)

[\[CP\\_SWS\\_-](#page-20-1) [CnV2xSec\\_02012\]](#page-20-1)

[\[CP\\_SWS\\_-](#page-24-1) [CnV2xSec\\_02025\]](#page-24-1)

[\[CP\\_SWS\\_-](#page-24-2) [CnV2xSec\\_02026\]](#page-24-2)

none