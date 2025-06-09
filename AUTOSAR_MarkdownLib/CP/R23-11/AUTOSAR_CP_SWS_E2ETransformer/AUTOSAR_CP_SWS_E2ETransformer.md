• Rework flowcharts, sequence charts and

• Description of E2E state machine results

• Remove duplicated requirement

• Correction of transformer call in

• Use consistent function names (e.g. E2EXf\_handling\_PXXm\_server, E2EXf\_handling\_PXXm\_client)

• Counter handling for client/server communication (methods) updated

• Correction of transformer status

• Correction of MaxDataLength and Offset

• Added Concept 700 text and figures

• Added Description of Profile 8m and

SWS\_E2EXf\_00195

SWS\_E2EXf\_00203, SWS\_E2EXf\_00196

explaining text

updated

forwarding

in profile P07m

(E2E for fields)

5

1 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

44m (E2E for methods)

**Document Title** Specification of Module E2E

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 650

Transformer

**Document Change History**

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

(E2E for methods)

support

published

and 22

for

interfaces.

• Editorial changes

• Various minor fixes

• Initial release

2 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

optional parameters.

E2E

• Updated API Specification

methods to replicate detected E2E-Errors on outgoing messages

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

4 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[7.1 Supported RTE functions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Naming for functions and data to be protected by E2E](#page-14-1) . . . . . . . . . . 15 [7.3 Configuration](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3.1 Precedence of configuration attributes](#page-15-0) . . . . . . . . . . . . . . 16 [7.3.2 Disable E2E check](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.3 Configuration variants](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Generated structure types](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 Overall configuration and state of E2E transformer](#page-16-1) . . . . . . . 17 [7.4.2 Configuration and state of each E2E-protected data](#page-16-2) . . . . . . 17 [7.5 Static initialization](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.1 Static initialization of config](#page-17-1) . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 Static Initialization of state](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.6 Runtime initialization by E2EXf\\_Init\(\) function](#page-20-1) . . . . . . . . . . . . . . . 21 [7.6.1 Runtime selection of configuration \(post-build variant only\)](#page-20-2) . . 21 [7.6.2 Runtime initialization of State](#page-20-3) . . . . . . . . . . . . . . . . . . . 21 [7.7 Normal operation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.1 In-place processing and out-of-place processing](#page-21-1) . . . . . . . . 22 [7.7.2 Transformer and E2E protection](#page-21-2) . . . . . . . . . . . . . . . . . 22 [7.7.2.1 E2EXf\\_<transformerId>\(protect-function\)](#page-22-0) . . . . . . . 23 [7.7.2.2 E2EXf\\_input\\_checks](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.7.2.3 E2EXf\\_handling\\_P01\\_P02](#page-26-0) . . . . . . . . . . . . . . . 27 [7.7.2.4 E2EXf Handling buffer and header](#page-26-1) . . . . . . . . . . . 27 [7.7.2.5 E2EXf\\_handling\\_specific\\_protection](#page-28-0) . . . . . . . . . . 29 [7.7.2.6 E2EXf\\_store\\_request\\_counter](#page-29-0) . . . . . . . . . . . . . 30 [7.7.2.7 E2EXf\\_handling\\_PXXm \(client\)](#page-30-0) . . . . . . . . . . . . . 31 [7.7.2.8 E2EXf\\_handling\\_PXXm \(server\)](#page-31-0) . . . . . . . . . . . . 32 [7.7.2.9 E2EXf\\_set\\_response\\_counter](#page-33-0) . . . . . . . . . . . . . . 34

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Supported configuration variants](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.7.2.10 E2EXf Data Transformation](#page-34-0) . . . . . . . . . . . . . . . 35 [7.7.2.11 E2EXf\\_MapCodeToStatus](#page-35-0) . . . . . . . . . . . . . . . . 36 [7.7.3 Transformer and E2E check](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [7.7.3.1 E2EXf\\_Inv\\_<transformerId>\(check-function\)](#page-36-1) . . . . . . 37 [7.7.3.2 E2EXf\\_Inv\\_input\\_checks](#page-38-0) . . . . . . . . . . . . . . . . 39 [7.7.3.3 E2EXf\\_Inv\\_handling\\_P01\\_P02](#page-41-0) . . . . . . . . . . . . . 42

[7.7.3.5 E2EXf\\_Inv\\_handling\\_main\\_check](#page-43-0) . . . . . . . . . . . . 44 [7.7.3.6 E2EXf\\_Inv\\_handling\\_PXXm](#page-44-0) . . . . . . . . . . . . . . . 45 [7.7.3.7 E2EXf\\_Inv\\_set\\_check\\_counter](#page-48-0) . . . . . . . . . . . . . 49 [7.7.3.8 E2EXf\\_Inv\\_store\\_request\\_counter](#page-49-0) . . . . . . . . . . . 50 [7.7.3.9 E2EXf\\_Inv\\_handle\\_Statemachine](#page-50-0) . . . . . . . . . . . 51 [7.7.4 De-Initialization](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8 Error classification](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.1 Development Errors](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.2 Runtime Errors](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.3 Transient Faults](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.4 Production Errors](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.5 Extended Production Errors](#page-54-3) . . . . . . . . . . . . . . . . . . . . 55

[DeltaCounter](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43

[7.7.3.4 E2EXf\\_Inv\\_handling\\_P01\\_P02\\_forceConstantMax](#page-42-0)

[8 API specification](#page-55-0) 56

[9 Sequence diagrams](#page-70-0) 71

5 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[9.1 E2E for Sender/Receiver](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.1.1 Send E2E protected signals](#page-70-2) . . . . . . . . . . . . . . . . . . . 71 [9.1.2 Receive E2E protected signals \(Activation mode\)](#page-70-3) . . . . . . . . 71 [9.1.3 Receive E2E protected signals \(Polling mode\)](#page-71-0) . . . . . . . . . 72 [9.2 E2E for Events](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [9.2.1 Send an E2E Protected Event](#page-73-0) . . . . . . . . . . . . . . . . . . 74 [9.2.2 Receive an E2E Protected Event\(Activation Mode\)](#page-73-1) . . . . . . . 74

[8.1 Imported types](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2 Type definitions](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2.1 E2EXf\\_ConfigType](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2.2 E2EXf\\_CSTransactionHandleType](#page-57-2) . . . . . . . . . . . . . . . . 58 [8.3 Function definitions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.1 E2EXf\\_<transformerId>](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.2 E2EXf\\_Inv\\_<transformerId>](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.3.3 E2EXf\\_Init](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.4 E2EXf\\_DeInit](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.5 E2EXf\\_GetVersionInfo](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.4 Callback notifications](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.5 Scheduled functions](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.6 Expected interfaces](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.1 Mandatory Interfaces](#page-62-4) . . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.2 Optional Interfaces](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.6.3 Configurable interfaces](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . 70

[9.2.3 Receive an E2E Protected Event\(Polling Mode\)](#page-74-0) . . . . . . . . 75 [9.3 E2E for Method Call/Method Response](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [9.3.1 Call an E2E Protected Method](#page-76-0) . . . . . . . . . . . . . . . . . . 77 [9.3.2 Receive and respond to an E2E Protected Method Call](#page-77-0) . . . . 78 [9.3.3 Receive a E2E Protected Response to a Method Call](#page-78-0) . . . . . 79 [9.4 E2E in Signal to Service Translation](#page-78-1) . . . . . . . . . . . . . . . . . . . . 79

[10 Configuration specification](#page-80-0) 81

[A Not applicable requirements](#page-81-0) 82

[B Change History](#page-82-0) 83

6 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[B.1 Change History R22-11](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.2 Change History R23-11](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [B.2.1 Added Specification Items in R23-11](#page-82-3) . . . . . . . . . . . . . . . 83 [B.2.2 Changed Specification Items in R23-11](#page-82-4) . . . . . . . . . . . . . 83 [B.2.3 Deleted Specification Items in R23-11](#page-82-5) . . . . . . . . . . . . . . 83

<span id="page-6-0"></span>**1 Introduction and functional overview**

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

E2E transformer belongs to the class "Safety", according to [\[1,](#page-8-3) SRS Transformer Gen-

The E2E transformer ensures a correct communication of I-signals through QM communication stack. The communication stack is considered as "black channel" communication. If receiving SW-C does not evaluate the return codes of the E2E transformer,

The E2E transformer instantiates E2E configuration and E2E state data structures, based on its configuration. The E2E transformer is responsible for the invocation of the

There is no data splitting/merging, i.e. one I-signal is NOT made of several data elements and one data element is not made of several I-signals. On the sender side, one data element maps exactly one-to-one to an I-signal. On the receiver side, one-ormore data elements represent the entire received I-signal. There is a fan-out I-signal

(b) **one or more I-signals** placed in one I-PDU, where each I-signal has a different E2E protection. Some I-signals may have no E2E protection at all.

(b) **Several times**: with the same settings, but by independent functions (e.g.

(c) **Several times**: with partially different settings (e.g. same DataID, but different counter tolerances), by different functions, resulting with separate data

(d) **Several times**: with and without E2E-check enabled (e.g. if one receiver is safety-related, and another one is QM and it does not need the results of

The E2E transformer is invoked by a SW-C via the RTE API (read, write, send, receive).

7 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

eral] and is based on the specification in the [\[2,](#page-8-4) ASWS Transformer General].

E2E Library based on the configuration of a specific data element (I-signal).

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to the Communica-

protection I-Signals must be assigned to an I-Signal group.

variant use the same E2E profile (see constr\_03313 in [\[4\]](#page-8-6)).

(see [\[4\]](#page-8-6)). It is referenced by the TransformationTechnology.

EndToEndTransformationDescription. E2E transformers based on the same

general config parameters of a transformer (not only for E2E transformers).

I-Signal An item to be serialized to an array of bytes to be E2E protected. For E2E

I-Signal group A set of I-Signals to be E2E protected. E2E protection is defined on the level of

Data element Data exchanged between sender and receiver. The E2E transformer maps data

Variant Transformer variant defined by a configuration of TransformationTechnology and

TransformationTechnology TransformationTechnology is a specific class defined in [\[4\]](#page-8-6). This class holds

EndToEndTransformation-Description Specific class defined that contains about 30 parameters for E2E configuration

Inverse transformer A transformer on receiver side, which reverses transformation steps applied on

8 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

elements 1-to-1 to I-signals or I-signal groups.

tion Management that are not included in the [\[3,](#page-8-5) AUTOSAR glossary].

I-Signal groups.

sender side

DEM Diagnostic Event Manager E2E End-To-End Protection

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Requirements on Transformer

<span id="page-8-5"></span>[3] Glossary

<span id="page-8-6"></span>[4] System Template

AUTOSAR\_CP\_SRS\_Transformer

<span id="page-8-4"></span>[2] General Specification of Transformers

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_FO\_PRS\_E2EProtocol

AUTOSAR\_CP\_SWS\_E2ELibrary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_FO\_PRS\_SOMEIPProtocol

General], which is also valid for E2E Transformer.

tional and required specification for E2E Transformer.

<span id="page-8-10"></span>[8] Software Component Template

<span id="page-8-11"></span>[9] SOME/IP Protocol Specification

<span id="page-8-12"></span>[10] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-9"></span>[7] General Specification of Basic Software Modules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-7"></span>[5] E2E Protocol Specification

AUTOSAR\_CP\_ASWS\_TransformerGeneral

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-8"></span>[6] Specification of SW-C End-to-End Communication Protection Library

AUTOSAR provides a General Specification on Transformers [\[2,](#page-8-4) ASWS Transformer

Thus, the specification [\[2,](#page-8-4) ASWS Transformer General] shall be considered as addi-

9 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-9-0"></span>**4 Constraints and assumptions**

General limitations regarding E2E protection and the detectable failure modes are de-

10 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-9-1"></span>**4.1 Limitations**

scribed in [\[5,](#page-8-7) PRS E2EProtocol].

Further, the following limitations are known:

<span id="page-9-2"></span>**4.2 Applicability to car domains**

1. Error reporting to DEM not yet specified.

The E2E Transformer is applicable for safety-related communication.

<span id="page-10-0"></span>**5 Dependencies to other modules**

passing the configuration and state as function parameters.

<span id="page-10-1"></span>**5.1 Supported configuration variants**

The E2E Transformer depends on [\[6,](#page-8-8) SWS E2ELibrary]. The E2E Library provides data types and stateless functions. E2E Transformer executes the E2E Library routines

There are currently no explicit Pre-compile time configuration settings apart from the

11 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

settings specified in [\[7,](#page-8-9) SWS BSW General] and [\[2,](#page-8-4) ASWS TransformerGeneral].

[\[SWS\\_E2EXf\\_00009\]](#page-54-4) [\[SWS\\_E2EXf\\_00011\]](#page-16-3) [\[SWS\\_E2EXf\\_00018\]](#page-35-1) [\[SWS\\_E2EXf\\_00020\]](#page-22-1) [\[SWS\\_E2EXf\\_00021\]](#page-20-4) [\[SWS\\_E2EXf\\_00023\]](#page-20-5) [\[SWS\\_E2EXf\\_00024\]](#page-20-6) [\[SWS\\_E2EXf\\_00025\]](#page-36-2) [\[SWS\\_E2EXf\\_00026\]](#page-57-3) [\[SWS\\_E2EXf\\_00027\]](#page-51-0) [\[SWS\\_E2EXf\\_00028\]](#page-50-1) [\[SWS\\_E2EXf\\_00029\]](#page-50-2) [\[SWS\\_E2EXf\\_00030\]](#page-57-4) [\[SWS\\_E2EXf\\_00032\]](#page-58-2) [\[SWS\\_E2EXf\\_00034\]](#page-59-1) [\[SWS\\_E2EXf\\_00035\]](#page-61-2) [\[SWS\\_E2EXf\\_00036\]](#page-62-5) [\[SWS\\_E2EXf\\_00037\]](#page-63-0) [\[SWS\\_E2EXf\\_00047\]](#page-55-2) [\[SWS\\_E2EXf\\_00048\]](#page-17-2) [\[SWS\\_E2EXf\\_00087\]](#page-18-0) [\[SWS\\_E2EXf\\_00088\]](#page-19-0) [\[SWS\\_E2EXf\\_00089\]](#page-15-3) [\[SWS\\_E2EXf\\_00090\]](#page-15-4) [\[SWS\\_E2EXf\\_00096\]](#page-20-7) [\[SWS\\_E2EXf\\_00102\]](#page-24-0) [\[SWS\\_E2EXf\\_00103\]](#page-39-0) [\[SWS\\_E2EXf\\_00104\]](#page-42-1) [\[SWS\\_E2EXf\\_00105\]](#page-38-1) [\[SWS\\_E2EXf\\_00106\]](#page-24-1) [\[SWS\\_E2EXf\\_00107\]](#page-34-1) [\[SWS\\_E2EXf\\_00108\]](#page-26-2) [\[SWS\\_E2EXf\\_00109\]](#page-27-0) [\[SWS\\_E2EXf\\_00111\]](#page-28-1) [\[SWS\\_E2EXf\\_00112\]](#page-51-1) [\[SWS\\_E2EXf\\_00113\]](#page-51-2) [\[SWS\\_E2EXf\\_00114\]](#page-51-3) [\[SWS\\_E2EXf\\_00115\]](#page-27-1) [\[SWS\\_E2EXf\\_00116\]](#page-51-4) [\[SWS\\_E2EXf\\_00118\]](#page-17-3) [\[SWS\\_E2EXf\\_00119\]](#page-18-1) [\[SWS\\_E2EXf\\_00122\]](#page-54-5) [\[SWS\\_E2EXf\\_00123\]](#page-40-0) [\[SWS\\_E2EXf\\_00124\]](#page-41-1) [\[SWS\\_E2EXf\\_00125\]](#page-16-4) [\[SWS\\_E2EXf\\_00126\]](#page-16-5) [\[SWS\\_E2EXf\\_00130\]](#page-21-3) [\[SWS\\_E2EXf\\_00132\]](#page-21-4) [\[SWS\\_E2EXf\\_00133\]](#page-21-5) [\[SWS\\_E2EXf\\_00134\]](#page-15-5) [\[SWS\\_E2EXf\\_00137\]](#page-52-3) [\[SWS\\_E2EXf\\_00138\]](#page-61-3) [\[SWS\\_E2EXf\\_00139\]](#page-26-3) [\[SWS\\_E2EXf\\_00140\]](#page-40-1) [\[SWS\\_E2EXf\\_00141\]](#page-41-2) [\[SWS\\_E2EXf\\_00142\]](#page-42-2) [\[SWS\\_E2EXf\\_00144\]](#page-52-4) [\[SWS\\_E2EXf\\_00145\]](#page-52-5) [\[SWS\\_E2EXf\\_00146\]](#page-53-0) [\[SWS\\_E2EXf\\_00148\]](#page-52-6) [\[SWS\\_E2EXf\\_00149\]](#page-53-1) [\[SWS\\_E2EXf\\_00150\]](#page-53-2) [\[SWS\\_E2EXf\\_00151\]](#page-53-3) [\[SWS\\_E2EXf\\_00152\]](#page-53-4) [\[SWS\\_E2EXf\\_00153\]](#page-53-5) [\[SWS\\_E2EXf\\_00154\]](#page-15-6) [\[SWS\\_E2EXf\\_00155\]](#page-26-4) [\[SWS\\_E2EXf\\_00158\]](#page-21-6) [\[SWS\\_E2EXf\\_00159\]](#page-21-7) [\[SWS\\_E2EXf\\_00161\]](#page-12-1) [\[SWS\\_E2EXf\\_00162\]](#page-18-2) [\[SWS\\_E2EXf\\_00164\]](#page-19-1) [\[SWS\\_E2EXf\\_00165\]](#page-33-1) [\[SWS\\_E2EXf\\_00166\]](#page-33-2) [\[SWS\\_E2EXf\\_00167\]](#page-51-5) [\[SWS\\_E2EXf\\_00168\]](#page-34-2) [\[SWS\\_E2EXf\\_00169\]](#page-50-3) [\[SWS\\_E2EXf\\_00170\]](#page-30-1) [\[SWS\\_E2EXf\\_00171\]](#page-30-2) [\[SWS\\_E2EXf\\_00172\]](#page-48-1) [\[SWS\\_E2EXf\\_00173\]](#page-48-2) [\[SWS\\_E2EXf\\_00175\]](#page-52-7) [\[SWS\\_E2EXf\\_00180\]](#page-25-0) [\[SWS\\_E2EXf\\_00181\]](#page-31-1) [\[SWS\\_E2EXf\\_00182\]](#page-31-2) [\[SWS\\_E2EXf\\_00183\]](#page-31-3) [\[SWS\\_E2EXf\\_00184\]](#page-31-4) [\[SWS\\_E2EXf\\_00185\]](#page-32-0) [\[SWS\\_E2EXf\\_00186\]](#page-32-1) [\[SWS\\_E2EXf\\_00187\]](#page-32-2) [\[SWS\\_E2EXf\\_00188\]](#page-32-3) [\[SWS\\_E2EXf\\_00189\]](#page-32-4) [\[SWS\\_E2EXf\\_00190\]](#page-34-3) [\[SWS\\_E2EXf\\_00191\]](#page-35-2) [\[SWS\\_E2EXf\\_00192\]](#page-39-1) [\[SWS\\_E2EXf\\_00193\]](#page-44-1) [\[SWS\\_E2EXf\\_00194\]](#page-44-2) [\[SWS\\_E2EXf\\_00196\]](#page-44-3) [\[SWS\\_E2EXf\\_00197\]](#page-44-4) [\[SWS\\_E2EXf\\_00198\]](#page-44-5) [\[SWS\\_E2EXf\\_00199\]](#page-45-0) [\[SWS\\_E2EXf\\_00200\]](#page-45-1) [\[SWS\\_E2EXf\\_00201\]](#page-46-0) [\[SWS\\_E2EXf\\_00202\]](#page-47-0) [\[SWS\\_E2EXf\\_00203\]](#page-47-1) [\[SWS\\_E2EXf\\_00206\]](#page-49-1) [\[SWS\\_E2EXf\\_00207\]](#page-49-2) [\[SWS\\_E2EXf\\_00208\]](#page-36-3)

[\[SWS\\_E2EXf\\_00047\]](#page-55-2)

[\[SWS\\_E2EXf\\_00156\]](#page-80-1)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-2"></span>**[RS\_E2E\_08528]** E2E protocol shall provide different E2E profiles

<span id="page-11-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

configuration

Software shall support a tool based

**Table 6.1: RequirementsTracing**

12 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-11-1"></span>**[RS\_E2E\_08538]** An E2E Transformer shall be provided

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**7 Functional specification**

E2E transformer is invoked by RTE.

former or inverse E2E transformer function.

ASWS Transformer General] is sufficient.

• *Signal based* communication

• Signal to service translation

and state to be used.

codes or not.

as a transformer if

safety

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

supported:

E2E transformer is responsible for protecting safety-related data elements. On the data providing side E2E transformer E2E-protects the data. On the reception side E2E transformer E2E-checks the data, providing the result of the E2E-checks through RTE to SW-C. E2E transformer on the receipient side is called inverse E2E transformer.

All algorithms are provided by [\[6,](#page-8-8) SWS E2ELibrary] (protect, check, forward, state machine). E2E transformer invokes E2E Library functions and provides configuration

It is transparent to the communicating SW-Cs whether the data on the bus is E2E protected or not, regardless of whether a receiving SW-C reads the transformer return

Each I-signal group to be E2E-protected or E2E-tested requires at least one E2E trans-

E2E transformer is generated to a high extent, where both configuration data structures and functions are generated. The configuration input can be found in [\[4,](#page-8-6) System Template] and [\[8,](#page-8-10) Software Component Template]. No specific ECU configuration is required for the E2E transformer, since its entire configuration is based on the E2ETransformationDescription, the E2ETransformationISignalProps and the E2ETransformationComSpecProps. Thus the generic ECU configuration of the [\[2,](#page-8-4)

<span id="page-12-1"></span>**[SWS\_E2EXf\_00161]** dThe E2E transformer defined in this document shall be used

3. and the attribute transformerClass of the TransformationTechnology is set to

1. the attribute protocol of the TransformationTechnology is set to E2E

• *Service oriented* communication with events (Publisher/Subscriber)

• *Service oriented* communication with methods (client/server architecture)

Additionally a translation between signal based and service oriented communication is

13 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E transformer supports the following types of communication:

2. and the attribute version of the TransformationTechnology is set to 1.0.0

Note: E2E fields are handled in the same way as events in the case of notifiers or

For *signal based* communication the sender/receiver principle is used to transmit E2E protected data. At the reception side E2E checks are applied on the received message.

For *service oriented communication* with events the E2E protection is adopted to a publisher/subscriber pattern. The E2E checks applied in general are the same as for

For *service oriented communication* with methods the E2E protection is adopted to a

1. a request (whether a response is expected or not), the E2E checks applied in

2. the transmission of a response to the request, an additional communication step is to be considered. Based on the check result of the request either a normal

3. a response (whether it is a normal response or an error response), the E2E checks applied in general are the same as for *signal based* communication. Additionally, a deadline monitoring could be added on the level of the receiving ap-

*Signal to service* translation implies a change of the communication type within the network. While the provided data are signal based messages, the recipients expect service-oriented messages or vice versa. With signal to service translation a mapping between the two different communication types as well as a mapping of the E2E status

The E2E handling is generally the same for the different types of communication but it differs in detail. These differences are shown in the flowcharts in Chapter [7.7.](#page-21-0) The

<span id="page-13-0"></span>**Figure 7.1: Legend to colour scheme**

14 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

general are the same as for *signal based* communication.

response or an error response is replied as E2E protected data.

is provided. For details on signal to service translation see [section](#page-78-1) [9.4.](#page-78-1)

following colours are used to highlight specifics for types of communication.

methods in the case of get/set requests.

*signal based* communication.

client/server pattern. For

plication.

<span id="page-14-0"></span>**7.1 Supported RTE functions**

1. Rte\_Write/Rte\_Read

2. Rte\_IWrite/Rte\_IRead

3. Rte\_Send/Rte\_Receive

4. Rte\_Call/Rte\_Result

<span id="page-14-2"></span>**7.3 Configuration**

For details see [\[4,](#page-8-6) System Template].

• **EndToEndTransformationDescription**

SYST\_02275] in [\[4,](#page-8-6) System Template])

• **EndToEndTransformationISignalProps**

[TPS\_SYST\_02275] in [\[4,](#page-8-6) System Template])

• **EndToEndTransformationComSpecProps**

Currently, the following inter-ECU communication functions are supported:

<span id="page-14-1"></span>**7.2 Naming for functions and data to be protected by E2E**

The pattern <transformerId> is defined in [SWS\_Xfrm\_00062] of [\[2,](#page-8-4) ASWS Trans-

This name pattern is also used in the names of the E2E transformer's C-APIs and

A transformer configuration contains settings of all parameters used by E2E transformer functions e.g. profile names, tolerance values for E2E checks or dataID mode.

defines the E2E configuration profiles, valid for several ISignals (see [TPS\_-

defines the configuration options valid for a specific referenced ISignal (see

defines the override configuration options valid for the port to which the Receiver

ComSpec belongs (see [TPS\_SYST\_01599] in [\[4,](#page-8-6) System Template]).

15 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E transformer functions and structures get the suffix <transformerId>.

former] and defines an unique ID for each transformer function.

therefore used in the BswModuleEntrys which represent the C-APIs.

The following parts form three stages of transformer configuration:

<span id="page-15-0"></span>**7.3.1 Precedence of configuration attributes**

**mationComSpecProps.disableEndToEndCheck**.

<v> = PredefinedVariant.shortName.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<v>= emtpy (NULL string).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

**ComSpecProps** are used.

<span id="page-15-1"></span>**7.3.2 Disable E2E check**

<span id="page-15-2"></span>**7.3.3 Configuration variants**

same E2E profile (e.g. P04).

identifier.

means:

means:

That means:

It is possible that there are several software components receiving independently data elements that are created (deserialized) from the same I-PDU. If some software components have adjusted/special configuration values, related to the tolerances of the E2E state machine, e.g. bigger tolerances, attributes of **EndToEndTransformation-**

<span id="page-15-5"></span>**[SWS\_E2EXf\_00134]** dThe configuration options in EndToEndTransformationCom SpecProps shall have precedence over the options in EndToEndTransformationDe-

Configuration options in EndToEndTransformationComSpecProps override the configuration options in EndToEndTransformationDescription and EndToEndTransformation ISignalProps. However the attributes of *EndToEndTransformationDescription* do not

If a software component do not need to evaluate the E2E protection, e.g. for QM software components, then the E2E check can be disabled via **EndToEndTransfor-**

<span id="page-15-6"></span>**[SWS\_E2EXf\_00154]** dIf configuration option EndToEndTransformationComSpec Props.disableEndToEndCheck is set for a given <transformerId>, then E2E transformer shall skip the invocation of the E2E Library - it shall only perform buffer processing (e.g. copying from inputBuffer to buffer). Return value shall be E\_OK.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

To support multiple post-build-selectable variants, each configuration has a variant

<span id="page-15-4"></span>**[SWS\_E2EXf\_00090]** dIn case of post-build-selectable configuration, the variants shall be named according to the configuration attribute PredefinedVariant.shortName. This

<span id="page-15-3"></span>**[SWS\_E2EXf\_00089]** dIn case of link-time configuration, there is just one variant, this

Note that all variants that are based on the same TransformationTechnology use the

16 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

cover all attributes of *EndToEndTransformationComSpecProps* and vice versa.

scription and EndToEndTransformationISignalProps.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

This also means that all transformers with the same <transformerId> use the same

The functions and state-structures are independent on variants <v> - they depend only on the specific instance of the E2E transformer and therefore on the<transformerId>, whereas config-structures depends on instance (<transformerId>) and configuration

Based on the E2E transformer configuration (described in [\[4,](#page-8-6) System Template], [\[8,](#page-8-10) Software Component Template] and the generated ECU configuration ( described in [\[2,](#page-8-4) General Specification of Transformers]), the corresponding C structures are generated

<span id="page-16-3"></span>**[SWS\_E2EXf\_00011]** dThe E2E transformer shall generate the following data struc-

<span id="page-16-4"></span>**[SWS\_E2EXf\_00125]** dThe E2E transformer shall derive the required number of independent state data resources of types E2E\_PXXProtectStateType, E2E\_PXXCheck StateType, and E2E\_SMCheckStateType to perform E2E Protection within the E2E transformer module from the number of E2E-protected data uniquely identified with

<span id="page-16-5"></span>**[SWS\_E2EXf\_00126]** dThe E2E transformer shall derive the required number of independent statically initialized configuration objects of types E2E\_PXXConfigType, E2E\_ SMConfigType and (if required) additional information (e.g. the Source ID on client side for profiles P04m, P07m, P08m, P44m) to perform E2E Protection within the E2E

1. the number of E2E-protected data uniquely identified with <transformerId>, pro-

17 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

2. the number of configuration variants (post-build selectable only).

All variants have the same E2E-protected data elements.

<span id="page-16-1"></span>**7.4.1 Overall configuration and state of E2E transformer**

E2EXf\_ConfigStruct\_<v>(of type E2EXf\_ConfigType)c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

ture, to store the configuration of E2E transformer module:

<transformerId>, protected by profile PXX.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-16-2"></span>**7.4.2 Configuration and state of each E2E-protected data**

<span id="page-16-0"></span>**7.4 Generated structure types**

E2E profile.

variant(<v>).

as described below.

transformer, from:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tected by profile PXX, and

<span id="page-17-0"></span>**7.5 Static initialization**

<span id="page-17-1"></span>**7.5.1 Static initialization of config**

• DataIDMode shall be set to

Mode == all16Bit

Mode == alternating8Bit

IDMode == lower8Bit

Mode == nibble

peatedData

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

given ISignal (e.g. length, DataID)

Type shall be initialized according to the following:

check tolerances, with respect to E2E variants.

• DataID = EndToEndTransformationISignalProps.dataID

• DataLength = EndToEndTransformationISignalProps.dataLength

• CRCOffset = EndToEndTransformationDescription.crcOffset

• CounterOffset = EndToEndTransformationDescription.counterOffset

Configuration is statically initialized based on the following metamodel classes:

2. EndToEndTransformationISignalProps: definition of a specific protection for a

3. EndToEndTransformationComSpecProps: override of some settings defining the

<span id="page-17-2"></span>**[SWS\_E2EXf\_00048]** dThe generated configuration object of type E2E\_P01Config

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P01\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_ALT if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_LOW if EndToEndTransformationDescription.data

**–** E2E\_P01\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

<span id="page-17-3"></span>**[SWS\_E2EXf\_00118]** dThe generated configuration object of type E2E\_P02Config

18 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

EndToEndTransformationDescription.syncCounterInit.

Type shall be initialized according to the following:

1. EndToEndTransformationDescription: definition of E2E variants

• DataIDList= EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

<span id="page-18-0"></span>**[SWS\_E2EXf\_00087]** dThe generated configuration object of type E2E\_P04Config Type, E2E\_P06ConfigType, E2E\_P07ConfigType, E2E\_P08ConfigType, E2E\_ P44ConfigType, E2E\_P04mConfigType, E2E\_P07mConfigType, E2E\_P08mConfig Type, E2E\_P44mConfigType shall be initialized according to the following (one-to-one

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-18-1"></span>**[SWS\_E2EXf\_00119]** dThe generated configuration object of type E2E\_P05Config

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-18-2"></span>**[SWS\_E2EXf\_00162]** dThe generated configuration object of type E2E\_P11Config

19 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

• Offset = EndToEndTransformationDescription.offset

EndToEndTransformationDescription. syncCounterInit.

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

peatedData

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

mapping):

• DataLength = EndToEndTransformationISignalProps.dataLength

• CRCOffset = EndToEndTransformationDescription.crcOffset

or EndToEndTransformationDescription.maxDeltaCounter

• DataIDList = EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

Type,shall be initialized according to the following (one-to-one mapping):

• Offset = EndToEndTransformationDescription.offset

EndTransformationDescription.windowSize

EndToEndTransformationDescription.minOkStateInit

or EndToEndTransformationDescription.maxErrorStateInit

Valid or EndToEndTransformationDescription.maxErrorStateValid

valid or EndToEndTransformationDescription.minOkStateInvalid

EndToEndTransformationDescription.minOkStateValid

• DataIDMode shall be set to

Mode == all16Bit

Mode == nibble

Type shall be initialized according to the following:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• CounterOffset = EndToEndTransformationDescription.counterOffset

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P11\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P11\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-19-1"></span>**[SWS\_E2EXf\_00164]** dThe generated configuration object of type E2E\_P22Config

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-19-0"></span>**[SWS\_E2EXf\_00088]** dThe generated config structure of type E2E\_SMConfig

• WindowSize = EndToEndTransformationComSpecProps.windowSize or EndTo

• MinOkStateInit = EndToEndTransformationComSpecProps.minOkStateInit or

• MaxErrorStateInit = EndToEndTransformationComSpecProps.maxErrorStateInit

• MinOkStateValid = EndToEndTransformationComSpecProps.minOkStateValid or

• MaxErrorStateValid = EndToEndTransformationComSpecProps.maxErrorState

• MinOkStateInvalid = EndToEndTransformationComSpecProps.minOkStateIn-

20 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

• MaxErrorStateInvalid = EndToEndTransformationComSpecProps.maxErrorState

<span id="page-20-7"></span>**[SWS\_E2EXf\_00096]** dThe configuration object E2EXf\_ConfigStruct\_<v> (see SWS\_ E2EXf\_00011) shall be initialized to contain or to reference the config structures that

Invalid or EndToEndTransformationDescription.maxErrorStateInvalid

were instantiated in above requirements of this section.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Contrary to config structures, state structures do not depend on variants (<v>).

<span id="page-20-1"></span>**7.6 Runtime initialization by E2EXf\_Init() function**

according to SWS\_E2EXf\_00130.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

corresponding E2E\_PXXProtectInit() methods,

corresponding E2E\_PXXCheckInit() methods,

corresponding E2E\_SMCheckInit() methods.

<span id="page-20-3"></span>**7.6.2 Runtime initialization of State**

<span id="page-20-2"></span>**7.6.1 Runtime selection of configuration (post-build variant only)**

<span id="page-20-5"></span>**[SWS\_E2EXf\_00023]** dIn all E2E transformer variants, the generated state objects may be left uninitialized (i.e. without providing explicit initialization values).c*[\(RS\\_E2E\\_-](#page-11-1)*

<span id="page-20-6"></span>**[SWS\_E2EXf\_00024]** dIn post-build-selectable variant, E2EXf\_Init() shall check that Config pointer (received as function parameter) points to one of the configuration variants E2EXf\_ConfigStruct\_<v>.If this is the case, then E2EXf\_Init() shall select the passed configuration variant, and it shall set the module initialization state to TRUE

<span id="page-20-4"></span>**[SWS\_E2EXf\_00021]** dThe E2EXf\_Init() function shall initialize the following external state data resources managed by E2E transformer (see SWS\_E2EXf\_00125) as fol-

• Initialization of state data resources of type E2E\_PXXProtectStateType by calling

• Initialization of state data resources of type E2E\_PXXCheckStateType by calling

• Initialization of state data resources of type E2E\_SMCheckStateType by calling

21 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

lows:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-20-0"></span>**7.5.2 Static Initialization of state**

<span id="page-21-6"></span>**[SWS\_E2EXf\_00158]** dThe E2EXf\_Init() function shall initialize the internal state data resources of E2E functions forward, protect check and state machine of E2E trans-

<span id="page-21-7"></span>**[SWS\_E2EXf\_00159]** dIn case of post-build configuration, E2EXf\_Init() function shall

<span id="page-21-3"></span>**[SWS\_E2EXf\_00130]** dThe E2E transformer shall maintain a boolean information (Initialization state) that is only set to TRUE, if the module has been successfully initialized

<span id="page-21-4"></span>**[SWS\_E2EXf\_00132]** dIn case of deinitialization (invocation of E2EXf\_DeInit()), the

<span id="page-21-5"></span>**[SWS\_E2EXf\_00133]** dIf the E2E transformer has not been correctly initialized (which means that E2EXf\_Init() was not successfully called before), then all generated E2E transformer APIs shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_-](#page-11-1)*

E2E transformer functions work using in-place processing or out-of-place processing.

In-place processing means that one buffer is used by a transformer both as input and as output. In-place processing has a performance advantage (less copying, less

Out-of-place processing means that separate buffer, one input buffer and a separate

E2E transformer invokes E2E Library protect() function via API E2EXf\_<transformerId>(protect-function). This way configuration data and data

Depending on the type of communication, the flow of E2EXf\_<transformerId>() varies.

A general overview of this function is provided in [7.7.2.1.](#page-22-0) Details on specific parts are provided in [7.7.2.2](#page-23-0) to [7.7.2.10.](#page-34-0) Communication type specific parts are coloured as

22 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

initialize the E2E transformer for a driving cycle.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

module initialization state shall be set to FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-21-1"></span>**7.7.1 In-place processing and out-of-place processing**

This is configured by binary setting BufferProperties.inPlace.

to be E2E protected are provided to E2E Library functions.

via a call to E2EXf\_Init(). Otherwise, it is set to FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

former.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-21-0"></span>**7.7 Normal operation**

*[08538\)](#page-11-1)*

buffers).

output buffer, are used.

described in Table [7.1.](#page-13-0)

<span id="page-21-2"></span>**7.7.2 Transformer and E2E protection**

<span id="page-22-0"></span>**7.7.2.1 E2EXf\_<transformerId>(protect-function)**

formerId>).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• E2EXf\_input\_checks

Details on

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

<span id="page-22-1"></span>**[SWS\_E2EXf\_00020]** dThe function E2EXf\_<transformerId> shall be generated for each sent E2E-protected data element and each protected C/S operation (<trans-

The following figure provides an activity diagram of the functionality provided by the

23 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

E2EXf\_<transformerId> ([extractProtocolHeaderFields], [csTransactionHandle], buffer, bufferLength, [inputBuffer], inputBufferLength, [ForwardStatus])

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

checksOk =E2EXf\_input\_checks

return ret

<span id="page-23-0"></span>**7.7.2.2 E2EXf\_input\_checks**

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

24 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

\*bufferLength = inputBufferLength + BufferProperties.headerLength/8u

[TRUE]

E2EXf\_handling\_P01\_P02

WriteVariable

WriteVariable

checksOk == TRUE

[FALSE]

(inputBuffer == NULL) ||

InPlace == TRUE

bufferLength == NULL

(inputBuffer != NULL && inputBufferLength < EndToEndTransformationDescription .upperHeaderBitsToShift/8u)

[TRUE]

[TRUE]

ok = E2EXf\_input \_checks\_PXXm

 

[FALSE]

[FALSE]

 

 

[FALSE]

ok == TRUE

-- 

[FALSE]

-- 

-- 

[TRUE]

return FALSE return TRUE return FALSE

**Figure 7.3: E2EXf\_input\_checks()**

<span id="page-24-0"></span>**[SWS\_E2EXf\_00102]** dIn-place E2EXf\_<transformerId> shall perform the following

(buffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

<span id="page-24-1"></span>**[SWS\_E2EXf\_00106]** dOut-of-place E2EXf\_<transformerId> shall perform the follow-

25 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[TRUE]

(buffer == NULL) ||

 

bufferLength == NULL

 

[TRUE]

two precondition checks, without continuing further processing:

ing three precondition checks, without continuing further processing:

[FALSE]

(buffer != NULL && inputBufferLength < EndToEndTransformationDescription .upperHeaderBitsToShift/8u)

[TRUE]

-- 

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

-- 

1. (buffer == NULL)

2. bufferLength == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tion.upperHeaderBitsToShift/8u)

||

buffer == NULL

[FALSE]

[FALSE]

[TRUE]

(inputBuffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

For method specific E2E profiles additional checks as shown in the following figure are

<span id="page-25-0"></span>**[SWS\_E2EXf\_00180]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> shall perform the following additional pre-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

Profile == PXXm

[TRUE]

**Figure 7.4: E2EXf\_input\_checks\_PXXm()**

Note that the function E2EXf\_<transformerId>can be realized by a plain function or a macro (implementation-specific). The functions E2EXf\_<transformerId> may call some

26 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[TRUE]

return [FALSE] extractPrtocolHeaderFields == NULL

[FALSE]

csTransactionHandle == NULL

return [TRUE]

[FALSE]

[FALSE]

[TRUE]

1. (inputBuffer == NULL)

2. bufferLength == NULL

3. buffer == NULL

tion.upperHeaderBitsToShift/8u)

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

condition checks, without continuing further processing:

1. extractProtocolHeaderFields == NULL

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

2. csTransactionHandle == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

internal common functions.

||

to be applied.

E2E transformer implements a specific handling of legacy profiles P01 and P02, as Library functions of these profiles were developed before the transformer approach was introduced into AUTOSAR and therefore provide different APIs. The handling of

> \*bufferLength != config->DataLength/8

-- 

> return E\_SAFETY\_HARD\_RUNTIMEERROR

**Figure 7.5: E2EXf\_handling\_P01\_P02**

<span id="page-26-3"></span>**[SWS\_E2EXf\_00139]** dFor PXX = 01 or 02, the function E2EXf\_<transformerId>() shall

If (\*bufferLength != config->DataLength/8), then the function shall return E\_SAFETY\_ HARD\_RUNTIMEERROR, i.e. without calling an E2E Library function.c*[\(RS\\_E2E\\_-](#page-11-1)*

<span id="page-26-4"></span>**[SWS\_E2EXf\_00155]**{DRAFT} dIf (((PXX = 01 &&dataIDMode != nibble) || (PXX == 02) || (PXX = 11 &&dataIDMode != nibble) || (PXX == 22)) && BufferProperties.header Length == 16 [bits]), the function E2EXf\_<transformerId>() shall, before calling E2E\_ PXXProtect() or E2E\_PXXForward(), set 0xF in buffer at the bit offset (EndToEndTransformationDescription.crcOffset+12 for profiles P01 and P11 and EndToEndTransforma-

E2E transformer can be configured for the usage of in-place or out-of-place buffer. Both kinds of buffer handling and their implication for header handling are described in

<span id="page-26-2"></span>**[SWS\_E2EXf\_00108]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift > 0), in-place E2EXf\_<transformerId> shall copy the amount upper HeaderBits ToShiftbits, in parameter buffer, with starting offset of BufferProperties.headerLength, in direction left by "distance" of BufferProperties.headerLength.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

27 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

perform a check of the \*bufferLength (after the computation of \*bufferLength):

tionDescription.offset+12 for profiles P02 and P22).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-26-1"></span>**7.7.2.4 E2EXf Handling buffer and header**

[TRUE]

[TRUE]

[FALSE]

 

<span id="page-26-0"></span>**7.7.2.3 E2EXf\_handling\_P01\_P02**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

*[08538\)](#page-11-1)*

the following.

P01 and P02 is shown in the following figure.

**Communication Types**

AUTOSAR CP R23-11

Profile == P01 || Profiel == P02

continue transformation

[FALSE]

<span id="page-27-2"></span>**Figure 7.6: Buffer Handling of E2E\_Transformer\_<transformerID>**

[Figure](#page-27-2) [7.6](#page-27-2) illustrates the buffer handling done by API function E2EXf\_<transformer

<span id="page-27-0"></span>**[SWS\_E2EXf\_00109]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift > 0), out-of-place E2EXf\_<transformerId> shall copy the first upper HeaderBits ToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer (i.e. starting with offset upperHeaderBitsToShift) to parameter buffer starting with the destination offset of (upperHeaderBitsToShift+ BufferProperties.headerLength).c*[\(RS\\_-](#page-11-1)*

<span id="page-27-1"></span>**[SWS\_E2EXf\_00115]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift == 0), out-of-place E2EXf\_<transformerId> shall copy inputBuffer to buffer starting with the destination offset of BufferProperties.headerLength.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

28 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Id>for In-Place.

*[E2E\\_08538\)](#page-11-1)*

<span id="page-28-2"></span>**Figure 7.7: Header Shift Out of Place**

[Figure](#page-28-2) [7.7](#page-28-2) illustrates the buffer handling done by API function E2EXf\_<transformer

<span id="page-28-1"></span>**[SWS\_E2EXf\_00111]** dE2EXf\_<transformerId> shall set \*bufferLength = inputBuffer

The specific protection describes different activities depending on different communi-

29 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Length + BufferProperties.headerLength/8.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-28-0"></span>**7.7.2.5 E2EXf\_handling\_specific\_protection**

cation types (see introduction of [chapter](#page-12-0) [7\)](#page-12-0).

Id>for Out-of-place.

PortInterface == SenderReceiverInterface

[FALSE]

prot\_ret = E2E\_PXXForward() (::)

[TRUE]

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

-- 

DataTransformationStatusForwarding ==

[TRUE]

prot\_ret = E2E\_PXXProtect() (::)

 

<span id="page-29-0"></span>**7.7.2.6 E2EXf\_store\_request\_counter**

shown in the following figure.

-- 

 

return ret

transformerStatusForwarding PortPrototype == PPortPrototype

[FALSE]

**Figure 7.8: E2EXf\_Communication\_Type\_Specific\_Protection**

The message counter of a response message shall be the same as the counter of the corresponding request message. Therefore, the requestCounter is stored and used as an input to the check function. The request counter is stored profile depended as

30 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

prot\_ret = E2EXf\_handling\_PXXm\_server

[TRUE]

[FALSE]

E2EXf\_set\_response\_counter

[TRUE]

prot\_ret = E2E\_PXXProtect() (::)

prot\_ret == E2E\_E\_OK

AUTOSAR CP R23-11

prot\_ret = E2EXf\_handling\_PXXm\_client

[FALSE]

prot\_ret = E2E\_PXXProtect() (::)

[TRUE]

[FALSE]

E2EXf\_store\_request\_counter

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

-- 

 

requestCounter = state- >Counter

WriteVariable

response.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

match, an error occurred at the server.

<span id="page-30-0"></span>**7.7.2.7 E2EXf\_handling\_PXXm (client)**

*[08538\)](#page-11-1)*

Profile == 2 || Profile == 22

> --

requestCounter = state->Counter -1

**Communication Types** [TRUE] [FALSE]

WriteVariable

**Figure 7.9: E2EXf\_store\_request\_counter**

<span id="page-30-1"></span>**[SWS\_E2EXf\_00170]** dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P02 or P22, state->Counter shall be stored to as requestCounter to be accessed by the E2EXf\_Inv\_<transformerId> for checking the

<span id="page-30-2"></span>**[SWS\_E2EXf\_00171]** dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m, P44m state->Counter -1 shall be stored as requestCounter to be accessed by the E2EXf\_Inv\_<transformerId> for checking the response.c*[\(RS\\_E2E\\_-](#page-11-1)*

The Check function needs to access the counter value of the request in order to compare it to the counter value of the response from the server. If the counters do not

E2E transformer implements a specific handling of method profiles PXXm, as library functions require additional parameters and therefore provide different APIs. The pro-

31 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

tection of PXXm profiles on client side is shown in the following figure.

Profile == PXXm

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult)(::)

[TRUE]

sourceID = config->sourceID

[TRUE]

return E2E\_E\_OK

WriteVariable

[FALSE]

**Figure 7.10: E2EXf\_handling\_PXXm - client**

<span id="page-31-1"></span>**[SWS\_E2EXf\_00181]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as parameters.c*[\(RS\\_E2E\\_-](#page-11-1)*

<span id="page-31-2"></span>**[SWS\_E2EXf\_00182]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named messageType, and the address of a local variable named messageResult as

<span id="page-31-3"></span>**[SWS\_E2EXf\_00183]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEER-

<span id="page-31-4"></span>**[SWS\_E2EXf\_00184]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see SWS\_E2EXf\_00126).c*[\(RS\\_-](#page-11-1)*

E2E transformer implements a specific handling of method profiles PXXm, as Library functions require additional parameters and therefore provide different APIs. The pro-

32 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

tection of PXXm profiles on server side is shown in the following figure.

return E2E\_E\_NOT\_OK

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

*[08538\)](#page-11-1)*

parameters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-31-0"></span>**7.7.2.8 E2EXf\_handling\_PXXm (server)**

ROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[E2E\\_08538\)](#page-11-1)*

**Communication Types**

ok = E\_OK

[FALSE]

Profile == PXXm

WriteVariable

WriteVariable

**Figure 7.11: E2EXf\_handling\_PXXm - server**

<span id="page-32-0"></span>**[SWS\_E2EXf\_00185]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as parameters.c*[\(RS\\_E2E\\_-](#page-11-1)*

<span id="page-32-1"></span>**[SWS\_E2EXf\_00186]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

<span id="page-32-2"></span>**[SWS\_E2EXf\_00187]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEER-

<span id="page-32-3"></span>**[SWS\_E2EXf\_00188]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable sourceID to the value of the e2eSourceId element of the csTransactionHandle.c

<span id="page-32-4"></span>**[SWS\_E2EXf\_00189]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local vari-

33 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

return E2E\_E\_NOT\_OK

*[08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

ROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult)(:: )

[TRUE]

sourceID = csTransactionHandle- >e2eSourceId

[TRUE]

requestCounter = csTransactionHandle->e2eCounter

> return E2E\_E\_OK

ok = E\_OK

[FALSE]

-- 

state->Counter = receivedRequestCounter

 

 

WriteVariable

-- 

-- 

 

able named requestCounter to the value of the e2eCounter element of the csTransac-

The message counter of a response message shall be the same as the counter of the corresponding request message. Therefore, the stored receivedRequestCounter is used as an input to the protect function. The response counter is set profile depended as shown in the following figure. In case of profile 02 or 22 the receivedRequestCounter needs to be decremented since protect() and forward() functions of these profiles in-

> fetch receivedRequestCounter

> > -

**Figure 7.12: E2EXf\_set\_response\_counter**

<span id="page-33-1"></span>**[SWS\_E2EXf\_00165]** dIf E2E-Transformer is used for a response in a Client-Server Communication and Profile is P02 or P22 the sequence counter used for protecting

Note: Using receivedRequestCounter-1 for Profiles P02 and P22 is motivated by the fact that the Protect() and Forward() functions of this profile increment the counter prior

<span id="page-33-2"></span>**[SWS\_E2EXf\_00166]** dIf E2E-Transformer is used in a Client-Server Communication and Profile is P01, P04, P04m, P05, P06, P07, P07m, P08, P08m, P11, P44 or P44m the sequence counter for protecting the response shall be set to requestCounter.c

Implementation Hint for profiles different from P04m, P07m, P08m and P44m Serverside: Access E2E\_PXXCheckStateType\* State, of the corresponding E2EXf\_Inv inside the E2EXf call to get the last requestCounter for this Client-Server-Communication, this

34 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[TRUE] [FALSE]

 

Profile == 02 || Profile == 22

tionHandle.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

**Communication Types**

<span id="page-33-0"></span>**7.7.2.9 E2EXf\_set\_response\_counter**

crement the counter prior to adding it to the message.

state->Counter = receivedRequestCounter-1

WriteVariable -

the response shall be set to requestCounter -1.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

to adding it to the message/including it in the CRC calculation.

only works under the assumption connected Request-Response of a Client-Server-Call

Implementation Hint Client-side: The protect functions counter can be read out by the E2EXf\_Inv by accessing the E2E\_PXXProtectStateType\* State of the E2EXf. This only works if the Client sends a Client/Server request and waits for the response of the server. If not, some counter buffer would be required. In case of Profile P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m or P44m : the counter of the protect

E2E transformer implements a specific handling for signal to service translation or vise versa. The forwarding() function replaces the protect() function to forward the result of

<span id="page-34-1"></span>**[SWS\_E2EXf\_00107]**{DRAFT} dIf DataTransformationStatusForwarding is set to no TransformerStatusForwarding and PXX is P01 ,P02 ,P04 ,P05 ,P06 ,P07 ,P08 ,P11 ,P22 or P44, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function the appropriate Config and State structures (see [SWS\_ E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P08 ,P11 ,P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109,

<span id="page-34-3"></span>**[SWS\_E2EXf\_00190]** dIf DataTransformationStatusForwarding is set to noTransformerStatusForwarding and PXX = P04m, P07m, P08m or P44m the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function:

are handled synchronously.

state-1 contains the sent counter of the message.

an E2E check() in a new E2E protected message.

SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• the appropriate Config structure (see [SWS\_E2EXf\_00125]),

• the appropriate State structure (see [SWS\_E2EXf\_00126]),

• the local variables sourceID, messageType, and messageResult

• buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

• bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift

Hereby buffer and bufferLength were updated according to the above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_PXXPro-

<span id="page-34-2"></span>**[SWS\_E2EXf\_00168]**{DRAFT} dIf DataTransformationStatusForwarding is set to transformerStatusForwarding and PXX is P01, P02, P04, P05, P06, P07, P08, P11, P22 or P44 the function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(),

35 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-34-0"></span>**7.7.2.10 E2EXf Data Transformation**

E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tect().

passing to that function the appropriate Config and State structures (see [SWS\_ E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P08, P11, P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109,

In addition, the E2E status shall be passed on to the E2E\_PXXForward() function based on the parameter forwardedCode provided by the RTE. This parameter is associated with the optional IN parameter forwardedCode from Rte\_Write (SWS\_Rte\_01071), Rte\_Send (SWS\_Rte\_01072), Rte\_IWrite (SWS\_Rte\_03744) and Rte\_IWriteRef (SWS\_Rte\_05509). The forwardedCode must be mapped to the match-

The parameter DataTransformationStatusForwarding is set as defined in the Software

<span id="page-35-2"></span>**[SWS\_E2EXf\_00191]** dIf DataTransformationStatusForwarding is set to transformer StatusForwarding and PXX = P04m, P07m, P08m or P44m: The function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(), passing to that function:

• the appropriate Config structure (see [SWS\_E2EXf\_00125]),

• the appropriate State structure (see [SWS\_E2EXf\_00126]),

• the local variables sourceID, messageType, and messageResult

• buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

• bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift

Hereby buffer and bufferLength were updated according to the above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_PXXFor-

<span id="page-35-1"></span>**[SWS\_E2EXf\_00018]**{DRAFT} dIn case E2E\_PXXProtect() or E2E\_PXXForward() returns E2E\_E\_OK, then E2EXf\_<transformerId> shall return E\_OK, otherwise E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_-](#page-11-1)*

The function E2EXf\_MapCodeToStatus() maps the forwardedCode of type Std\_TransformerForwardCode from Rte\_Write ([SWS\_Rte\_01071], Rte\_Send ([SWS\_Rte\_01072]), Rte\_IWrite ([SWS\_Rte\_03744]) and Rte\_IWriteRef ([SWS\_-

36 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.

ing E2E status (see [\[SWS\\_E2EXf\\_00208\]](#page-36-3)).

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Component Template [11].

E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-35-0"></span>**7.7.2.11 E2EXf\_MapCodeToStatus**

ward().

*[E2E\\_08538\)](#page-11-1)*

Rte\_05509]) to a generic check status of type E2E\_PCheckStatusType, which can be

**forwardedCode CheckStatus** E\_OK E2E\_P\_OK E\_SAFETY\_INVALID\_REP E2E\_P\_REPEATED E\_SAFETY\_INVALID\_SEQ E2E\_P\_WRONGSEQUENCE E\_SAFETY\_INVALID\_CRC E2E\_P\_ERROR

Check Status Mapping of forwardedCode

E2E transformer invokes E2E Library check() function via API E2EXf\_<transformerId>(check-function). This way configuration data and data to be E2E protected are provided to E2E Library function's. Depending on the type of communication present, the flow of E2EXf\_<transformerId>() varies. A general overview of this function is provided in [7.7.3.1.](#page-36-1) Details on specific parts are provided in [7.7.3.2](#page-38-0) to [7.7.3.9](#page-50-0) Communication type specifc parts are coloured as described in

<span id="page-36-2"></span>**[SWS\_E2EXf\_00025]** dThe function E2EXf\_Inv\_<transformerId> shall be generated for each received E2E-protected data element and each protected C/S operation (<transformerId>).c*[\(RS\\_E2E\\_08538\)](#page-11-1)* The following figure provides an activity diagram

37 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

of the functionality provided by the API function E2EXf\_Inv\_<transformerId>.

• E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter

used by E2E\_PXXForward() function.

<span id="page-36-0"></span>**7.7.3 Transformer and E2E check**

• E2EXf\_Inv\_input\_checks

• E2EXf\_Inv\_handling\_P01\_P02

• E2EXf\_Inv\_handling communication type

• E2EXf\_Inv\_handling\_PXXm (client)

• E2EXf\_Inv\_handling\_PXXm (server)

• E2EXf\_Inv\_set\_check\_counter

• E2EXf\_Inv\_store\_request\_counter

<span id="page-36-1"></span>**7.7.3.1 E2EXf\_Inv\_<transformerId>(check-function)**

<span id="page-36-3"></span>**[SWS\_E2EXf\_00208]** d

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

[Figure](#page-13-0) [7.1.](#page-13-0)

Details on

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

E2EXf\_Inv\_<transformerId> ([extractProtocolHeaderFields], [csTransactionHandle], buffer, bufferLength, [inputBuffer],

[FALSE]

ret = E\_E2E\_HARD\_SAFETY\_ERR

-- 

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

WriteVariable

WriteVariable

[TRUE]

ret = 0x60 | (checkStatus & 0x0F)

WriteVariable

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

[TRUE] [FALSE]

return ret

**Figure 7.13: E2EXf\_Inv\_<transformerId>function overview**

38 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Copy buffer / Header according to upperHeaderBitsToShift and headerLength

\*bufferLength = inputBufferLength - BufferProperties.headerLength/8u

[FALSE]

WriteVariable

PortInterface == ClientServerInterface && PortPrototype == PPortPrototype && ret == E\_SAFETY\_\*\_ERR

ret = E2E\_SMCheck (SMCheckConfig, SMCheckState, checkStatus) (::)

if disableEndToEndStatemachine == TRUE

-- 

--

 

ret = E2E\_E\_OK WriteVariable

> --

-- 

-- 

• E2EXf\_Inv\_handle\_Statemachine

are provided in the following subchapters.

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

> checksOk = E2EXf\_Inv\_input\_checks

> > [TRUE]

WriteVariable

(inputBuffer == NULL && inputBufferLength != 0) || (inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

> --

-- 

-- 

buffer == NULL

return TRUE

[TRUE]

ok = E2EXf\_Inv \_input\_checks \_PXXm

ok

**Figure 7.14: E2EXf\_Inv\_input\_checks**

<span id="page-38-1"></span>**[SWS\_E2EXf\_00105]** dIn-place E2EXf\_Inv\_<transformerId> shall perform the follow-

(buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + End

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

39 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

return FALSE

[FALSE]

retrun FALSE

ing two precondition checks, without continuing further processing:

ToEndTransformationDescription.upperHeaderBitsToShift/8u)

1. (buffer == NULL && inputBufferLength != 0)

||

2. bufferLength == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

bufferLength == NULL

[TRUE] [TRUE]

[FALSE]

[FALSE]

[FALSE]

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

[TRUE]

 

 

[TRUE]

 

<span id="page-38-0"></span>**7.7.3.2 E2EXf\_Inv\_input\_checks**

**Communication Types**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

> bufferLength == NULL

> >

 

[TRUE]

InPlace == TRUE

[TRUE]

[FALSE]

[FALSE]

[FALSE]

(buffer == NULL && inputBufferLength != 0) || (buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

-- 

-- 

<span id="page-39-0"></span>**[SWS\_E2EXf\_00103]** dOut-of-place E2EXf\_Inv\_<transformerId> shall perform the fol-

(inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

<span id="page-39-1"></span>**[SWS\_E2EXf\_00192]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> shall perform the following additional

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

Profile == PXXm

[TRUE]

[TRUE]

**Figure 7.15: E2EXf\_Inv\_input\_checks\_PXXm**

Depending on the configuration of the E2EXf regarding buffer operations (in-place and out-of-place), a valid pointer to the output buffer with length parameter too small, may

40 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

return FALSE extractProtocolHeaderFields == NULL

[FALSE]

csTransactionHandle == NULL

return TRUE

[FALSE]

[TRUE]

[FALSE]

lowing three precondition checks, without continuing further processing:

+ EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

1. (inputBuffer == NULL && inputBufferLength != 0)

precondition checks, without continuing further processing:

||

2. If (bufferLength == NULL)

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

1. extractProtocolHeaderFields == NULL

2. csTransactionHandle == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

3. If (buffer == NULL).

leaving buffer with invalid data according to configuration. Hard runtime error must be returned.

data length checks on their own, and are expected to be used with ComXf with fixed length messages (so this scenario is not expected to happen during normal operation).

Depending on the internal state of the E2E state machine, one of the checks

returns an E2E-error.

E\_SAFETY\_HARD\_RUNTIMEERROR cannot perform header copy operation,

E\_SAFETY\_HARD\_RUNTIMEERROR E2E profile 1 and 2 are not performing

result in a soft or hard error, depending on E2EXf configuration and actual given length.

In this case the following values shall be returned:

an inline function or a macro (implementation-specific).

1. if(inputBuffer == NULL and inputBufferLength == 0), then

2. else if (inputBufferLength == config->DataLength/8), then

3. else return E\_SAFETY\_HARD\_RUNTIMEERROR.

function E2EXf\_Inv\_<transformerId> shall

Valid pointer to the output buffer, but the length of the buffer is too small to perform the buffer operations.

E2E profiles 1 or 2: Valid pointer to the output buffer and sufficient length for buffer operation, but the size of the buffer doesn't match the configured

All E2E profiles except 1 or 2: Valid pointer to the output buffer and sufficient size for buffer operation, but the length is smaller then E2E profile

FALSE.

TRUE.

inputBuffer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• Config,

• State,

• Data

function:

data length.

configuration.

**Condition Return Value Description**

E\_SAFETY\_VALID\_ERR, E\_SAFETY\_NODATA\_ERR, E\_SAFETY\_INIT\_ERR, E\_SAFETY\_INVALID\_ERR

Note that the function E2EXf\_Inv\_<transformerId> may be realized by a plain function,

<span id="page-40-1"></span>**[SWS\_E2EXf\_00140]** dFor PXX = 01 or 02 (i.e. for profile 1 and 2), the out-of-place

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-16-4)) associated with <transformerId> shall be set to

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [\[SWS\\_E2EXf\\_00125\]](#page-16-4)) associated with <transformerId> shall be set to

<span id="page-40-0"></span>**[SWS\_E2EXf\_00123]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the out-of-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

Concerning pointer to Data: if(inputBuffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

41 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-41-2"></span>**[SWS\_E2EXf\_00141]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-16-4)) associated with <transformerId> shall be set to

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [\[SWS\\_E2EXf\\_00125\]](#page-16-4)) associated with <transformerId> shall be set to

> --

**Figure 7.16: E2EXf\_Inv\_handling\_P01\_P02**

<span id="page-41-1"></span>**[SWS\_E2EXf\_00124]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

Concerning pointer to Data: if(buffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass buffer.c

42 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

(Profile == 01 || Profile == 02) && buffer == NULL && inputBufferLength == 0

create 1 Byte variable and use pointer to overwrite buffer

[FALSE]

[TRUE]

 

function E2EXf\_Inv\_<transformerId> shall

<span id="page-41-0"></span>**7.7.3.3 E2EXf\_Inv\_handling\_P01\_P02**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

FALSE.

TRUE.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

function:

• Config,

• State,

• Data

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

1. If(buffer == NULL and inputBufferLength == 0), then

2. Else if (inputBufferLength == config->DataLength/8), then

3. Else return E\_SAFETY\_HARD\_RUNTIMEERROR.

 

(Profile == 01 || Profile == 02) && profileBehavior== PRE\_R4\_2

> --

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

WriteVariable

**Figure 7.17: E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMxDeltaCounter**

<span id="page-42-2"></span>**[SWS\_E2EXf\_00142]** dIf configuration parameter profileBehavior is PRE\_R4\_2, then for PXX = 01 or 02, E2EXf\_Inv\_<transformerId> () shall set the variable MaxDelta Counter of the state object to the value of variable MaxDeltaCounterInit of the corre-

[\[SWS\\_E2EXf\\_00123\]](#page-40-0) and [\[SWS\\_E2EXf\\_00124\]](#page-41-1) either pass the pointer to valid buffer containing the E2E-protected data (in case data is available / is received) or otherwise provide a pointer to a dummy local variable, which is anyway not used by the E2E checks (NewDataAvailable is set to FALSE at the same time). Additionally, the length of the Buffer is checked, which is not done by profiles 1 and 2. It is necessary because the profiles P1 and P2 behave different from the newer profiles 4, 5, 6, 7, 11 and 22. Profile 1 and 2 do not accept a NULL pointer, and they provide a sophisticated dynamic Max DeltaCounter and re-synchronization mechanism different to the less complex checks

However, changes in the legacy profiles 1 and 2 are not done to keep full backwardcompatibility with existing implementations. Therefore, the new configuration parameter profileBehavior configures the E2EXf to reset the MaxDeltaCounter after each call of E2E\_PXXCheck(), and the provided recommended configuration values for MaxNo NewOrRepeatedData and SyncCounterInit together with the different behavior of the mapping function E2E\_PXXMapStatusToSM enforce a common behavior of all profiles

<span id="page-42-1"></span>**[SWS\_E2EXf\_00104]** dFor PXX = 04, 05, 06, 07, 11, 22: the function E2EXf\_

43 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

<span id="page-42-0"></span>**7.7.3.4 E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

sponding configuration object.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

provided in the newer profiles.

• config,

• state,

when combined with the E2E state machine.

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

[FALSE]

ret == E2E\_E\_OK

[FALSE]

E\_SAFETY\_HARD\_RUNTIMEERROR E2EXf\_Inv\_set\_check\_counter

handling\_PXXm\_client

checkret = E2EXf\_Inv\_PXXCheck\_client

[TRUE]

**Communication Types**

ret =

• data length: inputBufferLength

<span id="page-43-0"></span>**7.7.3.5 E2EXf\_Inv\_handling\_main\_check**

 

 

ret == E2E\_E\_OK

[TRUE] [FALSE]

return ret

**Figure 7.18: E2EXf\_Inv\_handling\_main\_check**

44 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

types (see introduction of [chapter](#page-12-0) [7\)](#page-12-0).

*[E2E\\_08538\)](#page-11-1)*

checkret = E2E\_PXXCheck()(::)

-

-

&' \$-

-- 

-- 

 

 -!"

# \$%! #

pointer to data:inputBuffer (out-of-place version) or buffer (in-place version).c*[\(RS\\_-](#page-11-1)*

The specific check describes different activities depending on different communication

\_PXXm\_server\_pre\_check checkret = E2EXf\_Inv\_

PortInterface == SenderReceiverInterface

checkret = E2EXf\_Inv\_handling

checkret = E2EXf\_Inv\_PXXCheck\_server

[TRUE]

E2EXf\_Inv\_store\_request\_counter

E2EXf\_Inv\_handling \_PXXm\_server\_post\_check

PortPrototype == PPortPrototype

[TRUE]

[FALSE]

return E2E\_E\_OK

<span id="page-44-0"></span>**7.7.3.6 E2EXf\_Inv\_handling\_PXXm**

Result as parameters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

return E\_SAFETY\_HARD\_RUNTIMEERROR

[FALSE]

E2EXf\_00126).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

eters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-44-1"></span>**[SWS\_E2EXf\_00193]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeader Fields() function passing the buffer, the bufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

<span id="page-44-2"></span>**[SWS\_E2EXf\_00194]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeader Fields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named messageType, and the address of a local variable named message

<span id="page-44-3"></span>**[SWS\_E2EXf\_00196]** dFor profiles P04m, P07m, P08m and P44m both the inplace and the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see SWS\_

Profile == PXXm

WriteVariable

**Figure 7.19: E2EXf\_Inv\_handling\_PXXm - client**

<span id="page-44-4"></span>**[SWS\_E2EXf\_00197]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeader Fields() function passing the buffer, the bufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

<span id="page-44-5"></span>**[SWS\_E2EXf\_00198]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeader Fields() function passing the inputBuffer, the inputBufferLength, the address of local messageType variable, and the address of a local messageResult variable as param-

45 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

sourceID = config->sourceID

[TRUE]

ok = E\_OK

[FALSE]

<span id="page-45-0"></span>**[SWS\_E2EXf\_00199]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_Inv\_<transformerId> shall return E\_SAFETY\_HARD\_RUN-

Profile == PXXm

return E2E\_E\_NOT\_OK [FALSE]

**Figure 7.20: E2EXf\_Inv\_handling\_PXXm - server (pre\_check)**

<span id="page-45-1"></span>**[SWS\_E2EXf\_00200]** dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_ Inv\_<transformerId> on the client-side shall invoke E2E\_PXXSourceCheck(), passing

• the local variables messageType, messageResult, and the local variable source

• data length: inputBufferLength - EndToEndTransformationDescription.upper

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

46 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

return E2E\_E\_OK

[TRUE]

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

ok = E\_OK

[FALSE]

TIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

to that function:

• config,

• state,

ID

HeaderBitsToShift

(out-of-place version) or

place version).

• pointer to data:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

checkret = E2E\_PXXCheck() (::)

[FALSE]

Profile == PXXm

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

that function:

• config,

• state,

variable sourceID

HeaderBitsToShift

(out-of-place version) or

place version).

• pointer to data:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

PXXSource/SinkCheck().

**Communication Types**

checkret = E2E\_PXXSourceCheck() (::)

[TRUE]

return checkret

**Figure 7.21: E2EXf\_Inv\_handling\_PXXCheck - client(check)**

<span id="page-46-0"></span>**[SWS\_E2EXf\_00201]** dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_ Inv\_<transformerId> on the server-side shall invoke E2E\_PXXSinkCheck(), passing to

• the local variables messageType, messageResult, and the address of the local

• data length: inputBufferLength - EndToEndTransformationDescription.upper

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

Note: Modifying the start and the length of the inputBuffer/buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_

47 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

checkret = E2E\_PXXCheck() (::)

Profile == PXXm

**Figure 7.22: E2EXf\_Inv\_handling\_PXXCheck - server**

<span id="page-47-0"></span>**[SWS\_E2EXf\_00202]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2e SourceId element of the csTransactionHandle to the value of the local variable source

<span id="page-47-1"></span>**[SWS\_E2EXf\_00203]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2e Counter element of the csTransactionHandle to the value of the local variable received

Profile == PXXm

WriteVariable

WriteVariable

**Figure 7.23: E2EXf\_Inv\_handling\_PXXm - server (post\_check)**

48 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

csTransactionHandle->e2eSourceId = sourceID

[TRUE]

[FALSE]

csTransactionHandle->e2eCounter = receivedRequestCounter

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

ID.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

RequestCounter.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

**Communication Types**

checkret = E2E\_PXXSinkCheck() (::)

[TRUE]

[FALSE]

return checkret

-- 

WriteVariable

<span id="page-48-0"></span>**7.7.3.7 E2EXf\_Inv\_set\_check\_counter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

(RS\_E2E\_08538)

**Communication Types**

Profile == 01 || Profile == 02

> --

**Figure 7.24: E2EXf\_Inv\_set\_check\_counter**

<span id="page-48-1"></span>**[SWS\_E2EXf\_00172]** dIn case of Client/Server Communication on the client side and Profile is P01 or P02, state->LastValidCounter of E2EXf\_Inv\_<transformer\_Id> shall

<span id="page-48-2"></span>**[SWS\_E2EXf\_00173]** dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22 or P44, P04m, P07m, P08m, P44m state->Counter of E2EXf\_Inv\_<transformerId> shall be set to the requestCounter-1.c

49 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

[FALSE] [TRUE]

state->LastValidCounter = requestCounter-1

WriteVariable

be set to the requestCounter-1.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

AUTOSAR CP R23-11

 

state->Counter = requestCounter -1

receivedRequestCounter = state->Counter

WriteVariable

<span id="page-49-0"></span>**7.7.3.8 E2EXf\_Inv\_store\_request\_counter**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

**Communication Types**

-- 

-- 

**Figure 7.25: E2EXf\_Inv\_store\_request\_counter**

<span id="page-49-1"></span>**[SWS\_E2EXf\_00206]** dIn case of Client/Server Communication on the client side and Profile is P01 or P02, the receivedRequestCounter shall be set to state-

<span id="page-49-2"></span>**[SWS\_E2EXf\_00207]** dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22, P44, P04m, P07m, P08m or P44m the receivedRequestCounter shall be set to state->Counter of

This is the counter part for requirements SWS\_E2EXf\_00165 and SWS\_

50 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

receivedRequestCounter = state->LastValidCounter

>LastValidCounter of E2EXf\_Inv\_<transformerId>.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

E2EXf\_Inv\_<transformerId>.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

E2EXf\_00166.

WriteVariable

 

[TRUE] [FALSE]

Profile == 01 || Profile == 02

-- 

> --

checkStatus = E2E\_P\_ERROR

WriteVariable

[TRUE]

checkStatus = E2E\_PXXMapStatusToSM (checkret, Status) (::)

[FALSE]

return ret

**Figure 7.26: E2EXf\_Inv\_handle\_Statemachine**

<span id="page-50-2"></span>**[SWS\_E2EXf\_00029]** dThe function E2EXf\_Inv\_<transformerId> shall invoke E2E\_ PXXMapStatusToSM(), passing to that function the return value of E2E\_PXXCheck and the profile's check Status (variable Status of state object of type E2E\_PXXCheck StateType, see [SWS\_E2EXf\_00125]), to obtain the profile-independent check status. For P1/P2 mapping functions, there is an additional call parameter profileBehavior:

• if configuration parameter profileBehavior is R4\_2, then E2E\_PXXMapStatusTo

• if configuration parameter profileBehavior is PRE\_R4\_2, then E2E\_PXXMapSta-

<span id="page-50-1"></span>**[SWS\_E2EXf\_00028]** dThe function E2EXf\_Inv\_<transformerId> shall invoke the E2E\_SMCheck() function if disableEndToEndStateMachine equals FALSE. It shall pass to E2E\_SMCheck() the configuration object of type E2E\_SMConfigType (see [\[SWS\\_E2EXf\\_00126\]](#page-16-5) and [\[SWS\\_E2EXf\\_00088\]](#page-19-0)) and state object of type E2E\_SM-CheckStateType (see [\[SWS\\_E2EXf\\_00125\]](#page-16-4)) that are associated with <transformerId>, plus the profile-independent check status that was computed by E2E\_PXXMapStatus

• The high nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

51 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

SM() shall be invoked with the call parameter profileBehavior = 1

tusToSM() shall be invoked with call parameter profileBehavior = 0

ToSM() in [\[SWS\\_E2EXf\\_00029\]](#page-50-2).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-50-3"></span>**[SWS\_E2EXf\_00169]** dIf disableEndToEndStateMachine is to TRUE,

PortInterface == ClientServerInterface && PortPrototype == RPortPrototype && checkStatus != E2E\_P\_OK

<span id="page-50-0"></span>**7.7.3.9 E2EXf\_Inv\_handle\_Statemachine**

All types Sender/Receiver Publisher/Subscriber C/S: Server C/S: Client Signal to Service

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

set to 0x6.

StatusType.

**Communication Types**

AUTOSAR CP R23-11

 

<span id="page-51-0"></span>**[SWS\_E2EXf\_00027]** dIf E2E\_SMCheck() returns E2E\_E\_OK and disableEndToEnd

• the high nibble of the return of the function E2EXf\_Inv\_<transformerId>shall be set to the low nibble of the state of the state machine (member SMState of object of type E2E\_SMStateType that is associated with <transformerId>, see [SWS\_

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

If E2E\_SMCheck() does not return E2E\_E\_OK, the return value shall be E\_SAFETY\_

<span id="page-51-1"></span>**[SWS\_E2EXf\_00112]** dIf (buffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), in-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits, in parameter buffer, in direction right by "distance" of

<span id="page-51-2"></span>**[SWS\_E2EXf\_00113]** dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer skipping E2E header (i.e. starting with offset upperHeader BitsToShift+BufferProperties.headerLength) to parameter buffer starting with the des-

<span id="page-51-4"></span>**[SWS\_E2EXf\_00116]** dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy inputBuffer starting with the offset of BufferProperties.headerLength, to buffer.c*[\(RS\\_-](#page-11-1)*

<span id="page-51-3"></span>**[SWS\_E2EXf\_00114]** dIf inputBufferLength == 0, then E2EXf\_Inv\_<transformerId> shall set \*bufferLength = 0, otherwise it shall set \*bufferLength = inputBufferLength

The case where inputBufferLength is > 0 but shorter than header is covered by [SWS\_

<span id="page-51-5"></span>**[SWS\_E2EXf\_00167]** dIn case of Client/Server-Communication on the server side, if the return value ret equals to E\_SAFETY\_\*\_ERR, the value shall be overwritten to E\_

The handling of E\_SAFETY\_\*\_ERR errors as hard errors creates a TransformerHard ErrorEvent. The intended use of this event is to inform the called SWC, that there was a failed Server-Client Call and possible some Error Handling has to be done. An error response can be created by adding a autonomous error reaction to this TransformerHardErrorEvent. The error response is then created by the RTE and the configured transformer chain without invoking the server application. The return value of

52 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

StateMachine is FALSE, then:

E2EXf\_00125]).

SOFT\_RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

BufferProperties.headerLength.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tination offset of (upperHeaderBitsToShift).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

- BufferProperties.headerLength/8.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

E2E\_HARD\_SAFETY\_ERR .c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

StatusType.

*[E2E\\_08538\)](#page-11-1)*

E2EXf\_00105].

the transformer is then used as error code of the response. The client can determine if a E2E error occurred at the transmission of the request, by checking the return value. The chosen return value E\_E2E\_HARD\_SAFETY\_ERR aligns with the SOME/IP error code for a general E2E error, for more information see [\[9,](#page-8-11) SOME/IP Protocol Specifi-

<span id="page-52-7"></span>**[SWS\_E2EXf\_00175]** dIn case of Client/Server Communication on the client side, if the E2E\_PXXCheck function returns a value different from E2E\_P\_OK, the status shall be

<span id="page-52-6"></span>**[SWS\_E2EXf\_00148]** dE2EXf\_DeInit() shall set the module initialization state to

The E2E Transformer shall be able to detect the following development errors

<span id="page-52-3"></span>**[SWS\_E2EXf\_00137] Definiton of development errors in module E2EXf** d

API service called with wrong parameter E2EXF\_E\_PARAM 0x03 API service called with invalid pointer E2EXF\_E\_PARAM\_POINTER 0x04

<span id="page-52-4"></span>**[SWS\_E2EXf\_00144]** dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check if a NULL pointer is passed for the ConfigPtr parameter. In this case the remaining function shall not be executed and the function E2EXf\_Init shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default Error

<span id="page-52-5"></span>**[SWS\_E2EXf\_00145]** dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function E2EXf\_Init detects an error, then it shall skip the initialization of the E2E Trans-

53 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*Type of error Related error code Error value*

E2EXF\_E\_UNINIT 0x01

E2EXF\_E\_INIT\_FAILED 0x02

cation].

Init

selected

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Tracer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

(RS\_E2E\_08538)

<span id="page-52-0"></span>**7.7.4 De-Initialization**

FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-52-1"></span>**7.8 Error classification**

<span id="page-52-2"></span>**7.8.1 Development Errors**

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

set to E2E\_P\_ERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

former, keep the module internal state as uninitialized and it shall report development error code E2EXF\_E\_INIT\_FAILED to the Det\_ReportError service of the Default Error

<span id="page-53-0"></span>**[SWS\_E2EXf\_00146]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the function E2EXf\_DeInit shall check if the E2E transformer is initialized. If not initialized, the function E2EXf\_DeInit shall return without any effect and shall report the error to the Default Error Tracer with the error code E2EXF\_E\_UNINIT.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-53-1"></span>**[SWS\_E2EXf\_00149]** dIf the XfrmDevErrorDetect switch is enabled, the function E2EXf\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In this case of an error the remaining function E2EXf\_GetVersionInfo shall not be executed and the function E2EXf\_GetVersionInfo shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default

<span id="page-53-2"></span>**[SWS\_E2EXf\_00150]** dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, an the error shall be reported to the Default Error Tracer with either value E2EXF\_E\_PARAM (parameter out of range) resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value E\_

<span id="page-53-3"></span>**[SWS\_E2EXf\_00151]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall check if the E2E Transformer is initialized. In case of an error, the error code E2EXF\_E\_UNINIT shall be reported to the Default Error Tracer and the routine shall return the value E\_SAFETY\_

<span id="page-53-4"></span>**[SWS\_E2EXf\_00152]** dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_ E\_PARAM resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c

<span id="page-53-5"></span>**[SWS\_E2EXf\_00153]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall check if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_-](#page-11-1)*

54 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Tracer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Error Tracer and return.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

<span id="page-54-5"></span>**[SWS\_E2EXf\_00122]** dThe runtime errors detected by the E2EXf\_<transformerId> function shall be reported as return value to the caller (i.e. to RTE).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-54-4"></span>**[SWS\_E2EXf\_00009]** dThe runtime errors detected by E2EXf\_Inv\_<transformerId> function and errors in the protected E2E communication shall be reported as return

Note: If there is a hard error in one of the transformers then the transformer chain is to be aborted. The first hard error shall be passed to the server application. If there is at

There are no production errors reported to DEM by E2E Transformer, because the error information is returned synchronously to the caller (RTE), which is then forwarded to

All Extended Production Errors valid for E2E Transformer are specified in [\[2,](#page-8-4) General

Requirement [SWS\_Xfrm\_00071] (XFRM\_E\_MALFORMED\_MESSAGE) is not appli-

55 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

least one soft error then the first soft error shall be passed to the application.

<span id="page-54-0"></span>**7.8.2 Runtime Errors**

<span id="page-54-1"></span>**7.8.3 Transient Faults**

<span id="page-54-2"></span>**7.8.4 Production Errors**

calling software component.

Specification of Transformers].

cable for the E2E-Transformer.

<span id="page-54-3"></span>**7.8.5 Extended Production Errors**

value to the caller (i.e. to RTE).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

There are no Transient Faults reported by E2E Transformer.

<span id="page-55-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

*Module Header File Imported Type*

<span id="page-55-2"></span>**[SWS\_E2EXf\_00047] Definition of imported datatypes of module E2EXf** d

E2E.h E2E\_P01CheckStateType E2E.h E2E\_P01CheckStatusType E2E.h E2E\_P01ConfigType E2E.h E2E\_P01DataIDMode E2E.h E2E\_P01ProtectStateType E2E.h E2E\_P02CheckStateType E2E.h E2E\_P02CheckStatusType E2E.h E2E\_P02ConfigType E2E.h E2E\_P02ProtectStateType E2E.h E2E\_P04CheckStateType E2E.h E2E\_P04CheckStatusType E2E.h E2E\_P04ConfigType E2E.h E2E\_P04ProtectStateType E2E.h E2E\_P04mCheckStateType E2E.h E2E\_P04mCheckStatusType E2E.h E2E\_P04mConfigType E2E.h E2E\_P04mProtectStateType E2E.h E2E\_P05CheckStateType E2E.h E2E\_P05CheckStatusType E2E.h E2E\_P05ConfigType E2E.h E2E\_P05ProtectStateType E2E.h E2E\_P06CheckStateType E2E.h E2E\_P06CheckStatusType E2E.h E2E\_P06ConfigType E2E.h E2E\_P06ProtectStateType E2E.h E2E\_P07CheckStateType E2E.h E2E\_P07CheckStatusType E2E.h E2E\_P07ConfigType E2E.h E2E\_P07ProtectStateType E2E.h E2E\_P07mCheckStateType E2E.h E2E\_P07mCheckStatusType E2E.h E2E\_P07mConfigType E2E.h E2E\_P07mProtectStateType E2E.h E2E\_P08CheckStateType

E2E.h E2E\_P08CheckStatusType 5

56 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-55-1"></span>**8.1 Imported types**

E2E

4

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

Std\_Types.h Std\_TransformerForwardCode (draft)

c*[\(RS\\_E2E\\_08538,](#page-11-1) [RS\\_E2E\\_08528\)](#page-11-2)* Furthermore, [\[2,](#page-8-4) ASWS Transformer] defines

57 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Std

types which shall be imported.

E2E.h E2E\_P08ConfigType E2E.h E2E\_P08ProtectStateType E2E.h E2E\_P08mCheckStateType E2E.h E2E\_P08mCheckStatusType E2E.h E2E\_P08mConfigType E2E.h E2E\_P08mProtectStateType E2E.h E2E\_P11CheckStateType E2E.h E2E\_P11CheckStatusType E2E.h E2E\_P11ConfigType E2E.h E2E\_P11DataIDMode E2E.h E2E\_P11ProtectStateType E2E.h E2E\_P22CheckStateType E2E.h E2E\_P22CheckStatusType E2E.h E2E\_P22ConfigType E2E.h E2E\_P22ProtectStateType E2E.h E2E\_P44CheckStateType E2E.h E2E\_P44CheckStatusType E2E.h E2E\_P44ConfigType E2E.h E2E\_P44ProtectStateType E2E.h E2E\_P44mCheckStateType E2E.h E2E\_P44mCheckStatusType E2E.h E2E\_P44mConfigType E2E.h E2E\_P44mProtectStateType E2E.h E2E\_PCheckStatusType E2E.h E2E\_SMCheckStateType E2E.h E2E\_SMConfigType E2E.h E2E\_SMStateType

*Module Header File Imported Type*

<span id="page-57-0"></span>**8.2 Type definitions**

<span id="page-57-1"></span>**8.2.1 E2EXf\_ConfigType**

*Kind* Structure

*Available via* E2EXf.h

*Kind* Structure

*Available via* E2EXf.h

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*Elements*

*Elements*

*Name* E2EXf\_ConfigType

<span id="page-57-4"></span>**[SWS\_E2EXf\_00030] Definition of datatype E2EXf\_ConfigType** d

*Description* Parent container for the configuration of E2E Transformer. The content is implementation-specific.

<span id="page-57-3"></span>**[SWS\_E2EXf\_00026] Definition of datatype E2EXf\_CSTransactionHandleType** d

*Description* Transaction handle for the C/S method call. - Used to tunnel the E2E Source ID and the E2E Counter from the request to the response at the server side via the RTE.

58 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-57-6"></span>implementation specific *Type* –

<span id="page-57-2"></span>**8.2.2 E2EXf\_CSTransactionHandleType**

*Name* E2EXf\_CSTransactionHandleType

<span id="page-57-5"></span>e2eCounter

e2eSourceId

*Type* uint32 *Comment* E2E Counter

*Type* uint32

*Comment* E2E Source ID

*Comment* –

<span id="page-58-0"></span>**8.3 Function definitions**

<span id="page-58-1"></span>**8.3.1 E2EXf\_<transformerId>**

*Service Name* E2EXf\_<transformerId>

*Syntax* uint8 E2EXf\_<transformerId> (

)

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

extractProtocolHeader

*Parameters (out)* bufferLength Used length of the buffer

Fields

<span id="page-58-2"></span>**[SWS\_E2EXf\_00032] Definition of API function E2EXf\_<transformerId>** d

[Std\_TransformerForwardCode forwardedCode],

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields], [\[const E2EXf\\_CSTransactionHandleType\\*](#page-57-5) csTransactionHandle],

forwardedCode Optional parameter of E2E status forwarded to transformer chain

set to transformerStatusForwarding.

transformer chain. Used for profiles PXXm. csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

transformer.

*Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers

5

59 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

the server side via the RTE. Used for profiles PXXm. inputBuffer This argument only exists for E2E transformers configured for

inputBufferLength This argument holds the length of the E2E transformer's input data (in the inputBuffer argument).

contains its input data.

stored by the transformer.

and provided by the RTE. The presence of this parameter depends solely on the PortAPIOption transformerStatus Forwarding. The parameter must always be provided by the RTE if the corresponding PortPrototype is referenced by a Port APIOption which has the attribute transformerStatusForwarding

Optional pointer to the function that shall be used to extract relevant protocol header fields of the serializing transformer in the

method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at

out-of-place transformation. It holds the input data for the

which are configured for in-place transformation. This is the buffer where the E2E transformer places its output data. If the E2E transformer is configured for in-place transformation, it also

If the E2E transformer uses in-place transformation and has a headerLength different from 0, the output data of the previous

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

transformer begin at position headerLength.

A runtime error occured, safety properties could not be checked

4

c*[\(RS\\_E2E\\_08538\)](#page-11-1)* The return codes of E2EXf\_<transformerId> are specified in Trans-

<span id="page-59-1"></span>**[SWS\_E2EXf\_00034] Definition of API function E2EXf\_Inv\_<transformerId>** d

*Description* Protects the array/buffer to be transmitted, using the in-place transformation.

Function performed successfully.

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR):

and no output data could be produced.

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields],

Optional pointer to the function that shall be used to extract relevant protocol header fields of the serializing transformer in the

out-of-place transformation. It holds the input data for the transformer. If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the transformer, it will

the inputBuffer argument). If executeDespiteDataUnavailability is set to true and the RTE cannot provide data as input to the

which are configured for in-place transformation. It is the buffer where the input data are placed by the RTE and which is filled by

This argument is only an OUT argument for E2E transformers configured for out-of-place transformation. It is the buffer allocated by the RTE, where the transformed data has to be

the transformer with its output. If executeDespiteData Unavailability is set to true and the RTE cannot provide data as input to the transformer, it will hand over a NULL pointer to the

hand over a NULL pointer to the transformer.

transformer, the length will be equal to 0.

[\[E2EXf\\_CSTransactionHandleType\\*](#page-57-5) csTransactionHandle],

transformer chain. Used for profiles PXXm

*Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers,

transformer.

5

60 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

stored by the transformer.

inputBuffer This argument only exists for E2E transformers configured for

inputBufferLength This argument holds the length of the transformer's input data (in

*Return value* uint8 0x00 (E\_OK):

formerTypes, see ASWS Transformer General.

<span id="page-59-0"></span>**8.3.2 E2EXf\_Inv\_<transformerId>**

*Service Name* E2EXf\_Inv\_<transformerId>

)

Fields

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* uint8 E2EXf\_Inv\_<transformerId> (

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

extractProtocolHeader

*Available via* E2EXf.h

method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at

disableEndToEndStateMachine equals FALSE. The high nibble shall be set to 0x6 if the E2E state machine is disabled (disable EndToEndStateMachine equals TRUE). The low nibble

For the following return codes, please see SWS Transformer

0x77 (E\_SAFETY\_SOFT\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked (state or status cannot be determined) but non-protected output data could be

0x8D (E\_E2E\_HARD\_SAFETY\_ERR): A runtime error occured, during Client/Server-Communication on the server side, safety properties could not be checked and no output data could be

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked and no output

produced nonetheless.

data could be produced.

*Description* Checks the received data. If the data can be used by the caller, then the function returns E\_OK.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)* The return codes of E2EXf\_Inv\_<transformerId> are specified in

In case the state machine is disabled: If E2E\_PXXMapStatusToSM (after E2E\_PXXCheck() call) returns E2E\_P\_OK the function returns E\_SAFETY\_NOSM\_OK. Technically E\_SAFETY\_NOSM\_OK is implemented as

61 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

produced (see SWS\_E2EXf\_00167).

represents the status of the last E2E check.

0x00 (E\_OK) This means VALID\_OK 0x01 (E\_SAFETY\_VALID\_REP) 0x02 (E\_SAFETY\_VALID\_SEQ) 0x03 (E\_SAFETY\_VALID\_ERR) 0x05 (E\_SAFETY\_VALID\_NND) 0x20 (E\_SAFETY\_NODATA\_OK) 0x21 (E\_SAFETY\_NODATA\_REP) 0x22 (E\_SAFETY\_NODATA\_SEQ) 0x23 (E\_SAFETY\_NODATA\_ERR) 0x25 (E\_SAFETY\_NODATA\_NND) 0x30 (E\_SAFETY\_INIT\_OK) 0x31 (E\_SAFETY\_INIT\_REP) 0x32 (E\_SAFETY\_INIT\_SEQ) 0x33 (E\_SAFETY\_INIT\_ERR) 0x35 (E\_SAFETY\_INIT\_NND) 0x40 (E\_SAFETY\_INVALID\_OK) 0x41 (E\_SAFETY\_INVALID\_REP) 0x42 (E\_SAFETY\_INVALID\_SEQ) 0x43 (E\_SAFETY\_INVALID\_ERR) 0x45 (E\_SAFETY\_INVALID\_NND) 0x60 (E\_SAFETY\_NOSM\_OK) 0x61 (E\_SAFETY\_NOSM\_REP) 0x62 (E\_SAFETY\_NOSM\_SEQ) 0x63 (E\_SAFETY\_NOSM\_ERR) 0x65 (E\_SAFETY\_NOSM\_NND) 0x66 (E\_SAFETY\_NOSM\_DEC)

4

bufferLength Used length of the output buffer. *Return value* uint8 The high nibble represents the state of the E2E state machine if

General:

*Parameters (out)*

*Available via* E2EXf.h

TransformerTypes, see ASWS Transformer General.

csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

the server side via the RTE. Used for profiles PXXm

post-build-selectable variant. NULL in link-time variant.

a specific soft error (value between 0x01 and 0x7F). The application should evaluate

E\_SAFETY\_NOSM\_OK not as an error.

<span id="page-61-2"></span>**[SWS\_E2EXf\_00035] Definition of API function E2EXf\_Init** d

[const E2EXf\\_ConfigType\\*](#page-57-6) config

*Parameters (in)* config Pointer to a selected configuration structure, in the

<span id="page-61-3"></span>**[SWS\_E2EXf\_00138] Definition of API function E2EXf\_DeInit** d

*Description* Initializes the state of the E2E Transformer. The main part of it is the initialization of the E2E

62 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

library state structures, which is done by calling all init-functions from E2E library.

<span id="page-61-0"></span>**8.3.3 E2EXf\_Init**

Add the following function:

*Service Name* E2EXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* E2EXf.h

*Service Name* E2EXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* E2EXf.h

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*Service ID [hex]* 0x02

*Syntax* void E2EXf\_DeInit (

void )

*Description* Deinitializes the E2E transformer.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-61-1"></span>**8.3.4 E2EXf\_DeInit**

*Syntax* void E2EXf\_Init (

)

<span id="page-62-0"></span>**8.3.5 E2EXf\_GetVersionInfo**

*Service ID [hex]* 0x00

*Return value* None

*Available via* E2EXf.h

<span id="page-62-1"></span>**8.4 Callback notifications**

<span id="page-62-2"></span>**8.5 Scheduled functions**

<span id="page-62-3"></span>**8.6 Expected interfaces**

<span id="page-62-4"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

None

None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* E2EXf\_GetVersionInfo

*Syntax* void E2EXf\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-62-5"></span>**[SWS\_E2EXf\_00036] Definition of API function E2EXf\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core func-

63 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

This includes CRC calculation, handling of Counter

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

<span id="page-63-0"></span>**[SWS\_E2EXf\_00037] Definition of mandatory interfaces in module E2EXf** d

E2E\_P01Check E2E.h Checks the Data received using the E2E profile 1.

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

64 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

and Data ID.

**Tags:** atp.Status=draft

*API Function Header File Description*

E2E\_P01CheckInit E2E.h Initializes the check state

E2E\_P01ProtectInit E2E.h Initializes the protection state.

E2E\_P02CheckInit E2E.h Initializes the check state

E2E\_P02ProtectInit E2E.h Initializes the protection state.

E2E\_P04CheckInit E2E.h Initializes the check state

E2E\_P04mCheckInit E2E.h Initializes the check state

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

65 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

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

66 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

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

67 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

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

68 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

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

69 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

E2E\_P22ProtectInit E2E.h Initializes the protection state.

E2E\_P44CheckInit E2E.h Initializes the check state.

E2E\_P44mCheckInit E2E.h Initializes the check state

E2E\_P44mProtectInit E2E.h Initializes the protection state.

*API Function Header File Description*

the data can be used for safety-related application, based on history of checks performed by a corresponding E2E\_P0XCheck() function.

4

E2E\_SMCheck E2E.h Checks the communication channel. It determines if

70 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

*API Function Header File Description*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

None

None

<span id="page-69-0"></span>**8.6.2 Optional Interfaces**

<span id="page-69-1"></span>**8.6.3 Configurable interfaces**

E2E\_P44ProtectInit E2E.h Initializes the protection state.

E2E\_SMCheckInit E2E.h Initializes the state machine.

The following chapter contains sequence diagrams to show the interaction of AU-TOSAR modules for E2E protected communication and the specifics per communication type - signal based communication, service oriented communication, signal to

ComBasedXf

:E\_OK + data to be transmitted

<span id="page-70-3"></span>**9.1.2 Receive E2E protected signals (Activation mode)**

-

 

 

 

Com\_SendSignal() :E\_OK

**Figure 9.1: E2E protect sequence for signal based communication**

The following sequence diagram shows how sender/receiver communication for data transmission and activation of runnable entity (activation mode) on the receiver side may be implemented (see figure "Sender Receiver communication with event semantics and activation of runnable entity as reception mechanism" in [\[10,](#page-8-12) CP-SWS-RTE]).

71 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

«module» E2EXf

E2E\_PXXProtect()

:E2E\_E\_OK + data to be transmitted

<span id="page-70-0"></span>**9 Sequence diagrams**

service translation (see [chapter](#page-12-0) [7\)](#page-12-0).

<span id="page-70-1"></span>**9.1 E2E for Sender/Receiver**

<span id="page-70-2"></span>**9.1.1 Send E2E protected signals**

SWC «module»

ComBasedXf\_<transformerId>()

:E\_OK + serialized data

E2EXf\_<transformerId>()

«module» Rte

Rte\_Write\_<p>\_<o>()

:RTE\_E\_OK

**(E2EXf\_<transformerId>)**

AUTOSAR CP R23-11

«module» Com

 

 

«module» E2E

«module» E2E

«module» E2EXf

Rte\_COMCbk(ComUserCbkHandleId)

Com\_ReceiveSignal()

:E\_OK

:(void)

**Figure 9.2: E2E check sequence for signal based communication - activation mode**

The following sequence diagram shows how sender/receiver communication for data transmission in polling mode on the receiver side may be implemented (see "Sender Receiver communication with data semantics and dataReceive- PointByArgument as

72 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

:E2E\_PXXCheckState(E2E status + counter) E2E\_PXXMapStatusToSM()

E2E\_PXXCheck()

:E2E\_SMState

E2E\_SMCheck() :E2E\_PCheckStatus

«module» ComBasedXf

«module» Rte

 

[E2E\_E\_OK or Transformer Soft Error]

ReceiversRunnable()

:(void)

Rte\_Read\_<p>\_<o>()

**(E2EXf\_Inv<transformerId>)**

[Transformer Hard Error]

-

 --

 -

<span id="page-71-0"></span>**9.1.3 Receive E2E protected signals (Polling mode)**

reception mechanism" in [\[10,](#page-8-12) CP-SWS-RTE]).

 -

:E\_OK + deserialized data

ComBasedXf\_Inv\_<transformerId>()

:activate an OS task

E2EXf\_<transformerId>()

 - 

:E2E result (E2E\_PCheckStatus + E2E\_SMState) + buffer of received data

SWC

alt

AUTOSAR CP R23-11

«module» E2E

«module» E2EXf

:E\_OK

Com\_ReceiveSignal()

:(void)

Rte\_COMCbk(ComUserCbkHandleId)

«module» ComBasedXf

> -- - ---

**Figure 9.3: E2E check sequence for signal based communication - polling mode**

The following sequence shows the publisher/subscriber pattern. When an event is updated all subscribers receive an update message. RTE calls SomeIp transformer

73 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

:E2E\_PCheckStatus

E2E\_PXXMapStatusToSM()

:E2E\_SMState

E2E\_SMCheck()

:E2E\_PXXCheckState(E2E status + counter)

E2E\_PXXCheck()

«module» Rte

> -

 -

E2EXf\_Inv\_<transformerId> ()

ComBasedXf\_Inv\_<transformerId>()

:E\_OK + deserialized data

(serialization) and E2E transformer for E2E protection..

:E2E result (E2E\_PCheckStatus + E2E\_SMState) + buffer of received data

SWC

 --

Rte\_Read\_<p>\_<o>()

---

alt

[E2E\_E\_OK or Transformer Soft Error]

:Return code + signal data

:Return code

**(E2EXf\_Inv<transformerId>)**

<span id="page-72-0"></span>**9.2 E2E for Events**

[Transformer Hard Error]

AUTOSAR CP R23-11

«module» E2EXf

 -

:E2E\_E\_OK + data to be transmitted

E2E\_PXXProtect()

-

:E\_OK

**Figure 9.4: E2E protect sequence for events (E2EXf\_<transformerId>)**

The following sequence diagram shows publisher/subscriber communication for data transmission and activation of runnable entity (activation mode) on the subscriber side may be implemented (see figure "Sender Receiver communication with event semantics and activation of runnable entity as reception mechanism" in [\[10,](#page-8-12) CP-SWS-RTE]).

In this mode, the receipt of messages triggers the RTE to call the subscriber's applica-

74 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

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

<span id="page-73-0"></span>**9.2.1 Send an E2E Protected Event**

-

E2EXf\_<transformerId>()

:E\_OK + serialized data SomeIpXf\_<transformerId>()

<span id="page-73-1"></span>**9.2.2 Receive an E2E Protected Event(Activation Mode)**

«module» Rte

Rte\_Send(event)

:RTE\_E\_OK

tion.

Publisher application AUTOSAR CP R23-11

«module» E2E

:E2E\_SMState

E2E\_SMCheck()

:E2E\_PCheckStatus E2E\_PXXMapStatusToSM()

:E2E\_PXXCheckState (E2E status + counter)

E2E\_PXXCheck()

«module» E2EXf

Com\_ReceiveSignal()

:E\_OK

Rte\_COMCbk(ComUserCbkHandleId)

:(void)

«module» SomeIpXf

SomeIpXf\_Inv\_<transformerId>()

:E2E result + buffer of received data

:E\_OK

E2EXf\_Inv\_<transformerId>()

case of no E2E error the subscriber gets the updated value of the event.

**Figure 9.5: E2E check sequence for events - activation mode (E2EXf\_<transformerId>)**

The E2E protected event comes in at COM. RTE retrieves the message, calls E2E transformer to check if there was an E2E error and SomeIp Transformer for deserialization if there is no E2E error. In case of E2E error the subscriber is not updated, in

Inverse E2E transformer and the inverse SOME/IP transformer run in sequence. The behavior of transformers in a chain and the possible errors are described in chapter

The following sequence diagram shows publisher/subscriber communication for data transmission in polling mode on the subscriber side may be implemented (see figure "Sender Receiver communication with event semantics and dataReceive- PointB-

75 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 

"Error Handling" of [\[2,](#page-8-4) ASWS Transformer General].

<span id="page-74-0"></span>**9.2.3 Receive an E2E Protected Event(Polling Mode)**

yArgument as reception mechanism" in [\[10,](#page-8-12) CP-SWS-RTE]).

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

AUTOSAR CP R23-11

:E2E\_PXXCheckState (E2E Status + counter)

E2E\_PXXCheck()

E2E\_SMCheck()

:E2E\_SMState

:E2E\_PCheckStatus

E2E\_MapStatusToSM()

«module» E2E

«module» E2EXf

Rte\_COMCbk(ComUserCbkHandleId)

Com\_ReceiveSignal() :E\_OK

:(void)

«module» Rte

Subscriber application

> ---

- -- ---

 --- - ---

> 

> > ---

[E2E\_E\_OK or Transformer Soft Error]

:Return code + event data

:Return code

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

:E2E result + buffer of received data

The following sequences show the method call/method response pattern.

E2EXf\_Inv\_<transformerId>()

:E\_OK

<span id="page-75-0"></span>**9.3 E2E for Method Call/Method Response**

SomeIpXf\_Inv\_<transformerId>()

 -

**Figure 9.6: E2E check sequence for events - polling mode (E2EXf\_<transformerId>)**

76 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

AUTOSAR CP R23-11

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

77 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

tection. The E2E protected message is sent over a network to its destination.

!-

-

!-

) -

:E\_OK

Com\_SendSignal()

<span id="page-76-0"></span>**9.3.1 Call an E2E Protected Method**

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

SomeIpXf\_<transformerId>()

:E\_OK + serialized data

E2EXf\_<transformerId>()

AUTOSAR CP R23-11

«module» E2EXf

<span id="page-77-0"></span>**9.3.2 Receive and respond to an E2E Protected Method Call**

«module» SomeIpXf

> -

 - 

:E\_OK

**Figure 9.8: E2E check sequence for method request (E2EXf\_Inv<transformerId>)**

The E2E protected message comes in at COM and is forwarded to RTE. RTE calls E2E transformer to check for E2E errors and then - if there is not E2E error - SomeIp transformer for deserializing. The result of the E2E check decides if the remote function is called or not. In case of an E2E error there is no call. In both cases (E2E error/no E2E error) a response/error message is set up and also serialized and E2E protected

78 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

Com\_SendDynSignalWithMetaData()

 - -  --

> :E2E\_E\_OK + data to be transmitted

E2E\_PXXProtect()

E2E\_PXXMapStatusToSM()

:E2E\_PCheckStatus

E2E\_PXXCheck() / E2E\_PXXmCheck()

:E2E\_PXXCheckState (E2E status + counter)

- -

 -

:(void)

Rte\_COMCbk(ComUserCbkHandleId)

Com\_ReceiveSignalWithMetaData()

:E\_OK

«module» Rte

Server application

---

-

-- -

alt

 --

 

 ---

[E2E\_E\_OK or Transformer Soft Error]

ServerRunnable()

:Result of method call

[Transformer Hard Error]

  - -

- - -

  - - 

before it is sent back.

 

 -- - - - -- 

SomeIpXf\_<transformerId>()

:E\_OK + serialized OK response

SomeIpXf\_<transformerId>()

:E\_OK + serialized Error response

E2EXf\_<transformerId>()

:E\_OK + deserialized data

SomeIpXf\_Inv\_<transformerId>()

E2EXf\_Inv\_<transformerId>()

-

:Activate Server's Task

 - - -

:E2E result + buffer of received data

:E\_OK + data to be transmitted

 --

AUTOSAR CP R23-11

«module» Com

«module» E2E

«module» E2E

<span id="page-78-0"></span>**9.3.3 Receive a E2E Protected Response to a Method Call**

-

'

:E2E result + buffer of received data


(

:E\_OK + deserialized data

SomeIpXf\_Inv\_<transformerId>()

E2EXf\_Inv\_<transformerId>()

)

 \*

(  

&  -

& 

<span id="page-78-1"></span>**9.4 E2E in Signal to Service Translation**

 " "(

) -

**Figure 9.9: E2E check sequence for method reponse (E2EXf\_Inv<transformerId>)**

The E2E protected response message comes in at COM and is forwarded to RTE. RTE calls E2E transformer and then SomeIp transformer to check for E2E errors. In case of an E2E error an error message is provided to client application. So the client application is informed that no valid value is returned from remote. In case of no E2E error the client application can use the result values provided as response message.

The following sequence shows signal to service translation with E2E protection.

79 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

 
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

Rte\_Call\_<p>\_<o>()

:RTE\_E\_OK

alt

[E2E\_E\_OK or Transformer Soft Error]

ClientResponseRunnable()

Rte\_Result\_<p>\_<o>()

[Transformer Hard Error or no response in time]

«module» E2EXf

Rte\_COMCbk(ComUserCbkHandleId)

:E2E\_SMState

E2E\_SMCheck()

E2E\_PXXMapStatusToSM()

:E2E\_PCheckStatus

:E2E\_PXXCheckState (E2E status + counter)

E2E\_PXXCheck() / E2E\_PXXmCheck()

AUTOSAR CP R23-11

«module» E2E

-

   - -

«module» E2EXf

Com\_ReceiveSignal()

:E\_OK

:(void)

Rte\_COMCbk(ComUserCbkHandleId)

-- -

 - -

> -

> > :E\_OK

 

 

E2E\_PXXCheck()

:E2E\_PXXCheckState (E2E status + counter)

E2E\_PXXMapStatusToSM()

:E2E\_SMState

:E\_OK

E2E\_PXXForward()

 --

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

:E2E result + buffer of received data

E2EXf\_Inv\_<transformerId>()

 --

 - --- 

- 

E2EXf\_<transformerId>()

that way that it will also call an E2E error at its receiver.

SomeIpXf\_<transformerId>()

- -

:E\_OK

 -   - -

> - -

 --

**Figure 9.10: E2E sequence for signal to service translation (E2EXf\_<TransformerId>)**

The Translation Application creates a new message which is built out of the deserialized data and the E2E result. If this E2E result is an error then the new message is built up

80 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

- -

 -- - -

 - -

 -

 --

:E\_OK

Com\_SendSignal()

AUTOSAR CP R23-11

<span id="page-80-0"></span>**10 Configuration specification**

used for the generation of E2E transformer:

protection, e.g. IDs, counters)

set to E2EXf.c*[\(SRS\\_BSW\\_00159\)](#page-11-3)*

tities).

There is no module specific ECU configuration for E2E Transformer. The following is

1. Options defined in TPS System Template (defining functional options related to

2. Options defined in TPS Software Component template (defining options for spe-

3. Options defined in ASWS Transformer General (Mapping of TransformationTechnology entities of a DataTransformation to the implementing BswModuleEntry en-

<span id="page-80-1"></span>**[SWS\_E2EXf\_00156]** dThe apiServicePrefix of the E2E Transformer's EcuC shall be

81 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

cific ports that override options defined in TPS System Template)

<span id="page-81-0"></span>**A Not applicable requirements**

tion.c*(RS\_E2E\_08544)*

<span id="page-81-1"></span>**[SWS\_E2EXf\_NA\_00001]** dThese requirements are not applicable to this specifica-

82 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer

<span id="page-82-0"></span>**B Change History**

[\[SWS\\_E2EXf\\_NA\\_00001\]](#page-81-1)

E2EXf\_00205]

none

<span id="page-82-1"></span>**B.1 Change History R22-11**

<span id="page-82-2"></span>**B.2 Change History R23-11**

<span id="page-82-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-82-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-82-5"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_E2EXf\\_00026\]](#page-57-3) [\[SWS\\_E2EXf\\_00028\]](#page-50-1) [\[SWS\\_E2EXf\\_00030\]](#page-57-4) [\[SWS\\_E2EXf\\_-](#page-58-2) [00032\]](#page-58-2) [\[SWS\\_E2EXf\\_00034\]](#page-59-1) [\[SWS\\_E2EXf\\_00037\]](#page-63-0) [\[SWS\\_E2EXf\\_00047\]](#page-55-2) [\[SWS\\_-](#page-18-0) [E2EXf\\_00087\]](#page-18-0) [\[SWS\\_E2EXf\\_00168\]](#page-34-2) [\[SWS\\_E2EXf\\_00175\]](#page-52-7) [\[SWS\\_E2EXf\\_00208\]](#page-36-3)

[SWS\_E2EXf\_00120] [SWS\_E2EXf\_00163] [SWS\_E2EXf\_00176] [SWS\_E2EXf\_- 00177] [SWS\_E2EXf\_00178] [SWS\_E2EXf\_00179] [SWS\_E2EXf\_00204] [SWS\_-

83 of 83 Document ID 650: AUTOSAR\_CP\_SWS\_E2ETransformer