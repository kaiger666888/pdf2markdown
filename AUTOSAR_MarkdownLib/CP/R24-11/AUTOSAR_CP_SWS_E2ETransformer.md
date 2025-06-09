**Document Title** Specification of Module E2E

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

**Document Identification No** 650

Transformer

**Document Change History**

• No content changes

explaining text

updated

forwarding

5

1 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

in profile P07m

• Rework flowcharts, sequence charts and

• Description of E2E state machine results

• Remove duplicated requirement

• Correction of transformer call in

• Use consistent function names (e.g. E2EXf\_handling\_PXXm\_server, E2EXf\_handling\_PXXm\_client)

• Counter handling for client/server communication (methods) updated

• Correction of transformer status

• Correction of MaxDataLength and Offset

SWS\_E2EXf\_00195

SWS\_E2EXf\_00203, SWS\_E2EXf\_00196

• Added Concept 700 text and figures

• Added Description of Profile 8m and

• Added Description of Profile 4m and 7m

• Updated added drawings of functions

• Incorporated usage of E2E\_PxxForward

• Added Client-Server Communication

• Updated Tracing from SRS\_E2E to RS\_

• Changed Document Status from Final to

• Fix routine prototypes to correctly list

• Correction applicable configuration parameter for data length for profiles 2

• Corrected reentrancy of E2EXf

• Clarification of behavior and return value

DISABLE-END-TO-END-CHECK:TRUE.

• Added support for Profiles P7, P11, P22

• Various minor improvements

(E2E for fields)

44m (E2E for methods)

• Updated API Specification

methods to replicate detected E2E-Errors on outgoing messages

(E2E for methods)

support

published

and 22

for

5

2 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

interfaces.

• Editorial changes

• Various minor fixes

optional parameters.

E2E

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

4

3 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

• Initial release

AUTOSAR Release Management

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

5 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[7.1 Supported RTE functions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Naming for functions and data to be protected by E2E](#page-15-1) . . . . . . . . . . 16 [7.3 Configuration](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Precedence of configuration attributes](#page-16-0) . . . . . . . . . . . . . . 17 [7.3.2 Disable E2E check](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.3 Configuration variants](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Generated structure types](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.1 Overall configuration and state of E2E transformer](#page-17-1) . . . . . . . 18 [7.4.2 Configuration and state of each E2E-protected data](#page-18-0) . . . . . . 19 [7.5 Static initialization](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.1 Static initialization of config](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [7.5.2 Static Initialization of state](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.6 Runtime initialization by E2EXf\\_Init\(\) function](#page-23-0) . . . . . . . . . . . . . . . 24 [7.6.1 Runtime selection of configuration \(post-build variant only\)](#page-23-1) . . 24 [7.6.2 Runtime initialization of State](#page-23-2) . . . . . . . . . . . . . . . . . . . 24 [7.7 Normal operation](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.1 In-place processing and out-of-place processing](#page-24-1) . . . . . . . . 25 [7.7.2 Transformer and E2E protection](#page-24-2) . . . . . . . . . . . . . . . . . 25 [7.7.2.1 E2EXf\\_<transformerId>\(protect-function\)](#page-25-0) . . . . . . . 26 [7.7.2.2 E2EXf\\_input\\_checks](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.7.2.3 E2EXf\\_handling\\_P01\\_P02](#page-29-0) . . . . . . . . . . . . . . . 30 [7.7.2.4 E2EXf Handling buffer and header](#page-30-0) . . . . . . . . . . . 31 [7.7.2.5 E2EXf\\_handling\\_specific\\_protection](#page-32-0) . . . . . . . . . . 33 [7.7.2.6 E2EXf\\_store\\_request\\_counter](#page-33-0) . . . . . . . . . . . . . 34 [7.7.2.7 E2EXf\\_handling\\_PXXm \(client\)](#page-34-0) . . . . . . . . . . . . . 35 [7.7.2.8 E2EXf\\_handling\\_PXXm \(server\)](#page-36-0) . . . . . . . . . . . . 37 [7.7.2.9 E2EXf\\_set\\_response\\_counter](#page-37-0) . . . . . . . . . . . . . . 38

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Supported configuration variants](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.7.2.10 E2EXf Data Transformation](#page-39-0) . . . . . . . . . . . . . . . 40 [7.7.2.11 E2EXf\\_MapCodeToStatus](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.7.3 Transformer and E2E check](#page-41-1) . . . . . . . . . . . . . . . . . . . 42 [7.7.3.1 E2EXf\\_Inv\\_<transformerId>\(check-function\)](#page-42-0) . . . . . . 43 [7.7.3.2 E2EXf\\_Inv\\_input\\_checks](#page-44-0) . . . . . . . . . . . . . . . . 45 [7.7.3.3 E2EXf\\_Inv\\_handling\\_P01\\_P02](#page-48-0) . . . . . . . . . . . . . 49

[7.7.3.5 E2EXf\\_Inv\\_handling\\_main\\_check](#page-50-0) . . . . . . . . . . . . 51 [7.7.3.6 E2EXf\\_Inv\\_handling\\_PXXm](#page-51-0) . . . . . . . . . . . . . . . 52 [7.7.3.7 E2EXf\\_Inv\\_set\\_check\\_counter](#page-56-0) . . . . . . . . . . . . . 57 [7.7.3.8 E2EXf\\_Inv\\_store\\_request\\_counter](#page-57-0) . . . . . . . . . . . 58 [7.7.3.9 E2EXf\\_Inv\\_handle\\_Statemachine](#page-58-0) . . . . . . . . . . . 59 [7.7.4 De-Initialization](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.8 Error classification](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.8.1 Development Errors](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.8.2 Runtime Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.8.3 Production Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.8.4 Extended Production Errors](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65

[DeltaCounter](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50

[7.7.3.4 E2EXf\\_Inv\\_handling\\_P01\\_P02\\_forceConstantMax](#page-49-0)

[8 API specification](#page-65-0) 66

[9 Sequence diagrams](#page-81-0) 82

6 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[9.1 E2E for Sender/Receiver](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.1 Send E2E protected signals](#page-81-2) . . . . . . . . . . . . . . . . . . . 82 [9.1.2 Receive E2E protected signals \(Activation mode\)](#page-81-3) . . . . . . . . 82 [9.1.3 Receive E2E protected signals \(Polling mode\)](#page-82-0) . . . . . . . . . 83 [9.2 E2E for Events](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.2.1 Send an E2E Protected Event](#page-84-0) . . . . . . . . . . . . . . . . . . 85 [9.2.2 Receive an E2E Protected Event\(Activation Mode\)](#page-84-1) . . . . . . . 85 [9.2.3 Receive an E2E Protected Event\(Polling Mode\)](#page-85-0) . . . . . . . . 86

[8.1 Imported types](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.2 Type definitions](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.2.1 E2EXf\\_ConfigType](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.2.2 E2EXf\\_CSTransactionHandleType](#page-67-2) . . . . . . . . . . . . . . . . 68 [8.3 Function definitions](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.1 E2EXf\\_<transformerId>](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.2 E2EXf\\_Inv\\_<transformerId>](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [8.3.3 E2EXf\\_Init](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.4 E2EXf\\_DeInit](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.5 E2EXf\\_GetVersionInfo](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [8.4 Callback notifications](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.5 Scheduled functions](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.6 Expected interfaces](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.6.1 Mandatory Interfaces](#page-73-3) . . . . . . . . . . . . . . . . . . . . . . . 74 [8.6.2 Optional Interfaces](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.6.3 Configurable interfaces](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . 81

[9.3 E2E for Method Call/Method Response](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [9.3.1 Call an E2E Protected Method](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [9.3.2 Receive and respond to an E2E Protected Method Call](#page-88-0) . . . . 89 [9.3.3 Receive a E2E Protected Response to a Method Call](#page-89-0) . . . . . 90 [9.4 E2E in Signal to Service Translation](#page-89-1) . . . . . . . . . . . . . . . . . . . . 90

[10 Configuration specification](#page-91-0) 92

[A Not applicable requirements](#page-92-0) 93

[B Change History](#page-93-0) 94

7 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[B.1 Change History R22-11](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [B.2 Change History R23-11](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [B.2.1 Added Specification Items in R23-11](#page-93-3) . . . . . . . . . . . . . . . 94 [B.2.2 Changed Specification Items in R23-11](#page-93-4) . . . . . . . . . . . . . 94 [B.2.3 Deleted Specification Items in R23-11](#page-93-5) . . . . . . . . . . . . . . 94 [B.3 Change History R24-11](#page-93-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [B.3.1 Added Specification Items in R24-11](#page-93-7) . . . . . . . . . . . . . . . 94 [B.3.2 Changed Specification Items in R24-11](#page-93-8) . . . . . . . . . . . . . 94 [B.3.3 Deleted Specification Items in R24-11](#page-93-9) . . . . . . . . . . . . . . 94

<span id="page-7-0"></span>**1 Introduction and functional overview**

of an E2E transformer does not need to know E2E internals.

Basic Software module E2E transformer.

then the SW-C might use corrupted data.

to one-or-more data elements on receiver side.

2. On receiver side, one I-signal checked

E2E check).

1. On sender side, one data element is serialized to

by ASIL-independent receiver SW-Cs),

(a) **one I-signal** and protected with one E2E-protection

(a) **Once**: resulting with one data element (i.e. no fan-out)

elements each having possibly different E2E-check result,

The following scenarios are supported:

This specification specifies the functionality, API and the configuration of the AUTOSAR

The E2E transformer encapsulates the complexity of configuring and handling of the E2E protection and it offers a standard transformer interface. Thanks to this the caller

E2E transformer belongs to the class "Safety", according to [\[1,](#page-9-3) SRS Transformer Gen-

The E2E transformer ensures a correct communication of I-signals through QM communication stack. The communication stack is considered as "black channel" communication. If receiving SW-C does not evaluate the return codes of the E2E transformer,

The E2E transformer instantiates E2E configuration and E2E state data structures, based on its configuration. The E2E transformer is responsible for the invocation of the

There is no data splitting/merging, i.e. one I-signal is NOT made of several data elements and one data element is not made of several I-signals. On the sender side, one data element maps exactly one-to-one to an I-signal. On the receiver side, one-ormore data elements represent the entire received I-signal. There is a fan-out I-signal

(b) **one or more I-signals** placed in one I-PDU, where each I-signal has a different E2E protection. Some I-signals may have no E2E protection at all.

(b) **Several times**: with the same settings, but by independent functions (e.g.

(c) **Several times**: with partially different settings (e.g. same DataID, but different counter tolerances), by different functions, resulting with separate data

(d) **Several times**: with and without E2E-check enabled (e.g. if one receiver is safety-related, and another one is QM and it does not need the results of

The E2E transformer is invoked by a SW-C via the RTE API (read, write, send, receive).

8 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

eral] and is based on the specification in the [\[2,](#page-9-4) ASWS Transformer General].

E2E Library based on the configuration of a specific data element (I-signal).

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Communica-

protection I-Signals must be assigned to an I-Signal group.

variant use the same E2E profile (see constr\_03313 in [\[4\]](#page-9-6)).

(see [\[4\]](#page-9-6)). It is referenced by the TransformationTechnology.

EndToEndTransformationDescription. E2E transformers based on the same

general config parameters of a transformer (not only for E2E transformers).

I-Signal An item to be serialized to an array of bytes to be E2E protected. For E2E

I-Signal group A set of I-Signals to be E2E protected. E2E protection is defined on the level of

Data element Data exchanged between sender and receiver. The E2E transformer maps data

Variant Transformer variant defined by a configuration of TransformationTechnology and

TransformationTechnology TransformationTechnology is a specific class defined in [\[4\]](#page-9-6). This class holds

EndToEndTransformation-Description Specific class defined that contains about 30 parameters for E2E configuration

Inverse transformer A transformer on receiver side, which reverses transformation steps applied on

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

9 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

elements 1-to-1 to I-signals or I-signal groups.

tion Management that are not included in the [\[3,](#page-9-5) AUTOSAR glossary].

I-Signal groups.

sender side

DEM Diagnostic Event Manager E2E End-To-End Protection

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Requirements on Transformer

<span id="page-9-5"></span>[3] Glossary

<span id="page-9-6"></span>[4] System Template

AUTOSAR\_CP\_RS\_Transformer

<span id="page-9-4"></span>[2] General Specification of Transformers

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_FO\_PRS\_E2EProtocol

AUTOSAR\_CP\_SWS\_E2ELibrary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

General], which is also valid for E2E Transformer.

tional and required specification for E2E Transformer.

<span id="page-9-10"></span>[8] Software Component Template

<span id="page-9-11"></span>[9] SOME/IP Protocol Specification

<span id="page-9-12"></span>[10] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-2"></span>**3.2 Related specification**

<span id="page-9-9"></span>[7] General Specification of Basic Software Modules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-7"></span>[5] E2E Protocol Specification

AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-8"></span>[6] Specification of SW-C End-to-End Communication Protection Library

AUTOSAR provides a General Specification on Transformers [\[2,](#page-9-4) ASWS Transformer

Thus, the specification [\[2,](#page-9-4) ASWS Transformer General] shall be considered as addi-

10 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-10-0"></span>**4 Constraints and assumptions**

General limitations regarding E2E protection and the detectable failure modes are de-

11 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-10-1"></span>**4.1 Limitations**

scribed in [\[5,](#page-9-7) PRS E2EProtocol].

Further, the following limitations are known:

<span id="page-10-2"></span>**4.2 Applicability to car domains**

1. Error reporting to DEM not yet specified.

The E2E Transformer is applicable for safety-related communication.

<span id="page-11-0"></span>**5 Dependencies to other modules**

passing the configuration and state as function parameters.

<span id="page-11-1"></span>**5.1 Supported configuration variants**

The E2E Transformer depends on [\[6,](#page-9-8) SWS E2ELibrary]. The E2E Library provides data types and stateless functions. E2E Transformer executes the E2E Library routines

There are currently no explicit Pre-compile time configuration settings apart from the

12 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

settings specified in [\[7,](#page-9-9) SWS BSW General] and [\[2,](#page-9-4) ASWS TransformerGeneral].

[\[SWS\\_E2EXf\\_00009\]](#page-63-2) [\[SWS\\_E2EXf\\_00011\]](#page-17-2) [\[SWS\\_E2EXf\\_00018\]](#page-41-2) [\[SWS\\_E2EXf\\_00020\]](#page-25-1) [\[SWS\\_E2EXf\\_00021\]](#page-23-3) [\[SWS\\_E2EXf\\_00023\]](#page-22-1) [\[SWS\\_E2EXf\\_00024\]](#page-23-4) [\[SWS\\_E2EXf\\_00025\]](#page-42-1) [\[SWS\\_E2EXf\\_00026\]](#page-67-3) [\[SWS\\_E2EXf\\_00027\]](#page-59-0) [\[SWS\\_E2EXf\\_00028\]](#page-58-1) [\[SWS\\_E2EXf\\_00029\]](#page-58-2) [\[SWS\\_E2EXf\\_00030\]](#page-67-4) [\[SWS\\_E2EXf\\_00032\]](#page-68-2) [\[SWS\\_E2EXf\\_00034\]](#page-69-1) [\[SWS\\_E2EXf\\_00035\]](#page-71-1) [\[SWS\\_E2EXf\\_00036\]](#page-72-2) [\[SWS\\_E2EXf\\_00037\]](#page-73-4) [\[SWS\\_E2EXf\\_00047\]](#page-65-2) [\[SWS\\_E2EXf\\_00048\]](#page-18-3) [\[SWS\\_E2EXf\\_00087\]](#page-20-0) [\[SWS\\_E2EXf\\_00088\]](#page-21-0) [\[SWS\\_E2EXf\\_00089\]](#page-17-3) [\[SWS\\_E2EXf\\_00090\]](#page-17-4) [\[SWS\\_E2EXf\\_00096\]](#page-22-2) [\[SWS\\_E2EXf\\_00102\]](#page-27-0) [\[SWS\\_E2EXf\\_00103\]](#page-45-0) [\[SWS\\_E2EXf\\_00104\]](#page-50-1) [\[SWS\\_E2EXf\\_00105\]](#page-44-1) [\[SWS\\_E2EXf\\_00106\]](#page-28-0) [\[SWS\\_E2EXf\\_00107\]](#page-39-1) [\[SWS\\_E2EXf\\_00108\]](#page-30-1) [\[SWS\\_E2EXf\\_00109\]](#page-31-0) [\[SWS\\_E2EXf\\_00111\]](#page-32-1) [\[SWS\\_E2EXf\\_00112\]](#page-59-1) [\[SWS\\_E2EXf\\_00113\]](#page-59-2) [\[SWS\\_E2EXf\\_00114\]](#page-60-0) [\[SWS\\_E2EXf\\_00115\]](#page-31-1) [\[SWS\\_E2EXf\\_00116\]](#page-60-1) [\[SWS\\_E2EXf\\_00118\]](#page-19-0) [\[SWS\\_E2EXf\\_00119\]](#page-20-1) [\[SWS\\_E2EXf\\_00122\]](#page-63-3) [\[SWS\\_E2EXf\\_00123\]](#page-47-0) [\[SWS\\_E2EXf\\_00124\]](#page-48-1) [\[SWS\\_E2EXf\\_00125\]](#page-18-4) [\[SWS\\_E2EXf\\_00126\]](#page-18-5) [\[SWS\\_E2EXf\\_00130\]](#page-24-3) [\[SWS\\_E2EXf\\_00132\]](#page-24-4) [\[SWS\\_E2EXf\\_00133\]](#page-24-5) [\[SWS\\_E2EXf\\_00134\]](#page-16-3) [\[SWS\\_E2EXf\\_00137\]](#page-61-3) [\[SWS\\_E2EXf\\_00138\]](#page-72-3) [\[SWS\\_E2EXf\\_00139\]](#page-30-2) [\[SWS\\_E2EXf\\_00140\]](#page-47-1) [\[SWS\\_E2EXf\\_00141\]](#page-47-2) [\[SWS\\_E2EXf\\_00142\]](#page-49-1) [\[SWS\\_E2EXf\\_00144\]](#page-61-4) [\[SWS\\_E2EXf\\_00145\]](#page-61-5) [\[SWS\\_E2EXf\\_00146\]](#page-62-0) [\[SWS\\_E2EXf\\_00148\]](#page-61-6) [\[SWS\\_E2EXf\\_00149\]](#page-62-1) [\[SWS\\_E2EXf\\_00150\]](#page-62-2) [\[SWS\\_E2EXf\\_00151\]](#page-62-3) [\[SWS\\_E2EXf\\_00152\]](#page-62-4) [\[SWS\\_E2EXf\\_00153\]](#page-63-4) [\[SWS\\_E2EXf\\_00154\]](#page-16-4) [\[SWS\\_E2EXf\\_00155\]](#page-30-3) [\[SWS\\_E2EXf\\_00158\]](#page-23-5) [\[SWS\\_E2EXf\\_00159\]](#page-23-6) [\[SWS\\_E2EXf\\_00161\]](#page-13-1) [\[SWS\\_E2EXf\\_00162\]](#page-20-2) [\[SWS\\_E2EXf\\_00164\]](#page-21-1) [\[SWS\\_E2EXf\\_00165\]](#page-38-0) [\[SWS\\_E2EXf\\_00166\]](#page-38-1) [\[SWS\\_E2EXf\\_00167\]](#page-60-2) [\[SWS\\_E2EXf\\_00168\]](#page-40-0) [\[SWS\\_E2EXf\\_00169\]](#page-59-3) [\[SWS\\_E2EXf\\_00170\]](#page-34-1) [\[SWS\\_E2EXf\\_00171\]](#page-34-2) [\[SWS\\_E2EXf\\_00172\]](#page-56-1) [\[SWS\\_E2EXf\\_00173\]](#page-56-2) [\[SWS\\_E2EXf\\_00175\]](#page-60-3) [\[SWS\\_E2EXf\\_00180\]](#page-28-1) [\[SWS\\_E2EXf\\_00181\]](#page-35-0) [\[SWS\\_E2EXf\\_00182\]](#page-35-1) [\[SWS\\_E2EXf\\_00183\]](#page-35-2) [\[SWS\\_E2EXf\\_00184\]](#page-36-1) [\[SWS\\_E2EXf\\_00185\]](#page-36-2) [\[SWS\\_E2EXf\\_00186\]](#page-37-1) [\[SWS\\_E2EXf\\_00187\]](#page-37-2) [\[SWS\\_E2EXf\\_00188\]](#page-37-3) [\[SWS\\_E2EXf\\_00189\]](#page-37-4) [\[SWS\\_E2EXf\\_00190\]](#page-39-2) [\[SWS\\_E2EXf\\_00191\]](#page-40-1) [\[SWS\\_E2EXf\\_00192\]](#page-45-1) [\[SWS\\_E2EXf\\_00193\]](#page-51-1) [\[SWS\\_E2EXf\\_00194\]](#page-52-0) [\[SWS\\_E2EXf\\_00196\]](#page-52-1) [\[SWS\\_E2EXf\\_00197\]](#page-52-2) [\[SWS\\_E2EXf\\_00198\]](#page-52-3) [\[SWS\\_E2EXf\\_00199\]](#page-53-0) [\[SWS\\_E2EXf\\_00200\]](#page-53-1) [\[SWS\\_E2EXf\\_00201\]](#page-54-0) [\[SWS\\_E2EXf\\_00202\]](#page-55-0) [\[SWS\\_E2EXf\\_00203\]](#page-55-1) [\[SWS\\_E2EXf\\_00206\]](#page-57-1) [\[SWS\\_E2EXf\\_00207\]](#page-57-2) [\[SWS\\_E2EXf\\_00208\]](#page-41-3)

[\[SWS\\_E2EXf\\_00047\]](#page-65-2)

[\[SWS\\_E2EXf\\_00156\]](#page-91-1)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_E2E\_08528]** E2E protocol shall provide different E2E profiles

<span id="page-12-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

configuration

Software shall support a tool based

**Table 6.1: Requirements Tracing**

13 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-12-1"></span>**[RS\_E2E\_08538]** An E2E Transformer shall be provided

**Requirement Description Satisfied by**

<span id="page-13-0"></span>**7 Functional specification**

E2E transformer is invoked by RTE.

former or inverse E2E transformer function.

ASWS Transformer General] is sufficient.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

• *Signal based* communication

and state to be used.

<span id="page-13-1"></span>**[SWS\_E2EXf\_00161]**

safety

supported:

c

codes or not.

E2E transformer is responsible for protecting safety-related data elements. On the data providing side E2E transformer E2E-protects the data. On the reception side E2E transformer E2E-checks the data, providing the result of the E2E-checks through RTE to SW-C. E2E transformer on the receipient side is called inverse E2E transformer.

All algorithms are provided by [\[6,](#page-9-8) SWS E2ELibrary] (protect, check, forward, state machine). E2E transformer invokes E2E Library functions and provides configuration

It is transparent to the communicating SW-Cs whether the data on the bus is E2E protected or not, regardless of whether a receiving SW-C reads the transformer return

Each I-signal group to be E2E-protected or E2E-tested requires at least one E2E trans-

E2E transformer is generated to a high extent, where both configuration data structures and functions are generated. The configuration input can be found in [\[4,](#page-9-6) System Template] and [\[8,](#page-9-10) Software Component Template]. No specific ECU configuration is required for the E2E transformer, since its entire configuration is based on the E2ETransformationDescription, the E2ETransformationISignalProps and the E2ETransformationComSpecProps. Thus the generic ECU configuration of the [\[2,](#page-9-4)

dThe E2E transformer defined in this document shall be used as a transformer if

2. and the attribute version of the TransformationTechnology is set to 1.0.0

3. and the attribute transformerClass of the TransformationTechnology is set to

1. the attribute protocol of the TransformationTechnology is set to E2E

• *Service oriented* communication with events (Publisher/Subscriber)

• *Service oriented* communication with methods (client/server architecture)

Additionally a translation between signal based and service oriented communication is

14 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E transformer supports the following types of communication:

Note: E2E fields are handled in the same way as events in the case of notifiers or

For *signal based* communication the sender/receiver principle is used to transmit E2E protected data. At the reception side E2E checks are applied on the received message.

For *service oriented communication* with events the E2E protection is adopted to a publisher/subscriber pattern. The E2E checks applied in general are the same as for

For *service oriented communication* with methods the E2E protection is adopted to a

1. a request (whether a response is expected or not), the E2E checks applied in

2. the transmission of a response to the request, an additional communication step is to be considered. Based on the check result of the request either a normal

3. a response (whether it is a normal response or an error response), the E2E checks applied in general are the same as for *signal based* communication. Additionally, a deadline monitoring could be added on the level of the receiving ap-

*Signal to service* translation implies a change of the communication type within the network. While the provided data are signal based messages, the recipients expect service-oriented messages or vice versa. With signal to service translation a mapping between the two different communication types as well as a mapping of the E2E status

The E2E handling is generally the same for the different types of communication but it differs in detail. These differences are shown in the flowcharts in Chapter [7.7.](#page-24-0) The

<span id="page-14-0"></span>**Figure 7.1: Legend to colour scheme**

15 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

general are the same as for *signal based* communication.

response or an error response is replied as E2E protected data.

is provided. For details on signal to service translation see [Section](#page-89-1) [9.4.](#page-89-1)

following colours are used to highlight specifics for types of communication.

• Signal to service translation

*signal based* communication.

client/server pattern. For

plication.

methods in the case of get/set requests.

<span id="page-15-0"></span>**7.1 Supported RTE functions**

1. Rte\_Write/Rte\_Read

2. Rte\_IWrite/Rte\_IRead

3. Rte\_Send/Rte\_Receive

4. Rte\_Call/Rte\_Result

<span id="page-15-2"></span>**7.3 Configuration**

For details see [\[4,](#page-9-6) System Template].

• **EndToEndTransformationDescription**

SYST\_02275] in [\[4,](#page-9-6) System Template])

• **EndToEndTransformationISignalProps**

[TPS\_SYST\_02275] in [\[4,](#page-9-6) System Template])

• **EndToEndTransformationComSpecProps**

Currently, the following inter-ECU communication functions are supported:

<span id="page-15-1"></span>**7.2 Naming for functions and data to be protected by E2E**

The pattern <transformerId> is defined in [SWS\_Xfrm\_00062] of [\[2,](#page-9-4) ASWS Trans-

This name pattern is also used in the names of the E2E transformer's C-APIs and

A transformer configuration contains settings of all parameters used by E2E transformer functions e.g. profile names, tolerance values for E2E checks or dataID mode.

defines the E2E configuration profiles, valid for several ISignals (see [TPS\_-

defines the configuration options valid for a specific referenced ISignal (see

defines the override configuration options valid for the port to which the Receiver

ComSpec belongs (see [TPS\_SYST\_02275] in [\[4,](#page-9-6) System Template]).

16 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E transformer functions and structures get the suffix <transformerId>.

former] and defines an unique ID for each transformer function.

therefore used in the BswModuleEntrys which represent the C-APIs.

The following parts form three stages of transformer configuration:

<span id="page-16-0"></span>**7.3.1 Precedence of configuration attributes**

**ComSpecProps** are used.

TransformationISignalProps.c

<span id="page-16-1"></span>**7.3.2 Disable E2E check**

<span id="page-16-4"></span>**[SWS\_E2EXf\_00154]**

**mationComSpecProps.disableEndToEndCheck**.

inputBuffer to buffer). Return value shall be E\_OK.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-16-2"></span>**7.3.3 Configuration variants**

identifier.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-16-3"></span>**[SWS\_E2EXf\_00134]**

That means:

It is possible that there are several software components receiving independently data elements that are created (deserialized) from the same I-PDU. If some software components have adjusted/special configuration values, related to the tolerances of the E2E state machine, e.g. bigger tolerances, attributes of **EndToEndTransformation-**

dThe configuration options in EndToEndTransformationComSpecProps shall have precedence over the options in EndToEndTransformationDescription and EndToEnd

Configuration options in EndToEndTransformationComSpecProps override the configuration options in EndToEndTransformationDescription and EndToEndTransformation ISignalProps. However the attributes of *EndToEndTransformationDescription* do not

If a software component do not need to evaluate the E2E protection, e.g. for QM software components, then the E2E check can be disabled via **EndToEndTransfor-**

dIf configuration option EndToEndTransformationComSpecProps.disableEndToEnd Check is set for a given <transformerId>, then E2E transformer shall skip the invocation of the E2E Library - it shall only perform buffer processing (e.g. copying from

To support multiple post-build-selectable variants, each configuration has a variant

17 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

cover all attributes of *EndToEndTransformationComSpecProps* and vice versa.

<span id="page-17-4"></span>**[SWS\_E2EXf\_00090]**

<span id="page-17-3"></span>**[SWS\_E2EXf\_00089]**

<v>= emtpy (NULL string).c

same E2E profile (e.g. P04).

E2E profile.

variant(<v>).

as described below.

<span id="page-17-2"></span>**[SWS\_E2EXf\_00011]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<v> = PredefinedVariant.shortName.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-17-0"></span>**7.4 Generated structure types**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

ration of E2E transformer module:

dIn case of post-build-selectable configuration, the variants shall be named according

Note that all variants that are based on the same TransformationTechnology use the

This also means that all transformers with the same <transformerId> use the same

The functions and state-structures are independent on variants <v> - they depend only on the specific instance of the E2E transformer and therefore on the<transformerId>, whereas config-structures depends on instance (<transformerId>) and configuration

Based on the E2E transformer configuration (described in [\[4,](#page-9-6) System Template], [\[8,](#page-9-10) Software Component Template] and the generated ECU configuration ( described in [\[2,](#page-9-4) General Specification of Transformers]), the corresponding C structures are generated

dThe E2E transformer shall generate the following data structure, to store the configu-

18 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

to the configuration attribute PredefinedVariant.shortName. This means:

dIn case of link-time configuration, there is just one variant, this means:

All variants have the same E2E-protected data elements.

<span id="page-17-1"></span>**7.4.1 Overall configuration and state of E2E transformer**

E2EXf\_ConfigStruct\_<v>(of type E2EXf\_ConfigType)c

<span id="page-18-4"></span>**[SWS\_E2EXf\_00125]**

by profile PXX.c

<span id="page-18-5"></span>**[SWS\_E2EXf\_00126]**

c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

tected by profile PXX, and

<span id="page-18-1"></span>**7.5 Static initialization**

<span id="page-18-3"></span>**[SWS\_E2EXf\_00048]**

according to the following:

<span id="page-18-2"></span>**7.5.1 Static initialization of config**

given ISignal (e.g. length, DataID)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

check tolerances, with respect to E2E variants.

dThe E2E transformer shall derive the required number of independent state data resources of types E2E\_PXXProtectStateType, E2E\_PXXCheckStateType, and E2E\_ SMCheckStateType to perform E2E Protection within the E2E transformer module from the number of E2E-protected data uniquely identified with <transformerId>, protected

dThe E2E transformer shall derive the required number of independent statically initialized configuration objects of types E2E\_PXXConfigType, E2E\_SMConfigType and (if required) additional information (e.g. the Source ID on client side for profiles P04m, P07m, P08m, P44m) to perform E2E Protection within the E2E transformer, from:

1. the number of E2E-protected data uniquely identified with <transformerId>, pro-

2. the number of configuration variants (post-build selectable only).

Configuration is statically initialized based on the following metamodel classes:

2. EndToEndTransformationISignalProps: definition of a specific protection for a

3. EndToEndTransformationComSpecProps: override of some settings defining the

dThe generated configuration object of type E2E\_P01ConfigType shall be initialized

19 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

1. EndToEndTransformationDescription: definition of E2E variants

<span id="page-18-0"></span>**7.4.2 Configuration and state of each E2E-protected data**

• DataID = EndToEndTransformationISignalProps.dataID

• DataLength = EndToEndTransformationISignalProps.dataLength

• CRCOffset = EndToEndTransformationDescription.crcOffset

• DataIDMode shall be set to

Mode == all16Bit

Mode == alternating8Bit

IDMode == lower8Bit

Mode == nibble

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

peatedData

<span id="page-19-0"></span>**[SWS\_E2EXf\_00118]**

according to the following:

peatedData

c

• CounterOffset = EndToEndTransformationDescription.counterOffset

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P01\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_ALT if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_LOW if EndToEndTransformationDescription.data

**–** E2E\_P01\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

dThe generated configuration object of type E2E\_P02ConfigType shall be initialized

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

20 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

• DataIDList= EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

• Offset = EndToEndTransformationDescription.offset

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

EndToEndTransformationDescription.syncCounterInit.

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

dThe generated configuration object of type E2E\_P04ConfigType, E2E\_P06Config Type, E2E\_P07ConfigType, E2E\_P08ConfigType, E2E\_P44ConfigType, E2E\_ P04mConfigType, E2E\_P07mConfigType, E2E\_P08mConfigType, E2E\_P44mConfig

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

dThe generated configuration object of type E2E\_P05ConfigType shall be initialized

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

dThe generated configuration object of type E2E\_P11ConfigType shall be initialized

21 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

• DataID = EndToEndTransformationISignalProps.dataID

• DataLength = EndToEndTransformationISignalProps.dataLength

EndToEndTransformationDescription. syncCounterInit.

c

c

c

<span id="page-20-0"></span>**[SWS\_E2EXf\_00087]**

<span id="page-20-1"></span>**[SWS\_E2EXf\_00119]**

<span id="page-20-2"></span>**[SWS\_E2EXf\_00162]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

according to the following (one-to-one mapping):

according to the following (one-to-one mapping):

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

• CounterOffset = EndToEndTransformationDescription.counterOffset

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P11\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P11\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

dThe generated configuration object of type E2E\_P22ConfigType shall be initialized

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

dThe generated config structure of type E2E\_SMConfigType,shall be initialized accord-

• WindowSizeValid = EndToEndTransformationComSpecProps.windowSizeValid

• WindowSizeInit = EndToEndTransformationComSpecProps.windowSizeInit or

• WindowSizeInvalid = EndToEndTransformationComSpecProps.windowSizeIn-

• ClearToInvalid = EndToEndTransformationComSpecProps.clearFromValidToIn-

22 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

• DataIDList = EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

or EndToEndTransformationDescription.windowSizeValid

valid or EndToEndTransformationDescription.windowSizeInvalid

valid or EndToEndTransformationDescription.clearFromValidToInvalid

EndToEndTransformationDescription.windowSizeInit

• Offset = EndToEndTransformationDescription.offset

• CRCOffset = EndToEndTransformationDescription.crcOffset

or EndToEndTransformationDescription.maxDeltaCounter

• DataIDMode shall be set to

Mode == all16Bit

Mode == nibble

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

ing to the following (one-to-one mapping):

<span id="page-21-1"></span>**[SWS\_E2EXf\_00164]**

<span id="page-21-0"></span>**[SWS\_E2EXf\_00088]**

according to the following:

c

c

• transitToInvalidExtended = EndToEndTransformationComSpecProps.E2EProfileCompatibilityProps.transitToInvalidExtended or EndToEndTransformationDe-

• MinOkStateInit = EndToEndTransformationComSpecProps.minOkStateInit or

• MaxErrorStateInit = EndToEndTransformationComSpecProps.maxErrorStateInit

• MinOkStateValid = EndToEndTransformationComSpecProps.minOkStateValid or

• MaxErrorStateValid = EndToEndTransformationComSpecProps.maxErrorState

• MinOkStateInvalid = EndToEndTransformationComSpecProps.minOkStateIn-

• MaxErrorStateInvalid = EndToEndTransformationComSpecProps.maxErrorState

scription.E2EProfileCompatibilityProps.transitToInvalidExtended

Valid or EndToEndTransformationDescription.maxErrorStateValid

valid or EndToEndTransformationDescription.minOkStateInvalid

Invalid or EndToEndTransformationDescription.maxErrorStateInvalid

For priority of values see [Section](#page-16-0) [7.3.1](#page-16-0) "Precedence of configuration attributes".

Contrary to config structures, state structures do not depend on variants (<v>).

dIn all E2E transformer variants, the generated state objects may be left uninitialized

23 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

dThe configuration object E2EXf\_ConfigStruct\_<v> (see SWS\_E2EXf\_00011) shall be initialized to contain or to reference the config structures that were instantiated in above

EndToEndTransformationDescription.minOkStateInit

or EndToEndTransformationDescription.maxErrorStateInit

EndToEndTransformationDescription.minOkStateValid

c

<span id="page-22-2"></span>**[SWS\_E2EXf\_00096]**

<span id="page-22-1"></span>**[SWS\_E2EXf\_00023]**

requirements of this section.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-22-0"></span>**7.5.2 Static Initialization of state**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

(i.e. without providing explicit initialization values).c

<span id="page-23-0"></span>**7.6 Runtime initialization by E2EXf\_Init() function**

<span id="page-23-4"></span>**[SWS\_E2EXf\_00024]**

E2EXf\_00130.c

<span id="page-23-3"></span>**[SWS\_E2EXf\_00021]**

<span id="page-23-5"></span>**[SWS\_E2EXf\_00158]**

<span id="page-23-6"></span>**[SWS\_E2EXf\_00159]**

former for a driving cycle.c

c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-23-2"></span>**7.6.2 Runtime initialization of State**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-23-1"></span>**7.6.1 Runtime selection of configuration (post-build variant only)**

dIn post-build-selectable variant, E2EXf\_Init() shall check that Config pointer (received as function parameter) points to one of the configuration variants E2EXf\_Config Struct\_<v>.If this is the case, then E2EXf\_Init() shall select the passed configuration variant, and it shall set the module initialization state to TRUE according to SWS\_

dThe E2EXf\_Init() function shall initialize the following external state data resources

• Initialization of state data resources of type E2E\_PXXProtectStateType by calling

• Initialization of state data resources of type E2E\_PXXCheckStateType by calling

• Initialization of state data resources of type E2E\_SMCheckStateType by calling

dThe E2EXf\_Init() function shall initialize the internal state data resources of E2E func-

dIn case of post-build configuration, E2EXf\_Init() function shall initialize the E2E trans-

24 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

managed by E2E transformer (see SWS\_E2EXf\_00125) as follows:

tions forward, protect check and state machine of E2E transformer.c

corresponding E2E\_PXXProtectInit() methods,

corresponding E2E\_PXXCheckInit() methods,

corresponding E2E\_SMCheckInit() methods.

<span id="page-24-3"></span>**[SWS\_E2EXf\_00130]**

<span id="page-24-4"></span>**[SWS\_E2EXf\_00132]**

shall be set to FALSE.c

<span id="page-24-5"></span>**[SWS\_E2EXf\_00133]**

buffers).

output buffer, are used.

<span id="page-24-2"></span>**7.7.2 Transformer and E2E protection**

<span id="page-24-0"></span>**7.7 Normal operation**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

Init(). Otherwise, it is set to FALSE.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c

<span id="page-24-1"></span>**7.7.1 In-place processing and out-of-place processing**

This is configured by binary setting BufferProperties.inPlace.

to be E2E protected are provided to E2E Library functions.

dThe E2E transformer shall maintain a boolean information (Initialization state) that is only set to TRUE, if the module has been successfully initialized via a call to E2EXf\_

dIn case of deinitialization (invocation of E2EXf\_DeInit()), the module initialization state

dIf the E2E transformer has not been correctly initialized (which means that E2EXf\_ Init() was not successfully called before), then all generated E2E transformer APIs

E2E transformer functions work using in-place processing or out-of-place processing.

In-place processing means that one buffer is used by a transformer both as input and as output. In-place processing has a performance advantage (less copying, less

Out-of-place processing means that separate buffer, one input buffer and a separate

E2E transformer invokes E2E Library protect() function via API E2EXf\_<transformerId>(protect-function). This way configuration data and data

Depending on the type of communication, the flow of E2EXf\_<transformerId>() varies.

25 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

A general overview of this function is provided in [7.7.2.1.](#page-25-0) Details on specific parts are provided in [7.7.2.2](#page-26-0) to [7.7.2.10.](#page-39-0) Communication type specific parts are coloured as

dThe function E2EXf\_<transformerId> shall be generated for each sent E2E-protected

The following figure provides an activity diagram of the functionality provided by the

26 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

data element and each protected C/S operation (<transformerId>).c

described in [Figure](#page-14-0) [7.1.](#page-14-0)

<span id="page-25-1"></span>**[SWS\_E2EXf\_00020]**

Details on

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

API function E2EXf\_<transformerId>.

• E2EXf\_handling\_P01\_P02

• E2EXf handling buffer and header

• E2EXf\_store\_request\_counter

• E2EXf\_handling\_PXXm\_client

• E2EXf\_handling\_PXXm\_server

• E2EXf\_set\_response\_counter

are provided in the following subchapters.

• E2EXf data transformation

• E2EXf handling communication type

• E2EXf\_input\_checks

<span id="page-25-0"></span>**7.7.2.1 E2EXf\_<transformerId>(protect-function)**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

E2EXf\_<transformerId> ([extractProtocolHeaderFields], [csTransactionHandle], buffer, bufferLength, [inputBuffer], inputBufferLength, [ForwardStatus])

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

checksOk =E2EXf\_input\_checks

return ret

<span id="page-26-0"></span>**7.7.2.2 E2EXf\_input\_checks**

ret = E2E\_E\_OK WriteVariable

[TRUE]

E2EXf handling buffer and header according to upperHeaderBitsToShift and headerLength

E2EXf\_handling\_specific\_protection

prot\_ret == E2E\_E\_OK

ers) and returns the result as shown in the following figure.

-- 

-- 

[FALSE]

-- 

-- 

--   

 

 

**Figure 7.2: E2EXf\_<transformerId> function overview**

E2EXf\_input\_checks performs some checks on input variables (e.g. buffer sizes, point-

27 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

\*bufferLength = inputBufferLength + BufferProperties.headerLength/8u

[TRUE]

E2EXf\_handling\_P01\_P02

WriteVariable

WriteVariable

checksOk == TRUE

[FALSE]

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[TRUE]

[TRUE]

bufferLength == NULL

ok = E2EXf\_input \_checks\_PXXm

 

[FALSE]

[FALSE]

 

 

ok == TRUE

-- 

[FALSE]

-- 

-- 

return FALSE return TRUE return FALSE

**Figure 7.3: E2EXf\_input\_checks()**

dIn-place E2EXf\_<transformerId> shall perform the following two precondition checks,

(buffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

28 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[TRUE]

EndToEndTransformationDescription.upperHeaderBitsToShift/8u) (inputBuffer == NULL) || (inputBuffer != NULL && inputBufferLength <

[TRUE] [FALSE]

InPlace == TRUE

(buffer == NULL) || (buffer != NULL && inputBufferLength <

[TRUE]

 

-- 

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

-- 

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

without continuing further processing:

tion.upperHeaderBitsToShift/8u)

<span id="page-27-0"></span>**[SWS\_E2EXf\_00102]**

1. (buffer == NULL)

2. bufferLength == NULL.

RUNTIMEERROR.c

||

bufferLength == NULL

 

[TRUE]

[FALSE]

buffer == NULL

[TRUE]

[FALSE]

[FALSE]

<span id="page-28-0"></span>**[SWS\_E2EXf\_00106]**

||

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

1. (inputBuffer == NULL)

2. bufferLength == NULL

3. buffer == NULL

RUNTIMEERROR.c

<span id="page-28-1"></span>**[SWS\_E2EXf\_00180]**

RUNTIMEERROR.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

without continuing further processing:

2. csTransactionHandle == NULL.

1. extractProtocolHeaderFields == NULL

to be applied.

checks, without continuing further processing:

tion.upperHeaderBitsToShift/8u)

dOut-of-place E2EXf\_<transformerId> shall perform the following three precondition

(inputBuffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

For method specific E2E profiles additional checks as shown in the following figure are

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> shall perform the following additional precondition checks,

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

29 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

extractPrtocolHeaderFields == NULL

[FALSE] [TRUE]

csTransactionHandle == NULL

return [TRUE]

[FALSE]

[FALSE]

Profile == PXXm

[TRUE]

[TRUE]

**Figure 7.4: E2EXf\_input\_checks\_PXXm()**

Note that the function E2EXf\_<transformerId>can be realized by a plain function or a macro (implementation-specific). The functions E2EXf\_<transformerId> may call some

E2E transformer implements a specific handling of legacy profiles P01 and P02, as Library functions of these profiles were developed before the transformer approach was introduced into AUTOSAR and therefore provide different APIs. The handling of

> \*bufferLength != config->DataLength/8

-- 

> return E\_SAFETY\_HARD\_RUNTIMEERROR

**Figure 7.5: E2EXf\_handling\_P01\_P02**

30 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[TRUE]

[FALSE]

 

[TRUE]

return [FALSE]

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

internal common functions.

<span id="page-29-0"></span>**7.7.2.3 E2EXf\_handling\_P01\_P02**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

P01 and P02 is shown in the following figure.

**Legend**

AUTOSAR CP R24-11

Profile == P01 || Profiel == P02

continue transformation

[FALSE]

<span id="page-30-2"></span>**[SWS\_E2EXf\_00139]**

<span id="page-30-3"></span>**[SWS\_E2EXf\_00155]**

profiles P02 and P22).c

the following.

<span id="page-30-1"></span>**[SWS\_E2EXf\_00108]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-30-0"></span>**7.7.2.4 E2EXf Handling buffer and header**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

"distance" of BufferProperties.headerLength.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

the \*bufferLength (after the computation of \*bufferLength):

dFor PXX = 01 or 02, the function E2EXf\_<transformerId>() shall perform a check of

If (\*bufferLength != config->DataLength/8), then the function shall return E\_SAFETY\_

dIf (((PXX = 01 &&dataIDMode != nibble) || (PXX == 02) || (PXX = 11 &&dataIDMode != nibble) || (PXX == 22)) && BufferProperties.headerLength == 16 [bits]), the function E2EXf\_<transformerId>() shall, before calling E2E\_PXXProtect() or E2E\_PXXForward(), set 0xF in buffer at the bit offset (EndToEndTransformationDescription.crcOffset+12 for profiles P01 and P11 and EndToEndTransformationDescription.offset+12 for

E2E transformer can be configured for the usage of in-place or out-of-place buffer. Both kinds of buffer handling and their implication for header handling are described in

dIf (EndToEndTransformationDescription.upperHeaderBitsToShift > 0), in-place E2EXf\_<transformerId> shall copy the amount upper HeaderBitsToShiftbits, in parameter buffer, with starting offset of BufferProperties.headerLength, in direction left by

31 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

HARD\_RUNTIMEERROR, i.e. without calling an E2E Library function.c

<span id="page-31-2"></span>**Figure 7.6: Buffer Handling of E2E\_Transformer\_<transformerID>**

[Figure](#page-31-2) [7.6](#page-31-2) illustrates the buffer handling done by API function E2EXf\_<transformer

dIf (EndToEndTransformationDescription.upperHeaderBitsToShift > 0), out-of-place E2EXf\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from input Buffer to buffer, and then copy the remaining part of inputBuffer (i.e. starting with offset upperHeaderBitsToShift) to parameter buffer starting with the destination offset

dIf (EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_<transformerId> shall copy inputBuffer to buffer starting with the destination

32 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

of (upperHeaderBitsToShift+ BufferProperties.headerLength).c

Id>for In-Place.

<span id="page-31-0"></span>**[SWS\_E2EXf\_00109]**

<span id="page-31-1"></span>**[SWS\_E2EXf\_00115]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

offset of BufferProperties.headerLength.c

<span id="page-32-2"></span>**Figure 7.7: Header Shift Out of Place**

[Figure](#page-32-2) [7.7](#page-32-2) illustrates the buffer handling done by API function E2EXf\_<transformer

dE2EXf\_<transformerId> shall set \*bufferLength = inputBufferLength + BufferProper-

The specific protection describes different activities depending on different communi-

33 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Id>for Out-of-place.

<span id="page-32-1"></span>**[SWS\_E2EXf\_00111]**

ties.headerLength/8.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-32-0"></span>**7.7.2.5 E2EXf\_handling\_specific\_protection**

cation types (see introduction of [Chapter](#page-13-0) [7\)](#page-13-0).

PortInterface == SenderReceiverInterface

[FALSE]

prot\_ret = E2E\_PXXForward() (::)

[TRUE]

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

-- 

DataTransformationStatusForwarding ==

[TRUE]

prot\_ret = E2E\_PXXProtect() (::)

 

<span id="page-33-0"></span>**7.7.2.6 E2EXf\_store\_request\_counter**

shown in the following figure.

-- 

 

return ret

transformerStatusForwarding PortPrototype == PPortPrototype

[FALSE]

**Figure 7.8: E2EXf\_Communication\_Type\_Specific\_Protection**

The message counter of a response message shall be the same as the counter of the corresponding request message. Therefore, the requestCounter is stored and used as an input to the check function. The request counter is stored profile depended as

34 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

prot\_ret = E2EXf\_handling\_PXXm\_server

E2EXf\_set\_response\_counter

[TRUE]

prot\_ret = E2E\_PXXProtect() (::)

prot\_ret == E2E\_E\_OK

[FALSE]

[TRUE]

AUTOSAR CP R24-11

prot\_ret = E2EXf\_handling\_PXXm\_client

[FALSE]

prot\_ret = E2E\_PXXProtect() (::)

[TRUE]

[FALSE]

E2EXf\_store\_request\_counter

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

-- 

 

requestCounter = state->Counter

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

match, an error occurred at the server.

<span id="page-34-0"></span>**7.7.2.7 E2EXf\_handling\_PXXm (client)**

Inv\_<transformerId> for checking the response.c

WriteVariable

<span id="page-34-1"></span>**[SWS\_E2EXf\_00170]**

<span id="page-34-2"></span>**[SWS\_E2EXf\_00171]**

Profile == 2 || Profile == 22

> --

requestCounter = state->Counter -1

WriteVariable

**Figure 7.9: E2EXf\_store\_request\_counter**

dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P02 or P22, state->Counter shall be stored to as requestCounter to be

dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m, P44m state->Counter -1 shall be stored as requestCounter to be accessed by the E2EXf\_

The Check function needs to access the counter value of the request in order to compare it to the counter value of the response from the server. If the counters do not

E2E transformer implements a specific handling of method profiles PXXm, as library functions require additional parameters and therefore provide different APIs. The pro-

35 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

tection of PXXm profiles on client side is shown in the following figure.

accessed by the E2EXf\_Inv\_<transformerId> for checking the response.c

**Legend** [TRUE] [FALSE]

Profile == PXXm

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

sourceID = config->sourceID

[TRUE]

return E2E\_E\_OK

WriteVariable

[FALSE]

**Figure 7.10: E2EXf\_handling\_PXXm - client**

dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a

dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the input Buffer, the inputBufferLength, the address of a local variable named messageType, and

dIf extractProtocolHeaderFields() returns something different from E\_OK,

36 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c

the address of a local variable named messageResult as parameters.c

return E2E\_E\_NOT\_OK

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-35-0"></span>**[SWS\_E2EXf\_00181]**

<span id="page-35-1"></span>**[SWS\_E2EXf\_00182]**

<span id="page-35-2"></span>**[SWS\_E2EXf\_00183]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

local messageResult variable as parameters.c

**Legend**

ok = E\_OK

[FALSE]

<span id="page-36-1"></span>**[SWS\_E2EXf\_00184]**

<span id="page-36-2"></span>**[SWS\_E2EXf\_00185]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

local messageResult variable as parameters.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-36-0"></span>**7.7.2.8 E2EXf\_handling\_PXXm (server)**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the client-side shall set a local variable sourceID to the

E2E transformer implements a specific handling of method profiles PXXm, as Library functions require additional parameters and therefore provide different APIs. The pro-

Profile == PXXm

WriteVariable

WriteVariable

**Figure 7.11: E2EXf\_handling\_PXXm - server**

dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a

37 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

sourceID = csTransactionHandle- >e2eSourceId

[TRUE]

requestCounter = csTransactionHandle->e2eCounter

> return E2E\_E\_OK

ok = E\_OK

[FALSE]

sourceID stored in the configuration (see SWS\_E2EXf\_00126).c

tection of PXXm profiles on server side is shown in the following figure.

return E2E\_E\_NOT\_OK

<span id="page-37-1"></span>**[SWS\_E2EXf\_00186]**

<span id="page-37-2"></span>**[SWS\_E2EXf\_00187]**

<span id="page-37-3"></span>**[SWS\_E2EXf\_00188]**

<span id="page-37-4"></span>**[SWS\_E2EXf\_00189]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-37-0"></span>**7.7.2.9 E2EXf\_set\_response\_counter**

crement the counter prior to adding it to the message.

address of a local messageResult variable as parameters.c

value of the e2eSourceId element of the csTransactionHandle.c

dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of local messageType variable, and the

dIf extractProtocolHeaderFields() returns something different from E\_OK,

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable sourceID to the

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable named request

The message counter of a response message shall be the same as the counter of the corresponding request message. Therefore, the stored receivedRequestCounter is used as an input to the protect function. The response counter is set profile depended as shown in the following figure. In case of profile 02 or 22 the receivedRequestCounter needs to be decremented since protect() and forward() functions of these profiles in-

38 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Counter to the value of the e2eCounter element of the csTransactionHandle.c

E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c

 

 

-- 

state->Counter = receivedRequestCounter

WriteVariable

-- 

-- 

fetch receivedRequestCounter

> -

**Figure 7.12: E2EXf\_set\_response\_counter**

dIf E2E-Transformer is used for a response in a Client-Server Communication and Profile is P02 or P22 the sequence counter used for protecting the response shall be

Note: Using receivedRequestCounter-1 for Profiles P02 and P22 is motivated by the fact that the Protect() and Forward() functions of this profile increment the counter prior

dIf E2E-Transformer is used in a Client-Server Communication and Profile is P01, P04, P04m, P05, P06, P07, P07m, P08, P08m, P11, P44 or P44m the sequence counter

Implementation Hint for profiles different from P04m, P07m, P08m and P44m Serverside: Access E2E\_PXXCheckStateType\* State, of the corresponding E2EXf\_Inv inside the E2EXf call to get the last requestCounter for this Client-Server-Communication, this only works under the assumption connected Request-Response of a Client-Server-Call

Implementation Hint Client-side: The protect functions counter can be read out by the E2EXf\_Inv by accessing the E2E\_PXXProtectStateType\* State of the E2EXf. This only works if the Client sends a Client/Server request and waits for the response of the server. If not, some counter buffer would be required. In case of Profile P01, P04, P05,

39 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[FALSE] [TRUE]

 

Profile == 02 || Profile == 22

state->Counter = receivedRequestCounter-1

to adding it to the message/including it in the CRC calculation.

for protecting the response shall be set to requestCounter.c

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-38-0"></span>**[SWS\_E2EXf\_00165]**

set to requestCounter -1.c

<span id="page-38-1"></span>**[SWS\_E2EXf\_00166]**

are handled synchronously.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

**Legend**

WriteVariable -

AUTOSAR CP R24-11

 

P06, P07, P08, P11, P44, P04m, P07m, P08m or P44m : the counter of the protect

E2E transformer implements a specific handling for signal to service translation or vise versa. The forwarding() function replaces the protect() function to forward the result of

dIf DataTransformationStatusForwarding is set to noTransformerStatusForwarding and PXX is P01 ,P02 ,P04 ,P05 ,P06 ,P07 ,P08 ,P11 ,P22 or P44, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_ E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and buffer Length (only for P04, P05, P06, P07, P08 ,P11 ,P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115,

dIf DataTransformationStatusForwarding is set to noTransformerStatusForwarding and PXX = P04m, P07m, P08m or P44m the function E2EXf\_<transformerId>() shall invoke

• the appropriate Config structure (see [SWS\_E2EXf\_00125]),

• the appropriate State structure (see [SWS\_E2EXf\_00126]),

• the local variables sourceID, messageType, and messageResult

• buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

• bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift

Hereby buffer and bufferLength were updated according to the above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_PXXPro-

40 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

state-1 contains the sent counter of the message.

an E2E check() in a new E2E protected message.

<span id="page-39-0"></span>**7.7.2.10 E2EXf Data Transformation**

<span id="page-39-1"></span>**[SWS\_E2EXf\_00107]**

SWS\_E2EXf\_00111.c

<span id="page-39-2"></span>**[SWS\_E2EXf\_00190]**

E2EXf\_00111.c

tect().

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

E2E\_PXXProtect(), passing to that function:

<span id="page-40-0"></span>**[SWS\_E2EXf\_00168]**

SWS\_E2EXf\_00111.

Component Template [11].

<span id="page-40-1"></span>**[SWS\_E2EXf\_00191]**

E2EXf\_00111.c

ward().

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

ing E2E status (see [\[SWS\\_E2EXf\\_00208\]](#page-41-3)).

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

invoke E2E\_PXXForward(), passing to that function:

• the appropriate Config structure (see [SWS\_E2EXf\_00125]),

• the appropriate State structure (see [SWS\_E2EXf\_00126]),

• the local variables sourceID, messageType, and messageResult

• buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

• bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift

Hereby buffer and bufferLength were updated according to the above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_PXXFor-

41 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

dIf DataTransformationStatusForwarding is set to transformerStatusForwarding and PXX is P01, P02, P04, P05, P06, P07, P08, P11, P22 or P44 the function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(), passing to that function the appropriate Config and State structures (see [SWS\_E2EXf\_00125] and [SWS\_ E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and buffer Length (only for P04, P05, P06, P07, P08, P11, P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115,

In addition, the E2E status shall be passed on to the E2E\_PXXForward() function based on the parameter forwardedCode provided by the RTE. This parameter is associated with the optional IN parameter forwardedCode from Rte\_Write (SWS\_Rte\_01071), Rte\_Send (SWS\_Rte\_01072), Rte\_IWrite (SWS\_Rte\_03744) and Rte\_IWriteRef (SWS\_Rte\_05509). The forwardedCode must be mapped to the match-

The parameter DataTransformationStatusForwarding is set as defined in the Software

dIf DataTransformationStatusForwarding is set to transformerStatusForwarding and PXX = P04m, P07m, P08m or P44m: The function E2EXf\_<transformerId>() shall

<span id="page-41-2"></span>**[SWS\_E2EXf\_00018]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-41-0"></span>**7.7.2.11 E2EXf\_MapCodeToStatus**

used by E2E\_PXXForward() function.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-41-1"></span>**7.7.3 Transformer and E2E check**

<span id="page-41-3"></span>**[SWS\_E2EXf\_00208]**

d

c

[Figure](#page-14-0) [7.1.](#page-14-0)

turn E\_SAFETY\_HARD\_RUNTIMEERROR.c

dIn case E2E\_PXXProtect() or E2E\_PXXForward() returns E2E\_E\_OK, then E2EXf\_<transformerId> shall return E\_OK, otherwise E2EXf\_<transformerId> shall re-

The function E2EXf\_MapCodeToStatus() maps the forwardedCode of type Std\_TransformerForwardCode from Rte\_Write ([SWS\_Rte\_01071], Rte\_Send ([SWS\_Rte\_01072]), Rte\_IWrite ([SWS\_Rte\_03744]) and Rte\_IWriteRef ([SWS\_- Rte\_05509]) to a generic check status of type E2E\_PCheckStatusType, which can be

> **forwardedCode CheckStatus** E\_OK E2E\_P\_OK E\_SAFETY\_INVALID\_REP E2E\_P\_REPEATED E\_SAFETY\_INVALID\_SEQ E2E\_P\_WRONGSEQUENCE E\_SAFETY\_INVALID\_CRC E2E\_P\_ERROR

> > Check Status Mapping of forwardedCode

E2E transformer invokes E2E Library check() function via API E2EXf\_<transformerId>(check-function). This way configuration data and data to be E2E protected are provided to E2E Library function's. Depending on the type of communication present, the flow of E2EXf\_<transformerId>() varies. A general overview of this function is provided in [7.7.3.1.](#page-42-0) Details on specific parts are provided in [7.7.3.2](#page-44-0) to [7.7.3.9](#page-58-0) Communication type specifc parts are coloured as described in

42 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-42-0"></span>**7.7.3.1 E2EXf\_Inv\_<transformerId>(check-function)**

dThe function E2EXf\_Inv\_<transformerId> shall be generated for each received E2E-

The following figure provides an activity diagram of the functionality provided by the

43 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

protected data element and each protected C/S operation (<transformerId>).c

• E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter

<span id="page-42-1"></span>**[SWS\_E2EXf\_00025]**

Details on

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

API function E2EXf\_Inv\_<transformerId>.

• E2EXf\_Inv\_handling\_P01\_P02

• E2EXf\_Inv\_handling communication type

• E2EXf\_Inv\_handling\_PXXm (client)

• E2EXf\_Inv\_handling\_PXXm (server)

• E2EXf\_Inv\_set\_check\_counter

• E2EXf\_Inv\_store\_request\_counter

• E2EXf\_Inv\_handle\_Statemachine

are provided in the following subchapters.

• E2EXf\_Inv\_input\_checks

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

E2EXf\_Inv\_<transformerId> ([extractProtocolHeaderFields], [csTransactionHandle], buffer, bufferLength, [inputBuffer],

[FALSE]

ret = 0x60 | (checkStatus & 0x0F)

-- 

ret = E\_E2E\_HARD\_SAFETY\_ERR

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

WriteVariable

WriteVariable

[TRUE]

WriteVariable [FALSE]

[TRUE]

inputBufferLength)

checksOk == TRUE

disableEndToEndCheck == TRUE

> --

E2EXf\_Inv\_handling\_P01\_P02

[FALSE]

[TRUE]

E2EXf\_Inv\_handling\_main\_check

E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter

ret = E2EXf\_Inv\_handle\_Statemachine

return ret

**Figure 7.13: E2EXf\_Inv\_<transformerId>function overview**

44 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Copy buffer / Header according to upperHeaderBitsToShift and headerLength

\*bufferLength = inputBufferLength - BufferProperties.headerLength/8u

WriteVariable

E\_SAFETY\_\*\_ERR

PortInterface == ClientServerInterface && PortPrototype == PPortPrototype && ret ==

ret = E2E\_SMCheck (SMCheckConfig, SMCheckState, checkStatus) (::)

if disableEndToEndStatemachine == TRUE

[FALSE]

-- 

--

 

ret = E2E\_E\_OK WriteVariable

> --

-- 

-- 

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

> checksOk = E2EXf\_Inv\_input\_checks

> > [TRUE]

WriteVariable

(inputBuffer == NULL && inputBufferLength != 0) || (inputBuffer !

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[TRUE]

 

[TRUE]

 

 

-- 

-- 

-- 

= NULL && inputBufferLength < BufferProperties.headerLength/8u +

buffer == NULL

[FALSE] [TRUE]

return TRUE

[TRUE]

ok = E2EXf\_Inv \_input\_checks \_PXXm

[FALSE]

[FALSE]

[FALSE]

ok

**Figure 7.14: E2EXf\_Inv\_input\_checks**

dIn-place E2EXf\_Inv\_<transformerId> shall perform the following two precondition

(buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + End

45 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

return FALSE

[FALSE]

retrun FALSE

ToEndTransformationDescription.upperHeaderBitsToShift/8u)

bufferLength == NULL

<span id="page-44-0"></span>**7.7.3.2 E2EXf\_Inv\_input\_checks**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-44-1"></span>**[SWS\_E2EXf\_00105]**

||

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

checks, without continuing further processing:

1. (buffer == NULL && inputBufferLength != 0)

**Legend**

(buffer == NULL && inputBufferLength != 0) || (buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

> --

-- 

bufferLength == NULL

 

 

[TRUE]

[TRUE]

[FALSE]

[FALSE]

InPlace == TRUE

[TRUE]

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

dOut-of-place E2EXf\_Inv\_<transformerId> shall perform the following three precondi-

(inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> shall perform the following additional precondition checks,

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

46 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

+ EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

2. bufferLength == NULL.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

2. If (bufferLength == NULL)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

without continuing further processing:

2. csTransactionHandle == NULL.

1. extractProtocolHeaderFields == NULL

3. If (buffer == NULL).

RUNTIMEERROR.c

<span id="page-45-1"></span>**[SWS\_E2EXf\_00192]**

RUNTIMEERROR.c

tion checks, without continuing further processing:

1. (inputBuffer == NULL && inputBufferLength != 0)

RUNTIMEERROR.c

<span id="page-45-0"></span>**[SWS\_E2EXf\_00103]**

||

extractProtocolHeaderFields == NULL

[FALSE]

csTransactionHandle == NULL

E\_SAFETY\_HARD\_RUNTIMEERROR cannot perform header copy operation,

E\_SAFETY\_HARD\_RUNTIMEERROR E2E profile 1 and 2 are not performing

leaving buffer with invalid data according to configuration. Hard runtime error must be returned.

data length checks on their own, and are expected to be used with ComXf with fixed length messages (so this scenario is not expected to happen during normal operation).

Depending on the internal state of the E2E state machine, one of the checks

returns an E2E-error.

return TRUE

[FALSE]

[TRUE]

[FALSE]

Profile == PXXm

[TRUE]

[TRUE]

**Figure 7.15: E2EXf\_Inv\_input\_checks\_PXXm**

Depending on the configuration of the E2EXf regarding buffer operations (in-place and out-of-place), a valid pointer to the output buffer with length parameter too small, may result in a soft or hard error, depending on E2EXf configuration and actual given length.

return FALSE

**Condition Return Value Description**

E\_SAFETY\_VALID\_ERR, E\_SAFETY\_NODATA\_ERR, E\_SAFETY\_INIT\_ERR, E\_SAFETY\_INVALID\_ERR

**Table 7.1: Return values of input checks**

Note that the function E2EXf\_Inv\_<transformerId> may be realized by a plain function,

47 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

In this case the following values shall be returned:

an inline function or a macro (implementation-specific).

Valid pointer to the output buffer, but the length of the buffer is too small to perform the buffer operations.

E2E profiles 1 or 2: Valid pointer to the output buffer and sufficient length for buffer operation, but the size of the buffer doesn't match the configured

All E2E profiles except 1 or 2: Valid pointer to the output buffer and sufficient size for buffer operation, but the length is smaller then E2E profile

data length.

configuration.

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

<span id="page-47-1"></span>**[SWS\_E2EXf\_00140]**

Inv\_<transformerId> shall

FALSE.

TRUE.

<span id="page-47-0"></span>**[SWS\_E2EXf\_00123]**

• Config,

• State,

• Data

inputBuffer.c

<span id="page-47-2"></span>**[SWS\_E2EXf\_00141]**

Inv\_<transformerId> shall

FALSE.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

1. If(buffer == NULL and inputBufferLength == 0), then

2. Else if (inputBufferLength == config->DataLength/8), then

c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

dFor PXX = 01 or 02 (i.e. for profile 1 and 2), the out-of-place function E2EXf\_

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-18-4)) associated with <transformerId> shall be set to

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [\[SWS\\_E2EXf\\_00125\]](#page-18-4)) associated with <transformerId> shall be set to

dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the out-of-place function E2EXf\_

Concerning pointer to Data: if(inputBuffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_

48 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-18-4)) associated with <transformerId> shall be set to

Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

1. if(inputBuffer == NULL and inputBufferLength == 0), then

2. else if (inputBufferLength == config->DataLength/8), then

3. else return E\_SAFETY\_HARD\_RUNTIMEERROR.

(Profile == 01 || Profile == 02) && buffer == NULL && inputBufferLength == 0

[FALSE]

[TRUE]

create 1 Byte variable and use pointer to overwrite buffer

 

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [\[SWS\\_E2EXf\\_00125\]](#page-18-4)) associated with <transformerId> shall be set to

> --

**Figure 7.16: E2EXf\_Inv\_handling\_P01\_P02**

dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_

Concerning pointer to Data: if(buffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass buffer.c

49 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

TRUE.

<span id="page-48-1"></span>**[SWS\_E2EXf\_00124]**

• Config,

• State,

• Data

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-48-0"></span>**7.7.3.3 E2EXf\_Inv\_handling\_P01\_P02**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

c

3. Else return E\_SAFETY\_HARD\_RUNTIMEERROR.

 

(Profile == 01 || Profile == 02) && profileBehavior== PRE\_R4\_2

> --

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

WriteVariable

**Figure 7.17: E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMxDeltaCounter**

dIf configuration parameter profileBehavior is PRE\_R4\_2, then for PXX = 01 or 02, E2EXf\_Inv\_<transformerId> () shall set the variable MaxDeltaCounter of the state object to the value of variable MaxDeltaCounterInit of the corresponding configuration

[\[SWS\\_E2EXf\\_00123\]](#page-47-0) and [\[SWS\\_E2EXf\\_00124\]](#page-48-1) either pass the pointer to valid buffer containing the E2E-protected data (in case data is available / is received) or otherwise provide a pointer to a dummy local variable, which is anyway not used by the E2E checks (NewDataAvailable is set to FALSE at the same time). Additionally, the length of the Buffer is checked, which is not done by profiles 1 and 2. It is necessary because the profiles P1 and P2 behave different from the newer profiles 4, 5, 6, 7, 11 and 22. Profile 1 and 2 do not accept a NULL pointer, and they provide a sophisticated dynamic Max DeltaCounter and re-synchronization mechanism different to the less complex checks

However, changes in the legacy profiles 1 and 2 are not done to keep full backwardcompatibility with existing implementations. Therefore, the new configuration parameter profileBehavior configures the E2EXf to reset the MaxDeltaCounter after each call of E2E\_PXXCheck(), and the provided recommended configuration values for MaxNo NewOrRepeatedData and SyncCounterInit together with the different behavior of the mapping function E2E\_PXXMapStatusToSM enforce a common behavior of all profiles

50 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-49-0"></span>**7.7.3.4 E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-49-1"></span>**[SWS\_E2EXf\_00142]**

object.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

provided in the newer profiles.

when combined with the E2E state machine.

**Legend**

<span id="page-50-1"></span>**[SWS\_E2EXf\_00104]**

• config,

• state,

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

• data length: inputBufferLength

<span id="page-50-0"></span>**7.7.3.5 E2EXf\_Inv\_handling\_main\_check**

types (see introduction of [Chapter](#page-13-0) [7\)](#page-13-0).

invoke E2E\_PXXCheck(), passing to that function:

dFor PXX = 04, 05, 06, 07, 11, 22: the function E2EXf\_Inv\_<transformerId> shall

The specific check describes different activities depending on different communication

51 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

pointer to data:inputBuffer (out-of-place version) or buffer (in-place version).c

ret == E2E\_E\_OK

E2EXf\_Inv\_set\_check\_counter E\_SAFETY\_HARD\_RUNTIMEERROR

[FALSE]

handling\_PXXm\_client

checkret = E2EXf\_Inv\_PXXCheck\_client

[TRUE]

checkret = E2E\_PXXCheck()(::)

-

-

&' \$-

-- 

-- 

 

 -!"

# \$%! #

<span id="page-51-0"></span>**7.7.3.6 E2EXf\_Inv\_handling\_PXXm**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

of a local messageResult variable as parameters.c

<span id="page-51-1"></span>**[SWS\_E2EXf\_00193]**

return ret

**Figure 7.18: E2EXf\_Inv\_handling\_main\_check**

dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformer Id> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address

52 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

PortInterface == SenderReceiverInterface

checkret = E2EXf\_Inv\_handling

checkret = E2EXf\_Inv\_PXXCheck\_server

[TRUE]

E2EXf\_Inv\_store\_request\_counter

E2EXf\_Inv\_handling \_PXXm\_server\_post\_check

ret == E2E\_E\_OK

[TRUE] [FALSE]

 

 

PortPrototype == PPortPrototype

[TRUE]

[FALSE]

\_PXXm\_server\_pre\_check checkret = E2EXf\_Inv\_

AUTOSAR CP R24-11

ret =

[FALSE]

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

return E2E\_E\_OK

<span id="page-52-0"></span>**[SWS\_E2EXf\_00194]**

<span id="page-52-1"></span>**[SWS\_E2EXf\_00196]**

<span id="page-52-2"></span>**[SWS\_E2EXf\_00197]**

<span id="page-52-3"></span>**[SWS\_E2EXf\_00198]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

return E\_SAFETY\_HARD\_RUNTIMEERROR

of a local messageResult variable as parameters.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

[FALSE]

dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformer Id> on the client-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named message Type, and the address of a local variable named messageResult as parameters.c

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall set a local variable sourceID to the

Profile == PXXm

WriteVariable

**Figure 7.19: E2EXf\_Inv\_handling\_PXXm - client**

dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address

dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformer Id> on the server-side shall call the extractProtocolHeaderFields() function passing the

53 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

sourceID = config->sourceID

[TRUE]

ok = E\_OK

[FALSE]

sourceID stored in the configuration (see SWS\_E2EXf\_00126).c

inputBuffer, the inputBufferLength, the address of local messageType variable, and the

dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_

Profile == PXXm

return E2E\_E\_OK

[TRUE]

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

ok = E\_OK

[FALSE]

Inv\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c

[FALSE]

**Figure 7.20: E2EXf\_Inv\_handling\_PXXm - server (pre\_check)**

dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_Inv\_<transformerId>

• the local variables messageType, messageResult, and the local variable source

• data length: inputBufferLength - EndToEndTransformationDescription.upper

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

54 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

on the client-side shall invoke E2E\_PXXSourceCheck(), passing to that function:

address of a local messageResult variable as parameters.c

return E2E\_E\_NOT\_OK

<span id="page-53-0"></span>**[SWS\_E2EXf\_00199]**

<span id="page-53-1"></span>**[SWS\_E2EXf\_00200]**

• config,

• state,

ID

HeaderBitsToShift

(out-of-place version) or

place version).

• pointer to data:

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

checkret = E2E\_PXXCheck() (::)

[FALSE]

Profile == PXXm

checkret = E2E\_PXXSourceCheck() (::)

[TRUE]

return checkret

**Figure 7.21: E2EXf\_Inv\_handling\_PXXCheck - client(check)**

dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_Inv\_<transformerId>

• the local variables messageType, messageResult, and the address of the local

• data length: inputBufferLength - EndToEndTransformationDescription.upper

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

Note: Modifying the start and the length of the inputBuffer/buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_

55 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

on the server-side shall invoke E2E\_PXXSinkCheck(), passing to that function:

c

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-54-0"></span>**[SWS\_E2EXf\_00201]**

variable sourceID

HeaderBitsToShift

(out-of-place version) or

place version).

• pointer to data:

PXXSource/SinkCheck().

• config,

• state,

c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

**Legend**

checkret = E2E\_PXXCheck() (::)

Profile == PXXm

**Figure 7.22: E2EXf\_Inv\_handling\_PXXCheck - server**

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2eSourceId element of

dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2eCounter element of the csTransactionHandle to the value of the local variable receivedRequestCounter.c

Profile == PXXm

WriteVariable

WriteVariable

**Figure 7.23: E2EXf\_Inv\_handling\_PXXm - server (post\_check)**

56 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

csTransactionHandle->e2eSourceId = sourceID

[TRUE]

[FALSE]

csTransactionHandle->e2eCounter = receivedRequestCounter

the csTransactionHandle to the value of the local variable sourceID.c

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-55-0"></span>**[SWS\_E2EXf\_00202]**

<span id="page-55-1"></span>**[SWS\_E2EXf\_00203]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Legend**

**Legend**

checkret = E2E\_PXXSinkCheck() (::)

[TRUE]

[FALSE]

return checkret

-- 

WriteVariable

<span id="page-56-0"></span>**7.7.3.7 E2EXf\_Inv\_set\_check\_counter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-56-1"></span>**[SWS\_E2EXf\_00172]**

requestCounter-1.c

(RS\_E2E\_08538)

<span id="page-56-2"></span>**[SWS\_E2EXf\_00173]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

**Legend**

Profile == 01 || Profile == 02

> --

**Figure 7.24: E2EXf\_Inv\_set\_check\_counter**

dIn case of Client/Server Communication on the client side and Profile is P01 or P02, state->LastValidCounter of E2EXf\_Inv\_<transformer\_Id> shall be set to the

dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22 or P44, P04m, P07m, P08m, P44m state->Counter of

57 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2EXf\_Inv\_<transformerId> shall be set to the requestCounter-1.c

[TRUE] [FALSE]

state->LastValidCounter = requestCounter-1

WriteVariable

AUTOSAR CP R24-11

 

state->Counter = requestCounter -1

receivedRequestCounter = state->Counter

WriteVariable

<span id="page-57-0"></span>**7.7.3.8 E2EXf\_Inv\_store\_request\_counter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-57-1"></span>**[SWS\_E2EXf\_00206]**

<span id="page-57-2"></span>**[SWS\_E2EXf\_00207]**

E2EXf\_00166.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

E2EXf\_Inv\_<transformerId>.c

**Legend**

-- 

-- 

**Figure 7.25: E2EXf\_Inv\_store\_request\_counter**

dIn case of Client/Server Communication on the client side and Profile is P01 or P02, the receivedRequestCounter shall be set to state->LastValidCounter of

dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22, P44, P04m, P07m, P08m or P44m the receivedRequest-

This is the counter part for requirements SWS\_E2EXf\_00165 and SWS\_

58 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Counter shall be set to state->Counter of E2EXf\_Inv\_<transformerId>.c

receivedRequestCounter = state->LastValidCounter

WriteVariable

 

[TRUE] [FALSE]

Profile == 01 || Profile == 02

-- 

> --

checkStatus = E2E\_P\_ERROR

WriteVariable

[TRUE]

checkStatus = E2E\_PXXMapStatusToSM (checkret, Status) (::)

return ret

**Figure 7.26: E2EXf\_Inv\_handle\_Statemachine**

dThe function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXMapStatusToSM(), passing to that function the return value of E2E\_PXXCheck and the profile's check Status (variable Status of state object of type E2E\_PXXCheckStateType, see [SWS\_ E2EXf\_00125]), to obtain the profile-independent check status. For P1/P2 mapping

• if configuration parameter profileBehavior is R4\_2, then E2E\_PXXMapStatusTo

• if configuration parameter profileBehavior is PRE\_R4\_2, then E2E\_PXXMapSta-

dThe function E2EXf\_Inv\_<transformerId> shall invoke the E2E\_SMCheck() function if disableEndToEndStateMachine equals FALSE. It shall pass to E2E\_SMCheck() the configuration object of type E2E\_SMConfigType (see [\[SWS\\_E2EXf\\_00126\]](#page-18-5) and [\[SWS\\_E2EXf\\_00088\]](#page-21-0)) and state object of type E2E\_SMCheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-18-4)) that are associated with <transformerId>, plus the profileindependent check status that was computed by E2E\_PXXMapStatusToSM() in

59 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

SM() shall be invoked with the call parameter profileBehavior = 1

tusToSM() shall be invoked with call parameter profileBehavior = 0

[FALSE]

PortInterface == ClientServerInterface && PortPrototype == RPortPrototype && checkStatus != E2E\_P\_OK

functions, there is an additional call parameter profileBehavior:

<span id="page-58-0"></span>**7.7.3.9 E2EXf\_Inv\_handle\_Statemachine**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

<span id="page-58-2"></span>**[SWS\_E2EXf\_00029]**

<span id="page-58-1"></span>**[SWS\_E2EXf\_00028]**

[\[SWS\\_E2EXf\\_00029\]](#page-58-2).c

c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

**Legend**

AUTOSAR CP R24-11

 

<span id="page-59-3"></span>**[SWS\_E2EXf\_00169]**

set to 0x6.

StatusType.

<span id="page-59-0"></span>**[SWS\_E2EXf\_00027]**

E2EXf\_00125]).

SOFT\_RUNTIMEERROR.c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

StatusType.

<span id="page-59-1"></span>**[SWS\_E2EXf\_00112]**

<span id="page-59-2"></span>**[SWS\_E2EXf\_00113]**

perHeaderBitsToShift).c

Length.c

c

then:

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

dIf disableEndToEndStateMachine is to TRUE,

• The high nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

dIf E2E\_SMCheck() returns E2E\_E\_OK and disableEndToEndStateMachine is FALSE,

• the high nibble of the return of the function E2EXf\_Inv\_<transformerId>shall be set to the low nibble of the state of the state machine (member SMState of object of type E2E\_SMStateType that is associated with <transformerId>, see [SWS\_

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

If E2E\_SMCheck() does not return E2E\_E\_OK, the return value shall be E\_SAFETY\_

dIf (buffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), in-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits, in parameter buffer, in direction right by "distance" of BufferProperties.header

dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsTo Shift> 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy the first upper Header BitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of input Buffer skipping E2E header (i.e. starting with offset upperHeaderBitsToShift+Buffer Properties.headerLength) to parameter buffer starting with the destination offset of (up-

60 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-60-1"></span>**[SWS\_E2EXf\_00116]**

<span id="page-60-0"></span>**[SWS\_E2EXf\_00114]**

Length/8.c

E2EXf\_00105].

SAFETY\_ERR .c

cation].

ERROR.c

(RS\_E2E\_08538)

<span id="page-60-3"></span>**[SWS\_E2EXf\_00175]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-60-2"></span>**[SWS\_E2EXf\_00167]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

with the offset of BufferProperties.headerLength, to buffer.c

dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsTo Shift == 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy inputBuffer starting

dIf inputBufferLength == 0, then E2EXf\_Inv\_<transformerId> shall set \*bufferLength = 0, otherwise it shall set \*bufferLength = inputBufferLength - BufferProperties.header

The case where inputBufferLength is > 0 but shorter than header is covered by [SWS\_

dIn case of Client/Server-Communication on the server side, if the return value ret equals to E\_SAFETY\_\*\_ERR, the value shall be overwritten to E\_E2E\_HARD\_

The handling of E\_SAFETY\_\*\_ERR errors as hard errors creates a TransformerHard ErrorEvent. The intended use of this event is to inform the called SWC, that there was a failed Server-Client Call and possible some Error Handling has to be done. An error response can be created by adding a autonomous error reaction to this TransformerHardErrorEvent. The error response is then created by the RTE and the configured transformer chain without invoking the server application. The return value of the transformer is then used as error code of the response. The client can determine if a E2E error occurred at the transmission of the request, by checking the return value. The chosen return value E\_E2E\_HARD\_SAFETY\_ERR aligns with the SOME/IP error code for a general E2E error, for more information see [\[9,](#page-9-11) SOME/IP Protocol Specifi-

dIn case of Client/Server Communication on the client side, if the E2E\_PXXCheck function returns a value different from E2E\_P\_OK, the status shall be set to E2E\_P\_

61 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-61-0"></span>**7.7.4 De-Initialization**

<span id="page-61-6"></span>**[SWS\_E2EXf\_00148]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

to the Det\_ReportError service of the Default Error Tracer.c

<span id="page-61-4"></span>**[SWS\_E2EXf\_00144]**

<span id="page-61-5"></span>**[SWS\_E2EXf\_00145]**

<span id="page-61-1"></span>**7.8 Error classification**

<span id="page-61-2"></span>**7.8.1 Development Errors**

d

Init

c

selected

dE2EXf\_DeInit() shall set the module initialization state to FALSE.c

The E2E Transformer shall be able to detect the following development errors

<span id="page-61-3"></span>**[SWS\_E2EXf\_00137] Definiton of development errors in module E2EXf**

*Type of error Related error code Error value*

API service called with wrong parameter E2EXF\_E\_PARAM 0x03 API service called with invalid pointer E2EXF\_E\_PARAM\_POINTER 0x04

dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check if a NULL pointer is passed for the ConfigPtr parameter. In this case the remaining function shall not be executed and the function E2EXf\_Init shall report development error code E2EXF\_E\_PARAM\_POINTER

dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function E2EXf\_Init detects an error, then it shall skip the initialization of the E2E Transformer, keep the module inter-

62 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2EXF\_E\_UNINIT 0x01

E2EXF\_E\_INIT\_FAILED 0x02

nal state as uninitialized and it shall report development error code E2EXF\_E\_INIT\_

dIf the configuration parameter XfrmDevErrorDetect is enabled, the function E2EXf\_ DeInit shall check if the E2E transformer is initialized. If not initialized, the function E2EXf\_DeInit shall return without any effect and shall report the error to the Default

dIf the XfrmDevErrorDetect switch is enabled, the function E2EXf\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In this case of an error the remaining function E2EXf\_GetVersionInfo shall not be executed and the function E2EXf\_GetVersionInfo shall report development error code E2EXF\_E\_PARAM\_ POINTER to the Det\_ReportError service of the Default Error Tracer and return.c

dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, an the error shall be reported to the Default Error Tracer with either value E2EXF\_E\_PARAM (parameter out of range) resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value E\_SAFETY\_HARD\_

dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall check if the E2E Transformer is initialized. In case of an error, the error code E2EXF\_E\_UNINIT shall be reported to the Default Error Tracer and the routine shall return the value E\_SAFETY\_

dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_E\_PARAM resp.

63 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

FAILED to the Det\_ReportError service of the Default Error Tracer.c

<span id="page-62-0"></span>**[SWS\_E2EXf\_00146]**

<span id="page-62-1"></span>**[SWS\_E2EXf\_00149]**

<span id="page-62-2"></span>**[SWS\_E2EXf\_00150]**

RUNTIMEERROR.c

<span id="page-62-3"></span>**[SWS\_E2EXf\_00151]**

HARD\_RUNTIMEERROR.c

<span id="page-62-4"></span>**[SWS\_E2EXf\_00152]**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

Error Tracer with the error code E2EXF\_E\_UNINIT.c

E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the

dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_ Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall check if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine

dThe runtime errors detected by the E2EXf\_<transformerId> function shall be reported

dThe runtime errors detected by E2EXf\_Inv\_<transformerId> function and errors in the protected E2E communication shall be reported as return value to the caller (i.e. to

Note: If there is a hard error in one of the transformers then the transformer chain is to be aborted. The first hard error shall be passed to the server application. If there is at least one soft error then the first soft error shall be passed to the application. reported

There are no production errors reported to DEM by E2E Transformer, because the error information is returned synchronously to the caller (RTE), which is then forwarded to

64 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c

shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c

<span id="page-63-4"></span>**[SWS\_E2EXf\_00153]**

<span id="page-63-0"></span>**7.8.2 Runtime Errors**

<span id="page-63-3"></span>**[SWS\_E2EXf\_00122]**

<span id="page-63-2"></span>**[SWS\_E2EXf\_00009]**

by E2E Transformer.

<span id="page-63-1"></span>**7.8.3 Production Errors**

calling software component.

RTE).c

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

as return value to the caller (i.e. to RTE).c

<span id="page-64-0"></span>**7.8.4 Extended Production Errors**

Specification of Transformers].

cable for the E2E-Transformer.

All Extended Production Errors valid for E2E Transformer are specified in [\[2,](#page-9-4) General

Requirement [SWS\_Xfrm\_00071] (XFRM\_E\_MALFORMED\_MESSAGE) is not appli-

65 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-65-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

*Upstream requirements:* [RS\\_E2E\\_08538,](#page-12-1) [RS\\_E2E\\_08528](#page-12-2)

*Module Header File Imported Type*

<span id="page-65-2"></span>**[SWS\_E2EXf\_00047] Definition of imported datatypes of module E2EXf**

E2E.h E2E\_P01CheckStateType E2E.h E2E\_P01CheckStatusType E2E.h E2E\_P01ConfigType E2E.h E2E\_P01DataIDMode E2E.h E2E\_P01ProtectStateType E2E.h E2E\_P02CheckStateType E2E.h E2E\_P02CheckStatusType E2E.h E2E\_P02ConfigType E2E.h E2E\_P02ProtectStateType E2E.h E2E\_P04CheckStateType E2E.h E2E\_P04CheckStatusType E2E.h E2E\_P04ConfigType E2E.h E2E\_P04ProtectStateType E2E.h E2E\_P04mCheckStateType E2E.h E2E\_P04mCheckStatusType E2E.h E2E\_P04mConfigType E2E.h E2E\_P04mProtectStateType E2E.h E2E\_P05CheckStateType E2E.h E2E\_P05CheckStatusType E2E.h E2E\_P05ConfigType E2E.h E2E\_P05ProtectStateType E2E.h E2E\_P06CheckStateType E2E.h E2E\_P06CheckStatusType E2E.h E2E\_P06ConfigType E2E.h E2E\_P06ProtectStateType E2E.h E2E\_P07CheckStateType E2E.h E2E\_P07CheckStatusType E2E.h E2E\_P07ConfigType E2E.h E2E\_P07ProtectStateType E2E.h E2E\_P07mCheckStateType E2E.h E2E\_P07mCheckStatusType

E2E.h E2E\_P07mConfigType

5

66 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-65-1"></span>**8.1 Imported types**

d

E2E

4

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

Std\_Types.h Std\_TransformerForwardCode (draft)

67 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Furthermore, [\[2,](#page-9-4) ASWS Transformer] defines types which shall be imported.

Std

c

E2E.h E2E\_P07mProtectStateType E2E.h E2E\_P08CheckStateType E2E.h E2E\_P08CheckStatusType E2E.h E2E\_P08ConfigType E2E.h E2E\_P08ProtectStateType E2E.h E2E\_P08mCheckStateType E2E.h E2E\_P08mCheckStatusType E2E.h E2E\_P08mConfigType E2E.h E2E\_P08mProtectStateType E2E.h E2E\_P11CheckStateType E2E.h E2E\_P11CheckStatusType E2E.h E2E\_P11ConfigType E2E.h E2E\_P11DataIDMode E2E.h E2E\_P11ProtectStateType E2E.h E2E\_P22CheckStateType E2E.h E2E\_P22CheckStatusType E2E.h E2E\_P22ConfigType E2E.h E2E\_P22ProtectStateType E2E.h E2E\_P44CheckStateType E2E.h E2E\_P44CheckStatusType E2E.h E2E\_P44ConfigType E2E.h E2E\_P44ProtectStateType E2E.h E2E\_P44mCheckStateType E2E.h E2E\_P44mCheckStatusType E2E.h E2E\_P44mConfigType E2E.h E2E\_P44mProtectStateType E2E.h E2E\_PCheckStatusType E2E.h E2E\_SMCheckStateType E2E.h E2E\_SMConfigType E2E.h E2E\_SMStateType

*Module Header File Imported Type*

<span id="page-67-0"></span>**8.2 Type definitions**

<span id="page-67-1"></span>**8.2.1 E2EXf\_ConfigType**

d

c

d

c

*Elements*

*Elements*

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

<span id="page-67-2"></span>**8.2.2 E2EXf\_CSTransactionHandleType**

*Name* E2EXf\_CSTransactionHandleType

<span id="page-67-5"></span>e2eCounter

e2eSourceId

*Type* uint32 *Comment* E2E Counter

*Type* uint32

*Comment* E2E Source ID

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Name* E2EXf\_ConfigType

*Kind* Structure

*Available via* E2EXf.h

*Kind* Structure

*Available via* E2EXf.h

<span id="page-67-4"></span>**[SWS\_E2EXf\_00030] Definition of datatype E2EXf\_ConfigType**

*Description* Parent container for the configuration of E2E Transformer. The content is implementation-specific.

<span id="page-67-3"></span>**[SWS\_E2EXf\_00026] Definition of datatype E2EXf\_CSTransactionHandleType**

*Description* Transaction handle for the C/S method call. - Used to tunnel the E2E Source ID and the E2E Counter from the request to the response at the server side via the RTE.

68 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-67-6"></span>implementation specific *Type* –

*Comment* –

<span id="page-68-0"></span>**8.3 Function definitions**

<span id="page-68-1"></span>**8.3.1 E2EXf\_<transformerId>**

d

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Service Name* E2EXf\_<transformerId>

*Syntax* uint8 E2EXf\_<transformerId> (

)

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

extractProtocolHeader

Fields

<span id="page-68-2"></span>**[SWS\_E2EXf\_00032] Definition of API function E2EXf\_<transformerId>**

[Std\_TransformerForwardCode forwardedCode],

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields], [\[const E2EXf\\_CSTransactionHandleType\\*](#page-67-5) csTransactionHandle],

forwardedCode Optional parameter of E2E status forwarded to transformer chain

set to transformerStatusForwarding.

transformer chain. Used for profiles PXXm. csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

transformer.

5

69 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

the server side via the RTE. Used for profiles PXXm. inputBuffer This argument only exists for E2E transformers configured for

inputBufferLength This argument holds the length of the E2E transformer's input data (in the inputBuffer argument).

and provided by the RTE. The presence of this parameter depends solely on the PortAPIOption transformerStatus Forwarding. The parameter must always be provided by the RTE if the corresponding PortPrototype is referenced by a Port APIOption which has the attribute transformerStatusForwarding

Optional pointer to the function that shall be used to extract relevant protocol header fields of the serializing transformer in the

method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at

out-of-place transformation. It holds the input data for the

which are configured for in-place transformation. This is the buffer where the E2E transformer places its output data. If the E2E transformer is configured for in-place transformation, it also

If the E2E transformer uses in-place transformation and has a headerLength different from 0, the output data of the previous

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

A runtime error occured, safety properties could not be checked

transformer begin at position headerLength.

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR):

and no output data could be produced.

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields],

Optional pointer to the function that shall be used to extract relevant protocol header fields of the serializing transformer in the

[\[E2EXf\\_CSTransactionHandleType\\*](#page-67-5) csTransactionHandle],

transformer chain. Used for profiles PXXm

5

70 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

4 *Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers

*Parameters (out)* bufferLength Used length of the buffer

*Description* Protects the array/buffer to be transmitted, using the in-place transformation.

The return codes of E2EXf\_<transformerId> are specified in TransformerTypes, see

<span id="page-69-1"></span>**[SWS\_E2EXf\_00034] Definition of API function E2EXf\_Inv\_<transformerId>**

*Return value* uint8 0x00 (E\_OK):

*Available via* E2EXf.h

ASWS Transformer General.

<span id="page-69-0"></span>**8.3.2 E2EXf\_Inv\_<transformerId>**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Service Name* E2EXf\_Inv\_<transformerId>

)

Fields

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Non Reentrant *Parameters (in)* extractProtocolHeader

*Syntax* uint8 E2EXf\_Inv\_<transformerId> (

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

c

d

contains its input data.

stored by the transformer.

Function performed successfully.

out-of-place transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will

the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the

which are configured for in-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at

disableEndToEndStateMachine equals FALSE. The high nibble shall be set to 0x6 if the E2E state machine is disabled (disable EndToEndStateMachine equals TRUE). The low nibble

For the following return codes, please see SWS Transformer

5

represents the status of the last E2E check.

0x00 (E\_OK) This means VALID\_OK 0x01 (E\_SAFETY\_VALID\_REP) 0x02 (E\_SAFETY\_VALID\_SEQ) 0x03 (E\_SAFETY\_VALID\_ERR) 0x05 (E\_SAFETY\_VALID\_NND) 0x20 (E\_SAFETY\_NODATA\_OK) 0x21 (E\_SAFETY\_NODATA\_REP) 0x22 (E\_SAFETY\_NODATA\_SEQ) 0x23 (E\_SAFETY\_NODATA\_ERR) 0x25 (E\_SAFETY\_NODATA\_NND) 0x30 (E\_SAFETY\_INIT\_OK) 0x31 (E\_SAFETY\_INIT\_REP) 0x32 (E\_SAFETY\_INIT\_SEQ) 0x33 (E\_SAFETY\_INIT\_ERR) 0x35 (E\_SAFETY\_INIT\_NND) 0x40 (E\_SAFETY\_INVALID\_OK) 0x41 (E\_SAFETY\_INVALID\_REP) 0x42 (E\_SAFETY\_INVALID\_SEQ) 0x43 (E\_SAFETY\_INVALID\_ERR) 0x45 (E\_SAFETY\_INVALID\_NND) 0x60 (E\_SAFETY\_NOSM\_OK) 0x61 (E\_SAFETY\_NOSM\_REP) 0x62 (E\_SAFETY\_NOSM\_SEQ) 0x63 (E\_SAFETY\_NOSM\_ERR) 0x65 (E\_SAFETY\_NOSM\_NND) 0x66 (E\_SAFETY\_NOSM\_DEC)

the transformer with its output. If executeDespiteData Unavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

hand over a NULL pointer to the transformer.

transformer, the length will be equal to 0.

4

*Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers,

bufferLength Used length of the output buffer. *Return value* uint8 The high nibble represents the state of the E2E state machine if

General:

5

71 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*Parameters (out)*

transformer.

stored by the transformer. csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

> the server side via the RTE. Used for profiles PXXm

inputBuffer This argument only exists for E2E transformers configured for

inputBufferLength This argument holds the length of the transformer's input data (in

4 0x77 (E\_SAFETY\_SOFT\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked (state or status cannot be determined) but non-protected output data could be

0x8D (E\_E2E\_HARD\_SAFETY\_ERR): A runtime error occured, during Client/Server-Communication on the server side, safety properties could not be checked and no output data could be

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked and no output

post-build-selectable variant. NULL in link-time variant.

4

*Description* Checks the received data. If the data can be used by the caller, then the function returns E\_OK.

The return codes of E2EXf\_Inv\_<transformerId> are specified in TransformerTypes,

In case the state machine is disabled: If E2E\_PXXMapStatusToSM (after E2E\_PXXCheck() call) returns E2E\_P\_OK the function returns E\_SAFETY\_NOSM\_OK. Technically E\_SAFETY\_NOSM\_OK is implemented as a specific soft error (value between 0x01 and 0x7F). The application should evaluate

*Available via* E2EXf.h

see ASWS Transformer General.

<span id="page-71-0"></span>**8.3.3 E2EXf\_Init**

Add the following function:

*Service Name* E2EXf\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

E\_SAFETY\_NOSM\_OK not as an error.

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Syntax* void E2EXf\_Init (

)

<span id="page-71-1"></span>**[SWS\_E2EXf\_00035] Definition of API function E2EXf\_Init**

[const E2EXf\\_ConfigType\\*](#page-67-6) config

*Parameters (in)* config Pointer to a selected configuration structure, in the

*Description* Initializes the state of the E2E Transformer. The main part of it is the initialization of the E2E

5

72 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

library state structures, which is done by calling all init-functions from E2E library.

c

d

produced nonetheless.

data could be produced.

produced (see [\[SWS\\_E2EXf\\_00167\]](#page-60-2)).

4

<span id="page-72-3"></span>**[SWS\_E2EXf\_00138] Definition of API function E2EXf\_DeInit**

<span id="page-72-2"></span>**[SWS\_E2EXf\_00036] Definition of API function E2EXf\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

5

73 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*Available via* E2EXf.h

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Syntax* void E2EXf\_DeInit (

void )

*Description* Deinitializes the E2E transformer.

*Service Name* E2EXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* E2EXf.h

<span id="page-72-1"></span>**8.3.5 E2EXf\_GetVersionInfo**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*Service Name* E2EXf\_GetVersionInfo

*Service ID [hex]* 0x00

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Syntax* void E2EXf\_GetVersionInfo (

)

<span id="page-72-0"></span>**8.3.4 E2EXf\_DeInit**

c

d

c

d

This includes CRC calculation, handling of Counter

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core func-

<span id="page-73-4"></span>**[SWS\_E2EXf\_00037] Definition of mandatory interfaces required by module**

E2E\_P01Check E2E.h Checks the Data received using the E2E profile 1.

5

74 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

and Data ID.

*Parameters (inout)* None

*Return value* None

*Available via* E2EXf.h

<span id="page-73-0"></span>**8.4 Callback notifications**

<span id="page-73-1"></span>**8.5 Scheduled functions**

<span id="page-73-2"></span>**8.6 Expected interfaces**

<span id="page-73-3"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [RS\\_E2E\\_08538](#page-12-1)

*API Function Header File Description*

E2E\_P01CheckInit E2E.h Initializes the check state

tionality of the module.

c

None

None

**E2EXf**

d

*Description* Returns the version information of this module.

profile 01. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 1 delivers a more fine-granular status, but this is not

E2E profile 1. This includes checksum calculation,

includes checksum calculation, handling of

profile 02. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 2 delivers a more fine-granular status, but this is not

E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

This includes CRC calculation, handling of Counter

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 04. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 4 delivers a more fine-granular status, but this is not

relevant for the E2E state machine.

relevant for the E2E state machine.

relevant for the E2E state machine.

handling of counter and Data ID.

sequence counter and Data ID.

**Tags:** atp.Status=draft

and Data ID.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

E2E\_P01Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P01MapStatusToSM E2E.h The function maps the check status of Profile 1 to a

E2E\_P01Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P02Check E2E.h Check the array/buffer using the E2E profile 2. This

E2E\_P02Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P02MapStatusToSM E2E.h The function maps the check status of Profile 2 to a

E2E\_P02Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P04Check E2E.h Checks the Data received using the E2E profile 4.

E2E\_P04Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P04MapStatusToSM E2E.h The function maps the check status of Profile 4 to a

5

75 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E\_P01ProtectInit E2E.h Initializes the protection state.

E2E\_P02CheckInit E2E.h Initializes the check state

E2E\_P02ProtectInit E2E.h Initializes the protection state.

E2E\_P04CheckInit E2E.h Initializes the check state

E2E\_P04mCheckInit E2E.h Initializes the check state

*API Function Header File Description*

profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be reconstruct on output data.

a generic check status, which can be used by E2E state machine check function. The E2E Profile 4m delivers a more fine-granular status, but this is not

E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type,

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S communication at the

E2E profile 4. This includes checksum calculation,

This includes CRC calculation, handling of Counter. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 05. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 5 delivers a more fine-granular status, but this is not

relevant for the E2E state machine.

handling of counter and Data ID.

**Tags:** atp.Status=draft

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S communication at the server).

relevant for the E2E state machine.

Message Result, and Source ID.

Source ID.

Source ID.

client).

**Tags:** atp.Status=draft

4

E2E\_P04mForward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P04mMapStatusToSM E2E.h The function maps the check status of Profile 4m to

E2E\_P04mProtect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P04mSinkCheck E2E.h Checks the Data received using the E2E profile 4m.

E2E\_P04mSourceCheck E2E.h Checks the Data received using the E2E profile 4m.

E2E\_P04Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P05Check E2E.h Checks the Data received using the E2E profile 5.

E2E\_P05Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P05MapStatusToSM E2E.h The function maps the check status of Profile 5 to a

5

76 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E\_P04ProtectInit E2E.h Initializes the protection state.

E2E\_P05CheckInit E2E.h Initializes the check state

E2E\_P04mProtectInit E2E.h Initializes the protection state.

*API Function Header File Description*

E2E profile 5. This includes checksum calculation,

This includes CRC calculation, handling of Counter. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 06. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 6 delivers a more fine-granular status, but this is not

E2E profile 6. This includes checksum calculation,

This includes CRC calculation, handling of Counter

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 07. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 7 delivers a more fine-granular status, but this is not

profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be reconstruct on output data.

a generic check status, which can be used by E2E state machine check function. The E2E Profile 7m delivers a more fine-granular status, but this is not

relevant for the E2E state machine.

relevant for the E2E state machine.

relevant for the E2E state machine.

handling of counter.

**Tags:** atp.Status=draft

handling of counter.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

and Data ID.

4

E2E\_P05Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P06Check E2E.h Checks the Data received using the E2E profile 6.

E2E\_P06Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P06MapStatusToSM E2E.h The function maps the check status of Profile 6 to a

E2E\_P06Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P07Check E2E.h Checks the Data received using the E2E profile 7.

E2E\_P07Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P07MapStatusToSM E2E.h The function maps the check status of Profile 7 to a

E2E\_P07mForward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P07mMapStatusToSM E2E.h The function maps the check status of Profile 7m to

5

77 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*API Function Header File Description*

E2E\_P05ProtectInit E2E.h Initializes the protection state.

E2E\_P06CheckInit E2E.h Initializes the check state

E2E\_P06ProtectInit E2E.h Initializes the protection state.

E2E\_P07CheckInit E2E.h Initializes the check state

E2E\_P07mCheckInit E2E.h Initializes the check state

E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type,

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S communication at the

E2E profile 7. This includes checksum calculation,

This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 08. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 08 delivers a more fine-granular status, but this is not

profile 08m. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

a generic check status, which can be used by E2E state machine check function. The E2E Profile 08m delivers a more fine-granular status, but this is not

relevant for the E2E state machine.

relevant for the E2E state machine.

handling of counter and Data ID.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S communication at the server).

Message Result, and Source ID.

Source ID.

Source ID.

client).

4

E2E\_P07mProtect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P07mSinkCheck E2E.h Checks the Data received using the E2E profile 7m.

E2E\_P07mSourceCheck E2E.h Checks the Data received using the E2E profile 7m.

E2E\_P07Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P08Check E2E.h Checks the Data received using the E2E profile 08.

E2E\_P08Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P08MapStatusToSM E2E.h The function maps the check status of Profile 08 to a

E2E\_P08mForward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P08mMapStatusToSM E2E.h The function maps the check status of Profile 08m to

5

78 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E\_P07ProtectInit E2E.h Initializes the protection state.

E2E\_P08CheckInit E2E.h Initializes the check state

E2E\_P08mCheckInit E2E.h Initializes the check state

*API Function Header File Description*

E2E\_P07mProtectInit E2E.h Initializes the protection state.

E2E profile 08m. This includes CRC calculation, handling of counter, Data ID, Message Type,

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S communication at the server).

This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S communication at the client).

E2E profile 08. This includes checksum calculation,

This includes CRC calculation, handling of Counter. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 11. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status, but this is not

E2E profile 11. This includes checksum calculation,

This includes CRC calculation, handling of Counter. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 22. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

relevant for the E2E state machine.

handling of counter and Data ID.

**Tags:** atp.Status=draft

handling of counter.

**Tags:** atp.Status=draft

Message Result and Source ID.

4

E2E\_P08mProtect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P08mSinkCheck E2E.h Checks the Data received using the E2E profile 8m.

E2E\_P08mSourceCheck E2E.h Checks the Data received using the E2E profile 8m.

E2E\_P08Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P11Check E2E.h Checks the Data received using the E2E profile 11.

E2E\_P11Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P11MapStatusToSM E2E.h The function maps the check status of Profile 11 to a

E2E\_P11Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P22Check E2E.h Checks the Data received using the E2E profile 22.

E2E\_P22Forward (draft) E2E.h Protects data which is forwarded by using the E2E

5

79 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*API Function Header File Description*

E2E\_P08mProtectInit E2E.h Initializes the protection state.

E2E\_P08ProtectInit E2E.h Initializes the protection state.

E2E\_P11CheckInit E2E.h Initializes the check state

E2E\_P11ProtectInit E2E.h Initializes the protection state.

E2E\_P22CheckInit E2E.h Initializes the check state

generic check status, which can be used by E2E state machine check function. The E2E Profile 22 delivers a more fine-granular status, but this is not

E2E profile 22. This includes checksum calculation,

This includes CRC calculation, handling of Counter and Data ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link.

profile 44. This includes checksum calculation, handling of counter and Data ID. Detected Errors of received message will be reconstruct on output data.

generic check status, which can be used by E2E state machine check function. The E2E Profile 44 delivers a more fine-granular status, but this is not

profile 44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors of received message will be reconstruct on output data.

a generic check status, which can be used by E2E state machine check function. The E2E Profile 44m delivers a more fine-granular status, but this is not

44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S communication at the server).

44m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S communication at the client).

E2E profile 44. This includes checksum calculation,

handling of counter and Data ID.

relevant for the E2E state machine.

relevant for the E2E state machine.

relevant for the E2E state machine.

handling of counter.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

E2E\_P22MapStatusToSM E2E.h The function maps the check status of Profile 22 to a

E2E\_P22Protect E2E.h Protects the array/buffer to be transmitted using the

E2E\_P44Check E2E.h Checks the Data received using the E2E profile 44.

E2E\_P44Forward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P44MapStatusToSM E2E.h The function maps the check status of Profile 44 to a

E2E\_P44mForward (draft) E2E.h Protects data which is forwarded by using the E2E

E2E\_P44mMapStatusToSM E2E.h The function maps the check status of Profile 44m to

E2E\_P44mSinkCheck E2E.h Checks the Data received using the E2E profile

E2E\_P44mSourceCheck E2E.h Checks the Data received using the E2E profile

E2E\_P44Protect E2E.h Protects the array/buffer to be transmitted using the

5

80 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E\_P22ProtectInit E2E.h Initializes the protection state.

E2E\_P44CheckInit E2E.h Initializes the check state.

E2E\_P44mCheckInit E2E.h Initializes the check state

E2E\_P44mProtectInit E2E.h Initializes the protection state.

*API Function Header File Description*

the data can be used for safety-related application, based on history of checks performed by a corresponding E2E\_P0XCheck() function.

4

E2E\_SMCheck E2E.h Checks the communication channel. It determines if

81 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*API Function Header File Description*

c

None

None

<span id="page-80-0"></span>**8.6.2 Optional Interfaces**

<span id="page-80-1"></span>**8.6.3 Configurable interfaces**

E2E\_P44ProtectInit E2E.h Initializes the protection state.

E2E\_SMCheckInit E2E.h Initializes the state machine.

The following chapter contains sequence diagrams to show the interaction of AU-TOSAR modules for E2E protected communication and the specifics per communication type - signal based communication, service oriented communication, signal to

ComBasedXf

:E\_OK + data to be transmitted

<span id="page-81-3"></span>**9.1.2 Receive E2E protected signals (Activation mode)**

-

 

 

 

:E\_OK

**Figure 9.1: E2E protect sequence for signal based communication**

The following sequence diagram shows how sender/receiver communication for data transmission and activation of runnable entity (activation mode) on the receiver side may be implemented (see figure "Sender Receiver communication with event semantics and activation of runnable entity as reception mechanism" in [\[10,](#page-9-12) CP-SWS-RTE]).

82 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Com\_SendSignal()

«module» E2EXf

<span id="page-81-0"></span>**9 Sequence diagrams**

service translation (see [Chapter](#page-13-0) [7\)](#page-13-0).

<span id="page-81-1"></span>**9.1 E2E for Sender/Receiver**

<span id="page-81-2"></span>**9.1.1 Send E2E protected signals**

SWC «module»

E2EXf\_<transformerId>()

:E\_OK + serialized data

ComBasedXf\_<transformerId>()

«module» Rte

Rte\_Write\_<p>\_<o>()

:RTE\_E\_OK

**(E2EXf\_<transformerId>)**

AUTOSAR CP R24-11

«module» Com

 

 

«module» E2E

:E2E\_E\_OK + data to be transmitted

E2E\_PXXProtect()

«module» E2E

«module» E2EXf

Com\_ReceiveSignal()

Rte\_COMCbk(ComUserCbkHandleId)

:E\_OK

:(void)

**Figure 9.2: E2E check sequence for signal based communication - activation mode**

The following sequence diagram shows how sender/receiver communication for data transmission in polling mode on the receiver side may be implemented (see "Sender Receiver communication with data semantics and dataReceive- PointByArgument as

83 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

E2E\_PXXCheck()

:E2E\_PXXCheckState(E2E status + counter)

E2E\_SMCheck() :E2E\_SMState

:E2E\_PCheckStatus E2E\_PXXMapStatusToSM()

«module» ComBasedXf

«module» Rte

 

[E2E\_E\_OK or Transformer Soft Error]

Rte\_Read\_<p>\_<o>()

**(E2EXf\_Inv<transformerId>)**

:(void)

ReceiversRunnable()

[Transformer Hard Error]

-

 --

 -

<span id="page-82-0"></span>**9.1.3 Receive E2E protected signals (Polling mode)**

reception mechanism" in [\[10,](#page-9-12) CP-SWS-RTE]).

 -

:E\_OK + deserialized data ComBasedXf\_Inv\_<transformerId>()

E2EXf\_<transformerId>()

:activate an OS task

 - 

:E2E result (E2E\_PCheckStatus + E2E\_SMState) + buffer of received data

SWC

alt

AUTOSAR CP R24-11

«module» E2E

«module» E2EXf

:E\_OK Com\_ReceiveSignal() Rte\_COMCbk(ComUserCbkHandleId)

:(void)

«module» ComBasedXf

> -- - ---

**Figure 9.3: E2E check sequence for signal based communication - polling mode**

The following sequence shows the publisher/subscriber pattern. When an event is updated all subscribers receive an update message. RTE calls SomeIp transformer

84 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

:E2E\_PXXCheckState(E2E status + counter) E2E\_PXXCheck()

> :E2E\_SMState E2E\_SMCheck() :E2E\_PCheckStatus E2E\_PXXMapStatusToSM()

«module» Rte

> -

 -

:E\_OK + deserialized data

(serialization) and E2E transformer for E2E protection..

ComBasedXf\_Inv\_<transformerId>()

:E2E result (E2E\_PCheckStatus + E2E\_SMState) + buffer of received data

E2EXf\_Inv\_<transformerId> ()

SWC

 --

Rte\_Read\_<p>\_<o>()

---

alt

[E2E\_E\_OK or Transformer Soft Error]

:Return code + signal data

:Return code

**(E2EXf\_Inv<transformerId>)**

<span id="page-83-0"></span>**9.2 E2E for Events**

[Transformer Hard Error]

AUTOSAR CP R24-11

«module» E2EXf

 -

:E2E\_E\_OK + data to be transmitted

E2E\_PXXProtect()

-

:E\_OK

**Figure 9.4: E2E protect sequence for events (E2EXf\_<transformerId>)**

The following sequence diagram shows publisher/subscriber communication for data transmission and activation of runnable entity (activation mode) on the subscriber side may be implemented (see figure "Sender Receiver communication with event semantics and activation of runnable entity as reception mechanism" in [\[10,](#page-9-12) CP-SWS-RTE]).

In this mode, the receipt of messages triggers the RTE to call the subscriber's applica-

85 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Com\_SendSignal(event)

«module» SomeIpXf

 --

:E\_OK + data to be transmitted

 -

«module» E2E

-

-

 -

> - -

> > -

-

-

<span id="page-84-0"></span>**9.2.1 Send an E2E Protected Event**

-

E2EXf\_<transformerId>()

SomeIpXf\_<transformerId>()

:E\_OK + serialized data

<span id="page-84-1"></span>**9.2.2 Receive an E2E Protected Event(Activation Mode)**

«module» Rte

Rte\_Send(event)

:RTE\_E\_OK

tion.

Publisher application AUTOSAR CP R24-11

«module» E2E

«module» E2EXf

:E\_OK Com\_ReceiveSignal() Rte\_COMCbk(ComUserCbkHandleId)

:(void)

E2E\_PXXMapStatusToSM()

:E2E\_PCheckStatus

E2E\_PXXCheck()

:E2E\_PXXCheckState (E2E status + counter)

E2E\_SMCheck()

:E2E\_SMState

«module» SomeIpXf

:E\_OK

SomeIpXf\_Inv\_<transformerId>()

:E2E result + buffer of received data

E2EXf\_Inv\_<transformerId>()

 

case of no E2E error the subscriber gets the updated value of the event.

**Figure 9.5: E2E check sequence for events - activation mode (E2EXf\_<transformerId>)**

The E2E protected event comes in at COM. RTE retrieves the message, calls E2E transformer to check if there was an E2E error and SomeIp Transformer for deserialization if there is no E2E error. In case of E2E error the subscriber is not updated, in

Inverse E2E transformer and the inverse SOME/IP transformer run in sequence. The behavior of transformers in a chain and the possible errors are described in chapter

The following sequence diagram shows publisher/subscriber communication for data transmission in polling mode on the subscriber side may be implemented (see figure "Sender Receiver communication with event semantics and dataReceive- PointB-

86 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

"Error Handling" of [\[2,](#page-9-4) ASWS Transformer General].

<span id="page-85-0"></span>**9.2.3 Receive an E2E Protected Event(Polling Mode)**

yArgument as reception mechanism" in [\[10,](#page-9-12) CP-SWS-RTE]).

«module» Rte

 

 

 

Subscriber application

 

[E2E\_E\_OK or Transformer Soft Error]

ReceiversRunnable()

:(void)

Rte\_Receive\_<p>\_<o>()

[Transformer Hard Error]

- 

-

alt

AUTOSAR CP R24-11

:E2E\_SMState E2E\_SMCheck()

E2E\_MapStatusToSM()

:E2E\_PXXCheckState (E2E Status + counter)

E2E\_PXXCheck()

:E2E\_PCheckStatus

«module» E2E

«module» E2EXf

:E\_OK

Com\_ReceiveSignal()

:(void)

Rte\_COMCbk(ComUserCbkHandleId)

«module» Rte

Subscriber application

> ---

- -- ---

 --- - ---

> 

> > ---

[E2E\_E\_OK or Transformer Soft Error]

:Return code

:Return code + event data

[Transformer Hard Error]

alt

 --

 

Rte\_Receive\_<p>\_<o>()

 --

 --

 --

 

-

«module» SomeIpXf

> -

E2EXf\_Inv\_<transformerId>()

:E2E result + buffer of received data

The following sequences show the method call/method response pattern.

SomeIpXf\_Inv\_<transformerId>()

:E\_OK

<span id="page-86-0"></span>**9.3 E2E for Method Call/Method Response**

 -

**Figure 9.6: E2E check sequence for events - polling mode (E2EXf\_<transformerId>)**

87 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

AUTOSAR CP R24-11

«module» E2E

\$
 -

! -

 --

-

:E2E\_E\_OK + data to be transmitted

E2E\_PXXProtect()

 -

-

!%&'( -

-

  -

 - -

 -

«module» E2EXf

-

**Figure 9.7: E2E protect sequence for methods (E2EXf\_<transformerId>)**

The SWC calls a remote method which is executed somewhere else. This is an asynchronous call. The client application is not blocked when the remote method is executed at the remote side. The call by client application is first handled by RTE. This call is E2E protected before it is sent remote where it is executed. So RTE calls the SomeIp transformer for serializing and then the E2E transformer for adding E2E pro-

88 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

tection. The E2E protected message is sent over a network to its destination.

!-

-

!-

) -

Com\_SendSignal()

:E\_OK

<span id="page-87-0"></span>**9.3.1 Call an E2E Protected Method**

«module» Rte

Client Application

-

-

 -

Rte\_Call\_<p>\_<o>()

-

:RTE\_E\_OK

«module» SomeIpXf

!"! #  -

:E\_OK + data to be transmitted

!%&'( -

-

:E\_OK + serialized data

SomeIpXf\_<transformerId>()

E2EXf\_<transformerId>()

AUTOSAR CP R24-11

:E2E\_PXXCheckState (E2E status + counter)

E2E\_PXXCheck() / E2E\_PXXmCheck()

E2E\_PXXMapStatusToSM()

:E2E\_PCheckStatus

«module» E2EXf

<span id="page-88-0"></span>**9.3.2 Receive and respond to an E2E Protected Method Call**

«module» SomeIpXf

> -

 - 

Com\_SendDynSignalWithMetaData()

:E\_OK

**Figure 9.8: E2E check sequence for method request (E2EXf\_Inv<transformerId>)**

The E2E protected message comes in at COM and is forwarded to RTE. RTE calls E2E transformer to check for E2E errors and then - if there is not E2E error - SomeIp transformer for deserializing. The result of the E2E check decides if the remote function is called or not. In case of an E2E error there is no call. In both cases (E2E error/no E2E error) a response/error message is set up and also serialized and E2E protected

89 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 - -  --

> :E2E\_E\_OK + data to be transmitted E2E\_PXXProtect()

- -

 -

:E\_OK

Com\_ReceiveSignalWithMetaData()

Rte\_COMCbk(ComUserCbkHandleId)

:(void)

«module» Rte

Server application

---

-

-- -

alt

 --

 

 ---

[E2E\_E\_OK or Transformer Soft Error]

ServerRunnable() :Result of method call

[Transformer Hard Error]

  - -

- - -

  - - 

before it is sent back.

 

 -- - - - -- 

E2EXf\_Inv\_<transformerId>()

SomeIpXf\_<transformerId>()

:E\_OK + serialized Error response

E2EXf\_<transformerId>()

:E\_OK + serialized OK response

SomeIpXf\_<transformerId>()

-

:Activate Server's Task

SomeIpXf\_Inv\_<transformerId>()

:E\_OK + deserialized data

 - - -

:E2E result + buffer of received data

:E\_OK + data to be transmitted

 --

AUTOSAR CP R24-11

«module» Com

«module» E2E

«module» E2E

<span id="page-89-0"></span>**9.3.3 Receive a E2E Protected Response to a Method Call**

-

'

:E2E result + buffer of received data


(

SomeIpXf\_Inv\_<transformerId>()

:E\_OK + deserialized data

E2EXf\_Inv\_<transformerId>()

)

 \*

(  

&  -

& 

<span id="page-89-1"></span>**9.4 E2E in Signal to Service Translation**

 " "(

) -

**Figure 9.9: E2E check sequence for method reponse (E2EXf\_Inv<transformerId>)**

The E2E protected response message comes in at COM and is forwarded to RTE. RTE calls E2E transformer and then SomeIp transformer to check for E2E errors. In case of an E2E error an error message is provided to client application. So the client application is informed that no valid value is returned from remote. In case of no E2E error the client application can use the result values provided as response message.

The following sequence shows signal to service translation with E2E protection.

90 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 
,  !
 ,  ! - "!  " - 

& ! ) \*

. 


& 
 +\$\*

 !  ! 

:Activate client's response task

"  
  
 #\$%

«module» SomeIpXf

 

«module» Rte

Client Application

&!   "

:RTE\_E\_OK

Rte\_Call\_<p>\_<o>()

alt

[E2E\_E\_OK or Transformer Soft Error]

ClientResponseRunnable()

Rte\_Result\_<p>\_<o>()

[Transformer Hard Error or no response in time]

«module» E2EXf

Rte\_COMCbk(ComUserCbkHandleId)

E2E\_PXXMapStatusToSM()

:E2E\_PXXCheckState (E2E status + counter)

:E2E\_SMState E2E\_SMCheck() :E2E\_PCheckStatus

E2E\_PXXCheck() / E2E\_PXXmCheck()

AUTOSAR CP R24-11

«module» E2E

-

   - -

«module» E2EXf

-- -

:(void)

:E\_OK Com\_ReceiveSignal()

Rte\_COMCbk(ComUserCbkHandleId)

 - -

> -

> > :E\_OK

 

 

 --

> E2E\_PXXForward() :E\_OK

E2E\_PXXCheck()

:E2E\_PXXCheckState (E2E status + counter)

:E2E\_SMState

E2E\_PXXMapStatusToSM()

«module» ComBasedXf

«module» Rte

Translation application

> --

Rte\_Read\_<p>\_<o>()

:E2E result + deserialized data

Rte\_Send\_<p>\_<o>()

:RTE\_E\_OK

--- «module» SomeIpXf

ComBasedXf\_Inv\_<transformerId>()

:E\_OK

E2EXf\_Inv\_<transformerId>()

:E2E result + buffer of received data

 --

 - --- 

- 

SomeIpXf\_<transformerId>()

E2EXf\_<transformerId>()

that way that it will also call an E2E error at its receiver.

- -

:E\_OK

 -   - -

> - -

 --

**Figure 9.10: E2E sequence for signal to service translation (E2EXf\_<TransformerId>)**

The Translation Application creates a new message which is built out of the deserialized data and the E2E result. If this E2E result is an error then the new message is built up

91 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

- -

 -- - -

Com\_SendSignal()

 - -

 -

 --

:E\_OK

AUTOSAR CP R24-11

<span id="page-91-0"></span>**10 Configuration specification**

used for the generation of E2E transformer:

protection, e.g. IDs, counters)

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-12-3)

tities).

<span id="page-91-1"></span>**[SWS\_E2EXf\_00156]**

There is no module specific ECU configuration for E2E Transformer. The following is

1. Options defined in TPS System Template (defining functional options related to

2. Options defined in TPS Software Component template (defining options for spe-

3. Options defined in ASWS Transformer General (Mapping of TransformationTechnology entities of a DataTransformation to the implementing BswModuleEntry en-

cific ports that override options defined in TPS System Template)

dThe apiServicePrefix of the E2E Transformer's EcuC shall be set to E2EXf.c

92 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-92-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

93 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-92-1"></span>**[SWS\_E2EXf\_NA\_00001]**

*Upstream requirements:* RS\_E2E\_08544

<span id="page-93-0"></span>**B Change History**

[\[SWS\\_E2EXf\\_NA\\_00001\]](#page-92-1)

E2EXf\_00205]

none

[00138\]](#page-72-3)

none

none

<span id="page-93-1"></span>**B.1 Change History R22-11**

<span id="page-93-2"></span>**B.2 Change History R23-11**

<span id="page-93-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-93-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-93-5"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-93-7"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-93-8"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-93-9"></span>**B.3.3 Deleted Specification Items in R24-11**

<span id="page-93-6"></span>**B.3 Change History R24-11**

[\[SWS\\_E2EXf\\_00026\]](#page-67-3) [\[SWS\\_E2EXf\\_00028\]](#page-58-1) [\[SWS\\_E2EXf\\_00030\]](#page-67-4) [\[SWS\\_E2EXf\\_-](#page-68-2) [00032\]](#page-68-2) [\[SWS\\_E2EXf\\_00034\]](#page-69-1) [\[SWS\\_E2EXf\\_00037\]](#page-73-4) [\[SWS\\_E2EXf\\_00047\]](#page-65-2) [\[SWS\\_-](#page-20-0) [E2EXf\\_00087\]](#page-20-0) [\[SWS\\_E2EXf\\_00168\]](#page-40-0) [\[SWS\\_E2EXf\\_00175\]](#page-60-3) [\[SWS\\_E2EXf\\_00208\]](#page-41-3)

[SWS\_E2EXf\_00120] [SWS\_E2EXf\_00163] [SWS\_E2EXf\_00176] [SWS\_E2EXf\_- 00177] [SWS\_E2EXf\_00178] [SWS\_E2EXf\_00179] [SWS\_E2EXf\_00204] [SWS\_-

[\[SWS\\_E2EXf\\_00034\]](#page-69-1) [\[SWS\\_E2EXf\\_00035\]](#page-71-1) [\[SWS\\_E2EXf\\_00088\]](#page-21-0) [\[SWS\\_E2EXf\\_-](#page-72-3)

94 of 94 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer