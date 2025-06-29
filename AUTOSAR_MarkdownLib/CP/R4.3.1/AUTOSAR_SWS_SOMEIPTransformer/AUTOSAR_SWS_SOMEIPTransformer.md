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

Document ID 660: AUTOSAR\_SOMEIPTransformer

• Signatures improved

other

methods

Initial Release

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 660

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 100

Transformer

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Disclaimer**

2 of 100

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-15-0) 16

[7.1 Definition of Identifiers](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Specification of the SOME/IP on-wire format](#page-20-0) . . . . . . . . . . . . . . . 21 [7.2.1 Message Length Limitations](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [7.2.2 Endianess](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Header](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3.1 Message ID \[32 bit\]](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [7.2.3.2 Length \[32 bit\]](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3.3 Request ID \[32 bit\]](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.2.3.4 Protocol Version \[8 bit\]](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.2.3.5 Interface Version \[8 bit\]](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.2.3.6 Message Type \[8 bit\]](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [7.2.3.7 Return Code \[8 bit\]](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.2.3.8 Payload \[variable size\]](#page-25-0) . . . . . . . . . . . . . . . . . 26 [7.2.4 Serialization of Parameters and Data Structures](#page-25-1) . . . . . . . 26 [7.2.4.1 Basic Datatypes](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.2.4.2 Structured Datatypes \(structs\)](#page-27-0) . . . . . . . . . . . . . 28 [7.2.4.3 Strings](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2.4.4 Arrays \(fixed length\)](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [7.2.4.5 Optional Parameters / Optional Elements](#page-37-0) . . . . . . 38 [7.2.4.6 Dynamic Length Arrays / Variable Size Arrays](#page-37-1) . . . . 38 [7.2.4.7 Bitfield](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.4.8 Union / Variant](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42

[7.3 Protocol specification](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.3.1 Client/Server Communication](#page-44-0) . . . . . . . . . . . . . . . . . . 45

Document ID 660: AUTOSAR\_SOMEIPTransformer

— AUTOSAR CONFIDENTIAL —

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code file structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Header file structure](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . 10

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 100

[7.3.2 Sender/Receiver Communication](#page-46-0) . . . . . . . . . . . . . . . . 47 [7.3.3 Unqueued External Trigger Events](#page-47-0) . . . . . . . . . . . . . . . 48 [7.3.4 Error Handling](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.4.1 Return Code](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . 49

[7.3.4.2 Communication Errors and Handling of Communica-](#page-49-0)

[7.4 Reserved and special identifiers for SOME/IP and SOME/IP-SD.](#page-51-0) . . . 52 [7.5 Development Errors](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.6 Production Errors](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.7 Extended Production Errors](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.8 Error Notification](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[8 API specification](#page-54-0) 55

[9 Sequence diagrams](#page-67-0) 68

[10 Configuration specification](#page-68-0) 69

[A Referenced Meta Classes](#page-69-0) 70

[B Features of SOME/IP not supported by AUTOSAR SOME/IP transformer](#page-95-0) 96

[C Examples](#page-95-1) 96

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

4 of 100

[C.1 Serialization of a Client/Server Operation](#page-95-2) . . . . . . . . . . . . . . . . . 96 [C.1.1 Client](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [C.1.2 Server](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[8.1 Imported types](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2 Type definitions](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3 Function definitions](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.1 SomeIpXf\\_<transformerId>](#page-54-4) . . . . . . . . . . . . . . . . . . . 55 [8.3.2 SomeIpXf\\_Inv\\_<transformerId>](#page-59-0) . . . . . . . . . . . . . . . . 60 [8.3.3 SomeIpXf\\_Init](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.4 SomeIpXf\\_DeInit](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.5 SomeIpXf\\_GetVersionInfo](#page-65-1) . . . . . . . . . . . . . . . . . . . 66 [8.4 Callback notifications](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.5 Scheduled functions](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6 Expected interfaces](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67

[tion Errors](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . 50

<span id="page-4-0"></span>**1 Introduction and functional overview**

• Provides the features required by automotive use-cases

OSEK) and even embedded devices without operating system

• Is scalable from tiny to large platforms

t/Server communication.

and shall not be used.

nology that:

world

ble

5 of 100

This document specifies the **Scalable service-Oriented MiddlewarE over IP (SOME/IP) Transformer**. This is a transformer which linearizes data with the SOME/IP on-the-wire format and specifies an automotive/embedded mechanism for Clien-

The only valid abbreviation is SOME/IP. Other abbreviations (e.g. Some/IP) are wrong

The basic motivation to specify "yet another Client/Server and Sender/Receiver mechanism" instead of using an existing infrastructure/technology is the goal to have a tech-

• Fulfills the hard requirements regarding resource consumption in an embedded

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

The configuration and required data of a service instance another ECU offers shall be called Client-Service-Instance-Entry at the

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

Document ID 660: AUTOSAR\_SOMEIPTransformer

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Client-Service-Instance-Entry

Service

6 of 100

Transformer that are not included in the [\[1,](#page-6-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

ECU using this service (Client). Field a field represents a status and thus has a valid value at all times

Finding a service instance to send a SOME/IP-SD message in order to find a needed ser-

Method a method, procedure, function, or subroutine that is called/in-

Notifier sends out event message with a new value on change of the

Response a message of the server to the client transporting results of a

Service Instance software implementation of the service interface, which can exist

Service Interface the formal specification of the service including its methods,

— AUTOSAR CONFIDENTIAL —

Setter a Request/Response call that allows write access to a field.

Getter a Request/Response call that allows read access to a field.

vice instance.

value of the field. Request a message of the client to the server invoking a method

method invocation

events, and fields

SOME/IP Scalable service-Oriented MiddlewarE over IP

voked

SD Service Discovery (see[\[2\]](#page-6-3))

on which getter, setter and notfier act upon.

<span id="page-6-0"></span>**3 Related documentation**

<span id="page-6-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-6-3"></span>[2] Specification of Service Discovery

<span id="page-6-5"></span>[4] Specification of Socket Adaptor

<span id="page-6-6"></span>[5] Specification of RTE Software AUTOSAR\_SWS\_RTE

AUTOSAR\_RS\_Features

<span id="page-6-8"></span>[7] Specification of Platform Types

AUTOSAR\_SWS\_ServiceDiscovery

<span id="page-6-4"></span>[3] General Specification on Transformers AUTOSAR\_ASWS\_TransformerGeneral

AUTOSAR\_SWS\_SocketAdaptor

<span id="page-6-7"></span>[6] Requirements on AUTOSAR Features

AUTOSAR\_SWS\_PlatformTypes

http://www.ietf.org/rfc/rfc3629.txt

<span id="page-6-10"></span>[9] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-6-11"></span>[10] System Template

7 of 100

<span id="page-6-9"></span>[8] UTF-8, a transformation format of ISO 10646

<span id="page-6-12"></span>[11] General Specification of Basic Software Modules

<span id="page-6-13"></span>[12] General Requirements on Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Bibliography**

<span id="page-6-2"></span>[1] Glossary

<span id="page-7-0"></span>**3.2 Related standards and norms**

General], which is also valid for SOME/IP Transformer.

and required specification for SOME/IP Transformer.

AUTOSAR provides a General Specification on Transformers [\[3,](#page-6-4) ASWS Transformer

Thus, the specification SWS Transformer General shall be considered as additional

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-7-1"></span>**3.3 Related specification**

Not applicable.

8 of 100

<span id="page-8-0"></span>**4 Constraints and assumptions**

For the SOME/IP Transformer all general transformer limitations (see [\[3,](#page-6-4) ASWS Trans-

• a part is currently not implemented in AUTOSAR. This is documented in Ap-

The SOME/IP Transformer can be used for all domain applications when SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

The SOME/IP transformer doesn't implement the whole SOME/IP protocol:

• a part is implemented by [\[2,](#page-6-3) SWS Service Discovery]

• a part is implemented by [\[4,](#page-6-5) SWS Socket Adaptor]

Sender/Receiver or Client/Server communication is used.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-1"></span>**4.1 Limitations**

former General]) apply.

pendix [B](#page-95-0)

9 of 100

«header» TransformerTypes.h

Document ID 660: AUTOSAR\_SOMEIPTransformer

«header» Std\_Types.h

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>**5.1 File structure**

<span id="page-9-2"></span>**5.1.1 Code file structure**

<span id="page-9-3"></span>**5.1.2 Header file structure**

«header» SchM\_<bsnp>\_[<vi>\_<ai>]Type.h

«includes»

«header» SchM\_<bsnp>\_[<vi>\_<ai>].h

10 of 100

«header» Rte\_Type.h

The AUTOSAR RTE [\[5,](#page-6-6) SWS RTE] has to exist to execute the transformer.

The source code file structure is defined in the [\[3,](#page-6-4) ASWS Transformer General].

The header file structure of the SOME/IP Transformer is shown in Figure [5.1.](#page-9-4)

<span id="page-9-4"></span>«header» SomeIpXf[\_<Ie>].h

**Figure 5.1: Header File Structure of SOME/IP Transformer**

<span id="page-9-5"></span>**[SWS\_SomeIpXf\_00136]** d The header file SomeIpXf[\_<Ie>].h shall be the main include file for the SOME/IP transformer and include TransformerTypes.h and its

— AUTOSAR CONFIDENTIAL —

Module Interlink Header file SchM\_<bsnp>\_[<vi>\_<ai>].h.

«includes» «includes»

«includes» «includes»

<Ie> is the optional implementation specific file name extension according

<bsnp> is the BSW Scheduler Name Prefix according [SWS\_Rte\_07593] and

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<ai> is the vendorApiInfix of the BSW module. c*[\(SRS\\_BSW\\_00346\)](#page-11-1)*

The file TransformerTypes.h contains the general transformer data types.

where

11 of 100

[SWS\_BSW\_00103],

[SWS\_Rte\_07594],

<vi> is the [vendorId](#page-81-0) of the BSW module and

[\[SWS\\_SomeIpXf\\_00185\]](#page-68-1)

[\[SWS\\_SomeIPxf\\_00184\]](#page-53-4)

[\[SWS\\_SomeIpXf\\_00136\]](#page-9-5)

[\[SWS\\_SomeIpXf\\_00183\]](#page-54-5)

[\[SWS\\_SomeIpXf\\_00180\]](#page-65-3) [\[SWS\\_SomeIpXf\\_00181\]](#page-64-1) [\[SWS\\_SomeIpXf\\_00182\]](#page-65-4)

[\[SWS\\_SomeIpXf\\_00180\]](#page-65-3) [\[SWS\\_SomeIpXf\\_00181\]](#page-64-1) [\[SWS\\_SomeIpXf\\_00182\]](#page-65-4)

[\[SWS\\_SomeIpXf\\_00183\]](#page-54-5)

[\[SWS\\_SomeIpXf\\_00264\]](#page-60-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-63-0) [\[SWS\\_SomeIpXf\\_00266\]](#page-64-2)

[\[SWS\\_SomeIpXf\\_00206\]](#page-58-0) [\[SWS\\_SomeIpXf\\_00207\]](#page-59-1) [\[SWS\\_SomeIpXf\\_00208\]](#page-59-2) [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1) [\[SWS\\_SomeIpXf\\_00210\]](#page-64-3) [\[SWS\\_SomeIpXf\\_00211\]](#page-64-4)

[\[SWS\\_SomeIpXf\\_00264\]](#page-60-0) [\[SWS\\_SomeIpXf\\_00265\]](#page-63-0) [\[SWS\\_SomeIpXf\\_00266\]](#page-64-2)

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-11-0"></span>**6 Requirements Tracing**

of these.

12 of 100

The following table references the features specified in [\[6\]](#page-6-7) and links to the fulfillments

AUTOSAR Basic Software shall support a tool based

development errors

Software Modules shall provide at least a basic set of module files

support post-build configuration

Software Modules shall apply a naming

enabling/disabling the existence of the

for type, macro and

work on data given

shall provide a function to read out

the version information of a dedicated module implementation

rule for

function

by the Rte

provide fixed interfaces

support error handling

— AUTOSAR CONFIDENTIAL —

API

configuration

**Feature Description Satisfied by**

<span id="page-11-10"></span>**[SRS\_BSW\_00159]** All modules of the

<span id="page-11-2"></span>**[SRS\_BSW\_00337]** Classification of

<span id="page-11-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic

<span id="page-11-3"></span>**[SRS\_BSW\_00404]** BSW Modules shall

<span id="page-11-8"></span>**[SRS\_BSW\_00407]** Each BSW module

<span id="page-11-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic

<span id="page-11-4"></span>**[SRS\_BSW\_00441]** Naming convention

<span id="page-11-6"></span>**[SRS\_Xfrm\_00001]** A transformer shall

<span id="page-11-5"></span>**[SRS\_Xfrm\_00002]** A transformer shall

<span id="page-11-7"></span>**[SRS\_Xfrm\_00004]** A transformer shall

[\[SWS\\_SomeIpXf\\_00001\]](#page-19-1) [\[SWS\\_SomeIpXf\\_00002\]](#page-19-2) [\[SWS\\_SomeIpXf\\_00005\]](#page-19-3) [\[SWS\\_SomeIpXf\\_00006\]](#page-19-4) [\[SWS\\_SomeIpXf\\_00007\]](#page-19-5) [\[SWS\\_SomeIpXf\\_00009\]](#page-19-6) [\[SWS\\_SomeIpXf\\_00010\]](#page-19-7) [\[SWS\\_SomeIpXf\\_00011\]](#page-19-8) [\[SWS\\_SomeIpXf\\_00013\]](#page-20-4) [\[SWS\\_SomeIpXf\\_00015\]](#page-21-1) [\[SWS\\_SomeIpXf\\_00024\]](#page-22-2) [\[SWS\\_SomeIpXf\\_00025\]](#page-22-3) [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3) [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4) [\[SWS\\_SomeIpXf\\_00030\]](#page-23-5) [\[SWS\\_SomeIpXf\\_00031\]](#page-23-6) [\[SWS\\_SomeIpXf\\_00033\]](#page-25-2) [\[SWS\\_SomeIpXf\\_00130\]](#page-51-1) [\[SWS\\_SomeIpXf\\_00131\]](#page-52-0) [\[SWS\\_SomeIpXf\\_00132\]](#page-52-1) [\[SWS\\_SomeIpXf\\_00133\]](#page-52-2) [\[SWS\\_SomeIpXf\\_00134\]](#page-52-3) [\[SWS\\_SomeIpXf\\_00152\]](#page-20-5) [\[SWS\\_SomeIpXf\\_00154\]](#page-22-4) [\[SWS\\_SomeIpXf\\_00155\]](#page-23-7) [\[SWS\\_SomeIpXf\\_00156\]](#page-23-8) [\[SWS\\_SomeIpXf\\_00160\]](#page-23-9) [\[SWS\\_SomeIpXf\\_00161\]](#page-23-10) [\[SWS\\_SomeIpXf\\_00163\]](#page-24-1) [\[SWS\\_SomeIpXf\\_00164\]](#page-24-2) [\[SWS\\_SomeIpXf\\_00165\]](#page-25-3) [\[SWS\\_SomeIpXf\\_00166\]](#page-25-4) [\[SWS\\_SomeIpXf\\_00168\]](#page-25-5) [\[SWS\\_SomeIpXf\\_00172\]](#page-20-6) [\[SWS\\_SomeIpXf\\_00212\]](#page-46-1) [\[SWS\\_SomeIpXf\\_00213\]](#page-46-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-38-0) [\[SWS\\_SomeIpXf\\_00235\]](#page-39-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-39-1) [\[SWS\\_SomeIpXf\\_00237\]](#page-40-1) [\[SWS\\_SomeIpXf\\_00238\]](#page-40-2)

<span id="page-12-0"></span>**[SRS\_Xfrm\_00008]** A transformer shall

13 of 100

specify its output

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

format

[\[SWS\\_SomeIpXf\\_00016\]](#page-26-1) [\[SWS\\_SomeIpXf\\_00017\]](#page-26-2) [\[SWS\\_SomeIpXf\\_00034\]](#page-25-6) [\[SWS\\_SomeIpXf\\_00036\]](#page-26-3) [\[SWS\\_SomeIpXf\\_00037\]](#page-26-4) [\[SWS\\_SomeIpXf\\_00042\]](#page-27-1) [\[SWS\\_SomeIpXf\\_00053\]](#page-30-1) [\[SWS\\_SomeIpXf\\_00054\]](#page-30-2) [\[SWS\\_SomeIpXf\\_00055\]](#page-30-3) [\[SWS\\_SomeIpXf\\_00056\]](#page-30-4) [\[SWS\\_SomeIpXf\\_00057\]](#page-30-5) [\[SWS\\_SomeIpXf\\_00058\]](#page-30-6) [\[SWS\\_SomeIpXf\\_00059\]](#page-30-7) [\[SWS\\_SomeIpXf\\_00060\]](#page-30-8) [\[SWS\\_SomeIpXf\\_00069\]](#page-35-1) [\[SWS\\_SomeIpXf\\_00070\]](#page-36-0) [\[SWS\\_SomeIpXf\\_00072\]](#page-37-2) [\[SWS\\_SomeIpXf\\_00076\]](#page-38-1) [\[SWS\\_SomeIpXf\\_00088\]](#page-41-1) [\[SWS\\_SomeIpXf\\_00098\]](#page-43-1) [\[SWS\\_SomeIpXf\\_00099\]](#page-43-2) [\[SWS\\_SomeIpXf\\_00151\]](#page-18-0) [\[SWS\\_SomeIpXf\\_00169\]](#page-25-7) [\[SWS\\_SomeIpXf\\_00216\]](#page-27-2) [\[SWS\\_SomeIpXf\\_00217\]](#page-28-0) [\[SWS\\_SomeIpXf\\_00218\]](#page-28-1) [\[SWS\\_SomeIpXf\\_00219\]](#page-28-2) [\[SWS\\_SomeIpXf\\_00220\]](#page-35-2) [\[SWS\\_SomeIpXf\\_00221\]](#page-36-1) [\[SWS\\_SomeIpXf\\_00222\]](#page-36-2) [\[SWS\\_SomeIpXf\\_00223\]](#page-36-3) [\[SWS\\_SomeIpXf\\_00224\]](#page-41-2) [\[SWS\\_SomeIpXf\\_00225\]](#page-42-0) [\[SWS\\_SomeIpXf\\_00226\]](#page-42-1) [\[SWS\\_SomeIpXf\\_00227\]](#page-42-2) [\[SWS\\_SomeIpXf\\_00234\]](#page-38-0) [\[SWS\\_SomeIpXf\\_00235\]](#page-39-0) [\[SWS\\_SomeIpXf\\_00236\]](#page-39-1) [\[SWS\\_SomeIpXf\\_00237\]](#page-40-1) [\[SWS\\_SomeIpXf\\_00238\]](#page-40-2) [\[SWS\\_SomeIpXf\\_00239\]](#page-30-9) [\[SWS\\_SomeIpXf\\_00240\]](#page-31-0) [\[SWS\\_SomeIpXf\\_00241\]](#page-31-1) [\[SWS\\_SomeIpXf\\_00242\]](#page-32-0) [\[SWS\\_SomeIpXf\\_00243\]](#page-33-0) [\[SWS\\_SomeIpXf\\_00244\]](#page-32-1) [\[SWS\\_SomeIpXf\\_00245\]](#page-34-0) [\[SWS\\_SomeIpXf\\_00246\]](#page-32-2)

<span id="page-13-0"></span>**[SRS\_Xfrm\_00101]** The SOME/IP

14 of 100

Transformer shall

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

define the serialization of atomic and structured data elements into linear

arrays

[\[SWS\\_SomeIpXf\\_00247\]](#page-34-1) [\[SWS\\_SomeIpXf\\_00248\]](#page-30-10) [\[SWS\\_SomeIpXf\\_00249\]](#page-41-3) [\[SWS\\_SomeIpXf\\_00250\]](#page-42-3) [\[SWS\\_SomeIpXf\\_00251\]](#page-43-3) [\[SWS\\_SomeIpXf\\_00252\]](#page-28-3) [\[SWS\\_SomeIpXf\\_00253\]](#page-28-4) [\[SWS\\_SomeIpXf\\_00254\]](#page-41-4) [\[SWS\\_SomeIpXf\\_00256\]](#page-35-3) [\[SWS\\_SomeIpXf\\_00257\]](#page-35-4) [\[SWS\\_SomeIpXf\\_00258\]](#page-42-4) [\[SWS\\_SomeIpXf\\_00259\]](#page-25-8) [\[SWS\\_SomeIpXf\\_00260\]](#page-25-9) [\[SWS\\_SomeIpXf\\_00262\]](#page-25-10) [\[SWS\\_SomeIpXf\\_00263\]](#page-26-5)

[\[SWS\\_SomeIpXf\\_00106\]](#page-44-1) [\[SWS\\_SomeIpXf\\_00107\]](#page-44-2) [\[SWS\\_SomeIpXf\\_00108\]](#page-46-3) [\[SWS\\_SomeIpXf\\_00111\]](#page-48-2) [\[SWS\\_SomeIpXf\\_00112\]](#page-48-3) [\[SWS\\_SomeIpXf\\_00113\]](#page-48-4) [\[SWS\\_SomeIpXf\\_00115\]](#page-49-1) [\[SWS\\_SomeIpXf\\_00120\]](#page-44-3) [\[SWS\\_SomeIpXf\\_00121\]](#page-45-0) [\[SWS\\_SomeIpXf\\_00170\]](#page-48-5) [\[SWS\\_SomeIpXf\\_00176\]](#page-47-1) [\[SWS\\_SomeIpXf\\_00200\]](#page-44-4) [\[SWS\\_SomeIpXf\\_00201\]](#page-45-1) [\[SWS\\_SomeIpXf\\_00202\]](#page-45-2) [\[SWS\\_SomeIpXf\\_00204\]](#page-47-2) [\[SWS\\_SomeIpXf\\_00205\]](#page-47-3)

[\[SWS\\_SomeIpXf\\_00111\]](#page-48-2)

[\[SWS\\_SomeIpXf\\_00203\]](#page-58-1)

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-14-0"></span>**[SRS\_Xfrm\_00102]** The SOME/IP

<span id="page-14-1"></span>**[SRS\_Xfrm\_00103]** The SOME/IP

<span id="page-14-2"></span>**[SRS\_Xfrm\_00105]** The SOME/IP

15 of 100

Transformer shall define a protocol for

Transformer shall support exception notification of applications

Transformer shall support autonomous error reactions on the server side for client/server communication

— AUTOSAR CONFIDENTIAL —

inter-ECU Client/Server communication

SOME/IP Deserializer

<span id="page-15-0"></span>**7 Functional specification**

SOME/IP Serializer

SWC.

not.

16 of 100

ECU 1 Sending Application ECU 2 SWC

RTE

**Com**

supports only out-of-place buffer handling.

**Figure 7.1: Overview of SOME/IP Transformer**

When a SWC initiates an inter-ECU communication which is configured to be transformed, the SWC hands the data over to the RTE. The RTE executes the configured transformer chain which contains the SOME/IP Transformer (A transformer chain may

The SOME/IP Transformer on the sender side serializes the data of the SWC and brings them into an linear form. The serialized data are sent via the communication stack over the bus to the receiver(s). The RTE of the receiver executes the transformer chain in the reverse order. The SOME/IP transformer of the receiver deserializes the linear data back into the original data structure. These are handed over to the receiving

From the SWC's point of view it is totally transparent whether data are transformed or

The SOME/IP transformer is a transformer of the class **Serializer**. It serializes structured data into a linear form. Therefore it can only be used as the first transformer on the sending side and the last transformer on the receiving side (in execution order). Furthermore it provides the transformer errors specified for this transformer class and

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

contain also other transformers but this is omitted in this overview for simplicity).

AUTOSAR CP Release 4.3.1

Receiving Application SWC

RTE

**Com**

The SOME/IP Transformer has no module specific EcuC because its whole configuration is based on the [SOMEIPTransformationDescription](#page-16-0) and [SOMEIPTrans-](#page-17-0)

> + hasInternalState :Boolean [0..1] + needsOriginalData :Boolean [0..1]

> > +transformer 1

+ transformerClass :TransformerClassEnum

+ protocol :String

+ version :String

TransformationTechnology

Describable

**Figure 7.2: SOME/IP specific configuration**

*Note* The SOMEIPTransformationDescription is used to specify SOME/IP transformer

<span id="page-16-2"></span>alignment PositiveInteger 1 attr Specifies the alignment of dynamic data in the

<span id="page-16-1"></span>byteOrder [ByteOrderEnum](#page-17-1) 1 attr Defines which byte order shall be serialized by the

**Table 7.1: SOMEIPTransformationDescription**

— AUTOSAR CONFIDENTIAL —

specified in Bits.

PositiveInteger 1 attr The interface version the SOME/IP transformer shall use.

SOME/IP transformer

«enumeration» ByteOrderEnum

+ mostSignificantByteFirst + mostSignificantByteLast

Attributes

«atpVariation» TransformationISignalProps + csErrorReaction :CSTransformerErrorReactionEnum [0..1]

ISignal + dataTypePolicy :DataTypePolicyEnum + iSignalType :ISignalTypeEnum [0..1]

+ length :Integer

+transformationISignalProps 0..\*

FibexElement

SOMEIPTransformationISignalProps

+ sessionHandlingSR :SOMEIPTransformerSessionHandlingEnum [0..1]

+ implementsSOMEIPStringHandling :Boolean [0..1] + interfaceVersion :PositiveInteger [0..1] + messageType :SOMEIPMessageTypeEnum [0..1]

+ sizeOfArrayLengthFields :PositiveInteger [0..1] + sizeOfStructLengthFields :PositiveInteger [0..1] + sizeOfUnionLengthFields :PositiveInteger [0..1]

*Class* **SOMEIPTransformationDescription**

*Attribute Type Mul. Kind Note*

specific attributes.

«enumeration» CSTransformerErrorReactionEnum

Attributes + request + requestNoReturn + notification + response + error

«enumeration» SOMEIPMessageTypeEnum

 autonomous applicationOnly

<span id="page-16-3"></span>interfaceV ersion

17 of 100

+ opaque

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, Describable, TransformationDescription

[formationISignalProps](#page-17-0).

AUTOSAR CP Release 4.3.1

Identifiable

Describable

TransformationDescription

«atpVariation»

+transformationDescription 0..1

SOMEIPTransformationDescription

«enumeration» SOMEIPTransformerSessionHandlingEnum

 sessionHandlingActive sessionHandlingInactive

<span id="page-16-0"></span>serialized data stream. The alignment shall be

Document ID 660: AUTOSAR\_SOMEIPTransformer

+ alignment :PositiveInteger + byteOrder :ByteOrderEnum + interfaceVersion :PositiveInteger

<span id="page-17-0"></span>SOME/IP message shall be processed according to the SOME/IP specification for Strings. This attribute has been introduced due to compatibility

specification on Strings. If this attribute is set to false (or not set) no special handling for Strings in

reasons for AUTOSAR before R4.3. If this attribute is set to true Strings in the payload shall

be handled according to the SOME/IP

the payload shall be performed.

0..1 attr The Message Type which shall be placed into the

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

arrays in the SOME/IP message. This attribute is valid for all available occurrences of fixed-size arrays in the SOME/IP message. For a more fine granular modeling on the level of DataPrototypes the DataPrototypeTransformationProps shall be

the SOME/IP message. This attribute is valid for all available occurrences of structures in the SOME/IP message. For a more fine granular modeling on the level of DataPrototypes the DataPrototypeTransformationProps shall be used.

the SOME/IP message. This attribute is valid for all available occurrences of Unions in the SOME/IP message. For a more fine granular modeling on the level of DataPrototypes the DataPrototypeTransformationProps shall be used.

Document ID 660: AUTOSAR\_SOMEIPTransformer

*Class* **atpVariation SOMEIPTransformationISignalProps** *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

properties for SOME/IP transformer attributes.

*Base* ARObject, Describable, [TransformationISignalProps](#page-93-0)

*Attribute Type Mul. Kind Note*

[SOMEIPMessa](#page-18-1) [geTypeEnum](#page-18-1)

[SOMEIPTransfo](#page-86-0) [rmerSessionHa](#page-86-0) [ndlingEnum](#page-86-0)

<span id="page-17-3"></span>implement sSOMEIP StringHand

<span id="page-17-6"></span>interfaceV ersion

<span id="page-17-8"></span>messageT ype

<span id="page-17-7"></span>sessionHa ndlingSR

<span id="page-17-4"></span>sizeOfArra yLengthFie

<span id="page-17-2"></span>sizeOfStru ctLengthFi elds

<span id="page-17-5"></span>sizeOfUnio nLengthFie

*Enumeration* **ByteOrderEnum**

Types

lds

18 of 100

lds

ling

*Note* The class SOMEIPTransformationISignalProps specifies ISignal specific configuration

Boolean 0..1 attr This attribute indicates whether Strings in the

PositiveInteger 0..1 attr The interface version the SOME/IP transformer shall use.

SOME/IP header.

communication.

PositiveInteger 0..1 attr The size of all length fields (in Bytes) of fixed-size

PositiveInteger 0..1 attr The size of all length fields (in Bytes) of structs in

PositiveInteger 0..1 attr The size of all length fields (in Bytes) of unions in

used.

<span id="page-17-1"></span>**Table 7.2: SOMEIPTransformationISignalProps**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

— AUTOSAR CONFIDENTIAL —

*Note* When more than one byte is stored in the memory the order of those bytes may

opaque For opaque data endianness conversion has to be configured to Opaque. See

<span id="page-18-1"></span>**Table 7.3: ByteOrderEnum**

*Note* Depending on the style of the communication different message types shall be set

**Table 7.4: SOMEIPMessageTypeEnum**

<span id="page-18-0"></span>**[SWS\_SomeIpXf\_00151]** d The SOME/IP transformer defined in this document shall

— AUTOSAR CONFIDENTIAL —

• the attribute protocol of the [TransformationTechnology](#page-94-0) is set to SOMEIP

Document ID 660: AUTOSAR\_SOMEIPTransformer

AUTOSAR COM Specification for more details.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

in the header of a SOME/IP message.

**Tags:** atp.EnumerationValue=0 notification A request of a notification expecting no response.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

otherwise it is called big endian.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

ECUs.

as Motorola-Format)

Intel-Format)

*Enumeration* **SOMEIPMessageTypeEnum**

error The response containing an error.

request A request expecting a response.

response The response message.

be used as a transformer if

A fire&forget request.

*Literal Description*

requestNo Return

19 of 100

*Literal Description*

mostSignificantByte First

mostSignificantByte Last

differ depending on the architecture of the processing unit. If the least significant byte is stored at the lowest address, this architecture is called little endian and

ByteOrder is very important in case of communication between different PUs or

Most significant byte shall come at the lowest address (also known as BigEndian or

Most significant byte shall come highest address (also known as LittleEndian or as

• and the attribute version of the [TransformationTechnology](#page-94-0) is set to 1

<span id="page-19-1"></span>**[SWS\_SomeIpXf\_00001]** d A service shall be identified using the Service-ID. c

**[SWS\_SomeIpXf\_00002]** d Service-IDs shall be of type 16 bit length unsigned integer

The Service-ID of 0xFFFE shall be used to encode non-SOME/IP services. See

**[SWS\_SomeIpXf\_00005]** d Different services within the same vehicle shall have dif-

**[SWS\_SomeIpXf\_00006]** d A service instance shall be identified using the Service-

<span id="page-19-5"></span>**[SWS\_SomeIpXf\_00007]** d Service-Instance-IDs shall be of type 16 bit length un-

The Service-Instance-IDs of 0x0000 and 0xFFFF shall not be used for a service, since 0x0000 is reserved and 0xFFFF is used to describe all service instances. See

**[SWS\_SomeIpXf\_00009]** d Different service instances within the same vehicle shall

This means that two different camera services shall have two different ServiceInstance-IDs SI-ID-1 and SI-ID-2. For one AUTOSAR system (that designs a vehicle product line) SI-ID-1 shall be the same for all vehicles. The same is true for SI-ID-2. If considering another AUTOSAR system (that designs another vehicle product line), different IDs may be used but it makes sense to use the same IDs among different AUTOSAR

**[SWS\_SomeIpXf\_00010]** d Methods and events shall be identified inside a service using a 16bit Method-ID, which is called Event-ID for events and notifications. c

**[SWS\_SomeIpXf\_00011]** d Methods shall use Method-IDs with the highest bit set to 0, while the Method-IDs highest bit shall be set to 1 for events and notifications of fields.

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

set to serializer

<span id="page-19-0"></span>**7.1 Definition of Identifiers**

<span id="page-19-4"></span>ferent Service-IDs. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

signed integer (uint16). c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-19-7"></span>systems for ease in testing and integration.

have different Service-Instance-IDs.c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

Instance-ID. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

(uint16). c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-19-3"></span>[\[SWS\\_SomeIpXf\\_00130\]](#page-51-1).

<span id="page-19-6"></span>[\[SWS\\_SomeIpXf\\_00130\]](#page-51-1).

<span id="page-19-8"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

20 of 100

**Note:**

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-19-2"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

• and the attribute transformerClass of the [TransformationTechnology](#page-94-0) is

<span id="page-20-0"></span>**7.2 Specification of the SOME/IP on-wire format**

including the SOME/IP header shall not exceed 4095 Bytes.

Endian (MostSignificantByteFirst) [RFC 791]. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

ported over an automotive in-vehicle network.

<span id="page-20-1"></span>**7.2.1 Message Length Limitations**

<span id="page-20-2"></span>**7.2.2 Endianess**

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

21 of 100

<span id="page-20-3"></span>**7.2.3 Header**

Serialization describes the way data is represented in protocol data units (PDUs) trans-

The usage of TCP allows for larger streams of data to transport SOME/IP header and payload. However, current transport protocols for CAN and FlexRay limit messages to 4095 Bytes. When compatibility to those has to be achieved, SOME/IP messages

<span id="page-20-4"></span>**[SWS\_SomeIpXf\_00013]** d All headers shall be encoded in network byte order Big

<span id="page-20-6"></span>**[SWS\_SomeIpXf\_00172]** d The byte order of the parameters inside the payload shall be defined by [byteOrder](#page-16-1) of [SOMEIPTransformationDescription](#page-16-0). c

<span id="page-20-5"></span>**[SWS\_SomeIpXf\_00152]** d For interoperability reasons the header layout shall be identical for all implementations of SOME/IP and is shown in the Figure [7.3.](#page-21-2) The fields are presented in transmission order; i.e. the fields on the top left are transmitted first. In the following sections the different header fields and their usage is being described.

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

This means that Length and Type fields shall be always in network byte order.

Protocol Version [8 bit] Interface Version [8 bit] Message Type [8 bit] Return Code [8 bit]

<span id="page-21-2"></span>Payload [variable size]

<span id="page-21-1"></span>implements the lower part (all except Message ID and Length).

header except Message ID and Length. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

tained in Figure [7.3](#page-21-2) to show the whole on-wire-format.

ID has to uniquely identify a method or event of a service.

Rationale:

tor header mode to work.

<span id="page-21-0"></span>**7.2.3.1 Message ID [32 bit]**

organization of Message IDs.

<span id="page-21-3"></span>**7.2.3.1.1 Structure of the Message ID**

which is only used for this service.

22 of 100

**Figure 7.3: SOME/IP Header Format**

Figure [7.3](#page-21-2) shows the **complete** SOME/IP header. The SOME/IP transformer only

**[SWS\_SomeIpXf\_00015]** d The SOME/IP transformer shall implement all fields of the

Message-ID and Length are not covered since this allows the AUTOSAR Socket Adap-

These are added by other modules in the AUTOSAR BSW. Nonetheless they are con-

The Message ID is a 32 bit identifier that is used to identify the message. The Message

The assignment of the Message ID is up to the user; however, the Message ID has to be unique for the whole system (i.e. the vehicle). The Message ID can be best compared to a CAN ID and should be handled with a comparable process. The next section [7.2.3.1.1](#page-21-3) describes how to structure the Message IDs in order to ease the

In order to structure the different methods, events, and fields, they are clustered into services. Services have a set of methods, events, and fields as well as a Service ID,

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

Request ID (Client ID / Session ID) [32 bit]

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit]

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR CP Release 4.3.1

Covered by Length

An event shall be part of zero to many eventgroups and an eventgroup shall contain zero to many events. A field shall be part of zero to many eventgroups and an event-

With 16 bit Service-ID and a 16 bit Method-ID starting with a 0-Bit (15 bit are still left in the Method-ID for real values), this allows for up to 65536 services with up to 32768

Since events and notifications are transported using Client/Server communication, the

The Length field is 32 bit long and contains the length in Byte of the payload beginning

<span id="page-22-4"></span>**[SWS\_SomeIpXf\_00154]** d The Request ID field shall be 32 bit long. c

The Request ID shall be the unique identifier for the calling client inside the ECU. Its

**[SWS\_SomeIpXf\_00024]** d The Request ID shall be constructed of the Client ID and

**Table 7.5: Construction of Request ID**

Both are chosen by RTE and handed over to the transformer as

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-22-2"></span>values are chosen by the RTE and handed over to the SOME/IP transformer.

Client ID [16 bits] Session ID [16 bits]

Service ID [16 bit] 1 [1 bit] Event ID [last 15 bits]

This means that up to 32768 events or notifications per service are possible.

with the Request ID/Client ID until the end of the SOME/IP-message.

For inter-ECU Client/Server communication calls we structure the ID in 2

Service ID [16 bit] 0 [1 bit] Method ID [last 15 bits]

group can contain zero to many fields.

where the 0-Bit is the first bit of the 16 bit Method ID.

where the 1-Bit is the first bit of the 16 bit Method ID.

<span id="page-22-5"></span>Session ID as shown in Table [7.5.](#page-22-5) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-22-3"></span>Rte\_Cs\_TransactionHandleType.

ID space for the events is further structured:

<sup>15</sup> methods:

methods each.

<span id="page-22-0"></span>**7.2.3.2 Length [32 bit]**

<span id="page-22-1"></span>**7.2.3.3 Request ID [32 bit]**

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

23 of 100

with 2

AUTOSAR CP Release 4.3.1

<sup>16</sup> services

**[SWS\_SomeIpXf\_00025]** d The clientId inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

<span id="page-23-3"></span>**[SWS\_SomeIpXf\_00026]** d The sequenceCounter inside the Rte\_Cs\_TransactionHandleType handed over from RTE shall be used for

The Request ID allows a client to differentiate multiple calls to the same method. Therefore, the Request ID has to be unique for a single client and server combination only. When generating a response message, the server has to copy the Request ID from the request to the response message. This allows the client to map a response to the

Request IDs may be reused as soon as the response arrived or is not expected to

<span id="page-23-7"></span>**[SWS\_SomeIpXf\_00155]** d The Protocol Version field shall be 8 bit long. c

**[SWS\_SomeIpXf\_00156]** d The Protocol Version field shall contain the SOME/IP pro-

**[SWS\_SomeIpXf\_00029]** d The Protocol Version shall be set to 0x01. c

<span id="page-23-5"></span>**[SWS\_SomeIpXf\_00030]** d The Interface Version field shall be 8 bit long. c

**[SWS\_SomeIpXf\_00160]** d The Interface Version field shall contain the Version of the

Rationale: This is required to catch mismatches in Service definitions and allows de-

<span id="page-23-10"></span>**[SWS\_SomeIpXf\_00161]** d The Message Type field shall be 8 bit long. c

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-23-6"></span>The Message Type field is used to differentiate different types of messages.

bugging tools to identify the Service Interface used, if version is used.

For details of Rte\_Cs\_TransactionHandleType see [SWS\_Rte\_08732].

the value of the Client ID. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

the value of the Session ID. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

arrive anymore (timeout).

<span id="page-23-8"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-23-9"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

24 of 100

<span id="page-23-0"></span>**7.2.3.4 Protocol Version [8 bit]**

<span id="page-23-4"></span>tocol version. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-23-1"></span>**7.2.3.5 Interface Version [8 bit]**

Service Interface. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-23-2"></span>**7.2.3.6 Message Type [8 bit]**

issued request even with more than one request outstanding.

REQUEST\_NO\_RETURN (informational)

Document ID 660: AUTOSAR\_SOMEIPTransformer

formational)

formational)

tional)

**[SWS\_SomeIpXf\_00031]** d The Message Type field shall be filled with one of the val-

0x00 REQUEST A request expecting a response (even

0x02 NOTIFICATION A request of a notification expecting no

**Table 7.6: Message Types**

A regular client request (message type 0x00) is answered by a server response (message type 0x80), when no error occurred. If errors occur an error message (message

For updating values through notification a callback interface exists (message type

It is possible to send a request that does not have a response message (message type

The following values are also valid in SOME/IP in general but are not used by the

0x40 REQUEST\_ACK Acknowledgment for REQUEST (optional) 0x41 REQUEST\_NO\_RETURN\_ACK Acknowledgment for

0x42 NOTIFICATION\_ACK Acknowledgment for NOTIFICATION (in-

0xC0 RESPONSE\_ACK The Acknowledgment for RESPONSE (in-

0xC1 ERROR\_ACK Acknowledgment for ERROR (informa-

For all messages an optional acknowledgment (ACK) exists for use with transport pro-

<span id="page-24-1"></span>**[SWS\_SomeIpXf\_00163]** d The Return Code field shall be 8 bit long. c

**[SWS\_SomeIpXf\_00164]** d The Return Code field shall be used to signal whether a

For simplification of the header layout, every message transports the field Return Code.

— AUTOSAR CONFIDENTIAL —

void)

response

ues of Table [7.6.](#page-24-3) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

type 0x81) will be sent.

SOME/IP transformer:

<span id="page-24-0"></span>**7.2.3.7 Return Code [8 bit]**

<span id="page-24-2"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

25 of 100

0x02).

<span id="page-24-3"></span>**Number Value Description**

0x01 REQUEST\_NO\_RETURN A fire&forget request

0x80 RESPONSE The response message

0x01) to use SOME/IP for AUTOSAR Sender/Receiver communication.

**Number Value Description**

tocols that do not acknowledge a received message.

request has been successfully processed. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

0x81 ERROR The response containing an error

<span id="page-25-2"></span>The Return Codes are specified in detail in [\[SWS\\_SomeIpXf\\_00115\]](#page-49-1).

RESPONSE See Return Codes in [\[SWS\\_SomeIpXf\\_00115\]](#page-49-1).

The serialization of the data will be specified in the following section.

<span id="page-25-1"></span>**7.2.4 Serialization of Parameters and Data Structures**

specified in Table [7.7.](#page-25-11) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-25-0"></span>**7.2.3.8 Payload [variable size]**

<span id="page-25-4"></span>*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-25-7"></span>*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

26 of 100

<span id="page-25-11"></span>**Message Type Allowed Return Codes** REQUEST N/A, set to 0x00 (E\_OK) REQUEST\_NO\_RETURN N/A, set to 0x00 (E\_OK) NOTIFICATION N/A, set to 0x00 (E\_OK)

**[SWS\_SomeIpXf\_00033]** d Messages of Type REQUEST, REQUEST\_NO\_RETURN, and Notification have to set the Return Code to 0x00 (E\_OK). c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-25-5"></span>**[SWS\_SomeIpXf\_00168]** d The allowed Return Codes for specific message types are

**Table 7.7: Return Codes**

<span id="page-25-3"></span>**[SWS\_SomeIpXf\_00165]** d The Payload field shall have variable size. c

**[SWS\_SomeIpXf\_00166]** d The Payload field shall contain the transported data. c

<span id="page-25-6"></span>**[SWS\_SomeIpXf\_00034]** d The serialization shall be based on the [Sender-](#page-86-1)[ReceiverInterface](#page-86-1) or [ClientServerInterface](#page-72-0) of the data. c

**[SWS\_SomeIpXf\_00169]** d To allow migration the deserialization shall ignore parameters attached to the end of previously known parameter list. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

This means: Parameters that were not defined in the [ClientServerInterface](#page-72-0) or [SenderReceiverInterface](#page-86-1) used to generate or parameterize the deserialization

<span id="page-25-8"></span>**[SWS\_SomeIpXf\_00259]** d After the serialized data of a variable data length [Dat](#page-74-0)[aPrototype](#page-74-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_SomeIpXf\\_00260\]](#page-25-9) and [\[SWS\\_SomeIpXf\\_00262\]](#page-25-10)) if the variable data length [DataPrototype](#page-74-0) is not the last element in the serialized data stream. c

<span id="page-25-9"></span>**[SWS\_SomeIpXf\_00260]** d If [SOMEIPTransformationProps](#page-85-0).[alignment](#page-85-1) is set for a variable data length data element, the value of [SOMEIPTransformation-](#page-85-0)

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

code at the end of the serialized data will be ignored by the deserialization.

<span id="page-25-10"></span>[Props](#page-85-0).[alignment](#page-85-1) defines the alignment. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

**[SWS\_SomeIpXf\_00262]** d If [SOMEIPTransformationProps](#page-85-0).[alignment](#page-85-1) is not set for a variable data length data element, the value of [SOMEIPTransformationDe-](#page-16-0)

<span id="page-26-5"></span>**[SWS\_SomeIpXf\_00263]** d After serialized fixed data length data elements, the SOME/IP transformer shall never add automatically a padding for alignment. c

If the following data element shall be aligned, a padding element of according size

<span id="page-26-4"></span>**[SWS\_SomeIpXf\_00037]** d Alignment shall always be calculated from start of

This attribute defines the memory alignment. The SOME/IP Transformer does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

**[SWS\_SomeIpXf\_00016]** d If more data than expected are handed over to the SOME/IP transformer during deserialization of data, the unexpected data shall be dis-

<span id="page-26-2"></span>**[SWS\_SomeIpXf\_00017]** d If less data than expected are handed over to the SOME/IP

• if for the corresponding [ISignal](#page-76-0) an initial value is specified (in serialized form) use the value to fill the missing elements at the end of the serialized stream.

• if no initial value is available abort deserialization with

Missing data can only be recognized by comparing the length of received serialized data with the expected length of the data. [\[SWS\\_SomeIpXf\\_00017\]](#page-26-2) enables extensions of data by adding elements to the end and achieve backward compatibility of an ECU

<span id="page-26-3"></span>**[SWS\_SomeIpXf\_00036]** d The [SwBaseType](#page-87-0)s defined in [\[7\]](#page-6-8) and according to [TPS\_STDT\_00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g.,

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

[scription](#page-16-0).[alignment](#page-16-2) defines the alignment. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

needs to be explicitly inserted into the [ImplementationDataType](#page-81-1).

carded. The known fraction shall be considered. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

transformer during deserialization of data, the following shall happen:

constraint to multiple of 1 Byte to simplify code generators.

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

SOME/IP message. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-26-1"></span>alignment is highly hardware dependent.

E\_SER\_MALFORMED\_MESSAGE.

with older boardnet layouts that are missing those data.

In the following the serialization of different parameters is specified.

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-26-0"></span>**7.2.4.1 Basic Datatypes**

27 of 100

Note:

/AUTOSAR\_Platform/BaseTypes/uint32) whihc shall be supported for serializa-

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.8: [SwBaseType](#page-87-0)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-16-1) of [SOMEIP-](#page-16-0)

<span id="page-27-1"></span>**[SWS\_SomeIpXf\_00042]** d A struct shall be serialized in order of depth-first traversal.

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the implementation but

Messages of legacy busses like CAN and FlexRay are usually not aligned. Warnings

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

The SOME/IP transformer does not automatically insert dummy/padding elements.

since the SOME/IP implementation shall not automatically add such padding.

sion)

sion)

tion are listed in Table [7.8.](#page-27-3) c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

[TransformationDescription](#page-16-0). See chapter [7.2.2.](#page-20-2)

The transformer doesn't automatically align parameters of a struct.

only in the tool chain used to generate the implementation.

can be turned off or be ignored in such cases.

<span id="page-27-2"></span>structs which allow better migration of interfaces.

<span id="page-27-0"></span>**7.2.4.2 Structured Datatypes (structs)**

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

or set it globally.

28 of 100

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

<span id="page-27-3"></span>**Type Description Size [bit] Remark**

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

**[SWS\_SomeIpXf\_00216]** d If attribute [sizeOfStructLengthFields](#page-17-2) of [SOMEIP-](#page-17-0)[TransformationISignalProps](#page-17-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00216\]](#page-27-2) also applies to nested structs which means that additionally every nested struct has its own length field. Furthermore, in an array of structs where all structs have the same length, the length field is inserted in front of every struct inside

**[SWS\_SomeIpXf\_00252]** d If attribute [sizeOfStructLengthField](#page-86-2) of [SOMEIP-](#page-85-0)[TransformationProps](#page-85-0) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [SOMEIPTransformationProps](#page-85-0) is de-

[\[SWS\\_SomeIpXf\\_00252\]](#page-28-3) applies if the length fields of the struct and all nested structs contained within the root struct are configured to different values for the lengths of the

**[SWS\_SomeIpXf\_00217]** d The data type of the length field of the struct and all nested structs within the struct shall be the same and shall be determined by the value of [SOMEIPTransformationISignalProps](#page-17-0).[sizeOfStructLengthFields](#page-17-2) of the

<span id="page-28-4"></span>**[SWS\_SomeIpXf\_00253]** d If [SOMEIPTransformationProps](#page-85-0).[sizeOf-](#page-86-2)[StructLengthField](#page-86-2) is present for a struct the data type for the length field of the struct shall be determined by the value of [SOMEIPTransformation-](#page-85-0)

<span id="page-28-1"></span>**[SWS\_SomeIpXf\_00218]** d The serializing SOME/IP transformer shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

inserted in front of every serialized struct. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

fined. (See [TPS\_SYST\_02121]) c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-28-0"></span>length fields via [SOMEIPTransformationProps](#page-85-0).

• *uint8* if [sizeOfStructLengthFields](#page-17-2) equals 1

• *uint16* if [sizeOfStructLengthFields](#page-17-2) equals 2

• *uint32* if [sizeOfStructLengthFields](#page-17-2) equals 4

• *uint8* if [sizeOfStructLengthField](#page-86-2) equals 1

• *uint16* if [sizeOfStructLengthField](#page-86-2) equals 2

• *uint32* if [sizeOfStructLengthField](#page-86-2) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00217\]](#page-28-0) applies.

Note:

<span id="page-28-3"></span>the array.

Note:

serialized [ISignal](#page-76-0):

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

29 of 100

<span id="page-28-2"></span>of the struct. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

[Props](#page-85-0).[sizeOfStructLengthField](#page-86-2):

**[SWS\_SomeIpXf\_00219]** d If the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

serialization

serialization

interpret the expected data and skip the unexpected. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

uint32 d

float32 e[2]

**Figure 7.4: Serialization of Structs without Length Fields (Example)**

Struct\_3 f

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs with Length Fields (Example)**

— AUTOSAR CONFIDENTIAL —

Struct\_3 f

the SOME/IP transformer can use the supplied length information.

Struct\_1

Struct\_1

30 of 100

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

AUTOSAR CP Release 4.3.1

uint32 a

uint32 d

…

float32 b\_1

float32 b\_2

float32 e\_1

float32 e\_2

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

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-30-1"></span>**[SWS\_SomeIpXf\_00053]** d Strings shall be encoded using Unicode and terminated with a "\0"-character for both fixed-length and dynamic-length strings. Unused space

<span id="page-30-2"></span>**[SWS\_SomeIpXf\_00054]** d Different Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6

<span id="page-30-3"></span>**[SWS\_SomeIpXf\_00055]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

<span id="page-30-4"></span>**[SWS\_SomeIpXf\_00056]** d UTF-16LE and UTF-16BE strings shall have an even

<span id="page-30-5"></span>**[SWS\_SomeIpXf\_00057]** d For UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP transformer. c

**[SWS\_SomeIpXf\_00248]** d In case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes

<span id="page-30-6"></span>**[SWS\_SomeIpXf\_00058]** d All strings shall always start with a Byte Order Mark (BOM). The BOM shall be included in fixed-length-strings as well as dynamic-length strings. c

For the specification of BOM, see [\[8\]](#page-6-9) and [\[9\]](#page-6-10). Please note that the BOM is used in the

**[SWS\_SomeIpXf\_00239]** d The String specific serialization will only be triggered if an Unicode String is detected and [implementsSOMEIPStringHandling](#page-17-3) is true. c

For the details of the recognition and serialization of fixed- and dynamic-length strings

**[SWS\_SomeIpXf\_00059]** d The receiving SOME/IP transformer implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error. c

**[SWS\_SomeIpXf\_00060]** d The BOM shall be added by the SOME/IP sending trans-

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

(termination) for a string to be valid. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-30-9"></span>serialized strings to achieve compatibility with Unicode.

<span id="page-30-7"></span>see chapter [7.2.4.3.1](#page-31-2) and chapter [7.2.4.3.2.](#page-32-3)

former implementation. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

bytes and an UTF-16 character can be up to 4 bytes. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-30-0"></span>**7.2.4.3 Strings**

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-30-10"></span>*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-30-8"></span>*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

31 of 100

length. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

shall be filled using "\0". c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

The length of the string (this includes the "\0") in Bytes is specified in the data type

**[SWS\_SomeIpXf\_00240] Recognition of UTF-8 Fixed Length Strings** d An UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-70-0) and

**–** [ApplicationPrimitiveDataType](#page-70-0).[swDataDefProps](#page-71-0).[sw-](#page-91-0)

[TextProps](#page-91-0).[baseType](#page-92-0) refers to a [BaseType](#page-71-1) with [baseTypeDefi-](#page-71-2)

**–** that contains exactly one [ImplementationDataTypeElement](#page-82-0) that boils

∗ [ImplementationDataTypeElement](#page-82-0).[arraySize](#page-82-1) is set to a value

**[SWS\_SomeIpXf\_00241] Recognition of UTF-16 Fixed Length Strings** d An UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitiveDataType](#page-70-0) and

**–** [ApplicationPrimitiveDataType](#page-70-0).[swDataDefProps](#page-71-0).[sw-](#page-91-0)

∗ [ImplementationDataTypeElement](#page-82-0).[arraySizeSemantics](#page-82-2) is set

[TextProps](#page-91-0).[baseType](#page-92-0) refers to a [BaseType](#page-71-1) with [baseTypeDefi-](#page-71-2)

**–** that contains exactly one [ImplementationDataTypeElement](#page-82-0) that boils

∗ [ImplementationDataTypeElement](#page-82-0).[arraySize](#page-82-1) is set to a value

— AUTOSAR CONFIDENTIAL —

∗ [ImplementationDataTypeElement](#page-82-0).[arraySizeSemantics](#page-82-2) is set

Document ID 660: AUTOSAR\_SOMEIPTransformer

an [ImplementationDataType](#page-81-1) with the following pattern are used:

[nition](#page-71-2).[baseTypeEncoding](#page-71-3) equal to UTF-8

down to a uint8 [ImplementationDataType](#page-81-1):

an [ImplementationDataType](#page-81-1) with the following pattern are used:

[nition](#page-71-2).[baseTypeEncoding](#page-71-3) equal to UTF-16

down to a uint16 [ImplementationDataType](#page-81-1):

<span id="page-31-2"></span>**7.2.4.3.1 Strings (fixed length)**

• [ApplicationPrimitiveDataType](#page-70-0)

• [ImplementationDataType](#page-81-1)

**–** with [category](#page-78-0) ARRAY

to [fixedSize](#page-70-1)

• [ApplicationPrimitiveDataType](#page-70-0)

• [ImplementationDataType](#page-81-1)

**–** with [category](#page-78-0) ARRAY

to [fixedSize](#page-70-1)

**–** with [category](#page-78-0) equal to STRING

<span id="page-31-1"></span>c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

32 of 100

**–** with [category](#page-78-0) equal to STRING

<span id="page-31-0"></span>definition.

<span id="page-32-1"></span>**[SWS\_SomeIpXf\_00244] Serialization of fixed length strings** d Serialization of fixed

1. Appending BOM at the beginning of the output buffer, if BOM is not already available in the first three (UTF-8) or two (UTF-16) bytes of the to be serialized array containing the string. If the BOM is already present, simply copy the BOM into

2. Copying the string data (the number of bytes according to the string's fixed length) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order if [BaseTypeDirectDefinition](#page-71-4).[byteOrder](#page-71-5) and [SOMEIPTransformation-](#page-16-0)

3. Termination of the string with 0x00 (UTF-8) or 0x0000 (UTF-16) if not yet terminated - Note that this basically means that 0x00 (UTF-8) is written into the last

byte or 0x0000 (UTF-16) into the last two bytes of the fixed length string

**[SWS\_SomeIpXf\_00246] Deserialization of fixed length strings** d Deserialization of

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-16-0)[scription](#page-16-0).[byteOrder](#page-16-1). If not, a MALFORMED\_MESSAGE error shall be issued

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Copy the string data (the number of bytes according to the string's fixed length) from the input buffer into the array, optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDirectDefinition](#page-71-4).[byteOrder](#page-71-5) and [SOMEIPTransformation-](#page-16-0)

Strings with dynamic length can be realized in an AUTOSAR system as an array with

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

the output buffer.

<span id="page-32-2"></span>c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

shall be issued

3. Remove the BOM

length

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

33 of 100

<span id="page-32-3"></span>**7.2.4.3.2 Strings (dynamic length)**

length strings shall consist of the following steps:

[Description](#page-16-0).[byteOrder](#page-16-1) have different values

fixed length strings shall consist of the following steps:

not, a MALFORMED\_MESSAGE error shall be issued

[Description](#page-16-0).[byteOrder](#page-16-1) have different values.

<span id="page-32-0"></span>dynamic length that transports the single characters.

**[SWS\_SomeIpXf\_00242] Recognition of UTF-8 Variable Length Strings** d An UTF-8 Fixed Length String shall be detected if an [ApplicationPrimitive-](#page-70-0)[DataType](#page-70-0) and an [ImplementationDataType](#page-81-1) with the following pattern are used:

**–** [ApplicationPrimitiveDataType](#page-70-0).[swDataDefProps](#page-71-0).[sw-](#page-91-0)

[nition](#page-71-2).[baseTypeEncoding](#page-71-3) equal to UTF-8

uint8, uint16 or uint32 [ImplementationDataType](#page-81-1)

that boils down to a uint8 [ImplementationDataType](#page-81-1)

<span id="page-33-0"></span>**[SWS\_SomeIpXf\_00243] Recognition of UTF-16 Variable Length Strings** d An UTF-16 Fixed Length String shall be detected if an [ApplicationPrimitive-](#page-70-0)[DataType](#page-70-0) and an [ImplementationDataType](#page-81-1) with the following pattern are used:

**–** [ApplicationPrimitiveDataType](#page-70-0).[swDataDefProps](#page-71-0).[sw-](#page-91-0)

[nition](#page-71-2).[baseTypeEncoding](#page-71-3) equal to UTF-16

uint8, uint16 or uint32 [ImplementationDataType](#page-81-1)

[TextProps](#page-91-0).[baseType](#page-92-0) refers to a [BaseType](#page-71-1) with [baseTypeDefi-](#page-71-2)

The [ImplementationDataType](#page-81-1) shall be defined according to [TPS\_SWCT\_01650] as a STRUCTURE that contains exactly two [Im](#page-82-0)[plementationDataTypeElement](#page-82-0)s and shall follow the rules defined by

**–** one [ImplementationDataTypeElement](#page-82-0) represents the Size Indicator and has the [category](#page-78-0) equal to TYPE\_REFERENCE which points to a

**–** one [ImplementationDataTypeElement](#page-82-0) has the [category](#page-78-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-82-0)

[TextProps](#page-91-0).[baseType](#page-92-0) refers to a [BaseType](#page-71-1) with [baseTypeDefi-](#page-71-2)

The [ImplementationDataType](#page-81-1) shall be defined according to [TPS\_SWCT\_01650] as a STRUCTURE that contains exactly two [Im](#page-82-0)[plementationDataTypeElement](#page-82-0)s and shall follow the rules defined by

**–** one [ImplementationDataTypeElement](#page-82-0) represents the Size Indicator and has the [category](#page-78-0) equal to TYPE\_REFERENCE which points to a

Document ID 660: AUTOSAR\_SOMEIPTransformer

— AUTOSAR CONFIDENTIAL —

• [ApplicationPrimitiveDataType](#page-70-0)

• [ApplicationPrimitiveDataType](#page-70-0)

• [ImplementationDataType](#page-81-1)

[constr\_1318]:

34 of 100

**–** with [category](#page-78-0) equal to STRING

• [ImplementationDataType](#page-81-1)

[constr\_1318]:

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

**–** with [category](#page-78-0) equal to STRING

**–** one [ImplementationDataTypeElement](#page-82-0) has the [category](#page-78-0) equal to ARRAY and contains exactly one [ImplementationDataTypeElement](#page-82-0)

that boils down to a uint16 [ImplementationDataType](#page-81-1)

dynamic length strings shall consist of the followign steps:

<span id="page-34-0"></span>**[SWS\_SomeIpXf\_00245] Serialization of dynamic length strings** d Serialization of

1. Add the Length Field - The value of the length field shall be computed by multiplying the number of elements given by the size indicator with the size in bytes of each element (i.e., 1 for UTF-8 and 2 for UTF-16) increased by the size in bytes needed the BOM. The data type of the length field shall be determined from the size indicator [ImplementationDataTypeElement](#page-82-0) that points to a uint8,

2. Appending BOM at the beginning, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If

3. Copying the string data (copy the the number of bytes according to the string's size indicator and the size of bytes of each element) from the array into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and network byte order [BaseTypeDirectDefinition](#page-71-4).[byte-](#page-71-5)[Order](#page-71-5) and [SOMEIPTransformationDescription](#page-16-0).[byteOrder](#page-16-1) have differ-

4. Termination of the string with 0x00 (UTF-8) or 0x0000 (UTF-16) if not terminated yet - Note that this basically means that 0x00 (UTF-8) is written into the last byte or 0x0000 (UTF-16) into the last two bytes (according to the length

<span id="page-34-1"></span>**[SWS\_SomeIpXf\_00247] Deserialization of dynamic length strings** d Deserializa-

1. Check whether the string starts with a BOM. If not, a MALFORMED\_MESSAGE error

2. Check whether BOM has the same value as [SOMEIPTransformationDe](#page-16-0)[scription](#page-16-0).[byteOrder](#page-16-1). If not, a MALFORMED\_MESSAGE error shall be issued

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

3. Remove the BOM and reduce the value of the length field accordingly

length (according to the reduced value of the length field)

not, a MALFORMED\_MESSAGE error shall be issued

the BOM is already present, simply copy the BOM into the output buffer

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

uint16 or uint32.

ent values

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

shall be issued

35 of 100

indicator) of the variable length string

tion of dynamic length strings shall consist of the following steps:

6. Copy the string data (copy the number of bytes according to the string's reduced value of the length field) from the input buffer into the array, optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if BaseTypeDirectDefinition.byteOrder and SOMEIP-TransformationDescription.byteOrder have different values, optionally performing a conversion between UTF-16LE and UTF-16BE between ECU and bus if [BaseTypeDirectDefinition](#page-71-4).[byteOrder](#page-71-5) and [SOMEIPTransformation-](#page-16-0)

<span id="page-35-1"></span>**[SWS\_SomeIpXf\_00069]** d The length of fixed length arrays is defined by the datatype

They can be seen as repeated elements. In chapter [7.2.4.6](#page-37-1) dynamic length arrays are shown, which can be also used. Fixed length arrays are easier for use in very small devices. Dynamic length arrays might need more resources on the ECU using them.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of arrays. The length field of an array describes the number of bytes of the array. This allows extensible arrays

<span id="page-35-2"></span>**[SWS\_SomeIpXf\_00220]** d If attribute [sizeOfArrayLengthFields](#page-17-4) of [SOMEIP-](#page-17-0)[TransformationISignalProps](#page-17-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00220\]](#page-35-2) also applies to nested arrays which means that additionally

**[SWS\_SomeIpXf\_00256]** d If attribute [sizeOfArrayLengthField](#page-85-2) of [SOMEIP-](#page-85-0)[TransformationProps](#page-85-0) is set to a value greater 0, a length field shall be inserted in front of the serialized array for which the [SOMEIPTransformationProps](#page-85-0) is de-

[\[SWS\\_SomeIpXf\\_00256\]](#page-35-3) applies if the length fields of the array and all nested arrays contained are configured to different values for the lengths of the length fields

**[SWS\_SomeIpXf\_00257]** d If [SOMEIPTransformationProps](#page-85-0).[sizeOfAr](#page-85-2)[rayLengthField](#page-85-2) is present for a static size array the data type for the length field of the array shall be determined by the value of [SOMEIPTransformation-](#page-85-0)

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

[Description](#page-16-0).[byteOrder](#page-16-1) have different values

inserted in front of every serialized array. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-35-3"></span>every nested fixed-size array has its own length field.

fined. (See [TPS\_SYST\_02121]) c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

• *uint8* if [sizeOfArrayLengthField](#page-85-2) equals 1

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

Note:

Note:

36 of 100

<span id="page-35-0"></span>**7.2.4.4 Arrays (fixed length)**

definition. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

which allow better migration of interfaces.

<span id="page-35-4"></span>via SOMEIPTransformationProps

[Props](#page-85-0).[sizeOfArrayLengthField](#page-85-2):

• *uint16* if [sizeOfArrayLengthField](#page-85-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-85-2) equals 4

• *uint8* if [sizeOfArrayLengthFields](#page-17-4) equals 1

• *uint16* if [sizeOfArrayLengthFields](#page-17-4) equals 2

• *uint32* if [sizeOfArrayLengthFields](#page-17-4) equals 4

<span id="page-36-1"></span>**[SWS\_SomeIpXf\_00221]** d The data type of the length field for an array shall be determined by the value of [SOMEIPTransformationISignalProps](#page-17-0).[sizeOfAr-](#page-17-4)

<span id="page-36-2"></span>**[SWS\_SomeIpXf\_00222]** d The serializing SOME/IP transformer shall write the size (in bytes) of the serialized array (without the size of the length field) into the length field

**[SWS\_SomeIpXf\_00223]** d If the length is greater than the expected length of an array (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

The one-dimensional arrays with fixed length n carry exactly n elements of the same

**[SWS\_SomeIpXf\_00070]** d A one-dimensional array with fixed length shall be serial-

Element\_1 Element\_2 Element\_3 Element\_n

<span id="page-36-4"></span>n \* e

**Figure 7.6: One-dimensional array (fixed length)**

— AUTOSAR CONFIDENTIAL —

**…**

Document ID 660: AUTOSAR\_SOMEIPTransformer

interpret the expected data and skip the unexpected. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

the SOME/IP transformer can use the supplied length information.

ized by concatenating the array elements in order. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

• Otherwise [\[SWS\\_SomeIpXf\\_00221\]](#page-36-1) applies.

[rayLengthFields](#page-17-4) of the serialized [ISignal](#page-76-0):

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-36-3"></span>of the array. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

**7.2.4.4.1 One-dimensional**

Static Array a[n]

element size e [byte]

37 of 100

<span id="page-36-0"></span>type. The layout is shown in Figure [7.6.](#page-36-4)

**…**

<span id="page-37-2"></span>**[SWS\_SomeIpXf\_00072]** d The serialization of multidimensional arrays shall happen in row-major order(in-memory layout of multidimensional arrays in the C programming

Element\_1 Element\_2 Element\_n

n \* ( m \* e )

**Figure 7.7: Multidimensional array (fixed length)**

Optional Elements can be encoded as array with 0 to 1 elements. For the serialization

Variable size arrays are implemented in AUTOSAR as structs with two members

• a size indicator which is an integer and holds the number of valid elements in the

In SOME/IP variable size arrays are implemented in a similar manner. Only the size

In AUTOSAR also so called "old-world" variable-size array data types exist which don't have a size indicator. These are not supported by data transformation in general and hence also not supported by the SOME/IP transformer. For details, refer

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

• the array which contains the valid elements of the variable size array

• a length indicator which is an integer and holds the length (in bytes) of the follow-

**7.2.4.4.2 Multidimensional**

language) c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

E1,m

Consult AUTOSAR SWS RTE chapter 5.3.4.4 for Arrays.

<span id="page-37-0"></span>**7.2.4.5 Optional Parameters / Optional Elements**

of arrays with dynamic length see Chapter [7.2.4.6.](#page-37-1)

<span id="page-37-1"></span>**7.2.4.6 Dynamic Length Arrays / Variable Size Arrays**

Static Array a[n][m]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

m \* e

e

array

38 of 100

• the array with variable size

ing variable size array

indicator is replaced by a length indicator.

to [constr\_1387] ([\[10,](#page-6-11) System Template]), [TPS\_SWCT\_01644], [TPS\_SWCT\_01645],

**[SWS\_SomeIpXf\_00076]** d A variable size array embedded in a structure which also contains a size indicator shall be serialized as the concatenation of the following ele-

• the length indicator which holds the length (in bytes) of the following variable size

• the data type of the length field shall be determined as specified in

• the array shall be serialized like a static size array but does only contain the valid elements. The number of elements to serializer shall be taken from the size

<span id="page-38-0"></span>**[SWS\_SomeIpXf\_00234]** d A variable size array is represented in AUTOSAR by an [ImplementationDataType](#page-81-1) with the category STRUCTURE and two sub-elements (namely *payload* and *size indicator*). The data type of the length fields for the SOME/IP message for an variable size array shall be determined from the data type of the size

In case of nested variable size arrays, AUTOSAR allows to use profiles to specify size indicators which apply to more than one variable size array nested within the same [ImplementationDataType](#page-81-1). Depending on the specific profile ([dynamicArray-](#page-81-2)[SizeProfile](#page-81-2)), the data type of the of the length fields inside the SOME/IP message

The data type of the SOME/IP length field shall be determined from the single

All data type of the SOME/IP length fields shall be determined from the single

The data type of the SOME/IP length field for each dimension (nesting level) shall be determined from the size indicator data type for this respective dimension

The data type of the SOME/IP length field for each variable size array shall be determined from the size indicator data type of the corresponding variable size

Document ID 660: AUTOSAR\_SOMEIPTransformer

— AUTOSAR CONFIDENTIAL —

• the array which contains the valid elements of the variable size array

<span id="page-38-1"></span>[TPS\_SWCT\_01642] and [TPS\_SWCT\_01643].

[\[SWS\\_SomeIpXf\\_00234\]](#page-38-0)

ments:

where

indicator.

array

indicator.

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

shall be determined differently:

existing size indicator data type.

existing size indicator data type.

• VSA\_LINEAR

• VSA\_SQUARE

• VSA\_RECTANGULAR

• VSA\_FULLY\_FLEXIBLE

(nesting level).

array.

39 of 100

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

Document ID 660: AUTOSAR\_SOMEIPTransformer

L\_2 **…**

L\_2 [byte]

E1,k\_2

c*[\(SRS\\_Xfrm\\_00101,](#page-13-0) [SRS\\_Xfrm\\_00008\)](#page-12-0)*

Element\_1

<span id="page-39-2"></span>element size e

the value of the size indicator.

<span id="page-39-0"></span>the valid elements in the array.

*[\(SRS\\_Xfrm\\_00101,](#page-13-0) [SRS\\_Xfrm\\_00008\)](#page-12-0)*

length n by the Byte size of an element.

L\_1

but the elements must be parsed sequentially.

Element\_a[1][j…k\_1]

denote the length in bytes.

Length n

8,16 or 32 bit

Length n

8,16 or 32 bit

40 of 100

<span id="page-39-1"></span>k\_1 and k\_2 in Figure [7.9.](#page-39-3)

This means only the first m elements of the variable size array are serialized where m is

The layout of dynamic arrays is shown in [7.8](#page-39-2) and Figure [7.9](#page-39-3) where L\_1 and L\_2

**Figure 7.8: One-dimensional array (dynamic length) (Example)**

In the one-dimensional array one length field is used, which carries the size in bytes of

**[SWS\_SomeIpXf\_00235]** d If the value of [dynamicArraySizeProfile](#page-69-1) equals VSA\_LINEAR, the value of the length field of the serialized variable size array shall be calculated based on the value of the size indicator of the AUTOSAR data type. c

The number of static length elements can be easily calculated by dividing the array

In the case of dynamical length elements the number of elements cannot be calculated

E1,k\_1

**Figure 7.9: Multidimensional array (dynamic length) (Example)**

In case of multidimensional variable size arrays, each variable size array needs to have its own length field, independent of the way how the variable size array is designed in the AUTOSAR data type (i.e. independent from the value of [dynamicAr](#page-69-1)[raySizeProfile](#page-69-1)) as specified in [\[SWS\\_SomeIpXf\\_00234\]](#page-38-0). Hence it is supported to have different length columns and different length rows in the same dimension. See

— AUTOSAR CONFIDENTIAL —

n [byte]

<span id="page-39-3"></span>L\_1 [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

n [byte]

**[SWS\_SomeIpXf\_00236]** d If the value of [dynamicArraySizeProfile](#page-69-1) of a multidimensional variable size array equals VSA\_SQUARE, the value of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the single size indicator of the

In case of VSA\_SQUARE, the AUTOSAR data type only has one size indicator. The value of this size indicator will be used as base for the calculation for the value of all

<span id="page-40-1"></span>**[SWS\_SomeIpXf\_00237]** d If the value of [dynamicArraySizeProfile](#page-69-1) of a multidimensional variable size array equals VSA\_RECTANGULAR, the values of all length fields of the nested serialized variable size arrays of the same nesting level (i.e. the same dimension) that belong to this multi-dimensional variable size array shall be calculated based on the values of the size indicators of the AUTOSAR data type for this

In case of VSA\_RECTANGULAR, the AUTOSAR data type has exactly one size indicator for each dimension of the the multi-dimensional variable size array. For all variable size arrays in one dimension, the value of the according size indicator of this dimension will be used as base for the calculation of the values of all length fields of this dimension.

<span id="page-40-2"></span>**[SWS\_SomeIpXf\_00238]** d If the value of [dynamicArraySizeProfile](#page-69-1) of a multidimensional variable size array equals VSA\_FULLY\_FLEXIBLE, the values of all length fields of the nested serialized variable size arrays that belong to this multi-dimensional variable size arrays shall be calculated based on the value of the size indicator of the corresponding variable size array that is contained in the AUTOSAR data type. c

In case of VSA\_FULLY\_FLEXIBLE, in the AUTOSAR data type the outer variable size array and each nested variable size arrays has its own size indicator. For the calculation of the values of the length fields both of the outer and all nested variable size arrays the according values of the size indicators of the AUTOSAR data type will be used as

The RTE provides a buffer where serialization result will be written into by the SOME/IP transformer which is large enough to keep the length field and a fully filled dynamic

**[SWS\_SomeIpXf\_00300]** d Bitfields shall be transported as basic datatypes

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

AUTOSAR data type. c*[\(SRS\\_Xfrm\\_00101,](#page-13-0) [SRS\\_Xfrm\\_00008\)](#page-12-0)*

length fields of such a multi-dimensional variable size array.

respective nesting level. c*[\(SRS\\_Xfrm\\_00101,](#page-13-0) [SRS\\_Xfrm\\_00008\)](#page-12-0)*

*[\(SRS\\_Xfrm\\_00101,](#page-13-0) [SRS\\_Xfrm\\_00008\)](#page-12-0)*

base.

array.

41 of 100

<span id="page-40-0"></span>**7.2.4.7 Bitfield**

uint8/uint16/uint32. c*()*

A union (also called variant) is a parameter that can contain different types of elements. For example, if one defines a union of type uint8 and type uint16, the union shall carry

The union serialization will only be triggered if the pattern defined in

**[SWS\_SomeIpXf\_00249]** d A union shall be detected if an [Implementation-](#page-81-1)[DataType](#page-81-1) with the following pattern (named wrapped union data type) is used: [Im](#page-81-1)[plementationDataType](#page-81-1) with category STRUCTURE that contains exactly two [Im-](#page-82-0)

• memberSelector: [ImplementationDataTypeElement](#page-82-0) which represents the type field that boils down to a uint8, uint16 or uint32 [Implementation-](#page-81-1)

• payload: [ImplementationDataTypeElement](#page-82-0) of category UNION which rep-

When using different types of elements the alignment of subsequent parameters may

**[SWS\_SomeIpXf\_00088]** d The default serialization layout of unions in SOME/IP is

**Table 7.9: Default serialization layout of unions**

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of unions. The length

This allows the deserializer to quickly calculate the position where the data after the union begin in the serialized data stream. This gets necessary if the union contains data which are larger than expected, for example if a struct was extended with appended new members and only the first "old" members are deserialized by the

**[SWS\_SomeIpXf\_00224]** d If attribute [sizeOfUnionLengthFields](#page-17-5) of [SOMEIP-](#page-17-0)[TransformationISignalProps](#page-17-0) is set to a value greater 0, a length field shall be

[\[SWS\\_SomeIpXf\\_00224\]](#page-41-2) also applies to nested unions which means that additionally

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-41-0"></span>**7.2.4.8 Union / Variant**

an element of uint8 or uint16.

[DataType](#page-81-1)

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

Length field (optional)

<span id="page-41-2"></span>SOME/IP transformer.

Note:

42 of 100

Type field

<span id="page-41-3"></span>[\[SWS\\_SomeIpXf\\_00249\]](#page-41-3) applies.

[plementationDataTypeElement](#page-82-0)s:

resents the actual union

<span id="page-41-5"></span>shown in Table [7.9.](#page-41-5) c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-41-1"></span>be distorted. To resolve this, padding might be needed.

Element including padding [sizeof(padding) = length - sizeof(element)]

field of a union describes the number of bytes in the union.

inserted in front of every serialized union. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-41-4"></span>every nested union has its own length field.

**[SWS\_SomeIpXf\_00254]** d If attribute [sizeOfUnionLengthField](#page-86-3) of [SOMEIP-](#page-85-0)[TransformationProps](#page-85-0) is set to a value greater 0, a length field shall be inserted in front of the serialized union for which the [SOMEIPTransformationProps](#page-85-0) is de-

[\[SWS\\_SomeIpXf\\_00254\]](#page-41-4) applies if the length fields of the union and all nested unions contained within the root union are configured to different values for the lengths of the

<span id="page-42-0"></span>**[SWS\_SomeIpXf\_00225]** d The data type of the length field of the union and all nested unions within the union shall be determined by the value of [SOMEIPTransforma](#page-17-0)[tionISignalProps](#page-17-0).[sizeOfUnionLengthFields](#page-17-5) of the serialized [ISignal](#page-76-0):

<span id="page-42-4"></span>**[SWS\_SomeIpXf\_00258]** d If [SOMEIPTransformationProps](#page-85-0).[sizeOfUnion-](#page-86-3)[LengthField](#page-86-3) is present for a union the data type of the length field for the union shall be determined by the value of [SOMEIPTransformationProps](#page-85-0).[sizeOfU-](#page-86-3)

<span id="page-42-1"></span>**[SWS\_SomeIpXf\_00226]** d The serializing SOME/IP transformer shall write the size (in bytes) of the serialized union (including padding bytes but without the size of the

<span id="page-42-2"></span>**[SWS\_SomeIpXf\_00227]** d If the length is greater than the expected length of a union (as specified in the data type definition) a deserializing SOME/IP transformer shall only

To determine the start of the next expected data following the skipped unexpected part,

<span id="page-42-3"></span>**[SWS\_SomeIpXf\_00250]** d The data type of the type field of the union shall be [d](#page-82-0)etermined from the [ImplementationDataType](#page-81-1) of the first [Implementation-](#page-82-0)

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

length field and type field) into the length field of the union. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

interpret the expected data and skip the unexpected. c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

the SOME/IP transformer can use the supplied length information.

The length of the type field shall be 32, 16, 8 or 0 bits.

The type field describes the type of the element.

fined. (See [TPS\_SYST\_02121]). c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

length fields via [SOMEIPTransformationProps](#page-85-0).

• *uint8* if [sizeOfUnionLengthFields](#page-17-5) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-17-5) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-17-5) equals 4

• *uint8* if [sizeOfUnionLengthFields](#page-17-5) equals 1

• *uint16* if [sizeOfUnionLengthFields](#page-17-5) equals 2

• *uint32* if [sizeOfUnionLengthFields](#page-17-5) equals 4

• Otherwise [\[SWS\\_SomeIpXf\\_00225\]](#page-42-0) applies.

Note:

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

[nionLengthField](#page-86-3):

c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

43 of 100

[DataTypeElement](#page-82-0) (memberSelector) in the wrapped union data type defined in

<span id="page-43-1"></span>**[SWS\_SomeIpXf\_00098]** d Possible values of the type field are defined by the data type specification of the union. The types are encoded as in the data type in ascending order starting with 1. The 0 is reserved for the NULL type - i.e. an empty union. c

**[SWS\_SomeIpXf\_00251]** d The value of the type field shall be set to the value defined by the first [ImplementationDataTypeElement](#page-82-0) (memberSelector) in the wrapped

<span id="page-43-2"></span>**[SWS\_SomeIpXf\_00099]** d The element is serialized depending on the type in the type field. This also defines the length of the data. All bytes behind the data that are covered by the length, are padding. The deserializer shall skip the padding bytes by calculating the required number according to the formula given in [\[SWS\\_SomeIpXf\\_00088\]](#page-41-1). c

By using a struct in the data type definition, different padding layouts can be achieved.

In this example a length of the length field is specified as 32 bits. The union shall support a uint8 and a uint16 as elements. Both are padded to the 32 bit boundary

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

This chapter describes the protocol of SOME/IP for Client/Server and Sender/Receiver

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

union data type defined in [\[SWS\\_SomeIpXf\\_00249\]](#page-41-3). c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

**7.2.4.8.1 Example: Union of uint8/uint16 both padded to 32 bit**

[\[SWS\\_SomeIpXf\\_00249\]](#page-41-3). c*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

<span id="page-43-3"></span>*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

*[\(SRS\\_Xfrm\\_00101\)](#page-13-0)*

(length=4 Bytes).

Type = 1

A uint8 will be serialized like this:

A uint16 will be serialized like this:

<span id="page-43-0"></span>**7.3 Protocol specification**

Length = 4 Bytes

Type = 2

communication.

44 of 100

Length = 4 Bytes

SOME/IP Header

Document ID 660: AUTOSAR\_SOMEIPTransformer

Payload

argument1

argumentN

…

<span id="page-44-0"></span>**7.3.1 Client/Server Communication**

• Set the Return Code to 0x00

[Operation](#page-73-1). c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

…,

• Construct the payload

)

addition:

45 of 100

This can be seen graphically in Figure [7.10.](#page-44-5)

\*buffer,

SomeIpXf\_<XfId> (

\*bufferLength, IN/INOUT argument1,

[\[SWS\\_SomeIpXf\\_00107\]](#page-44-2). c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

\*transactionHandle,

<span id="page-44-5"></span>IN/INOUT argumentN

<span id="page-44-3"></span>c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

• Construct the payload

<span id="page-44-1"></span>**[SWS\_SomeIpXf\_00106]** d For the SOME/IP request message, the SOME/IP trans-

• Optionally set the Request ID to a unique number (shall be unique for client only)

• Set the Interface Version. If [interfaceVersion](#page-17-6) of [SOMEIPTransforma](#page-17-0)[tionISignalProps](#page-17-0) is set, this shall be used. Otherwise [interfaceVersion](#page-16-3)

**[SWS\_SomeIpXf\_00120]** d To construct the payload all [argument](#page-73-0)s of the [ClientServerOperation](#page-73-1) which have [direction](#page-70-2) IN or INOUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-70-3)s within the [ClientServer-](#page-73-1)

**Figure 7.10: Example for serialization of a Client/Server Request**

<span id="page-44-4"></span>**[SWS\_SomeIpXf\_00200]** d If [csErrorReaction](#page-93-1) of [TransformationISignal-](#page-93-0)[Props](#page-93-0) is set to autonomous and the returnValue parameter handed over from RTE is greater or equal to 0x80, the SOME/IP transformer for a response of a client/server communication shall generate an error message according to [\[SWS\\_SomeIpXf\\_00201\]](#page-45-1), else it shall generate a normal response according to

<span id="page-44-2"></span>**[SWS\_SomeIpXf\_00107]** d The SOME/IP transformer on the server-ECU builds its header for the server response based on the header of the client's request and does in

— AUTOSAR CONFIDENTIAL —

former on the client-ECU has to do the following for payload and header:

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

of [SOMEIPTransformationDescription](#page-16-0) shall be used.

• Set the Message Type to Request (i.e. 0x00)

SOME/IP Header

Document ID 660: AUTOSAR\_SOMEIPTransformer

Payload

argument1

argumentN

…

• Set the Message Type to RESPONSE (i.e. 0x80)

c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

ized in the following order:

[Operation](#page-73-1). c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

…,

)

and does in addition:

c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

SOME/IP header.

Note:

46 of 100

This can be seen graphically in Figure [7.11.](#page-45-3)

\*buffer,

SomeIpXf\_<XfId> (

\*bufferLength, returnValue,

\*transactionHandle,

INOUT/OUT argument1,

<span id="page-45-3"></span>INOUT/OUT argumentN

• Construct no payload (the payload shall be empty)

(calculation: adaptedReturnV alue = returnV alue − 0x80)

• Set the Message Type to RESPONSE (i.e. 0x80)

<span id="page-45-2"></span>Sender/Receiver communication or error messages.

in case the original return value was different from 0x00.

• If the [ClientServerOperation](#page-73-1) has at least one [possibleError](#page-73-2) defined, place the return value of the executed [ClientServerOperation](#page-73-1) into the Return Code field (see chapter [7.2.3.7\)](#page-24-0) and add 0x1F to adapt the number ranges

<span id="page-45-0"></span>**[SWS\_SomeIpXf\_00121]** d To construct the payload all [argument](#page-73-0)s of the [ClientServerOperation](#page-73-1) which have [direction](#page-70-2) INOUT or OUT shall be serial-

The [ArgumentDataPrototype](#page-70-3)s with a direction of INOUT or OUT shall be serialized according to the order of the [ArgumentDataPrototype](#page-70-3)s within the [ClientServer-](#page-73-1)

**Figure 7.11: Example for serialization of a Client/Server Response**

<span id="page-45-1"></span>**[SWS\_SomeIpXf\_00201]** d The SOME/IP transformer on the server-ECU builds its header for an autonomous error response based on the header of the client's request

• Adapt the return value by subtracting 0x80 from the parameter returnValue

• Place the adaptedReturnValue into the Return Code field (see [7.2.3.7\)](#page-24-0).

This leads to an output of the SOME/IP transformer which is exactly as long as the

Error messages can only be sent as a response for client/server requests, not for

— AUTOSAR CONFIDENTIAL —

**[SWS\_SomeIpXf\_00202]** d A SOME/IP transformer on the server-ECU that builds an autonomous error response shall return with a return value equal to E\_OK (See

If the SOME/IP transformer would return with a return code different from E\_OK this would issue a hard error that prevents the RTE from sending the autonomous error

Session Handling ID counter is used to set the correct Request ID in the SOME/IP header in case of Sender/Receiver communication where session handling is acti-

**[SWS\_SomeIpXf\_00212]** d One Session Handling ID counter (16 Bit) has to be maintained per transformer function for Sender/Receiver communication (see [\[SWS\\_SomeIpXf\\_00138\]](#page-54-6)) if sessionHandlingSR is set to [sessionHandlingAc-](#page-86-4)

<span id="page-46-2"></span>**[SWS\_SomeIpXf\_00213]** d All Session Handling ID counters shall be initialized with

<span id="page-46-3"></span>**[SWS\_SomeIpXf\_00108]** d The SOME/IP transformer on the sender side of transformed Sender/Receiver communication shall construct header and payload in the fol-

[Props](#page-17-0) is not set to [sessionHandlingActive](#page-86-4)

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

of [SOMEIPTransformationDescription](#page-16-0) shall be used.

[sageType](#page-17-8) is set to notification

[sageType](#page-17-8) is set to requestNoReturn

**–** the current value of the Session Handling ID counter otherwise

**–** to 0x00 if [sessionHandlingSR](#page-17-7) of [SOMEIPTransformationISignal-](#page-17-0)

• Set the Interface Version. If [interfaceVersion](#page-17-6) of [SOMEIPTransforma](#page-17-0)[tionISignalProps](#page-17-0) is set, this shall be used. Otherwise [interfaceVersion](#page-16-3)

• Set the Message Type according to [messageType](#page-17-8) of [SOMEIPTransforma-](#page-17-0)

**–** NOTIFICATION (0x02) shall be used in the header if attribute [mes-](#page-17-8)

**–** REQUEST\_NO\_RETURN (0x01) shall be used in the header if attribute [mes-](#page-17-8)

Document ID 660: AUTOSAR\_SOMEIPTransformer

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_SomeIpXf\\_00141\]](#page-56-0)). c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

<span id="page-46-0"></span>**7.3.2 Sender/Receiver Communication**

[tive](#page-86-4). c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

0x0001. c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

• Construct the payload

[tionISignalProps](#page-17-0):

• Set the Return Code to 0x00

• Set the Request ID

response.

<span id="page-46-1"></span>vated.

lowing way:

47 of 100

In [\[SWS\\_SomeIpXf\\_00108\]](#page-46-3) it is specified when session handling is considered for messages which are sent. The SOME/IP transformer never checks the session ID on receiver side because the default behaviour of SOME/IP is for sender/receiver commu-

**[SWS\_SomeIpXf\_00176]** d The payload of a message for Sender/Receiver communication shall consists of the serialized data element that is transported. c

Error handling and return codes have to be implemented by the application when

Unqueued external trigger events are used to trigger RPCs without any IN, INOUT or OUT arguments. They are realized by SOME/IP as fire-and-forget methods without

**[SWS\_SomeIpXf\_00204]** d The SOME/IP transformer on the trigger source side of

**–** to 0x00 if [sessionHandlingSR](#page-17-7) of [SOMEIPTransformationISignal-](#page-17-0)

• Set the Interface Version. If [interfaceVersion](#page-17-6) of [SOMEIPTransforma](#page-17-0)[tionISignalProps](#page-17-0) is set, this shall be used. Otherwise [interfaceVersion](#page-16-3)

<span id="page-47-3"></span>**[SWS\_SomeIpXf\_00205]** d The payload of a message for unqueued external trigger

Error handling and return codes have to be implemented by the application when

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

transformed external trigger events shall construct header in the following way:

**–** the current value of the Session Handling ID counter otherwise

[Props](#page-17-0) is not set to [sessionHandlingActive](#page-86-4)

• Set the Protocol Version according [\[SWS\\_SomeIpXf\\_00029\]](#page-23-4)

of [SOMEIPTransformationDescription](#page-16-0) shall be used.

• Set the Message Type to REQUEST\_NO\_RETURN (i.e. 0x01)

event communication shall be empty. c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

needed.

<span id="page-47-2"></span>arguments.

• Set the Request ID

• Set the Return Code to 0x00

c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

needed.

48 of 100

<span id="page-47-1"></span>nication to ignore session IDs on receiver side.

<span id="page-47-0"></span>**7.3.3 Unqueued External Trigger Events**

The error handling will be done solely in the application. SOME/IP only transports the

Two different mechanisms for error transportation are supported: Return Code and

**[SWS\_SomeIpXf\_00111]** d The SOME/IP transformer shall use the Return Code error

Exceptions are specified in SOME/IP but not yet supported by this version of the

This can be used to handle all different application errors that might occur in the server. In addition, problems with the communication medium or intermediate components (e.g. switches) may occur, which have to be handled e.g. by means of reliable trans-

All messages have a return code field to carry the return code. However, only responses (Message Types 0x80 and 0x81) use this field to carry a return code to the request (Message Type 0x00) they answer. All other messages set this field to 0x00 (see Chapter [7.2.3.6\)](#page-23-2). For more detailed errors the layout of the Error Message (Message Type 0x81) can carry specific fields for error handling, e.g. an Exception String.

<span id="page-48-3"></span>**[SWS\_SomeIpXf\_00112]** d The Error Handling via Return Code shall be based on the

<span id="page-48-4"></span>**[SWS\_SomeIpXf\_00113]** d The Return Codes shall only be used for Client/Server

<span id="page-48-5"></span>**[SWS\_SomeIpXf\_00170]** d In case of Client/Server communication the Return Code shall transport the [ApplicationError](#page-69-2)s of the executed [ClientServerOperation](#page-73-1)

This means: If a SOME/IP error occurred, this error is contained in the Return Code. If no SOME/IP error occurred, the Return Code contains the error (or success) code of

If an error occurs in case of client/server communication the server can be configured to create an autonomous error reaction which will be sent back to the client. In that response, the SOME/IP header fields RequestId and Interface Version shall

This is realized by [\[SWS\\_SomeIpXf\\_00201\]](#page-45-1) which fills the header fields accordingly: RequestId is handed over from RTE and InterfaceVersion is consistent to

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-48-0"></span>**7.3.4 Error Handling**

SOME/IP transformer.

<span id="page-48-1"></span>**7.3.4.1 Return Code**

Std\_ReturnType. c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

if no SOME/IP error occurred. c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

be equal to the values in the header of the request message.

communication c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

the executed server runnable.

49 of 100

handling. c*[\(SRS\\_Xfrm\\_00102,](#page-14-0) [SRS\\_Xfrm\\_00103\)](#page-14-1)*

Error Messages are sent instead of Response Messages.

errors.

port.

<span id="page-48-2"></span>Error Message

The requested Service ID is unknown.

The requested Method ID is unknown. Service ID is

System running the service is not reachable (inter-

Deserialization error, so that payload cannot be de-

An unexpected message type was received (e.g. REQUEST\_NO\_RETURN for a method defined as

will be specified in future versions of this document.

[ClientServerOperation](#page-73-1)s. These errors are the application errors specified by the [ClientServer-](#page-72-0)

As the range of [ApplicationError](#page-69-2)s of the [ClientServerInterface](#page-72-0) is 0x01-0x3F, the value of an [ApplicationError](#page-69-2) has to be adapted for transport over SOME/IP by adding 0x1F.

Document ID 660: AUTOSAR\_SOMEIPTransformer

Version of SOME/IP protocol not supported

the request as the configuration of the SOME/IP transformer only allows the same

<span id="page-49-1"></span>**[SWS\_SomeIpXf\_00115]** d The Return Codes of Table [7.10](#page-49-2) are currently defined and

known.

not running.

serialized.

REQUEST.)

RESERVED Reserved for generic SOME/IP errors. These errors

- Specific [ApplicationError](#page-69-2)s of

[Interface](#page-72-0).

**Table 7.10: Return Codes**

When considering the transport of Client/Server messages different reliability seman-

• At least once — the message reaches the communication partner at least once

• Exactly once — the message reaches the communication partner exactly once

— AUTOSAR CONFIDENTIAL —

<span id="page-49-0"></span>**7.3.4.2 Communication Errors and Handling of Communication Errors**

• Maybe — the message might reach the communication partner

nal error code only).

Interface version mismatch

0x04 SOMEIPXF\_E\_NOT\_READY Service ID and Method ID are known. Application

0x06 SOMEIPXF\_E\_TIMEOUT A timeout occurred (internal error code only).

interfaceVersion for request and response.

0x02 SOMEIPXF\_E\_UNKNOWN\_ SERVICE

0x03 SOMEIPXF\_E\_UNKNOWN\_ METHOD

0x05 SOMEIPXF\_E\_NOT\_ REACHABLE

0x07 SOMEIPXF\_E\_WRONG\_ PROTOCOL\_ VERSION

0x08 SOMEIPXF\_E\_WRONG\_ INTERFACE\_ VERSION

MALFORMED\_MESSAGE

WRONG\_MESSAGE\_TYPE

0x09 SOMEIPXF\_E\_

0x0a SOMEIPXF\_E\_

0x0b - 0x1f

0x20 - 0x5e

tics exist:

50 of 100

shall be implemented as described: c*[\(SRS\\_Xfrm\\_00102\)](#page-14-0)*

<span id="page-49-2"></span>**ID Name Description** 0x00 E\_OK No error occurred

0x01 E\_NOT\_OK An unspecified error occurred

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

Document ID 660: AUTOSAR\_SOMEIPTransformer

When using these terms in regard to client/server communication the term applies to

While different implementations may implement different approaches, SOME/IP transformer currently achieves "maybe" reliability when using the UDP binding and "exactly once" reliability when using the TCP binding by a suitable configuration of the Ethernet

For "maybe" reliability, only a single timeout is needed, when using client/server communication in combination with UDP as transport protocol. Figure [7.12](#page-50-0) shows the state machines for "maybe" reliability. The client's SOME/IP implementation has to wait for the response for a specified timeout. If the timeout occurs SOME/IP shall

Response Timeout

**WaitingForResponse**

<span id="page-50-0"></span>**processing**

**Figure 7.12: State Machines for Reliability "Maybe"**

For "exactly once" reliability the TCP binding may be used, since TCP was defined to

Additional mechanisms to reach higher reliability may be implemented in the application or in a SOME/IP implementation. Keep in mind that the communication does not have to implement these features. Chapter [7.3.4.2.1](#page-50-1) describes such optional reliability

The application can easily implement "at least once" reliability by using idempotent operations (i.e. operation that can be executed multiple times without side effects)

— AUTOSAR CONFIDENTIAL —

both messages (i.e. call and response or error).

modules. Further error handling is left to the application.

signal SOMEIPXF\_E\_TIMEOUT to the client application.

/Send Request

Request Received

allow for reliable communication.

<span id="page-50-1"></span>**7.3.4.2.1 Application based Error Handling**

Client

Server

mechanisms.

51 of 100

**Error: SOMEIPXF\_E\_TIMEOUT**

Response Received

/Send Response

Document ID 660: AUTOSAR\_SOMEIPTransformer

and using a simple timeout mechanism. Figure [7.13](#page-51-2) shows the state machines for "at least once" reliability using implicit acknowledgements. When the client sends out the request it starts a timer with the timeout specified for the specific method. If no response is received before the timer expires (round transition at the top), the client will retry the operation. A Typical number of retries would be 2, so that 3 requests are

The number of retries, the timeout values, and the timeout behavior (constant or expo-

TimeoutCounter == n, (No Response received)

**WaitingForResponse**

No Response Received /TimeoutCounter++

**processing**

<span id="page-51-1"></span>In this chapter an overview of reserved and special identifiers are shown.

proprietary)

**Figure 7.13: State Machines for Reliability "At least once" (idempotent operations)**

<span id="page-51-0"></span>**7.4 Reserved and special identifiers for SOME/IP and SOME/IP-**

**[SWS\_SomeIpXf\_00130]** d Reserved and special Service-IDs are defined in Ta-

0xFF40 - 0xFF5F 0xFF5F Reserved for ECU Internal Communication (Tier-1

— AUTOSAR CONFIDENTIAL —

nential back off) are outside of the SOME/IP specification.

sent.

Client

Server

**SD.**

52 of 100

ble [7.11.](#page-51-3) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-51-3"></span>**Service-ID Description** 0x0000 Reserved

0xFF00 - 0xFF1F Reserved for Testing at OEM 0xFF20 - 0xFF3F Reserved for Testing at Tier-1

<span id="page-51-2"></span>Request Received

/Send Request, set TimeoutCounter = 0

0xFFFE Reserved for announcing non-SOME/IP service instances.

**Table 7.11: Reserved and special Service-IDs**

<span id="page-52-0"></span>**[SWS\_SomeIpXf\_00131]** d Reserved and special Instance-IDs are defined in Ta-

**Table 7.12: Reserved and special Instance-IDs**

<span id="page-52-1"></span>**[SWS\_SomeIpXf\_00132]** d Reserved and special Method-IDs/Event-IDs are defined

**Table 7.13: Reserved and special Method-IDs/Event-IDs**

<span id="page-52-2"></span>**[SWS\_SomeIpXf\_00133]** d Method-IDs and Event-IDs of Service 0xFFFF are defined

**Table 7.14: Method-IDs and Event-IDs of Service 0xFFFF**

<span id="page-52-3"></span>**[SWS\_SomeIpXf\_00134]** d Besides "otherserv" other names are supported by the configuration option. Table [7.15](#page-52-7) gives an overview of the reserved names c

**Table 7.15: Reserved names of configuration options**

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

0xFFFF SOME/IP and SOME/IP-SD special service.

ble [7.12.](#page-52-4) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-52-4"></span>**Instance-ID Description** 0x0000 Reserved 0xFFFF All Instances

in Table [7.13.](#page-52-5) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-52-5"></span>**Method-ID Description** 0x0000 Reserved 0x7FFF Reserved 0x8000 Reserved 0xFFFF Reserved

in Table [7.14.](#page-52-6) c*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

<span id="page-52-7"></span>**Name Description**

**Description**

0x0000 SOME/IP Magic Cookie Messages 0x8000 SOME/IP Magic Cookie Messages 0x8100 SOME/IP-SD messages (events)

hostname Used to name a host or ECU.

otherserv Used for non-SOME/IP Services.

servicename Used to name a service.

instancename Used to name an instance of a service.

<span id="page-52-6"></span>**Method-ID/Event-**

*[\(SRS\\_Xfrm\\_00008\)](#page-12-0)*

**ID**

53 of 100

SOMEIPXF\_E\_UNINIT 0x01

SOMEIPXF\_E\_INIT\_FAILED 0x02

<span id="page-53-4"></span>**[SWS\_SomeIPxf\_00184]** d The SOME/IP transformer shall support the Development

<span id="page-53-5"></span>**Type of error Related error code Value**

API service called with wrong parameter SOMEIPXF\_E\_PARAM 0x03 API service called with invalid pointer SOMEIPXF\_E\_PARAM\_POINTER 0x04

**Table 7.16: Development Error**

All Extended Production Errors valid for SOME/IP Transformer are specified in [\[3,](#page-6-4)

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-53-0"></span>**7.5 Development Errors**

or after a call to DeInit

<span id="page-53-1"></span>**7.6 Production Errors**

ASWS Transformer General].

<span id="page-53-3"></span>**7.8 Error Notification**

54 of 100

Defined in [\[11,](#page-6-12) SWS BSW General].

selected

Erros of Table [7.16.](#page-53-5) c*[\(SRS\\_BSW\\_00337\)](#page-11-2)*

Error code if any other API service, except GetVersionInfo is called before the transformer module was initialized with Init

Error code if an invalid configuration set was

No production errors are specified for transformers.

<span id="page-53-2"></span>**7.7 Extended Production Errors**

–

Document ID 660: AUTOSAR\_SOMEIPTransformer

There are no imported types from other modules beyond those specified in [\[3,](#page-6-4) ASWS

In the Module Interlink Headers file which is imported by the SOME/IP Transformer, all [ImplementationDataType](#page-81-1)s known to the RTE are included. Using this mechanism, the SOME/IP Transformer knows all data types of data which shall be transformed.

specific

**Table 8.1: SomeIpXf\_ConfigType**

The SOME/IP transformer provides the specific interfaces generally required by [\[3,](#page-6-4)

**[SWS\_SomeIpXf\_00150]** d The SOME/IP Transformer shall only provide functions for transformers where the [TransformationTechnology](#page-94-0) is referenced as the first reference in the list of ordered references transformer from a [DataTransformation](#page-74-1)

That means, only the first transformer in a transformer chain can be a SOME/IP Transformer because serializer transformer are in general only allowed to be the first trans-

— AUTOSAR CONFIDENTIAL —

*Description:* This is the type of the data structure containing the initialization data for the

<span id="page-54-0"></span>**8 API specification**

<span id="page-54-1"></span>**8.1 Imported types**

<span id="page-54-2"></span>**8.2 Type definitions**

<span id="page-54-5"></span>**[SWS\_SomeIpXf\_00183]** d

*Type:* Structure

*Name:* SomeIpXf\_ConfigType

transformer.

c*[\(SRS\\_BSW\\_00404,](#page-11-3) [SRS\\_BSW\\_00441\)](#page-11-4)*

to a [TransformationTechnology](#page-94-0). c*()*

<span id="page-54-4"></span>**8.3.1 SomeIpXf\_<transformerId>**

<span id="page-54-6"></span>**[SWS\_SomeIpXf\_00138]** d

<span id="page-54-3"></span>**8.3 Function definitions**

ASWS Transformer General].

former in a chain.

55 of 100

*Element:* implementation

Transformer General].

*Service name:* SomeIpXf\_<transformerId>

)

*Service ID[hex]:* 0x03

**Parameters (inout):** None

[\[SWS\\_SomeIpXf\\_00138\]](#page-54-6)

of the RTE

c*()*

c*()*

56 of 100

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* uint8 SomeIpXf\_<transformerId>( uint8\* buffer,

buffer allocation.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General])

Sender/Receiver communication which uses the SOME/IP serialization.

uint32\* bufferLength, <paramtype> dataElement

**Parameters (in):** dataElement Data element which shall be transformed

**Return value:** uint8 0x00 (E\_OK): Serialization successful

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

occurred

serialization of SOME/IP. It takes the data element as input and outputs

The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for

bufferLength Used length of the buffer

*Description:* This function transforms a Sender/Receiver communication using the

**Table 8.2: SomeIpXf\_transformerId1**

**[SWS\_SomeIpXf\_00228]** d In function SomeIpXf\_<transformerId> defined in

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[12,](#page-6-13) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[11,](#page-6-12) SWS BSW General] (see

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-54-6) exists for each transformed

**[SWS\_SomeIpXf\_00139]** d The function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-54-6) shall exist for the first reference in the list of ordered refer[e](#page-94-0)nces transformer from a [DataTransformation](#page-74-1) to a [TransformationTech-](#page-94-0)

— AUTOSAR CONFIDENTIAL —

a uint8 array containing the serialized data.

data has to be stored by the transformer

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

Document ID 660: AUTOSAR\_SOMEIPTransformer

[nology](#page-94-0) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [data-](#page-76-1)[Transformation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is refer-

**[SWS\_SomeIpXf\_00140]** d The function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-54-6) shall serialize primitive or complex data elements of Sender/Receiver communication into a linear byte array representation using the

**[SWS\_SomeIpXf\_00214]** d After serialization of the data, the function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00138\]](#page-54-6) shall increment the Session Handling ID counter assigned to <transformerId> if

**[SWS\_SomeIpXf\_00215]** d When the Session Handling ID counter assigned to <transformerId> is 0xFFFF and gets incremented, it shall roll-over to 0x0001 (instead of 0x0000) if sessionHandlingSR is set to [sessionHandlingActive](#page-86-4). c*()*

const Rte\_Cs\_TransactionHandleType\* TransactionHan-

enced by [SenderReceiverToSignalMapping](#page-86-5). c*()*

sessionHandlingSR is set to [sessionHandlingActive](#page-86-4). c*()*

SOME/IP serialization. c*()*

<span id="page-56-0"></span>**[SWS\_SomeIpXf\_00141]** d

*Service ID[hex]:* 0x03

**Parameters (inout):** None

57 of 100

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* SomeIpXf\_<transformerId>

dle,

)

*Syntax:* uint8 SomeIpXf\_<transformerId>(

uint8\* buffer,

uint32\* bufferLength,

... ...

<paramtype> data\_1, ... <paramtype> data\_n

[Std\_ReturnType returnValue,]

**Parameters (in):** TransactionHandle Transaction handle according to [SWS\_Rte\_08732]

(clientId and

multiple requests.

action is activated

sponding interface)

sponding interface)

— AUTOSAR CONFIDENTIAL —

returnValue Return value from server side for transmission to the

data\_1 Client/Server operation argument which shall be

data\_n Client/Server operation argument which shall be

sequenceCounter) needed to differentiate between

calling client. This argument is only available for serializers of the response of a Client/Server communication if - the ClientServerOperation has at least one PossibleError defined or - autonomous error re-

transformed (in the same order as in the corre-

transformed (in the same order as in the corre-

Document ID 660: AUTOSAR\_SOMEIPTransformer

data has to be stored by the transformer

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

occurred

ization of SOME/IP. It takes the operation arguments and optionally the return value as input and outputs a uint8 array containing the serialized

The length of the serialized data shall be calculated by the transformer during runtime and returned in the OUT-parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for

bufferLength Used length of the buffer

*Description:* This function transforms a Client/Server communication using the serial-

**Table 8.3: SomeIpXf\_transformerId2**

**[SWS\_SomeIpXf\_00229]** d In function SomeIpXf\_<transformerId> defined in

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[12,](#page-6-13) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[11,](#page-6-12) SWS BSW General] (see

• type shall be the data type of the data element after all data conversion activities

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the client it serializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the server it serializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-73-1). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-73-1) because the return

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Return value:** uint8 0x00 (E\_OK): Serialization successful

data.

c*()*

c*()*

tion.

58 of 100

[\[SWS\\_SomeIpXf\\_00141\]](#page-56-0)

of the RTE

buffer allocation.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-73-1). The argument returnValue doesn't exist.

<span id="page-57-0"></span>code of the operation has to be transmitted.

**[SWS\_SomeIpXf\_00142]** d The function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-74-1) to a [Transformation-](#page-94-0)[Technology](#page-94-0) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [dataTransformation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is referenced by [ClientServerToSignalMapping](#page-73-3) in the [callSignal](#page-73-4) or [re-](#page-73-5)

Due to [\[SWS\\_SomeIpXf\\_00142\]](#page-57-0), the API of [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) exists both on

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) shall serialize all primitive or complex operation arguments and the return value (if executed on server side) of Client/Server communication into a linear byte array representation using the SOME/IP

[\_<symbolSuffix>] specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) shall ignore all arguments data\_1, ..., data\_n if the return code is greater or equal to 0x80 because

**Parameters (out):** buffer Buffer allocated by the RTE, where the transformed

occurred

of SOME/IP. It takes trigger as input and outputs a uint8 array.

The length of the transformed data shall be calculated by the transformer during runtime and returned in the OUT parameter bufferLength. It may be smaller than the maximum buffer size used by the RTE for buffer

bufferLength Used length of the buffer

*Description:* This function transforms an external trigger event using the serialization

**Table 8.4: SomeIpXf\_transformerId3**

— AUTOSAR CONFIDENTIAL —

**Return value:** uint8 0x00 (E\_OK): Serialization successful

data has to be stored by the transformer

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

Document ID 660: AUTOSAR\_SOMEIPTransformer

**[SWS\_SomeIpXf\_00143]** d The function SomeIpXf\_<transformerId>

<span id="page-58-1"></span>**[SWS\_SomeIpXf\_00203]** d The function SomeIpXf\_<transformerId>

they are not filled with meaningful values. c*[\(SRS\\_Xfrm\\_00105\)](#page-14-2)*

*Syntax:* uint8 SomeIpXf\_<transformerId>( uint8\* buffer,

uint32\* bufferLength

*Service name:* SomeIpXf\_<transformerId>

)

allocation.

[turnSignal](#page-73-5). c*()*

client and server.

serialization. c*()*

<span id="page-58-0"></span>**[SWS\_SomeIpXf\_00206]** d

*Service ID[hex]:* 0x03

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

59 of 100

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

**[SWS\_SomeIpXf\_00230]** d In function SomeIpXf\_<transformerId> defined in

This function specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-58-0) exists on the trigger source side for

**[SWS\_SomeIpXf\_00207]** d The function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-58-0) shall exist for the first referenced [Transformation-](#page-94-0)[Technology](#page-94-0) in the ordered [transformerChain](#page-74-2) of a [DataTransformation](#page-74-1) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [dataTransfor](#page-76-1)[mation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is referenced by a

<span id="page-59-2"></span>**[SWS\_SomeIpXf\_00208]** d The function SomeIpXf\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00206\]](#page-58-0) shall serialize an external trigger event into a linear byte array

As an external trigger event consists of an [ISignal](#page-76-0) with length equal to zero, the

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

**Parameters (out):** dataElement Data element which is the result of the transforma-

— AUTOSAR CONFIDENTIAL —

bufferLength Used length of the buffer

ized data are stored by the Rte

tion and contains the deserialized data element

Document ID 660: AUTOSAR\_SOMEIPTransformer

representation using the SOME/IP serialization. c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

serialized SOME/IP message only contains a header but no payload.

<span id="page-59-1"></span>each transformed external trigger event which uses SOME/IP transformation.

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General]).

[TriggerToSignalMapping](#page-94-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

<span id="page-59-0"></span>**8.3.2 SomeIpXf\_Inv\_<transformerId>**

*Service name:* SomeIpXf\_Inv\_<transformerId>

)

*Syntax:* uint8 SomeIpXf\_Inv\_<transformerId>( const uint8\* buffer, uint32 bufferLength, <type>\* dataElement

<span id="page-59-3"></span>**[SWS\_SomeIpXf\_00144]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

60 of 100

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

• transformerId shall be the name pattern for the transformer specified in

[\[SWS\\_SomeIpXf\\_00206\]](#page-58-0)

c*()*

0x01 (E\_NO\_DATA): No data available which can be

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't

0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version of serialized data is not supported. 0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The

Document ID 660: AUTOSAR\_SOMEIPTransformer

received message type was not expected.

match the sending transformer.

not able to produce an output.

deserialization of SOME/IP. It takes the uint8 array containing the serialized data as input and outputs the original data element which will be

**Return value:** uint8 0x00 (E\_OK): Deserialization successful

deserialized

occurred

*Description:* This function deserializes a Sender/Receiver communication using the

**Table 8.5: SomeIpXf\_Inv\_transformerId1**

**[SWS\_SomeIpXf\_00231]** d In function SomeIpXf\_Inv\_<transformerId> defined

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-59-3) exists for each transformed

**[SWS\_SomeIpXf\_00146]** d The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-59-3) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-74-1) to a [Transformation-](#page-94-0)[Technology](#page-94-0) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [dataTransformation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is

**[SWS\_SomeIpXf\_00147]** d The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-59-3) shall deserialize a linear byte array to primitive or complex data elements of Sender/Receiver communication using the SOME/IP dese-

<span id="page-60-0"></span>**[SWS\_SomeIpXf\_00264]** d If SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00144\]](#page-59-3) is called with buffer equal to NULL\_PTR

— AUTOSAR CONFIDENTIAL —

passed to the RTE.

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General]).

referenced by [SenderReceiverToSignalMapping](#page-86-5). c*()*

Sender/Receiver communication which uses the SOME/IP serialization.

c*()*

c*()*

rialization. c*()*

61 of 100

in [\[SWS\\_SomeIpXf\\_00144\]](#page-59-3)

ties of the RTE

and bufferLength equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA. c

Rte\_Cs\_TransactionHandleType\* TransactionHandle,

ized data are stored by the Rte

returnValue Return value from server side for transmission to the

data\_1 Client/Server operation argument which shall be

data\_n Client/Server operation argument which shall be

match the sending transformer.

not able to produce an output.

sequenceCounter) needed to differentiate between

calling client. This argument is only available for serializers of the response of a Client/Server communication if - the ClientServerOperation has at least one PossibleError defined or - autonomous error re-

transformed (in the same order as in the corre-

transformed (in the same order as in the corre-

0x01 (E\_NO\_DATA): No data available which can be

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't

0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version of serialized data is not supported. 0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The

Document ID 660: AUTOSAR\_SOMEIPTransformer

received message type was not expected.

*[\(SRS\\_Xfrm\\_00001,](#page-11-6) [SRS\\_Xfrm\\_00004\)](#page-11-7)*

*Service name:* SomeIpXf\_Inv\_<transformerId>

)

*Syntax:* uint8 SomeIpXf\_Inv\_<transformerId>(

const uint8\* buffer, uint32 bufferLength,

... ...

**Return value:** uint8 0x00 (E\_OK): Deserialization successful

[Std\_ReturnType\* returnValue,] [<paramtype> data\_1,] ... [<paramtype> data\_n]

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

**Parameters (out):** TransactionHandle Transaction handle according to [SWS\_Rte\_08732]

(clientId and

multiple requests.

action is activated

sponding interface)

sponding interface)

deserialized

occurred

— AUTOSAR CONFIDENTIAL —

bufferLength Used length of the buffer

<span id="page-61-0"></span>**[SWS\_SomeIpXf\_00145]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

62 of 100

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Description:* This function deserializes a Client/Server communication using the de-

**Table 8.6: SomeIpXf\_Inv\_transformerId2**

**[SWS\_SomeIpXf\_00232]** d In function SomeIpXf\_Inv\_<transformerId> defined

• paramtype is derived from type according to the parameter passing rules rules defined by the [\[12,](#page-6-13) SRS BSW General] (see [SRS\_BSW\_00484], [SRS\_BSW\_00485], and [SRS\_BSW\_00486]) and [\[11,](#page-6-12) SWS BSW General] (see

• type shall be the data type of the data element before all data conversion activi-

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0) exists for the server and each client of each transformed Client/Server communication which uses the SOME/IP serializa-

On the server it deserializes the request of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *IN* and *INOUT* arguments of the

On the client it deserializes the response of the Client/Server call. There, the data\_1, ..., data\_n arguments of the API correpsond to the *INOUT* and *OUT* arguments of the [ClientServerOperation](#page-73-1). The argument returnValue exists here if at least one PossibleError is defined for the [ClientServerOperation](#page-73-1) because the return

The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0) shall exist for the first reference in the list of ordered references transformer from a [DataTransformation](#page-74-1) to a [Transformation-](#page-94-0)[Technology](#page-94-0) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [dataTransformation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is referenced by [ClientServerToSignalMapping](#page-73-3) in the [callSignal](#page-73-4) or

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

client.

[SWS\_BSW\_00186] and [SWS\_BSW\_00187]).

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General]).

It exists on both the Client and the Server but the arguments are different.

[ClientServerOperation](#page-73-1). The argument returnValue doesn't exist.

code of the operation has to be transmitted

<span id="page-62-0"></span>**[SWS\_SomeIpXf\_00148]** d

[returnSignal](#page-73-5). c*()*

63 of 100

in [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0)

ties of the RTE

c*()*

c*()*

tion.

serialization of SOME/IP. It takes the uint8 array containing the serialized data as input and outputs the return value of the server runnable and the operation arguments which have to be passed from the server to the

Due to [\[SWS\\_SomeIpXf\\_00148\]](#page-62-0), the API of [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0) exists both on

**[SWS\_SomeIpXf\_00149]** d The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0) shall deserialize a linear byte array which contains primitive or complex operation arguments and the return value (if executed on client

<span id="page-63-0"></span>**[SWS\_SomeIpXf\_00265]** d If SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0) is called with buffer equal to NULL\_PTR and bufferLength equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA. c

**Parameters (in):** buffer Buffer allocated by the RTE, where the still serial-

deserialized

occurred

*Description:* This function deserializes an external trigger event using the deserializa-

**Table 8.7: SomeIpXf\_Inv\_transformerId3**

**[SWS\_SomeIpXf\_00233]** d In function SomeIpXf\_Inv\_<transformerId> defined

— AUTOSAR CONFIDENTIAL —

tion of SOME/IP.

bufferLength Used length of the buffer

**Return value:** uint8 0x00 (E\_OK): Deserialization successful

ized data are stored by the Rte

match the sending transformer.

not able to produce an output.

0x01 (E\_NO\_DATA): No data available which can be

0x81 (E\_SER\_GENERIC\_ERROR): A generic error

0x87 (E\_SER\_WRONG\_PROTOCOL\_VERSION): The version of the receiving transformer didn't

0x88 (E\_SER\_WRONG\_INTERFACE\_VERSION): Interface version of serialized data is not supported. 0x89 (E\_SER\_MALFORMED\_MESSAGE): The received message is malformed. The transformer is

0x8a (E\_SER\_WRONG\_MESSAGE\_TYPE): The

Document ID 660: AUTOSAR\_SOMEIPTransformer

received message type was not expected.

side) of Client/Server communication using the SOME/IP deserialization. c*()*

client and server.

*[\(SRS\\_Xfrm\\_00001,](#page-11-6) [SRS\\_Xfrm\\_00004\)](#page-11-7)*

*Service name:* SomeIpXf\_Inv\_<transformerId>

)

*Syntax:* uint8 SomeIpXf\_Inv\_<transformerId>( const uint8\* buffer, uint32 bufferLength

<span id="page-63-1"></span>**[SWS\_SomeIpXf\_00209]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None **Parameters (out):** None

c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

64 of 100

in [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

• transformerId shall be the name pattern for the transformer specified in

This function specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1) exists on the trigger sink side for

**[SWS\_SomeIpXf\_00210]** d The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1) shall exist for the first referenced [Transformation-](#page-94-0)[Technology](#page-94-0) in the ordered [transformerChain](#page-74-2) of a [DataTransformation](#page-74-1) if the [DataTransformation](#page-74-1) is referenced by an [ISignal](#page-76-0) in the role [dataTransfor](#page-76-1)[mation](#page-76-1) where the [ISignal](#page-76-0) references a [SystemSignal](#page-93-2) which is referenced by a

<span id="page-64-4"></span>**[SWS\_SomeIpXf\_00211]** d The function SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1) shall deserialize a linear byte array to an external

**[SWS\_SomeIpXf\_00266]** d If SomeIpXf\_Inv\_<transformerId> specified in [\[SWS\\_SomeIpXf\\_00209\]](#page-63-1) is called with buffer equal to NULL\_PTR and bufferLength equal to 0, the output buffer *buffer* shall not be changed and SomeIpXf\_Inv\_<transformerId> shall return with E\_NO\_DATA. c

As an external trigger event consists of an [ISignal](#page-76-0) with length equal to zero, the

const SomeIpXf\_ConfigType\* config

**Parameters (in):** config Pointer to the transformer's configuration data.

**Table 8.8: SomeIpXf\_Init**

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

*Description:* This service initializes the transformer for the further processing.

<span id="page-64-2"></span>trigger event using the SOME/IP deserialization. c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

serialized SOME/IP message only contains a header but no payload.

<span id="page-64-3"></span>each transformed external trigger event which uses SOME/IP transformation.

[SWS\_Xfrm\_00062] ([\[3,](#page-6-4) ASWS Transformer General]).

[TriggerToSignalMapping](#page-94-1). c*[\(SRS\\_Xfrm\\_00002\)](#page-11-5)*

*[\(SRS\\_Xfrm\\_00001,](#page-11-6) [SRS\\_Xfrm\\_00004\)](#page-11-7)*

<span id="page-64-0"></span>**8.3.3 SomeIpXf\_Init**

<span id="page-64-1"></span>**[SWS\_SomeIpXf\_00181]** d

*Service ID[hex]:* 0x01

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

65 of 100

*Service name:* SomeIpXf\_Init

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void SomeIpXf\_Init(

)

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

c*()*

<span id="page-65-0"></span>**8.3.4 SomeIpXf\_DeInit**

<span id="page-65-4"></span>**[SWS\_SomeIpXf\_00182]** d

*Service ID[hex]:* 0x02

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

*Service name:* SomeIpXf\_GetVersionInfo

)

module.

c*[\(SRS\\_BSW\\_00407,](#page-11-8) [SRS\\_BSW\\_00411\)](#page-11-9)*

<span id="page-65-2"></span>**8.4 Callback notifications**

There are no callback notifications.

66 of 100

*Syntax:* void SomeIpXf\_GetVersionInfo(

<span id="page-65-1"></span>**8.3.5 SomeIpXf\_GetVersionInfo**

<span id="page-65-3"></span>**[SWS\_SomeIpXf\_00180]** d

*Service ID[hex]:* 0x00

**Return value:** None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

*Service name:* SomeIpXf\_DeInit

*Syntax:* void SomeIpXf\_DeInit( void )

*Description:* This service deinitializes the transformer.

**Table 8.9: SomeIpXf\_DeInit**

Std\_VersionInfoType\* VersionInfo

**Parameters (out):** VersionInfo Pointer to where to store the version information of

*Description:* This service returns the version information of the called transformer

**Table 8.10: SomeIpXf\_GetVersionInfo**

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

this module.

<span id="page-66-0"></span>**8.5 Scheduled functions**

<span id="page-66-1"></span>**8.6 Expected interfaces**

There are no expected interfaces.

67 of 100

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

SOME/IP Transformer has no scheduled functions

<span id="page-67-0"></span>**9 Sequence diagrams**

68 of 100

There are no sequence diagrams applicable to SOME/IP Transformer.

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-68-0"></span>**10 Configuration specification**

EcuC shall be set to SomeIpXf. c*[\(SRS\\_BSW\\_00159\)](#page-11-10)*

69 of 100

<span id="page-68-1"></span>EcuC defined in [\[3,](#page-6-4) ASWS Transformer General] shall be used.

There is no module specific configuration available to the SOME/IP Transformer. The

**[SWS\_SomeIpXf\_00185]** d The [apiServicePrefix](#page-75-0) of the SOME/IP transformer's

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-69-0"></span>**A Referenced Meta Classes**

*Attribute Type Mul. Kind Note*

*Class* **ApplicationArrayDataType**

data type.

element ApplicationArray Element

*Class* **ApplicationError**

<span id="page-69-1"></span>dynamicAr raySizePro

file

70 of 100

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* An application data type which is an array, each element is of the same application

*Base* ARElement, ARObject, ApplicationCompositeDataType, ApplicationDataType, Atp

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-71-6) Collectable Element, [Identifiable,](#page-78-1) MultilanguageReferrable, PackageableElement, Referrable

String 0..1 attr Specifies the profile which the array will follow if it

routine.

interface. It is specific for the particular functionality or service provided by the

RTE specification).

<span id="page-69-2"></span>**Table A.1: ApplicationArrayDataType**

*Note* This is a user-defined error that is associated with an element of an AUTOSAR

errorCode Integer 1 attr The RTE generator is forced to assign this value

**Table A.2: ApplicationError**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base* ARObject, [Identifiable,](#page-78-1) MultilanguageReferrable, Referrable

AUTOSAR software component.

*Attribute Type Mul. Kind Note*

is a variable size array.

1 aggr This association implements the concept of an

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

to the corresponding error symbol. Note that for error codes certain ranges are predefined (see

Document ID 660: AUTOSAR\_SOMEIPTransformer

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Enumeration* **ArraySizeSemanticsEnum**

elements.

*Literal Description*

*Class* **ArgumentDataPrototype**

<span id="page-70-2"></span>direction ArgumentDirecti onEnum

serverArgu mentImplP olicy

71 of 100

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-70-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base* ARElement, ARObject, ApplicationDataType, AtpBlueprint, AtpBlueprintable, Atp

<span id="page-70-3"></span>**Table A.3: ApplicationPrimitiveDataType**

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, AutosarDataPrototype, [DataPrototype,](#page-74-0)

Classifier, AtpType, [AutosarDataType,](#page-71-6) CollectableElement, [Identifiable,](#page-78-1) Multilanguage

1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

> If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

Document ID 660: AUTOSAR\_SOMEIPTransformer

argument prototype.

<span id="page-70-4"></span>arrays.

**Table A.4: ArgumentDataPrototype**

<span id="page-70-1"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of

variableSize This implies that the actual number of elements in the ApplicationArrayDataType

**Table A.5: ArraySizeSemanticsEnum**

— AUTOSAR CONFIDENTIAL —

might vary at run-time. The value of arraySize represents the maximum number of

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* This type controls how the information about the number of elements in an

ApplicationArrayDataType is to be interpreted.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

elements in the array.

*Note* A primitive data type defines a set of allowed values.

Referrable, PackageableElement, Referrable

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-78-1) MultilanguageReferrable, Referrable

*Class* **AutosarDataType (abstract)**

[SwDataDefProp](#page-87-1)

*Package* M2::MSR::AsamHdo::BaseTypes

BaseTypeDefini

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base* ARObject, BaseTypeDefinition

BaseTypeEnco dingString

*Attribute Type Mul. Kind Note*

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[s](#page-87-1)

*Class* **BaseType (abstract)**

type.

tion

<span id="page-71-0"></span>swDataDef Props

<span id="page-71-2"></span>baseType Definition

<span id="page-71-3"></span>baseType Encoding

baseType Size

maxBaseT ypeSize

72 of 100

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base* ARElement, ARObject, AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable, PackageableElement, Referrable

<span id="page-71-1"></span>**Table A.6: AutosarDataType**

*Note* This abstract meta-class represents the ability to specify a platform dependant base

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable,

<span id="page-71-4"></span>**Table A.7: BaseType**

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

<span id="page-71-6"></span>0..1 aggr The properties of this AutosarDataType.

1 aggr This is the actual definition of the base type.

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

**Tags:** atp.Status=obsolete xml.sequenceOffset=80

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

<span id="page-71-5"></span>byteOrder [ByteOrderEnum](#page-17-1) 0..1 attr This attribute specifies the byte order of the base type.

bits.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

BaseType is encoded, e.g. in an ECU within a

Document ID 660: AUTOSAR\_SOMEIPTransformer

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

base type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into a header file. For

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

*Class* **ClientServerInterface**

73 of 100

server by a client.

Interface, Referrable *Attribute Type Mul. Kind Note*

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

example

Results in

as a typedef by RTE.

COM and MCM systems.

**Tags:** xml.sequenceOffset=120

baseTypeSize.

CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable, PackageableElement, Port

<span id="page-72-0"></span>**Table A.8: BaseTypeDirectDefinition**

*Note* A client/server interface declares a number of operations that can be invoked on a

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

BaseType with

**Tags:** xml.sequenceOffset=100

0..1 attr This attribute describes the declaration of such a

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring ImplementationDataTypes will not be generated

If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and

This is required to ensure the consistent handling and interpretation by software components, RTE,

Document ID 660: AUTOSAR\_SOMEIPTransformer

memAlign ment

nativeDecl aration

**Tags:** vh.latestBindingTime=blueprintDerivation

**Tags:** vh.latestBindingTime=blueprintDerivation

INOUT ArgumentDataPrototypes are mapped.

mapped to a call SystemSignal and a return

and INOUT ArgumentDataPrototypes are

**Tags:** atp.Status=shallBecomeMandatory

Document ID 660: AUTOSAR\_SOMEIPTransformer

1 iref Reference to a ClientServerOperation, which is

1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

Time

<span id="page-73-1"></span>**Table A.9: ClientServerInterface**

Time

<span id="page-73-3"></span>**Table A.10: ClientServerOperation**

*Note* This element maps the ClientServerOperation to call- and return-SystemSignals.

<span id="page-73-4"></span>callSignal [SystemSignal](#page-93-2) 1 ref Reference to the callSignal to which the IN and

[ApplicationError](#page-69-2) \* ref Possible errors that may by raised by the referring operation.

SystemSignal.

[SystemSignal](#page-93-2) 0..1 ref Reference to the returnSignal to which the OUT

mapped.

**Table A.11: ClientServerToSignalMapping**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-78-1)

MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-70-3)

*Class* **ClientServerToSignalMapping**

*Attribute Type Mul. Kind Note*

*Base* ARObject, DataMapping

[eration](#page-73-1)

[ClientServerOp](#page-73-1)

[rototype](#page-70-3)

[ApplicationError](#page-69-2) \* aggr Application errors that are defined as part of this interface.

**Stereotypes:** atpVariation

\* aggr An argument of this ClientServerOperation

**Stereotypes:** atpVariation

*Attribute Type Mul. Kind Note*

operation [ClientServerOp](#page-73-1) [eration](#page-73-1)

*Class* **ClientServerOperation**

possibleErr

<span id="page-73-0"></span>argument (ordered)

<span id="page-73-2"></span>possibleErr

clientServe rOperation

<span id="page-73-5"></span>returnSign

al

74 of 100

or

or

0..1 aggr This property allows to specify data definition

0..1 attr This attribute controls the kind of

<span id="page-74-3"></span>DataTransformation.

Boolean 1 attr Specifies whether the transformer chain is

**Table A.13: DataTransformation**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPI

*Note* This enumeration defines different ways how a RunnableEntity shall handle

The runnable implements the handling of transformer errors.

**Table A.14: DataTransformationErrorHandlingEnum**

— AUTOSAR CONFIDENTIAL —

A runnable does not handle transformer errors.

DataTransformation to be applied.

1..\* ref This attribute represents the definition of a chain

executed even if no input data are available.

of transformers that are supposed to be executed according to the order of being referenced from

Document ID 660: AUTOSAR\_SOMEIPTransformer

properties which apply on data prototype level.

*Class* **DataPrototype (abstract)**

<span id="page-74-0"></span>Referrable

[s](#page-87-1)

*Class* **DataTransformation**

transformers.

DataTransforma tionKindEnum

[Transformation](#page-94-0) [Technology](#page-94-0)

Options

*Literal Description*

[SwDataDefProp](#page-87-1)

swDataDef Props

dataTransf ormationKi

executeDe spiteDataU navailabilit

<span id="page-74-2"></span>transform erChain (ordered)

<span id="page-74-5"></span>noTransformerError Handling

<span id="page-74-4"></span>transformer ErrorHandling

75 of 100

nd

y

*Note* Base class for prototypical roles of any data type.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, [Identifiable,](#page-78-1) MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Enumeration* **DataTransformationErrorHandlingEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

transformer errors.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

<span id="page-74-1"></span>**Table A.12: DataPrototype**

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-78-1) MultilanguageReferrable,

*Note* A DataTransformation represents a transformer chain. It is an ordered list of

*Class* **EcucModuleDef**

container EcucContainerD ef

<span id="page-75-0"></span>apiService Prefix

postBuildV ariantSupp

refinedMod uleDef

supported ConfigVari EcucConfigurati onVariantEnum

ant

76 of 100

ort

Element, Referrable *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCParameterDefTemplate

*Note* Used as the top-level element for configuration definition for Software Modules,

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpDefinition, Collectable

Element, EcucDefinitionElement, [Identifiable,](#page-78-1) MultilanguageReferrable, Packageable

apiServicePrefix.

described with this attribute.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=11

Boolean 0..1 attr Indicates if a module supports different post-build

[EcucModuleDef](#page-75-1) 0..1 ref Optional reference from the Vendor Specific

**Table A.15: EcucModuleDef**

— AUTOSAR CONFIDENTIAL —

FALSE means no.

has the category

1..\* aggr Aggregates the top-level container definitions of this specific module definition.

variants (previously known as post-build

selectable configuration sets). TRUE means yes,

Module Definition to the Standardized Module Definition it refines. In case this EcucModuleDef

STANDARDIZED\_MODULE\_DEFINITION this reference shall not be provided. In case this

VENDOR\_SPECIFIC\_MODULE\_DEFINITION

supported by this software module. This attribute is optional if the EcucModuleDef has the category STANDARDIZED\_MODULE\_DEFINITION. If the category attribute of the EcucModuleDef is set to VENDOR\_SPECIFIC\_MODULE\_DEFINITION

Document ID 660: AUTOSAR\_SOMEIPTransformer

EcucModuleDef has the category

this reference is mandatory.

\* attr Specifies which ConfigurationVariants are

then this attribute is mandatory.

**Stereotypes:** atpUriDef

The shortName of the module definition of a Complex Driver is always "Cdd". Therefore for CDD modules the module apiServicePrefix is

CIdentifier 0..1 attr For CDD modules this attribute holds the

<span id="page-75-1"></span>including BSW and RTE as well as ECU Infrastructure.

**Tags:** atp.recommendedPackage=EcucModuleDefs

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* Signal of the Interaction Layer. The RTE supports a "signal fan-out" where the same System Signal is sent in different SignalIPdus to multiple receivers.

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-78-1) MultilanguageReferrable,

ISignal.

Point.shortLabel

If the policy

for each ISignalToIPduMapping.

contained in the SystemSignalGroup.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[DataTransforma](#page-74-1)

DataTypePolicy

Enum

[tion](#page-74-1)

**Tags:** atp.recommendedPackage=ISignals

<span id="page-76-0"></span>To support the RTE "signal fan-out" each SignalIPdu contains ISignals. If the same System Signal is to be mapped into several SignalIPdus there is one ISignal needed

ISignals describe the Interface between the Precompile configured RTE and the potentially Postbuild configured Com Stack (see ECUC Parameter Mapping).

In case of the SystemSignalGroup an ISignal must be created for each SystemSignal

0..1 ref Optional reference to a DataTransformation which

**Stereotypes:** atpSplitable; atpVariation

1 attr With the aggregation of SwDataDefProps an

subsequent integrity checks.

the ComSpec are not fulfilled by the

policy can be chosen.

stored in different files.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=iSignalProps

ISignalProps 0..1 aggr Additional optional ISignal properties that may be

— AUTOSAR CONFIDENTIAL —

vh.latestBindingTime=codeGenerationTime

ISignal specifies how it is represented on the network. This representation follows a particular policy. Note that this causes some redundancy which is intended and can be used to support flexible development methodology as well as

"networkRepresentationFromComSpec" is chosen the network representation from the ComSpec that is aggregated by the PortPrototype shall be used. If the "override" policy is chosen the requirements specified in the PortInterface and in

networkRepresentationProps. In case the System Description doesn't use a complete Software Component Description (VFB View) the "legacy"

Document ID 660: AUTOSAR\_SOMEIPTransformer

represents the transformer chain that is used to transform the data that shall be placed inside this

**Tags:** atp.Splitkey=dataTransformation, variation

*Class* **ISignal**

<span id="page-76-1"></span>dataTransf ormation

dataTypeP olicy

iSignalPro

ps

77 of 100

0..1 attr This attribute defines whether this iSignal is an

0..1 aggr Optional definition of a ISignal's initValue in case

primitive type.

signals.

"InitValue".

length Integer 1 attr Size of the signal in bits. The size needs to be

used.

Semantics.

— AUTOSAR CONFIDENTIAL —

[SystemSignal](#page-93-2) 1 ref Reference to the System Signal that is supposed

array that results in a UINT8\_N / UINT8\_DYN ComSignalType in the COM configuration or a

the System Description doesn't use a complete Software Component Description (VFB View). This supports the inclusion of legacy system

This value can be used to configure the Signal's

If a full DataMapping exist for the SystemSignal

ReceiverComSpec. In this case the initvalues in SenderComSpec and/or ReceiverComSpec override this optional value specification. Further restrictions apply from the RTE specification.

derived from the mapped VariableDataPrototype according to the mapping of primitive DataTypes to BaseTypes as used in the RTE. Indicates maximum size for dynamic length signals.

The usage of SwDataDefProps for this purpose is restricted to the attributes compuMethod and baseType. The optional baseType attributes "memAllignment" and "byteOrder" shall not be

The ISignal length of zero bits is allowed.

0..1 aggr Specification of the actual network representation.

The attribute "dataTypePolicy" in the

representation of the ComSpec.

SystemTemplate element defines whether this network representation shall be ignored and the information shall be taken over from the network

If "override" is chosen by the system integrator the network representation can violate against the requirements defined in the PortInterface and in the network representation of the ComSpec.

In case that the System Description doesn't use a complete Software Component Description (VFB

Document ID 660: AUTOSAR\_SOMEIPTransformer

View) this element is used to configure "ComSignalDataInvalidValue" and the Data

to be transmitted in the ISignal.

this information may be available from a configured SenderComSpec and

*Attribute Type Mul. Kind Note*

ISignalTypeEnu

[SwDataDefProp](#page-87-1)

[s](#page-87-1)

m

initValue ValueSpecificati on

iSignalTyp

networkRe presentatio nProps

systemSig

nal

78 of 100

e

0..1 aggr Defines and enables the ComTimeoutSubstituition

\* aggr A transformer chain consists of an ordered list of

TransformationTechnology class.

TransformationISignalProps class. The transformer configuration properties that are common for all ISignals are described in the

transformers. The ISignal specific configuration properties for each transformer are defined in the

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

Document ID 660: AUTOSAR\_SOMEIPTransformer

applicability of constraints.

identifiable object.

for this ISignal.

<span id="page-78-1"></span>**Table A.16: ISignal**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

> borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

> > 0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-78-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

ValueSpecificati

[TransformationI](#page-93-0) [SignalProps](#page-93-0)

*Class* **Identifiable (abstract)**

desc MultiLanguage

79 of 100

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, Referrable

on

timeoutSu bstitutionV alue

transforma tionISignal Props

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

0..1 ref A manifest specifying the intended build actions

implementation has been released

**Stereotypes:** atpVariation

Code 1..\* aggr Specifies the provided implementation code.

— AUTOSAR CONFIDENTIAL —

for the software delivered with this implementation.

**Tags:** vh.latestBindingTime=codeGenerationTime

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Tags:** xml.attribute=true

**Table A.17: Identifiable**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

*Note* Description of an implementation a single software component or module.

compiler Compiler \* aggr Specifies the compiler for which this

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable,

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

0..1 aggr This represents more information about how the

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

uuid String 0..1 attr The purpose of this attribute is to provide a

*Attribute Type Mul. Kind Note*

Documentation

*Class* **Implementation (abstract)**

BuildActionMani

fest

buildAction Manifest

codeDescri

ptor

80 of 100

Block

introductio

n

\* aggr Relates to an artifact that will be generated during the integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to

**Tags:** vh.latestBindingTime=preCompileTime

belonging to this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW Implementation model, this description will be added later in the process,

provide this information.

has been released.

hwElement HwElement \* ref The hardware elements (e.g. the processor)

mcSupport McSupportData 0..1 aggr The measurement & calibration support data

linker Linker \* aggr Specifies the linker for which this implementation

**Stereotypes:** atpVariation

required for this implementation.

namely at code generation time.

1 attr Programming language the implementation was

\* aggr Specifies that this Implementation depends on the

implementation might cause different

\* aggr Relates this Implementation to a generator tool in

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

1 aggr All static and dynamic resources for each

ResourceConsumption class.

1 attr Software version of this implementation. The

patch), its values are vendor specific.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the implementations. Different algorithms in the

dependencies, e.g. the number of used libraries.

**Tags:** vh.latestBindingTime=preCompileTime

order to generate additional artifacts during

**Tags:** vh.latestBindingTime=preCompileTime

numbering contains three levels (like major, minor,

Document ID 660: AUTOSAR\_SOMEIPTransformer

implementation are described within the

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

created in.

integration.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

DependencyOn

Programmingla nguageEnum

DependencyOn

DependencyOn

ResourceConsu

Artifact

mption

swVersion RevisionLabelSt ring

Artifact

Artifact

generated Artifact

programmi ngLanguag

requiredArt ifact

requiredGe neratorToo

resourceC onsumptio

l

n

81 of 100

e

0..1 ref This allows a mapping between an SWC and a BSW behavior to be attached to an

AUTOSAR vendor list

String 0..1 attr Optional: code generator used.

<span id="page-81-0"></span>vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

<span id="page-81-1"></span>**Table A.18: Implementation**

[AutosarDataType,](#page-71-6) CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable,

String 0..1 attr Specifies the profile which the array will follow in

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table A.19: ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

NameToken 0..1 attr This attribute is used to control which part of the

type definitions.

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the

Swc- or BswImplementtion or for both.

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

Document ID 660: AUTOSAR\_SOMEIPTransformer

\* aggr Specifies an element of an array, struct, or union

*Attribute Type Mul. Kind Note*

SwcBswMappin

*Class* **ImplementationDataType**

correspond to a typedef in C-code.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[Implementation](#page-82-0) [DataTypeEleme](#page-82-0)

[nt](#page-82-0)

g

swcBswMa pping

usedCode Generator

<span id="page-81-2"></span>dynamicAr raySizePro

subElemen t (ordered)

symbolPro

typeEmitte

ps

r

82 of 100

file

defines the size of an array and declares that this ImplementationDataTypeElement represents the

**Tags:** vh.latestBindingTime=preCompileTime

nested declaration (i.e. without using "typedefs").

ImplementationDataType representing a structure.

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Tags:** vh.latestBindingTime=preCompileTime

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

type of each single array element.

0..1 attr The way how the size of the array is handled in case of a variable size array.

0..1 attr This attribute controls the meaning of the value of

\* aggr Element of an array, struct, or union in case of a

**Stereotypes:** atpVariation

the array size.

0..1 aggr The properties of this

**Table A.20: ImplementationDataTypeElement**

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataTypeElementt.

*Class* **ImplementationDataTypeElement**

swDataDefProps.

a local declaration:

size

ArraySizeHandli

[ArraySizeSema](#page-70-4) [nticsEnum](#page-70-4)

[Implementation](#page-82-0) [DataTypeEleme](#page-82-0)

[SwDataDefProp](#page-87-1)

ngEnum

[nt](#page-82-0)

[s](#page-87-1)

arraySizeH andling

<span id="page-82-2"></span>arraySizeS emantics

subElemen t (ordered)

swDataDef Props

83 of 100

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

<span id="page-82-0"></span>used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-82-1"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-78-1)

MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

\* aggr Describes a read only memory object containing

InternalBehavior.

SwComponentType.

of memory objects.

Point.shortLabel

constant.

characteristic value(s) implemented by this

The characteristic value(s) might be shared between SwComponentPrototypes of the same

the software component or module

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=constantValueMapping

\* ref Reference to the ConstanSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

InternalBehavior. The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

BswModuleEntities.

Point.shortLabel

ExclusiveArea \* aggr This specifies an ExclusiveArea for this

— AUTOSAR CONFIDENTIAL —

The aggregation of constantMemory is subject to variability with the purpose to support variability in

implementations. Typically different algorithms in the implementation are requiring different number

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described

*Class* **InternalBehavior (abstract)**

ParameterData Prototype

ConstantSpecifi cationMappingS

DataTypeMappi

et

ngSet

constantM emory

constantVa lueMappin

dataTypeM apping

exclusiveA

rea

84 of 100

g

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-78-1)

<span id="page-83-0"></span>and basic software modules/clusters.

MultilanguageReferrable, Referrable

*Attribute Type Mul. Kind Note*

*Note* Common base class (abstract) for the internal behavior of both software components

ExclusiveAreaNestingOrder owned by the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

term "static" is used in the meaning of

object representing measurerment variables implemented by this software component. The

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is

The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described

The aggregation of staticMemory is subject to variability with the purpose to support variability in the software component's implementations.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Typically different algorithms in the implementation are requiring different number of memory objects.

use the API reference for deriving a pointer to an

accessing a PortPrototype that is referenced by this PortAPIOption shall specifically handle

Document ID 660: AUTOSAR\_SOMEIPTransformer

\* aggr Describes a read and writeable static memory

\* aggr This represents the set of

InternalBehavior.

Point.shortLabel

FALSE.

variable.

Point.shortLabel

order to communicate over a PortPrototype (for calls into a RunnableEntity as well as

Boolean 1 attr If set to true, the software-component is able to

0..1 attr This specifies whether a RunnableEntity

transformer errors or not.

object.

— AUTOSAR CONFIDENTIAL —

<span id="page-84-1"></span>**Table A.21: InternalBehavior**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPI

*Note* Options how to generate the signatures of calls for an AtomicSwComponentType in

for calls from a RunnableEntity to the PortPrototype).

*Attribute Type Mul. Kind Note*

ExclusiveAreaN estingOrder

VariableDataPr

ototype

*Class* **PortAPIOption**

*Base* ARObject

enableTak eAddress

<span id="page-84-0"></span>errorHandli

ng

85 of 100

Options

*Attribute Type Mul. Kind Note*

[DataTransforma](#page-74-3) [tionErrorHandlin](#page-74-3)

[gEnum](#page-74-3)

exclusiveA reaNesting Order

staticMem ory

API" to be generated for the associated port which means that the software-component is able to access the actions on a port via a pointer to an object representing a port. This allows e.g. iterating over ports in a loop. This option has no effect for PPortPrototypes of client/server

supported by the RunnableEntitys which access a

*Attribute Type Mul. Kind Note*

[PortDefinedArg](#page-85-3) [umentValue](#page-85-3)

SwcSupportedF

*Class* **PortDefinedArgumentValue**

*Attribute Type Mul. Kind Note*

Options

*Base* ARObject

value ValueSpecificati on

valueType [Implementation](#page-81-1)

[DataType](#page-81-1)

*Class* **SOMEIPTransformationProps**

*Attribute Type Mul. Kind Note*

properties.

<span id="page-85-2"></span>sizeOfArra yLengthFie

ld

86 of 100

eature

portAr gValue (ordered)

supported Feature

indirectAPI Boolean 1 attr If set to true this attribute specifies an "indirect

interfaces.

PortAPIOption.

ClientServerOperations provided by a given PortPrototype. Note that this is restricted

1 aggr Specifies the actual value.

**Table A.23: PortDefinedArgumentValue**

*Note* The class SOMEIPTransformationProps specifies SOME/IP specific configuration

*Base* ARObject, [Identifiable,](#page-78-1) MultilanguageReferrable, Referrable, TransformationProps

<span id="page-85-1"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

in Bits.

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute describes the size of the length field

to communication over this port

\* aggr An argument value defined by this port.

\* aggr This collection specifies which features are

PortPrototype that it referenced by this

1 tref The implementation type of this argument value. It should not be composite type or a pointer.

serialized data stream. The alignment is specified

(in Bytes) that will be put in front of a static size

Document ID 660: AUTOSAR\_SOMEIPTransformer

Array in the SOME/IP message.

<span id="page-85-0"></span>**Stereotypes:** isOfType

port PortPrototype 1 ref The option is valid for generated functions related

<span id="page-85-3"></span>**Table A.22: PortAPIOption**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::PortAPI

*Note* A PortDefinedArgumentValue is passed to a RunnableEntity dealing with the

to PPortPrototypes of a ClientServerInterface.

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

(in Bytes) that will be put in front of a Structure in

(in Bytes) that will be put in front of a Union in the

PositiveInteger 0..1 attr This attribute describes the size of the length field

PositiveInteger 0..1 attr This attribute describes the size of the length field

**Table A.24: SOMEIPTransformationProps**

the SOME/IP message.

<span id="page-86-0"></span>SOME/IP message.

*Attribute Type Mul. Kind Note*

*Enumeration* **SOMEIPTransformerSessionHandlingEnum**

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer *Note* Enables or disable session handling for SOME/IP transformer

The SOME/IP Transformer shall use session handling

The SOME/IP Transformer doesn't use session handling

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, PortInterface, Referrable

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Note* Mapping of a sender receiver communication data element to a signal.

*Attribute Type Mul. Kind Note*

VariableDataPr

InvalidationPolic

*Class* **SenderReceiverToSignalMapping**

*Attribute Type Mul. Kind Note*

ototype

*Base* ARObject, DataMapping

ototype

VariableDataPr

y

<span id="page-86-1"></span>**Table A.25: SOMEIPTransformerSessionHandlingEnum**

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, [Identifiable,](#page-78-1) MultilanguageReferrable,

**Table A.26: SenderReceiverInterface**

1..\* aggr The data elements of this

1 iref Reference to the data element.

[SystemSignal](#page-93-2) 1 ref Reference to the system signal used to carry the data element.

— AUTOSAR CONFIDENTIAL —

<span id="page-86-5"></span>SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-86-2"></span>sizeOfStru ctLengthFi

<span id="page-86-3"></span>sizeOfUnio nLengthFie

<span id="page-86-4"></span>sessionHandlingActive

sessionHandlingInactive

dataEleme

invalidation Policy

dataEleme

systemSig

nt

nal

87 of 100

nt

*Literal Description*

*Class* **SenderReceiverInterface**

received.

eld

ld

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

88 of 100

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **SwBaseType**

<span id="page-87-0"></span>**Table A.27: SenderReceiverToSignalMapping**

*Note* This meta-class represents a base type used within ECU software.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, [BaseType,](#page-71-1) Collectable

Element, [Identifiable,](#page-78-1) MultilanguageReferrable, PackageableElement, Referrable

<span id="page-87-1"></span>**Table A.28: SwBaseType**

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

Document ID 660: AUTOSAR\_SOMEIPTransformer

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

**Tags:** atp.recommendedPackage=BaseTypes

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

and calibration system.

rendered e.g. in documents or in a measurement

Document ID 660: AUTOSAR\_SOMEIPTransformer

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

baseType [SwBaseType](#page-87-0) 0..1 ref Base type associated with the containing data

dataConstr DataConstr 0..1 ref Data constraint for this data object.

object.

CompuMethod 0..1 ref Computation method associated with the

— AUTOSAR CONFIDENTIAL —

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

DisplayFormatS

tring

additionalN ativeType Qualifier

compuMet hod

displayFor mat

89 of 100

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

data element.

calibrating.

SwAddrMethod 0..1 ref Addressing method related to this data object. Via

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

— AUTOSAR CONFIDENTIAL —

for this data object.

stepSize Float 0..1 attr This attribute can be used to define a value which

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

Document ID 660: AUTOSAR\_SOMEIPTransformer

0..1 ref This association denotes the

*Attribute Type Mul. Kind Note*

[Implementation](#page-81-1) [DataType](#page-81-1)

ValueSpecificati

SwBitRepresent

SwCalibrationA ccessEnum

ation

on

implement ationDataT

invalidValu

swAddrMet

swAlignme

swBitRepr esentation

swCalibrati onAccess

90 of 100

hod

nt

e

ype

0..1 aggr This specifies the properties of the axes in case of

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

calibration parameters.

process.

Element=false

to bit objects.

Element=false

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

— AUTOSAR CONFIDENTIAL —

the design process.

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

Document ID 660: AUTOSAR\_SOMEIPTransformer

method to be applied for interpolation. The keyword needs to be related to the interpolation

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

**Tags:** xml.sequenceOffset=250

**Tags:** xml.sequenceOffset=220; xml.type

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

*Attribute Type Mul. Kind Note*

SwCalprmAxisS

SwVariableRefP

SwDataDepend

SwVariableRefP

SwImplPolicyEn

et

roxy

ency

roxy

um

swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

swImplPoli

swIntende dResolutio

swInterpol ationMetho

d

91 of 100

cy

n

e

objects do not appear in the memory, their derivation is much more dependent on other

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

[SwTextProps](#page-92-1) 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

**Table A.29: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

Document ID 660: AUTOSAR\_SOMEIPTransformer

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

*Attribute Type Mul. Kind Note*

SwPointerTarge

SwRecordLayo

Multidimensiona

[ApplicationPrimi](#page-70-0) [tiveDataType](#page-70-0)

tProps

ut

lTime

swPointerT argetProps

swRecordL ayout

swRefresh Timing

<span id="page-91-0"></span>swTextPro

swValueBl ockSize

valueAxisD ataType

92 of 100

ps

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

arraysize for the array representing the string in an

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for

In particular this baseType denotes the intended encoding of the characters in the string on level of

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as filler character.

The usage of the fill character depends on the

Note the size in bytes depends on the encoding in

Document ID 660: AUTOSAR\_SOMEIPTransformer

**Tags:** vh.latestBindingTime=preCompileTime

*Class* **SwTextProps**

*Base* ARObject

arraySizeS emantics

swFillChar acter

swMaxTex tSize

93 of 100

*Package* M2::MSR::DataDictionary::DataDefProperties

<span id="page-92-1"></span>calibration parameters.

[ArraySizeSema](#page-70-4) [nticsEnum](#page-70-4)

*Attribute Type Mul. Kind Note*

*Note* This meta-class expresses particular properties applicable to strings in variables or

<span id="page-92-0"></span>baseType [SwBaseType](#page-87-0) 0..1 ref This is the base type of one character in the string.

1 attr This attribute controls the semantics of the

ImplementationDataType.

Support of SAE J1939.

ApplicationDataType.

arraySizeSemantics.

Integer 1 attr Specifies the maximum text size in characters.

**Table A.30: SwTextProps**

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=40

the corresponding baseType.

**Stereotypes:** atpVariation

xml.sequenceOffset=20

Integer 0..1 attr Filler character for text parameter to pad up to the

**Tags:** xml.sequenceOffset=30

maximum length swMaxTextSize.

run-time. Only a maximum length of such a signal is specified in the configuration (attribute length in

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication *Note* The system signal represents the communication system's view of data exchanged

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-78-1) MultilanguageReferrable,

**Table A.31: SystemSignal**

**Tags:** atp.recommendedPackage=SystemSignals

*Class* **atpVariation TransformationISignalProps (abstract)** *Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

**Tags:** vh.latestBindingTime=postBuild

*Attribute Type Mul. Kind Note*

*Note* TransformationISignalProps holds all the attributes for the different TransformationTechnologies that are ISignal specific.

<span id="page-93-2"></span>between SW components which reside on different ECUs. The system signals allow to represent this communication in a flattened structure, with exactly one system signal defined for each data element prototype sent and received by connected SW

Boolean 1 attr The length of dynamic length signals is variable in

<span id="page-93-0"></span>ISignal element).

0..1 aggr Specification of the physical representation.

0..1 attr Defines whether the transformer chain of

the level of DataPrototypes.

1 ref Reference to the TransformationTechnology

of the application.

**Table A.32: TransformationISignalProps**

— AUTOSAR CONFIDENTIAL —

client/server communication coordinates an autonomous error reaction together with the RTE or whether any error reaction is the responsibility

description that contains transformer specific and ISignal independent configuration properties.

Document ID 660: AUTOSAR\_SOMEIPTransformer

\* aggr Fine granular modeling of TransfromationProps on

*Class* **SystemSignal**

dynamicLe ngth

physicalPr ops

<span id="page-93-1"></span>csErrorRe action

dataProtot ypeTransfo rmationPro

transforme

ps

r

94 of 100

component instances.

PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

[SwDataDefProp](#page-87-1)

[s](#page-87-1)

*Base* ARObject, Describable

num

ops

CSTransformer ErrorReactionE

DataPrototypeT ransformationPr

[Transformation](#page-94-0) [Technology](#page-94-0)

*Class* **TransformationTechnology**

Transformation Description

TransformerCla

ssEnum

*Class* **TriggerToSignalMapping**

*Base* ARObject, DataMapping

bufferProp erties

hasInternal State

needsOrigi nalData

transforma tionDescrip

transforme rClass

systemSig

nal

95 of 100

tion

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, [Identifiable,](#page-78-1) MultilanguageReferrable, Referrable

*Note* A TransformationTechnology is a transformer inside a transformer chain.

<span id="page-94-0"></span>**Tags:** xml.namePlural=TRANSFORMATION-TECHNOLOGIES

BufferProperties 1 aggr Aggregation of the mandatory BufferProperties.

Boolean 0..1 attr This attribute defines whether the Transformer has

Boolean 0..1 attr Specifies whether this transformer gets access to

transformer.

protocol String 1 attr Specifies the protocol that is implemented by this

<span id="page-94-1"></span>**Table A.33: TransformationTechnology**

*Note* This meta-class represents the ability to map a trigger to a SystemSignal of size 0.

trigger Trigger 1 iref This represents the Trigger that shall be used to

ECU.

**Table A.34: TriggerToSignalMapping**

— AUTOSAR CONFIDENTIAL —

The Trigger does not transport any other information than its existence, therefore the

[SystemSignal](#page-93-2) 1 ref This is the SystemSignal taken to transport the

Trigger over the network.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=10

trigger RunnableEntities deployed to a remote

Document ID 660: AUTOSAR\_SOMEIPTransformer

version String 1 attr Version of the implemented protocol.

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

limitation in terms of signal length.

*Attribute Type Mul. Kind Note*

an internal state or not.

the SWC's original data.

TransformerDescription.

**Stereotypes:** atpVariation

1 attr Specifies to which transformer class this transformer belongs.

0..1 aggr A transformer can be configured with transformer

**Tags:** vh.latestBindingTime=postBuild

specific parameters which are represented by the

<span id="page-95-0"></span>**B Features of SOME/IP not supported by AUTOSAR**

The following features of SOME/IP are currently not supported by the SOME/IP trans-

• Tunneling of SOME/IP messages through CAN and Flexray leads to SOME/IP messages without parts of the header inserted by [\[4,](#page-6-5) SWS Socket Adaptor]

• Queued Fire&Forget methods without parameters are not supported by AUTOSAR at all. (Unqueued Fire&Forget methods without parameters and

• The SOME/IP transformer doesn't check whether variable size arrays contain a minimal number of elements (reason: this is supported by SOME/IP protocol but

This appendix contains examples which are suitable to help understanding details of

As the serialization of inter-ECU Client/Server communication is the most complex scenario, this example will show the resulting APIs which exist in RTE and Transformer both on the Client and the Server as well an overview of the resulting serialized data

The example deals with two SWCs which are distributed to two ECUs which are connected over some kind of network. The SOME/IP Transformer shall be used to serialize the inter-ECU communication. The client calls a [ClientServerOperation](#page-73-1) which is provided by the server. For the server, there are two [PortDefinedAr](#page-85-3)[gumentValue](#page-85-3)s defined which are applied to the runnable which implements the [ClientServerOperation](#page-73-1). These [PortDefinedArgumentValue](#page-85-3)s are only visible within the [InternalBehavior](#page-83-0) of the server. They are not visible to the outside world ([ClientServerInterface](#page-72-0)) - neither to the client nor in the data on the network.

The following tables define the example [ClientServerInterface](#page-72-0) used here.

— AUTOSAR CONFIDENTIAL —

serialization of ClientServerOperations by SOME/IP Transformer.

Document ID 660: AUTOSAR\_SOMEIPTransformer

*Comment* A ClientServerInterface which contains anything needed to show

• Exceptions and exception-specific error data structures

<span id="page-95-2"></span>**C.1 Serialization of a Client/Server Operation**

queued Fire&Forget methods with parameters are supported)

**SOME/IP transformer**

not by AUTOSAR)

<span id="page-95-1"></span>**C Examples**

on the network.

96 of 100

the SOME/IP Transformer.

*Name* SomeCSInterface

former:

*IsService* false *Variation* –

*Variation* –

Operations

97 of 100

*Possible Errors* 0 E\_OK

*Name* SomeCSOperation

*Parameters* inputParam1

1 E\_DATA\_INCONSISTENT 2 E\_UNKNOWN\_ERROR

*Comments* The ClientServerOperation which is used to demonstrate how the SOME/IP serialization for Client/Sever communication works

> Type uint8 Variation – Direction IN

Type uint16 Variation – Direction IN

Type someStruct

Variation – Direction INOUT

Type uint16 Variation – Direction OUT

Type uint32 Variation – Direction OUT

*Possible Errors* E\_OK Operation successful

inputParam2

biDirectionalParam

outputParam1

outputParam2

E\_DATA\_

INCONSISTENT

**Table C.1: ClientServerInterface SomeCSInterface**

Comment A parameter which is handed over from the Client to the Server

Comment A parameter which is handed over from the Client to the Server

Comment A parameter which is handed over from the

Comment A parameter which is handed over from the Server to the Client

Comment A parameter which is handed over from the Server to the Client

Data are inconsistent

E\_UNKNOWN\_ERROR An unknown error occured

— AUTOSAR CONFIDENTIAL —

**Table C.2: Operation SomeCSOperation**

Client to the Server, modified by the Server

Document ID 660: AUTOSAR\_SOMEIPTransformer

and handed back to the Client

On the client side, the following RTE-API is generated according to [SWS\_Rte\_01102] based on the [ClientServerInterface](#page-72-0) which is specified above and the attribute

For this signature the attribute [errorHandling](#page-84-0) of [PortAPIOption](#page-84-1) is set to [trans](#page-74-4)[formerErrorHandling](#page-74-4). If it would be set to [noTransformerErrorHandling](#page-74-5), the parameter Rte\_TransformerError \*transformerError would not be included

The signature above reflects an synchronous server call. For an asynchronous server call all OUT parameters would be missing for Rte\_Call but an Rte\_Result would be necessary instead. The examples for signatures and parameters shown here can

This is the API used in the runnable of the client to call the remote server operation.

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,

The RTE executes for the serialization of the request the SOME/IP Transformer with

This function will serialize the TransactionHandle and all IN/INOUT parameters for

**Figure C.1: Example for serialized data of the Client/Server Request**

The SOME/IP Header contains the TransactionHandle (see [\[SWS\\_SomeIpXf\\_00025\]](#page-22-3)

To deserialize the response that is received by the client after execution of the [ClientServerOperation](#page-73-1) on the server the API (according to

— AUTOSAR CONFIDENTIAL —

Param1 inputParam2 biDirectionalParam

Document ID 660: AUTOSAR\_SOMEIPTransformer

<span id="page-97-0"></span>**C.1.1 Client**

[errorHandling](#page-84-0) of [PortAPIOption](#page-84-1):

someStruct \*biDirectionalParam,

be transferred analogously to Rte\_Result.

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength, uint8 inputParam1, uint16 inputParam2,

the request into the following format:

and [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3)).

[\[SWS\\_SomeIpXf\\_00145\]](#page-61-0)) is used:

98 of 100

someStruct biDirectionalParam)

SOME/IP Header input

uint8 \*buffer,

(uint8 inputParam1, uint16 inputParam2,

uint16 \*outputParam1, uint32 \*outputParam2,

in the signature above.

Std\_ReturnType Rte\_Call\_ClientPort\_SomeCSOperation

Rte\_TransformerError \*transformerError)

the following API which is specified in [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0):

uint8 SomeIpXf\_Inv\_CSOpSerializer

Std\_ReturnType \*returnValue, someStruct \*biDirectionalParam,

const uint8 \*buffer, uint16 bufferLength,

uint16 \*outputParam1, uint32 \*outputParam2)

Std\_ReturnType SomeCSOperation (uint8 portDefArg1, uint8 portDefArg2, uint8 inputParam1, uint16 inputParam2,

> uint16 \*outputParam1, uint32 \*outputParam2)

uint8 SomeIpXf\_Inv\_CSOpSerializer

const uint8 \*buffer, uint16 bufferLength, uint8 \*inputParam1, uint16 \*inputParam2,

uint8 SomeIpXf\_CSOpSerializer

uint16 \*bufferLength,

uint16 outputParam1, uint32 outputParam2)

Std\_ReturnType returnValue, someStruct biDirectionalParam,

uint8 \*buffer,

99 of 100

someStruct \*biDirectionalParam,

someStruct \*biDirectionalParam)

side, provides according to [\[SWS\\_SomeIpXf\\_00141\]](#page-56-0) this C-API:

OUT/OUT parameters for the response into the following format:

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

<span id="page-98-0"></span>**C.1.2 Server**

[SWS\_Rte\_01166]):

(Rte\_Cs\_TransactionHandleType \*TransactionHandle,

On the server side the [ClientServerOperation](#page-73-1) is implemented by a runnable with the following signature which now contains the [PortDefinedArgumentValue](#page-85-3)s (see

For the deserialization of the received request, the SOME/IP Transformer on the server

The function for serialization of the response is specified by [\[SWS\\_SomeIpXf\\_00145\]](#page-61-0):

This function will serialize the TransactionHandle, the returnValue and all IN-

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

(const Rte\_Cs\_TransactionHandleType \*TransactionHandle,

SOME/IP Header biDirectionalParam outputParam1 outputParam2

**Figure C.2: Example for serialized data of the Client/Server Response**

The SOME/IP Header contains the TransactionHandle and returnValue (see [\[SWS\\_SomeIpXf\\_00025\]](#page-22-3), [\[SWS\\_SomeIpXf\\_00026\]](#page-23-3) and [\[SWS\\_SomeIpXf\\_00115\]](#page-49-1)).

— AUTOSAR CONFIDENTIAL —

Document ID 660: AUTOSAR\_SOMEIPTransformer

100 of 100