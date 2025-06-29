<span id="page-0-0"></span>**Document Title** Specification of Communication

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• DDS Network Binding

• E2E Protected Methods

• Introduction of Fields

functional behavior

communication • Introduction of TLV

• Initial release

• Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Datatype Namespaces changed

• Automatic Reconnection of Proxies

• Improved specification of SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 717

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 224

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 224

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other functional clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-24-0) 25

[7.1 General description](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Architectural concepts](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Design decisions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.3 Communication paradigms](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [7.2 End-to-end communication protection](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [7.2.1 Publisher](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.2 Subscriber - Update](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.2.2.1 Case 1 - there are one or more serialized samples](#page-33-0) . 34 [7.2.2.2 Case 2 - there are no serialized samples](#page-33-1) . . . . . . . 34 [7.2.3 Subscriber - GetCachedSamples](#page-34-0) . . . . . . . . . . . . . . . . 35 [7.2.4 Subscriber - Access to E2E information](#page-34-1) . . . . . . . . . . . . 35 [7.3 Network binding](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.1 SOME/IP Network binding](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [7.3.1.1 Service Discovery](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.3.1.2 Accumulation of SOME/IP messages](#page-43-0) . . . . . . . . . 44 [7.3.1.3 Handling Events](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [7.3.1.4 Handling Method Calls](#page-47-0) . . . . . . . . . . . . . . . . . 48 [7.3.1.5 Handling Fields](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [7.3.1.6 Serialization of Payload](#page-63-0) . . . . . . . . . . . . . . . . 64 [7.3.2 DDS Network binding](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [7.3.2.1 Service Discovery](#page-80-1) . . . . . . . . . . . . . . . . . . . 81 [7.3.2.2 Handling Events](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [7.3.2.3 Serialization of Payload](#page-90-0) . . . . . . . . . . . . . . . . 91

[7.4 Security](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.4.1 Access Control](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.4.2 Secure Communication](#page-93-0) . . . . . . . . . . . . . . . . . . . . . 94 [7.4.2.1 SOME/IP](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . 94

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 224

[8 Communication API specification](#page-97-0) 98

[A Mentioned Class Tables](#page-156-0) 157

[B History of Specification Items](#page-217-0) 218

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[to AUTOSAR Release 17-10](#page-217-1) . . . . . . . . . . . . . . . . . . . . . . . . 218 [B.1.1 Added Traceables in 17-10](#page-217-2) . . . . . . . . . . . . . . . . . . . 218 [B.1.2 Changed Traceables in 17-10](#page-221-0) . . . . . . . . . . . . . . . . . . 222 [B.1.3 Deleted Traceables in 17-10](#page-222-0) . . . . . . . . . . . . . . . . . . 223

[B.1 Constraint and Specification Item History of this document according](#page-217-1)

4 of 224

[8.1 C++ language binding](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.1.1 API Header files](#page-97-2) . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.1.1.1 Service header files](#page-97-3) . . . . . . . . . . . . . . . . . . 98 [8.1.1.2 Common header file](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [8.1.1.3 Types header file](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102 [8.1.1.4 Implementation Types header files](#page-102-0) . . . . . . . . . . 103 [8.1.2 API Data Types](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . 105 [8.1.2.1 Service Identifier Data Types](#page-104-1) . . . . . . . . . . . . . 105 [8.1.2.2 Event Related Data Types](#page-108-0) . . . . . . . . . . . . . . . 109 [8.1.2.3 Method Related Data Types](#page-111-0) . . . . . . . . . . . . . . 112 [8.1.2.4 Generic Data Types](#page-111-1) . . . . . . . . . . . . . . . . . . 112 [8.1.2.5 Communication Payload Data Types](#page-122-0) . . . . . . . . . 123 [8.1.2.6 Error Exception Types](#page-137-0) . . . . . . . . . . . . . . . . . 138 [8.1.2.7 E2E Related Data Types](#page-139-0) . . . . . . . . . . . . . . . . 140 [8.1.3 API Reference](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [8.1.3.1 Offer service](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . 143 [8.1.3.2 Service skeleton creation](#page-143-0) . . . . . . . . . . . . . . . 144 [8.1.3.3 Send event](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . 144 [8.1.3.4 Provide a service method](#page-144-0) . . . . . . . . . . . . . . . 145 [8.1.3.5 Processing of service methods](#page-145-0) . . . . . . . . . . . . 146 [8.1.3.6 Registering get handlers for fields](#page-146-0) . . . . . . . . . . . 147 [8.1.3.7 Registering set handlers for fields](#page-147-0) . . . . . . . . . . . 148 [8.1.3.8 Find service](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . 149 [8.1.3.9 Service proxy creation](#page-149-0) . . . . . . . . . . . . . . . . . 150 [8.1.3.10 Service event subscription](#page-150-0) . . . . . . . . . . . . . . . 151 [8.1.3.11 Receive event using polling](#page-150-1) . . . . . . . . . . . . . . 151 [8.1.3.12 Receive event by getting triggered](#page-152-0) . . . . . . . . . . 153 [8.1.3.13 Call a service method](#page-152-1) . . . . . . . . . . . . . . . . . 153 [8.1.3.14 Get method for fields](#page-155-0) . . . . . . . . . . . . . . . . . . 156 [8.1.3.15 Set method for fields](#page-155-1) . . . . . . . . . . . . . . . . . . 156 [8.1.3.16 Update notification events for fields](#page-155-2) . . . . . . . . . . 156

<span id="page-4-0"></span>**1 Introduction and functional overview**

ager software for central brokering and configuration.

and behavior descriptions of the ara::com API,

AUTOSAR platform foundation.

using polling.

5 of 224

This document contains the requirements on the functionality, API and the configuration of the AUTOSAR Adaptive Communication Management as part of the Adaptive

The Communication Management realizes Service Oriented Communication between Adaptive AUTOSAR Applications for all levels of communication, e.g. IntraProcess, InterProcess, InterMachine. It consists of potentially generated Service Provider Skeletons and Service Requester Proxies and optionally the generic Communication Man-

The Communication Management provides a build-in safety mechanism (E2E protection), which can be used for all levels of communication for events that are received

The documentation of the Communication Management consists of two documents:

• this document, providing the requirements on the ara::com API.

get an overview and understanding, and to read this document afterward.

• the ARAComAPI explanatory document [\[1\]](#page-6-2), providing explanations of the design

Therefore it is recommended to read the ARAComAPI explanatory document first to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

and consists of the header that is part of e2e protection and the

plemented by different technical transport layers and protocol between different instances of a single proxy or skeleton class, e.g.:

with different skeleton instances.

mechanisms to get contacted.

• A proxy class uses different transport/IPC to communicate

• Different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

CM Communication Management

E2E End-to-end communication protection SecOC Secure Onboard Communication DTLS Datagram Transport Layer Security

**Abbreviation / Acronym: Description:**

**Term: Description:**

6 of 224

The glossary below includes acronyms and abbreviations relevant to the Communica-

serializedSample A serializedSample is the serialization of a C++ object to an array

Service Binding Act of connecting a Service Requester to a concrete Service Instance of a Service Provider. Multi-Binding Multi-Binding describes setups having multiple connections im-

— AUTOSAR CONFIDENTIAL —

serialized data.

tion Management that are not included in the AUTOSAR glossary [\[2\]](#page-6-3).

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_EXP\_ARAComAPI

<span id="page-6-1"></span>**3.1 Input documents**

<span id="page-6-3"></span>[2] Glossary

<span id="page-6-2"></span>[1] Explanation of ara::com API

AUTOSAR\_TR\_Glossary

<span id="page-6-5"></span>[4] Specification of Manifest

<span id="page-6-7"></span>[6] Requirements on E2E AUTOSAR\_RS\_E2E

<span id="page-6-8"></span>[7] E2E Protocol Specification

AUTOSAR\_PRS\_E2EProtocol

<span id="page-6-10"></span>[9] Specification of Platform Types

AUTOSAR\_SWS\_PlatformTypes

http://www.ietf.org/rfc/rfc3629.txt

<span id="page-6-12"></span>[11] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

<span id="page-6-11"></span>[10] UTF-8, a transformation format of ISO 10646

<span id="page-6-13"></span>[12] Data Distribution Service (DDS), Version 1.4

<http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<span id="page-6-17"></span>[16] Interface Definition Language (IDL), Version 4.2

<https://www.omg.org/spec/IDL>

<span id="page-6-16"></span>[15] ISO/IEC C++ 2003 Language DDS PSM, Version 1.0 <https://www.omg.org/spec/DDS-PSM-Cxx/1.0>

<span id="page-6-15"></span>[14] Extensible and Dynamic Topic Types for DDS, Version 1.2

<http://www.omg.org/spec/DDS/1.4>

Version 2.2

7 of 224

<span id="page-6-4"></span>[3] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-6"></span>[5] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<span id="page-6-9"></span>[8] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-14"></span>[13] Real-time Publish-Subscribe Protocol (RTPS) DDS Interoperability Wire Protocol,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-7-2"></span>[17] Methodology for Adaptive Platform

AUTOSAR\_SWS\_General

C++ extensions for concurrency

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-0"></span>**3.2 Related standards and norms**

<span id="page-7-7"></span>[22] Software Component Template

<span id="page-7-1"></span>**3.3 Related specification**

<http://www.iso.org>

<http://www.iso.org>

tems

See chapter [3.1.](#page-6-1)

See chapter [3.1.](#page-6-1)

8 of 224

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-7-3"></span>[18] General Specification of Adaptive Platform

<span id="page-7-4"></span>[19] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-7-5"></span>[20] ISO/IEC TS 19571:2016, Programming Languages – Technical specification for

<span id="page-7-8"></span>[23] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-7-6"></span>[21] N4659: Working Draft, Standard for ProgrammingLanguage C++

AUTOSAR\_TPS\_SoftwareComponentTemplate

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<span id="page-8-0"></span>**4 Constraints and assumptions**

The current version of this document is missing some functionality which is not standardized and specified within the *SWS Communication Management* document but described in *Explanation of ara::com API* [\[1\]](#page-6-2) and implemented in the demonstrator

Currently it is not specified what happens if local buffers are full because the

application accesses data slower than they are received over the network.

The E2E communication protection works only for events which are polled and which are transmitted at least once per fault tolerant time interval. This means, it requires:

In case Update or Send are not invoked periodically, then some communication failure modes are not detected (loss, delay and possibly also repetition). In this case, if E2E is used, then additional measures need to be taken at application level to address those

The following limitations regarding optionality introduced with the Tag-Length-Value

The Specification does not support the existence of optional method arguments.

The definition on sender side of which wire type should be used for Complex

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Periodic invocation of the method Update in a polling mode

• Periodic or mixed-periodic invocation of the method Send

[EndToEndTransformationComSpecProps](#page-173-0) are not supported.

• **Definition of wire types 4 to 7 for Complex Data Types**

serialization principle described in [\[3\]](#page-6-4) and [\[4\]](#page-6-5) apply:

Data Types is implementation defined.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

9 of 224

• **Optional method arguments**

<span id="page-8-1"></span>**4.1 Limitations**

• **Local Buffer Overruns**

non-detected failure modes.

code:

<span id="page-9-0"></span>**5 Dependencies to other functional clusters**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

There are currently no dependencies to other functional clusters.

10 of 224

[\[SWS\\_CM\\_01001\]](#page-100-1) [\[SWS\\_CM\\_01002\]](#page-97-4) [\[SWS\\_CM\\_01004\]](#page-97-5) [\[SWS\\_CM\\_01012\]](#page-100-2) [\[SWS\\_CM\\_01013\]](#page-101-1) [\[SWS\\_CM\\_01017\]](#page-101-2) [\[SWS\\_CM\\_01019\]](#page-102-1) [\[SWS\\_CM\\_01020\]](#page-97-6) [\[SWS\\_CM\\_10370\]](#page-101-3) [\[SWS\\_CM\\_10372\]](#page-100-3) [\[SWS\\_CM\\_10373\]](#page-102-2) [\[SWS\\_CM\\_10374\]](#page-102-3)

[\[SWS\\_CM\\_01005\]](#page-98-0) [\[SWS\\_CM\\_01006\]](#page-98-1) [\[SWS\\_CM\\_01007\]](#page-98-2) [\[SWS\\_CM\\_01008\]](#page-101-4) [\[SWS\\_CM\\_01009\]](#page-98-3) [\[SWS\\_CM\\_01015\]](#page-99-0) [\[SWS\\_CM\\_01018\]](#page-101-5) [\[SWS\\_CM\\_01031\]](#page-99-1) [\[SWS\\_CM\\_10351\]](#page-99-2) [\[SWS\\_CM\\_10375\]](#page-102-4)

[\[SWS\\_CM\\_00400\]](#page-125-0) [\[SWS\\_CM\\_00401\]](#page-125-1) [\[SWS\\_CM\\_00402\]](#page-125-2) [\[SWS\\_CM\\_00403\]](#page-126-0) [\[SWS\\_CM\\_00404\]](#page-127-0) [\[SWS\\_CM\\_00405\]](#page-127-1) [\[SWS\\_CM\\_00406\]](#page-132-0) [\[SWS\\_CM\\_00407\]](#page-132-1) [\[SWS\\_CM\\_00408\]](#page-133-0) [\[SWS\\_CM\\_00409\]](#page-134-0) [\[SWS\\_CM\\_00410\]](#page-135-0) [\[SWS\\_CM\\_00411\]](#page-123-0) [\[SWS\\_CM\\_00413\]](#page-128-0) [\[SWS\\_CM\\_00414\]](#page-128-1) [\[SWS\\_CM\\_00415\]](#page-128-2) [\[SWS\\_CM\\_00416\]](#page-128-3) [\[SWS\\_CM\\_00418\]](#page-129-0) [\[SWS\\_CM\\_00419\]](#page-129-1) [\[SWS\\_CM\\_00420\]](#page-129-2) [\[SWS\\_CM\\_00421\]](#page-123-1) [\[SWS\\_CM\\_00422\]](#page-123-2) [\[SWS\\_CM\\_00423\]](#page-123-3) [\[SWS\\_CM\\_00424\]](#page-135-1) [\[SWS\\_CM\\_00425\]](#page-136-0) [\[SWS\\_CM\\_00426\]](#page-136-1) [\[SWS\\_CM\\_00427\]](#page-132-2) [\[SWS\\_CM\\_00428\]](#page-129-3) [\[SWS\\_CM\\_01032\]](#page-130-0)

[\[SWS\\_CM\\_00002\]](#page-141-1) [\[SWS\\_CM\\_00101\]](#page-142-1) [\[SWS\\_CM\\_00102\]](#page-142-2) [\[SWS\\_CM\\_00103\]](#page-142-3) [\[SWS\\_CM\\_00130\]](#page-143-2) [\[SWS\\_CM\\_00201\]](#page-36-2) [\[SWS\\_CM\\_00203\]](#page-37-0) [\[SWS\\_CM\\_00302\]](#page-105-0) [\[SWS\\_CM\\_11001\]](#page-80-2) [\[SWS\\_CM\\_11002\]](#page-81-0) [\[SWS\\_CM\\_11003\]](#page-81-1) [\[SWS\\_CM\\_11004\]](#page-81-2)

[\[SWS\\_CM\\_00004\]](#page-141-2) [\[SWS\\_CM\\_00122\]](#page-148-1) [\[SWS\\_CM\\_00123\]](#page-148-2) [\[SWS\\_CM\\_00124\]](#page-149-1) [\[SWS\\_CM\\_00125\]](#page-149-2) [\[SWS\\_CM\\_00131\]](#page-149-3) [\[SWS\\_CM\\_00202\]](#page-36-3) [\[SWS\\_CM\\_00209\]](#page-36-4) [\[SWS\\_CM\\_00303\]](#page-105-1) [\[SWS\\_CM\\_00304\]](#page-107-0) [\[SWS\\_CM\\_00305\]](#page-107-1) [\[SWS\\_CM\\_00312\]](#page-106-0) [\[SWS\\_CM\\_00383\]](#page-107-2) [\[SWS\\_CM\\_10352\]](#page-137-1) [\[SWS\\_CM\\_10353\]](#page-137-2) [\[SWS\\_CM\\_10382\]](#page-149-4) [\[SWS\\_CM\\_11006\]](#page-82-0) [\[SWS\\_CM\\_11007\]](#page-82-1) [\[SWS\\_CM\\_11008\]](#page-83-0) [\[SWS\\_CM\\_11009\]](#page-83-1) [\[SWS\\_CM\\_11010\]](#page-84-0) [\[SWS\\_CM\\_11011\]](#page-84-1) [\[SWS\\_CM\\_11012\]](#page-84-2) [\[SWS\\_CM\\_11041\]](#page-90-1)

[\[SWS\\_CM\\_10376\]](#page-136-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following tables reference the requirements specified in the Requirements on Com-

Please note that if a requirement contained in [\[5\]](#page-6-6) is not mentioned in the below table, it

munication Management document [\[5\]](#page-6-6) and links to the fulfilment of these.

**Requirement Description Satisfied by**

Management shall provide a standardized header file structure for each service.

define the namespace for the

Management shall define how language specific data types are derived from modeled data

shall provide an interface to offer

shall provide an interface to find

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-10-0"></span>**6 Requirements Tracing**

means that is not fulfilled by this document.

<span id="page-10-4"></span>**[RS\_CM\_00002]** The service header files shall

types.

<span id="page-10-1"></span>**[RS\_CM\_00101]** Communication Management

<span id="page-10-2"></span>**[RS\_CM\_00102]** Communication Management

11 of 224

services

services

<span id="page-10-3"></span>**[RS\_CM\_00001]** The Communication

<span id="page-10-5"></span>**[RS\_CM\_00003]** The Communication

[\[SWS\\_CM\\_11020\]](#page-87-0)

[\[SWS\\_CM\\_11021\]](#page-87-1)

[\[SWS\\_CM\\_11005\]](#page-82-2)

[\[SWS\\_CM\\_11028\]](#page-90-2)

[\[SWS\\_CM\\_90414\]](#page-33-3)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_00005\]](#page-141-3) [\[SWS\\_CM\\_00141\]](#page-150-2) [\[SWS\\_CM\\_00205\]](#page-39-0) [\[SWS\\_CM\\_00310\]](#page-109-0) [\[SWS\\_CM\\_00311\]](#page-110-0) [\[SWS\\_CM\\_00313\]](#page-110-1) [\[SWS\\_CM\\_00314\]](#page-110-2) [\[SWS\\_CM\\_00315\]](#page-111-2) [\[SWS\\_CM\\_10377\]](#page-39-1) [\[SWS\\_CM\\_10381\]](#page-39-2) [\[SWS\\_CM\\_11018\]](#page-86-0) [\[SWS\\_CM\\_11019\]](#page-86-1)

[\[SWS\\_CM\\_00151\]](#page-150-3) [\[SWS\\_CM\\_00207\]](#page-42-0) [\[SWS\\_CM\\_00310\]](#page-109-0) [\[SWS\\_CM\\_00311\]](#page-110-0) [\[SWS\\_CM\\_00313\]](#page-110-1) [\[SWS\\_CM\\_00314\]](#page-110-2) [\[SWS\\_CM\\_00315\]](#page-111-2) [\[SWS\\_CM\\_10378\]](#page-42-1)

[\[SWS\\_CM\\_00111\]](#page-143-3) [\[SWS\\_CM\\_00204\]](#page-38-0)

[\[SWS\\_CM\\_00310\]](#page-109-0) [\[SWS\\_CM\\_00311\]](#page-110-0) [\[SWS\\_CM\\_00313\]](#page-110-1) [\[SWS\\_CM\\_00314\]](#page-110-2) [\[SWS\\_CM\\_00315\]](#page-111-2) [\[SWS\\_CM\\_00316\]](#page-110-3) [\[SWS\\_CM\\_11022\]](#page-87-2) [\[SWS\\_CM\\_11027\]](#page-89-0)

[\[SWS\\_CM\\_00313\]](#page-110-1) [\[SWS\\_CM\\_00314\]](#page-110-2) [\[SWS\\_CM\\_00315\]](#page-111-2) [\[SWS\\_CM\\_10382\]](#page-149-4)

[\[SWS\\_CM\\_00102\]](#page-142-2) [\[SWS\\_CM\\_00202\]](#page-36-3) [\[SWS\\_CM\\_00203\]](#page-37-0) [\[SWS\\_CM\\_00205\]](#page-39-0) [\[SWS\\_CM\\_01010\]](#page-104-2) [\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10293\]](#page-46-1) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10325\]](#page-57-0) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10377\]](#page-39-1) [\[SWS\\_CM\\_10381\]](#page-39-2) [\[SWS\\_CM\\_11001\]](#page-80-2) [\[SWS\\_CM\\_11002\]](#page-81-0) [\[SWS\\_CM\\_11003\]](#page-81-1) [\[SWS\\_CM\\_11004\]](#page-81-2) [\[SWS\\_CM\\_11006\]](#page-82-0) [\[SWS\\_CM\\_11007\]](#page-82-1) [\[SWS\\_CM\\_11008\]](#page-83-0) [\[SWS\\_CM\\_11009\]](#page-83-1) [\[SWS\\_CM\\_11010\]](#page-84-0) [\[SWS\\_CM\\_11011\]](#page-84-1) [\[SWS\\_CM\\_11012\]](#page-84-2) [\[SWS\\_CM\\_11013\]](#page-85-1) [\[SWS\\_CM\\_11014\]](#page-85-2) [\[SWS\\_CM\\_11041\]](#page-90-1) [\[SWS\\_CM\\_90403\]](#page-30-0) [\[SWS\\_CM\\_90409\]](#page-33-2)

**Requirement Description Satisfied by**

shall provide an interface to subscribe to a specific event provided by an instance of a

shall provide an interface to stop the subscription to an event of a

shall provide an interface to stop

shall provide a means to monitor the state of the subscription to

shall provide a means to automatically update a proxy instance in case of restart of the

Management shall transform Fully Qualified Service IDs to communication protocol specific

<span id="page-11-2"></span>**[RS\_CM\_00103]** Communication Management

<span id="page-11-3"></span>**[RS\_CM\_00104]** Communication Management

<span id="page-11-1"></span>**[RS\_CM\_00105]** Communication Management

<span id="page-11-4"></span>**[RS\_CM\_00106]** Communication Management

an event

<span id="page-11-5"></span>**[RS\_CM\_00107]** Communication Management

<span id="page-11-0"></span>**[RS\_CM\_00200]** The Communication

12 of 224

certain service

service instance

offering services

offered service

Service IDs

[\[SWS\\_CM\\_90438\]](#page-144-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_00003\]](#page-141-4) [\[SWS\\_CM\\_00162\]](#page-143-4) [\[SWS\\_CM\\_00252\]](#page-65-0) [\[SWS\\_CM\\_00253\]](#page-66-0) [\[SWS\\_CM\\_00254\]](#page-66-1) [\[SWS\\_CM\\_00255\]](#page-66-2) [\[SWS\\_CM\\_00256\]](#page-67-0) [\[SWS\\_CM\\_00257\]](#page-74-0) [\[SWS\\_CM\\_00258\]](#page-74-1) [\[SWS\\_CM\\_00259\]](#page-75-0) [\[SWS\\_CM\\_00260\]](#page-76-0) [\[SWS\\_CM\\_00262\]](#page-78-0) [\[SWS\\_CM\\_00263\]](#page-78-1) [\[SWS\\_CM\\_00264\]](#page-78-2) [\[SWS\\_CM\\_00265\]](#page-79-0) [\[SWS\\_CM\\_00308\]](#page-109-1) [\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10036\]](#page-64-0) [\[SWS\\_CM\\_10037\]](#page-63-2) [\[SWS\\_CM\\_10040\]](#page-90-3) [\[SWS\\_CM\\_10042\]](#page-65-1) [\[SWS\\_CM\\_10053\]](#page-69-0) [\[SWS\\_CM\\_10054\]](#page-69-1) [\[SWS\\_CM\\_10055\]](#page-70-0) [\[SWS\\_CM\\_10056\]](#page-70-1) [\[SWS\\_CM\\_10057\]](#page-70-2) [\[SWS\\_CM\\_10058\]](#page-70-3) [\[SWS\\_CM\\_10059\]](#page-70-4) [\[SWS\\_CM\\_10060\]](#page-70-5) [\[SWS\\_CM\\_10070\]](#page-77-0) [\[SWS\\_CM\\_10072\]](#page-77-1) [\[SWS\\_CM\\_10076\]](#page-76-1) [\[SWS\\_CM\\_10218\]](#page-67-1) [\[SWS\\_CM\\_10219\]](#page-67-2) [\[SWS\\_CM\\_10222\]](#page-76-2) [\[SWS\\_CM\\_10234\]](#page-76-3) [\[SWS\\_CM\\_10235\]](#page-76-4) [\[SWS\\_CM\\_10242\]](#page-70-6) [\[SWS\\_CM\\_10243\]](#page-71-0) [\[SWS\\_CM\\_10244\]](#page-71-1) [\[SWS\\_CM\\_10245\]](#page-73-0) [\[SWS\\_CM\\_10247\]](#page-73-1) [\[SWS\\_CM\\_10248\]](#page-70-7) [\[SWS\\_CM\\_10252\]](#page-65-2) [\[SWS\\_CM\\_10253\]](#page-66-3) [\[SWS\\_CM\\_10256\]](#page-74-2) [\[SWS\\_CM\\_10257\]](#page-75-1) [\[SWS\\_CM\\_10258\]](#page-75-2) [\[SWS\\_CM\\_10259\]](#page-63-3) [\[SWS\\_CM\\_10260\]](#page-63-4) [\[SWS\\_CM\\_10261\]](#page-77-2) [\[SWS\\_CM\\_10262\]](#page-78-3) [\[SWS\\_CM\\_10263\]](#page-63-5) [\[SWS\\_CM\\_10264\]](#page-79-1) [\[SWS\\_CM\\_10265\]](#page-79-2) [\[SWS\\_CM\\_10266\]](#page-80-3) [\[SWS\\_CM\\_10267\]](#page-79-3) [\[SWS\\_CM\\_10268\]](#page-65-3) [\[SWS\\_CM\\_10269\]](#page-66-4) [\[SWS\\_CM\\_10270\]](#page-66-5) [\[SWS\\_CM\\_10271\]](#page-71-2) [\[SWS\\_CM\\_10272\]](#page-72-0) [\[SWS\\_CM\\_10273\]](#page-72-1) [\[SWS\\_CM\\_10274\]](#page-72-2) [\[SWS\\_CM\\_10275\]](#page-72-3) [\[SWS\\_CM\\_10276\]](#page-72-4) [\[SWS\\_CM\\_10277\]](#page-72-5) [\[SWS\\_CM\\_10278\]](#page-73-2) [\[SWS\\_CM\\_10279\]](#page-74-3) [\[SWS\\_CM\\_10280\]](#page-75-3) [\[SWS\\_CM\\_10281\]](#page-75-4) [\[SWS\\_CM\\_10282\]](#page-78-4) [\[SWS\\_CM\\_10283\]](#page-78-5) [\[SWS\\_CM\\_10284\]](#page-79-4) [\[SWS\\_CM\\_10285\]](#page-69-2) [\[SWS\\_CM\\_10286\]](#page-69-3) [\[SWS\\_CM\\_10287\]](#page-44-1) [\[SWS\\_CM\\_10288\]](#page-44-2) [\[SWS\\_CM\\_10289\]](#page-44-3) [\[SWS\\_CM\\_10290\]](#page-45-1) [\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10293\]](#page-46-1) [\[SWS\\_CM\\_10294\]](#page-47-1) [\[SWS\\_CM\\_10319\]](#page-55-1) [\[SWS\\_CM\\_10320\]](#page-55-2) [\[SWS\\_CM\\_10321\]](#page-55-3) [\[SWS\\_CM\\_10322\]](#page-55-4) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10325\]](#page-57-0) [\[SWS\\_CM\\_10326\]](#page-57-1) [\[SWS\\_CM\\_10361\]](#page-65-4) [\[SWS\\_CM\\_11015\]](#page-85-3) [\[SWS\\_CM\\_11016\]](#page-85-4) [\[SWS\\_CM\\_11017\]](#page-86-2) [\[SWS\\_CM\\_11042\]](#page-91-0) [\[SWS\\_CM\\_11043\]](#page-91-1) [\[SWS\\_CM\\_11044\]](#page-91-2) [\[SWS\\_CM\\_11045\]](#page-91-3) [\[SWS\\_CM\\_11046\]](#page-91-4) [\[SWS\\_CM\\_11047\]](#page-91-5) [\[SWS\\_CM\\_11048\]](#page-92-2) [\[SWS\\_CM\\_11262\]](#page-63-6) [\[SWS\\_CM\\_11263\]](#page-63-7) [\[SWS\\_CM\\_90437\]](#page-144-1)

**Requirement Description Satisfied by**

shall provide an API to send events to other applications

<span id="page-12-0"></span>**[RS\_CM\_00201]** Communication Management

13 of 224

[\[SWS\\_CM\\_00172\]](#page-150-4) [\[SWS\\_CM\\_00173\]](#page-151-0) [\[SWS\\_CM\\_00174\]](#page-151-1) [\[SWS\\_CM\\_00252\]](#page-65-0) [\[SWS\\_CM\\_00253\]](#page-66-0) [\[SWS\\_CM\\_00254\]](#page-66-1) [\[SWS\\_CM\\_00255\]](#page-66-2) [\[SWS\\_CM\\_00256\]](#page-67-0) [\[SWS\\_CM\\_00257\]](#page-74-0) [\[SWS\\_CM\\_00258\]](#page-74-1) [\[SWS\\_CM\\_00259\]](#page-75-0) [\[SWS\\_CM\\_00260\]](#page-76-0) [\[SWS\\_CM\\_00262\]](#page-78-0) [\[SWS\\_CM\\_00263\]](#page-78-1) [\[SWS\\_CM\\_00264\]](#page-78-2) [\[SWS\\_CM\\_00265\]](#page-79-0) [\[SWS\\_CM\\_00266\]](#page-151-2) [\[SWS\\_CM\\_00300\]](#page-108-1) [\[SWS\\_CM\\_00306\]](#page-108-2) [\[SWS\\_CM\\_00307\]](#page-108-3) [\[SWS\\_CM\\_10016\]](#page-64-1) [\[SWS\\_CM\\_10017\]](#page-64-2) [\[SWS\\_CM\\_10036\]](#page-64-0) [\[SWS\\_CM\\_10037\]](#page-63-2) [\[SWS\\_CM\\_10042\]](#page-65-1) [\[SWS\\_CM\\_10053\]](#page-69-0) [\[SWS\\_CM\\_10054\]](#page-69-1) [\[SWS\\_CM\\_10055\]](#page-70-0) [\[SWS\\_CM\\_10056\]](#page-70-1) [\[SWS\\_CM\\_10057\]](#page-70-2) [\[SWS\\_CM\\_10058\]](#page-70-3) [\[SWS\\_CM\\_10059\]](#page-70-4) [\[SWS\\_CM\\_10060\]](#page-70-5) [\[SWS\\_CM\\_10070\]](#page-77-0) [\[SWS\\_CM\\_10072\]](#page-77-1) [\[SWS\\_CM\\_10076\]](#page-76-1) [\[SWS\\_CM\\_10169\]](#page-63-8) [\[SWS\\_CM\\_10218\]](#page-67-1) [\[SWS\\_CM\\_10219\]](#page-67-2) [\[SWS\\_CM\\_10222\]](#page-76-2) [\[SWS\\_CM\\_10234\]](#page-76-3) [\[SWS\\_CM\\_10235\]](#page-76-4) [\[SWS\\_CM\\_10242\]](#page-70-6) [\[SWS\\_CM\\_10243\]](#page-71-0) [\[SWS\\_CM\\_10244\]](#page-71-1) [\[SWS\\_CM\\_10245\]](#page-73-0) [\[SWS\\_CM\\_10247\]](#page-73-1) [\[SWS\\_CM\\_10248\]](#page-70-7) [\[SWS\\_CM\\_10252\]](#page-65-2) [\[SWS\\_CM\\_10253\]](#page-66-3) [\[SWS\\_CM\\_10256\]](#page-74-2) [\[SWS\\_CM\\_10257\]](#page-75-1) [\[SWS\\_CM\\_10258\]](#page-75-2) [\[SWS\\_CM\\_10259\]](#page-63-3) [\[SWS\\_CM\\_10260\]](#page-63-4) [\[SWS\\_CM\\_10261\]](#page-77-2) [\[SWS\\_CM\\_10262\]](#page-78-3) [\[SWS\\_CM\\_10264\]](#page-79-1) [\[SWS\\_CM\\_10265\]](#page-79-2) [\[SWS\\_CM\\_10266\]](#page-80-3) [\[SWS\\_CM\\_10267\]](#page-79-3) [\[SWS\\_CM\\_10268\]](#page-65-3) [\[SWS\\_CM\\_10269\]](#page-66-4) [\[SWS\\_CM\\_10270\]](#page-66-5) [\[SWS\\_CM\\_10271\]](#page-71-2) [\[SWS\\_CM\\_10272\]](#page-72-0) [\[SWS\\_CM\\_10273\]](#page-72-1) [\[SWS\\_CM\\_10274\]](#page-72-2) [\[SWS\\_CM\\_10275\]](#page-72-3) [\[SWS\\_CM\\_10276\]](#page-72-4) [\[SWS\\_CM\\_10277\]](#page-72-5) [\[SWS\\_CM\\_10278\]](#page-73-2) [\[SWS\\_CM\\_10279\]](#page-74-3) [\[SWS\\_CM\\_10280\]](#page-75-3) [\[SWS\\_CM\\_10281\]](#page-75-4) [\[SWS\\_CM\\_10282\]](#page-78-4) [\[SWS\\_CM\\_10283\]](#page-78-5) [\[SWS\\_CM\\_10284\]](#page-79-4) [\[SWS\\_CM\\_10285\]](#page-69-2) [\[SWS\\_CM\\_10286\]](#page-69-3) [\[SWS\\_CM\\_10295\]](#page-47-2) [\[SWS\\_CM\\_10327\]](#page-57-2) [\[SWS\\_CM\\_10361\]](#page-65-4) [\[SWS\\_CM\\_11023\]](#page-88-0) [\[SWS\\_CM\\_11024\]](#page-88-1) [\[SWS\\_CM\\_11042\]](#page-91-0) [\[SWS\\_CM\\_11043\]](#page-91-1) [\[SWS\\_CM\\_11044\]](#page-91-2) [\[SWS\\_CM\\_11045\]](#page-91-3) [\[SWS\\_CM\\_11046\]](#page-91-4) [\[SWS\\_CM\\_11047\]](#page-91-5) [\[SWS\\_CM\\_11048\]](#page-92-2) [\[SWS\\_CM\\_11262\]](#page-63-6) [\[SWS\\_CM\\_11263\]](#page-63-7)

[\[SWS\\_CM\\_00181\]](#page-152-2) [\[SWS\\_CM\\_00182\]](#page-152-3) [\[SWS\\_CM\\_00183\]](#page-152-4) [\[SWS\\_CM\\_00300\]](#page-108-1) [\[SWS\\_CM\\_00306\]](#page-108-2) [\[SWS\\_CM\\_00307\]](#page-108-3) [\[SWS\\_CM\\_00309\]](#page-109-2) [\[SWS\\_CM\\_10296\]](#page-47-3) [\[SWS\\_CM\\_10328\]](#page-57-3) [\[SWS\\_CM\\_10379\]](#page-47-4) [\[SWS\\_CM\\_10380\]](#page-57-4) [\[SWS\\_CM\\_11025\]](#page-88-2)

[\[SWS\\_CM\\_11026\]](#page-89-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall provide an API to the application to poll received

<span id="page-13-1"></span>**[RS\_CM\_00202]** Communication Management

events

<span id="page-13-0"></span>**[RS\_CM\_00203]** Communication Management

14 of 224

shall trigger the application on

— AUTOSAR CONFIDENTIAL —

reception of an event

[\[SWS\\_CM\\_00201\]](#page-36-2) [\[SWS\\_CM\\_00202\]](#page-36-3) [\[SWS\\_CM\\_00203\]](#page-37-0) [\[SWS\\_CM\\_00204\]](#page-38-0) [\[SWS\\_CM\\_00205\]](#page-39-0) [\[SWS\\_CM\\_00206\]](#page-41-0) [\[SWS\\_CM\\_00207\]](#page-42-0) [\[SWS\\_CM\\_00208\]](#page-41-1) [\[SWS\\_CM\\_00209\]](#page-36-4) [\[SWS\\_CM\\_00252\]](#page-65-0) [\[SWS\\_CM\\_00253\]](#page-66-0) [\[SWS\\_CM\\_00254\]](#page-66-1) [\[SWS\\_CM\\_00255\]](#page-66-2) [\[SWS\\_CM\\_00256\]](#page-67-0) [\[SWS\\_CM\\_00257\]](#page-74-0) [\[SWS\\_CM\\_00258\]](#page-74-1) [\[SWS\\_CM\\_00259\]](#page-75-0) [\[SWS\\_CM\\_00262\]](#page-78-0) [\[SWS\\_CM\\_00263\]](#page-78-1) [\[SWS\\_CM\\_00264\]](#page-78-2) [\[SWS\\_CM\\_01044\]](#page-68-0) [\[SWS\\_CM\\_01045\]](#page-68-1) [\[SWS\\_CM\\_01046\]](#page-68-2) [\[SWS\\_CM\\_01047\]](#page-69-4) [\[SWS\\_CM\\_01048\]](#page-69-5) [\[SWS\\_CM\\_01049\]](#page-69-6) [\[SWS\\_CM\\_10000\]](#page-36-5) [\[SWS\\_CM\\_10013\]](#page-36-6) [\[SWS\\_CM\\_10016\]](#page-64-1) [\[SWS\\_CM\\_10017\]](#page-64-2) [\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10036\]](#page-64-0) [\[SWS\\_CM\\_10037\]](#page-63-2) [\[SWS\\_CM\\_10040\]](#page-90-3) [\[SWS\\_CM\\_10042\]](#page-65-1) [\[SWS\\_CM\\_10053\]](#page-69-0) [\[SWS\\_CM\\_10054\]](#page-69-1) [\[SWS\\_CM\\_10055\]](#page-70-0) [\[SWS\\_CM\\_10056\]](#page-70-1) [\[SWS\\_CM\\_10057\]](#page-70-2) [\[SWS\\_CM\\_10058\]](#page-70-3) [\[SWS\\_CM\\_10059\]](#page-70-4) [\[SWS\\_CM\\_10060\]](#page-70-5) [\[SWS\\_CM\\_10070\]](#page-77-0) [\[SWS\\_CM\\_10072\]](#page-77-1) [\[SWS\\_CM\\_10076\]](#page-76-1) [\[SWS\\_CM\\_10169\]](#page-63-8) [\[SWS\\_CM\\_10172\]](#page-36-7) [\[SWS\\_CM\\_10218\]](#page-67-1) [\[SWS\\_CM\\_10219\]](#page-67-2) [\[SWS\\_CM\\_10222\]](#page-76-2) [\[SWS\\_CM\\_10234\]](#page-76-3) [\[SWS\\_CM\\_10235\]](#page-76-4) [\[SWS\\_CM\\_10242\]](#page-70-6) [\[SWS\\_CM\\_10243\]](#page-71-0) [\[SWS\\_CM\\_10244\]](#page-71-1) [\[SWS\\_CM\\_10245\]](#page-73-0) [\[SWS\\_CM\\_10247\]](#page-73-1) [\[SWS\\_CM\\_10248\]](#page-70-7) [\[SWS\\_CM\\_10252\]](#page-65-2) [\[SWS\\_CM\\_10253\]](#page-66-3) [\[SWS\\_CM\\_10256\]](#page-74-2) [\[SWS\\_CM\\_10257\]](#page-75-1) [\[SWS\\_CM\\_10258\]](#page-75-2) [\[SWS\\_CM\\_10259\]](#page-63-3) [\[SWS\\_CM\\_10260\]](#page-63-4) [\[SWS\\_CM\\_10260\]](#page-63-4) [\[SWS\\_CM\\_10261\]](#page-77-2) [\[SWS\\_CM\\_10262\]](#page-78-3) [\[SWS\\_CM\\_10262\]](#page-78-3) [\[SWS\\_CM\\_10264\]](#page-79-1) [\[SWS\\_CM\\_10265\]](#page-79-2) [\[SWS\\_CM\\_10266\]](#page-80-3) [\[SWS\\_CM\\_10267\]](#page-79-3) [\[SWS\\_CM\\_10268\]](#page-65-3) [\[SWS\\_CM\\_10269\]](#page-66-4) [\[SWS\\_CM\\_10270\]](#page-66-5) [\[SWS\\_CM\\_10271\]](#page-71-2) [\[SWS\\_CM\\_10272\]](#page-72-0) [\[SWS\\_CM\\_10273\]](#page-72-1) [\[SWS\\_CM\\_10274\]](#page-72-2) [\[SWS\\_CM\\_10275\]](#page-72-3) [\[SWS\\_CM\\_10276\]](#page-72-4) [\[SWS\\_CM\\_10277\]](#page-72-5) [\[SWS\\_CM\\_10278\]](#page-73-2) [\[SWS\\_CM\\_10279\]](#page-74-3) [\[SWS\\_CM\\_10280\]](#page-75-3) [\[SWS\\_CM\\_10281\]](#page-75-4) [\[SWS\\_CM\\_10282\]](#page-78-4) [\[SWS\\_CM\\_10283\]](#page-78-5) [\[SWS\\_CM\\_10284\]](#page-79-4) [\[SWS\\_CM\\_10285\]](#page-69-2) [\[SWS\\_CM\\_10286\]](#page-69-3) [\[SWS\\_CM\\_10287\]](#page-44-1) [\[SWS\\_CM\\_10288\]](#page-44-2) [\[SWS\\_CM\\_10289\]](#page-44-3)

**Requirement Description Satisfied by**

accordingly.

Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-14-0"></span>**[RS\_CM\_00204]** The Communication

15 of 224

[\[SWS\\_CM\\_10290\]](#page-45-1) [\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10293\]](#page-46-1) [\[SWS\\_CM\\_10294\]](#page-47-1) [\[SWS\\_CM\\_10295\]](#page-47-2) [\[SWS\\_CM\\_10296\]](#page-47-3) [\[SWS\\_CM\\_10297\]](#page-47-5) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10299\]](#page-48-1) [\[SWS\\_CM\\_10300\]](#page-48-2) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10305\]](#page-50-2) [\[SWS\\_CM\\_10306\]](#page-50-3) [\[SWS\\_CM\\_10307\]](#page-50-4) [\[SWS\\_CM\\_10308\]](#page-50-5) [\[SWS\\_CM\\_10309\]](#page-51-1) [\[SWS\\_CM\\_10310\]](#page-51-2) [\[SWS\\_CM\\_10311\]](#page-51-3) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10315\]](#page-53-1) [\[SWS\\_CM\\_10316\]](#page-54-0) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10318\]](#page-55-5) [\[SWS\\_CM\\_10319\]](#page-55-1) [\[SWS\\_CM\\_10320\]](#page-55-2) [\[SWS\\_CM\\_10321\]](#page-55-3) [\[SWS\\_CM\\_10322\]](#page-55-4) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10325\]](#page-57-0) [\[SWS\\_CM\\_10326\]](#page-57-1) [\[SWS\\_CM\\_10327\]](#page-57-2) [\[SWS\\_CM\\_10328\]](#page-57-3) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10332\]](#page-58-2) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10337\]](#page-60-1) [\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3) [\[SWS\\_CM\\_10340\]](#page-60-4) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6) [\[SWS\\_CM\\_10343\]](#page-61-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10347\]](#page-62-2) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5) [\[SWS\\_CM\\_10357\]](#page-53-2) [\[SWS\\_CM\\_10358\]](#page-54-2) [\[SWS\\_CM\\_10359\]](#page-54-3) [\[SWS\\_CM\\_10361\]](#page-65-4) [\[SWS\\_CM\\_10377\]](#page-39-1) [\[SWS\\_CM\\_10378\]](#page-42-1) [\[SWS\\_CM\\_10379\]](#page-47-4) [\[SWS\\_CM\\_10380\]](#page-57-4) [\[SWS\\_CM\\_10381\]](#page-39-2) [\[SWS\\_CM\\_10387\]](#page-43-1) [\[SWS\\_CM\\_10388\]](#page-43-2) [\[SWS\\_CM\\_10389\]](#page-43-3) [\[SWS\\_CM\\_10390\]](#page-43-4) [\[SWS\\_CM\\_11000\]](#page-80-4) [\[SWS\\_CM\\_11001\]](#page-80-2) [\[SWS\\_CM\\_11002\]](#page-81-0) [\[SWS\\_CM\\_11003\]](#page-81-1) [\[SWS\\_CM\\_11004\]](#page-81-2) [\[SWS\\_CM\\_11005\]](#page-82-2) [\[SWS\\_CM\\_11006\]](#page-82-0) [\[SWS\\_CM\\_11007\]](#page-82-1) [\[SWS\\_CM\\_11008\]](#page-83-0) [\[SWS\\_CM\\_11009\]](#page-83-1) [\[SWS\\_CM\\_11010\]](#page-84-0) [\[SWS\\_CM\\_11011\]](#page-84-1) [\[SWS\\_CM\\_11012\]](#page-84-2) [\[SWS\\_CM\\_11013\]](#page-85-1) [\[SWS\\_CM\\_11014\]](#page-85-2) [\[SWS\\_CM\\_11015\]](#page-85-3) [\[SWS\\_CM\\_11016\]](#page-85-4) [\[SWS\\_CM\\_11017\]](#page-86-2) [\[SWS\\_CM\\_11018\]](#page-86-0) [\[SWS\\_CM\\_11019\]](#page-86-1) [\[SWS\\_CM\\_11020\]](#page-87-0) [\[SWS\\_CM\\_11021\]](#page-87-1) [\[SWS\\_CM\\_11022\]](#page-87-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

16 of 224

[\[SWS\\_CM\\_11023\]](#page-88-0) [\[SWS\\_CM\\_11024\]](#page-88-1) [\[SWS\\_CM\\_11025\]](#page-88-2) [\[SWS\\_CM\\_11026\]](#page-89-1) [\[SWS\\_CM\\_11027\]](#page-89-0) [\[SWS\\_CM\\_11028\]](#page-90-2) [\[SWS\\_CM\\_11041\]](#page-90-1) [\[SWS\\_CM\\_11042\]](#page-91-0) [\[SWS\\_CM\\_11043\]](#page-91-1) [\[SWS\\_CM\\_11044\]](#page-91-2) [\[SWS\\_CM\\_11045\]](#page-91-3) [\[SWS\\_CM\\_11046\]](#page-91-4) [\[SWS\\_CM\\_11047\]](#page-91-5) [\[SWS\\_CM\\_11048\]](#page-92-2) [\[SWS\\_CM\\_11262\]](#page-63-6) [\[SWS\\_CM\\_11263\]](#page-63-7)

[\[SWS\\_CM\\_01032\]](#page-130-0) [\[SWS\\_CM\\_01033\]](#page-117-0) [\[SWS\\_CM\\_01034\]](#page-118-0) [\[SWS\\_CM\\_01035\]](#page-118-1) [\[SWS\\_CM\\_01036\]](#page-118-2) [\[SWS\\_CM\\_01037\]](#page-119-0) [\[SWS\\_CM\\_01038\]](#page-119-1) [\[SWS\\_CM\\_01039\]](#page-119-2) [\[SWS\\_CM\\_01040\]](#page-119-3) [\[SWS\\_CM\\_01041\]](#page-119-4) [\[SWS\\_CM\\_01042\]](#page-119-5) [\[SWS\\_CM\\_01043\]](#page-120-0) [\[SWS\\_CM\\_01044\]](#page-68-0) [\[SWS\\_CM\\_01045\]](#page-68-1) [\[SWS\\_CM\\_01046\]](#page-68-2) [\[SWS\\_CM\\_01047\]](#page-69-4) [\[SWS\\_CM\\_01048\]](#page-69-5) [\[SWS\\_CM\\_01049\]](#page-69-6) [\[SWS\\_CM\\_01050\]](#page-120-1) [\[SWS\\_CM\\_01051\]](#page-121-0) [\[SWS\\_CM\\_01052\]](#page-121-1) [\[SWS\\_CM\\_01053\]](#page-121-2) [\[SWS\\_CM\\_01054\]](#page-121-3) [\[SWS\\_CM\\_01055\]](#page-121-4) [\[SWS\\_CM\\_01056\]](#page-121-5) [\[SWS\\_CM\\_01057\]](#page-122-1) [\[SWS\\_CM\\_01058\]](#page-122-2) [\[SWS\\_CM\\_10000\]](#page-36-5)

[\[SWS\\_CM\\_00191\]](#page-144-3) [\[SWS\\_CM\\_00198\]](#page-145-1) [\[SWS\\_CM\\_00199\]](#page-146-1) [\[SWS\\_CM\\_00252\]](#page-65-0) [\[SWS\\_CM\\_00253\]](#page-66-0) [\[SWS\\_CM\\_00254\]](#page-66-1) [\[SWS\\_CM\\_00255\]](#page-66-2) [\[SWS\\_CM\\_00256\]](#page-67-0) [\[SWS\\_CM\\_00257\]](#page-74-0) [\[SWS\\_CM\\_00258\]](#page-74-1) [\[SWS\\_CM\\_00259\]](#page-75-0) [\[SWS\\_CM\\_00260\]](#page-76-0) [\[SWS\\_CM\\_00262\]](#page-78-0) [\[SWS\\_CM\\_00263\]](#page-78-1) [\[SWS\\_CM\\_00264\]](#page-78-2) [\[SWS\\_CM\\_00265\]](#page-79-0) [\[SWS\\_CM\\_00301\]](#page-111-3) [\[SWS\\_CM\\_00400\]](#page-125-0) [\[SWS\\_CM\\_00401\]](#page-125-1) [\[SWS\\_CM\\_00402\]](#page-125-2) [\[SWS\\_CM\\_00403\]](#page-126-0) [\[SWS\\_CM\\_00404\]](#page-127-0) [\[SWS\\_CM\\_00405\]](#page-127-1) [\[SWS\\_CM\\_00406\]](#page-132-0) [\[SWS\\_CM\\_00407\]](#page-132-1) [\[SWS\\_CM\\_00408\]](#page-133-0) [\[SWS\\_CM\\_00409\]](#page-134-0) [\[SWS\\_CM\\_00410\]](#page-135-0) [\[SWS\\_CM\\_00411\]](#page-123-0) [\[SWS\\_CM\\_00412\]](#page-130-1) [\[SWS\\_CM\\_00413\]](#page-128-0) [\[SWS\\_CM\\_00414\]](#page-128-1) [\[SWS\\_CM\\_00415\]](#page-128-2) [\[SWS\\_CM\\_00416\]](#page-128-3) [\[SWS\\_CM\\_00417\]](#page-129-4) [\[SWS\\_CM\\_00418\]](#page-129-0) [\[SWS\\_CM\\_00419\]](#page-129-1) [\[SWS\\_CM\\_00420\]](#page-129-2) [\[SWS\\_CM\\_00421\]](#page-123-1) [\[SWS\\_CM\\_00422\]](#page-123-2) [\[SWS\\_CM\\_00423\]](#page-123-3) [\[SWS\\_CM\\_00424\]](#page-135-1) [\[SWS\\_CM\\_00425\]](#page-136-0) [\[SWS\\_CM\\_00426\]](#page-136-1) [\[SWS\\_CM\\_00427\]](#page-132-2) [\[SWS\\_CM\\_00428\]](#page-129-3) [\[SWS\\_CM\\_00448\]](#page-129-5) [\[SWS\\_CM\\_00449\]](#page-131-0)

**Requirement Description Satisfied by**

Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E

shall provide an interface to provide methods to other

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-16-0"></span>**[RS\_CM\_00205]** The Communication

protocol).

<span id="page-16-1"></span>**[RS\_CM\_00211]** Communication Management

17 of 224

applications

[\[SWS\\_CM\\_10036\]](#page-64-0) [\[SWS\\_CM\\_10037\]](#page-63-2) [\[SWS\\_CM\\_10042\]](#page-65-1) [\[SWS\\_CM\\_10053\]](#page-69-0) [\[SWS\\_CM\\_10054\]](#page-69-1) [\[SWS\\_CM\\_10055\]](#page-70-0) [\[SWS\\_CM\\_10056\]](#page-70-1) [\[SWS\\_CM\\_10057\]](#page-70-2) [\[SWS\\_CM\\_10058\]](#page-70-3) [\[SWS\\_CM\\_10059\]](#page-70-4) [\[SWS\\_CM\\_10060\]](#page-70-5) [\[SWS\\_CM\\_10070\]](#page-77-0) [\[SWS\\_CM\\_10072\]](#page-77-1) [\[SWS\\_CM\\_10076\]](#page-76-1) [\[SWS\\_CM\\_10218\]](#page-67-1) [\[SWS\\_CM\\_10219\]](#page-67-2) [\[SWS\\_CM\\_10222\]](#page-76-2) [\[SWS\\_CM\\_10234\]](#page-76-3) [\[SWS\\_CM\\_10235\]](#page-76-4) [\[SWS\\_CM\\_10242\]](#page-70-6) [\[SWS\\_CM\\_10243\]](#page-71-0) [\[SWS\\_CM\\_10244\]](#page-71-1) [\[SWS\\_CM\\_10245\]](#page-73-0) [\[SWS\\_CM\\_10247\]](#page-73-1) [\[SWS\\_CM\\_10248\]](#page-70-7) [\[SWS\\_CM\\_10252\]](#page-65-2) [\[SWS\\_CM\\_10253\]](#page-66-3) [\[SWS\\_CM\\_10256\]](#page-74-2) [\[SWS\\_CM\\_10257\]](#page-75-1) [\[SWS\\_CM\\_10258\]](#page-75-2) [\[SWS\\_CM\\_10259\]](#page-63-3) [\[SWS\\_CM\\_10260\]](#page-63-4) [\[SWS\\_CM\\_10261\]](#page-77-2) [\[SWS\\_CM\\_10262\]](#page-78-3) [\[SWS\\_CM\\_10263\]](#page-63-5) [\[SWS\\_CM\\_10264\]](#page-79-1) [\[SWS\\_CM\\_10265\]](#page-79-2) [\[SWS\\_CM\\_10266\]](#page-80-3) [\[SWS\\_CM\\_10267\]](#page-79-3) [\[SWS\\_CM\\_10268\]](#page-65-3) [\[SWS\\_CM\\_10269\]](#page-66-4) [\[SWS\\_CM\\_10270\]](#page-66-5) [\[SWS\\_CM\\_10271\]](#page-71-2) [\[SWS\\_CM\\_10272\]](#page-72-0) [\[SWS\\_CM\\_10273\]](#page-72-1) [\[SWS\\_CM\\_10274\]](#page-72-2) [\[SWS\\_CM\\_10275\]](#page-72-3) [\[SWS\\_CM\\_10276\]](#page-72-4) [\[SWS\\_CM\\_10277\]](#page-72-5) [\[SWS\\_CM\\_10278\]](#page-73-2) [\[SWS\\_CM\\_10279\]](#page-74-3) [\[SWS\\_CM\\_10280\]](#page-75-3) [\[SWS\\_CM\\_10281\]](#page-75-4) [\[SWS\\_CM\\_10282\]](#page-78-4) [\[SWS\\_CM\\_10283\]](#page-78-5) [\[SWS\\_CM\\_10284\]](#page-79-4) [\[SWS\\_CM\\_10285\]](#page-69-2) [\[SWS\\_CM\\_10286\]](#page-69-3) [\[SWS\\_CM\\_10354\]](#page-137-3) [\[SWS\\_CM\\_10355\]](#page-138-0) [\[SWS\\_CM\\_10356\]](#page-138-1) [\[SWS\\_CM\\_10361\]](#page-65-4) [\[SWS\\_CM\\_10362\]](#page-146-2) [\[SWS\\_CM\\_10371\]](#page-154-0) [\[SWS\\_CM\\_10376\]](#page-136-2) [\[SWS\\_CM\\_11042\]](#page-91-0) [\[SWS\\_CM\\_11043\]](#page-91-1) [\[SWS\\_CM\\_11044\]](#page-91-2) [\[SWS\\_CM\\_11045\]](#page-91-3) [\[SWS\\_CM\\_11046\]](#page-91-4) [\[SWS\\_CM\\_11047\]](#page-91-5) [\[SWS\\_CM\\_11048\]](#page-92-2) [\[SWS\\_CM\\_11262\]](#page-63-6) [\[SWS\\_CM\\_11263\]](#page-63-7)

[\[SWS\\_CM\\_00006\]](#page-142-4) [\[SWS\\_CM\\_00192\]](#page-153-0) [\[SWS\\_CM\\_00194\]](#page-153-1) [\[SWS\\_CM\\_00195\]](#page-153-2) [\[SWS\\_CM\\_00196\]](#page-152-5) [\[SWS\\_CM\\_10297\]](#page-47-5) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10299\]](#page-48-1) [\[SWS\\_CM\\_10300\]](#page-48-2) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10305\]](#page-50-2) [\[SWS\\_CM\\_10306\]](#page-50-3) [\[SWS\\_CM\\_10307\]](#page-50-4) [\[SWS\\_CM\\_10308\]](#page-50-5) [\[SWS\\_CM\\_10309\]](#page-51-1) [\[SWS\\_CM\\_10310\]](#page-51-2) [\[SWS\\_CM\\_10311\]](#page-51-3) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10315\]](#page-53-1)

**Requirement Description Satisfied by**

<span id="page-17-0"></span>**[RS\_CM\_00212]** Communication Management

18 of 224

synchronously

shall provide an interface to call methods of other applications

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10316\]](#page-54-0) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10318\]](#page-55-5) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10332\]](#page-58-2) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10337\]](#page-60-1) [\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3) [\[SWS\\_CM\\_10340\]](#page-60-4) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6) [\[SWS\\_CM\\_10343\]](#page-61-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10347\]](#page-62-2) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5) [\[SWS\\_CM\\_10359\]](#page-54-3) [\[SWS\\_CM\\_10362\]](#page-146-2) [\[SWS\\_CM\\_10371\]](#page-154-0)

[\[SWS\\_CM\\_00006\]](#page-142-4) [\[SWS\\_CM\\_00193\]](#page-153-3) [\[SWS\\_CM\\_00194\]](#page-153-1) [\[SWS\\_CM\\_00196\]](#page-152-5) [\[SWS\\_CM\\_00197\]](#page-154-1) [\[SWS\\_CM\\_10297\]](#page-47-5) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10299\]](#page-48-1) [\[SWS\\_CM\\_10300\]](#page-48-2) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10305\]](#page-50-2) [\[SWS\\_CM\\_10306\]](#page-50-3) [\[SWS\\_CM\\_10307\]](#page-50-4) [\[SWS\\_CM\\_10308\]](#page-50-5) [\[SWS\\_CM\\_10309\]](#page-51-1) [\[SWS\\_CM\\_10310\]](#page-51-2) [\[SWS\\_CM\\_10311\]](#page-51-3) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10315\]](#page-53-1) [\[SWS\\_CM\\_10316\]](#page-54-0) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10318\]](#page-55-5) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10332\]](#page-58-2) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10337\]](#page-60-1) [\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3) [\[SWS\\_CM\\_10340\]](#page-60-4) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6) [\[SWS\\_CM\\_10343\]](#page-61-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10347\]](#page-62-2) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5) [\[SWS\\_CM\\_10359\]](#page-54-3) [\[SWS\\_CM\\_10362\]](#page-146-2) [\[SWS\\_CM\\_10371\]](#page-154-0)

[\[SWS\\_CM\\_00193\]](#page-153-3) [\[SWS\\_CM\\_00320\]](#page-112-0) [\[SWS\\_CM\\_00321\]](#page-112-1) [\[SWS\\_CM\\_00322\]](#page-113-0) [\[SWS\\_CM\\_00323\]](#page-113-1) [\[SWS\\_CM\\_00324\]](#page-113-2) [\[SWS\\_CM\\_00325\]](#page-113-3) [\[SWS\\_CM\\_00326\]](#page-114-0) [\[SWS\\_CM\\_00327\]](#page-114-1) [\[SWS\\_CM\\_00328\]](#page-114-2) [\[SWS\\_CM\\_00329\]](#page-114-3) [\[SWS\\_CM\\_00330\]](#page-114-4) [\[SWS\\_CM\\_00332\]](#page-115-0) [\[SWS\\_CM\\_00340\]](#page-115-1) [\[SWS\\_CM\\_00341\]](#page-116-0) [\[SWS\\_CM\\_00342\]](#page-116-1) [\[SWS\\_CM\\_00343\]](#page-116-2) [\[SWS\\_CM\\_00344\]](#page-116-3) [\[SWS\\_CM\\_00345\]](#page-116-4) [\[SWS\\_CM\\_00346\]](#page-117-1) [\[SWS\\_CM\\_00347\]](#page-117-2) [\[SWS\\_CM\\_00348\]](#page-117-3) [\[SWS\\_CM\\_10362\]](#page-146-2) [\[SWS\\_CM\\_10371\]](#page-154-0)

**Requirement Description Satisfied by**

shall provide an interface to call service methods asynchronously

<span id="page-18-0"></span>**[RS\_CM\_00213]** Communication Management

<span id="page-18-1"></span>**[RS\_CM\_00214]** Communication Management

method

19 of 224

shall provide an interface to query the result of an

asynchronously called service

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00197\]](#page-154-1) [\[SWS\\_CM\\_00321\]](#page-112-1) [\[SWS\\_CM\\_00331\]](#page-115-2) [\[SWS\\_CM\\_00340\]](#page-115-1) [\[SWS\\_CM\\_00341\]](#page-116-0) [\[SWS\\_CM\\_00342\]](#page-116-1) [\[SWS\\_CM\\_00343\]](#page-116-2) [\[SWS\\_CM\\_00344\]](#page-116-3) [\[SWS\\_CM\\_00345\]](#page-116-4) [\[SWS\\_CM\\_00346\]](#page-117-1) [\[SWS\\_CM\\_00347\]](#page-117-2) [\[SWS\\_CM\\_00348\]](#page-117-3) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10318\]](#page-55-5) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5)

[\[SWS\\_CM\\_00008\]](#page-142-5) [\[SWS\\_CM\\_01031\]](#page-99-1)

[\[SWS\\_CM\\_00113\]](#page-155-3) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10346\]](#page-62-0)

[\[SWS\\_CM\\_00112\]](#page-155-4) [\[SWS\\_CM\\_00114\]](#page-146-3) [\[SWS\\_CM\\_00115\]](#page-147-1) [\[SWS\\_CM\\_00116\]](#page-147-2) [\[SWS\\_CM\\_00117\]](#page-147-3) [\[SWS\\_CM\\_00119\]](#page-147-4) [\[SWS\\_CM\\_00120\]](#page-155-5) [\[SWS\\_CM\\_00128\]](#page-147-5) [\[SWS\\_CM\\_00129\]](#page-147-6) [\[SWS\\_CM\\_00132\]](#page-155-6) [\[SWS\\_CM\\_00133\]](#page-155-7) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10346\]](#page-62-0)

[\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3)

[\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3)

[\[SWS\\_CM\\_90401\]](#page-29-1) [\[SWS\\_CM\\_90402\]](#page-28-1) [\[SWS\\_CM\\_90403\]](#page-30-0) [\[SWS\\_CM\\_90404\]](#page-30-1) [\[SWS\\_CM\\_90405\]](#page-30-2) [\[SWS\\_CM\\_90406\]](#page-31-1) [\[SWS\\_CM\\_90407\]](#page-33-4) [\[SWS\\_CM\\_90408\]](#page-33-5) [\[SWS\\_CM\\_90409\]](#page-33-2) [\[SWS\\_CM\\_90410\]](#page-33-6) [\[SWS\\_CM\\_90411\]](#page-33-7) [\[SWS\\_CM\\_90412\]](#page-33-8) [\[SWS\\_CM\\_90413\]](#page-33-9) [\[SWS\\_CM\\_90414\]](#page-33-3) [\[SWS\\_CM\\_90416\]](#page-33-10) [\[SWS\\_CM\\_90417\]](#page-34-3) [\[SWS\\_CM\\_90418\]](#page-34-4) [\[SWS\\_CM\\_90419\]](#page-34-5) [\[SWS\\_CM\\_90430\]](#page-30-3) [\[SWS\\_CM\\_90431\]](#page-34-6)

[\[SWS\\_CM\\_00007\]](#page-141-5)

[\[SWS\\_CM\\_10340\]](#page-60-4)

[\[SWS\\_CM\\_10340\]](#page-60-4)

[\[SWS\\_CM\\_90433\]](#page-28-2)

[\[SWS\\_CM\\_90433\]](#page-28-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

called service method

shall trigger the application on completion of an asynchronously

shall provide an interface which aggregates methods to receive an event as well as explicitly getting and setting the field value

shall provide a method to remotely set the field value

shall provide a method to remotely get the field value

shall provide an interface which aggregates methods to send an event and to register a get and set function for the field value

shall trigger the set method of the application which provides

shall trigger the get method of the application which provides

Management shall transform Fully Qualified Service IDs, its instance and Event ID to E2E

shall protect the transmission of data using E2E protocol, hidden

— AUTOSAR CONFIDENTIAL —

behind the event API.

<span id="page-19-2"></span>**[RS\_CM\_00215]** Communication Management

<span id="page-19-7"></span>**[RS\_CM\_00216]** Communication Management

<span id="page-19-3"></span>**[RS\_CM\_00217]** Communication Management

<span id="page-19-4"></span>**[RS\_CM\_00218]** Communication Management

<span id="page-19-8"></span>**[RS\_CM\_00219]** Communication Management

<span id="page-19-5"></span>**[RS\_CM\_00220]** Communication Management

the field

the field

Data ID.

<span id="page-19-1"></span>**[RS\_CM\_00223]** Communication Management

20 of 224

<span id="page-19-0"></span>**[RS\_CM\_00222]** The Communication

<span id="page-19-6"></span>**[RS\_CM\_00221]** Communication Management

[\[SWS\\_CM\\_90436\]](#page-154-3)

[\[SWS\\_CM\\_10386\]](#page-35-1)

[\[SWS\\_CM\\_90433\]](#page-28-2)

[\[SWS\\_CM\\_90003\]](#page-93-2)

[\[SWS\\_CM\\_90003\]](#page-93-2)

[\[SWS\\_CM\\_90003\]](#page-93-2)

[\[SWS\\_CM\\_90102\]](#page-94-1)

[\[SWS\\_CM\\_90004\]](#page-92-5)

[\[SWS\\_CM\\_00206\]](#page-41-0)

[\[SWS\\_CM\\_00208\]](#page-41-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_90434\]](#page-145-2) [\[SWS\\_CM\\_90435\]](#page-154-2)

[\[SWS\\_CM\\_10384\]](#page-34-7) [\[SWS\\_CM\\_10385\]](#page-35-0)

[\[SWS\\_CM\\_90411\]](#page-33-7) [\[SWS\\_CM\\_90413\]](#page-33-9) [\[SWS\\_CM\\_90416\]](#page-33-10) [\[SWS\\_CM\\_90417\]](#page-34-3) [\[SWS\\_CM\\_90418\]](#page-34-4) [\[SWS\\_CM\\_90419\]](#page-34-5) [\[SWS\\_CM\\_90420\]](#page-108-4) [\[SWS\\_CM\\_90421\]](#page-139-1) [\[SWS\\_CM\\_90422\]](#page-139-2) [\[SWS\\_CM\\_90423\]](#page-140-0) [\[SWS\\_CM\\_90424\]](#page-151-3) [\[SWS\\_CM\\_90431\]](#page-34-6)

[\[SWS\\_CM\\_90401\]](#page-29-1) [\[SWS\\_CM\\_90402\]](#page-28-1) [\[SWS\\_CM\\_90403\]](#page-30-0) [\[SWS\\_CM\\_90404\]](#page-30-1) [\[SWS\\_CM\\_90405\]](#page-30-2) [\[SWS\\_CM\\_90406\]](#page-31-1) [\[SWS\\_CM\\_90407\]](#page-33-4) [\[SWS\\_CM\\_90408\]](#page-33-5) [\[SWS\\_CM\\_90409\]](#page-33-2) [\[SWS\\_CM\\_90410\]](#page-33-6) [\[SWS\\_CM\\_90411\]](#page-33-7) [\[SWS\\_CM\\_90412\]](#page-33-8) [\[SWS\\_CM\\_90413\]](#page-33-9) [\[SWS\\_CM\\_90414\]](#page-33-3) [\[SWS\\_CM\\_90415\]](#page-33-11) [\[SWS\\_CM\\_90416\]](#page-33-10) [\[SWS\\_CM\\_90417\]](#page-34-3) [\[SWS\\_CM\\_90430\]](#page-30-3)

[\[SWS\\_CM\\_90101\]](#page-94-0) [\[SWS\\_CM\\_90102\]](#page-94-1) [\[SWS\\_CM\\_90103\]](#page-94-2) [\[SWS\\_CM\\_90104\]](#page-95-0) [\[SWS\\_CM\\_90105\]](#page-95-1) [\[SWS\\_CM\\_90106\]](#page-95-2) [\[SWS\\_CM\\_90107\]](#page-95-3) [\[SWS\\_CM\\_90108\]](#page-96-0) [\[SWS\\_CM\\_90109\]](#page-96-1) [\[SWS\\_CM\\_90110\]](#page-96-2)

[\[SWS\\_CM\\_00202\]](#page-36-3) [\[SWS\\_CM\\_00203\]](#page-37-0) [\[SWS\\_CM\\_00204\]](#page-38-0) [\[SWS\\_CM\\_00205\]](#page-39-0) [\[SWS\\_CM\\_00206\]](#page-41-0) [\[SWS\\_CM\\_00207\]](#page-42-0) [\[SWS\\_CM\\_00208\]](#page-41-1) [\[SWS\\_CM\\_10377\]](#page-39-1) [\[SWS\\_CM\\_10378\]](#page-42-1) [\[SWS\\_CM\\_10381\]](#page-39-2)

**Requirement Description Satisfied by**

shall provide an interface to call fire&forget service methods

Management shall support a change of the configured protocol binding without

requiring a re-compilation of the

information for the detected communication failure

protected periodic/mixed periodic communication

<span id="page-20-7"></span><span id="page-20-6"></span>**[RS\_SEC\_03003]** No description [\[SWS\\_CM\\_90004\]](#page-92-5) **[RS\_SEC\_03005]** No description [\[SWS\\_CM\\_90004\]](#page-92-5)

performed through secure

communication to secure channels shall be defined

Foundation and Services

Protocol shall support to subscribe to events

Protocol shall support to deny

— AUTOSAR CONFIDENTIAL —

Protocol shall define the format of the Service Discovery

<span id="page-20-9"></span>**[RS\_SEC\_03002]** No description [\[SWS\\_CM\\_90001\]](#page-92-3) [\[SWS\\_CM\\_90002\]](#page-92-4)

<span id="page-20-10"></span>**[RS\_SEC\_03008]** No description [\[SWS\\_CM\\_90001\]](#page-92-3) [\[SWS\\_CM\\_90002\]](#page-92-4)

<span id="page-20-11"></span>**[RS\_SEC\_03010]** No description [\[SWS\\_CM\\_90001\]](#page-92-3) [\[SWS\\_CM\\_90002\]](#page-92-4)

adaptive application

<span id="page-20-14"></span>**[RS\_CM\_00225]** Communication Management

<span id="page-20-1"></span>**[RS\_E2E\_08534]** E2E Protocol shall provide error

<span id="page-20-0"></span>**[RS\_E2E\_08540]** E2E protocol shall support

<span id="page-20-12"></span>**[RS\_SEC\_04001]** Secure communication shall be

channels

<span id="page-20-8"></span>**[RS\_SEC\_05019]** Access to Adaptive AUTOSAR

message

<span id="page-20-3"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery

<span id="page-20-4"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery

<span id="page-20-5"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery

21 of 224

subscriptions

<span id="page-20-13"></span>**[RS\_SEC\_04003]** The assignment of

<span id="page-20-2"></span>**[RS\_CM\_00315]** The Communication

[\[SWS\\_CM\\_00201\]](#page-36-2) [\[SWS\\_CM\\_00209\]](#page-36-4)

[\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10287\]](#page-44-1) [\[SWS\\_CM\\_10288\]](#page-44-2) [\[SWS\\_CM\\_10289\]](#page-44-3) [\[SWS\\_CM\\_10290\]](#page-45-1) [\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10293\]](#page-46-1) [\[SWS\\_CM\\_10294\]](#page-47-1) [\[SWS\\_CM\\_10295\]](#page-47-2) [\[SWS\\_CM\\_10296\]](#page-47-3) [\[SWS\\_CM\\_10319\]](#page-55-1) [\[SWS\\_CM\\_10320\]](#page-55-2) [\[SWS\\_CM\\_10321\]](#page-55-3) [\[SWS\\_CM\\_10322\]](#page-55-4) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10325\]](#page-57-0) [\[SWS\\_CM\\_10326\]](#page-57-1) [\[SWS\\_CM\\_10327\]](#page-57-2) [\[SWS\\_CM\\_10328\]](#page-57-3) [\[SWS\\_CM\\_10379\]](#page-47-4)

[\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10287\]](#page-44-1)

[\[SWS\\_CM\\_10297\]](#page-47-5) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10300\]](#page-48-2) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10305\]](#page-50-2) [\[SWS\\_CM\\_10306\]](#page-50-3) [\[SWS\\_CM\\_10307\]](#page-50-4)

[\[SWS\\_CM\\_10297\]](#page-47-5) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10300\]](#page-48-2) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10305\]](#page-50-2) [\[SWS\\_CM\\_10306\]](#page-50-3) [\[SWS\\_CM\\_10307\]](#page-50-4) [\[SWS\\_CM\\_10308\]](#page-50-5) [\[SWS\\_CM\\_10309\]](#page-51-1) [\[SWS\\_CM\\_10310\]](#page-51-2) [\[SWS\\_CM\\_10311\]](#page-51-3) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10316\]](#page-54-0) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10318\]](#page-55-5) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10332\]](#page-58-2) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10337\]](#page-60-1) [\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3) [\[SWS\\_CM\\_10340\]](#page-60-4) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6) [\[SWS\\_CM\\_10343\]](#page-61-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5) [\[SWS\\_CM\\_10359\]](#page-54-3)

[\[SWS\\_CM\\_10380\]](#page-57-4)

[\[SWS\\_CM\\_10319\]](#page-55-1)

[\[SWS\\_CM\\_10314\]](#page-53-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall support configurable

support of multiple versions of a

<span id="page-21-0"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery

timings

<span id="page-21-3"></span>**[RS\_SOMEIP\_00003]** SOME/IP protocol shall provide

<span id="page-21-1"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support

<span id="page-21-2"></span>**[RS\_SOMEIP\_00005]** SOME/IP protocol shall support

<span id="page-21-4"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-21-5"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

22 of 224

communication

uni-directional RPC communication

bi-directional RPC communication

— AUTOSAR CONFIDENTIAL —

service interface

event communication

different strategies for event

[\[SWS\\_CM\\_10359\]](#page-54-3)

[\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10317\]](#page-54-1) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10357\]](#page-53-2) [\[SWS\\_CM\\_10358\]](#page-54-2)

[\[SWS\\_CM\\_10319\]](#page-55-1) [\[SWS\\_CM\\_10320\]](#page-55-2) [\[SWS\\_CM\\_10321\]](#page-55-3) [\[SWS\\_CM\\_10322\]](#page-55-4) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10325\]](#page-57-0) [\[SWS\\_CM\\_10326\]](#page-57-1) [\[SWS\\_CM\\_10327\]](#page-57-2) [\[SWS\\_CM\\_10328\]](#page-57-3) [\[SWS\\_CM\\_10329\]](#page-57-6) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10332\]](#page-58-2) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10337\]](#page-60-1) [\[SWS\\_CM\\_10338\]](#page-60-2) [\[SWS\\_CM\\_10339\]](#page-60-3) [\[SWS\\_CM\\_10340\]](#page-60-4) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6) [\[SWS\\_CM\\_10343\]](#page-61-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10349\]](#page-62-4) [\[SWS\\_CM\\_10350\]](#page-62-5) [\[SWS\\_CM\\_10380\]](#page-57-4)

[\[SWS\\_CM\\_10288\]](#page-44-2) [\[SWS\\_CM\\_10298\]](#page-47-6) [\[SWS\\_CM\\_10299\]](#page-48-1) [\[SWS\\_CM\\_10309\]](#page-51-1) [\[SWS\\_CM\\_10310\]](#page-51-2) [\[SWS\\_CM\\_10320\]](#page-55-2) [\[SWS\\_CM\\_10330\]](#page-57-5) [\[SWS\\_CM\\_10331\]](#page-58-1) [\[SWS\\_CM\\_10341\]](#page-60-5) [\[SWS\\_CM\\_10342\]](#page-60-6)

[\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10287\]](#page-44-1) [\[SWS\\_CM\\_10319\]](#page-55-1)

[\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10302\]](#page-49-0) [\[SWS\\_CM\\_10303\]](#page-50-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10314\]](#page-53-0) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10334\]](#page-59-0) [\[SWS\\_CM\\_10335\]](#page-59-1) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1) [\[SWS\\_CM\\_10346\]](#page-62-0)

[\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10292\]](#page-46-0) [\[SWS\\_CM\\_10293\]](#page-46-1) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-56-1) [\[SWS\\_CM\\_10325\]](#page-57-0)

[\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10319\]](#page-55-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

error handling of RPC communication

field communication

<span id="page-22-4"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support

<span id="page-22-9"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support

<span id="page-22-1"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

<span id="page-22-6"></span>**[RS\_SOMEIP\_00012]** SOME/IP protocol shall support

<span id="page-22-5"></span>**[RS\_SOMEIP\_00014]** SOME/IP protocol shall support

<span id="page-22-0"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-22-10"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

<span id="page-22-3"></span>**[RS\_SOMEIP\_00019]** SOME/IP protocol shall identify

<span id="page-22-7"></span>**[RS\_SOMEIP\_00021]** SOME/IP protocol shall identify

<span id="page-22-2"></span>**[RS\_SOMEIP\_00022]** SOME/IP protocol shall identify

identifiers

<span id="page-22-8"></span>**[RS\_SOMEIP\_00025]** SOME/IP protocol shall support

23 of 224

unique identifiers

receiver side

eventgroups

grouping events into

session handling

underneath

different transport protocols

handling of protocol errors on

grouping fields in eventgroups

services using unique identifiers

RPC methods of services using

events of services using unique

the identification of callers of an RPC using unique identifiers

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_10013\]](#page-36-6) [\[SWS\\_CM\\_10172\]](#page-36-7)

[\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10294\]](#page-47-1) [\[SWS\\_CM\\_10304\]](#page-50-1) [\[SWS\\_CM\\_10316\]](#page-54-0) [\[SWS\\_CM\\_10326\]](#page-57-1) [\[SWS\\_CM\\_10336\]](#page-60-0) [\[SWS\\_CM\\_10348\]](#page-62-3) [\[SWS\\_CM\\_10359\]](#page-54-3)

[\[SWS\\_CM\\_10291\]](#page-45-0) [\[SWS\\_CM\\_10301\]](#page-48-0) [\[SWS\\_CM\\_10312\]](#page-51-0) [\[SWS\\_CM\\_10313\]](#page-52-0) [\[SWS\\_CM\\_10323\]](#page-56-0) [\[SWS\\_CM\\_10333\]](#page-58-0) [\[SWS\\_CM\\_10344\]](#page-61-1) [\[SWS\\_CM\\_10345\]](#page-62-1)

[\[SWS\\_CM\\_10289\]](#page-44-3) [\[SWS\\_CM\\_10290\]](#page-45-1) [\[SWS\\_CM\\_10321\]](#page-55-3) [\[SWS\\_CM\\_10322\]](#page-55-4)

[\[SWS\\_CM\\_01032\]](#page-130-0) [\[SWS\\_CM\\_01033\]](#page-117-0) [\[SWS\\_CM\\_01034\]](#page-118-0) [\[SWS\\_CM\\_01035\]](#page-118-1) [\[SWS\\_CM\\_01036\]](#page-118-2) [\[SWS\\_CM\\_01037\]](#page-119-0) [\[SWS\\_CM\\_01038\]](#page-119-1) [\[SWS\\_CM\\_01039\]](#page-119-2) [\[SWS\\_CM\\_01040\]](#page-119-3) [\[SWS\\_CM\\_01041\]](#page-119-4) [\[SWS\\_CM\\_01042\]](#page-119-5) [\[SWS\\_CM\\_01043\]](#page-120-0) [\[SWS\\_CM\\_01044\]](#page-68-0) [\[SWS\\_CM\\_01045\]](#page-68-1) [\[SWS\\_CM\\_01046\]](#page-68-2) [\[SWS\\_CM\\_01047\]](#page-69-4) [\[SWS\\_CM\\_01048\]](#page-69-5) [\[SWS\\_CM\\_01049\]](#page-69-6) [\[SWS\\_CM\\_01050\]](#page-120-1) [\[SWS\\_CM\\_01051\]](#page-121-0) [\[SWS\\_CM\\_01052\]](#page-121-1) [\[SWS\\_CM\\_01053\]](#page-121-2) [\[SWS\\_CM\\_01054\]](#page-121-3) [\[SWS\\_CM\\_01055\]](#page-121-4) [\[SWS\\_CM\\_01056\]](#page-121-5) [\[SWS\\_CM\\_01057\]](#page-122-1)

[\[SWS\\_CM\\_01058\]](#page-122-2)

[\[SWS\\_CM\\_00450\]](#page-133-1)

[\[SWS\\_CM\\_00451\]](#page-133-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

the endianness of header and

the serialization algorithm for

support of multiple versions of

unicast and multicast based event communication

serialization of extensible data

[ImplementationDataType](#page-179-0) of

— AUTOSAR CONFIDENTIAL —

<span id="page-23-0"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define

payload

<span id="page-23-3"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify

<span id="page-23-2"></span>**[RS\_SOMEIP\_00041]** SOME/IP protocol shall provide

<span id="page-23-1"></span>**[RS\_SOMEIP\_00042]** SOME/IP protocol shall support

<span id="page-23-4"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

structs

<span id="page-23-5"></span>**[TPS\_MANI\_01101]** Size-constrained allocation of memory

24 of 224

<span id="page-23-6"></span>**[TPS\_MANI\_01102]** Specification of a namespace for an

[category](#page-178-0) VECTOR

the protocol

data

<span id="page-24-0"></span>**7 Functional specification**

cation paths between applications, both local and remote.

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Communication Management (CM) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. It is responsible for the construction and supervision of communi-

The CM provides the infrastructure that enables communication between Adaptive AUTOSAR Applications within one machine and with software entities on other machines, e.g. other Adaptive AUTOSAR applications or Classic AUTOSAR SWCs. All

This specification includes the syntax of the API, the relationship of API to the model and describes semantics, e.g. through state machines, and assumption of pre-, postconditions and use of APIs. The specification does not provide constraints on the SW architecture of a platform implementation, so there is no definition of basic software modules and no specification of implementation or internal technical architecture of

The Communication management of AUTOSAR Adaptive can be logically divided into

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

communication paths can be established at design- , start-up- or run-time.

<span id="page-24-1"></span>**7.1 General description**

the Communication Management.

<span id="page-24-2"></span>**7.1.1 Architectural concepts**

the following sub-parts:

25 of 224

• Language binding

• End-to-end communication protection

• Communication Management software

• Communication / Network binding

Communication Management

**ara::com API**

C++ 11 Language Binding Communication Binding

Dispatching and Discovery

IPC Transport

IPC

Ethernet Driver

TCP/IP

SOME/IP Transport

**Adaptive Platform Foundation (Virtual) Machine / Hardware**

<span id="page-25-0"></span>**Figure 7.1: Technical Architecture of Communication Management**

In the context of Communication Management, the following types of interfaces are

• Public Interface: Part of the Adaptive AUTOSAR API and specified in the SWS.

• Protected Interface: Interaction between functional clusters. Not normative, intended to make specification more readable and to support integration of SW

• Private Interface: Interaction between elements within a functional cluster. Not used in specifications, so it is a non-standardized interface. Used for communi-

cation inside Communication Management software (grey arrow in [7.1\)](#page-25-0)

Please note, that Language Binding and Communication Binding depend on a specific configuration by the integrator, but they need to be deployed within the application binary. This results in the fact that the serialization of the Communication Binding will

• Use of Service-oriented communication without dependency on a specific com-

• Make the API as lean as possible, neither supporting very specific use cases which could also be done on top of the API, nor supporting component model or higher level concepts. The API is restricted to support core communication

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Adaptive Application**

Execution Management **API**

This is the standardized ara::com API.

into demonstrator. (dotted arrow in [7.1\)](#page-25-0)

run in the execution context of the Adaptive Application.

munication protocol

mechanisms.

26 of 224

For the design of ARA API the following constraints apply:

• Support for both static and dynamic communication:

• Support the independence of application software components

defined:

**–** Full static configuration, service discovery not needed at all as the server

**–** No discovery by application middleware, the clients know the server but the Server does not know the clients. Event subscription is the only dynamic

**–** Full service discovery in the application. No communication paths are known at configuration time. An API for Service discovery allows the application

• Support both Event/Callback and Polling style usage of the API to enable classic RTE style paradigms. To support high determinism demands in case of callbackbased / event-based interaction, there shall be the possibility to avoid uncontrolled

• Support both synchronous callback-based communication and asynchronous

• Support of sender/receiver communication with both last-is-best and queued semantics. In case of queued communication, the receiver caches are configurable.

• Support of built-in end-to-end communication protection, where a use-case-

**–** The (service) proxy is the representative of the possibly remote (i.e. other process, other core, other node) service. It is an instance of a C++ class

**–** The (service) skeleton is the connection of the user provided service implementation to the middleware transport infrastructure. Service implementa-

**–** Beside proxies/skeletons, there might exist a so-called "Runtime" (singleton) class to provide some essentials to manage proxies and skeletons. But this is communication management software implementation specific and

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

knows all clients and clients know the server

communication pattern in the application.

• Support of selection of trigger conditions for task activation

• Extensions for security and Quality Of Service QOS

specific behavior can be done on top of ARA API.

The design of the ARA API covers the following principles:

tion is sub-classing the (service) skeleton.

local to the application/client, which uses the service.

code to choose the service instance.

context switches.

<span id="page-26-0"></span>**7.1.2 Design decisions**

27 of 224

communication philosophy.

• Scalability for real-time systems

• It uses the Proxy/Skeleton pattern:

• Support of client/server communication

therefore not specified in this document, but may be specified in a future

• The API has zero-copy capabilities including the possibility for memory manage-

• It is aligned with the AUTOSAR service model (services, instances, events, methods, ...) to allow the generation of proxies and skeletons out of this model

• Client/Server Communication uses concepts introduced by C++11 language, e.g. std::future, std::promise, to fully support method calls between different contexts.

• Abstract from SOME/IP specific behavior, but support SOME/IP service mecha-

• Support/implement the standard end-to-end protection protocols, as specified in

• Support Event and Polling style usage of the API equally to enable classic RT

• Fully exploit C++11/14 features in API design to provide usability and comfort for

See ARAComAPI explanatory [\[1\]](#page-6-2) for more details and explanations on the ARA API

Service-Oriented Communication (SoC) is the main communication pattern for Adaptive AUTOSAR Applications. It allows establishing communication paths both at design- and run-time, so it can be used to build up both static communication with known numbers of participants and dynamic communication with unknown number of participants. Figure [7.2](#page-28-3) shows the basic operation principle of Service-Oriented Com-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Full discovery and service instance selection support on API level

version.

[\[6\]](#page-6-7) and [\[7\]](#page-6-8)

design.

munication.

28 of 224

style paradigms

the application developer.

<span id="page-27-0"></span>**7.1.3 Communication paradigms**

ment in the middleware

• It supports filtering of received data

nisms, as methods, events and fields

• It supports callback mechanisms on data reception

Application 2 Service requester

Service Registry

<span id="page-28-3"></span>**Figure 7.2: Service-Oriented Communication**

Service Discovery decides whether external and internal service-oriented communication is established. The discovery strategy shall allow either returning a specific service instance or all available instances providing the requested service at the time of the request, no matter if they are available locally or remote. The Communication Management software should provide an optimized implementation for both the Service discovery and the communication connection, depending on the location where

The Communication Management software using Service-Oriented Communication will not achieve hard real time requirements, as the implementation will behave like a virtual ethernet including latencies of communication. This behavior must be respected

The service class is the central element of the Service-Oriented Communication pattern applied in Adaptive AUTOSAR. It represents the service by collecting the methods and events which are provided or requested by the applications implementing the con-

This section specifies the integration of E2E protection in ara::com for processing periodic events, that are polled by the Subscriber. Note that there are limitations in

**[SWS\_CM\_90402]** d An e2e-protected event shall have its options configured in [End2EndEventProtectionProps](#page-172-0) and [E2EProfileConfiguration](#page-171-0). c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-28-1"></span>the released E2E functionality, the limitations are documented in chapter [4.1.](#page-8-1)

find

Application 1 Service provider

the service provider resides.

crete service functionality.

<span id="page-28-2"></span>*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

29 of 224

with the design of the overall ECU and SW system.

<span id="page-28-0"></span>**7.2 End-to-end communication protection**

offer

call

**[SWS\_CM\_90433]** d The E2E functions mentioned in this section - E2EProtect and E2ECheck - shall comply with the E2E protection protocol as specified in [\[6\]](#page-6-7) and [\[7\]](#page-6-8). c

<span id="page-29-1"></span>**[SWS\_CM\_90401]** d For e2e-protected events, E2E protection shall be performed within the context of Send, by means of Send invoking E2ECheck. c*[\(RS\\_CM\\_00222,](#page-19-0)*

Figure [7.3](#page-30-4) shows an overview of the interaction of components involved during the E2E

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540,](#page-20-0) [RS\\_CM\\_00223\)](#page-19-1)*

<span id="page-29-0"></span>**7.2.1 Publisher**

*[RS\\_E2E\\_08540\)](#page-20-0)*

protection.

30 of 224

<span id="page-30-4"></span>**Figure 7.3: E2E Publisher**

<span id="page-30-3"></span>**[SWS\_CM\_90430]** d For e2e-protected events, Send shall serialize the sample according to the agreed serialization protocol, resulting with sample. c*[\(RS\\_CM\\_00222,](#page-19-0)*

**[SWS\_CM\_90403]** d For e2e-protected events, Send shall determine dataID, based on Service ID, Instance ID and Event ID of this Event instance. c

**[SWS\_CM\_90404]** d For e2e-protected events, Send shall provide the serialized-Sample to E2ECheck, where serializedSample is made of (1) the header that is part of e2e protection and (2) the serialized data. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-30-1"></span>*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-30-0"></span>*[RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-30-2"></span>31 of 224

**[SWS\_CM\_90405]** d For e2e-protected events, after the e2e protection is done, Send shall add the non-e2e-protected header (if any) and trigger the transmission. c

<span id="page-31-1"></span>**[SWS\_CM\_90406]** d For e2e-protected events, E2E Check [\[7\]](#page-6-8) shall be performed

Figure [7.4](#page-32-0) shows an overview of the interaction of components involved during the E2E

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

within the context of Update. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-31-0"></span>**7.2.2 Subscriber - Update**

check.

32 of 224

<span id="page-32-0"></span>**Figure 7.4: E2E Subscriber**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

33 of 224

<span id="page-33-4"></span>**[SWS\_CM\_90407]** d For e2e-protected events, Update shall first get the collection of all SerializedSamples that appeared after the last triggering of this Update func-

For e2e-protected events, in case one or more SerializedSamples are received,

<span id="page-33-5"></span>**[SWS\_CM\_90408]** d For the given e2e-protected SerializedSample, Update shall process the non-e2e protected header (if any) of the serializedSample. c

<span id="page-33-2"></span>**[SWS\_CM\_90409]** d Update shall determine the DataID based on Service ID, Service Instance ID, Event ID of this Event instance. c*[\(RS\\_CM\\_00222,](#page-19-0)*

**[SWS\_CM\_90410]** d For the given e2e-protected SerializedSample, Update shall invoke the E2ECheck, providing to it dataID and serializedSample. c*[\(RS\\_CM\\_00222,](#page-19-0)*

**[SWS\_CM\_90411]** d In return, for the given e2e-protected SerializedSample, E2ECheck shall provide E2EResult containing E2EState and E2ECheckStatus.

<span id="page-33-8"></span>**[SWS\_CM\_90412]** d For the given e2e-protected SerializedSample, Update shall deserialize it, resulting with deserialized sample. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-33-9"></span>**[SWS\_CM\_90413]** d For the given e2e-protected SerializedSample, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c*[\(RS\\_CM\\_00222,](#page-19-0)*

In case no e2e-protected SerializedSamples are received, the steps are simpler

**[SWS\_CM\_90414]** d In case no e2e-protected SerializedSamples are received, Update shall determine the DataID based on Service ID, Service Instance ID, Event ID of this Event instance. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_CM\\_00200,](#page-11-0)*

**[SWS\_CM\_90415]** d In case no e2e-protected SerializedSamples are received, Update shall invoke the E2ECheck, providing to it dataID and null sample. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-33-6"></span>*[RS\\_CM\\_00200,](#page-11-0) [RS\\_E2E\\_08540\)](#page-20-0)*

*[RS\\_E2E\\_08540,](#page-20-0) [RS\\_E2E\\_08534\)](#page-20-1)*

<span id="page-33-3"></span>and E2E works as a timeout detection.

c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540,](#page-20-0) [RS\\_E2E\\_08534\)](#page-20-1)*

<span id="page-33-1"></span>**7.2.2.2 Case 2 - there are no serialized samples**

<span id="page-33-7"></span>*[RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-33-11"></span>*[RS\\_E2E\\_08540\)](#page-20-0)*

<span id="page-33-10"></span>*[\(RS\\_E2E\\_08540\)](#page-20-0)*

34 of 224

<span id="page-33-0"></span>**7.2.2.1 Case 1 - there are one or more serialized samples**

then for each SerializedSample, the following steps are to be done:

**[SWS\_CM\_90416]** d In case no e2e-protected SerializedSamples are received, in return, E2ECheck shall provide E2EResult containing E2EState and

<span id="page-34-3"></span>**[SWS\_CM\_90417]** d In case no e2e-protected SerializedSamples are received, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c

<span id="page-34-4"></span>**[SWS\_CM\_90418]** d GetCachedSamples shall provide a collection of smart pointers to pairs made of (sample and e2eCheckStatus), where the collection contains the samples determined/provided in the most recent invocation of Update according to

<span id="page-34-5"></span>**[SWS\_CM\_90419]** d Each sample shall have a getter function GetE2ECheckStatus allowing to access e2eCheckStatus of each Sample. c*[\(RS\\_CM\\_00222,](#page-19-0)*

<span id="page-34-6"></span>**[SWS\_CM\_90431]** d Each Event shall have a getter function GetE2EState allowing to access e2eState that was determined by the last run of E2ECheck function invoked

The following chapters describe the requirements according to specific network proto-

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited

**[SWS\_CM\_10384] Change of Service Interface Deployment** d A change of the service interface deployment shall be possible without re-compiling the involved adaptive applications. – This means that the following changes in the service interface deployment shall be possible without the need for a re-compilation of the adaptive applica-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

during the last Update of the Event. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-1)*

<span id="page-34-7"></span>to a re-linking (either static or dynamic) of the involved adaptive application.

E2ECheckStatus. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540,](#page-20-0) [RS\\_E2E\\_08534\)](#page-20-1)*

*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08540,](#page-20-0) [RS\\_E2E\\_08534\)](#page-20-1)*

<span id="page-34-1"></span>**7.2.4 Subscriber - Access to E2E information**

*[RS\\_E2E\\_08534\)](#page-20-1)*

col bindings.

tions:

35 of 224

<span id="page-34-2"></span>**7.3 Network binding**

the selected cache policy. c*[\(RS\\_CM\\_00222,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-1)*

<span id="page-34-0"></span>**7.2.3 Subscriber - GetCachedSamples**

• changes to the concrete type of [ServiceInterfaceDeployment](#page-197-0) and the composed [ServiceMethodDeployment](#page-199-0), [ServiceFieldDeployment](#page-195-0), and [Ser](#page-194-0)[viceEventDeployment](#page-194-0) (e.g., changing a [SomeipServiceInterfaceDe-](#page-207-0)

• changes to one or more attributes of meta classes derived from [Servi](#page-197-0)[ceInterfaceDeployment](#page-197-0), [ServiceMethodDeployment](#page-199-0), [ServiceField-](#page-195-0)[Deployment](#page-195-0), and [ServiceEventDeployment](#page-194-0) (e.g., changing the value of

Note that changes to [SomeipServiceInterfaceVersion](#page-208-0).[majorVersion](#page-208-1) are an exception here, since any change to [SomeipServiceInterfaceVersion](#page-208-0).[ma](#page-208-1)[jorVersion](#page-208-1) indicates an incompatible change of the [ServiceInterface](#page-196-0) and thus affects the involved adaptive applications mandating a re-compilation of the involved

<span id="page-35-0"></span>**[SWS\_CM\_10385] Change of Service Instance Deployment** d A change of the service instance deployment shall be possible without re-compiling the involved adaptive applications. – This means that the following changes in the service instance deployment shall be possible without the need for a re-compilation of the adaptive applica-

• changes to the concrete type of [ProvidedApServiceInstance](#page-187-0) and/or [Re](#page-191-0)[quiredApServiceInstance](#page-191-0) (e.g., changing a [ProvidedSomeipService-](#page-188-0)[Instance](#page-188-0) to a [ProvidedUserDefinedServiceInstance](#page-189-0) and a [Required-](#page-192-0)[SomeipServiceInstance](#page-192-0) to a [RequiredUserDefinedServiceInstance](#page-192-1))

• changes to one or more attributes of meta class derived from [ProvidedApSer](#page-187-0)[viceInstance](#page-187-0) and/or [RequiredApServiceInstance](#page-191-0) (e.g., changing the value of the [SomeipProvidedEventGroup](#page-203-0).[multicastThreshold](#page-203-1) or the [SomeipSdServerServiceInstanceConfig](#page-205-0).[serviceOfferTimeToLive](#page-205-1)).

Note that changes to [SomeipServiceInterfaceVersion](#page-208-0).[majorVersion](#page-208-1) are an exception here, since any change to [SomeipServiceInterfaceVersion](#page-208-0).[ma](#page-208-1)[jorVersion](#page-208-1) indicates an incompatible change of the [ServiceInterface](#page-196-0) and thus affects the involved adaptive applications mandating a re-compilation of the involved

<span id="page-35-1"></span>**[SWS\_CM\_10386] Change of Network Configuration** d A change of the network configuration shall be possible without re-compiling the involved adaptive applications. – This means that the following changes in the network configuration shall be possible

• changes to one or more attributes of a concrete [ServiceInstance-](#page-195-1)[ToMachineMapping](#page-195-1) (e.g., changing the value of the [SomeipService-](#page-206-0)[InstanceToMachineMapping](#page-206-0).[udpPort](#page-207-1) or the [SomeipServiceInstance-](#page-206-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

without the need for a re-compilation of the adaptive applications:

[ployment](#page-207-0) to a [UserDefinedServiceInterfaceDeployment](#page-216-0))

[SomeipEventDeployment](#page-200-0).[separationTime](#page-200-1))

adaptive applications. c*[\(RS\\_CM\\_00315\)](#page-20-2)*

adaptive applications. c*[\(RS\\_CM\\_00315\)](#page-20-2)*

[ToMachineMapping](#page-206-0).[tcpPort](#page-206-1).

c*[\(RS\\_CM\\_00315\)](#page-20-2)*

36 of 224

tions:

<span id="page-36-5"></span>**[SWS\_CM\_10000]** d The SOME/IP network binding shall implement the SOME/IP Protocol and the SOME/IP Service Discovery Protocol defined in [\[3\]](#page-6-4) and [\[8\]](#page-6-9). c*[\(](#page-14-0)*

<span id="page-36-6"></span>**[SWS\_CM\_10013]** d All headers shall be encoded in network byte order Big Endian

**[SWS\_CM\_10172]** d The byte order of the parameters inside the payload shall be defined by [byteOrder](#page-157-0) of [ApSomeipTransformationProps](#page-157-1). c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-36-2"></span>**[SWS\_CM\_00201] Start of service discovery protocol on Server side** d The registration of a new offered service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00204,](#page-14-0)*

The different phases of SOME/IP Service Discovery on the Server side are configured in the Manifest in the [ProvidedSomeipServiceInstance](#page-188-0) element. The configura-

<span id="page-36-4"></span>**[SWS\_CM\_00209] Start of service discovery protocol on Client side** d The search for a new service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00102,](#page-10-2)*

The different phases of SOME/IP Service Discovery on the Client side are configured in the Manifest in the [RequiredSomeipServiceInstance](#page-192-0) element. The configuration

<span id="page-36-3"></span>**[SWS\_CM\_00202] SOME/IP FindService message** d The entries in the SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion is described in more detail in TPS\_ManifestSpecification by

(MostSignificantByteFirst) [RFC 791]. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_SOMEIP\\_00026\)](#page-23-0)*

<span id="page-36-7"></span>This means that Length and Type fields shall be always in network byte order.

<span id="page-36-0"></span>**7.3.1 SOME/IP Network binding**

*[RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205\)](#page-16-0)*

*[RS\\_SOMEIP\\_00026\)](#page-23-0)*

<span id="page-36-1"></span>**7.3.1.1 Service Discovery**

*[RS\\_SOMEIPSD\\_00024\)](#page-21-0)*

37 of 224

*[RS\\_CM\\_00101,](#page-10-1) [RS\\_SOMEIPSD\\_00024\)](#page-21-0)*

• [TPS\_MANI\_03012] (Initial Wait Phase),

• [TPS\_MANI\_03014] (Main Phase).

• [TPS\_MANI\_03013] (Repetition Wait Phase),

is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03026] (Initial Wait Phase),

FindService message shall be as follows:

• [TPS\_MANI\_03027] (Repetition Wait Phase).

• The entry type shall be set to FindService (0x00).

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-207-0)[ceInterfaceDeployment](#page-207-0) element defines the [serviceInterfaceId](#page-207-2).

• The Instance ID shall be derived from the Manifest where the [Required-](#page-192-0)[SomeipServiceInstance](#page-192-0) element defines the [requiredServiceInstan](#page-192-2)[ceId](#page-192-2) for the [SomeipServiceInterfaceDeployment](#page-207-0) that is referenced by the [RequiredSomeipServiceInstance](#page-192-0) in the role [serviceInterface](#page-156-1). If the [requiredServiceInstanceId](#page-192-2) is set to "ANY" then 0xFFFF shall be used.

• Major Version of the [RequiredSomeipServiceInstance](#page-192-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-208-0)[sion](#page-208-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-192-0) in the role [requiredServiceVersion](#page-192-3) defines the [majorVersion](#page-208-1). If the [ma-](#page-208-1)

• Minor Version of the [RequiredSomeipServiceInstance](#page-192-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-208-0)[sion](#page-208-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-192-0) in the role [requiredServiceVersion](#page-192-3) defines the [minorVersion](#page-208-2). If the [mi-](#page-208-2)

• TTL shall be derived from the Manifest where the [SomeipSdClientService-](#page-204-0)[InstanceConfig](#page-204-0) element that is aggregated by the [RequiredSomeipServi](#page-192-0)[ceInstance](#page-192-0) in the role [sdClientConfig](#page-192-4) defines the [serviceFindTimeTo-](#page-205-2)

• Configuration Option shall be used in the find message if at least one [capabil](#page-205-3)[ityRecord](#page-205-3) is defined in the [SomeipSdClientServiceInstanceConfig](#page-204-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-192-0) in the role [sdClientConfig](#page-192-4). The content of the Configuration Option shall be derived

[jorVersion](#page-208-1) is set to "ANY" then 0xFF shall be used.

[Live](#page-205-2).

38 of 224

OfferService message shall be as follows:

• The entry type shall be set to OfferService (0x01).

[norVersion](#page-208-2) is set to "ANY" then 0xFFFF FFFF shall be used.

from the key/value pairs defined in each [capabilityRecord](#page-205-3).

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102,](#page-10-2) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

[edSomeipServiceInstance](#page-188-0) in the role [serviceInterface](#page-156-1).

<span id="page-37-0"></span>**[SWS\_CM\_00203] SOME/IP OfferService message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-207-0)[ceInterfaceDeployment](#page-207-0) element defines the [serviceInterfaceId](#page-207-2).

• The Instance ID shall be derived from the Manifest where the [Provided-](#page-188-0)[SomeipServiceInstance](#page-188-0) element defines the [serviceInstanceId](#page-189-1) for the [SomeipServiceInterfaceDeployment](#page-207-0) that is referenced by the [Provid-](#page-188-0)

• Major Version of the [SomeipServiceInterfaceDeployment](#page-207-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-208-0)[sion](#page-208-0) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-207-0)[ment](#page-207-0) in the role [serviceInterfaceVersion](#page-207-3) defines the [majorVersion](#page-208-1).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Minor Version of the [SomeipServiceInterfaceDeployment](#page-207-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-208-0)[sion](#page-208-0) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-207-0)[ment](#page-207-0) in the role [serviceInterfaceVersion](#page-207-3) defines the [minorVersion](#page-208-2) .

• TTL shall be derived from the Manifest where the [SomeipSdServerService-](#page-205-0)[InstanceConfig](#page-205-0) element that is aggregated by the [ProvidedSomeipServi](#page-188-0)[ceInstance](#page-188-0) in the role [sdServerConfig](#page-189-2) defines the [serviceOfferTime-](#page-205-1)

• IPv4 Endpoint Option shall be used if the [Machine](#page-184-0) to which the [Provid](#page-188-0)[edSomeipServiceInstance](#page-188-0) is mapped with the [ServiceInstanceToMa](#page-195-1)[chineMapping](#page-195-1) provides an [EthernetCommunicationConnector](#page-174-0) that refers to a [NetworkEndpoint](#page-185-0) in the role [unicastNetworkEndpoint](#page-174-1) where an IPv4

• IPv6 Endpoint Option shall be used if the [Machine](#page-184-0) to which the [Provid](#page-188-0)[edSomeipServiceInstance](#page-188-0) is mapped with the [ServiceInstanceToMa](#page-195-1)[chineMapping](#page-195-1) provides an [EthernetCommunicationConnector](#page-174-0) that refers to a [NetworkEndpoint](#page-185-0) in the role [unicastNetworkEndpoint](#page-174-1) where an IPv6

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipServiceIn](#page-206-0)[stanceToMachineMapping](#page-206-0) element that maps the [ProvidedSomeipServi](#page-188-0)[ceInstance](#page-188-0) to an [EthernetCommunicationConnector](#page-174-0) of a [Machine](#page-184-0) de-

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap-](#page-206-0)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap-](#page-206-0)

• Configuration Option shall be used in the offer message if at least one [capa](#page-205-4)[bilityRecord](#page-205-4) is defined for the [ProvidedSomeipServiceInstance](#page-188-0) in the aggregated [SomeipSdServerServiceInstanceConfig](#page-205-0). The content of the Configuration Option shall be derived from the key/value pairs defined in each

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00101,](#page-10-1) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

• The entry type shall be set to StopOfferService (0x01).

<span id="page-38-0"></span>**[SWS\_CM\_00204] SOME/IP StopOffer message** d The entries in the SOME/IP

• ServiceId shall be set to the same value as in the OfferService message.

• InstanceId shall be set to the same value as in the OfferService message.

• Major Version shall be set to the same value as in the OfferService message.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Address is configured in the[Ipv4Configuration](#page-182-0) element.

Address is configured in the[Ipv6Configuration](#page-183-0) element.

fines the TP and PortNumber.

[capabilityRecord](#page-205-4).

39 of 224

StopOffer message shall be as follows:

[ping](#page-206-0).[udpPort](#page-207-1) is configured.

[ping](#page-206-0).[tcpPort](#page-206-1) is configured.

[ToLive](#page-205-1).

• Minor Version shall be set to the same value as in the OfferService message.

• Eventgroup ID shall be set to the same value as in the OfferService message.

• IPv4 Endpoint Option shall be set to the same value as in the OfferService mes-

• IPv6 Endpoint Option shall be set to the same value as in the OfferService mes-

• Configuration Option shall be set to the same value as in the OfferService mes-

<span id="page-39-1"></span>**[SWS\_CM\_10377] Sending SOME/IP SubscribeEventgroup messages - initial** d The subscription to *at least one* Event ([ServiceInterface](#page-196-0).[event](#page-196-1)) of an Eventgroup ([SomeipEventGroup](#page-200-2)) by invoking the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-150-2)) of the specific Event class of the ServiceProxy class shall cause the sending of a SOME/IP SubscribeEventgroup messages in case there is no active subscription for the particular Eventgroup (either because there was no previous subscription to this particular Eventgroup or the TTL of every received SubscribeGroupAck message (see [\[SWS\\_CM\\_00206\]](#page-41-0)) for the particular Eventgroup has

The subscription to *at least one* Event of an Eventgroup by invoking the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-150-2)) of the specific Event class of the ServiceProxy class shall *not* cause the sending of a SOME/IP SubscribeEventgroup messages in case there is an active subscription for the particular Eventgroup (because there was some previous subscription to this particular Eventgroup and the TTL of at least one received SubscribeGroupAck message (see [\[SWS\\_CM\\_00206\]](#page-41-0)) for the particular Eventgroup has not yet expired). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00103,](#page-11-2)*

**[SWS\_CM\_10381] Sending SOME/IP SubscribeEventgroup messages - renewal** d If the TTL of an active subscription for a particular Eventgroup is about to expire and there is *at least one* active subscription for an Event of this Eventgroup, a SubscribeEventgroup message shall be sent to refresh the active subscription to the particular Eventgroup. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00103,](#page-11-2)*

**[SWS\_CM\_00205] Content of SOME/IP SubscribeEventgroup message** d The en-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tries in the SOME/IP SubscribeEventgroup message shall be as follows:

• The entry type shall be set to SubscribeEventgroup (0x06).

• The Service ID shall be taken from the offer message.

• The Instance ID shall be taken from the offer message.

• TTL shall be set to 0x000000 value.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00105,](#page-11-1) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

sage.

sage.

sage.

already expired).

<span id="page-39-2"></span>*[RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

<span id="page-39-0"></span>*[RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

40 of 224

• Major Version shall be derived from the offer message.

• Minor Version shall be derived from the offer message.

configured in the[Ipv4Configuration](#page-182-0) element.

configured in the[Ipv6Configuration](#page-183-0) element.

[ToMachineMapping](#page-206-0).[udpPort](#page-207-1).

41 of 224

is defined.

• Eventgroup ID shall be derived from Manifest where the [RequiredSomeipSer](#page-192-0)[viceInstance](#page-192-0) element aggregates the [SomeipRequiredEventGroup](#page-204-1) in the role [requiredEventGroup](#page-192-5). The [SomeipRequiredEventGroup](#page-204-1) contains the [eventGroup](#page-204-2) reference to the [SomeipEventGroup](#page-200-2) where the [eventGroupId](#page-201-0)

• TTL shall be derived from Manifest where the [RequiredSomeipServiceIn](#page-192-0)[stance](#page-192-0) element aggregates the [SomeipRequiredEventGroup](#page-204-1) in the role [re](#page-192-5)[quiredEventGroup](#page-192-5). The [SomeipRequiredEventGroup](#page-204-1) aggregates the [sd-](#page-204-3)

• IPv4 Endpoint Option shall be sent if the offer message contains an IPv4 Endpoint Option. In this case the IPv4 Address sent in the IPv4 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-192-0)[quiredSomeipServiceInstance](#page-192-0) element is mapped with the [ServiceIn](#page-195-1)[stanceToMachineMapping](#page-195-1) to an [EthernetCommunicationConnector](#page-174-0) of a [Machine](#page-184-0). The [EthernetCommunicationConnector](#page-174-0) refers to a [Network-](#page-185-0)[Endpoint](#page-185-0) in the role [unicastNetworkEndpoint](#page-174-1) where an IPv4 Address is

• IPv6 Endpoint Option shall be sent if the offer message contains an IPv6 Endpoint Option. In this case the IPv6 Address sent in the IPv6 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-192-0)[quiredSomeipServiceInstance](#page-192-0) element is mapped with the [ServiceIn](#page-195-1)[stanceToMachineMapping](#page-195-1) to an [EthernetCommunicationConnector](#page-174-0) of a [Machine](#page-184-0). The [EthernetCommunicationConnector](#page-174-0) refers to a [Network-](#page-185-0)[Endpoint](#page-185-0) in the role [unicastNetworkEndpoint](#page-174-1) where an IPv6 Address is

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipEventGroup](#page-200-2) points either to [SomeipEventDeployment](#page-200-0)s where the [transportProtocol](#page-200-3) is set to [udp](#page-216-1) or to [tcp](#page-216-2). The [SomeipServiceInstanceToMachineMapping](#page-206-0) element that maps the [RequiredSomeipServiceInstance](#page-192-0) to an [Ethernet-](#page-174-0)[CommunicationConnector](#page-174-0) of a [Machine](#page-184-0) defines the TP and PortNumber.

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap](#page-206-0)[ping](#page-206-0).[udpPort](#page-207-1) is configured and the [SomeipEventGroup](#page-200-2) contains [SomeipEventDeployment](#page-200-0)s where the [transportProtocol](#page-200-3) is set to [udp](#page-216-1). The UDP Port shall be derived from [SomeipServiceInstance-](#page-206-0)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap](#page-206-0)[ping](#page-206-0).[tcpPort](#page-206-1) is configured and the [SomeipEventGroup](#page-200-2) contains [SomeipEventDeployment](#page-200-0)s where the [transportProtocol](#page-200-3) is set to

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[ClientEventTimingConfig](#page-204-3) where the [timeToLive](#page-204-4) is defined.

[tcp](#page-216-2). The TCP Port shall be derived from [SomeipServiceInstance-](#page-206-0)

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00103,](#page-11-2) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

the SOME/IP SubscribeEventgroupAck message shall be as follows:

• The entry type shall be set to SubscribeEventgroupAck (0x07).

that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

is answered by this SubscribeEventgroupAck message.

[CommunicationConnector](#page-174-0) of a [Machine](#page-184-0).

[CommunicationConnector](#page-174-0) of a [Machine](#page-184-0).

42 of 224

<span id="page-41-1"></span>c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_SOMEIPSD\\_00015,](#page-20-4) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

message that is answered by this SubscribeEventgroupAck message.

<span id="page-41-0"></span>**[SWS\_CM\_00206] SOME/IP SubscribeEventgroupAck message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• TTL shall be set to the same value as in the SubscribeEventgroup message that

• IPv4 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-203-1)[Threshold](#page-203-1) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-203-0)[Group](#page-203-0) and a [ipv4MulticastIpAddress](#page-206-2) is defined in the [SomeipService-](#page-206-0)[InstanceToMachineMapping](#page-206-0) that maps the [ProvidedSomeipServiceIn](#page-188-0)[stance](#page-188-0) that aggregates the [SomeipProvidedEventGroup](#page-203-0) to an [Ethernet-](#page-174-0)

• IPv6 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-203-1)[Threshold](#page-203-1) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-203-0)[Group](#page-203-0) and a [ipv6MulticastIpAddress](#page-206-3) is defined in the [SomeipService-](#page-206-0)[InstanceToMachineMapping](#page-206-0) that maps the [ProvidedSomeipServiceIn](#page-188-0)[stance](#page-188-0) that aggregates the [SomeipProvidedEventGroup](#page-203-0) to an [Ethernet-](#page-174-0)

• The Transport Layer Protocol shall be set to UDP. Only UDP is supported as transport layer protocol in the IPv4 Multicast Option and/or IPv6 Multicast Option.

• The UDP Port shall be derived from the the Manifest where the [Provid](#page-188-0)[edSomeipServiceInstance](#page-188-0) that aggregates the [SomeipProvidedEvent-](#page-203-0)[Group](#page-203-0) is mapped with the [SomeipServiceInstanceToMachineMapping](#page-206-0) to an [EthernetCommunicationConnector](#page-174-0) of a [Machine](#page-184-0). The [SomeipServi](#page-206-0)[ceInstanceToMachineMapping](#page-206-0) defines the [eventMulticastUdpPort](#page-206-4).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[ToMachineMapping](#page-206-0).[tcpPort](#page-206-1).

**[SWS\_CM\_00208] SOME/IP SubscribeEventgroupNack message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

the SOME/IP SubscribeEventgroupNack message shall be as follows:

• The entry type shall be set to SubscribeEventgroupNack (0x07).

that is answered by this SubscribeEventgroupNack message.

sage that is answered by this SubscribeEventgroupNack message.

sage that is answered by this SubscribeEventgroupNack message.

sage that is answered by this SubscribeEventgroupNack message.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_SOMEIPSD\\_00016,](#page-20-5) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

active subscriptions for other Events of the same Eventgroup.

message. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00104,](#page-11-3) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

• The entry type shall be set to StopSubscribeEventgroup (0x06).

• TTL shall be set to the 0x000000 value.

sage.

sage.

sage.

43 of 224

message.

message that is answered by this SubscribeEventgroupNack message.

<span id="page-42-1"></span>**[SWS\_CM\_10378] Sending SOME/IP StopSubscribeEventgroup messages** d Stopping the subscription of an Event ([ServiceInterface](#page-196-0).[event](#page-196-1)) of an Eventgroup ([SomeipEventGroup](#page-200-2)) by invoking the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-150-3)) of the specific Event class of the ServiceProxy class shall *not* cause the sending of a SOME/IP StopSubscribeEventgroup message if there are still

Stopping the subscription of the *last* Event of an Eventgroup by invoking the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-150-3)) of the specific Event class of the ServiceProxy class shall cause the sending of a SOME/IP StopSubscribeEventgroup

<span id="page-42-0"></span>**[SWS\_CM\_00207] Content of SOME/IP StopSubscribeEventgroup message** d The

• ServiceId shall be set to the same value as in the SubscribeEventgroup message.

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

entries in the SOME/IP StopSubscribeEventgroup message shall be as follows:

• TTL shall be set to the 0x000000 value.

<span id="page-43-0"></span>**7.3.1.2 Accumulation of SOME/IP messages**

The following trigger options shall be supported:

sage already aggregated in the buffer.

[Trigger](#page-208-3) is set to [always](#page-216-4).

shall be supported. c*[\(RS\\_CM\\_00204\)](#page-14-0)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00104,](#page-11-3) [RS\\_SOMEIPSD\\_00006\)](#page-20-3)*

group message.

group message.

<span id="page-43-3"></span>*[\(RS\\_CM\\_00204\)](#page-14-0)*

c*[\(RS\\_CM\\_00204\)](#page-14-0)*

44 of 224

starts the data transmission.

mission.

• IPv4 Endpoint Option shall be set to the same value as in the SubscribeEvent-

• IPv6 Endpoint Option shall be set to the same value as in the SubscribeEvent-

<span id="page-43-1"></span>**[SWS\_CM\_10387] Data accumulation for UDP data transmission** d To allow for the transmission of multiple SOME/IP event, method request and method response messages within a single UDP datagram, data accumulation for UDP data transmission

<span id="page-43-2"></span>**[SWS\_CM\_10388] Enabling of data accumulation for UDP data transmission** d Data accumulation for UDP data transmission over the [udpPort](#page-207-1) and [unicast-](#page-174-1)[NetworkEndpoint](#page-174-1) defined on the [EthernetCommunicationConnector](#page-174-0) that is referenced by a [SomeipServiceInstanceToMachineMapping](#page-206-0) shall be enabled if the attribute [SomeipServiceInstanceToMachineMapping](#page-206-0).[udpMinTxBuffer-](#page-206-5)[Size](#page-206-5) is set to a value. In this case all event and method messages that are configured for data accumulation shall be aggregated in a buffer until a transmission trigger (see [\[SWS\\_CM\\_10389\]](#page-43-3) and [\[SWS\\_CM\\_10390\]](#page-43-4)) arrives and the data transmission starts. c

**[SWS\_CM\_10389] Configuration of a data accumulation on a [ProvidedServi](#page-188-1)[ceInstance](#page-188-1) for transmission over UDP** d For a [ProvidedServiceInstance](#page-188-1) all [method](#page-203-2) responses and [event](#page-201-1)s for which the [udpCollectionTrigger](#page-208-3) is set to [never](#page-216-3) shall be aggregated in a buffer until a trigger arrives that starts the data trans-

• a SOME/IP message needs to be transmitted for which the [udpCollection-](#page-208-3)

• the [udpCollectionBufferTimeout](#page-208-4) is reached for one of the SOME/IP mes-

• the buffer size defined by the attribute [udpMinTxBufferSize](#page-206-5) is reached.

<span id="page-43-4"></span>**[SWS\_CM\_10390] Configuration of a data accumulation on a [Required-](#page-192-0)[SomeipServiceInstance](#page-192-0) for transmission over UDP** d For a [Required-](#page-192-0)[SomeipServiceInstance](#page-192-0) all [method](#page-203-2) requests for which the [udpCollection-](#page-208-3)[Trigger](#page-208-3) is set to [never](#page-216-3) shall be aggregated in a buffer until a trigger arrives that

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• a SOME/IP message needs to be transmitted for which the [udpCollection-](#page-208-3)

• the [udpCollectionBufferTimeout](#page-208-4) is reached for one of the SOME/IP mes-

• the buffer size defined by the attribute [udpMinTxBufferSize](#page-206-5) is reached.

In the following sections the term "sending of a SOME/IP message shall be requested" will be used to describe that fact that the sending of the message is requested but may be deferred due to data accumulation for UDP data transmission according to

<span id="page-44-1"></span>**[SWS\_CM\_10287] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be requested by invoking the Send method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-143-4) and [\[SWS\\_CM\\_90437\]](#page-144-1)) if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-37-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-143-3)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Event class (see [\[SWS\\_CM\\_00141\]](#page-150-2)) and has not canceled the subscription by invoking the Unsubscribe method of the respective Event class (see [\[SWS\\_CM\\_00151\]](#page-150-3)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-39-0)) has been exceeded. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10288] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-203-1) attribute of the [SomeipProvidedEventGroup](#page-203-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-188-0) in the role [event-](#page-203-3)[Group](#page-203-3) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[eventDeployment](#page-197-1).[trans](#page-200-3)[portProtocol](#page-200-3) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1)*

<span id="page-44-3"></span>**[SWS\_CM\_10289] Source of a SOME/IP event message** d The SOME/IP event message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following trigger options shall be supported:

sage already aggregated in the buffer.

[\[SWS\\_CM\\_10388\]](#page-43-2), [\[SWS\\_CM\\_10389\]](#page-43-3), and [\[SWS\\_CM\\_10390\]](#page-43-4).

<span id="page-44-2"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00005,](#page-21-2) [RS\\_SOMEIP\\_00017\)](#page-22-0)*

[Trigger](#page-208-3) is set to [always](#page-216-4).

c*[\(RS\\_CM\\_00204\)](#page-14-0)*

<span id="page-44-0"></span>**7.3.1.3 Handling Events**

*[RS\\_SOMEIP\\_00010\)](#page-22-1)*

45 of 224

([\[SWS\\_CM\\_00203\]](#page-37-0)) as source address and source port for the transmission. c

**[SWS\_CM\_10290] Destination of a SOME/IP event message** d The SOME/IP event message shall use the multicast IP address and the port taken from the IPv4/v6 Multicast Option (see [PRS\_SOMEIPSD\_00322]) of the SOME/IP SubscribeEventgroupAck message (see [\[SWS\\_CM\\_00206\]](#page-41-0)) as destination address and destination port for the transmission if the threshold defined by the [multi](#page-203-1)[castThreshold](#page-203-1) attribute of the [SomeipProvidedEventGroup](#page-203-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-188-0) in the role [eventGroup](#page-203-3) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall use the unicast IP address and the port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP SubscribeEventgroup message ([\[SWS\\_CM\\_00205\]](#page-39-0)) as destination address and destination port for the transmission if this threshold has not been reached (see [PRS\_SOMEIPSD\_00134]). In case multiple Endpoint Options have been contained in the SOME/IP SubscribeEventgroup message, the one matching the selected transport protocol (see [\[SWS\\_CM\\_10289\]](#page-44-3)) shall be used. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10291] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-45-1"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00042\)](#page-23-1)*

<span id="page-45-0"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00042\)](#page-23-1)*

SOME/IP event message shall be as follows:

[eventDeployment](#page-197-1).[eventId](#page-200-4).

and [PRS\_SOMEIP\_00925]).

46 of 224

of the SOME/IP header that is covered by the Length)

[viceInterfaceId](#page-207-2).

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Variable-](#page-217-3)[DataPrototype](#page-217-3) composed by the [ServiceInterface](#page-196-0) in role [event](#page-196-1)) accord-

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00041,](#page-23-2)*

**[SWS\_CM\_10292] Checks for a received SOME/IP event message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to NOTIFI-CATION (0x02) to determine that the received SOME/IP message is actually a

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-207-2)[faceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element in

• Verify that the Event ID (see [PRS\_SOMEIP\_00040]) matches the [eventId](#page-200-4) attribute of one of the [SomeipEventDeployment](#page-200-0)s of the [SomeipServiceIn-](#page-207-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-207-0).[serviceInterfaceVersion](#page-207-3).[ma-](#page-208-1)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP event message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00019,](#page-22-3) [RS\\_SOMEIP\\_00022,](#page-22-2) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00008,](#page-22-4)*

**[SWS\_CM\_10293] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Event ID (see

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) is set to 0x0000.

tion of a SOME/IP event message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-196-0).

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

<span id="page-46-0"></span>*[RS\\_SOMEIP\\_00022,](#page-22-2) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00004\)](#page-21-1)*

(0x02).

ing to section [7.3.1.6.](#page-63-0)

SOME/IP event messages.

[terfaceDeployment](#page-207-0).

[jorVersion](#page-208-1).

<span id="page-46-1"></span>*[RS\\_SOMEIP\\_00014\)](#page-22-5)*

47 of 224

[PRS\_SOMEIP\_00040]) and the [eventId](#page-200-4) attribute of the [SomeipEventDeploy](#page-200-0)[ment](#page-200-0)s of the [SomeipServiceInterfaceDeployment](#page-207-0), the right event shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1)*

**[SWS\_CM\_10379] Silently discarding SOME/IP event messages for unsubscribed events** d If the event identified according to [\[SWS\\_CM\\_10293\]](#page-46-1) does not have an active subscription because the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-150-2)) of the specific Event class of the ServiceProxy class has not been called, or the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-150-3)) of the specific Event class of the ServiceProxy class has been called, or the TTL of the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-39-0)) has expired, the received SOME/IP event message shall be silently discarded (i.e., [\[SWS\\_CM\\_10294\]](#page-47-1), [\[SWS\\_CM\\_10295\]](#page-47-2), and [\[SWS\\_CM\\_10296\]](#page-47-3) shall *not* be performed). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203,](#page-13-0)*

**[SWS\_CM\_10294] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10293\]](#page-46-1) the Payload of the SOME/IP event message (i.e., the serialized [VariableDataPrototype](#page-217-3) composed by the [ServiceInterface](#page-196-0) in role [event](#page-196-1)) shall be deserialized according to section [7.3.1.6.](#page-63-0) c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10295] Store the received event data** d The deserialized payload containing the event data shall be stored for retrieval via the Update (see [\[SWS\\_CM\\_00172\]](#page-150-4)), GetCachedSamples (see [\[SWS\\_CM\\_00173\]](#page-151-0)), and Cleanup methods (see [\[SWS\\_CM\\_00174\]](#page-151-1)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-46-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10296] Invoke receive handler** d In case a receive handler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00181\]](#page-152-2)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-46-1) this registered receive handler shall be invoked. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203,](#page-13-0)*

<span id="page-47-5"></span>**[SWS\_CM\_10297] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be requested by invoking the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-152-5)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-37-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-143-3)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-47-2"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

<span id="page-47-6"></span>*[RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

<span id="page-47-4"></span>*[RS\\_SOMEIP\\_00022\)](#page-22-2)*

<span id="page-47-1"></span>*[RS\\_SOMEIP\\_00004\)](#page-21-1)*

<span id="page-47-3"></span>*[RS\\_SOMEIP\\_00004\)](#page-21-1)*

*[RS\\_SOMEIP\\_00004\)](#page-21-1)*

48 of 224

<span id="page-47-0"></span>**7.3.1.4 Handling Method Calls**

**[SWS\_CM\_10298] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[methodDe](#page-197-2)[ployment](#page-197-2).[transportProtocol](#page-202-0) in the Manifest. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

<span id="page-48-1"></span>**[SWS\_CM\_10299] Source of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-182-0)/[Ipv6Configuration](#page-183-0) attribute of the [NetworkEndpoint](#page-185-0) that is referenced (in role [unicastNetworkEndpoint](#page-174-1)) by the [EthernetCom](#page-174-0)[municationConnector](#page-174-0) of a [Machine](#page-184-0) which in turn is mapped to the [Re](#page-192-0)[quiredSomeipServiceInstance](#page-192-0) by means of a [SomeipServiceInstance-](#page-206-0)[ToMachineMapping](#page-206-0) as source address for the transmission. The [udpPort](#page-207-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-47-6)) is UDP. The [tcpPort](#page-206-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-47-6)) is TCP. c

**[SWS\_CM\_10300] Destination of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message ([\[SWS\\_CM\\_00203\]](#page-37-0)) as destination address and destination port for the transmission. In case multiple Endpoint Options have been contained in the SOME/IP OfferService message, the one matching the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-47-6)) shall be used. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10301] Content of the SOME/IP request message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-184-0). - This may be achived by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of a particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

generating unique client IDs upon construction of the ServiceProxy.

<span id="page-48-2"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

<span id="page-48-0"></span>*[RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

[viceInterfaceId](#page-207-2).

49 of 224

SOME/IP request message shall be as follows:

[methodDeployment](#page-197-2).[methodId](#page-202-1).

of the SOME/IP header that is covered by the Length)

[PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RE-QUEST\_NO\_RETURN (0x01) in case the [ClientServerOperation](#page-165-0) referenced by [methodDeployment](#page-197-2).[method](#page-199-1) contains a [fireAndForget](#page-166-0) attribute which is

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the [ArgumentDataPro](#page-161-0)[totype](#page-161-0)s of the [ClientServerOperation](#page-165-0) which are not referenced by any of the [ClientServerOperation](#page-165-0)'s possible [ApplicationError](#page-159-0)s in role [er](#page-159-1)[rorContext](#page-159-1) with [direction](#page-161-1) set to [in](#page-161-2) and [inout](#page-161-3) serialized according to their

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00025,](#page-22-8)*

**[SWS\_CM\_10302] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-QUEST\_NO\_RETURN (0x01) or REQUEST (0x00) to determine that the received

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-207-2)[faceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-202-1)[dId](#page-202-1) attribute of one of the [SomeipMethodDeployment](#page-202-2)s of the [SomeipSer-](#page-207-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to RE-QUEST\_NO\_RETURN (0x01) in case the the [ClientServerOperation](#page-165-0) referenced by [methodDeployment](#page-197-2).[method](#page-199-1) of the [SomeipMethodDeployment](#page-202-2) with matching [methodId](#page-202-1) attribute contains a [fireAndForget](#page-166-0) attribute which is set to true. Verify that the Message Type is set to REQUEST (0x00) otherwise.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

SOME/IP message is actually a SOME/IP request message.

the Manifest to determine the right [ServiceInterface](#page-196-0).

set to true. The Message Type shall be set to REQUEST (0x00) otherwise.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

order) according to section [7.3.1.6.](#page-63-0)

[viceInterfaceDeployment](#page-207-0).

<span id="page-49-0"></span>*[RS\\_SOMEIP\\_00041\)](#page-23-2)*

50 of 224

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-207-0).[serviceInterfaceVersion](#page-207-3).[ma-](#page-208-1)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00019,](#page-22-3)*

**[SWS\_CM\_10303] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-202-1) attribute of the [SomeipMethodDeploy](#page-202-2)[ment](#page-202-2)s of the [SomeipServiceInterfaceDeployment](#page-207-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10304] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10303\]](#page-50-0) the Payload of the SOME/IP request message shall be deserialized according to section [7.3.1.6.](#page-63-0) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

<span id="page-50-2"></span>**[SWS\_CM\_10305] Store the received method data** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-143-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be stored for later processing (see [\[SWS\\_CM\\_10307\]](#page-50-4)). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10306] Invoke the method - event driven** d In case a MethodCall-ProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-143-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-144-3)) identified according to [\[SWS\\_CM\\_10303\]](#page-50-0) of the ServiceSkeleton class as a consequence to the reception of the SOME/IP request message. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10307] Invoke the method - polling** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-143-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-144-3)) identified according to [\[SWS\\_CM\\_10303\]](#page-50-0) of the ServiceSkeleton class upon a call to the ProcessNextMethodCall method (see [\[SWS\\_CM\\_00199\]](#page-146-1)) of the ServiceSkeleton class. c*[\(RS\\_CM\\_00204,](#page-14-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-50-5"></span>*[RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

<span id="page-50-0"></span>*[RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00008,](#page-22-4) [RS\\_SOMEIP\\_00014\)](#page-22-5)*

<span id="page-50-1"></span>*[RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00021\)](#page-22-7)*

<span id="page-50-3"></span>*[RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

<span id="page-50-4"></span>*[RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

51 of 224

[jorVersion](#page-208-1).

**[SWS\_CM\_10308] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be requested upon the return (either via a normal return from the method or via the throwing one of the possible [ApplicationError](#page-159-0)s referenced by the [ClientServerOperation](#page-165-0) in the role [possibleError](#page-166-1)) of the service method (see [\[SWS\\_CM\\_10306\]](#page-50-3) and [\[SWS\\_CM\\_10307\]](#page-50-4)) in case the Message Type of the corresponding SOME/IP request message was set to REQUEST (0x00). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

**[SWS\_CM\_10309] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[methodDe](#page-197-2)[ployment](#page-197-2).[transportProtocol](#page-202-0) in the Manifest. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

<span id="page-51-2"></span>**[SWS\_CM\_10310] Source of a SOME/IP response message** d The SOME/IP response message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-182-0)/[Ipv6Configuration](#page-183-0) attribute of the [NetworkEndpoint](#page-185-0) that is referenced (in role [unicastNetworkEndpoint](#page-174-1)) by the [EthernetCommu](#page-174-0)[nicationConnector](#page-174-0) of a [Machine](#page-184-0) which in turn is mapped to the [Provid](#page-188-0)[edSomeipServiceInstance](#page-188-0) by means of a [SomeipServiceInstanceToMa](#page-206-0)[chineMapping](#page-206-0) as source address for the transmission. The [udpPort](#page-207-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-51-1)) is UDP. The [tcpPort](#page-206-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-51-1)) is TCP. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5)*

**[SWS\_CM\_10311] Destination of a SOME/IP response message** d The SOME/IP response message shall use the unicast source IP address and the source port of the corresponding received SOME/IP request message (see [\[SWS\\_CM\\_10299\]](#page-48-1)) as destination address and destination port for the transmission. c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10312] Content of the SOME/IP response message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-51-1"></span>*[RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

<span id="page-51-3"></span>*[RS\\_SOMEIP\\_00010\)](#page-22-1)*

*[RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

<span id="page-51-0"></span>*[RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

SOME/IP response message shall be as follows:

[methodDeployment](#page-197-2).[methodId](#page-202-1).

of the SOME/IP header that is covered by the Length)

[viceInterfaceId](#page-207-2).

52 of 224

. The [ArgumentDataPrototype](#page-161-0)s

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to ERROR (0x81) in case the [ClientServerOperation](#page-165-0) raised one of the possible [Application-](#page-159-0)[Error](#page-159-0)s referenced by the [ClientServerOperation](#page-165-0) in role [possibleEr-](#page-166-1)

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be filled with the value of [ApplicationError](#page-159-0).[errorCode](#page-159-2) increased by 0x1F (see [PRS\_SOMEIP\_00191]) in case the [ClientServerOperation](#page-165-0) raised one of the possible [ApplicationError](#page-159-0)s referenced by the [ClientServerOpera](#page-165-0)[tion](#page-165-0) in role [possibleError](#page-166-1). The Return Code shall be set to E\_OK (0x00)

• The Payload shall contain the serialized payload according to section [7.3.1.6.](#page-63-0) – In case of a raised [ApplicationError](#page-159-0), the [ArgumentDataProto](#page-161-0)[type](#page-161-0)s referenced by this [ApplicationError](#page-159-0) in role [errorContext](#page-159-1) shall

of the [ClientServerOperation](#page-165-0) which are not referenced by any of the [ClientServerOperation](#page-165-0)'s possible [ApplicationError](#page-159-0)s in role [error-](#page-159-1)[Context](#page-159-1) with [direction](#page-161-1) set to [inout](#page-161-3) and [out](#page-161-4) shall be serialized according

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00025,](#page-22-8) [RS\\_SOMEIP\\_00041,](#page-23-2)*

**[SWS\_CM\_10313] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the following checks shall be conducted:

<span id="page-52-1"></span><sup>1</sup>Note that this is in fact an incompatibility with the AUTOSAR classic platform (i.e., in cases where an AUTOSAR adaptive platform server operates with an AUTOSAR classic platform client) which defines that a Message Type of RESPONSE (0x80) shall be used in case an [ApplicationError](#page-159-0)s is raised. – Please consult the release notes of the AUTOSAR classic platform regarding details about this incom-

<span id="page-52-2"></span><sup>2</sup>Note that this is in fact an incompatibility with the AUTOSAR classic platform (i.e., in cases where an AUTOSAR adaptive platform server operates with an AUTOSAR classic platform client) which defines that all [ArgumentDataPrototype](#page-161-0)s of the [ClientServerOperation](#page-165-0) with [direction](#page-161-1) set to [inout](#page-161-3) and [out](#page-161-4) shall be serialized according to their order in that case. – Please consult the release notes of the AUTOSAR classic platform regarding details about this incompatibility issue and how to create a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

. The Message Type shall be set to RESPONSE (0x80) otherwise.

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

be serialized according to their order[2](#page-52-2)

patibility issue and how to create a project specific work-around.

to their order otherwise.

[ror](#page-166-1)[1](#page-52-1)

otherwise.

<span id="page-52-0"></span>*[RS\\_SOMEIP\\_00008\)](#page-22-4)*

project specific work-around.

53 of 224

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-SPONSE (0x80) or ERROR (0x81) to determine that the received SOME/IP message is actually a SOME/IP response message or error response message.

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-207-2)[faceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-202-1)[dId](#page-202-1) attribute of one of the [SomeipMethodDeployment](#page-202-2)s of the [SomeipSer-](#page-207-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-207-0).[serviceInterfaceVersion](#page-207-3).[ma-](#page-208-1)

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) matches the client from the

• The Session ID (see [PRS\_SOMEIP\_00703]) matches the client from the corre-

If any of the above checks fails the received SOME/IP response message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00019,](#page-22-3) [RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00025,](#page-22-8) [RS\\_SOMEIP\\_00041,](#page-23-2)*

**[SWS\_CM\_10314] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-202-1) attribute of the [SomeipMethodDeploy](#page-202-2)[ment](#page-202-2)s of the [SomeipServiceInterfaceDeployment](#page-207-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10315] Discarding orphaned responses** d In case the method call has been canceled according to [\[SWS\\_CM\\_00194\]](#page-153-1) in the mean time, the received response/error messages of the canceled methods shall be ignored. c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10357] Distinguishing errors from normal responses** d The Message Type (see [PRS\_SOMEIP\_00055]) and the Return Code (see [PRS\_SOMEIP\_00040]) of the SOME/IP message shall be used to determine whether the received SOME/IP message is a normal response (Message Type set to RESPONSE (0x80) **and** Return Code set to 0x0) or an error response (Message Type set to ERROR (0x81) **or** Re-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

corresponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

<span id="page-53-1"></span>*[RS\\_SOMEIP\\_00006,](#page-21-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00021\)](#page-22-7)*

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-196-0).

[viceInterfaceDeployment](#page-207-0).

<span id="page-53-0"></span>*[RS\\_SOMEIP\\_00008,](#page-22-4) [RS\\_SOMEIP\\_00014\)](#page-22-5)*

<span id="page-53-2"></span>*[RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213\)](#page-18-0)*

54 of 224

[jorVersion](#page-208-1).

turn Code set to a value different from 0x0)[3](#page-54-4) w.r.t. the further processing according to [\[SWS\\_CM\\_10316\]](#page-54-0), [\[SWS\\_CM\\_10359\]](#page-54-3), and [\[SWS\\_CM\\_10317\]](#page-54-1). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10316] Deserializing the payload - response messages** d Based on the method determined according to [\[SWS\\_CM\\_10314\]](#page-53-0) the Payload of the response message shall be deserialized according to section [7.3.1.6.](#page-63-0) – Therefore the [Argu](#page-161-0)[mentDataPrototype](#page-161-0)s which are not referenced by any of the method's possible [ApplicationError](#page-159-0)s in role [errorContext](#page-159-1) with [direction](#page-161-1) set to [inout](#page-161-3) and [out](#page-161-4) shall be deserialized according to their order. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

**[SWS\_CM\_10358] Identifying the right application error** d If the Return Code see [PRS\_SOMEIP\_00040]) contains a value larger than 0x1F the corresponding value of the [ApplicationError](#page-159-0).[errorCode](#page-159-2) attribute shall be determined by subtracting 0x1F from the Return Code value. Using this computed [ApplicationError](#page-159-0).[error-](#page-159-2)[Code](#page-159-2) attribute value and the [ApplicationError](#page-159-0).[errorCode](#page-159-2) attribute of all [Appli](#page-159-0)[cationError](#page-159-0)s referenced in role [possibleError](#page-166-1) by the [ClientServerOpera](#page-165-0)[tion](#page-165-0) corresponding to the method determined according to [\[SWS\\_CM\\_10314\]](#page-53-0), the

If this computed [ApplicationError](#page-159-0).[errorCode](#page-159-2) attribute value does not match any of the [ApplicationError](#page-159-0).[errorCode](#page-159-2) attributes of all [ApplicationError](#page-159-0)s referenced in role [possibleError](#page-166-1) by the [ClientServerOperation](#page-165-0), an [Unchecked](#page-137-4)

<span id="page-54-3"></span>**[SWS\_CM\_10359] Deserializing the payload - error response mesages** d Based on the method determined according to [\[SWS\\_CM\\_10314\]](#page-53-0) and the application error determined according to [\[SWS\\_CM\\_10358\]](#page-54-2) the Payload of an error response message shall be deserialized according to section [7.3.1.6.](#page-63-0) – Therefore the [ArgumentDataProto](#page-161-0)[type](#page-161-0)s referenced by this [ApplicationError](#page-159-0) in role [errorContext](#page-159-1) shall be deserialized according to their order. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

<span id="page-54-1"></span>**[SWS\_CM\_10317] Making the Future ready** d In order to make the Future returned by the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-152-5)) ready, depending on the type or received message (see [\[SWS\\_CM\\_10357\]](#page-53-2)) either the set\_value operation (see [\[SWS\\_CM\\_00345\]](#page-116-4) and [\[SWS\\_CM\\_00346\]](#page-117-1)) or the set\_exception (see [\[SWS\\_CM\\_00347\]](#page-117-2)) operation of the Promise corresponding to this Future shall be invoked. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. – The set\_value operation shall be invoked in case of a received normal response message using the deserialized payload according to [\[SWS\\_CM\\_10316\]](#page-54-0) as an argument. The set\_exception operation shall be invoked in case of a received er-

<span id="page-54-4"></span><sup>3</sup>The additional case of SOME/IP response messages with a Return Code (see [PRS\_SOMEIP\_00040]) set to a value different from 0x0 is in place for the sake of compatibility with the AUTOSAR classic platform (i.e., AUTOSAR adaptive platform client and AUTOSAR classic platform server) which defines that a Message Type of RESPONSE (0x80) shall be used even in case

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_SOMEIP\\_00008\)](#page-22-4)*

*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00008,](#page-22-4) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

[ApplicationError](#page-159-0)s (without [errorContext](#page-159-1)) are raised.

55 of 224

<span id="page-54-2"></span>*[RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

right application error shall be identified.

<span id="page-54-0"></span>*[RS\\_SOMEIP\\_00008\)](#page-22-4)*

ror response message using the deserialized payload according to [\[SWS\\_CM\\_10359\]](#page-54-3) as an argument. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00215,](#page-19-2)*

**[SWS\_CM\_10318] Invoke the notification function** d If a notification function has been registered with the Future's then method (see [\[SWS\\_CM\\_00197\]](#page-154-1)), this notification function shall be invoked. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

<span id="page-55-1"></span>**[SWS\_CM\_10319] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be requested by invoking the Update method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-147-4)) or if the Future returned by the SetHandler registered with Register-SetHandler (see [\[SWS\\_CM\\_00116\]](#page-147-2)) becomes ready if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-37-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-143-3)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-155-5)) and has not canceled the subscription by invoking the Unsubscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-155-5)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-39-0)) has been exceeded. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00005,](#page-21-2)*

**[SWS\_CM\_10320] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-203-1) attribute of the [SomeipProvidedEvent-](#page-203-0)[Group](#page-203-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-188-0) in the role [eventGroup](#page-203-3) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[fieldDeploy](#page-197-3)[ment](#page-197-3).[notifier](#page-201-2).[transportProtocol](#page-200-3) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10321] Source of a SOME/IP event message** d The source address and the source port of the SOME/IP event message shall set according to [\[SWS\\_CM\\_10289\]](#page-44-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1)*

**[SWS\_CM\_10322] Destination of a SOME/IP event message** d The destination address and the destination port of the SOME/IP event message shall be set accord-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-55-3"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

<span id="page-55-5"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00008\)](#page-22-4)*

<span id="page-55-2"></span>*[RS\\_SOMEIP\\_00017,](#page-22-0) [RS\\_SOMEIP\\_00018\)](#page-22-10)*

<span id="page-55-4"></span>*[RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00042\)](#page-23-1)*

56 of 224

*[RS\\_CM\\_00215,](#page-19-2) [RS\\_SOMEIP\\_00007\)](#page-21-5)*

<span id="page-55-0"></span>**7.3.1.5 Handling Fields**

ing to [\[SWS\\_CM\\_10290\]](#page-45-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00004,](#page-21-1)*

**[SWS\_CM\_10323] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-175-0) composed by the [ServiceInterface](#page-196-0) in role [field](#page-196-2)) according to section [7.3.1.6.](#page-63-0)

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00041,](#page-23-2) [RS\\_SOMEIP\\_00022,](#page-22-2) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00004,](#page-21-1)*

**[SWS\_CM\_10324] Checks for a received SOME/IP event message** d Upon reception of a SOME/IP event message the checks defined in [\[SWS\\_CM\\_10292\]](#page-46-0) shall be conducted. If any of the above checks fails the received SOME/IP event message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

<span id="page-56-0"></span>*[RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00042\)](#page-23-1)*

SOME/IP event message shall be as follows:

[fieldDeployment](#page-197-3).[notifier](#page-201-2).[eventId](#page-200-4).

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

[viceInterfaceId](#page-207-2).

and [PRS\_SOMEIP\_00925]).

(0x02).

<span id="page-56-1"></span>*[RS\\_SOMEIP\\_00009\)](#page-22-9)*

57 of 224

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_SOMEIP\\_00019,](#page-22-3) [RS\\_SOMEIP\\_00022,](#page-22-2) [RS\\_SOMEIP\\_00003,](#page-21-3)*

**[SWS\_CM\_10325] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Event ID (see [PRS\_SOMEIP\_00040]) and the [eventId](#page-200-4) attribute of the [SomeipFieldDe](#page-201-3)[ployment](#page-201-3).[notifier](#page-201-2)s of the [SomeipServiceInterfaceDeployment](#page-207-0), the right event shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10380] Silently discarding SOME/IP event messages for unsubscribed events** d If the event identified according to [\[SWS\\_CM\\_10325\]](#page-57-0) does not have an active subscription because the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-150-2)) of the specific Field class of the ServiceProxy class has not been called, or the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-150-3)) of the specific Field class of the ServiceProxy class has been called, or the TTL of the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-39-0)) has expired, the received SOME/IP event message shall be silently discarded (i.e., [\[SWS\\_CM\\_10326\]](#page-57-1), [\[SWS\\_CM\\_10327\]](#page-57-2), and [\[SWS\\_CM\\_10328\]](#page-57-3) shall *not* be performed). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203,](#page-13-0)*

**[SWS\_CM\_10326] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10325\]](#page-57-0) the Payload of the SOME/IP event message (i.e., the serialized [Field](#page-175-0) composed by the [ServiceInterface](#page-196-0) in role [field](#page-196-2)) shall be deserialized according to section [7.3.1.6.](#page-63-0) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10327] Store the received event data** d The deserialized payload containing the event data shall be stored for retrieval via the Update, GetCachedSamples, and Cleanup methods (see [\[SWS\\_CM\\_00120\]](#page-155-5)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-57-0). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00202,](#page-13-1)*

<span id="page-57-3"></span>**[SWS\_CM\_10328] Invoke receive handler** d In case a ReceiveHandler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00120\]](#page-155-5)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-57-0) this registered receive handler shall be invoked. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203,](#page-13-0)*

**[SWS\_CM\_10329] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be requested by invoking the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-155-4) and [\[SWS\\_CM\\_00113\]](#page-155-3)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-37-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-143-3)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-57-5"></span>*[RS\\_CM\\_00217,](#page-19-3) [RS\\_CM\\_00218,](#page-19-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-57-0"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00014\)](#page-22-5)*

<span id="page-57-4"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00022\)](#page-22-2)*

<span id="page-57-2"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

<span id="page-57-1"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-57-6"></span>*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

58 of 224

**[SWS\_CM\_10330] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploy](#page-207-0)[ment](#page-207-0).[fieldDeployment](#page-197-3).[set](#page-201-4).[transportProtocol](#page-202-0) in the Manifest. The SOME/IP request message for the Get method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[fieldDeploy](#page-197-3)[ment](#page-197-3).[get](#page-201-5).[transportProtocol](#page-202-0) respectively. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

<span id="page-58-1"></span>**[SWS\_CM\_10331] Source of a SOME/IP request message** d The source address and the source port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10299\]](#page-48-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10332] Destination of a SOME/IP request message** d The destination address and the destination port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10300\]](#page-48-2). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10333] Content of the SOME/IP request message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [fieldDeployment](#page-197-3).[set](#page-201-4).[methodId](#page-202-1). The Method ID for the Get method shall be derived from the Manifest where the [SomeipServiceInter](#page-207-0)[faceDeployment](#page-207-0) element defines the [fieldDeployment](#page-197-3).[get](#page-201-5).[methodId](#page-202-1).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-184-0). – This may be achieved by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of the particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see [PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

generating unique client IDs upon construction of the ServiceProxy.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

<span id="page-58-2"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

<span id="page-58-0"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

[viceInterfaceId](#page-207-2).

59 of 224

SOME/IP request message shall be as follows:

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to REQUEST (0x00).

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

• The Payload for the request message for the Set method shall contain the serialized payload (i.e., the serialized [Field](#page-175-0) composed by the [ServiceInterface](#page-196-0) in role [field](#page-196-2)) according to section [7.3.1.6.](#page-63-0) The Payload for the request message

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_CM\\_00217,](#page-19-3) [RS\\_CM\\_00218,](#page-19-4) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00021,](#page-22-7)*

**[SWS\_CM\_10334] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to REQUEST (0x00) to determine that the received SOME/IP message is actually a SOME/IP

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-207-2)[faceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-202-1)[dId](#page-202-1) attribute of one of the [SomeipMethodDeployment](#page-202-2)s of the [SomeipSer-](#page-207-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to REQUEST

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-207-0).[serviceInterfaceVersion](#page-207-3).[ma-](#page-208-1)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00019,](#page-22-3)*

**[SWS\_CM\_10335] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Method ID (see

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-196-0).

<span id="page-59-1"></span>*[RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00008,](#page-22-4) [RS\\_SOMEIP\\_00014\)](#page-22-5)*

for the Get method will be empty.

<span id="page-59-0"></span>*[RS\\_SOMEIP\\_00025,](#page-22-8) [RS\\_SOMEIP\\_00041\)](#page-23-2)*

[viceInterfaceDeployment](#page-207-0).

request message.

(0x00).

60 of 224

[jorVersion](#page-208-1).

[PRS\_SOMEIP\_00038]) and the [methodId](#page-202-1) attribute of the [SomeipFieldDe](#page-201-3)[ployment](#page-201-3).[set](#page-201-4)s and [SomeipFieldDeployment](#page-201-3).[get](#page-201-5)s of the [SomeipServiceIn](#page-207-0)[terfaceDeployment](#page-207-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00217,](#page-19-3) [RS\\_CM\\_00218,](#page-19-4)*

**[SWS\_CM\_10336] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10335\]](#page-59-1) the Payload of the SOME/IP request message shall be deserialized according to section [7.3.1.6.](#page-63-0) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

<span id="page-60-1"></span>**[SWS\_CM\_10337] Store the received method data** d The received method data shall be stored according to [\[SWS\\_CM\\_10305\]](#page-50-2). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

**[SWS\_CM\_10338] Invoke the registered set/get handlers - event driven** d In case a MethodCallProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-143-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-146-3) and [\[SWS\\_CM\\_00116\]](#page-147-2)) of the Field class as a consequence to the reception of the SOME/IP request message. c *[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00220,](#page-19-5) [RS\\_CM\\_00221,](#page-19-6)*

**[SWS\_CM\_10339] Invoke the registered set/get handlers - polling** d In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-143-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-146-3) and [\[SWS\\_CM\\_00116\]](#page-147-2)) of the Field class upon a call to the ProcessNextMethod-Call method (see [\[SWS\\_CM\\_00199\]](#page-146-1)) of the ServiceSkeleton class. c *[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00220,](#page-19-5) [RS\\_CM\\_00221,](#page-19-6)*

**[SWS\_CM\_10340] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be requested upon the return of a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-146-3) and [\[SWS\\_CM\\_00116\]](#page-147-2)). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10341] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploy](#page-207-0)[ment](#page-207-0).[fieldDeployment](#page-197-3).[set](#page-201-4).[transportProtocol](#page-202-0) in the Manifest. The SOME/IP response message for the Get method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-207-0).[fieldDeploy](#page-197-3)[ment](#page-197-3).[get](#page-201-5).[transportProtocol](#page-202-0) respectively. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-60-5"></span>*[RS\\_CM\\_00220,](#page-19-5) [RS\\_CM\\_00221,](#page-19-6) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-60-0"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00021\)](#page-22-7)*

<span id="page-60-2"></span>*[RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-60-3"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-60-4"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-60-6"></span>61 of 224

**[SWS\_CM\_10342] Source of a SOME/IP response message** d The source address and the source port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10310\]](#page-51-2). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

<span id="page-61-0"></span>**[SWS\_CM\_10343] Destination of a SOME/IP response message** d The destination address and the destination port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10311\]](#page-51-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0)*

**[SWS\_CM\_10344] Content of the SOME/IP response message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [ser-](#page-207-2)

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines the [fieldDeployment](#page-197-3).[set](#page-201-4).[methodId](#page-202-1). The Method ID for the Get method shall be derived from the Manifest where the [SomeipServiceInter](#page-207-0)[faceDeployment](#page-207-0) element defines the [fieldDeployment](#page-197-3).[get](#page-201-5).[methodId](#page-202-1).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.6\)](#page-63-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-207-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RESPONSE

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-175-0) composed by the [ServiceInterface](#page-196-0) in role [field](#page-196-2)) which has either been provided by the value of the Future returned by the registered SetHandler resp.

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00217,](#page-19-3) [RS\\_CM\\_00218,](#page-19-4) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00003,](#page-21-3)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

GetHandler or obtained internally) according to section [7.3.1.6.](#page-63-0)

*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00010\)](#page-22-1)*

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-207-3).[majorVersion](#page-208-1).

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-48-0)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

<span id="page-61-1"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

[viceInterfaceId](#page-207-2).

(0x80).

62 of 224

SOME/IP response message shall be as follows:

*[RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00025,](#page-22-8)*

**[SWS\_CM\_10345] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the checks defined in [\[SWS\\_CM\\_10313\]](#page-52-0) shall be conducted. If any of the above checks fails the received SOME/IP event message shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00003,](#page-21-3) [RS\\_SOMEIP\\_00012,](#page-22-6) [RS\\_SOMEIP\\_00019,](#page-22-3) [RS\\_SOMEIP\\_00021,](#page-22-7) [RS\\_SOMEIP\\_00025,](#page-22-8)*

**[SWS\_CM\_10346] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-207-2) attribute of the [SomeipServiceInterfaceDeployment](#page-207-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-202-1) attribute of the [SomeipFieldDe](#page-201-3)[ployment](#page-201-3).[set](#page-201-4)s and [SomeipFieldDeployment](#page-201-3).[get](#page-201-5)s of the [SomeipServiceIn](#page-207-0)[terfaceDeployment](#page-207-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00217,](#page-19-3) [RS\\_CM\\_00218,](#page-19-4)*

**[SWS\_CM\_10347] Discarding orphaned responses** d Orphaned responses shall be discarded according to [\[SWS\\_CM\\_10315\]](#page-53-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0)*

**[SWS\_CM\_10348] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10346\]](#page-62-0) the Payload of the SOME/IP response message shall be deserialized according to section [7.3.1.6.](#page-63-0) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

<span id="page-62-4"></span>**[SWS\_CM\_10349] Making the Future ready** d In order to make the Future returned by the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-155-3) and [\[SWS\\_CM\\_00112\]](#page-155-4)) ready, the set\_value operation (see [\[SWS\\_CM\\_00345\]](#page-116-4) and [\[SWS\\_CM\\_00346\]](#page-117-1)) of the Promise corresponding to this Future shall be invoked using the deserialized payload as an argument. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00215,](#page-19-2)*

**[SWS\_CM\_10350] Invoke the notification function** d Any registered notification function shall be invoked according to [\[SWS\\_CM\\_10318\]](#page-55-5). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00215,](#page-19-2) [RS\\_SOMEIP\\_00007,](#page-21-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-62-0"></span>*[RS\\_SOMEIP\\_00041,](#page-23-2) [RS\\_SOMEIP\\_00008,](#page-22-4) [RS\\_SOMEIP\\_00014\)](#page-22-5)*

<span id="page-62-2"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009,](#page-22-9) [RS\\_SOMEIP\\_00021\)](#page-22-7)*

<span id="page-62-1"></span>*[RS\\_SOMEIP\\_00041,](#page-23-2) [RS\\_SOMEIP\\_00008\)](#page-22-4)*

<span id="page-62-5"></span>*[RS\\_SOMEIP\\_00007,](#page-21-5) [RS\\_SOMEIP\\_00009\)](#page-22-9)*

<span id="page-62-3"></span>*[RS\\_CM\\_00213\)](#page-18-0)*

*[RS\\_SOMEIP\\_00009\)](#page-22-9)*

63 of 224

<span id="page-63-1"></span>**[SWS\_CM\_10034]** d The serialization of the payload shall be based on the definition of the [ServiceInterface](#page-196-0) of the data. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

<span id="page-63-8"></span>**[SWS\_CM\_10169]** d To allow migration the deserialization shall ignore parameters attached to the end of previously known parameter list. c*[\(RS\\_CM\\_00204,](#page-14-0)*

This means: Parameters that were not defined in the [ServiceInterface](#page-196-0) used to generate or parametrize the deserialization code but exist at the end of the serialized

**[SWS\_CM\_10259]** d After the serialized data of a variable data length [DataProto](#page-169-0)[type](#page-169-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_CM\\_10260\]](#page-63-4)) if the variable data length [DataPrototype](#page-169-0) is not the last element in the serialized data stream. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10260]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[alignment](#page-157-2) is set for a variable data length data element, the value of [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[alignment](#page-157-2) shall define the alignment. c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-63-6"></span>**[SWS\_CM\_11262]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[alignment](#page-157-2) is not set for a variable data length data element, the value of [TransformationPropsToServiceInterfaceElementMap](#page-215-0)[pingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[alignment](#page-157-2) shall define the alignment.

<span id="page-63-7"></span>**[SWS\_CM\_11263]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[alignment](#page-157-2) and [TransformationPropsToServiceIn](#page-215-0)[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[alignment](#page-157-2) are both not set for a variable data length data element, no alignment shall be applied. c

**[SWS\_CM\_10263]** d After serialized fixed data length data elements, the SOME/IP network binding shall never add automatically a padding for alignment. c*[\(RS\\_CM\\_00201,](#page-12-0)*

If the following data element shall be aligned, a padding element of according size

<span id="page-63-2"></span>**[SWS\_CM\_10037]** d Alignment shall always be calculated from start of SOME/IP mes-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[RS\\_SOMEIP\\_00004,](#page-21-1) [RS\\_SOMEIP\\_00005,](#page-21-2) [RS\\_SOMEIP\\_00028\)](#page-23-3)*

*[RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-63-5"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

needs to be explicitly inserted into the [ImplementationDataType](#page-179-0).

sage. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-63-0"></span>**7.3.1.6 Serialization of Payload**

<span id="page-63-3"></span>data will be ignored by the deserialization.

*[RS\\_CM\\_00202\)](#page-13-1)*

<span id="page-63-4"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

*[RS\\_CM\\_00211\)](#page-16-1)*

Note:

64 of 224

This attribute defines the memory alignment. The SOME/IP network binding does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

**[SWS\_CM\_10016]** d If more data than expected shall be deserialized, the unexpected data shall be discarded. The known fraction shall be considered. c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10017]** d If less data than expected shall be deserialized and the data to be deserialized belong to a [Field](#page-175-0), the [initValue](#page-175-1) should be used if it is defined. Otherwise the data shall be discarded and an [Unchecked Exception](#page-137-4) shall be raised. c

<span id="page-64-0"></span>**[SWS\_CM\_10036]** d The [SwBaseType](#page-208-5)s defined in [\[9\]](#page-6-10) and according to [TPS\_STDT\_00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g., /AUTOSAR\_Platform/BaseTypes/uint32) which shall be supported for serialization are listed in Table [7.1.](#page-64-3) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.1: [SwBaseType](#page-208-5)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-157-0) of [ApSomeip-](#page-157-1)

— AUTOSAR CONFIDENTIAL —

sion)

sion)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

In the following the serialization of different parameters is specified.

<span id="page-64-3"></span>**Type Description Size [bit] Remark**

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

constraint to multiple of 1 Byte to simplify code generators.

<span id="page-64-1"></span>alignment is highly hardware dependent.

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00202\)](#page-13-1)*

**7.3.1.6.1 Basic Datatypes**

[TransformationProps](#page-157-1).

65 of 224

<span id="page-64-2"></span>*[RS\\_CM\\_00202\)](#page-13-1)*

*[RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-65-4"></span>**[SWS\_CM\_10361]** d Enumeration datatypes shall be serialized according to [\[](#page-64-0) [SWS\\_CM\\_10036\]](#page-64-0) based on their underlying basic datatype (i.e., the [Primitive](#page-124-0) [Implementation Data Type](#page-124-0) according to [\[SWS\\_CM\\_00424\]](#page-135-1)) c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-65-1"></span>**[SWS\_CM\_10042]** d A struct shall be serialized in order of depth-first traversal. c

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the SOME/IP network binding but only in the tool chain used to generate the SOME/IP network binding.

The SOME/IP network binding does not automatically insert dummy/padding elements.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

**[SWS\_CM\_00252]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfStructLengthField](#page-157-3) is set to a value equal to 0, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10252]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfStructLengthField](#page-157-3) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-65-3"></span>**[SWS\_CM\_10268]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[byteOrder](#page-157-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized struct

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The SOME/IP network binding doesn't automatically align parameters of a struct.

since the SOME/IP network binding shall not automatically add such padding.

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**7.3.1.6.2 Enumeration Datatypes**

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-65-0"></span>structs which allow better migration of interfaces.

<span id="page-65-2"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**7.3.1.6.3 Structured Datatypes (structs)**

or set it globally.

66 of 224

for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_00253]** d If attribute [TransformationPropsToServiceIn-](#page-215-0)

[StructLengthField](#page-157-3) is set to a value equal to 0 and attribute [SomeipDat](#page-199-2)[aPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[size-](#page-157-3)[OfStructLengthField](#page-157-3) is not set, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)

<span id="page-66-1"></span>**[SWS\_CM\_00254]** d If attribute [TransformationPropsToServiceIn-](#page-215-0)

[StructLengthField](#page-157-3) is set to a value greater 0 and attribute [SomeipDat](#page-199-2)[aPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOf-](#page-157-3)[StructLengthField](#page-157-3) is not set, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-66-4"></span>**[SWS\_CM\_10269]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransfor](#page-199-3)[mationProps](#page-199-3).[byteOrder](#page-157-0) is not set, the attribute [TransformationPropsToSer](#page-215-0)[viceInterfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byte-](#page-157-0)[Order](#page-157-0) shall define the byte order for the length field that shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)

<span id="page-66-2"></span>**[SWS\_CM\_00255]** d If attribute [TransformationPropsToServiceIn-](#page-215-0)

[StructLengthField](#page-157-3) is not set and attribute [SomeipDataPrototypeTrans](#page-199-2)[formationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfStructLengthField](#page-157-3) is not set, no length field shall be inserted in front of the serialized struct. c

**[SWS\_CM\_10270]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTrans](#page-199-3)[formationProps](#page-199-3).[byteOrder](#page-157-0) is not set, a byte order of [mostSignificantByte-](#page-164-0)[First](#page-164-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative struct. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-66-5"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-66-3"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

67 of 224

[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOf-](#page-157-3)

[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOf-](#page-157-3)

[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOf-](#page-157-3)

<span id="page-66-0"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**[SWS\_CM\_10253]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[sizeOfStructLengthField](#page-157-3) defines the the data type for

<span id="page-67-0"></span>**[SWS\_CM\_00256]** d If [TransformationPropsToServiceInterfaceEle](#page-215-0)[mentMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfStructLength-](#page-157-3)[Field](#page-157-3) defines the the data type for the length field of a struct, the data shall

<span id="page-67-1"></span>**[SWS\_CM\_10218]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-67-2"></span>**[SWS\_CM\_10219]** d If the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP network binding shall only interpret the expected data and skip the unexpected. c*[\(RS\\_CM\\_00204,](#page-14-0)*

To determine the start of the next expected data following the skipped unexpected part,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the struct. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

the length field of a struct, the data shall be:

be:

68 of 224

• *uint8* if [sizeOfStructLengthField](#page-157-3) equals 1

• *uint16* if [sizeOfStructLengthField](#page-157-3) equals 2

• *uint32* if [sizeOfStructLengthField](#page-157-3) equals 4

• *uint8* if [sizeOfStructLengthField](#page-157-3) equals 1

• *uint16* if [sizeOfStructLengthField](#page-157-3) equals 2

• *uint32* if [sizeOfStructLengthField](#page-157-3) equals 4

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

the SOME/IP network binding can use the supplied length information.

serialization

serialization

Struct\_1

Struct\_1

uint32 a

<span id="page-68-2"></span>*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

69 of 224

float32 b[2]

Struct\_2 c Struct\_2

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs without Length Fields (Example)**

Struct\_3 f

uint32 d

float32 e[2]

**Figure 7.6: Serialization of Structs with Length Fields (Example)**

<span id="page-68-0"></span>**[SWS\_CM\_01044]** d To define a record element as optional on [ServiceInterface](#page-196-0) level see [TPS\_MANI\_01083], [TPS\_MANI\_01084] and [TPS\_MANI\_01085] for de-

<span id="page-68-1"></span>**[SWS\_CM\_01045] Every record element inside a struct that contains at least one optional record element shall be serialized based on the Tag-Length-Value principle.** d The serialization of optional record elements shall use the Tag-Length-Value principle, see [\[3\]](#page-6-4) (chapter 4.1.4.3) for details. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205,](#page-16-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Struct\_3 f

tails. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

AUTOSAR AP Release 18-03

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

**[SWS\_CM\_01046] Regarding the definition of tlvDataId see [TPS\_MANI\_01097] and [constr\_1532] for details.** d c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205,](#page-16-0)*

**[SWS\_CM\_01049] The tlvDataIds shall be synchronized between the interacting proxy and skeleton instances.** d The tlvDataId is defined in the context of [SomeipDataPrototypeTransformationProps](#page-199-2) over the attribute [Someip-](#page-199-2)[DataPrototypeTransformationProps](#page-199-2).[dataPrototype](#page-199-4).tlvDataId. In other words, the definition is done on the level of specific port instances. Therefore, the tlvDataIds need to be shared between the interacting proxy and skeleton instances, see [TPS\_MANI\_01097] for details. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205,](#page-16-0)*

<span id="page-69-4"></span>**[SWS\_CM\_01047] Every record element shall have a wire type assigned when the optionality is used for at least one record element inside the struct.** d The wire type determines the wire type (e.g. Base Datatype, Complex Datatype) of the corresponding record element, see [PRS\_SOMEIP\_00205] for details. c

**[SWS\_CM\_01048] Every record element shall have a tag assigned when the optionality is used for at least one record element inside the struct.** d The tag shall consist of the wire type and tlvDataId and will be added in front of every optional record element during serialization, see [PRS\_SOMEIP\_00203] and [TPS\_MANI\_01097] for details. c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-69-0"></span>**[SWS\_CM\_10053]** d Strings shall be encoded using Unicode and terminated with a "\0"-character. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-69-1"></span>**[SWS\_CM\_10054]** d Different Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6 bytes and an UTF-16 character can be up to 4 bytes. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10285] Responsibility of proper string encoding** d It is the responsibility of the application to provide the string in the encoding defined by [AutosarDataType](#page-162-0).[swDataDefProps](#page-162-1).[swTextProps](#page-213-0).[baseType](#page-213-1).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) of the respective [DataPrototype](#page-169-0). The proper encoding will not be checked by the sending SOME/IP network binding implementation during run-time. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-69-5"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

*[RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

<span id="page-69-2"></span>*[RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-69-6"></span>*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

**7.3.1.6.4 Strings**

<span id="page-69-3"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

70 of 224

**[SWS\_CM\_10286] Encoding mismatch in input configurations** d The ara::com generator shall reject input configurations where the [SomeipDataPrototypeTrans](#page-199-2)[formationProps](#page-199-2).[networkRepresentation](#page-199-5).[swTextProps](#page-213-0).[baseType](#page-213-1).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) is different from the [BaseType](#page-162-3).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) of the [AutosarDataType](#page-162-0) which is referenced by [SomeipDataPrototypeTransformationProps](#page-199-2).[dataPrototype](#page-199-4).

**[SWS\_CM\_10055]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

**[SWS\_CM\_10056]** d UTF-16LE and UTF-16BE strings shall have an even length. c

**[SWS\_CM\_10057]** d For UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP network binding. c

**[SWS\_CM\_10248]** d In case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (termination) for a string to be valid. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10058]** d All strings shall always start with a Byte Order Mark (BOM). c

For the specification of BOM, see [\[10\]](#page-6-11) and [\[11\]](#page-6-12). Please note that the BOM is used in

**[SWS\_CM\_10059]** d The receiving SOME/IP network binding implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error by raising an [Unchecked Exception](#page-137-4). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10060]** d The BOM shall be added by the SOME/IP sending network binding implementation. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10242] UTF-8 Strings** d An UTF-8 String shall be represented by an [Im-](#page-179-0)

• which may be mapped to an [ApplicationDataType](#page-159-3) with [category](#page-178-0) equal to

• with [ApplicationPrimitiveDataType](#page-160-0).[swDataDefProps](#page-162-1).[sw-](#page-213-0)[TextProps](#page-213-0).[baseType](#page-213-1).[baseTypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) set

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-70-0"></span>c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-1"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-2"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-7"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-4"></span>the serialized strings to achieve compatibility with Unicode.

<span id="page-70-3"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-5"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-70-6"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

[plementationDataType](#page-179-0)

to UTF-8

71 of 224

• with [category](#page-178-0) equal to STRING

STRING using a [DataTypeMap](#page-169-1)

• or with [ImplementationDataType](#page-179-0).[swDataDefProps](#page-162-1).[baseType](#page-209-0).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) set to UTF-8 in case that the

<span id="page-71-0"></span>**[SWS\_CM\_10243] UTF-16BE Strings** d An UTF-16BE String shall be represented by

• which may be mapped to an [ApplicationDataType](#page-159-3) with [category](#page-178-0) equal to STRING using a [DataTypeMap](#page-169-1) where the referenced [ApplicationPrim](#page-160-0)[itiveDataType](#page-160-0) has its [ApplicationPrimitiveDataType](#page-160-0).[swDataDef-](#page-162-1)[Props](#page-162-1).[swTextProps](#page-213-0).[baseType](#page-213-1).[baseTypeDefinition](#page-162-2).[baseTypeEncod](#page-163-0)[ing](#page-163-0) attribute set to UTF-16 and [BaseTypeDirectDefinition](#page-162-4).[byteOrder](#page-163-1)

• or with [ImplementationDataType](#page-179-0).[swDataDefProps](#page-162-1).[baseType](#page-209-0).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) set to UTF-16 and [BaseTypeDi](#page-162-4)[rectDefinition](#page-162-4).[byteOrder](#page-163-1) set to [ByteOrderEnum](#page-164-1).[mostSignificant-](#page-164-0)[ByteFirst](#page-164-0) in case that the [DataTypeMap](#page-169-1) to an [ApplicationDataType](#page-159-3) is

<span id="page-71-1"></span>**[SWS\_CM\_10244] UTF-16LE Strings** d An UTF-16LE String shall be represented by

• which may be mapped to an [ApplicationDataType](#page-159-3) with [category](#page-178-0) equal to STRING using a [DataTypeMap](#page-169-1) where the referenced [ApplicationPrim](#page-160-0)[itiveDataType](#page-160-0) has its [ApplicationPrimitiveDataType](#page-160-0).[swDataDef-](#page-162-1)[Props](#page-162-1).[swTextProps](#page-213-0).[baseType](#page-213-1).[baseTypeDefinition](#page-162-2).[baseTypeEncod](#page-163-0)[ing](#page-163-0) attribute set to UTF-16 and [BaseTypeDirectDefinition](#page-162-4).[byteOrder](#page-163-1)

• or with [ImplementationDataType](#page-179-0).[swDataDefProps](#page-162-1).[baseType](#page-209-0).[base-](#page-162-2)[TypeDefinition](#page-162-2).[baseTypeEncoding](#page-163-0) set to UTF-16 and [BaseTypeDi](#page-162-4)[rectDefinition](#page-162-4).[byteOrder](#page-163-1) set to [ByteOrderEnum](#page-164-1).[mostSignificant-](#page-164-2)[ByteLast](#page-164-2) in case that the [DataTypeMap](#page-169-1) to an [ApplicationDataType](#page-159-3) is

According to SOME/IP serialized strings start with a length field of 8, 16 or 32 bit which preceeds the actual string data. The value of this length field holds the length of the

**[SWS\_CM\_10271]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfStringLengthField](#page-157-4) is set to a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[DataTypeMap](#page-169-1) to an [ApplicationDataType](#page-159-3) is missing.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

set to [ByteOrderEnum](#page-164-1).[mostSignificantByteFirst](#page-164-0)

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

set to [ByteOrderEnum](#page-164-1).[mostSignificantByteLast](#page-164-2)

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-71-2"></span>string including the BOM and any string termination in units of bytes.

an [ImplementationDataType](#page-179-0)

missing.

missing.

72 of 224

an [ImplementationDataType](#page-179-0)

• with [category](#page-178-0) equal to STRING

• with [category](#page-178-0) equal to STRING

value greater 0, a length field shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-72-0"></span>**[SWS\_CM\_10272]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[byteOrder](#page-157-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10273]** d If attribute [TransformationPropsToServiceIn-](#page-215-0)

[StringLengthField](#page-157-4) is set to a value greater 0 and attribute [SomeipDat](#page-199-2)[aPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOf-](#page-157-4)[StringLengthField](#page-157-4) is not set, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-72-2"></span>**[SWS\_CM\_10274]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransfor](#page-199-3)[mationProps](#page-199-3).[byteOrder](#page-157-0) is not set, the attribute [TransformationPropsToSer](#page-215-0)[viceInterfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byte-](#page-157-0)[Order](#page-157-0) shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)

<span id="page-72-3"></span>**[SWS\_CM\_10275]** d If attribute [TransformationPropsToServiceIn-](#page-215-0)

[StringLengthField](#page-157-4) is not set or set a value of 0 and attribute [SomeipDat](#page-199-2)[aPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOf-](#page-157-4)[StringLengthField](#page-157-4) is not set or set to a value of 0, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized string. c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10276]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTrans](#page-199-3)[formationProps](#page-199-3).[byteOrder](#page-157-0) is not set, a byte order of [mostSignificantByte-](#page-164-0)[First](#page-164-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized string. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOf-](#page-157-4)

[terfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOf-](#page-157-4)

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-72-1"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-72-4"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-72-5"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

73 of 224

**[SWS\_CM\_10277]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[sizeOfStringLengthField](#page-157-4) defines the the data type for

<span id="page-73-2"></span>**[SWS\_CM\_10278]** d If [TransformationPropsToServiceInterfaceEle](#page-215-0)[mentMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfStringLength-](#page-157-4)[Field](#page-157-4) defines the the data type for the length field of a string, the data shall

<span id="page-73-0"></span>**[SWS\_CM\_10245] Serialization of strings** d Serialization of strings shall consist of

1. Add the Length Field - The value of the length field shall be filled with the number of bytes needed for the string (i.e., the result of std::string::length()),

2. Appending BOM right after the length field, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If the BOM is already present, simply copy the BOM into the output buffer

3. Copying the string data into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between platform and network byte order if [BaseTypeDirectDefinition](#page-162-4).[byteOrder](#page-163-1) and [ApSomeipTransfor-](#page-157-1)

4. Termination of the string with 0x00(UTF-8) or 0x0000 (UTF-16) if not terminated

<span id="page-73-1"></span>**[SWS\_CM\_10247] Deserialization of strings** d Deserialization of strings shall consist

1. Check whether the string starts with a BOM. If not, an [Unchecked Exception](#page-137-4)

2. Check whether BOM has the same value as [ApSomeipTransformation-](#page-157-1)

[Props](#page-157-1).[byteOrder](#page-157-0). If not, an [Unchecked Exception](#page-137-4) shall be raised

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

including the BOM and any string termination that needs to be added.

the length field of a string, the data shall be:

be:

the following steps:

of the following steps:

74 of 224

shall be raised

• *uint8* if [sizeOfStringLengthField](#page-157-4) equals 1

• *uint16* if [sizeOfStringLengthField](#page-157-4) equals 2

• *uint32* if [sizeOfStringLengthField](#page-157-4) equals 4

• *uint8* if [sizeOfStringLengthField](#page-157-4) equals 1

• *uint16* if [sizeOfStringLengthField](#page-157-4) equals 2

• *uint32* if [sizeOfStringLengthField](#page-157-4) equals 4

[mationProps](#page-157-1).[byteOrder](#page-157-0) have different values

yet by appending 0x00(UTF-8) or 0x0000 (UTF-16).

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Copy the string data (i.e., everything but the BOM and any string termination added during serialization), optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDi](#page-162-4)[rectDefinition](#page-162-4).[byteOrder](#page-163-1) and [ApSomeipTransformationProps](#page-157-1).[by-](#page-157-0)

SOME/IP supports arrays with static and dynamic length but there is no definition of vectors on this abstraction level. Therefore, vectors are mapped to arrays with dynamic length. The SOME/IP specification requires to add a length field of 8, 16 or 32 bit in front of data structures with dynamic length. The length field of arrays describes the total number of bytes. Note that this section uses only the term array which can also

**[SWS\_CM\_00257]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is set to a value equal to 0, no length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10256]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is set to a value greater 0, a length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_10279]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[byteOrder](#page-157-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataProto](#page-199-2)[typeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-74-1"></span>**[SWS\_CM\_00258]** d If attribute [TransformationPropsToServiceInter-](#page-215-0)

[rayLengthField](#page-157-5) is set to a value equal to 0 and attribute [SomeipDataPro-](#page-199-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfAr-](#page-157-5)

not, an [Unchecked Exception](#page-137-4) shall be raised

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

3. Remove the BOM

length (in bytes)

[teOrder](#page-157-0) have different values

<span id="page-74-2"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-74-3"></span>*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**7.3.1.6.5 Vectors and arrays**

<span id="page-74-0"></span>be used to realize vectors.

75 of 224

[totypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfAr](#page-157-5)[rayLengthField](#page-157-5) is not set, no length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [Someip-](#page-199-2)[DataPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c

**[SWS\_CM\_00259]** d If attribute [TransformationPropsToServiceInter-](#page-215-0)

[rayLengthField](#page-157-5) is set to a value greater 0 and attribute [SomeipDataPro](#page-199-2)[totypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfAr](#page-157-5)[rayLengthField](#page-157-5) is not set, a length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [Someip-](#page-199-2)[DataPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c

<span id="page-75-3"></span>**[SWS\_CM\_10280]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransfor](#page-199-3)[mationProps](#page-199-3).[byteOrder](#page-157-0) is not set, the attribute [TransformationPropsToSer](#page-215-0)[viceInterfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byte-](#page-157-0)[Order](#page-157-0) shall define the byte order for the length field that shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)

<span id="page-75-2"></span>**[SWS\_CM\_10258]** d If attribute [TransformationPropsToServiceInter-](#page-215-0)

[rayLengthField](#page-157-5) is not set and attribute [SomeipDataPrototypeTransfor](#page-199-2)[mationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized array. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-75-4"></span>**[SWS\_CM\_10281]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTrans](#page-199-3)[formationProps](#page-199-3).[byteOrder](#page-157-0) is not set, a byte order of [mostSignificant-](#page-164-0)[ByteFirst](#page-164-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized array. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10257]** d If [SomeipDataPrototypeTransformationProps](#page-199-2).[someip-](#page-199-3)[TransformationProps](#page-199-3).[sizeOfArrayLengthField](#page-157-5) defines the the data type for

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfAr-](#page-157-5)

<span id="page-75-1"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

76 of 224

the length field of a array, the data shall be:

• *uint8* if [sizeOfArrayLengthField](#page-157-5) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-157-5) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-157-5) equals 4

[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfAr-](#page-157-5)

<span id="page-75-0"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

• *uint8* if [sizeOfArrayLengthField](#page-157-5) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-157-5) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-157-5) equals 4

c*[\(RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

the next two subchapters.

77 of 224

**7.3.1.6.6 One-dimensional**

<span id="page-76-2"></span>In case of nested arrays, the same scheme applies.

be:

elements:

<span id="page-76-0"></span>**[SWS\_CM\_00260]** d If [TransformationPropsToServiceInterfaceEle](#page-215-0)[mentMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfArrayLength-](#page-157-5)[Field](#page-157-5) defines the the data type for the length field of a array, the data shall

<span id="page-76-1"></span>**[SWS\_CM\_10076]** d A array shall be serialized as the concatenation of the following

where the size of the length field shall be determined as specified by [ApSomeip-](#page-157-1)[TransformationProps](#page-157-1).[sizeOfArrayLengthField](#page-157-5) which applies to the array c

<span id="page-76-3"></span>**[SWS\_CM\_10234]** d A vector is represented in adaptive platform by an [Imple](#page-179-0)[mentationDataType](#page-179-0) with the category VECTOR and the attribute [dynamicArray-](#page-179-1)[SizeProfile](#page-179-1) **not** set. The payload is typed by the [ImplementationDataType](#page-179-0) referenced by [subElement](#page-179-2). Note that vectors are realized with dynamic sized arrays on SOME/IP level. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-76-4"></span>**[SWS\_CM\_10235]** d An array is represented in adaptive platform by an [Implemen](#page-179-0)[tationDataType](#page-179-0) with the category ARRAY. The payload is typed by the [Implemen](#page-179-0)[tationDataType](#page-179-0) referenced by [subElement](#page-179-2). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

**[SWS\_CM\_10222]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized array (without the size of the length field) into the length field. c

The layout of arrays is shown in [7.7](#page-77-3) and Figure [7.8](#page-77-4) where L\_1 and L\_2 denote the length in bytes. The serialization of one- and multi-dimensional arrays is described in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• the length indicator which holds the length (in bytes) of the following array

• the array which contains the serialized elements of the array

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

A one-dimensional arrays carries a number of elements of the same type.

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

E1,k\_2

n [byte]

<span id="page-77-3"></span>**Figure 7.7: One-dimensional arrays (Example)**

<span id="page-77-0"></span>**[SWS\_CM\_10070]** d A one-dimensional arrays shall be serialized by concatenating the arrays elements in order. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

<span id="page-77-1"></span>**[SWS\_CM\_10072]** d The serialization of multi-dimensional arrays shall happen in depth-first order. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

E1,k\_1

**Figure 7.8: Multi-dimensional arrays (Example)**

In case of multi-dimensional arrays, each array (serialized as SOME/IP array) needs to

Associative maps are modeled as [ApplicationAssocMapDataType](#page-158-0)s in the Manifest. As stated in the AUTOSAR Manifest Specification [\[4\]](#page-6-5) the "natural" language binding for C++ for an associative map is std::map<key\_type,value\_type> where key\_type is the data type used for the key of the a map element and value\_type is the data type for the value of a map element. Hereby key\_type and value\_type are derived from the [ApplicationAssocMapElement](#page-158-1) of the [key](#page-158-2) and the [value](#page-158-3)

— AUTOSAR CONFIDENTIAL —

n [byte]

<span id="page-77-4"></span>L\_1 [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

have its own length field. See L\_1 and L\_2 in Figure [7.8.](#page-77-4)

**…**

Element\_1

Length n

8,16 or 32 bit

*[RS\\_CM\\_00211\)](#page-16-1)*

Length n

8,16 or 32 bit

<span id="page-77-2"></span>respectively.

78 of 224

**7.3.1.6.7 Multi-dimensional**

L\_1

**7.3.1.6.8 Associative Maps**

element size e

Element\_a[1][j…k\_1]

**[SWS\_CM\_10261] Serialization of an associative map** d As far as serialization is concerned the serialized representation of an associative map shall consist of the fol-

• **Length field:** A length field describing the size of the associative map excluding

<span id="page-78-0"></span>**[SWS\_CM\_00262]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is set to a value equal to 0, no length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-157-1) is defined via [Someip-](#page-199-2)[DataPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3). c

<span id="page-78-3"></span>**[SWS\_CM\_10262] Insertion of an associative map length field** d If attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is set to a value greater 0, a length field shall be inserted in front of the serialized associative map for which the [ApSomeip-](#page-157-1)[TransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransforma](#page-199-2)[tionProps](#page-199-2).[someipTransformationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00204,](#page-14-0)*

<span id="page-78-4"></span>**[SWS\_CM\_10282]** d If attribute [SomeipDataPrototypeTransformation-](#page-199-2)[Props](#page-199-2).[someipTransformationProps](#page-199-3).[byteOrder](#page-157-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-78-1"></span>**[SWS\_CM\_00263]** d If attribute [TransformationPropsToServiceInter-](#page-215-0)

[rayLengthField](#page-157-5) is set to a value equal to 0 and attribute [SomeipDataPro](#page-199-2)[totypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfAr](#page-157-5)[rayLengthField](#page-157-5) is not set, no length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-78-2"></span>**[SWS\_CM\_00264]** d If attribute [TransformationPropsToServiceInter-](#page-215-0)

[rayLengthField](#page-157-5) is set to a value greater 0 and attribute [SomeipDataPro](#page-199-2)[totypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeOfAr](#page-157-5)[rayLengthField](#page-157-5) is not set, a length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfAr-](#page-157-5)

[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfAr-](#page-157-5)

lowing parts without any intermediate padding:

the length field itself in units of bytes.

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-78-5"></span>79 of 224

• **Elements:** The individual map elements themselves

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**[SWS\_CM\_10283]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransfor](#page-199-3)[mationProps](#page-199-3).[byteOrder](#page-157-0) is not set, the attribute [TransformationPropsToSer](#page-215-0)[viceInterfaceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byte-](#page-157-0)[Order](#page-157-0) shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-157-1) is defined via [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransfor](#page-199-3)[mationProps](#page-199-3). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-79-3"></span>**[SWS\_CM\_10267] Insertion of an associative map length field** d If attribute

[ping](#page-215-1).[transformationProps](#page-215-2).[sizeOfArrayLengthField](#page-157-5) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTransformation-](#page-199-3)[Props](#page-199-3).[sizeOfArrayLengthField](#page-157-5) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized associative map. c

**[SWS\_CM\_10284]** d If attribute [TransformationPropsToServiceInter](#page-215-0)[faceElementMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[byteOrder](#page-157-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-199-2).[someipTrans](#page-199-3)[formationProps](#page-199-3).[byteOrder](#page-157-0) is not set, a byte order of [mostSignificantByte-](#page-164-0)[First](#page-164-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative map. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

**[SWS\_CM\_10264] Size of the associative map length field** d If [SomeipDat](#page-199-2)[aPrototypeTransformationProps](#page-199-2).[someipTransformationProps](#page-199-3).[sizeO](#page-157-5)[fArrayLengthField](#page-157-5) defines the the data type for the length field of an associative

<span id="page-79-0"></span>**[SWS\_CM\_00265]** d If [TransformationPropsToServiceInterfaceEle](#page-215-0)[mentMappingSet](#page-215-0).[mapping](#page-215-1).[transformationProps](#page-215-2).[sizeOfArrayLength-](#page-157-5)[Field](#page-157-5) defines the the data type for the length field of an associative map, the data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[TransformationPropsToServiceInterfaceElementMappingSet](#page-215-0).[map-](#page-215-1)

<span id="page-79-4"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

• *uint8* if [sizeOfArrayLengthField](#page-157-5) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-157-5) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-157-5) equals 4

• *uint8* if [sizeOfArrayLengthField](#page-157-5) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-157-5) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-157-5) equals 4

<span id="page-79-2"></span>c*[\(RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-79-1"></span>*[RS\\_CM\\_00211\)](#page-16-1)*

shall be:

80 of 224

map, the data shall be:

**[SWS\_CM\_10265] Serialization of associative map elements** d The individual elements of the associative map shall be serialized as a sequence of key-value pairs without any *additonal* intermediate padding. Hereby the key attribute of an element shall be serialized first followed by the value attribute of this element. c*[\(RS\\_CM\\_00204,](#page-14-0)*

Table [7.2](#page-80-5) illustrates the serialized form of an exaple map consisting of 3 elements where each element consists of a key-value pair of type uint16 each. The [sizeO-](#page-157-5)

**Table 7.2: Example of a serialized associative map**

<span id="page-80-3"></span>**[SWS\_CM\_10266] Applicability of mandatory padding after variable length data elements** d Any mandatory padding after variable length data elements according to [TPS\_MANI\_03104] shall be applied after the serialized key attribute as well as after the value attribute in case the respective attributes is typed by a variable length data

Note: Adhering to [\[SWS\\_CM\\_10266\]](#page-80-3) is essential to ensure interoperability with the AUTOSAR classic platform where maps may be modelled as [ApplicationAr](#page-158-4)[rayDataType](#page-158-4) with a [dynamicArraySizeProfile](#page-158-5) of VSA\_LINEAR where each array element is an [ApplicationRecordDataType](#page-160-1) of variable length and thus

<span id="page-80-4"></span>**[SWS\_CM\_11000]** d The DDS network binding shall comply with the DDS Minimum Profile defined in [\[12\]](#page-6-13), the DDS Wire Interoperability protocol (RTPS) defined in [\[13\]](#page-6-14), and the DDS-XTYPES Minimal Programming Interface and Network Interoperability

<span id="page-80-2"></span>**[SWS\_CM\_11001] Mapping of OfferService method** d When instructed to offer a

• [\[SWS\\_CM\\_11002\]](#page-81-0) It shall assign a DDS Domain Participant to the Service In-

• [\[SWS\\_CM\\_11003\]](#page-81-1) It shall assign a DDS Topic and a DDS DataWriter to every [VariableDataPrototype](#page-217-3) defined in the [ServiceInterface](#page-196-0) in the role

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Service, the DDS Binding shall perform the following operations:

[TPS\_SYST\_02126] applies to the individual [ApplicationRecordElement](#page-160-2)s.

type. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

key0 value0 key1 value1 key2 value2

<span id="page-80-5"></span>[fArrayLengthField](#page-157-5) is set to 4 bytes.

length field = 12 Bytes

<span id="page-80-0"></span>**7.3.2 DDS Network binding**

<span id="page-80-1"></span>**7.3.2.1 Service Discovery**

stance.

[event](#page-196-1).

81 of 224

Profiles defined in [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204\)](#page-14-0)*

• [\[SWS\\_CM\\_11004\]](#page-81-2) It shall add the Service and Service Instance IDs to the DDS

<span id="page-81-0"></span>**[SWS\_CM\_11002] Assigning a DDS DomainParticipant to a Service Instance** d The DDS Binding shall assign a DDS DomainParticipant to every Service Instance. The configuration of the DomainParticipant is described in the

• The Domain ID of the DomainParticipant shall be derived from the Manifest, where the [ProvidedDdsServiceInstance](#page-187-1) element defines the [domainId](#page-187-2).

• The QoS Profile of the DomainParticipant shall be derived from the Manifest, where the [ProvidedDdsServiceInstance](#page-187-1) element defines the [qosProfile](#page-187-3).

. If the search is successful, the Service shall assign one of the Domain-

Before creating a new DomainParticipant, the DDS binding shall first look for existing DomainParticipants matching the configuration criteria specified above in the current

Participants found to the Service; otherwise, the Service shall create a new Domain-Participant according to the desired configuration. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0)*

**[SWS\_CM\_11003] Assigning a DDS Topic and a DDS DataWriter to every Event in the ServiceInterface** d The DDS binding shall assign a DDS Topic to every [event](#page-196-1) in the [ServiceInterface](#page-196-0) according to the mapping rules specified in [\[SWS\\_CM\\_11015\]](#page-85-3). Since these DDS Topics may already be available in the Domain-Participant assigned to the Service Instance (e.g., because a different Service Instance assigned to the same DomainParticipant may have created them), the service shall first look for existing Topics in the Domain Participant matching the required criteria. If the search is unsuccessful, the DomainParticipant shall create a new DDS Topic to repre-

Once all DDS Topics representing the [event](#page-196-1)s in the [ServiceInterface](#page-196-0) are ready for use, the DomainParticipant assigned to the Service Instance shall create one DDS DataWriter of the equivalent Topic per [event](#page-196-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0)*

**[SWS\_CM\_11004] Adding Service and Service Instance IDs to the DDS Domain Participant's USER\_DATA QoS Policy** d The binding implementation shall configure the USER\_DATA QoS Policy of the DDS DomainParticipant associated with the Service Instance to propagate the Service and Instance IDs using the native DDS discovery mechanisms defined in [\[13\]](#page-6-14). The USER\_DATA QoS Policy appends a user-defined value to the DomainParticipant's discovery messages. This information may be used by ara::com Clients and DDS native applications to identify a DomainParticipant as an

<span id="page-81-3"></span><sup>4</sup>The DDS APIs that provide the ability to find existing DomainParticipants search in the scope of the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

"ara::com DomainParticipant" that provides one or more Service Instances.

address space of the current process—only local DomainParticipants may be reused.

Domain Participant's USER\_DATA QoS Policy.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00101\)](#page-10-1)*

sent the [event](#page-196-1) as defined in [\[SWS\\_CM\\_11015\]](#page-85-3).

TPS\_ManifestSpecification:

process[4](#page-81-3)

<span id="page-81-1"></span>*[RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-81-2"></span>*[RS\\_CM\\_00101\)](#page-10-1)*

82 of 224

Service and Service Instance IDs shall be encoded in the USER\_DATA QoS Policy in

**<svcId>** is the Service Id derived from the Manifest, where the [DdsServiceInter-](#page-170-0)

**<svcInId>** is the Instance Id derived from the Manifest, where the [Provided-](#page-187-1)

Because a DomainParticipant may be associated with one or more Service Instances, the syntax specified above allows appending one or more <svcId>\_<svcInId> pairs

• If USER\_DATA QoS is empty, the binding implementation shall set it to

• Else, if USER\_DATA QoS is not empty, the binding implementation shall append the Service Id and Instance Id to the current value preceded by an ampersand

<span id="page-82-2"></span>**[SWS\_CM\_11005] Mapping of StopOfferService method** d When instructed to stop

QoS Policy of DDS DomainParticipant assigned to the Service Instance.

[terface](#page-196-0) created in previous calls to the OfferService() method.

• It shall remove the appropriate Service and Instance IDs from the USER\_DATA

• It shall remove all DDS DataWriters associated with [event](#page-196-1)s in the [ServiceIn-](#page-196-0)

<span id="page-82-0"></span>**[SWS\_CM\_11006] Mapping of FindService method** d When instructed to find remote

DDS binding shall create a new one as specified in [\[SWS\\_CM\\_11008\]](#page-83-0).

• [\[SWS\\_CM\\_11007\]](#page-82-1) It shall look for an existing DDS DomainParticipant capable of finding remote Services Instances. If such DomainParticipant does not exist, the

• [\[SWS\\_CM\\_11009\]](#page-83-1) It shall iterate the list of discovered remote DomainParticipants and look for those matching the filter criteria specified in the FindSer-

• It shall return a HandleType object for every DomainParticipant matching the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[DdsServiceInstance](#page-187-1) element defines the [serviceInstanceId](#page-187-4).

"ara.com://services/<svcId>\_<svcInId>[&<svcId>\_<svcInId>]\*"

[faceDeployment](#page-170-0) element defines the [serviceInterfaceId](#page-171-1).

"ara.com://services/<svcId>\_<svcInId>".

offering a Service, the DDS Binding perform the following operations:

Services, the DDS Binding shall perform the following operations:

symbol (i.e., "&<svcId>\_<svcInId>").

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-82-1"></span>c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00105\)](#page-11-1)*

vice() call.

filter criteria.

83 of 224

string format according to the following pattern:

Where:

to the USER\_DATA QoS:

**[SWS\_CM\_11007] Finding a DDS DomainParticipant suitable for performing client-side operations** d The DDS binding shall provide client-side methods with a DDS DomainParticipant capable of discovering and communicating with remote DDS DomainParticipants assigned to the requested Service Instance(s). The configuration

• The Domain ID of the DomainParticipant shall be derived from the Manifest, where the [RequiredDdsServiceInstance](#page-191-1) element defines the [domainId](#page-191-2).

• The QoS Profile of the DomainParticipant shall be derived from the Manifest, where the [RequiredDdsServiceInstance](#page-191-1) element defines the [qosProfile](#page-191-3).

<span id="page-83-0"></span>**[SWS\_CM\_11008] Creating a DDS DomainParticipant suitable for performing client-side operations** d To create a DomainParticipant capable of discovering and communicating with remote DDS DomainParticipants assigned to Service Instances, the binding implementation shall use the configuration parameters in the TPS\_ManifestSpecification described in [\[SWS\\_CM\\_11007\]](#page-82-1). c*[\(RS\\_CM\\_00204,](#page-14-0)*

**[SWS\_CM\_11009] Discovering remote Service Instances through DDS Domain-Participants** d DDS DomainParticipants are responsible for discovering remote Do-

To retrieve the list of discovered Service Instances, the DDS binding shall iterate first the list of remote DomainParticipants the DomainParticipant has discovered so far. This shall be done by calling read() on the DomainParticipant's built-in DataReader for the DCPSParticipant Topic. DCPSParticipant is a standard DDS Topic defined in [\[13\]](#page-6-14) that DomainParticipants use to inform other DomainParticipants of their presence in the network. Among other things, DCPSParticipant Topics propagate the DomainParticipant's USER\_DATA QOS Policy; therefore, these messages provide all the necessary information to identify remote DomainParticipants associated with

The DDS binding shall analyze the content of the USER\_DATA QoS of each remote DomainParticipant and return the list of remote DomainParticipants matching the fol-

If [requiredServiceInstanceId](#page-191-4) is set to "ANY", DomainParticipants whose USER\_DATA QoS matches the following pattern shall be added to the list of match-

Else, if [requiredServiceInstanceId](#page-191-4) is set to any value other than "ANY", Domain-Participants whose USER\_DATA QoS matches the following pattern shall be added to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the DomainParticipant is described in the TPS\_ManifestSpecification:

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

mainParticipants assigned to Service Instances.

<span id="page-83-1"></span>*[RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

the ara::com Service Instances.

"ara::com//services/.\*<svcId>.\*"

the list of matching DomainParticipants:

"ara::com//services/.\*<svcId>\_<reqSvcInId>.\*"

lowing criteria.

Where:

84 of 224

ing DomainParticipants:

**<svcId>** is the corresponding [serviceInterfaceId](#page-171-1).

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

<span id="page-84-1"></span>c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

new DomainParticipant is discovered.

<span id="page-84-2"></span>c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

mainParticipant.

to the specified instructions:

further action.

85 of 224

**<reqSvcInId>** is the corresponding [requiredServiceInstanceId](#page-191-4).

DDS binding shall create it as specified in [\[SWS\\_CM\\_11008\]](#page-83-0).

assigned to a matching Service Instance is discovered.

<span id="page-84-0"></span>**[SWS\_CM\_11010] Mapping of StartFindService method** d When instructed to start a continuous service search, the DDS Binding shall perform the following operations:

• [\[SWS\\_CM\\_11007\]](#page-82-1) It shall look for an existing DDS DomainParticipant capable of finding remote Service Instances. If such DomainParticipant does not exist, the

• [\[SWS\\_CM\\_11011\]](#page-84-1) It shall define a DDS BuiltinParticipantListener capable of calling the given FindServiceHandler every time a remote DomainParticipant

• [\[SWS\\_CM\\_11012\]](#page-84-2) It shall bind the defined BuiltinParticipantListener to the Do-

**[SWS\_CM\_11011] Defining a DDS BuiltinParticipantListener** d The DDS Binding implementation shall define a BuiltinParticipantListener class to handle notifications whenever a remote DomainParticipant is discovered. This class shall derive from the standard DataReaderListener class [\[12\]](#page-6-13), specifying that the datatype of the samples to be handled is ParticipantBuiltinTopicData—the datatype associated with the built-in DataReader for samples of DCPSParticipant Topic [\[13\]](#page-6-14).

BuiltinParticipantListener shall implement the following methods according

• A Constructor that takes as a parameter references to a FindServiceHandler and a [requiredServiceInstanceId](#page-191-4). These references shall be stored in member variables so that they can be used by subsequent executions of on\_data\_available()—which is the method the listener calls every time a

• An on\_data\_available() method that calls FindServiceHandler using the value of the member variable [requiredServiceInstanceId](#page-191-4). If the returned ServiceHandleContainer contains more than one element, on\_data\_available() shall invoke FindServiceHandler and pass the container as a parameter; otherwise the method shall return and perform no

**[SWS\_CM\_11012] Binding a BuiltinParticipantListener to a DDS DomainParticipant** d To bind a BuiltinParticipantListener to a DDS DomainParticipant, the DDS binding implementation shall create a new BuiltinParticipantListener object (see [\[SWS\\_CM\\_11011\]](#page-84-1)) passing FindServiceHandler and [requiredServiceInstanceId](#page-191-4) to the listener's constructor. Then ser-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

vice shall then bind the newly created listener to the DomainParticipant using the set\_listener() method with StatusMask = DATA\_AVAILABLE\_STATUS[5](#page-85-5)

**[SWS\_CM\_11013] Mapping of StopFindService method** d When instructed to stop a continuous service search initiated by a previous call to StartFindService(), the

• [\[SWS\\_CM\\_11007\]](#page-82-1) It shall look for an existing DDS DomainParticipant capable of finding remote Service Instances. If such DomainParticipant does not exist,

• [\[SWS\\_CM\\_11014\]](#page-85-2) It shall unbind the BuiltinParticipantListener from

.

<span id="page-85-2"></span>**[SWS\_CM\_11014] Unbinding a BuiltinParticipantListener from a DDS Domain-Participant** d When instructed to unbind a BuiltinParticipantListener from a DDS DomainParticipant, the DDS binding implementation service shall invoke the DomainParticipant's set\_listener() method to disable the listener. In that case, set\_listener() shall be called with a NULL listener parameter and StatusMask

<span id="page-85-3"></span>**[SWS\_CM\_11015] Mapping Events to DDS Topics** d The DDS binding shall map every [VariableDataPrototype](#page-217-3) defined in the [ServiceInterface](#page-196-0) in the role [event](#page-196-1)

• The Topic Name shall be derived from the Manifest, where the [DdsEventDe-](#page-170-1)

• The Topic Datatype shall be defined as specified in [\[SWS\\_CM\\_11008\]](#page-83-0), and shall

<span id="page-85-4"></span>**[SWS\_CM\_11016] DDS Topic datatype definition** d The datatype of a DDS Topic representing an Event shall be constructed according to the following IDL definition[7](#page-85-7)

<span id="page-85-5"></span><sup>5</sup>Note that the syntax of set\_listener() and StatusMask is described in terms of the DDS Platform-Independent Model specified in [\[12\]](#page-6-13). Different Platform-Specific Mappings, such as the DDS-

<span id="page-85-6"></span><sup>6</sup>Note that with the behavior specified for FindService() and StartFindService()—the only methods capable of creating DomainParticipants—guarantees that the DomainParticipant used by sub-

<span id="page-85-7"></span><sup>7</sup>DDS types are often defined in OMG IDL [\[16\]](#page-6-17), which provides a standard language-independent

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

to a DDS Topic. The equivalent DDS Topic shall be configured as follows:

CPP-PSM specified in [\[15\]](#page-6-16), map these concepts into more language-friendly constructs.

sequent calls to StartFindService() and StopFindService() will be the same.

be registered by under the equivalent datatype's name.

StopFindService() shall return and perform no further action.

<span id="page-85-1"></span>*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

DDS Binding shall perform the following operations:

the retrieved DDS DomainParticipant[6](#page-85-6)

= STATUS\_MASK\_NONE. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200\)](#page-11-0)*

[ployment](#page-170-1) element defines the [topicName](#page-170-2).

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200\)](#page-11-0)*

<span id="page-85-0"></span>**7.3.2.2 Handling Events**

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201\)](#page-12-0)*

format to represent datatypes and interfaces.

86 of 224

<sup>1</sup> **struct** <eventTypeName>EventType { <sup>2</sup> @key uint16 instance\_id;

AUTOSAR AP Release 18-03

. c

:

<sup>3</sup> @external <eventTypeName> data;

**<eventTypeName>** is the short name for the [type](#page-162-5) of the [VariableDataPro-](#page-217-3)

**instance\_id** is a @key member of the type, which identifies all samples with the

**data** is a reference (per language mapping of the @external annotation) to the ac-

<span id="page-86-2"></span>**[SWS\_CM\_11017] Mapping of Send method** d When instructed to send an event message, the DDS Binding shall construct a new sample of the equivalent DDS Topic

• The Instance Id field (instance\_id) shall be derived from the Manifest, where the [ProvidedDdsServiceInstance](#page-187-1) element defines the [serviceInstan-](#page-187-4)

• The Data field (data) shall point to the data input parameter of the Send()

That sample shall be then passed as a parameter to the write() method of the DDS DataWriter associated with the [event](#page-196-1), which shall serialize the sample and publish it

<span id="page-86-0"></span>**[SWS\_CM\_11018] Mapping of Subscribe method** d When instructed to create a sub-

• [\[SWS\\_CM\\_11019\]](#page-86-1) It shall create a DDS DataReader to handle the subscription.

• It shall save the value of policy in a member variable for subsequent calls to

• It shall create a SampleContainer (see [\[SWS\\_CM\\_00307\]](#page-108-3)) in a member vari-

<span id="page-86-1"></span>**[SWS\_CM\_11019] Creating a DDS DataReader for event subscription** d The DDS binding shall create DDS DataReaders for Topics associated with the [event](#page-196-1)s (see

• DataReaderQos shall be set as specified in the Manifest, where the [DdsEvent-](#page-170-1)[Deployment](#page-170-1) element defines the qosProfile that shall be used. To configure

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

over DDS as specified in section [7.3.2.3.](#page-90-0) c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201\)](#page-12-0)*

scription to an event, the DDS binding shall perform the following operations:

able to store references to the DataReader's internal cache.

The binding implementation shall create the DataReader as follows:

tual value of the [event](#page-196-1), which shall be constructed and encoded as specified in

same instance\_id as samples of the same Topic Instance.

[totype](#page-217-3) defined in the [ServiceInterface](#page-196-0) in the role [event](#page-196-1). That is, event.type.swDataDefProps.implementationDataType.shortName.

<sup>4</sup> };

section [7.3.2.3.](#page-90-0)

[ceId](#page-187-4).

method.

Update().

87 of 224

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00103\)](#page-11-2)*

[\[SWS\\_CM\\_11015\]](#page-85-3)) as described below.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201\)](#page-12-0)*

datatype (see [\[SWS\\_CM\\_11016\]](#page-85-4)) as follows:

Where:

the DataReader's cache size according to the cacheSize specified in the Subscribe() method call, the value of the DataReader's HISTORY QoS specified

• Listener shall be an instance of the DataReaderListener class specified in

<span id="page-87-0"></span>**[SWS\_CM\_11020] Defining a DDS DataReaderListener** d The DDS Binding implementation shall define a DataReaderListener class capable of handling notification when a new sample is received and/or when the matched status of the subscription changes. This class shall derive from the standard DataReaderListener class [\[12\]](#page-6-13), specifying that the samples to be handled are of the Topic datatype specified in

The DataReaderListener shall implement the following methods according to the

• A Constructor that initializes two member variables that hold references to an EventReceiveHandler and a SubscriptionStateChangeHandler.

• An on\_data\_available() method that calls the EventReceiveHandler if it

• An on\_subscription\_matched() method that calls GetSubscription-State() and passes the resulting SubscriptionState to Subscription-

• A event\_receive\_handler() method that takes as an input parameter a reference to an EventReceiveHandler and updates the member variable holding

• A subscription\_state\_change\_handler() method that takes as an input parameter a reference to a SubscriptionStateChangeHandler and updates the member variable holding a reference to a SubscriptionStateChange-

a reference to an EventReceiveHandler to point to the input parameter.

<span id="page-87-1"></span>**[SWS\_CM\_11021] Mapping of Unsubscribe method** d When instructed to unsubscribe from a service event, the DDS binding shall call the Clear() method and delete

<span id="page-87-2"></span>**[SWS\_CM\_11022] Mapping of GetSubscriptionState method** d When instructed to provide the subscription state, the DDS binding shall call the DataReader's get\_subscription\_matched\_status() method. If the total\_count attribute of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the DataReader associated with the [event](#page-196-1). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00104\)](#page-11-3)*

has been set and there are valid samples in the DataReader's cache.

in qosProfile shall be overridden as follows:

**–** history.depth = <cacheSize>

StateChangeHandler if it has been set.

Handler to point to the input parameter.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00103\)](#page-11-2)*

88 of 224

• StatusMask shall be set to STATUS\_MASK\_NONE.

[\[SWS\\_CM\\_11020\]](#page-87-0).

[\[SWS\\_CM\\_11016\]](#page-85-4).

specified instructions:

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00103\)](#page-11-2)*

**–** history.kind = KEEP\_LAST\_HISTORY\_QOS

the resulting SubscriptionMatchedStatus is greater than zero, GetSubscriptionState() shall return SubscriptionState = kSubscribed, otherwise it shall return SubscriptionState = kSubscriptionPending. c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-88-0"></span>**[SWS\_CM\_11023] Mapping of Update method** d When instructed to update, the DDS binding shall evaluate the value of member variable that indicates whether the subscrip-

• If policy = kLastN, the method shall perform a take() on the DataReader.

• If policy = kNewestN, the method shall perform a read() on the

If the Update() method was invoked with a FilterFunction, it shall be translated into an equivalent DDS QueryConditon, which shall be passed to the corresponding

After calling read() or take(), the binding implementation shall clear the Sample-Container and populate it with a reference to every valid sample in the DataReader's

<span id="page-88-1"></span>**[SWS\_CM\_11024] Mapping of GetCachedSamples method** d When instructed to return the cached samples, the binding implementation shall return a constant reference to the SampleContainer member variable with references to the DataReader's

**[SWS\_CM\_11025] Mapping of SetReceiveHandler method** d When instructed to register an EventReceiveHandler, the binding implementation shall perform the

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the event\_receive\_handler() method to instruct the listener to invoke the new EventReceiveHandler whenever there is data available.

• It shall update the DataReader's listener by calling set\_listener() with lis-

DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

— AUTOSAR CONFIDENTIAL —

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIPTION\_MATCHED\_STATUS, set it to

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tener equal to the new listener object and StatusMask set as follows:

tion was created with kLastN or kNewestN EventCacheUpdatePolicy.

*[RS\\_CM\\_00106\)](#page-11-4)*

DataReader.

read() or take() call.

following operations:

method.

89 of 224

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00202\)](#page-13-1)*

<span id="page-88-2"></span>cache. c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00202\)](#page-13-1)*

cache.

<span id="page-89-1"></span>**[SWS\_CM\_11026] Mapping of UnsetReceiveHandler method** d When instructed to unregister an EventReceiveHandler, the binding implementation shall perform the

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the event\_receive\_handler() method to unset the internal EventReceiveHandler that is called whenever there is data available (i.e., set

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set

<span id="page-89-0"></span>**[SWS\_CM\_11027] Mapping of SetSubscriptionStateHandler method** d When instructed to register a SubscriptionStateChangeHandler, the binding implemen-

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the subscription\_state\_change\_handler() method to instruct the listener to invoke the new SubscriptionStateChangeHandler

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

whenever there is a change in the SubscriptionMatchedStatus.

tener equal to the new listener object and StatusMask set as follows:

tener equal to the new listener object and StatusMask set as follows:

DATA\_AVAILABLE\_STATUS, set it to STATUS\_MASK\_NONE.

it to SUBSCRIPTION\_MATCHED\_STATUS.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203\)](#page-13-0)*

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00203\)](#page-13-0)*

method.

90 of 224

tation shall perform the following operations:

TION\_MATCHED\_STATUS.

following operations:

method.

it to NULL).

<span id="page-90-2"></span>**[SWS\_CM\_11028] Mapping of UnsetSubscriptionStateHandler method** d When instructed to unregister a SubscriptionStateChangeHandler, the binding imple-

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the subscription\_state\_change\_handler() method to instruct the listener to unset the internal SubscriptionStateChangeHandler that is called whenever there is a change in the SubscriptionMatchedSta-

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set

tener equal to the new listener object and StatusMask set as follows:

SCRIPTION\_MATCHED\_STATUS, set it to STATUS\_MASK\_NONE.

<span id="page-90-3"></span>**[SWS\_CM\_10040]** d The serialization of the payload shall be done according to the DDS standard serialization rules defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0)*

<span id="page-90-1"></span>**[SWS\_CM\_11041]** d Basic datatypes shall be serialized according to the standard serialization rules for the equivalent DDS PRIMITIVE\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). Table [7.3](#page-90-4) provides the equivalent DDS PRIMITIVE\_TYPEs for the [SwBaseType](#page-208-5)s

defined in [\[9\]](#page-6-10). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00102\)](#page-10-2)*

uint8 Byte Shall be encoded as a Byte type (opaque 8-bit type).

sint8 Byte Shall be encoded as a Byte type (opaque 8-bit type).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00106\)](#page-11-4)*

method.

tus.

*[RS\\_CM\\_00201\)](#page-12-0)*

mentation shall perform the following operations:

to DATA\_AVAILABLE\_STATUS.

it to DATA\_AVAILABLE\_STATUS.

c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00106\)](#page-11-4)*

<span id="page-90-0"></span>**7.3.2.3 Serialization of Payload**

**7.3.2.3.1 Basic Datatypes**

boolean Boolean

uint16 UInt16 uint32 UInt32 uint64 UInt64

91 of 224

<span id="page-90-4"></span>**Type DDS Type Remark**

**Table 7.3: [SwBaseType](#page-208-5)s supported for serialization**

<span id="page-91-0"></span>**[SWS\_CM\_11042]** d Enumeration datatypes shall be serialized according to the standard serialization rules for DDS ENUM\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c

<span id="page-91-1"></span>**[SWS\_CM\_11043]** d Structured datatypes shall be serialized according to the standard serialization rules for DDS STRUCT\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c

<span id="page-91-2"></span>**[SWS\_CM\_11044] Serialization of Strings of [baseTypeSize](#page-163-2) 8** d An [Implementa](#page-179-0)[tionDataType](#page-179-0) of [category](#page-178-0) STRING where the [baseTypeSize](#page-163-2) is set to a value of 8 shall be serialized according to the standard serialization rules for DDS STRING\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1)*

<span id="page-91-3"></span>**[SWS\_CM\_11045] Serialization of Strings of [baseTypeSize](#page-163-2) 16** d An [Imple](#page-179-0)[mentationDataType](#page-179-0) of [category](#page-178-0) STRING where the [baseTypeSize](#page-163-2) is set to a value of 16 shall be serialized according to the standard serialization rules for DDS WSTRING\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0)*

<span id="page-91-4"></span>**[SWS\_CM\_11046] Serialization of [ImplementationDataType](#page-179-0) of [category](#page-178-0) VEC-TOR** d An [ImplementationDataType](#page-179-0) of [category](#page-178-0) VECTOR shall be serialized according to the standard serialization rules for DDS SEQUENCE\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-91-5"></span>**[SWS\_CM\_11047] Serialization of [ImplementationDataType](#page-179-0) of [category](#page-178-0) AR-RAY** d An [ImplementationDataType](#page-179-0) of [category](#page-178-0) ARRAY shall be serialized ac-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

sint16 Int16 sint32 Int32 sint64 Int64 float32 Float32 float64 Float64

**7.3.2.3.4 Strings**

*[RS\\_CM\\_00211\)](#page-16-1)*

92 of 224

*[RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

**7.3.2.3.5 Vectors and Arrays**

**7.3.2.3.2 Enumeration Datatypes**

**7.3.2.3.3 Structured Datatypes (structs)**

cording to the standard serialization rules for DDS ARRAY\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0) [RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

<span id="page-92-2"></span>**[SWS\_CM\_11048]** d Associative maps shall be serialized according to the standard serialization rules for DDS MAP\_TYPE defined in section 7.4.3.5 of [\[14\]](#page-6-15). c*[\(RS\\_CM\\_00204,](#page-14-0)*

In the following chapter the behavior according to the meta model of access control

1. Communication between two applications must be realized by using ara::com

<span id="page-92-5"></span>**[SWS\_CM\_90004] Process separation of network and language binding for access control** d The application with the language binding part of proxies and the network binding part of proxies shall be located in different processes. c*[\(RS\\_SEC\\_03003,](#page-20-6)*

**[SWS\_CM\_90001] Restrictions on executing methods** d The invocation of a method by an application shall be executed depending the value of [ClientComSpec](#page-165-1).[client-](#page-165-2)[Capability](#page-165-2). From a temporal perspective the enforcement of the capability shall take place between the invocation of one of the following methods and invocation of the continuation registered with then() (see [\[SWS\\_CM\\_00331\]](#page-115-2)) or the access to result of the Future (via the get() method (see [\[SWS\\_CM\\_00326\]](#page-114-0))) returned by these methods:

• the function call operator (operator()) of the respective Method class (see

• the Set() method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-155-3))

• the Get() method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-155-4))

A failure of the capability enforcement (i.e., an invocation without appropriate capability modeling) shall be signaled by throwing an [Unchecked Exception](#page-137-4). c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following assumptions have to be held true to realize access control:

2. Process separation as defined in [\[SWS\\_CM\\_90004\]](#page-92-5)

<span id="page-92-4"></span>*[\(RS\\_SEC\\_03002,](#page-20-9) [RS\\_SEC\\_03008,](#page-20-10) [RS\\_SEC\\_03010\)](#page-20-11)*

interfaces Communication Management to enable access control.

**7.3.2.3.6 Associative Maps**

<span id="page-92-0"></span>**7.4 Security**

<span id="page-92-1"></span>**7.4.1 Access Control**

<span id="page-92-3"></span>*[RS\\_SEC\\_03005,](#page-20-7) [RS\\_SEC\\_05019\)](#page-20-8)*

[\[SWS\\_CM\\_00196\]](#page-152-5))

93 of 224

*[RS\\_CM\\_00201,](#page-12-0) [RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00211\)](#page-16-1)*

and secure communication shall be described.

**[SWS\_CM\_90002] Restrictions on sending events** d Sending an event by an application shall be enabled depending on the the value of [SenderComSpec](#page-193-0).[senderCa](#page-194-1)[pability](#page-194-1). From a temporal perspective the enforcement of the capability shall take

• the Send() method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-143-4))

• the Update() method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-147-4))

A failure of the capability enforcement (i.e., the triggering of an event without appropriate capability modeling) shall cause the event to be dropped silently. c

**[SWS\_CM\_90003] Restrictions on receiving events** d Subscribing to event notifications shall be enabled depending on the value of [ReceiverComSpec](#page-189-3).[receiverCa](#page-190-0)[pability](#page-190-0). From a temporal perspective the enforcement of the capability shall take

• the Subscribe() method of the respective Event class (see

A failure of the capability enforcement (i.e., the subscription to an event without appropriate capability modeling) shall cause the subscription to the event to be dropped

In case of [\[SWS\\_CM\\_90002\]](#page-92-4) and [\[SWS\\_CM\\_90003\]](#page-93-2) dropping data, the application

A logging facility for security events is currently not defined in the AUTOSAR Adaptive Platform. Logging violations of access restrictions according to [\[SWS\\_CM\\_90001\]](#page-92-3), [\[SWS\\_CM\\_90002\]](#page-92-4) and [\[SWS\\_CM\\_90003\]](#page-93-2) is up to the implementation or specific ECU

SOME/IP communication can be transported via TCP and UDP. Therefore different security mechanism have to be available to secure the SOME/IP communication. The

SOME/IP supports one-to-many (unicast) and many-to-many (multicast) communication paradigms. These paradigms may switch at runtime for events (see [multicast-](#page-203-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

place after the invocation of the following method:

<span id="page-93-2"></span>*[\(RS\\_SEC\\_03002,](#page-20-9) [RS\\_SEC\\_03008,](#page-20-10) [RS\\_SEC\\_03010\)](#page-20-11)*

place after the invocation of the following method:

silently. c*[\(RS\\_SEC\\_03002,](#page-20-9) [RS\\_SEC\\_03008,](#page-20-10) [RS\\_SEC\\_03010\)](#page-20-11)*

[\[SWS\\_CM\\_00141\]](#page-150-2))

<span id="page-93-0"></span>**7.4.2 Secure Communication**

following security protocols are currently supported:

Note:

projects.

will not be notified.

<span id="page-93-1"></span>**7.4.2.1 SOME/IP**

• DTLS

• SecOC

[Threshold](#page-203-1)).

94 of 224

It is therefore important to be aware of the limitations of the secure channel approach:

<span id="page-94-0"></span>**[SWS\_CM\_90101] Secure channel creation** d The Communication Management software shall create secure channels according to the input for all [SecureComProps](#page-193-1) referenced by [ServiceInterfaceElementSecureComConfig](#page-197-4) in the role [secure-](#page-198-0)[ComProps](#page-198-0). Secure channels may be shared for multiple communication by multiplex-

<span id="page-94-1"></span>**[SWS\_CM\_90102] Using secure channels** d All communication triggered by a Skeleton or Proxy shall be sent via the respective secure channel according to the input. The appropriate secure channel is identified by examining the role [secure-](#page-198-0)[ComProps](#page-198-0) of [ServiceInterfaceElementSecureComConfig](#page-197-4) for the [Adaptive-](#page-156-2)[PlatformServiceInstance](#page-156-2) referencing the [ServiceInterfaceDeployment](#page-197-0) in

The following configuration in the [ServiceInterfaceElementSecureComConfig](#page-197-4)

The roles [methodCall](#page-198-1) and [methodReturn](#page-198-2) identify the method(s) that shall

The role [event](#page-197-5) identifies the event(s) that shall be sent using the referenced

The roles [fieldNotifier](#page-198-3), [getterCall](#page-198-4), [getterReturn](#page-198-5), [setterCall](#page-198-6) and [setterReturn](#page-198-7) identify the event and method(s) that shall be sent using the

The actual secure channel to be created is determined by the concrete sub-class of

**[SWS\_CM\_90103] TLS secure channel for methods using reliable transport** d A

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

A [TlsSecureComProps](#page-214-0) instance is referenced in the role [secureComProps](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respective method

<span id="page-94-2"></span>A (D)TLS secure channel may provide authenticity, integrity and confidentiality.

multicast communication and SecOC does not offer confidentiality.

If events are transported using UDP and may be sent using multicast, they cannot be guaranteed confidential due to the fact that only SecOC can be used to secure

• **Confidentiality of events**

ing the communication. c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

be sent using the referenced secure channel.

the role [serviceInterface](#page-156-1).

is applicable:

• **Methods**

• **Events**

• **Fields**

secure channel.

referenced secure channel.

c*[\(RS\\_SEC\\_04001,](#page-20-12) [RS\\_SEC\\_04003\)](#page-20-13)*

the [SecureComProps](#page-193-1) base-class.

• **secureComProps**

95 of 224

TLS secure channel shall be created and used if:

The [transportProtocol](#page-202-0) of the associated [SomeipMethodDeployment](#page-202-2) in-

A [TlsSecureComProps](#page-214-0) instance is referenced in the role [secureComProps](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respective method

The [transportProtocol](#page-202-0) of the associated [SomeipMethodDeployment](#page-202-2) in-

A [TlsSecureComProps](#page-214-0) instance is referenced in the role [secureComProps](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respective event

The [transportProtocol](#page-200-3) of the associated [SomeipEventDeployment](#page-200-0) in-

A [TlsSecureComProps](#page-214-0) instance is referenced in the role [secureComProps](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respective event

The [transportProtocol](#page-200-3) of the associated [SomeipEventDeployment](#page-200-0) in-

The current number of subscriptions is below the configured [multicast-](#page-203-1)[Threshold](#page-203-1) in an [SomeipProvidedEventGroup](#page-203-0) referencing the associated

<span id="page-95-3"></span>**[SWS\_CM\_90107] TLS secure channel for fields** d The requirements [\[SWS\\_CM\\_90103\]](#page-94-2), [\[SWS\\_CM\\_90104\]](#page-95-0), [\[SWS\\_CM\\_90105\]](#page-95-1) and [\[SWS\\_CM\\_90106\]](#page-95-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-95-2"></span>**[SWS\_CM\_90106] DTLS secure channel for events using unreliable transport** d A

<span id="page-95-1"></span>**[SWS\_CM\_90105] TLS secure channel for events using reliable transport** d A TLS

<span id="page-95-0"></span>**[SWS\_CM\_90104] DTLS secure channel for methods using unreliable transport**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **multicastThreshold**

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

96 of 224

stance has the value "udp"

stance has the value "tcp"

DTLS secure channel shall be created and used if:

[SomeipEventDeployment](#page-200-0) in the role [eventGroup](#page-203-3).

stance has the value "udp"

secure channel shall be created and used if:

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

stance has the value "tcp"

d A DTLS secure channel shall be created and used if:

apply to fields in the same manner, since fields are a composition of methods and

**[SWS\_CM\_90108] SecOC secure channel for methods** d A SecOC secure channel

<span id="page-96-1"></span>**[SWS\_CM\_90109] SecOC secure channel for events** d A SecOC secure channel

<span id="page-96-2"></span>**[SWS\_CM\_90110] SecOC secure channel for fields** d The requirements [\[SWS\\_CM\\_90108\]](#page-96-0) and [\[SWS\\_CM\\_90109\]](#page-96-1) apply to fields in the same manner, since

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

fields are a composition of methods and events. c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

A [SecOcSecureComProps](#page-193-2) instance is referenced in the role [secureCom-](#page-198-0)[Props](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respec-

A [SecOcSecureComProps](#page-193-2) instance is referenced in the role [secureCom-](#page-198-0)[Props](#page-198-0) by a [ServiceInterfaceElementSecureComConfig](#page-197-4) for the respec-

<span id="page-96-0"></span>A SecOC secure channel may provide authenticity and integrity.

events. c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

shall be created and used if:

• **secureComProps**

shall be created and used if:

• **secureComProps**

tive event.

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

97 of 224

tive method

c*[\(RS\\_SEC\\_04001\)](#page-20-12)*

<span id="page-97-0"></span>**8 Communication API specification**

This chapter describes the header files of the ara::com API.

specific for a header file are described in own sub-chapters.

The so-called input for the header files are the AUTOSAR metamodel classes within the [ServiceInterface](#page-196-0) description, as defined in the AUTOSAR Adaptive Method-

The following requirements are applicable for all header files; requirements which are

The required folder structure for the ARA public header files is defined by [SWS\_AP\_00001] in AUTOSAR SWS General [\[18\]](#page-7-3). This applies to the *Types header file*, but the folder structure for the *Service header file*s, *Common header file*s, and the

**[SWS\_CM\_01020] Folder structure** d The *Service header file*s defined by [\[SWS\\_CM\\_01002\]](#page-97-4), the *Common header file*s defined by [\[SWS\\_CM\\_01012\]](#page-100-2), and the *Implementation Types header file*s defined by [\[SWS\\_CM\\_10373\]](#page-102-2) shall be located

<folder> is the start folder for the ara::com header files specific for a project or plat-

<namespace[0]> ... <namespace[n]> are the namespace names as defined

The *Service header file*s are the central definition of the ara::com API and any associated data structures that are required by the AdaptiveApplication software components

**[SWS\_CM\_01002] Service header files existence** d The communication management shall provide one *Proxy header file* and one *Skeleton header file* for each [Ser](#page-196-0)[viceInterface](#page-196-0) defined in the input by using the file name <name>\_proxy.h for the *Proxy header file* and <name>\_skeleton.h for the *Skeleton header file*, where <name> is the [ServiceInterface](#page-196-0).[shortName](#page-190-1) converted to lower-case letters. c

<span id="page-97-5"></span>**[SWS\_CM\_01004] Inclusion of common header file** d The *Proxy* and *Skeleton*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-97-6"></span>*Implementation Types header file*s is derived from the namespace hierarchy.

<folder>/<namespace[0]>/<namespace[1]>/.../<namespace[n]>/

in [\[SWS\\_CM\\_01005\]](#page-98-0) and [\[SWS\\_CM\\_10375\]](#page-102-4). c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-97-1"></span>**8.1 C++ language binding**

<span id="page-97-2"></span>**8.1.1 API Header files**

ology Specification [\[17\]](#page-7-2).

within the folder:

where:

form vendor,

*[\(RS\\_CM\\_00001\)](#page-10-3)*

98 of 224

<span id="page-97-3"></span>**8.1.1.1 Service header files**

<span id="page-97-4"></span>to use the communication management.

*header file* shall include the *Common header file*:

where <name> is the the [ServiceInterface](#page-196-0).[shortName](#page-190-1) converted to lower-case

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-98-0"></span>**[SWS\_CM\_01005] Namespace of Service header files** d Based on the [symbol](#page-182-1) attributes of the ordered [SymbolProps](#page-214-1) aggregated by [PortInterface](#page-186-0) in role [name-](#page-186-1)

define the name space unique, e.g. by using the company domain name.

[space](#page-186-1), the C++ namespace of the *Service header file* shall be: <sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>6</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>8</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>9</sup> } // namespace <ServiceInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-10-4)*

Starting from the innermost namespace as defined by [\[SWS\\_CM\\_01005\]](#page-98-0), there are additional C++ namespaces for the proxy or the skeleton and for the events and methods. These namespaces are used for the declarations and definitions as described in

**[SWS\_CM\_01006] Service skeleton namespace** d The C++ namespace for a specific

<span id="page-98-2"></span>**[SWS\_CM\_01007] Service proxy namespace** d The C++ namespace for a specific

<span id="page-98-3"></span>**[SWS\_CM\_01009] Service events namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of events within the namespace

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

defined by [\[SWS\\_CM\\_01006\]](#page-98-1) and [\[SWS\\_CM\\_01007\]](#page-98-2) respectively:

<sup>1</sup> **#include** "<name>\_common.h"

letters. c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<sup>3</sup> namespace <...> {

<sup>7</sup> } // namespace <...>

service skeleton class shall be: <sup>1</sup> namespace skeleton {

<sup>3</sup> } // namespace skeleton

service proxy class shall be: <sup>1</sup> namespace proxy {

<sup>3</sup> } // namespace proxy

<sup>1</sup> namespace events {

<sup>3</sup> } // namespace events

<sup>5</sup> ...

<span id="page-98-1"></span>chapter [8.1.3.](#page-141-0)

<sup>2</sup> ...

<sup>2</sup> ...

<sup>2</sup> ...

99 of 224

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

<span id="page-99-0"></span>**[SWS\_CM\_01015] Service methods namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of methods within the namespace

<span id="page-99-1"></span>**[SWS\_CM\_01031] Service fields namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of fields within the namespace defined

<span id="page-99-2"></span>**[SWS\_CM\_10351] Service application errors** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of application errors within the name-

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-98-0), [\[SWS\\_CM\\_01006\]](#page-98-1), [\[SWS\\_CM\\_01009\]](#page-98-3), and [\[SWS\\_CM\\_10351\]](#page-99-2), the namespace

space defined by [\[SWS\\_CM\\_01006\]](#page-98-1) and [\[SWS\\_CM\\_01007\]](#page-98-2) respectively:

<sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>17</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>19</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>20</sup> } // namespace <ServiceInterface.namespace[0].symbol>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

by [\[SWS\\_CM\\_01006\]](#page-98-1) and [\[SWS\\_CM\\_01007\]](#page-98-2) respectively:

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

<sup>2</sup> ...

<sup>2</sup> ...

<sup>2</sup> ...

6

10

14 <sup>15</sup> ...

100 of 224

<sup>8</sup> ...

<sup>12</sup> ...

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

<sup>3</sup> namespace <...> {

<sup>5</sup> namespace skeleton{

<sup>7</sup> namespace events {

<sup>9</sup> } // namespace events

<sup>13</sup> } // application\_errors

<sup>16</sup> } // namespace skeleton

<sup>18</sup> } // namespace <...>

<sup>11</sup> namespace application\_errors {

defined by [\[SWS\\_CM\\_01007\]](#page-98-2): <sup>1</sup> namespace methods {

<sup>3</sup> } // namespace methods

<sup>1</sup> namespace fields {

<sup>3</sup> } // namespace fields

c*[\(RS\\_CM\\_00002,](#page-10-4) [RS\\_CM\\_00216\)](#page-19-7)*

<sup>1</sup> namespace application\_errors {

<sup>3</sup> } // namespace application\_errors

hierarchy in the *Skeleton header file* looks like:

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-98-0), [\[SWS\\_CM\\_01007\]](#page-98-2), [\[SWS\\_CM\\_01009\]](#page-98-3), [\[SWS\\_CM\\_01015\]](#page-99-0), and [\[SWS\\_CM\\_10351\]](#page-99-2),

the namespace hierarchy in the *Proxy header file* looks like:

<sup>3</sup> namespace <...> {

<sup>5</sup> namespace proxy{

<sup>7</sup> namespace events {

<sup>11</sup> namespace methods {

<sup>15</sup> namespace fields {

<sup>9</sup> } // namespace events

<sup>13</sup> } // namespace methods

<sup>17</sup> } // namespace fields

<sup>21</sup> } // application\_errors

<sup>24</sup> } // namespace proxy

<sup>26</sup> } // namespace <...>

<span id="page-100-0"></span>**8.1.1.2 Common header file**

<span id="page-100-1"></span>*files* need to be included.

<span id="page-100-3"></span>c*[\(RS\\_CM\\_00001\)](#page-10-3)*

101 of 224

include the *Types header file*:

<sup>1</sup> **#include** "ara/com/types.h"

<sup>19</sup> namespace application\_errors {

6

10

14

18

22 <sup>23</sup> ...

<sup>8</sup> ...

<sup>12</sup> ...

<sup>16</sup> ...

<sup>20</sup> ...

<sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>25</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>27</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>28</sup> } // namespace <ServiceInterface.namespace[0].symbol>

The *Common header file* includes the ara::com specific type declarations derived from the [ApplicationError](#page-159-0)s composed by a particular [ServiceInterface](#page-196-0) as well

**[SWS\_CM\_01012] Common header file existence** d The communication management shall provide a *Common header file* for each [ServiceInterface](#page-196-0) defined in the input by using the file name <name>\_common.h, where <name> is the [ServiceIn-](#page-196-0)

As a minimal requirement, the *Types header file* and the *Implementation Types header*

**[SWS\_CM\_01001] Inclusion of Types header file** d The *Common header file* shall

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-100-2"></span>Service Identifier type declarations related to a particular [ServiceInterface](#page-196-0).

[terface](#page-196-0).[shortName](#page-190-1) converted to lower-case letters. c*[\(RS\\_CM\\_00001\)](#page-10-3)*

**[SWS\_CM\_10372] Inclusion of Implementation Types header files** d The *Common header file* shall include the *Implementation Types header files* of those [Implemen](#page-179-0)[tationDataType](#page-179-0)s that are actually *used* by the particular [ServiceInterface](#page-196-0): <sup>1</sup> **#include** "<folder>/<namespace[0]>/<namespace[1]>/.../<namespace[n]>/

where folder is the start folder for the ara::com header files specific for a project or platform vendor (see [\[SWS\\_CM\\_01020\]](#page-97-6)), <namespace[0..n]> is the namespace hierarchy defined in [\[SWS\\_CM\\_10375\]](#page-102-4), and <symbol> is the [Implementation](#page-125-3) [Data Type symbol](#page-125-3) according to section [8.1.2.5.2](#page-125-4) converted to lower-case letters.

It is not mandatory that all declarations and definitions are located directly in the *Common header file*. A Communication Management implementation might also distribute the declarations and definitions into different header files, but at least all those header

**[SWS\_CM\_10370] Data Type definitions for Application Errors in Common header file** d The *Common header file* shall include the class definitions for all subclasses of ApplicationErrorException for the [ApplicationError](#page-159-0)s of a [Ser-](#page-196-0)

<span id="page-101-2"></span>**[SWS\_CM\_01017] Service Identifier Type definitions in Common header file** d The *Common header file* shall include the information to identify the service type according

<span id="page-101-4"></span>**[SWS\_CM\_01008] Common header file namespace** d The declarations and definitions according to [\[SWS\\_CM\\_01017\]](#page-101-2) and [\[SWS\\_CM\\_10370\]](#page-101-3) shall be located in the C++ namespace as defined by [\[SWS\\_CM\\_01005\]](#page-98-0) to match to the namespace of the

The *Types header file* includes the data type definitions which are specific for the ara::com API. Such data type definitions are used in the standardized proxy and skele-

**[SWS\_CM\_01013] Types header file existence** d The communication management shall provide a *Types header file* by using the file name types.h. c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-101-5"></span>**[SWS\_CM\_01018] Types header file namespace** d The C++ namespace for the data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[viceInterface](#page-196-0) according to [\[SWS\\_CM\\_10356\]](#page-138-1). c*[\(RS\\_CM\\_00001\)](#page-10-3)*

impl\_type\_<symbol>.h"

<span id="page-101-3"></span>files need to be included into the *Common header file*.

to the requirement [\[SWS\\_CM\\_01010\]](#page-104-2). c*[\(RS\\_CM\\_00001\)](#page-10-3)*

related skeleton and proxy header file. c*[\(RS\\_CM\\_00002\)](#page-10-4)*

type definitions included by the *Types header file* shall be:

c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-101-0"></span>**8.1.1.3 Types header file**

<sup>1</sup> namespace ara { <sup>2</sup> namespace com {

<sup>4</sup> } // namespace com <sup>5</sup> } // namespace ara

<sup>3</sup> ...

102 of 224

c*[\(RS\\_CM\\_00002\)](#page-10-4)*

<span id="page-101-1"></span>ton interfaces defined in chapter [8.1.3.](#page-141-0)

It is not mandatory that all data type definitions are located directly in the *Types header file*. A Communication Management implementation might also distribute the definitions into different header files, but at least all those header files need to be included

<span id="page-102-1"></span>**[SWS\_CM\_01019] Data Type declarations in Types header file** d The *Types header file* shall include the data type definitions according to [\[SWS\\_CM\\_00300\]](#page-108-1), [\[SWS\\_CM\\_00301\]](#page-111-3), [\[SWS\\_CM\\_00302\]](#page-105-0), [\[SWS\\_CM\\_00303\]](#page-105-1), [\[SWS\\_CM\\_00304\]](#page-107-0), [\[SWS\\_CM\\_00305\]](#page-107-1), [\[SWS\\_CM\\_00306\]](#page-108-2), [\[SWS\\_CM\\_00307\]](#page-108-3), [\[SWS\\_CM\\_00308\]](#page-109-1), [\[SWS\\_CM\\_00309\]](#page-109-2), [\[SWS\\_CM\\_00310\]](#page-109-0), [\[SWS\\_CM\\_00311\]](#page-110-0), [\[SWS\\_CM\\_00312\]](#page-106-0),

The *Implementation Types header files* include the ara::com specific type declarations derived from the [ImplementationDataType](#page-179-0)s created from the definitions of AUTOSAR meta model classes within the [ServiceInterface](#page-196-0) description. Such

**[SWS\_CM\_10373] Implementation Types header files existence** d The communication management shall provide an *Implementation Types header file* for each [ImplementationDataType](#page-179-0) defined in the input by using the file name impl\_type\_<symbol>.h, where <symbol> is the [Implementation Data Type](#page-125-3) [symbol](#page-125-3) according to section [8.1.2.5.2](#page-125-4) converted to lower-case letters. c

The *Implementation Types header files* might might need to include other header files, e.g. for std::string or std::vector, depending on the [BaseType](#page-162-3) of the data

**[SWS\_CM\_10374] Data Type definitions for AUTOSAR Data Types in Implementation Types header files** d The *Implementation Types header files* shall include the type definitions and structure and class definitions for all the AUTOSAR Data Types according to [\[SWS\\_CM\\_00402\]](#page-125-2), [\[SWS\\_CM\\_00403\]](#page-126-0), [\[SWS\\_CM\\_00404\]](#page-127-0), [\[SWS\\_CM\\_00405\]](#page-127-1), [\[SWS\\_CM\\_00406\]](#page-132-0), [\[SWS\\_CM\\_00407\]](#page-132-1), [\[SWS\\_CM\\_00408\]](#page-133-0), [\[SWS\\_CM\\_00409\]](#page-134-0), [\[SWS\\_CM\\_00410\]](#page-135-0) and [\[SWS\\_CM\\_00424\]](#page-135-1).c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-102-4"></span>**[SWS\_CM\_10375] Implementation Types header file namespace** d The C++ namespace of the *Implementation Types header file* for a given [Implementation-](#page-179-0)[DataType](#page-179-0) is defined via an [ImplementationDataTypeExtension](#page-181-0) referencing the given [ImplementationDataType](#page-179-0) in role [implementationDataType](#page-182-2). Based on the [symbol](#page-182-1) attributes of the ordered [SymbolProps](#page-214-1) aggregated by [Implementa](#page-181-0)[tionDataTypeExtension](#page-181-0) in role [namespace](#page-182-3), the C++ namespace of the *Imple-*

<sup>1</sup> namespace <ImplementationDataTypeExtension.namespace[0].symbol> { <sup>2</sup> namespace <ImplementationDataTypeExtension.namespace[1].symbol> {

<sup>4</sup> namespace <ImplementationDataTypeExtension.namespace[n].symbol> {

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10352\]](#page-137-1), and [\[SWS\\_CM\\_10354\]](#page-137-3). c*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-102-2"></span>data type declarations are described in detail in chapter [8.1.2.5.](#page-122-0)

<span id="page-102-0"></span>**8.1.1.4 Implementation Types header files**

into the *Types header file*.

*[\(RS\\_CM\\_00001\)](#page-10-3)*

<span id="page-102-3"></span>type declarations.

*mentation Types header file* shall be:

<sup>3</sup> namespace <...> {

103 of 224

<sup>6</sup> } // namespace <ImplementationDataTypeExtension.namespace[n].symbol>

<sup>8</sup> } // namespace <ImplementationDataTypeExtension.namespace[1].symbol> <sup>9</sup> } // namespace <ImplementationDataTypeExtension.namespace[0].symbol>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-10-4)*

<sup>5</sup> ...

104 of 224

<sup>7</sup> } // namespace <...>

This chapter describes the data types used by the ara::com API, both the specific ones which are part of the standardized proxy and skeleton interfaces, and the ones derived

The data types described in this chapter are derived from the ara::com API design and as a part of the API, they are used to identify a specific service or service instance.

A service can be identified at least by a fully qualified name and a version. The ServiceIdentifier is not visible in the ara::com API, as the specific service skeleton and proxy class itself represent the service type, but the ServiceIdentifier is needed for the implementation of the Communication Management software. It is defined here

**[SWS\_CM\_01010] Service Identifier and Service Version Classes** d The Communication Management shall provide a C++ class named [ServiceInter](#page-196-0)[face](#page-196-0).[shortName](#page-190-1). The class contains at least a fully qualified name identifier (ServiceIdentifier) and a service version (ServiceVersion). The exact types of ServiceIdentifier and ServiceVersion are specific to the Communication Management software provider. Their concrete realization is implementation defined. To allow for logging and for storing and managing in C++ container classes by the using application, however, the types of both classes shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[19\]](#page-7-4). These requirements are fulfilled if the operators operator==,

operator<, and operator= as well as a toString() method is provided.

<sup>10</sup> ServiceIdentifierType& operator=(const ServiceIdentifierType& other);

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>3</sup> static constexpr ServiceIdentifierType ServiceIdentifier;

<sup>8</sup> bool operator==(const ServiceIdentifierType& other) const; <sup>9</sup> bool operator<(const ServiceIdentifierType& other) const;

<sup>15</sup> bool operator==(const ServiceVersionType& other) const; <sup>16</sup> bool operator<(const ServiceVersionType& other) const;

<sup>17</sup> ServiceVersionType& operator=(const ServiceVersionType& other);

<sup>4</sup> static constexpr ServiceVersionType ServiceVersion;

from the description based on the AUTOSAR Metamodel.

<span id="page-104-1"></span>**8.1.2.1 Service Identifier Data Types**

<span id="page-104-2"></span>to guarantee a minimum amount of information.

<sup>1</sup> class <ServiceInterface.shortName> {

<sup>7</sup> class ServiceIdentifierType {

<sup>11</sup> std::string toString() const;

<sup>18</sup> std::string toString() const;

<sup>14</sup> class ServiceVersionType {

<sup>2</sup> public:

<sup>5</sup> }; 6

<sup>12</sup> }; 13

<sup>19</sup> };

105 of 224

<span id="page-104-0"></span>**8.1.2 API Data Types**

There might exist different instances of exactly the same service in the system. To handle this, an InstanceIdentifier is used to identify a specific instance of a service. It is a necessary parameter of the API defined for both the skeleton and proxy

• on service skeleton side, it types the parameter needed to identify the service

• on service proxy side, it types the parameter needed to identify the service instance when searching for a specific instance by [\[SWS\\_CM\\_00122\]](#page-148-1) or

<span id="page-105-0"></span>**[SWS\_CM\_00302] Instance Identifier Class** d The Communication Management shall provide a class InstanceIdentifier. It only contains instance information, but does not contain a fully qualified name, which would also have service type infor-

The definition of the InstanceIdentifier can be extended by the Communication Management software provider, but at least the given class constructor, the class method signatures, and the static member Any must be preserved. InstanceIdentifier shall further satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[19\]](#page-7-4) to allow for logging of InstanceIdentifiers as well as storing and managing InstanceIdentifiers in C++ container classes by the using application. These requirements are fulfilled if the operators operator==, operator<, and operator=

instance when creating an instance by [\[SWS\\_CM\\_00130\]](#page-143-2),

c*[\(RS\\_CM\\_00200\)](#page-11-0)*

[\[SWS\\_CM\\_00123\]](#page-148-2).

<sup>1</sup> class InstanceIdentifier {

<sup>6</sup> std::string toString() const;

as well as a toString() method is provided.

<sup>5</sup> explicit InstanceIdentifier(std::string value);

<sup>7</sup> bool operator==(const InstanceIdentifier& other) const; <sup>8</sup> bool operator<(const InstanceIdentifier& other) const;

side, therefore they are part of the API defined for the proxy side.

<sup>9</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

The following data types are used for the handling of services on the service consumer

To identify a triggered request to find a service, the StartFindService method of [\[SWS\\_CM\\_00123\]](#page-148-2) returns a FindServiceHandle which is used as parameter to

<span id="page-105-1"></span>**[SWS\_CM\_00303] Find Service Handle** d The Communication Management shall provide the definition of an opaque FindServiceHandle with exactly this name. FindServiceHandle shall satisfy the EqualityComparable requirements accord-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cancel this request with StopFindService as described in [\[SWS\\_CM\\_00125\]](#page-149-2).

<sup>3</sup> static const InstanceIdentifier Any;

side:

mation.

<sup>2</sup> public:

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

106 of 224

4

<sup>10</sup> };

ing to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[19\]](#page-7-4) to allow storing and managing FindServiceHandles in C++ container classes by the using application. These requirements are fulfilled if the following operators are provided: operator==, operator<, and operator=. The exact definition of FindServiceHandle is communication management implementation specific. c

The usage of the API to find service instances, as defined in [\[SWS\\_CM\\_00122\]](#page-148-1) and [\[SWS\\_CM\\_00123\]](#page-148-2), provides a *handle container* holding a list of *handle*s. Each *handle* represents an existing service instance and by passing the *handle* as parameter to the proxy constructor [\[SWS\\_CM\\_00131\]](#page-149-3), it allows the ara::com API user to create a proxy

**[SWS\_CM\_00312] Handle Type Class** d The Communication Management shall provide the definition of HandleType. It types the handle for a specific service instance and shall contain the information that is needed to create a ServiceProxy. The definition of the HandleType can be extended by the Communication Management software provider, but at least the given class and class method signatures must be

HandleType shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the Copy-Assignable requirements according to table 23 of section 17.6.3.1 of [\[19\]](#page-7-4) to allow storing and managing HandleTypes in C++ container classes by the using application. These requirements are fulfilled if the following operators are provided: opera-

The definition of the HandleType class shall be located inside the ServiceProxy class defined by [\[SWS\\_CM\\_00004\]](#page-141-2). This allows the Communication Management software to provide handles with different implementation dependent on the binding

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For example, a definition of FindServiceHandle could look like this:

<sup>8</sup> FindServiceHandle& operator=(const FindServiceHandle& other);

<sup>6</sup> bool operator==(const FindServiceHandle& other) const; <sup>7</sup> bool operator<(const FindServiceHandle& other) const;

*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>1</sup> struct FindServiceHandle {

<sup>4</sup> std::uint32\_t uid;

5

<sup>9</sup> ... <sup>10</sup> };

preserved.

<sup>2</sup> internal::ServiceId service\_id; <sup>3</sup> internal::InstanceId instance\_id;

<span id="page-106-0"></span>instance to access this service instance.

tor==, operator<, and operator=.

<sup>3</sup> bool operator==(const HandleType& other) const; <sup>4</sup> bool operator<(const HandleType& other) const; <sup>5</sup> HandleType& operator=(const HandleType& other);

<sup>6</sup> const ara::com::InstanceIdentifier& GetInstanceId() const;

to the represented service.

<sup>1</sup> class HandleType {

<sup>2</sup> public:

107 of 224

<sup>7</sup> };

Since the Communication Management software is responsible for creation of handles and the application just uses instances of it, the constructor signature is not part of the

<span id="page-107-0"></span>**[SWS\_CM\_00304] Service Handle Container** d The Communication Management shall provide the definition of a ServiceHandleContainer. The container holds a list of service handles and is used as a return value of the FindService methods. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[19\]](#page-7-4). A std::vector for example fulfills these require-

The possibility to continuously find services by registering a *handler function* as defined in [\[SWS\\_CM\\_00123\]](#page-148-2) requires a definition of such a *handler function*. The function

**[SWS\_CM\_00305] Find Service Handler** d The Communication Management shall provide the definition of FindServiceHandler as a function wrapper for the handler function that gets called by the Communication Management software in case the service availability changes. It takes as input parameter a handle container containing

<span id="page-107-2"></span>**[SWS\_CM\_00383] Extended Find Service Handler** d The Communication Management shall provide the definition of FindServiceHandlerExt as a function wrapper for the handler function that gets called by the Communication Management software in case the service availability changes. It takes as input parameter a handle container containing handles for all matching service instances and a FindServiceHandle which can be used to invoke StopFindService (see [\[SWS\\_CM\\_00125\]](#page-149-2)) from within

<sup>3</sup> std::function<void(ServiceHandleContainer<T>, FindServiceHandle)>;

See [\[SWS\\_CM\\_00304\]](#page-107-0) for the type definition of ServiceHandleContainer.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

ments.

HandleType specification.

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T> <sup>2</sup> using FindServiceHandler =

the FindServiceHandlerExt.

<sup>2</sup> using FindServiceHandlerExt =

<sup>1</sup> template <typename T>

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

108 of 224

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>2</sup> using ServiceHandleContainer = std::vector<T>;

handles for all matching service instances.

<sup>3</sup> std::function<void(ServiceHandleContainer<T>)>;

<span id="page-107-1"></span>implementation itself must be provided by the proxy user.

Event handling on receiver side is based on queued communication with configurable caches. Beside the cache size, the Communication Management requests the update policy of the application local cache for the specific event when subscribing to a specific

**[SWS\_CM\_00300] Event Cache Update Policy** d The Communication Management shall provide an enumeration EventCacheUpdatePolicy which defines the policy of

• kLastN: With this policy, for each call of Update the new available events are added to the cache. If they do not fit into the cache, the least recently used entries

• kNewestN: With this policy, for each call of Update the cache gets cleared first and then filled with the new available events. Even if no event has arrived since

See ARAComAPI explanatory document [\[1\]](#page-6-2) for more details on the event cache policy.

After the receiver subscribed to an event, the method GetCachedSamples as defined in [\[SWS\\_CM\\_00173\]](#page-151-0) is used to retrieve the *data samples* of that event. It returns a *Sample Container* containing *Sample Pointer*s to the data samples stored in the event

SamplePtr behaves as std::shared\_ptr but it may be implemented differently or with a subset of features. It also contains some an additional method

<span id="page-108-2"></span>**[SWS\_CM\_00306] Sample Pointer** d The Communication Management shall provide the definition of SamplePtr as a pointer to a data sample. The implementation is allowed to be changed by the Communication Management software provider. c

**[SWS\_CM\_90432] Functionality of Sample Pointer** d SamplePtr shall have behav-

<span id="page-108-4"></span>**[SWS\_CM\_90420] E2ECheckStatus of a sample** d The SamplePtr shall provide the access to the E2ECheckStatus of each sample by means of the method

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the event cache update. The following policies shall be supported:

the last call to Update, the cache gets cleared.

cache. A *Sample Pointer* is an alias for an event data type pointer.

<sup>1</sup> ara::com::E2E\\_state\_machine::CheckStatus GetE2ECheckStatus();

<sup>1</sup> enum class EventCacheUpdatePolicy : uint8\_t {

<span id="page-108-0"></span>**8.1.2.2 Event Related Data Types**

<span id="page-108-1"></span>event by [\[SWS\\_CM\\_00141\]](#page-150-2).

are discarded first.

c*[\(RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00203\)](#page-13-0)*

E2ECheckStatus of the referred sample.

ior of the standard C++ std::shared\_ptr. c*()*

<span id="page-108-5"></span>*[\(RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00203\)](#page-13-0)*

GetE2ECheckStatus:

<span id="page-108-3"></span>c*[\(RS\\_E2E\\_08534\)](#page-20-1)*

109 of 224

2

<sup>2</sup> kLastN, <sup>3</sup> kNewestN

<sup>4</sup> };

**[SWS\_CM\_00307] Sample Container** d The Communication Management shall provide the definition of SampleContainer. The container holds a list of pointers to data samples and is received via event communication. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[19\]](#page-7-4). A

On the event provider side, it is possible to let the Communication Management allocate the memory for the storage of the data before sending it as defined in [\[SWS\\_CM\\_90438\]](#page-144-2). A *Sample Allocatee Pointer* is an alias for an event data type

**[SWS\_CM\_00308] Sample Allocatee Pointer** d The Communication Management shall provide the definition of SampleAllocateePtr as a pointer to a data sample allocated by the Communication Management implementation. The implementation is

The event receiver can register an *Event Receive Handler* as a callback to get notified if new event data has arrived. The callback function itself is defined in the event consumer implementation; the *Event Receive Handler* type is just an general purpose function alias for the use in the method SetReceiveHandler as defined by

**[SWS\_CM\_00309] Event Receive Handler** d The Communication Management shall provide the definition of EventReceiveHandler as a function wrapper without parameters for the handler function that gets called by the Communication Management software in case new event data arrives for an event. The event receiver must provide

The symbolic name is set; for the alias it is recommended to use the C++ generalpurpose polymorphic function wrapper std::function, but this is not mandatory and

The event receiver can monitor the state of a service event subscription by requesting or getting a notification of the *Subscription State*, as the real process of subscription might happen at a later point in time than the return of the call to Subscribe. The *Subscription State* related ara::com API methods require the definitions of a *Subscription*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

is allowed to be changed by the Communication Management software provider.

<span id="page-109-0"></span>*State* enumeration and a *Subscription State Changed Handler* function wrapper.

the function implementation which is not required to be re-entrant.

<sup>1</sup> using EventReceiveHandler = std::function<void()>;

allowed to be changed by the Communication Management software provider.

std::vector for example fulfills these requirements.

<span id="page-109-1"></span>pointer used both for allocation and data sending.

<sup>2</sup> using SampleAllocateePtr = std::unique\_ptr<T>;

<sup>2</sup> using SampleContainer = std::vector<T>;

c*[\(RS\\_CM\\_00202,](#page-13-1) [RS\\_CM\\_00203\)](#page-13-0)*

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T>

c*[\(RS\\_CM\\_00201\)](#page-12-0)*

<span id="page-109-2"></span>[\[SWS\\_CM\\_00181\]](#page-152-2).

c*[\(RS\\_CM\\_00203\)](#page-13-0)*

110 of 224

**[SWS\_CM\_00310] Subscription State** d The Communication Management shall provide an enumeration SubscriptionState which defines the subscription state of an

<span id="page-110-3"></span>**[SWS\_CM\_00316] Query Subscription State** d The Communication Management shall provide an API GetSubscriptionState which returns the subscription state of an event. The conditions for the Subscription state beeing returned by GetSubscriptionState shall be the same as for the SubscriptionStateChangeHandler described in [\[SWS\\_CM\\_00313\]](#page-110-1), [\[SWS\\_CM\\_00314\]](#page-110-2) and [\[SWS\\_CM\\_00315\]](#page-111-2).

**[SWS\_CM\_00311] Subscription State Changed Handler** d The Communication Management shall provide the definition of SubscriptionStateChangeHandler as a function wrapper for the handler function that gets called by the Communication

**[SWS\_CM\_00313] Call SubscriptionStateChangeHandler with kSubscription-Pending** d The Communication Management shall call the SubscriptionState-ChangeHandler with the value kSubscriptionPending in the following cases:

• the client subscribes to an event and the actual subscription does not happen

• the client is subscribed to an event and Communication Management has detected that the server instance is currently not available (due to restart, network

**[SWS\_CM\_00314] Call SubscriptionStateChangeHandler with kSubscribed** d The Communication Management shall call the SubscriptionStateChangeHandler

• the client subscribes to an event and the actual subscription is established suc-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Management software in case the subscription state of an event has changed.

event.

<sup>5</sup> };

<sup>2</sup> kSubscribed, <sup>3</sup> kNotSubscribed, <sup>4</sup> kSubscriptionPending

<span id="page-110-0"></span>c*[\(RS\\_CM\\_00106\)](#page-11-4)*

problem or so)

cessfully

111 of 224

<sup>1</sup> enum class SubscriptionState : uint8\_t {

<sup>1</sup> using SubscriptionStateChangeHandler = <sup>2</sup> std::function<void(SubscriptionState)>;

<span id="page-110-1"></span>c*[\(RS\\_CM\\_00103,](#page-11-2) [RS\\_CM\\_00104,](#page-11-3) [RS\\_CM\\_00106\)](#page-11-4)*

immediately (e.g. due to a bus protocol)

with the value kSubscribed in the following cases:

c*[\(RS\\_CM\\_00103,](#page-11-2) [RS\\_CM\\_00104,](#page-11-3) [RS\\_CM\\_00106,](#page-11-4) [RS\\_CM\\_00107\)](#page-11-5)*

<span id="page-110-2"></span>Note: Method Calls may lead to a ServiceNotAvailableException at that time.

c*[\(RS\\_CM\\_00103,](#page-11-2) [RS\\_CM\\_00104,](#page-11-3) [RS\\_CM\\_00106\)](#page-11-4)*

<sup>1</sup> ara::com::SubscriptionState GetSubscriptionState() const;

• the client is subscribed to an event and the actual subscription is re-established again after beeing temporarily unavailable (due to restart, network problem or so)

<span id="page-111-2"></span>**[SWS\_CM\_00315] Re-establishing an active subscription** d The Communication Management shall re-establish the actual subscription again after the server service beeing temporarily unavailable (due to restart, network problem or so). This shall work independently of whether a network binding is involved or not. The re-establishment shall also provide a possible update of binding specific connection properties if needed.

Service method invocation on provider side can be executed in different processing modes, where the *Method Call Processing Mode* is set as a parameter of the Ser-

**[SWS\_CM\_00301] Method Call Processing Mode** d The Communication Management shall provide an enumeration MethodCallProcessingMode which defines the

The expected behavior of each processing mode is described in [\[SWS\\_CM\\_00198\]](#page-145-1).

The following section describes the Future and Promise class templates used in ara::com to provide and retrieve the results of method calls. Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[19\]](#page-7-4). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[20\]](#page-7-5).

Futures are technically referred to as "asynchronous return objects", and promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[19\]](#page-7-4), section 30.6.4. The description also applies to the shared state behind ara::com Future and Promise,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00103,](#page-11-2) [RS\\_CM\\_00104,](#page-11-3) [RS\\_CM\\_00106,](#page-11-4) [RS\\_CM\\_00107\)](#page-11-5)*

c*[\(RS\\_CM\\_00103,](#page-11-2) [RS\\_CM\\_00104,](#page-11-3) [RS\\_CM\\_00106,](#page-11-4) [RS\\_CM\\_00107\)](#page-11-5)*

<span id="page-111-3"></span>viceSkeleton constructor defined by [\[SWS\\_CM\\_00130\]](#page-143-2).

processing modes for the service implementation side. <sup>1</sup> enum class MethodCallProcessingMode : uint8\_t {

<span id="page-111-0"></span>**8.1.2.3 Method Related Data Types**

<sup>2</sup> kPoll, <sup>3</sup> kEvent,

<sup>5</sup> };

<sup>4</sup> kEventSingleThread

<span id="page-111-1"></span>**8.1.2.4 Generic Data Types**

**8.1.2.4.1 Future and Promise**

with the following amendments:

112 of 224

c*[\(RS\\_CM\\_00211\)](#page-16-1)*

• ", as used by async when policy is launch::deferred" is removed from paragraph 2.

• Paragraph 10, referring to "promise::set\_value\_at\_thread\_exit", is re-

<span id="page-112-0"></span>**[SWS\_CM\_00320] FutureStatus** d The Communication Management shall provide an enumeration FutureStatus which contains an operation status for timed wait

**Note:** The meaning of the values is the same as that of the corresponding ones in

**[SWS\_CM\_00321] Future Class Template** d The Communication Management shall provide a Future class template which provides a way to check and retrieve results of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

moved.

ready, timeout

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

method calls.

class Future {

~Future();

T get();

113 of 224

<span id="page-112-1"></span>std::future\_status.

template<typename T>

// Default constructor Future() noexcept; // Move constructor

Future(Future&&) noexcept;

// Move assignment operator

bool valid() const noexcept;

// Returns the result

void wait() const;

// Default copy constructor deleted Future(const Future&) = delete;

// Specialized unwrapping constructor Future(Future<Future<T>>&&) noexcept;

Future& operator=(Future&&) noexcept;

// Default copy assignment operator deleted Future& operator=(const Future&) = delete;

// Check if the Future has any shared state

// Block until the shared state is ready.

// Wait for a specified relative time. template< class Rep, class Period >

};

functions of ara::com::Future.

enum class FutureStatus : uint8\_t {

const std::chrono::duration<Rep,Period>& timeout\_duration) const;

const std::chrono::time\_point<Clock,Duration>& abs\_time) const;

auto then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Set a continuation for when the shared state is ready.

<span id="page-113-0"></span>**[SWS\_CM\_00322] Future default constructor** d The Future constructor

<span id="page-113-1"></span>**[SWS\_CM\_00323] Future move constructor** d The Future constructor

<span id="page-113-2"></span>**[SWS\_CM\_00324] Future unwrapping constructor** d The Future constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Return true only when the shared state is ready.

FutureStatus wait\_for(

FutureStatus wait\_until(

template <typename F>

bool is\_ready() const;

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

behaves as the std::future constructor

<sup>1</sup> Future(Future&&) noexcept;

<sup>1</sup> future(future&&) noexcept;

behaves as the std::future constructor

<sup>1</sup> Future(Future<Future<T>>&&) noexcept;

<sup>1</sup> future(future<future<R>>&&) noexcept;

<sup>1</sup> Future& operator=(Future&&) noexcept;

<sup>1</sup> future& operator=(future&& rhs) noexcept;

behaves as the std::future operator

behaves as the std::experimental::future constructor

<span id="page-113-3"></span>**[SWS\_CM\_00325] Move assignment operator** d The Future operator

<sup>1</sup> Future() noexcept;

<sup>1</sup> future() noexcept;

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

114 of 224

};

// Wait until a specified absolute time. template <class Clock, class Duration>

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

<sup>1</sup> T get();

<sup>1</sup> R get();

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

*[\(RS\\_CM\\_00214\)](#page-18-1)*

115 of 224

<sup>1</sup> **void** wait() **const**;

<sup>1</sup> **void** wait() **const**;

<sup>2</sup> FutureStatus wait\_for(

<sup>2</sup> future\_status wait\_for(

<sup>2</sup> FutureStatus wait\_until(

behaves as the std::future function

<sup>2</sup> future\_status wait\_until(

behaves as the std::future function

<span id="page-114-0"></span>**[SWS\_CM\_00326] Future::get** d The Future function

<span id="page-114-1"></span>**[SWS\_CM\_00327] Future::valid** d The Future function

<span id="page-114-2"></span>**[SWS\_CM\_00328] Future::wait** d The Future function

<span id="page-114-3"></span>**[SWS\_CM\_00329] Future::wait\_for** d The Future function

<sup>3</sup> **const** chrono::duration<Rep, Period>& rel\_time) **const**;

<span id="page-114-4"></span>**[SWS\_CM\_00330] Future::wait\_until** d The Future function

but using FutureStatus instead of std::future\_status.

<sup>3</sup> **const** std::chrono::duration<Rep,Period>& timeout\_duration) **const**;

**Note:** The value std::future\_status::deferred has no correpondent. c

<sup>3</sup> **const** std::chrono::time\_point<Clock,Duration>& abs\_time) **const**;

<sup>3</sup> **const** chrono::time\_point<Clock, Duration>& abs\_time) **const**;

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

behaves as the std::future function

<sup>1</sup> bool valid() **const** noexcept;

behaves as the std::future function <sup>1</sup> bool valid() **const** noexcept;

Behaves as the std::future function

<sup>1</sup> template< class Rep, class Period >

<sup>1</sup> template <class Rep, class Period>

<sup>1</sup> template <class Clock, class Duration>

<sup>1</sup> template <class Clock, class Duration>

but using FutureStatus instead of std::future\_status.

**[SWS\_CM\_00331] Future::then** d The Future function

behaves as the std::experimental::future function

but without performing *implicit unwrapping*. c*[\(RS\\_CM\\_00215\)](#page-19-2)*

behaves as the std::experimental::future function

<span id="page-115-0"></span>**[SWS\_CM\_00332] Future::is\_ready** d The Future function

<span id="page-115-2"></span>*[\(RS\\_CM\\_00214\)](#page-18-1)*

<sup>1</sup> template <typename F>

<sup>1</sup> template <class F>

<sup>1</sup> bool is\_ready() **const**;

<sup>1</sup> bool is\_ready() **const**;

ception into the shared state.

// Default constructor

// Move constructor

// Default copy constructor deleted Promise(const Promise&) = delete;

// Default copy assignment operator deleted Promise& operator=(const Promise&) = delete;

// Return a Future with the same shared state.

// Store an exception in the shared state. void set\_exception(std::exception\_ptr p);

Promise& operator=(Promise&&) noexcept;

Promise(Promise&&) noexcept;

// Move assignment operator

Future<T> get\_future();

template <class T> class Promise {

Promise();

~Promise();

public:

116 of 224

c*[\(RS\\_CM\\_00214\)](#page-18-1)*

<sup>2</sup> <<see below>> then(F&& func);

**Note:** The value std::future\_status::deferred has no correpondent. c

<span id="page-115-1"></span>**[SWS\_CM\_00340] Promise Class Template** d The Communication Management shall provide a Promise class template which provides a way to set a value or ex-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>2</sup> **auto** then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Store a value in the shared state.

// Set a handler to be called, upon future destruction. void set\_future\_dtor\_handler(std::function<void> handler);

<span id="page-116-0"></span>**[SWS\_CM\_00341] Promise default constructor** d The Promise constructor

<span id="page-116-1"></span>**[SWS\_CM\_00342] Promise move constructor** d The Promise constructor

<span id="page-116-2"></span>**[SWS\_CM\_00343] Promise move assignment operator** d The Promise operator

Note: the promise::swap function the explanation in the standard refers to has no correspondent for Promise, but the standard function's behaviour is considered. c

but returning a Future instead of an std::future. c*[\(RS\\_CM\\_00214,](#page-18-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void set\_value(const T& value);

behaves as the std::promise constructor

void set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

<sup>1</sup> Promise(Promise&&) noexcept;

<sup>1</sup> promise(promise&&) noexcept;

behaves as the std::promise operator

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

<span id="page-116-3"></span>*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

<sup>1</sup> Future<T> get\_future();

<sup>1</sup> future<R> get\_future();

*[RS\\_CM\\_00215\)](#page-19-2)*

117 of 224

behaves as the std::promise function

<sup>1</sup> **void** set\_value(**const** T& value);

behaves as the std::promise constructor

<sup>1</sup> Promise& operator=(Promise&&) noexcept;

<sup>1</sup> promise& operator=(promise&& rhs) noexcept;

**[SWS\_CM\_00344] Promise::get\_future** d The Promise function

<span id="page-116-4"></span>**[SWS\_CM\_00345] Promise::set\_value** d The Promise function

<sup>1</sup> Promise();

<sup>1</sup> promise();

};

behaves as the std::promise function

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

<sup>1</sup> **void** set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

c*[\(RS\\_CM\\_00214,](#page-18-1) [RS\\_CM\\_00215\)](#page-19-2)*

Promise's shared state.

<span id="page-117-4"></span>**8.1.2.4.2 Optional Data Types**

*[RS\\_CM\\_00215\)](#page-19-2)*

118 of 224

behaves as the std::promise function <sup>1</sup> **void** promise::set\_value(R&& r);

behaves as the std::promise function

Promise function

tion

<sup>1</sup> **void** promise::set\_value(**const** R& r);

<sup>1</sup> **void** set\_exception(std::exception\_ptr p);

Item std::optional, the implied source material is [\[21\]](#page-7-6).

[plementationDataType](#page-179-0) without using std::optional.

set the availability of optional record elements.

<sup>1</sup> **void** set\_exception(exception\_ptr p);

<span id="page-117-1"></span>**[SWS\_CM\_00346] Promise::set\_value, forwarding reference version** d The

<span id="page-117-3"></span>**[SWS\_CM\_00348] Promise::set\_future\_dtor\_handler** d The Promise func-

sets a handler to be called upon destruction of the Future associated with the

Note: the destruction of the associated Future implies the value or exception set by the Promise cannot be received from that point on. c*[\(RS\\_CM\\_00214,](#page-18-1)*

The following section describes the Optional class template ara::com::Optional used in ara::com to provide access to optional record elements of a [Structure Im](#page-124-1)[plementation Data Type](#page-124-1). Whenever there is a mention of the standard C++17

The class template std::optional manages optional record elements, i.e. values that may or may not be present. Every instance of an optional record element either con-

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-179-0)

<span id="page-117-0"></span>**[SWS\_CM\_01033] Optional Class Template** d The Communication Management shall at least provide an Optional class template which provides a way to check and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tains a value or does not. The existence can be evaluated during runtime.

<span id="page-117-2"></span>**[SWS\_CM\_00347] Promise::set\_exception** d The Promise function

<sup>1</sup> **void** set\_future\_dtor\_handler(std::function<**void**> handler);

template< class T > class Optional {

> // Default constructor Optional() noexcept; // Move constructor

// Copy constructor

// Returns the value

bool has\_value();

operator bool();

void reset();

<sup>1</sup> Optional();

<sup>1</sup> optional();

119 of 224

};

// Overload bool operator

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

behaves as the std::optional constructor

<sup>1</sup> Optional( Optional&& ) noexcept;

behaves as the std::optional move constructor

<sup>1</sup> constexpr optional( optional&& other ) noexcept;

~Optional();

T& value();

Optional( Optional&& ) noexcept;

Optional( const Optional<T>& );

Optional& operator=(Optional&&) noexcept;

// Default copy assignment operator Optional& operator=(const Optional&);

// Check if the value is available

// Destroy value and mark as unavailable

<span id="page-118-0"></span>**[SWS\_CM\_01034] Optional default constructor** d The Optional constructor

<span id="page-118-1"></span>**[SWS\_CM\_01035] Optional move constructor** d The Optional move constructor

<span id="page-118-2"></span>**[SWS\_CM\_01036] Optional copy constructor** d The Optional copy constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Move assignment operator

<sup>1</sup> Optional( **const** Optional& );

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

behaves as the std::optional destructor

<sup>1</sup> Optional& operator=(Optional&&) noexcept;

<sup>1</sup> Optional& operator=(**const** Optional&);

behaves as the std::optional move assignment operator <sup>1</sup> constexpr optional( optional&& other ) noexcept

behaves as the std::optional default copy assignment operator

If \*this contains a value, returns a reference to the contained value.

<sup>1</sup> optional& operator=( **const** optional& other );

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

function to get contained value

<sup>1</sup> T& value();

<span id="page-119-4"></span>*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

120 of 224

<sup>1</sup> bool has\_value();

*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

default copy assignment operator

<sup>1</sup> ~Optional();

<sup>1</sup> ~optional();

assignment operator

behaves as the std::optional copy constructor

<sup>1</sup> constexpr optional( **const** optional& other );

<span id="page-119-0"></span>**[SWS\_CM\_01037] Optional destructor** d The Optional destructor

<span id="page-119-1"></span>**[SWS\_CM\_01038] Optional move assignment operator** d The Optional move

<span id="page-119-2"></span>**[SWS\_CM\_01039] Optional default copy assignment operator** d The Optional

<span id="page-119-3"></span>**[SWS\_CM\_01040] Optional function to get contained value** d The Optional

Otherwise, throws a std::bad\_optional\_access exception. c*[\(RS\\_CM\\_00205,](#page-16-0)*

**[SWS\_CM\_01041] Optional function to check availability of contained value** d

true if \*this contains a value, false if \*this does not contain a value. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The Optional checker function to check the availability of the contained value

<span id="page-119-5"></span>**[SWS\_CM\_01042] Optional bool operator** d The Optional bool operator

true if \*this contains a value, false if \*this does not contain a value. c

If \*this contains a value, destroy that value as if by value().T:: T(). Otherwise,

\*this does not contain a value after this call. c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

The following section describes the Variant class template ara::com::Variant used in ara::com to provide a type-save union representation. Whenever there is a mention of the standard C++17 Item std::variant, the implied source material is

The class template std::variant at a given time either holds a value of one of its alter-

<span id="page-120-1"></span>**[SWS\_CM\_01050] Variant Class Template** d The Communication Management shall at least provide an Variant class template which provides a type-save union

**[SWS\_CM\_01043] Optional reset function** d The Optional reset function

<sup>1</sup> operator bool();

<sup>1</sup> **void** reset();

there are no effects.

[\[21\]](#page-7-6).

representation.

class Variant {

~Variant();

121 of 224

<span id="page-120-2"></span>**8.1.2.4.3 Variant Data Types**

template< class... Types >

// Default constructor Variant() noexcept; // Move constructor

// Copy constructor

std::size\_t index();

Variant( Variant&& ) noexcept;

Variant( const Variant& );

// Move assignment operator

Variant& operator=( Variant&& ) noexcept;

// Returns the zero-based index of the alternative

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Checks if the Variant is an invalid state bool valueless\_by\_exception() const noexcept;

// Default copy assignment operator Variant& operator=( const Variant& );

native types, or in the case of an error, no value.

<span id="page-120-0"></span>*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

};

<sup>1</sup> Variant();

<sup>1</sup> variant();

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

behaves as the std::variant constructor

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

<sup>1</sup> Variant( Variant&&) noexcept;

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

<sup>1</sup> Variant( **const** Variant& );

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

behaves as the std::variant destructor

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

fault copy assignment operator

<sup>1</sup> Variant& operator=(Variant&&) noexcept;

behaves as the std::variant move assignment operator <sup>1</sup> constexpr variant( variant&& other ) noexcept

<sup>1</sup> ~Variant();

<sup>1</sup> ~variant();

signment operator

122 of 224

behaves as the std::variant move constructor

behaves as the std::variant copy constructor

<sup>1</sup> constexpr variant( **const** variant& other );

<span id="page-121-3"></span>**[SWS\_CM\_01054] Variant destructor** d The Variant destructor

<sup>1</sup> constexpr variant( variant&& other ) noexcept;

<span id="page-121-0"></span>**[SWS\_CM\_01051] Variant default constructor** d The Variant constructor

<span id="page-121-1"></span>**[SWS\_CM\_01052] Variant move constructor** d The Variant move constructor

<span id="page-121-2"></span>**[SWS\_CM\_01053] Variant copy constructor** d The Variant copy constructor

<span id="page-121-4"></span>**[SWS\_CM\_01055] Variant move assignment operator** d The Variant move as-

<span id="page-121-5"></span>**[SWS\_CM\_01056] Variant default copy assignment operator** d The Variant de-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> Variant& operator=(**const** Variant&);

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050\)](#page-23-4)*

<sup>1</sup> std::size\_t index();

<sup>1</sup> std::size\_t index();

*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

*[RS\\_SOMEIP\\_00050\)](#page-23-4)*

ara::com API.

123 of 224

tive

a value

behaves as the std::variant default copy assignment operator

<span id="page-122-1"></span>**[SWS\_CM\_01057] Variant function to return the zero-based index of the alter-**

behaves as the std::variant function to return the zero-based index of the alterna-

Returns the zero-based index of the alternative that is currently held by the variant. If the variant is valueless by exception, it returns variant\_nops. c*[\(RS\\_CM\\_00205,](#page-16-0)*

<span id="page-122-2"></span>**[SWS\_CM\_01058] Variant function to check if the Variant is in invalid state** d

behaves as the std::variant function to return false if and only if the variant holds

Returns false if and only if the variant holds a value. c*[\(RS\\_CM\\_00205,](#page-16-0)*

The data types described in the previous chapters are derived from the ara::com API design and as an integral part of the API, they explicitly need to exist to make use of

In contrast to this, the types described in this chapter will exist only if there is a related [AutosarDataType](#page-162-0) configured by the user, i.e. they are fully dependent to the data type related input configuration. These data types are intended to be used for the definition of the "payload" of events, operations, fields, and exceptions but also for the implementation of the ara::com API and the functionality of the Adaptive Applications.

The parameters used in the event, method signatures, and exceptions of the ara::com API are depending on the design of the service. So they are usually generated based on the [DataPrototype](#page-169-0)s of the [ServiceInterface](#page-196-0) description. Their mapping to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**native** d The Variant function returns the zero-based index of the alternative

<sup>1</sup> variant& operator=( **const** variant& other );

The Variant function checks if the Variant is in invalid state <sup>1</sup> bool valueless\_by\_exception() **const** noexcept;

<sup>1</sup> bool valueless\_by\_exception() **const** noexcept;

<span id="page-122-0"></span>**8.1.2.5 Communication Payload Data Types**

C++ data types is described in following.

The AUTOSAR Meta Model defines the [AutosarDataPrototype](#page-162-6) which can be typed by an [ApplicationDataType](#page-159-3) or an [ImplementationDataType](#page-179-0), but the Communication Management maps only [ImplementationDataType](#page-179-0)s to C++ data types. Therefore it is required in the input configuration that every [ApplicationDataType](#page-159-3) used for the typing of a [DataPrototype](#page-169-0) is mapped by a [DataTypeMap](#page-169-1) to an [Im-](#page-179-0)

The [PortInterfaceToDataTypeMapping](#page-186-2) associates a particular [ServiceIn](#page-196-0)[terface](#page-196-0) with a [DataTypeMappingSet](#page-170-3) and defines thus the applicable

**[SWS\_CM\_00423] Data Type Mapping** d The ara::com generator shall reject input configurations containing a [AutosarDataPrototype](#page-162-6) which is typed by an [ApplicationDataType](#page-159-3), but not mapped to an [ImplementationDataType](#page-179-0). c

The *Implementation Types header files* as defined in [\[SWS\\_CM\\_10373\]](#page-102-2) includes the type declarations derived from the [ImplementationDataType](#page-179-0)s of the *AUTOSAR Adaptive Platform* meta-model classes, depending on the values of the attributes

**[SWS\_CM\_00421] Provide data type definitions** d The ara::com generator shall provide the corresponding data type definition if the value of attribute [typeEmitter](#page-180-0) is either NOT defined or set to "ARA\_COM" and shall silently not generate the data type definition if [typeEmitter](#page-180-0) is set to anything else. c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

<span id="page-123-2"></span>**[SWS\_CM\_00422] Reject data type definitions** d The ara::com generator shall reject configurations where [\[SWS\\_CM\\_00421\]](#page-123-1) is satisfied, but the [Implementation-](#page-179-0)[DataType](#page-179-0) directly references a [SwBaseType](#page-208-5) without defined [nativeDeclaration](#page-164-3).

The redeclaration of C++ types due to the multiple descriptions of equivalent Implementation Data Types in the [ServiceInterface](#page-196-0) description shall be avoided.

<span id="page-123-0"></span>**[SWS\_CM\_00411] Avoid Data Type redeclaration** d If there is defined more than one data type with equal [Implementation Data Type symbols](#page-125-3) which are referring to compatible [ImplementationDataType](#page-179-0)s with identical [Implementation Data](#page-125-3) [Type symbols](#page-125-3), there shall exist only once the corresponding type declaration as de-

The available meta-model classes are described in detail in the AUTOSAR Manifest Specification [\[4\]](#page-6-5) and allow to use most of the data types of the *AUTOSAR Classic Platform* like primitive values and structures. Additionally there are *AUTOSAR Adaptive*

The type model [ImplementationDataType](#page-179-0) is able to express following kinds of data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

scribed in the following sub chapters. c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

*Platform* specific data types available, like string, vector and map.

**8.1.2.5.1 Classification of Implementation Data Types**

[plementationDataType](#page-179-0).

*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

types:

124 of 224

<span id="page-123-1"></span>[typeEmitter](#page-180-0) and [nativeDeclaration](#page-164-3).

<span id="page-123-3"></span>[DataTypeMap](#page-169-1)s.

• [Primitive Implementation Data Type](#page-124-0)

• [Structure Implementation Data Type](#page-124-1)

• [Array Implementation Data Type](#page-124-2)

• [Union Implementation Data Type](#page-124-3)

• [Variant Implementation Data Type](#page-124-4)

• [String Implementation Data Type](#page-124-5)

• [Vector Implementation Data Type](#page-124-6)

<span id="page-124-0"></span>• [Enumeration Data Type](#page-125-7)

[tionDataType](#page-179-0) of [category](#page-178-0) VALUE.

can be one of the listed kinds again.

of the listed kinds again.

one of the listed kinds again.

the [ImplementationDataType](#page-179-0) set to STRING.

dimension.

125 of 224

• [Associative Map Implementation Data Type](#page-125-5)

A Primitive Implementation Data Type is classified either by the [category](#page-178-0) attribute set to VALUE and that it directly refers to a [SwBaseType](#page-208-5) in the role [baseType](#page-209-0) of its [SwDataDefProps](#page-209-1); or by a [Redefinition Implementation Data Type](#page-125-6), which, after all type references have been resolved, boils down to an [Implementa-](#page-179-0)

<span id="page-124-2"></span>An Array Implementation Data Type is classified by the [category](#page-178-0) attribute set to ARRAY and that it defines [ImplementationDataTypeElement](#page-180-1)s for each dimension of the array. The [arraySize](#page-180-2) specifies the number of array elements of the

<span id="page-124-1"></span>A Structure Implementation Data Type is classified by the [category](#page-178-0) attribute of the [ImplementationDataType](#page-179-0) set to STRUCTURE and that it has [Imple](#page-180-1)[mentationDataTypeElement](#page-180-1)s. Each [ImplementationDataTypeElement](#page-180-1) itself

<span id="page-124-3"></span>A Union Implementation Data Type is classified by the [category](#page-178-0) attribute of the [ImplementationDataType](#page-179-0) set to UNION and that it has [Implementation-](#page-180-1)[DataTypeElement](#page-180-1)s. Each [ImplementationDataTypeElement](#page-180-1) itself can be one

A Variant Implementation Data Type is classified by the [category](#page-178-0) attribute of the [ImplementationDataType](#page-179-0) set to VARIANT and that it has [Implementa](#page-180-1)[tionDataTypeElement](#page-180-1)s. Each [ImplementationDataTypeElement](#page-180-1) itself can be

A String Implementation Data Type is classified by the [category](#page-178-0) attribute of

A Vector Implementation Data Type is classified by the [category](#page-178-0) attribute of the [ImplementationDataType](#page-179-0) set to VECTOR and that it has one [Implementa](#page-180-1)[tionDataTypeElement](#page-180-1). The [ImplementationDataTypeElement](#page-180-1) itself can be

— AUTOSAR CONFIDENTIAL —

<span id="page-124-6"></span><span id="page-124-5"></span><span id="page-124-4"></span>Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For more details, see chapter 3.3.3.1 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

• [Redefinition Implementation Data Type](#page-125-6)

one of the listed kinds again.

of its [SwDataDefProps](#page-209-1).

<span id="page-125-3"></span>tainer,

<span id="page-125-0"></span>[tionDataType](#page-179-0).

*[RS\\_CM\\_00003\)](#page-10-5)*

126 of 224

<span id="page-125-1"></span>*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

it has two [ImplementationDataTypeElement](#page-180-1)s.

erencing a [CompuMethod](#page-167-0), where the [CompuMethod](#page-167-0) has:

<span id="page-125-7"></span>• the [category](#page-178-0) attribute set to TEXTTABLE,

<span id="page-125-4"></span>**8.1.2.5.2 Naming of Implementation Data Types**

**8.1.2.5.3 Primitive Implementation Data Type**

<span id="page-125-2"></span>[Type](#page-162-3) has a [nativeDeclaration](#page-164-3) attribute.

For more details, see chapter 3.3.3.2 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

For more details, see chapter 3.3.3.3 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

<span id="page-125-5"></span>An Associative Map Implementation Data Type is classified by the [cate](#page-178-0)[gory](#page-178-0) attribute of the [ImplementationDataType](#page-179-0) set to ASSOCIATIVE\_MAP and that

<span id="page-125-6"></span>A Redefinition Implementation Data Type is classified by the [category](#page-178-0) attribute of the referring [ImplementationDataType](#page-179-0) set to TYPE\_REFERENCE and that it refers to an [ImplementationDataType](#page-179-0) in the role [implementationDataType](#page-210-0)

An Enumeration Data Type is classified by a [Primitive Implementation](#page-124-0) [Data Type](#page-124-0) or [ApplicationPrimitiveDataType](#page-160-0) having a [SwDataDefProps](#page-209-1) ref-

• and has a [CompuScales](#page-169-2) container located in the [compuInternalToPhys](#page-167-1) con-

• and the [CompuScales](#page-169-2) container has [CompuScale](#page-167-2)s in role [compuScale](#page-169-3) with point ranges only (i. e. lower and upper limit of a [CompuScale](#page-167-2) are identical).

The data type name is defined by the Implementation Data Type symbol, which is either the [shortName](#page-190-1) or the value of the [symbol](#page-182-1) attribute of the [Implementa-](#page-179-0)

**[SWS\_CM\_00400] Naming of data types by short name** d The [Implementa](#page-125-3)[tion Data Type symbol](#page-125-3) shall be the [shortName](#page-190-1) of the [Implementation-](#page-179-0)[DataType](#page-179-0) if no [symbol](#page-182-1) attribute for this [ImplementationDataType](#page-179-0) is defined. c

**[SWS\_CM\_00401] Naming of data types by symbol** d The [Implementation](#page-125-3) [Data Type symbol](#page-125-3) shall be the value of the [SymbolProps](#page-214-1).[symbol](#page-182-1) attribute of the [ImplementationDataType](#page-179-0) if the [symbol](#page-182-1) attribute is defined. c*[\(RS\\_CM\\_00211,](#page-16-1)*

The Communication Management declares C++ types for all [Primitive Implemen](#page-124-0)[tation Data Types](#page-124-0) defined in the [ServiceInterface](#page-196-0) where the referred [Base-](#page-162-3)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_00402] Primitive Data Type** d For each [Primitive Implementation](#page-124-0) [Data Type](#page-124-0) with a [nativeDeclaration](#page-164-3) attribute, there shall exist the corresponding

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Primitive Imple-](#page-124-0)

**<nativeDeclaration>** is the [nativeDeclaration](#page-164-3) attribute of the referred

The Communication Management declares C++ types for all [Array Implementa](#page-124-2)[tion Data Types](#page-124-2) defined in the [ServiceInterface](#page-196-0). In AUTOSAR Adaptive Platform, the C++ binding of an [Array Implementation Data Type](#page-124-2) could either be implemented as a C-style array or as an std::array. It was chosen to implement it as an std::array, because it avoids several limitations of the C-style arrays, e.g. by

An [Array Implementation Data Type](#page-124-2) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is not related to the real physical dimensions in the memory, but to the ostensible dimensions visible directly at the declaration of the data type. This means, that e.g. even if an [Ar](#page-124-2)[ray Implementation Data Type](#page-124-2) holds elements of [Structure Implementa](#page-124-1)[tion Data Type](#page-124-1) which itself has array or vector elements, the term *one-dimensional*

A *one-dimensional* [Array Implementation Data Type](#page-124-2) aggregates one [Imple](#page-180-1)[mentationDataTypeElement](#page-180-1) which itself is not defined as an [Array Implemen-](#page-124-2)

**[SWS\_CM\_00403] Array Data Type with one dimension** d For each [Array Imple](#page-124-2)[mentation Data Type](#page-124-2) with one dimension, there shall exist the corresponding type

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

type declaration as:

[BaseType](#page-162-3).

• the array type,

<span id="page-126-0"></span>[tation Data Type](#page-124-2).

declaration as:

127 of 224

• the number of dimensions,

applies for the definition of the data type.

where:

using <name> = <nativeDeclaration>;

[mentation Data Type](#page-124-0),

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

<span id="page-126-1"></span>**8.1.2.5.4 Array Implementation Data Type**

having a member size() that provides the size of the array.

An array definition is based on the following information:

• the number of elements for each dimension.

using <name> = std::array<<element>, <size>>;

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Array Implemen-](#page-124-2)

**<element>** is the array element specification. It is defined by the [Implementa-](#page-180-1)

A *multidimensional* [Array Implementation Data Type](#page-124-2) aggregates one [Imple](#page-180-1)[mentationDataTypeElement](#page-180-1) which itself is defined as an [Array Implemen](#page-124-2)[tation Data Type](#page-124-2). This means, that the [ImplementationDataTypeElement](#page-180-1) defined as <element> according to [\[SWS\\_CM\\_00403\]](#page-126-0) is again categorized as a [Array Implementation Data Type](#page-124-2) and aggregates one further [Implementa](#page-180-1)[tionDataTypeElement](#page-180-1). This definition describes a *two-dimensional* [Array Im](#page-124-2)[plementation Data Type](#page-124-2); consequently a type with more dimensions is described

<span id="page-127-0"></span>**[SWS\_CM\_00404] Array Data Type with more than one dimension** d For each [Ar](#page-124-2)[ray Implementation Data Type](#page-124-2) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00403\]](#page-126-0) as base where <element> has a nested std::array for each additional dimension. The total number of dimensions is equal to the number of nested [ImplementationDataType-](#page-180-1)[Element](#page-180-1)s with [category](#page-178-0) ARRAY plus one for the top level [Array Implementa](#page-124-2)[tion Data Type](#page-124-2). The array element itself is specified by the innermost [Implemen](#page-180-1)[tationDataTypeElement](#page-180-1) with [category](#page-178-0) different from ARRAY. c*[\(RS\\_CM\\_00211,](#page-16-1)*

Please note that [\[SWS\\_CM\\_00404\]](#page-127-0) leads to an std::array type definition where the <size> definitions for each dimension are ordered from the leaf to the root [Imple-](#page-180-1)

which is the same layout as the corresponding C-style array type definition where the <size> definitions for each dimension are ordered from the root to the leaf [Imple-](#page-180-1)

The Communication Management declares C++ types for all [Structure Implemen-](#page-124-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<size>** is the [arraySize](#page-180-2) of the Array's [ImplementationDataTypeElement](#page-180-1).

by just nesting more [ImplementationDataTypeElement](#page-180-1)s.

<sup>1</sup> using My2DimArray = std::array<std::array<uint16, 3>, 2>;

[tionDataTypeElement](#page-180-1) which is aggregated by the [Array Implementation](#page-124-2)

where:

[tation Data Type](#page-124-2),

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

[Data Type](#page-124-2),

*[RS\\_CM\\_00003\)](#page-10-5)*

128 of 224

[mentationDataTypeElement](#page-180-1), like e.g.:

[mentationDataTypeElement](#page-180-1), like: <sup>1</sup> typedef uint16 My2DimArray[2][3];

**8.1.2.5.5 Structure Implementation Data Type**

<span id="page-127-1"></span>[tation Data Types](#page-124-1) defined in the [ServiceInterface](#page-196-0).

**[SWS\_CM\_00405] Structure Data Type** d For each [Structure Implementation](#page-124-1)

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Structure Imple-](#page-124-1)

**<elements>** is the record element specification. For each record element defined

configuration. Sequent record elements are separated with a semicolon.

<span id="page-128-0"></span>**[SWS\_CM\_00413] Element specification typed by Base Type** d Record element

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to VALUE and if it refers to an [BaseType](#page-162-3). The meaning of <nativeDeclaration> is identical to [\[SWS\\_CM\\_00402\]](#page-125-2) and the meaning of <name> is the [shortName](#page-190-1) of the [Imple-](#page-180-1)

<span id="page-128-1"></span>**[SWS\_CM\_00414] Element specification typed by Implementation Data Type** d

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to TYPE\_REFERENCE and if it refers to an [ImplementationDataType](#page-179-0). <type> is the [Implementation Data Type symbol](#page-125-3) of the referred [Implementation-](#page-179-0)[DataType](#page-179-0) and <name> is the [shortName](#page-190-1) of the [ImplementationDataTypeEle-](#page-180-1)

<span id="page-128-2"></span>**[SWS\_CM\_00415] Element specification typed by Array** d Record element specifi-

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to AR-RAY. The meaning of <element> and <size> is identical to [\[SWS\\_CM\\_00403\]](#page-126-0) and [\[SWS\\_CM\\_00404\]](#page-127-0). The meaning of <name> is the [shortName](#page-190-1) of the [Implementa-](#page-180-1)

**[SWS\_CM\_00416] Element specification typed by Structure** d Record element

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[mentationDataTypeElement](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

Record element specifications <elements> shall exist as

by one [ImplementationDataTypeElement](#page-180-1) one record element specification <elements> is defined. The record element specifications are ordered according the order of the related [ImplementationDataTypeElement](#page-180-1)s in the input

[Data Type](#page-124-1), there shall exist the corresponding type declaration as:

struct <name> {<elements>};

[mentation Data Type](#page-124-1),

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

<nativeDeclaration> <name>;

<type> <name>;

specifications <elements> shall exist as

[ment](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

std::array<<element>, <size>> <name>;

specifications <elements> shall exist as

struct { <elements> } <name>;

129 of 224

<span id="page-128-3"></span>[tionDataTypeElement](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

cations <elements> shall exist as

where:

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to STRUCTURE. The meaning of <elements> is identical to [\[SWS\\_CM\\_00405\]](#page-127-1). The meaning of <name> is the [shortName](#page-190-1) of the [ImplementationDataTypeElement](#page-180-1). Sequent elements are separated with a semicolon. c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

<span id="page-129-4"></span>**[SWS\_CM\_00417] Element specification typed by Union** d Record element specifi-

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to UNION. The meaning and order of the fields is identical to [\[SWS\\_CM\\_00412\]](#page-130-1). Sequent

<span id="page-129-5"></span>**[SWS\_CM\_00448] Element specification typed by Variant** d Record element speci-

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to VARI-ANT. The meaning and order of the fields is identical to [\[SWS\\_CM\\_00412\]](#page-130-1). Sequent

<span id="page-129-2"></span>**[SWS\_CM\_00420] Element specification typed by String Data Type with [base-](#page-163-2)**

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to

The meaning of <name> is the [shortName](#page-190-1) of the [ImplementationDataTypeEle-](#page-180-1)

<span id="page-129-3"></span>**[SWS\_CM\_00428] Element specification typed by String Data Type with [base-](#page-163-2)**

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to

The meaning of <name> is the [shortName](#page-190-1) of the [ImplementationDataTypeEle-](#page-180-1)

<span id="page-129-0"></span>**[SWS\_CM\_00418] Element specification typed by Vector** d Record element speci-

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to VEC-TOR. The meaning of <element> is identical to [\[SWS\\_CM\\_00408\]](#page-133-0). The meaning of <name> is the [shortName](#page-190-1) of the [ImplementationDataTypeElement](#page-180-1). c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[TypeSize](#page-163-2) of 16** d Record element specifications <elements> shall exist as

**[TypeSize](#page-163-2) of 8** d Record element specifications <elements> shall exist as

elements are separated with a semicolon. c*[\(RS\\_CM\\_00211\)](#page-16-1)*

elements are separated with a semicolon. c*[\(RS\\_CM\\_00211\)](#page-16-1)*

STRING and the [baseTypeSize](#page-163-2) is set to a value of 8.

STRING and the [baseTypeSize](#page-163-2) is set to a value of 16.

[ment](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

[ment](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

fications <elements> shall exist as

std::vector<<element>> <name>;

<span id="page-129-1"></span>*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

130 of 224

cations <elements> shall exist as

union { <elements> } <name>;

fications <elements> shall exist as

std::string <name>;

std::u16string <name>;

ara::com::Variant < <elements> > <name>;

**[SWS\_CM\_00419] Element specification typed by Map** d Record element specifica-

if the [ImplementationDataTypeElement](#page-180-1) has the [category](#page-178-0) attribute set to ASSOCIATIVE\_MAP. The meaning of <key> and <value> is identical to [\[SWS\\_CM\\_00409\]](#page-134-0). The meaning of <name> is the [shortName](#page-190-1) of the [Implemen-](#page-180-1)

<span id="page-130-0"></span>**[SWS\_CM\_01032] Accessing optional record elements inside a [Structure Im](#page-124-1)[plementation Data Type](#page-124-1) that are serialized with the Tag-Length-Value principle.** d For each record element inside a [Structure Implementation Data Type](#page-124-1) which is marked as optional according to [TPS\_MANI\_01083], [TPS\_MANI\_01085]

and [TPS\_MANI\_01084], there shall exist the corresponding type declaration as:

**<name>** is the shortName of the optional [ImplementationDataTypeElement](#page-180-1),

**ara::com::Optional** the template class is specified in [paragraph](#page-117-4) [8.1.2.4.2.](#page-117-4)

**<element datatype>** is the Implementation Data Type Symbol of the [Im-](#page-179-0)

The Communication Management declares C++ types for all [Union Implementa-](#page-124-3)

**[SWS\_CM\_00412] Union Data Type** d For each [Union Implementation Data](#page-124-3)

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Union Implemen-](#page-124-3)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plementationDataType](#page-179-0) of the optional [ImplementationDataTypeEle-](#page-180-1)

ara::com::Optional<element datatype> <name>;

[tationDataTypeElement](#page-180-1). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

ara::com::Optional<bool> my\_bool;

c*[\(RS\\_CM\\_00205,](#page-16-0) [RS\\_SOMEIP\\_00050,](#page-23-4) [RS\\_CM\\_00003\)](#page-10-5)*

<span id="page-130-1"></span>[tion Data Types](#page-124-3) defined in the [ServiceInterface](#page-196-0).

[Type](#page-124-3), there shall exist the corresponding type declaration as:

**8.1.2.5.6 Union Implementation Data Type**

using <name> = union{<elements>};

**<elements>** is the union element specification.

[tation Data Type](#page-124-3),

tions <elements> shall exist as

struct <struct name>{

struct my\_struct {

[ment](#page-180-1).

} e.g.

}

where:

where:

131 of 224

std::map<<key>, <value>> <name>;

For each union element defined by one [ImplementationDataTypeElement](#page-180-1) one union element specification <elements> is defined. The union element specifications are ordered according the order of the related [ImplementationDataTypeElement](#page-180-1)s in the input configuration. Sequent union elements are separated with a semicolon. c

The [Union Implementation Data Type](#page-124-3) element specifications are the same as those defined for [Structure Implementation Data Type](#page-124-1), so the requirements [\[SWS\\_CM\\_00413\]](#page-128-0), [\[SWS\\_CM\\_00414\]](#page-128-1), [\[SWS\\_CM\\_00415\]](#page-128-2), [\[SWS\\_CM\\_00416\]](#page-128-3), [\[SWS\\_CM\\_00417\]](#page-129-4), [\[SWS\\_CM\\_00418\]](#page-129-0), [\[SWS\\_CM\\_00419\]](#page-129-1) and [\[SWS\\_CM\\_00420\]](#page-129-2) are valid for [Union Implementation Data Type](#page-124-3) element specifications accordingly.

A union data type describes a kind of structural overlay. Defining only one sub element

The Communication Management declares C++ types for all [Variant Implemen-](#page-124-4)

**[SWS\_CM\_00449] Variant Data Type** d For each [Variant Implementation Data](#page-124-4)

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Variant Imple-](#page-124-4)

For each Variant element defined by one [ImplementationDataTypeElement](#page-180-1) one union element specification <elements> is defined. The Variant element specifications are ordered according the order of the related [ImplementationDataType-](#page-180-1)[Element](#page-180-1)s in the input configuration. Sequent Variants elements are separated with a

The [Variant Implementation Data Type](#page-124-4) element specifications are the same as those defined for [Structure Implementation Data Type](#page-124-1), so the requirements [\[SWS\\_CM\\_00413\]](#page-128-0), [\[SWS\\_CM\\_00414\]](#page-128-1), [\[SWS\\_CM\\_00415\]](#page-128-2), [\[SWS\\_CM\\_00416\]](#page-128-3), [\[SWS\\_CM\\_00417\]](#page-129-4), [\[SWS\\_CM\\_00418\]](#page-129-0), [\[SWS\\_CM\\_00419\]](#page-129-1) and [\[SWS\\_CM\\_00420\]](#page-129-2) are valid for [Variant Implementation Data Type](#page-124-4) element specifications accord-

A Variant data type describes a kind of structural overlay. Defining only one sub ele-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ment of a VARIANT is therefore not reasonable and indicates an error.

This template class is specified in [paragraph](#page-120-2) [8.1.2.4.3.](#page-120-2)

of a UNION is therefore not reasonable and indicates an error.

<span id="page-131-0"></span>[tation Data Types](#page-124-4) defined in the [ServiceInterface](#page-196-0).

[Type](#page-124-4), there shall exist the corresponding type declaration as:

using <name> = ara::com::Variant< <elements> >;

**<elements>** is the Variant element specification.

**8.1.2.5.7 Variant Implementation Data Type**

[mentation Data Type](#page-124-4),

semicolon. c*[\(RS\\_CM\\_00211\)](#page-16-1)*

*[\(RS\\_CM\\_00211\)](#page-16-1)*

where:

ingly.

132 of 224

**8.1.2.5.8 String Implementation Data Type**

by an std::string or by std::u16string.

shall exist the corresponding type declaration as:

there shall exist the corresponding type declaration as:

A vector definition is based on the following information:

using <name> = std::string;

using <name> = std::u16string;

mented by an std::vector.

<span id="page-132-1"></span>[mentation Data Type](#page-124-6).

sponding type declaration as:

133 of 224

**8.1.2.5.9 Vector Implementation Data Type**

• the data type the vector consists of,

the same sense as described in chapter [8.1.2.5.4.](#page-126-1)

using <name> = std::vector<<element>>;

• the number of dimensions.

The Communication Management declares C++ types for all [String Implementa](#page-124-5)[tion Data Types](#page-124-5) defined in the [ServiceInterface](#page-196-0). In AUTOSAR Adaptive Platform, the C++ binding of a [String Implementation Data Type](#page-124-5) is implemented

<span id="page-132-0"></span>**[SWS\_CM\_00406] String Data Type with [baseTypeSize](#page-163-2) of 8** d For each [String](#page-124-5) [Implementation Data Type](#page-124-5) where the [baseTypeSize](#page-163-2) is set to a value of 8, there

where <name> is the [Implementation Data Type symbol](#page-125-3) of the [String Im-](#page-124-5)

<span id="page-132-2"></span>**[SWS\_CM\_00427] String Data Type with [baseTypeSize](#page-163-2) of 16** d For each [String](#page-124-5) [Implementation Data Type](#page-124-5) where the [baseTypeSize](#page-163-2) is set to a value of 16,

where <name> is the [Implementation Data Type symbol](#page-125-3) of the [String Im-](#page-124-5)

The Communication Management declares C++ types for all [Vector Implementa](#page-124-6)[tion Data Types](#page-124-6) defined in the [ServiceInterface](#page-196-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Vector Implementation Data Type](#page-124-6) is always imple-

A [Vector Implementation Data Type](#page-124-6) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is used with

A *one-dimensional* [Vector Implementation Data Type](#page-124-6) aggregates one [Im](#page-180-1)[plementationDataTypeElement](#page-180-1) which itself is not defined as an [Vector Imple-](#page-124-6)

**[SWS\_CM\_00407] Vector Data Type with one dimension** d For each [Vector Im](#page-124-6)[plementation Data Type](#page-124-6) having only one dimension, there shall exist the corre-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plementation Data Type](#page-124-5). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

[plementation Data Type](#page-124-5). c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Vector Implemen-](#page-124-6)

**<element>** is the vector element specification. It is defined by the [Implementa-](#page-180-1)

For a *one-dimensional* [Vector Implementation Data Type](#page-124-6), as it is given as example for the definition of a *Linear Vector Data Type* in [\[4\]](#page-6-5), the corresponding type

A *multidimensional* [Vector Implementation Data Type](#page-124-6) aggregates one [Im](#page-180-1)[plementationDataTypeElement](#page-180-1) which itself is defined as an [Vector Imple](#page-124-6)[mentation Data Type](#page-124-6). This means, that the [ImplementationDataTypeEle](#page-180-1)[ment](#page-180-1) defined as <element> according to [\[SWS\\_CM\\_00407\]](#page-132-1) is again categorized as a [Vector Implementation Data Type](#page-124-6) and aggregates one further [Implementa](#page-180-1)[tionDataTypeElement](#page-180-1). This definition describes a *two-dimensional* [Vector Im](#page-124-6)[plementation Data Type](#page-124-6); consequently a type with more dimensions is described

**[SWS\_CM\_00408] Vector Data Type with more than one dimension** d For each [Vector Implementation Data Type](#page-124-6) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00407\]](#page-132-1) as base where <element> has a nested std::vector for each additional dimension. The total number of dimensions is equal to the number of nested [Implementation-](#page-180-1)[DataTypeElement](#page-180-1)s with [category](#page-178-0) VECTOR plus one for the top level [Vector Im](#page-124-6)[plementation Data Type](#page-124-6). The vector element itself is specified by the innermost [ImplementationDataTypeElement](#page-180-1) with [category](#page-178-0) different from VECTOR.

For a *two-dimensional* [Vector Implementation Data Type](#page-124-6), as it is given as example for the definition of a *Rectangular Vector Data Type* in [\[4\]](#page-6-5), the corresponding

<span id="page-133-1"></span>**[SWS\_CM\_00450] Maximum size of allocated vector memory** d The maximum size of usable memory for an [ImplementationDataType](#page-179-0) of [category](#page-178-0) VECTOR can be limited using the parameter MAX\_SIZE\_HEAP or MAX\_SIZE\_STACK within an [Allocator](#page-156-3).[category](#page-178-0) as part of a specific [ImplementationDataTypeEle](#page-181-1)[mentExtension](#page-181-1) referenced by a distinct [ImplementationDataType](#page-179-0) as described

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> using DynamicDataArrayImplRectangular = std::vector<std::vector<uint16>>;

one of the data types allowed for the Adaptive Platform.

<sup>1</sup> using DynamicDataArrayImplLinear = std::vector<uint16>;

<span id="page-133-0"></span>by just nesting more [ImplementationDataTypeElement](#page-180-1)s.

[tionDataTypeElement](#page-180-1) which is aggregated by the [Vector Implementa](#page-124-6)[tion Data Type](#page-124-6). The [ImplementationDataTypeElement](#page-180-1) itself can be

where:

[tation Data Type](#page-124-6),

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

declaration would look like this:

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

type declaration would look like this:

134 of 224

<span id="page-133-2"></span>in [\[TPS\\_MANI\\_01100\]](#page-0-0). c*[\(TPS\\_MANI\\_01101\)](#page-23-5)*

**[SWS\_CM\_00451] Namespace specification for an ImplementationDataType of category VECTOR** d The context namespace for an [ImplementationDataType](#page-179-0) of [category](#page-178-0) VECTOR can be specified using the [SymbolProps](#page-214-1) element namespace located in the [ImplementationDataTypeExtension](#page-181-0) referenced by [Implementa-](#page-179-0)

For more details how to model [Vector Implementation Data Type](#page-124-6), see the

The Communication Management declares C++ types for all [Associative Map Im](#page-125-5)[plementation Data Types](#page-125-5) defined in the [ServiceInterface](#page-196-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Associative Map Implementation](#page-125-5)

**[SWS\_CM\_00409] Associative Map Data Type** d For each [Associative Map Im](#page-125-5)[plementation Data Type](#page-125-5), there shall exist the corresponding type declaration as:

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Associative Map](#page-125-5)

**<key>** is the map key type specification. It is defined by the first [Implementation-](#page-180-1)

**<value>** is the mapped value type specification. It is defined by the second [Imple-](#page-180-1)

For a [Associative Map Implementation Data Type](#page-125-5) as it is given as example in chapter *Associative Map Data Type* of [\[4\]](#page-6-5), the corresponding type declaration would

For more details how to model [Associative Map Implementation Data Type](#page-125-5), see the chapter *Associative Map Data Type* of AUTOSAR Manifest Specification doc-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

self can be one of the data types allowed for the Adaptive Platform.

[mentationDataTypeElement](#page-180-1) which is aggregated by the [Associative Map](#page-125-5) [Implementation Data Type](#page-125-5). The [ImplementationDataTypeElement](#page-180-1) it-

[DataTypeElement](#page-180-1) which is aggregated by the [Associative Map Imple](#page-125-5)[mentation Data Type](#page-125-5). The [ImplementationDataTypeElement](#page-180-1) itself can be one of the data types allowed for the Adaptive Platform as long as the requirements on the key data type imposed by the std::map implementation (namely

chapter *Vector Data Type* of AUTOSAR Manifest Specification document [\[4\]](#page-6-5).

**8.1.2.5.10 Associative Map Implementation Data Type**

<span id="page-134-0"></span>[Data Type](#page-125-5) is always implemented by an std::map.

using <name> = std::map<<key>, <value>>;

the applicability of std::less<key>) are met.

[Implementation Data Type](#page-125-5),

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

<sup>1</sup> using MyMap = std::map<uint16, uint8>;

look like this:

ument [\[4\]](#page-6-5).

135 of 224

where:

[tionDataType](#page-179-0). c*[\(TPS\\_MANI\\_01102\)](#page-23-6)*

**8.1.2.5.11 Redefinition of Implementation Data Type**

exist the corresponding type declaration as:

[plementation Data Type](#page-125-6),

using <name> = <type>;

[tationDataType](#page-179-0).

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

**8.1.2.5.12 Enumeration Data Types**

ing an [Enumeration Data Type](#page-125-7).

enum class <name> : <type> {

[mentation Data Type](#page-124-0),

<enumerator-list>

where:

as a value.

names.

laration as:

};

where:

136 of 224

<span id="page-135-0"></span>**[SWS\_CM\_00410] Data Type redefinition** d For each [Redefinition Implemen](#page-125-6)[tation Data Type](#page-125-6) which is typed by an [ImplementationDataType](#page-179-0), there shall

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Redefinition Im-](#page-125-6)

**<type>** is the [Implementation Data Type symbol](#page-125-3) of the referred [Implemen-](#page-179-0)

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an Enumeration is a first-class object and can take any of these enumerators

It is recommended that the underlying type of the enumeration should be explicitly defined to achieve both type safety and a fixed, well-defined size. Additionally, declaring enumerations as scoped enumeration classes avoids the need of unique enumerator

Therefore enumerations being both typed and scoped are used instead of classic C++ enumerations; the underlying type must be provided by the input configuration by defin-

<span id="page-135-1"></span>**[SWS\_CM\_00424] Enumeration Data Type** d For each [Enumeration Data Type](#page-125-7) referenced by the [ServiceInterface](#page-196-0), there shall exist the corresponding type dec-

**<name>** is the [Implementation Data Type symbol](#page-125-3) of the [Primitive Imple-](#page-124-0)

**<type>** is the type of the [Primitive Implementation Data Type](#page-124-0), i.e. the

— AUTOSAR CONFIDENTIAL —

[nativeDeclaration](#page-164-3) attribute of the directly referred [BaseType](#page-162-3) if this [na](#page-164-3)[tiveDeclaration](#page-164-3) exists, else the [Implementation Data Type symbol](#page-125-3)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the [ImplementationDataType](#page-179-0) where, after all type references have been

resolved, the [Primitive Implementation Data Type](#page-124-0) boils down to.

The enumerator names base on the CompuScale code symbolic name as defined

**[SWS\_CM\_00425] Definition of enumerators** d For each [CompuScale](#page-167-2) with point range (i.e., [lowerLimit](#page-168-0) equals [upperLimit](#page-168-1) and both [lowerLimit](#page-168-0).[interval-](#page-184-1)[Type](#page-184-1) and [upperLimit](#page-168-1).[intervalType](#page-184-1) are either missing or set to CLOSED) in the [Enumeration Data Type](#page-125-7), there shall exist the corresponding enumeration nested

**<enumeratorLiteral>** is the name of the enumerator according to the following

1. the C++ compliant identifier specified by the [symbol](#page-168-2) attribute of [CompuS-](#page-167-2)

2. the string specified by the value of [vt](#page-167-3) element of the [CompuConst](#page-166-2) of the

3. the string specified by the value of [shortLabel](#page-168-3) attribute of [CompuScale](#page-167-2) if

**<initializer>** is the [CompuScale](#page-167-2)'s point range used as enumerator initializer,

**<suffix>** shall be "U" if <type> of [\[SWS\\_CM\\_00425\]](#page-136-0) is an unsigned data type (i.e.,

<span id="page-136-2"></span>**[SWS\_CM\_10376] Skip [CompuScale](#page-167-2)s with non-point range** d Any [CompuScale](#page-167-2) with non-point range shall be simply skipped, i.e., no enumeration according to [\[SWS\\_CM\\_00425\]](#page-136-0) shall be generated for those [CompuScale](#page-167-2)s. c*[\(RS\\_CM\\_00211,](#page-16-1)*

<span id="page-136-1"></span>**[SWS\_CM\_00426] Reject incomplete [Enumeration Data Type](#page-125-7)s** d If the input configuration contains an [Enumeration Data Type](#page-125-7) and the name of an enumerator can not be determined according to [\[SWS\\_CM\\_00425\]](#page-136-0), the ara::com generator shall reject this input as an invalid configuration. c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

if the [baseTypeEncoding](#page-163-0) attribute of the directly (via [swDataDefProps](#page-162-1).[base-](#page-209-0)[Type](#page-209-0)) or indirectly (via a chain of TYPE\_REFERENCEs) referred [SwBaseType](#page-208-5) equals NONE (see [constr\_1014] of the AUTOSAR Software Component Template [\[22\]](#page-7-7))), or empty if it is a signed data type (i.e., [baseTypeEncoding](#page-163-0) is

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_CM\\_00425\]](#page-136-0).

<span id="page-136-0"></span>in [TPS\_SWCT\_01569] of the AUTOSAR Software Component Template [\[22\]](#page-7-7).

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

different from NONE).

*[RS\\_CM\\_00003\)](#page-10-5)*

137 of 224

c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00003\)](#page-10-5)*

where:

in the declaration defined by [\[SWS\\_CM\\_00425\]](#page-136-0) as:

rule (lower values indicate higher priority):

<enumeratorLiteral> = <initializer><suffix>,

[cale](#page-167-2) if this attribute is available and not empty,

[CompuScale](#page-167-2) if the value is a valid C++ identifier,

the attribute is available and not empty.

The ara::com API make use of C++ exceptions to notify the user of the API about any errors occurred. ara::com API does hereby strictly follow [\[23,](#page-7-8) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean seperation of exception types into [Checked Exceptions](#page-137-5) and [Unchecked Exceptions](#page-137-4), which ara::com API builds

<span id="page-137-4"></span>The latter ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::com API call, are not formally modeled in the Manifest, and are fully implementation specific.

<span id="page-137-5"></span>The former ones (i.e., Checked Exceptions) can only occur in the context of a call of a service interface method, are formally modeled in the Manifest (as [Application-](#page-159-0)

The types described in this chapter are related to [Checked Exceptions](#page-137-5) and the

There are two types of [Checked Exceptions](#page-137-5), which might be thrown in the course

**ServiceNotAvailableException:** This exception indicates that the Communica-

**ApplicationErrorException:** This exception serves as the base class for all

service provider (skeleton) side and transported to the caller (proxy) side.

<span id="page-137-1"></span>**[SWS\_CM\_10352] Definition of ServiceNotAvailableException** d The ServiceNotAvailableException shall be a direct sub-class of std::exception. -

This definition of the ServiceNotAvailableException may be extended by the

<span id="page-137-2"></span>**[SWS\_CM\_10353] Use of ServiceNotAvailableException** d The ServiceNotAvailableException shall be thrown by the Communication Management implementation in case it detects during processing of a method call, that the providing

<span id="page-137-3"></span>**[SWS\_CM\_10354] Definition of ApplicationErrorException** d The ApplicationErrorException shall be a direct sub-class of std::exception which shall provide a pure virtual what method that shall be overridden by all derived classes.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

service instance has already stopped offering the service. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>1</sup> class ApplicationErrorException: public std::exception

<sup>1</sup> class ServiceNotAvailableException: public std::exception

Communication Management software provider. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

tion Management implementation detected during the processing of a method call, that the providing service instance has already stopped offering the service.

kinds of exceptions related to the [ApplicationError](#page-159-0)s defined on meta-model level for a specific [ServiceInterface](#page-196-0). They are created at the application level

[Error](#page-159-0)s), and are fully covered by the AUTOSAR standard.

<span id="page-137-0"></span>**8.1.2.6 Error Exception Types**

corresponding [ApplicationError](#page-159-0)s.

of a service method call on the proxy side:

Thus the definition should look the following way:

Thus the definition should look the following way:

upon.

<sup>2</sup> { <sup>3</sup> };

138 of 224

<sup>4</sup> virtual **const char** \*what() **const** noexcept override = 0;

munication Management software provider. c*[\(RS\\_CM\\_00211\)](#page-16-1)*

This definition of the ApplicationErrorException may be extended by the Com-

<span id="page-138-0"></span>**[SWS\_CM\_10355] Use of ApplicationErrorException** d The Application-ErrorException shall serve as a base class for all kinds of exceptions related to the [ApplicationError](#page-159-0)s defined on meta-model level for a specific [ServiceInter-](#page-196-0)

<span id="page-138-1"></span>**[SWS\_CM\_10356] Definition of sub-classes of ApplicationErrorException** d For each [ApplicationError](#page-159-0) composed by a [ServiceInterface](#page-196-0) in role [possi](#page-196-3)[bleError](#page-196-3), a dedicated direct sub-class of ApplicationErrorException shall be defined. Hereby the name of this subclass shall be the [shortName](#page-190-1) of the [Applica-](#page-159-0)

This sub-class shall override the what method in order to return a descriptive error

Additionally for every [ArgumentDataPrototype](#page-161-0) referenced by the [Application-](#page-159-0)[Error](#page-159-0) in role [errorContext](#page-159-1) the sub-class shall contain a dedicated getter method named get\_<CSO.SN>\_<ADP.SN> where <CSO.SN> is the [shortName](#page-190-1) of the [ClientServerOperation](#page-165-0) which contains the referenced [ArgumentDataProto](#page-161-0)[type](#page-161-0) and <ADP.SN> is the [shortName](#page-190-1) of the [ArgumentDataPrototype](#page-161-0). The return type of this getter method shall be the [Implementation Data Type sym](#page-125-3)[bol](#page-125-3) (<IDTS>) of the [ArgumentDataPrototype](#page-161-0) according to [\[SWS\\_CM\\_00401\]](#page-125-1) and

<sup>2</sup> {

<sup>5</sup> };

<sup>3</sup> public:

[face](#page-196-0). c*[\(RS\\_CM\\_00211\)](#page-16-1)*

[tionError](#page-159-0) (<AE.SN>).

<sup>2</sup> {

<sup>3</sup> public:

<sup>8</sup> [..] <sup>9</sup> };

139 of 224

message containing the following information:

<ADP1.SN>, [..]);

• the [shortName](#page-190-1) of the [ApplicationError](#page-159-0)

• the [errorCode](#page-159-2) of the [ApplicationError](#page-159-0)

• the fully qualified [shortName](#page-190-1) of the [ServiceInterface](#page-196-0)

[\[SWS\\_CM\\_00400\]](#page-125-0). - Thus the definition should look the following way:

<sup>5</sup> **const char** \*what() **const** noexcept final override; <sup>6</sup> **const** <IDTS0>& get\_<CSO0.SN>\_<ADP0.SN>() **const**; <sup>7</sup> **const** <IDTS1>& get\_<CSO1.SN>\_<ADP1.SN>() **const**;

cation Management software provider. c*[\(RS\\_CM\\_00211\)](#page-16-1)*

<sup>1</sup> class <ApplicationError.SN>: public ApplicationErrorException

<sup>4</sup> <ApplicationError.SN>(<IDTS0> <CSO0.SN>\_<ADP0.SN>, <IDTS1> <CSO1.SN>\_

This definition of the <ApplicationError.SN> may be extended by the Communi-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Some data types are used only in context of e2e-protected communication of events.

<span id="page-139-1"></span>**[SWS\_CM\_90421] ara::com:E2E\_state\_machine::E2Echeckstatus** d The Communication Management shall provide an enumeration ara::com::E2E\_state\_machine::E2ECheckStatus which represents the

• Ok: OK: the checks of the sample in this cycle were successful (including counter

• WrongSequence: The checks of the sample in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta.

• Error: Error not related to counters occurred (e.g. wrong crc, wrong length,

• NotAvailable: No value has been received yet (e.g. during initialization). This

• NoNewData: No new data is available (assuming a sample has already been

The E2E State is determined by checking a history of CheckStatuses.

cording to e2e checks, sample(s) *can* be used.

<span id="page-139-2"></span>**[SWS\_CM\_90422] ara::com:E2E\_state\_machine::E2EState** d The Communication Management shall provide an enumeration ara::com:E2E\_state\_machine::E2EState which represents in what state is the e2e check of the sample(s) of the event. If E2EState is Valid, then the

• Valid: Communication of the samples of this event functioning properly ac-

• Init: No data from the publisher is available since the initialization, sample(s)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• NoData: State before E2E protection is initialized, sample cannot be used.

<span id="page-139-0"></span>**8.1.2.7 E2E Related Data Types**

results of the check of a single sample:

• Repeated: sample has a repeated counter.

is used as the initialization value for the buffer.

received since the initialization).

<sup>1</sup> enum class E2ECheckStatus : uint8\_t

check).

<sup>2</sup> {

<sup>9</sup> };

<sup>3</sup> Ok,

<sup>4</sup> Repeated, <sup>5</sup> WrongSequence,

<sup>7</sup> NotAvailable, <sup>8</sup> NoNewData

c*[\(RS\\_E2E\\_08534\)](#page-20-1)*

sample(s) can be used.

cannot be used.

140 of 224

<sup>6</sup> Error,

wrong Data ID).

• Invalid: Communication of the sample of this event not functioning properly,

<span id="page-140-0"></span>The E2EResult is a class providing E2ECheckStatus and E2EState.

<sup>3</sup> e2e::state\_machine::CheckStatus GetCheckStatus() const noexcept;

ara::com::E2E\_state\_machine::E2ECheckStatus.

<sup>4</sup> e2e::state\_machine::State GetState() const noexcept;

**[SWS\_CM\_90423] E2EResult** d The Communication Management shall provide a C++ class named ara::com::e2exf::Result which provides ara::com::E2E\_state\_machine::E2EState and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

sample(s) *cannot* be used.

<sup>1</sup> enum class E2EState : uint8\_t

<sup>2</sup> {

<sup>7</sup> };

<sup>3</sup> Valid, <sup>4</sup> NoData, <sup>5</sup> Init, <sup>6</sup> Invalid

c*[\(RS\\_E2E\\_08534\)](#page-20-1)*

<sup>1</sup> class E2EResult {

c*[\(RS\\_E2E\\_08534\)](#page-20-1)*

<sup>2</sup> public:

141 of 224

<sup>5</sup> };

The [ServiceInterface](#page-196-0) description is the input for the generation of the service API

The proxy and skeleton header files contain different classes representing the [Servi-](#page-196-0)

**[SWS\_CM\_00002] Service skeleton class** d The Communication Management shall provide the definition of a C++ class named <name>Skeleton in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01006\]](#page-98-1), where <name> is the

<span id="page-141-4"></span>**[SWS\_CM\_00003] Service skeleton Event class** d For each [VariableDataPro](#page-217-3)[totype](#page-217-3) defined in the [ServiceInterface](#page-196-0) in the role [event](#page-196-1) the definition of a C++ class using the [shortName](#page-190-1) of the [VariableDataPrototype](#page-217-3) shall be provided in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-98-3).

<span id="page-141-5"></span>**[SWS\_CM\_00007] Service skeleton Field class** d For each [Field](#page-175-0) defined in the [ServiceInterface](#page-196-0) in the role [field](#page-196-2) the definition of a C++ class using the [short-](#page-190-1)[Name](#page-190-1) of the [Field](#page-175-0) shall be provided in the service skeleton header file within the

<span id="page-141-2"></span>**[SWS\_CM\_00004] Service proxy class** d The Communication Management shall provide the definition of a C++ class named <name>Proxy in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01007\]](#page-98-2), where <name> is the [Ser-](#page-196-0)

<span id="page-141-3"></span>**[SWS\_CM\_00005] Service proxy Event class** d For each [VariableDataProto](#page-217-3)[type](#page-217-3) defined in the [ServiceInterface](#page-196-0) in the role [event](#page-196-1) the definition of a C++

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-141-1"></span>[ceInterface](#page-196-0) itself and its elements [event](#page-196-1), [method](#page-196-4) and [field](#page-196-2).

<sup>1</sup> class <ServiceInterface.shortName>Skeleton {

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ServiceInterface.shortName>Proxy {

namespace defined by [\[SWS\\_CM\\_01031\]](#page-99-1).

<sup>1</sup> class <Field.shortName> {

[viceInterface](#page-196-0).[shortName](#page-190-1).

<span id="page-141-0"></span>**8.1.3 API Reference**

header files content.

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

142 of 224

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00219\)](#page-19-8)*

c*[\(RS\\_CM\\_00201\)](#page-12-0)*

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

[ServiceInterface](#page-196-0).[shortName](#page-190-1).

class using the [shortName](#page-190-1) of the [VariableDataPrototype](#page-217-3) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-98-3).

**[SWS\_CM\_00006] Service proxy Method class** d For each [ClientServerOpera](#page-165-0)[tion](#page-165-0) defined in the [ServiceInterface](#page-196-0) in the role [method](#page-196-4) the definition of a C++ class using the [shortName](#page-190-1) of the [ClientServerOperation](#page-165-0) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01015\]](#page-99-0).

**[SWS\_CM\_00008] Service proxy Field class** d For each [Field](#page-175-0) defined in the [Ser](#page-196-0)[viceInterface](#page-196-0) in the role [field](#page-196-2) the definition of a C++ class using the [shortName](#page-190-1) of the [ServiceInterface](#page-196-0) shall be provided in the service proxy header file within the

The following sub-chapters describe the content of the previously defined classes.

<span id="page-142-1"></span>**[SWS\_CM\_00101] Method to offer a service** d The Communication Management shall provide an OfferService method as part of the ServiceSkeleton class to

**[SWS\_CM\_00102] Uniqueness of offered service** d The Communication Management shall check the offered service for uniqueness. If the same or another service with the same service ID and instance ID is already registered the Communication

<span id="page-142-3"></span>**[SWS\_CM\_00103] Protocol where a service is offered** d When a new service is offered by the application the Communication Management shall check over which protocols this service shall be offered. This information is configured in the class of [Servi](#page-197-0)[ceInterfaceDeployment](#page-197-0) referencing the offered [ServiceInterface](#page-196-0) in the role

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Management shall skip further processing. c*[\(RS\\_CM\\_00200,](#page-11-0) [RS\\_CM\\_00101\)](#page-10-1)*

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ClientServerOperation.shortName> {

<span id="page-142-5"></span>c*[\(RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213\)](#page-18-0)*

namespace defined by [\[SWS\\_CM\\_01031\]](#page-99-1).

<sup>1</sup> class <Field.shortName> {

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

c*[\(RS\\_CM\\_00216\)](#page-19-7)*

<span id="page-142-0"></span>**8.1.3.1 Offer service**

offer a service to applications.

void OfferService();

<span id="page-142-2"></span>c*[\(RS\\_CM\\_00101\)](#page-10-1)*

143 of 224

<span id="page-142-4"></span>c*[\(RS\\_CM\\_00103\)](#page-11-2)*

[serviceInterface](#page-197-6). According of the type of the [ServiceInterfaceDeployment](#page-197-0) the Communication Management shall trigger the service offering over respective pro-

<span id="page-143-3"></span>**[SWS\_CM\_00111] Method to stop offering a service** d The Communication Management shall provide a StopOfferService method as part of the ServiceSkeleton

<span id="page-143-2"></span>**[SWS\_CM\_00130] Creation of service skeleton** d The Communication Management shall provide a constructor for each specific ServiceSkeleton class taking two ar-

• InstanceIdentifier: The identifier of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

The identifier shall be unique, so using the same instance identifier for the cre-

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-111-3) for the type definition and

ation of more than one skeleton instance shall raise an exception.

ara::com::MethodCallProcessingMode::kEvent

Inside the specific Event class belonging to the specific ServiceSkeleton class a Send method shall be provided to initiate sending the corresponding event .To support sending of events where the data is owned by the application and continuously updated and the data is explicitly created for sending the Send method shall be provided in two ways: One where the application is owner of the data and the Send method makes a copy for sending and one where Communication Management is responsible for the data and the application is not allowed to do anything with the data after sending.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tocol. c*[\(RS\\_CM\\_00101\)](#page-10-1)*

c*[\(RS\\_CM\\_00105\)](#page-11-1)*

ServiceSkeleton(

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-143-1"></span>**8.1.3.3 Send event**

);

<span id="page-143-4"></span>144 of 224

guments:

void StopOfferService();

<span id="page-143-0"></span>**8.1.3.2 Service skeleton creation**

class to stop offering services to applications.

[\[SWS\\_CM\\_00302\]](#page-105-0) for the type definition.

ara::com::InstanceIdentifier instance, ara::com::MethodCallProcessingMode mode =

[\[SWS\\_CM\\_00198\]](#page-145-1) for more details on the behavior.

**[SWS\_CM\_00162] Send event where application is responsible for the data** d The Send method of the specific Event class where the application is responsible for the data and the Communication Management creates a copy for sending takes in the input parameter data, the data to send and sends it to all subscribed applications. This version of the Send method shall be used whenever the application wants to work

<span id="page-144-1"></span>**[SWS\_CM\_90437] Send event where Communication Management is responsible for the data** d The Send method of the specific Event class where the Communication Management is responsible for the data and the application is not allowed to access the data after sending takes in the input parameter data, the data to send and sends

void Event::Send(ara::com::SampleAllocateePtr <SampleType> data);

Before sending the event the corresponding data has to be requested from the Communication Management (see [\[SWS\\_CM\\_90438\]](#page-144-2)) and filled with the respective data. c

**[SWS\_CM\_90438] Allocating data for event transfer** d Data shall be requested by calling the Allocate method of the specific Event class. By calling the Send method with the data, it is ensured that the data will be freed by the Communication Manage-

This version of the Send method shall be used whenever the data is created explicitly for sending and no further processing is happening afterward by the application itself.

See [\[SWS\\_CM\\_00308\]](#page-109-1) for the type definition of SampleAllocateePtr and ARA-

<span id="page-144-3"></span>**[SWS\_CM\_00191] Provision of method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each provided method of the service. The name of this method and its parameters are derived from the signature of the pro-

The service method input parameters shall become input parameters of the respective

An Output type combining the possible output parameters and optional return values

The method shall return an ara::com::Future object wrapping the output parame-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::com::SampleAllocateePtr <SampleType> Event::Allocate();

ComAPI explanatory document [\[1\]](#page-6-2) for more details on the behavior.

further with the data.

c*[\(RS\\_CM\\_00201\)](#page-12-0)*

<span id="page-144-2"></span>*[\(RS\\_CM\\_00201\)](#page-12-0)*

c*[\(RS\\_CM\\_00201\)](#page-12-0)*

vided service method.

145 of 224

ters and return values as result.

<span id="page-144-0"></span>**8.1.3.4 Provide a service method**

method defined inside the ServiceSkeleton class.

shall be provided inside the ServiceSkeleton class.

ment.

it to all subscribed applications.

void Event::Send(const SampleType &data);

A corresponding subclass providing implementations for the methods shall be created

<span id="page-145-2"></span>**[SWS\_CM\_90434] Provision of a Fire and Forget method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each pro-

The name of this method and its parameters are derived from the signature of the pro-

The Fire and Forget method input parameters shall become input parameters of

A corresponding subclass providing implementations for the Fire and Forget methods shall be created to implement the Fire and Forget method of a respec-

<span id="page-145-1"></span>**[SWS\_CM\_00198] Set service method processing mode** d With the instantiation of a specific ServiceSkeleton class, the mode for processing service method invocations is set by providing an ara::com::MethodCallProcessingMode as a parameter of the constructor. The mode allows the implementation providing the service method to select how the incoming service method invocations are processed. The selection is valid for all the methods of the specific ServiceSkeleton instance. The

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

data type representing the processing modes is defined by [\[SWS\\_CM\\_00301\]](#page-111-3).

the respective method defined inside the ServiceSkeleton class.

The Fire and Forget method shall have no return values.

to implement the methods of a respective ServiceSkeleton.

virtual ara::com::Future <Method1Output> Method1(

vided Fire and Forget method of the service.

struct Method1Output {

TypeResult result;

...

... ) = 0;

... ) = 0;

146 of 224

c*[\(RS\\_CM\\_00225\)](#page-20-14)*

c*[\(RS\\_CM\\_00211\)](#page-16-1)*

}

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

vided Fire and Forget method.

tive ServiceSkeleton.

virtual void FF\_Method1(

TypeInputParameter1 input1, TypeInputParameter2 input2,

<span id="page-145-0"></span>**8.1.3.5 Processing of service methods**

The following processing modes shall be supported:

• **Polling** (enumeration element kPoll): Instead of calling a provided service method, the Communication Management software collects incoming service method invocations. The processing of each invocation is explicitly triggered by the implementation providing the service method using the mechanism defined

• **Event-driven, concurrent** (enumeration element kEvent): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed and will be processed concur-

• **Event-driven, sequential** (enumeration element kEventSingleThread): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed, but will not be processed concurrently on provider side, by instead executing them one after the other to avoid the need of synchronization mechanisms in the implementation

<span id="page-146-1"></span>**[SWS\_CM\_00199] Process Service method invocation** d Inside the specific ServiceSkeleton class, a ProcessNextMethodCall method shall be provided. This method allows the implementation providing the service method to trigger the execution of the next service consumer method call at a specific point of time if the processing

The method shall return an ara::com::Future object wrapping a bool parameter as return value. A returned value true indicates that there is at least one pending invocation, returning false indicates the opposite. Additionally, the returned ara::com::Future object allows to register a callback function which is invoked

<span id="page-146-2"></span>**[SWS\_CM\_10362] Raising checked exceptions for application errors** d Whenever on the skeleton side of a service method an [ApplicationError](#page-159-0) – according to the interface description in the Manifest – is detected, the sub-class of Application-ErrorException representing this [ApplicationError](#page-159-0) (see [\[SWS\\_CM\\_10356\]](#page-138-1)) simply shall be stored into the ara::com::Promise object, from which the ara::com::Future is returned to the caller. c*[\(RS\\_CM\\_00211,](#page-16-1) [RS\\_CM\\_00212,](#page-17-0)*

<span id="page-146-3"></span>**[SWS\_CM\_00114] Registering Getters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterGetHandler method shall be

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

when the next pending execution of a method request is finished.

ara::com::Future<bool> ProcessNextMethodCall();

in [\[SWS\\_CM\\_00199\]](#page-146-1).

This is the default mode.

providing the service method.

c*[\(RS\\_CM\\_00211\)](#page-16-1)*

c*[\(RS\\_CM\\_00211\)](#page-16-1)*

147 of 224

*[RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00214\)](#page-18-1)*

<span id="page-146-0"></span>**8.1.3.6 Registering get handlers for fields**

mode is set to Polling.

rently on provider side by using different threads.

provided to give the possibility to register a GetHandler. This GetHandler (if registered) shall be called by the implementation whenever the Communication Manage-

<span id="page-147-1"></span>**[SWS\_CM\_00115] Existence of RegisterGetHandler method** d The existence of RegisterGetHandler as part of the Field class shall be controlled by [Field](#page-175-0).[has-](#page-175-2)

<span id="page-147-2"></span>**[SWS\_CM\_00116] Registering Setters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterSetHandler function shall be provided to give the possibility to register a SetHandler. This SetHandler (if registered) shall be called by the implementation whenever the Communication Manage-

const FieldType& value)> setHandler);

<span id="page-147-3"></span>**[SWS\_CM\_00117] Existence of the RegisterSetHandler method** d The existence of RegisterSetHandler as part of the Field class shall be controlled by [Field](#page-175-0).[has-](#page-175-3)

<span id="page-147-4"></span>**[SWS\_CM\_00119] Update Function** d Inside the specific Field class belonging to the specific ServiceSkeleton class an Update function shall be provided to initiate the transmission of updated field data to the subscribers. See [\[SWS\\_CM\\_00162\]](#page-143-4) for

<span id="page-147-5"></span>**[SWS\_CM\_00128] Ensuring the existence of valid Field values** d If a service containing a Field is offered, an [Unchecked Exception](#page-137-4) shall be raised, if Update()

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

std::function<ara::com::Future<FieldType>(

std::function<ara::com::Future<FieldType>(

the required behavior. The Update method shall look as follows:

has not been called yet and one or more of the following applies:

• hasGetter = true and a Getter has not yet been registered.

void Field::Update(const FieldType &value);

)> getHandler);

<span id="page-147-0"></span>**8.1.3.7 Registering set handlers for fields**

ment receives a Get.

c*[\(RS\\_CM\\_00218\)](#page-19-4)*

void RegisterGetHandler(

[Getter](#page-175-2). c*[\(RS\\_CM\\_00218\)](#page-19-4)*

ment receives a Set.

c*[\(RS\\_CM\\_00218\)](#page-19-4)*

c*[\(RS\\_CM\\_00218\)](#page-19-4)*

<span id="page-147-6"></span>c*[\(RS\\_CM\\_00218\)](#page-19-4)*

148 of 224

void RegisterSetHandler(

[Setter](#page-175-3). c*[\(RS\\_CM\\_00218\)](#page-19-4)*

• hasNotifier = true

**[SWS\_CM\_00129] Ensuring existence of SetHandler** d Upon a call to OfferService() in a skeleton implementation for a given service, an [Unchecked Exception](#page-137-4) shall be raised, if for at least one contained Field having hasSetter = true no

The Communication Management shall provide a FindService method as part of the ServiceProxy class to enable applications to find services. To support event-based and time-triggered systems the FindService method shall be provided in a handler

<span id="page-148-1"></span>**[SWS\_CM\_00122] Find service with immediately returned request** d The Find-Service method of the ServiceProxy class with immediately returned request takes an instance ID qualifying the wanted instance of the service as optional input param-

As result a container containing handles for all matching service instances is returned.

static ara::com::ServiceHandleContainer<<ProxyClassName>::HandleType>

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-148-2"></span>**[SWS\_CM\_00123] Find service with handler registration** d The StartFindService method of the ServiceProxy class with handler registration takes as input parameters a FindServiceHandler or a FindServiceHandlerExt, fitting for the corresponding ServiceProxy class which gets called upon detection of a matching service, and optionally an instance ID qualifying the wanted instance of the service. If no instance is specified any instance of the service matches. As result a Find-ServiceHandle for this search/find request is returned, which is needed to stop the

ara::com::FindServiceHandler<<ProxyClassName>::HandleType> handler,

ara::com::FindServiceHandlerExt<<ProxyClassName>::HandleType> handler,

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

For the definition of the types used in the StartFindService signature, see:

eter. If no instance is specified, any instance of the service matches.

FindService(ara::com::InstanceIdentifier instance =

• [\[SWS\\_CM\\_00304\]](#page-107-0) for ServiceHandleContainer,

service availability monitoring and related firing of the given handler.

static ara::com::FindServiceHandle StartFindService(

static ara::com::FindServiceHandle StartFindService(

ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

149 of 224

• [\[SWS\\_CM\\_00302\]](#page-105-0) for InstanceIdentifier.

SetHandler has been registered yet. c*[\(RS\\_CM\\_00218\)](#page-19-4)*

registration and a immediately returned request style.

ara::com::InstanceIdentifier::Any);

[\[SWS\\_CM\\_00004\]](#page-141-2). c*[\(RS\\_CM\\_00102\)](#page-10-2)*

• [\[SWS\\_CM\\_00312\]](#page-106-0) for HandleType,

<span id="page-148-0"></span>**8.1.3.8 Find service**

ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

• [\[SWS\\_CM\\_00303\]](#page-105-1) for FindServiceHandle,

• [\[SWS\\_CM\\_00305\]](#page-107-1) for FindServiceHandler,

• [\[SWS\\_CM\\_00302\]](#page-105-0) for InstanceIdentifier.

• [\[SWS\\_CM\\_00312\]](#page-106-0) for HandleType,

<span id="page-149-2"></span>*[\(RS\\_CM\\_00102\)](#page-10-2)*

<span id="page-149-4"></span>c*[\(RS\\_CM\\_00102\)](#page-10-2)*

*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

150 of 224

provided as input parameter.

<span id="page-149-0"></span>**8.1.3.9 Service proxy creation**

• [\[SWS\\_CM\\_00383\]](#page-107-2) for FindServiceHandlerExt,

[\[SWS\\_CM\\_00004\]](#page-141-2). c*[\(RS\\_CM\\_00102\)](#page-10-2)*

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-149-1"></span>**[SWS\_CM\_00124] Find service handler behavior** d After calling the StartFind-Service method, the FindServiceHandler shall be called by the Communication Management software to receive the found services. By the first call, the Find-ServiceHandler or FindServiceHandlerExt shall receive the initially known matches, if there are any. In following, the FindServiceHandler or FindService-HandlerExt shall be called every time a new matching service instance is found. c

**[SWS\_CM\_00125] Stop find service** d To stop receiving further notifications the ServiceProxy class shall provide a StopFindService method. The FindService-Handle returned by the FindService method with handler registration has to be

**[SWS\_CM\_10382] Calling stop find service for already stopped finds** d Calls to the StopFindService method using a FindServiceHandle obtained from a StartFindService that already has been stopped shall be silently ingnored. c

<span id="page-149-3"></span>**[SWS\_CM\_00131] Creation of service proxy** d The Communication Management shall provide a constructor for each specific ServiceProxy class taking a handle returned by any FindService method of the ServiceProxy class to get a valid

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void StopFindService(ara::com::FindServiceHandle handle)

See [\[SWS\\_CM\\_00303\]](#page-105-1) for the type definition of FindServiceHandle.

ServiceProxy based on the handles returned by FindService.

explicit ServiceProxy::ServiceProxy(HandleType &handle);

For the definition of the types used in the StartFindService signature, see:

**[SWS\_CM\_10382] GetHandle function to return the proxy instance creation handle** d The Communication Management shall provide a GetHandle method for each specific ServiceProxy class to get the handle from which the ServiceProxy in-

<span id="page-150-2"></span>**[SWS\_CM\_00141] Method to subscribe to a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Subscribe method shall be provided to start subscription of the corresponding event. As input parameters the policy regarding cache update (see [\[SWS\\_CM\\_00300\]](#page-108-1)) and the cacheSize of

Note that with ara::com::EventCacheUpdatePolicy::kNewestN policy the cache always contains the last n received events. Where n is equal to the cache-

**[SWS\_CM\_00151] Method to unsubscribe from a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Unsubscribe method

Inside the specific Event class belonging to the specific ServiceProxy class, an Update, a GetCachedSamples and a Cleanup method shall be provided to allow

**[SWS\_CM\_00172] Method to update the event cache** d The Communication Management shall provide an Update method as part of the Event class to update the event cache with the meanwhile received events. As input parameter the Update

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

method allows to specify a FilterFunction to throw away received events.

<span id="page-150-3"></span>Size. The cache will contain less events until n events have been received.

shall be provided to allow for unsubscribing from previously subscribed events.

stance has been created.

c*[\(RS\\_CM\\_00107\)](#page-11-5)*

HandleType ServiceProxy::GetHandle() const;

ara::com::EventCacheUpdatePolicy policy,

<span id="page-150-0"></span>**8.1.3.10 Service event subscription**

the subscription needs to be specified.

void Event::Subscribe(

void Event::Unsubscribe();

<span id="page-150-4"></span>for polling of received events.

<span id="page-150-1"></span>**8.1.3.11 Receive event using polling**

size\_t cacheSize

c*[\(RS\\_CM\\_00103\)](#page-11-2)*

c*[\(RS\\_CM\\_00104\)](#page-11-3)*

151 of 224

);

See [\[SWS\\_CM\\_00312\]](#page-106-0) for the type definition of HandleType.

ara::com::FilterFunction<SampleType> filter = {});

<span id="page-151-0"></span>**[SWS\_CM\_00173] Method to get the cached samples** d The Communication Management shall provide a GetCachedSamples method as part of the Event class to retrieve the current data in the event cache after updating the event cache via the Update method. The return value will be a container containing the events stored in the

const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>>

For the e2e-protected events, after updating the event cache via the Update method, and before calling GetCachedSamples, the current E2EResult needs to be retrieved

<span id="page-151-1"></span>**[SWS\_CM\_00174] Method to clean-up the event cache** d The Communication Management shall provide a Cleanup method as part of the Event class to clean-up the event cache after processing the data retrieved via the GetCachedSamples method. The Cleanup method removes all events from the event cache if the selected caching policy is ara::com::EventCacheUpdatePolicy::kNewestN. Otherwise calling

<span id="page-151-3"></span>**[SWS\_CM\_90424] Provide E2E Result** d Inside the specific e2e-protected Events belonging to the specific ServiceProxy class, the method GetE2EResult shall be

<span id="page-151-2"></span>**[SWS\_CM\_00266] FilterFunction for incoming event filtering** d The FilterFunction takes as input the received event and decides whether to store or throw away the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

const ara::com::e2exf::Result GetE2EResult() const;

event. By returning true the event is stored for further processing.

using FilterFunction = std::function<bool(const S& sample)>

For the definition of the type returned by GetE2EResult signature, see:

For the definition of the types used in the GetCachedSamples signature, see:

bool Event::Update(

&GetCachedSamples() const;

• [\[SWS\\_CM\\_00307\]](#page-108-3) for SampleContainer,

• [\[SWS\\_CM\\_00306\]](#page-108-2) for SamplePtr.

by calling the GetE2EResult method.

the Cleanup method has no effect.

• [\[SWS\\_CM\\_90423\]](#page-140-0) for E2EResult

void Event::Cleanup()

c*[\(RS\\_CM\\_00202\)](#page-13-1)*

c*[\(RS\\_E2E\\_08534\)](#page-20-1)*

template<typename S>

provided.

152 of 224

c*[\(RS\\_CM\\_00202\)](#page-13-1)*

event cache.

c*[\(RS\\_CM\\_00202\)](#page-13-1)*

c*[\(RS\\_CM\\_00202\)](#page-13-1)*

<span id="page-152-0"></span>**8.1.3.12 Receive event by getting triggered**

parameter handler a pointer to the respective function.

to allow for disabling of triggering the application.

void Event::UnsetReceiveHandler()

<span id="page-152-1"></span>**8.1.3.13 Call a service method**

call of a method provided by a server.

c*[\(RS\\_CM\\_00203\)](#page-13-0)*

the provided method.

rameters and return values.

Proxy class.

153 of 224

<span id="page-152-2"></span>**[SWS\_CM\_00181] Enable service event trigger** d To enable that applications get triggered upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a SetReceiveHandler method shall be provided to allow for specifying the function to call upon event arrival. Therefore, it takes as input

void Event::SetReceiveHandler(ara::com::EventReceiveHandler handler)

The EventReceiveHandler constitutes a function without parameters and has to use the Update, Get, and Cleanup methods of the specific Event class to access the retrieved event data. See [\[SWS\\_CM\\_00309\]](#page-109-2) for its definition. c*[\(RS\\_CM\\_00203\)](#page-13-0)*

<span id="page-152-3"></span>**[SWS\_CM\_00182] Event Receive Handler call serialization** d The Communication Management shall serialize calls to the registered EventReceiveHandler function

**[SWS\_CM\_00183] Disable service event trigger** d To disable the triggering of the application upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a UnsetReceiveHandler method shall be provided

<span id="page-152-5"></span>**[SWS\_CM\_00196] Initiate a method call** d The operator() shall be provided inside the specific Method class belonging to the specific ServiceProxy class to allow the

As input parameters, the operator() shall take the respective input parameters of

An Output type combining the possible output parameters and optional return values shall be provided inside the specific Method class belonging to the specific Service-

The operator() shall return an ara::com::Future object wrapping the output pa-

At the point of time when the caller calls the method, the Communication Management software does not know yet if the result shall be returned with synchronous or asynchronous behavior. Therefore the Communication Management software shall instantiate the ara::com::Future object to be returned to the caller, but shall not perform actions which lead to uncontrolled context switches from the caller point of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

view, e.g. an asynchronous event-style mechanism for a wait-on-event.

<span id="page-152-4"></span>as it is not guaranteed that the callback function is re-entrant. c*[\(RS\\_CM\\_00203\)](#page-13-0)*

struct Method1::Output {

TypeResult result;

...

...

);

}

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

c*[\(RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213\)](#page-18-0)*

exception. c*[\(RS\\_CM\\_00212\)](#page-17-0)*

154 of 224

ara::com::Future<Method1::Output> Method1::operator()(

for method completion and result including a possibly thrown exception.

<span id="page-153-2"></span>method call is not propagated to the server side execution of the method.

result is returned to the caller. c*[\(RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213\)](#page-18-0)*

event-style mechanism for a wait-on-event. c*[\(RS\\_CM\\_00212\)](#page-17-0)*

The method call according to [\[SWS\\_CM\\_00196\]](#page-152-5) will return immediately. The caller's selection of a synchronous or asynchronous behavior to get the method output is achieved by the use of the returned ara::com::Future object which is used to query

<span id="page-153-1"></span>**[SWS\_CM\_00194] Cancel the method call** d The destructor of the returned ara::com::Future object shall be used by the caller to cancel the request after issuing a method call. Deleting the returned ara::com::Future object shall result in the abort of the method call and ensure that any related buffers are released and no

This is a mechanism on client side to tell the Communication Management software that the caller is not interested in the method result anymore. Cancellation of the

**[SWS\_CM\_00195] Retrieving results of the method call** d The method get() of the returned ara::com::Future object shall be used to retrieve the result of the method call or to obtain any exception thrown by the method. The call of method get() will block if there is not yet a result available and will return after the result has been received returning an object of the respective Output type or throwing an

<span id="page-153-0"></span>**[SWS\_CM\_00192] Synchronous behavior of method call** d To achieve synchronous behavior of the method call, the methods of ara::com::Future object with blocking behavior shall be used because they only return when the output of the method call according to [\[SWS\\_CM\\_00196\]](#page-152-5) is available: get(), wait(), wait\_for(), wait\_until(). With the call of one of these methods and the result still pending, the Communication Management software is allowed to perform actions which lead to uncontrolled context switches from the caller point of view, e.g. an asynchronous

<span id="page-153-3"></span>**[SWS\_CM\_00193] Asynchronous behavior of method call with polling** d To achieve asynchronous behavior of the method call with polling on the result availability, the non-blocking method is\_ready() of ara::com::Future object shall be used.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

If is\_ready() returns true, the next call of get() shall not block, but immediately

When the user just calls is\_ready() of ara::com::Future and on positive response, finally get() of ara::com::Future, retrieving the result of the method call or any exception thown by the method works polling-based without any overhead in the middleware and uncontrolled context switches due to asynchronous event-style

**[SWS\_CM\_00197] Asynchronous behavior of method call with notification** d To achieve asynchronous behavior of the method call with event-driven notification on the result availability, the non-blocking method then() of ara::com::Future object shall be used. It allows to register a function, which gets asynchronously called in case

<span id="page-154-0"></span>**[SWS\_CM\_10371] Context of thrown checked exceptions** d If during processing of a method call one of the checked exceptions (see section [subsubsection](#page-137-0) [8.1.2.6\)](#page-137-0) occurs, the corresponding checked exception (i.e., either ServiceNotAvailable-Exception or the proper sub-class of ApplicationErrorException) shall be thrown in the context of the ara::com::Future::Get() call. c*[\(RS\\_CM\\_00211,](#page-16-1)*

**[SWS\_CM\_90435] Initiate a Fire and Forget method call** d The operator() shall be provided inside the specific Fire and Forget method belonging to the specific ServiceProxy class to allow the call of a Fire and Forget method

As input parameters, the operator() shall take the respective input parameters of

<span id="page-154-3"></span>**[SWS\_CM\_90436] No checked exceptions thrown for Fire and Forget method calls** d There shall be no checked exceptions (see section [subsubsec](#page-137-0)[tion](#page-137-0) [8.1.2.6\)](#page-137-0) thrown during the processing of a Fire and Forget method calls. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

return the valid value. c*[\(RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00214\)](#page-18-1)*

the future has a valid result. c*[\(RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00215\)](#page-19-2)*

<span id="page-154-2"></span>*[RS\\_CM\\_00212,](#page-17-0) [RS\\_CM\\_00213,](#page-18-0) [RS\\_CM\\_00214\)](#page-18-1)*

the provided Fire and Forget method. The operator() shall not have return values.

void FF\_Method1::operator()( TypeInputParameter1 input1, TypeInputParameter2 input2,

**Note:**

<span id="page-154-1"></span>mechanisms.

provided by a server.

...

155 of 224

c*[\(RS\\_CM\\_00225\)](#page-20-14)*

*[\(RS\\_CM\\_00225\)](#page-20-14)*

);

<span id="page-155-4"></span>**[SWS\_CM\_00112] Method to get the value of a field** d The Communication Management shall provide a Get method as part of the Field class to offer a service to

<span id="page-155-6"></span>**[SWS\_CM\_00132] Existence of getter method** d The existence of the Get method as part of the Field class shall be controlled by [Field](#page-175-0).[hasGetter](#page-175-2). c*[\(RS\\_CM\\_00218\)](#page-19-4)*

<span id="page-155-3"></span>**[SWS\_CM\_00113] Method to set the value of a field** d The Communication Management shall provide a Set method as part of the Field class to offer a service to the

**[SWS\_CM\_00133] Existence of the set method** d The existence of the set method as part of the Field class shall be controlled by [Field](#page-175-0).[hasSetter](#page-175-3). c*[\(RS\\_CM\\_00218\)](#page-19-4)*

<span id="page-155-5"></span>**[SWS\_CM\_00120] Provision of an update notification event for a Field** d If [has-](#page-175-4)[Notifier](#page-175-4) is true, update notification events for the Field shall be provided as of the

• [\[SWS\\_CM\\_00172\]](#page-150-4), [\[SWS\\_CM\\_00173\]](#page-151-0), [\[SWS\\_CM\\_00174\]](#page-151-1) Receive a service

Except that the corresponding methods reside in the Field class instead of the Event

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

applications to request the setting of a new value within the service provider.

ara::com::Future<FieldType> Set(const FieldType& value);

• [\[SWS\\_CM\\_00141\]](#page-150-2) Method to subscribe to a service event

• [\[SWS\\_CM\\_00182\]](#page-152-3) Event Receive Handler call serialization

• [\[SWS\\_CM\\_00181\]](#page-152-2) Enable service event trigger

• [\[SWS\\_CM\\_00183\]](#page-152-4) Disable service event trigger

• [\[SWS\\_CM\\_00151\]](#page-150-3) Method to unsubscribe from a service event

<span id="page-155-0"></span>**8.1.3.14 Get method for fields**

<span id="page-155-1"></span>**8.1.3.15 Set method for fields**

c*[\(RS\\_CM\\_00218\)](#page-19-4)*

<span id="page-155-7"></span>c*[\(RS\\_CM\\_00217\)](#page-19-3)*

following requirements:

event using polling

class. c*[\(RS\\_CM\\_00218\)](#page-19-4)*

156 of 224

request the current value of the service provider.

<span id="page-155-2"></span>**8.1.3.16 Update notification events for fields**

ara::com::Future<FieldType> Get();

<span id="page-156-2"></span>\* aggr This aggregation allows to protect an event or a field notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role serviceInterface.

communication of ServiceInterface elements.

identifies the ServiceInterface that is represented

**Tags:** atp.Status=draft

\* aggr Configuration settings to secure the

**Tags:** atp.Status=draft

by the ServiceInstance.

**Tags:** atp.Status=draft

allocated in memory, for example it can be controlled whether an objects is allocated

[SymbolProps](#page-214-1) \* aggr This aggregation allows for the definition of a

**Table A.2: Allocator**

— AUTOSAR CONFIDENTIAL —

namespace of an Allocator.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

<span id="page-156-3"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes *Note* This meta-class represents the ability to take influence on the way objects are

**Tags:** atp.Status=draft; atp.recommendedPackage=Allocators *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

0..1 ref Reference to a ServiceInterfaceDeployment that

<span id="page-156-0"></span>**A Mentioned Class Tables**

meta-classes mentioned in the context of this document.

service instance in an abstract way.

*Attribute Type Mul. Kind Note*

[End2EndEvent](#page-172-0) [ProtectionProp](#page-172-0)

[ServiceInterfac](#page-197-4) [eElementSecu](#page-197-4) [reComConfig](#page-197-4)

[ServiceInterfac](#page-197-0) [eDeployment](#page-197-0)

on the heap or on the stack.

*Attribute Type Mul. Kind Note*

*PackageableElement*, *[Referrable](#page-190-2)*

[s](#page-172-0)

e2eEventPr otectionPro

secureCom Config

<span id="page-156-1"></span>serviceInterf

namespace (ordered)

157 of 224

*Class* **Allocator**

ace

ps

*Subclasses [ProvidedApServiceInstance](#page-187-0)*, *[RequiredApServiceInstance](#page-191-0)*

*Class AdaptivePlatformServiceInstance* **(abstract)**

For the sake of completeness, this chapter contains a set of class tables representing

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

<span id="page-157-1"></span>serialized data stream. The alignment is specified

0..1 attr Specifies the byte order of data in the serialized

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

referenced dataPrototype in case of an Array. It describes the size of the length field (in Bytes) that will be put in front of the Array in the SOME/IP message. In contrast to Classic AUTOSAR this attribute defines the value for both, fixed-size and

referenced dataPrototype in case of a String. It describes the size of the length field (in Bytes) that will be put in front of the String in the SOME/IP

referenced dataPrototype in case of an Struct. It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

SOMEIPTrans formerSession HandlingEnum

<span id="page-157-0"></span>byteOrder [ByteOrderEnu](#page-164-1) [m](#page-164-1)

sessionHan dling

<span id="page-157-5"></span>sizeOfArray LengthField

<span id="page-157-4"></span>sizeOfString LengthField

<span id="page-157-3"></span>sizeOfStruct LengthField

sizeOfUnion LengthField

sizeOfUnion TypeSelect orField

158 of 224

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *TransformationProps*

<span id="page-157-2"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

in Bits.

data stream.

communication.

dynamic-size arrays.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

**Table A.3: ApSomeipTransformationProps**

— AUTOSAR CONFIDENTIAL —

SOME/IP message.

*Class* **ApplicationArrayDataType**

<span id="page-158-4"></span>data type.

element ApplicationArra

<span id="page-158-2"></span>key [ApplicationAss](#page-158-1)

<span id="page-158-3"></span>value [ApplicationAss](#page-158-1)

159 of 224

yElement

*Class* **ApplicationAssocMapDataType**

*Attribute Type Mul. Kind Note*

[ocMapElement](#page-158-1)

[ocMapElement](#page-158-1)

*Class* **ApplicationAssocMapElement**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-158-5"></span>dynamicArr aySizeProfil

e

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* An application data type which is an array, each element is of the same application

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-159-3)*, *Atp*

*Blueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-162-0)*, *Collectable Element*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

String 0..1 attr Specifies the profile which the array will follow if it

<span id="page-158-0"></span>routine.

**Table A.4: ApplicationArrayDataType**

**Tags:** atp.Status=draft; atp.recommendedPackage=ApplicationDataTypes

*Blueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-162-0)*, *Collectable Element*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-159-3)*, *Atp*

**Table A.5: ApplicationAssocMapDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-169-0)*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes *Note* Describes the properties of the elements of an application map data type.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes *Note* An application data type which is a map and consists of a key and a value

is a variable size array.

1 aggr This association implements the concept of an

1 aggr Key element of the map that is used to uniquely identify the value of the map.

1 aggr Value element of the map that stores the content

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

<span id="page-158-1"></span>**Tags:** atp.Status=draft

associated to a key.

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

*Attribute Type Mul. Kind Note*

*Class ApplicationDataType* **(abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationError**

<span id="page-159-1"></span>errorContex

160 of 224

t

*PackageableElement*, *[Referrable](#page-190-2)*

AUTOSAR software component.

*Attribute Type Mul. Kind Note*

[ArgumentData](#page-161-0) [Prototype](#page-161-0)

*Subclasses ApplicationCompositeDataType*, [ApplicationPrimitiveDataType](#page-160-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

<span id="page-159-3"></span>**Table A.6: ApplicationAssocMapElement**

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

*[AutosarDataType](#page-162-0)*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

<span id="page-159-0"></span>**Table A.7: ApplicationDataType**

interface. It is specific for the particular functionality or service provided by the

platform

**Table A.8: ApplicationError**

— AUTOSAR CONFIDENTIAL —

RTE specification).

to the corresponding error symbol. Note that for error codes certain ranges are predefined (see

Comment=Reserved for AUTOSAR adaptive

\* ref This reference identifies out arguments that shall have a meaning only if an error occurs.

**Tags:** atp.Status=draft; atp.Status

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Note* This is a user-defined error that is associated with an element of an AUTOSAR

<span id="page-159-2"></span>errorCode Integer 1 attr The RTE generator is forced to assign this value

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

it should be used whenever something "physical" is at stake.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationRecordDataType**

application data types.

*Attribute Type Mul. Kind Note*

[ApplicationRec](#page-160-2) [ordElement](#page-160-2)

*Class* **ApplicationRecordElement**

*Attribute Type Mul. Kind Note* – – – – –

element (ordered)

161 of 224

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-160-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* An application data type which can be decomposed into prototypes of other

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-159-3)*, *Atp*

**Table A.10: ApplicationRecordDataType**

*Note* Describes the properties of one particular element of an application record data type. *Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-169-0)*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

**Table A.11: ApplicationRecordElement**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Blueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-162-0)*, *Collectable Element*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

1..\* aggr Specifies an element of a record.

ApplicationrecordDataType.

**Stereotypes:** atpVariation

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a

<span id="page-160-2"></span>**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-159-3)*, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpType*, *[AutosarDataType](#page-162-0)*, *CollectableElement*, *[Identifiable](#page-177-0)*,

<span id="page-160-1"></span>**Table A.9: ApplicationPrimitiveDataType**

*Note* A primitive data type defines a set of allowed values.

<span id="page-161-0"></span>1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

> If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

argument prototype.

• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function

• Arguments in BswModuleEntry already determine a function signature, but the direction is used to specify the semantics, especially of pointer

<span id="page-161-5"></span>arrays.

**Table A.12: ArgumentDataPrototype**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

<span id="page-161-3"></span>inout The argument value is passed to the callee but also passed back from the callee to

**Table A.13: ArgumentDirectionEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

signature looks like eventually.

arguments.

<span id="page-161-2"></span>in The argument value is passed to the callee.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

<span id="page-161-4"></span>out The argument value is passed from the callee to the caller.

*Class* **ArgumentDataPrototype**

<span id="page-161-1"></span>direction [ArgumentDirec](#page-161-5)

um

serverArgu mentImplPo

licy

[tionEnum](#page-161-5)

ServerArgume ntImplPolicyEn

*Enumeration* **ArgumentDirectionEnum**

Types

*Note* Use cases:

*Literal Description*

162 of 224

the caller.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-162-6)*, *[DataPrototype](#page-169-0)*,

<span id="page-162-6"></span>1 tref This represents the corresponding data type.

**Stereotypes:** isOfType

0..1 aggr The properties of this AutosarDataType.

1 aggr This is the actual definition of the base type.

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class AutosarDataPrototype* **(abstract)**

*Referrable*, *[Referrable](#page-190-2)*

[VariableDataPrototype](#page-217-3) *Attribute Type Mul. Kind Note*

*Class AutosarDataType* **(abstract)**

[SwDataDefPro](#page-209-1)

*Package* M2::MSR::AsamHdo::BaseTypes

*PackageableElement*, *[Referrable](#page-190-2)*

*Attribute Type Mul. Kind Note*

BaseTypeDefi

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition*

*Attribute Type Mul. Kind Note*

[ps](#page-209-1)

*Class BaseType* **(abstract)**

type.

nition

*Subclasses* [SwBaseType](#page-208-5)

*Attribute Type Mul. Kind Note*

<span id="page-162-5"></span>type [AutosarDataTy](#page-162-0) [pe](#page-162-0)

<span id="page-162-1"></span>swDataDef Props

<span id="page-162-2"></span>baseTypeD efinition

163 of 224

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-169-0)*, *[Identifiable](#page-177-0)*, *Multilanguage*

*Subclasses* [ArgumentDataPrototype,](#page-161-0) [Field,](#page-175-0) ParameterDataPrototype, PersistencyDataElement,

<span id="page-162-0"></span>**Table A.14: AutosarDataPrototype**

<span id="page-162-3"></span>**Table A.15: AutosarDataType**

*Note* This abstract meta-class represents the ability to specify a platform dependant base

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

<span id="page-162-4"></span>**Table A.16: BaseType**

— AUTOSAR CONFIDENTIAL —

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

*Note* Base class for prototypical roles of an AutosarDataType.

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-159-3)*

BaseType is encoded, e.g. in an ECU within a

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

0..1 attr This attribute specifies the byte order of the base

**Tags:** xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=100

**Tags:** atp.Status=obsolete xml.sequenceOffset=80

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

type.

bits.

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Attribute Type Mul. Kind Note*

BaseTypeEnco dingString

<span id="page-163-0"></span>baseTypeE ncoding

<span id="page-163-2"></span>baseTypeSi

maxBaseTy peSize

memAlignm

ent

164 of 224

<span id="page-163-1"></span>byteOrder [ByteOrderEnu](#page-164-1) [m](#page-164-1)

ze

base type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into a header file. For

0..1 attr This attribute describes the declaration of such a

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring ImplementationDataTypes will not be generated

If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and

This is required to ensure the consistent handling and interpretation by software components, RTE,

example

Results in

as a typedef by RTE.

COM and MCM systems.

**Tags:** xml.sequenceOffset=120

baseTypeSize.

differ depending on the architecture of the processing unit. If the least significant byte is stored at the lowest address, this architecture is called little endian and

ByteOrder is very important in case of communication between different PUs or

Most significant byte shall come at the lowest address (also known as BigEndian or

Most significant byte shall come highest address (also known as LittleEndian or as

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

<span id="page-164-1"></span>**Table A.17: BaseTypeDirectDefinition**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* When more than one byte is stored in the memory the order of those bytes may

BaseType with

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

*Enumeration* **ByteOrderEnum**

Types

ECUs.

as Motorola-Format)

Intel-Format)

*Literal Description*

<span id="page-164-0"></span>mostSignificantByte First

<span id="page-164-2"></span>mostSignificantByte Last

165 of 224

otherwise it is called big endian.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-164-3"></span>nativeDecla ration

0..1 attr This attribute represents the expressed capability

by security, safety, etc.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

\* aggr An argument of this ClientServerOperation

**Stereotypes:** atpVariation

0..1 ref This represents the corresponding ClientServerOperation.

of the client. The client may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific client. The conceptual background of this claim may be driven

ClientComSpec refers to the getter of a Field.

ClientComSpec refers to the setter of a Field.

TransformationComSpecProps which define port-specific configuration for data transformation.

**Tags:** vh.latestBindingTime=blueprintDerivation

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

opaque For opaque data endianness conversion has to be configured to Opaque. See

<span id="page-165-1"></span>**Table A.18: ByteOrderEnum**

getter [Field](#page-175-0) 0..1 ref The existence of this reference indicates that the

setter [Field](#page-175-0) 0..1 ref The existence of this reference indicates that the

\* aggr This references the

<span id="page-165-0"></span>**Table A.19: ClientComSpec**

Time

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-177-0)*,

*MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Attribute Type Mul. Kind Note*

[ArgumentData](#page-161-0) [Prototype](#page-161-0)

AUTOSAR COM Specification for more details.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Client-specific communication attributes (RPortPrototype typed by

**Tags:** atp.EnumerationValue=2

ClientServerInterface).

*Attribute Type Mul. Kind Note*

*Base ARObject*, *RPortComSpec*

yEnum

operation [ClientServerO](#page-165-0)

s

*Class* **ClientServerOperation**

[peration](#page-165-0)

Transformation ComSpecProp

ClientCapabilit

*Class* **ClientComSpec**

<span id="page-165-2"></span>clientCapab

transformati onComSpe cProps

argument (ordered)

166 of 224

ility

fire&forget method (true) or not (false).

\* ref Possible errors that may by raised by the referring

Boolean 0..1 attr This attribute defines whether this method is a

<span id="page-166-3"></span>operation.

[DataPrototype](#page-169-0) 0..1 iref This attribute shall exist if the InstanceRef points

ApplicationDataType.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

to a DataPrototype typed by an

0..1 aggr This attribute shall exist if the InstanceRef points to a DataPrototype typed by an ImplementationDataType.

1 aggr This is the actual content of the constant compu

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=10; xml.type Element=false; xml.typeWrapperElement=false

**Table A.20: ClientServerOperation**

*Note* This meta-class represents the ability to refer to an AUTOSAR DataPrototype in the

<span id="page-166-2"></span>**Table A.21: CompositionDataPrototypeRef**

*Note* This meta-class represents the fact that the value of a computation method scale is

**Table A.22: CompuConst**

— AUTOSAR CONFIDENTIAL —

method scale.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[ApplicationErro](#page-159-0)

*Class* **CompositionDataPrototypeRef**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

ElementInImpl ementationDat atypeInstance

Ref

*Class* **CompuConst**

*Base ARObject*

compuCons tContentTyp

167 of 224

e

constant.

ontent

CompuConstC

*Package* M2::AUTOSARTemplates::AdaptivePlatform::General

context of a CompositionSwComponentType.

[r](#page-159-0)

*Base ARObject*

dataPrototy

elementInI mplDatatyp

pe

e

<span id="page-166-0"></span>fireAndForg

<span id="page-166-1"></span>possibleErr

et

or

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

<span id="page-167-1"></span>compuInter nalToPhys

compuPhys ToInternal

displayForm

at

*Base ARObject*, *CompuConstContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

DisplayFormat

*Package* M2::MSR::AsamHdo::ComputationMethod

computation method.

*Attribute Type Mul. Kind Note*

String

*Class* **CompuScale**

*Base ARObject*

168 of 224

*Note* This meta-class represents the textual content of a scale.

value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*,

<span id="page-167-3"></span>vt VerbatimString 1 attr This represents a textual constant in the

<span id="page-167-0"></span>**Table A.23: CompuConstTextContent**

*Note* This meta-class represents the ability to express the relationship between a physical

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

unit Unit 0..1 ref This is the physical unit of the Physical values for

<span id="page-167-2"></span>**Table A.24: CompuMethod**

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to specify one segment of a segmented

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

which the CompuMethod applies.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

shall be displayed e.g. in documents or measurement and calibration tools.

computation method.

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

supports the case that the scale is not reversible

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=70; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** vh.latestBindingTime=preCompileTime

methods every COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to be summed up. The sum is

The processing has to be done in order of the

particular scale. The name can for example be used to derive a programming language identifier.

CompuScale. The name will be used as is for the code generation, therefore it needs to be unique

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

this type of COMPU-METHOD, that

0..1 aggr <desc> represents a general but brief description

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

0..1 aggr This represents the computation details of the

**Stereotypes:** atpVariation

COMPU-SCALES overlap.

COMPU-SCALE elements.

**Tags:** xml.sequenceOffset=35

**Tags:** xml.sequenceOffset=20

within the generation context.

**Tags:** xml.sequenceOffset=25

**Stereotypes:** atpVariation

xml.sequenceOffset=50

generators to get a C identifier for the

finally transmitted.

xml.sequenceOffset=40

of the object in question.

[CompuConst](#page-166-2) 0..1 aggr This is the inverse value of the constraint. This

per se.

scale.

<span id="page-168-0"></span>lowerLimit [Limit](#page-184-2) 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational

<span id="page-168-3"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the

<span id="page-168-2"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code

<span id="page-168-1"></span>upperLimit [Limit](#page-184-2) 0..1 attr This specifies the upper limit of a of the scale.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewPara

CompuScaleC ontents

desc MultiLanguage

compuInver seValue

compuScal eContents

169 of 224

graph

method. Note that it contains a Variationpoint in order to support blueprints of enumerations.

**Tags:** vh.latestBindingTime=blueprintDerivation

Element=true; xml.sequenceOffset=40; xml.type Element=false; xml.typeWrapperElement=false

xml.roleElement=true; xml.roleWrapper

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Class* **CompuScales**

<span id="page-169-3"></span>compuScal e (ordered)

swDataDef Props

application DataType

implementat ionDataTyp

e

170 of 224

*Base ARObject*, *CompuContent*

*Class DataPrototype* **(abstract)**

*[Referrable](#page-190-2)*

[ps](#page-209-1)

*Class* **DataTypeMap**

*Base ARObject*

[SwDataDefPro](#page-209-1)

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ApplicationDat](#page-159-3)

AbstractImple mentationData

[aType](#page-159-3)

Type

<span id="page-169-2"></span>**Table A.25: CompuScale**

*Note* This meta-class represents the ability to stepwise express a computation method.

[CompuScale](#page-167-2) \* aggr This represents one scale within the compu

Time

<span id="page-169-0"></span>**Table A.26: CompuScales**

<span id="page-169-1"></span>**Table A.27: DataPrototype**

1 ref This is the corresponding

**Table A.28: DataTypeMap**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents the relationship between ApplicationDataType and its

implementing ImplementationDataType.

*Subclasses ApplicationCompositeElementDataPrototype*, *[AutosarDataPrototype](#page-162-6)*

**Stereotypes:** atpVariation

0..1 aggr This property allows to specify data definition

1 ref This is the corresponding ApplicationDataType

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ImplementationDataType.

properties which apply on data prototype level.

*Class* **DataTypeMappingSet**

dataTypeM

modeReque stTypeMap

ap

*Attribute Type Mul. Kind Note*

ModeRequest TypeMap

*Class* **DdsEventDeployment**

Deployment

*[Deployment](#page-194-0)*

*Note* DDS configuration settings for an Event.

*Attribute Type Mul. Kind Note*

*Class* **DdsServiceInterfaceDeployment**

*Attribute Type Mul. Kind Note*

*Note* DDS configuration settings for a ServiceInterface.

Deployment

*Element*

171 of 224

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*,

<span id="page-170-3"></span>ImplementationDataTypes. In addition, it can contain mappings between

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

<span id="page-170-1"></span>**Table A.29: DataTypeMappingSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[ServiceEvent](#page-194-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

atp.recommendedPackage=ServiceInterfaceDeployments

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

— AUTOSAR CONFIDENTIAL —

*PackageableElement*, *[Referrable](#page-190-2)*, *[ServiceInterfaceDeployment](#page-197-0)*, *UploadablePackage*

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-170-2"></span>topicName DDSIdentifier 1 attr Name of the DDS Topic associated with the Event.

**Table A.30: DdsEventDeployment**

<span id="page-170-0"></span>**Tags:** atp.Status=draft

[DataTypeMap](#page-169-1) \* aggr This is one particular association between an

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

ServiceInterface in DDS. This Identifier is encoded in the USER\_DATA QoS of the DomainParticipant associated with the Service Instance and its value is propagated by DDS Discovery messages.

*Attribute Type Mul. Kind Note*

*Class* **E2EProfileConfiguration**

dataIdMode DataIdModeEn um

dataUpdate Period

maxDeltaC ounter

maxErrorSt ateInit

maxErrorSt ateInvalid

maxErrorSt ateValid

minOkState

minOkState Invalid

172 of 224

Init

*Attribute Type Mul. Kind Note*

String 1 attr Unique Identifier that identifies the

**Table A.31: DdsServiceInterfaceDeployment**

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::E2E *Note* This element holds E2E profile specific configuration settings.

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

<span id="page-171-0"></span>**Tags:** atp.Status=draft

0..1 attr This attribute describes the inclusion mode that is

applications are assumed to process

values of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept

the last WindowSize checks, for the state

the last WindowSize checks, for the state

the last WindowSize checks, for the state

last WindowSize checks, for the state

last WindowSize checks, for the state

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

not use this attribute at all.

Counters with values 2, 3 or 4.

one-byte CRC.

PositiveInteger 0..1 attr Maximum allowed difference between two counter

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_VALID.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

— AUTOSAR CONFIDENTIAL —

E2E\_SM\_INVALID.

E2E\_SM\_INVALID.

TimeValue 0..1 attr This attribute describes the period in which the

used to include the implicit two-byte Data ID in the

E2E-protected messages. The middleware does

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

<span id="page-171-1"></span>serviceInterf aceId

equal to E2E\_P\_OK was determined, within the

last WindowSize checks, for the state

the referenced event or field notifier that is

Note: ID is used for protection against masquerading. The details concerning the maximum number of values (this information is specific for each E2E profile) applicable for this attribute are controlled by a semantic constraint

that depends on the category of the

0..1 ref Reference to an event that is protected by the E2E

0..1 ref Reference to a field notifier that is protected by an

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that are valid to protect the referenced event or

0..1 ref Reference to E2E profile configuration settings

EndToEndProtection.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

field notifier.

profile.

E2E profile.

PositiveInteger 0..1 attr Maximum length of Data in bits.

PositiveInteger 0..1 attr Minimum length of Data in bits.

**Table A.33: End2EndEventProtectionProps**

— AUTOSAR CONFIDENTIAL —

included in the CRC calculation.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_VALID.

<span id="page-172-0"></span>machine.

PositiveInteger \* attr This represents a unique numerical identifier for

*Attribute Type Mul. Kind Note*

*Class* **End2EndEventProtectionProps**

*Attribute Type Mul. Kind Note*

[E2EProfileCon](#page-171-0) [figuration](#page-171-0)

[eployment](#page-194-0)

event [ServiceEventD](#page-194-0)

notifier [ServiceFieldDe](#page-195-0)

[ployment](#page-195-0)

profileName NameToken 1 attr Definition of the E2E profile.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::E2E

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Note* This element allows to protect an event or a field notifier with an E2E profile.

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

windowSize PositiveInteger 0..1 attr Size of the monitoring window for the E2E state

**Table A.32: E2EProfileConfiguration**

minOkState Valid

dataId (ordered)

e2eProfileC onfiguration

maxDataLe ngth

minDataLen

gth

173 of 224

<span id="page-173-0"></span>is removed from the payload independent from the

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

values of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept

the last WindowSize checks, for the state

the last WindowSize checks, for the state

the last WindowSize checks, for the state

last WindowSize checks, for the state

last WindowSize checks, for the state

last WindowSize checks, for the state

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class* **EndToEndTransformationComSpecProps**

*Attribute Type Mul. Kind Note*

disableEnd ToEndChec

maxDeltaC ounter

maxErrorSt ateInit

maxErrorSt ateInvalid

maxErrorSt ateValid

minOkState

minOkState Invalid

minOkState Valid

174 of 224

Init

k

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Describable*, *TransformationComSpecProps*

*Note* The class EndToEndTransformationIComSpecProps specifies port specific configuration properties for EndToEnd transformer attributes.

Boolean 1 attr Disables/Enables the E2E check. The E2Eheader

PositiveInteger 0..1 attr Maximum allowed difference between two counter

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_VALID.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_VALID.

— AUTOSAR CONFIDENTIAL —

E2E\_SM\_INVALID.

E2E\_SM\_INVALID.

The minimum value is 0.

The minimum value is 0.

The minimum value is 0.

The minimum value is 1.

The minimum value is 1.

The minimum value is 1.

setting of this attribute.

Counters with values 2, 3 or 4.

The meaning is the number of correct cycles

E2E\_SM\_INITCOM before the transition to

ICMP "Packet Too Big" messages and stores a MTU value for each destination address.

value stored for each destination after n seconds.

the Ethernet Transceiver for partial network

0..1 attr Bit mask for Ethernet Payload used to configure

0..1 ref Network Endpoint that defines the IPAddress of

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

(E2E\_P\_OK) that are required in

<span id="page-174-0"></span>The minimum allowed value is 1.

*Attribute Type Mul. Kind Note*

*Class* **EthernetCommunicationConnector**

*Attribute Type Mul. Kind Note*

Topology

*[Referrable](#page-190-2)*

[NetworkEndpoi](#page-185-0)

PositiveUnlimit edInteger

[NetworkEndpoi](#page-185-0)

[nt](#page-185-0)

[nt](#page-185-0)

maximumTr ansmission

networkEnd point

pathMtuEna

pathMtuTim

pncFilterDat aMask

<span id="page-174-1"></span>unicastNetw orkEndpoint

175 of 224

Unit

bled

eout

windowSize PositiveInteger 0..1 attr Size of the monitoring window for the E2E state

**Table A.34: EndToEndTransformationComSpecProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Base ARObject*, *CommunicationConnector*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

*Note* Ethernet specific attributes to the CommunicationConnector.

**Tags:** atp.ManifestKind=MachineManifest

machine.

E2E\_SM\_VALID.

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

\* ref NetworkEndpoints

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming

wakeup.

**Table A.35: EthernetCommunicationConnector**

— AUTOSAR CONFIDENTIAL —

the machine.

**Tags:** atp.Status=draft

TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-162-6)*, *[DataPrototype](#page-169-0)*,

<span id="page-175-2"></span>hasGetter Boolean 1 attr This attribute controls whether read access is

<span id="page-175-4"></span>hasNotifier Boolean 1 attr This attribute controls whether a notification

<span id="page-175-3"></span>hasSetter Boolean 1 attr This attribute controls whether write access is

**Table A.36: Field**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

value of the data changes.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to define a piece of data that can be accessed

<span id="page-175-0"></span>with read and/or write semantics. It is also possible to generate a notification if the

foreseen to this field.

foreseen to this field.

1 aggr Specifies initial value(s) of the Field.

**Tags:** atp.Status=draft

semantics is foreseen to this field.

*Class* **Field**

<span id="page-175-1"></span>initValue ValueSpecifica tion

176 of 224

177 of 224

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Attribute Type Mul. Kind Note*

contain Identifiables.

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

*Subclasses* ARPackage, *AbstractEvent*, *AbstractServiceInstance*, Action, *ActionItem*, ActionList,

*CollectableElement*, *CommConnectorPort*, *CommunicationConnector*,

*CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CppImplementationDataTypeElement, CryptoJob, CryptoKeySlot, CryptoNeedToCryptoJobMapping, CryptoPrimitive, Data PrototypeGroup, DataTransformation, DeadlineSupervision, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DoIpLogic Address, [E2EProfileConfiguration,](#page-171-0) ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, [End2EndEvent](#page-172-0) [ProtectionProps,](#page-172-0) EndToEndProtection, EventMapping, ExclusiveArea, *Executable Entity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMap Condition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FM FeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *Global TimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPv6ExtHeaderFilterList, ISignalToIPdu Mapping, ISignalTriggering, *IdentCaption*, [ImplementationDataTypeElement,](#page-180-1) InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939Tp Node, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Local Supervision, LogicalExpression, LogicalSupervision, MacMulticastGroup, McData Instance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, [NetworkEndpoint,](#page-185-0) *NmCluster*, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction,

PresharedKeyIdentity, ProcessToMachineMapping, Processor, ProcessorCore, Psk IdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, *RestAbstract Endpoint*, RestElementDef, RestResourceDef, RootSwComponentPrototype, Root SwCompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, Rpt ExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, Rule, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJob Requirement, *[SecureComProps](#page-193-1)*, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCall Point*, *[ServiceEventDeployment](#page-194-0)*, *[ServiceFieldDeployment](#page-195-0)*, ServiceInstanceToSignal Mapping, *ServiceInterfaceElementMapping*, [ServiceInterfaceElementSecureCom](#page-197-4) [Config,](#page-197-4) ServiceInterfaceMapping, *[ServiceMethodDeployment](#page-199-0)*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, [SomeipEventGroup,](#page-200-2) [Someip](#page-203-0)

[ProvidedEventGroup,](#page-203-0) *SpecElementReference*, *StackUsage*, StartupConfig,

— AUTOSAR CONFIDENTIAL —

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mul. Kind Note*

178 of 224

StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsJobMapping, TlsJobRequirement, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, [TransformationPropsToService](#page-215-3) [InterfaceElementMapping,](#page-215-3) TransformationTechnology, Trigger, VariableAccess,

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, AliveSupervision, ApplicationEndpoint, [ApplicationError,](#page-159-0) ApplicationPartitionToEcuPartitionMapping, Arbitration, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, Checkpoint Transition, ClassContentConditional, ClientIdDefinition, [ClientServerOperation,](#page-165-0) Code,

<span id="page-177-0"></span>borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

*Class Identifiable* **(abstract)**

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

**Tags:** xml.sequenceOffset=-30

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

a DocumentationBlock.

0..1 aggr This represents more information about how the

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

applicability of constraints.

identifiable object.

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-178-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewPara

desc MultiLanguage

introduction Documentation Block

179 of 224

graph

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-179-0"></span>**Table A.37: Identifiable**

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-162-0)*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

String 0..1 attr Specifies the profile which the array will follow in

data type.

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

\* aggr Specifies an element of an array, struct, or union

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *Atp*

correspond to a typedef in C-code.

*Attribute Type Mul. Kind Note*

[Implementatio](#page-180-1) [nDataTypeEle](#page-180-1)

[ment](#page-180-1)

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataType**

<span id="page-179-1"></span>dynamicArr aySizeProfil

<span id="page-179-2"></span>subElement (ordered)

180 of 224

e

uuid String 0..1 attr The purpose of this attribute is to provide a

AUTOSAR toolchain is supposed to trigger data

defines the size of an array and declares that this ImplementationDataTypeElement represents the

**Tags:** vh.latestBindingTime=preCompileTime

type of each single array element.

0..1 attr The way how the size of the array is handled in case of a variable size array.

0..1 attr This attribute controls the meaning of the value of

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation

the array size.

— AUTOSAR CONFIDENTIAL —

[SymbolProps](#page-214-1) 0..1 aggr This represents the SymbolProps for the

<span id="page-180-0"></span>typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

**Table A.38: ImplementationDataType**

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-180-2"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-177-0)*,

*MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Attribute Type Mul. Kind Note*

ArraySizeHand lingEnum

ArraySizeSem anticsEnum

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

<span id="page-180-1"></span>type definitions.

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataTypeElement**

swDataDefProps.

a local declaration:

size

symbolProp

arraySizeH andling

arraySizeSe mantics

181 of 224

s

nested declaration (i.e. without using "typedefs").

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

\* aggr Element of an array, struct, or union in case of a

The aggregation of

0..1 aggr The properties of this

**Table A.39: ImplementationDataTypeElement**

ImplementationDataTypeElement to express C++-specific properties.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

allocator [Allocator](#page-156-3) 0..1 ref This represents an allocator taken to create the

1 ref This represents the

**Table A.40: ImplementationDataTypeElementExtension**

**Tags:** atp.Status=draft; atp.recommendedPackage=ImplementationDataType

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes

*Note* his meta-class represents the ability to extend the semantics of the

**Tags:** atp.Status=draft; atp.recommendedPackage=ImplementationDataTypeElement

C++ data type.

**Tags:** atp.Status=draft

<span id="page-181-0"></span>**Tags:** atp.Status=draft

ImplementationDataTypeElement to extend.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes

*Note* This meta-class represents the ability to define an extension to an

**Stereotypes:** atpVariation

<span id="page-181-1"></span>ImplementationDataTypeElement.

*Attribute Type Mul. Kind Note*

[Implementatio](#page-180-1) [nDataTypeEle](#page-180-1)

[SwDataDefPro](#page-209-1)

Extensions

[Implementatio](#page-180-1) [nDataTypeEle](#page-180-1)

[ment](#page-180-1)

*Class* **ImplementationDataTypeElementExtension**

*PackageableElement*, *[Referrable](#page-190-2)*

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataTypeExtension**

ImplementationDataType.

*Attribute Type Mul. Kind Note*

*PackageableElement*, *[Referrable](#page-190-2)*

Extensions

[ps](#page-209-1)

[ment](#page-180-1)

subElement (ordered)

swDataDef Props

implementat ionDataTyp eElement

182 of 224

concrete case) either a complete replacement or a

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

1 ref This represents the ImplementationDataType that this subject to the extension.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[SymbolProps](#page-214-1) \* aggr This represents the intended namespace of the C++ data type

<span id="page-182-4"></span>**Table A.41: ImplementationDataTypeExtension**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix,

prefix.

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

— AUTOSAR CONFIDENTIAL —

address.

with a lower priority.

0..1 attr IP address of the default gateway.

\* attr IP addresses of preconfigured DNS servers.

0..1 attr Defines the lifetime of a dynamically fetched IP

0..1 attr IPv4 Address. Notation: 255.255.255.255. The IP Address shall be declared in case the ipv4AddressSource is FIXED and thus no auto-configuration mechanism is used.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-182-0"></span>**Table A.42: ImplementationProps**

<span id="page-182-1"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

[SymbolProps,](#page-214-1) SymbolicNameProps

*Note* Internet Protocol version 4 (IPv4) configuration.

*Base ARObject*, *NetworkEndpointAddress Attribute Type Mul. Kind Note*

Ip4AddressStri

Ip4AddressStri

IpAddressKee pEnum

Ip4AddressStri

ng

ng

ng

*Attribute Type Mul. Kind Note*

replacement or a prefix when generating code artifacts.

*Attribute Type Mul. Kind Note*

[Implementatio](#page-179-0) [nDataType](#page-179-0)

*Class ImplementationProps* **(abstract)**

*Base ARObject*, *[Referrable](#page-190-2)*

*Class* **Ipv4Configuration**

assignment Priority

defaultGate

dnsServerA ddress

ipAddressK eepBehavio

ipv4Addres

183 of 224

way

r

s

Topology

<span id="page-182-2"></span>implementat ionDataTyp

<span id="page-182-3"></span>namespace (ordered)

e

TimeToLive field is to avoid a situation in which an undeliverable datagram keeps circulating on a

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

addressing (i.e. to one of multiple receivers).

from the destination host (Range 0..255)

0..1 attr Defines the lifetime of a dynamically fetched IP

address that is the network prefix.

0..1 attr IPv6 Address. Notation: FFFF:...:FFFF. The IP Address shall be declared in case the ipv6AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

means that n gateways separate the source host

0..1 attr Defines how the node obtains its IP address.

0..1 attr Network mask. Notation 255.255.255.255

ttl PositiveInteger 0..1 attr Lifespan of data (0..255). The purpose of the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

system.

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

hopCount PositiveInteger 0..1 attr The distance between two hosts. The hop count n

**Table A.44: Ipv6Configuration**

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr This attribute is used to enable anycast

address.

PositiveInteger 0..1 attr IPv6 prefix length defines the part of the IPv6

with a lower priority.

\* attr IP addresses of pre configured DNS servers.

0..1 attr IP address of the default router.

<span id="page-183-0"></span>**Table A.43: Ipv4Configuration**

*Attribute Type Mul. Kind Note*

Ipv4AddressSo urceEnum

Ip4AddressStri

ng

*Class* **Ipv6Configuration**

Topology

*Note* Internet Protocol version 6 (IPv6) configuration.

*Base ARObject*, *NetworkEndpointAddress Attribute Type Mul. Kind Note*

Ip6AddressStri

Ip6AddressStri

IpAddressKee pEnum

Ip6AddressStri

Ipv6AddressSo urceEnum

ng

ng

ng

ipv4Addres sSource

networkMas

assignment Priority

defaultRout

dnsServerA ddress

enableAnyc

ipAddressK eepBehavio

ipAddressPr efixLength

ipv6Addres

ipv6Addres sSource

184 of 224

er

ast

r

s

k

attribute is missing the interval shall be considered

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

E]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN; xml.xsd.type=string

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Machine *Note* Machine that represents an Adaptive Autosar Software Stack.

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariationPoint but has the additional attribute intervalType.

> **Tags:** xml.xsd.customType=LIMIT-VALUE; xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9][0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([e

> > **Table A.45: Limit**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Collectable*

hwElement HwElement \* ref This reference is used to describe the hardware

— AUTOSAR CONFIDENTIAL —

<span id="page-184-0"></span>**Tags:** atp.ManifestKind=MachineManifest; atp.Status=draft; atp.recommended

*Element*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

0..1 aggr This aggration defines a default timeout in the

\* aggr This aggregation represents the collection of

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

resources of the machine.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

implementing.

**Tags:** atp.Status=draft

context of a given Machine with respect to the launching and termination of applications.

function groups of the enclosing Machine.

vh.latestBindingTime=preCompileTime

1 ref Reference to the MachineDesign this Machine is

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 attr This specifies the type of the interval. If the

**Tags:** xml.attribute=true

as "CLOSED".

*Primitive* **Limit**

<span id="page-184-1"></span>intervalTyp

defaultAppli cationTimeo

functionGro

machineDe

sign

185 of 224

ut

up

e

<span id="page-184-2"></span>Types

m

*Class* **Machine**

*Attribute Datatype Mul. Kind Note*

IntervalTypeEnu

Package=Machines

EnterExitTime

ModeDeclarati onGroupProtot

MachineDesig

out

ype

n

*Attribute Type Mul. Kind Note*

0..1 aggr Set of MachineStates (Modes) that are defined for

vh.latestBindingTime=preCompileTime

instances that are running on the machine.

**Tags:** atp.Splitkey=perStateTimeout; atp.

owned by the enclosing machine.

\* aggr Deployment of secure communication protocol

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variation Point.shortLabel; atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr Configuration of Adaptive Autosar module

\* aggr This aggregation represens the definition of

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

the machine.

machine.

Status=draft

processor Processor 1..\* aggr This represents the collection of processors

<span id="page-185-0"></span>**Table A.46: Machine**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC

String 0..1 attr Defines the fully qualified domain name (FQDN)

1..\* aggr Definition of a Network Address.

DDRESSES

**Table A.47: NetworkEndpoint**

— AUTOSAR CONFIDENTIAL —

e.g. some.example.host.

0..1 aggr Defines the network infrastructure services provided or consumed.

**Tags:** xml.namePlural=NETWORK-ENDPOINT-A

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Attribute Type Mul. Kind Note*

ModeDeclarati onGroupProtot

AdaptiveModul eInstantiation

PerStateTimeo

SecureCommu nicationDeploy

ment

*Class* **NetworkEndpoint**

Topology

multicast address).

InfrastructureS

NetworkEndpoi ntAddress

ervices

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

priority PositiveInteger 0..1 attr Priority of this Network-Endpoint.

ype

ut

machineMo deMachine

moduleInsta ntiation

perStateTim

secureCom munication Deployment

fullyQualifie dDomainNa

infrastructur eServices

networkEnd pointAddres

186 of 224

me

s

eout

definition of a hierarchical namespace applicable for the generation of code artifacts out of the

<span id="page-186-2"></span>**Tags:** atp.Splitkey=shortName; atp.Status=draft

definition of a ServiceInterface.

**Stereotypes:** atpSplitable

DataTypeMappingSet. This association is needed for the generation of header files in

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceToDataType

[PortInterface](#page-186-0) 1 ref This represents the reference to the applicable PortInterface

**Table A.49: PortInterfaceToDataTypeMapping**

— AUTOSAR CONFIDENTIAL —

1..\* ref This represents the reference to the applicable

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

Comment=Reserved for adaptive platform

Comment=Reserved for adaptive platform

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

dataTypemappingSet

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

*Class PortInterface* **(abstract)**

*[Referrable](#page-190-2)*

<span id="page-186-1"></span>namespace (ordered)

dataTypeM appingSet

portInterfac

187 of 224

e

<span id="page-186-0"></span>software component.

*Attribute Type Mul. Kind Note*

*Class* **PortInterfaceToDataTypeMapping**

Mappings

[DataTypeMap](#page-170-3) [pingSet](#page-170-3)

*Attribute Type Mul. Kind Note*

the scope of a single PortInterface.

the level of ImplementationDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*SynchronizationInterface*, TriggerInterface

*Note* Abstract base class for an interface that is either provided or required by a port of a

*CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*,

*PlatformHealthManagementInterface*, RestServiceInterface, [ServiceInterface,](#page-196-0) *Time*

[SymbolProps](#page-214-1) \* aggr This represents the SymbolProps used for the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, *PersistencyInterface*,

**Table A.48: PortInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents the ability to associate a PortInterface with a

*Class ProvidedApServiceInstance* **(abstract)**

*PackageElement*

*Class* **ProvidedDdsServiceInstance**

*Attribute Type Mul. Kind Note*

ProvidedDdsE ventQosProps

eventQosPr

<span id="page-187-4"></span>serviceInsta nceId

188 of 224

ops

[DefinedServiceInstance](#page-189-0) *Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

<span id="page-187-0"></span>provided service instance in an abstract way.

*Note* This meta-class represents the ability to describe the existence and configuration of a

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *Uploadable*

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

*Subclasses* [ProvidedDdsServiceInstance,](#page-187-1) [ProvidedSomeipServiceInstance,](#page-188-0) [ProvidedUser](#page-189-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[Instance](#page-187-0)*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

<span id="page-187-1"></span>**Table A.50: ProvidedApServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation on top of DDS.

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[ProvidedApService](#page-187-0)*

Service Instance shall join.

\* aggr List of configuration properties for the Events that are provided by the Service Instance.

DDS entities created by the Service Instance.

identify DomainParticipants associated with an

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

instance of the service.

**Tags:** atp.Status=draft

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

<span id="page-187-2"></span>domainId Integer 1 attr This attribute identifies the DDS Domain the

<span id="page-187-3"></span>qosProfile String 1 attr Identifies a group of QoS Policies that apply to the

**Table A.51: ProvidedDdsServiceInstance**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 1 attr Identification number that is used by DDS to

discovery to identify the instance of the service.

*Class* **ProvidedServiceInstance**

*Attribute Type Mul. Kind Note*

SdServerConfi

*Class* **ProvidedSomeipServiceInstance**

*Attribute Type Mul. Kind Note*

g

eventProps [SomeipEventP](#page-201-6) [rops](#page-201-6)

loadBalanci ngPriority

loadBalanci ngWeight

189 of 224

<span id="page-188-1"></span>Topology

EventHandl

instanceIde ntifier

sdServerCo

serviceIdent

er

nfig

ifier

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Base ARObject*, *AbstractServiceInstance*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

priority PositiveInteger 0..1 attr Priority defined per provided ServiceInstance.

**Table A.52: ProvidedServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[ProvidedApService](#page-187-0)*

\* aggr Configuration settings for individual events that are provided by the ServiceInstance.

load balancing option of SOME/IP that is added to

When a client searches for all service instances of a service, the client shall choose the service instance with highest priority if one is defined.

load balancing option of SOME/IP that is added to

When a client searches for all service instances of a service, the client shall choose the service instance with highest priority if one is defined. If several service instances exist with the highest priority the service instance shall be chosen based on the weights of the service instances.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

PositiveInteger 0..1 attr This attribute is used to specify the priority in the

PositiveInteger 0..1 attr This attribute is used to specify the weight in the

— AUTOSAR CONFIDENTIAL —

the OfferService.

the OfferService.

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[Instance](#page-187-0)*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

EventHandler \* aggr Collection of event callback configurations.

PositiveInteger 0..1 attr Instance identifier. Can be used for e.g. service

PositiveInteger 0..1 attr Service ID. Shall be unique within one system to

0..1 aggr Service Discovery Server configuration.

<span id="page-188-0"></span>allow service discovery.

*Note* Service instances that are provided by the ECU that is connected via the ApplicationEndpoint to a CommunicationConnector.

\* aggr Configuration settings for individual methods that are provided by the ServiceInstance.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PositiveInteger 1 attr Identification number that is used by SOME/IP

<span id="page-189-0"></span>service.

**Table A.53: ProvidedSomeipServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

<span id="page-189-3"></span>**Table A.54: ProvidedUserDefinedServiceInstance**

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

provided service instance in a concrete implementation that is not standardized by

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[ProvidedApService](#page-187-0)*

0..1 ref Data element these attributes belong to.

**Tags:** atp.Status=draft

application shall check for updated data. This attribute is used for the configuration of the E2E

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

TimeValue 0..1 attr This attribute defines the period in which the

protection.

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[Instance](#page-187-0)*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Receiver-specific communication attributes (RPortPrototype typed by

*Subclasses* NonqueuedReceiverComSpec, QueuedReceiverComSpec

Service Instance.

\* aggr List of EventGroups that are provided by the

0..1 aggr Server specific configuration settings relevant for the SOME/IP service discovery.

service discovery to identify the instance of the

*Attribute Type Mul. Kind Note*

[SomeipMethod](#page-203-4)

[SomeipProvide](#page-203-0) [dEventGroup](#page-203-0)

[SomeipSdServ](#page-205-0) [erServiceInsta](#page-205-0) [nceConfig](#page-205-0)

*Class* **ProvidedUserDefinedServiceInstance**

*Attribute Type Mul. Kind Note* – – – – –

SenderReceiverInterface).

*Attribute Type Mul. Kind Note*

*Class ReceiverComSpec* **(abstract)**

*Base ARObject*, *RPortComSpec*

[AutosarDataPr](#page-162-6)

[ototype](#page-162-6)

dataElemen

dataUpdate Period

190 of 224

t

AUTOSAR.

[Props](#page-203-4)

methodRes ponseProps

providedEv entGroup

<span id="page-189-2"></span>sdServerCo

<span id="page-189-1"></span>serviceInsta nceId

nfig

of the receiver. The receiver may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific receiver. The conceptual background of this claim may be driven

TransformationComSpecProps which define port-specific configuration for data transformation.

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

0..1 attr This attribute represents the expressed capability

by security, safety, etc.

**Tags:** atp.Status=draft

\* aggr This references the

<span id="page-190-2"></span>**Table A.55: ReceiverComSpec**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-190-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table A.56: Referrable**

— AUTOSAR CONFIDENTIAL —

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-182-4)*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, [SomeipRequiredEventGroup,](#page-204-1) TimeSyncServerConfiguration, TpConnectionIdent

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

*Attribute Type Mul. Kind Note*

ReceiverCapa bilityEnum

Transformation ComSpecProp

namespace borders).

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

s

*Base ARObject*

*Class Referrable* **(abstract)**

<span id="page-190-0"></span>receiverCap ability

transformati onComSpe cProps

shortName Fragment

191 of 224

*Class RequiredApServiceInstance* **(abstract)**

*PackageElement*

*Class* **RequiredDdsServiceInstance**

*Attribute Type Mul. Kind Note*

RequiredDdsE ventQosProps

AnyServiceInst

anceId

eventQosPr

<span id="page-191-4"></span>requiredSer viceInstanc

ops

eId

192 of 224

[DefinedServiceInstance](#page-192-1) *Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

<span id="page-191-0"></span>required service instance in an abstract way.

*Note* This meta-class represents the ability to describe the existence and configuration of a

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *Uploadable*

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

*Subclasses* [RequiredDdsServiceInstance,](#page-191-1) [RequiredSomeipServiceInstance,](#page-192-0) [RequiredUser](#page-192-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[ServiceInstance](#page-191-0)*, *UploadablePackageElement*

<span id="page-191-1"></span>**Table A.57: RequiredApServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation on top of DDS.

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

<span id="page-191-2"></span>domainId Integer 1 attr This attribute identifies the DDS Domain the Client

<span id="page-191-3"></span>qosProfile String 1 attr Identifies a group of QoS Policies that apply to the

**Table A.58: RequiredDdsServiceInstance**

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *[RequiredAp](#page-191-0)*

application shall join.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

required service instance ID.

are requested by the Client.

\* aggr List of configuration properties for the Events that

DDS entities created by the Client.

1 attr This attribute represents the ability to describe the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

*Class* **RequiredSomeipServiceInstance**

*Attribute Type Mul. Kind Note*

[SomeipMethod](#page-203-4)

[SomeipRequir](#page-204-1) [edEventGroup](#page-204-1)

AnyServiceInst

[SomeipService](#page-208-0) [InterfaceVersio](#page-208-0)

[SomeipSdClie](#page-204-0) [ntServiceInsta](#page-204-0) [nceConfig](#page-204-0)

AUTOSAR.

*Class* **RequiredUserDefinedServiceInstance**

*Attribute Type Mul. Kind Note* – – – – –

anceId

[n](#page-208-0)

[Props](#page-203-4)

methodReq uestProps

<span id="page-192-5"></span>requiredEve ntGroup

<span id="page-192-2"></span>requiredSer viceInstanc

<span id="page-192-3"></span>requiredSer viceVersion

<span id="page-192-4"></span>sdClientCon

eId

fig

193 of 224

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[ServiceInstance](#page-191-0)*, *UploadablePackageElement*

*Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *[RequiredAp](#page-191-0)*

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-192-1"></span>**Tags:** atp.Status=draft

**Table A.59: RequiredSomeipServiceInstance**

*Note* This meta-class represents the ability to describe the existence and configuration of a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

**Table A.60: RequiredUserDefinedServiceInstance**

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

required service instance in a concrete implementation that is not standardized by

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *[RequiredAp](#page-191-0)*

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

atp.recommendedPackage=ServiceInstances

*[ServiceInstance](#page-191-0)*, *UploadablePackageElement*

\* aggr List of EventGroups that are used by the RequiredServiceInstance.

0..1 aggr This element is used to configure for which

0..1 aggr Client specific configuration settings relevant for the SOME/IP service discovery.

<span id="page-192-0"></span>\* aggr Configuration settings for individual methods that are requested by the ServiceInstance.

0..1 attr This attribute represents the ability to describe the required service instance ID.

> version (major version/minor version) of the SomeIp Service the Service Discovery will search.

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-156-2)*, *CollectableElement*,

<span id="page-193-2"></span>used for MAC generation and verification.

of the authenticated Message.

\* aggr Collection of cryptographic job requirements.

**Tags:** atp.Status=draft

authentication code to be included in the payload

Freshness Value to be included in the payload of the secured message. In other words this attribute defines the length of the authenticated Message.

CompositeNetworkRepresentation defined in the

context of a SenderComSpec.

0..1 ref Data element these quality of service attributes

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class* **SecOcSecureComProps**

authAlgorith

authInfoTxL ength

freshnessV alueLength

freshnessV alueTxLeng

jobRequire ment

m

th

*Note* Configuration of AUTOSAR SecOC.

*Attribute Type Mul. Kind Note*

SecOcJobReq uirement

*Class SecureComProps* **(abstract)**

settings.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[SecureComProps](#page-193-1)*

String 0..1 attr This attribute defines the authentication algorithm

PositiveInteger 0..1 attr This attribute defines the complete length in bits of the Freshness Value.

PositiveInteger 0..1 attr This attribute defines the length in bits of the

PositiveInteger 0..1 attr This attribute defines the length in bits of the

<span id="page-193-1"></span>**Table A.61: SecOcSecureComProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication *Note* This meta-class defines a communication security protocol and its configuration

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-193-0"></span>**Table A.62: SecureComProps**

\* aggr This represents a

— AUTOSAR CONFIDENTIAL —

apply to.

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Communication attributes for a sender port (PPortPrototype typed by

*Subclasses* [SecOcSecureComProps,](#page-193-2) [TlsSecureComProps](#page-214-0)

*Attribute Type Mul. Kind Note* – – – – –

SenderReceiverInterface).

*Attribute Type Mul. Kind Note*

*Subclasses* NonqueuedSenderComSpec, QueuedSenderComSpec

*Class SenderComSpec* **(abstract)**

*Base ARObject*, *PPortComSpec*

CompositeNet workRepresent

[AutosarDataPr](#page-162-6)

ation

[ototype](#page-162-6)

compositeN etworkRepr esentation

dataElemen

194 of 224

t

E2E-protected messages. The middleware does

the dataElement is mapped to a communication

of the sender. The sender may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific sender. The conceptual background of this claim may be driven

dataElement shall be transmitted using end-to-end

**Tags:** vh.latestBindingTime=preCompileTime

applications are assumed to transmit

not use this attribute at all.

0..1 aggr A networkRepresentation is used to define how

0..1 attr This attribute represents the expressed capability

**Tags:** atp.Status=draft

by security, safety, etc.

**Tags:** atp.Status=draft

data element.

Boolean 1 attr This indicates whether the corresponding

<span id="page-194-0"></span>**Table A.63: SenderComSpec**

*Note* This abstract meta-class represents the ability to specify a deployment of an Event to

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

*Subclasses* [DdsEventDeployment,](#page-170-1) SignalBasedEventDeployment, [SomeipEventDeployment,](#page-200-0)

**Table A.64: ServiceEventDeployment**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

protection.

0..1 aggr Requested transmission acknowledgement for

**Stereotypes:** atpVariation

0..1 ref Reference to an Event that is deployed to a middleware transport layer.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

TimeValue 0..1 attr This attribute describes the period in which the

bus.

*Attribute Type Mul. Kind Note*

[SwDataDefPro](#page-209-1)

SenderCapabil ityEnum

TransmissionA cknowledgeme ntRequest

*Class ServiceEventDeployment* **(abstract)**

a middleware transport layer.

UserDefinedEventDeployment *Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

Deployment

event [VariableDataPr](#page-217-3) [ototype](#page-217-3)

195 of 224

[ps](#page-209-1)

dataUpdate Period

networkRep resentation

<span id="page-194-1"></span>senderCapa

transmissio nAcknowled

usesEndTo EndProtecti

ge

on

bility

*Class ServiceFieldDeployment* **(abstract)**

middleware transport layer.

*Attribute Type Mul. Kind Note*

*Class ServiceInstanceToMachineMapping* **(abstract)**

*Attribute Type Mul. Kind Note*

Communicatio nConnector

[AdaptivePlatfor](#page-156-2) [mServiceInsta](#page-156-2)

[nce](#page-156-2)

communicat ionConnect

serviceInsta

or

nce

196 of 224

CommunicationConnector of a Machine.

UserDefinedServiceInstanceToMachineMapping

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

<span id="page-195-0"></span>Deployment

Deployment

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Subclasses* SignalBasedFieldDeployment, [SomeipFieldDeployment,](#page-201-3) UserDefinedField

field [Field](#page-175-0) 1 ref Reference to a Field that is deployed to a

*Note* This abstract meta-class represents the ability to specify a deployment of a Field to a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

**Table A.65: ServiceFieldDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstanceMapping *Note* This meta-class represents the ability to map a AdaptivePlatformServiceInstance to a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *UploadablePackageElement*

*Subclasses* DdsServiceInstanceToMachineMapping, [SomeipServiceInstanceToMachineMapping,](#page-206-0)

**Table A.66: ServiceInstanceToMachineMapping**

— AUTOSAR CONFIDENTIAL —

middleware transport layer.

<span id="page-195-1"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

0..1 ref Reference to the Machine to which the ServiceInstance is mapped.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Machine.

0..1 ref Reference to a ServiceInstance that is mapped to

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class* **ServiceInterface**

<span id="page-196-1"></span>event [VariableDataPr](#page-217-3) [ototype](#page-217-3)

<span id="page-196-4"></span>method [ClientServerO](#page-165-0)

optionalEle ment

<span id="page-196-3"></span>possibleErr

197 of 224

or

[peration](#page-165-0)

ServiceInterfac eSubElement

[ApplicationErro](#page-159-0)

[r](#page-159-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This represents the ability to define a PortInterface that consists of a heterogeneous

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-196-2"></span>field [Field](#page-175-0) \* aggr This represents the collection of fields defined in

*CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*,

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

optional elements within the scope of the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=optionalElement, variation

Point.shortLabel; atp.Status=draft

\* aggr This represents the collection of ApplicationErrors defined in the context of the enclosing

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr This aggregation represents the collectionof

enclosing ServiceInterface.

ServiceInterface.

**Table A.67: ServiceInterface**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

<span id="page-196-0"></span>collection of methods, events and fields.

*[PortInterface](#page-186-0)*, *[Referrable](#page-190-2) Attribute Type Mul. Kind Note*

\* aggr Middleware transport layer specific configuration settings for an Event that is defined in the

\* aggr Middleware transport layer specific configuration settings for a Field that is defined in the

\* aggr Middleware transport layer specific configuration

0..1 ref Reference to a ServiceInterface that is deployed to a middleware transport layer.

settings for a method that is defined in the

for the referenced ServiceInterface element.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to an event that is protected by a

security protocol.

**Tags:** atp.Status=draft

ServiceInterface.

ServiceInterface.

ServiceInterface.

**Table A.68: ServiceInterfaceDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication *Note* This element allows to secure the communication of the referenced ServiceInterface

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

dataId PositiveInteger 0..1 attr This attribute defines a unique numerical identifier

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-197-4"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

*Class ServiceInterfaceDeployment* **(abstract)**

*Attribute Type Mul. Kind Note*

[ServiceEventD](#page-194-0) [eployment](#page-194-0)

[ServiceFieldDe](#page-195-0) [ployment](#page-195-0)

[ServiceMethod](#page-199-0) [Deployment](#page-199-0)

[ServiceInterfac](#page-196-0)

*Class* **ServiceInterfaceElementSecureComConfig**

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

[e](#page-196-0)

element.

[eployment](#page-194-0)

<span id="page-197-5"></span>event [ServiceEventD](#page-194-0)

198 of 224

all contained ServiceInterface elements.

<span id="page-197-0"></span>Deployment

<span id="page-197-1"></span>eventDeplo yment

<span id="page-197-3"></span>fieldDeploy ment

<span id="page-197-2"></span>methodDepl oyment

<span id="page-197-6"></span>serviceInterf

ace

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Note* Middleware transport layer specific configuration settings for the ServiceInterface and

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*, *UploadablePackageElement Subclasses* [DdsServiceInterfaceDeployment,](#page-170-0) SignalBasedServiceInterfaceDeployment, [Someip](#page-207-0) [ServiceInterfaceDeployment,](#page-207-0) [UserDefinedServiceInterfaceDeployment](#page-216-0)

0..1 ref Reference to a field notifier that is protected by a

0..1 ref Reference to a field getter call message that is protected by a security protocol.

0..1 ref Reference to a field getter return message that is protected by a security protocol.

security protocol.

PositiveInteger 0..1 attr This attribute defines the Id of the Freshness Value.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Table A.69: ServiceInterfaceElementSecureComConfig**

— AUTOSAR CONFIDENTIAL —

0..1 ref Reference to a method call message that is protected by a security protocol.

0..1 ref Reference to a method return message that is protected by a security protocol.

0..1 ref Reference to the communication security protocol

several RequiredServiceInstances.

0..1 ref Reference to a field setter call message that is protected by a security protocol.

0..1 ref Reference to a field setter return message that is protected by a security protocol.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

and its configuration settings that will provide communication security for the referenced ServiceInterfaceElement that is exchanged between a ProvidedServiceInstance and one or

*Attribute Type Mul. Kind Note*

<span id="page-198-3"></span>fieldNotifier [ServiceFieldDe](#page-195-0)

<span id="page-198-4"></span>getterCall [ServiceFieldDe](#page-195-0)

<span id="page-198-1"></span>methodCall [ServiceMethod](#page-199-0)

freshnessV alueId

<span id="page-198-5"></span>getterRetur

<span id="page-198-2"></span>methodRetu

<span id="page-198-0"></span>secureCom Props

<span id="page-198-7"></span>setterRetur

199 of 224

n

n

rn

[ployment](#page-195-0)

[ployment](#page-195-0)

[ServiceFieldDe](#page-195-0) [ployment](#page-195-0)

[Deployment](#page-199-0)

[ServiceMethod](#page-199-0) [Deployment](#page-199-0)

[SecureComPr](#page-193-1)

[ops](#page-193-1)

<span id="page-198-6"></span>setterCall [ServiceFieldDe](#page-195-0)

[ployment](#page-195-0)

[ServiceFieldDe](#page-195-0) [ployment](#page-195-0)

*Class ServiceMethodDeployment* **(abstract)**

a middleware transport layer.

*Attribute Type Mul. Kind Note*

*Class* **SomeipDataPrototypeTransformationProps**

*PackageableElement*, *[Referrable](#page-190-2)*

TransformationPropss

*Attribute Type Mul. Kind Note*

[CompositionD](#page-166-3) [ataPrototypeR](#page-166-3)

[SwDataDefPro](#page-209-1)

[ApSomeipTran](#page-157-1) [sformationProp](#page-157-1)

[ef](#page-166-3)

[ps](#page-209-1)

[s](#page-157-1)

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

<span id="page-199-0"></span>Deployment

Deployment

[peration](#page-165-0)

<span id="page-199-1"></span>method [ClientServerO](#page-165-0)

<span id="page-199-4"></span>dataPrototy

<span id="page-199-5"></span>networkRep resentation

<span id="page-199-3"></span>someipTran sformationP

rops

200 of 224

pe

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Note* This abstract meta-class represents the ability to specify a deployment of a Method to

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

*Subclasses* SignalBasedMethodDeployment, [SomeipMethodDeployment,](#page-202-2) UserDefinedMethod

**Table A.70: ServiceMethodDeployment**

*Note* This meta-class represents the ability to define data transformation props specifically

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

**Tags:** atp.Status=draft; atp.recommendedPackage=SomeipDataPrototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

for a SOME/IP serialization for a given DataPrototype.

0..1 ref Reference to a method that is deployed to a middleware transport layer.

\* aggr Collection of DataPrototypes for which the settings

to aggregate several DataPrototypes.

representation for the referenced primitive DataPrototype. If a network representation is provided then the baseType available in the SwDataDefProps shall be used as input for the

networkRepresentation is not provided then the baseType of the ImplementationDataType shall be

transformation props specifically for a SOME/IP

used for the serialization/deserialization.

valid. For reuse reasons the

0..1 aggr Optional specification of the actual network

serialization/deserialization. If the

0..1 ref This reference represents the ability to define data

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

serialization.

— AUTOSAR CONFIDENTIAL —

in SomeipDataPrototypeTransformationProps are

SomeipDataPrototypeTransformationProps is able

<span id="page-199-2"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

identifies the Event in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP segment. This includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional

If this attribute is set to a value and the data length is larger than maximumSegmentLength then the corresponding SOME/IP message will be

segmented into smaller parts that are transmitted

SOME/IP shall wait between the transmissions of

1 attr This attribute defines over which Transport Layer Protocol this event is intended to be sent.

\* ref Reference to an event that is part of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

EventGroup.

*Attribute Type Mul. Kind Note*

*Note* SOME/IP configuration settings for an Event.

*Attribute Type Mul. Kind Note*

*Class* **SomeipEventDeployment**

Deployment

*[Deployment](#page-194-0)*

[TransportLayer](#page-215-4) [ProtocolEnum](#page-215-4)

*Class* **SomeipEventGroup**

event [SomeipEventD](#page-200-0)

Deployment

subscriptions.

[eployment](#page-200-0)

*Attribute Type Mul. Kind Note*

maximumS egmentLen

<span id="page-200-1"></span>separationT

<span id="page-200-3"></span>transportPr otocol

201 of 224

ime

gth

<span id="page-200-0"></span>**Table A.71: SomeipDataPrototypeTransformationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[ServiceEvent](#page-194-0)*

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-200-4"></span>eventId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

messages.

PositiveInteger 0..1 attr This attribute describes the length in bytes of the

SOME/IP TP bytes.

over the network.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

segments.

<span id="page-200-2"></span>**Table A.72: SomeipEventDeployment**

*Note* Grouping of events and notification events inside a ServiceInterface in order to allow

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

SOME/IP. This Identifier is sent as Eventgroup ID in SOME/IP Service Discovery messages.

PositiveInteger 1 attr Unique Identifier that identifies the EventGroup in

0..1 ref Reference to the event for which the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

SomeipEventProps are applicable.

0..1 aggr Collection of timing attributes configurable for an

0..1 aggr This aggregation represents the setting of the get

0..1 aggr This aggregation represents the settings of the

0..1 aggr This aggregation represents the settings of the set

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

event that is provided by a Service Instance.

<span id="page-201-6"></span>**Table A.73: SomeipEventGroup**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* This meta-class allows to set configuration options for an event in the provided

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-201-3"></span>**Table A.74: SomeipEventProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[ServiceField](#page-195-0)*

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

method.

notifier.

method

**Table A.75: SomeipFieldDeployment**

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

*Class* **SomeipEventProps**

*Base ARObject*

<span id="page-201-1"></span>event [SomeipEventD](#page-200-0)

timingProps [SomeipTiming](#page-208-6) [Props](#page-208-6)

[eployment](#page-200-0)

*Class* **SomeipFieldDeployment**

Deployment

*[Deployment](#page-195-0)*

[Deployment](#page-202-2)

[eployment](#page-200-0)

[Deployment](#page-202-2)

<span id="page-201-5"></span>get [SomeipMethod](#page-202-2)

<span id="page-201-2"></span>notifier [SomeipEventD](#page-200-0)

<span id="page-201-4"></span>set [SomeipMethod](#page-202-2)

202 of 224

*Note* SOME/IP configuration settings for a Field.

*Attribute Type Mul. Kind Note*

service instance.

*Attribute Type Mul. Kind Note*

<span id="page-201-0"></span>eventGroup

Id

SOME/IP segment into which the Method Call Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthRequest then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

SOME/IP segment into which the Method Return Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthResponse then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

identifies the Method in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP shall wait between the transmissions of segments into which the Method Call Message will

SOME/IP shall wait between the transmissions of segments into which the Method Return Message

1 attr This attribute defines over which Transport Layer

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Protocol this method is intended to be sent.

*Class* **SomeipMethodDeployment**

<span id="page-202-2"></span>Deployment

*[Deployment](#page-199-0)*

maximumS egmentLen gthRequest

maximumS egmentLen gthRespons

separationT imeRequest

separationT imeRespon

<span id="page-202-0"></span>transportPr otocol

203 of 224

[TransportLayer](#page-215-4) [ProtocolEnum](#page-215-4)

se

e

*Note* SOME/IP configuration settings for a Method.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[ServiceMethod](#page-199-0)*

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

over the network.

over the network.

messages.

be divided.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

will be divided.

**Table A.76: SomeipMethodDeployment**

— AUTOSAR CONFIDENTIAL —

<span id="page-202-1"></span>methodId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

*Class* **SomeipMethodProps**

<span id="page-203-4"></span>instance.

[Deployment](#page-202-2)

*Class* **SomeipProvidedEventGroup**

SomeipSdServ erEventTiming

Config

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Base ARObject*

<span id="page-203-2"></span>method [SomeipMethod](#page-202-2)

timingProps [SomeipTiming](#page-208-6) [Props](#page-208-6)

<span id="page-203-3"></span>eventGroup [SomeipEventG](#page-200-2) [roup](#page-200-2)

<span id="page-203-1"></span>multicastThr eshold

sdServerEv entConfig

204 of 224

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* This meta-class allows to set configuration options for a method in the service

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

0..1 ref Reference to the method for which the

**Tags:** atp.Status=draft

<span id="page-203-0"></span>**Tags:** atp.Status=draft

0..1 ref Reference to the SomeipEventGroup in the

**Tags:** atp.Status=draft

events to multicast.

PositiveInteger 1 attr Specifies the number of subscribed clients that

multicast.

**Table A.78: SomeipProvidedEventGroup**

— AUTOSAR CONFIDENTIAL —

System Manifest for which the ServiceInstance

trigger the server to change the transmission of

Example: If configured to 0 only unicast will be used. If configured to 1 the first client will be already served by multicast. If configured to 2 the first client will be server with unicast and as soon as the 2nd client arrives both will be served by

This does not influence the handling of initial events, which are served using unicast only.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 aggr Server Timing configuration settings that are

EventGroup specific.

**Tags:** atp.Status=draft

related EventGroup settings are valid.

Instance.

communication settings on the provided side for each EventGroup separately.

**Table A.77: SomeipMethodProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* The meta-class represents the ability to configure ServiceInstance related

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

SomeipMethodProps are applicable.

method that is provided or requested by a Service

0..1 aggr Collection of timing attributes configurable for a

System Manifest for which the ServiceInstance

related EventGroup settings are valid.

*Class* **SomeipRequiredEventGroup**

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientEventGroupTimingConfig**

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientServiceInstanceConfig**

Service-Discovery.

*Attribute Type Mul. Kind Note*

RequestRespo nseDelay

context of an event group on SOME/IP.

*Base ARObject*, *[Referrable](#page-190-2)*

[SomeipSdClie](#page-204-5) [ntEventGroupT](#page-204-5) [imingConfig](#page-204-5)

<span id="page-204-2"></span>eventGroup [SomeipEventG](#page-200-2) [roup](#page-200-2)

*Base ARObject*

*Base ARObject*

205 of 224

requestRes ponseDelay

<span id="page-204-3"></span>sdClientEve ntTimingCo

nfig

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* The meta-class represents the ability to configure ServiceInstance related

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

**Table A.79: SomeipRequiredEventGroup**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

*Note* This meta-class is used to specify configuration related to service discovery in the

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-204-4"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of

**Table A.80: SomeipSdClientEventGroupTimingConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* Client specific settings that are relevant for the configuration of SOME/IP

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

— AUTOSAR CONFIDENTIAL —

Service).

communication settings on the required side for each EventGroup separately.

<span id="page-204-1"></span>0..1 ref Reference to the SomeipEventGroup in the

0..1 aggr Client Timing configuration settings that are

0..1 aggr The Service Discovery shall delay answers to

**Tags:** atp.Status=draft

unicast messages triggered by multicast

sent from the client to the server in the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-204-0"></span>SD-subscribeEvent message.

messages (e.g. Subscribe Eventgroup after Offer

this event is expected by the client. this value is

**Tags:** atp.Status=draft

EventGroup specific.

<span id="page-204-5"></span>**Tags:** atp.Status=draft

name/value pairs conveying additional information

<span id="page-205-0"></span>time in seconds the service find is valid.

\* aggr A sequence of records to store arbitrary

about the named service.

**Tags:** atp.Status=draft

0..1 aggr Controls initial find behavior of clients.

**Tags:** atp.Status=draft

\* aggr A sequence of records to store arbitrary

about the named service.

**Tags:** atp.Status=draft

0..1 aggr Controls offer behavior of the server.

**Tags:** atp.Status=draft

TimeValue 0..1 attr Optional attribute to define cyclic offers. Cyclic

PositiveInteger 1 attr Defines the time in seconds the service offer is

valid.

**Table A.82: SomeipSdServerServiceInstanceConfig**

— AUTOSAR CONFIDENTIAL —

name/value pairs conveying additional information

offer is active, if the delay is set (in seconds).

entries received by multicast in seconds. The Service Discovery shall delay answers to entries that were transported in a multicast SOME/IP-SD

0..1 aggr Maximum/Minimum allowable response delay to

message (e.g. FindService).

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

PositiveInteger 1 attr This attribute represents the ability to define the

**Table A.81: SomeipSdClientServiceInstanceConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* Server specific settings that are relevant for the configuration of SOME/IP

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdServerServiceInstanceConfig**

Service-Discovery.

TagWithOption

InitialSdDelay

RequestRespo nseDelay

alValue

Config

*Attribute Type Mul. Kind Note*

TagWithOption

InitialSdDelay

alValue

Config

<span id="page-205-3"></span>capabilit yRecord (ordered)

initialFindBe havior

<span id="page-205-2"></span>serviceFind TimeToLive

*Base ARObject*

<span id="page-205-4"></span>capabilit yRecord (ordered)

initialOfferB ehavior

offerCyclicD

requestRes ponseDelay

<span id="page-205-1"></span>serviceOffer TimeToLive

206 of 224

elay

<span id="page-206-0"></span>communication in the IP-Multicast case.

SOME/IP Service Discovery: Send in the SD-SubscribeEventGroupAck Message to client

Event: This is the destination-port where the server sends the multicast event messages if the

ProvidedEventGroupInSomeipServiceInstance is

(answer to SD-SubscribeEventGroup).

mulicastThreshold of the corresponding

EventGroupSubscribeAck message for all available EventGroups that are available in the

EventGroupSubscribeAck message for all available EventGroups that are available in the

Event communication in IP-Unicast case.

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

buffered for data transmission over the udp

SomeipServiceInstanceToMachineMapping in

0..1 attr Multicast IPv4 Address that is transmitted in the

ProvidedSomeipServiceInstance.

0..1 attr Multicast IPv6 Address that is transmitted in the

ProvidedSomeipServiceInstance.

SD-find) or clients (SD-offer).

*Class* **SomeipServiceInstanceToMachineMapping**

*PackageElement*

Ip4AddressStri

Ip6AddressStri

ng

ng

<span id="page-206-4"></span>eventMultic astUdpPort

<span id="page-206-2"></span>ipv4Multica stIpAddress

<span id="page-206-3"></span>ipv6Multica stIpAddress

<span id="page-206-5"></span>udpMinTxB ufferSize

207 of 224

*Attribute Type Mul. Kind Note*

*Note* This meta-class allows to map SomeipServiceInstances to a

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstanceMapping

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft; atp.recommendedPackage=ServiceInstanceToMachineMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

CommunicationConnector of a Machine. In this step the network configuration (IP Address, Transport Protocol, Port Number) for the ServiceInstance is defined.

*PackageableElement*, *[Referrable](#page-190-2)*, *[ServiceInstanceToMachineMapping](#page-195-1)*, *Uploadable*

PositiveInteger 0..1 attr UdpPort configuration that is used for Event

exceeded.

<span id="page-206-1"></span>tcpPort PositiveInteger 0..1 attr TcpPort configuration that is used for Method and

the client).

PositiveInteger 0..1 attr Specifies the amount of data in bytes that shall be

— AUTOSAR CONFIDENTIAL —

connection specified by this

case data accumulation is enabled.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

<span id="page-207-0"></span>Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

*Attribute Type Mul. Kind Note*

*Class* **SomeipServiceInterfaceDeployment**

*Attribute Type Mul. Kind Note*

*Note* SOME/IP configuration settings for a ServiceInterface.

Deployment

*Element*

[SomeipService](#page-208-0) [InterfaceVersio](#page-208-0)

eventGroup [SomeipEventG](#page-200-2) [roup](#page-200-2)

[n](#page-208-0)

<span id="page-207-2"></span>serviceInterf aceId

<span id="page-207-3"></span>serviceInterf aceVersion

208 of 224

<span id="page-207-1"></span>udpPort PositiveInteger 0..1 attr UdpPort configuration that is used for Method and

the client).

**Table A.83: SomeipServiceInstanceToMachineMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

atp.recommendedPackage=ServiceInterfaceDeployments

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

PositiveInteger 1 attr Unique Identifier that identifies the

messages.

Service.

**Table A.84: SomeipServiceInterfaceDeployment**

— AUTOSAR CONFIDENTIAL —

*PackageableElement*, *[Referrable](#page-190-2)*, *[ServiceInterfaceDeployment](#page-197-0)*, *UploadablePackage*

SOME/IP ServiceClass.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

\* aggr SOME/IP EventGroups that are defined within the

1 aggr The SOME/IP major and minor Version of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ServiceInterface in SOME/IP. This Identifier is sent as Service ID in SOME/IP Service Discovery

1 attr Major Version of the ServiceInterface. Value can

1 attr Minor Version of the ServiceInterface. Value can

<span id="page-208-0"></span>be set to a number that represents the Major Version of the searched service or to ANY.

be set to a number that represents the Minor Version of the searched service or to ANY.

method call or method response) may be delayed,

(event or method) contributes to the triggering of the udp data transmission if data accumulation is

*Class* **SomeipServiceInterfaceVersion**

ServiceInterface.

AnyVersionStri

AnyVersionStri

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[UdpCollection](#page-216-5) [TriggerEnum](#page-216-5)

*Package* M2::MSR::AsamHdo::BaseTypes

*Attribute Type Mul. Kind Note* – – – – –

*Base ARObject*

ng

ng

*Class* **SomeipTimingProps**

*Base ARObject*

*Class* **SwBaseType**

<span id="page-208-4"></span>udpCollecti onBufferTim

<span id="page-208-3"></span>udpCollecti onTrigger

209 of 224

eout

<span id="page-208-1"></span>majorVersio

<span id="page-208-2"></span>minorVersio

n

n

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* This meta-class represents the ability to describe a version of a SOME/IP

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

<span id="page-208-6"></span>**Table A.85: SomeipServiceInterfaceVersion**

*Note* Collection of timing attributes that are configurable for an event that is provided by a

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft

ServiceInstance or for a method that is provided or requested by a ServiceInstance.

TimeValue 0..1 attr Maximum time, an outgoing message (event,

enabled.

*Element*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-190-2)*

<span id="page-208-5"></span>**Table A.86: SomeipTimingProps**

*Note* This meta-class represents a base type used within ECU software.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *[BaseType](#page-162-3)*, *Collectable*

**Table A.87: SwBaseType**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=BaseTypes

due to data accumulation.

0..1 attr Defines whether the ServiceInterface element

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base ARObject*

additionalN ativeTypeQ ualifier

210 of 224

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-209-0"></span>baseType [SwBaseType](#page-208-5) 0..1 ref Base type associated with the containing data

object.

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-209-1"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

rendered e.g. in documents or in a measurement

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

[CompuMethod](#page-167-0) 0..1 ref Computation method associated with the

dataConstr DataConstr 0..1 ref Data constraint for this data object.

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

0..1 ref Addressing method related to this data object. Via

specifying the memory section itself.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

and calibration system.

0..1 ref This association denotes the

*Attribute Type Mul. Kind Note*

DisplayFormat

AbstractImple mentationData

String

Type

invalidValue ValueSpecifica tion

d

SwAddrMetho

swAddrMet

hod

211 of 224

compuMeth

displayForm

<span id="page-210-0"></span>implementat ionDataTyp

od

at

e

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

0..1 aggr This specifies the properties of the axes in case of

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

**Tags:** xml.sequenceOffset=220; xml.type

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

for this data object.

calibration parameters.

process.

Element=false

to bit objects.

Element=false

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

SwBitReprese

SwCalibration AccessEnum

SwCalprmAxis

SwVariableRef

SwDataDepen

SwVariableRef

SwImplPolicyE

Set

Proxy

dency

Proxy

num

ntation

swAlignmen

swBitRepre sentation

swCalibratio nAccess

swCalprmA xisSet

swCompari sonVariable

swDataDep endency

swHostVari able

swImplPolic

212 of 224

y

t

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

objects do not appear in the memory, their derivation is much more dependent on other

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

**Tags:** xml.sequenceOffset=250

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

— AUTOSAR CONFIDENTIAL —

the design process.

*Attribute Type Mul. Kind Note*

swIntended Resolution

swInterpolat ionMethod

swPointerT argetProps

swRecordL ayout

swRefreshT iming

213 of 224

SwPointerTarg etProps

SwRecordLayo

Multidimension

ut

alTime

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

arraysize for the array representing the string in an

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for

In particular this baseType denotes the intended encoding of the characters in the string on level of

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

1 attr This attribute controls the semantics of the

ImplementationDataType.

Support of SAE J1939.

ApplicationDataType.

**Tags:** xml.sequenceOffset=30

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref The referenced ApplicationPrimitiveDataType

[SwTextProps](#page-213-2) 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-213-2"></span>**Table A.88: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or

<span id="page-213-1"></span>baseType [SwBaseType](#page-208-5) 0..1 ref This is the base type of one character in the string.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

*Attribute Type Mul. Kind Note*

[ApplicationPri](#page-160-0) [mitiveDataTyp](#page-160-0)

*Package* M2::MSR::DataDictionary::DataDefProperties

calibration parameters.

*Attribute Type Mul. Kind Note*

ArraySizeSem anticsEnum

[e](#page-160-0)

*Class* **SwTextProps**

*Base ARObject*

arraySizeSe mantics

214 of 224

<span id="page-213-0"></span>swTextProp

swValueBlo ckSize

valueAxisD ataType

s

Integer 0..1 attr Filler character for text parameter to pad up to the

arraySizeSemantics.

Integer 1 attr Specifies the maximum text size in characters.

<span id="page-214-1"></span>**Table A.89: SwTextProps**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic

<span id="page-214-0"></span>**Table A.90: SymbolProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft *Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*, *[SecureComProps](#page-193-1)*

TlsCipherSuite \* aggr Collection of supported cipher suites that are used

**Tags:** atp.Status=draft

connection.

**Table A.91: TlsSecureComProps**

— AUTOSAR CONFIDENTIAL —

to negotiate the security settings for a network

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

name that is conform to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential subject to a name clash on the level of

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Configuration of the Transport Layer Security protocol (TLS).

**Tags:** xml.sequenceOffset=40

the corresponding baseType.

**Stereotypes:** atpVariation

xml.sequenceOffset=20

maximum length swMaxTextSize.

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as filler character.

The usage of the fill character depends on the

Note the size in bytes depends on the encoding in

**Tags:** vh.latestBindingTime=preCompileTime

*Attribute Type Mul. Kind Note*

swFillChara

swMaxText Size

*Class* **SymbolProps**

RTE source code.

*Class* **TlsSecureComProps**

supportedCi pherSuite

215 of 224

*Base ARObject*, *[ImplementationProps](#page-182-4)*, *[Referrable](#page-190-2) Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

cter

*Class* **TransformationPropsToServiceInterfaceElementMapping**

*Base ARObject*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

event [VariableDataPr](#page-217-3) [ototype](#page-217-3)

method [ClientServerO](#page-165-0)

tlvDataId TlvDataIdDefin ition

<span id="page-215-2"></span>transformati onProps

[peration](#page-165-0)

Transformation

InterfaceMappingSets

*Attribute Type Mul. Kind Note*

[PropsToServic](#page-215-3) [eInterfaceElem](#page-215-3) [entMapping](#page-215-3)

*Enumeration* **TransportLayerProtocolEnum**

*PackageableElement*, *[Referrable](#page-190-2)*

Props

<span id="page-215-1"></span>mapping [Transformation](#page-215-3)

216 of 224

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure *Note* This meta-class represents the ability to associate a ServiceInterface element with

field [Field](#page-175-0) \* ref This represents the reference to one or several

TransformationProps. The referenced elements of the Service Interface will be serialized according to the settings defined in the TransformationProps.

> \* ref This represents the reference to one or several events of one ServiceInterface.

> > fields of one ServiceInterface.

\* ref This represents the reference to one or several methods of one ServiceInterface.

\* aggr This aggregation represents the collection of

0..1 ref This represents the reference to the applicable

\* aggr Mapping that assigns serialization properties to elements of a ServiceInterface.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-215-4"></span>**Tags:** atp.Status=draft

tlvDataIds defined in the enclosing context.

<span id="page-215-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Serialization properties.

<span id="page-215-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft; atp.recommendedPackage=TransformationPropsToService

**Table A.92: TransformationPropsToServiceInterfaceElementMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

**Table A.93: TransformationPropsToServiceInterfaceElementMappingSet**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

*Class* **TransformationPropsToServiceInterfaceElementMappingSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration *Note* Collection of TransformationPropsToServiceInterfaceElementMappings.

*Note* This enumeration allows to choose a TCP/IP transport layer protocol.

<span id="page-216-5"></span>**Table A.94: TransportLayerProtocolEnum**

*Note* Defines whether the ServiceInterface element (event or method) contributes to the triggering of the udp data transmission if data accumulation is enabled.

<span id="page-216-3"></span>never ServiceInterface element will be buffered and will not trigger the transmission of

<span id="page-216-0"></span>**Table A.95: UdpCollectionTriggerEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

atp.recommendedPackage=ServiceInterfaceDeployments

**Tags:** atp.ManifestKind=ServiceInstanceManifest; atp.Status=draft;

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-177-0)*, *MultilanguageReferrable*,

**Table A.96: UserDefinedServiceInterfaceDeployment**

— AUTOSAR CONFIDENTIAL —

*PackageableElement*, *[Referrable](#page-190-2)*, *[ServiceInterfaceDeployment](#page-197-0)*, *UploadablePackage*

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

<span id="page-216-4"></span>always ServiceInterface element will trigger the transmission of the data.

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

<span id="page-216-2"></span>tcp Transmission control protocol

*Enumeration* **UdpCollectionTriggerEnum**

the data.

Deployment

*Element*

217 of 224

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* UserDefined configuration settings for a ServiceInterface.

*Class* **UserDefinedServiceInterfaceDeployment**

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-216-1"></span>udp User datagram protocol

*Literal Description*

*Literal Description*

*Class* **VariableDataPrototype**

initValue ValueSpecifica tion

<span id="page-217-2"></span>**B.1.1 Added Traceables in 17-10**

[\[SWS\\_CM\\_00007\]](#page-141-5) Service skeleton Field class [\[SWS\\_CM\\_00112\]](#page-155-4) Method to get the value of a field [\[SWS\\_CM\\_00113\]](#page-155-3) Method to set the value of a field

[\[SWS\\_CM\\_00115\]](#page-147-1) Existence of RegisterGetHandler method

[\[SWS\\_CM\\_00117\]](#page-147-3) Existence of the RegisterSetHandler method

[\[SWS\\_CM\\_00128\]](#page-147-5) Ensuring the existence of valid Field values

[\[SWS\\_CM\\_00182\]](#page-152-3) Event Receive Handler call serialization

[\[SWS\\_CM\\_00129\]](#page-147-6) Ensuring existence of SetHandler

[\[SWS\\_CM\\_00132\]](#page-155-6) Existence of getter method [\[SWS\\_CM\\_00133\]](#page-155-7) Existence of the set method

[\[SWS\\_CM\\_00183\]](#page-152-4) Disable service event trigger

[\[SWS\\_CM\\_00120\]](#page-155-5) Provision of an update notification event for a Field

[\[SWS\\_CM\\_00114\]](#page-146-3) Registering Getters

[\[SWS\\_CM\\_00116\]](#page-147-2) Registering Setters

[\[SWS\\_CM\\_00119\]](#page-147-4) Update Function

[\[SWS\\_CM\\_00252\]](#page-65-0) [\[SWS\\_CM\\_00253\]](#page-66-0) [\[SWS\\_CM\\_00254\]](#page-66-1)

218 of 224

**Number Heading**

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

<span id="page-217-0"></span>**B History of Specification Items**

**according to AUTOSAR Release 17-10**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-162-6)*, *[DataPrototype](#page-169-0)*,

*[Identifiable](#page-177-0)*, *MultilanguageReferrable*, *[Referrable](#page-190-2)*

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table A.97: VariableDataPrototype**

<span id="page-217-1"></span>**B.1 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-217-3"></span>that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

**Number Heading**

[\[SWS\\_CM\\_00266\]](#page-151-2) FilterFunction for incoming event filtering [\[SWS\\_CM\\_00427\]](#page-132-2) String Data Type with [baseTypeSize](#page-163-2) of 16

[\[SWS\\_CM\\_10285\]](#page-69-2) Responsibility of proper string encoding [\[SWS\\_CM\\_10286\]](#page-69-3) Encoding mismatch in input configurations

[\[SWS\\_CM\\_10289\]](#page-44-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10290\]](#page-45-1) Destination of a SOME/IP event message [\[SWS\\_CM\\_10291\]](#page-45-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10293\]](#page-46-1) Identifying the right event [\[SWS\\_CM\\_10294\]](#page-47-1) Deserializing the payload

219 of 224

[\[SWS\\_CM\\_10287\]](#page-44-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10292\]](#page-46-0) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10288\]](#page-44-2) Transport protocol for sending of a SOME/IP event message

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_01031\]](#page-99-1) Service fields namespace

[\[SWS\\_CM\\_00428\]](#page-129-3) Element specification typed by String Data Type with [baseTypeSize](#page-163-2) of 16

[\[SWS\\_CM\\_00255\]](#page-66-2) [\[SWS\\_CM\\_00256\]](#page-67-0) [\[SWS\\_CM\\_00257\]](#page-74-0) [\[SWS\\_CM\\_00258\]](#page-74-1) [\[SWS\\_CM\\_00259\]](#page-75-0) [\[SWS\\_CM\\_00260\]](#page-76-0) [\[SWS\\_CM\\_00262\]](#page-78-0) [\[SWS\\_CM\\_00263\]](#page-78-1) [\[SWS\\_CM\\_00264\]](#page-78-2) [\[SWS\\_CM\\_00265\]](#page-79-0)

[\[SWS\\_CM\\_10268\]](#page-65-3) [\[SWS\\_CM\\_10269\]](#page-66-4) [\[SWS\\_CM\\_10270\]](#page-66-5) [\[SWS\\_CM\\_10271\]](#page-71-2) [\[SWS\\_CM\\_10272\]](#page-72-0) [\[SWS\\_CM\\_10273\]](#page-72-1) [\[SWS\\_CM\\_10274\]](#page-72-2) [\[SWS\\_CM\\_10275\]](#page-72-3) [\[SWS\\_CM\\_10276\]](#page-72-4) [\[SWS\\_CM\\_10277\]](#page-72-5) [\[SWS\\_CM\\_10278\]](#page-73-2) [\[SWS\\_CM\\_10279\]](#page-74-3) [\[SWS\\_CM\\_10280\]](#page-75-3) [\[SWS\\_CM\\_10281\]](#page-75-4) [\[SWS\\_CM\\_10282\]](#page-78-4) [\[SWS\\_CM\\_10283\]](#page-78-5) [\[SWS\\_CM\\_10284\]](#page-79-4)

**Number Heading**

[\[SWS\\_CM\\_10295\]](#page-47-2) Store the received event data

[\[SWS\\_CM\\_10303\]](#page-50-0) Identifying the right method [\[SWS\\_CM\\_10304\]](#page-50-1) Deserializing the payload

[\[SWS\\_CM\\_10314\]](#page-53-0) Identifying the right method [\[SWS\\_CM\\_10315\]](#page-53-1) Discarding orphaned responses

[\[SWS\\_CM\\_10317\]](#page-54-1) Making the Future ready

[\[SWS\\_CM\\_10325\]](#page-57-0) Identifying the right event [\[SWS\\_CM\\_10326\]](#page-57-1) Deserializing the payload [\[SWS\\_CM\\_10327\]](#page-57-2) Store the received event data

[\[SWS\\_CM\\_10328\]](#page-57-3) Invoke receive handler

220 of 224

[\[SWS\\_CM\\_10318\]](#page-55-5) Invoke the notification function

[\[SWS\\_CM\\_10321\]](#page-55-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10322\]](#page-55-4) Destination of a SOME/IP event message [\[SWS\\_CM\\_10323\]](#page-56-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10331\]](#page-58-1) Source of a SOME/IP request message [\[SWS\\_CM\\_10332\]](#page-58-2) Destination of a SOME/IP request message [\[SWS\\_CM\\_10333\]](#page-58-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10305\]](#page-50-2) Store the received method data [\[SWS\\_CM\\_10306\]](#page-50-3) Invoke the method - event driven [\[SWS\\_CM\\_10307\]](#page-50-4) Invoke the method - polling

[\[SWS\\_CM\\_10310\]](#page-51-2) Source of a SOME/IP response message [\[SWS\\_CM\\_10311\]](#page-51-3) Destination of a SOME/IP response message [\[SWS\\_CM\\_10312\]](#page-51-0) Content of the SOME/IP response message

[\[SWS\\_CM\\_10299\]](#page-48-1) Source of a SOME/IP request message [\[SWS\\_CM\\_10300\]](#page-48-2) Destination of a SOME/IP request message [\[SWS\\_CM\\_10301\]](#page-48-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10297\]](#page-47-5) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10302\]](#page-49-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10308\]](#page-50-5) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10313\]](#page-52-0) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10319\]](#page-55-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10324\]](#page-56-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10329\]](#page-57-6) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10334\]](#page-59-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10330\]](#page-57-5) Transport protocol for sending of a SOME/IP request message

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10320\]](#page-55-2) Transport protocol for sending of a SOME/IP event message

[\[SWS\\_CM\\_10316\]](#page-54-0) Deserializing the payload - response mesages

[\[SWS\\_CM\\_10309\]](#page-51-1) Transport protocol for sending of a SOME/IP response message

[\[SWS\\_CM\\_10298\]](#page-47-6) Transport protocol for sending of a SOME/IP request message

[\[SWS\\_CM\\_10296\]](#page-47-3) Invoke receive handler

**Number Heading**

[\[SWS\\_CM\\_10335\]](#page-59-1) Identifying the right method [\[SWS\\_CM\\_10336\]](#page-60-0) Deserializing the payload

[\[SWS\\_CM\\_10346\]](#page-62-0) Identifying the right method [\[SWS\\_CM\\_10347\]](#page-62-2) Discarding orphaned responses

[\[SWS\\_CM\\_10348\]](#page-62-3) Deserializing the payload [\[SWS\\_CM\\_10349\]](#page-62-4) Making the Future ready

[\[SWS\\_CM\\_10350\]](#page-62-5) Invoke the notification function [\[SWS\\_CM\\_10351\]](#page-99-2) Service application errors

[\[SWS\\_CM\\_10337\]](#page-60-1) Store the received method data

[\[SWS\\_CM\\_10338\]](#page-60-2) Invoke the registered set/get handlers - event driven

[\[SWS\\_CM\\_10345\]](#page-62-1) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10352\]](#page-137-1) Definition of ServiceNotAvailableException [\[SWS\\_CM\\_10353\]](#page-137-2) Use of ServiceNotAvailableException [\[SWS\\_CM\\_10354\]](#page-137-3) Definition of ApplicationErrorException [\[SWS\\_CM\\_10355\]](#page-138-0) Use of ApplicationErrorException

[\[SWS\\_CM\\_10357\]](#page-53-2) Distinguishing errors from normal responses

[\[SWS\\_CM\\_10359\]](#page-54-3) Deserializing the payload - error response mesages

[\[SWS\\_CM\\_10362\]](#page-146-2) Raising checked exceptions for application errors

[\[SWS\\_CM\\_90103\]](#page-94-2) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90104\]](#page-95-0) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90105\]](#page-95-1) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90106\]](#page-95-2) DTLS secure channel for events using unreliable transport

[\[SWS\\_CM\\_10358\]](#page-54-2) Identifying the right application error

[\[SWS\\_CM\\_10371\]](#page-154-0) Context of thrown checked exceptions

[\[SWS\\_CM\\_90101\]](#page-94-0) Secure channel creation [\[SWS\\_CM\\_90102\]](#page-94-1) Using secure channels

[\[SWS\\_CM\\_90107\]](#page-95-3) TLS secure channel for fields

[\[SWS\\_CM\\_90108\]](#page-96-0) SecOC secure channel for methods [\[SWS\\_CM\\_90109\]](#page-96-1) SecOC secure channel for events [\[SWS\\_CM\\_90110\]](#page-96-2) SecOC secure channel for fields

[\[SWS\\_CM\\_10361\]](#page-65-4)

[\[SWS\\_CM\\_11262\]](#page-63-6) [\[SWS\\_CM\\_11263\]](#page-63-7)

221 of 224

[\[SWS\\_CM\\_10356\]](#page-138-1) Definition of sub-classes of ApplicationErrorException

[\[SWS\\_CM\\_10370\]](#page-101-3) Data Type definitions for Application Errors in Common header file

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10340\]](#page-60-4) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10341\]](#page-60-5) Transport protocol for sending of a SOME/IP response message

[\[SWS\\_CM\\_10339\]](#page-60-3) Invoke the registered set/get handlers - polling

[\[SWS\\_CM\\_10342\]](#page-60-6) Source of a SOME/IP response message [\[SWS\\_CM\\_10343\]](#page-61-0) Destination of a SOME/IP response message [\[SWS\\_CM\\_10344\]](#page-61-1) Content of the SOME/IP response message

**Number Heading**

[\[SWS\\_CM\\_90420\]](#page-108-4) E2ECheckStatus of a sample

[\[SWS\\_CM\\_90422\]](#page-139-2) ara::com:state\_machine::State

[SWS\_CM\_90425] Namespace of Sample Pointer

[\[SWS\\_CM\\_90432\]](#page-108-5) Functionality of Sample Pointer

[\[SWS\\_CM\\_90423\]](#page-140-0) E2EResult

[\[SWS\\_CM\\_90430\]](#page-30-3) [\[SWS\\_CM\\_90431\]](#page-34-6)

222 of 224

[\[SWS\\_CM\\_90424\]](#page-151-3) Provide E2E Result

<span id="page-221-0"></span>**B.1.2 Changed Traceables in 17-10**

**Number Heading**

[\[SWS\\_CM\\_90421\]](#page-139-1) ara::com:state\_machine::E2E check status

[\[SWS\\_CM\\_00122\]](#page-148-1) Find service with immediately returned request

[\[SWS\\_CM\\_00123\]](#page-148-2) Find service with handler registration

[SWS\_CM\_00171] Receive a service event using polling

[\[SWS\\_CM\\_00195\]](#page-153-2) Retrieving results of the method call [\[SWS\\_CM\\_00202\]](#page-36-3) SOME/IP FindService message [\[SWS\\_CM\\_00203\]](#page-37-0) SOME/IP OfferService message

[\[SWS\\_CM\\_00124\]](#page-149-1) Find service handler behavior

[\[SWS\\_CM\\_00181\]](#page-152-2) Enable service event trigger

**Table B.1: Added Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_90401\]](#page-29-1) [\[SWS\\_CM\\_90402\]](#page-28-1) [\[SWS\\_CM\\_90403\]](#page-30-0) [\[SWS\\_CM\\_90404\]](#page-30-1) [\[SWS\\_CM\\_90405\]](#page-30-2) [\[SWS\\_CM\\_90406\]](#page-31-1) [\[SWS\\_CM\\_90407\]](#page-33-4) [\[SWS\\_CM\\_90408\]](#page-33-5) [\[SWS\\_CM\\_90409\]](#page-33-2) [\[SWS\\_CM\\_90410\]](#page-33-6) [\[SWS\\_CM\\_90411\]](#page-33-7) [\[SWS\\_CM\\_90412\]](#page-33-8) [\[SWS\\_CM\\_90413\]](#page-33-9) [\[SWS\\_CM\\_90414\]](#page-33-3) [\[SWS\\_CM\\_90415\]](#page-33-11) [\[SWS\\_CM\\_90416\]](#page-33-10) [\[SWS\\_CM\\_90417\]](#page-34-3) [\[SWS\\_CM\\_90418\]](#page-34-4) [\[SWS\\_CM\\_90419\]](#page-34-5)

**Number Heading**

[\[SWS\\_CM\\_00306\]](#page-108-2) Sample Pointer [\[SWS\\_CM\\_00307\]](#page-108-3) Sample Container

[\[SWS\\_CM\\_10242\]](#page-70-6) UTF-8 Strings [\[SWS\\_CM\\_10243\]](#page-71-0) UTF-16 Strings

<span id="page-222-0"></span>**B.1.3 Deleted Traceables in 17-10**

[\[SWS\\_CM\\_10245\]](#page-73-0) Serialization of strings [\[SWS\\_CM\\_10247\]](#page-73-1) Deserialization of strings

[\[SWS\\_CM\\_10017\]](#page-64-2) [\[SWS\\_CM\\_10034\]](#page-63-1) [\[SWS\\_CM\\_10059\]](#page-70-4)

[\[SWS\\_CM\\_10252\]](#page-65-2) [\[SWS\\_CM\\_10253\]](#page-66-3) [\[SWS\\_CM\\_10256\]](#page-74-2) [\[SWS\\_CM\\_10257\]](#page-75-1) [\[SWS\\_CM\\_10258\]](#page-75-2) [\[SWS\\_CM\\_10260\]](#page-63-4)

223 of 224

[\[SWS\\_CM\\_00205\]](#page-39-0) SOME/IP SubscribeEventgroup message [\[SWS\\_CM\\_00206\]](#page-41-0) SOME/IP SubscribeEventgroupAck message

[\[SWS\\_CM\\_00346\]](#page-117-1) Promise::set\_value, forwarding reference version

[\[SWS\\_CM\\_00420\]](#page-129-2) Element specification typed by String Data Type with [baseTypeSize](#page-163-2) of 8

**Table B.2: Changed Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[SWS\_CM\_01016] Data Type definitions for AUTOSAR Data Types in Common header file

[\[SWS\\_CM\\_00406\]](#page-132-0) String Data Type with [baseTypeSize](#page-163-2) of 8

[\[SWS\\_CM\\_01010\]](#page-104-2) Service Identifier and Service Version Classes

[\[SWS\\_CM\\_01019\]](#page-102-1) Data Type declarations in Types header file

[\[SWS\\_CM\\_10262\]](#page-78-3) Insertion of an associative map length field [\[SWS\\_CM\\_10264\]](#page-79-1) Size of the associative map length field [\[SWS\\_CM\\_10267\]](#page-79-3) Insertion of an associative map length field

[\[SWS\\_CM\\_00300\]](#page-108-1) Event Cache Update Policy [\[SWS\\_CM\\_00302\]](#page-105-0) Instance Identifier Class [\[SWS\\_CM\\_00303\]](#page-105-1) Find Service Handle [\[SWS\\_CM\\_00304\]](#page-107-0) Service Handle Container [\[SWS\\_CM\\_00305\]](#page-107-1) Find Service Handler

[\[SWS\\_CM\\_00308\]](#page-109-1) Sample Allocatee Pointer [\[SWS\\_CM\\_00309\]](#page-109-2) Event Receive Handler [\[SWS\\_CM\\_00310\]](#page-109-0) Subscription State [\[SWS\\_CM\\_00312\]](#page-106-0) Handle Type Class

[\[SWS\\_CM\\_00409\]](#page-134-0) Associative Map Data Type

**Table B.3: Deleted Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

224 of 224

[SWS\_CM\_01003] Inclusion protection