• Remove duplicated requirement

• Correction of transformer call in

• Use consistent function names (e.g. E2EXf\_handling\_PXXm\_server, E2EXf\_handling\_PXXm\_client) • Counter handling for client/server communication (methods) updated • Correction of transformer status

• Correction of MaxDataLength and

• Added Concept 700 text and figures

• Added Description of Profile 8m and

• Added Description of Profile 4m and

• Updated added drawings of functions

Offset in profile P07m

44m (E2E for methods)

7m (E2E for methods)

• Updated API Specification

SWS\_E2EXf\_00195

SWS\_E2EXf\_00203, SWS\_E2EXf\_00196

forwarding

(E2E for fields)

**Document Title** Specification of Module E2E

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Document Identification No** 650

Transformer

**Document Change History**

• Incorporated usage of

outgoing messages

Final to published

optional parameters.

support

RS\_ E2E

2 and 22

interfaces.

CHECK:TRUE.

• Editorial changes

• Various minor fixes

• Initial release

2 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

P22

E2E\_PxxForward methods to replicate detected E2E-Errors on

• Added Client-Server Communication

• Updated Tracing from SRS\_E2E to

• Fix routine prototypes to correctly list

• Correction applicable configuration parameter for data length for profiles

• Clarification of behavior and return value for DISABLE-END-TO-END-

• Added support for Profiles P7, P11,

• Various minor improvements

• Corrected reentrancy of E2EXf

• Changed Document Status from

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

[7 Functional specification](#page-13-0) 14

[7.1 Supported RTE functions](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Naming for functions and data to be protected by E2E](#page-14-0) . . . . . . . . . 15 [7.3 Generated structure types](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 Overall config and state of E2E Transformer](#page-15-1) . . . . . . . . . 16 [7.3.2 Config and state of each E2E-protected data](#page-16-0) . . . . . . . . . 17 [7.4 Static initialization](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 Static initialization of config](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [7.4.2 Static Initialization of state](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.5 Runtime initialization by E2EXf\\_Init\(\) function](#page-22-0) . . . . . . . . . . . . . . 23 [7.5.1 Runtime selection of configuration \(post-build variant only\)](#page-22-1) . 23 [7.5.2 Runtime initialization of State](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [7.6 Normal operation](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6.1 In-place processing and out-of-place processing](#page-23-0) . . . . . . . 24 [7.6.2 E2EXf\\_<transformerId>\(protect-function\)](#page-24-0) . . . . . . . . . . . 25 [7.6.2.1 E2EXf\\_input\\_checks](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [7.6.2.2 Copy Buffer/Header](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [7.6.2.3 E2EXf\\_handling\\_P01\\_P02](#page-29-0) . . . . . . . . . . . . . . 30 [7.6.2.4 E2EXf\\_store\\_request\\_counter](#page-30-0) . . . . . . . . . . . . 31 [7.6.2.5 E2EXf\\_handling\\_PXXm](#page-30-1) . . . . . . . . . . . . . . . . 31 [7.6.2.6 E2EXf\\_set\\_response\\_counter](#page-33-0) . . . . . . . . . . . . . 34 [7.6.2.7 E2EXf\\_MapCodeToStatus](#page-34-0) . . . . . . . . . . . . . . . 35 [7.6.2.8 E2EXf Data Transformation](#page-34-1) . . . . . . . . . . . . . . 35 [7.6.3 E2EXf\\_Inv\\_<transformerId>\(check-function\)](#page-36-0) . . . . . . . . . 37 [7.6.3.1 E2EXf\\_Inv\\_input\\_checks](#page-37-0) . . . . . . . . . . . . . . . 38 [7.6.3.2 E2EXf\\_Inv\\_handling\\_P01\\_P02](#page-40-0) . . . . . . . . . . . . 41

[7.6.3.3 E2EXf\\_Inv\\_handling\\_P01\\_P02\\_forceConstantMax](#page-41-0)

4 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[DeltaCounter](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Supported configuration variants](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[7.6.3.4 E2EXf\\_Inv\\_handling\\_PXXm](#page-42-0) . . . . . . . . . . . . . . 43 [7.6.3.5 E2EXf\\_Inv\\_set\\_check\\_counter](#page-46-0) . . . . . . . . . . . . 47 [7.6.3.6 E2EXf\\_Inv\\_store\\_request\\_counter](#page-47-0) . . . . . . . . . . 48 [7.6.3.7 E2EXf\\_Inv\\_handle\\_Statemachine](#page-48-0) . . . . . . . . . . 49 [7.6.4 De-Initialization](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7 Error classification](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7.1 Development Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7.2 Runtime Errors](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.7.3 Transient Faults](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.7.4 Production Errors](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.7.5 Extended Production Errors](#page-52-3) . . . . . . . . . . . . . . . . . . . 53

[8 API specification](#page-53-0) 54

[9 Sequence diagrams](#page-68-0) 69

[10 Configuration specification](#page-75-0) 76

[A Not applicable requirements](#page-76-0) 77

5 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[9.1 Protect - E2EXf\\_<transformerId>](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [9.2 Check - E2EXf\\_Inv\\_<transformerId>](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [9.3 E2E For Methods](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [9.3.1 E2E Protected Method Call](#page-70-1) . . . . . . . . . . . . . . . . . . . 71 [9.3.2 Receive E2E Protected Call](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [9.3.3 Response to an E2E Protected Call](#page-72-0) . . . . . . . . . . . . . . 73 [9.4 E2E For Events](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.4.1 Send an E2E Protected Event](#page-73-1) . . . . . . . . . . . . . . . . . 74 [9.4.2 Receive an E2E Protected Event](#page-74-0) . . . . . . . . . . . . . . . . 75

[8.1 Imported types](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2 Type definitions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.1 E2EXf\\_ConfigType](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.2 E2EXf\\_CSTransactionHandleType](#page-55-2) . . . . . . . . . . . . . . . 56 [8.3 Function definitions](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.1 E2EXf\\_<transformerId>](#page-56-1) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.2 E2EXf\\_Inv\\_<transformerId>](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [8.3.3 E2EXf\\_Init](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.4 E2EXf\\_DeInit](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.5 E2EXf\\_GetVersionInfo](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61 [8.4 Callback notifications](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.5 Scheduled functions](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6 Expected interfaces](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.1 Mandatory Interfaces](#page-60-4) . . . . . . . . . . . . . . . . . . . . . . 61 [8.6.2 Optional Interfaces](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.6.3 Configurable interfaces](#page-67-1) . . . . . . . . . . . . . . . . . . . . . 68

<span id="page-5-0"></span>**1 Introduction and functional overview**

elements, one data element is not made of several I-signals):

Basic Software module E2E Transformer.

I-signal (i.e. receiver fan-out).

3. On receiver side, one I-signal checked:

configuration of specific data element (I-signal).

Transformer does not need to know the E2E internals.

ASIL-independent receiver SW-Cs),

scenarios are supported:

one E2E-protection

E2E check).

nication.

This specification specifies the functionality, API and the configuration of the AUTOSAR

E2E Transformer belongs to the class "Safety", according to SRS Transformer General.

The E2E transformer ensures a correct communication of I-signals through QM communication stack. The communication stack is considered as "black channel" commu-

There is a one-to-one relationship between a data element and I-signal, in the sense that there is no data splitting/merging (i.e. one I-signal is NOT made of several data

1. On the sender side, one data element maps to exactly one-to-one to an I-signal.

2. On the receiver side, one-or-more data elements represent the entire received

There is a fan-out I-signal to one-or-more data elements on receiver side. The following

1. On sender side, one data element serialized to one I-signal, and protected with

2. One or more I-signals placed in one I-PDU, where each I-signal has a different

• Several times, with the same settings, but by independent functions (e.g. by

• Several times: with partially different settings (e.g. same DataID, but different counter tolerances), by different functions, resulting with separate data

• Several times: with and without E2E-check enabled (e.g. if one receiver is safety-related, and another one is QM and it does not need the results of

The E2E Transformer is responsible for the invocation of the E2E Library based on the

The E2E Transformer instantiates the E2E configuration and E2E state data structures,

The E2E Transformer encapsulates the complexity of configuring and handling of the E2E and it offers a standard Transformer interface. Thanks to this, the caller of E2E

6 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

based on its configuration. All E2E profiles may be used to protect data.

E2E protection. Some I-signals may have no E2E protection at all.

elements each having possibly different E2E-check result,

• Once: resulting with one data element (i.e. no fan-out)

The E2E Transformer is invoked by RTE, and the RTE invocation is a result of invoca-

7 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

tion of RTE API (read, write, send, receive) by software components.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

8 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

See AUTOSAR glossary.

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] General Specification of Transformers

AUTOSAR\_PRS\_E2EProtocol

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_PRS\_SOMEIPProtocol

General], which is also valid for E2E Transformer.

tional and required specification for E2E Transformer.

<span id="page-8-8"></span>[6] Software Component Template

<span id="page-8-9"></span>[7] SOME/IP Protocol Specification

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-4"></span>[2] E2E Protocol Specification

<span id="page-8-7"></span>[5] System Template

AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-8-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-5"></span>[3] Specification of SW-C End-to-End Communication Protection Library

AUTOSAR provides a General Specification on Transformers [\[1,](#page-8-3) ASWS Transformer

Thus, the specification [\[1,](#page-8-3) ASWS Transformer General] shall be considered as addi-

9 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-9-0"></span>**4 Constraints and assumptions**

General limitations regarding E2E protection and the detectable failure modes are de-

10 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-9-1"></span>**4.1 Limitations**

scribed in [\[2,](#page-8-4) PRS E2EProtocol].

Further, the following limitations are known:

<span id="page-9-2"></span>**4.2 Applicability to car domains**

1. Error reporting to DEM not yet specified.

The E2E Transformer is applicable for safety-related communication.

<span id="page-10-0"></span>**5 Dependencies to other modules**

passing the configuration and state as function parameters.

<span id="page-10-1"></span>**5.1 Supported configuration variants**

The E2E Transformer depends on [\[3,](#page-8-5) SWS E2ELibrary]. The E2E Library provides data types and stateless functions. E2E Transformer executes the E2E Library routines

There are currently no explicit Pre-compile time configuration settings apart from the

11 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

settings specified in [\[4,](#page-8-6) SWS BSW General] and [\[1,](#page-8-3) ASWS Transformer].

[\[SWS\\_E2EXf\\_00009\]](#page-52-4) [\[SWS\\_E2EXf\\_00011\]](#page-15-2) [\[SWS\\_E2EXf\\_00018\]](#page-35-0) [\[SWS\\_E2EXf\\_00020\]](#page-25-1) [\[SWS\\_E2EXf\\_00021\]](#page-22-4) [\[SWS\\_E2EXf\\_00023\]](#page-21-1) [\[SWS\\_E2EXf\\_00024\]](#page-22-5) [\[SWS\\_E2EXf\\_00025\]](#page-37-1) [\[SWS\\_E2EXf\\_00026\]](#page-55-3) [\[SWS\\_E2EXf\\_00027\]](#page-49-0) [\[SWS\\_E2EXf\\_00028\]](#page-48-1) [\[SWS\\_E2EXf\\_00029\]](#page-48-2) [\[SWS\\_E2EXf\\_00030\]](#page-55-4) [\[SWS\\_E2EXf\\_00032\]](#page-56-2) [\[SWS\\_E2EXf\\_00034\]](#page-57-1) [\[SWS\\_E2EXf\\_00035\]](#page-59-1) [\[SWS\\_E2EXf\\_00036\]](#page-60-5) [\[SWS\\_E2EXf\\_00037\]](#page-61-0) [\[SWS\\_E2EXf\\_00048\]](#page-16-3) [\[SWS\\_E2EXf\\_00087\]](#page-17-0) [\[SWS\\_E2EXf\\_00088\]](#page-21-2) [\[SWS\\_E2EXf\\_00089\]](#page-15-3) [\[SWS\\_E2EXf\\_00090\]](#page-15-4) [\[SWS\\_E2EXf\\_00096\]](#page-21-3) [\[SWS\\_E2EXf\\_00102\]](#page-25-2) [\[SWS\\_E2EXf\\_00103\]](#page-38-0) [\[SWS\\_E2EXf\\_00104\]](#page-42-1) [\[SWS\\_E2EXf\\_00105\]](#page-37-2) [\[SWS\\_E2EXf\\_00106\]](#page-26-0) [\[SWS\\_E2EXf\\_00107\]](#page-34-2) [\[SWS\\_E2EXf\\_00108\]](#page-27-1) [\[SWS\\_E2EXf\\_00109\]](#page-27-2) [\[SWS\\_E2EXf\\_00111\]](#page-28-0) [\[SWS\\_E2EXf\\_00112\]](#page-49-1) [\[SWS\\_E2EXf\\_00113\]](#page-49-2) [\[SWS\\_E2EXf\\_00114\]](#page-49-3) [\[SWS\\_E2EXf\\_00115\]](#page-27-3) [\[SWS\\_E2EXf\\_00116\]](#page-49-4) [\[SWS\\_E2EXf\\_00118\]](#page-17-1) [\[SWS\\_E2EXf\\_00119\]](#page-17-2) [\[SWS\\_E2EXf\\_00120\]](#page-18-0) [\[SWS\\_E2EXf\\_00122\]](#page-52-5) [\[SWS\\_E2EXf\\_00123\]](#page-39-0) [\[SWS\\_E2EXf\\_00124\]](#page-40-1) [\[SWS\\_E2EXf\\_00125\]](#page-15-5) [\[SWS\\_E2EXf\\_00126\]](#page-16-4) [\[SWS\\_E2EXf\\_00130\]](#page-22-6) [\[SWS\\_E2EXf\\_00132\]](#page-22-7) [\[SWS\\_E2EXf\\_00133\]](#page-22-8) [\[SWS\\_E2EXf\\_00134\]](#page-14-1) [\[SWS\\_E2EXf\\_00137\]](#page-50-3) [\[SWS\\_E2EXf\\_00138\]](#page-59-2) [\[SWS\\_E2EXf\\_00139\]](#page-29-1) [\[SWS\\_E2EXf\\_00140\]](#page-39-1) [\[SWS\\_E2EXf\\_00141\]](#page-40-2) [\[SWS\\_E2EXf\\_00142\]](#page-41-1) [\[SWS\\_E2EXf\\_00144\]](#page-50-4) [\[SWS\\_E2EXf\\_00145\]](#page-50-5) [\[SWS\\_E2EXf\\_00146\]](#page-51-0) [\[SWS\\_E2EXf\\_00148\]](#page-50-6) [\[SWS\\_E2EXf\\_00149\]](#page-51-1) [\[SWS\\_E2EXf\\_00150\]](#page-51-2) [\[SWS\\_E2EXf\\_00151\]](#page-51-3) [\[SWS\\_E2EXf\\_00152\]](#page-51-4) [\[SWS\\_E2EXf\\_00153\]](#page-51-5) [\[SWS\\_E2EXf\\_00154\]](#page-14-2) [\[SWS\\_E2EXf\\_00155\]](#page-29-2) [\[SWS\\_E2EXf\\_00158\]](#page-22-9) [\[SWS\\_E2EXf\\_00159\]](#page-22-10) [\[SWS\\_E2EXf\\_00161\]](#page-13-2) [\[SWS\\_E2EXf\\_00162\]](#page-19-0) [\[SWS\\_E2EXf\\_00163\]](#page-18-1) [\[SWS\\_E2EXf\\_00164\]](#page-19-1) [\[SWS\\_E2EXf\\_00165\]](#page-33-1) [\[SWS\\_E2EXf\\_00166\]](#page-33-2) [\[SWS\\_E2EXf\\_00167\]](#page-49-5) [\[SWS\\_E2EXf\\_00168\]](#page-35-1) [\[SWS\\_E2EXf\\_00169\]](#page-48-3) [\[SWS\\_E2EXf\\_00170\]](#page-30-2) [\[SWS\\_E2EXf\\_00171\]](#page-30-3) [\[SWS\\_E2EXf\\_00172\]](#page-46-1) [\[SWS\\_E2EXf\\_00173\]](#page-46-2) [\[SWS\\_E2EXf\\_00175\]](#page-50-7) [\[SWS\\_E2EXf\\_00176\]](#page-20-0) [\[SWS\\_E2EXf\\_00177\]](#page-18-2) [\[SWS\\_E2EXf\\_00178\]](#page-19-2) [\[SWS\\_E2EXf\\_00179\]](#page-20-1) [\[SWS\\_E2EXf\\_00180\]](#page-26-1) [\[SWS\\_E2EXf\\_00181\]](#page-30-4) [\[SWS\\_E2EXf\\_00182\]](#page-31-0) [\[SWS\\_E2EXf\\_00183\]](#page-31-1) [\[SWS\\_E2EXf\\_00184\]](#page-31-2) [\[SWS\\_E2EXf\\_00185\]](#page-31-3) [\[SWS\\_E2EXf\\_00186\]](#page-31-4) [\[SWS\\_E2EXf\\_00187\]](#page-32-0) [\[SWS\\_E2EXf\\_00188\]](#page-32-1) [\[SWS\\_E2EXf\\_00189\]](#page-32-2) [\[SWS\\_E2EXf\\_00190\]](#page-34-3) [\[SWS\\_E2EXf\\_00191\]](#page-35-2) [\[SWS\\_E2EXf\\_00192\]](#page-38-1) [\[SWS\\_E2EXf\\_00193\]](#page-42-2) [\[SWS\\_E2EXf\\_00194\]](#page-42-3) [\[SWS\\_E2EXf\\_00196\]](#page-42-4) [\[SWS\\_E2EXf\\_00197\]](#page-43-0) [\[SWS\\_E2EXf\\_00198\]](#page-43-1) [\[SWS\\_E2EXf\\_00199\]](#page-43-2) [\[SWS\\_E2EXf\\_00200\]](#page-43-3) [\[SWS\\_E2EXf\\_00201\]](#page-44-0) [\[SWS\\_E2EXf\\_00202\]](#page-45-0) [\[SWS\\_E2EXf\\_00203\]](#page-45-1) [\[SWS\\_E2EXf\\_00204\]](#page-20-2) [\[SWS\\_E2EXf\\_00205\]](#page-20-3) [\[SWS\\_E2EXf\\_00206\]](#page-47-1) [\[SWS\\_E2EXf\\_00207\]](#page-47-2)

[\[SWS\\_E2EXf\\_00208\]](#page-34-4)

5

12 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-1"></span>**[RS\_E2E\_08538]** An E2E Transformer shall be provided

**Requirement Description Satisfied by**

[\[SWS\\_E2EXf\\_00156\]](#page-75-1)

4

**Table 6.1: RequirementsTracing**

13 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

**Requirement Description Satisfied by**

Software shall support a tool based

<span id="page-12-1"></span>**[SWS\_Xfrm\_00071]** [\[SWS\\_E2EXf\\_NA\\_00001\]](#page-76-1)

<span id="page-12-0"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

configuration

<span id="page-13-0"></span>**7 Functional specification**

through RTE to SW-C.

and functions are generated.

SoftwareComponentTemplate].

<span id="page-13-1"></span>**7.1 Supported RTE functions**

1. Rte\_Write/Rte\_Read

2. Rte\_IWrite/Rte\_IRead

3. Rte\_Send/Rte\_Receive

4. Rte\_Call/Rte\_Result

as a transformer if

safety

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tion of the [\[1,](#page-8-3) ASWS Transformer] is sufficient.

E2E transformer is responsible for protecting safety-related data elements. It is invoked by RTE. On the sender side, E2E transformer E2E-protects the data. On the receiver side, E2E transformer E2E-checks the data, providing the result of the E2E-checks

If a receiving SWC doesn't read the transformer return codes, it is fully transparent to

All algorithms are provided by E2E Library (protect, check, forward, state machine).

E2E transformer is generated to a high extent, where both configuration data structures

The E2E Transformer has no specific ECU configuration because its whole configuration is based on the E2ETransformationDescription, the E2ETransformationISignal Props and the E2ETransformationComSpecProps. Thus the generic ECU configura-

The configuration input can be found in [\[5,](#page-8-7) TPS SystemTemplate] and [\[6,](#page-8-8) TPS-

<span id="page-13-2"></span>**[SWS\_E2EXf\_00161]** dThe E2E transformer defined in this document shall be used

3. and the attribute transformerClass of the TransformationTechnology is set to

14 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

1. the attribute protocol of the TransformationTechnology is set to E2E

Currently, the following inter-ECU communication functions are supported:

2. and the attribute version of the TransformationTechnology is set to 1.0.0

the communicating SWCs whether the data are E2E protected on the bus or not.

E2E transformer invokes E2E Library providing the configuration and state.

<span id="page-14-0"></span>**7.2 Naming for functions and data to be protected by E2E**

former] and defines an unique ID for each transformer function.

• EndToEndTransformationDescription

• EndToEndTransformationISignalProps

• EndToEndTransformationComSpecProps

ComSpec belongs

EndToEndCheck is used.

therefore used in the BswModuleEntrys which represent the C-APIs.

This configuration builds the three stages of transformer configuration:

defines the E2E configuration profiles, valid for several ISignals

attributes of EndToEndTransformationComSpecProps is used.

scription and EndToEndTransformationISignalProps.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

defines the configuration options valid for a specific referenced ISignal

defines the override configuration options valid for the port to which the Receiver

It is possible that there are several software components receiving independently data elements that are created (deserialized) from the same I-PDU. The following cases are

1. Some software components have adjusted/special configuration values, related to the tolerances of the E2E state machine, e.g. bigger tolerances. For this,

2. Some QM software components may not need to E2E-check the data, so the E2E check can be skipped. For this, EndToEndTransformationComSpecProps.disable

<span id="page-14-1"></span>**[SWS\_E2EXf\_00134]** dThe configuration options in EndToEndTransformationCom SpecProps shall have precedence over the options in EndToEndTransformationDe-

Configuration options in EndToEndTransformationComSpecProps override the configuration options in EndToEndTransformationDescription and EndToEndTransformation

<span id="page-14-2"></span>**[SWS\_E2EXf\_00154]** dIf configuration option EndToEndTransformationComSpec Props.disableEndToEndCheck is set for a given <transformerId>, then E2E Transformer shall skip the invocation of the E2E Library - it shall only perform buffer processing (e.g. copying from inputBuffer to buffer). Return value shall be E\_OK.c*[\(RS\\_-](#page-11-1)*

15 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

follows.

possible:

That means:

ISignalProps.

*[E2E\\_08538\)](#page-11-1)*

E2E Transformer functions and structures get the suffix <transformerId>, defined as

The pattern <transformerId> is defined in [SWS\_Xfrm\_00062] of [\[1,](#page-8-3) ASWS Trans-

This name pattern is also used in the names of the E2E transformer's C-APIs and

To support multiple post-build-selectable variants, each configuration has a variant

<span id="page-15-4"></span>**[SWS\_E2EXf\_00090]** dIn case of post-build-selectable configuration, the variants shall be named according to the configuration attribute PredefinedVariant.shortName. This

<span id="page-15-3"></span>**[SWS\_E2EXf\_00089]** dIn case of link-time configuration, there is just one variant, this

Note that all variants that are based on the same TransformationTechnology use the

This also means that all transformers with the same <transformerId> use the same

The functions and state-structures are independent on variants <v> - they depend only on the specific instance of the E2E transformer and therefore on the<transformerId>, whereas config-structures depends on instance (<transformerId>) and configuration

Based on the E2E Transformer configuration (described in [\[5,](#page-8-7) System Template], [\[6,](#page-8-8) Software Component Template] and the generated ECU configuration ( described in [\[1,](#page-8-3) General Specification of Transformers]), the corresponding C structures are generated

<span id="page-15-2"></span>**[SWS\_E2EXf\_00011]** dThe E2E Transformer shall generate the following data struc-

<span id="page-15-5"></span>**[SWS\_E2EXf\_00125]** dThe E2E Transformer shall derive the required number of independent state data resources of types E2E\_PXXProtectStateType, E2E\_PXXCheck StateType, and E2E\_SMCheckStateType to perform E2E Protection within the E2E Transformer module from the number of E2E-protected data uniquely identified with

16 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<v> = PredefinedVariant.shortName.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

All variants have the same E2E-protected data elements.

<span id="page-15-1"></span>**7.3.1 Overall config and state of E2E Transformer**

ture, to store the configuration of E2E Transformer module:

<transformerId>, protected by profile PXX.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

E2EXf\_ConfigStruct\_<v>(of type E2EXf\_ConfigType)c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<v>= emtpy (NULL string).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-15-0"></span>**7.3 Generated structure types**

same E2E profile (e.g. P04).

identifier.

means:

means:

E2E profile.

variant(<v>).

as described below.

<span id="page-16-0"></span>**7.3.2 Config and state of each E2E-protected data**

Transformer, from:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tected by profile PXX, and

<span id="page-16-1"></span>**7.4 Static initialization**

<span id="page-16-2"></span>**7.4.1 Static initialization of config**

• DataIDMode shall be set to

Mode == all16Bit

Mode == alternating8Bit

IDMode == lower8Bit

given ISignal (e.g. length, DataID)

Type shall be initialized according to the following:

check tolerances, with respect to E2E variants.

• DataID = EndToEndTransformationISignalProps.dataID

• DataLength = EndToEndTransformationISignalProps.dataLength

• CRCOffset = EndToEndTransformationDescription.crcOffset

• CounterOffset = EndToEndTransformationDescription.counterOffset

<span id="page-16-4"></span>**[SWS\_E2EXf\_00126]** dThe E2E Transformer shall derive the required number of independent statically initialized configuration objects of types E2E\_PXXConfigType, E2E\_ SMConfigType and (if required) additional information (e.g. the Source ID on client side for profiles P04m, P07m, P08m, P44m) to perform E2E Protection within the E2E

1. the number of E2E-protected data uniquely identified with <transformerId>, pro-

2. the number of configuration variants (post-build selectable only).

Configuration is statically initialized based on the following metamodel classes:

2. EndToEndTransformationISignalProps: definition of a specific protection for a

3. EndToEndTransformationComSpecProps: override of some settings defining the

<span id="page-16-3"></span>**[SWS\_E2EXf\_00048]** dThe generated configuration object of type E2E\_P01Config

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P01\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_ALT if EndToEndTransformationDescription.dataID-

**–** E2E\_P01\_DATAID\_LOW if EndToEndTransformationDescription.data

17 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

1. EndToEndTransformationDescription: definition of E2E variants

**–** E2E\_P01\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

<span id="page-17-1"></span>**[SWS\_E2EXf\_00118]** dThe generated configuration object of type E2E\_P02Config

• MaxDeltaCounterInit = EndToEndTransformationComSpecProps.maxDelta

• MaxNoNewOrRepeatedData = EndToEndTransformationComSpecProps.maxNo NewOrRepeatedData or EndToEndTransformationDescription.maxNoNewOrRe-

• SyncCounterInit = EndToEndTransformationComSpecProps.syncCounterInit or

<span id="page-17-0"></span>**[SWS\_E2EXf\_00087]** dThe generated configuration object of type E2E\_P04Config

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-17-2"></span>**[SWS\_E2EXf\_00119]** dThe generated configuration object of type E2E\_P05Config

18 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

• DataIDList= EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

Counter-1 or EndToEndTransformationDescription.maxDeltaCounter-1

EndToEndTransformationDescription.syncCounterInit.

• Offset = EndToEndTransformationDescription.offset

EndToEndTransformationDescription. syncCounterInit.

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

Type shall be initialized according to the following (one-to-one mapping):

Type shall be initialized according to the following:

Mode == nibble

peatedData

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

peatedData

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-18-0"></span>**[SWS\_E2EXf\_00120]** dThe generated configuration object of type E2E\_P06Config

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-18-1"></span>**[SWS\_E2EXf\_00163]** dThe generated configuration object of type E2E\_P07Config

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-18-2"></span>**[SWS\_E2EXf\_00177]** dThe generated configuration object of type E2E\_P08Config

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

19 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

• Offset = EndToEndTransformationDescription.offset

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-19-0"></span>**[SWS\_E2EXf\_00162]** dThe generated configuration object of type E2E\_P11Config

• DataIDNibbleOffset = EndToEndTransformationDescription.dataIdNibbleOffset

**–** E2E\_P11\_DATAID\_BOTH if EndToEndTransformationDescription.dataID-

**–** E2E\_P11\_DATAID\_NIBBLE if EndToEndTransformationDescription.dataID-

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-19-1"></span>**[SWS\_E2EXf\_00164]** dThe generated configuration object of type E2E\_P22Config

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-19-2"></span>**[SWS\_E2EXf\_00178]** dThe generated configuration object of type E2E\_P04mConfig

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

20 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Type shall be initialized according to the following (one-to-one mapping):

• DataLength = EndToEndTransformationISignalProps.dataLength

• CRCOffset = EndToEndTransformationDescription.crcOffset

or EndToEndTransformationDescription.maxDeltaCounter

• DataIDList = EndToEndTransformationISignalProps.dataID (array)

• DataLength = EndToEndTransformationISignalProps.dataLength

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

• Offset = EndToEndTransformationDescription.offset

• DataIDMode shall be set to

Mode == all16Bit

Mode == nibble

Type shall be initialized according to the following:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• CounterOffset = EndToEndTransformationDescription.counterOffset

• DataID = EndToEndTransformationISignalProps.dataID

<span id="page-20-1"></span>**[SWS\_E2EXf\_00179]** dThe generated configuration object of type E2E\_P07mConfig

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-20-2"></span>**[SWS\_E2EXf\_00204]** dThe generated configuration object of type E2E\_P08mConfig

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-20-3"></span>**[SWS\_E2EXf\_00205]** dThe generated configuration object of type E2E\_P44mConfig

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-20-0"></span>**[SWS\_E2EXf\_00176]** dThe generated configuration object of type E2E\_P44Config

• MinDataLength = EndToEndTransformationISignalProps.minDataLength

• MaxDataLength = EndToEndTransformationISignalProps.maxDataLength

21 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

or EndToEndTransformationDescription.maxDeltaCounter

Type shall be initialized according to the following (one-to-one mapping):

• DataID = EndToEndTransformationISignalProps.dataID

• Offset = EndToEndTransformationDescription.offset

EndTransformationDescription.windowSize

EndToEndTransformationDescription.minOkStateInit

or EndToEndTransformationDescription.maxErrorStateInit

Valid or EndToEndTransformationDescription.maxErrorStateValid

valid or EndToEndTransformationDescription.minOkStateInvalid

were instantiated in above requirements of this section.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Contrary to config structures, state structures do not depend on variants (<v>).

<span id="page-21-1"></span>**[SWS\_E2EXf\_00023]** dIn all E2E Transformer variants, the generated state objects may be left uninitialized (i.e. without providing explicit initialization values).c*[\(RS\\_E2E\\_-](#page-11-1)*

22 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Invalid or EndToEndTransformationDescription.maxErrorStateInvalid

EndToEndTransformationDescription.minOkStateValid

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

<span id="page-21-0"></span>**7.4.2 Static Initialization of state**

or EndToEndTransformationDescription.maxDeltaCounter

Type,shall be initialized according to the following (one-to-one mapping):

• MaxDeltaCounter = EndToEndTransformationComSpecProps.maxDeltaCounter

<span id="page-21-2"></span>**[SWS\_E2EXf\_00088]** dThe generated config structure of type E2E\_SMConfig

• WindowSize = EndToEndTransformationComSpecProps.windowSize or EndTo

• MinOkStateInit = EndToEndTransformationComSpecProps.minOkStateInit or

• MaxErrorStateInit = EndToEndTransformationComSpecProps.maxErrorStateInit

• MinOkStateValid = EndToEndTransformationComSpecProps.minOkStateValid or

• MaxErrorStateValid = EndToEndTransformationComSpecProps.maxErrorState

• MinOkStateInvalid = EndToEndTransformationComSpecProps.minOkStateIn-

• MaxErrorStateInvalid = EndToEndTransformationComSpecProps.maxErrorState

<span id="page-21-3"></span>**[SWS\_E2EXf\_00096]** dThe configuration object E2EXf\_ConfigStruct\_<v> (see SWS\_ E2EXf\_00011) shall be initialized to contain or to reference the config structures that

<span id="page-22-0"></span>**7.5 Runtime initialization by E2EXf\_Init() function**

according to SWS\_E2EXf\_00130.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

corresponding E2E\_PXXProtectInit() methods,

corresponding E2E\_PXXCheckInit() methods,

corresponding E2E\_SMCheckInit() methods.

initialize the E2E transformer for a driving cycle.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

module initialization state shall be set to FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

via a call to E2EXf\_Init(). Otherwise, it is set to FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-22-2"></span>**7.5.2 Runtime initialization of State**

lows:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

former.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-22-3"></span>**7.6 Normal operation**

*[E2E\\_08538\)](#page-11-1)*

<span id="page-22-1"></span>**7.5.1 Runtime selection of configuration (post-build variant only)**

<span id="page-22-5"></span>**[SWS\_E2EXf\_00024]** dIn post-build-selectable variant, E2EXf\_Init() shall check that Config pointer (received as function parameter) points to one of the configuration variants E2EXf\_ConfigStruct\_<v>.If this is the case, then E2EXf\_Init() shall select the passed configuration variant, and it shall set the module initialization state to TRUE

<span id="page-22-4"></span>**[SWS\_E2EXf\_00021]** dThe E2EXf\_Init() function shall initialize the following external state data resources managed by E2E transformer (see SWS\_E2EXf\_00125) as fol-

• Initialization of state data resources of type E2E\_PXXProtectStateType by calling

• Initialization of state data resources of type E2E\_PXXCheckStateType by calling

• Initialization of state data resources of type E2E\_SMCheckStateType by calling

<span id="page-22-9"></span>**[SWS\_E2EXf\_00158]** dThe E2EXf\_Init() function shall initialize the internal state data resources of E2E functions forward, protect check and state machine of E2E trans-

<span id="page-22-10"></span>**[SWS\_E2EXf\_00159]** dIn case of post-build configuration, E2EXf\_Init() function shall

<span id="page-22-6"></span>**[SWS\_E2EXf\_00130]** dThe E2E Transformer shall maintain a boolean information (Initialization state) that is only set to TRUE, if the module has been successfully initialized

<span id="page-22-7"></span>**[SWS\_E2EXf\_00132]** dIn case of deinitialization (invocation of E2EXf\_DeInit()), the

<span id="page-22-8"></span>**[SWS\_E2EXf\_00133]** dIf the E2E Transformer has not been correctly initialized (which means that E2EXf\_Init() was not successfully called before), then all generated E2E Transformer APIs shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_-](#page-11-1)*

23 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-23-0"></span>**7.6.1 In-place processing and out-of-place processing**

This is configured by binary setting BufferProperties.inPlace.

place means that there is one input buffer and a separate output buffer.

E2E Transformer functions work using in-place processing or out-of-place processing.

In-place means that one buffer is used by a transformer both as input and as output. In-place processing has a performance advantage (less copying, less buffers).Out-of-

24 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2EXf\_<transformerId> ([forwardedCode], [extractProtocolHeaderFields], [csTransactionHandle], buffer, bufferLength, [inputBuffer], inputBufferLength)

[FALSE]

-- 

-- 

-- 

-- 

!#\$%&

!#\$%&(

prot\_ret = E2EXf\_handling \_PXXm\_server

E2EXf\_set\_response\_counter

[TRUE]

prot\_ret = E2E\_PXXProtect () (::)

 

 

E2EXf\_store\_request\_counter

prot\_ret = E2E\_PXXProtect () (::)

[TRUE]

[FALSE]

PortPrototype == PPortPrototype

prot\_ret = E2EXf\_handling \_PXXm\_client

ret = E\_SAFETY\_HARD\_RUNTIMEERROR

checksOk =E2EXf\_input\_checks

Copy buffer / Header according to upperHeaderBitsToShift and headerLength

[FALSE]

[FALSE]

\*bufferLength = inputBufferLength + BufferProperties.headerLength/8u

[TRUE]

E2EXf\_handling\_P01\_P02

return ret

**Figure 7.1: E2EXf\_<transformerId>function overview**

The figure above provides an activity diagram of the functionality provided by the API

25 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

ret = E2E\_E\_OK WriteVariable

[TRUE]

prot\_ret == E2E\_E\_OK

-- 

 

prot\_ret == E2E\_E\_OK

[TRUE] [FALSE]

WriteVariable

WriteVariable

checksOk == TRUE

prot\_ret = E2E\_PXXProtect () (::)

[FALSE]

 ! "-

PortInterface == SenderReceiverInterface

[TRUE]

'& "-

-- 

[FALSE]

Parameter [forwardedCode] is given

!#\$%&

[TRUE]

prot\_ret = E2E\_PXXForward (..., Checkstatus, ...) (::)

function E2EXf\_<transformerId>.

Checkstatus = E2EXf\_MapCodeToStatus (forwardedCode) (::)

) " \$%%\*% %% +( ,%& -- ,% -.- /0 \$ , !

!#\$%&(

-- 

"-

"-

<span id="page-24-0"></span>**7.6.2 E2EXf\_<transformerId>(protect-function)**

<span id="page-25-1"></span>**[SWS\_E2EXf\_00020]** dThe function E2EXf\_<transformerId> shall be generated for each sent E2E-protected data element and each protected C/S operation (<trans-

> ok = E2EXf\_input \_checks\_PXXm

ok == TRUE

[FALSE]

return FALSE return TRUE return FALSE

**Figure 7.2: E2EXf\_input\_checks()**

<span id="page-25-2"></span>**[SWS\_E2EXf\_00102]** dIn-place E2EXf\_<transformerId> shall perform the following

(buffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

26 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[TRUE]

[FALSE]

[FALSE]

buffer == NULL

[FALSE]

[TRUE]

[FALSE]

[FALSE]

(inputBuffer == NULL) ||

[TRUE]

bufferLength == NULL

[TRUE]

-- 

(inputBuffer != NULL && inputBufferLength <

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

 

 

 

-- 

-- 

formerId>).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-25-0"></span>**7.6.2.1 E2EXf\_input\_checks**

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

-- 

-- 

1. (buffer == NULL)

2. bufferLength == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tion.upperHeaderBitsToShift/8u)

||

(buffer == NULL) ||

 

[TRUE]

[FALSE]

[TRUE]

two precondition checks, without continuing further processing:

 

InPlace == TRUE

[TRUE]

bufferLength == NULL

(buffer != NULL && inputBufferLength <

<span id="page-26-0"></span>**[SWS\_E2EXf\_00106]** dOut-of-place E2EXf\_<transformerId> shall perform the follow-

(inputBuffer != NULL && inputBufferLength < EndToEndTransformationDescrip-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

<span id="page-26-1"></span>**[SWS\_E2EXf\_00180]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> shall perform the following additional pre-

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

extractPrtocolHeaderFields == NULL

[FALSE]

csTransactionHandle == NULL

Profile == PXXm

[TRUE]

return [FALSE] return [TRUE]

[TRUE]

[FLASE]

**Figure 7.3: E2EXf\_input\_checks\_PXXm()**

Note that the function E2EXf\_<transformerId>can be realized by a plain function or a macro (implementation-specific). The functions E2EXf\_<transformerId> may call some

27 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[TRUE]

[FALSE]

ing three precondition checks, without continuing further processing:

1. (inputBuffer == NULL)

2. bufferLength == NULL

3. buffer == NULL

tion.upperHeaderBitsToShift/8u)

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

condition checks, without continuing further processing:

1. extractProtocolHeaderFields == NULL

2. csTransactionHandle == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

internal common functions.

||

<span id="page-27-1"></span>**[SWS\_E2EXf\_00108]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift > 0), in-place E2EXf\_<transformerId> shall copy the amount upper HeaderBits ToShiftbits, in parameter buffer, with starting offset of BufferProperties.headerLength, in direction left by "distance" of BufferProperties.headerLength.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-27-4"></span>**Figure 7.4: Buffer Handling of E2E\_Transformer\_<transformerID>**

[Figure](#page-27-4) [7.4](#page-27-4) illustrates the buffer handling done by API function E2EXf\_<transformer

<span id="page-27-2"></span>**[SWS\_E2EXf\_00109]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift > 0), out-of-place E2EXf\_<transformerId> shall copy the first upper HeaderBits ToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer (i.e. starting with offset upperHeaderBitsToShift) to parameter buffer starting with the destination offset of (upperHeaderBitsToShift+ BufferProperties.headerLength).c*[\(RS\\_-](#page-11-1)*

<span id="page-27-3"></span>**[SWS\_E2EXf\_00115]** dIf (EndToEndTransformationDescription.upperHeaderBitsTo Shift == 0), out-of-place E2EXf\_<transformerId> shall copy inputBuffer to buffer starting with the destination offset of BufferProperties.headerLength.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

28 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-27-0"></span>**7.6.2.2 Copy Buffer/Header**

Id>for In-Place.

*[E2E\\_08538\)](#page-11-1)*

<span id="page-28-1"></span>**Figure 7.5: Header Shift Out of Place**

[Figure](#page-28-1) [7.5](#page-28-1) illustrates the buffer handling done by API function E2EXf\_<transformer

<span id="page-28-0"></span>**[SWS\_E2EXf\_00111]** dE2EXf\_<transformerId> shall set \*bufferLength = inputBuffer

29 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Length + BufferProperties.headerLength/8.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Id>for Out-of-place.

Profile == P01 || Profiel == P02

continue transformation

[FALSE]

[FALSE]

**Figure 7.6: E2EXf\_handling\_P01\_P02**

<span id="page-29-1"></span>**[SWS\_E2EXf\_00139]** dFor PXX = 01 or 02, the function E2EXf\_<transformerId>() shall

If (\*bufferLength != config->DataLength/8), then the function shall return E\_SAFETY\_ HARD\_RUNTIMEERROR, i.e. without calling an E2E Library function.c*[\(RS\\_E2E\\_-](#page-11-1)*

Explicit length checks are only required for profiles 01 and 02, since the remaining profiles contain a input validation function. Because of this there is no need to check if

In case SOME/IP based transformer is used, the E2E header of profile 1, 2, 11 and 22 are extended by 2 bytes. The extension is done by filling up unused nibble (4 bits) with 0xF. E2E header, when used with SOME/IP, is always a consecutive block of bits, so the empty position is always the same: it is the high nibble of the byte after the CRC

<span id="page-29-2"></span>**[SWS\_E2EXf\_00155]**{DRAFT} dIf (((PXX = 01 &&dataIDMode != nibble) || (PXX == 02) || (PXX = 11 &&dataIDMode != nibble) || (PXX == 22)) && BufferProperties.header Length == 16 [bits]), the function E2EXf\_<transformerId>() shall, before calling E2E\_ PXXProtect() or E2E\_PXXForward(), set 0xF in buffer at the bit offset (EndToEndTransformationDescription.crcOffset+12 for profiles P01 and P11 and EndToEndTransforma-

30 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

tionDescription.offset+12 for profiles P02 and P22).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

perform a check of the \*bufferLength (after the computation of \*bufferLength):

<span id="page-29-0"></span>**7.6.2.3 E2EXf\_handling\_P01\_P02**

*[08538\)](#page-11-1)*

byte:

\*bufferLength != config->DataLength/8

the calculation of bufferLength did overflow.

-- 

> return E\_SAFETY\_HARD\_RUNTIMEERROR

[TRUE]

 

[TRUE]

-- 

requestCounter = state->Counter -1

WriteVariable

Profile == 2 || Profile == 22

[TRUE] [FALSE]

**Figure 7.7: E2EXf\_store\_request\_counter**

When the Client receives the response of the server, the counter of the message shall be the same as the counter of the request. Therefore, requestCounter is used as an

<span id="page-30-2"></span>**[SWS\_E2EXf\_00170]** dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P02 or P22, state->Counter shall be stored to as requestCounter to be accessed by the E2EXf\_Inv\_<transformerId> for checking the

<span id="page-30-3"></span>**[SWS\_E2EXf\_00171]** dIf E2EXf\_<transformerId> is used in a Client-Server Communication on the client-side and Profile is P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m, P44m state->Counter -1 shall be stored as requestCounter to be accessed by the E2EXf\_Inv\_<transformerId> for checking the response.c*[\(RS\\_E2E\\_-](#page-11-1)*

The Check function needs to access the counter value of the request in order to compare it to the counter value of the response from the server. If the counters do not

<span id="page-30-4"></span>**[SWS\_E2EXf\_00181]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as parameters.c*[\(RS\\_E2E\\_-](#page-11-1)*

31 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-30-0"></span>**7.6.2.4 E2EXf\_store\_request\_counter**

-- 

input to the check function.

response.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

match, an error occurred at the server.

<span id="page-30-1"></span>**7.6.2.5 E2EXf\_handling\_PXXm**

*[08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

requestCounter = state- >Counter

WriteVariable

 

<span id="page-31-0"></span>**[SWS\_E2EXf\_00182]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the client-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named messageType, and the address of a local variable named messageResult as

<span id="page-31-1"></span>**[SWS\_E2EXf\_00183]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEER-

<span id="page-31-2"></span>**[SWS\_E2EXf\_00184]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see SWS\_E2EXf\_00126).c*[\(RS\\_-](#page-11-1)*

Profile == PXXm

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult)(::)

[TRUE]

[FALSE]

sourceID = config->sourceID

[TRUE]

return E2E\_E\_OK

WriteVariable

**Figure 7.8: E2EXf\_handling\_PXXm\_client**

<span id="page-31-3"></span>**[SWS\_E2EXf\_00185]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the buffer, the bufferLength, the address of local messageType variable, and the address of a local messageResult variable as parameters.c*[\(RS\\_E2E\\_-](#page-11-1)*

<span id="page-31-4"></span>**[SWS\_E2EXf\_00186]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_<transformerId> on the server-side shall call the extractProtocolHeaderFields() function passing the inputBuffer, the inputBufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

32 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

return E2E\_E\_NOT\_OK ok = E\_OK

parameters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

ROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[E2E\\_08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-32-0"></span>**[SWS\_E2EXf\_00187]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEER-

<span id="page-32-1"></span>**[SWS\_E2EXf\_00188]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable sourceID to the value of the e2eSourceId element of the csTransactionHandle.c

<span id="page-32-2"></span>**[SWS\_E2EXf\_00189]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_<transformerId> on the server-side shall set a local variable named requestCounter to the value of the e2eCounter element of the csTransac-

> ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult)(:: )

[TRUE]

sourceID = csTransactionHandle- >e2eSourceId

[TRUE]

requestCounter = csTransactionHandle->e2eCounter

return

**Figure 7.9: E2EXf\_handling\_PXXm\_server**

33 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

ok = E\_OK

Profile == PXXm

WriteVariable

WriteVariable

return E2E\_E\_OK

E2E\_E\_NOT\_OK

ROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

tionHandle.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

-- 

state->Counter = receivedRequestCounter

WriteVariable

 

<span id="page-33-0"></span>**7.6.2.6 E2EXf\_set\_response\_counter**

-- 

-- 

 

 

state->Counter = receivedRequestCounter-1

WriteVariable

 

-- 

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

are handled synchronously.

state-1 contains the sent counter of the message.

fetch receivedRequestCounter

[TRUE] [FALSE]

**Figure 7.10: E2EXf\_set\_response\_counter**

<span id="page-33-1"></span>**[SWS\_E2EXf\_00165]** dIf E2E-Transformer is used for a response in a Client-Server Communication and Profile is P02 or P22 the sequence counter used for protecting

Note: Using receivedRequestCounter-1 for Profiles P02 and P22 is motivated by the fact that the Protect() and Forward() functions of this profile increment the counter prior

<span id="page-33-2"></span>**[SWS\_E2EXf\_00166]** dIf E2E-Transformer is used in a Client-Server Communication and Profile is P01, P04, P04m, P05, P06, P07, P07m, P08, P08m, P11, P44 or P44m the sequence counter for protecting the response shall be set to requestCounter.c

Implementation Hint for profiles different from P04m, P07m, P08m and P44m Serverside: Access E2E\_PXXCheckStateType\* State, of the corresponding E2EXf\_Inv inside the E2EXf call to get the last requestCounter for this Client-Server-Communication, this only works under the assumption connected Request-Response of a Client-Server-Call

Implementation Hint Client-side: The protect functions counter can be read out by the E2EXf\_Inv by accessing the E2E\_PXXProtectStateType\* State of the E2EXf. This only works if the Client sends a Client/Server request and waits for the response of the server. If not, some counter buffer would be required. In case of Profile P01, P04, P05, P06, P07, P08, P11, P44, P04m, P07m, P08m or P44m : the counter of the protect

34 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

the response shall be set to requestCounter -1.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

to adding it to the message/including it in the CRC calculation.

Profile == 02 || Profile == 22

The function E2EXf\_MapCodeToStatus() maps the forwardedCode of type Std\_TransformerForwardCode from Rte\_Write (SWS\_Rte\_01071), Rte\_Send (SWS\_Rte\_01072), Rte\_IWrite (SWS\_Rte\_03744) and Rte\_IWriteRef (SWS\_Rte\_05509) to a generic check status of type E2E\_PCheckStatusType,

<span id="page-34-4"></span>**[SWS\_E2EXf\_00208]** dThe function E2EXf\_MapCodeToStatus shall return the values

**forwardedCode CheckStatus** E\_OK E2E\_P\_OK E\_SAFETY\_INVALID\_REP E2E\_P\_REPEATED E\_SAFETY\_INVALID\_SEQ E2E\_P\_WRONGSEQUENCE E\_SAFETY\_INVALID\_CRC E2E\_P\_ERROR **Table 7.1: Check Status Mapping of forwardedCode**

<span id="page-34-2"></span>**[SWS\_E2EXf\_00107]**{DRAFT} dIf DataTransformationStatusForwarding is set to no TransformerStatusForwarding and PXX is P01 ,P02 ,P04 ,P05 ,P06 ,P07 ,P08 ,P11 ,P22 or P44, the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function the appropriate Config and State structures (see [SWS\_ E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P08 ,P11 ,P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109,

<span id="page-34-3"></span>**[SWS\_E2EXf\_00190]** dIf DataTransformationStatusForwarding is set to noTransformerStatusForwarding and PXX = P04m, P07m, P08m or P44m the function E2EXf\_<transformerId>() shall invoke E2E\_PXXProtect(), passing to that function:

<span id="page-34-0"></span>**7.6.2.7 E2EXf\_MapCodeToStatus**

<span id="page-34-1"></span>**7.6.2.8 E2EXf Data Transformation**

E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

which can be used by E2E\_PXXForward() function.

<span id="page-34-5"></span>depending on the value of forwardedCode:c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• the appropriate Config structure (see [SWS\_E2EXf\_00125]),

• the appropriate State structure (see [SWS\_E2EXf\_00126]),

• the local variables sourceID, messageType, and messageResult

• buffer + EndToEndTransformationDescription.upperHeaderBitsToShift

• bufferLength - EndToEndTransformationDescription.upperHeaderBitsToShift

Hereby buffer and bufferLength were updated according to the above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109, SWS\_E2EXf\_00115, SWS\_

35 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Note: Modifying the start and the length of the buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_PXXPro-

<span id="page-35-1"></span>**[SWS\_E2EXf\_00168]**{DRAFT} dIf DataTransformationStatusForwarding is set to transformerStatusForwarding and PXX is P01, P02, P04, P05, P06, P07, P08, P11, P22 or P44 the function E2EXf\_<transformerId>() shall invoke E2E\_PXXForward(), passing to that function the appropriate Config and State structures (see [SWS\_ E2EXf\_00125] and [SWS\_E2EXf\_00126]) that are associated with <transformerId>, as well as buffer and bufferLength (only for P04, P05, P06, P07, P08, P11, P22 and P44) that were updated in above requirements SWS\_E2EXf\_00108, SWS\_E2EXf\_00109,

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

<span id="page-35-0"></span>**[SWS\_E2EXf\_00018]**{DRAFT} dIn case E2E\_PXXProtect() or E2E\_PXXForward() returns E2E\_E\_OK, then E2EXf\_<transformerId> shall return E\_OK, otherwise E2EXf\_<transformerId> shall return E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_-](#page-11-1)*

36 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

tect().

SWS\_E2EXf\_00115, SWS\_E2EXf\_00111.

ing E2E status (see [Table](#page-34-5) [7.1\)](#page-34-5).

Component Template [11].

E2EXf\_00111.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

ward().

*[E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-36-0"></span>**7.6.3 E2EXf\_Inv\_<transformerId>(check-function)**

**Figure 7.11: E2EXf\_Inv\_<transformerId>function overview**

The figure above provides an activity diagram of the functionality provided by the API

37 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

function E2EXf\_Inv\_<transformerId>.

(inputBuffer == NULL && inputBufferLength != 0) || (inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

[TRUE]

 

 

 

bufferLength == NULL

[TRUE]

-- 

[TRUE]

-- 

-- 

[FALSE]

[FALSE]

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

<span id="page-37-1"></span>**[SWS\_E2EXf\_00025]** dThe function E2EXf\_Inv\_<transformerId> shall be generated for each received E2E-protected data element and each protected C/S operation

> InPlace == TRUE

> > buffer == NULL

return TRUE

**Figure 7.12: E2EXf\_Inv\_input\_checks**

<span id="page-37-2"></span>**[SWS\_E2EXf\_00105]** dIn-place E2EXf\_Inv\_<transformerId> shall perform the follow-

(buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u + End

38 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[TRUE]

ok = E2EXf\_Inv \_input\_checks \_PXXm

[FALSE]

[FALSE] [TRUE]

ok

return FALSE

[FALSE]

retrun FALSE

ing two precondition checks, without continuing further processing:

ToEndTransformationDescription.upperHeaderBitsToShift/8u)

1. (buffer == NULL && inputBufferLength != 0)

||

(<transformerId>).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-37-0"></span>**7.6.3.1 E2EXf\_Inv\_input\_checks**

EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

bufferLength == NULL

 

[TRUE]

[TRUE]

 

[FALSE]

[FALSE]

(buffer == NULL && inputBufferLength != 0) || (buffer != NULL && inputBufferLength < BufferProperties.headerLength/8u +

> --

> > --

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

<span id="page-38-0"></span>**[SWS\_E2EXf\_00103]** dOut-of-place E2EXf\_Inv\_<transformerId> shall perform the fol-

(inputBuffer != NULL && inputBufferLength < BufferProperties.headerLength/8u

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

<span id="page-38-1"></span>**[SWS\_E2EXf\_00192]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> shall perform the following additional

If any of above conditions is TRUE, then the function shall return E\_SAFETY\_HARD\_

extractProtocolHeaderFields == NULL

[FALSE]

csTransactionHandle == NULL

return TRUE

**Figure 7.13: E2EXf\_Inv\_input\_checks\_PXXm**

39 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[FALSE]

[TRUE]

[FALSE]

lowing three precondition checks, without continuing further processing:

+ EndToEndTransformationDescription.upperHeaderBitsToShift/8u)

1. (inputBuffer == NULL && inputBufferLength != 0)

precondition checks, without continuing further processing:

Profile == PXXm

[TRUE]

[TRUE]

return FALSE

2. bufferLength == NULL.

||

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

2. If (bufferLength == NULL)

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

1. extractProtocolHeaderFields == NULL

2. csTransactionHandle == NULL.

RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

3. If (buffer == NULL).

leaving buffer with invalid data according to configuration. Hard runtime error must be returned.

data length checks on their own, and are expected to be used with ComXf with fixed length messages (so this scenario is not expected to happen during normal operation).

Depending on the internal state of the E2E state machine, one of the checks

returns an E2E-error.

E\_SAFETY\_HARD\_RUNTIMEERROR cannot perform header copy operation,

E\_SAFETY\_HARD\_RUNTIMEERROR E2E profile 1 and 2 are not performing

Depending on the configuration of the E2EXf regarding buffer operations (in-place and out-of-place), a valid pointer to the output buffer with length parameter too small, may result in a soft or hard error, depending on E2EXf configuration and actual given length.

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

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• Config,

• State,

• Data

function:

data length.

configuration.

Condition Return Value Description

E\_SAFETY\_VALID\_ERR, E\_SAFETY\_NODATA\_ERR, E\_SAFETY\_INIT\_ERR, E\_SAFETY\_INVALID\_ERR

Note that the function E2EXf\_Inv\_<transformerId> may be realized by a plain function,

<span id="page-39-1"></span>**[SWS\_E2EXf\_00140]** dFor PXX = 01 or 02 (i.e. for profile 1 and 2), the out-of-place

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall be set to

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall be set to

<span id="page-39-0"></span>**[SWS\_E2EXf\_00123]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the out-of-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

40 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Concerning pointer to Data: if(inputBuffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass

<span id="page-40-2"></span>**[SWS\_E2EXf\_00141]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place

• variable NewDataAvailable of state object of type E2E\_PXXCheckStateType (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall be set to

• variable NewDataAvailable of state object of type E2E\_PXXCheckState Type (see [SWS\_E2EXf\_00125]) associated with <transformerId> shall be set to

> (Profile == 01 || Profile == 02) && buffer == NULL && inputBufferLength == 0

create 1 Byte variable and use pointer to overwrite buffer

**Figure 7.14: E2EXf\_Inv\_handling\_P01\_P02**

<span id="page-40-1"></span>**[SWS\_E2EXf\_00124]** dFor PXX = 01 or 02 (i.e. for profiles 1 and 2), the in-place function E2EXf\_Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that

41 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[FALSE]

[TRUE]

 

inputBuffer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

FALSE.

TRUE.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

function:

• Config,

• State,

• Data

function E2EXf\_Inv\_<transformerId> shall

<span id="page-40-0"></span>**7.6.3.2 E2EXf\_Inv\_handling\_P01\_P02**

1. If(buffer == NULL and inputBufferLength == 0), then

2. Else if (inputBufferLength == config->DataLength/8), then

3. Else return E\_SAFETY\_HARD\_RUNTIMEERROR.

-- 

Concerning pointer to Data: if(buffer == NULL and inputBufferLength == 0), then it shall pass a pointer to a 1-byte variable of E2E transformer, otherwise it shall pass buffer.c

> (Profile == 01 || Profile == 02) && profileBehavior== PRE\_R4\_2

> > --

**Figure 7.15: E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMxDeltaCounter**

<span id="page-41-1"></span>**[SWS\_E2EXf\_00142]** dIf configuration parameter profileBehavior is PRE\_R4\_2, then for PXX = 01 or 02, E2EXf\_Inv\_<transformerId> () shall set the variable MaxDelta Counter of the state object to the value of variable MaxDeltaCounterInit of the corre-

SWS\_E2EXf\_00123 and SWS\_E2EXf\_00124 either pass the pointer to valid buffer containing the E2E-protected data (in case data is available / is received) or otherwise provide a pointer to a dummy local variable, which is anyway not used by the E2E checks (NewDataAvailable is set to FALSE at the same time). Additionally, the length of the Buffer is checked, which is not done by profiles 1 and 2. It is necessary because the profiles P1 and P2 behave different from the newer profiles 4, 5, 6, 7, 11 and 22. Profile 1 and 2 do not accept a NULL pointer, and they provide a sophisticated dynamic Max DeltaCounter and re-synchronization mechanism different to the less complex checks

However, changes in the legacy profiles 1 and 2 are not done to keep full backwardcompatibility with existing implementations. Therefore, the new configuration parameter profileBehavior configures the E2EXf to reset the MaxDeltaCounter after each call of E2E\_PXXCheck(), and the provided recommended configuration values for MaxNo NewOrRepeatedData and SyncCounterInit together with the different behavior of the mapping function E2E\_PXXMapStatusToSM enforce a common behavior of all profiles

42 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

 

<span id="page-41-0"></span>**7.6.3.3 E2EXf\_Inv\_handling\_P01\_P02\_forceConstantMaxDeltaCounter**

State->MaxDeltaCounter = Config->MaxDeltaCounterInit

WriteVariable

sponding configuration object.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

provided in the newer profiles.

when combined with the E2E state machine.

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-42-1"></span>**[SWS\_E2EXf\_00104]** dFor PXX = 04, 05, 06, 07, 11, 22: the function E2EXf\_

pointer to data:inputBuffer (out-of-place version) or buffer (in-place version).c*[\(RS\\_-](#page-11-1)*

<span id="page-42-2"></span>**[SWS\_E2EXf\_00193]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeader Fields() function passing the buffer, the bufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

<span id="page-42-3"></span>**[SWS\_E2EXf\_00194]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall call the extractProtocolHeader Fields() function passing the inputBuffer, the inputBufferLength, the address of a local variable named messageType, and the address of a local variable named message

<span id="page-42-4"></span>**[SWS\_E2EXf\_00196]** dFor profiles P04m, P07m, P08m and P44m both the inplace and the out-of-place E2EXf\_Inv\_<transformerId> on the client-side shall set a local variable sourceID to the sourceID stored in the configuration (see SWS\_

> checkret = E2E\_PXXCheck() (: :)

[FALSE]

Inv\_<transformerId> shall invoke E2E\_PXXCheck(), passing to that function:

• config,

• state,

*[E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

• data length: inputBufferLength

<span id="page-42-0"></span>**7.6.3.4 E2EXf\_Inv\_handling\_PXXm**

Result as parameters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Profile == PXXm

checkret = E2E\_PXXSourceCheck() (::)

[TRUE]

return checkret

**Figure 7.16: E2EXf\_Inv\_handling\_PXXm\_client**

43 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2EXf\_00126).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-43-0"></span>**[SWS\_E2EXf\_00197]** dFor profiles P04m, P07m, P08m and P44m the in-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeader Fields() function passing the buffer, the bufferLength, the address of local message Type variable, and the address of a local messageResult variable as parameters.c

<span id="page-43-1"></span>**[SWS\_E2EXf\_00198]** dFor profiles P04m, P07m, P08m and P44m the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall call the extractProtocolHeader Fields() function passing the inputBuffer, the inputBufferLength, the address of local messageType variable, and the address of a local messageResult variable as param-

<span id="page-43-2"></span>**[SWS\_E2EXf\_00199]** dIf extractProtocolHeaderFields() returns something different from E\_OK, E2EXf\_Inv\_<transformerId> shall return E\_SAFETY\_HARD\_RUN-

> return E2E\_E\_OK

**Figure 7.17: E2EXf\_Inv\_handling\_PXXm\_server\_pre\_check**

<span id="page-43-3"></span>**[SWS\_E2EXf\_00200]** dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_ Inv\_<transformerId> on the client-side shall invoke E2E\_PXXSourceCheck(), passing

• the local variables messageType, messageResult, and the local variable source

• data length: inputBufferLength - EndToEndTransformationDescription.upper

44 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

[TRUE]

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

ok = E\_OK

[FALSE]

Profile == PXXm

[FALSE]

return E2E\_E\_NOT\_OK

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

to that function:

• config,

• state,

ID

HeaderBitsToShift

• pointer to data:

eters.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

TIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

return E2E\_E\_OK

**Figure 7.18: E2EXf\_Inv\_handling\_PXXCheck\_client**

<span id="page-44-0"></span>**[SWS\_E2EXf\_00201]** dFor PXX = P04m, P07m, P08m and P44m: the function E2EXf\_ Inv\_<transformerId> on the server-side shall invoke E2E\_PXXSinkCheck(), passing to

• the local variables messageType, messageResult, and the address of the local

• data length: inputBufferLength - EndToEndTransformationDescription.upper

**–** inputBuffer + EndToEndTransformationDescription.upperHeaderBitsToShift

**–** buffer + EndToEndTransformationDescription.upperHeaderBitsToShift (in-

45 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

sourceID = config->sourceID

[TRUE]

ok = extractProtocolHeaderFields (buffer/inputBuffer, bufferLength/inputBufferLength, &messageType, &messageResult) (::)

[TRUE]

ok = E\_OK

[FALSE]

return E2E\_E\_NOT\_OK Profile == PXXm

WriteVariable

(out-of-place version) or

place version).

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

that function:

• config,

• state,

variable sourceID

HeaderBitsToShift

(out-of-place version) or

place version).

• pointer to data:

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

checkret = E2E\_PXXCheck() (: :)

[FALSE]

Note: Modifying the start and the length of the inputBuffer/buffer here causes the upper header (e.g., the header added by the SOME/IP transformer) to be omitted from E2E\_

Profile == PXXm

checkret = E2E\_PXXSinkCheck() (: :)

[TRUE]

return checkret

Profile == PXXm

WriteVariable

WriteVariable

**Figure 7.19: E2EXf\_Inv\_handling\_PXXCheck\_server**

<span id="page-45-0"></span>**[SWS\_E2EXf\_00202]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2e SourceId element of the csTransactionHandle to the value of the local variable source

<span id="page-45-1"></span>**[SWS\_E2EXf\_00203]** dFor profiles P04m, P07m, P08m and P44m both the in-place and the out-of-place E2EXf\_Inv\_<transformerId> on the server-side shall set the e2e Counter element of the csTransactionHandle to the value of the local variable received

> csTransactionHandle->e2eSourceId = sourceID

[TRUE]

[FALSE]

csTransactionHandle->e2eCounter = receivedRequestCounter

**Figure 7.20: E2EXf\_Inv\_handling\_PXXm\_server\_post\_check**

46 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

PXXSource/SinkCheck().

ID.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

RequestCounter.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

-- 

state->Counter = requestCounter -1

WriteVariable

 

<span id="page-46-0"></span>**7.6.3.5 E2EXf\_Inv\_set\_check\_counter**

state->LastValidCounter = requestCounter-1

be set to the requestCounter-1.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

WriteVariable

-- 

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

(RS\_E2E\_08538)

Profile == 01 || Profile == 02

[TRUE] [FALSE]

**Figure 7.21: E2EXf\_Inv\_set\_check\_counter**

<span id="page-46-1"></span>**[SWS\_E2EXf\_00172]** dIn case of Client/Server Communication on the client side and Profile is P01 or P02, state->LastValidCounter of E2EXf\_Inv\_<transformer\_Id> shall

<span id="page-46-2"></span>**[SWS\_E2EXf\_00173]** dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22 or P44, P04m, P07m, P08m, P44m state->Counter of E2EXf\_Inv\_<transformerId> shall be set to the requestCounter-1.c

47 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

receivedRequestCounter = state->Counter

WriteVariable

[FALSE]

Profile == 01 || Profile == 02

**Figure 7.22: E2EXf\_Inv\_store\_request\_counter**

<span id="page-47-1"></span>**[SWS\_E2EXf\_00206]** dIn case of Client/Server Communication on the client side and Profile is P01 or P02, the receivedRequestCounter shall be set to state-

<span id="page-47-2"></span>**[SWS\_E2EXf\_00207]** dIn case of Client/Server Communication on the client side and Profile is P04, P05, P06, P07, P08, P11, P22, P44, P04m, P07m, P08m or P44m the receivedRequestCounter shall be set to state->Counter of

This is the counter part for requirements SWS\_E2EXf\_00165 and SWS\_

48 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

>LastValidCounter of E2EXf\_Inv\_<transformerId>.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-47-0"></span>**7.6.3.6 E2EXf\_Inv\_store\_request\_counter**

-- 

--

E2EXf\_00166.

receivedRequestCounter = state->LastValidCounter

WriteVariable [TRUE]

 

E2EXf\_Inv\_<transformerId>.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

-- 

checkStatus = E2E\_P\_ERR

WriteVariable

<span id="page-48-0"></span>**7.6.3.7 E2EXf\_Inv\_handle\_Statemachine**

PortInterface == ClientServerInterface && PortPrototype == RPortPrototype && checkStatus != E2E\_P\_OK

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

set to 0x6.

StatusType.

checkStatus = E2E\_PXXMapStatusToSM (checkret, Status) (::)

[FALSE]

[TRUE]

**Figure 7.23: E2EXf\_Inv\_handle\_Statemachine**

<span id="page-48-2"></span>**[SWS\_E2EXf\_00029]** dThe function E2EXf\_Inv\_<transformerId> shall invoke E2E\_ PXXMapStatusToSM(), passing to that function the return value of E2E\_PXXCheck and the profile's check Status (variable Status of state object of type E2E\_PXXCheck StateType, see [SWS\_E2EXf\_00125]), to obtain the profile-independent check status. For P1/P2 mapping functions, there is an additional call parameter profileBehavior:

• if configuration parameter profileBehavior is R4\_2, then E2E\_PXXMapStatusTo

• if configuration parameter profileBehavior is PRE\_R4\_2, then E2E\_PXXMapSta-

<span id="page-48-1"></span>**[SWS\_E2EXf\_00028]** dThe function E2EXf\_Inv\_<transformerId> shall invoke the E2E\_SMCheck() function, passing to that function the configuration object of type E2E\_SMConfigType (see [SWS\_E2EXf\_00126] and [SWS\_E2EXf\_00088])and state object of type E2E\_SMCheckStateType (see [SWS\_E2EXf\_00125]) that are associated with <transformerId>, plus the profile-independent check status that was com-

• The high nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

49 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

puted by E2E\_PXXMapStatusToSM() in SWS\_E2EXf\_00029.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-48-3"></span>**[SWS\_E2EXf\_00169]** dIf disableEndToEndStateMachine is to TRUE,

SM() shall be invoked with the call parameter profileBehavior = 1

tusToSM() shall be invoked with call parameter profileBehavior = 0

return ret

AUTOSAR CP R22-11

<span id="page-49-0"></span>**[SWS\_E2EXf\_00027]** dIf E2E\_SMCheck() returns E2E\_E\_OK and disableEndToEnd

• the high nibble of the return of the function E2EXf\_Inv\_<transformerId>shall be set to the low nibble of the state of the state machine (member SMState of object of type E2E\_SMStateType that is associated with <transformerId>, see [SWS\_

• The low nibble of the return of the function E2EXf\_Inv\_<transformerId> shall be set to the low nibble of the profile-independent check status of type E2E\_PCheck

If E2E\_SMCheck() does not return E2E\_E\_OK, the return value shall be E\_SAFETY\_

<span id="page-49-1"></span>**[SWS\_E2EXf\_00112]** dIf (buffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), in-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits, in parameter buffer, in direction right by "distance" of

<span id="page-49-2"></span>**[SWS\_E2EXf\_00113]** dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift> 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy the first upper HeaderBitsToShiftbits from inputBuffer to buffer, and then copy the remaining part of inputBuffer skipping E2E header (i.e. starting with offset upperHeader BitsToShift+BufferProperties.headerLength) to parameter buffer starting with the des-

<span id="page-49-4"></span>**[SWS\_E2EXf\_00116]** dIf (inputBuffer != NULL &&EndToEndTransformationDescription.upperHeaderBitsToShift == 0), out-of-place E2EXf\_Inv\_<transformerId> shall copy inputBuffer starting with the offset of BufferProperties.headerLength, to buffer.c*[\(RS\\_-](#page-11-1)*

<span id="page-49-3"></span>**[SWS\_E2EXf\_00114]** dIf inputBufferLength == 0, then E2EXf\_Inv\_<transformerId> shall set \*bufferLength = 0, otherwise it shall set \*bufferLength = inputBufferLength

The case where inputBufferLength is > 0 but shorter than header is covered by [SWS\_

<span id="page-49-5"></span>**[SWS\_E2EXf\_00167]** dIn case of Client/Server-Communication on the server side, if the return value ret equals to E\_SAFETY\_\*\_ERR, the value shall be overwritten to E\_

The handling of E\_SAFETY\_\*\_ERR errors as hard errors creates a TransformerHard ErrorEvent. The intended use of this event is to inform the called SWC, that there was a failed Server-Client Call and possible some Error Handling has to be done. An error response can be created by adding a autonomous error reaction to this TransformerHardErrorEvent. The error response is then created by the RTE and the configured transformer chain without invoking the server application. The return value of

50 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

the transformer is then used as error code of the response. The client can determine if a E2E error occurred at the transmission of the request, by checking the return value. The chosen return value E\_E2E\_HARD\_SAFETY\_ERR aligns with the SOME/IP error code for a general E2E error, for more information see [\[7,](#page-8-9) SOME/IP Protocol Specifi-

<span id="page-50-7"></span>**[SWS\_E2EXf\_00175]** dIn case of Client/Server Communication on the client side, if the E2E\_PXXCheck function returns a value different from E2E\_P\_OK, the status shall be

<span id="page-50-6"></span>**[SWS\_E2EXf\_00148]** dE2EXf\_DeInit() shall set the module initialization state to

The E2E Transformer shall be able to detect the following development errors

API service called with wrong parameter E2EXF\_E\_PARAM 0x03 API service called with invalid pointer E2EXF\_E\_PARAM\_POINTER 0x04

<span id="page-50-4"></span>**[SWS\_E2EXf\_00144]** dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check if a NULL pointer is passed for the ConfigPtr parameter. In this case the remaining function shall not be executed and the function E2EXf\_Init shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default Error

<span id="page-50-5"></span>**[SWS\_E2EXf\_00145]** dIf the XfrmDevErrorDetect switch is enabled and the configuration variant is VARIANT-POST-BUILD, the function E2EXf\_Init shall check the contents of the given configuration set for being within the allowed boundaries. If the function E2EXf\_Init detects an error, then it shall skip the initialization of the E2E Trans-

51 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*Type of error Related error code Error value*

E2EXF\_E\_UNINIT 0x01

E2EXF\_E\_INIT\_FAILED 0x02

cation].

(RS\_E2E\_08538)

<span id="page-50-0"></span>**7.6.4 De-Initialization**

FALSE.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-50-1"></span>**7.7 Error classification**

<span id="page-50-2"></span>**7.7.1 Development Errors**

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

<span id="page-50-3"></span>**[SWS\_E2EXf\_00137]** d

Init

selected

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Tracer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

set to E2E\_P\_ERR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

former, keep the module internal state as uninitialized and it shall report development error code E2EXF\_E\_INIT\_FAILED to the Det\_ReportError service of the Default Error

<span id="page-51-0"></span>**[SWS\_E2EXf\_00146]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the function E2EXf\_DeInit shall check if the E2E transformer is initialized. If not initialized, the function E2EXf\_DeInit shall return without any effect and shall report the error to the Default Error Tracer with the error code E2EXF\_E\_UNINIT.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-51-1"></span>**[SWS\_E2EXf\_00149]** dIf the XfrmDevErrorDetect switch is enabled, the function E2EXf\_GetVersionInfo shall check if a NULL pointer is passed for the VersionInfo parameter. In this case of an error the remaining function E2EXf\_GetVersionInfo shall not be executed and the function E2EXf\_GetVersionInfo shall report development error code E2EXF\_E\_PARAM\_POINTER to the Det\_ReportError service of the Default

<span id="page-51-2"></span>**[SWS\_E2EXf\_00150]** dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, an the error shall be reported to the Default Error Tracer with either value E2EXF\_E\_PARAM (parameter out of range) resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value E\_

<span id="page-51-3"></span>**[SWS\_E2EXf\_00151]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_<transformerId> (see SWS\_E2EXf\_00032) shall check if the E2E Transformer is initialized. In case of an error, the error code E2EXF\_E\_UNINIT shall be reported to the Default Error Tracer and the routine shall return the value E\_SAFETY\_

<span id="page-51-4"></span>**[SWS\_E2EXf\_00152]** dIf the configuration parameter XfrmDevErrorDetect is enabled, all parameters of API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall be checked for being in the allowed range. In case of an error the mode switch shall not be executed, the error shall be reported to the Default Error Tracer with the value E2EXF\_ E\_PARAM resp. E2EXF\_E\_PARAM\_POINTER in case of a pointer argument (NULL pointer) and the routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c

<span id="page-51-5"></span>**[SWS\_E2EXf\_00153]** dIf the configuration parameter XfrmDevErrorDetect is enabled, the API E2EXf\_Inv\_<transformerId> (see SWS\_E2EXf\_00034) shall check if the E2E Transformer is initialized. In case of an error the routine shall not be executed, the error shall be reported to the Default Error Tracer with the error code E2EXF\_E\_UNINIT and the routine shall return the value E\_SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_-](#page-11-1)*

52 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Tracer.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

Error Tracer and return.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

SAFETY\_HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

HARD\_RUNTIMEERROR.c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*[08538\)](#page-11-1)*

<span id="page-52-5"></span>**[SWS\_E2EXf\_00122]** dThe runtime errors detected by the E2EXf\_<transformerId> function shall be reported as return value to the caller (i.e. to RTE).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-52-4"></span>**[SWS\_E2EXf\_00009]** dThe runtime errors detected by E2EXf\_Inv\_<transformerId> function and errors in the protected E2E communication shall be reported as return

There are no production errors reported to DEM by E2E Transformer, because the error information is returned synchronously to the caller (RTE), which is then forwarded to

All Extended Production Errors valid for E2E Transformer are specified in [\[1,](#page-8-3) General

Requirement SWS\_Xfrm\_00071 (XFRM\_E\_MALFORMED\_MESSAGE) is not applica-

53 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

<span id="page-52-0"></span>**7.7.2 Runtime Errors**

<span id="page-52-1"></span>**7.7.3 Transient Faults**

<span id="page-52-2"></span>**7.7.4 Production Errors**

calling software component.

Specification of Transformers].

ble for the E2E-Transformer.

<span id="page-52-3"></span>**7.7.5 Extended Production Errors**

value to the caller (i.e. to RTE).c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

There are no Transient Faults reported by E2E Transformer.

<span id="page-53-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

E2E.h E2E\_P01CheckStateType E2E.h E2E\_P01CheckStatusType E2E.h E2E\_P01ConfigType E2E.h E2E\_P01DataIDMode E2E.h E2E\_P01ProtectStateType E2E.h E2E\_P02CheckStateType E2E.h E2E\_P02CheckStatusType E2E.h E2E\_P02ConfigType E2E.h E2E\_P02ProtectStateType E2E.h E2E\_P04CheckStateType E2E.h E2E\_P04CheckStatusType E2E.h E2E\_P04ConfigType E2E.h E2E\_P04ProtectStateType E2E.h E2E\_P04mCheckStateType E2E.h E2E\_P04mCheckStatusType E2E.h E2E\_P04mConfigType E2E.h E2E\_P04mProtectStateType E2E.h E2E\_P05CheckStateType E2E.h E2E\_P05CheckStatusType E2E.h E2E\_P05ConfigType E2E.h E2E\_P05ProtectStateType E2E.h E2E\_P06CheckStateType E2E.h E2E\_P06CheckStatusType E2E.h E2E\_P06ConfigType E2E.h E2E\_P06ProtectStateType E2E.h E2E\_P07CheckStateType E2E.h E2E\_P07CheckStatusType E2E.h E2E\_P07ConfigType E2E.h E2E\_P07ProtectStateType E2E.h E2E\_P07mCheckStateType E2E.h E2E\_P07mCheckStatusType E2E.h E2E\_P07mConfigType E2E.h E2E\_P07mProtectStateType E2E.h E2E\_P08CheckStateType

E2E.h E2E\_P08CheckStatusType 5

54 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*Module Header File Imported Type*

<span id="page-53-1"></span>**8.1 Imported types**

**[SWS\_E2EXf\_00047]** d

E2E

4

Std\_Types.h Std\_ExtractProtocolHeaderFieldsType

Std\_Types.h Std\_TransformerForwardCode (draft)

55 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

c*()* Furthermore, [\[1,](#page-8-3) ASWS Transformer] defines types which shall be imported.

Std

E2E.h E2E\_P08ConfigType E2E.h E2E\_P08ProtectStateType E2E.h E2E\_P08mCheckStateType E2E.h E2E\_P08mCheckStatusType E2E.h E2E\_P08mConfigType E2E.h E2E\_P08mProtectStateType E2E.h E2E\_P11CheckStateType E2E.h E2E\_P11CheckStatusType E2E.h E2E\_P11ConfigType E2E.h E2E\_P11DataIDMode E2E.h E2E\_P11ProtectStateType E2E.h E2E\_P22CheckStateType E2E.h E2E\_P22CheckStatusType E2E.h E2E\_P22ConfigType E2E.h E2E\_P22ProtectStateType E2E.h E2E\_P44CheckStateType E2E.h E2E\_P44CheckStatusType E2E.h E2E\_P44ConfigType E2E.h E2E\_P44ProtectStateType E2E.h E2E\_P44mCheckStateType E2E.h E2E\_P44mCheckStatusType E2E.h E2E\_P44mConfigType E2E.h E2E\_P44mProtectStateType E2E.h E2E\_PCheckStatusType E2E.h E2E\_SMCheckStateType E2E.h E2E\_SMConfigType E2E.h E2E\_SMStateType

*Module Header File Imported Type*

<span id="page-55-0"></span>**8.2 Type definitions**

<span id="page-55-1"></span>**8.2.1 E2EXf\_ConfigType**

*Kind* Structure

*Available via* E2EXf.h

<span id="page-55-3"></span>**[SWS\_E2EXf\_00026]** d

*Kind* Structure

*Available via* E2EXf.h

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*Name* E2EXf\_ConfigType

<span id="page-55-6"></span>implementation specific *Type* –

<span id="page-55-2"></span>**8.2.2 E2EXf\_CSTransactionHandleType**

*Name* E2EXf\_CSTransactionHandleType

<span id="page-55-5"></span>e2eCounter

e2eSourceId

*Type* uint32 *Comment* E2E Counter

*Type* uint32

*Comment* E2E Source ID

*Description* Transaction handle for the C/S method call. - Used to tunnel the E2E Source ID and the E2E Counter from the request to the response at the server side via the RTE.

56 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*Comment* –

*Description* Parent container for the configuration of E2E Transformer. The content is implementation-specific.

<span id="page-55-4"></span>**[SWS\_E2EXf\_00030]** d

*Elements*

*Elements*

<span id="page-56-0"></span>**8.3 Function definitions**

<span id="page-56-1"></span>**8.3.1 E2EXf\_<transformerId>**

*Service Name* E2EXf\_<transformerId>

*Syntax* uint8 E2EXf\_<transformerId> (

)

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

extractProtocolHeader

*Parameters (out)* bufferLength Used length of the buffer

Fields

[Std\_TransformerForwardCode forwardedCode],

[Std\_ExtractProtocolHeaderFieldsType extractProtocolHeaderFields], [\[const E2EXf\\_CSTransactionHandleType\\*](#page-55-5) csTransactionHandle],

forwardedCode Optional parameter of E2E status forwarded to transformer chain

set to transformerStatusForwarding.

transformer chain. Used for profiles PXXm. csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

transformer.

*Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers

5

57 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

<span id="page-56-2"></span>**[SWS\_E2EXf\_00032]** d

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

c*[\(RS\\_E2E\\_08538\)](#page-11-1)* The return codes of E2EXf\_<transformerId> are specified in Trans-

*Description* Protects the array/buffer to be transmitted, using the in-place transformation.

Function performed successfully.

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

[\[E2EXf\\_CSTransactionHandleType\\*](#page-55-5) csTransactionHandle],

transformer chain. Used for profiles PXXm

*Parameters (inout)* buffer This argument is only an INOUT argument for E2E transformers,

transformer.

5

58 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

stored by the transformer.

inputBuffer This argument only exists for E2E transformers configured for

inputBufferLength This argument holds the length of the transformer's input data (in

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR):

A runtime error occured, safety properties could not be checked

*Return value* uint8 0x00 (E\_OK):

formerTypes, see ASWS Transformer General.

<span id="page-57-0"></span>**8.3.2 E2EXf\_Inv\_<transformerId>**

*Service Name* E2EXf\_Inv\_<transformerId>

)

Fields

*Syntax* uint8 E2EXf\_Inv\_<transformerId> (

uint8\* buffer, uint32\* bufferLength, [const uint8\* inputBuffer], uint32 inputBufferLength

extractProtocolHeader

*Available via* E2EXf.h

<span id="page-57-1"></span>**[SWS\_E2EXf\_00034]** d

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

method call. - Used to tunnel the relevant information (E2E Source ID and E2E Counter) from the request to the response at

the low nibble represents the status of the last E2E check. For the following return codes, please see SWS Transformer

4

bufferLength Used length of the output buffer. *Return value* uint8 The high nibble represents the state of the E2E state machine,

General:

*Parameters (out)*

*Available via* E2EXf.h

<span id="page-58-0"></span>**8.3.3 E2EXf\_Init**

Add the following function:

TransformerTypes, see ASWS Transformer General.

csTransactionHandle Optional pointer to the E2E transaction handle for the C/S

the server side via the RTE. Used for profiles PXXm

0x00 (E\_OK) This means VALID\_OK 0x01 (E\_SAFETY\_VALID\_REP) 0x02 (E\_SAFETY\_VALID\_SEQ) 0x03 (E\_SAFETY\_VALID\_ERR) 0x05 (E\_SAFETY\_VALID\_NND) 0x20 (E\_SAFETY\_NODATA\_OK) 0x21 (E\_SAFETY\_NODATA\_REP) 0x22 (E\_SAFETY\_NODATA\_SEQ) 0x23 (E\_SAFETY\_NODATA\_ERR) 0x25 (E\_SAFETY\_NODATA\_NND) 0x30 (E\_SAFETY\_INIT\_OK) 0x31 (E\_SAFETY\_INIT\_REP) 0x32 (E\_SAFETY\_INIT\_SEQ) 0x33 (E\_SAFETY\_INIT\_ERR) 0x35 (E\_SAFETY\_INIT\_NND) 0x40 (E\_SAFETY\_INVALID\_OK) 0x41 (E\_SAFETY\_INVALID\_REP) 0x42 (E\_SAFETY\_INVALID\_SEQ) 0x43 (E\_SAFETY\_INVALID\_ERR) 0x45 (E\_SAFETY\_INVALID\_NND)

0x77 (E\_SAFETY\_SOFT\_RUNTIMEERROR)

data could be produced nonetheless.

data could be produced. E\_E2E\_HARD\_SAFETY\_ERR

*Description* Checks the received data. If the data can be used by the caller, then the function returns E\_OK.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)* The return codes of E2EXf\_Inv\_<transformerId> are specified in

59 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

A runtime error occured, safety properties could not be checked (state or status cannot be determined) but non-protected output

0xFF (E\_SAFETY\_HARD\_RUNTIMEERROR): A runtime error occured, safety properties could not be checked and no output

post-build-selectable variant. NULL in link-time variant.

<span id="page-59-1"></span>**[SWS\_E2EXf\_00035]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* E2EXf.h

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

<span id="page-59-0"></span>**8.3.4 E2EXf\_DeInit**

<span id="page-59-2"></span>**[SWS\_E2EXf\_00138]** d

*Service ID [hex]* 0x02

*Service Name* E2EXf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* E2EXf.h

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

*Syntax* void E2EXf\_DeInit (

void )

*Description* Deinitializes the E2E transformer.

*Service Name* E2EXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void E2EXf\_Init (

)

[const E2EXf\\_ConfigType\\*](#page-55-6) config

*Parameters (in)* config Pointer to a selected configuration structure, in the

*Description* Initializes the state of the E2E Transformer. The main part of it is the initialization of the E2E

60 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

library state structures, which is done by calling all init-functions from E2E library.

<span id="page-60-0"></span>**8.3.5 E2EXf\_GetVersionInfo**

*Service Name* E2EXf\_GetVersionInfo

*Syntax* void E2EXf\_GetVersionInfo (

*Description* Returns the version information of this module.

)

Std\_VersionInfoType\* versioninfo

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core func-

61 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-60-5"></span>**[SWS\_E2EXf\_00036]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* E2EXf.h

<span id="page-60-1"></span>**8.4 Callback notifications**

<span id="page-60-2"></span>**8.5 Scheduled functions**

<span id="page-60-3"></span>**8.6 Expected interfaces**

<span id="page-60-4"></span>**8.6.1 Mandatory Interfaces**

tionality of the module.

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

None

None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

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

<span id="page-61-0"></span>**[SWS\_E2EXf\_00037]** d

*API Function Header File Description*

E2E\_P01CheckInit E2E.h Initializes the check state

E2E\_P01ProtectInit E2E.h Initializes the protection state.

E2E\_P02CheckInit E2E.h Initializes the check state

E2E\_P02ProtectInit E2E.h Initializes the protection state.

E2E\_P04CheckInit E2E.h Initializes the check state

E2E\_P04mCheckInit E2E.h Initializes the check state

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

62 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

and Data ID.

**Tags:** atp.Status=draft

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

63 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

64 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

65 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

66 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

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

67 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E\_P22ProtectInit E2E.h Initializes the protection state.

E2E\_P44CheckInit E2E.h Initializes the check state.

E2E\_P44mCheckInit E2E.h Initializes the check state

E2E\_P44mProtectInit E2E.h Initializes the protection state.

*API Function Header File Description*

the data can be used for safety-related application, based on history of checks performed by a corresponding E2E\_P0XCheck() function.

4

E2E\_SMCheck E2E.h Checks the communication channel. It determines if

68 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

*API Function Header File Description*

c*[\(RS\\_E2E\\_08538\)](#page-11-1)*

None

None

<span id="page-67-0"></span>**8.6.2 Optional Interfaces**

<span id="page-67-1"></span>**8.6.3 Configurable interfaces**

E2E\_P44ProtectInit E2E.h Initializes the protection state.

E2E\_SMCheckInit E2E.h Initializes the state machine.

E2E

E2E\_Protect( )

<span id="page-68-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>( [<instance>], <data> ,

[<transformerError>])

<span id="page-68-1"></span>**9.1 Protect - E2EXf\_<transformerId>**

«module» Rte

SWC SomeIpXf E2EXf «module»

SomeIpXf\_<transformerId>( )

E2EXf\_<transformreId>( )

**Figure 9.1: E2EXf\_<TransformerID>**

69 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

AUTOSAR CP R22-11

«module» Com

<span id="page-69-0"></span>**9.2 Check - E2EXf\_Inv\_<transformerId>**

«module» Rte

Rte\_Read\_<p>\_<o>([<instance>], <data>, [<transformerError>]): Std\_ReturnType

[ret == E\_OK]:consume data

SWC SomeIpXf E2EXf

SomeIpXf\_Inv\_<transformerId>( ): ser\_ret

E2EXf\_Inv\_<transformerId>( ): e2e\_ret

**Figure 9.2: E2EXf\_Inv\_<TransformerID>**

70 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

AUTOSAR CP R22-11

«module» E2E

E2E\_PXXMapStatusToSM( )

E2E\_CheckSM( )

E2E\_PXXCheck( )

«modu Com

«module» E2E (from E2E)

<span id="page-70-0"></span>**9.3 E2E For Methods**

Client Application «module»

remote method call()

 

RTE\_E\_OK()

--

-

-

   - -

 --

  -

<span id="page-70-1"></span>**9.3.1 E2E Protected Method Call**

  --

Rte (from Rte)

 

SomeIpXf\_<transformerId>()

E\_OK()

result()

E2EXf\_<transformerId>()

«module» SomeIpXf (from SomeIpXf)

«module» E2EXf (from E2EXf)

-

**Figure 9.3: Send E2E Protected Method Call**

The SWC calls a remote method which is executed somewhere else. This is an asynchronous call. The client application is not blocked when the remote method is executed at the remote side. The call by client application is first handled by RTE. This call is E2E protected before it is sent remote where it is executed. So RTE calls the Some Ip transformer for serializing and then the E2E transformer for adding E2E protection.

71 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

The E2E protected message is sent over a network to its destination.

 - -

Send()

 - - - - -

E\_OK()

E2E\_Protect()

AUTOSAR CP R22-11

«module» Com (from Com)

«module» SomeIpXf (from SomeIpXf)

«module» E2E (from E2E)

«module» E2EXf (from E2EXf)

<span id="page-71-0"></span>**9.3.2 Receive E2E Protected Call**

Remote method call(RTE\_ComCBK)

«module» Com (from Com) «module» Rte (from Rte)

alt

Send response message to caller()

[E2E OK] -

[E2E error (f.e. CRC fault)]

 

result()

function is called or not. In case of an E2E error there is no call.

ized and E2E protected before it is sent back.

E2EXf\_<transformerId>()

E2E\_Protect()

E\_OK()

**Figure 9.4: Receive E2E Protected Method Call**

The E2E protected message comes in at COM and is forwarded to RTE. RTE calls E2E transformer to check for E2E errors and then - if there is not E2E error - Some Ip transformer for deserializing. The result of the E2E check decides if the remote

In both cases (E2E error/no E2E error) a response message is set up and also serial-

72 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

SomeIpXf\_<transformerId>()

invoke publisher server(Get()/Set())

E\_OK()

E\_OK()

SomeIpXf\_Inv\_<transformerId>()

E2E\_Check()

Result of E2E check()

E2EXf\_Inv\_<transformerId>()

AUTOSAR CP R22-11

Publisher application

«module» E2E (from E2E)

«module» E2EXf (from E2EXf)

E\_OK()

SomeIpXf\_Inv<transformerId>()

E2E\_Check()

E2E result()

«module» Com (from Com)

E2EXf\_Inv<transformerId>()

E2E result()

**Figure 9.5: Response to an E2E Protected Method Call**

The E2E protected response message comes in at COM and is forwarded to RTE. RTE calls E2E transformer and then SomeIp transformer to check for E2E errors. In case of an E2E error a negative result is provided to client application. So the client application is informed that no valid value is returned from remote. In case of no E2E

73 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

error the client application can use the result values (positive result).

<span id="page-72-0"></span>**9.3.3 Response to an E2E Protected Call**

Rte (from Rte)

Response to remote method call()

 - -

 

Client Application «module»

remote method call()

 

 
 -

 - 

provide negative result()

provide positive result()

-

Timeout()

-

 
 -

alt [E2E error]

[E2E ok]

[timeout]

AUTOSAR CP R22-11

«module» SomeIpXf (from SomeIpXf)

«module» E2E (from E2E)

-

E\_OK()

E2E\_Protect()

 - - 

«module» E2EXf (from E2EXf)

E\_OK()

**Figure 9.6: Send an E2E Protected Event**

Here we have the publisher subscriber pattern. When there was an update of a field then all subscribers shall receive an update message. RTE calls SomeIp transformer (serialization) and E2E transformer for protection. The E2E protected event message

74 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

is sent over network. This procedure is repeated for all subscribers to the field.

An event is be sent to all subscribers. This is done in a loop over all subscribers.

Send()

«module» SomeIpXf (from SomeIpXf)

E2EXf\_<transformerId>()

result()

<span id="page-73-0"></span>**9.4 E2E For Events**

Publisher application

-

 - - - -

 - 

<span id="page-73-1"></span>**9.4.1 Send an E2E Protected Event**

RTE\_send (send event)

E\_OK()

«module» Rte (from Rte)

E\_OK()

SomeIpXf\_<transformerId>()

AUTOSAR CP R22-11

«module» Com (from Com)

«module» E2E (from E2E)

E2E\_result()

Notification of subscriber()

**Figure 9.7: Receive an E2E Protected Event**

The E2E protected event comes in at COM. RTE retrieves the message, calls E2E transformer to check if there was an E2E error and SomeIp Tranformer if there is no E2E error. In case of error the subscriber is not updated, in case of no E2E error the

75 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

E2E\_Check()

«module» E2EXf (from E2EXf)

«module» SomeIpXf (from SomeIpXf)

<span id="page-74-0"></span>**9.4.2 Receive an E2E Protected Event**

Com\_ReceiveSignal()

Rte\_Read(ReceivedSignal)

E\_OK()

RTE\_ComCbk()

alt [E2E error]

[E2E OK] -

subscriber gets the updated value of the field.

 - -

 - 

E\_OK()

SomeIpXf\_<transformerId>()

 

E2E\_result()

E2EXf\_<transformerId>()

«module» Com (from Com) «module» Rte (from Rte)

AUTOSAR CP R22-11

Subscriber application

<span id="page-75-0"></span>**10 Configuration specification**

used for the generation of E2E transformer:

protection, e.g. IDs, counters)

set to E2EXf.c*[\(SRS\\_BSW\\_00159\)](#page-12-0)*

tities).

There is no module specific ECU configuration for E2E Transformer. The following is

1. Options defined in TPS System Template (defining functional options related to

2. Options defined in TPS Software Component template (defining options for spe-

3. Options defined in ASWS Transformer General (Mapping of TransformationTechnology entities of a DataTransformation to the implementing BswModuleEntry en-

<span id="page-75-1"></span>**[SWS\_E2EXf\_00156]** dThe apiServicePrefix of the E2E Transformer's EcuC shall be

76 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer

cific ports that override options defined in TPS System Template)

<span id="page-76-0"></span>**A Not applicable requirements**

tion.c*[\(SWS\\_Xfrm\\_00071\)](#page-12-1)*

<span id="page-76-1"></span>**[SWS\_E2EXf\_NA\_00001]** dThese requirements are not applicable to this specifica-

77 of 77 Document ID 650: AUTOSAR\_SWS\_E2ETransformer