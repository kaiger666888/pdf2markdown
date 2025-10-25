• Definition of imported data types.

SRS V2x Communication

• Editorial changes

• Initial release

• List non-applicable requirements from

**Document Title** Specification of Vehicle-2-X Data Manager

**Document Change History**

1 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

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

**Document Identification No** 1023

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-28-0) 29

3 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[7.1 Overview](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Modelling approach](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Module Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Initialization](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Scheduling](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 Data Transmission and Reception](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Data Transmission](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Data Reception](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5 Data Modelling](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1 V2x message representation](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.5.2 V2x data catalog](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.3 V2x data mapping](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6 Message Decoding and Forwarding](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [7.7 Error Classification](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.1 Development Errors](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.2 Runtime Errors](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.3 Production Errors](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.7.4 Extended Production Errors](#page-27-4) . . . . . . . . . . . . . . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 AUTOSAR DET \(Default Error Tracer\)](#page-10-1) . . . . . . . . . . . . . . . . . . . 11 [5.2 AUTOSAR V2xFac \(V2xFacilities\)](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . 11 [5.3 AUTOSAR V2xM \(V2xManagement\)](#page-10-3) . . . . . . . . . . . . . . . . . . . . 11 [5.4 AUTOSAR CnV2xMsg \(ChineseV2xMessage\)](#page-10-4) . . . . . . . . . . . . . . . 11 [5.5 AUTOSAR CnV2xMgt \(ChineseV2xManagement\)](#page-10-5) . . . . . . . . . . . . . 11 [5.6 AUTOSAR RTE \(Run Time Environment\)](#page-10-6) . . . . . . . . . . . . . . . . . . 11 [5.7 AUTOSAR PDU Router \(PduR\)](#page-10-7) . . . . . . . . . . . . . . . . . . . . . . . 11

[1.1 Architectural overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[8.1 API parameter checking](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Imported types](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3 Type definitions](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 V2xDM\\_ConfigType](#page-28-4) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.1 V2xDM\\_Init](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.2 V2xDM\\_GetVersionInfo](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [8.5 Callback notifications](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.5.1 V2xDM\\_RxIndication](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.5.2 V2xDM\\_V2xStackRxIndication](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [8.6 Scheduled functions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6.1 V2xDM\\_MainFunction](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7 Expected interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7.1 Mandatory interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7.2 Optional interfaces](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.7.3 Configurable interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.7.4 V2xDM\\_Callback\\_<Stack>\\_<Msg>\\_<Type>](#page-33-1) . . . . . . . . . . . 34 [8.7.5 <V2xDM\\_ItemConversionFunc>](#page-34-0) . . . . . . . . . . . . . . . . . 35 [8.8 Service Interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[9 Sequence diagrams](#page-36-0) 37

[10 Configuration specification](#page-37-0) 38

4 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[9.1 V2x message reception](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[10.1 Containers and configuration parameters](#page-37-1) . . . . . . . . . . . . . . . . . . 38 [10.1.1 V2xDM](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.1.2 V2xDMGeneral](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.3 V2xDMConfigSet](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.1.4 V2xDMLink](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.1.5 V2xDMCatalogItem](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.1.6 V2xDMConnection](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.1.7 V2xDMConnectionSource](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [10.1.8 V2xDMConnectionSourceContext](#page-46-0) . . . . . . . . . . . . . . . . 47 [10.1.9 V2xDMConversion](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.10 V2xDMConversionFunction](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [10.1.11 V2xDMConversionFunctionLinear](#page-50-0) . . . . . . . . . . . . . . . . 51 [10.1.12 V2xDMStack](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.13 V2xDMMessage](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.1.14 V2xDMPdu](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.1.15 V2xDMMsgQueue](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.1.16 V2xDMStructuredType](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [10.1.17 V2xDMStructuredTypeSequence](#page-60-0) . . . . . . . . . . . . . . . . . 61 [10.1.18 V2xDMStructuredTypeSequenceChild](#page-62-0) . . . . . . . . . . . . . . 63 [10.1.19 V2xDMStructuredTypeSequenceOf](#page-65-0) . . . . . . . . . . . . . . . 66 [10.1.20 V2xDMStructuredTypeSequenceOfConstr](#page-67-0) . . . . . . . . . . . . 68 [10.1.21 V2xDMStructuredTypeChoice](#page-69-0) . . . . . . . . . . . . . . . . . . 70 [10.1.22 V2xDMStructuredTypeChoiceOption](#page-70-0) . . . . . . . . . . . . . . . 71

[10.1.23 V2xDMSimpleType](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.1.24 V2xDMSimpleTypeBitString](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [10.1.25 V2xDMSimpleTypeBitStringConstr](#page-74-0) . . . . . . . . . . . . . . . . 75 [10.1.26 V2xDMSimpleTypeBitStringItem](#page-76-0) . . . . . . . . . . . . . . . . . 77 [10.1.27 V2xDMSimpleTypeCharString](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [10.1.28 V2xDMSimpleTypeCharStringConstr](#page-79-0) . . . . . . . . . . . . . . . 80 [10.1.29 V2xDMSimpleTypeBoolean](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [10.1.30 V2xDMSimpleTypeEnum](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [10.1.31 V2xDMSimpleTypeEnumerationItem](#page-84-0) . . . . . . . . . . . . . . . 85 [10.1.32 V2xDMSimpleTypeInteger](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [10.1.33 V2xDMSimpleTypeIntegerConstr](#page-86-0) . . . . . . . . . . . . . . . . . 87 [10.1.34 V2xDMSimpleTypeIntegerItem](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [10.1.35 V2xDMSimpleTypeOctetString](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [10.1.36 V2xDMSimpleTypeOctetStringConstr](#page-90-0) . . . . . . . . . . . . . . 91 [10.2 Published Information](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[A History of Specification Items](#page-92-0) 93

[R23-11.](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [A.1.1 Added Specification Items in R24-11](#page-92-2) . . . . . . . . . . . . . . . 93 [A.1.2 Changed Specification Items in R24-11](#page-92-3) . . . . . . . . . . . . . 93 [A.1.3 Deleted Specification Items in R24-11](#page-92-4) . . . . . . . . . . . . . . 93 [A.2 Constraint Item History of this document compared to AUTOSAR R23-11.9](#page-92-5)3 [A.2.1 Added Constraints in R24-11](#page-92-6) . . . . . . . . . . . . . . . . . . . 93 [A.2.2 Changed Constraints in R24-11](#page-92-7) . . . . . . . . . . . . . . . . . 93 [A.2.3 Deleted Constraints in R24-11](#page-93-0) . . . . . . . . . . . . . . . . . . 94

[R22-11.](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [A.3.1 Added Specification Items in R23-11](#page-93-2) . . . . . . . . . . . . . . . 94 [A.3.2 Changed Specification Items in R23-11](#page-93-3) . . . . . . . . . . . . . 94 [A.3.3 Deleted Specification Items in R23-11](#page-93-4) . . . . . . . . . . . . . . 94 [A.4 Constraint Item History of this document compared to AUTOSAR R22-11.9](#page-93-5)4 [A.4.1 Added Constraints in R23-11](#page-93-6) . . . . . . . . . . . . . . . . . . . 94 [A.4.2 Changed Constraints in R23-11](#page-93-7) . . . . . . . . . . . . . . . . . 94 [A.4.3 Deleted Constraints in R23-11](#page-93-8) . . . . . . . . . . . . . . . . . . 94

[A.1 Specification Item History of this document compared to AUTOSAR](#page-92-1)

[A.3 Specification Item History of this document compared to AUTOSAR](#page-93-1)

[B Not Applicable Requirements](#page-94-0) 95

5 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-5-0"></span>**1 Introduction and functional overview**

be independent from the underlying regional specific [V2x stack](#page-7-1).

<span id="page-5-1"></span>**1.1 Architectural overview**

Application

V2X regional stack

architecture is shown in below.

This specification describes the functionality, API and the configuration for the AUTOSAR Basic Software module V2X Data Manager (**[V2xDM](#page-6-1)**). The V2X Data Manager has the task to take over the [V2x message](#page-7-0) that was received and pre-processed by the regional [V2x stack](#page-7-1) and to perform the operation according to the configuration. Thus, the [V2xDM](#page-6-1) is **only relevant on reception of a V2x message** and not to generate a [V2x message](#page-7-0) for transmission. This is still in the responsibility of the [V2x stack](#page-7-1). The V2X Data Manager is independent from the underlying [V2x stack](#page-7-1) and does not contain any V2X regional stack implementation. This means, it can be used in combination of any [V2x stack](#page-7-1) regardless if that is specific to China, US or Europe. In fact, it is one of the key features of the V2x Data Manager to distribute parts of the [V2x message](#page-7-0) to the [RTE](#page-6-2) and adapt to it so that the resulting information can

Positioning of the [V2xDM](#page-6-1) module within the AUTOSAR BSW and the Layered Software

RTE

V2X SW-C VDP POTI

Communication HW abstraction

Communication Drivers

**Figure 1.1: AUTOSAR BSW software architecture - V2xDM scope**

6 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

Off- Board Communication Services Communication Services

V2X Data Manager

produce the Reports and Specifications that define 3GPP tech-

isation to develop future mobility and transportation services.

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

BSW Basic Software Module BswM BSW Mode Manager BSM Basic Safety Message

DET Default Error Tracer ECU Electronic Control Unit

ITS-S ITS-Station

<span id="page-6-7"></span>PduR PDU Router RSU Road Side Unit

CAM Cooporative Awareness Message

DCC Decentralized Congestion Control

EcuM Electronic Control Unit Manager

POTI Position and Time Management

ITS Intelligent Transport System

<span id="page-6-9"></span><span id="page-6-2"></span>RTE Run Time Environment SW-C Software Component

<span id="page-6-3"></span><span id="page-6-1"></span>V2xDM Vehicle-2-X Data Manager V2xFac Vehicle-2-X Facilities

<span id="page-6-4"></span>V2xGn Vehicle-2-X Geo Networking V2xM Vehicle-2-X Management V2xML Vehicle-2-X Message Layer

V2xNL Vehicle-2-X Network Layer VDP Vehicle Data Provider

**Terms: Description:**

**Abbreviation / Acronym: Description:** BS Basic Service

The glossary below includes acronyms and abbreviations relevant to the V2X Data

3GPP The 3rd Generation Partnership Project provides environment to

5GAA The 5G Automotive Association is a global, cross-industry organ-

<span id="page-6-8"></span>ASN.1 Abstract Syntax Notation (see [\[2\]](#page-8-4)). Description language to de-

<span id="page-6-10"></span>UPER Unaligned Packed Encoding Rule. Most efficient encoding rule

V2X Either vehicle to vehicle (V2V), or vehicle to infrastructure (V2I) and/or infrastructure to vehicle (I2V).

<span id="page-6-11"></span>Structured type A structured type denotes a structure within ASN.1 that contains

7 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

one or more types. ASN.1 defines a Sequence (like a struct), SequenceOf (like an array) or a "Choice of Sequences" (like a

fine data structures.

Manager module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

nologies.

CCSA China Communications Standards Association

DENM Decentralized Environment Notification Message

ETSI European Telecommunications Standards Institute

ITS-G5 Wireless communication as specified by ETSI.

for ASN.1

V2xBtp Vehicle-2-X Basic Transport Protocol

<span id="page-6-6"></span><span id="page-6-5"></span>CnV2xMsg Chinese Vehicle-2-X Message Layer CnV2xMgt Chinese Vehicle-2-X Management

union).

data, such as an integer, an enumeration or a string. In this context it specifies a V2x message element of a V2x message.

message. It is either a direct representation of this simple type or is a result from a conversion routine attached to this item that

coded form, according to the definition of the V2X regional spec-

a standardization organisation (e.g. ETSI, SAE) that defines V2X

sage. This element must be of type "Simple Type".

communication standards for their regions.

**Terms: Description:**

<span id="page-7-4"></span>Simple type A simple type denotes an element within ASN.1 that describes

<span id="page-7-5"></span>V2x catalog item A data item derived from one or more simple type(s) of a V2x

<span id="page-7-0"></span>provides the required result. V2x message A collection of data information provided in ASN.1 UPER en-

<span id="page-7-3"></span>V2x message element This term is used for an element that is contained in a V2x mes-

<span id="page-7-2"></span><span id="page-7-1"></span>V2x object Defines a set of data elements that is provided through a Sender-Receiver port to the RTE. V2x stack Software module(s) that processes V2x information according to

8 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

ification.

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<https://www.itu.int/rec/T-REC-X.690>

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-6"></span>[4] Specification of Default Error Tracer

<span id="page-8-7"></span>[5] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-8-10"></span>[8] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-8-8"></span>[6] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-9"></span>[7] Specification of PDU Router

<span id="page-8-11"></span>[9] Software Component Template

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for [V2xDM](#page-6-1).

General], which is also valid for [V2xDM](#page-6-1).

<span id="page-8-5"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

coding Rules (DER)

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-4"></span>[2] X.690 : Information technology - ASN.1 encoding rules: Specification of Basic Encoding Rules (BER), Canonical Encoding Rules (CER) and Distinguished En-

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-9-0"></span>**4 Constraints and assumptions**

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by China Communications Standards Association (CCSA), Car-2-Car-Consortium

• Service discovery is not managed by [V2xDM](#page-6-1). Either, the discovery for event types

10 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

is auto initialized or an SW-C is needed to manage service discovery.

<span id="page-9-1"></span>**4.1 Limitations**

and C-Roads platform.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 AUTOSAR DET (Default Error Tracer)**

<span id="page-10-2"></span>**5.2 AUTOSAR V2xFac (V2xFacilities)**

<span id="page-10-3"></span>**5.3 AUTOSAR V2xM (V2xManagement)**

The [V2xFac](#page-6-3) specified in [\[5\]](#page-8-7) provides V2x messages to the [V2xDM](#page-6-1).

The [V2xM](#page-6-4) module manages the operation of the V2X protocol stack.

<span id="page-10-5"></span>**5.5 AUTOSAR CnV2xMgt (ChineseV2xManagement)**

<span id="page-10-6"></span>**5.6 AUTOSAR RTE (Run Time Environment)**

<span id="page-10-7"></span>**5.7 AUTOSAR PDU Router (PduR)**

[\[6\]](#page-8-8)).

<span id="page-10-4"></span>**5.4 AUTOSAR CnV2xMsg (ChineseV2xMessage)**

function of the [\[4,](#page-8-6) SWS DET Module].

This section describes the relations of the [V2xDM](#page-6-1) module to other modules within the AUTOSAR basic software architecture. It outlines the modules that are required or optional for the realization of the [V2xDM](#page-6-1) module and services that this module uses.

In development mode, the [V2xDM](#page-6-1) module reports errors through the Det\_ReportError

The [CnV2xMsg](#page-6-5) provides Chinese V2X messages (e.g. BSM) to the V2xDataManager.

The [CnV2xMgt](#page-6-6) module manages the operation of the Chinese V2X protocol stack.

The V2xDataManager forwards V2x Signals to the upper layer through the [RTE](#page-6-2) (see

The V2xDataManager forwards V2x messages to the PduR (see [\[7\]](#page-8-9)) or optionally can

11 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

receive V2x messages from PduR (as an alternative to the [V2x stack](#page-7-1)).

[\[CP\\_SWS\\_V2xDM\\_01004\]](#page-30-3)

[\[CP\\_SWS\\_V2xDM\\_01005\]](#page-29-2)

[\[CP\\_SWS\\_V2xDM\\_00010\]](#page-19-2) [\[CP\\_SWS\\_V2xDM\\_00011\]](#page-19-3)

[\[CP\\_SWS\\_V2xDM\\_01005\]](#page-29-2)

[\[CP\\_SWS\\_V2xDM\\_01007\]](#page-31-2)

[\[CP\\_SWS\\_V2xDM\\_01007\]](#page-31-2)

[\[CP\\_SWS\\_V2xDM\\_01006\]](#page-32-4)

[\[CP\\_SWS\\_V2xDM\\_00102\]](#page-27-6)

[\[CP\\_SWS\\_V2xDM\\_00018\]](#page-21-0)

[\[CP\\_SWS\\_V2xDM\\_01004\]](#page-30-3)

[\[CP\\_SWS\\_V2xDM\\_01005\]](#page-29-2)

[\[CP\\_SWS\\_V2xDM\\_01006\]](#page-32-4)

[\[CP\\_SWS\\_V2xDM\\_00017\]](#page-21-1) [\[CP\\_SWS\\_V2xDM\\_01006\]](#page-32-4)

[\[CP\\_SWS\\_V2xDM\\_00010\]](#page-19-2)

[\[CP\\_SWS\\_V2xDM\\_00036\]](#page-19-5)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-13"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-11-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-11-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-11-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-11-14"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-11-15"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-11-16"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-11-7"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-11-12"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-11"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-11-6"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-11-4"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-11-1"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-11-17"></span>**[SRS\_BSW\_00424]** BSW module main processing

have parameters

detecting an error

implementation

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

functions shall not be allowed to enter

processing functions for read/receive and write/transmit data path

module shall return immediately

execute a service offered by a BSW module in different partitions

<span id="page-11-5"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[CP\\_SWS\\_V2xDM\\_00012\]](#page-20-4)

5

12 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-11-8"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_V2xDM\\_00101\]](#page-27-5)

<span id="page-11-2"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[CP\\_SWS\\_V2xDM\\_00009\]](#page-19-4)

development errors.

version and identification information

document.

The following tables reference the requirements specified in [\[8,](#page-8-10) SRS V2X Communication] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this

[\[CP\\_SWS\\_V2xDM\\_01004\]](#page-30-3)

[\[CP\\_SWS\\_V2xDM\\_00002\]](#page-15-0) [\[CP\\_SWS\\_V2xDM\\_00004\]](#page-16-0) [\[CP\\_SWS\\_V2xDM\\_00005\]](#page-18-0) [\[CP\\_SWS\\_V2xDM\\_00006\]](#page-18-1) [\[CP\\_SWS\\_V2xDM\\_00008\]](#page-19-6) [\[CP\\_SWS\\_V2xDM\\_00016\]](#page-21-2) [\[CP\\_SWS\\_V2xDM\\_00032\]](#page-25-1) [\[CP\\_SWS\\_V2xDM\\_00034\]](#page-26-0) [\[CP\\_SWS\\_V2xDM\\_00037\]](#page-26-1) [\[CP\\_SWS\\_V2xDM\\_00038\]](#page-25-2)

[\[CP\\_SWS\\_V2xDM\\_00007\]](#page-18-2) [\[CP\\_SWS\\_V2xDM\\_00033\]](#page-25-3) [\[CP\\_SWS\\_V2xDM\\_00039\]](#page-25-4) [\[CP\\_SWS\\_V2xDM\\_01010\]](#page-34-2)

[\[CP\\_SWS\\_V2xDM\\_00003\]](#page-15-1) [\[CP\\_SWS\\_V2xDM\\_00013\]](#page-20-5) [\[CP\\_SWS\\_V2xDM\\_00035\]](#page-21-3) [\[CP\\_SWS\\_V2xDM\\_01012\]](#page-30-4)

[\[CP\\_SWS\\_V2xDM\\_00032\]](#page-25-1)

[\[CP\\_SWS\\_V2xDM\\_00009\]](#page-19-4) [\[CP\\_SWS\\_V2xDM\\_01005\]](#page-29-2)

[\[CP\\_SWS\\_V2xDM\\_01010\]](#page-34-2)

[\[CP\\_SWS\\_V2xDM\\_00001\]](#page-15-2)

[\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00026\]](#page-23-1) [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00027\]](#page-23-2) [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00028\]](#page-24-1)

[\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00014\]](#page-21-4)

[\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00024\]](#page-23-3) [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00025\]](#page-23-4) [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00031\]](#page-24-2)

[\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00029\]](#page-24-3) [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00030\]](#page-24-4)

4

**Requirement Description Satisfied by**

or to the vehicle network.

elements shall be possible

messages to the vehicle network as a

have the same V2X message as

provide interfaces for module

V2X message elements

mathematical operations to re-scale

shall support selective distribution of V2X message data through V2X Data

**Table 6.1: Requirements Tracing**

13 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

selected information from a V2X message to the application layer and/

follow a naming rule

<span id="page-12-7"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-12-1"></span>**[SRS\_V2X\_26001]** The V2X system shall provide

<span id="page-12-3"></span>**[SRS\_V2X\_26002]** Transformation of V2X message

<span id="page-12-2"></span>**[SRS\_V2X\_26003]** It shall be possible to forward V2X

whole

<span id="page-12-5"></span>**[SRS\_V2X\_26004]** All elements of a V2X object shall

source

initialization

<span id="page-12-6"></span>**[SRS\_V2X\_26006]** The V2X Data Manager shall provide

<span id="page-12-0"></span>**[SRS\_V2X\_26010]** Regional V2X stack implementation

Manager

<span id="page-12-4"></span>**[SRS\_V2X\_26005]** Modules in the V2X stack shall

<span id="page-13-0"></span>**7 Functional specification**

chapter [10.](#page-37-0)

<span id="page-13-1"></span>**7.1 Overview**

context is called a "[V2x object](#page-7-2)".

[RTE](#page-6-2) to indicate the data reception.

This chapter defines the behavior of the [V2xDM](#page-6-1) module.

The API of the module is defined in chapter [8,](#page-28-0) while the configuration is defined in

**Figure 7.1: AUTOSAR layered view with V2xDM**

The V2x Data Manager ([V2xDM](#page-6-1)) is located on top of the regional [V2x stack](#page-7-1). It is a service layer and has the task to provide individual information from [V2x messages](#page-7-0), that was served from the regional [V2x stack](#page-7-1) below or through a PDU from the [PduR](#page-6-7), to the [RTE](#page-6-2) through Sender-Receiver Ports. Pre-defined means, that the VariableDataPrototypes are not created by the [V2xDM](#page-6-1). Which of the information from the [V2x](#page-7-0) [messages](#page-7-0) shall be provided through Sender-Receiver ports can be configured within the [V2xDM](#page-6-1) in its EcuC configuration (see chapter [10\)](#page-37-0). A Sender-Receiver port in this

The main task of the [V2xDM](#page-6-1) is to take over a [V2x message](#page-7-0) from the lower layer [V2x](#page-7-1) [stack](#page-7-1), decode it according to the defined [ASN.1](#page-6-8) codec definition of this message, extract the necessary [V2x message element](#page-7-3), set the data types of one or more S/R ports that was mapped in its EcuC configuration to this message and triggers the

It is also possible that a [V2x message](#page-7-0) doesn't need to be decoded within the [V2xDM](#page-6-1). Instead, the whole message can be forwarded to another ECU on the vehicle network

14 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

for further operation. In this case, the [V2xDM](#page-6-1) will forward the data to the [PduR](#page-6-7) to send the whole V2x message to the vehicle network as depicted in [Figure](#page-14-0) [7.2.](#page-14-0) If the above case is desired and additionally no element of this message is needed in an object, the

Info: In fact, this could be considered as a statically configured complex event processing (CEP) system, with the structured data transformation and conversion, in the

<span id="page-14-0"></span>**Figure 7.2: Routing of V2x messages to [PduR](#page-6-7) through the [V2xDM](#page-6-1)**

• Pass on the [V2x message](#page-7-0) to the [PduR](#page-6-7) to transmit the entire message to the vehicle network via bus communication. This is an optional step and can only be used if the [V2x message](#page-7-0) was provided by a [V2x stack](#page-7-1), not by the [PduR](#page-6-7) itself!

**–** (optionally) transform [simple type](#page-7-4)s into [V2x catalog item](#page-7-5)s (one or more simple types can be transformed into one [V2x catalog item](#page-7-5). Several [V2x catalog item](#page-7-5)s can be generated from one V2x message),

**–** write the [V2x catalog item](#page-7-5) into a variable data prototype of a S/R inter-

**–** call the [RTE](#page-6-2) to provide the results to a software component (SW-C) or to a SOME/IP transformer (depending on the configuration of the pre-configured

15 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

• Get a [V2x message](#page-7-0), either by the [V2x stack](#page-7-1) *OR* through [PduR](#page-6-7).

As a summary, the [V2xDM](#page-6-1) provides the following features:

• Forward contents of the [V2x messages](#page-7-0) to the [RTE](#page-6-2) by:

**–** decoding the ASN.1 coded [V2x message](#page-7-0),

[V2xDM](#page-6-1) does not decode this message.

context of the [V2x stack](#page-7-1) and RTE.

face,

S/R port).

This is illustrated in [Figure](#page-15-3) [7.3.](#page-15-3)

V2xDMLink

Catalog item

V2x Simple Type(s)

V2x message

<span id="page-15-3"></span>Variable-DataPrototype

**V2xDM**

the V2xDM.c

within the [V2xDM](#page-6-1).c

**PDU-Router**

*Upstream requirements:* [SRS\\_V2X\\_26010](#page-12-0)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

*Upstream requirements:* [SRS\\_V2X\\_26003](#page-12-2)

trigger the transmission of a PDU.c

[mapping] (1:1)

**Figure 7.3: Data flow diagram of an incoming V2x message**

<span id="page-15-2"></span>**[CP\_SWS\_V2xDM\_00001] Regional V2x stack provides the V2x message to the**

dThe regional [V2x stack](#page-7-1) shall forward any [V2x message](#page-7-0) that is processed by the [V2xDM](#page-6-1) module. Any security checks that is required by the regional [V2x stack](#page-7-1) (e.g. signature verification) shall successfully be done before the message is passed on to

dThe [V2xDM](#page-6-1) shall provide a configuration per [V2x message](#page-7-0) type in the EcuC configuration through [V2xDMMessage](#page-52-0) to indicate that this message is handled within the [V2xDM](#page-6-1). This configuration also contains information how to process this message

<span id="page-15-1"></span>**[CP\_SWS\_V2xDM\_00003] V2xDM shall optionally forward V2x messages to the**

dThe configuration of the [V2x message](#page-7-0) within the [V2xDM](#page-6-1) shall allow to indicate if that [V2x message](#page-7-0) shall be forwarded to the [PDU-Router](#page-6-7) (see [V2xDMPdu](#page-55-1)). If this configuration is active for a [V2x message](#page-7-0), the [V2xDM](#page-6-1) shall forward the received data to the [PDU-Router](#page-6-7) any time the message has been indicated by the [V2x stack](#page-7-1) and

16 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-15-0"></span>**[CP\_SWS\_V2xDM\_00002] Configuration of V2x messages in V2xDM**

[mapping] (1:1)

[transform (opt)] (1:1, n:1)

[ASN.1 decoding]

*Rationale*: This allows to forward the whole secured V2x message to the vehicle network to delegate the processing of the whole information in the receiving ECU (see [Figure](#page-14-0) [7.2\)](#page-14-0). This forwarding option ensures that only the [V2xDM](#page-6-1) needs an interface with the PDU router. A regional [V2x stack](#page-7-1) doesn't need to implement that. At the same time it allows to distribute any V2x message to a node on the network if decoding is too complex within this ECU or the V2x message information is only needed in one ECU as a whole. It should be noted that [ASN.1](#page-6-8) decoding is then needed in the

*Note*: The [V2xDM](#page-6-1) will forward any [V2x message](#page-7-0) that is provided by the underlying regional [V2x stack](#page-7-1). It will not check if it is a duplicate from a previously provided message, and will not guarantee ordering relations between the messages. Thus, if the [V2x stack](#page-7-1) provides a duplicated message, this will also appear as a duplicate on

<span id="page-16-0"></span>**[CP\_SWS\_V2xDM\_00004] [V2xDM](#page-6-1) configures references to S/R-port and associ-**

dThe [V2xDM](#page-6-1) shall provide an EcuC configuration that references pre-defined and ex-

This allows the definition of S/R ports and to reference the VariableDataPrototypes by the [V2xDM](#page-6-1) through configuration and the mapping of [V2x message elements](#page-7-3).

**Figure 7.4: V2x objects provided by the V2xDM as S/R ports**

17 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**ated VariableDataPrototypes in its EcuC configuration**

receiving ECU.

the vehicle network or [SWC](#page-6-9).

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

isting VariableDataPrototypes (see [\[9\]](#page-8-11)).c

One major goal of the [V2xDM](#page-6-1) is to provide a selective view to the [V2x message el](#page-7-3)[ement](#page-7-3)s contained in the [V2x message](#page-7-0). Ideally, these [V2x message element](#page-7-3)s are independent from the underlying regional [V2x stack](#page-7-1) and can be provided like a data catalog that contains unified [V2x catalog item](#page-7-5)s. For example, a view to the position, speed and heading of a car can be derived from a [V2x message](#page-7-0). This information can be provided as a unified set of [V2x catalog item](#page-7-5)s, independent from the underlying regional [V2x stack](#page-7-1). But one [V2x stack](#page-7-1) may define the speed with resolution of 1 m/s, the other defines a resolution of 2 m/s. The vehicle database engineer of an OEM decides to provide a unified [V2x catalog item](#page-7-5) "speed" within the vehicle network from the [V2x stack](#page-7-1) with a unit of 1 m/s. This requires a conversion function to be applied in the [V2xDM](#page-6-1) for one specific [V2x stack](#page-7-1), whereas the speed value of the other can be provided "as is". It depends on the variant which [V2x](#page-7-1) [stack](#page-7-1) and its set of [V2x message](#page-7-0)s are currently used and, depending on this, which sources are used to derive the [V2x catalog item](#page-7-5)s. These items are then mapped

To allow greater flexibility, the relations of [V2x message](#page-7-0)s, [V2x stack](#page-7-1) and [V2x cat](#page-7-5)[alog item](#page-7-5) are modelled in the EcuC configuration of the [V2xDM](#page-6-1). The basic blocks

<span id="page-17-1"></span>**Figure 7.5: EcuC modelling overview of the [V2xDM](#page-6-1)**

18 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

The EcuC model of the [V2xDM](#page-6-1) can roughly be divided into the following sections:

to the corresponding VariableDataPrototypes of the [V2x object](#page-7-2).

<span id="page-17-0"></span>**7.2 Modelling approach**

and their relations are shown in [Figure](#page-17-1) [7.5.](#page-17-1)

1. **V2x message representation:** Defines the [V2x message](#page-7-0) according to the [ASN.1](#page-6-8) ([UPER](#page-6-10)) format description in the specification. It defines all [simple type](#page-7-4)

2. **V2x Data Catalog:** This section models the [V2x catalog item](#page-7-5) and references the [V2x message element](#page-7-3)(s) from a V2x message. A conversion routine can be referenced to adapt the [V2x message element](#page-7-3) to a unified format

3. **V2x Data Mapping:** This section models the link between the VariableDataPrototype of the [V2x object](#page-7-2) and the [V2x catalog item](#page-7-5) and builds the connec-

4. **V2x object representation:** This section models the references to the Variable-DataPrototypes of the pre-defined [V2x object](#page-7-2) so that it can be addressed by

<span id="page-18-0"></span>**[CP\_SWS\_V2xDM\_00005] V2xDM provides references to [V2x message ele-](#page-7-3)**

dThe [V2xDM](#page-6-1) shall provide references to [simple type](#page-7-4)s of a [V2x message](#page-7-0). This allows to define a representation of the contents of a [V2x message](#page-7-0) through the EcuC configuration. It allows to identify the position of a [V2x message element](#page-7-3) in the [V2x](#page-7-0)

dThe [V2xDM](#page-6-1) shall define V2x data catalog that represents information from a V2x message. The [V2x catalog item](#page-7-5) is a one-to-one representation of a [simple type](#page-7-4) from a [V2x message](#page-7-0) or can even be a result of a calculation where one or more

<span id="page-18-2"></span>**[CP\_SWS\_V2xDM\_00007] V2xDM shall optionally transform [V2x message ele-](#page-7-3)**

dOptionally it shall be possible to define a transformation or conversion of at least one [simple type](#page-7-4) of a [V2x message](#page-7-0) into a V2x data link element (as the V2x Data Mapping) that can be mapped to a VariableDataPrototype. The transformation or conversion routine can either be provided by the [V2xDM](#page-6-1) or can be provided as an operation

In addition, the [V2xDM](#page-6-1) shall offer an interface for such a transformation or conversion

19 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

routine through a defined API (as a kind of a plug-in interface).c

<span id="page-18-1"></span>**[CP\_SWS\_V2xDM\_00006] [V2x catalog item](#page-7-5) shall be defined**

and [structured type](#page-6-11) elements in their order and representation.

and data type.

tion.

**[ment](#page-7-3)s**

[message](#page-7-0).c

the [V2xDM](#page-6-1).

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

[simple type](#page-7-4)s are involved.c

that can be configured.

**[ment](#page-7-3)s into [V2x catalog item](#page-7-5)s**

*Upstream requirements:* [SRS\\_V2X\\_26002](#page-12-3)

<span id="page-19-6"></span>**[CP\_SWS\_V2xDM\_00008] V2xDM links [V2x catalog item](#page-7-5)s to VariableDataPro-**

dThe [V2xDM](#page-6-1) shall map [V2x catalog item](#page-7-5) to a VariableDataPrototype of a S/R port.

The main operation within the [V2xDM](#page-6-1) is the decoding of the [V2x message](#page-7-0), the transformation of its [V2x message element](#page-7-3)s and to place the results into VariableDataPrototypes of the [V2x object](#page-7-2). This all depends on the EcuC configuration. Thus, the main part of the [V2xDM](#page-6-1) will consist of generated code as a result of the EcuC configuration. The static code part is mainly glue code to embed the [V2xDM](#page-6-1) into the

dThe [V2xDM](#page-6-1) shall reside in the same partition as the underlying [V2XStack](#page-7-1).c

dA call to [V2xDM\\_Init](#page-29-3) initializes all internal variables and set the [V2xDM](#page-6-1) module to

dIf development error reporting is enabled via [V2xDMDevErrorDetect](#page-39-0), [V2xDM](#page-6-1) shall call Det\_ReportError with the error code [V2xDM\\_E\\_UNINIT](#page-27-7) when any API other

dWhen [V2xDM\\_Init](#page-29-3) is called in initialized state, the [V2xDM](#page-6-1) module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with

20 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

than [V2xDM\\_Init](#page-29-3) or [V2xDM\\_GetVersionInfo](#page-30-5) is called in uninitialized state.c

The mapping shall be configured within its EcuC configuration.c

**totypes of a S/R-port**

AUTOSAR environment.

<span id="page-19-0"></span>**7.3 Module Handling**

<span id="page-19-5"></span>**[CP\_SWS\_V2xDM\_00036]**

<span id="page-19-1"></span>**7.3.1 Initialization**

<span id="page-19-4"></span>**[CP\_SWS\_V2xDM\_00009]**

<span id="page-19-2"></span>**[CP\_SWS\_V2xDM\_00010]**

<span id="page-19-3"></span>**[CP\_SWS\_V2xDM\_00011]**

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-11-3)

the initialization state.c

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-11-1)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-11-2) [SRS\\_V2X\\_26005](#page-12-4)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-11-3) [SRS\\_BSW\\_00450](#page-11-4)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

the error code [V2xDM\\_E\\_REINIT](#page-27-8) if development error reporting is enabled (see

Message receive indication is triggered asynchronously to the [V2xDM](#page-6-1) by the function call [V2xDM\\_V2xStackRxIndication](#page-31-3) from the regional [V2x stack](#page-7-1) or by the function call [V2xDM\\_RxIndication](#page-30-6) from the PDU-Router. To decouple actions taken inside the [V2xDM](#page-6-1) from the asynchronous calls, the main function [V2xDM\\_MainFunc](#page-32-5)[tion](#page-32-5) shall be called cyclically. The [V2xDM](#page-6-1) will typically call other modules (e.g. [RTE](#page-6-2))

dThe main function [V2xDM\\_MainFunction](#page-32-5) shall be called with the period configured in [V2xDMMainFunctionPeriod](#page-39-1). This function is used to perform operations within

dIf [V2xDMPduDirection](#page-56-0) is set to [V2XDM\\_PDU\\_SEND](#page-56-1), then [V2xDMPduRef](#page-56-2) references a global PDU. The regional [V2x stack](#page-7-1) has to call [V2xDM\\_V2xStackRxIndication](#page-31-3) with a reference to the message (symbolic name reference) to provide the message payload to the [V2xDM](#page-6-1). Every time this message is indicated, the [V2xDM](#page-6-1) shall call PduR\_V2xDMTransmit with PduInfoPtr->MetaDataPtr set to the NULL\_PTR and PduInfoPtr->SduLength to the length of the V2x message payload, and PduInfoPtr-

The [V2xDM](#page-6-1) gets the raw [V2x message](#page-7-0) (typically including the ITS-header) in [ASN.1](#page-6-8) [UPER](#page-6-10) format as input. These messages can either be provided directly by an integrated

21 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[V2x stack](#page-7-1) or can be provided as a PDU from the network by the [PduR](#page-6-7).

the [V2xDM](#page-6-1) and to call other modules if a trigger operation is required.c

[V2xDMDevErrorDetect](#page-39-0)).c

in the context of this main function.

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-11-5)

<span id="page-20-1"></span>**7.4 Data Transmission and Reception**

>SduDataPtr shall be set to the payload of the V2x message.c

<span id="page-20-4"></span>**[CP\_SWS\_V2xDM\_00012]**

<span id="page-20-2"></span>**7.4.1 Data Transmission**

<span id="page-20-5"></span>**[CP\_SWS\_V2xDM\_00013]**

<span id="page-20-3"></span>**7.4.2 Data Reception**

*Upstream requirements:* [SRS\\_V2X\\_26003](#page-12-2)

<span id="page-20-0"></span>**7.3.2 Scheduling**

<span id="page-21-3"></span>**[CP\_SWS\_V2xDM\_00035]**

underlying [V2x stack](#page-7-1).c

<span id="page-21-2"></span>**[CP\_SWS\_V2xDM\_00016]**

<span id="page-21-1"></span>**[CP\_SWS\_V2xDM\_00017]**

<span id="page-21-0"></span>**[CP\_SWS\_V2xDM\_00018]**

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-11-6)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-11-7)

function [V2xDM\\_MainFunction](#page-32-5).c

the [V2x object](#page-7-2)s and pass it on to the [RTE](#page-6-2).c

[sage](#page-7-0).c

*Upstream requirements:* [SRS\\_V2X\\_26003](#page-12-2)

<span id="page-21-4"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00014]** *Upstream requirements:* [SRS\\_V2X\\_26003](#page-12-2)

[V2xStackRxIndication](#page-31-3) from a regional [V2x stack](#page-7-1).

dThe [V2x message](#page-7-0) shall either be received through the [PDU-Router](#page-6-7) or through an

dIn a configuration where [V2xDMPduDirection](#page-56-0) is set to [V2XDM\\_PDU\\_RECEIVE](#page-56-3), the parameter [V2xDMPduRef](#page-56-2) shall reference a global PDU that provides the [V2x mes-](#page-7-0)

*Info:* It is rather assumed that no regional V2x stack is present in such a configuration.

*Note:* When configuring the [V2xDM](#page-6-1) make sure to configure a source for every [V2xDMMessage](#page-52-0). This source can either be an input from the [PduR](#page-6-7) as described in [\[CP\\_SWS\\_V2xDM\\_CONSTR\\_00014\]](#page-21-4) or the call of [V2xDM\\_-](#page-31-3)

dIf [V2xDMPduDirection](#page-56-0) is set to [V2XDM\\_PDU\\_SEND](#page-56-1), the [V2xDM](#page-6-1) forwards this message to the PDU-Router as specified in [\[CP\\_SWS\\_V2xDM\\_00013\]](#page-20-5). If [V2x object](#page-7-2)s are also assigned to this message, the [V2xDM](#page-6-1) shall also decode the message, prepare

dIf [V2xDMMsgQueue](#page-57-1) is present then any incoming [V2XMessage](#page-7-0) through a call of [V2xDM\\_V2xStackRxIndication](#page-31-3) or [V2xDM\\_RxIndication](#page-30-6) shall be placed into the queue and further processing of the message shall be postponed to the scheduled

dIf [V2xDMMsgQueue](#page-57-1) is present and an incoming [V2XMessage](#page-7-0) through a call of [V2xDM\\_V2xStackRxIndication](#page-31-3) or [V2xDM\\_RxIndication](#page-30-6) is received but the queue is full, the a RuntimeError [V2xDM\\_E\\_QUEUE\\_OVERRUN](#page-27-9) shall be reported

The queue configuration parameters [V2xDMMsgQueueElementSize](#page-58-1) and [V2xDMMsgQueueNumberOfEntries](#page-58-2) can be used to configure the message queue for incoming [V2x message](#page-7-0)s. If a queue is configured (by the pres-

22 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

through Det\_ReportRuntimeError and the message shall be dropped.c

ence of the container [V2xDMMsgQueue](#page-57-1)) the queue depth is specified by [V2xDMMsgQueueNumberOfEntries](#page-58-2). Each entry of the queue has the same size. The size of each queue entry is specified by [V2xDMMsgQueueElementSize](#page-58-1) and specifies the number of bytes of a message. This element size shall be able to

To support multiple regional [V2x stack](#page-7-1)s, the data model of the [V2xDM](#page-6-1) supports a hierarchical system. Every regional specific [V2x stack](#page-7-1) and its corresponding [V2x message](#page-7-0)s are configured in the [V2xDMStack](#page-51-2) and subsequent containers of [V2xDMMessage](#page-52-0)s that belongs to this stack. The configuration of various [V2x stack](#page-7-1)s and its [V2x message](#page-7-0)s is optional. Due to the support of the AUTOSAR Variant concept, the [V2x stack](#page-7-1) and its messages can be assigned to such variants to enable or disable them. The configuration of at least one container of [V2xDMStack](#page-51-2) is mandatory, even if just one regional [V2x stack](#page-7-1) is required. But the definition of variants is

**[CP\_SWS\_V2xDM\_CONSTR\_00019]** dFor a regional [V2x stack](#page-7-1) a container [V2xDMStack](#page-51-2) shall be defined. All [V2x message](#page-7-0) that the [V2xDM](#page-6-1) supports shall be

**[CP\_SWS\_V2xDM\_CONSTR\_00020]** dExactly one regional [V2x stack](#page-7-1) shall be

**[CP\_SWS\_V2xDM\_CONSTR\_00021]** dEach message shall be addressable by external module configurations. Therefore, the [V2xDMMessage](#page-52-0) container contains an

**[CP\_SWS\_V2xDM\_CONSTR\_00022]** dEach ASN.1 type, whether it is a structured type or a simple type, must be explicitly modeled and may only be used exactly once. It follows that each ASN.1 element representation may have only one parent node in

*Rationale*: For example, the configuration represents each instance of an [ASN.1](#page-6-8) type individually. It follows that the [V2xDMMessage](#page-52-0) container contains exactly one refer-

*Info*: This is necessary because the elements are used as source for the CatalogItems. If there are, for example, two elements of the same type in a sequence and model this

23 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

store the largest [V2XMessage](#page-7-0).

<span id="page-22-1"></span>**7.5.1 V2x message representation**

present per AUTOSAR variation.c

AUTOSAR SymbolicName.c

the [V2xDMMessage](#page-52-0) container.c

ence to each represented ASN.1 element.

only useful if more than one [V2x stack](#page-7-1) is used.

configured in subsequent containers of [V2xDMMessage](#page-52-0).c

<span id="page-22-0"></span>**7.5 Data Modelling**

type only once and then reference it from both elements, it would no longer be clear

**[CP\_SWS\_V2xDM\_CONSTR\_00023]** dThe shortnames assigned to the [V2xDMMessage](#page-52-0) containers shall be globally unique. There shall be no two [V2xDMMessage](#page-52-0) containers (within the same or) within different [V2xDMStack](#page-51-2)

As second essential part of the model, the data catalog offers the possibility to define a custom data set. This data set can then be used to fill the [V2x object](#page-7-2)s. Each item within this catalog is derived from one or many [V2x message element](#page-7-3)s. Each [V2XCatalogItem](#page-7-5) is an abstraction to the different regional V2X specifications. To enable compatibility between possibly deviating data representations in different regional

dFor each AUTOSAR variation, the [V2XCatalogItem](#page-7-5) needs to be connected to the corresponding [V2x message](#page-7-0). Each connection is configured as [V2xDMConnection](#page-44-1)

dThe sources of each [V2xDMConnection](#page-44-1) need to be elements of one message. Each source is a necessary piece of information for deriving the [V2x catalog item](#page-7-5)

dEach source is configured using the container [V2xDMConnectionSource](#page-45-1). The [SimpleType](#page-7-4) shall be identified using the [V2xDMConnectionSourceTargetRef](#page-46-1) reference. If one or multiple of its parents in the [ASN.1](#page-6-8) hierarchy is of type SequenceOf, for each of these parents the [V2xDMConnectionSourceContext](#page-47-0) container needs to be defined. The [V2xDMConnectionSourceContext](#page-47-0) container specifies a reference

24 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

dOnly [SimpleType](#page-7-4)s can be used as sources of the catalog items.c

which element should be used as source for the CatalogItem.

containers sharing the same shortname.c

<span id="page-23-0"></span>**7.5.2 V2x data catalog**

container.c

value.c

stacks, conversions can be applied.

<span id="page-23-3"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00024]** *Upstream requirements:* [SRS\\_V2X\\_26004](#page-12-5)

<span id="page-23-4"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00025]** *Upstream requirements:* [SRS\\_V2X\\_26004](#page-12-5)

<span id="page-23-1"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00026]** *Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

<span id="page-23-2"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00027]** *Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

to the corresponding SequenceOf root type and the accessed index of the SequenceOf

dIf the data type of the source message element does not correspond to the [V2x cat](#page-7-5)[alog item](#page-7-5) type, or if multiple sources are used to derive the item value, a conversion

The final part of the model is used to connect the [V2x object](#page-7-2) elements with [V2x](#page-7-5) [catalog item](#page-7-5)s. The connection is achieved by defining a [V2xDMLink](#page-41-1) container which contains a reference to the [V2XCatalogItem](#page-7-5) and one or more references of

dThe references of V2x object elements are configured as [V2xDMLink](#page-41-1). Each instance of the container shall have one reference to a [V2xDMCatalogItem](#page-43-1) and a reference

dOnly V2x object elements with a type capable of representing all possible values of

*Rationale*: It is not allowed that data from different messages are combined in the same V2x object. The [V2xDM](#page-6-1) does not assemble such messages. All elements inside one [V2XObject](#page-7-2) need to be filled for the V2x object to be dispatched. It follows that a V2x object can only ever be dispatched if all its elements are derived from the same message. If multiple messages provide all the sources for a V2x object, it is dispatched

25 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

to the V2x object element as [V2xDMLinkV2xObjectElementInstanceRef](#page-42-0).c

dAll elements inside one V2x object shall share only one source message.c

routine needs to be configured using the [V2xDMConversion](#page-48-1) container.c

to uniquely address the message element.c

<span id="page-24-1"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00028]** *Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

<span id="page-24-3"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00029]** *Upstream requirements:* [SRS\\_V2X\\_26006](#page-12-6)

<span id="page-24-4"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00030]** *Upstream requirements:* [SRS\\_V2X\\_26006](#page-12-6)

<span id="page-24-2"></span>**[CP\_SWS\_V2xDM\_CONSTR\_00031]** *Upstream requirements:* [SRS\\_V2X\\_26004](#page-12-5)

whenever one of the messages is received.

the [V2x catalog item](#page-7-5) type can be connected.c

<span id="page-24-0"></span>**7.5.3 V2x data mapping**

[V2XObject](#page-7-2) elements.

<span id="page-25-0"></span>**7.6 Message Decoding and Forwarding**

*Upstream requirements:* [SRS\\_V2X\\_26001,](#page-12-1) [SRS\\_V2X\\_26004](#page-12-5)

mapped to the respective [V2XCatalogItem](#page-7-5)s.c

*Upstream requirements:* [SRS\\_V2X\\_26002](#page-12-3)

dards and can vary.

<span id="page-25-1"></span>**[CP\_SWS\_V2xDM\_00032]**

<span id="page-25-3"></span>**[CP\_SWS\_V2xDM\_00033]**

be indicated to the RTE.c

<span id="page-25-4"></span>**[CP\_SWS\_V2xDM\_00039]**

[DECODING\\_FAILURE](#page-27-10).c

<span id="page-25-2"></span>**[CP\_SWS\_V2xDM\_00038]**

*Upstream requirements:* [SRS\\_V2X\\_26002](#page-12-3)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

The V2x-messages received by the [V2xDM](#page-6-1) are encoded in [ASN.1](#page-6-8) format ([UPER](#page-6-10) format). Before the data from such a message can be accessed, they are decoded into data structures that are accessible by a microcontroller (highly densed coding format). The exact encoding rule of an [ASN.1](#page-6-8) message is available through the individual stan-

dIf a message is provided to the [V2xDM](#page-6-1), either through PduR or the regional [V2x](#page-7-1) [stack](#page-7-1), and [V2x catalog item](#page-7-5)s are assigned to a V2x object for this message, then the [V2xDM](#page-6-1) will start decoding the message according to the configuration of the [V2xDMMessage](#page-52-0) and will fill in the VariableDataPrototypes of a [V2x object](#page-7-2) that are

dDuring the decoding of the [ASN.1](#page-6-8) coded V2x message, the decoder shall call a generated callback function for every StructuredType where the CallbackEnabled flag is set (see [V2xDMStructuredTypeSequenceOfCallbackEnabled](#page-66-0),

[V2xDMStructuredTypeSequenceCallbackEnabled](#page-61-0)). The implementation of this callback function shall be user specific (see [V2xDM\\_Callback\\_<Stack>](#page-33-2) [\\_<Msg>\\_<Type>](#page-33-2)). If this function returns E\_OK, the decoder proceeds its operation with decoding the next sequence of the V2x message. Any other return value will abort the decoding process and no [V2x object](#page-7-2) assigned to the V2x message will

dIf an error occurs during decoding of a [V2x message](#page-7-0) then [V2xDM](#page-6-1) shall generate a RuntimeError and call Det\_ReportRuntimeError with the error code [V2xDM\\_E\\_-](#page-27-10)

dIf the value of a [V2x catalog item](#page-7-5) is not an immediate copy of the [V2x mes](#page-7-3)[sage element](#page-7-3), the conversion function [<V2xDM\\_ItemConversionFunc>](#page-34-3) shall be applied to derive the value. The name of the conversion function shall be configured in [V2xDMConversionFunc](#page-49-1) as a parameter of the container [V2xDMConversion](#page-48-1) which

26 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[V2xDMStructuredTypeChoiceCallbackEnabled](#page-69-1) or

is a sub container of [V2xDMConnection](#page-44-1) inside the corresponding catalog item connection. The assigned conversion function name shall be unique and must not collide

A conversion function is needed if a [V2x catalog item](#page-7-5) is derived from one [V2x](#page-7-3) [message element](#page-7-3) and the source of this message element needs to be converted into another unit (e.g. through linear trasformation). Or a [V2x catalog item](#page-7-5) is derived from several [V2x message element](#page-7-3)s. In the latter case the conversion function generates the resulting [V2x catalog item](#page-7-5) out of the input values of the [V2x](#page-7-3)

An alternative to a user defined conversion function is the usage of standard conversion

*Note:* The conversion function will only be generated if a [V2x catalog item](#page-7-5) is referenced by a V2x object. Without a reference, no conversion function will be generated.

dThe V2xDM shall indicate any [V2x object](#page-7-2)s that are associated to the [V2x cata](#page-7-5)[log item](#page-7-5) of a [V2x message](#page-7-0) to the RTE only after the complete V2x message was

dIf an error occurs during conversion of a [V2x message](#page-7-0) then [V2xDM](#page-6-1) shall generate a RuntimeError and call Det\_ReportRuntimeError with the error code [V2xDM\\_E\\_-](#page-27-11)

*Note:* A [V2x object](#page-7-2) may be configured for transmission via SOME/IP. Values for the transformer and event type are configured accordingly. The V2x Data Manager does not manage service discovery. Either, event types are auto initialized on startup or are

27 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

successfully decoded and all [V2x object](#page-7-2)s have been filled completely.c

functions offered by the [V2xDM](#page-6-1), e.g. the [V2xDMConversionFunctionLinear](#page-50-1).

with an unrelated function's name.c

[message element](#page-7-3)s.

<span id="page-26-0"></span>**[CP\_SWS\_V2xDM\_00034]**

<span id="page-26-1"></span>**[CP\_SWS\_V2xDM\_00037]**

[CONVERSION\\_FAILURE](#page-27-11).c

managed by SW-C.

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

*Upstream requirements:* [SRS\\_V2X\\_26001](#page-12-1)

Details of the conversion flow can be found in [Figure](#page-36-2) [9.1.](#page-36-2)

<span id="page-27-7"></span>V2XDM\_E\_UNINIT 0x02

<span id="page-27-12"></span><span id="page-27-8"></span>V2XDM\_E\_REINIT 0x03

<span id="page-27-9"></span>V2XDM\_E\_QUEUE\_OVERRUN 0x10

<span id="page-27-11"></span><span id="page-27-10"></span>V2XDM\_E\_CONVERSION\_FAILURE 0x12

<span id="page-27-0"></span>**7.7 Error Classification**

API service call before the module has been

<span id="page-27-2"></span>**7.7.2 Runtime Errors**

message was received.

Call to V2xDM\_Init() after the module has already been initialized by a previous call to V2xDM\_Init().

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-11-8)

Indicates that the V2xDM queue is full while a new

Indicates that the conversion of the V2x message element into the catalog item has failed.

<span id="page-27-4"></span>**7.7.4 Extended Production Errors**

The [V2xDM](#page-6-1) module does not define production errors.

The [V2xDM](#page-6-1) module does not define extended production errors.

28 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-27-3"></span>**7.7.3 Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-11-8)

<span id="page-27-5"></span>**[CP\_SWS\_V2xDM\_00101] Definiton of development errors in module V2xDM**

*Type of error Related error code Error value* API service called with wrong parameter V2XDM\_E\_PARAM 0x01

An API service was called with a NULL pointer V2XDM\_E\_PARAM\_POINTER 0x04

<span id="page-27-6"></span>**[CP\_SWS\_V2xDM\_00102] Definiton of runtime errors in module V2xDM**

*Type of error Related error code Error value*

Indicates that the ASN.1 decoding has failed. V2XDM\_E\_DECODING\_FAILURE 0x11

<span id="page-27-1"></span>**7.7.1 Development Errors**

d

c

d

c

initialized

<span id="page-28-0"></span>**8 API specification**

[SWS\_BSW\_00212].

c

<span id="page-28-2"></span>**8.2 Imported types**

<span id="page-28-3"></span>**8.3 Type definitions**

<span id="page-28-4"></span>**8.3.1 V2xDM\_ConfigType**

*Kind* Structure

*Elements*

**Rep\_<Stack>\_<Msg>\_<Type>** d

*Name* V2xDm\_Rep\_<Stack>\_<Msg>\_<Type>

implementation specific *Type* –

*Comment* –

<span id="page-28-1"></span>**8.1 API parameter checking**

The V2x Data Manager module reports the development error [V2xDM\\_E\\_PARAM\\_-](#page-27-12) [POINTER](#page-27-12) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact behavior is specified in [SWS\_BSW\_00050] and

<span id="page-28-6"></span>**[CP\_SWS\_V2xDM\_01003] Definition of imported datatypes of module V2xDM** d

**[CP\_SWS\_V2xDM\_01009] Definition of datatype V2xDm\_**

<span id="page-28-5"></span>5

29 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

Std\_Types.h Std\_VersionInfoType

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Comtype ComStack\_Types.h PduIdType Rte Rte\_<SWC>.h Rte\_Instance Std Std\_Types.h Std\_ReturnType

4

This is a list of functions provided for upper layer modules and other [V2x stack](#page-7-1) mod-

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-11-9) [SRS\\_BSW\\_00358,](#page-11-10) [SRS\\_BSW\\_00414,](#page-11-11) [SRS\\_V2X\\_-](#page-12-4)

*Description* Service to initialize the module V2xDM. It initializes all variables and sets the module state to

30 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[\[CP\\_SWS\\_V2xDM\\_01008\]](#page-33-3)). The generated structure name will be derived from various container

<Type>: Container name of the V2xDMStructuredType where the callback references to.

*Description* This is a generated data structure used in the generated callback (see

names defined in the EcuC configuration:

<Stack>: Container name if V2xDMStack <Msg>: Container name of V2xDMMessage

<span id="page-29-2"></span>**[CP\_SWS\_V2xDM\_01005] Definition of API function V2xDM\_Init**

[26005](#page-12-4)

<span id="page-29-3"></span>void CfgPtr

*Parameters (in)* CfgPtr Component configuration structure

*Available via* V2xDM.h

<span id="page-29-0"></span>**8.4 Function definitions**

*Service Name* V2xDM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xDM.h

*Syntax* void V2xDM\_Init (

)

initialized.

c

ules.

d

c

<span id="page-29-1"></span>**8.4.1 V2xDM\_Init**

<span id="page-30-0"></span>**8.4.2 V2xDM\_GetVersionInfo**

*Service Name* V2xDM\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None

*Available via* V2xDM.h

<span id="page-30-1"></span>**8.5 Callback notifications**

<span id="page-30-2"></span>**8.5.1 V2xDM\_RxIndication**

*Upstream requirements:* [SRS\\_V2X\\_26003](#page-12-2)

*Service Name* V2xDM\_RxIndication

*Service ID [hex]* 0x07

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void V2xDM\_RxIndication (

)

<span id="page-30-6"></span>PduIdType RxPduId,

*Parameters (in)* RxPduId ID of the received PDU

const PduIdType PduInfoPtr

This is a list of functions provided for other modules.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void V2xDM\_GetVersionInfo (

)

d

c

d

<span id="page-30-3"></span>**[CP\_SWS\_V2xDM\_01004] Definition of API function V2xDM\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-11-12) [SRS\\_BSW\\_00482,](#page-12-7) [SRS\\_BSW\\_00003](#page-11-13)

<span id="page-30-5"></span>Std\_VersionInfoType VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information. Parameter shall not be NULL.

<span id="page-30-4"></span>**[CP\_SWS\_V2xDM\_01012] Definition of callback function V2xDM\_RxIndication**

5

31 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

*Description* Returns version information, vendor ID and AUTOSAR module ID of the component.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

*Description* Indication of a received PDU from a lower layer communication interface module (PduR).

<span id="page-31-2"></span>**[CP\_SWS\_V2xDM\_01007] Definition of callback function V2xDM\_V2xStackRxIn-**

MsgId Holds the identifier to the message

*Description* Function is called by the underlying V2x stack to provide a V2x message to the V2x Data

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

32 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

V2xMsgDataPtr Pointer to the V2x message data in ASN.1 UPER representation

V2xMsgDataLength Indicates the number of bytes provided to the function.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xDM.h

<span id="page-31-0"></span>**8.5.2 V2xDM\_V2xStackRxIndication**

*Service Name* V2xDM\_V2xStackRxIndication

)

Manager

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* V2xDM.h

<span id="page-31-1"></span>**8.6 Scheduled functions**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-11-14) [SRS\\_BSW\\_00360](#page-11-15)

<span id="page-31-3"></span>uint8\* V2xMsgDataPtr, uint32 V2xMsgDataLength

*Syntax* void V2xDM\_V2xStackRxIndication ( uint32 MsgId,

c

**dication**

d

c

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

been configured then this callout shall be called.

<span id="page-32-4"></span>**[CP\_SWS\_V2xDM\_01006] Definition of scheduled function V2xDM\_MainFunction**

*Upstream requirements:* [SRS\\_BSW\\_00432,](#page-11-6) [SRS\\_BSW\\_00373,](#page-11-16) [SRS\\_BSW\\_00424](#page-11-17)

*Description* Function is called periodically according the specified time interval.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

**[CP\_SWS\_V2xDM\_01001] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

33 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-32-0"></span>**8.6.1 V2xDM\_MainFunction**

<span id="page-32-5"></span>*Service Name* V2xDM\_MainFunction

*Service ID [hex]* 0x03

*Available via* V2xDM.h

<span id="page-32-1"></span>**8.7 Expected interfaces**

<span id="page-32-2"></span>**8.7.1 Mandatory interfaces**

<span id="page-32-3"></span>**8.7.2 Optional interfaces**

of the module.

ality of the module.

**V2xDM** d

c

*Syntax* void V2xDM\_MainFunction ( void )

d

c

**[CP\_SWS\_V2xDM\_01002] Definition of optional interfaces requested by module**

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-33-3"></span>**[CP\_SWS\_V2xDM\_01008] Definition of configurable interface V2xDM\_Call-**

[const V2xDm\\_Rep\\_<Stack>\\_<Msg>\\_<Type>](#page-28-5) StructData

*Return value* Std\_ReturnType E\_OK: Data are accepted, continue operation. E\_NOT\_OK: Data

*Description* This is a generated callback that is called after decoding a sequence, sequenceOf or union of

34 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

associated to this message.

<Type>: Name of the V2xDMStructuredType where this callback references to.

the V2x message. Individual functions are generated when the "...CalbackEnabled" flag is set in the configuration. The function name will be derived from various containernames in the Ecu

<span id="page-33-2"></span>are not accepted abort operation, do not send V2xObject(s)

–

Det\_ReportError Det.h Service to report development errors.

Rte\_<Mip>.h

There are currently no configurable interfaces available in V2xDM.

*Syntax* Std\_ReturnType V2xDM\_Callback\_<Stack>\_<Msg>\_<Type> (

*Parameters (in)* StructData Pointer to the structure that has been decoded.

<Msg>: Container name of V2xDMMessage

*API Function Header File Description*

Rte\_Write\_<p>\_<o> <application.h> or

are not fixed because they are configurable.

<span id="page-33-1"></span>**8.7.4 V2xDM\_Callback\_<Stack>\_<Msg>\_<Type>**

*Service Name* V2xDM\_Callback\_<Stack>\_<Msg>\_<Type>

C configuration: <Stack>: V2xDMStack

)

<span id="page-33-0"></span>**8.7.3 Configurable interfaces**

**back\_<Stack>\_<Msg>\_<Type>** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* V2xDM.h

c

**V2xDM** d

c

<span id="page-34-0"></span>**8.7.5 <V2xDM\_ItemConversionFunc>**

*Service Name* <V2xDM\_ItemConversionFunc>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* V2xDM.h

<span id="page-34-1"></span>**8.8 Service Interfaces**

*Upstream requirements:* [SRS\\_V2X\\_26002,](#page-12-3) [SRS\\_V2X\\_26006](#page-12-6)

*Syntax* Std\_ReturnType <V2xDM\_ItemConversionFunc> (

<GeneratedType> ...

<span id="page-34-3"></span><GeneratedType> ItemResult, <GeneratedType> ItemInput1,

*Return value* Std\_ReturnType E\_OK: Conversion successfully performed.

**versionFunc>**

*Parameters (in)*

d

c

type(s).

<span id="page-34-2"></span>**[CP\_SWS\_V2xDM\_01010] Definition of configurable interface <V2xDM\_ItemCon-**

ItemInput1 This value contains the SimpleType of the V2x message mapped

... This value contains the SimpleType of the V2x message mapped

Prototype of a V2x object. It allows to transform the V2x message element into the platform type of the VariableDataPrototype and/or to re-scale the value. If more than one V2x message element is assigned to the catalog item, further input elements will be added to the parameter list of the function. The function name will be derived from the configuration item V2x DMConversionFunc of the container V2xDMConversion in the EcuC configuration.

and is vendor specific.

and is vendor specific.

*Parameters (out)* ItemResult This value provides the result of the calculation. The data type

*Description* This is a generated callback that is called before a catalog item is written to a VariableData

The [V2xDM](#page-6-1) provides Sender-Receiver ports as service interfaces to the [RTE](#page-6-2). However, in contradiction to other service modules, the [V2xDM](#page-6-1) is not mandating specific ports and service interfaces to interconnect to the pre-defined S/R ports. The [V2xDM](#page-6-1) takes the information, which P-Port prototypes need to be generated from the EcuC configuration of [V2xDMLinkV2xObjectElementInstanceRef](#page-42-0)(s). This parameter references to the pre-defined RPortPrototype of a SenderReceiverInterface and its VariableDataPrototype, so that the [V2xDM](#page-6-1) can generate the necessary PPortProto-

35 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

refers to.

to the catalog item. The data type depends on the SimpleType

to the catalog item. The data type depends on the SimpleType

depends on the data type where V2xDMCatalogItemTypeRef

E\_NOT\_OK: Conversion failed. ItemResult is not valid.

**Figure 8.1: Generated PPortPrototype(s) by the [V2xDM](#page-6-1)**

36 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

«module» PduR

opt Send raw V2x message to the vehicle network

«module» V2xDM

V2xDM\_V2xStackRxIndication(uint32, uint8\*, uint32)

seq Decode and distribute V2x objects

-

V2xDM\_RxIndication(PduIdType, const PduIdType)

Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

 

> V2xDM\_Callback\_<Stack>\_<Msg>\_<Type> ([return] return: Std\_ReturnType, StructData: const V2xDm\_Rep\_<Stack>\_<Msg>\_<Type>)

!!

<V2xDM\_ItemConversionFunc> ([return] return: Std\_ReturnType, [out] ItemResult: <GeneratedType>, ItemInput1: <GeneratedType>, ...)

!! -

--

<span id="page-36-2"></span>**Figure 9.1: V2x message reception and processing**

37 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

 

 

Rte\_Write\_<p>\_<o>(Std\_ReturnType, Rte\_Instance, void)

<span id="page-36-0"></span>**9 Sequence diagrams**

<span id="page-36-1"></span>**9.1 V2x message reception**

alt Call through V2xFac

alt V2XDM\_E\_CONVERSION\_FAILURE

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

alt V2XDM\_E\_DECODING\_FAILURE

alt Successful decoding

opt Conversion required

opt Callback requested

«module» Det

«module» V2xBtp

alt Message reception through PduR

«module» V2xFac

AUTOSAR CP R24-11

«module» Rte

V2xDMMsgQueue: EcucParamConfContainerDef

V2xDMStack: EcucParamConfContainerDef

V2xDMCatalogItem: EcucParamConfContainerDef

V2xDMLink: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-37-0"></span>**10 Configuration specification**

General].

V2x\_DataManager.

<span id="page-37-2"></span>**10.1.1 V2xDM**

V2xDM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

(from ECUCParameterDefinitions)

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[3,](#page-8-5) SWS BSW

Chapter [10.1](#page-37-1) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

V2xDMGeneral: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

V2xDMConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: V2xDataManager**

38 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

Chapter [10.2](#page-91-0) specifies published information of the module V2x\_DataManager.

<span id="page-37-1"></span>**10.1 Containers and configuration parameters**

+container

**[ECUC\_V2xDM\_00001] Definition of EcucModuleDef V2xDM** d

+container

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-28-0)

**Module Name** V2xDM

**Post-Build Variant Support** false

**Included Containers**

<span id="page-38-0"></span>**10.1.2 V2xDMGeneral**

V2xDMGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** V2xDMGeneral **Parent Container** [V2xDM](#page-38-2)

c

**eral** d

**Configuration Parameters**

**Description** Configuration of the V2XDM module

**Container Name Multiplicity Scope / Dependency**

[V2xDMConfigSet](#page-41-2) 1 Container contains all configuration items for the V2xDM [V2xDMGeneral](#page-38-1) 1 This container contains the general configuration parameters of

> V2xDMMainFunctionPeriod: EcucFloatParamDef

V2xDMEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: V2xDMGeneral**

**[ECUC\_V2xDM\_00002] Definition of EcucParamConfContainerDef V2xDMGen-**

**Description** This container contains the general configuration parameters of the Vehicle-2-X Data

39 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

V2xDMDevErrorDetect: EcucBooleanParamDef defaultValue = false

V2xDMVersionInfoApi: EcucBooleanParamDef defaultValue = false

min = 0 max = INF defaultValue = 0.01 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

<span id="page-38-1"></span>Manager.

+parameter

+parameter

+parameter

<span id="page-38-2"></span>the Vehicle-2-X Data Manager.

**Supported Config Variants** VARIANT-PRE-COMPILE

AUTOSAR CP R24-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

+destination

**Included Parameters**

**No Included Containers**

**Parameter Name** V2xDMDevErrorDetect **Parent Container** [V2xDMGeneral](#page-38-1)

**Type** EcucBooleanParamDef

**Parameter Name** V2xDMMainFunctionPeriod

**Parent Container** [V2xDMGeneral](#page-38-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.01 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**riod** d

**tect** d

**Parameter Name Multiplicity ECUC ID**

[V2xDMDevErrorDetect](#page-39-0) 1 [\[ECUC\\_V2xDM\\_00003\]](#page-39-2) [V2xDMMainFunctionPeriod](#page-39-1) 1 [\[ECUC\\_V2xDM\\_00020\]](#page-39-3) [V2xDMVersionInfoApi](#page-40-1) 1 [\[ECUC\\_V2xDM\\_00004\]](#page-40-2) [V2xDMEcucPartitionRef](#page-40-3) 0..1 [\[ECUC\\_V2xDM\\_00098\]](#page-40-4)

<span id="page-39-2"></span>**[ECUC\_V2xDM\_00003] Definition of EcucBooleanParamDef V2xDMDevErrorDe-**

**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF.

**Link time** –

<span id="page-39-1"></span>**Post-build time** –

**Description** Specifies the period of main function V2xDM\_MainFunction in seconds.

**Link time** –

**Post-build time** –

40 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-39-3"></span>**[ECUC\_V2xDM\_00020] Definition of EcucFloatParamDef V2xDMMainFunctionPe-**

**Pre-compile time** X All Variants

<span id="page-39-0"></span>• true: enabled (ON) • false: disabled (OFF)

<span id="page-40-2"></span>**[ECUC\_V2xDM\_00004] Definition of EcucBooleanParamDef V2xDMVersionInfo**

**Description** Enable/disables the API for reading the version information of the V2xDM Module.

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where V2x Data Manager module is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00086] Definition of EcucParamConfContainerDef V2xDMConfig**

41 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-40-4"></span>**[ECUC\_V2xDM\_00098] Definition of EcucReferenceDef V2xDMEcucPartitionRef**

<span id="page-40-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-40-1"></span>• true: enabled (ON) • false: disabled (OFF)

**Api** d

c

d

c

**Set** d

**Parameter Name** V2xDMVersionInfoApi **Parent Container** [V2xDMGeneral](#page-38-1)

**Type** EcucBooleanParamDef

**Parameter Name** V2xDMEcucPartitionRef **Parent Container** [V2xDMGeneral](#page-38-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

<span id="page-40-0"></span>**10.1.3 V2xDMConfigSet**

**Value Configuration Class**

data manager. If this container is not present, no queue is used for incoming V2x messages. If it is present, the elements of the container specifies the queue depth and its elements.

V2xDMCatalogItem: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** V2xDMConfigSet

**Description** Container contains all configuration items for the V2xDM

[V2xDMCatalogItem](#page-43-1) 0..\* Contains all catalog items of the V2x DataManager

[V2xDMStack](#page-51-2) 1 Holds the V2x stack specific container and parameter.

V2xDMLinkCatalogItemRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination +reference

 - -

**Figure 10.3: V2xDMLink**

**[ECUC\_V2xDM\_00079] Definition of EcucParamConfContainerDef V2xDMLink** d

**Description** Defines the links between the VariableDataPrototypes of the V2x object to the V2x

**Link time** –

**Post-build time** –

42 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Pre-compile time** X All Variants

 

 -

--

-

<span id="page-41-1"></span>catalog items.

 -

[V2xDMLink](#page-41-1) 0..\* Defines the links between the VariableDataPrototypes of the V2x

[V2xDMMsgQueue](#page-57-1) 0..1 Specifies a message queue for incoming V2x messages of the

<span id="page-41-2"></span>object to the V2x catalog items.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [V2xDM](#page-38-2)

**Configuration Parameters**

**No Included Parameters**

<span id="page-41-0"></span>**10.1.4 V2xDMLink**

V2xDMLink: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** V2xDMLink **Parent Container** [V2xDMConfigSet](#page-41-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

V2xDMLinkV2xObjectElementInstanceRef: EcucInstanceReferenceDef

**Included Containers**

c

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

**Parameter Name Multiplicity ECUC ID**

**Description** References to the catalog item that is used for this link.

**Parameter Name** V2xDMLinkCatalogItemRef

**Type** Reference to [V2xDMCatalogItem](#page-43-1)

**Parameter Name** V2xDMLinkV2xObjectElementInstanceRef

<span id="page-42-0"></span>object.

**Parent Container** [V2xDMLink](#page-41-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**ObjectElementInstanceRef** d

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Parent Container** [V2xDMLink](#page-41-1)

[V2xDMLinkCatalogItemRef](#page-42-1) 1 [\[ECUC\\_V2xDM\\_00080\]](#page-42-2) [V2xDMLinkV2xObjectElementInstanceRef](#page-42-0) 1..\* [\[ECUC\\_V2xDM\\_00081\]](#page-42-3)

<span id="page-42-2"></span>**[ECUC\_V2xDM\_00080] Definition of EcucReferenceDef V2xDMLinkCatalogItem**

<span id="page-42-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-42-3"></span>**[ECUC\_V2xDM\_00081] Definition of EcucInstanceReferenceDef V2xDMLinkV2x**

**Description** This container references to the port prototype and VariableDataPrototype as a V2x

PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE IMPLEMENTATION-DATA-TYPE-ELEMENT\*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**Type** Instance reference to IMPLEMENTATION-DATA-TYPE-ELEMENT context:

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

43 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

V2xDMCatalogItemTypeRef: EcucForeignReferenceDef destinationType = SW-BASE-TYPE

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+subContainer

**Description** Contains all catalog items of the V2x DataManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the base type of this catalog item.

**Parameter Name** V2xDMCatalogItemTypeRef

**Parent Container** [V2xDMCatalogItem](#page-43-1)

V2xDMConnection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: V2xDMCatalog**

**[ECUC\_V2xDM\_00065] Definition of EcucParamConfContainerDef V2xDMCata-**

<span id="page-43-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMCatalogItemTypeRef](#page-43-2) 1 [\[ECUC\\_V2xDM\\_00064\]](#page-43-3)

[V2xDMConnection](#page-44-1) 0..\* Collects all connection information for this catalog item.

<span id="page-43-3"></span>**[ECUC\_V2xDM\_00064] Definition of EcucForeignReferenceDef V2xDMCatalog**

<span id="page-43-2"></span>5

44 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

V2xDMConnectionSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AtpBlueprint AtpBlueprintable BaseType

BaseTypes::SwBaseType

+subContainer

+subContainer

V2xDMConversion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-43-0"></span>**10.1.5 V2xDMCatalogItem**

**logItem** d

V2xDMCatalogItem: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** V2xDMCatalogItem **Parent Container** [V2xDMConfigSet](#page-41-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**ItemTypeRef** d

c

4

**[ECUC\_V2xDM\_00066] Definition of EcucParamConfContainerDef V2xDMCon-**

<span id="page-44-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMConnectionSource](#page-45-1) 1..\* Contains definition for the connected sources of V2x message items. [V2xDMConversion](#page-48-1) 0..1 Allows to define a conversion routine to adapt V2x simple item(s)

45 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

to the data catalog element.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity** 1

<span id="page-44-0"></span>**10.1.6 V2xDMConnection**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** V2xDMConnection **Parent Container** [V2xDMCatalogItem](#page-43-1)

**Description** Collects all connection information for this catalog item.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Scope / Dependency**

c

**nection** d

**Post-Build Variant Value** false

**Type** Foreign reference to SW-BASE-TYPE

V2xDMConnectionSourceContextIndex: EcucIntegerParamDef

V2XDM\_CONN\_SRC\_OP\_EXISTS: EcucEnumerationLiteralDef

V2XDM\_CONN\_SRC\_OP\_LENGTH: EcucEnumerationLiteralDef

V2xDMSimpleType: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

element. I.e. the V2x message element can be contained in a SequenceOf. In that case the index inside the SequenceOf must

be provided to avoid an ambiguous reference.

V2xDMConnectionSourceContextRef: EcucReferenceDef

V2xDMStructuredTypeSequenceOf: EcucParamConfContainerDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

+literal

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

<span id="page-45-0"></span>**10.1.7 V2xDMConnectionSource**

V2xDMConnectionSourceContext: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMConnectionSourceOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Container Name** V2xDMConnectionSource **Parent Container** [V2xDMConnection](#page-44-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

+subContainer

V2xDMConnectionSourceTargetRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Description** Contains definition for the connected sources of V2x message items.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Link time** –

**Post-build time** –

[V2xDMConnectionSourceOperator](#page-46-2) 0..1 [\[ECUC\\_V2xDM\\_00072\]](#page-46-3) [V2xDMConnectionSourceTargetRef](#page-46-1) 1 [\[ECUC\\_V2xDM\\_00073\]](#page-46-4)

[V2xDMConnectionSourceContext](#page-47-0) 0..\* Contains information to uniquely address a V2X message

46 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

+reference +destination

**Figure 10.5: V2xDMConnectionSource**

**[ECUC\_V2xDM\_00067] Definition of EcucParamConfContainerDef V2xDMCon-**

<span id="page-45-1"></span>**Pre-compile time** X All Variants

V2xDMConnectionSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**nectionSource** d

<span id="page-46-3"></span>**[ECUC\_V2xDM\_00072] Definition of EcucEnumerationParamDef V2xDMConnec-**

<span id="page-46-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**tionSourceOperator** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xDMConnectionSourceTargetRef

**Type** Reference to [V2xDMSimpleType](#page-71-1)

**Description** Links to the simple type of a V2x message.

**Parent Container** [V2xDMConnectionSource](#page-45-1)

<span id="page-46-0"></span>**10.1.8 V2xDMConnectionSourceContext**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SourceTargetRef** d

**Value Configuration Class**

**nectionSourceContext** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Parameter Name** V2xDMConnectionSourceOperator

**Description** Selects the source type of the operator.

EXISTS **Range** –

LENGTH

V2XDM\_CONN\_SRC\_OP\_

V2XDM\_CONN\_SRC\_OP\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-46-4"></span>**[ECUC\_V2xDM\_00073] Definition of EcucReferenceDef V2xDMConnection**

<span id="page-46-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00069] Definition of EcucParamConfContainerDef V2xDMCon-**

47 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parent Container** [V2xDMConnectionSource](#page-45-1)

**Type** EcucEnumerationParamDef

<span id="page-47-0"></span>message element can be contained in a SequenceOf. In that case the index inside the

SequenceOf must be provided to avoid an ambiguous reference.

**Pre-compile time** X All Variants

**Container Name** V2xDMConnectionSourceContext **Parent Container** [V2xDMConnectionSource](#page-45-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**SourceContextIndex** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SourceContextRef** d

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

c

c

**Description** Contains information to uniquely address a V2X message element. I.e. the V2x

**Link time** –

**Post-build time** –

[V2xDMConnectionSourceContextIndex](#page-47-1) 1 [\[ECUC\\_V2xDM\\_00070\]](#page-47-2) [V2xDMConnectionSourceContextRef](#page-47-3) 1 [\[ECUC\\_V2xDM\\_00071\]](#page-47-4)

<span id="page-47-2"></span>**[ECUC\_V2xDM\_00070] Definition of EcucIntegerParamDef V2xDMConnection**

<span id="page-47-1"></span>**Pre-compile time** X All Variants

**Description** Index to the SequenceOf element that the SourceContextRef references to.

**Link time** –

**Post-build time** –

<span id="page-47-4"></span>**[ECUC\_V2xDM\_00071] Definition of EcucReferenceDef V2xDMConnection**

<span id="page-47-3"></span>5

48 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** V2xDMConnectionSourceContextIndex **Parent Container** [V2xDMConnectionSourceContext](#page-47-0)

**Parameter Name** V2xDMConnectionSourceContextRef **Parent Container** [V2xDMConnectionSourceContext](#page-47-0)

**Description** Reference to the SequenceOf element of a V2x message.

**Type** Reference to [V2xDMStructuredTypeSequenceOf](#page-65-1)

V2xDMConversionFunctionLinear: EcucParamConfContainerDef

convert the V2x message element into the unified data catalog

V2xDMConversionFunctionLinearConstant: EcucFloatParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter +parameter

4

**Link time** –

**Post-build time** –

V2xDMConversionFunction: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**Container Name** V2xDMConversion **Parent Container** [V2xDMConnection](#page-44-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-48-1"></span>element.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

+parameter

V2xDMConversionFunc: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X All Variants

V2xDMConversionFunctionLinearFactor: EcucFloatParamDef

+choice

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6: V2xDMConversion**

**[ECUC\_V2xDM\_00068] Definition of EcucParamConfContainerDef V2xDMCon-**

**Description** Allows to define a conversion routine to adapt V2x simple item(s) to the data catalog

**Link time** –

**Post-build time** –

[V2xDMConversionFunc](#page-49-1) 1 [\[ECUC\\_V2xDM\\_00075\]](#page-49-2)

[V2xDMConversionFunction](#page-49-3) 0..1 Defines the conversion function container that shall be applied to

item.

49 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

<span id="page-48-0"></span>**10.1.9 V2xDMConversion**

V2xDMConversion: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**version** d

<span id="page-49-2"></span>**[ECUC\_V2xDM\_00075] Definition of EcucFunctionNameDef V2xDMConversion**

**Description** This parameter provides the function name for the callback <V2xDM\_ItemConversion

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00074] Definition of EcucChoiceContainerDef V2xDMConversion**

**Description** Defines the conversion function container that shall be applied to convert the V2x message element into the unified data catalog item.

**Link time** –

**Post-build time** –

[V2xDMConversionFunctionLinear](#page-50-1) 0..1 This container defines th parameter for the linear conversion routine.

50 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-49-3"></span>**Pre-compile time** X All Variants

and its base type.

<span id="page-49-1"></span>Func>.It is used to convert the simple type information into the data catalog item value

c

**Func** d

**Parameter Name** V2xDMConversionFunc **Parent Container** [V2xDMConversion](#page-48-1)

**Type** EcucFunctionNameDef

<span id="page-49-0"></span>**10.1.10 V2xDMConversionFunction**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Choice Container Name** V2xDMConversionFunction **Parent Container** [V2xDMConversion](#page-48-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**Function** d

c

<span id="page-50-0"></span>**10.1.11 V2xDMConversionFunctionLinear**

**Container Name** V2xDMConversionFunctionLinear **Parent Container** [V2xDMConversionFunction](#page-49-3)

**versionFunctionLinear** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FunctionLinearConstant** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**[ECUC\_V2xDM\_00076] Definition of EcucParamConfContainerDef V2xDMCon-**

<span id="page-50-1"></span>**Pre-compile time** X All Variants

**Description** This container defines th parameter for the linear conversion routine.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** V2xDMConversionFunctionLinearConstant

**Description** This parameter defines the offset to the linear conversion function

**Parent Container** [V2xDMConversionFunctionLinear](#page-50-1)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Link time** –

**Post-build time** –

[V2xDMConversionFunctionLinearConstant](#page-50-2) 1 [\[ECUC\\_V2xDM\\_00077\]](#page-50-3) [V2xDMConversionFunctionLinearFactor](#page-51-3) 1 [\[ECUC\\_V2xDM\\_00078\]](#page-51-4)

<span id="page-50-3"></span>**[ECUC\_V2xDM\_00077] Definition of EcucFloatParamDef V2xDMConversion**

<span id="page-50-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

51 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-51-4"></span>**[ECUC\_V2xDM\_00078] Definition of EcucFloatParamDef V2xDMConversion**

<span id="page-51-3"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-51-2"></span>**Post-build time** –

**[ECUC\_V2xDM\_00005] Definition of EcucParamConfContainerDef V2xDMStack** d

**[ECUC\_V2xDM\_00006] Definition of EcucParamConfContainerDef V2xDMMes-**

52 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Description** Holds the V2x stack specific container and parameter.

[V2xDMMessage](#page-52-0) 1..\* Definition of a V2x message and its layout

**Container Name Multiplicity Scope / Dependency**

**FunctionLinearFactor** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** V2xDMStack **Parent Container** [V2xDMConfigSet](#page-41-2)

**Value Configuration Class**

<span id="page-51-0"></span>**10.1.12 V2xDMStack**

**Configuration Parameters**

**No Included Parameters**

<span id="page-51-1"></span>**10.1.13 V2xDMMessage**

**Included Containers**

c

**sage** d

c

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Parameter Name** V2xDMConversionFunctionLinearFactor **Parent Container** [V2xDMConversionFunctionLinear](#page-50-1)

**Description** This defines the scale factor for the linear conversion function.

configuration of the V2xDM to serve as the UpperLayer of the

**Container Name** V2xDMMessage **Parent Container** [V2xDMStack](#page-51-2)

**Parameter Name** V2xDMMsgId **Parent Container** [V2xDMMessage](#page-52-0)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** Definition of a V2x message and its layout

<span id="page-52-0"></span>**Pre-compile time** X All Variants

PDU-Router module.

simple types.

**Link time** –

**Post-build time** –

[V2xDMMsgId](#page-52-1) 1 [\[ECUC\\_V2xDM\\_00088\]](#page-52-2) [V2xDMMsgRootRef](#page-53-0) 1 [\[ECUC\\_V2xDM\\_00012\]](#page-53-1)

[V2xDMPdu](#page-55-1) 0..1 Container for parameters that are necessary for the

[V2xDMStructuredType](#page-59-0) 0..\* Definition of structured types in a V2x message

<span id="page-52-2"></span>**[ECUC\_V2xDM\_00088] Definition of EcucIntegerParamDef V2xDMMsgId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

53 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Description** Identifier of the message. The set of V2x message identifiers shall be consecutive and

**Pre-compile time** X All Variants

[V2xDMSimpleType](#page-71-1) 0..\* Definition of simple types within a V2x message as a choice of

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-52-1"></span>gapless.

<span id="page-53-1"></span>**[ECUC\_V2xDM\_00012] Definition of EcucChoiceReferenceDef V2xDMMsgRoot**

<span id="page-53-0"></span>**Pre-compile time** X All Variants

**Description** This element links to the first structured element within the V2x message.

**Link time** –

**Post-build time** –

54 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Type** Choice reference to [ [V2xDMSimpleType,](#page-71-1) [V2xDMStructuredType](#page-59-0) ]

**Ref** d

c

**Parameter Name** V2xDMMsgRootRef **Parent Container** [V2xDMMessage](#page-52-0)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

V2xDMStructuredTypeChoice: EcucParamConfContainerDef

V2xDMSimpleTypeInteger: EcucParamConfContainerDef

V2xDMSimpleTypeOctetString: EcucParamConfContainerDef

V2xDMSimpleTypeBitString: EcucParamConfContainerDef

V2xDMSimpleTypeBoolean: EcucParamConfContainerDef

V2xDMSimpleTypeCharString: EcucParamConfContainerDef

V2xDMSimpleTypeEnum: EcucParamConfContainerDef

V2xDMStructuredTypeSequence: EcucParamConfContainerDef

V2xDMStructuredTypeSequenceOf: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 V2xDMMsgId: EcucIntegerParamDef

+parameter

+choice

+choice

+choice

+choice

+choice

+choice

+choice

+choice

+choice

**Figure 10.7: V2xDMMessage**

55 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMMessage: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

V2xDMSimpleType: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMStructuredType: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

V2xDMMsgRootRef: EcucChoiceReferenceDef

V2xDMPdu: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+subContainer

lowerMultiplicity = 0

+subContainer

+reference

V2xDMStack: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Pdu: EcucParamConfContainerDef

(from EcucPdu)

V2XDM\_PDU\_RECEIVE: EcucEnumerationLiteralDef

V2XDM\_PDU\_SEND: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+literal

+literal

<span id="page-55-0"></span>**10.1.14 V2xDMPdu**

V2xDMPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** V2xDMPdu **Parent Container** [V2xDMMessage](#page-52-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

V2xDMPduId: EcucIntegerParamDef

<span id="page-55-1"></span>**Figure 10.8: V2xDMPdu**

**[ECUC\_V2xDM\_00087] Definition of EcucParamConfContainerDef V2xDMPdu** d

**Description** Container for parameters that are necessary for the configuration of the V2xDM to serve as the UpperLayer of the PDU-Router module.

**Link time** –

**Post-build time** –

[V2xDMPduDirection](#page-56-0) 1 [\[ECUC\\_V2xDM\\_00091\]](#page-56-4) [V2xDMPduId](#page-56-5) 1 [\[ECUC\\_V2xDM\\_00089\]](#page-56-6) [V2xDMPduRef](#page-56-2) 1 [\[ECUC\\_V2xDM\\_00090\]](#page-56-7)

56 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true V2xDMPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 V2xDMPduDirection: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

<span id="page-56-0"></span>message as raw data to the PduR. V2XDM\_PDU\_RECEIVE - V2xDM receives the V2x

<span id="page-56-5"></span>the API calls PduR\_V2xDMRxIndication to receive I-PDUs from the PduR (ComIP-du

For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs call Pdu

<span id="page-56-4"></span>**[ECUC\_V2xDM\_00091] Definition of EcucEnumerationParamDef V2xDMPduDi-**

**Description** Defines the direction of the PDU: V2XDM\_PDU\_SEND - V2xDM passes on the V2x

<span id="page-56-3"></span><span id="page-56-1"></span>V2XDM\_PDU\_SEND –

**Link time** –

**Post-build time** –

<span id="page-56-6"></span>**[ECUC\_V2xDM\_00089] Definition of EcucIntegerParamDef V2xDMPduId** d

R\_V2xDMTransmit to transmit I-PDUs.

**Link time** –

**Post-build time** –

<span id="page-56-7"></span>**[ECUC\_V2xDM\_00090] Definition of EcucReferenceDef V2xDMPduRef** d

<span id="page-56-2"></span>5

57 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

Direction: Receive)

**Description** The numerical value used as the ID of this I-PDU. The ComIPduHandleId is required by

**Pre-compile time** X All Variants

message through the PduR (no V2x stack present in the ECU).

**Pre-compile time** X All Variants

**rection** d

c

**Parameter Name** V2xDMPduDirection **Parent Container** [V2xDMPdu](#page-55-1)

**Type** EcucEnumerationParamDef

**Range** V2XDM\_PDU\_RECEIVE –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xDMPduId **Parent Container** [V2xDMPdu](#page-55-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Parameter Name** V2xDMPduRef **Parent Container** [V2xDMPdu](#page-55-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Description** Reference to the global Pdu structure.

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

V2xDMMsgQueueNumberOfEntries: EcucIntegerParamDef

<span id="page-57-1"></span>container is not present, no queue is used for incoming V2x messages. If it is present,

the elements of the container specifies the queue depth and its elements.

V2xDMMsgQueueElementSize: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.9: V2xDMMsgQueue**

**[ECUC\_V2xDM\_00102] Definition of EcucParamConfContainerDef V2xDMMsg**

**Description** Specifies a message queue for incoming V2x messages of the data manager. If this

**Link time** –

**Post-build time** –

[V2xDMMsgQueueElementSize](#page-58-1) 1 [\[ECUC\\_V2xDM\\_00097\]](#page-58-3) [V2xDMMsgQueueNumberOfEntries](#page-58-2) 1 [\[ECUC\\_V2xDM\\_00096\]](#page-58-4)

58 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant Value** false

<span id="page-57-0"></span>**10.1.15 V2xDMMsgQueue**

**Scope / Dependency** scope: local

**Container Name** V2xDMMsgQueue **Parent Container** [V2xDMConfigSet](#page-41-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

V2xDMMsgQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Value Configuration Class**

c

**Queue** d

<span id="page-58-3"></span>**[ECUC\_V2xDM\_00097] Definition of EcucIntegerParamDef V2xDMMsgQueueEle-**

**Description** Size of a queue entry in bytes. All queue entries have the same size. The value shall be large enough to store the largest V2x message.

**Link time** –

**Post-build time** –

<span id="page-58-4"></span>**[ECUC\_V2xDM\_00096] Definition of EcucIntegerParamDef V2xDMMsgQueue**

**Description** Specifies the number of Queue entries for incoming V2x messages. One entry per V2x

**Pre-compile time** X All Variants

only in the V2xDM\_RxIndication.

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00007] Definition of EcucChoiceContainerDef V2xDMStructured**

59 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-58-1"></span>**Pre-compile time** X All Variants

dependency: This value shall be set if V2xDMQueueNumberOfEntries > 0.

<span id="page-58-2"></span>message. A number of 0 in this field disables the queue and actions are performed

**mentSize** d

**Parameter Name** V2xDMMsgQueueElementSize

**Parameter Name** V2xDMMsgQueueNumberOfEntries

**Parent Container** [V2xDMMsgQueue](#page-57-1)

**Type** EcucIntegerParamDef

**Parent Container** [V2xDMMsgQueue](#page-57-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**NumberOfEntries** d

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.1.16 V2xDMStructuredType**

c

c

**Type** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Choice Container Name** V2xDMStructuredType **Parent Container** [V2xDMMessage](#page-52-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Description** Definition of structured types in a V2x message

**Container Name Multiplicity Scope / Dependency**

<span id="page-59-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeChoice](#page-69-2) 0..1 Defines a choice of elements within a V2x message. [V2xDMStructuredTypeSequence](#page-60-1) 0..1 Defines a sequence of elements within a V2x message.

[V2xDMStructuredTypeSequenceOf](#page-65-1) 0..1 Defines a list of elements within a V2x message. Comparable to an array.

60 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

+destination

+destination

+parameter

+reference

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleType: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMStructuredTypeChoiceOptionIndex: EcucIntegerParamDef

V2xDMStructuredTypeChoiceOptionType: EcucChoiceReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

V2xDMStructuredTypeSequenceOfType: EcucChoiceReferenceDef

> V2xDMStructuredType: EcucChoiceContainerDef

+choice +destination

V2xDMStructuredTypeChoiceOption: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

V2xDMStructuredTypeChoiceIsExtensible: EcucBooleanParamDef

V2xDMStructuredTypeChoiceCallbackEnabled: EcucBooleanParamDef

**Figure 10.10: V2xDMMessageStructuredTypes**

**[ECUC\_V2xDM\_00010] Definition of EcucParamConfContainerDef V2xDMStruc-**

<span id="page-60-1"></span>5

61 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-60-0"></span>**10.1.17 V2xDMStructuredTypeSequence**

**Container Name** V2xDMStructuredTypeSequence

**Description** Defines a sequence of elements within a V2x message.

**Parent Container** [V2xDMStructuredType](#page-59-0)

+parameter

+choice

+subContainer

+reference

+parameter

+subContainer

V2xDMStructuredTypeSequenceOfIsExtensible: EcucBooleanParamDef

V2xDMStructuredTypeSequenceOfConstr: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMStructuredTypeSequenceOf: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMStructuredTypeChoice: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**turedTypeSequence** d

**Post-Build Variant Multiplicity** false

AUTOSAR CP R24-11

V2xDMStructuredTypeSequenceOfConstrMin: EcucIntegerParamDef

V2xDMStructuredTypeSequenceOfCallbackEnabled: EcucBooleanParamDef

> V2xDMStructuredTypeSequenceOfConstrMax: EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeSequenceCallbackEnabled](#page-61-0) 1 [\[ECUC\\_V2xDM\\_00094\]](#page-61-1) [V2xDMStructuredTypeSequenceIsExtensible](#page-61-2) 1 [\[ECUC\\_V2xDM\\_00025\]](#page-61-3)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMStructuredTypeSequenceCallbackEnabled

**Parameter Name** V2xDMStructuredTypeSequenceIsExtensible

'...').

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [V2xDMStructuredTypeSequence](#page-60-1)

**Type** EcucBooleanParamDef

**Description** Enables a callback when the structure has been decoded.

**Parent Container** [V2xDMStructuredTypeSequence](#page-60-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Child](#page-62-1)

c

c

[V2xDMStructuredTypeSequence](#page-62-1)

**TypeSequenceCallbackEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**TypeSequenceIsExtensible** d

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Pre-compile time** X All Variants

1..\* Declares all attributes for a child element in the ASN.1 structured

<span id="page-61-0"></span>type sequence element.

<span id="page-61-1"></span>**[ECUC\_V2xDM\_00094] Definition of EcucBooleanParamDef V2xDMStructured**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_V2xDM\_00025] Definition of EcucBooleanParamDef V2xDMStructured**

**Description** Defines if this sequence can be extended in the future (typically declared in ASN.1 with

<span id="page-61-2"></span>5

62 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

V2xDMStructuredTypeSequenceChild: EcucParamConfContainerDef

V2xDMStructuredTypeSequenceIsExtensible: EcucBooleanParamDef

V2xDMStructuredTypeSequenceCallbackEnabled: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

4

**Link time** – **Post-build time** –

+subContainer

+parameter

**Figure 10.11: V2xDMMessageStructuredOf- and Choice Types**

**[ECUC\_V2xDM\_00021] Definition of EcucParamConfContainerDef V2xDMStruc-**

**Description** Declares all attributes for a child element in the ASN.1 structured type sequence

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeSequenceChildAttribute](#page-63-0) 1 [\[ECUC\\_V2xDM\\_00022\]](#page-63-1) [V2xDMStructuredTypeSequenceChildDefault](#page-63-2) 0..1 [\[ECUC\\_V2xDM\\_00092\]](#page-63-3) [V2xDMStructuredTypeSequenceChildIndex](#page-64-0) 1 [\[ECUC\\_V2xDM\\_00023\]](#page-64-1) [V2xDMStructuredTypeSequenceChildType](#page-64-2) 1 [\[ECUC\\_V2xDM\\_00024\]](#page-64-3)

63 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Pre-compile time** X All Variants

+parameter

V2xDMStructuredTypeSequence: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-62-0"></span>**10.1.18 V2xDMStructuredTypeSequenceChild**

**Container Name** V2xDMStructuredTypeSequenceChild **Parent Container** [V2xDMStructuredTypeSequence](#page-60-1)

<span id="page-62-1"></span>element.

**Parameter Name Multiplicity ECUC ID**

**turedTypeSequenceChild** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency**

c

<span id="page-63-1"></span>**[ECUC\_V2xDM\_00022] Definition of EcucEnumerationParamDef V2xDMStruc-**

<span id="page-63-0"></span>–

–

<span id="page-63-2"></span>–

**Pre-compile time** X All Variants

V2XDM\_STRUCTURED\_TYPE\_

V2XDM\_STRUCTURED\_TYPE\_

V2XDM\_STRUCTURED\_TYPE\_

**Link time** –

**Post-build time** –

<span id="page-63-3"></span>**[ECUC\_V2xDM\_00092] Definition of EcucStringParamDef V2xDMStructuredType**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

64 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

SEQUENCE\_CHILD\_ ATTRIBUTE\_DEFAULT

SEQUENCE\_CHILD\_ ATTRIBUTE\_NONE

SEQUENCE\_CHILD\_ ATTRIBUTE\_OPTIONAL

**Parameter Name** V2xDMStructuredTypeSequenceChildDefault **Parent Container** [V2xDMStructuredTypeSequenceChild](#page-62-1) **Description** Default values of the structure.

**turedTypeSequenceChildAttribute** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SequenceChildDefault** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucStringParamDef

**Range**

c

c

**Parameter Name** V2xDMStructuredTypeSequenceChildAttribute

**Parent Container** [V2xDMStructuredTypeSequenceChild](#page-62-1) **Description** Select the attribute of a sequence element.

**Type** EcucEnumerationParamDef

<span id="page-64-1"></span>**[ECUC\_V2xDM\_00023] Definition of EcucIntegerParamDef V2xDMStructured**

<span id="page-64-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Reference to the child element in the structure as a simple or structured type.

**Link time** –

**Post-build time** –

65 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Type** Choice reference to [ [V2xDMSimpleType,](#page-71-1) [V2xDMStructuredType](#page-59-0) ]

<span id="page-64-3"></span>**[ECUC\_V2xDM\_00024] Definition of EcucChoiceReferenceDef V2xDMStructured**

<span id="page-64-2"></span>**Pre-compile time** X All Variants

**TypeSequenceChildIndex** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**TypeSequenceChildType** d

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

c

c

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name** V2xDMStructuredTypeSequenceChildIndex **Parent Container** [V2xDMStructuredTypeSequenceChild](#page-62-1)

**Parameter Name** V2xDMStructuredTypeSequenceChildType **Parent Container** [V2xDMStructuredTypeSequenceChild](#page-62-1)

**Description** Define the index of the element within the structure.

+destination

+destination

V2XDM\_STRUCTURED\_TYPE\_SEQUENCE\_CHILD\_ATTRIBUTE\_DEFAULT: EcucEnumerationLiteralDef

V2XDM\_STRUCTURED\_TYPE\_SEQUENCE\_CHILD\_ATTRIBUTE\_NONE: EcucEnumerationLiteralDef

V2XDM\_STRUCTURED\_TYPE\_SEQUENCE\_CHILD\_ATTRIBUTE\_OPTIONAL: EcucEnumerationLiteralDef

<span id="page-65-0"></span>**10.1.19 V2xDMStructuredTypeSequenceOf**

**Container Name** V2xDMStructuredTypeSequenceOf

**Parent Container** [V2xDMStructuredType](#page-59-0)

**turedTypeSequenceOf** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

V2xDMStructuredTypeSequenceChildAttribute: EcucEnumerationParamDef

+literal

**Figure 10.12: V2xDMStructuredTypeSequenceChild**

**[ECUC\_V2xDM\_00009] Definition of EcucParamConfContainerDef V2xDMStruc-**

<span id="page-65-1"></span>**Pre-compile time** X All Variants

**Description** Defines a list of elements within a V2x message. Comparable to an array.

**Link time** –

**Post-build time** –

66 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

+literal

V2xDMStructuredTypeSequenceChildDefault: EcucStringParamDef

V2xDMStructuredTypeSequenceChildIndex: EcucIntegerParamDef

V2xDMStructuredTypeSequenceChildType: EcucChoiceReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMStructuredTypeSequenceChild: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

V2xDMSimpleType: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMStructuredType: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

0..\* This container defines the constraints of the SequenceOf parent

**Included Parameters**

**Included Containers**

[Constr](#page-67-3)

c

c

[V2xDMStructuredTypeSequenceOf](#page-67-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**TypeSequenceOfIsExtensible** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**TypeSequenceOfCallbackEnabled** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMStructuredTypeSequenceOfCallbackEnabled

**Parameter Name** V2xDMStructuredTypeSequenceOfIsExtensible

**Parent Container** [V2xDMStructuredTypeSequenceOf](#page-65-1)

**Type** EcucBooleanParamDef

**Description** Enables a generated callback when the structure is decoded.

**Parent Container** [V2xDMStructuredTypeSequenceOf](#page-65-1)

**Type** EcucBooleanParamDef

[V2xDMStructuredTypeSequenceOfCallbackEnabled](#page-66-0) 1 [\[ECUC\\_V2xDM\\_00093\]](#page-66-1) [V2xDMStructuredTypeSequenceOfIsExtensible](#page-66-2) 0..1 [\[ECUC\\_V2xDM\\_00027\]](#page-66-3) [V2xDMStructuredTypeSequenceOfType](#page-67-1) 1 [\[ECUC\\_V2xDM\\_00026\]](#page-67-2)

<span id="page-66-0"></span>container.

<span id="page-66-1"></span>**[ECUC\_V2xDM\_00093] Definition of EcucBooleanParamDef V2xDMStructured**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-66-2"></span>**Post-build time** –

**Description** Defines if the SequenceOf is extensible in the future (marked as '...' in ASN.1)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

67 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-66-3"></span>**[ECUC\_V2xDM\_00027] Definition of EcucBooleanParamDef V2xDMStructured**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-67-1"></span>4

<span id="page-67-2"></span>**[ECUC\_V2xDM\_00026] Definition of EcucChoiceReferenceDef V2xDMStructured**

**Pre-compile time** X All Variants

**Scope / Dependency**

**TypeSequenceOfType** d

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

**turedTypeSequenceOfConstr** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parameter Name** V2xDMStructuredTypeSequenceOfType **Parent Container** [V2xDMStructuredTypeSequenceOf](#page-65-1)

<span id="page-67-0"></span>**10.1.20 V2xDMStructuredTypeSequenceOfConstr**

**Container Name** V2xDMStructuredTypeSequenceOfConstr **Parent Container** [V2xDMStructuredTypeSequenceOf](#page-65-1)

**Description** Reference to the next structured or simple type.

**Type** Choice reference to [ [V2xDMSimpleType,](#page-71-1) [V2xDMStructuredType](#page-59-0) ]

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00028] Definition of EcucParamConfContainerDef V2xDMStruc-**

<span id="page-67-3"></span>**Pre-compile time** X All Variants

**Description** This container defines the constraints of the SequenceOf parent container.

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeSequenceOfConstrMax](#page-68-0) 0..1 [\[ECUC\\_V2xDM\\_00030\]](#page-68-1) [V2xDMStructuredTypeSequenceOfConstrMin](#page-68-2) 0..1 [\[ECUC\\_V2xDM\\_00029\]](#page-68-3)

68 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

c

c

<span id="page-68-1"></span>**[ECUC\_V2xDM\_00030] Definition of EcucIntegerParamDef V2xDMStructured**

<span id="page-68-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-68-2"></span>**Post-build time** –

<span id="page-68-3"></span>**[ECUC\_V2xDM\_00029] Definition of EcucIntegerParamDef V2xDMStructured**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

69 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**TypeSequenceOfConstrMax** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**TypeSequenceOfConstrMin** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name** V2xDMStructuredTypeSequenceOfConstrMax **Parent Container** [V2xDMStructuredTypeSequenceOfConstr](#page-67-3) **Description** Defines the max. number of SequenceOf values.

**Parameter Name** V2xDMStructuredTypeSequenceOfConstrMin **Parent Container** [V2xDMStructuredTypeSequenceOfConstr](#page-67-3)

**Description** Defines the minimum number of the SequenceOf container.

<span id="page-69-0"></span>**10.1.21 V2xDMStructuredTypeChoice**

**Container Name** V2xDMStructuredTypeChoice **Parent Container** [V2xDMStructuredType](#page-59-0)

**Description** Defines a choice of elements within a V2x message.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMStructuredTypeChoiceCallbackEnabled

**Description** Enables a callback when the structure has been decoded.

**Parent Container** [V2xDMStructuredTypeChoice](#page-69-2)

**Type** EcucBooleanParamDef

**turedTypeChoice** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Option](#page-70-3)

c

c

[V2xDMStructuredTypeChoice](#page-70-3)

**TypeChoiceCallbackEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**[ECUC\_V2xDM\_00011] Definition of EcucParamConfContainerDef V2xDMStruc-**

<span id="page-69-2"></span>**Pre-compile time** X All Variants

1..\* Defines the reference and order of types in this choice element.

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeChoiceCallbackEnabled](#page-69-1) 1 [\[ECUC\\_V2xDM\\_00095\]](#page-69-3) [V2xDMStructuredTypeChoiceIsExtensible](#page-70-1) 0..1 [\[ECUC\\_V2xDM\\_00031\]](#page-70-2)

<span id="page-69-3"></span>**[ECUC\_V2xDM\_00095] Definition of EcucBooleanParamDef V2xDMStructured**

<span id="page-69-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

70 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-70-2"></span>**[ECUC\_V2xDM\_00031] Definition of EcucBooleanParamDef V2xDMStructured**

**Description** Indicates if the choice container can be extended in future releases (marked with '...' in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00032] Definition of EcucParamConfContainerDef V2xDMStruc-**

<span id="page-70-3"></span>**Pre-compile time** X All Variants

**TypeChoiceIsExtensible** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**turedTypeChoiceOption** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** V2xDMStructuredTypeChoiceIsExtensible

<span id="page-70-1"></span>ASN.1)

**Parent Container** [V2xDMStructuredTypeChoice](#page-69-2)

<span id="page-70-0"></span>**10.1.22 V2xDMStructuredTypeChoiceOption**

**Container Name** V2xDMStructuredTypeChoiceOption **Parent Container** [V2xDMStructuredTypeChoice](#page-69-2)

**Description** Defines the reference and order of types in this choice element.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[V2xDMStructuredTypeChoiceOptionIndex](#page-71-2) 1 [\[ECUC\\_V2xDM\\_00033\]](#page-71-3) [V2xDMStructuredTypeChoiceOptionType](#page-71-4) 1 [\[ECUC\\_V2xDM\\_00034\]](#page-71-5)

71 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Type** EcucBooleanParamDef

<span id="page-71-3"></span>**[ECUC\_V2xDM\_00033] Definition of EcucIntegerParamDef V2xDMStructured**

<span id="page-71-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-71-5"></span>**[ECUC\_V2xDM\_00034] Definition of EcucChoiceReferenceDef V2xDMStructured**

**Description** Define a link to a simple or structured type that is present in this choice container.

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00008] Definition of EcucChoiceContainerDef V2xDMSimpleType**

<span id="page-71-1"></span>5

72 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Description** Definition of simple types within a V2x message as a choice of simple types.

<span id="page-71-4"></span>**Pre-compile time** X All Variants

**Type** Choice reference to [ [V2xDMSimpleType,](#page-71-1) [V2xDMStructuredType](#page-59-0) ]

**TypeChoiceOptionIndex** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**TypeChoiceOptionType** d

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

<span id="page-71-0"></span>**10.1.23 V2xDMSimpleType**

**Post-Build Variant Multiplicity** false

**Choice Container Name** V2xDMSimpleType **Parent Container** [V2xDMMessage](#page-52-0)

**Value Configuration Class**

**Scope / Dependency**

c

c

d

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name** V2xDMStructuredTypeChoiceOptionIndex **Parent Container** [V2xDMStructuredTypeChoiceOption](#page-70-3)

**Parameter Name** V2xDMStructuredTypeChoiceOptionType **Parent Container** [V2xDMStructuredTypeChoiceOption](#page-70-3)

**Description** Defines the order of elements inside the choice container.

4

73 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Link time** –

**Post-build time** –

**Container Name Multiplicity Scope / Dependency**

[V2xDMSimpleTypeBitString](#page-74-1) 0..1 Definition of the ASN.1 Bit String [V2xDMSimpleTypeBoolean](#page-83-1) 0..1 Definition of the ASN.1 boolean type [V2xDMSimpleTypeCharString](#page-78-0) 0..1 Definition of the ASN.1 type character string [V2xDMSimpleTypeEnum](#page-83-2) 0..1 Definition of the ASN.1 enumeration type [V2xDMSimpleTypeInteger](#page-86-1) 0..1 Definition of the ASN.1 integer type [V2xDMSimpleTypeOctetString](#page-89-1) 0..1 Definition of the ASN.1 Octet String.

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Pre-compile time** X All Variants

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

V2XDM\_SIMPLETYPE\_CHARSTR\_IA5: EcucEnumerationLiteralDef V2XDM\_SIMPLETYPE\_CHARSTR\_NUMERIC: EcucEnumerationLiteralDef V2XDM\_SIMPLETYPE\_CHARSTR\_UTF8: EcucEnumerationLiteralDef

V2xDMSimpleTypeBitStringConstrMin: EcucIntegerParamDef

V2xDMSimpleTypeBitStringConstrMax: EcucIntegerParamDef

V2xDMSimpleTypeBitStringItemValue: EcucIntegerParamDef

V2xDMSimpleTypeBitStringItemIdentifier: EcucStringParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

V2xDMSimpleTypeCharStringConstrMin: EcucIntegerParamDef

V2xDMSimpleTypeCharStringConstrMax: EcucIntegerParamDef

V2xDMSimpleTypeCharString: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeCharStringConstr: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMSimpleTypeCharStringIsExtensible: EcucBooleanParamDef

V2xDMSimpleTypeCharStringType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +literal

V2xDMSimpleTypeCharStringAlphabet: EcucStringParamDef

V2xDMSimpleTypeBitStringConstr: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

V2xDMSimpleTypeBitStringItem: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

V2xDMSimpleTypeBitStringIsExtensible: EcucBooleanParamDef

**Figure 10.13: V2xDMMessageSimpleTypes**

**[ECUC\_V2xDM\_00013] Definition of EcucParamConfContainerDef V2xDMSimple**

74 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeBitString: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

<span id="page-73-0"></span>**10.1.24 V2xDMSimpleTypeBitString**

**TypeBitString** d

+subContainer

+parameter

+parameter

+subContainer

**Container Name** V2xDMSimpleTypeBitString

**Description** Definition of the ASN.1 Bit String

<span id="page-74-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeBitStringIsExtensible](#page-74-2) 1 [\[ECUC\\_V2xDM\\_00062\]](#page-74-3)

[V2xDMSimpleTypeBitStringConstr](#page-75-0) 0..65535 Container defines the constraints for the length of the bit string (Min/Max).

<span id="page-74-3"></span>**[ECUC\_V2xDM\_00062] Definition of EcucBooleanParamDef V2xDMSimpleType**

<span id="page-74-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00056] Definition of EcucParamConfContainerDef V2xDMSimple**

75 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

[V2xDMSimpleTypeBitStringItem](#page-76-1) 0..\* Defines item values as Key-Pair-Values for the BitString.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMSimpleTypeBitStringIsExtensible

**Description** Defines if the item is extensible in future releases.

**Parent Container** [V2xDMSimpleTypeBitString](#page-74-1)

**Type** EcucBooleanParamDef

<span id="page-74-0"></span>**10.1.25 V2xDMSimpleTypeBitStringConstr**

**Parent Container** [V2xDMSimpleType](#page-71-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**BitStringIsExtensible** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**TypeBitStringConstr** d

**Scope / Dependency**

c

c

**Container Name** V2xDMSimpleTypeBitStringConstr **Parent Container** [V2xDMSimpleTypeBitString](#page-74-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StringConstrMax** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

c

c

**Description** Container defines the constraints for the length of the bit string (Min/Max).

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeBitStringConstrMax](#page-75-1) 0..1 [\[ECUC\\_V2xDM\\_00058\]](#page-75-2) [V2xDMSimpleTypeBitStringConstrMin](#page-76-2) 0..1 [\[ECUC\\_V2xDM\\_00057\]](#page-76-3)

<span id="page-75-2"></span>**[ECUC\_V2xDM\_00058] Definition of EcucIntegerParamDef V2xDMSimpleTypeBit**

<span id="page-75-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

76 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** V2xDMSimpleTypeBitStringConstrMax **Parent Container** [V2xDMSimpleTypeBitStringConstr](#page-75-0) **Description** Max length of the BitString parameter.

<span id="page-75-0"></span>**Pre-compile time** X All Variants

<span id="page-76-3"></span>**[ECUC\_V2xDM\_00057] Definition of EcucIntegerParamDef V2xDMSimpleTypeBit**

<span id="page-76-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00059] Definition of EcucParamConfContainerDef V2xDMSimple**

<span id="page-76-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeBitStringItemIdentifier](#page-77-1) 1 [\[ECUC\\_V2xDM\\_00061\]](#page-77-2) [V2xDMSimpleTypeBitStringItemValue](#page-77-3) 1 [\[ECUC\\_V2xDM\\_00060\]](#page-77-4)

77 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**StringConstrMin** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-76-0"></span>**10.1.26 V2xDMSimpleTypeBitStringItem**

**Container Name** V2xDMSimpleTypeBitStringItem **Parent Container** [V2xDMSimpleTypeBitString](#page-74-1)

**Description** Defines item values as Key-Pair-Values for the BitString.

**Parameter Name Multiplicity ECUC ID**

**Multiplicity Configuration Class**

**Value Configuration Class**

**TypeBitStringItem** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** V2xDMSimpleTypeBitStringConstrMin **Parent Container** [V2xDMSimpleTypeBitStringConstr](#page-75-0) **Description** Min length of the BitString parameter.

<span id="page-77-2"></span>**[ECUC\_V2xDM\_00061] Definition of EcucStringParamDef V2xDMSimpleTypeBit**

<span id="page-77-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-77-3"></span>**Post-build time** –

**Description** Defines the value representation for the Key-Pair-Values for the BitString.

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00015] Definition of EcucParamConfContainerDef V2xDMSimple**

78 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-77-4"></span>**[ECUC\_V2xDM\_00060] Definition of EcucIntegerParamDef V2xDMSimpleTypeBit**

**Pre-compile time** X All Variants

**Parameter Name** V2xDMSimpleTypeBitStringItemIdentifier

**Parameter Name** V2xDMSimpleTypeBitStringItemValue **Parent Container** [V2xDMSimpleTypeBitStringItem](#page-76-1)

**Type** EcucIntegerParamDef

**Description** Defines the name for the Key-Pair-Values for the BitString.

**Parent Container** [V2xDMSimpleTypeBitStringItem](#page-76-1)

**Type** EcucStringParamDef

**StringItemIdentifier** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

**StringItemValue** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**TypeCharString** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-77-0"></span>**10.1.27 V2xDMSimpleTypeCharString**

c

c

**Container Name** V2xDMSimpleTypeCharString

**Description** Definition of the ASN.1 type character string

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMSimpleTypeCharStringAlphabet

**Parent Container** [V2xDMSimpleTypeCharString](#page-78-0)

**Type** EcucStringParamDef

<span id="page-78-0"></span>**Pre-compile time** X All Variants

0..\* Container defines the constraints for the character string (Min/

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeCharStringAlphabet](#page-78-1) 0..1 [\[ECUC\\_V2xDM\\_00055\]](#page-78-2) [V2xDMSimpleTypeCharStringIsExtensible](#page-79-1) 1 [\[ECUC\\_V2xDM\\_00054\]](#page-79-2) [V2xDMSimpleTypeCharStringType](#page-79-3) 1 [\[ECUC\\_V2xDM\\_00053\]](#page-79-4)

<span id="page-78-1"></span>Max).

<span id="page-78-2"></span>**[ECUC\_V2xDM\_00055] Definition of EcucStringParamDef V2xDMSimpleType**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines the character set that is used and allowed for this CharString.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

79 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [V2xDMSimpleType](#page-71-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Constr](#page-80-0)

c

[V2xDMSimpleTypeCharString](#page-80-0)

**CharStringAlphabet** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

<span id="page-79-3"></span>Defines all catalog items.

–

–

**Pre-compile time** X All Variants

<span id="page-79-2"></span>**[ECUC\_V2xDM\_00054] Definition of EcucBooleanParamDef V2xDMSimpleType**

<span id="page-79-1"></span>**Pre-compile time** X All Variants

**CharStringIsExtensible** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**TypeCharStringType** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**TypeCharStringConstr** d

**Scope / Dependency**

**Scope / Dependency**

c

**Range**

c

**Parameter Name** V2xDMSimpleTypeCharStringIsExtensible

**Description** Defines if future extensions of this parameter shall be considered.

**Link time** –

**Post-build time** –

<span id="page-79-4"></span>**[ECUC\_V2xDM\_00053] Definition of EcucEnumerationParamDef V2xDMSimple**

**Parent Container** [V2xDMSimpleTypeCharString](#page-78-0)

**Parameter Name** V2xDMSimpleTypeCharStringType **Parent Container** [V2xDMSimpleTypeCharString](#page-78-0)

**Type** EcucEnumerationParamDef

<span id="page-79-0"></span>**10.1.28 V2xDMSimpleTypeCharStringConstr**

**Description** Defines the type of CharString SimpleType.

V2XDM\_SIMPLETYPE\_ CHARSTR\_IA5

V2XDM\_SIMPLETYPE\_ CHARSTR\_NUMERIC

V2XDM\_SIMPLETYPE\_ CHARSTR\_UTF8

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00050] Definition of EcucParamConfContainerDef V2xDMSimple**

80 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Type** EcucBooleanParamDef

**Container Name** V2xDMSimpleTypeCharStringConstr **Parent Container** [V2xDMSimpleTypeCharString](#page-78-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**CharStringConstrMax** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

c

**Description** Container defines the constraints for the character string (Min/Max).

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** V2xDMSimpleTypeCharStringConstrMax **Parent Container** [V2xDMSimpleTypeCharStringConstr](#page-80-0)

**Description** Max number of values for the char string parameter.

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeCharStringConstrMax](#page-80-1) 0..1 [\[ECUC\\_V2xDM\\_00052\]](#page-80-2) [V2xDMSimpleTypeCharStringConstrMin](#page-81-0) 0..1 [\[ECUC\\_V2xDM\\_00051\]](#page-81-1)

<span id="page-80-2"></span>**[ECUC\_V2xDM\_00052] Definition of EcucIntegerParamDef V2xDMSimpleType**

<span id="page-80-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

81 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-80-0"></span>**Pre-compile time** X All Variants

<span id="page-81-1"></span>**[ECUC\_V2xDM\_00051] Definition of EcucIntegerParamDef V2xDMSimpleType**

<span id="page-81-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

82 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**CharStringConstrMin** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Parameter Name** V2xDMSimpleTypeCharStringConstrMin **Parent Container** [V2xDMSimpleTypeCharStringConstr](#page-80-0)

**Description** Min number of values for the char string parameter.

V2xDMSimpleTypeIntegerConstrMin: EcucIntegerParamDef min = -4398046511104

V2xDMSimpleTypeIntegerConstrMax: EcucIntegerParamDef

V2xDMSimpleTypeIntegerItemValue: EcucIntegerParamDef min = -4398046511104 max = 4398046511103 lowerMultiplicity = 1 upperMultiplicity = 1

V2xDMSimpleTypeIntegerItemName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

V2XDMSimpleTypeEnumerationItemName: EcucStringParamDef

V2XDMSimpleTypeEnumerationItemValue: EcucIntegerParamDef

V2xDMSimpleTypeOctetStringConstrMin: EcucIntegerParamDef

V2xDMSimpleTypeOctetStringConstrMax: EcucIntegerParamDef

max = 4398046511103 lowerMultiplicity = 1 upperMultiplicity = 1

max = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0

V2xDMSimpleTypeEnum: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeOctetString: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeInteger: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeIntegerConstr: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+parameter

<span id="page-82-0"></span>**10.1.29 V2xDMSimpleTypeBoolean**

**TypeBoolean** d

+subContainer

V2xDMSimpleTypeIntegerItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

V2XDMSimpleTypeEnumerationItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

V2XDMSimpleTypeEnumerationIsExtensible: EcucBooleanParamDef

V2xDMSimpleTypeOctetStringIsExtensible: EcucBooleanParamDef

**Figure 10.14: V2xDMMessageSimpleTypes2**

**[ECUC\_V2xDM\_00014] Definition of EcucParamConfContainerDef V2xDMSimple**

83 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

V2xDMSimpleTypeOctetStringConstr: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

V2xDMSimpleTypeIntegerIsExtensible: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** V2xDMSimpleTypeBoolean

**Description** Definition of the ASN.1 boolean type

<span id="page-83-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00016] Definition of EcucParamConfContainerDef V2xDMSimple**

<span id="page-83-2"></span>**Pre-compile time** X All Variants

1..\* Parameter description for the enumeration simple type.

**Link time** –

**Post-build time** –

[V2XDMSimpleTypeEnumerationIsExtensible](#page-84-1) 1 [\[ECUC\\_V2xDM\\_00045\]](#page-84-2)

84 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [V2xDMSimpleType](#page-71-1)

**Post-Build Variant Multiplicity** false

<span id="page-83-0"></span>**10.1.30 V2xDMSimpleTypeEnum**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Item](#page-84-3)

c

[V2XDMSimpleTypeEnumeration](#page-84-3)

**Container Name** V2xDMSimpleTypeEnum **Parent Container** [V2xDMSimpleType](#page-71-1)

**Description** Definition of the ASN.1 enumeration type

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**TypeEnum** d

c

<span id="page-84-2"></span>**[ECUC\_V2xDM\_00045] Definition of EcucBooleanParamDef V2XDMSimpleType**

<span id="page-84-1"></span>**Pre-compile time** X All Variants

**EnumerationIsExtensible** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**TypeEnumerationItem** d

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Multiplicity** false

**Scope / Dependency**

c

**Parameter Name** V2XDMSimpleTypeEnumerationIsExtensible

**Description** Defines if the enumeration can be extended in future releases (...).

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00042] Definition of EcucParamConfContainerDef V2XDMSimple**

<span id="page-84-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2XDMSimpleTypeEnumerationItemName](#page-85-1) 1 [\[ECUC\\_V2xDM\\_00043\]](#page-85-2) [V2XDMSimpleTypeEnumerationItemValue](#page-85-3) 1 [\[ECUC\\_V2xDM\\_00044\]](#page-85-4)

85 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parent Container** [V2xDMSimpleTypeEnum](#page-83-2)

**Type** EcucBooleanParamDef

<span id="page-84-0"></span>**10.1.31 V2xDMSimpleTypeEnumerationItem**

**Container Name** V2XDMSimpleTypeEnumerationItem

**Description** Parameter description for the enumeration simple type.

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [V2xDMSimpleTypeEnum](#page-83-2)

<span id="page-85-2"></span>**[ECUC\_V2xDM\_00043] Definition of EcucStringParamDef V2XDMSimpleType**

<span id="page-85-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-85-3"></span>**Post-build time** –

<span id="page-85-4"></span>**[ECUC\_V2xDM\_00044] Definition of EcucIntegerParamDef V2XDMSimpleType**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00017] Definition of EcucParamConfContainerDef V2xDMSimple**

86 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**EnumerationItemName** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**EnumerationItemValue** d

**Multiplicity** 1

**Value Configuration Class**

**TypeInteger** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-85-0"></span>**10.1.32 V2xDMSimpleTypeInteger**

**Type** EcucIntegerParamDef

c

c

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** V2XDMSimpleTypeEnumerationItemName **Parent Container** [V2XDMSimpleTypeEnumerationItem](#page-84-3) **Description** Defines the name of the enumeration item.

**Parameter Name** V2XDMSimpleTypeEnumerationItemValue **Parent Container** [V2XDMSimpleTypeEnumerationItem](#page-84-3)

**Description** Definition of the item value of the enumeration.

**Container Name** V2xDMSimpleTypeInteger **Parent Container** [V2xDMSimpleType](#page-71-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**IntegerIsExtensible** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TypeIntegerConstr** d

c

c

**Description** Definition of the ASN.1 integer type

<span id="page-86-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeIntegerIsExtensible](#page-86-2) 1 [\[ECUC\\_V2xDM\\_00037\]](#page-86-3)

[V2xDMSimpleTypeIntegerConstr](#page-87-0) 0..\* Defines the constraints for the integer simple type [V2xDMSimpleTypeIntegerItem](#page-88-1) 1 Descriptor parameters of the simple type integer item.

<span id="page-86-3"></span>**[ECUC\_V2xDM\_00037] Definition of EcucBooleanParamDef V2xDMSimpleType**

<span id="page-86-2"></span>**Pre-compile time** X All Variants

**Description** Indicates if data for the integer simple types can be extended in the future (...).

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00035] Definition of EcucParamConfContainerDef V2xDMSimple**

87 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMSimpleTypeIntegerIsExtensible

**Parent Container** [V2xDMSimpleTypeInteger](#page-86-1)

**Type** EcucBooleanParamDef

<span id="page-86-0"></span>**10.1.33 V2xDMSimpleTypeIntegerConstr**

**Container Name** V2xDMSimpleTypeIntegerConstr **Parent Container** [V2xDMSimpleTypeInteger](#page-86-1)

**Parameter Name** V2xDMSimpleTypeIntegerConstrMax **Parent Container** [V2xDMSimpleTypeIntegerConstr](#page-87-0)

**Parameter Name** V2xDMSimpleTypeIntegerConstrMin **Parent Container** [V2xDMSimpleTypeIntegerConstr](#page-87-0)

**Description** Defines the min value for this integer simple type.

**Type** EcucIntegerParamDef **Range** 0 .. 4398046511103

**Description** Defines the max value for this integer simple type.

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tegerConstrMax** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Type** EcucIntegerParamDef **Range** -4398046511104 .. 0

**Value Configuration Class**

**tegerConstrMin** d

c

c

**Description** Defines the constraints for the integer simple type

**Parameter Name Multiplicity ECUC ID**

<span id="page-87-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeIntegerConstrMax](#page-87-1) 1 [\[ECUC\\_V2xDM\\_00039\]](#page-87-2) [V2xDMSimpleTypeIntegerConstrMin](#page-87-3) 0..1 [\[ECUC\\_V2xDM\\_00038\]](#page-87-4)

<span id="page-87-2"></span>**[ECUC\_V2xDM\_00039] Definition of EcucIntegerParamDef V2xDMSimpleTypeIn-**

<span id="page-87-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-87-4"></span>**[ECUC\_V2xDM\_00038] Definition of EcucIntegerParamDef V2xDMSimpleTypeIn-**

<span id="page-87-3"></span>5

88 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-88-1"></span>**Post-build time** –

**[ECUC\_V2xDM\_00036] Definition of EcucParamConfContainerDef V2xDMSimple**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-88-0"></span>**10.1.34 V2xDMSimpleTypeIntegerItem**

**Container Name** V2xDMSimpleTypeIntegerItem **Parent Container** [V2xDMSimpleTypeInteger](#page-86-1)

**Parameter Name** V2xDMSimpleTypeIntegerItemName **Parent Container** [V2xDMSimpleTypeIntegerItem](#page-88-1) **Description** Provide a name for this integer item.

**Description** Descriptor parameters of the simple type integer item.

**Parameter Name Multiplicity ECUC ID**

[V2xDMSimpleTypeIntegerItemName](#page-88-2) 1 [\[ECUC\\_V2xDM\\_00041\]](#page-88-3) [V2xDMSimpleTypeIntegerItemValue](#page-89-2) 1 [\[ECUC\\_V2xDM\\_00040\]](#page-89-3)

<span id="page-88-3"></span>**[ECUC\_V2xDM\_00041] Definition of EcucStringParamDef V2xDMSimpleTypeIn-**

<span id="page-88-2"></span>5

89 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Multiplicity Configuration Class**

**Value Configuration Class**

**TypeIntegerItem** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tegerItemName** d

**Multiplicity** 1

**Default value** – **Regular Expression** –

**Type** EcucStringParamDef

c

c

4

<span id="page-89-3"></span>**[ECUC\_V2xDM\_00040] Definition of EcucIntegerParamDef V2xDMSimpleTypeIn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00018] Definition of EcucParamConfContainerDef V2xDMSimple**

<span id="page-89-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeOctetStringIsExtensible](#page-90-1) 1 [\[ECUC\\_V2xDM\\_00049\]](#page-90-2)

90 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** V2xDMSimpleTypeIntegerItemValue **Parent Container** [V2xDMSimpleTypeIntegerItem](#page-88-1) **Description** The default value for this integer

<span id="page-89-2"></span>4398046511103

**Type** EcucIntegerParamDef **Range** -4398046511104 ..

**Value Configuration Class**

**tegerItemValue** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-89-0"></span>**10.1.35 V2xDMSimpleTypeOctetString**

**Container Name** V2xDMSimpleTypeOctetString

**Description** Definition of the ASN.1 Octet String.

**Parent Container** [V2xDMSimpleType](#page-71-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Value Configuration Class**

**TypeOctetString** d

c

c

0..1 Defines the constraint for the octet string as simple type

<span id="page-90-1"></span>according to ASN.1.

<span id="page-90-2"></span>**[ECUC\_V2xDM\_00049] Definition of EcucBooleanParamDef V2xDMSimpleType**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_V2xDM\_00046] Definition of EcucParamConfContainerDef V2xDMSimple**

<span id="page-90-3"></span>**Pre-compile time** X All Variants

**Description** Defines the constraint for the octet string as simple type according to ASN.1.

**Link time** –

**Post-build time** –

[V2xDMSimpleTypeOctetStringConstrMax](#page-91-1) 0..1 [\[ECUC\\_V2xDM\\_00048\]](#page-91-2) [V2xDMSimpleTypeOctetStringConstrMin](#page-91-3) 0..1 [\[ECUC\\_V2xDM\\_00047\]](#page-91-4)

91 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**Parameter Name Multiplicity ECUC ID**

**Included Containers**

[Constr](#page-90-3)

c

c

[V2xDMSimpleTypeOctetString](#page-90-3)

**OctetStringIsExtensible** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**TypeOctetStringConstr** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** V2xDMSimpleTypeOctetStringIsExtensible

**Description** Defines if the octet string can be extended in future releases (...).

**Parent Container** [V2xDMSimpleTypeOctetString](#page-89-1)

<span id="page-90-0"></span>**10.1.36 V2xDMSimpleTypeOctetStringConstr**

**Container Name** V2xDMSimpleTypeOctetStringConstr **Parent Container** [V2xDMSimpleTypeOctetString](#page-89-1)

**Type** EcucBooleanParamDef

<span id="page-91-2"></span>**[ECUC\_V2xDM\_00048] Definition of EcucIntegerParamDef V2xDMSimpleType**

<span id="page-91-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-91-3"></span>**Post-build time** –

<span id="page-91-4"></span>**[ECUC\_V2xDM\_00047] Definition of EcucIntegerParamDef V2xDMSimpleType**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-8-5) SWS BSW General].

92 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

**OctetStringConstrMax** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**OctetStringConstrMin** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-91-0"></span>**10.2 Published Information**

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** V2xDMSimpleTypeOctetStringConstrMax **Parent Container** [V2xDMSimpleTypeOctetStringConstr](#page-90-3) **Description** Defines the max length for the octet string.

**Parameter Name** V2xDMSimpleTypeOctetStringConstrMin **Parent Container** [V2xDMSimpleTypeOctetStringConstr](#page-90-3) **Description** Defines the min length for the octet string.

<span id="page-92-0"></span>**A History of Specification Items**

appear as hyperlinks in the document.

**AUTOSAR R23-11.**

**Number Heading**

[\[CP\\_SWS\\_V2xDM\\_-](#page-28-6)

none

[01003\]](#page-28-6)

none

none

none

<span id="page-92-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-92-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-92-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR R23-11.**

<span id="page-92-6"></span>**A.2.1 Added Constraints in R24-11**

<span id="page-92-7"></span>**A.2.2 Changed Constraints in R24-11**

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-92-1"></span>**A.1 Specification Item History of this document compared to**

Definition of imported datatypes of module V2xDM

**Table A.1: Changed Specification Items in R24-11**

<span id="page-92-5"></span>**A.2 Constraint Item History of this document compared to**

93 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

<span id="page-93-0"></span>**A.2.3 Deleted Constraints in R24-11**

**AUTOSAR R22-11.**

**Number Heading**

[\[CP\\_SWS\\_V2xDM\\_-](#page-94-1)

<span id="page-93-2"></span>**A.3.1 Added Specification Items in R23-11**

<span id="page-93-3"></span>**A.3.2 Changed Specification Items in R23-11**

<span id="page-93-4"></span>**A.3.3 Deleted Specification Items in R23-11**

**AUTOSAR R22-11.**

<span id="page-93-6"></span>**A.4.1 Added Constraints in R23-11**

<span id="page-93-7"></span>**A.4.2 Changed Constraints in R23-11**

<span id="page-93-8"></span>**A.4.3 Deleted Constraints in R23-11**

<span id="page-93-1"></span>**A.3 Specification Item History of this document compared to**

**Table A.2: Added Specification Items in R23-11**

<span id="page-93-5"></span>**A.4 Constraint Item History of this document compared to**

94 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

none

[NA\]](#page-94-1)

none

none

none

none

none

<span id="page-94-0"></span>**B Not Applicable Requirements**

SRS\_V2X\_25003 dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_V2X\_00232, SRS\_V2X\_00245, SRS\_V2X\_00391, SRS\_V2X\_-

95 of 95 Document ID 1023: AUTOSAR\_CP\_SWS\_V2XDataManager

00451, SRS\_V2X\_00010, SRS\_V2X\_00160, SRS\_V2X\_00163, SRS\_- V2X\_00164, SRS\_V2X\_00406, SRS\_V2X\_00407, SRS\_V2X\_00174, SRS\_V2X\_00412, SRS\_V2X\_00413, SRS\_V2X\_00184, SRS\_V2X\_- 00161, SRS\_V2X\_10101, SRS\_V2X\_00190, SRS\_V2X\_00207, SRS\_- V2X\_00193, SRS\_V2X\_00214, SRS\_V2X\_00531, SRS\_V2X\_00631, SRS\_V2X\_00279, SRS\_V2X\_00280, SRS\_V2X\_00711, SRS\_V2X\_- 00291, SRS\_V2X\_00741, SRS\_V2X\_00301, SRS\_V2X\_00318, SRS\_- V2X\_10001, SRS\_V2X\_10002, SRS\_V2X\_10003, SRS\_V2X\_10004, SRS\_V2X\_00242, SRS\_V2X\_00259, SRS\_V2X\_00693, SRS\_V2X\_- 00176, SRS\_V2X\_00405, SRS\_V2X\_00189, SRS\_V2X\_00322, SRS\_- V2X\_00323, SRS\_V2X\_00511, SRS\_V2X\_25001, SRS\_V2X\_25002,

<span id="page-94-1"></span>**[CP\_SWS\_V2xDM\_NA]**