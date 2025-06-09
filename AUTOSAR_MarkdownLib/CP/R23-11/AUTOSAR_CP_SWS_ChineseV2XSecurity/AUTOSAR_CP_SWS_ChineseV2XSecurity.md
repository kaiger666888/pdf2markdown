**Document Title** Specification of Chinese

**Document Change History**

1 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1032

Vehicle-2-X Security

• No content changes

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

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

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-14-0) 15

3 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 CnV2xSec\\_ConfigType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 CnV2xSec\\_SecProfileType](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [8.2.3 CnV2xSec\\_SecReportType](#page-15-1) . . . . . . . . . . . . . . . . . . . . 16 [8.2.4 CnV2xSec\\_SecReturnType](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [8.3 Function definitions](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.1 CnV2xSec\\_Init](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[7.1 Startup Behavior](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Security Functional Specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.1 Encapsulation and Decapsulation](#page-11-3) . . . . . . . . . . . . . . . . 12 [7.2.2 Pseudonym Management](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Error Classification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1 Development Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.2 Runtime Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.3 Transient Faults](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.4 Production Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.5 Extended Production Errors](#page-13-5) . . . . . . . . . . . . . . . . . . . . 14

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-9-1) . . . . . . . . . . . . . . . . . . . 10 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-9-2) . . . . . . . . . . . . . . . . . . . 10 [5.3 AUTOSAR CnV2xMsg](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.4 AUTOSAR Csm](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.5 AUTOSAR NvM](#page-9-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Known Limitations in AUTOSAR R22-11](#page-8-2) . . . . . . . . . . . . . . . . . . 9 [4.3 Applicability to car domains](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Architecture Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Functional Overview](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[8.3.2 CnV2xSec\\_GetVersionInfo](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [8.3.3 CnV2xSec\\_ReqEncap](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3.4 CnV2xSec\\_ReqDecap](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [8.4 Call-back notifications](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.4.1 CSM callback interfaces](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [8.5 Scheduled functions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.5.1 CnV2xSec\\_MainFunction](#page-21-3) . . . . . . . . . . . . . . . . . . . . . 22 [8.6 Expected interfaces](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.1 Mandatory interfaces](#page-21-5) . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.2 Optional Interfaces](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[9 Sequence diagrams](#page-23-0) 24

[10 Configuration specification](#page-25-0) 26

[A Not applicable requirements](#page-28-0) 29

[B History of Specification Items](#page-29-0) 30

4 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

[R22-11.](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [B.1.1 Added Specification Items in R23-11](#page-29-2) . . . . . . . . . . . . . . . 30 [B.1.2 Changed Specification Items in R23-11](#page-29-3) . . . . . . . . . . . . . 30 [B.1.3 Deleted Specification Items in R23-11](#page-29-4) . . . . . . . . . . . . . . 30

[B.1 Specification Item History of this document compared to AUTOSAR](#page-29-1)

[10.1 Containers and configuration parameters](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [10.1.1 Variants](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [10.1.2 CnV2xSec](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [10.1.3 CnV2xSecGeneral](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . 26

[9.1 Encapsulation](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [9.2 Decapsulation](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [9.3 Update Pseudonym](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

5 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Known Limitations**

None.

<span id="page-5-0"></span>**1 Introduction and functional overview**

assumed that the reader is familiar with these standards.

<span id="page-5-1"></span>**1.1 Architecture Overview**

ware architecture is shown as below.

and pseudonym management.

<span id="page-5-2"></span>**1.2 Functional Overview**

provided by AUTOSAR.

architecture.

Basic Software module Chinese Vehicle-2-X Security (CnV2xSec).

This document specifies the functionality, API and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Security (CnV2xSec) together with the Chinese Vehicle-2-X Message (CnV2xMsg), Chinese Vehicle-2-X Management (CnV2xM), Chinese Vehicle-2-X Network (CnV2xNet) forms the Chinese V2X stack within the AUTOSAR

The bases for this document are the Chinese LTE-V2X based standards [\[1\]](#page-7-3)[\[2\]](#page-7-4). It is

Positioning of the CnV2xSec module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xSec scope**

The CnV2xSec module provides services of message encapsulation, decapsulation

The CnV2xSec module provides standardized security services to the V2X-CN Stack according to CCSA Specifications, the CnV2xSec module should comply with the standards [\[1\]](#page-7-3), [\[2\]](#page-7-4) and [\[3\]](#page-7-5). The APIs shall be implemented using Csm and NvM services

6 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

BSM Basic safety Message

C-V2X Cellular based Vehicle to Everything

CnV2xMsg Chinese Vehicle-2-X Message CnV2xM Chinese Vehicle-2-X Management CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security

EcuM Electronic Control Unit Manager

SPAT Signal Phase And Time SPDU Secured protocol data Unit VDP Vehicle Data Provider

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

7 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Abbreviation / Acronym: Description:** AID Application identifier BS Basic Service

DE Data Element DF Data Frame

PH Path History POTI Position and Time RSI Road Side Information RSM Road Side Message RSU Road Side Unit

<span id="page-7-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

<http://www.ccsa.org.cn/>

munication based on LTE <http://www.ccsa.org.cn/>

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

tem for LTE-based Vehicular Communication

<span id="page-7-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_NVRAMManager

General) [\[4\]](#page-7-6), which is also valid for CnV2xSec.

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-7-7"></span>[5] Specification of Default Error Tracer

<span id="page-7-8"></span>[6] Specification of ECU State Manager

<span id="page-7-9"></span>[7] Specification of NVRAM Manager

<span id="page-7-2"></span>**3.2 Related specification**

required specification for CnV2xSec.

<span id="page-7-3"></span>[1] GB/T:Technical requirements and test methods of vehicular communication sys-

<span id="page-7-4"></span>[2] YD/T 3957-2021:Technical Requirement of Security Certificate Management Sys-

<span id="page-7-5"></span>[3] YD/T 3594-2019:General technical requirements of Security for Vehicular Com-

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General [\[4\]](#page-7-6) shall be considered as additional and

8 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

tem based on LTE-V2X direct communication (Draft Edition:2022-04-01)

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Known Limitations in AUTOSAR R22-11**

<span id="page-8-3"></span>**4.3 Applicability to car domains**

This specification is applicable to all car domains.

The V2X modules follow the technical requirements regarding the Day-1 scenarios

The unicast service is not supported in V2X Day-1 scenarios. So the encryption and

9 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

decryption of unicast messages are not implemented in AUTOSAR R22-11.

<span id="page-8-1"></span>**4.1 Limitations**

defined by CCSA and NTCAS.

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-9-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

these modules use.

[8.3.1.](#page-17-1)

Flags.

function of the DET Module [\[5\]](#page-7-7).

<span id="page-9-3"></span>**5.3 AUTOSAR CnV2xMsg**

<span id="page-9-4"></span>**5.4 AUTOSAR Csm**

<span id="page-9-5"></span>**5.5 AUTOSAR NvM**

generation and verification of V2X messages.

This section describes the relations of the CnV2xSec module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the CnV2xSec module and the CnV2xSec services that

In development mode, CnV2xSec module reports errors through the Det\_ReportError

The EcuM [\[6\]](#page-7-8) initializes the CnV2xSec module by calling CnV2xSec\_Init specified in

The CnV2xMsg module is used by CnV2xSec to get time, distance and vehicleEvent-

The Csm module is used for cryptographic calculations, needed by the CnV2xSec to

The NvM [\[7\]](#page-7-9) is used by CnV2xSec to load certificates used for pseudonyms, signature

10 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

secure packets. Therefore, sign and verify of the Csm are being used.

[\[CP\\_SWS\\_CnV2xSec\\_00001\]](#page-11-4) [\[CP\\_SWS\\_CnV2xSec\\_00002\]](#page-11-5) [\[CP\\_SWS\\_CnV2xSec\\_00003\]](#page-11-6) [\[CP\\_SWS\\_CnV2xSec\\_00004\]](#page-11-7)

[\[CP\\_SWS\\_CnV2xSec\\_00003\]](#page-11-6) [\[CP\\_SWS\\_CnV2xSec\\_00004\]](#page-11-7) [\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-8) [\[CP\\_SWS\\_CnV2xSec\\_00006\]](#page-11-9) [\[CP\\_SWS\\_CnV2xSec\\_00007\]](#page-11-10) [\[CP\\_SWS\\_CnV2xSec\\_01003\]](#page-15-2) [\[CP\\_SWS\\_CnV2xSec\\_01004\]](#page-15-3) [\[CP\\_SWS\\_CnV2xSec\\_01005\]](#page-16-1) [\[CP\\_SWS\\_CnV2xSec\\_02007\]](#page-18-1) [\[CP\\_SWS\\_CnV2xSec\\_02022\]](#page-21-6) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-22-1)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-8) [\[CP\\_SWS\\_CnV2xSec\\_00006\]](#page-11-9) [\[CP\\_SWS\\_CnV2xSec\\_00007\]](#page-11-10) [\[CP\\_SWS\\_CnV2xSec\\_00008\]](#page-11-11) [\[CP\\_SWS\\_CnV2xSec\\_00009\]](#page-11-12) [\[CP\\_SWS\\_CnV2xSec\\_00010\]](#page-12-1) [\[CP\\_SWS\\_CnV2xSec\\_02012\]](#page-19-1) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-22-1)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-8)

[\[CP\\_SWS\\_CnV2xSec\\_00005\]](#page-11-8)

[\[CP\\_SWS\\_CnV2xSec\\_00011\]](#page-12-2) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-22-1)

[\[CP\\_SWS\\_CnV2xSec\\_00011\]](#page-12-2) [\[CP\\_SWS\\_CnV2xSec\\_00012\]](#page-12-3) [\[CP\\_SWS\\_CnV2xSec\\_00013\]](#page-12-4) [\[CP\\_SWS\\_CnV2xSec\\_00014\]](#page-12-5) [\[CP\\_SWS\\_CnV2xSec\\_00015\]](#page-12-6) [\[CP\\_SWS\\_CnV2xSec\\_00016\]](#page-12-7) [\[CP\\_SWS\\_CnV2xSec\\_00017\]](#page-12-8) [\[CP\\_SWS\\_CnV2xSec\\_02025\]](#page-22-1)

[\[CP\\_SWS\\_CnV2xSec\\_08001\]](#page-25-5)

[\[CP\\_SWS\\_CnV2xSec\\_02021\]](#page-21-7)

<span id="page-10-0"></span>**6 Requirements Tracing**

NTCAS

Communication

to the BSM

chain

<span id="page-10-9"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-10-8"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-10-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-5"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-6"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-10-7"></span>**[CP\_SRS\_CnV2X\_-**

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

**Table 6.1: RequirementsTracing**

11 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

no valid certificates

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-2"></span>**7.2 Security Functional Specification**

*[CnV2X\\_00100,](#page-10-1) [CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

<span id="page-11-3"></span>**7.2.1 Encapsulation and Decapsulation**

*[00601,](#page-10-2) [CP\\_SRS\\_CnV2X\\_00602\)](#page-10-3)*

*[CnV2X\\_00604\)](#page-10-5)*

*[00602\)](#page-10-3)*

The CnV2xSec module operates the basic services of security.

Csm.c*[\(CP\\_SRS\\_CnV2X\\_00100,](#page-10-1) [CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

digital signature specified in [13].c*[\(CP\\_SRS\\_CnV2X\\_00602\)](#page-10-3)*

<span id="page-11-4"></span>**[CP\_SWS\_CnV2xSec\_00001]**{DRAFT} dThe function CnV2xSec\_Init (refer to chapter 8.3.1) of the CnV2xSec shall initialize the internal states of the CnV2xSec module.c

<span id="page-11-5"></span>**[CP\_SWS\_CnV2xSec\_00002]**{DRAFT} dThe function CnV2xSec\_Init shall initialize

<span id="page-11-6"></span>**[CP\_SWS\_CnV2xSec\_00003]**{DRAFT} dThe CnV2xSec module shall implement the Security Service following technical requirements specified in [\[2\]](#page-7-4)[\[3\]](#page-7-5).c*[\(CP\\_SRS\\_-](#page-10-1)*

<span id="page-11-7"></span>**[CP\_SWS\_CnV2xSec\_00004]**{DRAFT} dThe CnV2xSec module shall provide the Encap and Decap services required by CnV2xMsg and conduct verification by utilizing

<span id="page-11-8"></span>**[CP\_SWS\_CnV2xSec\_00005]**{DRAFT} dThe function CnV2xSec\_ReqEncap shall encapsulate the BSM packet to be sent as defined in chapter 6.4 of [12].c*[\(CP\\_-](#page-10-2) [SRS\\_CnV2X\\_00601,](#page-10-2) [CP\\_SRS\\_CnV2X\\_00602,](#page-10-3) [CP\\_SRS\\_CnV2X\\_00603,](#page-10-4) [CP\\_SRS\\_-](#page-10-5)*

<span id="page-11-9"></span>**[CP\_SWS\_CnV2xSec\_00006]**{DRAFT} dThe function CnV2xSec\_ReqEncap shall generate the SPDU which includes the V2X message, the digital signature of the V2X message, and pseudonym specified in in chapter 6.4 of [13].c*[\(CP\\_SRS\\_CnV2X\\_-](#page-10-2)*

<span id="page-11-10"></span>**[CP\_SWS\_CnV2xSec\_00007]**{DRAFT} dThe digital signature shall be generated based on SM2 specified in [15].c*[\(CP\\_SRS\\_CnV2X\\_00601,](#page-10-2) [CP\\_SRS\\_CnV2X\\_00602\)](#page-10-3)*

<span id="page-11-11"></span>**[CP\_SWS\_CnV2xSec\_00008]**{DRAFT} dThe function CnV2xSec\_ReqEncap shall invoke CSM APIs Csm\_Hash and Csm\_SignatureGenerate for the generation of the

<span id="page-11-12"></span>**[CP\_SWS\_CnV2xSec\_00009]**{DRAFT} dThe function CnV2xSec\_ReqDecap shall decapsulate the received SPDU. The CnV2xSec module shall verify the pseudonym and digital siginaure in the SPDU specified in chapter 6.5 of [14].c*[\(CP\\_SRS\\_CnV2X\\_-](#page-10-3)*

12 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

the basic services of security (refer to chapter 7.2).c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-10-1)*

<span id="page-11-1"></span>**7.1 Startup Behavior**

*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-10-1)*

<span id="page-12-1"></span>**[CP\_SWS\_CnV2xSec\_00010]**{DRAFT} dThe function CnV2xSec\_ReqDecap shall invoke Csm APIs Csm\_Hash and Csm\_SignatureVerify for the verification of the data given in the argument SecuredDataPtr of the function CnV2xSec\_ReqDecap.c*[\(CP\\_-](#page-10-3)*

<span id="page-12-2"></span>**[CP\_SWS\_CnV2xSec\_00011]**{DRAFT} dThe pseudonym certificate shall be updated to protect the privacy of the user once the following condition is met: the pseudonym certificate is used for more than 300 seconds, except that the distance is less than 2.1 km or at least one vehicleEventFlags is in the set state.c*[\(CP\\_SRS\\_CnV2X\\_00605,](#page-10-6)*

<span id="page-12-3"></span>**[CP\_SWS\_CnV2xSec\_00012]**{DRAFT} dThe CnV2xSec shall get time via a call to

<span id="page-12-4"></span>**[CP\_SWS\_CnV2xSec\_00013]**{DRAFT} dThe CnV2xSec shall get distance via a call

<span id="page-12-5"></span>**[CP\_SWS\_CnV2xSec\_00014]**{DRAFT} dThe CnV2xSec shall get vehicleEventFlags via a call to CnV2xMsg\_GetVehicleEventFlagsStatus.c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-10-7)*

<span id="page-12-6"></span>**[CP\_SWS\_CnV2xSec\_00015]**{DRAFT} dThe CnV2xSec shall inform CnV2xMsg to change the pseudonym certificate via a call to CnV2xMsg\_PreparePseudonymChange when the condition to change the pseudonym certificate is met.c*[\(CP\\_SRS\\_CnV2X\\_-](#page-10-7)*

<span id="page-12-7"></span>**[CP\_SWS\_CnV2xSec\_00016]**{DRAFT} dThe CnV2xSec shall inform CnV2xMsg to chang the pseudonym certificate via a call to CnV2xMsg\_CommitPseudonymChange when all modules are ready for the pseudonym certificate change.c*[\(CP\\_SRS\\_-](#page-10-7)*

<span id="page-12-8"></span>**[CP\_SWS\_CnV2xSec\_00017]**{DRAFT} dThe CnV2xSec shall inform CnV2xMsg to change the pseudonym certificate via a call to CnV2xMsg\_AbortPseudonymChange when not all modules are ready for the pseudonym certificate change and the change

13 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

*[SRS\\_CnV2X\\_00602\)](#page-10-3)*

*[CP\\_SRS\\_CnV2X\\_00606\)](#page-10-7)*

*[00606\)](#page-10-7)*

*[CnV2X\\_00606\)](#page-10-7)*

<span id="page-12-0"></span>**7.2.2 Pseudonym Management**

CnV2xMsg\_GetRefTimePtr.c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-10-7)*

to CnV2xMsg\_CheckDistance.c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-10-7)*

is to be rolled back.c*[\(CP\\_SRS\\_CnV2X\\_00606\)](#page-10-7)*

CNV2XSEC\_E\_UNINIT 0x03

**[SWS\_CnV2xSec\_00501]**{DRAFT} **Definiton of development errors in module Cn**

14 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

*Type of error Related error code Error value* API service called with wrong parameter CNV2XSEC\_E\_PARAM 0x01 API service called with invalid pointer CNV2XSEC\_E\_PARAM\_POINTER 0x02

CnV2xSec initialization failed CNV2XSEC\_E\_INIT\_FAILED 0x04

<span id="page-13-0"></span>**7.3 Error Classification**

API function called before the CnV2xSec module

<span id="page-13-1"></span>**7.3.1 Development Errors**

**V2xSec** d

c*()*

has been fully initialized

<span id="page-13-2"></span>**7.3.2 Runtime Errors**

There is no runtime errors.

<span id="page-13-3"></span>**7.3.3 Transient Faults**

There is no transient Faults.

<span id="page-13-4"></span>**7.3.4 Production Errors**

There is no production errors.

<span id="page-13-5"></span>**7.3.5 Extended Production Errors**

There is no extended production errors.

<span id="page-14-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed.

*Module Header File Imported Type*

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

<span id="page-14-5"></span>**[CP\_SWS\_CnV2xSec\_01001]**{DRAFT} **Definition of imported datatypes of module**

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_NvM\_Type.h NvM\_RequestResultType

<span id="page-14-6"></span>**[CP\_SWS\_CnV2xSec\_01002]**{DRAFT} **Definition of datatype CnV2xSec\_Config**

<span id="page-14-4"></span>specific.

15 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

*Comment* The content of the configuration data structure is implementation

Std\_Types.h Std\_VersionInfoType

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

*Kind* Structure

*Available via* CnV2xSec.h

<span id="page-14-3"></span>**8.2.1 CnV2xSec\_ConfigType**

*Name* CnV2xSec\_ConfigType (draft)

implementation specific *Type* –

*Description* Configuration data structure of the CnV2xSec module. **Tags:** atp.Status=draft

**CnV2xSec** d

c*()*

**Type** d

*Elements*

c*()*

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

0x06 Indicating duplicate message

0x07 Indicating invalid mobility data

0x08 Indicating unsigned message

0x05 Indicating time expired

0x04 Indicating inconsistent certificate chain

successfully executed

position deflected (using ordinary plug-in),

position deflected (using other plug-in),

signed only

<span id="page-15-2"></span>**[CP\_SWS\_CnV2xSec\_01003]**{DRAFT} **Definition of datatype CnV2xSec\_SecPro-**

<span id="page-15-3"></span>**[CP\_SWS\_CnV2xSec\_01004]**{DRAFT} **Definition of datatype CnV2xSec\_SecRe-**

5

16 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-15-0"></span>**8.2.2 CnV2xSec\_SecProfileType**

*Kind* Enumeration

*Available via* CnV2x\_Sec.h

c*[\(CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

*Kind* Type *Derived from* uint8

**portType** d

*Range*

<span id="page-15-1"></span>**8.2.3 CnV2xSec\_SecReportType**

*Name* CnV2xSec\_SecReportType (draft)

SUCCESS

CNV2XSEC\_SECREP\_

CNV2XSEC\_SECREP\_ FALSE\_SIGNATURE

CNV2XSEC\_SECREP\_ INVALID\_CERTIFICATE

CNV2XSEC\_SECREP\_ REVOKED\_CERTIFICATE

CNV2XSEC\_SECREP\_ INCONSISTENT\_

CNV2XSEC\_SECREP\_ TIME\_EXPIRED

CNV2XSEC\_SECREP\_ DUPLICATE\_MESSAGE

CNV2XSEC\_SECREP\_ INVALID\_MOBILITY\_DATA

CNV2XSEC\_SECREP\_ UNSIGNED\_MESSAGE

*Name* CnV2xSec\_SecProfileType (draft)

BSM\_SIGNED

CNV2XSEC\_SECPROF\_

CNV2XSEC\_SECPROF\_ BSM\_SIGNED\_

CNV2XSEC\_SECPROF\_ BSM\_SIGNED\_ HIGHDEFLECTED\_ ENCRYPTED

CNV2XSEC\_SECPROF\_ OTHER\_SIGNED

*Description* Used to describe the security service invoked by V2xSec **Tags:** atp.Status=draft

DEFLECTED\_ENCRYPTED

**fileType** d

*Range*

0x09 Indicating signer certificate not found

0x0a Indicating unsupported signer

0x0b Indicating incompatible protocol version

0x0c Indicating unencrypted message

0x0e Indicating unsupported signature algorithm

0x0f Indicating mismatch between AID

0xfd Indicating security execution is

0xfe Indicating security service error

0xff Indicating no security service has

<span id="page-16-2"></span>operation data output

unfinished

been executed

in Secured protocol data Unit(SPDU) and AID in Pseudonym Certifate

caused by other reasons

0x0d Indicating decryption error

identifier type

4

*Description* Used to describe the security report after invocation of security services for Decapsulation (verify

<span id="page-16-1"></span>**[CP\_SWS\_CnV2xSec\_01005]**{DRAFT} **Definition of datatype CnV2xSec\_SecRe-**

CNV2XSEC\_E\_OK 0x00 Return with success CNV2XSEC\_E\_NOT\_OK 0x01 Failure during operation

17 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

CNV2XSEC\_E\_BUF\_OVFL 0x02 Destination buffer too small for security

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

UNFINISH

NONE

*Available via* CnV2x\_GeneralTypes.h

<span id="page-16-0"></span>**8.2.4 CnV2xSec\_SecReturnType**

*Name* CnV2xSec\_SecReturnType (draft)

*Description* Used to return values of security related functions **Tags:** atp.Status=draft

c*[\(CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

*Kind* Enumeration

*Available via* CnV2x\_Sec.h

c*[\(CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

**turnType** d

*Range*

or decrypt)

NOT\_FOUND

**[CP\_SWS\_CnV2xSec\_02001]**{DRAFT} **Definition of API function CnV2xSec\_Init** d

**[CP\_SWS\_CnV2xSec\_02002]**{DRAFT} dThe function CnV2xSec\_Init shall store the

**[CP\_SWS\_CnV2xSec\_02003]**{DRAFT} dIf development error detection is enabled: The function CnV2xSec\_Init shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function CnV2xSec\_Init shall raise the develop-

**[CP\_SWS\_CnV2xSec\_02005]**{DRAFT} **Definition of API function CnV2xSec\_Get**

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

5

18 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

Std\_VersionInfoType\* VersionInfoPtr

[const CnV2xSec\\_ConfigType\\*](#page-14-4) CfgPtr

*Parameters (in)* CfgPtr ConfigPtr Pointer to the selected configuration set

<span id="page-17-0"></span>**8.3 Function definitions**

*Service Name* CnV2xSec\_Init (draft) *Syntax* void CnV2xSec\_Init (

)

*Description* Initialize the CnV2xSec module

ment error CNV2XSEC\_E\_INIT\_FAILED.c*()*

*Service Name* CnV2xSec\_GetVersionInfo (draft) *Syntax* void CnV2xSec\_GetVersionInfo (

)

<span id="page-17-2"></span>**8.3.2 CnV2xSec\_GetVersionInfo**

**VersionInfo** d

*Service ID [hex]* 0x02

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

**Tags:** atp.Status=draft

access to the configuration structure for subsequent API calls.c*()*

<span id="page-17-1"></span>**8.3.1 CnV2xSec\_Init**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xSec.h

c*()*

4

**[CP\_SWS\_CnV2xSec\_02006]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_GetVersionInfo shall check the parameter VersionInfoPtr for being valid. If the check fails, the function CnV2xSec\_GetVersionInfo shall raise the

<span id="page-18-1"></span>**[CP\_SWS\_CnV2xSec\_02007]**{DRAFT} **Definition of API function CnV2xSec\_Req**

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

**[CP\_SWS\_CnV2xSec\_02008]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check that the service CnV2xSec\_Init was

19 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

will be used to notify CnV2xMsg of the result.

**Tags:** atp.Status=draft

[CnV2xSec\\_SecProfileType](#page-15-4) SecProfile,

uint16 UnsecuredDataLength, const uint8\* UnsecuredDataPtr, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

development error CNV2XSEC\_E\_PARAM\_POINTER.c*()*

*Syntax* [CnV2xSec\\_SecReturnType](#page-16-2) CnV2xSec\_ReqEncap ( uint16 TransactionId16,

*Sync/Async* Synchronous or Async, depending on the job configuration

*Available via* CnV2xSec.h

<span id="page-18-0"></span>**8.3.3 CnV2xSec\_ReqEncap**

*Service ID [hex]* 0x03

*Parameters (out)* None

*Available via* CnV2xSec.h

c*[\(CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

*Return value* [CnV2xSec\\_SecReturn](#page-16-2)

[Type](#page-16-2)

*Parameters (in)*

*Parameters (inout)*

*Reentrancy* Non Reentrant

*Service Name* CnV2xSec\_ReqEncap (draft)

)

c*()*

**Encap** d

previously called. If the check fails, the function CnV2xSec\_ReqEncap shall raise the

**[CP\_SWS\_CnV2xSec\_02009]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter UnsecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap shall raise the development error

**[CP\_SWS\_CnV2xSec\_02010]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter SecuredDataLength for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap shall raise the development error

**[CP\_SWS\_CnV2xSec\_02011]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqEncap shall check the parameter SecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqEncap

<span id="page-19-1"></span>**[CP\_SWS\_CnV2xSec\_02012]**{DRAFT} **Definition of API function CnV2xSec\_Req**

TransactionId32 Transaction Id of the received Packet SecuredDataLength The length of the data to decrypt and verify

SecuredDataPtr The pointer to the data to decrypt and verify *Parameters (inout)* UnsecuredDataLength The pointer to the data length of the unsecured data.Shall contain

> used length (outgoing direction) UnsecuredDataPtr The pointer where the decrypted /verified data shall be put

the aximum available length (incoming direction) and the actual

[CnV2xSec\\_SecReportType\\*](#page-15-5) SecReport,

SecReport The security report.

Aid The numerical value of the AID 5

20 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

shall raise the development error CNV2XSEC\_E\_PARAM\_POINTER.c*()*

development error CNV2XSEC\_E\_UNINIT.c*()*

CNV2XSEC\_E\_PARAM\_POINTER.c*()*

CNV2XSEC\_E\_PARAM\_POINTER.c*()*

<span id="page-19-0"></span>**8.3.4 CnV2xSec\_ReqDecap**

*Service ID [hex]* 0x04

*Parameters (in)*

*Parameters (out)*

*Reentrancy* Non Reentrant

*Service Name* CnV2xSec\_ReqDecap (draft)

)

*Syntax* [CnV2xSec\\_SecReturnType](#page-16-2) CnV2xSec\_ReqDecap ( uint32 TransactionId32, uint16 SecuredDataLength, const uint8\* SecuredDataPtr, uint16\* UnsecuredDataLength, uint8\* UnsecuredDataPtr,

uint32\* Aid

*Sync/Async* Synchronous or Async, depending on the job configuration

**Decap** d

CnV2XSEC\_E\_OK: request successful CnV2XSEC\_E\_NOT\_OK: request failed CnV2XSEC\_E\_BUF\_OVFL: UnsecuredDataLength

is too small for security operation result data

4

*Description* This function is called by the CnV2xMsg to decapsulate the SPDU. An asynchronous CnV2x

**[CP\_SWS\_CnV2xSec\_02013]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check that the service CnV2xSec\_Init was previously called. If the check fails, the function CnV2xSec\_ReqDecap shall raise the

**[CP\_SWS\_CnV2xSec\_02014]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter SecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap

**[CP\_SWS\_CnV2xSec\_02015]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter UnsecuredDataLength for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

**[CP\_SWS\_CnV2xSec\_02016]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter UnsecuredDataPtr for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall raise the development error

**[CP\_SWS\_CnV2xSec\_02017]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter SecReport for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap

**[CP\_SWS\_CnV2xSec\_02018]**{DRAFT} dTo process the Csm\_SignatureVerify, Csm-SignatureVerifyAlgorithmFamily is set to CRYPTO\_ALGOFAM\_SM2, CsmSignatureVerifyAlgorithmSecondaryFamily is set to CRYPTO\_ALGOFAM\_SM3, and the op-

**[CP\_SWS\_CnV2xSec\_02019]**{DRAFT} dIf development error detection is enabled: the function CnV2xSec\_ReqDecap shall check the parameter Aid for being valid. If the check fails (i.e., it is a NULL pointer), the function CnV2xSec\_ReqDecap shall

21 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

shall raise the development error CNV2XSEC\_E\_PARAM\_POINTER.c*()*

shall raise the development error CNV2XSEC\_E\_PARAM\_POINTER.c*()*

eration mode is a disjunction of the 3 modes START, UPDATE, FINISH ¨

raise the development error CNV2XSEC\_E\_PARAM\_POINTER.c*()*

Msg\_DecapConfirmation call will be used to notify CnV2xMsg of the result.

*Return value* [CnV2xSec\\_SecReturn](#page-16-2)

*Available via* CnV2xSec.h

c*[\(CP\\_SRS\\_CnV2X\\_00602\)](#page-10-3)*

[Type](#page-16-2)

development error CNV2XSEC\_E\_UNINIT.c*()*

CNV2XSEC\_E\_PARAM\_POINTER.c*()*

CNV2XSEC\_E\_PARAM\_POINTER.c*()*

**Tags:** atp.Status=draft

AUTOSAR CP R23-11

¨ .c*()*

<span id="page-21-7"></span>**[CP\_SWS\_CnV2xSec\_02021]**{DRAFT} dIf the CnV2xSec module uses the Csm module asynchronously to calculate or verify the signatures, CnV2xSec shall provide call-

<span id="page-21-6"></span>**[CP\_SWS\_CnV2xSec\_02022]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xSec\_02023]**{DRAFT} dThe main function is used for cyclic

This chapter defines all external interfaces, which are required to fulfill the core func-

22 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

In this chapter, all external interfaces required from other modules are listed.

back functions according to Csm\_CallbackType.c*[\(SRS\\_BSW\\_00457\)](#page-10-8)*

<span id="page-21-0"></span>**8.4 Call-back notifications**

<span id="page-21-1"></span>**8.4.1 CSM callback interfaces**

<span id="page-21-2"></span>**8.5 Scheduled functions**

<span id="page-21-3"></span>**8.5.1 CnV2xSec\_MainFunction**

*Available via* SchM\_CnV2xSec.h

*Service Name* CnV2xSec\_MainFunction (draft) *Syntax* void CnV2xSec\_MainFunction ( void )

*Description* Scheduled MainFunction of CnV2xSec

**Tags:** atp.Status=draft

**Sec\_MainFunction** d

*Service ID [hex]* 0x05

c*[\(CP\\_SRS\\_CnV2X\\_00601\)](#page-10-2)*

<span id="page-21-4"></span>**8.6 Expected interfaces**

<span id="page-21-5"></span>**8.6.1 Mandatory interfaces**

tionality of the module.

pseudonym change.c*()*

calculation and stores the signature in the memory

location pointed by the result pointer.

is generated with the given data.

corresponding RAM block.

corresponding NV block.

and stores the hash.

information.

<span id="page-22-1"></span>**[CP\_SWS\_CnV2xSec\_02025]**{DRAFT} **Definition of mandatory interfaces in mod-**

Csm\_Hash Csm.h Uses the given data to perform the hash calculation

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

c*[\(CP\\_SRS\\_CnV2X\\_00601,](#page-10-2) [CP\\_SRS\\_CnV2X\\_00602,](#page-10-3) [CP\\_SRS\\_CnV2X\\_00605,](#page-10-6) [CP\\_-](#page-10-7)*

This chapter defines all external interfaces, which are required to fulfill an optional

<span id="page-22-2"></span>**[CP\_SWS\_CnV2xSec\_02026]**{DRAFT} **Definition of optional interfaces in module**

23 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

Det\_ReportError Det.h Service to report development errors.

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

*API Function Header File Description*

*API Function Header File Description*

**ule CnV2xSec** d

*[SRS\\_CnV2X\\_00606\)](#page-10-7)*

<span id="page-22-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

**CnV2xSec** d

c*()*

**Figure 9.1: Encapsulation for Synchronous**

**Figure 9.2: Encapsulation for Asynchronous**

24 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-23-0"></span>**9 Sequence diagrams**

<span id="page-23-1"></span>**9.1 Encapsulation**

**Figure 9.3: Decapsulation for Synchronous**

**Figure 9.4: Decapsulation for Asynchronous**

25 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-24-0"></span>**9.2 Decapsulation**

<span id="page-24-1"></span>**9.3 Update Pseudonym**

Please see the sequence diagrams in [6].

<span id="page-25-0"></span>**10 Configuration specification**

VARIANT-PRE-COMPILE.c*[\(SRS\\_BSW\\_00345\)](#page-10-9)*

**SWS Item [ECUC\_CnV2xSec\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_CnV2xSec\_00002]**

**SWS Item [ECUC\_CnV2xSec\_00006] Parameter Name** CnV2xSecHashConfigRef **Parent Container** [CnV2xSecGeneral](#page-25-6)

**Container Name** CnV2xSecGeneral **Parent Container** [CnV2xSec](#page-25-7)

**Description** Configuration of the CnV2xSec module.

**Container Name Multiplicity Scope / Dependency**

**Module Name** CnV2xSec

**Post-Build Variant Support** false

<span id="page-25-4"></span>**10.1.3 CnV2xSecGeneral**

**Configuration Parameters**

<span id="page-25-2"></span>**10.1.1 Variants**

<span id="page-25-3"></span>**10.1.2 CnV2xSec**

**Included Containers**

<span id="page-25-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-11-0) and Chapter [8.](#page-14-0)

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-25-5"></span>**[CP\_SWS\_CnV2xSec\_08001]**{DRAFT} dThe CnV2xSec module only supports

[CnV2xSecGeneral](#page-25-6) 1 This container contains the configuration parameters of the

**Description** This container contains the configuration parameters of the security module CnV2xSec.

5

26 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

<span id="page-25-6"></span>**Tags:** atp.Status=draft

**Description** Select Csm service configuration that is used for hash. **Tags:** atp.Status=draft

<span id="page-25-7"></span>security module CnV2xSec. **Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

**Description** Reference to NVRAM block containing the none volatile data of long term certificates

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

27 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Description** Reference to NVRAM block containing the none volatile data of pseudonym certificates.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CnV2xSecNvMBlockDescriptorLongTermCertificateRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Tags:** atp.Status=draft

**Parameter Name** CnV2xSecNvMBlockDescriptorPseudonymCertificateRef

**Tags:** atp.Status=draft

**Description** Reference to NVRAM block containing the none volatile data. **Tags:** atp.Status=draft

**Type** Symbolic name reference to NvMBlockDescriptor

**Type** Symbolic name reference to NvMBlockDescriptor

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xSec\_00005] Parameter Name** CnV2xSecNvMBlockDescriptorRef

**Parent Container** [CnV2xSecGeneral](#page-25-6)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xSec\_00004]**

**Parent Container** [CnV2xSecGeneral](#page-25-6)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xSec\_00003]**

**Parent Container** [CnV2xSecGeneral](#page-25-6)

**Type** Symbolic name reference to CsmJob

**SWS Item [ECUC\_CnV2xSec\_00007]**

**Parent Container** [CnV2xSecGeneral](#page-25-6)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xSec\_00008]**

**Parent Container** [CnV2xSecGeneral](#page-25-6)

**Parameter Name** CnV2xSecSignatureVerifyConfigRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** CnV2xSecSignatureGenerationConfigRef

**Type** Symbolic name reference to CsmJob

**Description** Select Csm service configuration that is used for signature generation.

**Link time** –

**Post-build time** –

**Description** Select Csm service configuration that is used for signature verification

**Link time** –

**Post-build time** –

28 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-28-0"></span>**A Not applicable requirements**

29 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity

No content

<span id="page-29-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R22-11.**

**Number Heading**

none

[\[CP\\_SWS\\_-](#page-14-5) [CnV2xSec\\_01001\]](#page-14-5)

[\[CP\\_SWS\\_-](#page-14-6) [CnV2xSec\\_01002\]](#page-14-6)

[\[CP\\_SWS\\_-](#page-15-3) [CnV2xSec\\_01004\]](#page-15-3)

[\[CP\\_SWS\\_-](#page-18-1) [CnV2xSec\\_02007\]](#page-18-1)

[\[CP\\_SWS\\_-](#page-19-1) [CnV2xSec\\_02012\]](#page-19-1)

[\[CP\\_SWS\\_-](#page-22-1) [CnV2xSec\\_02025\]](#page-22-1)

[\[CP\\_SWS\\_-](#page-22-2) [CnV2xSec\\_02026\]](#page-22-2)

none

<span id="page-29-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-29-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-29-4"></span>**B.1.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-29-1"></span>**B.1 Specification Item History of this document compared to**

Definition of imported datatypes of module CnV2xSec

Definition of datatype CnV2xSec\_ConfigType

Definition of datatype CnV2xSec\_SecReportType

Definition of API function CnV2xSec\_ReqEncap

Definition of API function CnV2xSec\_ReqDecap

Definition of mandatory interfaces in module CnV2xSec

Definition of optional interfaces in module CnV2xSec

**Table B.1: Changed Specification Items in R23-11**

30 of 30 Document ID 1032: AUTOSAR\_CP\_SWS\_ChineseV2XSecurity