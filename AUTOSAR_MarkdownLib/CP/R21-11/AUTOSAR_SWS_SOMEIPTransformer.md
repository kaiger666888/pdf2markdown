**Document Title** Specification of SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 660

Transformer

**Document Change History**

• Clarification on network

network byte order

• SOME/IP Header encoded in

SOMEIPLegacyStringSerialization • Optional method arguments not

SOMEIPXF\_E\_UNKNOWN\_SERVICE

SOMEIPXF\_E\_UNKNOWN\_METHOD

• Clarification on Interface Version • Clarification on processing order of header fields in AUTOSAR CP

• Introduction on External Trigger

• Clarification on ISignal length of

external trigger event

• Editorial Changes

representation

• Clarification on

supported

• Removed

Events

1 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

and

• Added call/response context to Client

unvailability of optional member in the received serialized byte stream

• sizeOfStringLengthField introduced for the size of the length field for

• sizeOfArrayLengthField introduced for the size of the length field for

• Fixed design issues with E2E communication protection for

• Extended Serialization for Data Structures in SOME/IP with

• Removed \*\_ACK message types

tag/length/value encoding set to valid

implementsSOMEIPStringHandling

SOMEIPTransformationSignalProps)

implementsLegacyStringSerialization

editorial changes; For details please refer to the ChangeDocumentation • Changed Document Status from

• Minor corrections / clarifications /

Final to published

• Constraint added for data type of length field of variable Strings • Added E\_E2E Error to Table 7.11:

• Requirement added in case

• Reworked E2E communication

protection for methods

dynamic length strings

variable size arrays

• Editorial Changes

methods

• replaced

(in class

with

2 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Server requirements

Return Codes

2020-11-30 R20-11

2019-11-28 R19-11

AUTOSAR Release Management

AUTOSAR Release Management

• Checking for length of received

• Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding • Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

• Bugfixes in serialization of strings and data with variable size

• Minor corrections / clarifications /

• Sizes of length fields can be

• Support of union data types • Minor corrections / clarifications /

• External trigger events are

SOME/IP transformer

editorial changes; For details please refer to the ChangeDocumentation

configured independently from each

editorial changes; For details please refer to the ChangeDocumentation

• Size of length fields is configurable

communciated as fire-and-forget

• Autonomous error reactions of

• Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

dynamic length strings

• Signatures improved

other

methods

Initial Release

3 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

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

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Disclaimer**

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-18-0) 19

[7.1 Definition of Identifiers](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Specification of the SOME/IP on-wire format](#page-22-0) . . . . . . . . . . . . . . . 23 [7.2.1 Message Length Limitations](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [7.2.2 Endianess](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3 Header](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3.1 Message ID \[32 bit\]](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.2.3.2 Length \[32 bit\]](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3.3 Request ID \[32 bit\]](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [7.2.3.4 Protocol Version \[8 bit\]](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.2.3.5 Interface Version \[8 bit\]](#page-26-1) . . . . . . . . . . . . . . . . . 27 [7.2.3.6 Message Type \[8 bit\]](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [7.2.3.7 Return Code \[8 bit\]](#page-27-1) . . . . . . . . . . . . . . . . . . . 28 [7.2.3.8 Payload \[variable size\]](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.2.4 Serialization of Parameters and Data Structures](#page-28-1) . . . . . . . 29 [7.2.4.1 Basic Datatypes](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [7.2.4.2 Structured Datatypes \(structs\)](#page-30-1) . . . . . . . . . . . . . 31

[7.2.4.3 Structured Datatypes and Arguments with Identifier](#page-33-0)

5 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[7.2.4.4 Strings](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.4.5 Arrays \(fixed length\)](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [7.2.4.6 Optional Parameters / Optional Elements](#page-46-0) . . . . . . 47 [7.2.4.7 Dynamic Length Arrays / Variable Size Arrays](#page-46-1) . . . . 47 [7.2.4.8 Bitfield](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.4.9 Union / Variant](#page-49-1) . . . . . . . . . . . . . . . . . . . . . 50

[and optional Members](#page-33-0) . . . . . . . . . . . . . . . . . 34

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Related standards and norms](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Related specification](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

[7.3 Protocol specification](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.3.1 Client/Server Communication](#page-52-1) . . . . . . . . . . . . . . . . . . 53 [7.3.2 Sender/Receiver Communication](#page-55-0) . . . . . . . . . . . . . . . . 56 [7.3.3 External Trigger Events](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [7.3.4 Error Handling](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.3.4.1 Return Code](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58

[7.3.4.2 Communication Errors and Handling of Communica-](#page-58-0)

[7.4 Reserved and special identifiers for SOME/IP and SOME/IP-SD.](#page-60-0) . . . 61 [7.5 Error Classification](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.5.1 Development Errors](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.5.2 Runtime Errors](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.5.3 Transient Faults](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.5.4 Production Errors](#page-62-4) . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.5.5 Extended Production Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . 64

[8 API specification](#page-64-0) 65

[9 Sequence diagrams](#page-78-0) 79

[10 Configuration specification](#page-79-0) 80

[A Referenced Meta Classes](#page-80-0) 81

[B Features of SOME/IP not supported by AUTOSAR SOME/IP transformer](#page-102-0) 103

[C Examples](#page-102-1) 103

6 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[C.1 Serialization of a Client/Server Operation](#page-103-0) . . . . . . . . . . . . . . . . . 104 [C.1.1 Client](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [C.1.2 Server](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[8.1 Imported types](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.2 Type definitions](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3 Function definitions](#page-64-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.1 SomeIpXf\\_ExtractProtocolHeaderFields](#page-64-4) . . . . . . . . . . . . 65 [8.3.2 SomeIpXf\\_<transformerId>](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [8.3.3 SomeIpXf\\_Inv\\_<transformerId>](#page-71-0) . . . . . . . . . . . . . . . . 72 [8.3.4 SomeIpXf\\_Init](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.5 SomeIpXf\\_DeInit](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.6 SomeIpXf\\_GetVersionInfo](#page-76-1) . . . . . . . . . . . . . . . . . . . 77 [8.4 Callback notifications](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5 Scheduled functions](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.6 Expected interfaces](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[tion Errors](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . 59

<span id="page-6-0"></span>**1 Introduction and functional overview**

• Provides the features required by automotive use-cases

OSEK) and even embedded devices without operating system

• Is scalable from tiny to large platforms

t/Server communication.

and shall not be used.

nology that:

world

ble

This document specifies the **Scalable service-Oriented MiddlewarE over IP (SOME/IP) Transformer**. This is a transformer which linearizes data with the SOME/IP on-the-wire format and specifies an automotive/embedded mechanism for Clien-

The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong

The basic motivation to specify "yet another Client/Server and Sender/Receiver mechanism" instead of using an existing infrastructure/technology is the goal to have a tech-

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

7 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

The configuration and required data of a service instance another ECU offers shall be called Client-Service-Instance-Entry at the

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Client-Service-Instance-Entry

Service

Transformer that are not included in the [\[1,](#page-8-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

ECU using this service (Client). Field a field represents a status and thus has a valid value at all times

Finding a service instance to send a SOME/IP-SD message in order to find a needed ser-

Method a method, procedure, function, or subroutine that is called/in-

Notifier sends out event message with a new value on change of the

Response a message of the server to the client transporting results of a

Service Instance software implementation of the service interface, which can exist

Service Interface the formal specification of the service including its methods,

8 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Setter a Request/Response call that allows write access to a field.

Getter a Request/Response call that allows read access to a field.

vice instance.

value of the field. Request a message of the client to the server invoking a method

method invocation

events, and fields

SOME/IP Scalable service-Oriented MiddlewarE over IP

voked

SD Service Discovery (see[\[2\]](#page-8-3))

on which getter, setter and notfier act upon.

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-8-3"></span>[2] Specification of Service Discovery

<span id="page-8-5"></span>[4] Specification of Socket Adaptor

<span id="page-8-6"></span>[5] Specification of RTE Software AUTOSAR\_SWS\_RTE

AUTOSAR\_RS\_Features

<span id="page-8-9"></span>[8] Specification of Platform Types

<span id="page-8-10"></span>[9] Software Component Template

<span id="page-8-11"></span>[10] Requirements on Transformer AUTOSAR\_SRS\_Transformer

<span id="page-8-8"></span>[7] System Template

AUTOSAR\_SWS\_ServiceDiscovery

AUTOSAR\_ASWS\_TransformerGeneral

<span id="page-8-4"></span>[3] General Specification of Transformers

AUTOSAR\_SWS\_SocketAdaptor

<span id="page-8-7"></span>[6] Requirements on AUTOSAR Features

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_SWS\_PlatformTypes

http://www.ietf.org/rfc/rfc3629.txt

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-15"></span>[14] General Specification of Basic Software Modules

<span id="page-8-16"></span>[15] General Requirements on Basic Software Modules

9 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-8-13"></span>[12] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

<span id="page-8-14"></span>[13] SOME/IP Protocol Specification

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-12"></span>[11] UTF-8, a transformation format of ISO 10646

**References**

<span id="page-8-2"></span>[1] Glossary

<span id="page-9-0"></span>**3.2 Related standards and norms**

General], which is also valid for SOME/IP Transformer.

and required specification for SOME/IP Transformer.

AUTOSAR provides a General Specification on Transformers [\[3,](#page-8-4) ASWS Transformer

Thus, the specification SWS Transformer General shall be considered as additional

10 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-9-1"></span>**3.3 Related specification**

Not applicable.

<span id="page-10-0"></span>**4 Constraints and assumptions**

For the SOME/IP Transformer all general transformer limitations (see [\[3,](#page-8-4) ASWS Trans-

• a part is currently not implemented in AUTOSAR. This is documented in Ap-

• The processing order of header fields in AUTOSAR CP deviates from the processing order defined in [PRS\_SOMEIP\_00195] (also Figure 4.21: Message Validation and Error Handling in SOME/IP). This deviation is caused by the layered

<span id="page-10-3"></span>**[SWS\_SomeIpXf\_CONSTR\_0001]** dIn accordance with [\[SWS\\_SomeIpXf\\_00245\]](#page-42-0), 2ˆ(8\*sizeof(data type of length field)) shall be larger than the number of elements given by the size indicator multiplied by the size in bytes of each element (i.e., 1 for UTF-8 and 2 for UTF-16) and increased by the size in bytes required by the BOM.c*[\(SRS\\_-](#page-14-0)*

<span id="page-10-4"></span>**[SWS\_SomeIpXf\_CONSTR\_0002]** dSerialization based on the network representation according to [TPS\_SYST\_02136] is currently not supported in combination with structured datatypes and arguments with identifier and optional members, strings, dynamic length arrays / variable size arrays, and unions / variants and shall therefore not

Optional members according to section [7.2.4.3,](#page-33-0) Strings according to section [7.2.4.4.1](#page-39-0) and [7.2.4.4.2,](#page-41-0) Dynamic Length Arrays / Variable Size Arrays according to section

The SOME/IP Transformer can be used for all domain applications when SOME/IP

11 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

The SOME/IP transformer doesn't implement the whole SOME/IP protocol:

• a part is implemented by [\[2,](#page-8-3) SWS Service Discovery]

• a part is implemented by [\[4,](#page-8-5) SWS Socket Adaptor]

<span id="page-10-1"></span>**4.1 Limitations**

former General]) apply.

pendix [B](#page-102-0)

*[Xfrm\\_00101\)](#page-14-0)*

**Note:**

architecture of AUTOSAR CP.

be used in those combinations.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

<span id="page-10-2"></span>**4.2 Applicability to car domains**

[7.2.4.7](#page-46-1) and Unions / Variants according to section [7.2.4.9.](#page-49-1)

Sender/Receiver or Client/Server communication is used.

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

<span id="page-11-3"></span>**5.1.2 Header file structure**

where

BSW\_00103],

Rte\_07594],

The AUTOSAR RTE [\[5,](#page-8-6) SWS RTE] has to exist to execute the transformer.

The source code file structure is defined in the [\[3,](#page-8-4) ASWS Transformer General].

Module Interlink Header file SchM\_<bsnp>\_[<vi>\_<ai>].h.

<vi> is the [vendorId](#page-90-0) of the BSW module and

<span id="page-11-4"></span>**[SWS\_SomeIpXf\_00136]** dThe header file SomeIpXf[\_<Ie>].h shall be the main include file for the SOME/IP transformer and include TransformerTypes.h and its

<Ie> is the optional implementation specific file name extension according [SWS\_-

<bsnp> is the BSW Scheduler Name Prefix according [SWS\_Rte\_07593] and [SWS\_-

12 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<ai> is the vendorApiInfix of the BSW module.c*[\(SRS\\_BSW\\_00346\)](#page-12-1)*

The file TransformerTypes.h contains the general transformer data types.

[\[SWS\\_SomeIpXf\\_00185\]](#page-79-1)

[\[SWS\\_SomeIPxf\\_00184\]](#page-62-5)

[\[SWS\\_SomeIpXf\\_00136\]](#page-11-4)

[\[SWS\\_SomeIpXf\\_00183\]](#page-64-5)

[\[SWS\\_SomeIpXf\\_00180\]](#page-76-2) [\[SWS\\_SomeIpXf\\_00181\]](#page-75-1) [\[SWS\\_SomeIpXf\\_00182\]](#page-76-3)

[\[SWS\\_SomeIpXf\\_00180\]](#page-76-2) [\[SWS\\_SomeIpXf\\_00181\]](#page-75-1) [\[SWS\\_SomeIpXf\\_00182\]](#page-76-3)

[\[SWS\\_SomeIpXf\\_00183\]](#page-64-5)

[\[SWS\\_SomeIpXf\\_00264\]](#page-72-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-74-0) [\[SWS\\_SomeIpXf\\_00266\]](#page-75-2)

<span id="page-12-0"></span>**6 Requirements Tracing**

of these.

The following table references the features specified in [\[6\]](#page-8-7) and links to the fulfillments

AUTOSAR Basic Software shall support a tool based

development errors

Software Modules shall provide at least a basic set of module files

support post-build configuration

Software Modules shall apply a naming rule for enabling/ disabling the

existence of the API

for type, macro and

work on data given

13 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

function

by the Rte

shall provide a function to read out

the version information of a dedicated module implementation

configuration

**Feature Description Satisfied by**

<span id="page-12-8"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-12-2"></span>**[SRS\_BSW\_00337]** Classification of

<span id="page-12-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic

<span id="page-12-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall

<span id="page-12-6"></span>**[SRS\_BSW\_00407]** Each BSW module

<span id="page-12-7"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

<span id="page-12-4"></span>**[SRS\_BSW\_00441]** Naming convention

<span id="page-12-5"></span>**[SRS\_Xfrm\_00001]** A transformer shall

[\[SWS\\_SomeIpXf\\_00206\]](#page-70-0) [\[SWS\\_SomeIpXf\\_00207\]](#page-70-1) [\[SWS\\_SomeIpXf\\_00208\]](#page-70-2) [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1) [\[SWS\\_SomeIpXf\\_00210\]](#page-75-3) [\[SWS\\_SomeIpXf\\_00211\]](#page-75-4) [\[SWS\\_SomeIpXf\\_00296\]](#page-65-0) [\[SWS\\_SomeIpXf\\_00297\]](#page-65-1) [\[SWS\\_SomeIpXf\\_00298\]](#page-65-2) [\[SWS\\_SomeIpXf\\_00299\]](#page-66-1) [\[SWS\\_SomeIpXf\\_00301\]](#page-66-2) [\[SWS\\_SomeIpXf\\_00302\]](#page-66-3) [\[SWS\\_SomeIpXf\\_00303\]](#page-66-4) [\[SWS\\_SomeIpXf\\_00304\]](#page-66-5) [\[SWS\\_SomeIpXf\\_00305\]](#page-66-6) [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6)

[\[SWS\\_SomeIpXf\\_00264\]](#page-72-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-74-0) [\[SWS\\_SomeIpXf\\_00266\]](#page-75-2)

[\[SWS\\_SomeIpXf\\_00001\]](#page-21-1) [\[SWS\\_SomeIpXf\\_00002\]](#page-21-2) [\[SWS\\_SomeIpXf\\_00005\]](#page-22-2) [\[SWS\\_SomeIpXf\\_00006\]](#page-22-3) [\[SWS\\_SomeIpXf\\_00007\]](#page-22-4) [\[SWS\\_SomeIpXf\\_00009\]](#page-22-5) [\[SWS\\_SomeIpXf\\_00010\]](#page-22-6) [\[SWS\\_SomeIpXf\\_00011\]](#page-22-7) [\[SWS\\_SomeIpXf\\_00013\]](#page-23-2) [\[SWS\\_SomeIpXf\\_00015\]](#page-24-1) [\[SWS\\_SomeIpXf\\_00024\]](#page-25-2) [\[SWS\\_SomeIpXf\\_00025\]](#page-26-2) [\[SWS\\_SomeIpXf\\_00026\]](#page-26-3) [\[SWS\\_SomeIpXf\\_00029\]](#page-26-4) [\[SWS\\_SomeIpXf\\_00030\]](#page-26-5) [\[SWS\\_SomeIpXf\\_00031\]](#page-27-2) [\[SWS\\_SomeIpXf\\_00033\]](#page-27-3) [\[SWS\\_SomeIpXf\\_00130\]](#page-60-1) [\[SWS\\_SomeIpXf\\_00131\]](#page-61-0) [\[SWS\\_SomeIpXf\\_00132\]](#page-61-1) [\[SWS\\_SomeIpXf\\_00133\]](#page-61-2) [\[SWS\\_SomeIpXf\\_00134\]](#page-61-3) [\[SWS\\_SomeIpXf\\_00152\]](#page-23-3) [\[SWS\\_SomeIpXf\\_00154\]](#page-25-3)

<span id="page-13-1"></span>**[SRS\_Xfrm\_00002]** A transformer shall

<span id="page-13-2"></span>**[SRS\_Xfrm\_00004]** A transformer shall

<span id="page-13-0"></span>**[SRS\_Xfrm\_00008]** A transformer shall

provide fixed interfaces

support error handling

format

specify its output

14 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[\[SWS\\_SomeIpXf\\_00155\]](#page-26-6) [\[SWS\\_SomeIpXf\\_00156\]](#page-26-7) [\[SWS\\_SomeIpXf\\_00160\]](#page-26-8) [\[SWS\\_SomeIpXf\\_00161\]](#page-27-4) [\[SWS\\_SomeIpXf\\_00163\]](#page-27-5) [\[SWS\\_SomeIpXf\\_00164\]](#page-27-6) [\[SWS\\_SomeIpXf\\_00165\]](#page-28-2) [\[SWS\\_SomeIpXf\\_00166\]](#page-28-3) [\[SWS\\_SomeIpXf\\_00168\]](#page-27-7) [\[SWS\\_SomeIpXf\\_00172\]](#page-23-4) [\[SWS\\_SomeIpXf\\_00212\]](#page-55-1) [\[SWS\\_SomeIpXf\\_00213\]](#page-55-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-46-2) [\[SWS\\_SomeIpXf\\_00235\]](#page-48-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-48-1) [\[SWS\\_SomeIpXf\\_00237\]](#page-49-2) [\[SWS\\_SomeIpXf\\_00238\]](#page-49-3)

[\[SWS\\_SomeIpXf\\_00016\]](#page-29-0) [\[SWS\\_SomeIpXf\\_00017\]](#page-29-1) [\[SWS\\_SomeIpXf\\_00034\]](#page-28-4) [\[SWS\\_SomeIpXf\\_00036\]](#page-30-2) [\[SWS\\_SomeIpXf\\_00037\]](#page-29-2) [\[SWS\\_SomeIpXf\\_00042\]](#page-30-3) [\[SWS\\_SomeIpXf\\_00053\]](#page-38-1) [\[SWS\\_SomeIpXf\\_00054\]](#page-38-2) [\[SWS\\_SomeIpXf\\_00055\]](#page-38-3) [\[SWS\\_SomeIpXf\\_00056\]](#page-38-4) [\[SWS\\_SomeIpXf\\_00057\]](#page-38-5) [\[SWS\\_SomeIpXf\\_00058\]](#page-38-6) [\[SWS\\_SomeIpXf\\_00059\]](#page-39-1) [\[SWS\\_SomeIpXf\\_00060\]](#page-39-2) [\[SWS\\_SomeIpXf\\_00069\]](#page-43-1) [\[SWS\\_SomeIpXf\\_00070\]](#page-45-0) [\[SWS\\_SomeIpXf\\_00072\]](#page-45-1) [\[SWS\\_SomeIpXf\\_00076\]](#page-46-3) [\[SWS\\_SomeIpXf\\_00088\]](#page-50-0) [\[SWS\\_SomeIpXf\\_00098\]](#page-52-2) [\[SWS\\_SomeIpXf\\_00099\]](#page-52-3) [\[SWS\\_SomeIpXf\\_00151\]](#page-21-3) [\[SWS\\_SomeIpXf\\_00169\]](#page-28-5) [\[SWS\\_SomeIpXf\\_00216\]](#page-31-0)

<span id="page-14-0"></span>**[SRS\_Xfrm\_00101]** The SOME/IP

Transformer shall

15 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

define the serialization of atomic and structured data elements into linear

arrays

[\[SWS\\_SomeIpXf\\_CONSTR\\_0001\]](#page-10-3) [\[SWS\\_SomeIpXf\\_CONSTR\\_0002\]](#page-10-4)

16 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[\[SWS\\_SomeIpXf\\_00217\]](#page-31-1) [\[SWS\\_SomeIpXf\\_00218\]](#page-32-0) [\[SWS\\_SomeIpXf\\_00219\]](#page-32-1) [\[SWS\\_SomeIpXf\\_00220\]](#page-44-0) [\[SWS\\_SomeIpXf\\_00221\]](#page-44-1) [\[SWS\\_SomeIpXf\\_00222\]](#page-44-2) [\[SWS\\_SomeIpXf\\_00223\]](#page-44-3) [\[SWS\\_SomeIpXf\\_00224\]](#page-50-1) [\[SWS\\_SomeIpXf\\_00225\]](#page-51-0) [\[SWS\\_SomeIpXf\\_00226\]](#page-51-1) [\[SWS\\_SomeIpXf\\_00227\]](#page-51-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-46-2) [\[SWS\\_SomeIpXf\\_00235\]](#page-48-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-48-1) [\[SWS\\_SomeIpXf\\_00237\]](#page-49-2) [\[SWS\\_SomeIpXf\\_00238\]](#page-49-3) [\[SWS\\_SomeIpXf\\_00239\]](#page-39-3) [\[SWS\\_SomeIpXf\\_00240\]](#page-39-4) [\[SWS\\_SomeIpXf\\_00241\]](#page-39-5) [\[SWS\\_SomeIpXf\\_00242\]](#page-41-1) [\[SWS\\_SomeIpXf\\_00243\]](#page-41-2) [\[SWS\\_SomeIpXf\\_00244\]](#page-40-0) [\[SWS\\_SomeIpXf\\_00245\]](#page-42-0) [\[SWS\\_SomeIpXf\\_00246\]](#page-40-1) [\[SWS\\_SomeIpXf\\_00247\]](#page-42-1) [\[SWS\\_SomeIpXf\\_00248\]](#page-38-7) [\[SWS\\_SomeIpXf\\_00249\]](#page-50-2) [\[SWS\\_SomeIpXf\\_00250\]](#page-51-3) [\[SWS\\_SomeIpXf\\_00251\]](#page-52-4) [\[SWS\\_SomeIpXf\\_00252\]](#page-31-2) [\[SWS\\_SomeIpXf\\_00253\]](#page-32-2) [\[SWS\\_SomeIpXf\\_00254\]](#page-50-3) [\[SWS\\_SomeIpXf\\_00256\]](#page-44-4) [\[SWS\\_SomeIpXf\\_00257\]](#page-44-5) [\[SWS\\_SomeIpXf\\_00258\]](#page-51-4) [\[SWS\\_SomeIpXf\\_00259\]](#page-28-6) [\[SWS\\_SomeIpXf\\_00260\]](#page-28-7) [\[SWS\\_SomeIpXf\\_00262\]](#page-29-3) [\[SWS\\_SomeIpXf\\_00263\]](#page-29-4) [\[SWS\\_SomeIpXf\\_00306\]](#page-30-4) [\[SWS\\_SomeIpXf\\_00307\]](#page-30-5)

[\[SWS\\_SomeIpXf\\_00106\]](#page-52-5) [\[SWS\\_SomeIpXf\\_00107\]](#page-53-0) [\[SWS\\_SomeIpXf\\_00108\]](#page-55-3) [\[SWS\\_SomeIpXf\\_00111\]](#page-57-2) [\[SWS\\_SomeIpXf\\_00112\]](#page-57-3) [\[SWS\\_SomeIpXf\\_00113\]](#page-57-4) [\[SWS\\_SomeIpXf\\_00115\]](#page-58-1) [\[SWS\\_SomeIpXf\\_00120\]](#page-53-1) [\[SWS\\_SomeIpXf\\_00121\]](#page-54-0) [\[SWS\\_SomeIpXf\\_00170\]](#page-57-5) [\[SWS\\_SomeIpXf\\_00176\]](#page-56-1) [\[SWS\\_SomeIpXf\\_00200\]](#page-53-2) [\[SWS\\_SomeIpXf\\_00201\]](#page-54-1) [\[SWS\\_SomeIpXf\\_00202\]](#page-55-4) [\[SWS\\_SomeIpXf\\_00204\]](#page-56-2) [\[SWS\\_SomeIpXf\\_00205\]](#page-56-3)

[\[SWS\\_SomeIpXf\\_00111\]](#page-57-2)

[\[SWS\\_SomeIpXf\\_00203\]](#page-69-0)

[\[SWS\\_SomeIpXf\\_00267\]](#page-34-0) [\[SWS\\_SomeIpXf\\_00268\]](#page-34-1) [\[SWS\\_SomeIpXf\\_00269\]](#page-34-2) [\[SWS\\_SomeIpXf\\_00270\]](#page-34-3) [\[SWS\\_SomeIpXf\\_00271\]](#page-35-0) [\[SWS\\_SomeIpXf\\_00272\]](#page-35-1) [\[SWS\\_SomeIpXf\\_00273\]](#page-35-2) [\[SWS\\_SomeIpXf\\_00274\]](#page-35-3) [\[SWS\\_SomeIpXf\\_00275\]](#page-35-4) [\[SWS\\_SomeIpXf\\_00276\]](#page-35-5) [\[SWS\\_SomeIpXf\\_00277\]](#page-35-6) [\[SWS\\_SomeIpXf\\_00278\]](#page-35-7) [\[SWS\\_SomeIpXf\\_00279\]](#page-36-0) [\[SWS\\_SomeIpXf\\_00280\]](#page-36-1) [\[SWS\\_SomeIpXf\\_00281\]](#page-36-2) [\[SWS\\_SomeIpXf\\_00282\]](#page-36-3) [\[SWS\\_SomeIpXf\\_00283\]](#page-36-4) [\[SWS\\_SomeIpXf\\_00284\]](#page-36-5) [\[SWS\\_SomeIpXf\\_00285\]](#page-36-6) [\[SWS\\_SomeIpXf\\_00286\]](#page-36-7) [\[SWS\\_SomeIpXf\\_00287\]](#page-36-8) [\[SWS\\_SomeIpXf\\_00288\]](#page-36-9) [\[SWS\\_SomeIpXf\\_00289\]](#page-36-10) [\[SWS\\_SomeIpXf\\_00290\]](#page-37-0)

<span id="page-16-1"></span>**[SRS\_Xfrm\_00102]** The SOME/IP

<span id="page-16-2"></span>**[SRS\_Xfrm\_00103]** The SOME/IP

<span id="page-16-3"></span>**[SRS\_Xfrm\_00105]** The SOME/IP

<span id="page-16-0"></span>**[SRS\_Xfrm\_00106]** The SOME/IP

Transformer shall define a protocol for inter-ECU Client/

communication

Transformer shall support exception notification of applications

Transformer shall support autonomous error reactions on the server side for client/server communication

Transformer shall support serialization of extensible data structs and methods

17 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Server

[\[SWS\\_SomeIpXf\\_00291\]](#page-37-1) [\[SWS\\_SomeIpXf\\_00292\]](#page-37-2) [\[SWS\\_SomeIpXf\\_00293\]](#page-38-8) [\[SWS\\_SomeIpXf\\_00294\]](#page-38-9) [\[SWS\\_SomeIpXf\\_00295\]](#page-37-3)

18 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

SOME/IP Deserializer

<span id="page-18-0"></span>**7 Functional specification**

SOME/IP Serializer

SWC.

not.

ECU 1 Sending Application ECU 2 SWC

RTE

**Com**

supports only out-of-place buffer handling.

**Figure 7.1: Overview of SOME/IP Transformer**

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains the SOME/IP Transformer (A transformer chain may

The SOME/IP Transformer on the sender side serializes the data of the SWC and brings them into an linear form. The serialized data are sent via the communication stack over the bus to the receiver(s). The RTE of the receiver executes the transformer chain in the reverse order. The SOME/IP transformer of the receiver deserializes the linear data back into the original data structure. These are handed over to the receiving

From the SWC's point of view it is totally transparent whether data are transformed or

The SOME/IP transformer is a transformer of the class **Serializer**. It serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer on the receiving side (in execution order). Furthermore it provides the transformer errors specified for this transformer class and

19 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

contain also other transformers but this is omitted in this overview for simplicity).

AUTOSAR CP R21-11

Receiving Application SWC

RTE

**Com**

The SOME/IP Transformer has no module specific EcuC because its whole configuration is based on the [SOMEIPTransformationDescription](#page-19-0) and [SOMEIPTrans-](#page-20-0)

> + hasInternalState: Boolean [0..1] + needsOriginalData: Boolean [0..1]

> > +transformer 1

+ transformerClass: TransformerClassEnum

+ protocol: String

+ version: String

Describable

**Figure 7.2: SOME/IP specific configuration**

*Note* The SOMEIPTransformationDescription is used to specify SOME/IP transformer specific attributes.

<span id="page-19-3"></span>alignment PositiveInteger 1 attr Defines the padding for alignment purposes that will be

<span id="page-19-2"></span>interfaceVersion PositiveInteger 1 attr The interface version the SOME/IP transformer shall use. **Table 7.1: SOMEIPTransformationDescription**

20 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-19-1"></span>byteOrder [ByteOrderEnum](#page-20-1) 1 attr Defines which byte order shall be serialized by the

«enumeration» ByteOrderEnum

Attributes + mostSignificantByteFirst + mostSignificantByteLast

«atpVariation» TransformationISignalProps + csErrorReaction: CSTransformerErrorReactionEnum [0..1]

ISignal + dataTypePolicy: DataTypePolicyEnum + iSignalType: ISignalTypeEnum [0..1] + length: UnlimitedInteger

FibexElement

SOMEIPTransformationISignalProps

+ sessionHandlingSR: SOMEIPTransformerSessionHandlingEnum [0..1]

+ implementsLegacyStringSerialization: Boolean [0..1] + interfaceVersion: PositiveInteger [0..1] + isDynamicLengthFieldSize: Boolean [0..1] + messageType: SOMEIPMessageTypeEnum [0..1]

+ sizeOfArrayLengthFields: PositiveInteger [0..1] + sizeOfStringLengthFields: PositiveInteger [0..1] + sizeOfStructLengthFields: PositiveInteger [0..1] + sizeOfUnionLengthFields: PositiveInteger [0..1]

*Class* **SOMEIPTransformationDescription**

+transformationISignalProps 0..\*

«enumeration» SOMEIPMessageTypeEnum

Attributes + request + requestNoReturn + notification + response

+ opaque

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Describable*, *TransformationDescription Attribute Type Mult. Kind Note*

[formationISignalProps](#page-20-0).

AUTOSAR CP R21-11

Describable

Identifiable

TransformationDescription

«atpVariation»

SOMEIPTransformationDescription

«enumeration» CSTransformerErrorReactionEnum

«enumeration» SOMEIPTransformerSessionHandlingEnum

<span id="page-19-0"></span>added by the SOME/IP transformer after the serialized data of the variable data length data element. The

alignment shall be specified in Bits.

SOME/IP transformer

 sessionHandlingActive sessionHandlingInactive

 autonomous applicationOnly

TransformationTechnology

+ alignment: PositiveInteger + byteOrder: ByteOrderEnum + interfaceVersion: PositiveInteger

+transformationDescription 0..1

<span id="page-20-0"></span>message shall NOT be serialized according to the SOME/

If this attribute is set to true, BOM and null-termination shall NOT be added in the serialization for Strings in the payload. If this attribute is set to false (or not set) BOM and null-termination shall be added in the serialization for Strings in the payload according to the SOME/IP

NOTE! This attribute is not future safe, and will be removed in an upcoming AUTOSAR release!"

session handling for Sender/Receiver communication.

or dynamic size arrays in the SOME/IP message. This attribute is valid for all available occurrences of fixed-size arrays or dynamic size arrays in the SOME/IP message.

strings in the SOME/IP message. This attribute is valid for all available occurrences of strings in the SOME/IP

SOME/IP message. This attribute is valid for all available occurrences of structures in the SOME/IP message. For a more fine granular modeling on the level of Data Prototypes the DataPrototypeTransformationProps shall

SOME/IP message. This attribute is valid for all available occurrences of Unions in the SOME/IP message. For a more fine granular modeling on the level of Data Prototypes the DataPrototypeTransformationProps shall

for the enclosing SOMEIPTransformationISignalProps

the context of using the TLV encoding.

0..1 attr The Message Type which shall be placed into the SOME/

0..1 attr Defines whether the SOME/IP transformer shall use

*Class* <<atpVariation>> **SOMEIPTransformationISignalProps** *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

SOME/IP transformer attributes. *Base ARObject*, *Describable*, *[TransformationISignalProps](#page-101-0) Attribute Type Mult. Kind Note*

implements LegacyString Serialization

isDynamic LengthFieldSize

session HandlingSR

sizeOfArray LengthFields

sizeOfString LengthFields

sizeOfStruct LengthFields

sizeOfUnion LengthFields

tlvDataId Definition

messageType [SOMEIPMessageType](#page-21-4) [Enum](#page-21-4)

*Enumeration* **ByteOrderEnum**

<span id="page-20-9"></span>[SOMEIPTransformer](#page-95-0) [SessionHandlingEnum](#page-95-0)

*Note* The class SOMEIPTransformationISignalProps specifies ISignal specific configuration properties for

interfaceVersion PositiveInteger 0..1 attr The interface version the SOME/IP transformer shall use.

<span id="page-20-7"></span>Boolean 0..1 attr This attribute indicates that Strings in the SOME/IP

<span id="page-20-10"></span><span id="page-20-4"></span><span id="page-20-2"></span>Boolean 0..1 attr This attribute shall be used to determine the wire type in

IP header.

<span id="page-20-5"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of fixed-size arrays

<span id="page-20-8"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of dynamic length

message.

be used.

be used.

<span id="page-20-1"></span>**Table 7.2: SOMEIPTransformationISignalProps**

*Note* When more than one byte is stored in the memory the order of those bytes may differ depending on

21 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

ByteOrder is very important in case of communication between different PUs or ECUs. 5

architecture is called little endian and otherwise it is called big endian.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

TlvDataIdDefinitionSet \* ref This reference identifies the TlvDataIdDefinitions relevant

the architecture of the processing unit. If the least significant byte is stored at the lowest address, this

<span id="page-20-6"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of unions in the

<span id="page-20-3"></span>PositiveInteger 0..1 attr The size of all length fields (in Bytes) of structs in the

IP specification for Strings.

specification for Strings.

4

opaque For opaque data endianness conversion has to be configured to Opaque. See AUTOSAR COM

<span id="page-21-4"></span>**Table 7.3: ByteOrderEnum**

*Note* Depending on the style of the communication different message types shall be set in the header of a

**Table 7.4: SOMEIPMessageTypeEnum**

<span id="page-21-3"></span>**[SWS\_SomeIpXf\_00151]** dThe SOME/IP transformer defined in this document shall

• and the attribute version of the [TransformationTechnology](#page-101-1) is set to 1

<span id="page-21-1"></span>**[SWS\_SomeIpXf\_00001]** dA service shall be identified using the Service-ID.c*[\(SRS\\_-](#page-13-0)*

<span id="page-21-2"></span>**[SWS\_SomeIpXf\_00002]** dService-IDs shall be of type 16 bit length unsigned integer

22 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

• the attribute protocol of the [TransformationTechnology](#page-101-1) is set to SOMEIP

• and the attribute transformerClass of the [TransformationTechnology](#page-101-1) is

Most significant byte shall come at the lowest address (also known as BigEndian or as

Most significant byte shall come highest address (also known as LittleEndian or as Intel-Format)

*Enumeration* **ByteOrderEnum** *Literal Description*

Motorola-Format)

*Enumeration* **SOMEIPMessageTypeEnum**

request A request expecting a response.

requestNoReturn A fire&forget request.

response The response message.

be used as a transformer if

set to serializer

<span id="page-21-0"></span>**7.1 Definition of Identifiers**

(uint16).c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

*[Xfrm\\_00008\)](#page-13-0)*

*Literal Description*

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

Specification for more details. **Tags:**atp.EnumerationLiteralIndex=2

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

SOME/IP message.

notification A request of a notification expecting no response.

mostSignificantByte

mostSignificantByte

First

Last

The Service-ID of 0xFFFE shall be used to encode non-SOME/IP services. See

<span id="page-22-2"></span>**[SWS\_SomeIpXf\_00005]** dDifferent services within the same vehicle shall have differ-

<span id="page-22-3"></span>**[SWS\_SomeIpXf\_00006]** dA service instance shall be identified using the Service-

<span id="page-22-4"></span>**[SWS\_SomeIpXf\_00007]** dService-Instance-IDs shall be of type 16 bit length un-

The Service-Instance-IDs of 0x0000 and 0xFFFF shall not be used for a service, since 0x0000 is reserved and 0xFFFF is used to describe all service instances. See

<span id="page-22-5"></span>**[SWS\_SomeIpXf\_00009]** dDifferent service instances within the same vehicle shall

This means that two different camera services shall have two different ServiceInstance-IDs SI-ID-1 and SI-ID-2. For one AUTOSAR system (that designs a vehicle product line) SI-ID-1 shall be the same for all vehicles. The same is true for SI-ID-2. If considering another AUTOSAR system (that designs another vehicle product line), different IDs may be used but it makes sense to use the same IDs among different AUTOSAR

<span id="page-22-6"></span>**[SWS\_SomeIpXf\_00010]** dMethods and events shall be identified inside a service using a 16bit Method-ID, which is called Event-ID for events and notifications.c*[\(SRS\\_-](#page-13-0)*

<span id="page-22-7"></span>**[SWS\_SomeIpXf\_00011]** dMethods shall use Method-IDs with the highest bit set to 0, while the Method-IDs highest bit shall be set to 1 for events and notifications of fields.c

Serialization describes the way data is represented in protocol data units (PDUs) trans-

The usage of TCP allows for larger streams of data to transport SOME/IP header and payload. However, current transport protocols for CAN and FlexRay limit messages to 4095 Bytes. When compatibility to those has to be achieved, SOME/IP messages

23 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[\[SWS\\_SomeIpXf\\_00130\]](#page-60-1).

[\[SWS\\_SomeIpXf\\_00130\]](#page-60-1).

**Note:**

*[Xfrm\\_00008\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

ent Service-IDs.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

signed integer (uint16).c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

systems for ease in testing and integration.

ported over an automotive in-vehicle network.

<span id="page-22-1"></span>**7.2.1 Message Length Limitations**

have different Service-Instance-IDs.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-22-0"></span>**7.2 Specification of the SOME/IP on-wire format**

including the SOME/IP header shall not exceed 4095 Bytes.

Instance-ID.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-23-2"></span>**[SWS\_SomeIpXf\_00013]** dAll headers shall be encoded in network byte order Big

<span id="page-23-4"></span>**[SWS\_SomeIpXf\_00172]** dThe byte order of the parameters inside the payload shall be defined by [byteOrder](#page-19-1) of [SOMEIPTransformationDescription](#page-19-0).c*[\(SRS\\_-](#page-13-0)*

<span id="page-23-3"></span>**[SWS\_SomeIpXf\_00152]** dFor interoperability reasons the header layout shall be iden-

The fields are presented in transmission order; i.e. the fields on the top are transmitted first. In the following sections the different header fields and their usage is being

24 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Endian (MostSignificantByteFirst) [RFC 791].c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

tical for all implementations of SOME/IP and is described as follows:

1. Message ID (Service ID / Method ID) [32 bit]

<span id="page-23-0"></span>**7.2.2 Endianess**

*[Xfrm\\_00008\)](#page-13-0)*

<span id="page-23-1"></span>**7.2.3 Header**

2. Length [32 bit]

3. Additional information:

(a) Protocol Version [8 bit]

(b) Interface Version [8 bit]

(c) Message Type [8 bit]

(d) Return Code [8 bit]

4. Payload [variable size]

described.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

Layout is also shown in Figure [7.3.](#page-24-2)

**Note:**

Protocol Version [8 bit] Interface Version [8 bit] Message Type [8 bit] Return Code [8 bit]

<span id="page-24-2"></span>Payload [variable size]

implements the lower part (all except Message ID and Length).

header except Message ID and Length.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

tained in Figure [7.3](#page-24-2) to show the whole on-wire-format.

ID has to uniquely identify a method or event of a service.

Rationale:

tor header mode to work.

<span id="page-24-0"></span>**7.2.3.1 Message ID [32 bit]**

organization of Message IDs.

<span id="page-24-3"></span>**7.2.3.1.1 Structure of the Message ID**

which is only used for this service.

**Figure 7.3: SOME/IP Header Format**

Figure [7.3](#page-24-2) shows the **complete** SOME/IP header. The SOME/IP transformer only

<span id="page-24-1"></span>**[SWS\_SomeIpXf\_00015]** dThe SOME/IP transformer shall implement all fields of the

Message-ID and Length are not covered since this allows the AUTOSAR Socket Adap-

These are added by other modules in the AUTOSAR BSW. Nonetheless they are con-

The Message ID is a 32 bit identifier that is used to identify the message. The Message

The assignment of the Message ID is up to the user; however, the Message ID has to be unique for the whole system (i.e. the vehicle). The Message ID can be best compared to a CAN ID and should be handled with a comparable process. The next section [7.2.3.1.1](#page-24-3) describes how to structure the Message IDs in order to ease the

In order to structure the different methods, events, and fields, they are clustered into services. Services have a set of methods, events, and fields as well as a Service ID,

25 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Request ID (Client ID / Session ID) [32 bit]

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit]

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR CP R21-11

Covered by Length

An event shall be part of zero to many eventgroups and an eventgroup shall contain zero to many events. A field shall be part of zero to many eventgroups and an event-

With 16 bit Service-ID and a 16 bit Method-ID starting with a 0-Bit (15 bit are still left in the Method-ID for real values), this allows for up to 65536 services with up to 32768

Since events and notifications are transported using Client/Server communication, the

The Length field is 32 bit long and contains the length in Byte of the payload beginning

<span id="page-25-3"></span>**[SWS\_SomeIpXf\_00154]** dThe Request ID field shall be 32 bit long.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

The Request ID shall be the unique identifier for the calling client inside the ECU. Its

<span id="page-25-2"></span>**[SWS\_SomeIpXf\_00024]** dThe Request ID shall be constructed of the Client ID and

**Table 7.5: Construction of Request ID**

Both are chosen by RTE and handed over to the transformer as

26 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

values are chosen by the RTE and handed over to the SOME/IP transformer.

Client ID [16 bits] Session ID [16 bits]

Service ID [16 bit] 1 [1 bit] Event ID [last 15 bits]

This means that up to 32768 events or notifications per service are possible.

with the Request ID/Client ID until the end of the SOME/IP-message.

For inter-ECU Client/Server communication calls we structure the ID in 2

Service ID [16 bit] 0 [1 bit] Method ID [last 15 bits]

group can contain zero to many fields.

where the 0-Bit is the first bit of the 16 bit Method ID.

where the 1-Bit is the first bit of the 16 bit Method ID.

<span id="page-25-4"></span>Session ID as shown in Table [7.5.](#page-25-4)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

Rte\_Cs\_TransactionHandleType.

ID space for the events is further structured:

<sup>15</sup> methods:

methods each.

<span id="page-25-0"></span>**7.2.3.2 Length [32 bit]**

<span id="page-25-1"></span>**7.2.3.3 Request ID [32 bit]**

*[00008\)](#page-13-0)*

with 2

AUTOSAR CP R21-11

<sup>16</sup> services

<span id="page-26-2"></span>**[SWS\_SomeIpXf\_00025]** dThe clientId inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

<span id="page-26-3"></span>**[SWS\_SomeIpXf\_00026]** dThe sequenceCounter inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

The Request ID allows a client to differentiate multiple calls to the same method. Therefore, the Request ID has to be unique for a single client and server combination only. When generating a response message, the server has to copy the Request ID from the request to the response message. This allows the client to map a response to the

Request IDs may be reused as soon as the response arrived or is not expected to

<span id="page-26-6"></span>**[SWS\_SomeIpXf\_00155]** dThe Protocol Version field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-26-7"></span>**[SWS\_SomeIpXf\_00156]** dThe Protocol Version field shall contain the SOME/IP pro-

<span id="page-26-4"></span>**[SWS\_SomeIpXf\_00029]** dThe Protocol Version shall be set to 0x01.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-26-5"></span>**[SWS\_SomeIpXf\_00030]** dThe Interface Version field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-26-8"></span>**[SWS\_SomeIpXf\_00160]** dThe Interface Version field shall contain the Version of the

Rationale: This is required to catch mismatches in Service definitions and allows de-

The Version of the corresponding Service Discovery service has to match the version of the Service Interface, i.e. SdServerServiceMajorVersion and/or SdClientServiceMajorVersion has to match the used [SOMEIPTransforma](#page-19-0)[tionDescription](#page-19-0).[interfaceVersion](#page-19-2) and/or [SOMEIPTransformationISig-](#page-20-0)

27 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

bugging tools to identify the Service Interface used, if version is used.

[nalProps](#page-20-0).[interfaceVersion](#page-20-2) (see [TPS\_SYST\_02377]).

For details of Rte\_Cs\_TransactionHandleType see [SWS\_Rte\_08732].

the value of the Client ID.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

the value of the Session ID.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

arrive anymore (timeout).

*[00008\)](#page-13-0)*

*[00008\)](#page-13-0)*

*[00008\)](#page-13-0)*

**Note:**

<span id="page-26-0"></span>**7.2.3.4 Protocol Version [8 bit]**

tocol version.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-26-1"></span>**7.2.3.5 Interface Version [8 bit]**

Service Interface.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

issued request even with more than one request outstanding.

<span id="page-27-4"></span>**[SWS\_SomeIpXf\_00161]** dThe Message Type field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-27-2"></span>**[SWS\_SomeIpXf\_00031]** dThe Message Type field shall be filled with one of the values

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification expecting no

**Table 7.6: Message Types**

A regular client request (message type 0x00) is answered by a server response (message type 0x80), when no error occurred. If errors occur an error message (message

For updating values through notification a callback interface exists (message type

It is possible to send a request that does not have a response message (message type

<span id="page-27-5"></span>**[SWS\_SomeIpXf\_00163]** dThe Return Code field shall be 8 bit long.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-27-6"></span>**[SWS\_SomeIpXf\_00164]** dThe Return Code field shall be used to signal whether a

For simplification of the header layout, every message transports the field Return Code.

<span id="page-27-3"></span>**[SWS\_SomeIpXf\_00033]** dMessages of Type REQUEST, REQUEST\_NO\_RETURN, and Notification have to set the Return Code to 0x00 (E\_OK).c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-27-7"></span>**[SWS\_SomeIpXf\_00168]** dThe allowed Return Codes for specific message types are

28 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

void)

response

The Message Type field is used to differentiate different types of messages.

<span id="page-27-8"></span>**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x01) to use SOME/IP for AUTOSAR Sender/Receiver communication.

request has been successfully processed.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

The Return Codes are specified in detail in [\[SWS\\_SomeIpXf\\_00115\]](#page-58-1).

0x81 ERROR The response containing an error

<span id="page-27-0"></span>**7.2.3.6 Message Type [8 bit]**

of Table [7.6.](#page-27-8)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

type 0x81) will be sent.

<span id="page-27-1"></span>**7.2.3.7 Return Code [8 bit]**

specified in Table [7.7.](#page-27-9)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-27-9"></span>**Message Type Allowed Return Codes** REQUEST N/A, set to 0x00 (E\_OK)

0x02).

*[00008\)](#page-13-0)*

*[00008\)](#page-13-0)*

REQUEST\_NO\_RETURN N/A, set to 0x00 (E\_OK) NOTIFICATION N/A, set to 0x00 (E\_OK)

<span id="page-28-0"></span>**7.2.3.8 Payload [variable size]**

*[00008\)](#page-13-0)*

*[00101\)](#page-14-0)*

*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

See also chapter [7.2.4.3.](#page-33-0)

See also chapter [7.2.4.3.](#page-33-0)

**Note:**

**Note:**

RESPONSE See Return Codes in [\[SWS\\_SomeIpXf\\_00115\]](#page-58-1).

The serialization of the data will be specified in the following section.

<span id="page-28-1"></span>**7.2.4 Serialization of Parameters and Data Structures**

tion of extensible structs and methods .c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**Table 7.7: Return Codes**

<span id="page-28-2"></span>**[SWS\_SomeIpXf\_00165]** dThe Payload field shall have variable size.c*[\(SRS\\_Xfrm\\_-](#page-13-0)*

<span id="page-28-3"></span>**[SWS\_SomeIpXf\_00166]** dThe Payload field shall contain the transported data.c

<span id="page-28-4"></span>**[SWS\_SomeIpXf\_00034]** dThe serialization shall be based on the [Sender-](#page-95-1)[ReceiverInterface](#page-95-1) or [ClientServerInterface](#page-83-0) of the data.c*[\(SRS\\_Xfrm\\_-](#page-14-0)*

<span id="page-28-5"></span>**[SWS\_SomeIpXf\_00169]** dTo allow migration the deserialization shall ignore parame-

This means: Parameters that were not defined in the [ClientServerInterface](#page-83-0) or [SenderReceiverInterface](#page-95-1) used to generate or parameterize the deserialization

<span id="page-28-6"></span>**[SWS\_SomeIpXf\_00259]** dAfter the serialized data of a variable data length [Dat](#page-84-0)[aPrototype](#page-84-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_SomeIpXf\\_00260\]](#page-28-7) and [\[SWS\\_SomeIpXf\\_00262\]](#page-29-3)) if the variable data length [DataPrototype](#page-84-0) is not the last element in the serialized data stream. This requirement does not apply for the serialization of extensible structs and methods.c

<span id="page-28-7"></span>**[SWS\_SomeIpXf\_00260]** dIf [SOMEIPTransformationProps](#page-94-0).[alignment](#page-94-1) is set for a variable data length data element, the value of [SOMEIPTransformationProps](#page-94-0)[.](#page-94-1) [alignment](#page-94-1) defines the alignment. This requirement does not apply for the serializa-

29 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

ters attached to the end of previously known parameter list.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

code at the end of the serialized data will be ignored by the deserialization.

<span id="page-29-3"></span>**[SWS\_SomeIpXf\_00262]** dIf [SOMEIPTransformationProps](#page-94-0).[alignment](#page-94-1) is not set for a variable data length data element, the value of [SOMEIPTransformationDe](#page-19-0)[scription](#page-19-0).[alignment](#page-19-3) defines the alignment. This requirement does not apply for

<span id="page-29-4"></span>**[SWS\_SomeIpXf\_00263]** dAfter serialized fixed data length data elements, the SOME/IP transformer shall never add automatically a padding for alignment.c*[\(SRS\\_-](#page-14-0)*

If the following data element shall be aligned, a padding element of according size needs to be explicitly inserted into the [ImplementationDataType](#page-90-1) (in case of serialization based on [ImplementationDataType](#page-90-1)s according to [\[SWS\\_SomeIpXf\\_00307\]](#page-30-5)) or into the [AutosarDataType](#page-81-0) (in case of serialization

<span id="page-29-2"></span>**[SWS\_SomeIpXf\_00037]** dAlignment shall always be calculated from start of SOME/IP

This attribute defines the memory alignment. The SOME/IP Transformer does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

<span id="page-29-0"></span>**[SWS\_SomeIpXf\_00016]** dIf more data than expected are handed over to the SOME/IP transformer during deserialization of data, the unexpected data shall be dis-

<span id="page-29-1"></span>**[SWS\_SomeIpXf\_00017]** dIf less data than expected are handed over to the SOME/IP

• if for the corresponding [ISignal](#page-85-0) an initial value is specified (in serialized form) use the value to fill the missing elements at the end of the serialized stream.

• if no initial value is available abort deserialization with

Missing data can only be recognized by comparing the length of received serialized data with the expected length of the data. [\[SWS\\_SomeIpXf\\_00017\]](#page-29-1) enables extensions of data by adding elements to the end and achieve backward compatibility of an ECU

30 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

carded. The known fraction shall be considered.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

transformer during deserialization of data, the following shall happen:

the serialization of extensible structs and methods.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

based on NetworkRepresentation according to [\[SWS\\_SomeIpXf\\_00306\]](#page-30-4)).

constraint to multiple of 1 Byte to simplify code generators.

**Note:**

**Note:**

*[Xfrm\\_00101\)](#page-14-0)*

See also chapter [7.2.4.3.](#page-33-0)

message.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

alignment is highly hardware dependent.

E\_SER\_MALFORMED\_MESSAGE.

with older boardnet layouts that are missing those data.

In the following the serialization of different parameters is specified.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

<span id="page-30-4"></span>**[SWS\_SomeIpXf\_00306] Serialization based on NetworkRepresentation** dIf a [networkRepresentationProps](#page-86-0) is defined according to [TPS\_SYST\_02136] on the [ISignal](#page-85-0), then the SOME/IP serialization shall be based on the [networkRepresen-](#page-86-0)

<span id="page-30-5"></span>**[SWS\_SomeIpXf\_00307] Serialization based on ImplementationDataTypes** dIf no [networkRepresentationProps](#page-86-0) is defined on the [ISignal](#page-85-0), then (according to [TPS\_SYST\_02137]) the SOME/IP serialization shall be based on the [Implementa-](#page-90-1)

<span id="page-30-2"></span>**[SWS\_SomeIpXf\_00036]** dThe [SwBaseType](#page-96-0)s defined in [\[8\]](#page-8-9) and according to [TPS\_- STDT\_00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g., /AU-TOSAR\_Platform/BaseTypes/uint32) whihc shall be supported for serialization

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.8: [SwBaseType](#page-96-0)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-19-1) of [SOMEIP-](#page-19-0)

<span id="page-30-3"></span>**[SWS\_SomeIpXf\_00042]** dA struct shall be serialized in order of depth-first traversal.c

31 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

sion)

sion)

[tationProps](#page-86-0).c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

[tionDataType](#page-90-1)s.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

are listed in Table [7.8.](#page-30-6)c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

[TransformationDescription](#page-19-0). See chapter [7.2.2.](#page-23-0)

The transformer doesn't automatically align parameters of a struct.

<span id="page-30-1"></span>**7.2.4.2 Structured Datatypes (structs)**

*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

<span id="page-30-0"></span>**7.2.4.1 Basic Datatypes**

For details refer to chapter Network Representation in [\[7\]](#page-8-8).

<span id="page-30-6"></span>**Type Description Size [bit] Remark**

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

**Note:**

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the implementation but

Messages of legacy busses like CAN and FlexRay are usually not aligned. Warnings

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

<span id="page-31-0"></span>**[SWS\_SomeIpXf\_00216]** dIf attribute [sizeOfStructLengthFields](#page-20-3) of [SOMEIP-](#page-20-0)[TransformationISignalProps](#page-20-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00216\]](#page-31-0) also applies to nested structs which means that additionally every nested struct has its own length field. Furthermore, in an array of structs where all structs have the same length, the length field is inserted in front of every struct inside

<span id="page-31-2"></span>**[SWS\_SomeIpXf\_00252]** dIf attribute [sizeOfStructLengthField](#page-94-2) of [SOMEIP-](#page-94-0)[TransformationProps](#page-94-0) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [SOMEIPTransformationProps](#page-94-0) is de-

[\[SWS\\_SomeIpXf\\_00252\]](#page-31-2) applies if the length fields of the struct and all nested structs contained within the root struct are configured to different values for the lengths of the

<span id="page-31-1"></span>**[SWS\_SomeIpXf\_00217]** dThe data type of the length field of the struct and all nested structs within the struct shall be the same and shall be determined by the value of [SOMEIPTransformationISignalProps](#page-20-0).[sizeOfStructLengthFields](#page-20-3) of the

32 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

The SOME/IP transformer does not automatically insert dummy/padding elements.

since the SOME/IP implementation shall not automatically add such padding.

only in the tool chain used to generate the implementation.

inserted in front of every serialized struct.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

fined. (See [TPS\_SYST\_02121])c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

length fields via [SOMEIPTransformationProps](#page-94-0).

• *uint8* if [sizeOfStructLengthFields](#page-20-3) equals 1

• *uint16* if [sizeOfStructLengthFields](#page-20-3) equals 2

• *uint32* if [sizeOfStructLengthFields](#page-20-3) equals 4

can be turned off or be ignored in such cases.

structs which allow better migration of interfaces.

or set it globally.

**Note:**

the array.

**Note:**

serialized [ISignal](#page-85-0):

<span id="page-32-2"></span>**[SWS\_SomeIpXf\_00253]** dIf [SOMEIPTransformationProps](#page-94-0).[sizeOf-](#page-94-2)[StructLengthField](#page-94-2) is present for a struct the data type for the length field of the struct shall be determined by the value of [SOMEIPTransformationProps](#page-94-0)[.](#page-94-2)

<span id="page-32-0"></span>**[SWS\_SomeIpXf\_00218]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-32-1"></span>**[SWS\_SomeIpXf\_00219]** dIf the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

serialization

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

uint32 d

float32 e[2]

**Figure 7.4: Serialization of Structs without Length Fields (Example)**

33 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Struct\_3 f

the SOME/IP transformer can use the supplied length information.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

Struct\_1

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

[sizeOfStructLengthField](#page-94-2):

the struct.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

• *uint8* if [sizeOfStructLengthField](#page-94-2) equals 1

• *uint16* if [sizeOfStructLengthField](#page-94-2) equals 2

• *uint32* if [sizeOfStructLengthField](#page-94-2) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00217\]](#page-31-1) applies.

AUTOSAR CP R21-11

uint32 a

uint32 d

…

float32 b\_1

float32 b\_2

float32 e\_1

float32 e\_2

serialization

Struct\_1

uint32 a

**bers**

serialized byte stream.

mined during runtime.

DataPrototypes. Refer to [\[9\]](#page-8-10) for more details.

Data ID and wire type are encoded in a so-called tag.

float32 b[2]

Struct\_2 c Struct\_2

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs with Length Fields (Example)**

<span id="page-33-0"></span>**7.2.4.3 Structured Datatypes and Arguments with Identifier and optional Mem-**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New members/arguments can be added at arbitrary positions when Data IDs are transferred in the

Structs are modeled in the Software Component Template using an [Implementa](#page-90-1)[tionDataType](#page-90-1) of category STRUCTURE and members are represented by [Imple](#page-91-0)[mentationDataTypeElement](#page-91-0)s. Method arguments are represented by Argument-

The assignment of Data IDs is modeled in the System Template in the context of

Moreover, the usage of Data IDs allows describing structs with optional members. To serialize data with optional members, the transformer has to know which optional members are available or not. This is stored in a bitfield which is contained inside the Im-

Whether an optional member is actually present in the struct or not, must be deter-

In addition to the Data ID, a wire type encodes the datatype of the following member.

34 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[SOMEIPTransformationISignalProps](#page-20-0). Refer to [\[7\]](#page-8-8) for more details.

plementationDataType. This availabilityBitfield is realized as array of uint8.

Struct\_3 f

Please note that the content of this chapter has draft character

AUTOSAR CP R21-11

uint16 lf1

uint32 a

float32 b\_1

float32 b\_2

float32 e\_1

float32 e\_2

uint16 lf3

uint32 d

uint16 lf2

…

<span id="page-34-0"></span>**[SWS\_SomeIpXf\_00267]** dThe length of a tag shall be two bytes.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

Bit 7 is the highest significant bit of a byte, bit 0 is the lowest significant bit of a byte.c

Refer to Figure [7.6](#page-34-4) for the layout of the tag.

<span id="page-34-4"></span>**Figure 7.6: SOME/IP Struct Tag Layout**

<span id="page-34-2"></span>**[SWS\_SomeIpXf\_00269]** dThe lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the Data ID of the member shall be encoded in bits 3-0 of the first byte.c*[\(SRS\\_Xfrm\\_-](#page-16-0)*

Example: The Data ID of the member is 1266 (dec). Then bits 3-0 of the first byte are

<span id="page-34-3"></span>**[SWS\_SomeIpXf\_00270]** dThe wire type shall determine the type of the following data of the member. The value shall be assigned as shown in Table [7.9.](#page-34-5)c*[\(SRS\\_Xfrm\\_-](#page-16-0)*

> 4 Complex Data Type: Array, Struct, String, Union with length field of static size (configured in data definition) 5 Complex Data Type: Array, Struct, String, Union with length field size 1 byte (ignore static definition) 6 Complex Data Type: Array, Struct, String, Union with length field size 2 byte (ignore static definition) 7 Complex Data Type: Array, Struct, String, Union with length field size 4 byte (ignore static definition)

> > **Table 7.9: Message Types**

35 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Byte n Byte n + 1 Byte n + 2 ...

7 0 7 0 7/15/31 0

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

<span id="page-34-1"></span>**[SWS\_SomeIpXf\_00268]** dThe tag shall consist of

• reserved (Bit 7 of the first byte)

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

**Wire Type Data ID (Higher**

**Note:**

**reserved**

*[00106\)](#page-16-0)*

<span id="page-34-5"></span>*[00106\)](#page-16-0)*

• wire type (Bit 6-4 of the first byte)

set to 0x4. The second byte is set to 0xF2.

**Wire Type Value**

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

Wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus, wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred byte

<span id="page-35-0"></span>**[SWS\_SomeIpXf\_00271]** dIf [SOMEIPTransformationISignalProps](#page-20-0).[isDynami](#page-20-4)[cLengthFieldSize](#page-20-4) is set to false or is not defined, the transformer shall use wire type 4 for serializing complex types and shall use the fixed size length fields. The size of the length fields is defined in [SOMEIPTransformationISignalProps](#page-20-0).[sizeOfAr](#page-20-5)[rayLengthFields](#page-20-5), [sizeOfStructLengthFields](#page-20-3) and [sizeOfUnionLength-](#page-20-6)

<span id="page-35-1"></span>**[SWS\_SomeIpXf\_00272]** d[SOMEIPTransformationISignalProps](#page-20-0).[isDynami](#page-20-4)[cLengthFieldSize](#page-20-4) is set to true, the transformer shall use wire types 5,6,7 for serializing complex types and shall chose the size of the length field according to this

<span id="page-35-2"></span>**[SWS\_SomeIpXf\_00273]** dA deserializer shall always be able to handle the wire types 4, 5, 6 and 7 independent of the setting of [SOMEIPTransformationISignalProps](#page-20-0)[.](#page-20-4)

<span id="page-35-3"></span>**[SWS\_SomeIpXf\_00274]** dIf a Data ID is defined for an [ArgumentDataPrototype](#page-81-1) or [ImplementationDataTypeElement](#page-91-0) by means of [SOMEIPTransformation-](#page-20-0)[ISignalProps](#page-20-0).tlvDataId.id, a tag shall be inserted in the serialized byte stream.c

<span id="page-35-4"></span>**[SWS\_SomeIpXf\_00275]** dIf the datatype of the serialized member / argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted directly in front of the member/argument. No length field shall be inserted into the

<span id="page-35-5"></span>**[SWS\_SomeIpXf\_00276]** dIf the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be inserted in

<span id="page-35-6"></span>**[SWS\_SomeIpXf\_00277]** dIf the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted in

Rationale: The length field is required to skip unknown members/arguments during

<span id="page-35-7"></span>**[SWS\_SomeIpXf\_00278]** dThe length field shall always contain the length up to the next tag of the struct, but does not include the tag size and length field size itself.c

36 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**Note:**

stream.

[Fields](#page-20-6).c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

wire type.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

deserialization.

*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

**Note:**

[isDynamicLengthFieldSize](#page-20-4)c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

regarding existence of Data IDs, refer to [\[7\]](#page-8-8).

front of the length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

front of the member/argument.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

serialized stream.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

<span id="page-36-0"></span>**[SWS\_SomeIpXf\_00279]** dIf the member itself is of type struct, there shall be exactly

<span id="page-36-1"></span>**[SWS\_SomeIpXf\_00280]** dIf the member itself is of type dynamic length string, there

<span id="page-36-2"></span>**[SWS\_SomeIpXf\_00281]** dIf the member itself is of type fixed length string, there shall be exactly one length field corresponding to dynamic length strings.c*[\(SRS\\_Xfrm\\_-](#page-16-0)*

When serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the same

<span id="page-36-3"></span>**[SWS\_SomeIpXf\_00282]**{DRAFT} dIf the member itself is of type dynamic length ar-

<span id="page-36-4"></span>**[SWS\_SomeIpXf\_00283]** dIf the member itself is of type fixed length array, there shall

<span id="page-36-5"></span>**[SWS\_SomeIpXf\_00284]** dIf the member itself is of type union, there shall be exactly

<span id="page-36-6"></span>**[SWS\_SomeIpXf\_00285]** dFor the serialization of extensible structs and methods the length field shall cover the size of the type field, data and padding bytes if the member

For the serialization without tags, the length field of unions does not cover the type field (see [\[SWS\\_SomeIpXf\\_00226\]](#page-51-1)). For the serialization with tags, it is required that

<span id="page-36-7"></span>**[SWS\_SomeIpXf\_00286]** dA member of a non-extensible (standard) struct which is of type extensible struct, shall be serialized according to the requirements for extensible

<span id="page-36-8"></span>**[SWS\_SomeIpXf\_00287]** dA member of an extensible struct which is of type nonextensible (standard) struct, shall be serialized according to the requirements for stan-

<span id="page-36-9"></span>**[SWS\_SomeIpXf\_00288]** dFor the serialization of extensible structs and methods no

Rationale: When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

<span id="page-36-10"></span>**[SWS\_SomeIpXf\_00289]** dIf the attribute [isStructWithOptionalElement](#page-90-2) of the [ImplementationDataType](#page-90-1) representing the extensible struct is set to true, the

37 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

the complete content of the serialized union is covered by the length field.

one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

way as for dynamic length strings.

one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

structs.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

dard structs.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

alignment shall be applied.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

variable length data and that there might be padding bytes.

itself is of type union.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

*[00106\)](#page-16-0)*

**Note:**

**Note:**

shall be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

ray, there shall be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

be exactly one length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

transformer shall ignore the first ImplementationDataTypeElement and shall not se-

Rationale: the first [ImplementationDataTypeElement](#page-91-0) represents the availability

<span id="page-37-0"></span>**[SWS\_SomeIpXf\_00290]** dThe transformer shall only serialize an optional member of

<span id="page-37-1"></span>**[SWS\_SomeIpXf\_00291]** dIf an optional member is available in the serialized byte stream, the transformer shall set the corresponding bit in the availability bitfield as

<span id="page-37-2"></span>**[SWS\_SomeIpXf\_00292]** dIf an optional member is not available in the serialized byte stream, the transformer shall clear the corresponding bit in the availability bitfield as

In the requirements [\[SWS\\_SomeIpXf\\_00288\]](#page-36-9), [\[SWS\\_SomeIpXf\\_00289\]](#page-36-10) and [\[SWS\\_-](#page-37-0) [SomeIpXf\\_00290\]](#page-37-0) pos is the position of the optional [ImplementationDataType-](#page-91-0)[Element](#page-91-0) among all optional [ImplementationDataTypeElement](#page-91-0)s within the [Im-](#page-90-1)

Non-optional [ImplementationDataTypeElement](#page-91-0)s do not count since they do not need a bit in the availabilityBitfield. So the bit position within the availabilityBitfield is determined by the order of the optional [ImplementationDataTypeElement](#page-91-0)s.

<span id="page-37-3"></span>**[SWS\_SomeIpXf\_00295]** dIf an optional member is not available in the received serialized byte stream, the transformer shall keep the memory section occupied by this

38 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

availabilityBitfield[(pos/8)] = availabilityBitfield[(pos/8)] | (1<<(pos mod 8))

availabilityBitfield[(pos/8)] = availabilityBitfield[(pos/8)] & ~(1<<(pos mod 8))

a struct if the corresponding bit in the availability bitfield is set as follows:

(availabilityBitfield[(pos/8)] & (1<<(pos mod 8))) != 0

rialize or deserialize it.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

bitfield which is not transferred on the wire.

[plementationDataType](#page-90-1) starting with pos = 0.

• 1st optional ImplementationDataTypeElement (pos=0):

• 8th optional ImplementationDataTypeElement (pos=7):

• 9th optional ImplementationDataTypeElement (pos=8):

(availabilityBitfield[0] & 0x01) != 0

(availabilityBitfield[0] & 0x80) != 0

(availabilityBitfield[1] & 0x01) != 0

optional element without modification.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

follows:

follows:

**Note:**

Examples:

<span id="page-38-8"></span>**[SWS\_SomeIpXf\_00293]** dIf the transformer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using the

<span id="page-38-9"></span>**[SWS\_SomeIpXf\_00294]** dIf the transformer cannot find a required (i.e. non-optional) member defined in its data definition in the serialized byte stream, the deserialization shall be aborted with E\_SER\_MALFORMED\_MESSAGE. For examples, please refer to

<span id="page-38-1"></span>**[SWS\_SomeIpXf\_00053]** dStrings shall be encoded using Unicode and terminated

for both fixed-length and dynamic-length strings. Unused space shall be filled using

<span id="page-38-2"></span>**[SWS\_SomeIpXf\_00054]** dDifferent Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6

<span id="page-38-3"></span>**[SWS\_SomeIpXf\_00055]** dUTF-16LE and UTF-16BE strings shall be zero terminated

<span id="page-38-4"></span>**[SWS\_SomeIpXf\_00056]** dUTF-16LE and UTF-16BE strings shall have an even

<span id="page-38-5"></span>**[SWS\_SomeIpXf\_00057]** dFor UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP transformer.c*[\(SRS\\_-](#page-14-0)*

<span id="page-38-7"></span>**[SWS\_SomeIpXf\_00248]** dIn case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (termi-

<span id="page-38-6"></span>**[SWS\_SomeIpXf\_00058]** dAll strings shall always start with a Byte Order Mark (BOM). The BOM shall be included in fixed-length-strings as well as dynamic-length strings.c

For the specification of BOM, see [\[11\]](#page-8-12) and [\[12\]](#page-8-13). Please note that the BOM is used in

39 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

. This means they shall end with (at least) two 0x00 Bytes.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

bytes and an UTF-16 character can be up to 4 bytes.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

information of the wire type and length field.c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

[\[10\]](#page-8-11).c*[\(SRS\\_Xfrm\\_00106\)](#page-16-0)*

"\textbackslash0"-character

"\textbackslash0"-character

length.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

nation) for a string to be valid.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

the serialized strings to achieve compatibility with Unicode.

"\0".c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

<span id="page-38-0"></span>**7.2.4.4 Strings**

with a

with a

*[Xfrm\\_00101\)](#page-14-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

<span id="page-39-3"></span>**[SWS\_SomeIpXf\_00239]** dThe String specific serialization will only be triggered if an Unicode String is detected and [implementsLegacyStringSerialization](#page-20-7) is

For the details of the recognition and serialization of fixed- and dynamic-length strings

<span id="page-39-1"></span>**[SWS\_SomeIpXf\_00059]** dThe receiving SOME/IP transformer implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error.c*[\(SRS\\_-](#page-14-0)*

<span id="page-39-2"></span>**[SWS\_SomeIpXf\_00060]** dThe BOM shall be added by the SOME/IP sending trans-

The length of the string (this includes the "\0") in Bytes is specified in the data type

<span id="page-39-4"></span>**[SWS\_SomeIpXf\_00240] Recognition of UTF-8 Fixed Length Strings** dAn UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-80-1) and

**–** [ApplicationPrimitiveDataType](#page-80-1).[swDataDefProps](#page-81-2).[swTextProps](#page-99-0)[.](#page-100-0) [baseType](#page-100-0) refers to a [BaseType](#page-81-3) with [baseTypeDefinition](#page-82-0).[baseType-](#page-82-1)

**–** that contains exactly one [ImplementationDataTypeElement](#page-91-0) that boils

∗ [ImplementationDataTypeElement](#page-91-0).[arraySize](#page-91-1) is set to a value

<span id="page-39-5"></span>**[SWS\_SomeIpXf\_00241] Recognition of UTF-16 Fixed Length Strings** dAn UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-80-1) and

40 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

∗ [ImplementationDataTypeElement](#page-91-0).[arraySizeSemantics](#page-91-2) is set

an [ImplementationDataType](#page-90-1) with the following pattern are used:

down to a uint8 [ImplementationDataType](#page-90-1):

an [ImplementationDataType](#page-90-1) with the following pattern are used:

false.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

*[Xfrm\\_00101\)](#page-14-0)*

definition.

see chapter [7.2.4.4.1](#page-39-0) and chapter [7.2.4.4.2.](#page-41-0)

former implementation.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

• [ApplicationPrimitiveDataType](#page-80-1)

[Encoding](#page-82-1) equal to UTF-8

• [ImplementationDataType](#page-90-1)

**–** with [category](#page-88-0) ARRAY

to [fixedSize](#page-81-4)

• [ApplicationPrimitiveDataType](#page-80-1)

**–** with [category](#page-88-0) equal to STRING

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**–** with [category](#page-88-0) equal to STRING

<span id="page-39-0"></span>**7.2.4.4.1 Strings (fixed length)**

**–** [ApplicationPrimitiveDataType](#page-80-1).[swDataDefProps](#page-81-2).[swTextProps](#page-99-0)[.](#page-100-0) [baseType](#page-100-0) refers to a [BaseType](#page-81-3) with [baseTypeDefinition](#page-82-0).[baseType-](#page-82-1)

**–** that contains exactly one [ImplementationDataTypeElement](#page-91-0) that boils

∗ [ImplementationDataTypeElement](#page-91-0).[arraySize](#page-91-1) is set to a value

<span id="page-40-0"></span>**[SWS\_SomeIpXf\_00244] Serialization of fixed length strings** dSerialization of fixed

1. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

2. Appending BOM at the beginning of the output buffer, if BOM is not already available in the first three (UTF-8) or two (UTF-16) bytes of the to be serialized array containing the string. If the BOM is already present, simply copy the BOM into

3. Copying the string data (the number of bytes according to the string's fixed length) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order if [BaseTypeDi](#page-82-2)[rectDefinition](#page-82-2).[byteOrder](#page-82-3) and [SOMEIPTransformationDescription](#page-19-0)[.](#page-19-1)

<span id="page-40-1"></span>**[SWS\_SomeIpXf\_00246] Deserialization of fixed length strings** dDeserialization of

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-19-0)[scription](#page-19-0).[byteOrder](#page-19-1). If not, a MALFORMED\_MESSAGE error shall be issued

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

41 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

∗ [ImplementationDataTypeElement](#page-91-0).[arraySizeSemantics](#page-91-2) is set

[Encoding](#page-82-1) equal to UTF-16

down to a uint16 [ImplementationDataType](#page-90-1):

not, a E\_SER\_GENERIC\_ERROR error shall be issued.

• [ImplementationDataType](#page-90-1)

**–** with [category](#page-88-0) ARRAY

to [fixedSize](#page-81-4)

length strings shall consist of the following steps:

[byteOrder](#page-19-1) have different values

fixed length strings shall consist of the following steps:

not, a MALFORMED\_MESSAGE error shall be issued

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

the output buffer.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

shall be issued

3. Remove the BOM

length

6. Copy the string data (the number of bytes according to the string's fixed length) from the input buffer into the array, optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDi](#page-82-2)[rectDefinition](#page-82-2).[byteOrder](#page-82-3) and [SOMEIPTransformationDescription](#page-19-0)[.](#page-19-1)

Strings with dynamic length can be realized in an AUTOSAR system as an array with

<span id="page-41-1"></span>**[SWS\_SomeIpXf\_00242] Recognition of UTF-8 Variable Length Strings** dAn UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-80-1) and

**–** [ApplicationPrimitiveDataType](#page-80-1).[swDataDefProps](#page-81-2).[swTextProps](#page-99-0)[.](#page-100-0) [baseType](#page-100-0) refers to a [BaseType](#page-81-3) with [baseTypeDefinition](#page-82-0).[baseType-](#page-82-1)

The [ImplementationDataType](#page-90-1) shall be defined according to [TPS\_SWCT\_- 01650] as a STRUCTURE that contains exactly two [Implementation-](#page-91-0)

**–** one [ImplementationDataTypeElement](#page-91-0) represents the Size Indicator and has the [category](#page-88-0) equal to TYPE\_REFERENCE which points to a

**–** one [ImplementationDataTypeElement](#page-91-0) has the [category](#page-88-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-91-0)

[DataTypeElement](#page-91-0)s and shall follow the rules defined by [constr\_1318]:

uint8, uint16 or uint32 [ImplementationDataType](#page-90-1)

that boils down to a uint8 [ImplementationDataType](#page-90-1)

<span id="page-41-2"></span>**[SWS\_SomeIpXf\_00243] Recognition of UTF-16 Variable Length Strings** dAn UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitive-](#page-80-1)[DataType](#page-80-1) and an [ImplementationDataType](#page-90-1) with the following pattern are used:

**–** [ApplicationPrimitiveDataType](#page-80-1).[swDataDefProps](#page-81-2).[swTextProps](#page-99-0)[.](#page-100-0) [baseType](#page-100-0) refers to a [BaseType](#page-81-3) with [baseTypeDefinition](#page-82-0).[baseType-](#page-82-1)

42 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

an [ImplementationDataType](#page-90-1) with the following pattern are used:

[byteOrder](#page-19-1) have different values.

dynamic length that transports the single characters.

• [ApplicationPrimitiveDataType](#page-80-1)

[Encoding](#page-82-1) equal to UTF-8

• [ApplicationPrimitiveDataType](#page-80-1)

**–** with [category](#page-88-0) equal to STRING

[Encoding](#page-82-1) equal to UTF-16

• [ImplementationDataType](#page-90-1)

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**–** with [category](#page-88-0) equal to STRING

<span id="page-41-0"></span>**7.2.4.4.2 Strings (dynamic length)**

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

The [ImplementationDataType](#page-90-1) shall be defined according to [TPS\_SWCT\_- 01650] as a STRUCTURE that contains exactly two [Implementation-](#page-91-0)

**–** one [ImplementationDataTypeElement](#page-91-0) represents the Size Indicator and has the [category](#page-88-0) equal to TYPE\_REFERENCE which points to a

**–** one [ImplementationDataTypeElement](#page-91-0) has the [category](#page-88-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-91-0)

[DataTypeElement](#page-91-0)s and shall follow the rules defined by [constr\_1318]:

uint8, uint16 or uint32 [ImplementationDataType](#page-90-1)

dynamic length strings shall consist of the followign steps:

[\[SWS\\_SomeIpXf\\_CONSTR\\_0001\]](#page-10-3).

not, a E\_SER\_GENERIC\_ERROR error shall be issued.

that boils down to a uint16 [ImplementationDataType](#page-90-1)

<span id="page-42-0"></span>**[SWS\_SomeIpXf\_00245] Serialization of dynamic length strings** dSerialization of

1. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

2. Add the Length Field - The value of the length field shall be computed by multiplying the number of elements given by the size indicator with the size in bytes of each element (i.e., 1 for UTF-8 and 2 for UTF-16) increased by the size in bytes required by the BOM. The data type of the length field shall be determined from the [sizeOfStringLengthFields](#page-20-8). If the attribute [sizeOfStringLength-](#page-20-8)[Fields](#page-20-8) is not configured then the default value of 32 bit shall be used as defined by [PRS\_SOMEIP\_00094]. The value of the length field shall comply with

3. Appending BOM at the beginning, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If

4. Copying the string data (copy the the number of bytes according to the string's size indicator and the size of bytes of each element) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order [BaseTypeDirectDefinition](#page-82-2).[byte-](#page-82-3)[Order](#page-82-3) and [SOMEIPTransformationDescription](#page-19-0).[byteOrder](#page-19-1) have differ-

<span id="page-42-1"></span>**[SWS\_SomeIpXf\_00247] Deserialization of dynamic length strings**

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-19-0)[scription](#page-19-0).[byteOrder](#page-19-1). If not, a MALFORMED\_MESSAGE error shall be issued

43 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

dDeserialization of dynamic length strings shall consist of the following steps:

the BOM is already present, simply copy the BOM into the output buffer

• [ImplementationDataType](#page-90-1)

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

ent values

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

shall be issued

3. Remove the BOM and reduce the value of the length field accordingly

length (according to the reduced value of the length field)

not, a MALFORMED\_MESSAGE error shall be issued

[Description](#page-19-0).[byteOrder](#page-19-1) have different values.

and "\0" termination (see chapter *Dynamic Length Arrays* of [\[13\]](#page-8-14)).

issued.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

TransformationProps.

preferably be used in this case.

<span id="page-43-0"></span>**7.2.4.5 Arrays (fixed length)**

definition.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

which allow better migration of interfaces.

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Check whether the length of the received dynamic length string is less or equal than the specified maximum length of the string (ApplicationPrimitive-DataType.swTextProps.swMaxTextSize or arraySize of ImplementationDataType-Element of category ARRAY). If not, a MALFORMED\_MESSAGE error shall be

7. Copy the string data (copy the number of bytes according to the string's reduced value of the length field) from the input buffer into the array, optionally performing a conversion between (UTF-16LE) and (UTF-16BE) between ECU and bus if [BaseTypeDirectDefinition](#page-82-2).[byteOrder](#page-82-3) and [SOMEIPTransformation-](#page-19-0)

Instead of transferring application strings as SOME/IP strings with BOM and "\0" termination, strings can also be transported as plain dynamic length arrays without BOM

Please note that this requires the full string handling (e.g. endianness conversion) to be done in the applications. This can also be achieved by setting the attribute implementsLegacyStringSerialization to true. In CP this attribute is configured in [SOMEIPTransformationISignalProps](#page-20-0), in AP it is configured in ApSomeip-

*NOTE!* This attribute is not future safe and will be removed in an upcoming AUTOSAR release! Therefore, to be forward compatible, plain dynamic length arrays should

<span id="page-43-1"></span>**[SWS\_SomeIpXf\_00069]** dThe length of fixed length arrays is defined by the datatype

They can be seen as repeated elements. In chapter [7.2.4.7](#page-46-1) dynamic length arrays are shown, which can be also used. Fixed length arrays are easier for use in very small devices. Dynamic length arrays might need more resources on the ECU using them.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of arrays. The length field of an array describes the number of bytes of the array. This allows extensible arrays

44 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-44-0"></span>**[SWS\_SomeIpXf\_00220]** dIf attribute [sizeOfArrayLengthFields](#page-20-5) of [SOMEIP-](#page-20-0)[TransformationISignalProps](#page-20-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00220\]](#page-44-0) also applies to nested arrays which means that additionally

<span id="page-44-4"></span>**[SWS\_SomeIpXf\_00256]** dIf attribute [sizeOfArrayLengthField](#page-94-3) of [SOMEIP-](#page-94-0)[TransformationProps](#page-94-0) is set to a value greater 0, a length field shall be inserted in front of the serialized array for which the [SOMEIPTransformationProps](#page-94-0) is de-

[\[SWS\\_SomeIpXf\\_00256\]](#page-44-4) applies if the length fields of the array and all nested arrays contained are configured to different values for the lengths of the length fields

<span id="page-44-5"></span>**[SWS\_SomeIpXf\_00257]** dIf [SOMEIPTransformationProps](#page-94-0).[sizeOfAr](#page-94-3)[rayLengthField](#page-94-3) is present for a static size array the data type for the length field of the array shall be determined by the value of [SOMEIPTransformation-](#page-94-0)

<span id="page-44-1"></span>**[SWS\_SomeIpXf\_00221]** dThe data type of the length field for an array shall be determined by the value of [SOMEIPTransformationISignalProps](#page-20-0).[sizeOfAr-](#page-20-5)

<span id="page-44-2"></span>**[SWS\_SomeIpXf\_00222]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized array (without the size of the length field) into the length field of

<span id="page-44-3"></span>**[SWS\_SomeIpXf\_00223]** dIf the length is greater than the expected length of an array (as specified in the data type definition) a deserializing SOME/IP transformer shall only

45 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

inserted in front of every serialized array.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

every nested fixed-size array has its own length field.

fined. (See [TPS\_SYST\_02121])c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

• *uint8* if [sizeOfArrayLengthField](#page-94-3) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-94-3) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-94-3) equals 4

• *uint8* if [sizeOfArrayLengthFields](#page-20-5) equals 1

• *uint16* if [sizeOfArrayLengthFields](#page-20-5) equals 2

• *uint32* if [sizeOfArrayLengthFields](#page-20-5) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00221\]](#page-44-1) applies.

[rayLengthFields](#page-20-5) of the serialized [ISignal](#page-85-0):

via SOMEIPTransformationProps

[Props](#page-94-0).[sizeOfArrayLengthField](#page-94-3):

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

the array.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**Note:**

**Note:**

**…**

**…**

To determine the start of the next expected data following the skipped unexpected part,

The one-dimensional arrays with fixed length n carry exactly n elements of the same

<span id="page-45-0"></span>**[SWS\_SomeIpXf\_00070]** dA one-dimensional array with fixed length shall be serial-

Element\_1 Element\_2 Element\_3 Element\_n

<span id="page-45-2"></span>n \* e

**Figure 7.7: One-dimensional array (fixed length)**

<span id="page-45-1"></span>**[SWS\_SomeIpXf\_00072]** dThe serialization of multidimensional arrays shall happen in row-major order(in-memory layout of multidimensional arrays in the C programming

Element\_1 Element\_2 Element\_n

n \* ( m \* e )

**Figure 7.8: Multidimensional array (fixed length)**

46 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

the SOME/IP transformer can use the supplied length information.

ized by concatenating the array elements in order.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**7.2.4.5.1 One-dimensional**

Static Array a[n]

element size e [byte]

**7.2.4.5.2 Multidimensional**

language)c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

Static Array a[n][m]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

m \* e

E1,m

Consult AUTOSAR SWS RTE chapter 5.3.4.4 for Arrays.

e

type. The layout is shown in Figure [7.7.](#page-45-2)

<span id="page-46-0"></span>**7.2.4.6 Optional Parameters / Optional Elements**

of arrays with dynamic length see Chapter [7.2.4.7.](#page-46-1)

array

ments:

where

array

indicator.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

• the array with variable size

ing variable size array

indicator is replaced by a length indicator.

SWCT\_01642] and [TPS\_SWCT\_01643].

[\[SWS\\_SomeIpXf\\_00234\]](#page-46-2)

<span id="page-46-1"></span>**7.2.4.7 Dynamic Length Arrays / Variable Size Arrays**

Optional Elements can be encoded as array with 0 to 1 elements. For the serialization

Variable size arrays are implemented in AUTOSAR as structs with two members

• a size indicator which is an integer and holds the number of valid elements in the

In SOME/IP variable size arrays are implemented in a similar manner. Only the size

In AUTOSAR also so called "old-world" variable-size array data types exist which don't have a size indicator. These are not supported by data transformation in general and hence also not supported by the SOME/IP transformer. For details, refer to [constr\_1387] ([\[7,](#page-8-8) System Template]), [TPS\_SWCT\_01644], [TPS\_SWCT\_01645], [TPS\_-

<span id="page-46-3"></span>**[SWS\_SomeIpXf\_00076]** dA variable size array embedded in a structure which also contains a size indicator shall be serialized as the concatenation of the following ele-

• the length indicator which holds the length (in bytes) of the following variable size

• the data type of the length field shall be determined as specified in

• the array shall be serialized like a static size array but does only contain the valid elements. The number of elements to serializer shall be taken from the size

<span id="page-46-2"></span>**[SWS\_SomeIpXf\_00234]** dA variable size array is represented in AUTOSAR by an [ImplementationDataType](#page-90-1) with the category STRUCTURE and two sub-elements (namely *payload* and *size indicator*). The data type of the length fields for the

47 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

• the array which contains the valid elements of the variable size array

• the array which contains the valid elements of the variable size array

• a length indicator which is an integer and holds the length (in bytes) of the follow-

SOME/IP message for an variable size array shall be determined from the [sizeOfAr](#page-20-5)[rayLengthFields](#page-20-5). If the attribute [sizeOfArrayLengthFields](#page-20-5) is not configured then the default value of 32 bit shall be used as defined by [PRS\_SOMEIP\_00945].

In case of nested variable size arrays, AUTOSAR allows to use profiles to specify size indicators which apply to more than one variable size array nested within the same [ImplementationDataType](#page-90-1). Depending on the specific profile ([dynamicArray-](#page-90-3)[SizeProfile](#page-90-3)), the data type of the of the length fields inside the SOME/IP message

The data type of the SOME/IP length field shall be determined from the single [sizeOfArrayLengthFields](#page-20-5). If the attribute [sizeOfArrayLengthFields](#page-20-5) is not configured then the default value of 32 bit shall be used as defined by [PRS\_-

All data type of the SOME/IP length fields shall be determined from the single [sizeOfArrayLengthFields](#page-20-5). If the attribute [sizeOfArrayLengthFields](#page-20-5) is not configured then the default value of 32 bit shall be used as defined by [PRS\_-

The data type of all SOME/IP length fields for all dimensions (nesting level) shall be determined from the single [sizeOfArrayLengthFields](#page-20-5). If the attribute [sizeOfArrayLengthFields](#page-20-5) is not configured then the default value of 32 bit

The data type of all SOME/IP length fields for all variable size arrays shall be determined from the single [sizeOfArrayLengthFields](#page-20-5). If the attribute [sizeO](#page-20-5)[fArrayLengthFields](#page-20-5) is not configured then the default value of 32 bit shall be

This means only the first m elements of the variable size array are serialized where m is

The layout of dynamic arrays is shown in [7.9](#page-48-2) and Figure [7.10](#page-48-3) where L\_1 and L\_2

48 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

shall be used as defined by [PRS\_SOMEIP\_00945].

used as defined by [PRS\_SOMEIP\_00945].

shall be determined differently:

SOMEIP\_00945].

SOMEIP\_00945].

• VSA\_RECTANGULAR

• VSA\_FULLY\_FLEXIBLE

the value of the size indicator.

denote the length in bytes.

c*[\(SRS\\_Xfrm\\_00101,](#page-14-0) [SRS\\_Xfrm\\_00008\)](#page-13-0)*

• VSA\_LINEAR

• VSA\_SQUARE

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

E1,k\_2

n [byte]

**Figure 7.9: One-dimensional array (dynamic length) (Example)**

In the one-dimensional array one length field is used, which carries the size in bytes of

<span id="page-48-0"></span>**[SWS\_SomeIpXf\_00235]** dIf the value of [dynamicArraySizeProfile](#page-80-2) equals VSA\_LINEAR, the value of the length field of the serialized variable size array shall be calculated based on the value of the size indicator of the AUTOSAR data type.c

The number of static length elements can be easily calculated by dividing the array

In the case of dynamical length elements the number of elements cannot be calculated

E1,k\_1

**Figure 7.10: Multidimensional array (dynamic length) (Example)**

In case of multidimensional variable size arrays, each variable size array needs to have its own length field, independent of the way how the variable size array is designed in the AUTOSAR data type (i.e. independent from the value of [dynamicAr](#page-80-2)[raySizeProfile](#page-80-2)) as specified in [\[SWS\\_SomeIpXf\\_00234\]](#page-46-2). Hence it is supported to have different length columns and different length rows in the same dimension. See

<span id="page-48-1"></span>**[SWS\_SomeIpXf\_00236]** dIf the value of [dynamicArraySizeProfile](#page-80-2) of a multidimensional variable size array equals VSA\_SQUARE, the value of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the single size indicator of the

49 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

n [byte]

<span id="page-48-3"></span>L\_1 [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

AUTOSAR data type.c*[\(SRS\\_Xfrm\\_00101,](#page-14-0) [SRS\\_Xfrm\\_00008\)](#page-13-0)*

Element\_1

Length n

8,16 or 32 bit

Length n

8,16 or 32 bit

the valid elements in the array.

*[\(SRS\\_Xfrm\\_00101,](#page-14-0) [SRS\\_Xfrm\\_00008\)](#page-13-0)*

length n by the Byte size of an element.

L\_1

k\_1 and k\_2 in Figure [7.10.](#page-48-3)

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

<span id="page-48-2"></span>element size e

In case of VSA\_SQUARE, the AUTOSAR data type only has one size indicator. The value of this size indicator will be used as base for the calculation for the value of all

<span id="page-49-2"></span>**[SWS\_SomeIpXf\_00237]** dIf the value of [dynamicArraySizeProfile](#page-80-2) of a multidimensional variable size array equals VSA\_RECTANGULAR, the values of all length fields of the nested serialized variable size arrays of the same nesting level (i.e. the same dimension) that belong to this multi-dimensional variable size array shall be calculated based on the values of the size indicators of the AUTOSAR data type for this

In case of VSA\_RECTANGULAR, the AUTOSAR data type has exactly one size indicator for each dimension of the the multi-dimensional variable size array. For all variable size arrays in one dimension, the value of the according size indicator of this dimension will be used as base for the calculation of the values of all length fields of this dimension.

<span id="page-49-3"></span>**[SWS\_SomeIpXf\_00238]** dIf the value of [dynamicArraySizeProfile](#page-80-2) of a multidimensional variable size array equals VSA\_FULLY\_FLEXIBLE, the values of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the size indicator of the corresponding variable size array that is contained in the AUTOSAR data type.c*[\(SRS\\_-](#page-14-0)*

In case of VSA\_FULLY\_FLEXIBLE, in the AUTOSAR data type the outer variable size array and each nested variable size arrays has its own size indicator. For the calculation of the values of the length fields both of the outer and all nested variable size arrays the according values of the size indicators of the AUTOSAR data type will be used as

The RTE provides a buffer where serialization result will be written into by the SOME/IP transformer which is large enough to keep the length field and a fully filled dynamic

**[SWS\_SomeIpXf\_00300]** dBitfields shall be transported as basic datatypes

A union (also called variant) is a parameter that can contain different types of elements. For example, if one defines a union of type uint8 and type uint16, the union shall carry

The union serialization will only be triggered if the pattern defined in

50 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

length fields of such a multi-dimensional variable size array.

respective nesting level.c*[\(SRS\\_Xfrm\\_00101,](#page-14-0) [SRS\\_Xfrm\\_00008\)](#page-13-0)*

*[Xfrm\\_00101,](#page-14-0) [SRS\\_Xfrm\\_00008\)](#page-13-0)*

base.

array.

<span id="page-49-0"></span>**7.2.4.8 Bitfield**

uint8/uint16/uint32.c*()*

<span id="page-49-1"></span>**7.2.4.9 Union / Variant**

an element of uint8 or uint16.

[\[SWS\\_SomeIpXf\\_00249\]](#page-50-2) applies.

<span id="page-50-2"></span>**[SWS\_SomeIpXf\_00249]** dA union shall be detected if an [Implementation-](#page-90-1)[DataType](#page-90-1) with the following pattern (named wrapped union data type) is used: [Im](#page-90-1)[plementationDataType](#page-90-1) with category STRUCTURE that contains exactly two [Im-](#page-91-0)

• memberSelector: [ImplementationDataTypeElement](#page-91-0) which represents the type field that boils down to a uint8, uint16 or uint32 [Implementation-](#page-90-1)

• payload: [ImplementationDataTypeElement](#page-91-0) of category UNION which rep-

When using different types of elements the alignment of subsequent parameters may

<span id="page-50-0"></span>**[SWS\_SomeIpXf\_00088]** dThe default serialization layout of unions in SOME/IP is

**Table 7.10: Default serialization layout of unions**

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of unions. The length

This allows the deserializer to quickly calculate the position where the data after the union begin in the serialized data stream. This gets necessary if the union contains data which are larger than expected, for example if a struct was extended with appended new members and only the first "old" members are deserialized by the

<span id="page-50-1"></span>**[SWS\_SomeIpXf\_00224]** dIf attribute [sizeOfUnionLengthFields](#page-20-6) of [SOMEIP-](#page-20-0)[TransformationISignalProps](#page-20-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00224\]](#page-50-1) also applies to nested unions which means that additionally

<span id="page-50-3"></span>**[SWS\_SomeIpXf\_00254]** dIf attribute [sizeOfUnionLengthField](#page-95-2) of [SOMEIP-](#page-94-0)[TransformationProps](#page-94-0) is set to a value greater 0, a length field shall be inserted in front of the serialized union for which the [SOMEIPTransformationProps](#page-94-0) is de-

[\[SWS\\_SomeIpXf\\_00254\]](#page-50-3) applies if the length fields of the union and all nested unions

51 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

[plementationDataTypeElement](#page-91-0)s:

resents the actual union

<span id="page-50-4"></span>shown in Table [7.10.](#page-50-4)c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

be distorted. To resolve this, padding might be needed.

Element including padding [sizeof(padding) = length - sizeof(element)]

field of a union describes the number of bytes in the union.

inserted in front of every serialized union.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

every nested union has its own length field.

fined. (See [TPS\_SYST\_02121]).c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

[DataType](#page-90-1)

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

Length field (optional)

SOME/IP transformer.

**Note:**

**Note:**

Type field

contained within the root union are configured to different values for the lengths of the

<span id="page-51-0"></span>**[SWS\_SomeIpXf\_00225]** dThe data type of the length field of the union and all nested unions within the union shall be determined by the value of [SOMEIPTransforma](#page-20-0)[tionISignalProps](#page-20-0).[sizeOfUnionLengthFields](#page-20-6) of the serialized [ISignal](#page-85-0):

<span id="page-51-4"></span>**[SWS\_SomeIpXf\_00258]** dIf [SOMEIPTransformationProps](#page-94-0).[sizeOfUnion-](#page-95-2)[LengthField](#page-95-2) is present for a union the data type of the length field for the union shall be determined by the value of [SOMEIPTransformationProps](#page-94-0).[sizeOfU-](#page-95-2)

<span id="page-51-1"></span>**[SWS\_SomeIpXf\_00226]** dThe serializing SOME/IP transformer shall write the size (in bytes) of the serialized union (including padding bytes but without the size of the length field and type field) into the length field of the union. This requirement does not apply

<span id="page-51-2"></span>**[SWS\_SomeIpXf\_00227]** dIf the length is greater than the expected length of a union (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

<span id="page-51-3"></span>**[SWS\_SomeIpXf\_00250]** dThe data type of the type field of the union shall be determined from the [ImplementationDataType](#page-90-1) of the first [Implementation-](#page-91-0)[DataTypeElement](#page-91-0) (memberSelector) in the wrapped union data type defined in

52 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

for the serialization of extensible structs and methods.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

interpret the expected data and skip the unexpected.c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

the SOME/IP transformer can use the supplied length information.

The length of the type field shall be 32, 16, 8 or 0 bits.

The type field describes the type of the element.

[\[SWS\\_SomeIpXf\\_00249\]](#page-50-2).c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

length fields via [SOMEIPTransformationProps](#page-94-0).

• *uint8* if [sizeOfUnionLengthFields](#page-20-6) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-20-6) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-20-6) equals 4

• *uint8* if [sizeOfUnionLengthFields](#page-20-6) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-20-6) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-20-6) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00225\]](#page-51-0) applies.

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

[nionLengthField](#page-95-2):

c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

See also chapter [7.2.4.3.](#page-33-0)

**Note:**

<span id="page-52-2"></span>**[SWS\_SomeIpXf\_00098]** dPossible values of the type field are defined by the data type specification of the union. The types are encoded as in the data type in ascending order starting with 1. The 0 is reserved for the NULL type - i.e. an empty union.c

<span id="page-52-4"></span>**[SWS\_SomeIpXf\_00251]** dThe value of the type field shall be set to the value defined by the first [ImplementationDataTypeElement](#page-91-0) (memberSelector) in the wrapped

<span id="page-52-3"></span>**[SWS\_SomeIpXf\_00099]** dThe element is serialized depending on the type in the type field. This also defines the length of the data. All bytes behind the data that are covered by the length, are padding. The deserializer shall skip the padding bytes by calculating the required number according to the formula given in [\[SWS\\_SomeIpXf\\_00088\]](#page-50-0).c

By using a struct in the data type definition, different padding layouts can be achieved.

In this example a length of the length field is specified as 32 bits. The union shall support a uint8 and a uint16 as elements. Both are padded to the 32 bit boundary

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

This chapter describes the protocol of SOME/IP for Client/Server and Sender/Receiver

<span id="page-52-5"></span>**[SWS\_SomeIpXf\_00106]** dFor the SOME/IP request message, the SOME/IP trans-

53 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

former on the client-ECU has to do the following for payload and header:

union data type defined in [\[SWS\\_SomeIpXf\\_00249\]](#page-50-2).c*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

**7.2.4.9.1 Example: Union of uint8/uint16 both padded to 32 bit**

*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-14-0)*

(length=4 Bytes).

Type = 1

A uint8 will be serialized like this:

A uint16 will be serialized like this:

<span id="page-52-0"></span>**7.3 Protocol specification**

<span id="page-52-1"></span>**7.3.1 Client/Server Communication**

Length = 4 Bytes

Type = 2

communication.

Length = 4 Bytes

SOME/IP Header

Payload

argument1

argumentN

…

• Optionally set the Request ID to a unique number (shall be unique for client only)

• Set the Interface Version. If [interfaceVersion](#page-20-2) of [SOMEIPTransforma](#page-20-0)[tionISignalProps](#page-20-0) is set, this shall be used. Otherwise [interfaceVersion](#page-19-2)

<span id="page-53-1"></span>**[SWS\_SomeIpXf\_00120]** dTo construct the payload of a request message all [argu](#page-83-1)[ment](#page-83-1)s of the [ClientServerOperation](#page-83-2) which have [direction](#page-81-5) IN or INOUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-81-1)s within the

**Figure 7.11: Example for serialization of a Client/Server Request**

<span id="page-53-2"></span>**[SWS\_SomeIpXf\_00200]** dIf [csErrorReaction](#page-101-2) of [TransformationISignal-](#page-101-0)[Props](#page-101-0) is set to autonomous and the returnValue parameter handed over from RTE is greater or equal to 0x80, the SOME/IP transformer for a response of a client/server communication shall generate an error message according to [\[SWS\\_SomeIpXf\\_00201\]](#page-54-1), else it shall generate a normal response according to

<span id="page-53-0"></span>**[SWS\_SomeIpXf\_00107]** dThe SOME/IP transformer on the server-ECU builds its header for the server response based on the header of the client's request and does in

54 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-26-4)

of [SOMEIPTransformationDescription](#page-19-0) shall be used.

• Set the Message Type to Request (i.e. 0x00)

[ClientServerOperation](#page-83-2).c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

SomeIpXf\_<XfId> (

\*bufferLength, IN/INOUT argument1,

\*transactionHandle,

<span id="page-53-3"></span>IN/INOUT argumentN

This can be seen graphically in Figure [7.11.](#page-53-3)

\*buffer,

[\[SWS\\_SomeIpXf\\_00107\]](#page-53-0).c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

• Set the Message Type to RESPONSE (i.e. 0x80)

…,

• Construct the payload

)

addition:

• Set the Return Code to 0x00

c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

• Construct the payload

SOME/IP Header

Payload

argument1

argumentN

…

• If the [ClientServerOperation](#page-83-2) has at least one [possibleError](#page-83-3) defined, place the return value of the executed [ClientServerOperation](#page-83-2) into the Return Code field and add 0x1F to adapt the number ranges in case the original

<span id="page-54-0"></span>**[SWS\_SomeIpXf\_00121]** dTo construct the payload of a response message all [argu](#page-83-1)[ment](#page-83-1)s of the [ClientServerOperation](#page-83-2) which have [direction](#page-81-5) INOUT or OUT shall

The [ArgumentDataPrototype](#page-81-1)s with a direction of INOUT or OUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-81-1)s within the [ClientServer-](#page-83-2)

**Figure 7.12: Example for serialization of a Client/Server Response**

<span id="page-54-1"></span>**[SWS\_SomeIpXf\_00201]** dThe SOME/IP transformer on the server-ECU builds its header for an autonomous error response based on the header of the client's request

• Adapt the return value by subtracting 0x80 from the parameter returnValue

This leads to an output of the SOME/IP transformer which is exactly as long as the

55 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

return value was different from 0x00.

c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

**Note:** See also chapter [7.2.3.7.](#page-27-1)

be serialized in the following order:

[Operation](#page-83-2).c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

…,

)

and does in addition:

c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

SOME/IP header.

**Note:** See also chapter [7.2.3.7.](#page-27-1)

This can be seen graphically in Figure [7.12.](#page-54-2)

\*buffer,

SomeIpXf\_<XfId> (

\*bufferLength, returnValue,

\*transactionHandle,

INOUT/OUT argument1,

<span id="page-54-2"></span>INOUT/OUT argumentN

• Construct no payload (the payload shall be empty)

(calculation: adaptedReturnV alue = returnV alue − 0x80)

• Place the adaptedReturnValue into the Return Code field.

• Set the Message Type to RESPONSE (i.e. 0x80)

Error messages can only be sent as a response for client/server requests, not for

<span id="page-55-4"></span>**[SWS\_SomeIpXf\_00202]** dA SOME/IP transformer on the server-ECU that builds an autonomous error response shall return with a return value equal to E\_OK (See

If the SOME/IP transformer would return with a return code different from E\_OK this would issue a hard error that prevents the RTE from sending the autonomous error

Session Handling ID counter is used to set the correct Request ID in the SOME/IP header in case of Sender/Receiver communication where session handling is acti-

<span id="page-55-1"></span>**[SWS\_SomeIpXf\_00212]** dOne Session Handling ID counter (16 Bit) has to be maintained per transformer function for Sender/Receiver communication (see [\[SWS\\_SomeIpXf\\_00138\]](#page-66-7)) if sessionHandlingSR is set to [sessionHandlingAc-](#page-95-3)

<span id="page-55-2"></span>**[SWS\_SomeIpXf\_00213]** dAll Session Handling ID counters shall be initialized with

<span id="page-55-3"></span>**[SWS\_SomeIpXf\_00108]** dThe SOME/IP transformer on the sender side of transformed Sender/Receiver communication shall construct header and payload in the fol-

[Props](#page-20-0) is not set to [sessionHandlingActive](#page-95-3)

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-26-4)

of [SOMEIPTransformationDescription](#page-19-0) shall be used.

[sageType](#page-20-10) is set to notification

**–** the current value of the Session Handling ID counter otherwise

**–** to 0x00 if [sessionHandlingSR](#page-20-9) of [SOMEIPTransformationISignal-](#page-20-0)

• Set the Interface Version. If [interfaceVersion](#page-20-2) of [SOMEIPTransforma](#page-20-0)[tionISignalProps](#page-20-0) is set, this shall be used. Otherwise [interfaceVersion](#page-19-2)

• Set the Message Type according to [messageType](#page-20-10) of [SOMEIPTransforma-](#page-20-0)

56 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**–** NOTIFICATION (0x02) shall be used in the header if attribute [mes-](#page-20-10)

Sender/Receiver communication or error messages.

[\[SWS\\_SomeIpXf\\_00141\]](#page-68-0)).c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

<span id="page-55-0"></span>**7.3.2 Sender/Receiver Communication**

[tive](#page-95-3).c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

0x0001.c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

• Construct the payload

[tionISignalProps](#page-20-0):

• Set the Request ID

**Note:**

response.

vated.

lowing way:

**–** REQUEST\_NO\_RETURN (0x01) shall be used in the header if attribute [mes-](#page-20-10)

In [\[SWS\\_SomeIpXf\\_00108\]](#page-55-3) it is specified when session handling is considered for messages which are sent. The SOME/IP transformer never checks the session ID on receiver side because the default behaviour of SOME/IP is for sender/receiver commu-

<span id="page-56-1"></span>**[SWS\_SomeIpXf\_00176]** dThe payload of a message for Sender/Receiver communication shall consists of the serialized data element that is transported.c*[\(SRS\\_Xfrm\\_-](#page-16-1)*

Error handling and return codes have to be implemented by the application when

External trigger events are used to trigger RPCs without any IN, INOUT or OUT arguments or to represent a special kind of an event without any parameters that is transmitted from a server to one or more client(s) and at which occurrence the Service Consumer shall react in a particular manner. External trigger events are realized by

<span id="page-56-2"></span>**[SWS\_SomeIpXf\_00204]** dThe SOME/IP transformer on the trigger source side of

**–** to 0x00 if [sessionHandlingSR](#page-20-9) of [SOMEIPTransformationISignal-](#page-20-0)

• Set the Interface Version. If [interfaceVersion](#page-20-2) of [SOMEIPTransforma](#page-20-0)[tionISignalProps](#page-20-0) is set, this shall be used. Otherwise [interfaceVersion](#page-19-2)

<span id="page-56-3"></span>**[SWS\_SomeIpXf\_00205]** dThe payload of a message for external trigger event com-

57 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

transformed external trigger events shall construct header in the following way:

**–** the current value of the Session Handling ID counter otherwise

[Props](#page-20-0) is not set to [sessionHandlingActive](#page-95-3)

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-26-4)

of [SOMEIPTransformationDescription](#page-19-0) shall be used.

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

[sageType](#page-20-10) is set to requestNoReturn

• Set the Return Code to 0x00

<span id="page-56-0"></span>**7.3.3 External Trigger Events**

• Set the Request ID

• Set the Return Code to 0x00

munication shall be empty.c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

nication to ignore session IDs on receiver side.

SOME/IP as fire-and-forget methods without arguments

c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

*[00102\)](#page-16-1)*

needed.

Error handling and return codes have to be implemented by the application when

The error handling will be done solely in the application. SOME/IP only transports the

Two different mechanisms for error transportation are supported: Return Code and

<span id="page-57-2"></span>**[SWS\_SomeIpXf\_00111]** dThe SOME/IP transformer shall use the Return Code error

Exceptions are specified in SOME/IP but not yet supported by this version of the

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

All messages have a return code field to carry the return code. However, only responses (Message Types 0x80 and 0x81) use this field to carry a return code to the request (Message Type 0x00) they answer. All other messages set this field to 0x00 (see Chapter [7.2.3.6\)](#page-27-0). For more detailed errors the layout of the Error Message (Message Type 0x81) can carry specific fields for error handling, e.g. an Exception String.

<span id="page-57-3"></span>**[SWS\_SomeIpXf\_00112]** dThe Error Handling via Return Code shall be based on the

<span id="page-57-4"></span>**[SWS\_SomeIpXf\_00113]** dThe Return Codes shall only be used for Client/Server

<span id="page-57-5"></span>**[SWS\_SomeIpXf\_00170]** dIn case of Client/Server communication the Return Code shall transport the [ApplicationError](#page-80-3)s of the executed [ClientServerOperation](#page-83-2)

This means: If a SOME/IP error occurred, this error is contained in the Return Code. If no SOME/IP error occurred, the Return Code contains the error (or success) code of

If an error occurs in case of client/server communication the server can be configured to create an autonomous error reaction which will be sent back to the client. In that

58 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

needed.

errors.

port.

Error Message

<span id="page-57-0"></span>**7.3.4 Error Handling**

SOME/IP transformer.

<span id="page-57-1"></span>**7.3.4.1 Return Code**

Std\_ReturnType.c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

if no SOME/IP error occurred.c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

communicationc*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

the executed server runnable.

handling.c*[\(SRS\\_Xfrm\\_00102,](#page-16-1) [SRS\\_Xfrm\\_00103\)](#page-16-2)*

Error Messages are sent instead of Response Messages.

System running the service is not reachable (inter-

Deserialization error, so that payload cannot be de-

An unexpected message type was received (e.g. REQUEST\_NO\_RETURN for a method defined as

will be specified in future versions of this document.

[ClientServerOperation](#page-83-2)s. These errors are the application errors specified by the [ClientServer-](#page-83-0)

As the range of [ApplicationError](#page-80-3)s of the [ClientServerInterface](#page-83-0) is 0x01-0x3F, the value of an [ApplicationError](#page-80-3) has to be adapted for transport over SOME/IP by adding 0x1F.

Version of SOME/IP protocol not supported

response, the SOME/IP header fields RequestId and Interface Version shall

This is realized by [\[SWS\\_SomeIpXf\\_00201\]](#page-54-1) which fills the header fields accordingly: RequestId is handed over from RTE and InterfaceVersion is consistent to the request as the configuration of the SOME/IP transformer only allows the same inter-

<span id="page-58-1"></span>**[SWS\_SomeIpXf\_00115]** dThe Return Codes of Table [7.11](#page-58-2) are currently defined and

0x04 SOMEIPXF\_E\_NOT\_READY Service ID and Method ID are known. Application

0x06 SOMEIPXF\_E\_TIMEOUT A timeout occurred (internal error code only).

not running.

serialized.

REQUEST.)

RESERVED Reserved for generic SOME/IP errors. These errors

[Interface](#page-83-0).

- Specific [ApplicationError](#page-80-3)s of

**Table 7.11: Return Codes**

When considering the transport of Client/Server messages different reliability seman-

59 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-58-0"></span>**7.3.4.2 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

nal error code only).

Interface version mismatch

be equal to the values in the header of the request message.

shall be implemented as described:c*[\(SRS\\_Xfrm\\_00102\)](#page-16-1)*

<span id="page-58-2"></span>**ID Name Description** 0x00 E\_OK No error occurred

0x01 E\_NOT\_OK An unspecified error occurred

0x0b E\_E2E Not further specified E2E error

faceVersion for request and response.

0x05 SOMEIPXF\_E\_NOT\_ REACHABLE

0x07 SOMEIPXF\_E\_WRONG\_ PROTOCOL\_ VERSION

0x08 SOMEIPXF\_E\_WRONG\_ INTERFACE\_ VERSION

MALFORMED\_MESSAGE

WRONG\_MESSAGE\_TYPE

0x09 SOMEIPXF\_E\_

0x0a SOMEIPXF\_E\_

0x0c - 0x1f

0x20 - 0x5e

tics exist:

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

When using these terms in regard to client/server communication the term applies to

While different implementations may implement different approaches, SOME/IP transformer currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding by a suitable configuration of the Ethernet

For "maybe" reliability, only a single timeout is needed, when using client/server communication in combination with UDP as transport protocol. Figure [7.13](#page-59-0) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

Response Timeout

**WaitingForResponse**

<span id="page-59-0"></span>**processing**

**Figure 7.13: State Machines for Reliability "Maybe"**

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

Additional mechanisms to reach higher reliability may be implemented in the application or in a SOME/IP implementation. Keep in mind that the communication does not have to implement these features. Chapter [7.3.4.2.1](#page-60-2) describes such optional reliability

60 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

both messages (i.e. call and response or error).

modules. Further error handling is left to the application.

signal SOMEIPXF\_E\_TIMEOUT to the client application.

/Send Request

Request Received

allow for reliable communication.

Client

Server

mechanisms.

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

<span id="page-60-2"></span>**7.3.4.2.1 Application based Error Handling**

nential back off) are outside of the SOME/IP specification.

sent.

Client

Server

**SD.**

[7.12.](#page-60-4)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-60-4"></span>**Service-ID Description** 0x0000 Reserved

<span id="page-60-3"></span>Request Received

/Send Request, set TimeoutCounter = 0

The application can easily implement "at least once" reliability by using idempotent operations (i.e. operation that can be executed multiple times without side effects) and using a simple timeout mechanism. Figure [7.14](#page-60-3) shows the state machines for "at least once" reliability using implicit acknowledgements. When the client sends out the request it starts a timer with the timeout specified for the specific method. If no response is received before the timer expires (round transition at the top), the client will retry the operation. A Typical number of retries would be 2, so that 3 requests are

The number of retries, the timeout values, and the timeout behavior (constant or expo-

TimeoutCounter == n, (No Response received)

**WaitingForResponse**

No Response Received /TimeoutCounter++

**processing**

In this chapter an overview of reserved and special identifiers are shown.

**Figure 7.14: State Machines for Reliability "At least once" (idempotent operations)**

<span id="page-60-0"></span>**7.4 Reserved and special identifiers for SOME/IP and SOME/IP-**

<span id="page-60-1"></span>**[SWS\_SomeIpXf\_00130]** dReserved and special Service-IDs are defined in Table

61 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

0xFF00 - 0xFF1F Reserved for Testing at OEM 0xFF20 - 0xFF3F Reserved for Testing at Tier-1

[7.13.](#page-61-4)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-61-4"></span>**Instance-ID Description** 0x0000 Reserved 0xFFFF All Instances

Table [7.14.](#page-61-5)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-61-5"></span>**Method-ID Description** 0x0000 Reserved 0x7FFF Reserved 0x8000 Reserved 0xFFFF Reserved

in Table [7.15.](#page-61-6)c*[\(SRS\\_Xfrm\\_00008\)](#page-13-0)*

<span id="page-61-7"></span>**Name Description**

**Description**

0x0000 SOME/IP Magic Cookie Messages 0x8000 SOME/IP Magic Cookie Messages 0x8100 SOME/IP-SD messages (events)

hostname Used to name a host or ECU.

servicename Used to name a service.

instancename Used to name an instance of a service.

<span id="page-61-6"></span>**Method-ID/Event-**

**ID**

*[00008\)](#page-13-0)*

0xFF40 - 0xFF5F 0xFF5F Reserved for ECU Internal Communication (Tier-1

**Table 7.12: Reserved and special Service-IDs**

<span id="page-61-0"></span>**[SWS\_SomeIpXf\_00131]** dReserved and special Instance-IDs are defined in Table

**Table 7.13: Reserved and special Instance-IDs**

<span id="page-61-1"></span>**[SWS\_SomeIpXf\_00132]** dReserved and special Method-IDs/Event-IDs are defined in

**Table 7.14: Reserved and special Method-IDs/Event-IDs**

<span id="page-61-2"></span>**[SWS\_SomeIpXf\_00133]** dMethod-IDs and Event-IDs of Service 0xFFFF are defined

**Table 7.15: Method-IDs and Event-IDs of Service 0xFFFF**

<span id="page-61-3"></span>**[SWS\_SomeIpXf\_00134]** dBesides "otherserv" other names are supported by the configuration option. Table [7.16](#page-61-7) gives an overview of the reserved namesc*[\(SRS\\_Xfrm\\_-](#page-13-0)*

62 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

0xFFFE Reserved for announcing non-SOME/IP service instances.

proprietary)

0xFFFF SOME/IP and SOME/IP-SD special service.

otherserv Used for non-SOME/IP Services.

<span id="page-62-0"></span>**7.5 Error Classification**

[\[14,](#page-8-15) SWS BSW General] modules.

the respective subsections below.

Error code if any other API service, except Get VersionInfo is called before the transformer module was initialized with Init or after a call to De

Error code if an invalid configuration set was

c*[\(SRS\\_BSW\\_00337\)](#page-12-2)*

<span id="page-62-2"></span>**7.5.2 Runtime Errors**

<span id="page-62-3"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-62-4"></span>**7.5.4 Production Errors**

There are no production errors.

There are no runtime errors

<span id="page-62-1"></span>**7.5.1 Development Errors**

<span id="page-62-5"></span>**[SWS\_SomeIPxf\_00184]** d

Init

selected

**Table 7.16: Reserved names of configuration options**

Section [7.5](#page-62-0) "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service called with wrong parameter SOMEIPXF\_E\_PARAM 0x03 API service called with invalid pointer SOMEIPXF\_E\_PARAM\_POINTER 0x04

63 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

SOMEIPXF\_E\_UNINIT 0x01

SOMEIPXF\_E\_INIT\_FAILED 0x02

<span id="page-63-0"></span>**7.5.5 Extended Production Errors**

ASWS Transformer General].

All Extended Production Errors valid for SOME/IP Transformer are specified in [\[3,](#page-8-4)

64 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

There are no imported types from other modules beyond those specified in [\[3,](#page-8-4) ASWS

In the Module Interlink Headers file which is imported by the SOME/IP Transformer, all [ImplementationDataType](#page-90-1)s known to the RTE are included. Using this mechanism, the SOME/IP Transformer knows all data types of data which shall be transformed.

*Description* This is the type of the data structure containing the initialization data for the transformer.

The SOME/IP transformer provides the specific interfaces generally required by [\[3,](#page-8-4)

**[SWS\_SomeIpXf\_00150]** dThe SOME/IP Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-101-1) is referenced as the first reference in the list of ordered references transformer from a [DataTransformation](#page-84-1)

That means, only the first transformer in a transformer chain can be a SOME/IP Transformer because serializer transformer are in general only allowed to be the first trans-

65 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-64-0"></span>**8 API specification**

<span id="page-64-1"></span>**8.1 Imported types**

<span id="page-64-2"></span>**8.2 Type definitions**

<span id="page-64-5"></span>**[SWS\_SomeIpXf\_00183]** d

*Kind* Structure

*Available via* SomeIpXf.h

<span id="page-64-3"></span>**8.3 Function definitions**

ASWS Transformer General].

former in a chain.

<span id="page-64-6"></span>**[SWS\_SomeIpXf\_91001]** d

*Elements*

*Name* SomeIpXf\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-12-3) [SRS\\_BSW\\_00441\)](#page-12-4)*

to a [TransformationTechnology](#page-101-1).c*()*

<span id="page-64-4"></span>**8.3.1 SomeIpXf\_ExtractProtocolHeaderFields**

implementation specific *Type* –

*Comment* –

Transformer General].

*Service Name* SomeIpXf\_ExtractProtocolHeaderFields

**)**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Available via* SomeIpXf.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

*[00002\)](#page-13-1)*

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType SomeIpXf\_ExtractProtocolHeaderFields **(**

Std\_MessageTypeType**\*** messageType, Std\_MessageResultType**\*** messageResult

<span id="page-65-4"></span>bufferLength Length of the buffer

*Return value* Std\_ReturnType E\_OK: Relevant protocol header fields have been extracted

(i.e., REQUEST and RESPONSE and OK and ERROR).

successfully.

length)) *Description* Function to extract the relevant SOME/IP protocol header fields of the message and the type of

<span id="page-65-0"></span>**[SWS\_SomeIpXf\_00296]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall extract the type of a message and the type of the message result from the SOME/IP protocol header and provide this information in a canonical representation via its output arguments.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

<span id="page-65-1"></span>**[SWS\_SomeIpXf\_00297]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall check whether the provided [bufferLength](#page-65-4) is larger or equal than the size of the protocol header processed by the SOME/IP transformer (i.e., 8 bytes). – If this is not the case, E\_NOT\_OK shall be returned. Neither [messageType](#page-65-5) nor [messageResult](#page-65-6) shall be modified in this case.c

<span id="page-65-2"></span>**[SWS\_SomeIpXf\_00298]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall check whether the value of the Protocol Version field (see [PRS\_SOMEIP\_00052]) is equal to the value defined by [PRS\_SOMEIP\_00051]. – If this is not the case, E\_NOT\_OK shall be returned. Neither [messageType](#page-65-5) nor [messageResult](#page-65-6) shall be modified in this case.c*[\(SRS\\_Xfrm\\_-](#page-13-1)*

66 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer.

<span id="page-65-5"></span>messageType Canonical representation of the message type (extracted from the transformers protocol header).

<span id="page-65-6"></span>messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

the message result. - At the time being, this is limited to the types used for C/S communication

E\_NOT\_OK: An error occurred during parsing of the SOME/IP protocol header (e.g., incorrect protocol version or insufficient buffer length (bufferLength smaller than minimal SOME/IPheader

<span id="page-65-3"></span>const uint8**\*** buffer, uint32 bufferLength,

<span id="page-66-1"></span>**[SWS\_SomeIpXf\_00299]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall check whether the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is equal REQUEST, RESPONSE, or ERROR. – If this is not the case, E\_NOT\_OK shall be returned. Neither [messageType](#page-65-5)

<span id="page-66-2"></span>**[SWS\_SomeIpXf\_00301]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall return E\_OK in all other cases.c

<span id="page-66-3"></span>**[SWS\_SomeIpXf\_00302]** dThe function [SomeIpXf\\_ExtractProtocolHead](#page-65-3)[erFields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall set [messageType](#page-65-5) to STD\_MESSAGETYPE\_REQUEST in case the value of the Message Type field (see

<span id="page-66-4"></span>**[SWS\_SomeIpXf\_00303]** dThe function [SomeIpXf\\_ExtractProtocolHead](#page-65-3)[erFields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall set [messageType](#page-65-5) to STD\_MESSAGETYPE\_RESULT in case the value of the Message Type field (see

<span id="page-66-5"></span>**[SWS\_SomeIpXf\_00304]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall set [messageResult](#page-65-6) to STD\_MESSAGERESULT\_ERROR in case the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is equal to ERROR or if the value of the Return Code field

<span id="page-66-6"></span>**[SWS\_SomeIpXf\_00305]** dThe function [SomeIpXf\\_ExtractProtocolHeader-](#page-65-3)[Fields](#page-65-3) specified in [\[SWS\\_SomeIpXf\\_91001\]](#page-64-6) shall set [messageResult](#page-65-6) to STD\_MESSAGERESULT\_OK otherwise (i.e., in case the value of the Message Type field (see [PRS\_SOMEIP\_00055]) is different from ERROR and if the value of the Return

nor [messageResult](#page-65-6) shall be modified in this case.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

[PRS\_SOMEIP\_00055]) is equal REQUEST.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

[PRS\_SOMEIP\_00055]) is equal RESULT or ERROR.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

(see [PRS\_SOMEIP\_00058]) is different from 0.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

Code field (see [PRS\_SOMEIP\_00058]) is 0.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

<span id="page-66-0"></span>**8.3.2 SomeIpXf\_<transformerId>**

*Service Name* SomeIpXf\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_<transformerId> **(**

uint8**\*** buffer, uint32**\*** bufferLength, <paramtype> dataElement

*Parameters (in)* dataElement Data element which shall be transformed

5

67 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-66-7"></span>**[SWS\_SomeIpXf\_00138]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

4

*Description* This function transforms a Sender/Receiver communication using the serialization of SOME/IP.

**[SWS\_SomeIpXf\_00228]** dIn function SomeIpXf\_<transformerId> defined in

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-8-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-8-15) SWS BSW General] (see [SWS\_-

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-66-7) exists for each transformed

**[SWS\_SomeIpXf\_00139]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-66-7) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-84-1) to a [TransformationTech](#page-101-1)[nology](#page-101-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [data-](#page-86-1)[Transformation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is refer-

**[SWS\_SomeIpXf\_00140]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-66-7) shall serialize primitive or complex data elements of Sender/Receiver communication into a linear byte array representation using the

**[SWS\_SomeIpXf\_00214]** dAfter serialization of the data, the function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-66-7) shall increment the Session Handling ID counter assigned to <transformerId> if

68 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Serialization successful

used by the RTE for buffer allocation.

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General])

Sender/Receiver communication which uses the SOME/IP serialization.

BSW\_00186] and [SWS\_BSW\_00187]).

enced by [SenderReceiverToSignalMapping](#page-95-4).c*()*

sessionHandlingSR is set to [sessionHandlingActive](#page-95-3).c*()*

*Parameters (out)*

c*()*

c*()*

*Available via* SomeIpXf.h

[\[SWS\\_SomeIpXf\\_00138\]](#page-66-7)

of the RTE

SOME/IP serialization.c*()*

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

It takes the data element as input and outputs a uint8 array containing the serialized data. The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size

**[SWS\_SomeIpXf\_00215]** dWhen the Session Handling ID counter assigned to <transformerId> is 0xFFFF and gets incremented, it shall roll-over to 0x0001 (instead of 0x0000) if sessionHandlingSR is set to [sessionHandlingActive](#page-95-3).c*()*

const Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

requests.

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

returnValue Return value from server side for transmission to the calling

defined or

data\_1 Client/Server operation argument which shall be transformed (in

data\_n Client/Server operation argument which shall be transformed (in

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

takes the operation arguments and optionally the return value as input and outputs a uint8 array

The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size

sequenceCounter) needed to differentiate between multiple

client. This argument is only available for serializers of the

• autonomous error reaction is activated

the same order as in the corresponding interface)

the same order as in the corresponding interface)

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

• the ClientServerOperation has at least one PossibleError

response of a Client/Server communication if

<span id="page-68-0"></span>**[SWS\_SomeIpXf\_00141]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* SomeIpXf.h

[\[SWS\\_SomeIpXf\\_00141\]](#page-68-0)

*Parameters (out)*

c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* SomeIpXf\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_<transformerId> **(**

uint8**\*** buffer, uint32**\*** bufferLength,

... ...

*Return value* uint8 0x00 (E\_OK): Serialization successful

used by the RTE for buffer allocation.

containing the serialized data.

bufferLength Used length of the buffer

*Description* This function transforms a Client/Server communication using the serialization of SOME/IP. It

**[SWS\_SomeIpXf\_00229]** dIn function SomeIpXf\_<transformerId> defined in

69 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**[**Std\_ReturnType returnValue**]**, <paramtype> data\_1, **...** <paramtype> data\_n

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-8-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-8-15) SWS BSW General] (see [SWS\_-

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the client it serializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the server it serializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-83-2). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-83-2) because the return

<span id="page-69-1"></span>**[SWS\_SomeIpXf\_00142]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-84-1) to a [TransformationTech](#page-101-1)[nology](#page-101-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [dataTransformation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is referenced by [ClientServerToSignalMapping](#page-83-4) in the [callSignal](#page-83-5) or [re-](#page-84-2)

Due to [\[SWS\\_SomeIpXf\\_00142\]](#page-69-1), the API of [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) exists both on

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) shall serialize all primitive or complex operation arguments and the return value (if executed on server side) of Client/Server communication into a linear byte array representation using the SOME/IP

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) shall ignore all arguments data\_1, ..., data\_n if the return code is greater or equal to 0x80 because

70 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**[SWS\_SomeIpXf\_00143]** dThe function SomeIpXf\_<transformerId>

<span id="page-69-0"></span>**[SWS\_SomeIpXf\_00203]** dThe function SomeIpXf\_<transformerId>

they are not filled with meaningful values.c*[\(SRS\\_Xfrm\\_00105\)](#page-16-3)*

BSW\_00186] and [SWS\_BSW\_00187]).

code of the operation has to be transmitted.

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-83-2). The argument returnValue doesn't exist.

of the RTE

c*()*

tion.

[turnSignal](#page-84-2).c*()*

client and server.

serialization.c*()*

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size

0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred

bufferLength Used length of the buffer

*Description* This function transforms an external trigger event using the serialization of SOME/IP. It takes

**[SWS\_SomeIpXf\_00230]** dIn function SomeIpXf\_<transformerId> defined in

This function specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-70-0) exists on the trigger source side for

<span id="page-70-1"></span>**[SWS\_SomeIpXf\_00207]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-70-0) shall exist for the first referenced [TransformationTech](#page-101-1)[nology](#page-101-1) in the ordered [transformerChain](#page-84-3) of a [DataTransformation](#page-84-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [dataTransfor](#page-86-1)[mation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is referenced by a

<span id="page-70-2"></span>**[SWS\_SomeIpXf\_00208]** dThe function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-70-0) shall serialize an external trigger event into a linear byte array

As an external trigger event consists of an [ISignal](#page-85-0) with length equal to zero, the

71 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

each transformed external trigger event which uses SOME/IP transformation.

• transformerId shall be the name pattern for the transformer specified in

*Return value* uint8 0x00 (E\_OK): Serialization successful

trigger as input and outputs a uint8 array.

used by the RTE for buffer allocation.

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General]).

representation using the SOME/IP serialization.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

serialized SOME/IP message only contains a header but no payload.

[TriggerToSignalMapping](#page-102-2).c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

<span id="page-70-0"></span>**[SWS\_SomeIpXf\_00206]** d

*Service ID [hex]* 0x03

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* SomeIpXf.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

c*()*

[\[SWS\\_SomeIpXf\\_00206\]](#page-70-0)

*Service Name* SomeIpXf\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_<transformerId> **(**

uint8**\*** buffer, uint32**\*** bufferLength

<span id="page-71-0"></span>**8.3.3 SomeIpXf\_Inv\_<transformerId>**

*Service Name* SomeIpXf\_Inv\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength, <type>**\*** dataElement

buffer Buffer allocated by the RTE, where the still serialized data are

contains the deserialized data element

version of serialized data is not supported.

message type was not expected.

SOME/IP. It takes the uint8 array containing the serialized data as input and outputs the original

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received

stored by the Rte

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Deserialization successful

*Parameters (out)* dataElement Data element which is the result of the transformation and

output.

**[SWS\_SomeIpXf\_00231]** dIn function SomeIpXf\_Inv\_<transformerId> defined

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-71-1) exists for each transformed

**[SWS\_SomeIpXf\_00146]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-71-1) shall exist for the first reference in the list of ordered

72 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Description* This function deserializes a Sender/Receiver communication using the deserialization of

data element which will be passed to the RTE.

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General]).

Sender/Receiver communication which uses the SOME/IP serialization.

<span id="page-71-1"></span>**[SWS\_SomeIpXf\_00144]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* SomeIpXf.h

in [\[SWS\\_SomeIpXf\\_00144\]](#page-71-1)

ties of the RTE

c*()*

c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

references transformer from a [DataTransformation](#page-84-1) to a [Transformation-](#page-101-1)[Technology](#page-101-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [dataTransformation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is

**[SWS\_SomeIpXf\_00147]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-71-1) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver communication using the SOME/IP dese-

<span id="page-72-0"></span>**[SWS\_SomeIpXf\_00264]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-71-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-12-5)*

Rte\_Cs\_TransactionHandleType**\*** TransactionHandle,

buffer Buffer allocated by the RTE, where the still serialized data are

TransactionHandle Transaction handle according to [SWS\_Rte\_08732] (clientId and

returnValue Return value from server side for transmission to the calling

defined or

data Client/Server operation argument which shall be transformed (in

sequenceCounter) needed to differentiate between multiple

client. This argument is only available for serializers of the

• autonomous error reaction is activated

the same order as in the corresponding interface)

• the ClientServerOperation has at least one PossibleError

response of a Client/Server communication if

stored by the Rte

requests.

5

73 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

referenced by [SenderReceiverToSignalMapping](#page-95-4).c*()*

rialization.c*()*

*[00001,](#page-12-5) [SRS\\_Xfrm\\_00004\)](#page-13-2)*

<span id="page-72-1"></span>**[SWS\_SomeIpXf\_00145]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (in)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SomeIpXf\_Inv\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength,

**[**<paramtype> data**]**

**[**Std\_ReturnType**\*** returnValue**]**,

bufferLength Used length of the buffer

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received

version of serialized data is not supported.

message type was not expected.

It takes the uint8 array containing the serialized data as input and outputs the return value of the server runnable and the operation arguments which have to be passed from the server to

4

output.

*Description* This function deserializes a Client/Server communication using the deserialization of SOME/IP.

**[SWS\_SomeIpXf\_00232]** dIn function SomeIpXf\_Inv\_<transformerId> defined

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[15,](#page-8-16) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_- 00485], and [SRS\_BSW\_00486]) and [\[14,](#page-8-15) SWS BSW General] (see [SWS\_-

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the server it deserializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the client it deserializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-83-2). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-83-2) because the return

74 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Return value* uint8 0x00 (E\_OK): Deserialization successful

the client.

BSW\_00186] and [SWS\_BSW\_00187]).

code of the operation has to be transmitted

<span id="page-73-0"></span>**[SWS\_SomeIpXf\_00148]** d

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-83-2). The argument returnValue doesn't exist.

*Available via* SomeIpXf.h

in [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1)

ties of the RTE

c*()*

c*()*

tion.

The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-84-1) to a [Transformation-](#page-101-1)[Technology](#page-101-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [dataTransformation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is referenced by [ClientServerToSignalMapping](#page-83-4) in the [callSignal](#page-83-5) or

Due to [\[SWS\\_SomeIpXf\\_00148\]](#page-73-0), the API of [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1) exists both on

**[SWS\_SomeIpXf\_00149]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1) shall deserialize a linear byte array which contains primitive or complex operation arguments and the return value (if executed on client

<span id="page-74-0"></span>**[SWS\_SomeIpXf\_00265]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-12-5)*

buffer Buffer allocated by the RTE, where the still serialized data are

version of serialized data is not supported.

message type was not expected.

0x01 (E\_NO\_DATA): No data available which can be deserialized 0x81 (E\_SER\_GENERIC\_ERROR): A generic error occurred 0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't match the sending transformer. 0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface

0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is not able to produce an

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The received

stored by the Rte

output.

75 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Description* This function deserializes an external trigger event using the deserialization of SOME/IP.

bufferLength Used length of the buffer

*Return value* uint8 0x00 (E\_OK): Deserialization successful

side) of Client/Server communication using the SOME/IP deserialization.c*()*

[returnSignal](#page-84-2).c*()*

client and server.

*[00001,](#page-12-5) [SRS\\_Xfrm\\_00004\)](#page-13-2)*

<span id="page-74-1"></span>**[SWS\_SomeIpXf\_00209]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* SomeIpXf.h

c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* SomeIpXf\_Inv\_<transformerId>

**)**

*Syntax* uint8 SomeIpXf\_Inv\_<transformerId> **(**

const uint8**\*** buffer, uint32 bufferLength

**[SWS\_SomeIpXf\_00233]** dIn function SomeIpXf\_Inv\_<transformerId> defined

This function specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1) exists on the trigger sink side for

<span id="page-75-3"></span>**[SWS\_SomeIpXf\_00210]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1) shall exist for the first referenced [Transformation-](#page-101-1)[Technology](#page-101-1) in the ordered [transformerChain](#page-84-3) of a [DataTransformation](#page-84-1) if the [DataTransformation](#page-84-1) is referenced by an [ISignal](#page-85-0) in the role [dataTransfor](#page-86-1)[mation](#page-86-1) where the [ISignal](#page-85-0) references a [SystemSignal](#page-100-1) which is referenced by a

<span id="page-75-4"></span>**[SWS\_SomeIpXf\_00211]** dThe function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1) shall deserialize a linear byte array to an external

<span id="page-75-2"></span>**[SWS\_SomeIpXf\_00266]** dIf SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1) is called with buffer equal to NULL\_PTR and buffer-Length equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA.c*[\(SRS\\_Xfrm\\_-](#page-12-5)*

As an external trigger event consists of an [ISignal](#page-85-0) with length = 64 Bit, the serialized

const SomeIpXf\_ConfigType**\*** config

*Parameters (in)* config Pointer to the transformer's configuration data.

5

76 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Description* This service initializes the transformer for the further processing.

each transformed external trigger event which uses SOME/IP transformation.

[SWS\_Xfrm\_00062] ([\[3,](#page-8-4) ASWS Transformer General]).

trigger event using the SOME/IP deserialization.c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

SOME/IP message only contains a header but no payload.

[TriggerToSignalMapping](#page-102-2).c*[\(SRS\\_Xfrm\\_00002\)](#page-13-1)*

• transformerId shall be the name pattern for the transformer specified in

in [\[SWS\\_SomeIpXf\\_00209\]](#page-74-1)

*[00001,](#page-12-5) [SRS\\_Xfrm\\_00004\)](#page-13-2)*

<span id="page-75-0"></span>**8.3.4 SomeIpXf\_Init**

<span id="page-75-1"></span>**[SWS\_SomeIpXf\_00181]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service Name* SomeIpXf\_Init

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void SomeIpXf\_Init **(**

**)**

c*()*

4

*Available via* SomeIpXf.h

<span id="page-76-0"></span>**8.3.5 SomeIpXf\_DeInit**

<span id="page-76-3"></span>**[SWS\_SomeIpXf\_00182]** d

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SomeIpXf.h

*Service Name* SomeIpXf\_DeInit

*Syntax* void SomeIpXf\_DeInit **(**

void **)**

*Description* This service deinitializes the transformer.

c*[\(SRS\\_BSW\\_00407,](#page-12-6) [SRS\\_BSW\\_00411\)](#page-12-7)*

<span id="page-76-1"></span>**8.3.6 SomeIpXf\_GetVersionInfo**

*Service Name* SomeIpXf\_GetVersionInfo

**)**

*Syntax* void SomeIpXf\_GetVersionInfo **(**

Std\_VersionInfoType**\*** VersionInfo

*Description* This service returns the version information of the called transformer module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

77 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-76-2"></span>**[SWS\_SomeIpXf\_00180]** d

*Service ID [hex]* 0x00

*Return value* None

*Available via* SomeIpXf.h

c*[\(SRS\\_BSW\\_00407,](#page-12-6) [SRS\\_BSW\\_00411\)](#page-12-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(SRS\\_BSW\\_00407,](#page-12-6) [SRS\\_BSW\\_00411\)](#page-12-7)*

<span id="page-77-0"></span>**8.4 Callback notifications**

There are no callback notifications.

<span id="page-77-1"></span>**8.5 Scheduled functions**

<span id="page-77-2"></span>**8.6 Expected interfaces**

There are no expected interfaces.

SOME/IP Transformer has no scheduled functions

78 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-78-0"></span>**9 Sequence diagrams**

There are no sequence diagrams applicable to SOME/IP Transformer.

79 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-79-0"></span>**10 Configuration specification**

EcuC shall be set to SomeIpXf.c*[\(SRS\\_BSW\\_00159\)](#page-12-8)*

EcuC defined in [\[3,](#page-8-4) ASWS Transformer General] shall be used.

There is no module specific configuration available to the SOME/IP Transformer. The

<span id="page-79-1"></span>**[SWS\_SomeIpXf\_00185]** dThe [apiServicePrefix](#page-85-1) of the SOME/IP transformer's

80 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-80-0"></span>**A Referenced Meta Classes**

*Class* **ApplicationArrayDataType**

dynamicArray SizeProfile

element ApplicationArray

*Class* **ApplicationError**

Element

*Class* **ApplicationPrimitiveDataType**

*Referrable*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *ApplicationDataType*, *AtpBlueprint*, *Atp*

<span id="page-80-3"></span>**Table A.1: ApplicationArrayDataType**

*Note* This is a user-defined error that is associated with an element of an AUTOSAR interface. It is specific for the particular functionality or service provided by the AUTOSAR software component.

errorCode Integer 0..1 attr The RTE generator is forced to assign this value to the

<span id="page-80-1"></span>**Table A.2: ApplicationError**

*Base ARElement*, *ARObject*, *ApplicationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table A.3: ApplicationPrimitiveDataType**

81 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*[AutosarDataType](#page-81-0)*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *PackageableElement*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-81-0)*, *CollectableElement*, *[Identifiable](#page-87-0)*, *Multilanguage*

<span id="page-80-2"></span>String 0..1 attr Specifies the profile which the array will follow if it is a

variable size array.

an interpolation routine.

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

corresponding error symbol. Note that for error codes certain ranges are predefined (see RTE specification).

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Referrable*, *PackageableElement*, *Referrable*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Base ARObject*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

<span id="page-81-1"></span>0..1 attr This attribute specifies the direction of the argument

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

primitive arguments and structures.

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

prototype.

*Class* **ArgumentDataPrototype**

<span id="page-81-5"></span>direction ArgumentDirection Enum

serverArgument ImplPolicy

<span id="page-81-2"></span>swDataDef Props

*Referrable*, *Referrable*

ServerArgumentImpl PolicyEnum

*Enumeration* **ArraySizeSemanticsEnum**

*Class AutosarDataType* (abstract)

*Class BaseType* (abstract)

*Subclasses* [SwBaseType](#page-96-0)

*Package* M2::MSR::AsamHdo::BaseTypes

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Literal Description*

is to be interpreted.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *Referrable*

*Subclasses AbstractImplementationDataType*, *ApplicationDataType Attribute Type Mult. Kind Note*

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *[DataPrototype](#page-84-0)*, *[Identifiable](#page-87-0)*, *Multilanguage*

<span id="page-81-6"></span>**Table A.4: ArgumentDataPrototype**

*Note* This type controls how the information about the number of elements in an ApplicationArrayDataType

<span id="page-81-4"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of elements.

variableSize This implies that the actual number of elements in the ApplicationArrayDataType might vary at

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-87-0)*, *Multilanguage*

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-81-0"></span>**Table A.5: ArraySizeSemanticsEnum**

[SwDataDefProps](#page-96-1) 0..1 aggr The properties of this AutosarDataType.

<span id="page-81-3"></span>**Table A.6: AutosarDataType**

5

82 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

run-time. The value of arraySize represents the maximum number of elements in the array.

4

<span id="page-82-2"></span>**Table A.7: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

<span id="page-82-3"></span>byteOrder [ByteOrderEnum](#page-20-1) 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 attr This specifies, how an object of the current BaseType is

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:**xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:**xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

**Table A.8: BaseTypeDirectDefinition**

83 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

MCM systems.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

*Class BaseType* (abstract)

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition*

String

BaseTypeEncoding

<span id="page-82-0"></span>baseType Definition

<span id="page-82-1"></span>baseType Encoding

native Declaration

*Class* **ClientServerInterface**

*Class* **ClientServerOperation**

<span id="page-83-1"></span>argument (ordered)

<span id="page-83-2"></span>*Referrable*

*Class* **ClientServerToSignalMapping**

*Base ARObject*, *DataMapping*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-83-0"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

operation [ClientServerOperation](#page-83-2) \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError [ApplicationError](#page-80-3) \* aggr Application errors that are defined as part of this interface. **Table A.9: ClientServerInterface**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*,

[ArgumentDataPrototype](#page-81-1) \* aggr An argument of this ClientServerOperation

diagArgIntegrity Boolean 0..1 attr This attribute shall only be used in the implementation of

<span id="page-83-3"></span>possibleError [ApplicationError](#page-80-3) \* ref Possible errors that may by raised by the referring

<span id="page-83-4"></span>**Table A.10: ClientServerOperation**

<span id="page-83-5"></span>callSignal [SystemSignal](#page-100-1) 1 ref Reference to the callSignal to which the IN and INOUT

5

84 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

shared buffer.

ArgumentDataPrototypes are mapped.

operation.

**Tags:**vh.latestBindingTime=blueprintDerivationTime

**Tags:**vh.latestBindingTime=blueprintDerivationTime

diagnostic routines to support the case where input and output arguments are allocated in a shared buffer and might unintentionally overwrite input arguments by tentative write operations to output arguments.

This situation can happen during sliced execution or while output parameters are arrays (call by reference). The value true means that the ClientServerOperation is aware of the usage of a shared buffer and takes precautions to avoid unintentional overwrite of input arguments. If the attribute does not exist or is set to false the Client ServerOperation does not have to consider the usage of a

to a call SystemSignal and a return SystemSignal. **InstanceRef implemented by:**OperationInSystem

INOUT ArgumentDataPrototypes are mapped.

which apply on data prototype level.

0..1 attr This attribute controls the kind of DataTransformation to

if no input data are available.

1..\* ref This attribute represents the definition of a chain of

<span id="page-84-4"></span>transformers that are supposed to be executed according to the order of being referenced from DataTransformation.

4

<span id="page-84-2"></span>returnSignal [SystemSignal](#page-100-1) 0..1 ref Reference to the returnSignal to which the OUT and

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *AutosarDataPrototype*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable*

*Note* A DataTransformation represents a transformer chain. It is an ordered list of transformers.

<span id="page-84-0"></span>**Table A.11: ClientServerToSignalMapping**

<span id="page-84-1"></span>**Table A.12: DataPrototype**

**Table A.13: DataTransformation**

**Table A.14: DataTransformationErrorHandlingEnum**

85 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions *Note* This enumeration defines different ways how a RunnableEntity shall handle transformer errors.

The runnable implements the handling of transformer errors.

A runnable does not handle transformer errors.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

[ClientServerOperation](#page-83-2) 1 iref Reference to a ClientServerOperation, which is mapped

InstanceRef

[SwDataDefProps](#page-96-1) 0..1 aggr This property allows to specify data definition properties

be applied.

Boolean 1 attr Specifies whether the transformer chain is executed even

*Class* **ClientServerToSignalMapping**

*Class DataPrototype* (abstract)

*Class* **DataTransformation**

Enum

*Literal Description*

noTransformerError

<span id="page-84-5"></span>transformerError Handling

<span id="page-84-6"></span>Handling

[Transformation](#page-101-1) [Technology](#page-101-1)

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

DataTransformationKind

*Enumeration* **DataTransformationErrorHandlingEnum**

clientServer Operation

swDataDef Props

data

Kind

Data Unavailability

Transformation

executeDespite

<span id="page-84-3"></span>transformer Chain (ordered)

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is described with this attribute.

(previously known as post-build selectable configuration

Definition to the Standardized Module Definition it refines.

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this EcucModuleDef has the category VENDOR\_SPECIFIC\_MODULE\_ DEFINITION this reference is mandatory.

this software module. This attribute is optional if the Ecuc ModuleDef has the category STANDARDIZED\_ MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_ MODULE\_DEFINITION then this attribute is mandatory.

sets). TRUE means yes, FALSE means no.

In case this EcucModuleDef has the category

\* attr Specifies which ConfigurationVariants are supported by

*Class* **EcucModuleDef**

postBuildVariant Support

refinedModule

supported ConfigVariant

*Class* **ISignal**

Def

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

**Tags:**atp.recommendedPackage=EcucModuleDefs

<span id="page-85-2"></span>as well as ECU Infrastructure.

*Attribute Type Mult. Kind Note*

EcucConfiguration VariantEnum

SystemSignalGroup.

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* Used as the top-level element for configuration definition for Software Modules, including BSW and RTE

<span id="page-85-1"></span>*DefinitionElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

Prefix.

**Tags:**

[EcucModuleDef](#page-85-2) 0..1 ref Optional reference from the Vendor Specific Module

**Table A.15: EcucModuleDef**

*Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Packageable*

5

86 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed for each ISignalToIPduMapping. ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild

In case of the SystemSignalGroup an ISignal shall be created for each SystemSignal contained in the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

<span id="page-85-0"></span>sent in different SignalIPdus to multiple receivers.

**Tags:**atp.recommendedPackage=ISignals

configured Com Stack (see ECUC Parameter Mapping).

Boolean 0..1 attr Indicates if a module supports different post-build variants

specific module definition. **Stereotypes:** atpSplitable

**Stereotypes:** atpUriDef

atp.Splitkey=container.shortName xml.sequenceOffset=11

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpDefinition*, *CollectableElement*, *Ecuc*

apiServicePrefix CIdentifier 0..1 attr For CDD modules this attribute holds the apiService

container EcucContainerDef \* aggr Aggregates the top-level container definitions of this

represents the transformer chain that is used to transform

the data that shall be placed inside this ISignal. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataTransformation.dataTransformation, dataTransformation.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well

If the policy "networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in the ComSpec are not fulfilled by the networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy" policy can be

System Description doesn't use a complete Software Component Description (VFB View). This supports the

This value can be used to configure the Signal's "Init

If a full DataMapping exist for the SystemSignal this information may be available from a configured Sender ComSpec and ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

results in a UINT8\_N / UINT8\_DYN ComSignalType in the

from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length

usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder"

The attribute "dataTypePolicy" in the SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from

5

the network representation of the ComSpec.

as subsequent integrity checks.

inclusion of legacy system signals.

4

dataTypePolicy DataTypePolicyEnum 1 attr With the aggregation of SwDataDefProps an ISignal

initValue ValueSpecification 0..1 aggr Optional definition of a ISignal's initValue in case the

iSignalProps ISignalProps 0..1 aggr Additional optional ISignal properties that may be stored

iSignalType ISignalTypeEnum 0..1 attr This attribute defines whether this iSignal is an array that

length UnlimitedInteger 1 attr Size of the signal in bits. The size needs to be derived

5

87 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-86-1"></span>[DataTransformation](#page-84-1) 0..1 ref Optional reference to a DataTransformation which

**Tags:**

chosen.

Value".

in different files.

signals.

[SwDataDefProps](#page-96-1) 0..1 aggr Specification of the actual network representation. The

shall not be used.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=iSignalProps

COM configuration or a primitive type.

The ISignal length of zero bits is allowed.

*Class* **ISignal**

data

<span id="page-86-0"></span>network Representation Props

Transformation

4 If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the

network representation of the ComSpec.

Value" and the Data Semantics.

\* aggr A transformer chain consists of an ordered list of

transmitted in the ISignal.

ValueSpecification 0..1 aggr Defines and enables the ComTimeoutSubstituition for this ISignal.

In case that the System Description doesn't use a complete Software Component Description (VFB View) this element is used to configure "ComSignalDataInvalid

transformers. The ISignal specific configuration properties for each transformer are defined in the TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the TransformationTechnology class.

4

systemSignal [SystemSignal](#page-100-1) 1 ref Reference to the System Signal that is supposed to be

**Table A.16: ISignal**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

88 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-87-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, [ApplicationError,](#page-80-3) ApplicationPartitionToEcuPartition Mapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp Feature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressable Object*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResourceDefinition, Block State, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-83-2) Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEvent Group, CouplingPort, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareCluster ResourceToApplicationPartitionMapping, CpSoftwareClusterToEcuInstanceMapping, CpSoftwareCluster ToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, [DataTransformation,](#page-84-1) Dependency OnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidation Condition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, F MFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstance Descriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *Frame Triggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignal ToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, Mc DataInstance, MemorySection, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical* 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Class* **ISignal**

timeout Substitution Value

transformation ISignalProps

[TransformationISignal](#page-101-0)

*Base ARObject*, *MultilanguageReferrable*, *Referrable*

[Props](#page-101-0)

*Class Identifiable* (abstract)

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-88-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

89 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published 5

question is built or is used. Therefore it is a

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mult. Kind Note*

4 *Channel*, PortElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, Possible ErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, Rte EventInCompositionSeparation, RteEventInCompositionToOsTaskProxyMapping, RteEventInSystem Separation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEvent ContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *Spec ElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcTo ImplMapping, SystemMapping, TDCpSoftwareClusterMapping, TDCpSoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, Traceable Table, TraceableText, *TracedFailure*, *TransformationProps*, [TransformationTechnology,](#page-101-1) Trigger, Variable

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

4 in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

omitted, DCE is assumed. An example is

software delivered with this implementation.

**Tags:**vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

this implementation. The aggregtion is <<atpSplitable>>

Implementation model, this description will be added later

**Tags:**vh.latestBindingTime=preCompileTime

because in case of an already exisiting BSW

0..1 attr Programming language the implementation was created

in the process, namely at code generation time.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=mcSupport

this implementation.

been released.

manage the timestamp. **Tags:**xml.attribute=true

4

**Table A.17: Identifiable**

BuildActionManifest 0..1 ref A manifest specifying the intended build actions for the

been released

DependencyOnArtifact \* aggr Relates to an artifact that will be generated during the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Packageable*

codeDescriptor Code \* aggr Specifies the provided implementation code.

compiler Compiler \* aggr Specifies the compiler for which this implementation has

hwElement HwElement \* ref The hardware elements (e.g. the processor) required for

mcSupport McSupportData 0..1 aggr The measurement & calibration support data belonging to

5

90 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

in.

linker Linker \* aggr Specifies the linker for which this implementation has

*Class Identifiable* (abstract)

*Class Implementation* (abstract)

buildAction Manifest

generated Artifact

programming Language

*Element*, *Referrable Subclasses* BswImplementation, SwcImplementation

Programminglanguage

Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

implementation might cause different dependencies, e.g.

implementations. Different algorithms in the

**Tags:**vh.latestBindingTime=preCompileTime

generate additional artifacts during integration.

**Tags:**vh.latestBindingTime=preCompileTime

are described within the ResourceConsumption class.

**Tags:**atp.Splitkey=resourceConsumption.shortName

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

contains three levels (like major, minor, patch), its values

the number of used libraries. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

Implementtion or for both.

are vendor specific.

AUTOSAR vendor list

DependencyOnArtifact \* aggr Relates this Implementation to a generator tool in order to

ResourceConsumption 0..1 aggr All static and dynamic resources for each implementation

SwcBswMapping 0..1 ref This allows a mapping between an SWC and a BSW

swVersion RevisionLabelString 0..1 attr Software version of this implementation. The numbering

<span id="page-90-1"></span>**Table A.18: Implementation**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

91 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*AtpType*, *[AutosarDataType](#page-81-0)*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-90-3"></span>String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

String 0..1 attr Optional: code generator used.

<span id="page-90-0"></span>vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

4

requiredArtifact DependencyOnArtifact \* aggr Specifies that this Implementation depends on the

*Class Implementation* (abstract)

*Class* **ImplementationDataType**

C-code.

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

required GeneratorTool

resource Consumption

swcBsw Mapping

usedCode Generator

dynamicArray SizeProfile

<span id="page-90-2"></span>isStructWith Optional Element

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

of an array. It shall only be used if the enclosing ImplementationDataType constitutes an array.

**Tags:**vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.19: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

arrayImplPolicy ArrayImplPolicyEnum 0..1 attr This attribute controls the implementation of the payload

<span id="page-91-1"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

5

92 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

array element.

variable size array.

therefore be ignored.

validity at the receiving end.

array size.

**Stereotypes:** atpVariation

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

• It can represent the elements of an array, defining the element type and array size

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

ArraySizeHandling

[ArraySizeSemantics](#page-81-6)

Enum

<span id="page-91-2"></span>[Enum](#page-81-6)

type.

DataType.

<span id="page-91-0"></span>definitions.

*Class* **ImplementationDataType**

[ImplementationData](#page-91-0) [TypeElement](#page-91-0)

*Class* **ImplementationDataTypeElement**

where it is aggregated.

subElement (ordered)

arraySize Handling

arraySize Semantics

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

DataType representing a structure.

\* aggr Describes a read only memory object containing

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:**atp.Splitkey=dataTypeMapping

**Tags:**atp.Splitkey=constantValueMapping

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

[SwDataDefProps](#page-96-1) 0..1 aggr The properties of this ImplementationDataTypeElement.

Behavior.

**Tags:**

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

5

93 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

<span id="page-92-0"></span>**Table A.20: ImplementationDataTypeElement**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*,

*Class* **ImplementationDataTypeElement**

*Class InternalBehavior* (abstract)

*Referrable*

ParameterData Prototype

modules/clusters.

*Subclasses* BswInternalBehavior, SwcInternalBehavior

ConstantSpecification MappingSet

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

[ImplementationData](#page-91-0) [TypeElement](#page-91-0)

subElement (ordered)

swDataDef Props

constant Memory

constantValue Mapping

dataType Mapping

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

API reference for deriving a pointer to an object.

Prototype that is referenced by this PortAPIOption shall

0..1 attr This specifies whether a RunnableEntity accessing a Port

specifically handle transformer errors or not.

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

BswModuleEntities.

**Tags:**

**Tags:**

**Tags:**

communicate over a PortPrototype (for calls into a RunnableEntity as well as for calls from a Runnable

Boolean 0..1 attr If set to true, the software-component is able to use the

<span id="page-93-1"></span>**Table A.21: InternalBehavior**

5

94 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions *Note* Options how to generate the signatures of calls for an AtomicSwComponentType in order to

staticMemory VariableDataPrototype \* aggr Describes a read and writeable static memory object

4

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

*Class InternalBehavior* (abstract)

ExclusiveAreaNesting

Order

*Class* **PortAPIOption**

*Base ARObject*

errorHandling [DataTransformation](#page-84-4)

enableTake Address

Entity to the PortPrototype).

<span id="page-93-0"></span>[ErrorHandlingEnum](#page-84-4)

*Attribute Type Mult. Kind Note*

exclusiveArea NestingOrder

generated for the associated port which means that the software-component is able to access the actions on a port via a pointer to an object representing a port. This allows e.g. iterating over ports in a loop. This option has no effect for PPortPrototypes of client/server interfaces.

the RunnableEntitys which access a PortPrototype that it

Prototype that is referenced by this PortAPIOption shall be able to forward a status to the transformer chain.

communication over this port

referenced by this PortAPIOption.

0..1 attr This specifies whether a RunnableEntity accessing a Port

0..1 tref The implementation type of this argument value. It should not be composite type or a pointer.

> added by the SOME/IP transformer after the serialized data of the variable data length data element. The

Bytes) that will be put in front of the referenced Array in

Bytes) that will be put in front of the referenced String in

Bytes) that will be put in front of a Structure in the SOME/

alignment shall be specified in Bits.

the SOME/IP message.

the SOME/IP message.

**Stereotypes:** isOfType

\* aggr An argument value defined by this port.

SwcSupportedFeature \* aggr This collection specifies which features are supported by

4

indirectAPI Boolean 0..1 attr If set to true this attribute specifies an "indirect API" to be

port PortPrototype 0..1 ref The option is valid for generated functions related to

<span id="page-94-4"></span>**Table A.22: PortAPIOption**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPIOptions

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the ClientServerOperations

<span id="page-94-0"></span>**Table A.23: PortDefinedArgumentValue**

*Note* The class SOMEIPTransformationProps specifies SOME/IP specific configuration properties.

<span id="page-94-1"></span>alignment PositiveInteger 0..1 attr Defines the padding for alignment purposes that will be

<span id="page-94-3"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

PositiveInteger 0..1 attr This attribute describes the size of the length field (in

<span id="page-94-2"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

5

95 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

IP message.

*Base ARObject*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable*, *TransformationProps*

provided by a given PortPrototype. Note that this is restricted to PPortPrototypes of a ClientServer

*Class* **PortAPIOption**

[PortDefinedArgument](#page-94-4)

DataTransformation StatusForwardingEnum

[Value](#page-94-4)

*Class* **PortDefinedArgumentValue**

Interface.

*Class* **SOMEIPTransformationProps**

valueType [ImplementationData](#page-90-1) [Type](#page-90-1)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Attribute Type Mult. Kind Note*

value ValueSpecification 0..1 aggr Specifies the actual value.

*Base ARObject*

portArgValue (ordered)

supported Feature

transformer Status Forwarding

sizeOfArray LengthField

sizeOfString LengthField

sizeOfStruct LengthField

Bytes) that will be put in front of a Union in the SOME/IP

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:**VariableDataPrototypeIn

the sending DataPrototype that is defined in the Port Prototype and the physicalProps defined for the System

4

**Table A.24: SOMEIPTransformationProps**

<span id="page-95-1"></span>**Table A.25: SOMEIPTransformerSessionHandlingEnum**

<span id="page-95-2"></span>PositiveInteger 0..1 attr This attribute describes the size of the length field (in

<span id="page-95-0"></span>message.

*Class* **SOMEIPTransformationProps**

*Literal Description*

*Class* **SenderReceiverInterface**

*Enumeration* **SOMEIPTransformerSessionHandlingEnum**

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer *Note* Enables or disable session handling for SOME/IP transformer

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Mapping of a sender receiver communication data element to a signal.

dataElement VariableDataPrototype 1 iref Reference to the data element.

*Class* **SenderReceiverToSignalMapping**

*Base ARObject*, *DataMapping*

The SOME/IP Transformer shall use session handling

The SOME/IP Transformer doesn't use session handling

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement VariableDataPrototype \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

<span id="page-95-4"></span>ReceiverInterface

SystemInstanceRef

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Signal.

5

96 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

**Table A.26: SenderReceiverInterface**

sizeOfUnion LengthField

sessionHandling

sessionHandling Inactive

invalidation Policy

Set

metaDataItem

senderToSignal TextTable Mapping

<span id="page-95-3"></span>Active

the physicalProps defined for the SystemSignal and a receiving DataPrototype that is defined in the Port

4

systemSignal [SystemSignal](#page-100-1) 1 ref Reference to the system signal used to carry the data

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *[BaseType](#page-81-3)*, *CollectableElement*, *[Identifiable](#page-87-0)*,

<span id="page-96-1"></span>**Table A.28: SwBaseType**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

97 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

<span id="page-96-0"></span>**Table A.27: SenderReceiverToSignalMapping**

TextTableMapping 0..1 aggr This mapping allows for the text-table translation between

Prototype.

element.

*Class* **SenderReceiverToSignalMapping**

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mult. Kind Note*

*Base ARObject*

SwDataDefProps covers various aspects:

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

*MultilanguageReferrable*, *PackageableElement*, *Referrable*

*Class* **SwBaseType**

signalTo ReceiverText TableMapping

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-96-0) 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

5

98 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

element.

dataConstr DataConstr 0..1 ref Data constraint for this data object.

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

**Tags:**xml.sequenceOffset=255

refer to a base type directly

when using up/down keys while calibrating.

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

...) related to the current data object.

*Class* <<atpVariation>> **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

additionalNative TypeQualifier

display Presentation

implementation DataType

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

4

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

5

99 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

swIntendedResolution.

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-100-2) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-99-0"></span>Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.29: SwDataDefProps**

100 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Numerical \* attr This attribute is used to specify the dimensions of a value

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

another data object.

*Class* <<atpVariation>> **SwDataDefProps**

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

[ApplicationPrimitive](#page-80-1)

[DataType](#page-80-1)

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

maximum length swMaxTextSize.

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and

element).

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

size in bytes depends on the encoding in the

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in ISignal

vh.latestBindingTime=preCompileTime

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

*Class* **SwTextProps**

*Base ARObject*

*Class* **SystemSignal**

arraySize Semantics

*Package* M2::MSR::DataDictionary::DataDefProperties

[ArraySizeSemantics](#page-81-6)

*Attribute Type Mult. Kind Note*

<span id="page-100-2"></span>parameters.

[Enum](#page-81-6)

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-100-0"></span>baseType [SwBaseType](#page-96-0) 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

<span id="page-100-1"></span>**Table A.30: SwTextProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

received by connected SW component instances. **Tags:**atp.recommendedPackage=SystemSignals

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Note* The system signal represents the communication system's view of data exchanged between SW

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Packageable*

dynamicLength Boolean 1 attr The length of dynamic length signals is variable in

5

101 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

<span id="page-101-0"></span>4

**Table A.31: SystemSignal**

*Note* TransformationISignalProps holds all the attributes for the different TransformationTechnologies that are

*Subclasses* EndToEndTransformationISignalProps, [SOMEIPTransformationISignalProps,](#page-20-0) UserDefinedTransformation

<span id="page-101-1"></span>**Table A.32: TransformationISignalProps**

0..1 attr Defines whether the transformer chain of client/server

\* aggr Fine granular modeling of TransfromationProps on the

1 ref Reference to the TransformationTechnology description that contains transformer specific and ISignal independent configuration properties.

responsibility of the application.

level of DataPrototypes.

communication coordinates an autonomous error reaction together with the RTE or whether any error reaction is the

physicalProps [SwDataDefProps](#page-96-1) 0..1 aggr Specification of the physical representation.

*Class* <<atpVariation>> *TransformationISignalProps* (abstract) *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:**vh.latestBindingTime=postBuild

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *[Identifiable](#page-87-0)*, *MultilanguageReferrable*, *Referrable Attribute Type Mult. Kind Note*

*Note* A TransformationTechnology is a transformer inside a transformer chain.

**Tags:**xml.namePlural=TRANSFORMATION-TECHNOLOGIES

bufferProperties BufferProperties 1 aggr Aggregation of the mandatory BufferProperties.

protocol String 1 attr Specifies the protocol that is implemented by this

version String 1 attr Version of the implemented protocol.

Boolean 0..1 attr This attribute defines whether the Transformer has an

Boolean 0..1 attr Specifies whether this transformer gets access to the

transformer.

Description.

TransformerClassEnum 1 attr Specifies to which transformer class this transformer belongs.

**Table A.33: TransformationTechnology**

102 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

internal state or not.

SWC's original data.

**Stereotypes:** atpVariation

0..1 aggr A transformer can be configured with transformer specific

**Tags:**vh.latestBindingTime=postBuild

parameters which are represented by the Transformer

ISignal specific.

ISignalProps

<span id="page-101-2"></span>ReactionEnum

DataPrototype TransformationProps

[Technology](#page-101-1)

*Class* **TransformationTechnology**

Transformation Description

*Base ARObject*, *Describable*

csErrorReaction CSTransformerError

transformer [Transformation](#page-101-1)

dataPrototype Transformation Props

hasInternal State

needsOriginal Data

transformation Description

transformer Class

*Class* **SystemSignal**

*Class* **TriggerToSignalMapping**

*Base ARObject*, *DataMapping*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

**SOME/IP transformer**

not by AUTOSAR)

<span id="page-102-1"></span>**C Examples**

the SOME/IP Transformer.

existence of optional method arguments.

former:

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0. The Trigger does not

systemSignal [SystemSignal](#page-100-1) 1 ref This is the SystemSignal taken to transport the Trigger

trigger Trigger 1 iref This represents the Trigger that shall be used to trigger

**Table A.34: TriggerToSignalMapping**

<span id="page-102-0"></span>**B Features of SOME/IP not supported by AUTOSAR**

The following features of SOME/IP are currently not supported by the SOME/IP trans-

• Tunneling of SOME/IP messages through CAN and Flexray leads to SOME/IP messages without parts of the header inserted by [\[4,](#page-8-5) SWS Socket Adaptor]

• Queued Fire&Forget methods without parameters are not supported by AUTOSAR at all. (Unqueued Fire&Forget methods without parameters and

• The SOME/IP transformer doesn't check whether variable size arrays contain a minimal number of elements (reason: this is supported by SOME/IP protocol but

• Optional method arguments: AUTOSAR Classic platform does not support the

This appendix contains examples which are suitable to help understanding details of

103 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

• Exceptions and exception-specific error data structures

queued Fire&Forget methods with parameters are supported)

<span id="page-102-2"></span>transport any other information than its existence, therefore the limitation in terms of signal length.

Ref

over the network.

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=10

RunnableEntities deployed to a remote ECU.

**InstanceRef implemented by:**TriggerInSystemInstance

<span id="page-103-0"></span>**C.1 Serialization of a Client/Server Operation**

on the network.

*Name* SomeCSInterface

*Name* SomeCSOperation

*Parameters* inputParam1

*Possible Errors* 0 E\_OK

*IsService* false *Variation* –

*Variation* –

Operations

As the serialization of inter-ECU Client/Server communication is the most complex scenario, this example will show the resulting APIs which exist in RTE and Transformer both on the Client and the Server as well an overview of the resulting serialized data

The example deals with two SWCs which are distributed to two ECUs which are connected over some kind of network. The SOME/IP Transformer shall be used to serialize the inter-ECU communication. The client calls a [ClientServerOperation](#page-83-2) which is provided by the server. For the server, there are two [PortDefinedAr](#page-94-4)[gumentValue](#page-94-4)s defined which are applied to the runnable which implements the [ClientServerOperation](#page-83-2). These [PortDefinedArgumentValue](#page-94-4)s are only visible within the [InternalBehavior](#page-92-0) of the server. They are not visible to the outside world ([ClientServerInterface](#page-83-0)) - neither to the client nor in the data on the network.

The following tables define the example [ClientServerInterface](#page-83-0) used here.

1 E\_DATA\_INCONSISTENT 2 E\_UNKNOWN\_ERROR

*Comments* The ClientServerOperation which is used to demonstrate how the SOME/IP serialization for Client/Sever communication works

104 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

Type uint8 Variation – Direction IN

Type uint16 Variation – Direction IN

inputParam2

biDirectionalParam

**Table C.1: ClientServerInterface SomeCSInterface**

Comment A parameter which is handed over from the Client to the Server

Comment A parameter which is handed over from the Client to the Server

serialization of ClientServerOperations by SOME/IP Transformer.

*Comment* A ClientServerInterface which contains anything needed to show

Client to the Server, modified by the Server

and handed back to the Client

Comment A parameter which is handed over from the

Comment A parameter which is handed over from the Server to the Client

Comment A parameter which is handed over from the Server to the Client

Data are inconsistent

E\_UNKNOWN\_ERROR An unknown error occured

On the client side, the following RTE-API is generated according to [SWS\_Rte\_01102] based on the [ClientServerInterface](#page-83-0) which is specified above and the attribute

For this signature the attribute [errorHandling](#page-93-0) of [PortAPIOption](#page-93-1) is set to [trans](#page-84-5)[formerErrorHandling](#page-84-5). If it would be set to [noTransformerErrorHandling](#page-84-6), the parameter Rte\_TransformerError \*transformerError would not be included

The signature above reflects an synchronous server call. For an asynchronous server call all OUT parameters would be missing for Rte\_Call but an Rte\_Result would be necessary instead. The examples for signatures and parameters shown here can

This is the API used in the runnable of the client to call the remote server operation.

105 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

**Table C.2: Operation SomeCSOperation**

Type someStruct

Variation – Direction INOUT

Type uint16 Variation – Direction OUT

Type uint32 Variation – Direction OUT

*Possible Errors* E\_OK Operation successful

Std\_ReturnType Rte\_Call\_ClientPort\_SomeCSOperation

Rte\_TransformerError \*transformerError)

outputParam1

outputParam2

E\_DATA\_

[errorHandling](#page-93-0) of [PortAPIOption](#page-93-1):

someStruct \*biDirectionalParam,

be transferred analogously to Rte\_Result.

(uint8 inputParam1, uint16 inputParam2,

uint16 \*outputParam1, uint32 \*outputParam2,

in the signature above.

<span id="page-104-0"></span>**C.1.1 Client**

INCONSISTENT

The RTE executes for the serialization of the request the SOME/IP Transformer with

This function will serialize the TransactionHandle and all IN/INOUT parameters for

**Figure C.1: Example for serialized data of the Client/Server Request**

The SOME/IP Header contains the TransactionHandle (see [\[SWS\\_SomeIpXf\\_00025\]](#page-26-2)

To deserialize the response that is received by the client after execution of the [ClientServerOperation](#page-83-2) on the server the API (according to

On the server side the [ClientServerOperation](#page-83-2) is implemented by a runnable with the following signature which now contains the [PortDefinedArgumentValue](#page-94-4)s (see

106 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

Param1 inputParam2 biDirectionalParam

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,

the following API which is specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0):

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength, uint8 inputParam1, uint16 inputParam2,

the request into the following format:

and [\[SWS\\_SomeIpXf\\_00026\]](#page-26-3)).

[\[SWS\\_SomeIpXf\\_00145\]](#page-72-1)) is used:

const uint8 \*buffer, uint16 bufferLength,

uint16 \*outputParam1, uint32 \*outputParam2)

Std\_ReturnType SomeCSOperation (uint8 portDefArg1, uint8 portDefArg2, uint8 inputParam1, uint16 inputParam2,

> uint16 \*outputParam1, uint32 \*outputParam2)

someStruct \*biDirectionalParam,

<span id="page-105-0"></span>**C.1.2 Server**

[SWS\_Rte\_01166]):

uint8 SomeIpXf\_Inv\_CSOpSerializer

Std\_ReturnType \*returnValue, someStruct \*biDirectionalParam,

someStruct biDirectionalParam)

SOME/IP Header input

uint8 \*buffer,

For the deserialization of the received request, the SOME/IP Transformer on the server

The function for serialization of the response is specified by [\[SWS\\_SomeIpXf\\_00145\]](#page-72-1):

This function will serialize the TransactionHandle, the returnValue and all IN-

**Figure C.2: Example for serialized data of the Client/Server Response**

The SOME/IP Header contains the TransactionHandle and returnValue (see [\[SWS\\_SomeIpXf\\_00025\]](#page-26-2), [\[SWS\\_SomeIpXf\\_00026\]](#page-26-3) and [\[SWS\\_SomeIpXf\\_00115\]](#page-58-1)).

107 of 107 Document ID 660: AUTOSAR\_SWS\_SOMEIPTransformer

SOME/IP Header biDirectionalParam outputParam1 outputParam2

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,

side, provides according to [\[SWS\\_SomeIpXf\\_00141\]](#page-68-0) this C-API:

OUT/OUT parameters for the response into the following format:

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

uint8 SomeIpXf\_Inv\_CSOpSerializer

someStruct \*biDirectionalParam)

const uint8 \*buffer, uint16 bufferLength, uint8 \*inputParam1, uint16 \*inputParam2,

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength,

uint16 outputParam1, uint32 outputParam2)

Std\_ReturnType returnValue, someStruct biDirectionalParam,

uint8 \*buffer,